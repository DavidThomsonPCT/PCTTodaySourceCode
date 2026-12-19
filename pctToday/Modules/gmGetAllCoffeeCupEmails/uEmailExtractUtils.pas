unit uEmailExtractUtils;

interface

uses
  System.SysUtils;

// Tries a few likely formats for date/datetime values pulled out of form
// email bodies. We haven't seen confirmed real samples of every one of
// these yet, so this is defensive rather than locked to one exact format.
// If something consistently fails to parse, tell me the real format and
// this can be simplified to a single explicit parse.
function TryParseFormDate(const Raw: string; out DT: TDateTime): Boolean;

// True if Raw is blank (fine - the field is optional and will bind as 0)
// or parses as a valid number. False means it has content that isn't a
// number - worth flagging rather than letting StrToFloatDef silently
// turn it into 0 at save time.
function IsBlankOrNumeric(const Raw: string): Boolean;

implementation

function TryParseFormDate(const Raw: string; out DT: TDateTime): Boolean;
var
  FS: TFormatSettings;
begin
  DT := 0;
  if Trim(Raw) = '' then Exit(False);

  FS := TFormatSettings.Create('en-US');
  if TryStrToDateTime(Raw, DT, FS) then Exit(True);

  FS.ShortDateFormat := 'yyyy-mm-dd';
  FS.DateSeparator := '-';
  if TryStrToDateTime(Raw, DT, FS) then Exit(True);

  FS.ShortDateFormat := 'm/d/yyyy';
  FS.DateSeparator := '/';
  if TryStrToDateTime(Raw, DT, FS) then Exit(True);

  Result := False;
end;

function IsBlankOrNumeric(const Raw: string): Boolean;
var
  V: Double;
begin
  if Trim(Raw) = '' then Exit(True);
  Result := TryStrToFloat(Trim(Raw), V, TFormatSettings.Create('en-US'));
end;

end.
