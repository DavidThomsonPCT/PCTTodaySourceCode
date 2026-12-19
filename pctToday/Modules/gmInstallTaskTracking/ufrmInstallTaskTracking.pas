unit ufrmInstallTaskTracking;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.AppEvnts, cxCurrencyEdit,
  cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, cxGridExportLink,
  Data.Win.ADODB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxButtonEdit, cxHyperLinkEdit, System.ImageList, Vcl.ImgList, cxImageList,
  dxBarBuiltInMenu, cxGridCustomPopupMenu, cxGridPopupMenu, cxDateUtils,
  System.DateUtils, cxVariants, System.Types, JvCreateProcess, cxContainer,
  cxLabel, dxUIAClasses, dxPScxDBEditorLnks, dxPSTextLnk, System.UITypes;

type
  TfrmInstallTaskTracking = class(TPCTSecureForm)
    tvTracking: TcxGridDBTableView;
    lvTracking: TcxGridLevel;
    grdTracking: TcxGrid;
    dsInstallJobTasks: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    ToolButton3: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    qryInstallJobTasks: TFDQuery;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    UOM1: TMenuItem;
    Tasks1: TMenuItem;
    RoomTypes1: TMenuItem;
    N1: TMenuItem;
    AddRoomstoTrack1: TMenuItem;
    rackCompletion1: TMenuItem;
    tvTrackingJobNum: TcxGridDBColumn;
    tvTrackingPart: TcxGridDBColumn;
    tvTrackingContractor: TcxGridDBColumn;
    tvTrackingJob_Name: TcxGridDBColumn;
    tvTrackingSales_Initial: TcxGridDBColumn;
    tvTrackingFinalized_Sales: TcxGridDBColumn;
    tvTrackingFinalized_Sales_Amount: TcxGridDBColumn;
    tvTrackingLF_Size_Final: TcxGridDBColumn;
    tvTrackingPlanned_Install_Date: TcxGridDBColumn;
    tvTrackingRoomCount: TcxGridDBColumn;
    tvTrackingTaskCount: TcxGridDBColumn;
    tvTrackingTotalTaskTime: TcxGridDBColumn;
    tvTrackingCompletedTaskHours: TcxGridDBColumn;
    tvTrackingPercentComplete: TcxGridDBColumn;
    tvTrackingJobFolderLink: TcxGridDBColumn;
    imgLstSortGlyphs: TcxImageList;
    pmPeriod: TPopupMenu;
    GroupByDayMeet: TMenuItem;
    GroupByWeekMeet: TMenuItem;
    GroupByMonthMeet: TMenuItem;
    GroupByQuarterMeet: TMenuItem;
    GroupYearMeet: TMenuItem;
    MenuItem1: TMenuItem;
    Clear1: TMenuItem;
    cxGridPopupMenu1: TcxGridPopupMenu;
    Reports1: TMenuItem;
    InstallTasksChangelogReport1: TMenuItem;
    JvCreateProcess: TJvCreateProcess;
    lvTimeTracking: TcxGridLevel;
    tvTimeTracking: TcxGridDBTableView;
    ToolButton4: TToolButton;
    btnDateRange: TToolButton;
    dsTimecardSummary: TDataSource;
    qryTimecardSummary: TFDQuery;
    tvTimeTrackingBadgeNumber: TcxGridDBColumn;
    tvTimeTrackingFirstName: TcxGridDBColumn;
    tvTimeTrackingLastName: TcxGridDBColumn;
    tvTimeTrackingJobNum: TcxGridDBColumn;
    tvTimeTrackingPart: TcxGridDBColumn;
    tvTimeTrackingDateWorked: TcxGridDBColumn;
    tvTimeTrackingCabinetInstallHours: TcxGridDBColumn;
    tvTimeTrackingFixInstallHours: TcxGridDBColumn;
    tvTimeTrackingWorkOrderHours: TcxGridDBColumn;
    tvTimeTrackingDeliveryHours: TcxGridDBColumn;
    tvTimeTrackingTouchUpDetailHours: TcxGridDBColumn;
    tvTimeTrackingFieldMeasureHours: TcxGridDBColumn;
    tvTimeTrackingTileFloorHours: TcxGridDBColumn;
    tvTimeTrackingSolidSurfaceHours: TcxGridDBColumn;
    tvTimeTrackingTotalHours: TcxGridDBColumn;
    tvTimeTrackingPrevailingWageJob: TcxGridDBColumn;
    lblDateRange: TcxLabel;
    ToolButton5: TToolButton;
    btnNewTimeCard: TToolButton;
    InstallEmployees1: TMenuItem;
    tvTrackingActualHoursOnJob: TcxGridDBColumn;
    tvTrackingProductivity1: TcxGridDBColumn;
    tvTimeTrackingHeaderID: TcxGridDBColumn;
    btnExceptions: TButton;
    qryExceptionCount: TFDQuery;
    tvTimeTrackingsubmittingUser: TcxGridDBColumn;
    tvTrackingConstruction_Type: TcxGridDBColumn;
    tvTrackingEstimateCompleteDate: TcxGridDBColumn;
    tvTrackingEstimateCompleteBy: TcxGridDBColumn;
    tvTrackingJobID: TcxGridDBColumn;
    dsInstallEstimate: TDataSource;
    qryInstallEstimate: TFDQuery;
    lvInstallEstimate: TcxGridLevel;
    tvInstallEstimate: TcxGridDBTableView;
    tvInstallEstimateID: TcxGridDBColumn;
    tvInstallEstimateJobNum: TcxGridDBColumn;
    tvInstallEstimatePart: TcxGridDBColumn;
    tvInstallEstimateContractor: TcxGridDBColumn;
    tvInstallEstimateJob_Name: TcxGridDBColumn;
    tvInstallEstimateCabSalesRep: TcxGridDBColumn;
    tvInstallEstimateCity: TcxGridDBColumn;
    tvInstallEstimateFinalized_Sales: TcxGridDBColumn;
    tvInstallEstimateFinalized_Sales_Amount: TcxGridDBColumn;
    tvInstallEstimateLF_Size_Final: TcxGridDBColumn;
    tvInstallEstimateMfg_Start: TcxGridDBColumn;
    tvInstallEstimateEstimateCompleteDate: TcxGridDBColumn;
    tvInstallEstimateRoomCount: TcxGridDBColumn;
    tvInstallEstimateTotalQty: TcxGridDBColumn;
    tvInstallEstimateTaskCount: TcxGridDBColumn;
    tvInstallEstimateTotalEstTime: TcxGridDBColumn;
    tvInstallEstimateJobFolderLink: TcxGridDBColumn;
    tvInstallEstimateSite_Ready_Date: TcxGridDBColumn;
    tvInstallEstimateCommitted_Delivery_Date: TcxGridDBColumn;
    tvInstallEstimatePlanned_Install_Date: TcxGridDBColumn;
    tvInstallEstimateEstimateCompleteBy: TcxGridDBColumn;
    tvInstallEstimateConstruction_Type: TcxGridDBColumn;
    tvInstallEstimateFieldNumOfCabs: TcxGridDBColumn;
    tvInstallEstimateBaseQty: TcxGridDBColumn;
    tvInstallEstimateUpperQty: TcxGridDBColumn;
    tvInstallEstimateFTCQty: TcxGridDBColumn;
    tvInstallEstimateMiscCabinetQty: TcxGridDBColumn;
    tvInstallEstimateEstNoOfCabs: TcxGridDBColumn;
    pmEstimateQtys: TPopupMenu;
    InstallQtys1: TMenuItem;
    tvTrackingInstallCrew: TcxGridDBColumn;
    tvTrackingInstallScorecardDate: TcxGridDBColumn;
    tvTrackingCommitted_CabInstall: TcxGridDBColumn;
    tvTrackingScore_LoggedInDate: TcxGridDBColumn;
    tvTrackingProductivity: TcxGridDBColumn;
    InstallNoteCategories1: TMenuItem;
    tvTrackingNoteCategory: TcxGridDBColumn;
    tvTrackingNotes: TcxGridDBColumn;
    InstallTasksReport1: TMenuItem;
    tvInstallEstimateIsAddOn: TcxGridDBColumn;
    tvTrackingIsAddOn: TcxGridDBColumn;
    tvInstallEstimateMainJobID: TcxGridDBColumn;
    InstallProductivityReport1: TMenuItem;
    tvTrackingLastWorkedDate: TcxGridDBColumn;
    tvInstallEstimateProjectName: TcxGridDBColumn;
    tvInstallEstimatePlan: TcxGridDBColumn;
    tvTrackingProjectName: TcxGridDBColumn;
    tvTrackingPlan: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvTrackingDblClick(Sender: TObject);
    procedure tvTrackingEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvTrackingCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnExcelClick(Sender: TObject);
    procedure UOM1Click(Sender: TObject);
    procedure Tasks1Click(Sender: TObject);
    procedure RoomTypes1Click(Sender: TObject);
    procedure tvTrackingDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvTrackingCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure tvTrackingMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure GroupByDayMeetClick(Sender: TObject);
    procedure GroupByWeekMeetClick(Sender: TObject);
    procedure GroupByMonthMeetClick(Sender: TObject);
    procedure GroupByQuarterMeetClick(Sender: TObject);
    procedure GroupYearMeetClick(Sender: TObject);
    procedure Clear1Click(Sender: TObject);
    procedure InstallTasksChangelogReport1Click(Sender: TObject);
    procedure grdTrackingActiveTabChanged(Sender: TcxCustomGrid;
      ALevel: TcxGridLevel);
    procedure btnDateRangeClick(Sender: TObject);
    procedure tvTimeTrackingEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure InstallEmployees1Click(Sender: TObject);
    procedure btnNewTimeCardClick(Sender: TObject);
    procedure tvTimeTrackingDblClick(Sender: TObject);
    procedure btnExceptionsClick(Sender: TObject);
    procedure tvInstallEstimateDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvInstallEstimateCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure tvInstallEstimateEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvInstallEstimateMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure InstallQtys1Click(Sender: TObject);
    procedure tvInstallEstimateDblClick(Sender: TObject);
    procedure tvTrackingDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure InstallNoteCategories1Click(Sender: TObject);
    procedure InstallTasksReport1Click(Sender: TObject);
    procedure InstallProductivityReport1Click(Sender: TObject);
    procedure tvTrackingLastWorkedDateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    HitColumn: Integer;
    DateBeginning,DateEnding: TDateTime;
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure ExecuteApp(sAppName, sPath: String);
    procedure LaunchReports(const sFile: string);
    procedure GetTimeTrackingData(const aStartDate, aEndDate: TDateTime);
    procedure GetJobTasks(const aStartDate, aEndDate: TDateTime);
    procedure GetExceptionCount;
    procedure GetEstimates;
    { Private declarations }
  public
    { Public declarations }
  end;

