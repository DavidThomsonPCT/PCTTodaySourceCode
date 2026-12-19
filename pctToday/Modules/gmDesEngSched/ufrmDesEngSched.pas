unit ufrmDesEngSched;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, PCTExpandAll,
  PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid,
  PCTRefreshButton, ToolWin, cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData,
  cxGridLevel, cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxTextEdit, cxCalendar,
  cxCurrencyEdit, cxDBLookupComboBox, cxGridCustomPopupMenu, cxGridPopupMenu,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPScxCommon,
  cxCalc, cxVariants, cxFilterControlDialog, System.Types, cxGridExportLink,
  JvCreateProcess, cxDropDownEdit, cxLookAndFeels, cxLookAndFeelPainters,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, System.UITypes, Vcl.StdCtrls, Data.Win.ADODB,
  cxHyperLinkEdit, dxPScxDBEditorLnks, dxPSTextLnk, dxBarBuiltInMenu,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, dxUIAClasses;

type
  TfrmDesEngSched = class(TPCTSecureForm)
    tvDesEngSched: TcxGridDBTableView;
    lvDesEngSched: TcxGridLevel;
    grdDesEngSched: TcxGrid;
    tvDesEngSchedScheduleID: TcxGridDBColumn;
    tvDesEngSchedJobNum: TcxGridDBColumn;
    tvDesEngSchedPart: TcxGridDBColumn;
    tvDesEngSchedSales_Initial: TcxGridDBColumn;
    tvDesEngSchedContractor: TcxGridDBColumn;
    tvDesEngSchedJob_Name: TcxGridDBColumn;
    tvDesEngSchedApproved_Sales: TcxGridDBColumn;
    tvDesEngSchedSales_Amount: TcxGridDBColumn;
    tvDesEngSchedLF_Size_Final: TcxGridDBColumn;
    tvDesEngSchedFinalized_Sales: TcxGridDBColumn;
    tvDesEngSchedFinalized_Sales_Amount: TcxGridDBColumn;
    tvDesEngSchedLFbid: TcxGridDBColumn;
    tvDesEngSchedbidsubmitted: TcxGridDBColumn;
    tvDesEngSchedbidamount: TcxGridDBColumn;
    tvDesEngSchedbidresultdate: TcxGridDBColumn;
    tvDesEngSchedLost_Sales_Date: TcxGridDBColumn;
    tvDesEngSchedTaskPriority: TcxGridDBColumn;
    tvDesEngSchedRequest_Date: TcxGridDBColumn;
    tvDesEngSchedNeeded_Date: TcxGridDBColumn;
    tvDesEngSchedRequest_Comments: TcxGridDBColumn;
    tvDesEngSchedAssigned_Eng: TcxGridDBColumn;
    tvDesEngSchedActual_Start_Date: TcxGridDBColumn;
    tvDesEngSchedActual_Complete_Date: TcxGridDBColumn;
    tvDesEngSchedTotalTimeOnTask: TcxGridDBColumn;
    tvDesEngSchedJob_Location: TcxGridDBColumn;
    tvDesEngSchedJobID: TcxGridDBColumn;
    tvDesEngSchedRequest_By: TcxGridDBColumn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    tvDesEngSchedLF_SIZE: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    tvDesEngSchedEst_TimeOnTask: TcxGridDBColumn;
    tvDesEngSchedTask_Cancelled_Date: TcxGridDBColumn;
    tvDesEngSchedSchedulePriority: TcxGridDBColumn;
    tvDesEngSchedbidresult: TcxGridDBColumn;
    tvDesEngSchedCloseReason: TcxGridDBColumn;
    tvDesEngSchedRework_Hours: TcxGridDBColumn;
    tvDesEngSchedRework_Comments: TcxGridDBColumn;
    tvDesEngSchedDepartment: TcxGridDBColumn;
    tvDesEngSchedTaskName: TcxGridDBColumn;
    JvCreateProcess: TJvCreateProcess;
    JvMainMenu1: TJvMainMenu;
    mitmReports: TMenuItem;
    CustomDesignEngineerTasks1: TMenuItem;
    ProductionDesignEngineerTasks1: TMenuItem;
    CompanyTasks1: TMenuItem;
    CompanyTasks2: TMenuItem;
    AllTasksLoggedInByDesignEngineering1: TMenuItem;
    LoggedInByDesignEngineering1: TMenuItem;
    asks1: TMenuItem;
    Department1: TMenuItem;
    tvDesEngSchedGroupName: TcxGridDBColumn;
    pmRightClick: TJvPopupMenu;
    CustomApps: TMenuItem;
    SalesIssues: TMenuItem;
    tvDesEngSchedCustomer_Expected_Delivery: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    Yellow: TcxStyle;
    Red: TcxStyle;
    tvDesEngSchedJobStage: TcxGridDBColumn;
    tvDesEngSchedTaskTeam: TcxGridDBColumn;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton4: TToolButton;
    btnAddNewRecord: TToolButton;
    ToolButton5: TToolButton;
    btnReconcile: TToolButton;
    ToolButton7: TToolButton;
    btnAllRecords: TToolButton;
    ToolButton6: TToolButton;
    btnTaskRates: TToolButton;
    gbJobSearch: TGroupBox;
    edtJobSearch: TEdit;
    datDesEngSched: TADODataSet;
    dsDesEngSched: TDataSource;
    tvDesEngSchedJobFolderLink: TcxGridDBColumn;
    ViewTaskTracking1: TMenuItem;
    datDesEngSchedAll: TADODataSet;
    tvDesEngSchedPercentComplete: TcxGridDBColumn;
    DesignEngineeringTaskReport1: TMenuItem;
    btnExcel: TToolButton;
    ToolButton9: TToolButton;
    SaveDialog1: TSaveDialog;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvDesEngSchedCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvDesEngSchedDblClick(Sender: TObject);
    procedure btnAddNewRecordClick(Sender: TObject);
    procedure tvDesEngSchedDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure DesignEngineerTimeReport1Click(Sender: TObject);
    procedure btnReconcileClick(Sender: TObject);
    procedure GetLatestAppVersion(sSentAppName: String);
    procedure ExecuteApp(sAppName, sPath: String);
    procedure askTrackingReportforSalesEngineering1Click(Sender: TObject);
    procedure CustomDesignEngineerTasks1Click(Sender: TObject);
    procedure ProductionDesignEngineerTasks1Click(Sender: TObject);
    procedure CompanyTasks1Click(Sender: TObject);
    procedure CompanyTasks2Click(Sender: TObject);
    procedure AllTasksLoggedInByDesignEngineering1Click(Sender: TObject);
    procedure LoggedInByDesignEngineering1Click(Sender: TObject);
    procedure AllRecords1Click(Sender: TObject);
    procedure tvDesEngSchedEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure MikeDelambert1Click(Sender: TObject);
    procedure btnAllRecordsClick(Sender: TObject);
    procedure SalesIssuesClick(Sender: TObject);
    procedure CustomAppsClick(Sender: TObject);
    procedure btnTaskRatesClick(Sender: TObject);
    procedure edtJobSearchKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvDesEngSchedJobFolderLinkGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure ViewTaskTracking1Click(Sender: TObject);
    procedure tvDesEngSchedMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure DesignEngineeringTaskReport1Click(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
  private
    { Private declarations }
    procedure GetDesEngData;
    procedure JobSearch(const aSearch: String);
  public
    { Public declarations }
    sJobNum, sPart, sScheduleID, sJobID, sAction : String;
    sBidDate, sBidAmount, sBidLF, sSalesDate, sSalesAmount : String;
    sSalesLF, sFinalizedDate, sFinalizedAmount, sFinalLF : String;
    sContractor, sSalesRep, sJobName, sJobLocation : String;
  end;

var
  frmDesEngSched: TfrmDesEngSched;
  LOCAL_APP_FOLDER:   String;
  SHARED_APP_FOLDER:  String;
  SHARED_ROOT_FOLDER: String;

implementation

uses udmDesEngSched, uGasBinder, pctUserClass, uVersioning,
     ufrmReconcile, uGridOperations, ufrmProgress, StrUtils,
     udmGasBinder, ufrmTaskTracking, ufrmTaskTrackingDEF, ufrmSalesIssuesForm,
     ufrmSearchResultsForm, ufrmTaskRate,
     ufrmFindJobDesEng;

{$R *.dfm}

procedure TfrmDesEngSched.AllRecords1Click(Sender: TObject);
var
  sFile: String;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  sFile := 'gmDesEngReport.exe';
  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'
     + ' dbServer=' + dmDesEngSched.sServer
     + ' grid=''', ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

procedure TfrmDesEngSched.AllTasksLoggedInByDesignEngineering1Click(
  Sender: TObject);
var
  sFile: String;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  sFile := 'gmDesEngReport.exe';
  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'
     + ' grid=logged_designeng', ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault
end;

procedure TfrmDesEngSched.askTrackingReportforSalesEngineering1Click(
  Sender: TObject);
var
  sFile: String;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  sFile := 'gmDesEngReport.exe';
  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'
     + ' dbServer=' + dmDesEngSched.sServer
     + ' grid=sales_eng', ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

procedure TfrmDesEngSched.btnAddNewRecordClick(Sender: TObject);
var
  frmTaskTracking: TfrmTaskTracking;
begin
  inherited;
  frmTaskTracking := TfrmTaskTracking.Create(Self);
  try
    frmTaskTracking.JobID := 0;
    frmTaskTracking.DepartmentID := 7;
    frmTaskTracking.ShowModal;
  finally
    frmTaskTracking.Release;
  end;
  btnRefreshGrid.Click;
end;

procedure TfrmDesEngSched.btnAllRecordsClick(Sender: TObject);
begin
  inherited;
  GetDesEngData;
end;

procedure TfrmDesEngSched.btnExcelClick(Sender: TObject);
begin
  inherited;
  SaveDialog1.Filter := 'Excel Files | *.xlsx';
  if SaveDialog1.Execute then
  begin
    ExportGridToXLSX(SaveDialog1.FileName,grdDesEngSched);
  end;
end;

procedure TfrmDesEngSched.FormCreate(Sender: TObject);
begin
  FormRev := '2.5z';
  inherited;
  TdxVisualRefinements.Reset;
  WindowState := wsMaximized;

  //used for running standalone report apps
  LOCAL_APP_FOLDER   := '.\modules\';
  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';
end;

procedure TfrmDesEngSched.FormShow(Sender: TObject);
var
  sSql1 : String;
begin
  inherited;

  tvDesEngSchedActual_Complete_Date.Visible := False;

  //update the Total Time on Job field from DesEngSchedule
  sSql1 :=
    'UPDATE DesEngSchedule '+
    '    SET TotalTimeOnTask = (SELECT SUM(TimeOnTask) AS Expr1 '+
    'FROM DesEngTime '+
    'WHERE (ScheduleID = DesEngSchedule.ScheduleID)) ';
  dmDesEngSched.ADOCommand1.CommandText := sSql1;
  dmDesEngSched.ADOCommand1.Execute;

  with tvDesEngSched.DataController.Filter do
  begin
    Clear;
    tvDesEngSched.DataController.Filter.AddItem(Root,tvDesEngSchedJobNum, foGreater, '20', '20' );
    tvDesEngSched.DataController.Filter.AddItem(Root,tvDesEngSchedDepartment, foLike, 'Custom Design Engineering', 'Custom Design Engineering' );
    tvDesEngSched.DataController.Filter.AddItem(Root,tvDesEngSchedActual_Complete_Date, foEqual, NULL, '' );
    tvDesEngSched.DataController.Filter.AddItem(Root,tvDesEngSchedTask_Cancelled_Date, foEqual, NULL, '' );
    Active := True;
  end;

  SaveGridToRegistry(tvDesEngSched);

  GetDesEngData;

  PCTCollapseAll1.Click;
  Toolbar1.SetFocus;
  btnTaskRates.Visible := False;
end;

procedure TfrmDesEngSched.tvDesEngSchedCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmDesEngSched.tvDesEngSchedDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
begin
  inherited;
//  // default compare
  if VarType(V1) = varNull then begin
    if VarType(V2) = varNull then
      Compare := 0
    else
      Compare := 1
  end
  else
    if VarType(V2) = varNull then
      Compare := -1
    else
      Compare := VarCompare(V1, V2);
end;

procedure TfrmDesEngSched.tvDesEngSchedDblClick(Sender: TObject);
var
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
  iRecordID : integer;
  sJobID, sScheduleID : String;
  frmTaskTrackingDEF: TfrmTaskTrackingDEF;
begin
  inherited;
  if tvDesEngSched.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crSQLWait;
  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);
  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID   := tvDesEngSched.Controller.SelectedRecords[0].RecordIndex;
      sJobID := VarToStr(tvDesEngSched.DataController.GetValue(iRecordID, tvDesEngSchedJobID.Index));
      sScheduleID := VarToStr(tvDesEngSched.DataController.GetValue(iRecordID, tvDesEngSchedScheduleID.Index));

      frmTaskTrackingDEF := TfrmTaskTrackingDEF.Create(Self);
      try
        frmTaskTrackingDEF.JobID := StrToIntDef(sJobID,0);
        frmTaskTrackingDEF.ScheduleID := StrToIntDef(sScheduleID,0);
        frmTaskTrackingDEF.Action := 'EDIT';
        frmTaskTrackingDEF.UserID := gasBinder.UserID;
        frmTaskTrackingDEF.DepartmentID := 7;
        frmTaskTrackingDEF.ShowModal;
      finally
        frmTaskTrackingDEF.Release;
        tvDesEngSched.DataController.DataSet.Locate('ScheduleID', sScheduleID,[]);
      end;
    end;
  end;
  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmDesEngSched.tvDesEngSchedEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if ((AItem = tvDesEngSchedSchedulePriority) or
       (AItem = tvDesEngSchedEst_TimeOnTask) or
        (AItem = tvDesEngSchedNeeded_Date) or
         (AItem = tvDesEngSchedTaskTeam) or
          (AItem = tvDesEngSchedJobFolderLink)) then
    AAllow := True
  else
    AAllow := False;
