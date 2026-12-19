unit uDocumentRepository;

interface

uses
  System.SysUtils,
  System.Classes,
  FireDAC.Comp.Client,
  FireDAC.DApt,
  FireDAC.Stan.Param,
  Data.DB,
  uConfig,
  uLogging;

type
  TDocumentRepository = class
  private
    FConn: TFDConnection;
    FLogger: IDocumentLogger;

    function CreateQuery(
      AConnection: TFDConnection): TFDQuery;

    function DescribeSql(
      AQry: TFDQuery): string;

    function ExecLogged(
      AQry: TFDQuery): Integer;

  public
    constructor Create(
      AConnection: TFDConnection;
      ALogger: IDocumentLogger);

    procedure LogConnectionInfo;

    function LoadConfiguration: TDocumentProcessConfig;

    function GetWorkOrderJobNum(
      const AWONum: string): Integer;

    function GetCustomAppJobNum(
      const ACAID: string): Integer;

    function GetSurveyJobNum(
      const ACSJobNum: string): Integer;

    procedure UpdateWorkOrderLink(
      const AWONum: string;
      const AFilePath: string);

    procedure UpdateMiscChargeLink(
      const AWONum: string;
      const AFilePath: string);

    procedure UpdateCustomAppLink(
      const ACAID: string;
      const AFilePath: string);

    procedure UpdateSurveyLink(
      AJobNum: Integer;
      const AFilePath: string);

    procedure UpdateGreenFolderLink(
      AJobNum: Integer;
      const APart: string;
      const AFilePath: string);

    procedure WriteLog(
      AProcessID: Integer;
      const AFilePath: string;
      APageCount: Integer;
      AFileSize: Double);

    procedure SaveConfiguration(
      const AConfig: TDocumentProcessConfig);

    function GetFilesProcessedToday: Integer;
  end;

implementation

{ TDocumentRepository }

constructor TDocumentRepository.Create(
  AConnection: TFDConnection;
  ALogger: IDocumentLogger);
begin
  inherited Create;

  FConn := AConnection;
  FLogger := ALogger;

  if FConn.Connected then
    LogConnectionInfo;
end;

function TDocumentRepository.CreateQuery(
  AConnection: TFDConnection): TFDQuery;
begin
  Result := TFDQuery.Create(nil);
  Result.Connection := AConnection;
end;

{ Logging }

procedure TDocumentRepository.LogConnectionInfo;
var
  Qry: TFDQuery;
begin
  FLogger.Info(
    Format(
      'DB configured: Server=%s Database=%s',
      [
        FConn.Params.Values['Server'],
        FConn.Params.Values['Database']
      ]));

  Qry := CreateQuery(FConn);
  try
    try

      Qry.SQL.Text :=
        'SELECT @@SERVERNAME AS ServerName, ' +
        '       DB_NAME() AS DbName, ' +
        '       SUSER_SNAME() AS LoginName, ' +
        '       CAST(SERVERPROPERTY(''ProductVersion'') AS varchar(50)) AS Version';

      Qry.Open;

      FLogger.Info(
        Format(
          'DB connected: Server=%s Database=%s Login=%s Version=%s',
          [
            Qry.FieldByName('ServerName').AsString,
            Qry.FieldByName('DbName').AsString,
            Qry.FieldByName('LoginName').AsString,
            Qry.FieldByName('Version').AsString
          ]));

    except
      on E: Exception do
        FLogger.Error(
          'Could not read connection info: ' + E.Message);
    end;
  finally
    Qry.Free;
  end;
end;

function TDocumentRepository.DescribeSql(
  AQry: TFDQuery): string;
var
  I: Integer;
  P: TFDParam;
  Vals: string;
