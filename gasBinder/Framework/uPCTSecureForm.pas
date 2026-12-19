(******************************************************************************
* upctSecureForm: gasBinder enabled TForm.
* Encapsulates gasBinder security at the form level.  Inherit this form to create
* forms that are gasBinder enabled.
* 6/28/05: Created by Dennis Dean 1998..2009
* NOTES:
*
******************************************************************************)
unit uPCTSecureForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, stdctrls, ComCtrls, JvExControls, JvComponent, JvGradient, Menus,
  DB, uAppMesg, ExtCtrls, uAppLog, JvComponentBase, JvSystemPopup, JvMenus,
  Vcl.AppEvnts, JvCreateProcess, System.IOUtils, System.Types, Winapi.ShellAPI,
  Data.Win.ADODB, System.UITypes, JvExExtCtrls, JvExtComponent;

const
  pctFORM_REVISION_NUMBER = '?.?';  // Default version number - DO NOT CHANGE!

type
  TpctSecureForm = class(TForm)
    pctSecureStatusBar: TStatusBar;
    mnuSystem: TJvSystemPopup;
    popmnuSystem: TJvPopupMenu;
    mitmAbout: TMenuItem;
    tmrCheckUpdate: TTimer;
    ApplicationEvents: TApplicationEvents;
    mitmPurposeProcess: TMenuItem;
    mitmAppChangeHistory: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormResize(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure mitmAboutClick(Sender: TObject);
    procedure tmrCheckUpdateTimer(Sender: TObject);
    procedure ApplicationEventsShortCut(var Msg: TWMKey; var Handled: Boolean);
    procedure mitmPurposeProcessClick(Sender: TObject);
    procedure mitmAppChangeHistoryClick(Sender: TObject);
  private
    fFormAttr: WideString;      // DEPRECATED: SUID removed; kept so existing DFMs still load
    fFormRev: String;
    fFormAvailable: Boolean;
    FNewVersionCount: integer;
    LOCAL_APP_FOLDER:   String;
    SHARED_APP_FOLDER:  String;
    SHARED_ROOT_FOLDER: String;
    FByPassSUID: boolean;       // DEPRECATED: SUID removed; kept so existing DFMs still load
    procedure SetNewVersionCount(const Value: integer);
    procedure ExecuteApp(const sAppName, sPath: String);
    function HasAppDocs(const aAppName: String): boolean;
  protected
    AppLog: TLogFile;
    procedure SetFormAttr(FormAttr: WideString);
    procedure SetFormRev(FormRev: String);
  public
    { Public declarations }
    Constructor Create(AOwner: TComponent); override;
    procedure ShowStatusMsg(sMsg: String);
    procedure GetLatestAppVersion(sSentAppName: String);
  published
    property FormAttr: WideString read fFormAttr write SetFormAttr;   // DEPRECATED, no effect
    property FormRev: String read fFormRev write SetFormRev;
    property FormAvailable: Boolean read fFormAvailable write fFormAvailable Default True;   // DEPRECATED, no effect
    property NewVersionCount: integer read FNewVersionCount write SetNewVersionCount;
    property ByPassSUID: boolean read FByPassSUID write FByPassSUID;   // DEPRECATED, no effect
end;

var
  PCTSecureForm: TPCTSecureForm;


implementation

uses
  ugasBinder, udmgasBinder, ufrmLogin, ufrmProgress, ufrmAbout,
  ufrmAppException, uVersioning, StrUtils;

{$R *.dfm}


//*****************************************************************************
// custom FormCreate
// PARAMETERS: Sender
//
// BY: Dennis Dean 9/28/05
// NOTES:
//------------------------------------------------------------------------------
procedure TPCTSecureForm.FormCreate(Sender: TObject);
var
    strVer: String;
begin
  inherited;

  // start up the logfile for this form
  if AppLog = nil then AppLog := TLogFile.Create(Application);
  AppLog.msg := 'ENTER pctSecureForm Create: ' + self.Caption;

  AppLog.msg := 'Loading global exception handler.';
  Application.OnException := frmAppExceptionHandler.AppException;

  // start up the form
  SetFormRev(FormRev);
  Self.Caption := '  ' + Self.Caption + ' (Rev: ' + fFormRev + ')';

  // application registration / current-version check (runs once per session).
  // Component-level SUID security has been removed: no per-component scan.
  gasBinder.CheckApplication;

  // display captions and status bar info
  pctSecureStatusBar.Panels[0].Text := 'User ID: ' + gasBinder.UserID;
  strVer := UpperCase(dmgasBinder.sServer);
  if strVer = 'PCTSQL1\PCTSQL1' then
    strVer := 'PctSql1';
  pctSecureStatusBar.Panels[2].Text := 'gasBinder Ver:' + gasBinder.Version + ' Srvr:' + strVer ;

  // set automatic update checking...
  tmrCheckUpdate.Enabled := False;
  if not(dmGAsBinder.GASBinderPrefs.Active) then dmGAsBinder.GASBinderPrefs.Open;
  tmrCheckUpdate.Interval := dmGasBinder.GASBinderPrefs.FieldByName('UpdateTimerInterval').AsInteger;  // 600000 default 10 minutes
  tmrCheckUpdate.Enabled := True;
  AppLog.Msg := ' Update timer interval set to: ' + dmGasBinder.GASBinderPrefs.FieldByName('UpdateTimerInterval').AsString;
  AppLog.Msg := '  Form loaded successfully';

  mitmAppChangeHistory.Enabled :=
    HasAppDocs(Copy(ExtractFileName(Application.ExeName),1,Length(ExtractFileName(Application.ExeName))-4));

  LOCAL_APP_FOLDER   := '.\modules\';
  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';
end;


//*****************************************************************************
// FormShow
// PARAMETERS: Sender
//
// BY: Dennis Dean 9/28/05
// NOTES:
//------------------------------------------------------------------------------
procedure TpctSecureForm.FormShow(Sender: TObject);
begin
  dmGASBinder.AuditApp(ExtractFileName(Application.ExeName),gasBinder.UserID);
end;


//*****************************************************************************
// Show a message on StatusBar, panel 1
// PARAMETERS: Sender
//
// BY: Dennis Dean 2/24/06
// NOTES:
//------------------------------------------------------------------------------
procedure TpctSecureForm.ShowStatusMsg(sMsg: String);
begin
  with pctSecureStatusBar do begin
    Panels[1].Text := sMsg;
    Refresh;
  end;    // with

end;

//*****************************************************************************
// Check to see if an update is available for this application
// PARAMETERS: FormAttr: a wide string
//
// BY: Dennis Dean 11/05/07
// NOTES:
//------------------------------------------------------------------------------
procedure TpctSecureForm.tmrCheckUpdateTimer(Sender: TObject);
var
  sStr: String;
begin
  sStr := pctSecureStatusBar.Panels[1].Text;
  Inc(FNewVersionCount);
  ShowStatusMsg('Checking for updates...');
  pctSecureStatusBar.Panels[0].Text :=
    'User ID: ' + gasBinder.UserID + '('+IntToStr(FNewVersionCount)+')';

  CheckForUpdate;
  tmrCheckUpdate.Enabled := True;
  ShowStatusMsg(sStr);
  // read in interval value realtime so takes effect immediately after check.
  tmrCheckUpdate.Enabled := False;
  if not(dmGasBinder.GASBinderPrefs.Active) then dmGasBinder.GASBinderPrefs.Open;
  tmrCheckUpdate.Interval := dmGasBinder.GASBinderPrefs.FieldByName('UpdateTimerInterval').AsInteger;  // 600000 default 10 minutes
  tmrCheckUpdate.Enabled := True;
end;

//*****************************************************************************
// FormAttr setter. DEPRECATED: SUID security removed, value is ignored.
// PARAMETERS: FormAttr: a wide string
//
// BY: Dennis Dean 9/28/05
// NOTES:
//------------------------------------------------------------------------------
procedure TPCTSecureForm.SetFormAttr(FormAttr: WideString);
begin
  fFormAttr := FormAttr;
end;

//*****************************************************************************
// Set Form Revision
// PARAMETERS:
//
// BY: Dennis Dean 9/28/05
// NOTES:
//------------------------------------------------------------------------------
procedure TPCTSecureForm.SetFormRev(FormRev: String);
begin
  fFormRev := FormRev;
end;


procedure TpctSecureForm.SetNewVersionCount(const Value: integer);
begin
  FNewVersionCount := Value;
end;

//*****************************************************************************
// FormClose
// PARAMETERS: Sender, Action
//
// BY: Dennis Dean 9/28/05
// NOTES:
//------------------------------------------------------------------------------
procedure TPCTSecureForm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Applog.Msg := '  Closing form: ' + self.caption;
//  Action := caFree;      // LET APPLICATION DO THIS
  Application.ProcessMessages;
end;


//*****************************************************************************
// custom FormResize
// PARAMETERS: Sender
//
// BY: Dennis Dean 9/28/05
// NOTES:
//------------------------------------------------------------------------------
procedure TPCTSecureForm.FormResize(Sender: TObject);
begin
  // resize the various status panels
  with pctSecureStatusBar do
    Panels[1].Width := Self.Width - (Panels[0].Width + Panels[2].Width);
end;

//*****************************************************************************
// menu item About click
// PARAMETERS: Sender
//
// BY: Dennis Dean 4/1/05
// NOTES:
//------------------------------------------------------------------------------
procedure TpctSecureForm.mitmAboutClick(Sender: TObject);
begin
  with frmAbout do
  begin
    frmAbout := TfrmAbout.Create(Self);
    frmAbout.lblApplicationName.Caption := ExtractFileName(Application.ExeName);
    frmAbout.lblVersion.Caption := 'Version: ' + ExtractEXEVersion; // application version
    AppID := Copy(ExtractFileName(Application.ExeName),1,Length(ExtractFileName(Application.ExeName))-4);
    FormID := Self.Name;
    UserID := gasBinder.UserID;
    ShowModal;
  end;    // with
end;

procedure TpctSecureForm.mitmAppChangeHistoryClick(Sender: TObject);
begin
  ShellExecute(
    Handle, 'open', PChar(gasBinder.AppDocs +
      Copy(ExtractFileName(Application.ExeName),1,Length(ExtractFileName(Application.ExeName))-4)), nil, nil, SW_SHOWNORMAL);
end;

procedure TpctSecureForm.mitmPurposeProcessClick(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  ExecuteApp(
    'gmPurposeProcess.exe Key=pctToday '+
    ' User=' + gasBinder.UserID+
    ' AppID='+ExtractFileName(Application.ExeName)+
    ' FormID='+Screen.ActiveForm.Name,
      ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

{end: uPCTSecureForm.pas}


procedure TpctSecureForm.GetLatestAppVersion(sSentAppName: String);
var
  sAppName,
  sAppParams,
  sWorkingDirectory,
  sAppVer,
  sDBServer,
  sCommandLine: String;
  bWaitForTerminate: Boolean;
  JVCreateProcess : TJVCreateProcess;
begin
  AppLog.Msg := '    Enter GetLatestAppVersion: [' + sSentAppName + ']';

  sAppParams:= 'AppParams="' + RightStr(sSentAppName, Length(sSentAppName) - Pos('.exe', sSentAppName) - 4) + '"';
  sAppName:= LeftStr(sSentAppName, Pos('.exe', sSentAppName) + 3);
  sWorkingDirectory:=  GetCurrentDir;
  sWorkingDirectory := 'C:\pcttoday\modules';
  if pos('.\', sWorkingDirectory) = 1 then
  begin
    sWorkingDirectory:= RightStr(sWorkingDirectory, Length(sWorkingDirectory) - 2);
    sWorkingDirectory:= ExtractFilePath(Application.ExeName) + sWorkingDirectory;
  end;

  sAppName:= ExtractFileName(sAppName);
  sDBServer:= 'dbServer=' + dmgasBinder.sServer;
  AppLog.Msg := '    Searching for Active App: ' + sAppName;
  with dmGASBinder.qrySearch3 do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM gasApps WHERE AppID = ''' + sAppName + ''' AND Active = 1');
    Open;
    if not Eof then
    begin
      sAppVer:= FieldByName('CurrentVersion').AsString;
      AppLog.Msg := '    APP Version FOUND';
    end
    else
    begin
      MessageDlg('Cannot find a current version of ' + sAppName + '. Please notify IT', mtError, [mbOK], 0);
      AppLog.Msg := '      Could not find an active version of ' + sAppName;
      AppLog.Msg := '    Exit GetLatestAppVersion: [' + sSentAppName + ']';
      exit;
    end;
  end;

  sCommandLine :=
    SHARED_APP_FOLDER + 'gasGUM.EXE AppID=' + sAppName +
      ' AppVer=' + sAppVer + ' AppDir=' + sWorkingDirectory +
      ' AutoUpdate=True ' + sDBServer + ' ' + sAppParams;

  AppLog.Msg := 'CommandLine = ' + sCommandLine;
  Applog.Msg := 'Current Directory = ' + GetCurrentDir;
  Applog.Msg := '    Working Directory = ' + sWorkingDirectory;
  Applog.Msg := 'Calling gasGUM: ' + sCommandline;

  JVCreateProcess := TJVCreateProcess.Create(self);
  with JvCreateProcess do
  begin
    CommandLine:= sCommandLine;
    CurrentDirectory:= '';
    bWaitForTerminate:= WaitForTerminate;
    WaitForTerminate:= True;
    Run;
    while state = psWaiting do
    begin
      Sleep(100);
      Application.ProcessMessages;
    end;
    WaitForTerminate:= bWaitForTerminate;
  end;
  JVCreateProcess.Free;

  AppLog.Msg := '    Exit GetLatestAppVersion: [' + sSentAppName + ']';
end;

function TpctSecureForm.HasAppDocs(const aAppName: String): boolean;
var
  LList: TStringDynArray;
  LSearchOption: TSearchOption;
begin
  Result := False;
  LSearchOption := TSearchOption.soTopDirectoryOnly;
  if DirectoryExists(gasBinder.AppDocs +aAppName) then
  begin
    LList := TDirectory.GetFiles(gasBinder.AppDocs +aAppName+'\', '*.*', LSearchOption);
    Result := Length(LLIST) > 0;
  end;
end;


procedure TpctSecureForm.ApplicationEventsShortCut(var Msg: TWMKey;
  var Handled: Boolean);
begin
  if (Msg.CharCode = 78) and
    (GetKeyState(VK_SHIFT) < 0) and
      (GetKeyState(VK_CONTROL) < 0) then
  begin
    Screen.Cursor := crHourGlass;
    ExecuteApp(
      'gmAppNotes.exe Key=pctToday '+
      ' User=' + gasBinder.UserID+
      ' AppID='+ExtractFileName(Application.ExeName)+
      ' FormID='+Screen.ActiveForm.Name,
     ExtractFilePath(Application.exename));
    Screen.Cursor := crDefault;
  end;
end;

Constructor TpctSecureFOrm.Create(AOwner: TComponent);
begin
  FormAvailable:= True;
  inherited Create(AOwner);
end;

procedure TpctSecureForm.ExecuteApp(const sAppName, sPath: String);
var
  sCommandLine, sAppName1, sCurrDir: String;
  JVCreateProcess: TJVCreateProcess;
begin
  try
    AppLog.Msg := '  Enter Execute App: [' + sAppName+', '+ sPath + ']';

    with frmProgress do
    begin
      frmProgress := TfrmProgress.Create(application);
      frmProgress.lblCaption.Caption := 'Executing... ';
      frmProgress.lblStatement.Caption := '';
      frmProgress.ProgressBar.Visible := false;
      frmProgress.btnCancel.Visible := False;
      frmProgress.Update;
      AppLog.Msg := 'Executing: ' + sAppName;
    end;
    Application.ProcessMessages;

    if Pos('.exe',sAppName) > 0 then
      sAppName1:= LeftStr(sAppName, Pos('.exe', sAppName) + 3);

    sCurrDir := GetCurrentDir;
    ShowStatusMsg(sCurrDir);
    if (not FileExists(sAppName1)) then
    begin
      frmProgress.lblCaption.Caption:= 'Application not found!';
      frmProgress.lblStatement.Caption:= 'Getting latest version of ' + sAppName1;
      frmProgress.Show;
      GetLatestAppVersion(sAppName);
      AppLog.Msg := '  Update required for ' + ExtractFileName(sAppName1);
      exit;
    end;
    frmProgress.Update;
    Application.ProcessMessages;
    sCommandLine := sAppName;

    JVCreateProcess := TJVCreateProcess.Create(Self);
    with jvCreateProcess do
    begin
      frmProgress.Update;
      Application.ProcessMessages;
      AppLog.Msg := '  Executing: ['+ sCommandLine + ']';
      Commandline  := sCommandLine;
      CurrentDirectory := sPath;
      WaitForTerminate := False;
      Run;
      Application.ProcessMessages;
      frmProgress.Update;
    end;
    JVCreateProcess.Free;

    Application.ProcessMessages;
    frmProgress.Update;
  finally
    frmProgress.Close;
    FreeAndNil(frmProgress);
    AppLog.Msg := '  EXIT ExecuteApp';
  end;
end;

end.
