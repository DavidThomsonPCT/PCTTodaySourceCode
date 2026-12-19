unit ufrmManufacturingForecast;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, PCTExpandAll,
  PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid,
  PCTRefreshButton, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  dxCore, cxDateUtils, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, cxLabel, Data.Win.ADODB, cxCurrencyEdit, cxMemo,
  cxImageComboBox, cxCheckBox, Vcl.Menus, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPSCore, dxPScxCommon, cxGridExportLink,
  System.DateUtils, System.ImageList, Vcl.ImgList, cxImageList, System.StrUtils,
  dxmdaset, cxVariants, System.Types, dxUIAClasses, cxDBEdit;

type
  TfrmManufacturingForecast = class(TForm)
    pnlTop: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefresh: TPCTRefreshButton;
    btnReset: TPCTResetGrid;
    ToolButton4: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton5: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExport: TToolButton;
    ToolButton3: TToolButton;
    btnDateRange: TToolButton;
    lblDateRange: TcxLabel;
    Label3: TLabel;
    edtBalanceDate: TcxDateEdit;
    ToolButton6: TToolButton;
    tvBalance: TcxGridDBTableView;
    lvBalance: TcxGridLevel;
    grdBalance: TcxGrid;
    qryBalance: TADODataSet;
    dsBalance: TDataSource;
    tvBalanceCabinetCost: TcxGridDBColumn;
    tvBalanceCabinetMargin: TcxGridDBColumn;
    tvBalanceCADTool: TcxGridDBColumn;
    tvBalanceCalc_HoursPerJob: TcxGridDBColumn;
    tvBalanceCDR_Total_Hours: TcxGridDBColumn;
    tvBalanceClosed_by_Mfg: TcxGridDBColumn;
    tvBalanceComments: TcxGridDBColumn;
    tvBalanceCommitted_Delivery_Date: TcxGridDBColumn;
    tvBalanceCommitted_Delivery_Qualifier: TcxGridDBColumn;
    tvBalanceComputerCost: TcxGridDBColumn;
    tvBalanceConstruction_Type: TcxGridDBColumn;
    tvBalanceContractor: TcxGridDBColumn;
    tvBalanceCustomRatio: TcxGridDBColumn;
    tvBalanceDaysBetween_CommitSite: TcxGridDBColumn;
    tvBalanceDoors_Due: TcxGridDBColumn;
    tvBalanceDoorsRatio: TcxGridDBColumn;
    tvBalanceDoorVendor: TcxGridDBColumn;
    tvBalanceDrawers_Due: TcxGridDBColumn;
    tvBalanceEarliestMfgStart: TcxGridDBColumn;
    tvBalanceEng_Start: TcxGridDBColumn;
    tvBalanceEst_Mfg_BaselineTotal: TcxGridDBColumn;
    tvBalanceFaceFrameRatio: TcxGridDBColumn;
    tvBalanceFF_Total_Hours: TcxGridDBColumn;
    tvBalanceField_Custom_BaselineTotal: TcxGridDBColumn;
    tvBalanceField_Molding_BaselineTotal: TcxGridDBColumn;
    tvBalanceField_Sanding_BaselineTotal: TcxGridDBColumn;
    tvBalanceField_Storage_BaselineTotal: TcxGridDBColumn;
    tvBalanceFinal_Total_Hours: TcxGridDBColumn;
    tvBalanceFinalized_Sales: TcxGridDBColumn;
    tvBalanceFinalized_Sales_Amount: TcxGridDBColumn;
    tvBalanceFinalPost: TcxGridDBColumn;
    tvBalanceFinalRatio: TcxGridDBColumn;
    tvBalanceFinish_Total_Hours: TcxGridDBColumn;
    tvBalanceFinish_Type: TcxGridDBColumn;
    tvBalanceFinishing_Total_Baseline_Total: TcxGridDBColumn;
    tvBalanceFinishingRatio: TcxGridDBColumn;
    tvBalanceGreen_Folder_Completed: TcxGridDBColumn;
    tvBalanceHoursPerJob: TcxGridDBColumn;
    tvBalanceID: TcxGridDBColumn;
    tvBalanceInspection_Results: TcxGridDBColumn;
    tvBalanceJob_Name: TcxGridDBColumn;
    tvBalanceJobID: TcxGridDBColumn;
    tvBalanceJobMargin: TcxGridDBColumn;
    tvBalanceJobNum: TcxGridDBColumn;
    tvBalanceJobOnHold: TcxGridDBColumn;
    tvBalanceJobSchedule: TcxGridDBColumn;
    tvBalanceJobSiteClosed: TcxGridDBColumn;
    tvBalanceLastExpectedDate: TcxGridDBColumn;
    tvBalanceLeadTimeRank: TcxGridDBColumn;
    tvBalanceLeadWeeks: TcxGridDBColumn;
    tvBalanceLF_Size_Final: TcxGridDBColumn;
    tvBalanceLongLeadComments: TcxGridDBColumn;
    tvBalanceLongLeadMaterial: TcxGridDBColumn;
    tvBalanceManufHoursStage: TcxGridDBColumn;
    tvBalanceMfg_Complete: TcxGridDBColumn;
    tvBalanceMfg_Cost_Amount_Total: TcxGridDBColumn;
    tvBalanceMfg_Days: TcxGridDBColumn;
    tvBalanceMfg_Start: TcxGridDBColumn;
    tvBalanceMfg_Total_Hours: TcxGridDBColumn;
    tvBalanceMfg_Total_Hours_FirstHalf: TcxGridDBColumn;
    tvBalanceMfg_Total_HoursRemaining: TcxGridDBColumn;
    tvBalanceMfg_Total_PercentComplete: TcxGridDBColumn;
    tvBalanceMfgEng_Baseline_Hours_Total: TcxGridDBColumn;
    tvBalanceMfgProcessed: TcxGridDBColumn;
    tvBalanceMfgShopHours: TcxGridDBColumn;
    tvBalanceMfgStartvsDoorDel: TcxGridDBColumn;
    tvBalanceMil_Total_Hours: TcxGridDBColumn;
    tvBalanceMillingRatio: TcxGridDBColumn;
    tvBalanceMTO: TcxGridDBColumn;
    tvBalanceNail_Total_Hours: TcxGridDBColumn;
    tvBalanceNailingRatio: TcxGridDBColumn;
    tvBalanceNum_of_Cabs: TcxGridDBColumn;
    tvBalanceOldJobEntryForm: TcxGridDBColumn;
    tvBalanceOrders: TcxGridDBColumn;
    tvBalanceOrdersEdit: TcxGridDBColumn;
    tvBalanceOwner: TcxGridDBColumn;
    tvBalancePart: TcxGridDBColumn;
    tvBalancepd_DaysStartCommit: TcxGridDBColumn;
    tvBalancepd_POApproval: TcxGridDBColumn;
    tvBalancepd_SelectionsStage: TcxGridDBColumn;
    tvBalancePercent_Complete_of_Job: TcxGridDBColumn;
    tvBalancePlanned_Install_Date: TcxGridDBColumn;
    tvBalanceRevenuePerFinalLF: TcxGridDBColumn;
    tvBalanceRevenuePerShopHour: TcxGridDBColumn;
    tvBalanceSales_Initial: TcxGridDBColumn;
    tvBalanceSandingRatio: TcxGridDBColumn;
    tvBalanceServices: TcxGridDBColumn;
    tvBalanceShipped: TcxGridDBColumn;
    tvBalanceShopHourPerLF: TcxGridDBColumn;
    tvBalanceSite_Inspect_Date: TcxGridDBColumn;
    tvBalanceSite_Inspect_Notes: TcxGridDBColumn;
    tvBalanceSite_Ready_Date: TcxGridDBColumn;
    tvBalanceStorageRatio: TcxGridDBColumn;
    tvBalanceStorageToCommitt: TcxGridDBColumn;
    tvBalanceTotalCost: TcxGridDBColumn;
    tvBalanceWeekDays: TcxGridDBColumn;
    tvBalanceWeeksFromGFCCommittedDelivery: TcxGridDBColumn;
    tvBalanceWeeksFromPOCompleteCommittedDelivery: TcxGridDBColumn;
    tvBalanceWood_Type_Final: TcxGridDBColumn;
    popPeriods: TPopupMenu;
    GroupThisColumnByDay1: TMenuItem;
    GroupThisColumnByWeek1: TMenuItem;
    GroupThisColumnByMonth1: TMenuItem;
    GroupByQuarter1: TMenuItem;
    GroupThisColumnByYear1: TMenuItem;
    updOrders: TADOCommand;
    dxComponentPrinter1: TdxComponentPrinter;
    SaveDialog1: TSaveDialog;
    dxComponentPrinter1Link1: TdxGridReportLink;
    imgLstSortGlyphs: TcxImageList;
    qryMfgRatios: TADODataSet;
    mMfgRatios: TdxMemData;
    mMfgRatiosDepartment: TStringField;
    mMfgRatiosLower: TIntegerField;
    mMfgRatiosUpper: TIntegerField;
    mMfgRatiosLowerExtreme: TIntegerField;
    mMfgRatiosUpperExtreme: TIntegerField;
    mMfgRatiosIgnoreHoursBelow: TIntegerField;
    Label1: TLabel;
    qryBalanceDeliveryDate: TADODataSet;
    dsBalanceDeliveryDate: TDataSource;
    edtCalDate: TcxDBDateEdit;
    tvBalanceLateChangeStatus: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvBalanceDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvBalanceCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvBalanceCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure tvBalanceEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvBalanceMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure GroupThisColumnByDay1Click(Sender: TObject);
    procedure GroupThisColumnByWeek1Click(Sender: TObject);
    procedure GroupThisColumnByMonth1Click(Sender: TObject);
    procedure GroupByQuarter1Click(Sender: TObject);
    procedure GroupThisColumnByYear1Click(Sender: TObject);
    procedure tvBalanceDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure tvBalanceOrdersEditGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure tvBalanceOrdersEditPropertiesValidate(Sender: TObject;
      var DisplayValue: TcxEditValue; var ErrorText: TCaption;
      var Error: Boolean);
    procedure tvBalanceOrdersEditStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvBalanceWood_Type_FinalStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvBalanceConstruction_TypeStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvBalanceDoors_DueStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvBalanceDrawers_DueStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvBalanceMfg_StartStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvBalanceMfgProcessedStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvBalanceMTOStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
    procedure tvBalanceMillingRatioStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvBalanceMillingRatioStylesGetFooterStyleEx(
      Sender: TcxGridTableView; ARow: TcxCustomGridRow; AColumn: TcxGridColumn;
      AFooterGroupLevel: Integer; var AStyle: TcxStyle);
    procedure tvBalanceMillingRatioStylesGetGroupSummaryStyle(
      Sender: TcxGridTableView; ARow: TcxGridGroupRow; AColumn: TcxGridColumn;
      ASummaryItem: TcxDataSummaryItem; var AStyle: TcxStyle);
    procedure tvBalanceSite_Ready_DateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvBalanceFaceFrameRatioStylesGetFooterStyleEx(
      Sender: TcxGridTableView; ARow: TcxCustomGridRow; AColumn: TcxGridColumn;
      AFooterGroupLevel: Integer; var AStyle: TcxStyle);
    procedure tvBalanceFaceFrameRatioStylesGetGroupSummaryStyle(
      Sender: TcxGridTableView; ARow: TcxGridGroupRow; AColumn: TcxGridColumn;
      ASummaryItem: TcxDataSummaryItem; var AStyle: TcxStyle);
    procedure tvBalanceNailingRatioStylesGetFooterStyleEx(
      Sender: TcxGridTableView; ARow: TcxCustomGridRow; AColumn: TcxGridColumn;
      AFooterGroupLevel: Integer; var AStyle: TcxStyle);
    procedure tvBalanceNailingRatioStylesGetGroupSummaryStyle(
      Sender: TcxGridTableView; ARow: TcxGridGroupRow; AColumn: TcxGridColumn;
      ASummaryItem: TcxDataSummaryItem; var AStyle: TcxStyle);
    procedure tvBalanceSandingRatioStylesGetFooterStyleEx(
      Sender: TcxGridTableView; ARow: TcxCustomGridRow; AColumn: TcxGridColumn;
      AFooterGroupLevel: Integer; var AStyle: TcxStyle);
    procedure tvBalanceSandingRatioStylesGetGroupSummaryStyle(
      Sender: TcxGridTableView; ARow: TcxGridGroupRow; AColumn: TcxGridColumn;
      ASummaryItem: TcxDataSummaryItem; var AStyle: TcxStyle);
    procedure tvBalanceDoorsRatioStylesGetFooterStyleEx(
      Sender: TcxGridTableView; ARow: TcxCustomGridRow; AColumn: TcxGridColumn;
      AFooterGroupLevel: Integer; var AStyle: TcxStyle);
    procedure tvBalanceDoorsRatioStylesGetGroupSummaryStyle(
      Sender: TcxGridTableView; ARow: TcxGridGroupRow; AColumn: TcxGridColumn;
      ASummaryItem: TcxDataSummaryItem; var AStyle: TcxStyle);
    procedure tvBalanceCustomRatioStylesGetFooterStyleEx(
      Sender: TcxGridTableView; ARow: TcxCustomGridRow; AColumn: TcxGridColumn;
      AFooterGroupLevel: Integer; var AStyle: TcxStyle);
    procedure tvBalanceCustomRatioStylesGetGroupSummaryStyle(
      Sender: TcxGridTableView; ARow: TcxGridGroupRow; AColumn: TcxGridColumn;
      ASummaryItem: TcxDataSummaryItem; var AStyle: TcxStyle);
    procedure tvBalanceFinalRatioStylesGetFooterStyleEx(
      Sender: TcxGridTableView; ARow: TcxCustomGridRow; AColumn: TcxGridColumn;
      AFooterGroupLevel: Integer; var AStyle: TcxStyle);
    procedure tvBalanceFinalRatioStylesGetGroupSummaryStyle(
      Sender: TcxGridTableView; ARow: TcxGridGroupRow; AColumn: TcxGridColumn;
      ASummaryItem: TcxDataSummaryItem; var AStyle: TcxStyle);
    procedure tvBalanceStorageRatioStylesGetFooterStyleEx(
      Sender: TcxGridTableView; ARow: TcxCustomGridRow; AColumn: TcxGridColumn;
      AFooterGroupLevel: Integer; var AStyle: TcxStyle);
    procedure tvBalanceStorageRatioStylesGetGroupSummaryStyle(
      Sender: TcxGridTableView; ARow: TcxGridGroupRow; AColumn: TcxGridColumn;
      ASummaryItem: TcxDataSummaryItem; var AStyle: TcxStyle);
    procedure tvBalanceFinishingRatioStylesGetFooterStyleEx(
      Sender: TcxGridTableView; ARow: TcxCustomGridRow; AColumn: TcxGridColumn;
      AFooterGroupLevel: Integer; var AStyle: TcxStyle);
    procedure tvBalanceFinishingRatioStylesGetGroupSummaryStyle(
      Sender: TcxGridTableView; ARow: TcxGridGroupRow; AColumn: TcxGridColumn;
      ASummaryItem: TcxDataSummaryItem; var AStyle: TcxStyle);
    procedure btnExportClick(Sender: TObject);
    procedure btnDateRangeClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure edtBalanceDatePropertiesEditValueChanged(Sender: TObject);
    procedure tvBalanceGreen_Folder_CompletedStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    HitColumn: Integer;
    YearBeginning, YearEnding: TDateTime;
    iDays, iDays2, iJobPrep : Integer;
    FStartDate: String;
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure GetReportData(const aStartDate: String);
    property StartDate: String read FStartDate write FStartDate;
    procedure LoadMfgRatios;
    procedure GetDaysBetween;
    { Private declarations }
  public
    { Public declarations }
  end;

  const
    cGroupByWeek    = 1;
    cGroupByMonth   = 2;
    cGroupByQuarter = 4;
    cGroupByYear    = 3;

