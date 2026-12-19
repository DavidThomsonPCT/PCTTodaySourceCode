unit ufrmTaskSchedule;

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
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.ImageList, Vcl.ImgList,
  cxImageList, cxVariants, System.DateUtils, cxDateUtils, dxPScxDBEditorLnks,
  dxPSTextLnk, System.Types, cxGridExportLink, JvCreateProcess,
  dxBarBuiltInMenu, cxGridCustomPopupMenu, cxGridPopupMenu, dxUIAClasses;

type
  TfrmTaskSchedule = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    tvTaskSchedule: TcxGridDBTableView;
    lvTaskSchedule: TcxGridLevel;
    grdTaskSchedule: TcxGrid;
    dsTaskSchedule: TDataSource;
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
    qryTaskSchedule: TFDQuery;
    tvTaskScheduleID: TcxGridDBColumn;
    tvTaskScheduleJobNum: TcxGridDBColumn;
    tvTaskSchedulePart: TcxGridDBColumn;
    tvTaskScheduleContractor: TcxGridDBColumn;
    tvTaskScheduleJob_Name: TcxGridDBColumn;
    tvTaskScheduleSales_Initial: TcxGridDBColumn;
    tvTaskScheduleJob_Location: TcxGridDBColumn;
    tvTaskScheduleCustomer_Expected_Delivery: TcxGridDBColumn;
    tvTaskScheduleConstruction_Type: TcxGridDBColumn;
    tvTaskScheduleDepartment: TcxGridDBColumn;
    tvTaskScheduleTaskName: TcxGridDBColumn;
    tvTaskScheduleTaskID: TcxGridDBColumn;
    tvTaskScheduleRequest_Date: TcxGridDBColumn;
    tvTaskScheduleRequest_By: TcxGridDBColumn;
    tvTaskScheduleNeeded_Date: TcxGridDBColumn;
    tvTaskScheduleRequest_Comments: TcxGridDBColumn;
    tvTaskScheduleAssigned_Eng: TcxGridDBColumn;
    tvTaskScheduleActual_Start_Date: TcxGridDBColumn;
    tvTaskScheduleActual_Complete_Date: TcxGridDBColumn;
    tvTaskScheduleTotalTimeOnTask: TcxGridDBColumn;
    tvTaskScheduleCloseReason: TcxGridDBColumn;
    tvTaskScheduleEst_TimeOnTask: TcxGridDBColumn;
    tvTaskScheduleBuyer: TcxGridDBColumn;
    tvTaskScheduleOwner: TcxGridDBColumn;
    tvTaskScheduleElevation: TcxGridDBColumn;
    tvTaskScheduleScheduleID: TcxGridDBColumn;
    pmPeriod: TPopupMenu;
    GroupThisColumnByDay1: TMenuItem;
    GroupThisColumnByWeek1: TMenuItem;
    GroupThisColumnByMonth1: TMenuItem;
    GroupByQuarter1: TMenuItem;
    GroupThisColumnByYear1: TMenuItem;
    imgLstSortGlyphs: TcxImageList;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton4: TToolButton;
    btnExport: TToolButton;
    SaveDialog1: TSaveDialog;
    ToolButton5: TToolButton;
    btnReconcile: TToolButton;
    updDesEngSchedule: TFDCommand;
    MainMenu1: TMainMenu;
    Reports1: TMenuItem;
    Modules1: TMenuItem;
    JvCreateProcess: TJvCreateProcess;
    askMaintenance1: TMenuItem;
    ToolButton2: TToolButton;
    btnLoadAll: TToolButton;
    ProductionTasks1: TMenuItem;
    tvTaskScheduleDepartmentID: TcxGridDBColumn;
    gbJobSearch: TGroupBox;
    edtJobSearch: TEdit;
    qryTaskScheduleAll: TFDQuery;
    cxGridPopupMenu1: TcxGridPopupMenu;
    btnAddTaskTime: TButton;
    tvTaskSchedulePercentComplete: TcxGridDBColumn;
    tvTaskScheduleBidMerchPM: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvTaskScheduleDblClick(Sender: TObject);
    procedure tvTaskScheduleEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvTaskScheduleCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvTaskScheduleDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvTaskScheduleMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure GroupThisColumnByDay1Click(Sender: TObject);
    procedure GroupThisColumnByWeek1Click(Sender: TObject);
    procedure GroupThisColumnByMonth1Click(Sender: TObject);
    procedure GroupByQuarter1Click(Sender: TObject);
    procedure GroupThisColumnByYear1Click(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure btnReconcileClick(Sender: TObject);
    procedure askMaintenance1Click(Sender: TObject);
    procedure btnLoadAllClick(Sender: TObject);
    procedure ProductionTasks1Click(Sender: TObject);
    procedure edtJobSearchKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnAddTaskTimeClick(Sender: TObject);
  private
    HitColumn: Integer;
    procedure GetTasks;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    procedure LaunchReport(const aGrid: String);
    procedure ExecuteApp(sAppName, sPath: String);
    procedure JobSearch(const aSearch: String);
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmTaskSchedule: TfrmTaskSchedule;

const
  // grouping constants
  cGroupByWeek    = 1;
  cGroupByMonth   = 2;
  cGroupByQuarter = 4;
  cGroupByYear    = 3;

implementation

uses uGasBinder, udmTaskSchedule, ufrmTaskScheduleDEF, uGridOperations,
  ufrmTaskScheduleInfo, ufrmReconcile, ufrmProgress, ufrmTaskScheduleFindJob,
  uGridComparisons, ufrmTimeTracker;

{$R *.dfm}

procedure TfrmTaskSchedule.askMaintenance1Click(Sender: TObject);
var
  sApp: String;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  sApp := 'gmTaskTrackingMaintenance.exe';
  ExecuteApp(sApp  + ' Key=pctToday'
     + ' User=' + gasBinder.UserID, ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault
end;

procedure TfrmTaskSchedule.btnAddTaskTimeClick(Sender: TObject);
var
  frmTimeTracker :TfrmTimeTracker;
begin
  inherited;
  frmTimeTracker := TfrmTimeTracker.Create(Self);
  try
    frmTimeTracker.UserID := GasBinder.UserID;
    frmTimeTracker.ShowModal;
  finally
    frmTimeTracker.Release;
  end;
end;

procedure TfrmTaskSchedule.btnExportClick(Sender: TObject);
begin
  inherited;
  SaveDialog1.Filter := 'Excel Files (*.xls)|*.XLS';
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdTaskSchedule, False, True, True, 'xls');
  end;
end;

procedure TfrmTaskSchedule.btnLoadAllClick(Sender: TObject);
begin
  inherited;
  GetTasks;
end;

function TfrmTaskSchedule.EndDateOfQuarter(ADate: TDateTime;
  AIgnoreTime: Boolean): TDateTime;
var
  AMonth, AYear, aMonthDays: Integer;
begin
  AYear := dxGetDateElement(ADate, deYear);
  AMonth := StartMonthOfQuarter(ADate) + 2;
  aMonthDays := MonthDays[IsLeapYear(AYear), AMonth];
  Result := EncodeDate(AYear, AMonth, aMonthDays);
  if not AIgnoreTime then
    Result := Result + EncodeTime(23,59,59,999);
end;

procedure TfrmTaskSchedule.ExecuteApp(sAppName, sPath: String);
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

procedure TfrmTaskSchedule.FormCreate(Sender: TObject);
begin
  FormRev := '1.0t';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmTaskSchedule.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(tvTaskSchedule);
  GetTasks;
  tvTaskSchedule.DataController.Groups.FullExpand
end;

procedure TfrmTaskSchedule.GetTasks;
begin
  qryTaskSchedule.Close;
  qryTaskScheduleAll.Close;
  if btnLoadAll.Down then
  begin
    dsTaskSchedule.DataSet := qryTaskScheduleAll;
    qryTaskScheduleAll.Open();
  end
  else
  begin
    dsTaskSchedule.DataSet := qryTaskSchedule;
    qryTaskSchedule.Open();
  end;
end;

procedure TfrmTaskSchedule.GroupByQuarter1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdTaskSchedule.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByQuarter;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(4,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmTaskSchedule.GroupThisColumnByDay1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdTaskSchedule.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(0,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmTaskSchedule.GroupThisColumnByMonth1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdTaskSchedule.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByMonth;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(2,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmTaskSchedule.GroupThisColumnByWeek1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdTaskSchedule.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByWeek;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(1,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmTaskSchedule.GroupThisColumnByYear1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdTaskSchedule.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByYear;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(3,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmTaskSchedule.JobSearch(const aSearch: String);
var
  FJobID: Integer;
  frmTaskScheduleInfo: TfrmTaskScheduleInfo;
begin
  Screen.Cursor := crSQLWait;

  if FindJob(edtJobSearch.Text, FJobID) then
  begin
    try
      frmTaskScheduleInfo := TfrmTaskScheduleInfo.Create(Self);
      frmTaskScheduleInfo.JobID := FJobID;
      frmTaskScheduleInfo.UserID := gasBinder.UserID;
      frmTaskScheduleInfo.ShowModal;
    finally
      frmTaskScheduleInfo.Release;
    end;
  end;
  Screen.Cursor := crDefault;
  GetTasks;
end;

procedure TfrmTaskSchedule.LaunchReport(const aGrid: String);
var
  sFile: String;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  sFile := 'gmDesEngReport.exe';
  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + gasBinder.UserID
     + ' AutoUpdate=True'
     + ' grid='+aGrid, ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

procedure TfrmTaskSchedule.ProductionTasks1Click(Sender: TObject);
begin
  inherited;
  LaunchReport('production');
end;

function TfrmTaskSchedule.StartMonthOfQuarter(const ADate: TDateTime): Integer;
var
  iMonth: Integer;
begin
  iMonth := dxGetDateElement(ADate, demonth);
  if (iMonth >= 1) and (iMonth <= 3 ) then
    Result := 1
  else if (iMonth >= 4) and (iMonth <= 6) then
    Result := 4
  else if (iMonth >= 7) and (iMonth <= 9) then
    Result := 7
  else if (iMonth >= 10) and (iMonth <= 12) then
    Result := 10
end;

procedure TfrmTaskSchedule.btnReconcileClick(Sender: TObject);
var
  frmReconcile : TfrmReconcile;
begin
  inherited;

  frmReconcile := TfrmReconcile.Create(Self);
  try
    frmReconcile.ShowModal
  finally
    frmReconcile.Release;
  end;

  //update the Total Time on Job field from DesEngSchedule
  updDesEngSchedule.Execute();
end;

procedure TfrmTaskSchedule.edtJobSearchKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then
  begin
    if (Length(edtJobSearch.Text) > 0) then JobSearch(edtJobSearch.Text);
  end;
end;

procedure TfrmTaskSchedule.tvTaskScheduleCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmTaskSchedule.tvTaskScheduleDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
	iCompare: Integer;
begin
  inherited;
    //group by week
  if (TcxGridDBTableView(grdTaskSchedule.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdTaskSchedule.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdTaskSchedule.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(grdTaskSchedule.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdTaskSchedule.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdTaskSchedule.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(grdTaskSchedule.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdTaskSchedule.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdTaskSchedule.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    T := EndDateOfQuarter(V1, True);
    V := EndDateOfQuarter(V2, True);
    if T = V then
      Compare := 0
    else
    if T < V then
      Compare := -1
    else
    if T > V then
      Compare := 1;
  end
  //group by year
  else
  if (TcxGridDBTableView(grdTaskSchedule.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdTaskSchedule.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByYear) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdTaskSchedule.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := AYear - AYear2;
  end

  // default compare
  else
//	CompareGridNullToTop(tvTaskSchedule, ADataController,
//                          ARecordIndex1, ARecordIndex2, AItemIndex, V1, V2, iCompare);
//  Compare:= iCompare;
  if VarType(V1) = varNull then
  begin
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

procedure TfrmTaskSchedule.tvTaskScheduleDblClick(Sender: TObject);
var
  iRecordID: Integer;
  sScheduleID, sJobID, sDepartmentID: String;
//  frmTaskScheduleDEF: TfrmTaskScheduleDEF;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);
  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvTaskSchedule.Controller.SelectedRecords[0].RecordIndex;
      sJobID := VarToStr(tvTaskSchedule.DataController.GetValue(iRecordID, tvTaskScheduleID.Index));
      sScheduleID := VarToStr(tvTaskSchedule.DataController.GetValue(iRecordID, tvTaskScheduleScheduleID.Index));
      sDepartmentID := VarToStr(tvTaskSchedule.DataController.GetValue(iRecordID, tvTaskScheduleDepartmentID.Index));

      if frmTaskScheduleDEF = nil then frmTaskScheduleDEF := TfrmTaskScheduleDEF.Create(Application);
      try
        frmTaskScheduleDEF.JobID := StrToIntDef(sJobID,0);
        frmTaskScheduleDEF.ScheduleID := StrTointDef(sScheduleID,0);
        frmTaskScheduleDEF.DepartmentID := StrTointDef(sDepartmentID,0);
        frmTaskScheduleDEF.UserID := gasBinder.UserID;
        frmTaskScheduleDEF.Show;
      finally
//        frmTaskScheduleDEF.Release;
        btnRefreshGrid.Click;
      end;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmTaskSchedule.tvTaskScheduleEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmTaskSchedule.tvTaskScheduleMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  s: Integer;
begin
  inherited;
  if (Button = mbRight) then
  begin
    Site := Sender as TcxGridSite;
    HitTest := Site.GridView.ViewInfo.GetHitTest(X, Y);
    if (HitTest is TcxGridColumnHeaderHitTest) then
    begin
      s := TcxGridColumnHeaderHitTest(HitTest).Column.Index;
      if TcxGridDBTableView(Site.GridView).Items[s].Properties is TcxDateEditProperties then
      begin
        APoint := Point(X, Y);
        APoint := Site.ClientToScreen(APoint);
        HitColumn := s;
        pmPeriod.Popup(APoint.X,Apoint.Y)
      end;
    end
  end;
end;

end.




