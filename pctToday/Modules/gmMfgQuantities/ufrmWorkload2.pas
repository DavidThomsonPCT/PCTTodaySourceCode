unit ufrmWorkload2;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData,
  cxContainer, cxLabel, ComCtrls, ToolWin, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, ExtCtrls, Menus, JvMenus, JvComponentBase, JvSystemPopup, cxDateUtils,
  JvExControls, JvGradient, cxTextEdit, cxCalendar, cxVariants, DateUtils, cxPC,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, PCTExpandAll,
  PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid,
  PCTRefreshButton, dxPSCore, dxPSContainerLnk, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxRichEdit, cxHyperLinkEdit, cxMemo,
  cxCurrencyEdit, cxGridBandedTableView, cxGridDBBandedTableView,
  JvExtComponent, JvPanel, JvExExtCtrls, JvSecretPanel, cxLookAndFeelPainters,
  StdCtrls, cxButtons, cxGroupBox, cxRadioGroup, cxMaskEdit, cxDropDownEdit,
  Buttons, cxDBLabel, cxLookAndFeels, Spin, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxScrollbarAnnotations,
  cxCheckBox, dxCore, dxPSPrVwAdv, dxPSPrVwRibbon, dxBarBuiltInMenu;

type
  TfrmWorkload2 = class(TForm)
    dxComponentPrinter1: TdxComponentPrinter;
    cxGridPopupMenu1: TcxGridPopupMenu;
    cxGrid1: TcxGrid;
    gvWorkloadReport3: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    gvWorkloadReport3Department: TcxGridDBColumn;
    gvWorkloadReport3Task_Group: TcxGridDBColumn;
    gvWorkloadReport3RemainingQty: TcxGridDBColumn;
    gvWorkloadReport3Task_Hours_Remaining: TcxGridDBColumn;
    gvWorkloadReport3BaselineHrs_Remaining: TcxGridDBColumn;
    gvWorkloadReport3JobSchedule: TcxGridDBColumn;
    gvWorkloadReport3StartRange: TcxGridDBColumn;
    gvWorkloadReport3JobSchedule_Adj: TcxGridDBColumn;
    dxComponentPrinter1Link1: TdxGridReportLink;
    gvWorkloadReport3ManufID: TcxGridDBColumn;
    gvWorkloadReport3WorkCell: TcxGridDBColumn;
    gvWorkloadReport3JobID: TcxGridDBColumn;
    gvWorkloadReport3Task_ID: TcxGridDBColumn;
    gvWorkloadReport3TotalQty: TcxGridDBColumn;
    gvWorkloadReport3CompletedQty: TcxGridDBColumn;
    gvWorkloadReport3PercentComplete: TcxGridDBColumn;
    gvWorkloadReport3JobNum: TcxGridDBColumn;
    gvWorkloadReport3Part: TcxGridDBColumn;
    gvWorkloadReport3Sales_Class: TcxGridDBColumn;
    gvWorkloadReport3Mfg_Start: TcxGridDBColumn;
    gvWorkloadReport3Schedule: TcxGridDBColumn;
    gvWorkloadReport3Sort_Dept: TcxGridDBColumn;
    gvWorkloadReport3Task_Time_MinsPerUnit: TcxGridDBColumn;
    gvWorkloadReport3Task_Time_UnitsPerHour: TcxGridDBColumn;
    gvWorkloadReport3Baseline_UnitsPerHour: TcxGridDBColumn;
    gvWorkloadReport3Task_Type: TcxGridDBColumn;
    gvWorkloadReport3Sort_Task: TcxGridDBColumn;
    gvWorkloadReport3WorkGroup: TcxGridDBColumn;
    gvWorkloadReport3Orders: TcxGridDBColumn;
    gvWorkloadReport3Construction_Type: TcxGridDBColumn;
    gvWorkloadReport3Wood_Type_Final: TcxGridDBColumn;
    gvWorkloadReport3Finish_Type: TcxGridDBColumn;
    gvWorkloadReport3WeekDays: TcxGridDBColumn;
    SaveDialog1: TSaveDialog;
    gvWorkloadReport3Committed_Delivery_Date: TcxGridDBColumn;
    gvWorkloadReport3StartRange2: TcxGridDBColumn;
    gvWorkloadReport3EndRange: TcxGridDBColumn;
    gvMfgWorkload: TcxGridDBTableView;
    gvMfgWorkloadManufID: TcxGridDBColumn;
    gvMfgWorkloadJobSchedule_Adj: TcxGridDBColumn;
    gvMfgWorkloadBaseline: TcxGridDBColumn;
    gvMfgWorkloadCumulative: TcxGridDBColumn;
    gvMfgWorkloadExpr1: TcxGridDBColumn;
    gvMfgWorkloadJobNum: TcxGridDBColumn;
    gvMfgWorkloadPart: TcxGridDBColumn;
    gvMfgWorkloadSales_Class: TcxGridDBColumn;
    gvMfgWorkloadMfg_Start: TcxGridDBColumn;
    gvMfgWorkloadOrders: TcxGridDBColumn;
    gvMfgWorkloadConstruction_Type: TcxGridDBColumn;
    gvMfgWorkloadWood_Type_Final: TcxGridDBColumn;
    gvMfgWorkloadFinish_Type: TcxGridDBColumn;
    gvMfgWorkloadWeekDays: TcxGridDBColumn;
    gvMfgWorkloadCommitted_Delivery_Date: TcxGridDBColumn;
    gvMfgWorkloadJobID: TcxGridDBColumn;
    gvMfgWorkloadTask_ID: TcxGridDBColumn;
    gvMfgWorkloadTotalQty: TcxGridDBColumn;
    gvMfgWorkloadCompletedQty: TcxGridDBColumn;
    gvMfgWorkloadRemainingQty: TcxGridDBColumn;
    gvMfgWorkloadTaskTime: TcxGridDBColumn;
    gvMfgWorkloadDepartment: TcxGridDBColumn;
    gvMfgWorkloadWorkCell: TcxGridDBColumn;
    gvMfgWorkloadTask_Group: TcxGridDBColumn;
    gvMfgWorkloadTask_Type: TcxGridDBColumn;
    gvMfgWorkloadJobSchedule: TcxGridDBColumn;
    gvMfgWorkloadStartRange: TcxGridDBColumn;
    gvMfgWorkloadPercentComplete: TcxGridDBColumn;
    gvMfgWorkloadSchedule: TcxGridDBColumn;
    gvMfgWorkloadSort_Task: TcxGridDBColumn;
    gvMfgWorkloadSort_Dept: TcxGridDBColumn;
    gvMfgWorkloadTask_Time_MinsPerUnit: TcxGridDBColumn;
    gvMfgWorkloadTask_Time_UnitsPerHour: TcxGridDBColumn;
    gvMfgWorkloadBaseline_UnitsPerHour: TcxGridDBColumn;
    gvMfgWorkloadWorkGroup: TcxGridDBColumn;
    gvMfgWorkloadEndRange: TcxGridDBColumn;
    gvMfgWorkloadAdjRange: TcxGridDBColumn;
    gvMfgWorkloadAdj_By: TcxGridDBColumn;
    gvMfgWorkloadAdj_Date: TcxGridDBColumn;
    gvWorkloadReport3OldValue: TcxGridDBColumn;
    gvWorkloadReport3MfgWorkHours: TcxGridDBColumn;
    gvWorkloadReport3Finish_Wood_Type: TcxGridDBColumn;
    gvWorkloadReport3Finish_Finish_Color: TcxGridDBColumn;
    gvWorkloadReport3Finish_Finish_Type: TcxGridDBColumn;
    gvWorkloadReport3Num_of_Cabs: TcxGridDBColumn;
    gvWorkloadReport3Num_of_cabs_grey: TcxGridDBColumn;
    gvWorkloadReport3Num_of_cabs_yellow: TcxGridDBColumn;
    gvWorkloadReport3Num_of_Cabs_Finishing: TcxGridDBColumn;
    gvWorkloadReport3MfgEng_Comments: TcxGridDBColumn;
    gvWorkloadReport3Group_Comments: TcxGridDBColumn;
    gvWorkloadReport3CumulativeTask: TcxGridDBColumn;
    gvWorkloadReport3DeptCumulativeTask: TcxGridDBColumn;
    gvWorkloadReport3CumulativeTaskExclEng: TcxGridDBColumn;
    gvWorkloadReport3FinishAsOne: TcxGridDBColumn;
    gvWorkloadReport3IsTaskLate: TcxGridDBColumn;
    gvWorkloadReport3TaskLateDays: TcxGridDBColumn;
    gvWorkloadReport3JobComments: TcxGridDBColumn;
    gvWorkloadReport3ActualBaseline: TcxGridDBColumn;
    gvWorkloadReport3ProductivityPercent: TcxGridDBColumn;
    gvWorkloadReport3ActualCumulativeTask: TcxGridDBColumn;
    gvWorkloadReport3ActualDeptCumulativeTask: TcxGridDBColumn;
    gvWorkloadReport3ActualCumulativeTaskExclEng: TcxGridDBColumn;
    Panel1: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton3: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton2: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton4: TToolButton;
    btnExport: TToolButton;
    rgDateRange: TcxRadioGroup;
    gbCompleteDate: TcxGroupBox;
    btnToday: TSpeedButton;
    btnYesterday: TSpeedButton;
    lblCompleteDate: TLabel;
    lbDeptProductivity: TcxLabel;
    gvWorkloadReport3PartType: TcxGridDBColumn;
    gvWorkloadReport3PartID: TcxGridDBColumn;
    gvWorkloadReport3PartDescription: TcxGridDBColumn;
    gvWorkloadReport3JobName: TcxGridDBColumn;
    ToolButton5: TToolButton;
    btnLateReason: TToolButton;
    gvWorkloadReport3Closed_by_Mfg: TcxGridDBColumn;
    gvWorkloadReport3Finalized_Sales: TcxGridDBColumn;
    gvWorkloadReport3Door_Vendor: TcxGridDBColumn;
    gvWorkloadReport3Doors_Due: TcxGridDBColumn;
    gvWorkloadReport3CheckThis: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure gvScorecardTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems1GetText(
      Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
      var AText: string);
    procedure gvMfgWOScorecardMfgPercentGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvMfgWOScorecardCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure gvScorecardTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems1GetText(
      Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
      var AText: string);
    procedure gvWorkloadReport3CustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure gvWorkloadReport3ColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvWorkloadReportOrdersStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvWorkloadReport3Mfg_StartGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure btnExportClick(Sender: TObject);
    procedure gvWorkloadReportPercentCompletePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    function VarNullToZero(varValue: Variant):String;
    procedure gvWorkloadReport3Editing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    function VarNullToString(varValue: Variant):String;
    procedure edPercentKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnCalendarClick(Sender: TObject);
    procedure gvWorkloadReport3Committed_Delivery_DateGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvWorkloadReport3DataControllerFilterChanged(Sender: TObject);
    procedure rgDateRangeClick(Sender: TObject);
    procedure gvWorkloadReport3KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnTodayClick(Sender: TObject);
    procedure btnYesterdayClick(Sender: TObject);
    procedure gvWorkloadReport3EditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvWorkloadReport3FinishAsOneStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvWorkloadReport3ScheduleStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvWorkloadReport3ProductivityPercentGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure btnLateReasonClick(Sender: TObject);
    procedure gvWorkloadReport3GetCellHeight(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem;
      ACellViewInfo: TcxGridTableDataCellViewInfo; var AHeight: Integer);
    procedure ToolButton6Click(Sender: TObject);
  private
    { Private declarations }
     sButtonDown : Boolean;
     sColumn : TComponentName;
     BLoadingData : Boolean;
     HitColumn: Integer;
     bFiltered : Boolean;
  public
    { Public declarations }
    YearBeginning, YearEnding: TDateTime;
    sAccess, sPercent, sNewWorkload : string;
    sToday, sTomorrow, sTwoDays, sThreeDays : TDateTime;
    sJobID, sTaskID, sOldValue, sDepartment, sWorkstation, sTaskType, sManufID, sNewValue, sBaseline, sTotalQty, sWorkcell : String;
    sMfgCap, sMfgCap2, sMfgCap3, sMfgEnd, sMfgEnd2, sMfgEnd3, sDept : String;
    bFirstLoad : Boolean;
    dCompleteDate: TDateTime;
  end;