var
  frmManufacturingForecast: TfrmManufacturingForecast;

implementation

{$R *.dfm}

uses udmMfgQuantities, ufrmDateRange, uGridOperations;

procedure TfrmManufacturingForecast.btnDateRangeClick(Sender: TObject);
var
  frmDateRange: TfrmDateRange;
begin
  frmDateRange := TfrmDateRange.Create(Self);
  try
    with frmDateRange do
    begin
      Top:= btnDateRange.Top + 20;
      Left:= btnDateRange.Left + btnDateRange.Width;
    end;

    if frmDateRange.ShowModal = mrOK then
    begin
      YearBeginning := frmDateRange.dtStartDate;
      YearEnding    := frmDateRange.dtEndDate;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      GetReportData(DateToStr(YearBeginning));
    end;
  finally
    frmDateRange.Release;
  end;
end;

procedure TfrmManufacturingForecast.btnExportClick(Sender: TObject);
begin
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, grdBalance, False, True, True, 'xls');
  end;
end;

procedure TfrmManufacturingForecast.edtBalanceDatePropertiesEditValueChanged(
  Sender: TObject);
begin
  if Length(VarToStr(edtBalanceDate.EditingValue)) > 0 then
  begin
    Screen.Cursor := crSQLWait;

//    tvBalance.DataController.Filter.BeginUpdate;
//    try
//      tvBalance.DataController.Filter.Root.Clear;
//      tvBalance.DataController.Filter.Root.AddItem(tvBalanceGreen_Folder_Completed, foNotEqual, NULL,'blank');
//    finally
//      tvBalance.DataController.Filter.Active := True;
//      tvBalance.DataController.Filter.EndUpdate;
//    end;
//    tvBalance.DataController.Filter.EndUpdate;

    GetReportData(DateToStr(edtBalanceDate.EditingValue));
    qryBalanceDeliveryDate.Close;
    qryBalanceDeliveryDate.Parameters.ParamByName('Date').Value := edtBalanceDate.EditingValue;
    qryBalanceDeliveryDate.Open;
    Screen.Cursor := crDefault;
  end
  else
    qryBalance.Close;
end;

function TfrmManufacturingForecast.EndDateOfQuarter(ADate: TDateTime;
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

procedure TfrmManufacturingForecast.FormCreate(Sender: TObject);
begin
  LoadMfgRatios;
end;

procedure TfrmManufacturingForecast.FormShow(Sender: TObject);
begin
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));

  tvBalance.DataController.Filter.BeginUpdate;
  try
    tvBalance.DataController.Filter.Root.Clear;
    tvBalance.DataController.Filter.Root.AddItem(tvBalanceGreen_Folder_Completed, foNotEqual, NULL,'blank');
  finally
    tvBalance.DataController.Filter.Active := True;
    tvBalance.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvBalance);
  GetDaysBetween;
end;

function TfrmManufacturingForecast.GetDateQuarterValue(
  ADate: TDateTime): String;
var
  sQtr, sYr: string;
  i, iQtr: integer;
begin
  sQtr := '';
  iQtr := -1;
  i := dxGetDateElement(ADate, demonth);
  if (i >= 1) and (i <= 3 ) then iQtr := 1
  else
  if (i >= 4) and (i <= 6) then iQtr := 2
  else
  if (i >= 7) and (i <= 9) then iQtr := 3
  else
  if (i >= 10) and (i <= 12) then iQtr := 4;

  sQtr := IntToStr(iQtr);
  i := dxGetDateElement(ADate, deYear);
  sYr := IntToStr(i);
  Result := sQtr + ': ' +sYr;
end;

procedure TfrmManufacturingForecast.GetDaysBetween;
var
  sToday, sTomorrow, sJobPrep : String;
  sJobPrepToday, sJobEngToday, sJobCheckToday, sJobReviewToday: String;
  sJobReviewTom,  sJobPrepTom, sJobEngTom, sJobCheckTom: String;
  sDoorsToday, sDoorsTom, sOrderDoors, sOrderDoorsTom: String;
