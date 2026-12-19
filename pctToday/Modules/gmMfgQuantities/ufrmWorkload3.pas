unit ufrmWorkload3;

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
  cxCheckBox, dxCore, dxPSPrVwAdv, dxPSPrVwRibbon, dxBarBuiltInMenu,
  Data.Win.ADODB, System.UITypes, dxUIAClasses, IniFiles;

type
  TfrmWorkload3 = class(TForm)
    dxComponentPrinter1: TdxComponentPrinter;
    cxGridPopupMenu1: TcxGridPopupMenu;
    grdWorkLoad: TcxGrid;
    tvWorkLoad: TcxGridDBTableView;
    lvWorkLoad: TcxGridLevel;
    tvWorkLoadDepartment: TcxGridDBColumn;
    tvWorkLoadTask_Group: TcxGridDBColumn;
    tvWorkLoadRemainingQty: TcxGridDBColumn;
    tvWorkLoadTask_Hours_Remaining: TcxGridDBColumn;
    tvWorkLoadBaselineHrs_Remaining: TcxGridDBColumn;
    tvWorkLoadJobSchedule: TcxGridDBColumn;
    tvWorkLoadStartRange: TcxGridDBColumn;
    tvWorkLoadJobSchedule_Adj: TcxGridDBColumn;
    dxComponentPrinter1Link1: TdxGridReportLink;
    tvWorkLoadManufID: TcxGridDBColumn;
    tvWorkLoadWorkCell: TcxGridDBColumn;
    tvWorkLoadJobID: TcxGridDBColumn;
    tvWorkLoadTask_ID: TcxGridDBColumn;
    tvWorkLoadTotalQty: TcxGridDBColumn;
    tvWorkLoadCompletedQty: TcxGridDBColumn;
    tvWorkLoadPercentComplete: TcxGridDBColumn;
    tvWorkLoadJobNum: TcxGridDBColumn;
    tvWorkLoadPart: TcxGridDBColumn;
    tvWorkLoadSales_Class: TcxGridDBColumn;
    tvWorkLoadMfg_Start: TcxGridDBColumn;
    tvWorkLoadSchedule: TcxGridDBColumn;
    tvWorkLoadSort_Dept: TcxGridDBColumn;
    tvWorkLoadTask_Time_MinsPerUnit: TcxGridDBColumn;
    tvWorkLoadTask_Time_UnitsPerHour: TcxGridDBColumn;
    tvWorkLoadBaseline_UnitsPerHour: TcxGridDBColumn;
    tvWorkLoadTask_Type: TcxGridDBColumn;
    tvWorkLoadSort_Task: TcxGridDBColumn;
    tvWorkLoadWorkGroup: TcxGridDBColumn;
    tvWorkLoadOrders: TcxGridDBColumn;
    tvWorkLoadConstruction_Type: TcxGridDBColumn;
    tvWorkLoadWood_Type_Final: TcxGridDBColumn;
    tvWorkLoadFinish_Type: TcxGridDBColumn;
    tvWorkLoadWeekDays: TcxGridDBColumn;
    SaveDialog1: TSaveDialog;
    tvWorkLoadCommitted_Delivery_Date: TcxGridDBColumn;
    tvWorkLoadStartRange2: TcxGridDBColumn;
    tvWorkLoadEndRange: TcxGridDBColumn;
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
    tvWorkLoadOldValue: TcxGridDBColumn;
    tvWorkLoadMfgWorkHours: TcxGridDBColumn;
    tvWorkLoadFinish_Wood_Type: TcxGridDBColumn;
    tvWorkLoadFinish_Finish_Color: TcxGridDBColumn;
    tvWorkLoadFinish_Finish_Type: TcxGridDBColumn;
    tvWorkLoadNum_of_Cabs: TcxGridDBColumn;
    tvWorkLoadNum_of_cabs_grey: TcxGridDBColumn;
    tvWorkLoadNum_of_cabs_yellow: TcxGridDBColumn;
    tvWorkLoadNum_of_Cabs_Finishing: TcxGridDBColumn;
    tvWorkLoadMfgEng_Comments: TcxGridDBColumn;
    tvWorkLoadGroup_Comments: TcxGridDBColumn;
    tvWorkLoadCumulativeTask: TcxGridDBColumn;
    tvWorkLoadDeptCumulativeTask: TcxGridDBColumn;
    tvWorkLoadCumulativeTaskExclEng: TcxGridDBColumn;
    tvWorkLoadFinishAsOne: TcxGridDBColumn;
    tvWorkLoadIsTaskLate: TcxGridDBColumn;
    tvWorkLoadTaskLateDays: TcxGridDBColumn;
    tvWorkLoadJobComments: TcxGridDBColumn;
    tvWorkLoadActualBaseline: TcxGridDBColumn;
    tvWorkLoadProductivityPercent: TcxGridDBColumn;
    tvWorkLoadActualCumulativeTask: TcxGridDBColumn;
    tvWorkLoadActualDeptCumulativeTask: TcxGridDBColumn;
    tvWorkLoadActualCumulativeTaskExclEng: TcxGridDBColumn;
    Panel1: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton3: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton2: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton4: TToolButton;
    btnExport: TToolButton;
    rgDateRange: TcxRadioGroup;
    gbCompleteDate: TcxGroupBox;
    btnToday: TSpeedButton;
    btnYesterday: TSpeedButton;
    lblCompleteDate: TLabel;
    lbDeptProductivity: TcxLabel;
    tvWorkLoadPartType: TcxGridDBColumn;
    tvWorkLoadPartID: TcxGridDBColumn;
    tvWorkLoadPartDescription: TcxGridDBColumn;
    tvWorkLoadJobName: TcxGridDBColumn;
    ToolButton5: TToolButton;
    btnLateReason: TToolButton;
    tvWorkLoadClosed_by_Mfg: TcxGridDBColumn;
    tvWorkLoadFinalized_Sales: TcxGridDBColumn;
    tvWorkLoadDoor_Vendor: TcxGridDBColumn;
    tvWorkLoadDoors_Due: TcxGridDBColumn;
    tvWorkLoadCheckThis: TcxGridDBColumn;
    tvWorkLoadLateReason: TcxGridDBColumn;
    tvWorkLoadCADTool: TcxGridDBColumn;
    tvWorkLoadMasterSchedule_Comment: TcxGridDBColumn;
    btnPrint: TcxButton;
    pnlPrint: TPanel;
    PopupMenu1: TPopupMenu;
    Preview1: TMenuItem;
    Preview2: TMenuItem;
    tvWorkLoadwoDescription: TcxGridDBColumn;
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
    procedure tvWorkLoadCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure tvWorkLoadColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvWorkloadReportOrdersStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure btnExportClick(Sender: TObject);
    procedure gvWorkloadReportPercentCompletePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    function VarNullToZero(varValue: Variant):String;
    procedure tvWorkLoadEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    function VarNullToString(varValue: Variant):String;
    procedure edPercentKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnCalendarClick(Sender: TObject);
    procedure tvWorkLoadCommitted_Delivery_DateGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvWorkLoadDataControllerFilterChanged(Sender: TObject);
    procedure rgDateRangeClick(Sender: TObject);
    procedure tvWorkLoadKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnTodayClick(Sender: TObject);
    procedure btnYesterdayClick(Sender: TObject);
    procedure tvWorkLoadEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure tvWorkLoadFinishAsOneStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvWorkLoadScheduleStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvWorkLoadProductivityPercentGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure btnLateReasonClick(Sender: TObject);
    procedure tvWorkLoadGetCellHeight(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem;
      ACellViewInfo: TcxGridTableDataCellViewInfo; var AHeight: Integer);
    procedure ToolButton6Click(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure Preview1Click(Sender: TObject);
    procedure Preview2Click(Sender: TObject);
    procedure tvWorkLoadCommitted_Delivery_DateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    bPreview : Boolean;
    FPrinter : String;
    { Private declarations }
  public
    { Public declarations }
    YearBeginning, YearEnding: TDateTime;
    sAccess, sPercent, sNewWorkload : string;
    sToday, sTomorrow, sTwoDays, sThreeDays : TDateTime;
    sJobID, sTaskID, sOldValue, sDepartment, sWorkstation, sTaskType, sManufID, sNewValue, sBaseline, sTotalQty, sWorkcell : String;
    sMfgCap, sMfgCap2, sMfgCap3, sMfgEnd, sMfgEnd2, sMfgEnd3, sDept : String;
    bFirstLoad, bTomorrow : Boolean;
    dCompleteDate: TDateTime;
  end;

var
  frmWorkload3: TfrmWorkload3;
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

procedure TfrmWorkload3.btnCalendarClick(Sender: TObject);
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

procedure TfrmWorkload3.btnExportClick(Sender: TObject);
begin
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, grdWorkLoad, False, True, True, 'xls');
  end;
