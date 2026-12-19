unit ufrmProjectSetup;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, PCTPageSetup, PCTPrintPreview, PCTPrint,
  PCTResetGrid, Vcl.ComCtrls, PCTRefreshButton, Vcl.ToolWin, Vcl.ExtCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxTextEdit, cxCurrencyEdit, Vcl.StdCtrls, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  Vcl.Menus, System.UITypes, dxPScxDBEditorLnks, dxPSTextLnk, cxCalendar,
  cxHyperLinkEdit, dxUIAClasses, System.StrUtils, JvComponentBase,
  JvCreateProcess, PCTExpandAll, PCTCollapseAll;

type
  TfrmProjectSetup = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    ToolButton3: TToolButton;
    btnNew: TToolButton;
    ToolButton2: TToolButton;
    qryProjects: TFDQuery;
    dsProjects: TDataSource;
    grdProjects: TcxGrid;
    tvProjects: TcxGridDBTableView;
    tvProjectsID: TcxGridDBColumn;
    tvProjectsBuilderID: TcxGridDBColumn;
    tvProjectsBuilderName: TcxGridDBColumn;
    tvProjectsProjectName: TcxGridDBColumn;
    lvProjects: TcxGridLevel;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    pmDeleteProject: TPopupMenu;
    DeleteProject1: TMenuItem;
    cmdDeleteProject: TFDCommand;
    tvProjectsJobsNotShippedCount: TcxGridDBColumn;
    tvProjectsLocation: TcxGridDBColumn;
    tvProjectsPlanCount: TcxGridDBColumn;
    tvProjectsLatestAmendmentCount: TcxGridDBColumn;
    tvProjectsProjectType: TcxGridDBColumn;
    tvProjectsStatus: TcxGridDBColumn;
    tvProjectsProjectFolderLink: TcxGridDBColumn;
    tvProjectsMarketingName: TcxGridDBColumn;
    tvProjectsArchitecturalCount: TcxGridDBColumn;
    tvProjectsCabinetOptionsCount: TcxGridDBColumn;
    JvCreateProcess1: TJvCreateProcess;
    tvProjectsPackagesCount: TcxGridDBColumn;
    tvProjectsOptionProgram: TcxGridDBColumn;
    tvProjectsManagedSelfManaged: TcxGridDBColumn;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    CompanyOptions1: TMenuItem;
    BuilderOptionProgram1: TMenuItem;
    tvProjectsStage: TcxGridDBColumn;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    tvProjectsJobNum: TcxGridDBColumn;
    tvProjectsJobsAssignedCount: TcxGridDBColumn;
    SiteConcernsCategories1: TMenuItem;
    NoSiteConcernsReq1: TMenuItem;
    PopupMenu1: TPopupMenu;
    ProjectNoSiteConcernsRequired1: TMenuItem;
    Reports1: TMenuItem;
    ProjectSiteConcernsNotRequired1: TMenuItem;
    tvProjectsNoConcernsCount: TcxGridDBColumn;
    NoSalesIssuesReq1: TMenuItem;
    NoSalesIssuesReq2: TMenuItem;
    tvProjectsNoIssuesCount: TcxGridDBColumn;
    ProjectSalesIssuesNotRequired1: TMenuItem;
    SiteConcernsTypes1: TMenuItem;
    tvProjectsJobBillingProfile: TcxGridDBColumn;
    tvProjectsWorkorderBillingProfile: TcxGridDBColumn;
    tvProjectsBuilderProjectID: TcxGridDBColumn;
    procedure tvProjectsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvProjectsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
    procedure DeleteProject1Click(Sender: TObject);
    procedure tvProjectsDblClick(Sender: TObject);
    procedure btnNewClick(Sender: TObject);
    procedure CompanyOptions1Click(Sender: TObject);
    procedure BuilderOptionProgram1Click(Sender: TObject);
    procedure SiteConcernsCategories1Click(Sender: TObject);
    procedure NoSiteConcernsReq1Click(Sender: TObject);
    procedure ProjectNoSiteConcernsRequired1Click(Sender: TObject);
    procedure ProjectSiteConcernsNotRequired1Click(Sender: TObject);
    procedure NoSalesIssuesReq1Click(Sender: TObject);
    procedure NoSalesIssuesReq2Click(Sender: TObject);
    procedure ProjectSalesIssuesNotRequired1Click(Sender: TObject);
    procedure SiteConcernsTypes1Click(Sender: TObject);
  private
    FUserID: String;
    procedure ExecuteApp(sAppName, sPath: String);
    procedure GetLatestAppVersion(sSentAppName: String);
    procedure LaunchReports(const sFile: string);
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write FUserID;
  end;