end;

procedure TfrmDesEngSched.tvDesEngSchedJobFolderLinkGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
var
  iRecordID: integer;
  sJobNum, sFolder: String;
begin
  inherited;
  iRecordID   := ARecord.RecordIndex;
  sFolder    := VarToStr(tvDesEngSched.DataController.GetValue(iRecordID, tvDesEngSchedJobFolderLink.Index));

  if Length(sFolder) > 0 then
  begin
  	sJobNum    := VarToStr(tvDesEngSched.DataController.GetValue(iRecordID, tvDesEngSchedJobNum.Index));
  	AText := sJobNum;
  end;
end;

procedure TfrmDesEngSched.tvDesEngSchedMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
begin
  inherited;
  if (Button = mbRight) then
  begin
    Site := Sender as TcxGridSite;
    HitTest := Site.GridView.ViewInfo.GetHitTest(X, Y);
    if (HitTest.HitTestCode = htCell) and
        (HitTest is TcxGridRecordCellHitTest) and
          Assigned(TcxGridRecordCellHitTest(HitTest).GridRecord) and
           TcxGridRecordCellHitTest(hitTEst).GridRecord.IsData then
    begin
      APoint := Point(X, Y);
      APoint := Site.ClientToScreen(APoint);
      pmRightClick.Popup(APoint.X,Apoint.Y)
    end
  end;