const
  // grouping constants
  cGroupByWeek    = 1;
  cGroupByMonth   = 2;
  cGroupByQuarter = 3;
  cGroupByYear    = 4;

var
  frmInstallTaskTracking: TfrmInstallTaskTracking;

implementation

uses udmInstallTaskTracking, uGasBinder, uGridOperations, ufrmUOMDEF,
  ufrmTasks, ufrmRoomTypesDEF, ufrmAddRooms, ufrmRoomCompletionPercentage,
  ufrmProgress, ufrmDateRange, ufrmInstallers, ufrmInstallerTimeCardDEF,
  ufrmInstallExceptions, ufrmAllTasks, ufrmNoteCategoriesDEF;

{$R *.dfm}

procedure TfrmInstallTaskTracking.Tasks1Click(Sender: TObject);
var
  frmTasks: TfrmTasks;
begin
  inherited;
  frmTasks := TfrmTasks.Create(Self);
  try
    frmTasks.UserID := GasBinder.UserID;
    frmTasks.ShowModal;
  finally
    frmTasks.Release;
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmInstallTaskTracking.btnDateRangeClick(Sender: TObject);
var
  frmDateRange: TfrmDateRange;
begin
  inherited;
  frmDateRange := TfrmDateRange.Create(Self);
  try
    frmDateRange.Top:= btnDateRange.Top + 20;
    frmDateRange.Left:= btnDateRange.Left + btnDateRange.Width;

    if frmDateRange.ShowModal = mrOK then
    begin
      DateBeginning := frmDateRange.dtStartDate;
      DateEnding    := frmDateRange.dtEndDate;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(DateBeginning) + #10#13 + 'End Date: ' + DateToStr(DateEnding);
