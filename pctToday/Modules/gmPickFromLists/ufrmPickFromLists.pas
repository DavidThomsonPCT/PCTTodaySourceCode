unit ufrmPickFromLists;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, Data.Win.ADODB,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.AppEvnts, cxCurrencyEdit,
  cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, cxImageComboBox,
  JvCreateProcess, cxButtonEdit, System.UITypes;

type
  TfrmPickFromLists = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    tvPickFromLists: TcxGridDBTableView;
    lvPickFromLists: TcxGridLevel;
    grdPickFromLists: TcxGrid;
    qryPickfromLists: TADODataSet;
    dsPickFromLists: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    ToolButton3: TToolButton;
    btnNew: TToolButton;
    ToolButton2: TToolButton;
    tvPickFromListsID: TcxGridDBColumn;
    tvPickFromListsDescription: TcxGridDBColumn;
    tvPickFromListsExeName: TcxGridDBColumn;
    tvPickFromListsUsedIn: TcxGridDBColumn;
    tvPickFromListsActive: TcxGridDBColumn;
    PopupMenu1: TPopupMenu;
    Launch1: TMenuItem;
    JvCreateProcess: TJvCreateProcess;
    tvPickFromListsRunProgram: TcxGridDBColumn;
    RadioGroup1: TRadioGroup;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvPickFromListsDblClick(Sender: TObject);
    procedure tvPickFromListsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPickFromListsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnNewClick(Sender: TObject);
    procedure Launch1Click(Sender: TObject);
    procedure tvPickFromListsRunProgramPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure RadioGroup1Click(Sender: TObject);

  private
    { Private declarations }
    LOCAL_APP_FOLDER:   String;
    SHARED_APP_FOLDER:  String;
    SHARED_ROOT_FOLDER: String;
    procedure GetPickFromListsData;
    procedure ExecuteApp(sAppName, sPath: String);
    procedure GetLatestAppVersion(sSentAppName: String);
    procedure Launch(const sFile: string);
    function Authorized(const aUserID: String): boolean;
  public
    { Public declarations }
  end;

var
  frmPickFromLists: TfrmPickFromLists;

implementation

uses uGasBinder, udmPickFromLists, ufrmPickFromListsDEF, uGridOperations,
  ufrmProgress, udmGASBinder;

{$R *.dfm}

function TfrmPickFromLists.Authorized(const aUserID: String): boolean;
begin
  Result := True;
end;

procedure TfrmPickFromLists.btnNewClick(Sender: TObject);
var
  frmPickFromListsDEF : TfrmPickFromListsDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmPickFromListsDEF := TfrmPickFromListsDEF.Create(self);
  try
    frmPickFromListsDEF.ID := 0;
    frmPickFromListsDEF.UserID := gasBinder.UserID;
    frmPickFromListsDEF.ShowModal;
  finally
    frmPickFromListsDEF.Release;
    GetPickFromListsData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPickFromLists.ExecuteApp(sAppName, sPath: String);
var
  sCommandLine, sAppName1, sCurrDir: String;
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

    Application.ProcessMessages;
    frmProgress.Update;
  finally
    frmProgress.Close;
    FreeAndNil(frmProgress);
    AppLog.Msg := '  EXIT ExecuteApp';
  end;
end;

procedure TfrmPickFromLists.FormCreate(Sender: TObject);
begin
  FormRev := '0.0e';
  inherited;
  LOCAL_APP_FOLDER   := '.\modules\';
  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';
end;

procedure TfrmPickFromLists.FormShow(Sender: TObject);
begin
  inherited;
  RadioGroup1.ItemIndex := 0;
  SaveGridToRegistry(tvPickFromLists);
  GetPickFromListsData;
end;

procedure TfrmPickFromLists.GetLatestAppVersion(sSentAppName: String);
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
      MessageDlg('Cannot find a current version of ' + sAppName + '. Please notify IT',
                 mtError, [mbOK], 0);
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

  AppLog.Msg := '    Exit GetLatestAppVersion: [' + sSentAppName + ']';
end;

procedure TfrmPickFromLists.GetPickFromListsData;
begin
  qryPickFromLists.Close;
  qryPickFromLists.Open;
end;

procedure TfrmPickFromLists.Launch(const sFile: string);
begin
  Screen.Cursor := crHourGlass;

  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + gasBinder.UserID
     + ' AutoUpdate=True',
     ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

procedure TfrmPickFromLists.Launch1Click(Sender: TObject);
var
  iRecordID : integer;
  sExeName: String;
begin
  inherited;
  iRecordID := tvPickFromLists.Controller.SelectedRecords[0].RecordIndex;
  sExeName := VarToStr(tvPickFromLists.DataController.GetValue(iRecordID, tvPickFromListsExeName.Index));
  Launch(sExeName);
end;

procedure TfrmPickFromLists.RadioGroup1Click(Sender: TObject);
begin
  inherited;
  if RadioGroup1.ItemIndex = 1 then tvPickFromLists.FindPanel.Behavior := fcbSearch;
  if RadioGroup1.ItemIndex = 0 then tvPickFromLists.FindPanel.Behavior := fcbFilter;
end;

procedure TfrmPickFromLists.tvPickFromListsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmPickFromLists.tvPickFromListsDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID: String;
  frmPickFromListsDEF : TfrmPickFromListsDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  iRecordID := tvPickFromLists.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvPickFromLists.DataController.GetValue(iRecordID, tvPickFromListsID.Index));

  frmPickFromListsDEF := TfrmPickFromListsDEF.Create(self);
  try
    frmPickFromListsDEF.ID := StrToIntDef(sID,0);
    frmPickFromListsDEF.UserID := gasBinder.UserID;
    frmPickFromListsDEF.ShowModal;
  finally
    frmPickFromListsDEF.Release;
    GetPickFromListsData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPickFromLists.tvPickFromListsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvPickFromListsRunProgram then AAllow := True;
end;

procedure TfrmPickFromLists.tvPickFromListsRunProgramPropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
var
  iRecordID : integer;
  sExeName: String;
begin
  inherited;
  if not(Authorized(gasBinder.UserID)) then
    MessageDlg('Not Authorized to run this Program.', mtWarning, [mbOK], 0)
  else
  begin
    iRecordID := tvPickFromLists.Controller.SelectedRecords[0].RecordIndex;
    sExeName := VarToStr(tvPickFromLists.DataController.GetValue(iRecordID, tvPickFromListsExeName.Index));
    Launch(sExeName);
  end;
end;

end.




