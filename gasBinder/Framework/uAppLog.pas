unit uAppLog;

interface


uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  ExtCtrls, {$WARN UNIT_PLATFORM OFF}Filectrl{$WARN UNIT_PLATFORM ON},
  pjShellFolders;

CONST ERR_INVALID_FILENAME = 1;

type

  TLogFile = class( TComponent )
  private
    fTimestamp: boolean;
    fTimeformat: string;
    fFilename: string;
    fintRootFolder: Integer;
    fstrRootFolder: string;
    fError: integer;
    function read_Error: integer;
    procedure write_filename(strFilename: string);
    procedure set_intRootFolder(intRootFolder: Integer);
    procedure set_strRootFolder(strRootFolder: String);
    procedure write_message(strMessage: String);
    {}
  public
    constructor Create(AOwner: TComponent); override;

    property Error: integer read read_Error;
    property FileName: string read fFilename write write_filename;
    property intRootFolder: integer read fintRootFolder write set_intRootFolder;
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
end; // Procedure Register

//******************************************************************************
constructor TLogFile.Create(AOwner: TComponent);
var sFilename: String;
    i: integer;
begin
  inherited Create(AOwner);
  fTimestamp := True;
  fTimeformat := 'mm/dd/yyyy hh:mm:ss';

  i := Length(Application.ExeName);
  sFilename := Application.ExeName;
  Delete(sFilename, i - 3, 4);
  sFilename := sFilename + '.log';
  write_filename(sFilename);
end;
//******************************************************************************
function TLogFile.read_Error: integer;
begin
  Result := fError;
  fError := 0;
end;


procedure TLogFile.Set_strRootFolder(strRootFolder: String);
var sfInfo: TpjSpecialFolderInfo;
begin
  // lets get the users MyDocuments folder here, create the MyApps folder inside
  // if needed and then use that location to save the log file.  Each application
  // will have its own logfile.
  with sfInfo do begin
    sfInfo   := TPJSpecialFolderInfo.Create(nil);
    FolderID := intRootFolder;
    fstrRootFolder := sfInfo.Path;
    Free;
  end;
end;


procedure TLogFile.Set_intRootFolder(intRootFolder: Integer);
//var sfInfo: TpjSpecialFolderInfo;
begin
  fintRootFolder := intRootFolder;

  // lets get the users MyDocuments folder here, create the MyApps folder inside
  // if needed and then use that location to save the log file.  Each application
  // will have its own logfile.
//  with sfInfo do begin
//    sfInfo   := TPJSpecialFolderInfo.Create(nil);
//    FolderID := RootFolder; //CSIDL_MYDOCUMENTS;
//    strRootFolder := sfInfo.Path;
//    Free;
//  end;
end;

//******************************************************************************
{ DONE -oDennis -cenhancement : Change to save the logfile on the users machine in his mydocuments\myapplications folder }
procedure TLogFile.write_filename(strFilename: String );
var sRootFolder: String;
    sfInfo: TpjSpecialFolderInfo;
begin
  // lets get the users MyDocuments folder here, create the MyApps folder inside
  // if needed and then use that location to save the log file.  Each application
  // will have its own logfile.
  with sfInfo do begin
    sfInfo := TPJSpecialFolderInfo. Create(nil);
    FolderID := CSIDL_MYDOCUMENTS;
    sRootFolder := sfInfo.Path;
    Free;
  end;


  // now check and make sure it's there
  if not DirectoryExists(sRootFolder + '\\My Applications') then
    if not CreateDir(sRootFolder + '\\My Applications') then
      MessageDlg('          Cannot create folder '+#13+#10+'"My Documents\My Applications" '+#13+#10+'              For your logfile', mtError, [mbOK], 0);
  sRootFolder := sRootFolder + '\My Applications\';
{ DONE 5 -oDennis -cenhancement :
modify to use the windows user name so the mydocuments/myapps folder comes
out from the pctcluster roaming profile. }
  strFilename := ExtractFilename(strFilename);  /// point this to windows username
  strFilename := sRootFolder + strFilename;

  if FileExists( strFilename ) then
    fFilename := strFilename
  else
    If Length( ExtractFilePath( strFilename ) ) > 0 then
      if DirectoryExists( ExtractFilePath( strFilename ) ) then
        fFilename := strFilename
      else
        fError := ERR_INVALID_FILENAME
    else
      fFilename := strFilename;
end;
//******************************************************************************
procedure TLogFile.write_message( strMessage: String );
var
  hdlFile: TextFile;
begin
  if self = nil then
    exit;

  if fFilename = '' then     // cant log no name
    exit;

  AssignFile( hdlFile, fFilename );
  if FileExists( fFilename ) then
    Append( hdlFile )
  else begin
    Rewrite( hdlFile );
    Writeln(hdlFile,'Log file for: '+ fFilename);
  end;
  if AddTimestamp then
    strMessage := FormatDateTime( fTimeFormat,  Now ) + ':  ' + strMessage;
  Writeln(hdlFile, strMessage);
  CloseFile(hdlFile);
end;
//******************************************************************************

end.