//      GetTimeTrackingData(DateBeginning,DateEnding);
      GetJobTasks(DateBeginning,DateEnding);
    end;
  finally
    frmDateRange.Release;
  end;
end;

procedure TfrmInstallTaskTracking.btnExcelClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdTracking, False, True, True, 'xls');
  end;
end;

procedure TfrmInstallTaskTracking.btnExceptionsClick(Sender: TObject);
var
  frmInstallExceptions: TfrmInstallExceptions;
begin
  inherited;
  frmInstallExceptions := TfrmInstallExceptions.Create(Self);
  try
    frmInstallExceptions.UserID := gasBinder.UserID;
    frmInstallExceptions.ShowModal;
  finally
    frmInstallExceptions.Release;
    GetExceptionCount;
  end;
end;

procedure TfrmInstallTaskTracking.btnNewTimeCardClick(Sender: TObject);
var
  frmInstallerTimeCardDEF: TfrmInstallerTimeCardDEF;
begin
  inherited;
  frmInstallerTimeCardDEF :=TfrmInstallerTimeCardDEF.Create(self);
  try
    frmInstallerTimeCardDEF.ShowModal;
  finally
    frmInstallerTimeCardDEF.Release;
    GetEstimates;
    GetJobTasks(DateBeginning,DateEnding);
