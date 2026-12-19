unit ufrmExecReports;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxTextEdit, cxDBLookupComboBox, ADODB, JvCreateProcess,
  ImgList, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxControls, cxGridCustomView, cxGrid,
  PCTExpandAll, PCTCollapseAll, ToolWin, StrUtils, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges, System.UITypes,
  cxDataControllerConditionalFormattingRulesManagerDialog, System.ImageList,
  Vcl.StdCtrls, dxScrollbarAnnotations, Vcl.AppEvnts;

type
  TfrmExecReports = class(TPCTSecureForm)
    grdReports: TcxGrid;
    tvReports: TcxGridDBTableView;
    lvReports: TcxGridLevel;
    cxStyleRepository1: TcxStyleRepository;
    styOddRow: TcxStyle;
    imgList: TImageList;
    JvCreateProcess: TJvCreateProcess;
    dsReports: TDataSource;
    qryReports: TADODataSet;
    qryDepartment: TADODataSet;
    dsDepartment: TDataSource;
    tvReportsReportID: TcxGridDBColumn;
    tvReportsName: TcxGridDBColumn;
    tvReportsDeptID: TcxGridDBColumn;
    tvReportsGroupID: TcxGridDBColumn;
    tvReportsLinkToReport: TcxGridDBColumn;
    tvReportsRptEnabled: TcxGridDBColumn;
    tvReportsApplication: TcxGridDBColumn;
    tvReportsSortOrder: TcxGridDBColumn;
    styHeader: TcxStyle;
    Panel1: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton2: TToolButton;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    edtFind: TEdit;
    procedure tvReportsDblClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure GetLatestAppVersion(sSentAppName: String);
    procedure tvReportsEditing(Sender: TcxCustomGridTableView;
              AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure ExecuteApp(sAppName, sPath: String);
    procedure edtFindChange(Sender: TObject);
  private
    { Private declarations }
    FExecutiveReports: integer;
    procedure FilterReports(const aReport: String);
  public
    { Public declarations }
  end;

var
  frmExecReports: TfrmExecReports;
  LOCAL_APP_FOLDER:   ShortString;
  SHARED_APP_FOLDER:  ShortString;
  SHARED_ROOT_FOLDER: ShortString;

implementation

uses
  ufrmAbout, uVersioning, ugasBinder, pctUserClass, udmGasBinder,
  ufrmProgress, uAppLog, uAssocExec, udmExecReports;

{$R *.dfm}

procedure TfrmExecReports.FilterReports(const aReport: String);
begin
  if Length(aReport) > 0 then
  begin
    qryReports.Filter := 'Name LIKE '+QuotedStr('%'+aReport+'%');
    qryReports.Filtered := True;
  end
  else
  begin
    qryReports.Filtered := False;
    tvReports.DataController.GotoFirst;
  end;
   tvReports.DataController.Groups.FullExpand;
end;

procedure TfrmExecReports.FormCreate(Sender: TObject);
var
  I: integer;
begin
  FormRev := '1.3b';
  inherited;
  FExecutiveReports := 0;
  for I := 1 to System.ParamCount do
  begin
    if ContainsText(ParamStr(i),'Executive') then FExecutiveReports := 1;
  end;
end;

procedure TfrmExecReports.FormShow(Sender: TObject);
begin
  inherited;
  with qryReports do
  begin
    Close;
    qryDepartment.Close;
    qryDepartment.Open;

    qryReports.Close;
    qryReports.Parameters.ParamByName('ExecutiveReports').Value := FExecutiveReports;
    qryReports.Open;

  end;
  // set app server var
  LOCAL_APP_FOLDER   := '.\modules\';
  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';

  PCTExpandAll1.Click;
end;

procedure TfrmExecReports.tvReportsDblClick(Sender: TObject);
var
  sFile: String;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  sFile := tvReports.DataController.dataset.FieldValues['LinkToReport'];
  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True',
     ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

//-----------------------------------------------------------------------------
// execute an application... note sAppName must have full path if sPath is empty or null
// if sPath is empty, then application comes from the MyApps location.
// if sPath contains a value, then the application is a pctToday module.
//-----------------------------------------------------------------------------
procedure TfrmExecReports.edtFindChange(Sender: TObject);
begin
  inherited;
  FilterReports(edtFind.Text);
end;

procedure TfrmExecReports.ExecuteApp(sAppName, sPath: String);
var
  sAppName1, sCurrDir, sCommandLine: String;
begin
  try
    with frmProgress do
    begin
      frmProgress := TfrmProgress.Create(application);
      frmProgress.lblCaption.Caption := 'Executing... ';// + ExtractFilePath(sAppName);
      frmProgress.lblStatement.Caption := '';
      frmProgress.ProgressBar.Visible := false;
      frmProgress.btnCancel.Visible := False;
    end;    // with
    Application.ProcessMessages;

    // remove the application parameters
    if Pos('.exe',sAppName) > 0 then
      sAppName1:= LeftStr(sAppName, Pos('.exe', sAppName) + 3);

    sCurrDir := GetCurrentDir;
    ShowStatusMsg(sCurrDir);
    if (not FileExists(sAppName1)) then
    begin
      frmProgress.lblCaption.Caption:= 'Application not found!';
      frmProgress.lblStatement.Caption:= 'Getting latest version of ' + sAppName1;
      frmProgress.Show;
      GetLatestAppVersion(sAppName); //calls gasGUM, which will execute the app.
      exit;
    end;

    frmProgress.Update;
    Application.ProcessMessages;
    sCommandLine := sAppName;

    with JvCreateProcess do
    begin
      // execute the app
      frmProgress.Update;
      Application.ProcessMessages;
      CommandLine  := sCommandLine;
      CurrentDirectory := sPath;
      WaitForTerminate := False;
      Run;
      Application.ProcessMessages;
      frmProgress.Update;
    end; // with createprocess

    Application.ProcessMessages;
    frmProgress.Update;
  finally
    frmProgress.Close;
    FreeAndNil(frmProgress);
  end;  // try/except
end;


procedure TfrmExecReports.tvReportsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmExecReports.GetLatestAppVersion(sSentAppName: String);
var
  sAppName,
  sAppParams,
  sWorkingDirectory,
  sAppVer,
  sDBServer,
  sCommandLine: String;
  bWaitForTerminate: Boolean;
begin
  AppLog.Msg := '    Enter GetLatestAppVersion: [' + sSentAppName + ']';

  sAppParams:= 'AppParams="' + RightStr(sSentAppName, Length(sSentAppName) - Pos('.exe', sSentAppName) - 4) + '"';  //get parameter for app being called
  sAppName:= LeftStr(sSentAppName, Pos('.exe', sSentAppName) + 3);  //strip off parameters
  sWorkingDirectory:=  GetCurrentDir; //ExtractFileDir(sAppName);
  sWorkingDirectory := 'C:\pcttoday\modules';
  if pos('.\', sWorkingDirectory) = 1 then begin
    sWorkingDirectory:= RightStr(sWorkingDirectory, Length(sWorkingDirectory) - 2);
    sWorkingDirectory:= ExtractFilePath(Application.ExeName) + sWorkingDirectory;
  end;

  sAppName:= ExtractFileName(sAppName);                                          //strip off any blanks
  sDBServer:= 'dbServer=' + dmgasBinder.sServer;
  AppLog.Msg := '    Searching for Active App: ' + sAppName;
  with dmGASBinder.qrySearch3 do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM gasApps WHERE AppID = ''' + sAppName + ''' AND Active = 1');
    Open;
    if not Eof then begin
      sAppVer:= FieldByName('CurrentVersion').AsString;
      AppLog.Msg := '    APP Version FOUND';
    end else begin
      MessageDlg('Cannot find a current version of ' + sAppName + '. Please notify IT',
                 mtError, [mbOK], 0);
      AppLog.Msg := '      Could not find an active version of ' + sAppName;
      AppLog.Msg := '    Exit GetLatestAppVersion: [' + sSentAppName + ']';
      exit;
    end;
  end;    // with

  sCommandLine := SHARED_APP_FOLDER + 'gasGUM.EXE AppID=' + sAppName + //debug
                    ' AppVer=' + sAppVer + ' AppDir=' + sWorkingDirectory +
                    ' AutoUpdate=True ' + sDBServer + ' ' + sAppParams;
  AppLog.Msg := 'CommandLine = ' + sCommandLine;
  Applog.Msg := 'Current Directory = ' + GetCurrentDir;
  Applog.Msg := '    Working Directory = ' + sWorkingDirectory;
  Applog.Msg := 'Calling gasGUM: ' + sCommandline;

  with JvCreateProcess do begin
    CommandLine:= sCommandLine;
    CurrentDirectory:= '';
    bWaitForTerminate:= WaitForTerminate;  //save last wait state
    WaitForTerminate:= True;
    Run;
    while state = psWaiting do begin
      Sleep(100);
      Application.ProcessMessages;
    end;    // while
    WaitForTerminate:= bWaitForTerminate;  //restore previous wait state.
  end;    // with

  AppLog.Msg := '    Exit GetLatestAppVersion: [' + sSentAppName + ']';
end;


end.