begin
  Result :=
    Trim(
      StringReplace(
        AQry.SQL.Text,
        sLineBreak,
        ' ',
        [rfReplaceAll]));

  Vals := '';

  for I := 0 to AQry.Params.Count - 1 do
  begin
    P := AQry.Params[I];

    if Vals <> '' then
      Vals := Vals + ', ';

    if P.IsNull then
      Vals := Vals + P.Name + '=NULL'
    else if P.DataType in [
      ftString,
      ftWideString,
      ftFixedChar,
      ftFixedWideChar,
      ftMemo,
      ftWideMemo] then
      Vals := Vals + P.Name + '=''' + P.AsString + ''''
    else
      Vals := Vals + P.Name + '=' + P.AsString;
  end;

  if Vals <> '' then
    Result := Result + '  [' + Vals + ']';
end;

function TDocumentRepository.ExecLogged(
  AQry: TFDQuery): Integer;
begin
  FLogger.Info(
    'SQL: ' + DescribeSql(AQry));

  try
    AQry.ExecSQL;
  except
    on E: Exception do
    begin
      FLogger.Error(
        'SQL failed: ' + E.Message);
      raise;
    end;
  end;

  Result := AQry.RowsAffected;

  FLogger.Info(
    Format(
      'SQL rows affected: %d',
      [Result]));
end;

{ Configuration }

function TDocumentRepository.LoadConfiguration: TDocumentProcessConfig;
var
  Qry: TFDQuery;
begin
  Result := TDocumentProcessConfig.Create;

  Qry := CreateQuery(FConn);
  try
    Qry.SQL.Text :=
      'SELECT TOP 1 * ' +
      'FROM DocManagement.dbo.SvcDefaults';

    Qry.Open;

    Result.Server :=
      Qry.FieldByName('Server').AsString;

    Result.RootFolder :=
      IncludeTrailingPathDelimiter(
      Qry.FieldByName('RootFolder').AsString);

    Result.InboundFolder :=
      Qry.FieldByName('InboundFolder').AsString;

    Result.ServiceServer :=
      Qry.FieldByName('ServiceServer').AsString;

    Result.EmailServerName :=
      Qry.FieldByName('EmailServerName').AsString;

    Result.EmailServerPort :=
      Qry.FieldByName('EmailServerPort').AsInteger;


    Qry.Close;
    Qry.Connection := FConn;
    Qry.SQL.Text :=
      'SELECT TOP 1 JobDocsServer1, JobDocsServer2 ' +
      'FROM gasBinder.dbo.gasBinderPrefs';
    Qry.Open;

    Result.JobDocsServerA := Qry.FieldByName('JobDocsServer1').AsString;
    Result.JobDocsServerB := Qry.FieldByName('JobDocsServer2').AsString;

    Result.ScanIntervalSec := 60;
  finally
    Qry.Free;
  end;

  FLogger.Info(
    Format(
      'Config loaded: Inbox=%s JobDocsServerA=%s JobDocsServerB=%s',
      [
        Result.InboxPath,
        Result.JobDocsServerA,
        Result.JobDocsServerB
      ]));
end;

procedure TDocumentRepository.SaveConfiguration(
  const AConfig: TDocumentProcessConfig);
var
  Qry: TFDQuery;
begin
  Qry := CreateQuery(FConn);
  try

    Qry.SQL.Text :=
      'UPDATE DocManagement.dbo.SvcDefaults SET ' +
      'Server = :Server,' +
      'RootFolder = :RootFolder,' +
      'InboundFolder = :InboundFolder,' +
      'ServiceServer = :ServiceServer,' +
      'EmailServerName = :EmailServerName,' +
      'EmailServerPort = :EmailServerPort';

    Qry.ParamByName('Server').AsString :=
      AConfig.Server;

    Qry.ParamByName('RootFolder').AsString :=
      AConfig.RootFolder;

    Qry.ParamByName('InboundFolder').AsString :=
      AConfig.InboundFolder;

    Qry.ParamByName('ServiceServer').AsString :=
      AConfig.ServiceServer;

    Qry.ParamByName('EmailServerName').AsString :=
      AConfig.EmailServerName;

    Qry.ParamByName('EmailServerPort').AsInteger :=
      AConfig.EmailServerPort;

    ExecLogged(Qry);

  finally
    Qry.Free;
  end;
end;

{ Lookups }

function TDocumentRepository.GetWorkOrderJobNum(
  const AWONum: string): Integer;
var
  Qry: TFDQuery;
begin
  Result := 0;

  Qry := CreateQuery(FConn);
  try

    Qry.SQL.Text :=
      'SELECT JobNum ' +
      'FROM mpcs.dbo.WorkOrder ' +
      'WHERE WONum = :WONum';

    Qry.ParamByName('WONum').AsString :=
      AWONum;

    Qry.Open;

    if not Qry.IsEmpty then
      Result :=
        Qry.FieldByName('JobNum').AsInteger;

  finally
    Qry.Free;
  end;
end;

function TDocumentRepository.GetCustomAppJobNum(
  const ACAID: string): Integer;
var
  Qry: TFDQuery;
begin
  Result := 0;

  Qry := CreateQuery(FConn);
  try

    Qry.SQL.Text :=
      'SELECT JobNum ' +
      'FROM mpcs.dbo.CustomApps ' +
      'WHERE CAID = :CAID';

    Qry.ParamByName('CAID').AsString :=
      ACAID;

    Qry.Open;

    if not Qry.IsEmpty then
      Result :=
        Qry.FieldByName('JobNum').AsInteger;

  finally
    Qry.Free;
  end;
end;

function TDocumentRepository.GetFilesProcessedToday: Integer;
var
  Qry: TFDQuery;
begin
  Result := 0;

  Qry := CreateQuery(FConn);
  try

    Qry.SQL.Text :=
      'SELECT COUNT(*) Cnt ' +
      'FROM DocManagement.dbo.ServiceLog ' +
      'WHERE CAST(DateMoved AS DATE) = CAST(GETDATE() AS DATE)';

    Qry.Open;

    Result :=
      Qry.FieldByName('Cnt').AsInteger;

  finally
    Qry.Free;
  end;
end;

function TDocumentRepository.GetSurveyJobNum(const ACSJobNum: string): Integer;
var
  Qry: TFDQuery;
begin
  Result := 0;

  Qry := CreateQuery(FConn);
  try

    Qry.SQL.Text :=
      'SELECT JobNum ' +
      'FROM mpcs.dbo.PCJobData ' +
      'WHERE JobNum = :JobNum';

    Qry.ParamByName('JobNum').AsString :=
      ACSJobNum;

    Qry.Open;

    if not Qry.IsEmpty then
      Result :=
        Qry.FieldByName('JobNum').AsInteger;

  finally
    Qry.Free;
  end;
end;

{ Link updates }

procedure TDocumentRepository.UpdateWorkOrderLink(
  const AWONum: string;
  const AFilePath: string);
var
  Qry: TFDQuery;
begin
  Qry := CreateQuery(FConn);
  try

    Qry.SQL.Text :=
      'UPDATE mpcs.dbo.WorkOrder ' +
      'SET woLinktoPDF = :Link ' +
      'WHERE WONum = :WONum';

    Qry.ParamByName('Link').AsString :=
      AFilePath;

    Qry.ParamByName('WONum').AsString :=
      AWONum;

    if ExecLogged(Qry) = 0 then
      raise Exception.CreateFmt(
        'WorkOrder %s not found',
        [AWONum]);

  finally
    Qry.Free;
  end;
end;

procedure TDocumentRepository.UpdateMiscChargeLink(
  const AWONum: string;
  const AFilePath: string);
var
  Qry: TFDQuery;
begin
  Qry := CreateQuery(FConn);
  try

    Qry.SQL.Text :=
      'UPDATE mpcs.dbo.WorkOrder ' +
      'SET woLinktoMiscCharges = :Link ' +
      'WHERE WONum = :WONum';

    Qry.ParamByName('Link').AsString :=
      AFilePath;

    Qry.ParamByName('WONum').AsString :=
      AWONum;

    if ExecLogged(Qry) = 0 then
      raise Exception.CreateFmt(
        'WorkOrder %s not found',
        [AWONum]);

  finally
    Qry.Free;
  end;
end;

procedure TDocumentRepository.UpdateCustomAppLink(
  const ACAID: string;
  const AFilePath: string);
var
  Cmd: TFDQuery;
begin
  Cmd := CreateQuery(FConn);
  try

    Cmd.SQL.Text :=
      'UPDATE mpcs.dbo.CustomApps ' +
      'SET CustomAppLink = :Link ' +
      'WHERE CAID = :CAID';

    Cmd.ParamByName('Link').AsString :=
      AFilePath;

    Cmd.ParamByName('CAID').AsString :=
      ACAID;

    if ExecLogged(Cmd) = 0 then
      raise Exception.CreateFmt(
        'CustomApp %s not found',
        [ACAID]);

  finally
    Cmd.Free;
  end;
end;

procedure TDocumentRepository.UpdateSurveyLink(
  AJobNum: Integer;
  const AFilePath: string);
var
  Qry: TFDQuery;
begin
  Qry := CreateQuery(FConn);
  try

    Qry.SQL.Text :=
      'UPDATE mpcs.dbo.PCJobData ' +
      'SET pd_SurveyLink = :Link ' +
      'WHERE JobNum = :JobNum';

    Qry.ParamByName('Link').AsString :=
      AFilePath;

    Qry.ParamByName('JobNum').AsInteger :=
      AJobNum;

    if ExecLogged(Qry) = 0 then
      raise Exception.CreateFmt(
        'Survey record not found for Job %d',
        [AJobNum]);

  finally
    Qry.Free;
  end;
end;

procedure TDocumentRepository.UpdateGreenFolderLink(
  AJobNum: Integer;
  const APart: string;
  const AFilePath: string);
const
  MAX_LINK_LEN = 150;
var
  Qry: TFDQuery;
  Where: string;
  MatchCount: Integer;
begin
  if Length(AFilePath) > MAX_LINK_LEN then
    raise Exception.CreateFmt(
      'Green Folder link exceeds %d characters: %s',
      [MAX_LINK_LEN, AFilePath]);

  Where := 'WHERE pd.JobNum = :JobNum';
  if Trim(APart) <> '' then
    Where := Where + ' AND pd.Part = :Part';

  Qry := CreateQuery(FConn);
  try
    // Confirm exactly one target row before updating
    Qry.SQL.Text :=
      'SELECT COUNT(*) AS Cnt ' +
      'FROM mpcs.dbo.customteamlog ctl ' +
      'INNER JOIN mpcs.dbo.PCJobData pd ON pd.ID = ctl.jobnum ' +
      Where;
    Qry.ParamByName('JobNum').AsInteger := AJobNum;
    if Trim(APart) <> '' then
      Qry.ParamByName('Part').AsString := UpperCase(Trim(APart));

    FLogger.Info(
      'SQL: ' + DescribeSql(Qry));

    Qry.Open;
    MatchCount := Qry.FieldByName('Cnt').AsInteger;
    Qry.Close;

    FLogger.Info(
      Format(
        'SQL rows matched: %d',
        [MatchCount]));

    if MatchCount = 0 then
      raise Exception.CreateFmt(
        'Green Folder record not found. Job=%d Part=%s', [AJobNum, APart]);

    if MatchCount > 1 then
      raise Exception.CreateFmt(
        'Green Folder matches %d records. Job=%d Part=%s',
        [MatchCount, AJobNum, APart]);

    Qry.SQL.Text :=
      'UPDATE ctl ' +
      'SET GreenFolderLink = :Link ' +
      'FROM mpcs.dbo.customteamlog ctl ' +
      'INNER JOIN mpcs.dbo.PCJobData pd ON pd.ID = ctl.jobnum ' +
      Where;
    Qry.ParamByName('Link').AsString := AFilePath;
    Qry.ParamByName('JobNum').AsInteger := AJobNum;
    if Trim(APart) <> '' then
      Qry.ParamByName('Part').AsString := UpperCase(Trim(APart));

    ExecLogged(Qry);
  finally
    Qry.Free;
  end;
end;

{ Service log }

procedure TDocumentRepository.WriteLog(
  AProcessID: Integer;
  const AFilePath: string;
  APageCount: Integer;
  AFileSize: Double);
var
  Qry: TFDQuery;
begin
  Qry := CreateQuery(FConn);
  try

    Qry.SQL.Text :=
      'INSERT INTO DocManagement.dbo.ServiceLog ' +
      '(' +
      ' ProcessID,' +
      ' DateMoved,' +
      ' FilePath,' +
      ' PageCount,' +
      ' FileSize' +
      ')' +
      ' VALUES ' +
      '(' +
      ' :ProcessID,' +
      ' :DateMoved,' +
      ' :FilePath,' +
      ' :PageCount,' +
      ' :FileSize' +
      ')';

    Qry.ParamByName('ProcessID').AsInteger := AProcessID;
    Qry.ParamByName('DateMoved').AsDateTime := Now;
    Qry.ParamByName('FilePath').AsString := AFilePath;
    Qry.ParamByName('PageCount').AsInteger := APageCount;
    Qry.ParamByName('FileSize').AsFloat := AFileSize;

    ExecLogged(Qry);

  finally
    Qry.Free;
  end;
end;

end.
