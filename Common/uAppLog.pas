(* uAppLog
   A simple application log generator.  Is reentrant and multi thread capable.
   Instantiate in each form's OnCreate event.
   By: Dennis Dean
   Create Date: 10/14/05
*)
unit uAppLog;

interface


uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  ExtCtrls, System.UITypes, {$WARN UNIT_PLATFORM OFF}Filectrl{$WARN UNIT_PLATFORM ON}
  {,pjShellFolders};

CONST ERR_INVALID_FILENAME = 1;

type

  TLogFile = class( TComponent )
  private
    fTimestamp: boolean;
    fTimeformat: string;
    fFilename: string;
    fstrRootFolder: string;
    fError: integer;
    function read_Error: integer;
    procedure write_filename(strFilename: string);
    procedure set_strRootFolder(strRootFolder: String);
    procedure write_message(strMessage: String);
  public
    constructor Create(AOwner: TComponent); override;
    property Error: integer read read_Error;
    property FileName: string read fFilename write write_filename;
    property strRootFolder: string read fstrRootFolder write Set_strRootFolder;
    property AddTimestamp: Boolean read fTimestamp write fTimestamp;
    property TimestampFormat: string read fTimeFormat write fTimeformat;
    property Msg: string write write_message;
  end;

var
  AppLog: TLogFile;

procedure Register;

implementation

uses
  Dialogs;

procedure Register;
begin
  RegisterComponents('PCT', [TLogFile]);
end;

constructor TLogFile.Create(AOwner: TComponent);
var sFilename: String;
begin
  inherited Create(AOwner);

  fTimestamp := True;
  fTimeformat := 'mm/dd/yyyy hh:mm:ss';

  // set the filename for the user/application
  sFilename := ChangeFileExt(Application.ExeName, '.log');
  sFilename := ExtractFileName(sFileName);
  Set_strRootFolder(ExtractFilePath(Application.ExeName));
  // now check and make sure it's there
  if not SysUtils.DirectoryExists(strRootFolder + 'LogFiles') then
    if not CreateDir(strRootFolder + 'LogFiles') then
      MessageDlg('Cannot create folder '+#13+#10
                +'c:\pctToday\LogFiles\'+#13+#10
                +'For your logfile'+#13+#10
                +'saving in c:\pctToday', mtError, [mbOK], 0);
  sFilename := strRootFolder + 'LogFiles\' + sFilename;

  write_filename(sFilename);
end;

function TLogFile.read_Error: integer;
begin
  Result := fError;
  fError := 0;
end;

procedure TLogFile.Set_strRootFolder(strRootFolder: String);
begin
  fstrRootFolder := strRootFolder;
end;

procedure TLogFile.write_filename(strFilename: String );
begin
  if FileExists( strFilename ) then
    fFilename := strFilename
  else
    if Length( ExtractFilePath( strFilename ) ) > 0 then
      if System.SysUtils.DirectoryExists( ExtractFilePath( strFilename ) ) then
        fFilename := strFilename
      else
        fError := ERR_INVALID_FILENAME
    else
      fFilename := strFilename;
end;

procedure TLogFile.write_message( strMessage: String );
var
  hdlFile: TextFile;
begin
  if self = nil then exit;

  if fFilename = '' then exit;

  try
    AssignFile( hdlFile, fFilename );
    if FileExists( fFilename ) then
      Append( hdlFile )
    else
    begin
      Rewrite( hdlFile );
      Writeln(hdlFile,'Log file for: '+ fFilename);
    end;
    if AddTimestamp then
      strMessage := FormatDateTime( fTimeFormat,  Now ) + ':  ' + strMessage;

    Writeln(hdlFile, strMessage);
    CloseFile(hdlFile);
  except
  	on e: Exception do
  		Application.HandleException(Self);
  end;  // try/except

end;

end.