end;

procedure TfrmDesEngSched.ViewTaskTracking1Click(Sender: TObject);
var
  iRecordID : Integer;
  sJobID: String;
  frmTaskTracking: TfrmTaskTracking;
begin
  inherited;

  Screen.Cursor := crSQLWait;
  if tvDesEngSched.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvDesEngSched.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvDesEngSched.DataController.GetValue(iRecordID, tvDesEngSchedJobID.Index));

  if Length(Trim(sJobID)) = 0 then
  begin
    MessageDlg('The selected record does not have a Job Number.', mtConfirmation, [mbOK], 0);
  end
  else
  begin
    frmTaskTracking := TfrmTaskTracking.Create(Self);
    try
      frmTaskTracking.JobID := StrToIntDef(sJobID,0);
      frmTaskTracking.DepartmentID := 7; //Custom Design Engineer
      frmTaskTracking.ShowModal;
    finally
      frmTaskTracking.Release;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmDesEngSched.LoggedInByDesignEngineering1Click(Sender: TObject);
var
  sFile: String;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  sFile := 'gmDesEngReport.exe';
  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'
     + ' grid=logged_saleseng', ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

procedure TfrmDesEngSched.MikeDelambert1Click(Sender: TObject);
begin
  inherited;
end;

// show about box
procedure TfrmDesEngSched.ProductionDesignEngineerTasks1Click(Sender: TObject);
var
  sFile: String;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  sFile := 'gmDesEngReport.exe';
  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'
     + ' grid=production', ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault
end;

procedure TfrmDesEngSched.SalesIssuesClick(Sender: TObject);
var
  iRecordID : Integer;
begin
  inherited;
  if tvDesEngSched.Controller.SelectedRecordCount < 1 then
    exit;

  if frmSalesIssuesForm = nil then
  Screen.Cursor := crSQLWait;
  try
    if frmSalesIssuesForm = nil then
      Application.CreateForm(TfrmSalesIssuesForm, frmSalesIssuesForm);

    iRecordID   := tvDesEngSched.Controller.SelectedRecords[0].RecordIndex;
    sJobID      := tvDesEngSched.DataController.GetValue(iRecordID, tvDesEngSchedJobID.Index);

    with frmSalesIssuesForm do
    begin
      frmSalesIssuesForm.JobID   := StrToIntDef(sJobID,0);
      frmSalesIssuesForm.Show;
      end;    // withlesForm.ShowModal;
    finally
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmDesEngSched.btnReconcileClick(Sender: TObject);
var
  sSql1 : String;
  frmReconcile : TfrmReconcile;
begin
  inherited;

  frmReconcile := TfrmReconcile.Create(Self);
  try
    frmReconcile.ShowModal
  finally
    frmReconcile.Release;
  end;

//  if frmReconcile = nil then
//      Application.CreateForm(TfrmReconcile, frmReconcile);
//  with frmReconcile do
//  begin
//    ShowModal;
//  end;
//  FreeAndNil(frmReconcile);

  //update the Total Time on Job field from DesEngSchedule
  sSql1 :=
    'UPDATE DesEngSchedule '+
    '   SET TotalTimeOnTask = '+
    '       (SELECT SUM(TimeOnTask) AS Expr1 FROM DesEngTime WHERE (ScheduleID = DesEngSchedule.ScheduleID)) ';
  dmDesEngSched.ADOCommand1.CommandText := sSql1;
  dmDesEngSched.ADOCommand1.Execute;