var
  frmWorkload2: TfrmWorkload2;
const
  cGroupByWeek    = 2;
  cGroupByMonth   = 3;
  cGroupByQuarter = 4;
  cGroupByYear    = 5;

implementation

uses
  udmMfgQuantities, ufrmDateRange, uGridOperations, ufrmMfgQuantities,
  ufrmScoreForm, cxGridExportLink, ufrmCalendar, ufrmCalendarForm, uGasBinder,
  ufrmWorkload, ufrmLateReason;

{$R *.dfm}

procedure TfrmWorkload2.btnCalendarClick(Sender: TObject);
var
  fci : TcxFilterCriteriaItemList;
begin
  Screen.cursor := crSQLWait;
  try
    if frmCalendar = nil then Application.CreateForm(TfrmCalendar, frmCalendar);
    frmCalendar.ShowModal;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmWorkload2.btnExportClick(Sender: TObject);
begin
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, cxGrid1, False, True, True, 'xls');
  end;
end;

procedure TfrmWorkload2.btnLateReasonClick(Sender: TObject);
var
  frmLateReason: TfrmLateReason;
begin
  try
    frmLateReason := TfrmLateReason.Create(Self);
    with frmLateReason do
    begin
      Department := sDept;
      ShowModal;
    end;
  finally
    frmLateReason.Free;
  end;
