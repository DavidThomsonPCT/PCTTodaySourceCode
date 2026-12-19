unit uGraphMail;

interface

uses
  System.SysUtils, System.Classes, System.IniFiles, System.JSON,
  System.NetEncoding, System.Net.HttpClient, System.Net.URLClient;

type
  TLogProc = reference to procedure(const Msg: string);

  TGraphMailConfig = record
    TenantID: string;
    ClientID: string;
    ClientSecret: string;
    MailboxUPN: string;
    LogFile: string;
  end;

function LoadGraphMailConfig(const IniPath: string): TGraphMailConfig;
procedure AppendLogFile(const LogFile, Line: string);

function GetAccessToken(const Config: TGraphMailConfig; const Log: TLogProc): string;

// Fetches one page of up to 50 messages. If PageURL is empty, builds the
// default first-page query; otherwise fetches PageURL exactly as given -
// pass the '@odata.nextLink' value from a previous result to get the
// next page (see DoReadEmails, which loops over pages this way so a busy
// inbox with more than 50 messages doesn't silently drop anything past
// the first page). Caller owns the returned TJSONObject and must free it.
function FetchMessages(const Config: TGraphMailConfig; const AccessToken: string;
  const Log: TLogProc; const PageURL: string = ''): TJSONObject;

// Not called anywhere yet - here for when delete gets wired in alongside the
// database update logic. Graph's delete moves the message to Deleted Items,
// it does not purge immediately.
function DeleteMessage(const Config: TGraphMailConfig; const AccessToken, MessageID: string;
  const Log: TLogProc): Boolean;

// Caller owns the returned TJSONObject and must Free it. Returns nil on
// failure. Used by Temperature, which carries its data in CSV attachments
// rather than the message body - this is a separate Graph call from
// FetchMessages since attachments aren't included in the basic message
// fetch.
function FetchAttachments(const Config: TGraphMailConfig; const AccessToken, MessageID: string;
  const Log: TLogProc): TJSONObject;

// Downloads one attachment's raw file bytes via /attachments/{id}/$value.
// Used for the Errors photos: the list call above only reliably carries
// contentBytes for small files, and phone photos are often several MB.
// Returns False (and logs) on any failure.
function DownloadAttachmentBytes(const Config: TGraphMailConfig; const AccessToken,
  MessageID, AttachmentID: string; const Log: TLogProc; out Bytes: TBytes): Boolean;

implementation

function LoadGraphMailConfig(const IniPath: string): TGraphMailConfig;
var
  Ini: TIniFile;
begin
  Ini := TIniFile.Create(IniPath);
  try
    Result.TenantID     := Ini.ReadString('AzureAD', 'TenantID', '');
    Result.ClientID     := Ini.ReadString('AzureAD', 'ClientID', '');
    Result.ClientSecret := Ini.ReadString('AzureAD', 'ClientSecret', '');
    Result.MailboxUPN   := Ini.ReadString('Mailbox', 'UPN', '');
    Result.LogFile       := Ini.ReadString('Logging', 'LogFile', ChangeFileExt(IniPath, '.log'));
  finally
    Ini.Free;
  end;
end;

procedure AppendLogFile(const LogFile, Line: string);
var
  F: TextFile;
begin
  if LogFile = '' then Exit;
  try
    AssignFile(F, LogFile);
    if FileExists(LogFile) then Append(F) else Rewrite(F);
    try
      WriteLn(F, Line);
    finally
      CloseFile(F);
    end;
  except
    // Don't let a locked/inaccessible log file take the run down with it
  end;
end;

function GetAccessToken(const Config: TGraphMailConfig; const Log: TLogProc): string;
var
  HTTPClient: THTTPClient;
  Body: TStringStream;
  Response: IHTTPResponse;
  JSONVal: TJSONValue;
  URL, BodyStr: string;
  Headers: TNetHeaders;
begin
  Result := '';
  URL := Format('https://login.microsoftonline.com/%s/oauth2/v2.0/token', [Config.TenantID]);

  BodyStr :=
    'client_id=' + TNetEncoding.URL.Encode(Config.ClientID) +
    '&scope=' + TNetEncoding.URL.Encode('https://graph.microsoft.com/.default') +
    '&client_secret=' + TNetEncoding.URL.Encode(Config.ClientSecret) +
    '&grant_type=client_credentials';

  HTTPClient := THTTPClient.Create;
  Body := TStringStream.Create(BodyStr, TEncoding.UTF8);
  try
    Headers := [TNameValuePair.Create('Content-Type', 'application/x-www-form-urlencoded')];
    try
      Response := HTTPClient.Post(URL, Body, nil, Headers);
    except
      on E: Exception do
      begin
        if Assigned(Log) then Log('Token request exception: ' + E.Message);
        Exit;
      end;
    end;

    if Response.StatusCode <> 200 then
    begin
      if Assigned(Log) then
        Log('Token request failed (' + Response.StatusCode.ToString + '): ' + Response.ContentAsString);
      Exit;
    end;

    JSONVal := TJSONObject.ParseJSONValue(Response.ContentAsString);
    try
      if Assigned(JSONVal) then
        Result := TJSONObject(JSONVal).GetValue<string>('access_token');
    finally
      JSONVal.Free;
    end;
  finally
    Body.Free;
    HTTPClient.Free;
  end;
end;

function FetchMessages(const Config: TGraphMailConfig; const AccessToken: string;
  const Log: TLogProc; const PageURL: string = ''): TJSONObject;
var
  HTTPClient: THTTPClient;
  Response: IHTTPResponse;
  JSONVal: TJSONValue;
  URL: string;
  Headers: TNetHeaders;