var
  frmProjectSetup: TfrmProjectSetup;
  LOCAL_APP_FOLDER:   String;
  SHARED_APP_FOLDER:  String;
  SHARED_ROOT_FOLDER: String;

implementation

{$R *.dfm}

uses udmProjectTimeline, ufrmProjectPlansAmendments, uGridOperations,
  ufrmProgress, udmGASBinder, ufrmConcernCategoriesDEF, ufrmNoConcernsDEF,
  ufrmProjectNoConcerns, ufrmProjectNoConcernsReport, ufrmNoIssuesDEF,
  ufrmProjectNoIssues, ufrmProjectNoIssuesReport, ufrmConcernTypesDEF;

procedure TfrmProjectSetup.btnNewClick(Sender: TObject);
var
  frmProjectPlansAmendments: TfrmProjectPlansAmendments;
begin
  frmProjectPlansAmendments := TfrmProjectPlansAmendments.Create(Self);
  try
    frmProjectPlansAmendments.ProjectID := 0;
    frmProjectPlansAmendments.UserID := FUserID;
    frmProjectPlansAmendments.ShowModal;
  finally
    frmProjectPlansAmendments.Release;
    qryProjects.Close;
    qryProjects.Open();
  end;
end;

procedure TfrmProjectSetup.BuilderOptionProgram1Click(Sender: TObject);
begin
  LaunchReports('gmBuilderProgram.exe');
end;

procedure TfrmProjectSetup.CompanyOptions1Click(Sender: TObject);
begin
  LaunchReports('gmCompanyOptions.exe');
end;

procedure TfrmProjectSetup.DeleteProject1Click(Sender: TObject);
var
  iRecordID : Integer;
  sProjectID: String;