end;

procedure TfrmWorkload3.btnLateReasonClick(Sender: TObject);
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

procedure TfrmWorkload3.btnPrintClick(Sender: TObject);
var
  AItemList: TcxFilterCriteriaItemList;
  bDelvDateVisible: boolean;
begin
  if not(bPreview) then grdWorkLoad.Visible := False;

  bDelvDateVisible := tvWorkLoadCommitted_Delivery_Date.Visible;

  if not(tvWorkLoadCommitted_Delivery_Date.Visible) then
    tvWorkLoadCommitted_Delivery_Date.Visible := True;

  //Print 1
  //tvWorkLoadSchedule = '(00) - Today'
  //tvWorkLoadTask_Group = '02 - Cabs & Loose Items QA'
  //landscape 8 x 11
  // Collasped
  // 1 Print
  {$region 'Print 1'}
  tvWorkLoadTask_Group.GroupIndex := -1;
  tvWorkLoadFinish_Finish_Color.Visible := True;
  tvWorkLoadFinish_Finish_Color.GroupIndex := 0;
  tvWorkLoad.DataController.Filter.BeginUpdate;
  try
    tvWorkLoad.DataController.Filter.Root.Clear;
    AItemList := tvWorkLoad.DataController.Filter.Root.AddItemList(fboAnd);
    AItemList.AddItem(tvWorkLoadSchedule, foEqual, '(00) Today', '(00) Today');
    AItemList := tvWorkLoad.DataController.Filter.Root.AddItemList(fboOr);
    AItemList.AddItem(tvWorkLoadTask_Group, foEqual, '02 - Cabs & Loose Items QA','02 - Cabs & Loose Items QA');
    AItemList.AddItem(tvWorkLoadTask_Group, foEqual, '05 - DDP & Moldings Towline','05 - DDP & Moldings Towline');
  finally
    tvWorkLoad.DataController.Filter.Active := True;
    tvWorkLoad.DataController.Filter.EndUpdate;
  end;
  tvWorkLoad.DataController.Groups.FullCollapse;

  dxComponentPrinter1Link1.ReportTitle.Text := sDept + ' : ' + 'Today - Dept 02 - ' + DateToStr(Now);
  dxComponentPrinter1.CurrentLink.PrinterPage .Orientation := poPortrait;
  dxComponentPrinter1.CurrentLink.PrinterPage.DMPaper := 1;
  if bPreview then
    dxComponentPrinter1.Preview(True, nil)
  else
   dxComponentPrinter1.Print(True, nil, nil);
  {$endregion}

  //Print 2
  //tvWorkLoadSchedule = '(00) - Today'
  //tvWorkLoadTaskLateDays >= 1
  //landscape 8 x 13
  // 3 Print
  {$region 'Print 2'}
  tvWorkLoadFinish_Finish_Color.GroupIndex := -1;
  tvWorkLoadTask_Group.GroupIndex := 0;
  tvWorkLoad.DataController.Filter.BeginUpdate;
  try
    tvWorkLoad.DataController.Filter.Root.Clear;
    AItemList := tvWorkLoad.DataController.Filter.Root.AddItemList(fboAnd);
    AItemList.AddItem(tvWorkLoadSchedule, foEqual, '(00) Today', '(00) Today');
    AItemList.AddItem(tvWorkLoadTaskLateDays, foGreaterEqual, 1, ' Days Late >= 1');
  finally
    tvWorkLoad.DataController.Filter.Active := True;
    tvWorkLoad.DataController.Filter.EndUpdate;
  end;
  tvWorkLoad.DataController.Groups.FullExpand;

  dxComponentPrinter1Link1.ReportTitle.Text := sDept + ' : ' + 'Today - Days Late >= 1 - ' + DateToStr(Now);
  dxComponentPrinter1.CurrentLink.PrinterPage .Orientation := poPortrait;
  dxComponentPrinter1.CurrentLink.PrinterPage.DMPaper := 1;
  if bPreview then
    dxComponentPrinter1.Preview(True, nil)
  else
  begin
    dxComponentPrinter1.Print(True, nil, nil);
    dxComponentPrinter1.Print(True, nil, nil);
    dxComponentPrinter1.Print(True, nil, nil);
  end;

  {$endregion}

  //Print 3
  //tvWorkLoadSchedule = '(00) - Today'
  //tvWorkLoadSchedule = '(01) - Tomorrow'
  //tvWorkLoadTask_Group = '01 - Masking'
  //tvWorkLoadTask_Group = '04 - Cab & loose Items QA'
  //landscape 8 x 13
  //1 Print
  {$region 'Print 3'}
  tvWorkLoadFinish_Finish_Color.GroupIndex := -1;
  tvWorkLoadTask_Group.GroupIndex := 0;
  tvWorkLoad.DataController.Filter.BeginUpdate;
  try
    tvWorkLoad.DataController.Filter.Root.Clear;
    AItemList := tvWorkLoad.DataController.Filter.Root.AddItemList(fboOr);
    AItemList.AddItem(tvWorkLoadSchedule, foEqual, '(00) Today', '(00) Today');
    AItemList.AddItem(tvWorkLoadSchedule, foEqual, '(01) Tomorrow', '(01) Tomorrow');
    AItemList := tvWorkLoad.DataController.Filter.Root.AddItemList(fboOr);
    AItemList.AddItem(tvWorkLoadTask_Group, foEqual, '01 - Masking','01 - Masking');
    AItemList.AddItem(tvWorkLoadTask_Group, foEqual, '04 - Cabs & Loose Items QA','04 - Cabs & Loose Items QA');
  finally
    tvWorkLoad.DataController.Filter.Active := True;
    tvWorkLoad.DataController.Filter.EndUpdate;
  end;
  tvWorkLoad.DataController.Groups.FullExpand;

  dxComponentPrinter1Link1.ReportTitle.Text := sDept + ' : ' + 'Today / Tomorrow - Work Stations 01 & 04 - ' + DateToStr(Now);
  dxComponentPrinter1.CurrentLink.PrinterPage .Orientation := poPortrait;
  dxComponentPrinter1.CurrentLink.PrinterPage.DMPaper := 5;
  if bPreview then
    dxComponentPrinter1.Preview(True, nil)
  else
    dxComponentPrinter1.Print(True, nil, nil);
  {$endregion}

  //Print 4
  //tvWorkLoadSchedule = '(00) - Today'
  //tvWorkLoadSchedule = '(01) - Tomorrow'
  //tvWorkLoadTask_Group = '07 - DDP QA'
  //landscape 8 x 13
  // 1 Print
  {$region 'Print 4'}
  tvWorkLoadFinish_Finish_Color.GroupIndex := -1;
  tvWorkLoadTask_Group.GroupIndex := 0;
  tvWorkLoad.DataController.Filter.BeginUpdate;
  try
    tvWorkLoad.DataController.Filter.Root.Clear;
    AItemList := tvWorkLoad.DataController.Filter.Root.AddItemList(fboOr);
    AItemList.AddItem(tvWorkLoadSchedule, foEqual, '(00) Today', '(00) Today');
    AItemList.AddItem(tvWorkLoadSchedule, foEqual, '(01) Tomorrow', '(01) Tomorrow');
    AItemList := tvWorkLoad.DataController.Filter.Root.AddItemList(fboAnd);
    AItemList.AddItem(tvWorkLoadTask_Group, foEqual, '07 - DDP QA', '07 - DDP QA');
  finally
    tvWorkLoad.DataController.Filter.Active := True;
    tvWorkLoad.DataController.Filter.EndUpdate;
  end;
  tvWorkLoad.DataController.Groups.FullExpand;

  dxComponentPrinter1Link1.ReportTitle.Text := sDept + ' : ' + 'Today / Tomorrow - Work Station 07 - ' + DateToStr(Now);
  dxComponentPrinter1.CurrentLink.PrinterPage .Orientation := poPortrait;
  dxComponentPrinter1.CurrentLink.PrinterPage.DMPaper := 5;
  if bPreview then
    dxComponentPrinter1.Preview(True, nil)
  else
    dxComponentPrinter1.Print(True, nil, nil);
  {$endregion}

  //Print 5
  //tvWorkLoadSchedule = '(00) - Today'
  //tvWorkLoadSchedule = '(01) - Tomorrow'
  //tvWorkLoadTask_Group = '04 - Cab & loose Items QA'
  //tvWorkLoadTask_Group = '08 - Molding QA'
  //tvWorkLoadTask_Type = 'Misc Carts QA'
  //tvWorkLoadTask_Type = 'Moldings QA'
  //landscape 8 x 13
  // 1 Print

  {$region 'Print 5'}
  tvWorkLoadFinish_Finish_Color.GroupIndex := -1;
  tvWorkLoadTask_Group.GroupIndex := 0;
  tvWorkLoadTask_Group.SortOrder := soDescending;
  tvWorkLoad.DataController.Filter.BeginUpdate;
  try
    tvWorkLoad.DataController.Filter.Root.Clear;
    AItemList := tvWorkLoad.DataController.Filter.Root.AddItemList(fboOr);
    AItemList.AddItem(tvWorkLoadSchedule, foEqual, '(00) Today', '(00) Today');
    AItemList.AddItem(tvWorkLoadSchedule, foEqual, '(01) Tomorrow', '(01) Tomorrow');
    AItemList := tvWorkLoad.DataController.Filter.Root.AddItemList(fboOr);
    AItemList.AddItem(tvWorkLoadTask_Group, foEqual, '08 - Moldings QA', '08 - Moldings QA');
    AItemList.AddItem(tvWorkLoadTask_Group, foEqual, '04 - Cabs & Loose Items QA', '04 - Cabs & Loose Items QA');
    AItemList := tvWorkLoad.DataController.Filter.Root.AddItemList(fboOr);
    AItemList.AddItem(tvWorkLoadTask_Type, foEqual, 'Misc Carts QA', 'Misc Carts QA');
    AItemList.AddItem(tvWorkLoadTask_Type, foEqual, 'Moldings QA', 'Moldings QA');
  finally
    tvWorkLoad.DataController.Filter.Active := True;
    tvWorkLoad.DataController.Filter.EndUpdate;
  end;
  tvWorkLoad.DataController.Groups.FullExpand;

  dxComponentPrinter1Link1.ReportTitle.Text := sDept + ' : ' + 'Today/Tomorrow - Depts 04 & 08 - Misc Carts / Moldings - ' + DateToStr(Now);
  dxComponentPrinter1.CurrentLink.PrinterPage .Orientation := poPortrait;
  dxComponentPrinter1.CurrentLink.PrinterPage.DMPaper := 5;
  if bPreview then
    dxComponentPrinter1.Preview(True, nil)
  else
    dxComponentPrinter1.Print(True, nil, nil);
  {$endregion}

  //Print 6
  //tvWorkLoadSchedule = '(00) - Today'
  //tvWorkLoadTask_Group = '02 - Cabs & Loose Items QA'
  //tvWorkLoadTask_Group = '05 - DDP & Moldings Towline'
  //landscape 8 x 13
  // 2 Print
  {$region 'Print 6'}
  tvWorkLoadFinish_Finish_Color.GroupIndex := -1;
  tvWorkLoadTask_Group.GroupIndex := 0;
  tvWorkLoad.DataController.Filter.BeginUpdate;
  try
    tvWorkLoad.DataController.Filter.Root.Clear;
    AItemList := tvWorkLoad.DataController.Filter.Root.AddItemList(fboOr);
    AItemList.AddItem(tvWorkLoadSchedule, foEqual, '(00) Today', '(00) Today');
    AItemList := tvWorkLoad.DataController.Filter.Root.AddItemList(fboOr);
    AItemList.AddItem(tvWorkLoadTask_Group, foEqual, '02 - Cabs & Loose Items Towline', '02 - Cabs & Loose Items Towline');
    AItemList.AddItem(tvWorkLoadTask_Group, foEqual, '05 - DDP & Moldings Towline', '05 - DDP & Moldings Towline');
  finally
    tvWorkLoad.DataController.Filter.Active := True;
    tvWorkLoad.DataController.Filter.EndUpdate;
  end;
  tvWorkLoad.DataController.Groups.FullExpand;
  tvWorkLoadTask_Group.SortIndex := 0;
  tvWorkLoadTask_Group.SortOrder := soAscending;

  dxComponentPrinter1Link1.ReportTitle.Text := sDept + ' : ' + 'Today - Work Station Depts 02 & 05 - ' + DateToStr(Now);
  dxComponentPrinter1.CurrentLink.PrinterPage .Orientation := poPortrait;
  dxComponentPrinter1.CurrentLink.PrinterPage.DMPaper := 5;
  if bPreview then
    dxComponentPrinter1.Preview(True, nil)
  else
  begin
    dxComponentPrinter1.Print(True, nil, nil);
    dxComponentPrinter1.Print(True, nil, nil);
  end;
  {$endregion}

  //Print 7
  //tvWorkLoadSchedule = '(00) - Today'
  //landscape 8 x 13
  //1 Print

  {$region 'Print 7'}
  tvWorkLoadFinish_Finish_Color.GroupIndex := -1;
  tvWorkLoadTask_Group.GroupIndex := 0;
  tvWorkLoad.DataController.Filter.BeginUpdate;
  try
    tvWorkLoad.DataController.Filter.Root.Clear;
    AItemList := tvWorkLoad.DataController.Filter.Root.AddItemList(fboOr);
    AItemList.AddItem(tvWorkLoadSchedule, foEqual, '(00) Today', '(00) Today');
  finally
    tvWorkLoad.DataController.Filter.Active := True;
    tvWorkLoad.DataController.Filter.EndUpdate;
  end;
  tvWorkLoad.DataController.Groups.FullExpand;
  tvWorkLoadTask_Group.SortIndex := 0;
  tvWorkLoadTask_Group.SortOrder := soAscending;

  dxComponentPrinter1Link1.ReportTitle.Text := sDept + ' : ' + 'Today ' + DateToStr(Now);
  dxComponentPrinter1.CurrentLink.PrinterPage .Orientation := poPortrait;
  dxComponentPrinter1.CurrentLink.PrinterPage.DMPaper := 5;
  if bPreview then
    dxComponentPrinter1.Preview(True, nil)
  else
    dxComponentPrinter1.Print(True, nil, nil);
 {$endregion}

  tvWorkLoadCommitted_Delivery_Date.Visible := bDelvDateVisible;

  btnResetGrid.Click;
  btnExpandAll.Click;
  if not(bPreview) then grdWorkLoad.Visible := True;