end;

procedure TfrmWorkload2.btnTodayClick(Sender: TObject);
begin
  dCompleteDate := Now();
  lblCompleteDate.Caption := DateToStr(dCompleteDate);
end;

procedure TfrmWorkload2.btnYesterdayClick(Sender: TObject);
begin
  dCompleteDate := (Now()-1);
  lblCompleteDate.Caption := DateToStr(dCompleteDate);
end;

procedure TfrmWorkload2.edPercentKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then SendMessage(Self.Handle,WM_NEXTDLGCTL,0,0);
  if Key = VK_DOWN then SendMessage(Self.Handle,WM_NEXTDLGCTL,0,0);
end;

procedure TfrmWorkload2.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  FreeAndNil(frmWorkload2);
end;

procedure TfrmWorkload2.FormCreate(Sender: TObject);
begin
  bFirstLoad := True;
end;

procedure TfrmWorkload2.FormShow(Sender: TObject);
var
  sSql1 : String;
  i, iRecIndex, iBaseline, iTotal : Integer; fci : TcxFilterCriteriaItemList;
  Total, HoursPerJob, Cumulutive : real;
  colIndex, frmWidth : integer;
  sTime: String;
begin
  dCompleteDate := Now;
  lblCompleteDate.Caption := DateToStr(dCompleteDate);

  gbCompleteDate.Visible := (sDept = 'Finishing') or (sDept = 'Final Assembly') or (sDept = 'Milling');

  if (sDept = 'Finishing') or (sDept = 'Final Assembly') or (sDept = 'Milling') then
  begin
    if HourOf(TimeOf(Now)) < 3 then
    begin
      dCompleteDate := (Now()-1);
      lblCompleteDate.Caption := DateToStr(dCompleteDate);
    end;
  end;

  //UPDATE OLD VALUES TO MATCH CURRENT PERCENT, Schedule to NULL
  with dmMfgQuantities.ADOCommand1 do
  begin
    CommandText :=
      'UPDATE Mfg_Workload SET OldValue = PercentComplete, LastUpdated_Date = NULL '+
      'WHERE OldValue <> PercentComplete OR LastUpdated_Date IS NOT NULL';
    Execute;
  end;

  //CUSTOM FIELDS PER DEPT

  // Hide All Columns
  for i := 0 to gvWorkloadReport3.ColumnCount - 1 do
  begin
    gvWorkloadReport3.Columns[i].Visible := False;
  end;

  {$region 'Storage'}
  colIndex := 0;
  if (sDept = 'Storage') then
  begin
    gvWorkloadReport3JobNum.Visible := True;
    gvWorkloadReport3JobNum.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Part.Visible := True;
    gvWorkloadReport3Part.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Mfg_Start.Visible := True;
    gvWorkloadReport3Mfg_Start.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Orders.Visible := True;
    gvWorkloadReport3Orders.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3TotalQty.Visible := True;
    gvWorkloadReport3TotalQty.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3PercentComplete.Visible := True;
    gvWorkloadReport3PercentComplete.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Wood_Type_Final.Visible := True;
    gvWorkloadReport3Wood_Type_Final.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Task_Type.Visible := True;
    gvWorkloadReport3Task_Type.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Construction_Type.Visible := True;
    gvWorkloadReport3Construction_Type.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Task_Hours_Remaining.Visible := True;
    gvWorkloadReport3Task_Hours_Remaining.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Task_Hours_Remaining.Visible := True;
    gvWorkloadReport3Task_Hours_Remaining.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3JobSchedule_Adj.Visible := True;
    gvWorkloadReport3JobSchedule_Adj.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Schedule.Visible := True;
    gvWorkloadReport3Schedule.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3TaskLateDays.Visible := True;
    gvWorkloadReport3TaskLateDays.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Group_Comments.Visible := True;
    gvWorkloadReport3Group_Comments.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3JobComments.Visible := True;
    gvWorkloadReport3JobComments.Index := colIndex;
  end;
  {$endregion}

  {$region 'Molding'}
  colIndex := 0;
  if (sDept = 'Molding') then
  begin
    gvWorkloadReport3JobNum.Visible := True;
    gvWorkloadReport3JobNum.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Part.Visible := True;
    gvWorkloadReport3Part.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Mfg_Start.Visible := True;
    gvWorkloadReport3Mfg_Start.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Orders.Visible := True;
    gvWorkloadReport3Orders.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3TotalQty.Visible := True;
    gvWorkloadReport3TotalQty.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3PercentComplete.Visible := True;
    gvWorkloadReport3PercentComplete.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Wood_Type_Final.Visible := True;
    gvWorkloadReport3Wood_Type_Final.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Finish_Finish_Color.Visible := True;
    gvWorkloadReport3Finish_Finish_Color.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Task_Type.Visible := True;
    gvWorkloadReport3Task_Type.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Construction_Type.Visible := True;
    gvWorkloadReport3Construction_Type.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Task_Hours_Remaining.Visible := True;
    gvWorkloadReport3Task_Hours_Remaining.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Task_Hours_Remaining.Visible := True;
    gvWorkloadReport3Task_Hours_Remaining.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3JobSchedule_Adj.Visible := True;
    gvWorkloadReport3JobSchedule_Adj.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Schedule.Visible := True;
    gvWorkloadReport3Schedule.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3TaskLateDays.Visible := True;
    gvWorkloadReport3TaskLateDays.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Group_Comments.Visible := True;
    gvWorkloadReport3Group_Comments.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3JobComments.Visible := True;
    gvWorkloadReport3JobComments.Index := colIndex;
  end;
  {$endregion}

  {$region 'Engineering'}
  colIndex := 0;
  if sDept = 'Engineering' then
  begin
    gvWorkloadReport3JobNum.Visible := True;
    gvWorkloadReport3JobNum.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Part.Visible := True;
    gvWorkloadReport3Part.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Mfg_Start.Visible := True;
    gvWorkloadReport3Mfg_Start.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Orders.Visible := True;
    gvWorkloadReport3Orders.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3TotalQty.Visible := True;
    gvWorkloadReport3TotalQty.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3PercentComplete.Visible := True;
    gvWorkloadReport3PercentComplete.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Wood_Type_Final.Visible := True;
    gvWorkloadReport3Wood_Type_Final.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Task_Type.Visible := True;
    gvWorkloadReport3Task_Type.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Construction_Type.Visible := True;
    gvWorkloadReport3Construction_Type.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Task_Hours_Remaining.Visible := True;
    gvWorkloadReport3Task_Hours_Remaining.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3BaselineHrs_Remaining.Visible := True;
    gvWorkloadReport3BaselineHrs_Remaining.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3ActualBaseline.Visible := True;
    gvWorkloadReport3ActualBaseline.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3JobSchedule_Adj.Visible := True;
    gvWorkloadReport3JobSchedule_Adj.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Schedule.Visible := True;
    gvWorkloadReport3Schedule.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3TaskLateDays.Visible := True;
    gvWorkloadReport3TaskLateDays.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3MfgEng_Comments.Visible := True;
    gvWorkloadReport3MfgEng_Comments.Visible := True;
    Inc(colIndex);
    gvWorkloadReport3JobComments.Visible := True;
    gvWorkloadReport3JobComments.Index := colIndex;
  end;
  {$endregion}

  {$region 'Finishing'}
  colIndex := 0;
  if (sDept = 'Finishing') then
  begin
    gvWorkloadReport3JobNum.Visible := True;
    gvWorkloadReport3JobNum.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Part.Visible := True;
    gvWorkloadReport3Part.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Mfg_Start.Visible := True;
    gvWorkloadReport3Mfg_Start.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Orders.Visible := True;
    gvWorkloadReport3Orders.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3TotalQty.Visible := True;
    gvWorkloadReport3TotalQty.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3PercentComplete.Visible := True;
    gvWorkloadReport3PercentComplete.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Finish_Wood_Type.Visible := True;
    gvWorkloadReport3Finish_Wood_Type.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Finish_Finish_Type.Visible := True;
    gvWorkloadReport3Finish_Finish_Type.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Finish_Finish_Color.Visible := True;
    gvWorkloadReport3Finish_Finish_Color.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Task_Type.Visible := True;
    gvWorkloadReport3Task_Type.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Construction_Type.Visible := True;
    gvWorkloadReport3Construction_Type.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3ActualBaseline.Visible := True;
    gvWorkloadReport3ActualBaseline.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Schedule.Visible := True;
    gvWorkloadReport3Schedule.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3CheckThis.Visible := True;
    gvWorkloadReport3CheckThis.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Group_Comments.Visible := True;
    gvWorkloadReport3Group_Comments.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Num_of_Cabs_Finishing.Visible := True;
    gvWorkloadReport3Num_of_Cabs_Finishing.Index := colIndex;
  end;
  {$endregion}

  {$region 'Milling'}
  colIndex := 0;
  if (sDept = 'Milling') then
  begin
    gvWorkloadReport3JobNum.Visible := True;
    gvWorkloadReport3JobNum.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Part.Visible := True;
    gvWorkloadReport3Part.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Mfg_Start.Visible := True;
    gvWorkloadReport3Mfg_Start.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Orders.Visible := True;
    gvWorkloadReport3Orders.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3TotalQty.Visible := True;
    gvWorkloadReport3TotalQty.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3PercentComplete.Visible := True;
    gvWorkloadReport3PercentComplete.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Task_Type.Visible := True;
    gvWorkloadReport3Task_Type.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Wood_Type_Final.Visible := True;
    gvWorkloadReport3Wood_Type_Final.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Finish_Type.Visible := True;
    gvWorkloadReport3Finish_Type.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Construction_Type.Visible := True;
    gvWorkloadReport3Construction_Type.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Task_Hours_Remaining.Visible := True;
    gvWorkloadReport3Task_Hours_Remaining.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Schedule.Visible := True;
    gvWorkloadReport3Schedule.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3TaskLateDays.Visible := True;
    gvWorkloadReport3TaskLateDays.Index := colIndex;
  end;
  {$endregion}

  {$region 'Door'}
  colIndex := 0;
  if (sDept = 'Door') then
  begin
    gvWorkloadReport3JobNum.Visible := True;
    gvWorkloadReport3JobNum.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Part.Visible := True;
    gvWorkloadReport3Part.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Mfg_Start.Visible := True;
    gvWorkloadReport3Mfg_Start.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Orders.Visible := True;
    gvWorkloadReport3Orders.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3FinishAsOne.Visible := True;
    gvWorkloadReport3FinishAsOne.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3TotalQty.Visible := True;
    gvWorkloadReport3TotalQty.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3PercentComplete.Visible := True;
    gvWorkloadReport3PercentComplete.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Finish_Wood_Type.Visible := True;
    gvWorkloadReport3Finish_Wood_Type.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Finish_Finish_Type.Visible := True;
    gvWorkloadReport3Finish_Finish_Type.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Finish_Finish_Color.Visible := True;
    gvWorkloadReport3Finish_Finish_Color.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Task_Type.Visible := True;
    gvWorkloadReport3Task_Type.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Construction_Type.Visible := True;
    gvWorkloadReport3Construction_Type.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Task_Hours_Remaining.Visible := True;
    gvWorkloadReport3Task_Hours_Remaining.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Schedule.Visible := True;
    gvWorkloadReport3Schedule.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3TaskLateDays.Visible := True;
    gvWorkloadReport3TaskLateDays.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Door_Vendor.Visible := True;
    gvWorkloadReport3Door_Vendor.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Doors_Due.Visible := True;
    gvWorkloadReport3Doors_Due.Index := colIndex;
  end;
  {$endregion}

  {$region 'Face Frame'}
  colIndex := 0;
  if (sDept = 'Face Frame') then
  begin
    gvWorkloadReport3JobNum.Visible := True;
    gvWorkloadReport3JobNum.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Part.Visible := True;
    gvWorkloadReport3Part.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Mfg_Start.Visible := True;
    gvWorkloadReport3Mfg_Start.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Orders.Visible := True;
    gvWorkloadReport3Orders.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3TotalQty.Visible := True;
    gvWorkloadReport3TotalQty.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3PercentComplete.Visible := True;
    gvWorkloadReport3PercentComplete.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Wood_Type_Final.Visible := True;
    gvWorkloadReport3Wood_Type_Final.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Task_Type.Visible := True;
    gvWorkloadReport3Task_Type.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3PartDescription.Visible := True;
    gvWorkloadReport3PartDescription.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Construction_Type.Visible := True;
    gvWorkloadReport3Construction_Type.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Task_Hours_Remaining.Visible := True;
    gvWorkloadReport3Task_Hours_Remaining.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Schedule.Visible := True;
    gvWorkloadReport3Schedule.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3TaskLateDays.Visible := True;
    gvWorkloadReport3TaskLateDays.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3BaselineHrs_Remaining.Visible := True;
    gvWorkloadReport3BaselineHrs_Remaining.Index := colIndex;
  end;
  {$endregion}

  {$region 'Sanding'}
  colIndex := 0;
  if (sDept = 'Sanding') then
  begin
    gvWorkloadReport3JobNum.Visible := True;
    gvWorkloadReport3JobNum.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Part.Visible := True;
    gvWorkloadReport3Part.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Mfg_Start.Visible := True;
    gvWorkloadReport3Mfg_Start.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Orders.Visible := True;
    gvWorkloadReport3Orders.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3TotalQty.Visible := True;
    gvWorkloadReport3TotalQty.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3PercentComplete.Visible := True;
    gvWorkloadReport3PercentComplete.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Wood_Type_Final.Visible := True;
    gvWorkloadReport3Wood_Type_Final.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Finish_Finish_Type.Visible := True;
    gvWorkloadReport3Finish_Finish_Type.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Finish_Finish_Color.Visible := True;
    gvWorkloadReport3Finish_Finish_Color.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Task_Type.Visible := True;
    gvWorkloadReport3Task_Type.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Construction_Type.Visible := True;
    gvWorkloadReport3Construction_Type.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Task_Hours_Remaining.Visible := True;
    gvWorkloadReport3Task_Hours_Remaining.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Schedule.Visible := True;
    gvWorkloadReport3Schedule.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3TaskLateDays.Visible := True;
    gvWorkloadReport3TaskLateDays.Index := colIndex;
  end;
  {$endregion}

  {$region 'Nailing'}
  colIndex := 0;
  if (sDept = 'Nailing') then
  begin
    gvWorkloadReport3JobNum.Visible := True;
    gvWorkloadReport3JobNum.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Part.Visible := True;
    gvWorkloadReport3Part.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Mfg_Start.Visible := True;
    gvWorkloadReport3Mfg_Start.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Orders.Visible := True;
    gvWorkloadReport3Orders.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3TotalQty.Visible := True;
    gvWorkloadReport3TotalQty.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3PercentComplete.Visible := True;
    gvWorkloadReport3PercentComplete.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Wood_Type_Final.Visible := True;
    gvWorkloadReport3Wood_Type_Final.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Task_Type.Visible := True;
    gvWorkloadReport3Task_Type.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Construction_Type.Visible := True;
    gvWorkloadReport3Construction_Type.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Task_Hours_Remaining.Visible := True;
    gvWorkloadReport3Task_Hours_Remaining.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Schedule.Visible := True;
    gvWorkloadReport3Schedule.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3TaskLateDays.Visible := True;
    gvWorkloadReport3TaskLateDays.Index := colIndex;
  end;
  {$endregion}

  {$region 'Final Assembly'}
  colIndex := 0;
  if (sDept = 'Final Assembly') then
  begin
    gvWorkloadReport3JobNum.Visible := True;
    gvWorkloadReport3JobNum.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Part.Visible := True;
    gvWorkloadReport3Part.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Mfg_Start.Visible := True;
    gvWorkloadReport3Mfg_Start.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Orders.Visible := True;
    gvWorkloadReport3Orders.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3TotalQty.Visible := True;
    gvWorkloadReport3TotalQty.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3PercentComplete.Visible := True;
    gvWorkloadReport3PercentComplete.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Task_Type.Visible := True;
    gvWorkloadReport3Task_Type.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Wood_Type_Final.Visible := True;
    gvWorkloadReport3Wood_Type_Final.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Construction_Type.Visible := True;
    gvWorkloadReport3Construction_Type.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Task_Hours_Remaining.Visible := True;
    gvWorkloadReport3Task_Hours_Remaining.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Schedule.Visible := True;
    gvWorkloadReport3Schedule.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3TaskLateDays.Visible := True;
    gvWorkloadReport3TaskLateDays.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Group_Comments.Visible := True;
    gvWorkloadReport3Group_Comments.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3JobComments.Visible := True;
    gvWorkloadReport3JobComments.Index := colIndex;
  end;
  {$endregion}

  {$region 'Custom'}
  colIndex := 0;
  if (sDept = 'Custom') then
  begin
    gvWorkloadReport3JobNum.Visible := True;
    gvWorkloadReport3JobNum.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Part.Visible := True;
    gvWorkloadReport3Part.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Mfg_Start.Visible := True;
    gvWorkloadReport3Mfg_Start.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Orders.Visible := True;
    gvWorkloadReport3Orders.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3TotalQty.Visible := True;
    gvWorkloadReport3TotalQty.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3PercentComplete.Visible := True;
    gvWorkloadReport3PercentComplete.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Task_Type.Visible := True;
    gvWorkloadReport3Task_Type.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Wood_Type_Final.Visible := True;
    gvWorkloadReport3Wood_Type_Final.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Construction_Type.Visible := True;
    gvWorkloadReport3Construction_Type.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Committed_Delivery_Date.Visible := True;
    gvWorkloadReport3Committed_Delivery_Date.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Task_Hours_Remaining.Visible := True;
    gvWorkloadReport3Task_Hours_Remaining.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Schedule.Visible := True;
    gvWorkloadReport3Schedule.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3TaskLateDays.Visible := True;
    gvWorkloadReport3TaskLateDays.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3Group_Comments.Visible := True;
    gvWorkloadReport3Group_Comments.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3JobComments.Visible := True;
    gvWorkloadReport3JobComments.Index := colIndex;
    Inc(colIndex);
    gvWorkloadReport3BaselineHrs_Remaining.Visible := True;
    gvWorkloadReport3BaselineHrs_Remaining.Index := colIndex;
  end;
  {$endregion}

  if sDept = 'Engineering' then
  begin
    gvWorkloadReport3DeptCumulativeTask.SortIndex := 1;
    gvWorkloadReport3DeptCumulativeTask.SortOrder := TcxDataSortOrder.soAscending;
  end
  else
  begin
    gvWorkloadReport3ActualCumulativeTaskExclEng.SortIndex := 1;
    gvWorkloadReport3ActualCumulativeTaskExclEng.SortOrder := TcxDataSortOrder.soAscending;
  end;

  // Resize form
  frmWidth := 45;
  for i := 0 to gvWorkloadReport3.ColumnCount - 1 do
  begin
    if gvWorkloadReport3.Columns[i].Visible then
      frmWidth := frmWidth + gvWorkloadReport3.Columns[i].Width + 2;
  end;
  Self.Width := frmWidth;

  frmWorkload2.Caption := ' '''+sDept+''' ' + ' Department Schedule';
  SaveGridToRegistry(gvWorkloadReport3);
  dxComponentPrinter1Link1.ReportTitle.Text := sDept + ' : ' + 'Full Schedule' + DateToStr(Now);
  rgDateRange.ItemIndex := 0;
end;

procedure TfrmWorkload2.gvMfgWOScorecardCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  //inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmWorkload2.gvMfgWOScorecardMfgPercentGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  if (AText <> NULL) AND (AText <> '') then
  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

procedure TfrmWorkload2.gvScorecardTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems1GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: string);
begin
  if (AText <> NULL) AND (AText <> '') then
  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

procedure TfrmWorkload2.gvScorecardTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems1GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: string);
begin
  if (AText <> NULL) AND (AText <> '') then
  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

procedure TfrmWorkload2.gvWorkloadReport3ColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmWorkload2.gvWorkloadReport3Committed_Delivery_DateGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
var
  DateVal: TDateTime;
  sDate: ShortString;
begin
  if Pos(':',AText) > 0 then
  begin
    AText := Copy(AText, Pos(':',AText)+1, Length(AText));
    Trim(AText);
  end;

  if AText = '1/1/1900' then AText := 'NA' else

  if AText <> '' then
  begin
    DateVal := StrToDateTime(AText);
    sDate   := IntToStr(YearOf(DateVal));
    if Length(sDate) = 4 then
    begin
      sDate[1] := #0;
      sDate[2] := #0;
      sDate := Trim(sDate);
    end;
    AText:= IntToStr(MonthOf(DateVal)) + '/' + IntToStr(DayOf(DateVal)) + '/' + sDate;
  end;
end;

procedure TfrmWorkload2.gvWorkloadReport3CustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmWorkload2.gvWorkloadReport3DataControllerFilterChanged(
  Sender: TObject);
begin
  sWorkstation  := gvWorkloadReport3.DataController.GetValue(gvWorkloadReport3.Controller.SelectedRecords[0].RecordIndex, gvWorkloadReport3Task_Group.Index);
  dxComponentPrinter1Link1.ReportTitle.Text := sDept + ' : ' + ' '''+sWorkstation+''' ' + DateToStr(Now);
  PCTExpandAll1.Click;
end;

procedure TfrmWorkload2.gvWorkloadReport3Editing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if ((AItem = gvWorkloadReport3PercentComplete) or
       (AItem = gvWorkloadReport3MfgEng_Comments) or
        (AItem = gvWorkloadReport3Group_Comments) or
          (AItem = gvWorkloadReport3CheckThis)) then
    AAllow := True;
end;

procedure TfrmWorkload2.gvWorkloadReport3EditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
var
  AGridView: TcxGridDBTableView;
begin
  if (Key = VK_RETURN) then
  begin
    AGridView := Sender as TcxGridDBTableView;
    AGridView.Controller.FocusNextRecord(AGridView.Controller.FocusedRecordIndex, not (ssShift in Shift), true, false, false);
    Key := 0;
  end;

  if Key = VK_TAB then Key:= VK_DOWN
end;

procedure TfrmWorkload2.gvWorkloadReport3FinishAsOneStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  if ARecord.Values[gvWorkloadReport3FinishAsOne.Index] = True then AStyle := dmMfgQuantities.cxStyle13;
end;

procedure TfrmWorkload2.gvWorkloadReport3GetCellHeight(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem;
  ACellViewInfo: TcxGridTableDataCellViewInfo; var AHeight: Integer);
begin
  if AHeight < 40 then AHeight := 40;
end;

procedure TfrmWorkload2.gvWorkloadReport3KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  AGridSite: TcxGridSite;
  AGridView: TcxGridDBTableView;
begin
  if Key = VK_RETURN then
  begin
    AGridSite := Sender as TcxGridSite;
    AGridView := AGridSite.GridView as TcxGridDBTableView;
    AGridView.Controller.FocusNextRecord(AGridView.Controller.FocusedRecordIndex, not (ssShift in Shift), true, false, false);
    Key := 0;
  end;

  if Key = VK_TAB then Key:= VK_DOWN
end;

procedure TfrmWorkload2.gvWorkloadReport3Mfg_StartGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
var DateVal: TDateTime;
    sDate: ShortString;
begin
  if Pos(':',AText) > 0 then
  begin
    AText := Copy(AText, Pos(':',AText)+1, Length(AText));
    Trim(AText);
  end;

  if AText = '1/1/1900' then AText := 'NA' else

  if AText <> '' then
  begin
    DateVal := StrToDateTime(AText);
    sDate   := IntToStr(YearOf(DateVal));
    if Length(sDate) = 4 then
    begin
      sDate[1] := #0;
      sDate[2] := #0;
      sDate := Trim(sDate);
    end;
    AText:= IntToStr(MonthOf(DateVal)) + '/' + IntToStr(DayOf(DateVal)) + '/' + sDate;
  end;
end;

procedure TfrmWorkload2.gvWorkloadReport3ProductivityPercentGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  if AText <> '' then AText := AText + ' %';
end;

procedure TfrmWorkload2.gvWorkloadReport3ScheduleStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  IsLate: TcxCustomGridTableItem;
begin
  IsLate := (Sender as TcxGridDBTableView).GetColumnByFieldName('IsTaskLate');

  if (IsLate <> nil) and
     (UpperCase(VarToStr(ARecord.Values[IsLate.Index])) = 'Y') then
    aStyle := dmMfgQuantities.styIsLate;
end;

procedure TfrmWorkload2.gvWorkloadReportOrdersStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  //Color order field by the day of the week
  if (ARecord.Values[gvWorkloadReport3WeekDays.Index]) = 'Monday' then  AStyle := dmMfgQuantities.styMonday;
  if (ARecord.Values[gvWorkloadReport3WeekDays.Index]) = 'Tuesday' then  AStyle := dmMfgQuantities.styTuesday;
  if (ARecord.Values[gvWorkloadReport3WeekDays.Index]) = 'Wednesday' then  AStyle := dmMfgQuantities.styWednesday;
  if (ARecord.Values[gvWorkloadReport3WeekDays.Index]) = 'Thursday' then  AStyle := dmMfgQuantities.styThursday;
  if (ARecord.Values[gvWorkloadReport3WeekDays.Index]) = 'Friday' then  AStyle := dmMfgQuantities.styFriday;
  if (ARecord.Values[gvWorkloadReport3WeekDays.Index]) = 'Saturday' then  AStyle := dmMfgQuantities.stySaturday;
end;

procedure TfrmWorkload2.gvWorkloadReportPercentCompletePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var
  sJobID, sTaskID, sOldValue, sNewValue, sCompletedQty, sBaseline, sSql, sDepartment, sWorkstation, sTaskType, sManufID, sOldValue2, sWorkcell : String;
  iManufID : Integer;
  sSchedule : String;
begin
  //Set variables
  sJobID      := gvWorkloadReport3.DataController.GetValue(gvWorkloadReport3.Controller.SelectedRecords[0].RecordIndex, gvWorkloadReport3JobID.Index);
  sTaskID     := gvWorkloadReport3.DataController.GetValue(gvWorkloadReport3.Controller.SelectedRecords[0].RecordIndex, gvWorkloadReport3Task_ID.Index);
  sOldValue   := VarNullToZero(gvWorkloadReport3.DataController.DataSet.FieldValues['PercentComplete']);
  sDepartment := gvWorkloadReport3.DataController.GetValue(gvWorkloadReport3.Controller.SelectedRecords[0].RecordIndex, gvWorkloadReport3Sort_Dept.Index);
  sWorkstation:= gvWorkloadReport3.DataController.GetValue(gvWorkloadReport3.Controller.SelectedRecords[0].RecordIndex, gvWorkloadReport3Task_Group.Index);
  sTaskType   := VarNullToString(gvWorkloadReport3.DataController.GetValue(gvWorkloadReport3.Controller.SelectedRecords[0].RecordIndex, gvWorkloadReport3Task_Type.Index));
  sManufID    := gvWorkloadReport3.DataController.GetValue(gvWorkloadReport3.Controller.SelectedRecords[0].RecordIndex, gvWorkloadReport3ManufID.Index);
  sSchedule   := gvWorkloadReport3.DataController.GetValue(gvWorkloadReport3.Controller.SelectedRecords[0].RecordIndex, gvWorkloadReport3Schedule.Index);
  iManufID    := StrToInt(sManufID);
  sWorkcell   := VarNullToString(gvWorkloadReport3.DataController.GetValue(gvWorkloadReport3.Controller.SelectedRecords[0].RecordIndex, gvWorkloadReport3WorkCell.Index));

  //prevent NULL
  if DisplayValue = '' then
  begin
    DisplayValue := sOldValue;
    Exit;
    Toolbar1.Setfocus;
  end;

  //prevent percentages larger than 100% being entered
  if (DisplayValue > 1) or (DisplayValue = '.') then
  begin
    DisplayValue := sOldValue;
    Abort;
  end;

  sOldValue2    := sOldValue    *  gvWorkloadReport3.DataController.DataSet.FieldValues['TotalQty'];
  sCompletedQty := DisplayValue * gvWorkloadReport3.DataController.DataSet.FieldValues['TotalQty'];
  sNewValue     := DisplayValue;

  sSql :=
      'UPDATE Manuf_Task_Quantities SET '+
              ' CompletedQty     = '+QuotedStr(sCompletedQty)+
              ',OldValue         = '+QuotedStr(sOldValue2)+
              ',LastUpdatedBy    = '+QuotedStr(gasBinder.UserID)+
              ',LastUpdated_Date = '+QuotedStr(DateTimeToStr(Now))+
              ',OldCompletedQty =  '+QuotedStr(sOldValue2)+
              ',TaskCompleteDate = '+QuotedStr(DateTimeToStr(dCompleteDate))+
      ' WHERE ManufID = '+sManufID;

  dmMfgQuantities.ADOCommand1.CommandText := sSql;
  dmMfgQuantities.ADOCommand1.Execute;
end;

procedure TfrmWorkload2.rgDateRangeClick(Sender: TObject);
var
  ChosenItem : Variant;
begin
  Screen.Cursor := crSQLWait;
  if sDept = 'Master Schedule' then sDept := '';

  ChosenItem := rgDateRange.ItemIndex; // its a zero based array
  case ChosenItem of
    0: // its a zero based array
      begin
      //PULL DATA
        with dmMfgQuantities.qryWorkload2 do
        begin
          Close;
          sql.Clear;
          sql.Add('SELECT * FROM Mfg_Workload WHERE Department = '''+sDept+''' ORDER BY JobSchedule_Adj');
          Open;
          if RecordCount < 1 then
          begin
            MessageDlg('There are no available records to show at this time.', mtInformation, [mbOK], 0);
            exit;
          end;
        end;
        with gvWorkloadReport3.DataController.Filter do
        begin
          Clear;
          Root.BoolOperatorKind := fboAND;
          AddItem(Root,gvWorkloadReport3Schedule, foLike, '%Today', 'Today' );
          Active := True;
        end;
        PCTExpandAll1.Click;
      end;
    1:
      begin
      //PULL DATA
        with dmMfgQuantities.qryWorkload2 do
        begin
          Close;
          sql.Clear;
          sql.Add('SELECT * FROM Mfg_Workload WHERE Department = '''+sDept+''' ORDER BY JobSchedule_Adj');
          Open;
          if RecordCount < 1 then
          begin
            MessageDlg('There are no available records to show at this time.', mtInformation, [mbOK], 0);
            exit;
          end;
        end;
        with gvWorkloadReport3.DataController.Filter do
        begin
          Clear;
          Root.BoolOperatorKind := fboAND;
          AddItem(Root,gvWorkloadReport3Schedule, foLike, '%Tomorrow', 'Tomorrow' );
          Active := True;
        end;
        PCTExpandAll1.Click;
      end;

    2: // its a zero based array
      begin
      //PULL DATA
        with dmMfgQuantities.qryWorkload2 do
        begin
          Close;
          sql.Clear;
          sql.Add('SELECT * FROM Mfg_Workload WHERE Department = '''+sDept+''' AND RemainingQty > 0 ORDER BY JobSchedule_Adj');
          Open;
        end;
        with gvWorkloadReport3.DataController.Filter do
        begin
          Clear;
          Active := True;
        end;
        PCTExpandAll1.Click;
      end;
  end;

  lbDeptProductivity.Caption := ' '+sDept +' Productivity: '+
      dmMfgQuantities.qryWorkload2.FieldByName('ProductivityPercent').AsString + '%';

  Screen.Cursor := crDefault;
end;

function TfrmWorkload2.VarNullToZero(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := '0'
  else
    Result := varValue;
end;

function TfrmWorkload2.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmWorkload2.ToolButton6Click(Sender: TObject);
var
  fci, fci2: TcxFilterCriteriaItemList;
begin
  with gvWorkloadReport3.DataController.Filter do
  begin
    Clear;
    Root.Clear;
    fci := Root.AddItemList(fboOR);
    fci.AddItem(gvWorkloadReport3Schedule,foLike, '(00) Today', '(00) Today');
    fci2 := fci.AddItemList(fboAND);
    fci2.AddItem(gvWorkloadReport3Schedule, foLike, '(01) Tomorrow', '(01) Tomorrow');
    fci2.AddItem(gvWorkloadReport3ActualDeptCumulativeTask, foNotEqual, NULL, 'Blank');
    Active := True;
  end;
end;

end.