begin
  if tvProjects.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvProjects.Controller.SelectedRecords[0].RecordIndex;

  if (MessageDlg('This will delete all the Timelines.'+#13+#10+
    'Are you sure you want to delete this Project?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
     sProjectID := VarToStr(tvProjects.DataController.GetValue(iRecordID, tvProjectsID.Index));
    cmdDeleteProject.ParamByName('ProjectID').AsInteger := StrToIntDef(sProjectID,0);
    cmdDeleteProject.Execute();
    MessageDlg('Project Deleted.', mtConfirmation, [mbOK], 0);
    qryProjects.Close;
    qryProjects.Open();
  end;
end;

procedure TfrmProjectSetup.ExecuteApp(sAppName, sPath: String);
var
  sCommandLine, sAppName1: String;
  sCurrDir: String;
begin
  try
    with frmProgress do
    begin
      frmProgress := TfrmProgress.Create(application);
      frmProgress.lblCaption.Caption := 'Executing... ';// + ExtractFilePath(sAppName);
      frmProgress.lblStatement.Caption := '';
      frmProgress.ProgressBar.Visible := false;
      frmProgress.btnCancel.Visible := False;
      frmProgress.Update;
    end;    // with
    Application.ProcessMessages;

    // remove the application parameters
    if Pos('.exe',sAppName) > 0 then
      sAppName1:= LeftStr(sAppName, Pos('.exe', sAppName) + 3);

    sCurrDir := GetCurrentDir;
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

    with jvCreateProcess1 do
    begin
      // execute the app
      frmProgress.Update;
      Application.ProcessMessages;
      Commandline  := sCommandLine;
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
  end;
end;

procedure TfrmProjectSetup.FormShow(Sender: TObject);
var
  AItemList: TcxFilterCriteriaItemList;
begin
  tvProjects.DataController.Filter.BeginUpdate;
  try
    tvProjects.DataController.Filter.Root.Clear;
    AItemList := tvProjects.DataController.Filter.Root.AddItemList(fboOr);
    AItemList.AddItem(tvProjectsStage, foNotEqual, '6 - Project Complete', '6 - Project Complete');
    AItemList := tvProjects.DataController.Filter.Root.AddItemList(fboAnd);
    AItemList.AddItem(tvProjectsProjectType, foEqual, 'Prod.','Prod.');
  finally
    tvProjects.DataController.Filter.Active := True;
    tvProjects.DataController.Filter.EndUpdate;
  end;

  SaveGridtoRegistry(tvProjects);
  qryProjects.Close;
  qryProjects.Open();
end;

procedure TfrmProjectSetup.GetLatestAppVersion(sSentAppName: String);
var
  sAppName,sAppParams,sWorkingDirectory,sAppVer,sDBServer,sCommandLine: String;
  bWaitForTerminate: Boolean;
begin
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
  with dmGASBinder.qrySearch do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM gasApps WHERE AppID = ''' + sAppName + ''' AND Active = 1');
    Open;
    if not Eof then
    begin
      sAppVer:= FieldByName('CurrentVersion').AsString;
    end
    else
    begin
      MessageDlg('Cannot find a current version of ' + sAppName + '. Please notify IT',mtError, [mbOK], 0);
      exit;
    end;
  end;    // with

  sCommandLine :=
    SHARED_APP_FOLDER + 'gasGUM.EXE AppID=' + sAppName +
      ' AppVer=' + sAppVer + ' AppDir=' + sWorkingDirectory +
      ' AutoUpdate=True ' + sDBServer + ' ' + sAppParams;
  with JvCreateProcess1 do
  begin
    CommandLine:= sCommandLine;
    CurrentDirectory:= '';
    bWaitForTerminate:= WaitForTerminate;  //save last wait state
    WaitForTerminate:= True;
    Run;
    while state = psWaiting do
    begin
      Sleep(100);
      Application.ProcessMessages;
    end;    // while
    WaitForTerminate:= bWaitForTerminate;  //restore previous wait state.
  end;    // with
end;

procedure TfrmProjectSetup.LaunchReports(const sFile: string);
begin
  Screen.Cursor := crHourGlass;
  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + FUserID
     + ' AutoUpdate=True',
     ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

procedure TfrmProjectSetup.NoSalesIssuesReq1Click(Sender: TObject);
var
  frmNoIssuesDEF: TfrmNoIssuesDEF;
begin
  frmNoIssuesDEF := TfrmNoIssuesDEF.Create(Self);
  try
    frmNoIssuesDEF.ShowModal;
  finally
    frmNoIssuesDEF.Release;
  end;
end;

procedure TfrmProjectSetup.NoSalesIssuesReq2Click(Sender: TObject);
var
  frmProjectNoIssues: TfrmProjectNoIssues;
  iRecordID : Integer;
  sProjectID: String;
begin
  if tvProjects.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvProjects.Controller.SelectedRecords[0].RecordIndex;

  sProjectID := VarToStr(tvProjects.DataController.GetValue(iRecordID, tvProjectsID.Index));

  Screen.Cursor := crSQLWait;
  frmProjectNoIssues := TfrmProjectNoIssues.Create(Self);
  try
    frmProjectNoIssues.ProjectID := StrToIntDef(sProjectID,0);
    frmProjectNoIssues.UserID := FUserID;
    frmProjectNoIssues.ShowModal;
  finally
    frmProjectNoIssues.Release;
    qryProjects.Close;
    qryProjects.Open();
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProjectSetup.NoSiteConcernsReq1Click(Sender: TObject);
var
  frmNoConcernsDEF: TfrmNoConcernsDEF;
begin
  frmNoConcernsDEF := TfrmNoConcernsDEF.Create(Self);
  try
    frmNoConcernsDEF.ShowModal;
  finally
    frmNoConcernsDEF.Release;
  end;
end;

procedure TfrmProjectSetup.ProjectNoSiteConcernsRequired1Click(Sender: TObject);
var
  frmProjectNoConcerns: TfrmProjectNoConcerns;
  iRecordID : Integer;
  sProjectID: String;
begin
  if tvProjects.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvProjects.Controller.SelectedRecords[0].RecordIndex;

  sProjectID := VarToStr(tvProjects.DataController.GetValue(iRecordID, tvProjectsID.Index));

  Screen.Cursor := crSQLWait;
  frmProjectNoConcerns := TfrmProjectNoConcerns.Create(Self);
  try
    frmProjectNoConcerns.ProjectID := StrToIntDef(sProjectID,0);
    frmProjectNoConcerns.UserID := FUserID;
    frmProjectNoConcerns.ShowModal;
  finally
    frmProjectNoConcerns.Release;
    qryProjects.Close;
    qryProjects.Open();
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProjectSetup.ProjectSalesIssuesNotRequired1Click(Sender: TObject);
var
  frmProjectNoIssuesReport: TfrmProjectNoIssuesReport;
begin
  frmProjectNoIssuesReport := TfrmProjectNoIssuesReport.Create(Self);
  try
    frmProjectNoIssuesReport.ShowModal;
  finally
    frmProjectNoIssuesReport.Release;
  end;
end;

procedure TfrmProjectSetup.ProjectSiteConcernsNotRequired1Click(
  Sender: TObject);
var
  frmProjectNoConcernsReport: TfrmProjectNoConcernsReport;
begin
  frmProjectNoConcernsReport := TfrmProjectNoConcernsReport.Create(Self);
  try
    frmProjectNoConcernsReport.ShowModal;
  finally
    frmProjectNoConcernsReport.Release;
  end;
end;

procedure TfrmProjectSetup.SiteConcernsCategories1Click(Sender: TObject);
var
  frmConcernCategoriesDEF: TfrmConcernCategoriesDEF;
begin
  frmConcernCategoriesDEF := TfrmConcernCategoriesDEF.Create(Self);
  try
    frmConcernCategoriesDEF.ShowModal;
  finally
    frmConcernCategoriesDEF.Release;
  end;
end;

procedure TfrmProjectSetup.SiteConcernsTypes1Click(Sender: TObject);
var
  frmConcernTypesDEF: TfrmConcernTypesDEF;
begin
  frmConcernTypesDEF := TfrmConcernTypesDEF.Create(Self);
  try
    frmConcernTypesDEF.ShowModal;
  finally
    frmConcernTypesDEF.Release;
  end;
end;

procedure TfrmProjectSetup.tvProjectsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProjectSetup.tvProjectsDblClick(Sender: TObject);
var
  iRecordID : Integer;
  sProjectID: String;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
  frmProjectPlansAmendments: TfrmProjectPlansAmendments;
begin
  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);

  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvProjects.Controller.SelectedRecords[0].RecordIndex;
      sProjectID := VarToStr(tvProjects.DataController.GetValue(iRecordID, tvProjectsID.Index));

      frmProjectPlansAmendments := TfrmProjectPlansAmendments.Create(Self);
      try
        frmProjectPlansAmendments.ProjectID := StrTointDef(sProjectID,0);
        frmProjectPlansAmendments.UserID := FUserID;
        frmProjectPlansAmendments.ShowModal;
      finally
        frmProjectPlansAmendments.Release;
        qryProjects.Close;
        qryProjects.Open();
      end;
    end;
  end;
end;

procedure TfrmProjectSetup.tvProjectsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvProjectsProjectFolderLink then AAllow := True;
end;

end.