end;

procedure TfrmWorkload3.btnTodayClick(Sender: TObject);
begin
  dCompleteDate := Now();
  lblCompleteDate.Caption := DateToStr(dCompleteDate);
end;

procedure TfrmWorkload3.btnYesterdayClick(Sender: TObject);
begin
  dCompleteDate := (Now()-1);
  lblCompleteDate.Caption := DateToStr(dCompleteDate);
end;

procedure TfrmWorkload3.edPercentKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then SendMessage(Self.Handle,WM_NEXTDLGCTL,0,0);
  if Key = VK_DOWN then SendMessage(Self.Handle,WM_NEXTDLGCTL,0,0);
end;

procedure TfrmWorkload3.FormClose(Sender: TObject; var Action: TCloseAction);
begin
//  Action := caFree;
end;

procedure TfrmWorkload3.FormCreate(Sender: TObject);
begin
  bFirstLoad := True;
  bPreview := False;
end;

procedure TfrmWorkload3.FormShow(Sender: TObject);
var
  i : Integer;
  colIndex, frmWidth : integer;
  iniFile : TIniFile;
  iniFileName : String;
begin
  dCompleteDate := Now;
  lblCompleteDate.Caption := DateToStr(dCompleteDate);

  gbCompleteDate.Visible := (sDept = 'Finishing') or (sDept = 'Final Assembly') or (sDept = 'Milling');

  if (sDept = 'Finishing') or (sDept = 'Final Assembly')  or (sDept = 'Milling') then
  begin
    if HourOf(TimeOf(Now)) < 3 then
    begin
      dCompleteDate := (Now()-1);
      lblCompleteDate.Caption := DateToStr(dCompleteDate);
    end;
  end;

  //CUSTOM FIELDS PER DEPT

  tvWorkLoad.BeginSortingUpdate;
  // Hide All Columns
  for i := 0 to tvWorkLoad.ColumnCount - 1 do
  begin
    tvWorkLoad.Columns[i].Visible := False;
    if (sDept = 'Milling') or (sDept = 'Molding') then tvWorkLoad.Columns[i].SortOrder := soNone;
  end;

  {$region 'Storage'}
  colIndex := 0;
  if (sDept = 'Storage') then
  begin
    tvWorkLoadJobNum.Visible := True;
    tvWorkLoadJobNum.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadPart.Visible := True;
    tvWorkLoadPart.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadMfg_Start.Visible := True;
    tvWorkLoadMfg_Start.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadOrders.Visible := True;
    tvWorkLoadOrders.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTotalQty.Visible := True;
    tvWorkLoadTotalQty.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadPercentComplete.Visible := True;
    tvWorkLoadPercentComplete.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadWood_Type_Final.Visible := True;
    tvWorkLoadWood_Type_Final.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTask_Type.Visible := True;
    tvWorkLoadTask_Type.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadConstruction_Type.Visible := True;
    tvWorkLoadConstruction_Type.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTask_Hours_Remaining.Visible := True;
    tvWorkLoadTask_Hours_Remaining.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTask_Hours_Remaining.Visible := True;
    tvWorkLoadTask_Hours_Remaining.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadJobSchedule_Adj.Visible := True;
    tvWorkLoadJobSchedule_Adj.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadSchedule.Visible := True;
    tvWorkLoadSchedule.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTaskLateDays.Visible := True;
    tvWorkLoadTaskLateDays.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadGroup_Comments.Visible := True;
    tvWorkLoadGroup_Comments.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadJobComments.Visible := True;
    tvWorkLoadJobComments.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadLateReason.Visible := True;
    tvWorkLoadLateReason.Index := colIndex;
  end;
  {$endregion}

  {$region 'Molding'}
  colIndex := 0;
  if (sDept = 'Molding') then
  begin
    tvWorkLoadJobNum.Visible := True;
    tvWorkLoadJobNum.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadPart.Visible := True;
    tvWorkLoadPart.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadMfg_Start.Visible := True;
    tvWorkLoadMfg_Start.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadOrders.Visible := True;
    tvWorkLoadOrders.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTotalQty.Visible := True;
    tvWorkLoadTotalQty.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadPercentComplete.Visible := True;
    tvWorkLoadPercentComplete.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadWood_Type_Final.Visible := True;
    tvWorkLoadWood_Type_Final.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadFinish_Finish_Color.Visible := True;
    tvWorkLoadFinish_Finish_Color.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTask_Type.Visible := True;
    tvWorkLoadTask_Type.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadConstruction_Type.Visible := True;
    tvWorkLoadConstruction_Type.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTask_Hours_Remaining.Visible := True;
    tvWorkLoadTask_Hours_Remaining.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTask_Hours_Remaining.Visible := True;
    tvWorkLoadTask_Hours_Remaining.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadJobSchedule_Adj.Visible := True;
    tvWorkLoadJobSchedule_Adj.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadSchedule.Visible := True;
    tvWorkLoadSchedule.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTaskLateDays.Visible := True;
    tvWorkLoadTaskLateDays.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadGroup_Comments.Visible := True;
    tvWorkLoadGroup_Comments.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadJobComments.Visible := True;
    tvWorkLoadJobComments.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadLateReason.Visible := True;
    tvWorkLoadLateReason.Index := colIndex;

    tvWorkLoadMfg_Start.SortOrder := TcxDataSortOrder.soAscending;
  end;
  {$endregion}

  {$region 'Engineering'}
  colIndex := 0;
  if sDept = 'Engineering' then
  begin
    tvWorkLoadJobNum.Visible := True;
    tvWorkLoadJobNum.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadPart.Visible := True;
    tvWorkLoadPart.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadMfg_Start.Visible := True;
    tvWorkLoadMfg_Start.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadOrders.Visible := True;
    tvWorkLoadOrders.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTotalQty.Visible := True;
    tvWorkLoadTotalQty.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadPercentComplete.Visible := True;
    tvWorkLoadPercentComplete.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadWood_Type_Final.Visible := True;
    tvWorkLoadWood_Type_Final.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTask_Type.Visible := True;
    tvWorkLoadTask_Type.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadConstruction_Type.Visible := True;
    tvWorkLoadConstruction_Type.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTask_Hours_Remaining.Visible := True;
    tvWorkLoadTask_Hours_Remaining.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadBaselineHrs_Remaining.Visible := True;
    tvWorkLoadBaselineHrs_Remaining.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadActualBaseline.Visible := True;
    tvWorkLoadActualBaseline.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadJobSchedule_Adj.Visible := True;
    tvWorkLoadJobSchedule_Adj.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadSchedule.Visible := True;
    tvWorkLoadSchedule.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTaskLateDays.Visible := True;
    tvWorkLoadTaskLateDays.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadMfgEng_Comments.Visible := True;
    tvWorkLoadMfgEng_Comments.Visible := True;
    Inc(colIndex);
    tvWorkLoadJobComments.Visible := True;
    tvWorkLoadJobComments.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadLateReason.Visible := True;
    tvWorkLoadLateReason.Index := colIndex;
  end;
  {$endregion}

  {$region 'Finishing'}
  colIndex := 0;
  if (sDept = 'Finishing') then
  begin
    tvWorkLoadJobNum.Visible := True;
    tvWorkLoadJobNum.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadPart.Visible := True;
    tvWorkLoadPart.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadMfg_Start.Visible := True;
    tvWorkLoadMfg_Start.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadOrders.Visible := True;
    tvWorkLoadOrders.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTotalQty.Visible := True;
    tvWorkLoadTotalQty.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadPercentComplete.Visible := True;
    tvWorkLoadPercentComplete.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadFinish_Wood_Type.Visible := True;
    tvWorkLoadFinish_Wood_Type.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadFinish_Finish_Type.Visible := True;
    tvWorkLoadFinish_Finish_Type.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadFinish_Finish_Color.Visible := True;
    tvWorkLoadFinish_Finish_Color.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTask_Type.Visible := True;
    tvWorkLoadTask_Type.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadConstruction_Type.Visible := True;
    tvWorkLoadConstruction_Type.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadActualBaseline.Visible := True;
    tvWorkLoadActualBaseline.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadSchedule.Visible := True;
    tvWorkLoadSchedule.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadCheckThis.Visible := True;
    tvWorkLoadCheckThis.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadGroup_Comments.Visible := True;
    tvWorkLoadGroup_Comments.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadMasterSchedule_Comment.Visible := False;
    tvWorkLoadMasterSchedule_Comment.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadNum_of_Cabs_Finishing.Visible := True;
    tvWorkLoadNum_of_Cabs_Finishing.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTaskLateDays.Visible := True;
    tvWorkLoadTaskLateDays.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadLateReason.Visible := True;
    tvWorkLoadLateReason.Index := colIndex;
  end;
  {$endregion}

  {$region 'Milling'}
  colIndex := 0;
  if (sDept = 'Milling') then
  begin
    tvWorkLoadJobNum.Visible := True;
    tvWorkLoadJobNum.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadPart.Visible := True;
    tvWorkLoadPart.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadMfg_Start.Visible := True;
    tvWorkLoadMfg_Start.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadOrders.Visible := True;
    tvWorkLoadOrders.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTotalQty.Visible := True;
    tvWorkLoadTotalQty.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadPercentComplete.Visible := True;
    tvWorkLoadPercentComplete.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTask_Type.Visible := True;
    tvWorkLoadTask_Type.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadWood_Type_Final.Visible := True;
    tvWorkLoadWood_Type_Final.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadFinish_Type.Visible := True;
    tvWorkLoadFinish_Type.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadConstruction_Type.Visible := True;
    tvWorkLoadConstruction_Type.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTask_Hours_Remaining.Visible := True;
    tvWorkLoadTask_Hours_Remaining.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadSchedule.Visible := True;
    tvWorkLoadSchedule.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTaskLateDays.Visible := True;
    tvWorkLoadTaskLateDays.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadLateReason.Visible := True;
    tvWorkLoadLateReason.Index := colIndex;

    tvWorkLoadMfg_Start.SortOrder := TcxDataSortOrder.soAscending;
  end;
  {$endregion}

  {$region 'Door'}
  colIndex := 0;
  if (sDept = 'Door') then
  begin
    tvWorkLoadJobNum.Visible := True;
    tvWorkLoadJobNum.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadPart.Visible := True;
    tvWorkLoadPart.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadMfg_Start.Visible := True;
    tvWorkLoadMfg_Start.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadOrders.Visible := True;
    tvWorkLoadOrders.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadFinishAsOne.Visible := True;
    tvWorkLoadFinishAsOne.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTotalQty.Visible := True;
    tvWorkLoadTotalQty.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadPercentComplete.Visible := True;
    tvWorkLoadPercentComplete.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadFinish_Wood_Type.Visible := True;
    tvWorkLoadFinish_Wood_Type.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadFinish_Finish_Type.Visible := True;
    tvWorkLoadFinish_Finish_Type.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadFinish_Finish_Color.Visible := True;
    tvWorkLoadFinish_Finish_Color.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTask_Type.Visible := True;
    tvWorkLoadTask_Type.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadConstruction_Type.Visible := True;
    tvWorkLoadConstruction_Type.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTask_Hours_Remaining.Visible := True;
    tvWorkLoadTask_Hours_Remaining.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadSchedule.Visible := True;
    tvWorkLoadSchedule.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTaskLateDays.Visible := True;
    tvWorkLoadTaskLateDays.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadDoor_Vendor.Visible := True;
    tvWorkLoadDoor_Vendor.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadDoors_Due.Visible := True;
    tvWorkLoadDoors_Due.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadLateReason.Visible := True;
    tvWorkLoadLateReason.Index := colIndex;
  end;
  {$endregion}

  {$region 'Face Frame'}
  colIndex := 0;
  if (sDept = 'Face Frame') then
  begin
    tvWorkLoadJobNum.Visible := True;
    tvWorkLoadJobNum.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadPart.Visible := True;
    tvWorkLoadPart.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadMfg_Start.Visible := True;
    tvWorkLoadMfg_Start.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadOrders.Visible := True;
    tvWorkLoadOrders.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTotalQty.Visible := True;
    tvWorkLoadTotalQty.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadPercentComplete.Visible := True;
    tvWorkLoadPercentComplete.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadWood_Type_Final.Visible := True;
    tvWorkLoadWood_Type_Final.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTask_Type.Visible := True;
    tvWorkLoadTask_Type.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadPartDescription.Visible := True;
    tvWorkLoadPartDescription.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadConstruction_Type.Visible := True;
    tvWorkLoadConstruction_Type.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadCommitted_Delivery_Date.Visible := True;
    tvWorkLoadCommitted_Delivery_Date.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTask_Hours_Remaining.Visible := True;
    tvWorkLoadTask_Hours_Remaining.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadSchedule.Visible := True;
    tvWorkLoadSchedule.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTaskLateDays.Visible := True;
    tvWorkLoadTaskLateDays.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadBaselineHrs_Remaining.Visible := True;
    tvWorkLoadBaselineHrs_Remaining.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadLateReason.Visible := True;
    tvWorkLoadLateReason.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadGroup_Comments.Visible := True;
    tvWorkLoadGroup_Comments.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadJobComments.Visible := True;
    tvWorkLoadJobComments.Index := colIndex;
  end;
  {$endregion}

  {$region 'Sanding'}
  colIndex := 0;
  if (sDept = 'Sanding') then
  begin
    tvWorkLoadJobNum.Visible := True;
    tvWorkLoadJobNum.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadPart.Visible := True;
    tvWorkLoadPart.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadMfg_Start.Visible := True;
    tvWorkLoadMfg_Start.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadOrders.Visible := True;
    tvWorkLoadOrders.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTotalQty.Visible := True;
    tvWorkLoadTotalQty.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadPercentComplete.Visible := True;
    tvWorkLoadPercentComplete.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadWood_Type_Final.Visible := True;
    tvWorkLoadWood_Type_Final.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadFinish_Finish_Type.Visible := True;
    tvWorkLoadFinish_Finish_Type.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadFinish_Finish_Color.Visible := True;
    tvWorkLoadFinish_Finish_Color.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTask_Type.Visible := True;
    tvWorkLoadTask_Type.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadConstruction_Type.Visible := True;
    tvWorkLoadConstruction_Type.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTask_Hours_Remaining.Visible := True;
    tvWorkLoadTask_Hours_Remaining.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadSchedule.Visible := True;
    tvWorkLoadSchedule.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTaskLateDays.Visible := True;
    tvWorkLoadTaskLateDays.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadLateReason.Visible := True;
    tvWorkLoadLateReason.Index := colIndex;
  end;
  {$endregion}

  {$region 'Nailing'}
  colIndex := 0;
  if (sDept = 'Nailing') then
  begin
    tvWorkLoadJobNum.Visible := True;
    tvWorkLoadJobNum.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadPart.Visible := True;
    tvWorkLoadPart.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadMfg_Start.Visible := True;
    tvWorkLoadMfg_Start.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadOrders.Visible := True;
    tvWorkLoadOrders.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTotalQty.Visible := True;
    tvWorkLoadTotalQty.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadPercentComplete.Visible := True;
    tvWorkLoadPercentComplete.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadWood_Type_Final.Visible := True;
    tvWorkLoadWood_Type_Final.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTask_Type.Visible := True;
    tvWorkLoadTask_Type.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadConstruction_Type.Visible := True;
    tvWorkLoadConstruction_Type.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadCommitted_Delivery_Date.Visible := True;
    tvWorkLoadCommitted_Delivery_Date.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTask_Hours_Remaining.Visible := True;
    tvWorkLoadTask_Hours_Remaining.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadSchedule.Visible := True;
    tvWorkLoadSchedule.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTaskLateDays.Visible := True;
    tvWorkLoadTaskLateDays.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadLateReason.Visible := True;
    tvWorkLoadLateReason.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadBaselineHrs_Remaining.Visible := True;
    tvWorkLoadBaselineHrs_Remaining.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadGroup_Comments.Visible := True;
    tvWorkLoadGroup_Comments.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadJobComments.Visible := True;
    tvWorkLoadJobComments.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadMasterSchedule_Comment.Visible := True;
    tvWorkLoadMasterSchedule_Comment.Index := colIndex;
  end;
  {$endregion}

  {$region 'Final Assembly'}
  colIndex := 0;
  if (sDept = 'Final Assembly') then
  begin
    tvWorkLoadJobNum.Visible := True;
    tvWorkLoadJobNum.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadPart.Visible := True;
    tvWorkLoadPart.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadMfg_Start.Visible := True;
    tvWorkLoadMfg_Start.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadOrders.Visible := True;
    tvWorkLoadOrders.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTotalQty.Visible := True;
    tvWorkLoadTotalQty.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadPercentComplete.Visible := True;
    tvWorkLoadPercentComplete.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTask_Type.Visible := True;
    tvWorkLoadTask_Type.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadWood_Type_Final.Visible := True;
    tvWorkLoadWood_Type_Final.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadConstruction_Type.Visible := True;
    tvWorkLoadConstruction_Type.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTask_Hours_Remaining.Visible := True;
    tvWorkLoadTask_Hours_Remaining.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadSchedule.Visible := True;
    tvWorkLoadSchedule.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTaskLateDays.Visible := True;
    tvWorkLoadTaskLateDays.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadGroup_Comments.Visible := True;
    tvWorkLoadGroup_Comments.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadJobComments.Visible := True;
    tvWorkLoadJobComments.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadLateReason.Visible := True;
    tvWorkLoadLateReason.Index := colIndex;
  end;
  {$endregion}

  {$region 'Custom'}
  colIndex := 0;
  if (sDept = 'Custom') then
  begin
    tvWorkLoadJobNum.Visible := True;
    tvWorkLoadJobNum.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadPart.Visible := True;
    tvWorkLoadPart.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadMfg_Start.Visible := True;
    tvWorkLoadMfg_Start.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadOrders.Visible := True;
    tvWorkLoadOrders.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTotalQty.Visible := True;
    tvWorkLoadTotalQty.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadPercentComplete.Visible := True;
    tvWorkLoadPercentComplete.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTask_Type.Visible := True;
    tvWorkLoadTask_Type.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadWood_Type_Final.Visible := True;
    tvWorkLoadWood_Type_Final.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadConstruction_Type.Visible := True;
    tvWorkLoadConstruction_Type.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadCommitted_Delivery_Date.Visible := True;
    tvWorkLoadCommitted_Delivery_Date.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTask_Hours_Remaining.Visible := True;
    tvWorkLoadTask_Hours_Remaining.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadSchedule.Visible := True;
    tvWorkLoadSchedule.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTaskLateDays.Visible := True;
    tvWorkLoadTaskLateDays.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadGroup_Comments.Visible := True;
    tvWorkLoadGroup_Comments.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadJobComments.Visible := True;
    tvWorkLoadJobComments.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadBaselineHrs_Remaining.Visible := True;
    tvWorkLoadBaselineHrs_Remaining.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadLateReason.Visible := True;
    tvWorkLoadLateReason.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadMasterSchedule_Comment.Visible := True;
    tvWorkLoadMasterSchedule_Comment.Index := colIndex;
  end;
  {$endregion}

  {$region 'Work Orders'}
  colIndex := 0;
  if sDept = 'WorkOrder' then
  begin
    tvWorkLoadJobNum.Visible := True;
    tvWorkLoadJobNum.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadPart.Visible := True;
    tvWorkLoadPart.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadMfg_Start.Visible := True;
    tvWorkLoadMfg_Start.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadOrders.Visible := True;
    tvWorkLoadOrders.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTotalQty.Visible := True;
    tvWorkLoadTotalQty.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadPercentComplete.Visible := True;
    tvWorkLoadPercentComplete.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadWood_Type_Final.Visible := True;
    tvWorkLoadWood_Type_Final.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTask_Type.Visible := True;
    tvWorkLoadTask_Type.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadConstruction_Type.Visible := True;
    tvWorkLoadConstruction_Type.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTask_Hours_Remaining.Visible := True;
    tvWorkLoadTask_Hours_Remaining.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadBaselineHrs_Remaining.Visible := True;
    tvWorkLoadBaselineHrs_Remaining.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadActualBaseline.Visible := True;
    tvWorkLoadActualBaseline.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadJobSchedule_Adj.Visible := True;
    tvWorkLoadJobSchedule_Adj.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadSchedule.Visible := True;
    tvWorkLoadSchedule.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadTaskLateDays.Visible := True;
    tvWorkLoadTaskLateDays.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadMfgEng_Comments.Visible := True;
    tvWorkLoadMfgEng_Comments.Visible := True;
    Inc(colIndex);
    tvWorkLoadJobComments.Visible := True;
    tvWorkLoadJobComments.Index := colIndex;
    Inc(colIndex);
    tvWorkLoadLateReason.Visible := True;
    tvWorkLoadLateReason.Index := colIndex;

    tvWorkLoadTask_Group.GroupIndex := -1;
    tvWorkLoadSort_Dept.GroupIndex := 0;
  end;
  {$endregion}


  if sDept = 'Engineering' then
  begin
    tvWorkLoadDeptCumulativeTask.SortIndex := 1;
    tvWorkLoadDeptCumulativeTask.SortOrder := TcxDataSortOrder.soAscending;
  end