end;

procedure TfrmDesEngSched.btnTaskRatesClick(Sender: TObject);
begin
  inherited;
  try
    if frmTaskRate = nil then
      Application.CreateForm(TfrmTaskRate, frmTaskRate);
    with frmTaskRate do
    begin
      frmTaskRate.ShowModal;
      end;
    finally
    FreeAndNil(frmTaskRate);
  end;
end;

procedure TfrmDesEngSched.CompanyTasks1Click(Sender: TObject);
var
  sFile: String;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  sFile := 'gmDesEngReport.exe';
  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'
     + ' grid=eng', ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault
end;

procedure TfrmDesEngSched.CompanyTasks2Click(Sender: TObject);
var
  sFile: String;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  sFile := 'gmDesEngReport.exe';
  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'
     + ' grid=company', ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault
end;

procedure TfrmDesEngSched.CustomAppsClick(Sender: TObject);
var
  iRecordID : Integer;
begin
  inherited;
  try
    if frmSearchResultsForm = nil then
      Application.CreateForm(TfrmSearchResultsForm, frmSearchResultsForm);

    iRecordID := tvDesEngSched.Controller.SelectedRecords[0].RecordIndex;
    sJobID := tvDesEngSched.DataController.GetValue(iRecordID, tvDesEngSchedJobID.Index);
    frmSearchResultsForm.JobID := StrTointDef(sJobID,0);
    frmSearchResultsForm.ShowModal;
  finally
    FreeAndNil(frmSearchResultsForm);
  end;