//    GetTimeTrackingData(DateBeginning,DateEnding);
  end;
end;

procedure TfrmInstallTaskTracking.Clear1Click(Sender: TObject);
var
  CurrentView: TcxGridDBTableView;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdTracking.ActiveLevel.GridView);
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
end;

function TfrmInstallTaskTracking.EndDateOfQuarter(ADate: TDateTime;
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

procedure TfrmInstallTaskTracking.ExecuteApp(sAppName, sPath: String);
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

procedure TfrmInstallTaskTracking.FormCreate(Sender: TObject);
begin
  FormRev := '1.4a';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmInstallTaskTracking.FormShow(Sender: TObject);
begin
  inherited;

  tvTracking.DataController.Filter.BeginUpdate;
  try
    tvTracking.DataController.Filter.Root.Clear;
    tvTracking.DataController.Filter.Root.AddItem(tvTrackingPlanned_Install_Date, foLessEqual, today, 'today');
    tvTracking.DataController.Filter.Root.AddItem(tvTrackingPercentComplete, foNotEqual, '100', '100 %');
  finally
    tvTracking.DataController.Filter.Active := True;
    tvTracking.DataController.Filter.EndUpdate;
  end;

  tvInstallEstimate.DataController.Filter.BeginUpdate;
  try
    tvInstallEstimate.DataController.Filter.Root.Clear;
    tvInstallEstimate.DataController.Filter.Root.AddItem(tvInstallEstimatePart, foNotLike, '%B%', '%B%');
    tvInstallEstimate.DataController.Filter.Root.AddItem(tvInstallEstimatePart, foNotLike, '%C%', '%C%');
    tvInstallEstimate.DataController.Filter.Root.AddItem(tvInstallEstimatePart, foNotLike, '%D%', '%D%');
    tvInstallEstimate.DataController.Filter.Root.AddItem(tvInstallEstimatePart, foNotLike, '%E%', '%E%');
    tvInstallEstimate.DataController.Filter.Root.AddItem(tvInstallEstimatePart, foNotLike, '%F%', '%F%');
    tvInstallEstimate.DataController.Filter.Root.AddItem(tvInstallEstimatePart, foNotLike, '%S%', '%S%');
    tvInstallEstimate.DataController.Filter.Root.AddItem(tvInstallEstimatePart, foNotLike, '%R%', '%R%');
    tvInstallEstimate.DataController.Filter.Root.AddItem(tvInstallEstimateEstimateCompleteDate,foEqual,NULL,'Blank');
  finally
    tvInstallEstimate.DataController.Filter.Active := True;
    tvInstallEstimate.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvInstallEstimate);
  SaveGridToRegistry(tvTracking);
  SaveGridToRegistry(tvTimeTracking);

  DateBeginning := StartOfTheYear(Now);
  DateEnding := EndOfTheYear(now);

  lblDateRange.Caption:= 'Start Date: ' + DateToStr(DateBeginning) + #10#13 + 'End Date: ' + DateToStr(DateEnding);

  GetEstimates;