begin
  Result := nil;

  if PageURL <> '' then
    URL := PageURL // a Graph-supplied '@odata.nextLink' - already a complete URL
  else
    URL := Format('https://graph.microsoft.com/v1.0/users/%s/mailFolders/inbox/messages' +
      '?$select=subject,body,from,receivedDateTime&$top=50&$orderby=receivedDateTime asc',
      [TNetEncoding.URL.Encode(Config.MailboxUPN)]);

  HTTPClient := THTTPClient.Create;
  try
    Headers := [
      TNameValuePair.Create('Authorization', 'Bearer ' + AccessToken),
      TNameValuePair.Create('Prefer', 'outlook.body-content-type="text"')
    ];

    try
      Response := HTTPClient.Get(URL, nil, Headers);
    except
      on E: Exception do
      begin
        if Assigned(Log) then Log('Fetch messages exception: ' + E.Message);
        Exit;
      end;
    end;

    if Response.StatusCode <> 200 then
    begin
      if Assigned(Log) then
        Log('Fetch messages failed (' + Response.StatusCode.ToString + '): ' + Response.ContentAsString);
      Exit;
    end;

    JSONVal := TJSONObject.ParseJSONValue(Response.ContentAsString);
    if Assigned(JSONVal) and (JSONVal is TJSONObject) then
      Result := TJSONObject(JSONVal)
    else
      JSONVal.Free;
  finally
    HTTPClient.Free;
  end;
end;

function DeleteMessage(const Config: TGraphMailConfig; const AccessToken, MessageID: string;
  const Log: TLogProc): Boolean;
var
  HTTPClient: THTTPClient;
  Response: IHTTPResponse;
  URL: string;
  Headers: TNetHeaders;
begin
  URL := Format('https://graph.microsoft.com/v1.0/users/%s/messages/%s',
    [TNetEncoding.URL.Encode(Config.MailboxUPN), MessageID]);

  HTTPClient := THTTPClient.Create;
  try
    Headers := [TNameValuePair.Create('Authorization', 'Bearer ' + AccessToken)];
    Response := HTTPClient.Delete(URL, nil, Headers);
    Result := Response.StatusCode = 204;
    if (not Result) and Assigned(Log) then
      Log('Delete failed for message ' + MessageID + ' (' + Response.StatusCode.ToString + '): ' +
        Response.ContentAsString);
  finally
    HTTPClient.Free;
  end;
end;

function FetchAttachments(const Config: TGraphMailConfig; const AccessToken, MessageID: string;
  const Log: TLogProc): TJSONObject;
var
  HTTPClient: THTTPClient;
  Response: IHTTPResponse;
  JSONVal: TJSONValue;
  URL: string;
  Headers: TNetHeaders;
begin
  Result := nil;
  // Small file attachments come back with contentBytes inline in this same
  // call. Very large attachments (multi-MB) may need a different retrieval
  // path not implemented here - not expected for periodic CSV logs, but
  // worth knowing if a genuinely huge file ever shows up.
  URL := Format('https://graph.microsoft.com/v1.0/users/%s/messages/%s/attachments',
    [TNetEncoding.URL.Encode(Config.MailboxUPN), MessageID]);

  HTTPClient := THTTPClient.Create;
  try
    Headers := [TNameValuePair.Create('Authorization', 'Bearer ' + AccessToken)];

    try
      Response := HTTPClient.Get(URL, nil, Headers);
    except
      on E: Exception do
      begin
        if Assigned(Log) then Log('Fetch attachments exception: ' + E.Message);
        Exit;
      end;
    end;

    if Response.StatusCode <> 200 then
    begin
      if Assigned(Log) then
        Log('Fetch attachments failed (' + Response.StatusCode.ToString + '): ' + Response.ContentAsString);
      Exit;
    end;

    JSONVal := TJSONObject.ParseJSONValue(Response.ContentAsString);
    if Assigned(JSONVal) and (JSONVal is TJSONObject) then
      Result := TJSONObject(JSONVal)
    else
      JSONVal.Free;
  finally
    HTTPClient.Free;
  end;
end;

function DownloadAttachmentBytes(const Config: TGraphMailConfig; const AccessToken,
  MessageID, AttachmentID: string; const Log: TLogProc; out Bytes: TBytes): Boolean;
var
  HTTPClient: THTTPClient;
  Response: IHTTPResponse;
  Stream: TBytesStream;
  URL: string;
  Headers: TNetHeaders;
begin
  Result := False;
  Bytes := nil;
  URL := Format('https://graph.microsoft.com/v1.0/users/%s/messages/%s/attachments/%s/$value',
    [TNetEncoding.URL.Encode(Config.MailboxUPN), MessageID, TNetEncoding.URL.Encode(AttachmentID)]);

  HTTPClient := THTTPClient.Create;
  Stream := TBytesStream.Create;
  try
    Headers := [TNameValuePair.Create('Authorization', 'Bearer ' + AccessToken)];
    try
      Response := HTTPClient.Get(URL, Stream, Headers);
    except
      on E: Exception do
      begin
        if Assigned(Log) then Log('Download attachment exception: ' + E.Message);
        Exit;
      end;
    end;

    if Response.StatusCode <> 200 then
    begin
      if Assigned(Log) then
        Log('Download attachment failed (' + Response.StatusCode.ToString + ')');
      Exit;
    end;

    Bytes := Copy(Stream.Bytes, 0, Stream.Size);
    Result := True;
  finally
    Stream.Free;
    HTTPClient.Free;
  end;
end;

end.