begin
  inherited;
       //find Start Dates for Load Jobs: Doors/Drawers Due
  with dmMfgQuantities.qrySearch do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Manuf_Reference_Labor WHERE Department like ''Load Jobs'' ORDER BY LaborID ');
    Open;
    First;
    iDays    := FieldValues['StartRange'];
    Next;
    iDays2   := FieldValues['StartRange'];
  end;

     // find Job Prep variable
     with dmMfgQuantities.qrySearch do
     begin
       Close;
       sql.Clear;
       sql.Add('SELECT * FROM Manuf_Reference_Labor WHERE Task_Group like ''Job Prep'' ');
       Open;
       iJobPrep       := FieldValues['StartRange'];
//       iJobPrep       := iJobPrep + 3;
       sJobPrep       := IntToStr(iJobPrep);
       //get TODAYS date from calendar
          with dmMfgQuantities.qrySearch do begin
          Close;
          sql.Clear;
          sql.Add('SELECT TOP('+sJobPrep+')CalendarDays FROM Calendar WHERE OfficeWorkDays like ''Workday'' AND CalendarDays >= '''+sToday+''' ');
          Open;
          dmMfgQuantities.dsSearch.DataSet.Last;
          sJobPrepToday := FieldValues['CalendarDays'];
          dmMfgQuantities.dsSearch.DataSet.Prior;
          sJobEngToday := FieldValues['CalendarDays'];
          dmMfgQuantities.dsSearch.DataSet.Prior;
          sJobCheckToday := FieldValues['CalendarDays'];
          dmMfgQuantities.dsSearch.DataSet.Prior;
          sJobReviewToday := FieldValues['CalendarDays'];
          end;
           //get TOMORROWS date from calendar
          with dmMfgQuantities.qrySearch do begin
          Close;
          sql.Clear;
          sql.Add('SELECT TOP('+sJobPrep+')CalendarDays FROM Calendar WHERE OfficeWorkDays like ''Workday'' AND CalendarDays >= '''+sTomorrow+''' ');
          Open;
          dmMfgQuantities.dsSearch.DataSet.Last;
          sJobPrepTom := FieldValues['CalendarDays'];
          dmMfgQuantities.dsSearch.DataSet.Prior;
          sJobEngTom := FieldValues['CalendarDays'];
          dmMfgQuantities.dsSearch.DataSet.Prior;
          sJobCheckTom := FieldValues['CalendarDays'];
          dmMfgQuantities.dsSearch.DataSet.Prior;
          sJobReviewTom := FieldValues['CalendarDays'];
          end;
     end;

  //SET DOORS ORDER TODAY
  sDoorsToday := DateToStr(Now);
  with dmMfgQuantities.qrySearch do begin
    Close;
    sql.Clear;
    sql.Add('SELECT TOP(1)CalendarDays FROM Calendar WHERE ((OfficeWorkDays like ''Workday'') OR (OfficeWorkDays like ''Closure'')) AND CalendarDays >= '''+sDoorsToday+''' ');
    Open;
    sDoorsToday := FieldValues['CalendarDays'];
    end;
  //SET TOMORROW
  with dmMfgQuantities.qrySearch do begin
    Close;
    sql.Clear;
    sql.Add('SELECT TOP(2)CalendarDays FROM Calendar WHERE ((OfficeWorkDays like ''Workday'') OR (OfficeWorkDays like ''Closure'')) AND CalendarDays >= '''+sDoorsToday+''' ');
    Open;
    dmMfgQuantities.dsSearch.DataSet.Last;
    sDoorsTom := FieldValues['CalendarDays'];
    end;

  //FIND Doors Variable for Doors Ordered Highlights
  with dmMfgQuantities.qrySearch do begin
    Close;
    sql.Clear;
    sql.Add('SELECT TOP 1 OrderDoors FROM Calendar WHERE CalendarDays >= '''+sDoorsToday+''' ');
    Open;
    sOrderDoors := VarToStr(FieldValues['OrderDoors']);
  end;
  with dmMfgQuantities.qrySearch do begin
    Close;
    sql.Clear;
    sql.Add('SELECT TOP 1 OrderDoors FROM Calendar WHERE CalendarDays >= '''+sDoorsTom+''' ');
    Open;
    sOrderDoorsTom := VarToStr(FieldValues['OrderDoors']);
  end;

  //FIND Doors Variable for Doors Ordered Highlights
  with dmMfgQuantities.qrySearch do begin
    Close;
    sql.Clear;
    sql.Add('SELECT OrderDoors FROM Calendar WHERE CalendarDays = '''+sDoorsToday+''' ');
    Open;
    sOrderDoors := VarToStr(FieldValues['OrderDoors']);
  end;
  with dmMfgQuantities.qrySearch do begin
    Close;
    sql.Clear;
    sql.Add('SELECT OrderDoors FROM Calendar WHERE CalendarDays = '''+sDoorsTom+''' ');
    Open;
    sOrderDoorsTom := VarToStr(FieldValues['OrderDoors']);
  end;
end;

procedure TfrmManufacturingForecast.GetReportData(const aStartDate: String);
begin
  qryBalance.Close;
  qryBalance.Parameters.ParamByName('StartDate').Value := aStartDate;
  qryBalance.Open;

  tvBalance.DataController.Groups.FullExpand;
end;

procedure TfrmManufacturingForecast.GroupByQuarter1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(lvBalance.GridView);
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

procedure TfrmManufacturingForecast.GroupThisColumnByDay1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(lvBalance.GridView);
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

procedure TfrmManufacturingForecast.GroupThisColumnByMonth1Click(
  Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(lvBalance.GridView);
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

procedure TfrmManufacturingForecast.GroupThisColumnByWeek1Click(
  Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(lvBalance.GridView);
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

procedure TfrmManufacturingForecast.GroupThisColumnByYear1Click(
  Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(lvBalance.GridView);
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

procedure TfrmManufacturingForecast.LoadMfgRatios;
var
  I: Integer;
begin
  qryMfgRatios.Close;
  qryMfgRatios.Open;
  mMfgRatios.Close;
  mMfgRatios.Open;

  while not qryMfgRatios.eof do
  begin
    mMfgRatios.Insert;
    mMfgRatios.FieldByName('Department').AsString := qryMfgRatios.FieldByName('Department').AsString;
    mMfgRatios.FieldByName('Lower').AsInteger := qryMfgRatios.FieldByName('Lower').AsInteger;
    mMfgRatios.FieldByName('Upper').AsInteger := qryMfgRatios.FieldByName('Upper').AsInteger;
    mMfgRatios.FieldByName('LowerExtreme').AsInteger := qryMfgRatios.FieldByName('LowerExtreme').AsInteger;
    mMfgRatios.FieldByName('UpperExtreme').AsInteger := qryMfgRatios.FieldByName('UpperExtreme').AsInteger;
    mMfgRatios.FieldByName('IgnoreHoursBelow').AsInteger := qryMfgRatios.FieldByName('IgnoreHoursBelow').AsInteger;
    mMfgRatios.Post;
    qryMfgRatios.Next;
  end;
  qryMfgRatios.Close;
end;

function TfrmManufacturingForecast.StartMonthOfQuarter(
  const ADate: TDateTime): Integer;
var
  iMonth: Integer;
begin
  Result := -1;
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

procedure TfrmManufacturingForecast.tvBalanceConstruction_TypeStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sConstructionType : String;
begin
  inherited;
  sConstructionType := VarToStr(ARecord.Values[tvBalanceConstruction_Type.Index]);
  if ContainsText(sConstructionType, 'frameless') then AStyle := dmMfgQuantities.cxStyle3;  //yellow
  if ContainsText(sConstructionType, 'samples') then AStyle := dmMfgQuantities.cxStyle12;  //red
end;

procedure TfrmManufacturingForecast.tvBalanceCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmManufacturingForecast.tvBalanceCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
  AValue : integer;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvBalance.GridView).ItemCount - 1 do
  begin   // Iterate
    // by week tag = 1
      if (TcxGridDBTableView(lvBalance.GridView).Items[I].Tag = cGroupByWeek) then
      begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end //else
    end
    // by month tag = 2
    else
    if (TcxGridDBTableView(lvBalance.GridView).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end //else
    end
    // by quarter Tag=4
    else
    if (TcxGridDBTableView(lvBalance.GridView).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
    end
    // by year Tag=3
    else
    if (TcxGridDBTableView(lvBalance.GridView).Items[I].Tag = cGroupByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
    end;
  end;    // for
  AValue := TcxGridGroupRow(AViewInfo.GridRecord).Value;
end;

procedure TfrmManufacturingForecast.tvBalanceCustomRatioStylesGetFooterStyleEx(
  Sender: TcxGridTableView; ARow: TcxCustomGridRow; AColumn: TcxGridColumn;
  AFooterGroupLevel: Integer; var AStyle: TcxStyle);
var
  scellValue, lookupDept: String;
  fCellValue: real;
  cellValue: integer;
begin
  inherited;
  if ARow = nil then exit;

  scellValue := VarToStr(Sender.DataController.Summary.GroupSummaryDisplayValues[ARow.Index, AFooterGroupLevel,33]);
  if Length(sCellValue) = 0 then exit;

  fcellValue := StrToFloat(sCellValue);
  cellValue := Round(fCellValue);
  LookupDept := 'Custom';

  if mMfgRatios.Locate('Department',LookupDept,[]) then
  begin
    if (cellValue < mMfgRatios.FieldByName('LowerExtreme').AsInteger) then AStyle := dmMfgQuantities.styLowerExtreme
    else
    if (cellValue >= mMfgRatios.FieldByName('LowerExtreme').AsInteger) and
      (cellValue < mMfgRatios.FieldByName('Lower').AsInteger) then AStyle := dmMfgQuantities.styLower
    else
    if cellValue > mMfgRatios.FieldByName('UpperExtreme').AsInteger then AStyle := dmMfgQuantities.styUpperExtreme
    else
    if (cellValue <= mMfgRatios.FieldByName('UpperExtreme').AsInteger) and
        (cellValue > mMfgRatios.FieldByName('Upper').AsInteger) then AStyle := dmMfgQuantities.styUpper;
  end;
end;

procedure TfrmManufacturingForecast.tvBalanceCustomRatioStylesGetGroupSummaryStyle(
  Sender: TcxGridTableView; ARow: TcxGridGroupRow; AColumn: TcxGridColumn;
  ASummaryItem: TcxDataSummaryItem; var AStyle: TcxStyle);
var
  scellValue, lookupDept: String;
  fCellValue: real;
  cellValue: integer;
begin
  inherited;
  if ARow = nil then exit;

  scellValue := VarToStr(Sender.DataController.Summary.GroupSummaryDisplayValues[ARow.Index, ARow.Level,33]);
  if Length(sCellValue) = 0 then exit;

  fcellValue := StrToFloat(sCellValue);
  cellValue := Round(fCellValue);
  LookupDept := 'Custom';

  if mMfgRatios.Locate('Department',LookupDept,[]) then
  begin
    if (cellValue < mMfgRatios.FieldByName('LowerExtreme').AsInteger) then AStyle := dmMfgQuantities.styLowerExtreme
    else
    if (cellValue >= mMfgRatios.FieldByName('LowerExtreme').AsInteger) and
      (cellValue < mMfgRatios.FieldByName('Lower').AsInteger) then AStyle := dmMfgQuantities.styLower
    else
    if cellValue > mMfgRatios.FieldByName('UpperExtreme').AsInteger then AStyle := dmMfgQuantities.styUpperExtreme
    else
    if (cellValue <= mMfgRatios.FieldByName('UpperExtreme').AsInteger) and
        (cellValue > mMfgRatios.FieldByName('Upper').AsInteger) then AStyle := dmMfgQuantities.styUpper;
  end;
end;

procedure TfrmManufacturingForecast.tvBalanceDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
  if (TcxGridDBTableView(lvBalance.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvBalance.GridView).Items[AItemIndex].Tag = cGroupByWeek)and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvBalance.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else if (TcxGridDBTableView(lvBalance.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvBalance.GridView).Items[AItemIndex].Tag = cGroupByMonth) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvBalance.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else if (TcxGridDBTableView(lvBalance.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvBalance.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvBalance.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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
  else if (TcxGridDBTableView(lvBalance.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvBalance.GridView).Items[AItemIndex].Tag = cGroupByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvBalance.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := AYear - AYear2;
  end

  // default compare
  else if VarType(V1) = varNull then begin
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

procedure TfrmManufacturingForecast.tvBalanceDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
  // calc footer summaries
  procedure CalcFooterSummary;
  var
    V1, V2, V3, V4, V5, V6, V7, V8, AResult, BResult: Variant;
    ColFinalized, ColTotalHours, ColRevenue, colRevenueFinal, colFinalLF,
    ColCabCost, ColCompCost, ColFactor, ColJobMargin, ColTotalCost,
    ColMillHrs, ColFaceHrs, ColNailHrs, ColSandHrs, ColDoorHrs,
    ColCustomHrs, ColFinishHrs, ColFinalHrs, ColStorageHrs, colMfgTotalHrs,
    ColMillRatio, ColFaceRatio, ColNailRatio, ColSandRatio, ColDoorRatio,
    ColCustomRatio, ColFinishRatio, ColFinalRatio, ColStorageRatio: TcxGridColumn;
    ASummary: TcxDataSummary;
  begin

    // year to date view
    if lvBalance.GridView = tvBalance then begin
      ColFinalized    := tvBalanceFinalized_Sales_Amount;
      ColTotalHours   := tvBalanceMfg_Total_Hours;
      ColRevenue      := tvBalanceRevenuePerShopHour;
      colCabCost      := tvBalanceCabinetCost;
      colCompCost     := tvBalanceComputerCost;
      colFactor       := tvBalanceCabinetMargin;
      ColJobMargin    := tvBalanceJobMargin;
      colTotalCost    := tvBalanceTotalCost;
      colRevenueFinal := tvBalanceRevenuePerFinalLF;
      colFinalLF      := tvBalanceLF_Size_Final;
      colMfgTotalHrs := tvBalanceMfgShopHours;
      ColMillRatio := tvBalanceMillingRatio;
      ColFaceRatio := tvBalanceFaceFrameRatio;
      ColNailRatio := tvBalanceNailingRatio;
      ColSandRatio := tvBalanceSandingRatio;
      ColDoorRatio := tvBalanceDoorsRatio;
      ColCustomRatio := tvBalanceCustomRatio;
      ColFinishRatio := tvBalanceFinishingRatio;
      ColFinalRatio := tvBalanceFinalRatio;
      ColStorageRatio := tvBalanceStorageRatio;
      ColMillHrs := tvBalanceMil_Total_Hours;
      ColFaceHrs := tvBalanceFF_Total_Hours;
      ColNailHrs := tvBalanceNail_Total_Hours;
      ColSandHrs := tvBalanceField_Sanding_BaselineTotal;
      ColDoorHrs := tvBalanceCDR_Total_Hours;
      ColCustomHrs := tvBalanceField_Custom_BaselineTotal;
      ColFinishHrs := tvBalanceFinishing_Total_Baseline_Total;
      ColFinalHrs := tvBalanceFinal_Total_Hours;
      ColStorageHrs := tvBalanceField_Storage_BaselineTotal;
    end;

    ASummary := lvBalance.GridView.DataController.Summary;

    //Revenue Per Final LF
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColFinalized)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colFinalLF)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then
        AResult :=   Round((V1 / V2) * 100)/100;  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colRevenueFinal)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colRevenueFinal)] := strToFloat('0.0');

    //Revenue Per Hours
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColFinalized)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColTotalHours)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then
        AResult :=   Round((V1 / V2) * 100)/100;  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColRevenue)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColRevenue)] := strToFloat('0.0');

    //Cabinet Margin
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colCabCost)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colCompCost)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V1)) then
    begin
      AResult := 0;
      if (V2 > 0) then
        AResult :=   Round((V1 / V2) * 100)/100;  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFactor)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFactor)] := strToFloat('0.0');

    //Job Margin
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColFinalized)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colTotalCost)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then begin
      BResult := 0;
      if (V2 > 0) then
        BResult :=   Round((V1 / V2) * 100)/100;  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColJobMargin)] := strToFloat(BResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColJobMargin)] := strToFloat('0.0');

    //Milling
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColMillHrs)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColMfgTotalHrs)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then
        AResult :=   Round((V1 / V2) * 100);  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColMillRatio)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColMillRatio)] := strToFloat('0');

    //Face Frame
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColFaceHrs)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColMfgTotalHrs)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then
        AResult :=   Round((V1 / V2) * 100);  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFaceRatio)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFaceRatio)] := strToFloat('0');

    //Nailing
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColNailHrs)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColMfgTotalHrs)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then
        AResult :=   Round((V1 / V2) * 100);  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColNailRatio)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColNailRatio)] := strToFloat('0');

    //Sanding
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColSandHrs)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColMfgTotalHrs)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then
        AResult :=   Round((V1 / V2) * 100);  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColSandRatio)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColSandRatio)] := strToFloat('0');

    //Doors
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColDoorHrs)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColMfgTotalHrs)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then
        AResult :=   Round((V1 / V2) * 100);  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColDoorRatio)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColDoorRatio)] := strToFloat('0');

    //Custom
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColCustomHrs)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColMfgTotalHrs)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then
        AResult :=   Round((V1 / V2) * 100);  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColCustomRatio)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColCustomRatio)] := strToFloat('0');

    //Finishing
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColFinishHrs)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColMfgTotalHrs)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then
        AResult :=   Round((V1 / V2) * 100);  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFinishRatio)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFinishRatio)] := strToFloat('0');


    //Final
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColFinalHrs)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColMfgTotalHrs)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then
        AResult :=   Round((V1 / V2) * 100);  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFinalRatio)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFinalRatio)] := strToFloat('0');

    //Storage
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColStorageHrs)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColMfgTotalHrs)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then
        AResult :=   Round((V1 / V2) * 100);  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColStorageRatio)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColStorageRatio)] := strToFloat('0');

  end;

  // calc group summaries
  procedure CalcGropSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if lvBalance.GridView = tvBalance then
        Result := tvBalance.DataController.Groups
    end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V1, V2, AResult, BResult: Variant;
      ASummaryItems: TcxDataSummaryItems;
      ColFinalized, ColTotalHours, ColRevenue, colRevenueFinal, colFinalLF,
      ColCabCost, ColCompCost, ColFactor, ColJobMargin, ColTotalCost,
      ColMillRatio, ColFaceRatio, ColNailRatio, ColSandRatio, ColDoorRatio,
      ColCustomRatio, ColFinishRatio, ColFinalRatio, ColStorageRatio, colMfgTotalRatio,
      ColMillHrs, ColFaceHrs, ColNailHrs, ColSandHrs, ColDoorHrs,
      ColCustomHrs, ColFinishHrs, ColFinalHrs, ColStorageHrs, colMfgTotalHrs : TcxGridColumn;
    begin
      // year to date view
      if lvBalance.GridView = tvBalance then
      begin
        ColFinalized    := tvBalanceFinalized_Sales_Amount;
        ColTotalHours   := tvBalanceMfg_Total_Hours;
        ColRevenue      := tvBalanceRevenuePerShopHour;
        colCabCost      := tvBalanceCabinetCost;
        colCompCost     := tvBalanceComputerCost;
        colFactor       := tvBalanceCabinetMargin;
        ColJobMargin    := tvBalanceJobMargin;
        colTotalCost    := tvBalanceTotalCost;
        colFinalLF      := tvBalanceLF_Size_Final;
        colRevenueFinal := tvBalanceRevenuePerFinalLF;
        colMfgTotalHrs := tvBalanceMfgShopHours;
        ColMillRatio := tvBalanceMillingRatio;
        ColFaceRatio := tvBalanceFaceFrameRatio;
        ColNailRatio := tvBalanceNailingRatio;
        ColSandRatio := tvBalanceSandingRatio;
        ColDoorRatio := tvBalanceDoorsRatio;
        ColCustomRatio := tvBalanceCustomRatio;
        ColFinishRatio := tvBalanceFinishingRatio;
        ColFinalRatio := tvBalanceFinalRatio;
        ColStorageRatio := tvBalanceStorageRatio;
        ColMillHrs := tvBalanceMil_Total_Hours;
        ColFaceHrs := tvBalanceFF_Total_Hours;
        ColNailHrs := tvBalanceNail_Total_Hours;
        ColSandHrs := tvBalanceField_Sanding_BaselineTotal;
        ColDoorHrs := tvBalanceCDR_Total_Hours;
        ColCustomHrs := tvBalanceField_Custom_BaselineTotal;
        ColFinishHrs := tvBalanceFinishing_Total_Baseline_Total;
        ColFinalHrs := tvBalanceFinal_Total_Hours;
        ColStorageHrs := tvBalanceField_Storage_BaselineTotal;
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];

      //Revenue Per Final LF
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColFinalized)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colFinalLF)];
      AResult := 0;
      if (V2 > 0) then
        AResult := (Round((V1 / V2) * 100))/100;
      ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colRevenueFinal)] := AResult;

      //Revenue Per Hour
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColFinalized)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColTotalHours)];
      AResult := 0;
      if (V2 > 0) then
        AResult := (Round((V1 / V2) * 100))/100;
      ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColRevenue)] := AResult;

      //Cabinet Margin
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colCabCost)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colCompCost)];
      AResult := 0;
      if (V2 > 0) then
        AResult := (Round((V1 / V2) * 100))/100;
      ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColFactor)] := AResult;

      //Job Margin
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColFinalized)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColTotalCost)];
      BResult := 0;
      if (V2 > 0) then
        BResult := (Round((V1 / V2) * 100))/100;
      ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColJobMargin)] := BResult;

      //Milling
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColMillHrs)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColMfgTotalHrs)];
      BResult := 0;
      if (V2 > 0) then
        BResult := (Round((V1 / V2) * 100));
      ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColMillRatio)] := BResult;

      //Face Frame
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColFaceHrs)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColMfgTotalHrs)];
      BResult := 0;
      if (V2 > 0) then
        BResult := (Round((V1 / V2) * 100));
      ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColFaceRatio)] := BResult;

      //Nailing
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColNailHrs)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColMfgTotalHrs)];
      BResult := 0;
      if (V2 > 0) then
        BResult := (Round((V1 / V2) * 100));
      ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColNailRatio)] := BResult;

      //Sanding
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColSandHrs)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColMfgTotalHrs)];
      BResult := 0;
      if (V2 > 0) then
        BResult := (Round((V1 / V2) * 100));
      ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColSandRatio)] := BResult;

      //Doors
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColDoorHrs)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColMfgTotalHrs)];
      BResult := 0;
      if (V2 > 0) then
        BResult := (Round((V1 / V2) * 100));
      ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColDoorRatio)] := BResult;

      //Custom
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColCustomHrs)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColMfgTotalHrs)];
      BResult := 0;
      if (V2 > 0) then
        BResult := (Round((V1 / V2) * 100));
      ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColCustomRatio)] := BResult;

      //Finish
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColFinishHrs)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColMfgTotalHrs)];
      BResult := 0;
      if (V2 > 0) then
        BResult := (Round((V1 / V2) * 100));
      ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColFinishRatio)] := BResult;

      //Final
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColFinalHrs)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColMfgTotalHrs)];
      BResult := 0;
      if (V2 > 0) then
        BResult := (Round((V1 / V2) * 100));
      ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColFinalRatio)] := BResult;

      //Storage
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColStorageHrs)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColMfgTotalHrs)];
      BResult := 0;
      if (V2 > 0) then
        BResult := (Round((V1 / V2) * 100));
      ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColStorageRatio)] := BResult;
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

procedure TfrmManufacturingForecast.tvBalanceDoorsRatioStylesGetFooterStyleEx(
  Sender: TcxGridTableView; ARow: TcxCustomGridRow; AColumn: TcxGridColumn;
  AFooterGroupLevel: Integer; var AStyle: TcxStyle);
var
  scellValue, lookupDept: String;
  fCellValue: real;
  cellValue: integer;
begin
  inherited;
  if ARow = nil then exit;

  scellValue := VarToStr(Sender.DataController.Summary.GroupSummaryDisplayValues[ARow.Index, AFooterGroupLevel,32]);
  if Length(sCellValue) = 0 then exit;

  fcellValue := StrToFloat(sCellValue);
  cellValue := Round(fCellValue);
  LookupDept := 'Doors';

  if mMfgRatios.Locate('Department',LookupDept,[]) then
  begin
    if (cellValue < mMfgRatios.FieldByName('LowerExtreme').AsInteger) then AStyle := dmMfgQuantities.styLowerExtreme
    else
    if (cellValue >= mMfgRatios.FieldByName('LowerExtreme').AsInteger) and
      (cellValue < mMfgRatios.FieldByName('Lower').AsInteger) then AStyle := dmMfgQuantities.styLower
    else
    if cellValue > mMfgRatios.FieldByName('UpperExtreme').AsInteger then AStyle := dmMfgQuantities.styUpperExtreme
    else
    if (cellValue <= mMfgRatios.FieldByName('UpperExtreme').AsInteger) and
        (cellValue > mMfgRatios.FieldByName('Upper').AsInteger) then AStyle := dmMfgQuantities.styUpper;
  end;
end;

procedure TfrmManufacturingForecast.tvBalanceDoorsRatioStylesGetGroupSummaryStyle(
  Sender: TcxGridTableView; ARow: TcxGridGroupRow; AColumn: TcxGridColumn;
  ASummaryItem: TcxDataSummaryItem; var AStyle: TcxStyle);
var
  scellValue, lookupDept: String;
  fCellValue: real;
  cellValue: integer;
begin
  inherited;
  if ARow = nil then exit;

  scellValue := VarToStr(Sender.DataController.Summary.GroupSummaryDisplayValues[ARow.Index, ARow.Level,32]);
  if Length(sCellValue) = 0 then exit;

  fcellValue := StrToFloat(sCellValue);
  cellValue := Round(fCellValue);
  LookupDept := 'Doors';

  if mMfgRatios.Locate('Department',LookupDept,[]) then
  begin
    if (cellValue < mMfgRatios.FieldByName('LowerExtreme').AsInteger) then AStyle := dmMfgQuantities.styLowerExtreme
    else
    if (cellValue >= mMfgRatios.FieldByName('LowerExtreme').AsInteger) and
      (cellValue < mMfgRatios.FieldByName('Lower').AsInteger) then AStyle := dmMfgQuantities.styLower
    else
    if cellValue > mMfgRatios.FieldByName('UpperExtreme').AsInteger then AStyle := dmMfgQuantities.styUpperExtreme
    else
    if (cellValue <= mMfgRatios.FieldByName('UpperExtreme').AsInteger) and
        (cellValue > mMfgRatios.FieldByName('Upper').AsInteger) then AStyle := dmMfgQuantities.styUpper;
  end;
end;

procedure TfrmManufacturingForecast.tvBalanceDoors_DueStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  UhOhColumn: TcxCustomGridTableItem;
  cellValue: String;
  iDays: integer;
begin
  inherited;
  UhOhColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('MfgStartvsDoorDel');
  if (UhOhColumn <> nil) then
  begin
    cellValue := (VarToStr(ARecord.Values[UhOhColumn.Index]));
    iDays := StrToIntDef(cellValue,0);
    if iDays > 0 then AStyle := dmMfgQuantities.cxStyle2
    else
    if iDays = -1 then AStyle := dmMfgQuantities.cxStyle3
    else
    if iDays = -2 then AStyle := dmMfgQuantities.cxStyle10
    else
    if iDays <= -3 then AStyle := dmMfgQuantities.cxStyle23;
  end;
end;

procedure TfrmManufacturingForecast.tvBalanceDrawers_DueStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sStart, sDrawers : String;
  dStart, dDrawers : TDateTime;
begin
  inherited;

  sDrawers  := VarToStr(ARecord.Values[tvBalanceDrawers_Due.Index]);
  sStart  := VarToStr(ARecord.Values[tvBalanceMfg_Start.Index]);

  if ((sDrawers <> '') AND (sStart <> '')) then
  begin
    dDrawers  := StrToDate(sDrawers);
    dStart  := StrToDate(sStart);
    if DaysBetween(dDrawers, dStart) < iDays2 then AStyle := dmMfgQuantities.cxStyle1;
  end;
end;

procedure TfrmManufacturingForecast.tvBalanceEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmManufacturingForecast.tvBalanceFaceFrameRatioStylesGetFooterStyleEx(
  Sender: TcxGridTableView; ARow: TcxCustomGridRow; AColumn: TcxGridColumn;
  AFooterGroupLevel: Integer; var AStyle: TcxStyle);
var
  scellValue, lookupDept: String;
  fCellValue: real;
  cellValue: integer;
begin
  inherited;
  if ARow = nil then exit;

  scellValue := VarToStr(Sender.DataController.Summary.GroupSummaryDisplayValues[ARow.Index, AFooterGroupLevel,29]);
  if Length(sCellValue) = 0 then exit;

  fcellValue := StrToFloat(sCellValue);
  cellValue := Round(fCellValue);
  LookupDept := 'FaceFrame';

  if mMfgRatios.Locate('Department',LookupDept,[]) then
  begin
    if (cellValue < mMfgRatios.FieldByName('LowerExtreme').AsInteger) then AStyle := dmMfgQuantities.styLowerExtreme
    else
    if (cellValue >= mMfgRatios.FieldByName('LowerExtreme').AsInteger) and
      (cellValue < mMfgRatios.FieldByName('Lower').AsInteger) then AStyle := dmMfgQuantities.styLower
    else
    if cellValue > mMfgRatios.FieldByName('UpperExtreme').AsInteger then AStyle := dmMfgQuantities.styUpperExtreme
    else
    if (cellValue <= mMfgRatios.FieldByName('UpperExtreme').AsInteger) and
        (cellValue > mMfgRatios.FieldByName('Upper').AsInteger) then AStyle := dmMfgQuantities.styUpper;
  end;
end;

procedure TfrmManufacturingForecast.tvBalanceFaceFrameRatioStylesGetGroupSummaryStyle(
  Sender: TcxGridTableView; ARow: TcxGridGroupRow; AColumn: TcxGridColumn;
  ASummaryItem: TcxDataSummaryItem; var AStyle: TcxStyle);
var
  scellValue, lookupDept: String;
  fCellValue: real;
  cellValue: integer;
begin
  inherited;
  if ARow = nil then exit;

  scellValue := VarToStr(Sender.DataController.Summary.GroupSummaryDisplayValues[ARow.Index, ARow.Level,29]);
  if Length(sCellValue) = 0 then exit;

  fcellValue := StrToFloat(sCellValue);
  cellValue := Round(fCellValue);
  LookupDept := 'FaceFrame';

  if mMfgRatios.Locate('Department',LookupDept,[]) then
  begin
    if (cellValue < mMfgRatios.FieldByName('LowerExtreme').AsInteger) then AStyle := dmMfgQuantities.styLowerExtreme
    else
    if (cellValue >= mMfgRatios.FieldByName('LowerExtreme').AsInteger) and
      (cellValue < mMfgRatios.FieldByName('Lower').AsInteger) then AStyle := dmMfgQuantities.styLower
    else
    if cellValue > mMfgRatios.FieldByName('UpperExtreme').AsInteger then AStyle := dmMfgQuantities.styUpperExtreme
    else
    if (cellValue <= mMfgRatios.FieldByName('UpperExtreme').AsInteger) and
        (cellValue > mMfgRatios.FieldByName('Upper').AsInteger) then AStyle := dmMfgQuantities.styUpper;
  end;
end;

procedure TfrmManufacturingForecast.tvBalanceFinalRatioStylesGetFooterStyleEx(
  Sender: TcxGridTableView; ARow: TcxCustomGridRow; AColumn: TcxGridColumn;
  AFooterGroupLevel: Integer; var AStyle: TcxStyle);
var
  scellValue, lookupDept: String;
  fCellValue: real;
  cellValue: integer;
begin
  inherited;
  if ARow = nil then exit;

  scellValue := VarToStr(Sender.DataController.Summary.GroupSummaryDisplayValues[ARow.Index, AFooterGroupLevel,35]);
  if Length(sCellValue) = 0 then exit;

  fcellValue := StrToFloat(sCellValue);
  cellValue := Round(fCellValue);
  LookupDept := 'Final';

  if mMfgRatios.Locate('Department',LookupDept,[]) then
  begin
    if (cellValue < mMfgRatios.FieldByName('LowerExtreme').AsInteger) then AStyle := dmMfgQuantities.styLowerExtreme
    else
    if (cellValue >= mMfgRatios.FieldByName('LowerExtreme').AsInteger) and
      (cellValue < mMfgRatios.FieldByName('Lower').AsInteger) then AStyle := dmMfgQuantities.styLower
    else
    if cellValue > mMfgRatios.FieldByName('UpperExtreme').AsInteger then AStyle := dmMfgQuantities.styUpperExtreme
    else
    if (cellValue <= mMfgRatios.FieldByName('UpperExtreme').AsInteger) and
        (cellValue > mMfgRatios.FieldByName('Upper').AsInteger) then AStyle := dmMfgQuantities.styUpper;
  end;
end;

procedure TfrmManufacturingForecast.tvBalanceFinalRatioStylesGetGroupSummaryStyle(
  Sender: TcxGridTableView; ARow: TcxGridGroupRow; AColumn: TcxGridColumn;
  ASummaryItem: TcxDataSummaryItem; var AStyle: TcxStyle);
var
  scellValue, lookupDept: String;
  fCellValue: real;
  cellValue: integer;
begin
  inherited;
  if ARow = nil then exit;

  scellValue := VarToStr(Sender.DataController.Summary.GroupSummaryDisplayValues[ARow.Index, ARow.Level,35]);
  if Length(sCellValue) = 0 then exit;

  fcellValue := StrToFloat(sCellValue);
  cellValue := Round(fCellValue);
  LookupDept := 'Final';

  if mMfgRatios.Locate('Department',LookupDept,[]) then
  begin
    if (cellValue < mMfgRatios.FieldByName('LowerExtreme').AsInteger) then AStyle := dmMfgQuantities.styLowerExtreme
    else
    if (cellValue >= mMfgRatios.FieldByName('LowerExtreme').AsInteger) and
      (cellValue < mMfgRatios.FieldByName('Lower').AsInteger) then AStyle := dmMfgQuantities.styLower
    else
    if cellValue > mMfgRatios.FieldByName('UpperExtreme').AsInteger then AStyle := dmMfgQuantities.styUpperExtreme
    else
    if (cellValue <= mMfgRatios.FieldByName('UpperExtreme').AsInteger) and
        (cellValue > mMfgRatios.FieldByName('Upper').AsInteger) then AStyle := dmMfgQuantities.styUpper;
  end;
end;

procedure TfrmManufacturingForecast.tvBalanceFinishingRatioStylesGetFooterStyleEx(
  Sender: TcxGridTableView; ARow: TcxCustomGridRow; AColumn: TcxGridColumn;
  AFooterGroupLevel: Integer; var AStyle: TcxStyle);
var
  scellValue, lookupDept: String;
  fCellValue: real;
  cellValue: integer;
begin
  inherited;
  if ARow = nil then exit;

  scellValue := VarToStr(Sender.DataController.Summary.GroupSummaryDisplayValues[ARow.Index, AFooterGroupLevel,34]);
  if Length(sCellValue) = 0 then exit;

  fcellValue := StrToFloat(sCellValue);
  cellValue := Round(fCellValue);
  LookupDept := 'Finishing';

  if mMfgRatios.Locate('Department',LookupDept,[]) then
  begin
    if (cellValue < mMfgRatios.FieldByName('LowerExtreme').AsInteger) then AStyle := dmMfgQuantities.styLowerExtreme
    else
    if (cellValue >= mMfgRatios.FieldByName('LowerExtreme').AsInteger) and
      (cellValue < mMfgRatios.FieldByName('Lower').AsInteger) then AStyle := dmMfgQuantities.styLower
    else
    if cellValue > mMfgRatios.FieldByName('UpperExtreme').AsInteger then AStyle := dmMfgQuantities.styUpperExtreme
    else
    if (cellValue <= mMfgRatios.FieldByName('UpperExtreme').AsInteger) and
        (cellValue > mMfgRatios.FieldByName('Upper').AsInteger) then AStyle := dmMfgQuantities.styUpper;
  end;
end;

procedure TfrmManufacturingForecast.tvBalanceFinishingRatioStylesGetGroupSummaryStyle(
  Sender: TcxGridTableView; ARow: TcxGridGroupRow; AColumn: TcxGridColumn;
  ASummaryItem: TcxDataSummaryItem; var AStyle: TcxStyle);
var
  scellValue, lookupDept: String;
  fCellValue: real;
  cellValue: integer;
begin
  inherited;
  if ARow = nil then exit;

  scellValue := VarToStr(Sender.DataController.Summary.GroupSummaryDisplayValues[ARow.Index, ARow.Level,34]);
  if Length(sCellValue) = 0 then exit;

  fcellValue := StrToFloat(sCellValue);
  cellValue := Round(fCellValue);
  LookupDept := 'Finishing';

  if mMfgRatios.Locate('Department',LookupDept,[]) then
  begin
    if (cellValue < mMfgRatios.FieldByName('LowerExtreme').AsInteger) then AStyle := dmMfgQuantities.styLowerExtreme
    else
    if (cellValue >= mMfgRatios.FieldByName('LowerExtreme').AsInteger) and
      (cellValue < mMfgRatios.FieldByName('Lower').AsInteger) then AStyle := dmMfgQuantities.styLower
    else
    if cellValue > mMfgRatios.FieldByName('UpperExtreme').AsInteger then AStyle := dmMfgQuantities.styUpperExtreme
    else
    if (cellValue <= mMfgRatios.FieldByName('UpperExtreme').AsInteger) and
        (cellValue > mMfgRatios.FieldByName('Upper').AsInteger) then AStyle := dmMfgQuantities.styUpper;
  end;
end;

procedure TfrmManufacturingForecast.tvBalanceGreen_Folder_CompletedStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Column: TcxCustomGridTableItem;
  Late: String;
begin
  inherited;
  Column := (Sender as TcxGridDBTableView).GetColumnByFieldName('LateChangeStatus');
  Late := VarToStr(ARecord.Values[Column.Index]);

  if Length(Late) = 0 then exit;
  if not(ContainsText(Late,'Complete')) then aStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmManufacturingForecast.tvBalanceMfgProcessedStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'True') then aStyle := dmMfgQuantities.cxStyle2
  else aStyle := dmMfgQuantities.cxStyle1
end;

procedure TfrmManufacturingForecast.tvBalanceMfg_StartStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sComm, sStart: String;
  dComm, dStart, dResult : TDateTime;
begin
  inherited;

  sComm := VarToStr(ARecord.Values[tvBalanceCommitted_Delivery_Date.Index]);
  sStart:= VarToStr(ARecord.Values[tvBalanceMfg_Start.Index]);
  if ((sComm <> '') AND (sStart <> '')) then
  begin
    dComm := StrToDate(sComm);
    dStart:= StrToDate(sStart);
    dResult := dComm - dStart;
    if dResult < 7 then AStyle := dmMfgQuantities.cxStyle12;
  end;
end;

procedure TfrmManufacturingForecast.tvBalanceMillingRatioStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  scellValue, lookupDept, sHours: String;
  fCellValue, fHours: real;
  cellValue, hours: integer;
  HoursColumn: TcxCustomGridTableItem;
begin
  inherited;
  scellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if Length(sCellValue) = 0 then exit;
  fcellValue := StrToFloat(sCellValue);
  cellValue := Round(fCellValue);

  if ContainsText(AItem.Caption,'Mill') then
  begin
    LookupDept := 'Milling';
    HoursColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('Field_Mil_BaselineTotal');
  end;
  if ContainsText(AItem.Caption,'Face') then
  begin
    LookupDept := 'FaceFrame';
    HoursColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('Field_FF_BaselineTotal');
  end;
  if ContainsText(AItem.Caption,'Nail') then
  begin
    LookupDept := 'Nailing';
    HoursColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('Field_Nail_BaselineTotal');
  end;
  if ContainsText(AItem.Caption,'Sand') then
  begin
    LookupDept := 'Sanding';
    HoursColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('Field_Sanding_BaselineTotal');
  end;
  if ContainsText(AItem.Caption,'Doors') then
  begin
    LookupDept := 'Doors';
    HoursColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('Field_CDR_BaselineTotal');
  end;
  if ContainsText(AItem.Caption,'Custom') then
  begin
    LookupDept := 'Custom';
    HoursColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('Field_Custom_BaselineTotal');
  end;
  if ContainsText(AItem.Caption,'Finish') then
  begin
    LookupDept := 'Finishing';
    HoursColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('Field_Finish_BaselineTotal');
  end;
  if ContainsText(AItem.Caption,'Final') then
  begin
    LookupDept := 'Final';
    HoursColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('Field_Final_BaselineTotal');
  end;
  if ContainsText(AItem.Caption,'Storage') then
  begin
    LookupDept := 'Storage';
    HoursColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('Field_Storage_BaselineTotal');
  end;

  sHours := VarToStr(ARecord.Values[HoursColumn.Index]);
  if Length(sHours) = 0 then sHours := '0';
    fHours := StrToFloat(sHours);
  Hours := Round(fHours);

  if mMfgRatios.Locate('Department',LookupDept,[]) then
  begin
    if hours < mMfgRatios.FieldByName('IgnoreHoursBelow').AsInteger then exit;

    if (cellValue < mMfgRatios.FieldByName('LowerExtreme').AsInteger) then AStyle := dmMfgQuantities.styLowerExtreme
    else
    if (cellValue >= mMfgRatios.FieldByName('LowerExtreme').AsInteger) and
      (cellValue < mMfgRatios.FieldByName('Lower').AsInteger) then AStyle := dmMfgQuantities.styLower
    else
    if cellValue > mMfgRatios.FieldByName('UpperExtreme').AsInteger then AStyle := dmMfgQuantities.styUpperExtreme
    else
    if (cellValue <= mMfgRatios.FieldByName('UpperExtreme').AsInteger) and
        (cellValue > mMfgRatios.FieldByName('Upper').AsInteger) then AStyle := dmMfgQuantities.styUpper;
  end;

end;

procedure TfrmManufacturingForecast.tvBalanceMillingRatioStylesGetFooterStyleEx(
  Sender: TcxGridTableView; ARow: TcxCustomGridRow; AColumn: TcxGridColumn;
  AFooterGroupLevel: Integer; var AStyle: TcxStyle);
var
  scellValue, lookupDept: String;
  fCellValue: real;
  cellValue: integer;
begin
  inherited;
  if ARow = nil then exit;

  scellValue := VarToStr(Sender.DataController.Summary.GroupSummaryDisplayValues[ARow.Index, AFooterGroupLevel,28]);
//  sHours := VarToStr(Sender.DataController.Summary.GroupSummaryDisplayValues[ARow.Index, AFooterGroupLevel,2]);

  fcellValue := StrToFloat(sCellValue);
  cellValue := Round(fCellValue);
  LookupDept := 'Milling';

  if mMfgRatios.Locate('Department',LookupDept,[]) then
  begin
    if (cellValue < mMfgRatios.FieldByName('LowerExtreme').AsInteger) then AStyle := dmMfgQuantities.styLowerExtreme
    else
    if (cellValue >= mMfgRatios.FieldByName('LowerExtreme').AsInteger) and
      (cellValue < mMfgRatios.FieldByName('Lower').AsInteger) then AStyle := dmMfgQuantities.styLower
    else
    if cellValue > mMfgRatios.FieldByName('UpperExtreme').AsInteger then AStyle := dmMfgQuantities.styUpperExtreme
    else
    if (cellValue <= mMfgRatios.FieldByName('UpperExtreme').AsInteger) and
        (cellValue > mMfgRatios.FieldByName('Upper').AsInteger) then AStyle := dmMfgQuantities.styUpper;
  end;
end;

procedure TfrmManufacturingForecast.tvBalanceMillingRatioStylesGetGroupSummaryStyle(
  Sender: TcxGridTableView; ARow: TcxGridGroupRow; AColumn: TcxGridColumn;
  ASummaryItem: TcxDataSummaryItem; var AStyle: TcxStyle);
var
  scellValue, lookupDept: String;
  fCellValue: real;
  cellValue: integer;
begin
  inherited;
//  if ARow = nil then exit;

  scellValue := VarToStr(Sender.DataController.Summary.GroupSummaryDisplayValues[ARow.Index, ARow.Level,28]);
  if Length(sCellValue) = 0 then exit;

  fcellValue := StrToFloat(sCellValue);
  cellValue := Round(fCellValue);
  LookupDept := 'Milling';

  if mMfgRatios.Locate('Department',LookupDept,[]) then
  begin
    if (cellValue < mMfgRatios.FieldByName('LowerExtreme').AsInteger) then AStyle := dmMfgQuantities.styLowerExtreme
    else
    if (cellValue >= mMfgRatios.FieldByName('LowerExtreme').AsInteger) and
      (cellValue < mMfgRatios.FieldByName('Lower').AsInteger) then AStyle := dmMfgQuantities.styLower
    else
    if cellValue > mMfgRatios.FieldByName('UpperExtreme').AsInteger then AStyle := dmMfgQuantities.styUpperExtreme
    else
    if (cellValue <= mMfgRatios.FieldByName('UpperExtreme').AsInteger) and
        (cellValue > mMfgRatios.FieldByName('Upper').AsInteger) then AStyle := dmMfgQuantities.styUpper;
  end;
end;

procedure TfrmManufacturingForecast.tvBalanceMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  s: Integer;
begin
  inherited;

  if (Button = mbRight) then
  begin   //And (ssCtrl in Shift)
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
        popPeriods.Popup(APoint.X,Apoint.Y)
      end;
    end
  end;

end;

procedure TfrmManufacturingForecast.tvBalanceMTOStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  MTOColumn: TcxCustomGridTableItem;
begin
  inherited;
  MTOColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('MTO');

  if (MTOColumn <> nil) then
  begin
    if (UpperCase(VarToStr(ARecord.Values[MTOColumn.Index])) = 'COMPLETE')    then aStyle := dmMfgQuantities.cxStyle2;
    if (UpperCase(VarToStr(ARecord.Values[MTOColumn.Index])) = 'PARTIAL')     then aStyle := dmMfgQuantities.cxStyle3;
    if (UpperCase(VarToStr(ARecord.Values[MTOColumn.Index])) = 'NO RECEIPTS') then aStyle := dmMfgQuantities.cxStyle1;
  end;
end;

procedure TfrmManufacturingForecast.tvBalanceNailingRatioStylesGetFooterStyleEx(
  Sender: TcxGridTableView; ARow: TcxCustomGridRow; AColumn: TcxGridColumn;
  AFooterGroupLevel: Integer; var AStyle: TcxStyle);
var
  scellValue, lookupDept: String;
  fCellValue: real;
  cellValue: integer;
begin
  inherited;
  if ARow = nil then exit;

  scellValue := VarToStr(Sender.DataController.Summary.GroupSummaryDisplayValues[ARow.Index, AFooterGroupLevel,30]);
  if Length(sCellValue) = 0 then exit;

  fcellValue := StrToFloat(sCellValue);
  cellValue := Round(fCellValue);
  LookupDept := 'Nailing';

  if mMfgRatios.Locate('Department',LookupDept,[]) then
  begin
    if (cellValue < mMfgRatios.FieldByName('LowerExtreme').AsInteger) then AStyle := dmMfgQuantities.styLowerExtreme
    else
    if (cellValue >= mMfgRatios.FieldByName('LowerExtreme').AsInteger) and
      (cellValue < mMfgRatios.FieldByName('Lower').AsInteger) then AStyle := dmMfgQuantities.styLower
    else
    if cellValue > mMfgRatios.FieldByName('UpperExtreme').AsInteger then AStyle := dmMfgQuantities.styUpperExtreme
    else
    if (cellValue <= mMfgRatios.FieldByName('UpperExtreme').AsInteger) and
        (cellValue > mMfgRatios.FieldByName('Upper').AsInteger) then AStyle := dmMfgQuantities.styUpper;
  end;
end;

procedure TfrmManufacturingForecast.tvBalanceNailingRatioStylesGetGroupSummaryStyle(
  Sender: TcxGridTableView; ARow: TcxGridGroupRow; AColumn: TcxGridColumn;
  ASummaryItem: TcxDataSummaryItem; var AStyle: TcxStyle);
var
  scellValue, lookupDept: String;
  fCellValue: real;
  cellValue: integer;
begin
  inherited;
  if ARow = nil then exit;

  scellValue := VarToStr(Sender.DataController.Summary.GroupSummaryDisplayValues[ARow.Index, ARow.Level,30]);
  if Length(sCellValue) = 0 then exit;

  fcellValue := StrToFloat(sCellValue);
  cellValue := Round(fCellValue);
  LookupDept := 'Nailing';

  if mMfgRatios.Locate('Department',LookupDept,[]) then
  begin
    if (cellValue < mMfgRatios.FieldByName('LowerExtreme').AsInteger) then AStyle := dmMfgQuantities.styLowerExtreme
    else
    if (cellValue >= mMfgRatios.FieldByName('LowerExtreme').AsInteger) and
      (cellValue < mMfgRatios.FieldByName('Lower').AsInteger) then AStyle := dmMfgQuantities.styLower
    else
    if cellValue > mMfgRatios.FieldByName('UpperExtreme').AsInteger then AStyle := dmMfgQuantities.styUpperExtreme
    else
    if (cellValue <= mMfgRatios.FieldByName('UpperExtreme').AsInteger) and
        (cellValue > mMfgRatios.FieldByName('Upper').AsInteger) then AStyle := dmMfgQuantities.styUpper;
  end;
end;

procedure TfrmManufacturingForecast.tvBalanceOrdersEditGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  if  AText = '' then AText := VarToStr(ARecord.Values[tvBalanceOrders.Index]);
end;

procedure TfrmManufacturingForecast.tvBalanceOrdersEditPropertiesValidate(
  Sender: TObject; var DisplayValue: TcxEditValue; var ErrorText: TCaption;
  var Error: Boolean);
var
  sSql, sJobIDOrders : string;
begin
  inherited;
  sJobIDOrders := tvBalance.DataController.GetValue(tvBalance.Controller.SelectedRecords[0].RecordIndex, tvBalanceJobID.Index);

  sSql := sSql + 'UPDATE PCJoBData SET Orders = '+DisplayValue+' WHERE ID = '''+sJobIDOrders+''' ';
  updOrders.CommandText := sSql;
  updOrders.Execute;

  tvBalance.DataController.DataSet.Close;
  tvBalance.DataController.DataSet.Open;
  PCTExpandAll1.Click;
  tvBalance.DataController.Search.Locate(tvBalanceJobID.Index, sJobIDOrders);
end;

procedure TfrmManufacturingForecast.tvBalanceOrdersEditStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  if (ARecord.Values[tvBalanceWeekDays.Index]) = 'Monday' then  AStyle := dmMfgQuantities.styMonday;
  if (ARecord.Values[tvBalanceWeekDays.Index]) = 'Tuesday' then  AStyle := dmMfgQuantities.styTuesday;
  if (ARecord.Values[tvBalanceWeekDays.Index]) = 'Wednesday' then  AStyle := dmMfgQuantities.styWednesday;
  if (ARecord.Values[tvBalanceWeekDays.Index]) = 'Thursday' then  AStyle := dmMfgQuantities.styThursday;
  if (ARecord.Values[tvBalanceWeekDays.Index]) = 'Friday' then  AStyle := dmMfgQuantities.styFriday;
  if (ARecord.Values[tvBalanceWeekDays.Index]) = 'Saturday' then  AStyle := dmMfgQuantities.stySaturday;
end;

procedure TfrmManufacturingForecast.tvBalanceSandingRatioStylesGetFooterStyleEx(
  Sender: TcxGridTableView; ARow: TcxCustomGridRow; AColumn: TcxGridColumn;
  AFooterGroupLevel: Integer; var AStyle: TcxStyle);
var
  scellValue, lookupDept: String;
  fCellValue: real;
  cellValue: integer;
begin
  inherited;
  if ARow = nil then exit;

  scellValue := VarToStr(Sender.DataController.Summary.GroupSummaryDisplayValues[ARow.Index, AFooterGroupLevel,31]);
  if Length(sCellValue) = 0 then exit;

  fcellValue := StrToFloat(sCellValue);
  cellValue := Round(fCellValue);
  LookupDept := 'Sanding';

  if mMfgRatios.Locate('Department',LookupDept,[]) then
  begin
    if (cellValue < mMfgRatios.FieldByName('LowerExtreme').AsInteger) then AStyle := dmMfgQuantities.styLowerExtreme
    else
    if (cellValue >= mMfgRatios.FieldByName('LowerExtreme').AsInteger) and
      (cellValue < mMfgRatios.FieldByName('Lower').AsInteger) then AStyle := dmMfgQuantities.styLower
    else
    if cellValue > mMfgRatios.FieldByName('UpperExtreme').AsInteger then AStyle := dmMfgQuantities.styUpperExtreme
    else
    if (cellValue <= mMfgRatios.FieldByName('UpperExtreme').AsInteger) and
        (cellValue > mMfgRatios.FieldByName('Upper').AsInteger) then AStyle := dmMfgQuantities.styUpper;
  end;
end;

procedure TfrmManufacturingForecast.tvBalanceSandingRatioStylesGetGroupSummaryStyle(
  Sender: TcxGridTableView; ARow: TcxGridGroupRow; AColumn: TcxGridColumn;
  ASummaryItem: TcxDataSummaryItem; var AStyle: TcxStyle);
var
  scellValue, lookupDept: String;
  fCellValue: real;
  cellValue: integer;
begin
  inherited;
  if ARow = nil then exit;

  scellValue := VarToStr(Sender.DataController.Summary.GroupSummaryDisplayValues[ARow.Index, ARow.Level,31]);
  if Length(sCellValue) = 0 then exit;

  fcellValue := StrToFloat(sCellValue);
  cellValue := Round(fCellValue);
  LookupDept := 'Sanding';

  if mMfgRatios.Locate('Department',LookupDept,[]) then
  begin
    if (cellValue < mMfgRatios.FieldByName('LowerExtreme').AsInteger) then AStyle := dmMfgQuantities.styLowerExtreme
    else
    if (cellValue >= mMfgRatios.FieldByName('LowerExtreme').AsInteger) and
      (cellValue < mMfgRatios.FieldByName('Lower').AsInteger) then AStyle := dmMfgQuantities.styLower
    else
    if cellValue > mMfgRatios.FieldByName('UpperExtreme').AsInteger then AStyle := dmMfgQuantities.styUpperExtreme
    else
    if (cellValue <= mMfgRatios.FieldByName('UpperExtreme').AsInteger) and
        (cellValue > mMfgRatios.FieldByName('Upper').AsInteger) then AStyle := dmMfgQuantities.styUpper;
  end;
end;

procedure TfrmManufacturingForecast.tvBalanceSite_Ready_DateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sReadyDT, sComDD : String;
  dReadyDT, dComDD : TDateTime;
begin
  inherited;
  sReadyDT := VarToStr(ARecord.Values[tvBalanceSite_Ready_Date.Index]);
  sComDD   := VarToStr(ARecord.Values[tvBalanceCommitted_Delivery_Date.Index]);

  if ((sReadyDT <> '') AND (sComDD <> '')) then
  begin
    dReadyDT := StrToDate(sReadyDT);
    dComDD   := StrToDate(sComDD);
    if dReadyDT > dComDD then AStyle := dmMfgQuantities.cxStyle1;
  end;
end;

procedure TfrmManufacturingForecast.tvBalanceStorageRatioStylesGetFooterStyleEx(
  Sender: TcxGridTableView; ARow: TcxCustomGridRow; AColumn: TcxGridColumn;
  AFooterGroupLevel: Integer; var AStyle: TcxStyle);
var
  scellValue, lookupDept: String;
  fCellValue: real;
  cellValue: integer;
begin
  inherited;
  if ARow = nil then exit;

  scellValue := VarToStr(Sender.DataController.Summary.GroupSummaryDisplayValues[ARow.Index, AFooterGroupLevel,36]);
  if Length(sCellValue) = 0 then exit;

  fcellValue := StrToFloat(sCellValue);
  cellValue := Round(fCellValue);
  LookupDept := 'Storage';

  if mMfgRatios.Locate('Department',LookupDept,[]) then
  begin
    if (cellValue < mMfgRatios.FieldByName('LowerExtreme').AsInteger) then AStyle := dmMfgQuantities.styLowerExtreme
    else
    if (cellValue >= mMfgRatios.FieldByName('LowerExtreme').AsInteger) and
      (cellValue < mMfgRatios.FieldByName('Lower').AsInteger) then AStyle := dmMfgQuantities.styLower
    else
    if cellValue > mMfgRatios.FieldByName('UpperExtreme').AsInteger then AStyle := dmMfgQuantities.styUpperExtreme
    else
    if (cellValue <= mMfgRatios.FieldByName('UpperExtreme').AsInteger) and
        (cellValue > mMfgRatios.FieldByName('Upper').AsInteger) then AStyle := dmMfgQuantities.styUpper;
  end;
end;

procedure TfrmManufacturingForecast.tvBalanceStorageRatioStylesGetGroupSummaryStyle(
  Sender: TcxGridTableView; ARow: TcxGridGroupRow; AColumn: TcxGridColumn;
  ASummaryItem: TcxDataSummaryItem; var AStyle: TcxStyle);
var
  scellValue, lookupDept: String;
  fCellValue: real;
  cellValue: integer;
begin
  inherited;
  if ARow = nil then exit;

  scellValue := VarToStr(Sender.DataController.Summary.GroupSummaryDisplayValues[ARow.Index, ARow.Level,36]);
  if Length(sCellValue) = 0 then exit;

  fcellValue := StrToFloat(sCellValue);
  cellValue := Round(fCellValue);
  LookupDept := 'Storage';

  if mMfgRatios.Locate('Department',LookupDept,[]) then
  begin
    if (cellValue < mMfgRatios.FieldByName('LowerExtreme').AsInteger) then AStyle := dmMfgQuantities.styLowerExtreme
    else
    if (cellValue >= mMfgRatios.FieldByName('LowerExtreme').AsInteger) and
      (cellValue < mMfgRatios.FieldByName('Lower').AsInteger) then AStyle := dmMfgQuantities.styLower
    else
    if cellValue > mMfgRatios.FieldByName('UpperExtreme').AsInteger then AStyle := dmMfgQuantities.styUpperExtreme
    else
    if (cellValue <= mMfgRatios.FieldByName('UpperExtreme').AsInteger) and
        (cellValue > mMfgRatios.FieldByName('Upper').AsInteger) then AStyle := dmMfgQuantities.styUpper;
  end;
end;

procedure TfrmManufacturingForecast.tvBalanceWood_Type_FinalStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  if (ARecord.Values[tvBalanceLongLeadMaterial.Index] = True) then AStyle := dmMfgQuantities.cxStyle13;
end;

end.