//  GetTimeTrackingData(DateBeginning,DateEnding);

  tvTrackingPlanned_Install_Date.Tag := cGroupByMonth;
  GetExceptionCount;
end;

function TfrmInstallTaskTracking.GetDateQuarterValue(ADate: TDateTime): String;
var
  sQtr, sYr: string;
  i, iQtr: integer;
begin
  sQtr := '';
  iQtr := -1;
  i := dxGetDateElement(ADate, demonth);
  if (i >= 1) and (i <= 3 ) then
    iQtr := 1
  else if (i >= 4) and (i <= 6) then
    iQtr := 2
  else if (i >= 7) and (i <= 9) then
    iQtr := 3
  else if (i >= 10) and (i <= 12) then
    iQtr := 4;

   sQtr := IntToStr(iQtr);
   i := dxGetDateElement(ADate, deYear);
   sYr := IntToStr(i);
   Result := sQtr + ': ' +sYr;
end;

procedure TfrmInstallTaskTracking.GetEstimates;
var
  StartTime: TDateTime;
begin
  StartTime := Now;
  Self.ShowStatusMsg('Loading Grid...');
  qryInstallEstimate.Close;
  qryInstallEstimate.Open;
  Self.ShowStatusMsg('Grid loaded in '+ IntToStr(SecondsBetween(StartTime, Now)) + ' seconds');
end;

procedure TfrmInstallTaskTracking.GetExceptionCount;
begin
  btnExceptions.Caption := 'Exception (0)';
  qryExceptionCount.Close;
  qryExceptionCount.Open();
  if qryExceptionCount.RecordCount = 1 then
  begin
    btnExceptions.Caption :=
      'Exception ('+ qryExceptionCount.FieldByName('ExceptionCount').AsString+')';
  end;
  qryExceptionCount.Close;
end;

procedure TfrmInstallTaskTracking.GetJobTasks(const aStartDate,
  aEndDate: TDateTime);
var
  StartTime: TDateTime;
begin
  StartTime := Now;
  Self.ShowStatusMsg('Loading Grid...');
  qryInstallJobTasks.Close;
  qryInstallJobTasks.ParamByName('StartDate').AsDateTime := aStartDate;
  qryInstallJobTasks.ParamByName('EndDate').AsDateTime  := aEndDate;
  qryInstallJobTasks.Open();
  Self.ShowStatusMsg('Grid loaded in '+ IntToStr(SecondsBetween(StartTime, Now)) + ' seconds');
end;

procedure TfrmInstallTaskTracking.GetTimeTrackingData(const aStartDate,
  aEndDate: TDateTime);
var
  StartTime: TDateTime;
begin
  StartTime := Now;
  Self.ShowStatusMsg('Loading Grid...');
  qryTimecardSummary.Close;
  qryTimecardSummary.ParamByName('StartDate').AsDateTime := aStartDate;
  qryTimecardSummary.ParamByName('EndDate').AsDateTime := aEndDate;
  qryTimecardSummary.Open();
  Self.ShowStatusMsg('Grid loaded in '+ IntToStr(SecondsBetween(StartTime, Now)) + ' seconds');
end;

procedure TfrmInstallTaskTracking.grdTrackingActiveTabChanged(
  Sender: TcxCustomGrid; ALevel: TcxGridLevel);
begin
  inherited;
  btnDateRange.Enabled := ALevel = lvTracking;
  lblDateRange.Enabled := ALevel = lvTracking;
  lblDateRange.Visible := ALevel = lvTracking;

  if (ALevel = lvTracking) and not(qryInstallJobTasks.Active) then GetJobTasks(DateBeginning,DateEnding);
end;

procedure TfrmInstallTaskTracking.GroupByDayMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdTracking.ActiveLevel.GridView);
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

procedure TfrmInstallTaskTracking.GroupByMonthMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdTracking.ActiveLevel.GridView);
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

procedure TfrmInstallTaskTracking.GroupByQuarterMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdTracking.ActiveLevel.GridView);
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

procedure TfrmInstallTaskTracking.GroupByWeekMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdTracking.ActiveLevel.GridView);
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

procedure TfrmInstallTaskTracking.GroupYearMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdTracking.ActiveLevel.GridView);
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

