unit ufrmGUM;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxLabel, cxControls, cxContainer, cxEdit, cxProgressBar,
  cxDBProgressBar, StdCtrls, Buttons, ComCtrls, SsBase, StFileOp,
  uAppLog, JvComponent, JvSearchFiles, JvComponentBase, JvCreateProcess,
  dxSkinsCore, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, System.IOUtils,
  System.UITypes, dxUIAClasses, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmGum = class(TForm)
    RichEdit1: TRichEdit;
    btnOk: TBitBtn;
    lblPerformingStep: TcxLabel;
    lblRunningStep: TcxLabel;
    StFileOp: TStFileOperation;
    btnUpdate: TBitBtn;
    FileSearch: TJvSearchFiles;
    JvCreateProcess1: TJvCreateProcess;
    qryVersion: TFDQuery;
    procedure btnOkClick(Sender: TObject);
    procedure btnUpdateClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
    { Private declarations }
    sAppID,
    sAppVer,
    sAppDir,
    sAppParams: String;
    AppLog: TLogFile;
    FormRev: String;
    function KillApp : boolean;
  public
    { Public declarations }
    AutoExecute: Boolean;     // if True, automatically execute and close
    UpdateAppID: String;      // AppID of application to update
    UpdateFileList: String;   // Filename of file that contains update info
  end;

var  frmGum: TfrmGum;

implementation

uses
  udmGasBinder, uFindProcess, StrUtils, uVersioning, udmgasGUM;

{$R *.dfm}

procedure TfrmGum.FormCreate(Sender: TObject);
var
  sRootFolder,sParamStr: String;
  I: Integer;
begin
  if AppLog = nil then AppLog := TLogFile.Create(Application);
//  AppLog:= TLogFile.Create(self);
  AppLog.Msg := ' ENTER frmGum.FormCreate';
  sAppID     := dmGASBinder.GetAppParamValue('AppID');
  sAppVer    := dmGASBinder.GetAppParamValue('AppVer');
  sAppDir    := dmGASBinder.GetAppParamValue('AppDir');
  sAppParams := dmGASBinder.GetAppParamValue('AppParams');

//  if (sAppDir <> '') and (sAppID <> '') then
//  begin
//    sRootFolder:= sAppDir;
//    if sRootFolder[Length(sRootFolder)] <> '\' then sRootFolder:= sRootFolder + '\';
//    sRootFolder:= sRootFolder + 'LogFiles\';// + ChangeFileExt(sAppID, '.log');
//    AppLog.strRootFolder:= sRootFolder;
//    sRootFolder:= sRootFolder + ChangeFileExt(sAppID, '.log');
//    AppLog.FileName:= sRootFolder;
//  end;

  FormRev := '1.75';  // DD:4/15/07

  AppLog.Msg:= '***************************************************************';
  AppLog.Msg:= '          UPDATING APPLICATION TO VERSION ' + sAppVer;
  Applog.Msg:= '              BEGIN GUM LOG...';
  AppLog.Msg:= '***************************************************************';
  AppLog.Msg:= '  ENTER  frmGum.Create ('+ FormRev + ')';
  sParamStr:= '';
  for I := 1 to ParamCount do
    sParamStr:= sParamStr + ParamStr(I) + ' ';
  AppLog.Msg:= '    ParamStr = ' + Trim(sParamStr);
  AppLog.Msg:= '    sAppID = ' + sAppID;
  AppLog.Msg:= '    sAppVer = ' + sAppVer;
  AppLog.Msg:= '    sAppDir = ' + sAppDir;
  AppLog.Msg:= '    sAppParams = ' + sAppParams;
  // create form
  Caption := Caption + ' [' + FormRev + ']';
  AppLog.Msg := ' EXIT  frmGum.Create (FormRev ' + FormRev + ')';
end;

procedure TfrmGum.FormDestroy(Sender: TObject);
begin
  AppLog.Msg:= '***************************************************************';
  AppLog.Msg:= '                    END GUM LOG';
  AppLog.Msg:= '***************************************************************';
end;