//  else
//  if (sDept = 'Milling') or (sDept = 'Molding') then
//  begin
//    tvWorkLoadMfg_Start.SortIndex := 1;
//    tvWorkLoadMfg_Start.SortOrder := TcxDataSortOrder.soAscending;
//  end
  else
  begin
    tvWorkLoadActualCumulativeTaskExclEng.SortIndex := 1;
    tvWorkLoadActualCumulativeTaskExclEng.SortOrder := TcxDataSortOrder.soAscending;
  end;

  // Resize form
  frmWidth := 45;
  for i := 0 to tvWorkLoad.ColumnCount - 1 do
  begin
    if tvWorkLoad.Columns[i].Visible then
      frmWidth := frmWidth + tvWorkLoad.Columns[i].Width + 2;
  end;
  Self.Width := frmWidth;

  frmWorkload3.Caption := ' '''+sDept+''' ' + ' Department Schedule';

  tvWorkLoad.EndSortingUpdate;

  SaveGridToRegistry(tvWorkLoad);
  dxComponentPrinter1Link1.ReportTitle.Text := sDept + ' : ' + 'Full Schedule' + DateToStr(Now);
  rgDateRange.ItemIndex := 0;

  iniFileName := ExtractFilePath(Application.ExeName) + ExtractFileName(Application.ExeName);
  iniFileName := ChangeFileExt(iniFileName, '.ini');
  if FileExists(iniFileName) then
  begin
    iniFile := TiniFile.Create(iniFileName);
    FPrinter := iniFile.ReadString('Printers','Finishing','Error');
    iniFile.Free;
  end;

  for I := 0 to dxPrintDevice.Printers.Count - 1 do
  begin
    if Pos(FPrinter,dxPrintDevice.Printers[I]) > 0 then
    begin
      dxPrintDevice.PrinterIndex := I;
      Break;
    end;
  end;
end;

procedure TfrmWorkload3.gvMfgWOScorecardCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  //inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmWorkload3.gvMfgWOScorecardMfgPercentGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  if (AText <> NULL) AND (AText <> '') then
  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

procedure TfrmWorkload3.gvScorecardTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems1GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: string);
begin
  if (AText <> NULL) AND (AText <> '') then
  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

procedure TfrmWorkload3.gvScorecardTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems1GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: string);
begin
  if (AText <> NULL) AND (AText <> '') then
  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

procedure TfrmWorkload3.tvWorkLoadColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmWorkload3.tvWorkLoadCommitted_Delivery_DateGetDisplayText(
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

procedure TfrmWorkload3.tvWorkLoadCommitted_Delivery_DateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sOne, sTwo, sThree, sFour, sFive, sSix : String;
  sGray, sRed, sOrange, sYellow, sBlue : String;
  lToday: String;
begin
  inherited;

  lToday := DateToStr(Now);

  with dmMfgQuantities.qrySearch do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT TOP(5) CalendarDays FROM CALENDAR WHERE ((CalendarDays >= '''+lToday+''') AND (OfficeWorkdays = ''Workday'')) ');
    Open;
    First;
    sOne   := DateToStr(FieldValues['CalendarDays']);
    Next;
    sTwo   := DateToStr(FieldValues['CalendarDays']);
    Next;
    sThree := DateToStr(FieldValues['CalendarDays']);
    Next;
    sFour  := DateToStr(FieldValues['CalendarDays']);
    Next;
    sFive  := DateToStr(FieldValues['CalendarDays']);
    Next;
    sSix    := DateToStr(FieldValues['CalendarDays']);
  end;


  //add 1 day if tomorrow?
  if bTomorrow then
  begin
    sGray   := sTwo;
    sRed    := sThree;
    sOrange := sFour;
    sYellow := sFive;
    sBlue   := sSix;
  end
  else begin
    sGray   := sOne;
    sRed    := sTwo;
    sOrange := sThree;
    sYellow := sFour;
    sBlue   := sFive;
  end;
  if (ARecord.Values[tvWorkLoadCommitted_Delivery_Date.Index] <= sBlue) AND (ARecord.Values[tvWorkLoadCommitted_Delivery_Date.Index] >= sYellow) then AStyle := dmMfgQuantities.cxStyle14; //blue
  if (ARecord.Values[tvWorkLoadCommitted_Delivery_Date.Index] <= sYellow)   then AStyle := dmMfgQuantities.cxStyle3; //yellow   AND (ARecord.Values[gvMainScheduleCommitted_Delivery_Date.Index] >= sOrange)
  if (ARecord.Values[tvWorkLoadCommitted_Delivery_Date.Index] <= sOrange) then AStyle := dmMfgQuantities.cxStyle10;  //orange
  if (ARecord.Values[tvWorkLoadCommitted_Delivery_Date.Index] <= sRed) then AStyle := dmMfgQuantities.cxStyle1; //red
  if (ARecord.Values[tvWorkLoadCommitted_Delivery_Date.Index] <= sGray) then AStyle := dmMfgQuantities.cxStyle11;  //gray
end;

procedure TfrmWorkload3.tvWorkLoadCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmWorkload3.tvWorkLoadDataControllerFilterChanged(
  Sender: TObject);
begin
  if tvWorkLoad.Controller.SelectedRecordCount < 1 then exit;
  sWorkstation  := tvWorkLoad.DataController.GetValue(tvWorkLoad.Controller.SelectedRecords[0].RecordIndex, tvWorkLoadTask_Group.Index);
  dxComponentPrinter1Link1.ReportTitle.Text := sDept + ' : ' + ' '''+sWorkstation+''' ' + DateToStr(Now);
  btnExpandAll.Click;
end;

procedure TfrmWorkload3.tvWorkLoadEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if ((AItem = tvWorkLoadPercentComplete) or
       (AItem = tvWorkLoadMfgEng_Comments) or
        (AItem = tvWorkLoadGroup_Comments) or
          (AItem = tvWorkLoadLateReason) or
           (AItem = tvWorkLoadCheckThis)) then
    AAllow := True;
end;

procedure TfrmWorkload3.tvWorkLoadEditKeyDown(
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

procedure TfrmWorkload3.tvWorkLoadFinishAsOneStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  if ARecord.Values[tvWorkLoadFinishAsOne.Index] = True then AStyle := dmMfgQuantities.cxStyle13;
end;

procedure TfrmWorkload3.tvWorkLoadGetCellHeight(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem;
  ACellViewInfo: TcxGridTableDataCellViewInfo; var AHeight: Integer);
begin
  if AHeight < 40 then AHeight := 40;
end;

procedure TfrmWorkload3.tvWorkLoadKeyDown(Sender: TObject; var Key: Word;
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

procedure TfrmWorkload3.tvWorkLoadProductivityPercentGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  if AText <> '' then AText := AText + ' %';
end;

procedure TfrmWorkload3.tvWorkLoadScheduleStylesGetContentStyle(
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

procedure TfrmWorkload3.gvWorkloadReportOrdersStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  //Color order field by the day of the week
  if (ARecord.Values[tvWorkLoadWeekDays.Index]) = 'Monday' then  AStyle := dmMfgQuantities.styMonday;
  if (ARecord.Values[tvWorkLoadWeekDays.Index]) = 'Tuesday' then  AStyle := dmMfgQuantities.styTuesday;
  if (ARecord.Values[tvWorkLoadWeekDays.Index]) = 'Wednesday' then  AStyle := dmMfgQuantities.styWednesday;
  if (ARecord.Values[tvWorkLoadWeekDays.Index]) = 'Thursday' then  AStyle := dmMfgQuantities.styThursday;
  if (ARecord.Values[tvWorkLoadWeekDays.Index]) = 'Friday' then  AStyle := dmMfgQuantities.styFriday;
  if (ARecord.Values[tvWorkLoadWeekDays.Index]) = 'Saturday' then  AStyle := dmMfgQuantities.stySaturday;
end;

procedure TfrmWorkload3.gvWorkloadReportPercentCompletePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var
  sJobID, sTaskID, sOldValue, sNewValue, sCompletedQty, sBaseline, sSql, sDepartment, sWorkstation, sTaskType, sManufID, sOldValue2, sWorkcell : String;
  iManufID : Integer;
  sSchedule : String;
begin
  //Set variables
  sJobID      := tvWorkLoad.DataController.GetValue(tvWorkLoad.Controller.SelectedRecords[0].RecordIndex, tvWorkLoadJobID.Index);
  sTaskID     := tvWorkLoad.DataController.GetValue(tvWorkLoad.Controller.SelectedRecords[0].RecordIndex, tvWorkLoadTask_ID.Index);
  sOldValue   := VarNullToZero(tvWorkLoad.DataController.DataSet.FieldValues['PercentComplete']);
  sDepartment := tvWorkLoad.DataController.GetValue(tvWorkLoad.Controller.SelectedRecords[0].RecordIndex, tvWorkLoadSort_Dept.Index);
  sWorkstation:= tvWorkLoad.DataController.GetValue(tvWorkLoad.Controller.SelectedRecords[0].RecordIndex, tvWorkLoadTask_Group.Index);
  sTaskType   := VarNullToString(tvWorkLoad.DataController.GetValue(tvWorkLoad.Controller.SelectedRecords[0].RecordIndex, tvWorkLoadTask_Type.Index));
  sManufID    := tvWorkLoad.DataController.GetValue(tvWorkLoad.Controller.SelectedRecords[0].RecordIndex, tvWorkLoadManufID.Index);
  sSchedule   := tvWorkLoad.DataController.GetValue(tvWorkLoad.Controller.SelectedRecords[0].RecordIndex, tvWorkLoadSchedule.Index);
  iManufID    := StrToInt(sManufID);
  sWorkcell   := VarNullToString(tvWorkLoad.DataController.GetValue(tvWorkLoad.Controller.SelectedRecords[0].RecordIndex, tvWorkLoadWorkCell.Index));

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

  sOldValue2    := sOldValue    *  tvWorkLoad.DataController.DataSet.FieldValues['TotalQty'];
  sCompletedQty := DisplayValue * tvWorkLoad.DataController.DataSet.FieldValues['TotalQty'];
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

procedure TfrmWorkload3.Preview1Click(Sender: TObject);
begin
  bPreview := True;
  Preview1.Checked := True;
  Preview2.Checked := False;
end;

procedure TfrmWorkload3.Preview2Click(Sender: TObject);
begin
  bPreview := False;
  Preview1.Checked := False;
  Preview2.Checked := True;
end;

procedure TfrmWorkload3.rgDateRangeClick(Sender: TObject);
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
          if sDept = 'WorkOrder' then
            sql.Add('SELECT * FROM Mfg_Workload WHERE jobnum LIKE ''WO%'' ORDER BY JobSchedule_Adj')
          else
            sql.Add('SELECT * FROM Mfg_Workload WHERE Department = '''+sDept+''' ORDER BY JobSchedule_Adj');
          Open;
          if RecordCount < 1 then
          begin
            MessageDlg('There are no available records to show at this time.', mtInformation, [mbOK], 0);
            exit;
          end;
        end;

        with tvWorkLoad.DataController.Filter do
        begin
          Clear;
          Root.BoolOperatorKind := fboAND;
          AddItem(Root,tvWorkLoadSchedule, foLike, '%Today', 'Today' );
          Active := True;
        end;
        btnExpandAll.Click;
      end;


    1:
      begin
      //PULL DATA
        with dmMfgQuantities.qryWorkload2 do
        begin
          Close;
          sql.Clear;
          if sDept = 'WorkOrder' then
            sql.Add('SELECT * FROM Mfg_Workload WHERE jobnum LIKE ''WO%'' ORDER BY JobSchedule_Adj')
          else
            sql.Add('SELECT * FROM Mfg_Workload WHERE Department = '''+sDept+''' ORDER BY JobSchedule_Adj');
          Open;
          if RecordCount < 1 then
          begin
            MessageDlg('There are no available records to show at this time.', mtInformation, [mbOK], 0);
            exit;
          end;
        end;
        with tvWorkLoad.DataController.Filter do
        begin
          Clear;
          Root.BoolOperatorKind := fboAND;
          AddItem(Root,tvWorkLoadSchedule, foLike, '%Tomorrow', 'Tomorrow' );
          Active := True;
        end;
        btnExpandAll.Click;
      end;

    2: // its a zero based array
      begin
      //PULL DATA
        with dmMfgQuantities.qryWorkload2 do
        begin
          Close;

          tvWorkLoad.DataController.Filter.BeginUpdate;
          try
            tvWorkLoad.DataController.Filter.Root.Clear;
            tvWorkLoad.DataController.Filter.Root.AddItem
                  (tvWorkLoadRemainingQty, foGreater, '0','0');
          finally
            tvWorkLoad.DataController.Filter.Active := True;
            tvWorkLoad.DataController.Filter.EndUpdate;
          end;
          sql.Clear;
//          sql.Add('SELECT * FROM Mfg_Workload WHERE Department = '''+sDept+''' AND RemainingQty > 0 ORDER BY JobSchedule_Adj');
          if sDept = 'WorkOrder' then
            sql.Add('SELECT * FROM Mfg_Workload WHERE jobnum LIKE ''WO%'' ORDER BY JobSchedule_Adj')
          else
            sql.Add('SELECT * FROM Mfg_Workload WHERE Department = '''+sDept+''' ORDER BY JobSchedule_Adj');
          Open;
        end;
        btnExpandAll.Click;
      end;
  end;

  lbDeptProductivity.Caption := ' '+sDept +' Productivity: '+
      dmMfgQuantities.qryWorkload2.FieldByName('ProductivityPercent').AsString + '%';

  Screen.Cursor := crDefault;
end;

function TfrmWorkload3.VarNullToZero(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := '0'
  else
    Result := varValue;
end;

function TfrmWorkload3.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmWorkload3.ToolButton6Click(Sender: TObject);
var
  fci, fci2: TcxFilterCriteriaItemList;
begin
  with tvWorkLoad.DataController.Filter do
  begin
    Clear;
    Root.Clear;
    fci := Root.AddItemList(fboOR);
    fci.AddItem(tvWorkLoadSchedule,foLike, '(00) Today', '(00) Today');
    fci2 := fci.AddItemList(fboAND);
    fci2.AddItem(tvWorkLoadSchedule, foLike, '(01) Tomorrow', '(01) Tomorrow');
    fci2.AddItem(tvWorkLoadActualDeptCumulativeTask, foNotEqual, NULL, 'Blank');
    Active := True;
  end;
end;

end.