procedure TfrmInstallTaskTracking.InstallEmployees1Click(Sender: TObject);
var
  frmInstallers: TfrmInstallers;
begin
  inherited;
  frmInstallers := TfrmInstallers.Create(Self);
  try
    frmInstallers.ShowModal;
  finally
    frmInstallers.Release;
  end;
end;

procedure TfrmInstallTaskTracking.InstallNoteCategories1Click(Sender: TObject);
var
  frmNoteCategoriesDEF: TfrmNoteCategoriesDEF;
begin
  inherited;
  frmNoteCategoriesDEF := TfrmNoteCategoriesDEF.Create(Self);
  try
    frmNoteCategoriesDEF.ShowModal;
  finally
    frmNoteCategoriesDEF.Release;
  end;
end;

procedure TfrmInstallTaskTracking.InstallProductivityReport1Click(
  Sender: TObject);
begin
  inherited;
  LaunchReports('gmInstallProductivityReport.exe');
end;

procedure TfrmInstallTaskTracking.InstallQtys1Click(Sender: TObject);
var
  iRecordID: Integer;
  iJobID: Integer;
  frmAllTasks: TfrmAllTasks;
begin
  if tvinstallEstimate.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvinstallEstimate.Controller.SelectedRecords[0].RecordIndex;
  iJobID := StrToIntDef(VarToStr(tvinstallEstimate.DataController.GetValue(iRecordID, tvinstallEstimateID.Index)),0);

  frmAllTasks := TfrmAllTasks.Create(Self);
  try
    frmAllTasks.JobID := iJobID;
    frmAllTasks.ShowModal;
  finally
    frmAllTasks.Release;
  end;
end;

procedure TfrmInstallTaskTracking.InstallTasksChangelogReport1Click(
  Sender: TObject);
begin
  inherited;
  LaunchReports('gmInstallTasksChangelogReport.exe');
end;

procedure TfrmInstallTaskTracking.InstallTasksReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmInstallTasksReport.exe');
end;

procedure TfrmInstallTaskTracking.LaunchReports(const sFile: string);
begin
  Screen.Cursor := crHourGlass;
  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + gasBinder.UserID
     + ' AutoUpdate=True',
     ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

procedure TfrmInstallTaskTracking.RoomTypes1Click(Sender: TObject);
var
  frmRoomTypesDEF: TfrmRoomTypesDEF;
begin
  inherited;
  frmRoomTypesDEF := TfrmRoomTypesDEF.Create(Self);
  try
    frmRoomTypesDEF.UserID := GasBinder.UserID;
    frmRoomTypesDEF.ShowModal;
  finally
    frmRoomTypesDEF.Release;
    btnRefreshGrid.Click;
  end;
end;

function TfrmInstallTaskTracking.StartMonthOfQuarter(
  const ADate: TDateTime): Integer;
var
  iMonth: Integer;
begin
  Result := -1;
  iMonth := dxGetDateElement(ADate, demonth);
  if (iMonth >= 1) and (iMonth <= 3 ) then Result := 1
  else
    if (iMonth >= 4) and (iMonth <= 6) then Result := 4
  else
    if (iMonth >= 7) and (iMonth <= 9) then Result := 7
  else
    if (iMonth >= 10) and (iMonth <= 12) then Result := 10
end;

procedure TfrmInstallTaskTracking.UOM1Click(Sender: TObject);
var
  frmUOMDEF: TfrmUOMDEF;
begin
  inherited;
  frmUOMDEF := TfrmUOMDEF.Create(Self);
  try
    frmUOMDEF.UserID := GasBinder.UserID;
    frmUOMDEF.ShowModal;
  finally
    frmUOMDEF.Release;
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmInstallTaskTracking.tvInstallEstimateCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(Sender).ItemCount - 1 do
  begin
    // by week tag = 1
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by month tag = 2
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by quarter Tag=4
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
    end
    else // by year Tag=3
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
    end;
  end;

end;