procedure TfrmGum.FormShow(Sender: TObject);
begin
  AppLog.Msg := ' ENTER FormShow';
  // if there is not a cmd line parameter for
  // AutoUpdate then enter manual execution
  if dmGasBinder.GetAppParamValue('AutoUpdate') = 'True' then
    AutoExecute := True;  // automatically run

   //Terminate app: remove the from the windows task list & release file lock
  if not KillApp then
  begin
    MessageDlg('Unable to terminate ' + sAppID + '.' + #10#13 + 'Please call the help desk at ext 265 for assistance.', mtError, [mbOK], 0);
    Application.Terminate;
  end;
  //Sleep(3000);
  if AutoExecute then
    btnUpdateClick(Self);  // this makes it run automatically.
  AppLog.Msg := ' EXIT FormShow';
end;

procedure TfrmGum.btnOkClick(Sender: TObject);
var
  sCommandLine: String;
  sDir: String;
begin
  AppLog.Msg := ' ENTER btnOKClick';
  //show update info file here...
  sDir:= sAppDir;
  if sDir[Length(sDir)] <> '\' then sDir:= sDir + '\';
  //re-launch updated app.
  AppLog.Msg := '   Re-Launching ' + sAppID;

  sCommandLine:= sDir + sAppID + ' ' + sAppParams;
  AppLog.Msg:= '    CommandLine = ' + sCommandLine;
  with JvCreateProcess1 do
  begin
    JvCreateProcess1.Commandline  := sCommandLine;
    JvCreateProcess1.WaitForTerminate := False; // no need to wait for the updated app to terminate
    JvCreateProcess1.Run;  // restart updated application.
  end;

  AppLog.Msg := ' EXIT btnOKClick';
  Close;
end;

{ TODO -cenhancement : Break this out so the filelist is generic.  parametize it and get filenames. }
procedure TfrmGum.btnUpdateClick(Sender: TObject);
var
  i: Integer;
  sDebug: string;
  sFileName: String;
begin
  AppLog.Msg := ' ENTER btnUpdateClick';
  btnUpdate.SendToBack;

//  var sSQL :=
//    'SELECT * FROM gasGUM '+
//    'WHERE AppID = ''' + sAppID + ''' AND AppVer = ''' +
//      sAppVer + ''''{ AND Date_Offline IS NULL}+ ' ORDER BY AppVer DESC';
//  dmgasGUM.qrySearch.Close;
//  dmgasGUM.qrySearch.SQL.Clear;
//  dmgasGUM.qrySearch.SQL.Add(sSQL);
//  dmgasGUM.qrySearch.Open;

  qryVersion.Close;
  qryVersion.ParamByName('AppID').AsString := sAppID;
  qryVersion.ParamByName('AppVer').AsString := sAppVer;
  qryVersion.Open();


  if qryVersion.Eof then
  begin    //no update info found, can't update.
    MessageDlg('Update information for this application is missing.  Please notify IT.',
              mtError, [mbOK], 0);
    AppLog.Msg:= '    Update information not available, shutting down GUM.';
    Application.Terminate;
    exit;
  end;
  AppLog.Msg:= '    Update info found.  Path = ' + qryVersion.FieldByName('UpdatePath').AsString;

  //okay, have update information, load up the file search to insure there
  // are files to transfer
  with FileSearch do
  begin
    RootDirectory := ExtractFileDir(qryVersion.FieldByName('UpdatePath').AsString);
    if ContainsText(GetEnvironmentVariable('userdomain'),'PCTINTERNAL') then
    else
      RootDirectory :=  StringReplace(RootDirectory,'pct-fs1','Perseus.pds.local',[]);
     FileParams.FileMasks.Clear;
    FileParams.FileMasks.Add(ChangeFileExt(sAppID, '.*'));
    Search;
    AppLog.Msg := '   Search Complete, Files found ' + IntToStr(FileSearch.Files.Count);
  end;    // with

  if FileSearch.Files.Count = 0 then
  begin
    MessageDlg('No files found in the update directory for this application.',
              mtError, [mbOK], 0);
    Applog.Msg:= '    No files found in the update directory for this application.  Terminating GUM.';
    Application.Terminate;
    exit;
  end;

  lblRunningStep.Caption:= 'Updating ' + sAppID;
  AppLog.Msg := '   Updating ' + sAppID + '...';
  AppLog.Msg := '   Destination ' + sAppDir + '...';

  with StFileOp do
  begin
    Destination:= sAppDir;
    SourceFiles.Clear;
    AppLog.Msg := 'Adding files to copy...';
    for I := 0 to FileSearch.Files.Count - 1 do
    begin
      if ContainsText(GetEnvironmentVariable('userdomain'),'PCTINTERNAL') then
        SourceFiles.Add(FileSearch.Files[I])
      else
        SourceFiles.Add(StringReplace(FileSearch.Files[I],'pct-fs1','Perseus.pds.local',[]));

      if FileExists(FileSearch.Files[I]) then
      begin
        sFileName := ExtractFileName(FileSearch.Files[I]);
        TFile.Copy(FileSearch.Files[I], Destination+'\'+sFileName, True);
      end;

      AppLog.Msg :='    ' + FileSearch.Files[i];

    end;    // for
    ConfirmFiles := True;
    {if not Execute then begin  //execute always returns false - even when successfull.
      MessageDlg('Unable to move files'+#13+#10+'Please call the help desk at ext 265 for support.', mtError, [mbOK], 0);
      AppLog.Msg:= '    Unable to move files.  Teminating GUM';
      Application.Terminate;
    end; }
//    Execute;

    AppLog.Msg := '   stFileOp.Executed...';
  end;    // with

  AppLog.Msg := '   Checking Versions for successful update...(AppDir[' + sAppDir + '] AppID[' + sAppID +'])';
  sDebug := '   Checking Versions for successful update...(AppDir[' + sAppDir + '] AppID[' + sAppID +'])';
  AppLog.Msg := '   Versions ' + ExtractEXEVersion(sAppDir + '\' + sAppID) + ' // sAppVer';
  if ExtractEXEVersion(sAppDir + '\' + sAppID) <> sAppVer then
  begin
    MessageBox(0, '                  Update was not successfull.  '+#13+#10+'Please call the help desk at extension 265 for assistance.', 'GUM Error', MB_ICONSTOP or MB_OK);
    Application.Terminate;
    exit;
  end;

  RichEdit1.Lines.Clear;
  RichEdit1.Lines.Add('Update Complete.');
  AppLog.Msg:= '   Update Complete.';

  lblRunningStep.Caption := 'DONE !!!';
  btnOk.BringToFront;
  btnOk.Visible := True;

  if AutoExecute then begin
    btnOKClick(Self);
  end;
  AppLog.Msg := ' EXIT btnUpdateClick';
end;

function TfrmGum.KillApp : boolean;
var
  wordAPPID, wLastErrorCode: Word;
  I: Integer;
begin
  AppLog.Msg:= '  Enter KillApp';
  Result:= False;
  I:= 0;
  try
    if FindProcess(sAppID,wordAPPID) then
    begin
      AppLog.Msg:= '    Found Process';
      if KillProcess(wordAPPID) then
        AppLog.Msg:= '    Sent kill command...'
      else
      begin
        while True do
        begin
          inc(I);
          if I > 10 then
          begin
            Applog.Msg:= '    Unable to kill process.';
            wLastErrorCode := GetLastError();
            Applog.Msg:= '    Last Error Code ='+IntToStr(wlastErrorCode);
            exit;
          end;
          if KillProcess(wordAPPID) then break;
          Sleep(100);
        end;
      end;
    end
    else
      Applog.Msg:= '    Process not found.';

    I:= 0;
    while FindProcess(sAppID, wordAPPID) do
    begin
      inc(I);
      if I > 10 then
      begin
        AppLog.Msg:= '    Timed out waiting for process to terminate.';
        break;
      end;
      AppLog.Msg:= '    Waiting for process to die...';
      Sleep(1000);  //1 second.
      Application.ProcessMessages;
    end;

    Result := not FindProcess(sAppID,wordAPPID);
    AppLog.Msg:= '  Exit KillApp.  Result = ' + BoolToStr(Result, True);
  except on E: Exception do Result:= False;
  end;
end;

end.