end;

procedure TfrmDesEngSched.CustomDesignEngineerTasks1Click(Sender: TObject);
var
  sFile: String;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  sFile := 'gmDesEngReport.exe';
  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'
     + ' grid=custom', ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

procedure TfrmDesEngSched.DesignEngineeringTaskReport1Click(Sender: TObject);
var
  sFile: String;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  sFile := 'gmDesEngTaskSummaryReport.exe';
  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True', ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

procedure TfrmDesEngSched.DesignEngineerTimeReport1Click(Sender: TObject);
var
  sFile: String;
begin
  inherited;
  screen.Cursor := crHourGlass;
  sFile := 'gmDesEngReport.exe';
  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'
     + ' grid=des_eng', ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault
end;

procedure TfrmDesEngSched.edtJobSearchKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then
  begin
    if (Length(edtJobSearch.Text) > 0) then JobSearch(edtJobSearch.Text);
  end;
end;

procedure TfrmDesEngSched.ExecuteApp(sAppName, sPath: String);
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

procedure TfrmDesEngSched.GetDesEngData;
begin
  Screen.Cursor := crSQLWait;
  datDesEngSchedAll.Close;
  datDesEngSched.Close;

  if btnAllRecords.Down then
  begin
    dsDesEngSched.DataSet := datDesEngSchedAll;
    datDesEngSchedAll.Close;
    datDesEngSchedAll.Open;
  end
  else
  begin
    dsDesEngSched.DataSet := datDesEngSched;
    datDesEngSched.Close;
    datDesEngSched.Open;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmDesEngSched.GetLatestAppVersion(sSentAppName: String);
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
  end;    // with

  sCommandLine :=
    SHARED_APP_FOLDER + 'gasGUM.EXE AppID=' + sAppName + //debug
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

  AppLog.Msg := '    Exit GetLatestAppVersion: [' + sSentAppName + ']';
end;


procedure TfrmDesEngSched.JobSearch(const aSearch: String);
var
  FJobID: Integer;
  frmTaskTracking: TfrmTaskTracking;
begin
  Screen.Cursor := crSQLWait;

  if FindJobDesEng(edtJobSearch.Text, FJobID) then
  begin
    frmTaskTracking := TfrmTaskTracking.Create(Self);
    try
      frmTaskTracking.DepartmentID := 7;
      frmTaskTracking.JobID := FJobID;
      frmTaskTracking.ShowModal;
    finally
      frmTaskTracking.Release;
    end;
  end;
  Screen.Cursor := crDefault;
  GetDesEngData;
end;

end.