procedure TfrmInstallTaskTracking.tvInstallEstimateDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
  if not(lvInstallEstimate.Visible) then exit;

  if (TcxGridDBTableView(grdTracking.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdTracking.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdTracking.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(grdTracking.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdTracking.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdTracking.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(grdTracking.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdTracking.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdTracking.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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
  if (TcxGridDBTableView(grdTracking.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdTracking.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByYear) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdTracking.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := AYear - AYear2;
  end

  // default compare
  else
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

procedure TfrmInstallTaskTracking.tvInstallEstimateDblClick(Sender: TObject);
var
  frmAddRooms: TfrmAddRooms;
  iRecordID : integer;
  sJobID, sJobNum: String;
begin
  inherited;
  if tvInstallEstimate.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvInstallEstimate.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvInstallEstimate.DataController.GetValue(iRecordID, tvInstallEstimateMainJobID.Index));
  sJobNum := VarToStr(tvInstallEstimate.DataController.GetValue(iRecordID, tvInstallEstimateJobNum.Index));

  frmAddRooms := TfrmAddRooms.Create(Self);
  try
    frmAddRooms.JobID := StrToIntDef(sJobID,0);
    frmAddRooms.JobNum := sJobNum;
    frmAddRooms.UserID := GasBinder.UserID;
    frmAddRooms.ShowModal;
  finally
    frmAddRooms.Release;
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmInstallTaskTracking.tvInstallEstimateEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvInstallEstimateJobFolderLink then AAllow := True;
end;

procedure TfrmInstallTaskTracking.tvInstallEstimateMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  s: Integer;
begin
  inherited;
  if (Button = mbRight)  then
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
      end
    end
    else
    if (HitTest.HitTestCode = htCell) and
        (HitTest is TcxGridRecordCellHitTest) and
          Assigned(TcxGridRecordCellHitTest(HitTest).GridRecord) and
           TcxGridRecordCellHitTest(hitTEst).GridRecord.IsData then
    begin
      APoint := Point(X, Y);
      APoint := Site.ClientToScreen(APoint);
      pmEstimateQtys.Popup(APoint.X,Apoint.Y)
    end;
  end;
end;

procedure TfrmInstallTaskTracking.tvTimeTrackingDblClick(Sender: TObject);
var
  frmInstallerTimeCardDEF: TfrmInstallerTimeCardDEF;
  iRecordID : integer;
  sHeaderID: String;
begin
  inherited;
  if tvTimeTracking.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvTimeTracking.Controller.SelectedRecords[0].RecordIndex;
  sHeaderID := tvTimeTracking.DataController.GetValue(iRecordID, tvTimeTrackingHeaderID.Index);
  frmInstallerTimeCardDEF :=TfrmInstallerTimeCardDEF.Create(self);
  try
    frmInstallerTimeCardDEF.HeaderID := StrToIntDef(sHeaderID,0);
    frmInstallerTimeCardDEF.ShowModal;
  finally
    frmInstallerTimeCardDEF.Release;
    GetEstimates;
    GetJobTasks(DateBeginning,DateEnding);
//    GetTimeTrackingData(DateBeginning,DateEnding);
  end;
end;

procedure TfrmInstallTaskTracking.tvTimeTrackingEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmInstallTaskTracking.tvTrackingCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmInstallTaskTracking.tvTrackingCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(Sender).ItemCount - 1 do
  begin
    // by week tag = 1
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by month tag = 2
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by quarter Tag=4
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
    end
    else // by year Tag=3
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
    end;
  end;
end;

procedure TfrmInstallTaskTracking.tvTrackingDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
  if not(lvTracking.Visible) then exit;

  if (TcxGridDBTableView(grdTracking.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdTracking.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdTracking.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(grdTracking.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdTracking.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdTracking.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(grdTracking.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdTracking.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdTracking.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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
  if (TcxGridDBTableView(grdTracking.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdTracking.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByYear) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdTracking.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := AYear - AYear2;
  end

  // default compare
  else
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

procedure TfrmInstallTaskTracking.tvTrackingDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);

  procedure CalcFooterSummary;
  var
    V1, V2, AResult: Variant;
    colComplete, colActual, colProductivity : TcxGridColumn;
    ASummary: TcxDataSummary;
  begin

    // year to date view
    if lvTracking.GridView = tvTracking then
    begin
      colComplete  := tvTrackingCompletedTaskHours;
      colActual := tvTrackingActualHoursOnJob;
      colProductivity := tvTrackingProductivity;
    end;

    ASummary := lvTracking.GridView.DataController.Summary;
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colComplete)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colActual)];

    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then AResult := (V1 / V2) * 100;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colProductivity)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colProductivity)] := strToFloat('0.0');
  end;

  // calc group summaries
  procedure CalcGropSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if lvTracking.GridView = tvTracking then Result := tvTracking.DataController.Groups
    end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V1, V2, AResult: Variant;
      ASummaryItems: TcxDataSummaryItems;
      colComplete, colActual, colProductivity : TcxGridColumn;
    begin
      // year to date view
      if lvTracking.GridView = tvTracking then
      begin
        colComplete  := tvTrackingCompletedTaskHours;
        colActual := tvTrackingActualHoursOnJob;
        colProductivity := tvTrackingProductivity;
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];

      //Cabinet Markup
      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colComplete)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colActual)];
      AResult := 0;
      if (V2 > 0) then AResult := (V1 / V2) * 100;
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colProductivity)] := AResult;
    end;

    // calc all groups
    procedure CalcGroupSummariesByDataGroupIndex(ADataGroupIndex: Integer);
    var
      I: Integer;
    begin
      if Groups.Level[ADataGroupIndex] >= Groups.GroupingItemCount - 1 then
        Exit;
      for I := 0 to Groups.ChildCount[ADataGroupIndex] - 1 do begin
        CalcGroupSummary(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
        CalcGroupSummariesByDataGroupIndex(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
      end;
    end;

  begin
    CalcGroupSummariesByDataGroupIndex(-1);
  end;

// perform the summary calculations.
begin
  CalcFooterSummary;
  CalcGropSummaries;
end;

procedure TfrmInstallTaskTracking.tvTrackingDblClick(Sender: TObject);
var
  frmRoomCompletionPercentage: TfrmRoomCompletionPercentage;
  iRecordID : integer;
  sJobID, sJobNum: String;
  bIsAddOn: Boolean;
begin
  inherited;
  if tvTracking.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvTracking.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvTracking.DataController.GetValue(iRecordID, tvTrackingJobID.Index));
  sJobNum := VarToStr(tvTracking.DataController.GetValue(iRecordID, tvTrackingJobNum.Index));
  bIsAddOn := VarToStr(tvTracking.DataController.GetValue(iRecordID, tvTrackingIsAddOn.Index)) = '1';

  if Length(sJobID) = 0 then
  begin
    MessageDlg('Exempt from Task Tracking.', mtInformation, [mbOK], 0);
  end
  else
  begin
    frmRoomCompletionPercentage := TfrmRoomCompletionPercentage.Create(self);
    try
      frmRoomCompletionPercentage.JobNum := StrToIntDef(sJobNum,0);
      frmRoomCompletionPercentage.JobID := StrToIntDef(sJobID,0);
      frmRoomCompletionPercentage.UserID := gasBinder.UserID;
      frmRoomCompletionPercentage.IsAddOn := bIsAddOn;
      frmRoomCompletionPercentage.ShowModal;
    finally
      frmRoomCompletionPercentage.Release;
      btnRefreshGrid.Click;
    end;
  end;
end;

procedure TfrmInstallTaskTracking.tvTrackingEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if (AItem = tvTrackingJobFolderLink) then AAllow := True;
end;

procedure TfrmInstallTaskTracking.tvTrackingLastWorkedDateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Column: TcxCustomGridTableItem;
  sPerc, sDate, sNow: String;
  fPerc: real;
  dtDate, dtNow: TDateTime;
begin
  inherited;
  Column := (Sender as TcxGridDBTableView).GetColumnByFieldName('PercentComplete');
  sPerc := VarToStr(ARecord.Values[Column.Index]);
  fPerc := StrToFloatDEf(sPerc,0);

  if fPerc = 100 then exit;

  sDate := VarToStr(ARecord.Values[AItem.Index]);
  if Length(sDate) = 0 then exit;

  dtDate := Trunc(StrToDateTime(sDate));
  dtNow := Trunc(Now);

  if (dtDate < dtNow) then AStyle := dmInstallTaskTracking.styRed;
end;

procedure TfrmInstallTaskTracking.tvTrackingMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  s: Integer;
begin
  inherited;
  if (Button = mbRight)  then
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
      end
    end;
  end;
end;

end.



