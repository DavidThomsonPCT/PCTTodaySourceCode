unit ufrmBuilderMarginAmountsReport;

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
  dxBarBuiltInMenu, cxGridCustomPopupMenu, cxGridPopupMenu, System.ImageList,
  Vcl.ImgList, cxImageList, cxDateUtils, System.DateUtils, cxVariants,
  System.Types, dxUIAClasses, cxMemo, cxPC, cxContainer, cxLabel,
  System.UiTypes, cxMaskEdit, cxDropDownEdit;

type
  TfrmBuilderMarginAmountsReport = class(TPCTSecureForm)
    tvReport: TcxGridDBTableView;
    lvReport: TcxGridLevel;
    grdReport: TcxGrid;
    dsReport: TDataSource;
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
    qryReport: TFDQuery;
    pmPeriod: TPopupMenu;
    GroupByDayMeet: TMenuItem;
    GroupByWeekMeet: TMenuItem;
    GroupByMonthMeet: TMenuItem;
    GroupByQuarterMeet: TMenuItem;
    GroupYearMeet: TMenuItem;
    MenuItem1: TMenuItem;
    Clear1: TMenuItem;
    imgSortGlyphs: TcxImageList;
    cxGridPopupMenu1: TcxGridPopupMenu;
    cxTabControl1: TcxTabControl;
    lblDateRange: TcxLabel;
    ToolButton4: TToolButton;
    btnDateRange: TToolButton;
    tvReportJobID: TcxGridDBColumn;
    tvReportJobNum: TcxGridDBColumn;
    tvReportPart: TcxGridDBColumn;
    tvReportSalesClass: TcxGridDBColumn;
    tvReportMarkets: TcxGridDBColumn;
    tvReportConstructionType: TcxGridDBColumn;
    tvReportContractor: TcxGridDBColumn;
    tvReportJob_Name: TcxGridDBColumn;
    tvReportJob_Location: TcxGridDBColumn;
    tvReportGrossFinalLF: TcxGridDBColumn;
    tvReportGrossFinalizedSalesAmount: TcxGridDBColumn;
    tvReportTotalCost: TcxGridDBColumn;
    tvReportGrossProfit: TcxGridDBColumn;
    tvReportJobMargin: TcxGridDBColumn;
    tvReportCabinetMarkup: TcxGridDBColumn;
    tvReportGrossFinalPricePerLF: TcxGridDBColumn;
    tvReportPCTDesigner: TcxGridDBColumn;
    tvReportBuyer: TcxGridDBColumn;
    tvReportOwner: TcxGridDBColumn;
    tvReportSalesRep: TcxGridDBColumn;
    tvReportDepartment: TcxGridDBColumn;
    tvReportNumberOfUnits: TcxGridDBColumn;
    tvReportSalesDate: TcxGridDBColumn;
    tvReportSalesAmount: TcxGridDBColumn;
    tvReportSalesLF: TcxGridDBColumn;
    tvReportSalesPricePerLF: TcxGridDBColumn;
    tvReportGreenFolderCompleteDate: TcxGridDBColumn;
    tvReportInstallCost: TcxGridDBColumn;
    tvReportTouchUpCost: TcxGridDBColumn;
    tvReportFinalizedDate: TcxGridDBColumn;
    tvReportCustomerExpectedDeliveryDate: TcxGridDBColumn;
    tvReportFinalizedAmount: TcxGridDBColumn;
    tvReportFinalizedSalesComments: TcxGridDBColumn;
    tvReportFinalizedLF: TcxGridDBColumn;
    tvReportFinalPerLF: TcxGridDBColumn;
    tvReportResultingCabinetPrice: TcxGridDBColumn;
    tvReportReferralCost: TcxGridDBColumn;
    tvReportOutsideServicesTotalCost: TcxGridDBColumn;
    tvReportJobMarkup: TcxGridDBColumn;
    tvReportMarkupAmount: TcxGridDBColumn;
    tvReportRegion: TcxGridDBColumn;
    tvReportSub_Region: TcxGridDBColumn;
    tvReportCounty: TcxGridDBColumn;
    tvReportMfgStartDate: TcxGridDBColumn;
    tvReportShippedDate: TcxGridDBColumn;
    tvReportCommittedDeliveryDate: TcxGridDBColumn;
    tvReportWood_Type_Final: TcxGridDBColumn;
    tvReportProjectName: TcxGridDBColumn;
    tvReportManagedSelfManaged: TcxGridDBColumn;
    tvReportSpecHome: TcxGridDBColumn;
    tvReportComputerLFCost: TcxGridDBColumn;
    tvReportOptionsLFCost: TcxGridDBColumn;
    tvReportFinishLFCost: TcxGridDBColumn;
    tvReportDeliveryLFCost: TcxGridDBColumn;
    tvReportInstallLFCost: TcxGridDBColumn;
    tvReportTouchUpLFCost: TcxGridDBColumn;
    tvReportOutsideServicesLFCost: TcxGridDBColumn;
    tvReportGrossProfitLFCost: TcxGridDBColumn;
    tvReportMfgShopHours: TcxGridDBColumn;
    tvReportGrossProfitMfgShopHours: TcxGridDBColumn;
    tvReportFinalizedLiftPerLF: TcxGridDBColumn;
    tvReportLFCost: TcxGridDBColumn;
    tvReportLFGrossProfit: TcxGridDBColumn;
    tvReportCabinetCost: TcxGridDBColumn;
    tvReportComputerCost: TcxGridDBColumn;
    tvReportOptionsCost: TcxGridDBColumn;
    tvReportFinishCost: TcxGridDBColumn;
    tvReportOutsideServicesCost: TcxGridDBColumn;
    tvReportDeliveryCost: TcxGridDBColumn;
    tvReportLotNum: TcxGridDBColumn;
    tvReportPlan: TcxGridDBColumn;
    tvReportFinalizedLiftAmount: TcxGridDBColumn;
    tvReportDiffFinalizedLFSalesLF: TcxGridDBColumn;
    tvReportPCOBaseHouseAmount: TcxGridDBColumn;
    tvReportPCOBaseHouseLF: TcxGridDBColumn;
    tvReportBaseHouseAmount: TcxGridDBColumn;
    tvReportBaseHouseLF: TcxGridDBColumn;
    tvReportPCOBaseHouseAmountAvg: TcxGridDBColumn;
    tvReportFinalizedLiftAmountAvg: TcxGridDBColumn;
    tvReportGrossFinalizedSalesAmountAvg: TcxGridDBColumn;
    tvReportStructuralOptions: TcxGridDBColumn;
    tvReportDesignerPackages: TcxGridDBColumn;
    tvReportAdditionalCabinets: TcxGridDBColumn;
    tvReportBuiltins: TcxGridDBColumn;
    tvReportAdditionalCabinetFeatures: TcxGridDBColumn;
    tvReportAppliances: TcxGridDBColumn;
    tvReportPlumbing: TcxGridDBColumn;
    tvReportCountertops: TcxGridDBColumn;
    tvReportCabinetFinishDoorOptions: TcxGridDBColumn;
    tvReportHardwareOptions: TcxGridDBColumn;
    tvReportGeneralConstruction: TcxGridDBColumn;
    tvReportSpecialPricing: TcxGridDBColumn;
    tvReportBaseHouseAmountPerLF: TcxGridDBColumn;
    tvReportBaseHouseAmountAvg: TcxGridDBColumn;
    Label1: TLabel;
    cbGridView: TcxComboBox;
    tvReportBaseHouseLFAvg: TcxGridDBColumn;
    tvReportDiffFinalizedLFSalesLFAvg: TcxGridDBColumn;
    tvReportGrossFinalLFAvg: TcxGridDBColumn;
    tvReportTotalCostAvg: TcxGridDBColumn;
    tvReportPCONumber: TcxGridDBColumn;
    tvReportProjectType: TcxGridDBColumn;
    tvReportSelectionsStage: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvReportEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvReportCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnExcelClick(Sender: TObject);
    procedure GroupByDayMeetClick(Sender: TObject);
    procedure GroupByWeekMeetClick(Sender: TObject);
    procedure GroupByMonthMeetClick(Sender: TObject);
    procedure GroupByQuarterMeetClick(Sender: TObject);
    procedure GroupYearMeetClick(Sender: TObject);
    procedure Clear1Click(Sender: TObject);
    procedure tvReportDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvReportCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure tvReportMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure cxTabControl1Change(Sender: TObject);
    procedure btnDateRangeClick(Sender: TObject);
    procedure tvReportDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure cbGridViewPropertiesChange(Sender: TObject);
    procedure btnRefreshGridClick(Sender: TObject);
    procedure tvReportDblClick(Sender: TObject);
  private
    YearBeginning,
    YearEnding: TDateTime;
    HitColumn: Integer;
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure ShowColumns;
    { Private declarations }
  public
    { Public declarations }
  end;

  const
    cGroupByWeek    = 1;
    cGroupByMonth   = 2;
    cGroupByQuarter = 3;
    cGroupByYear    = 4;

var
  frmBuilderMarginAmountsReport: TfrmBuilderMarginAmountsReport;

implementation

uses uGasBinder, uGridOperations, udmBuilderMarginAmountsReport, ufrmDateRange,
  ufrmSchedulingDEF, ufrmProjectDetails;

{$R *.dfm}

procedure TfrmBuilderMarginAmountsReport.btnDateRangeClick(Sender: TObject);
var
  frmDateRange: TfrmDateRange;
begin
  inherited;
  frmDateRange:= TfrmDateRange.Create(Self);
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
    end;
  finally
    frmDateRange.Release;
    cxTabControl1Change(Self);
  end;
end;

procedure TfrmBuilderMarginAmountsReport.btnExcelClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdReport, False, True, True, 'xls');
  end;
end;

procedure TfrmBuilderMarginAmountsReport.btnRefreshGridClick(Sender: TObject);
begin
  inherited;
  cbGridView.ItemIndex := 0;
end;

procedure TfrmBuilderMarginAmountsReport.cbGridViewPropertiesChange(
  Sender: TObject);
begin
  inherited;
  ShowColumns;
end;

procedure TfrmBuilderMarginAmountsReport.Clear1Click(Sender: TObject);
var
  CurrentView: TcxGridDBTableView;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdReport.ActiveLevel.GridView);
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
end;

procedure TfrmBuilderMarginAmountsReport.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  Self.ShowStatusMsg('Loading View...');

  btnDateRange.Enabled := (cxTabControl1.TabIndex > 1);

  if (cxTabControl1.TabIndex < 2) then
    tvReportFinalizedDate.DateTimeGrouping := dtgbyDate
  else
    tvReportFinalizedDate.DateTimeGrouping := dtgbyDateAndTime;

  if (cxTabControl1.TabIndex >= 0) AND (cxTabControl1.TabIndex <= 5) then
  begin
    tvReport.DateTimeHandling.Grouping := dtgByDateAndTime;
  end;

  if cxTabControl1.TabIndex = 2 then tvReportFinalizedDate.Tag := cGroupByWeek ;
  if cxTabControl1.TabIndex = 3 then tvReportFinalizedDate.Tag := cGroupByMonth;
  if cxTabControl1.TabIndex = 4 then tvReportFinalizedDate.Tag := cGroupByQuarter;
  if cxTabControl1.TabIndex = 5 then tvReportFinalizedDate.Tag := cGroupByYear;

  lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);

  qryReport.Close;
  if (cxtabControl1.TabIndex = 0) then
  begin
    WeekBeginning := StartOfTheWeek(DateOf(Now));
    WeekEnding    := EndOfTheWeek(DateOf(Now));
    qryReport.ParamByName('StartDate').Value := WeekBeginning;
    qryReport.ParamByName('EndDate').Value := WeekEnding;
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
  end
  else
  if  (cxtabControl1.TabIndex = 1) then
  begin
    WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
    WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);
    qryReport.ParamByName('StartDate').Value := WeekBeginning;
    qryReport.ParamByName('EndDate').Value := WeekEnding;
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
  end
  else
  begin
    qryReport.ParamByName('StartDate').Value := YearBeginning;
    qryReport.ParamByName('EndDate').Value := YearEnding;
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
  end;

  qryReport.Open;
  btnCollapseAll.Click;
  Screen.Cursor:= crDefault;
  Self.ShowStatusMsg(' ');

end;

function TfrmBuilderMarginAmountsReport.EndDateOfQuarter(ADate: TDateTime;
  AIgnoreTime: Boolean): TDateTime;
var
  AMonth, AYear, aMonthDays: Integer;
begin
  AYear := dxGetDateElement(ADate, deYear);
  AMonth := StartMonthOfQuarter(ADate) + 2;
  aMonthDays := MonthDays[IsLeapYear(AYear), AMonth];
  Result := EncodeDate(AYear, AMonth, aMonthDays);
  if not AIgnoreTime then Result := Result + EncodeTime(23,59,59,999);
end;

procedure TfrmBuilderMarginAmountsReport.FormCreate(Sender: TObject);
begin
  FormRev := '1.1p';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmBuilderMarginAmountsReport.FormShow(Sender: TObject);
begin
  inherited;
  ShowColumns;

  cxTabControl1Change(Self);
  tvReport.DataController.Groups.FullExpand;
  tvReport.Controller.FocusedRowIndex := 0;

  tvReport.DataController.Filter.BeginUpdate;
  try
    tvReport.DataController.Filter.Root.Clear;
    tvReport.DataController.Filter.Root.AddItem(tvReportSalesRep, foEqual, 'PD','PD');
    tvReport.DataController.Filter.Root.AddItem(tvReportNumberOfUnits, foEqual, '1','1');
  finally
    tvReport.DataController.Filter.Active := True;
    tvReport.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvReport);

  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding    := StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption := 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
end;

function TfrmBuilderMarginAmountsReport.GetDateQuarterValue(ADate: TDateTime): String;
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

procedure TfrmBuilderMarginAmountsReport.GroupByDayMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdReport.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgSortGlyphs.GetBitMap(0,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmBuilderMarginAmountsReport.GroupByMonthMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdReport.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByMonth;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgSortGlyphs.GetBitMap(2,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmBuilderMarginAmountsReport.GroupByQuarterMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdReport.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByQuarter;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgSortGlyphs.GetBitMap(4,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmBuilderMarginAmountsReport.GroupByWeekMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdReport.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByWeek;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgSortGlyphs.GetBitMap(1,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmBuilderMarginAmountsReport.GroupYearMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdReport.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByYear;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgSortGlyphs.GetBitMap(3,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmBuilderMarginAmountsReport.ShowColumns;
begin
  for var I := 0 to tvReport.ColumnCount - 1 do
  begin
    tvReport.Columns[i].Visible := False;
  end;

  tvReportJobNum.Visible := True;
  tvReportPart.Visible := True;
  tvReportContractor.Visible := True;
  tvReportProjectName.Visible := True;
  tvReportSalesRep.Visible := True;
  tvReportSpecHome.Visible := True;
  tvReportNumberOfUnits.Visible := True;
  tvReportPlan.Visible := True;
  tvReportPCONumber.Visible := True;
  tvReportFinalizedDate.Visible := True;
  tvReportJobMargin.Visible := True;
  tvReportBaseHouseAmountPerLF.Visible := True;
  tvReportFinalizedLiftPerLF.Visible := True;
  tvReportGrossFinalPricePerLF.Visible := True;

  if cbGridView.ItemIndex = 0 then     // Totals
  begin
    tvReportBaseHouseAmount.Visible := True;
    tvReportFinalizedLiftAmount.Visible := True;
    tvReportGrossFinalizedSalesAmount.Visible := True;

    {$region 'Customization'}
    tvReportPCOBaseHouseAmount.VisibleForCustomization := True;
    tvReportFinalizedLiftAmount.VisibleForCustomization := True;
    tvReportGrossFinalizedSalesAmount.VisibleForCustomization := True;
    tvReportTotalCost.VisibleForCustomization := True;
    tvReportBaseHouseAmount.VisibleForCustomization := True;
    tvReportBaseHouseLF.VisibleForCustomization := True;
    tvReportDiffFinalizedLFSalesLF.VisibleForCustomization := True;
    tvReportGrossFinalLF.VisibleForCustomization := True;

    tvReportPCOBaseHouseAmountAvg.VisibleForCustomization := False;
    tvReportFinalizedLiftAmountAvg.VisibleForCustomization := False;
    tvReportGrossFinalizedSalesAmountAvg.VisibleForCustomization := False;
    tvReportTotalCostAvg.VisibleForCustomization := False;
    tvReportBaseHouseAmountAvg.VisibleForCustomization := False;
    tvReportBaseHouseLFAvg.VisibleForCustomization := False;
    tvReportDiffFinalizedLFSalesLFAvg.VisibleForCustomization := False;
    tvReportGrossFinalLFAvg.VisibleForCustomization := False;
    {$endregion}
  end
  else
  if cbGridView.ItemIndex = 1 then     // Averages
  begin
    tvReportBaseHouseLFAvg.Visible := True;
    tvReportDiffFinalizedLFSalesLFAvg.Visible := True;
    tvReportGrossFinalLFAvg.Visible := True;
    tvReportBaseHouseAmountAvg.Visible := True;
    tvReportFinalizedLiftAmountAvg.Visible := True;
    tvReportGrossFinalizedSalesAmountAvg.Visible := True;
    tvReportBaseHouseLFAvg.Visible := True;
    tvReportDiffFinalizedLFSalesLFAvg.Visible := True;
    tvReportGrossFinalLFAvg.Visible := True;

    {$region 'Customization'}
    tvReportPCOBaseHouseAmount.VisibleForCustomization := False;
    tvReportFinalizedLiftAmount.VisibleForCustomization := False;
    tvReportGrossFinalizedSalesAmount.VisibleForCustomization := False;
    tvReportTotalCost.VisibleForCustomization := False;
    tvReportBaseHouseAmount.VisibleForCustomization := False;
    tvReportBaseHouseLF.VisibleForCustomization := False;
    tvReportDiffFinalizedLFSalesLF.VisibleForCustomization := False;
    tvReportGrossFinalLF.VisibleForCustomization := False;

    tvReportPCOBaseHouseAmountAvg.VisibleForCustomization := True;
    tvReportFinalizedLiftAmountAvg.VisibleForCustomization := True;
    tvReportGrossFinalizedSalesAmountAvg.VisibleForCustomization := True;
    tvReportTotalCostAvg.VisibleForCustomization := True;
    tvReportBaseHouseAmountAvg.VisibleForCustomization := True;
    tvReportBaseHouseLFAvg.VisibleForCustomization := True;
    tvReportDiffFinalizedLFSalesLFAvg.VisibleForCustomization := True;
    tvReportGrossFinalLFAvg.VisibleForCustomization := True;
    {$endregion}
  end;
end;

function TfrmBuilderMarginAmountsReport.StartMonthOfQuarter(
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

procedure TfrmBuilderMarginAmountsReport.tvReportCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmBuilderMarginAmountsReport.tvReportCustomDrawGroupCell(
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

procedure TfrmBuilderMarginAmountsReport.tvReportDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
//  if not(lvActiveEmployees.Visible) then exit;

  if (TcxGridDBTableView(grdReport.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdReport.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdReport.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(grdReport.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdReport.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdReport.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(grdReport.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdReport.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdReport.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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
  if (TcxGridDBTableView(grdReport.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdReport.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByYear) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdReport.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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

procedure TfrmBuilderMarginAmountsReport.tvReportDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);

  {$region 'Calc Footer Summaries'}
  procedure CalcFooterSummary;
  var
    V1, V2, V3, V4, AResult: Variant;
    colJobMargin, colTotalCost, colFinalGross : TcxGridColumn;
    colCabinetMarkup, colCabinetCost, colComputerCost : TcxGridColumn;
    colSalesAmount, colSalesLF, colSalePricePerLF : TcxGridColumn;
    colFinalizedLiftPerLF, colGrossFinalizedSalesAmount, colGrossFinalLF : TcxGridColumn;
    colGrossFinalPricePerLF, colLFCost, colLFGrossProfit : TcxGridColumn;
    colComputerLFCost, colOptionsLFCost, colFinishLFCost : TcxGridColumn;
    colOutsideServicesLFCost, colDeliveryLFCost, colInstallLFCost : TcxGridColumn;
    colOptionsCost, colFinishCost : TcxGridColumn;
    colOutsideServicesCost, colDeliveryCost, colInstallCost : TcxGridColumn;
    colMfgShopHours, colGrossProfitMfgShopHours, colGrossProfit : TcxGridColumn;
    colTotalCostAvg, colFinalGrossAvg : TcxGridColumn;
    ASummary: TcxDataSummary;
  begin
    {$region 'Initialize TcxGridColumns'}
    colJobMargin := nil; colTotalCost := nil; colFinalGross := nil;
    colCabinetMarkup := nil; colCabinetCost := nil; colComputerCost := nil;
    colSalesAmount := nil; colSalesLF := nil; colSalePricePerLF := nil;
    colFinalizedLiftPerLF := nil; colGrossFinalizedSalesAmount := nil; colGrossFinalLF := nil;
    colGrossFinalPricePerLF := nil; colLFCost := nil; colLFGrossProfit := nil;
    colComputerLFCost := nil; colOptionsLFCost := nil; colFinishLFCost := nil;
    colOutsideServicesLFCost := nil; colDeliveryLFCost := nil; colInstallLFCost := nil;
    colOptionsCost := nil; colFinishCost := nil;
    colOutsideServicesCost := nil; colDeliveryCost := nil; colInstallCost := nil;
    colMfgShopHours := nil; colGrossProfitMfgShopHours := nil; colGrossProfit := nil;
    colTotalCostAvg := nil; colFinalGrossAvg := nil;
    {$endregion}

    // year to date view
    if lvReport.GridView = tvReport then
    begin
      colJobMargin := tvReportJobMargin;
      colTotalCost := tvReportTotalCost;
      colFinalGross := tvReportGrossFinalizedSalesAmount;

      colTotalCostAvg := tvReportTotalCostAvg;
      colFinalGrossAvg := tvReportGrossFinalizedSalesAmountAvg;

      colCabinetMarkup := tvReportCabinetMarkup;
      colCabinetCost  := tvReportCabinetCost;
      colComputerCost := tvReportComputerCost;

      colSalesAmount := tvReportSalesAmount;
      colSalesLF := tvReportSalesLF;
      colSalePricePerLF := tvReportSalesPricePerLF;

      colFinalizedLiftPerLF := tvReportFinalizedLiftPerLF;
      colGrossFinalizedSalesAmount := tvReportGrossFinalizedSalesAmount;
      colGrossFinalLF := tvReportGrossFinalLF;

      colGrossFinalPricePerLF := tvReportGrossFinalPricePerLF;
      colLFCost := tvReportLFCost;
      colLFGrossProfit := tvReportLFGrossProfit;

      colOptionsCost := tvReportOptionsCost;
      colFinishCost := tvReportFinishCost;
      colOutsideServicesCost := tvReportOutsideServicesCost;
      colDeliveryCost := tvReportDeliveryCost;
      colInstallCost := tvReportInstallCost;
      colComputerLFCost := tvReportComputerLFCost;
      colOptionsLFCost := tvReportOptionsLFCost;
      colFinishLFCost := tvReportFinishLFCost;
      colOutsideServicesLFCost := tvReportOutsideServicesLFCost;
      colDeliveryLFCost := tvReportDeliveryLFCost;
      colInstallLFCost := tvReportInstallLFCost;

      colGrossProfit := tvReportGrossProfit;
      colMfgShopHours := tvReportMfgShopHours;
      colGrossProfitMfgShopHours := tvReportGrossProfitMfgShopHours
    end;

    ASummary := lvReport.GridView.DataController.Summary;
    if cbGridView.ItemIndex = 0 then
    begin
      // Job Margin - Total
      V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colFinalGross)];
      V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColTotalCost)];
    end
    else
    begin
      // Job Margin - Average
      V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colFinalGrossAvg)];
      V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColTotalCostAvg)];
    end;
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V1 > 0) then AResult := (1 - (V2 / V1)) * 100;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colJobMargin)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colJobMargin)] := strToFloat('0.0');

    // Cabinet Markup
    ASummary := lvReport.GridView.DataController.Summary;
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colCabinetCost)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colComputerCost)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then AResult := (V1 / V2);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colCabinetMarkup)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colCabinetMarkup)] := strToFloat('0.0');

    // Sales Price Per LF
    ASummary := lvReport.GridView.DataController.Summary;
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colSalesAmount)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colSalesLF)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then AResult := (V1 / V2);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colSalePricePerLF)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colSalePricePerLF)] := strToFloat('0.0');

    // Finalized Lift   (GrossFinalizedSalesAmount / GrossFinalLF) - (SalesAmount / SalesLF)
    ASummary := lvReport.GridView.DataController.Summary;
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colGrossFinalizedSalesAmount)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colGrossFinalLF)];
    V3  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colSalesAmount)];
    V4  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colSalesLF)];

    if (not VarIsNull(V1)) and (not VarIsNull(V2)) and (not VarIsNull(V3)) and (not VarIsNull(V4)) then
    begin
      AResult := 0;
      if (V2 > 0) and (V4 > 0) then AResult := (V1 / V2) - (V3 / V4);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colFinalizedLiftPerLF)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colFinalizedLiftPerLF)] := strToFloat('0.0');

    // Gross Final Price Per LF  (FinalizedSalesAmountGross / GrossFinalLF)
    ASummary := lvReport.GridView.DataController.Summary;
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colGrossFinalizedSalesAmount)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colGrossFinalLF)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then AResult := (V1 / V2);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colGrossFinalPricePerLF)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colGrossFinalPricePerLF)] := strToFloat('0.0');

    // LF Cost  (TotalCost / GrossFinalLF)
    ASummary := lvReport.GridView.DataController.Summary;
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colTotalCost)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colGrossFinalLF)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then AResult := (V1 / V2);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colLFCost)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colLFCost)] := strToFloat('0.0');

    // LFGrossProfit  (GrossFinalizedSalesAmount - TotalCost) / GrossFinalLF
    ASummary := lvReport.GridView.DataController.Summary;
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colGrossProfit)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colGrossFinalLF)];
    if (not VarIsNull(V1)) and (not VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then AResult := (V1 / V2);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colLFGrossProfit)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colLFGrossProfit)] := strToFloat('0.0');

    // ComputerLFCost (ComputerCost / GrossFinalLF)
    ASummary := lvReport.GridView.DataController.Summary;
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colComputerCost)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colGrossFinalLF)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then AResult := (V1 / V2);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colComputerLFCost)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colComputerLFCost)] := strToFloat('0.0');

    // OptionsLFCost (OptionsCost / GrossFinalLF)
    ASummary := lvReport.GridView.DataController.Summary;
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colOptionsCost)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colGrossFinalLF)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then AResult := (V1 / V2);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colOptionsLFCost)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colOptionsLFCost)] := strToFloat('0.0');

    // FinishLFCost (FinishCost / GrossFinalLF)
    ASummary := lvReport.GridView.DataController.Summary;
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colFinishCost)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colGrossFinalLF)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then AResult := (V1 / V2);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colFinishLFCost)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colFinishLFCost)] := strToFloat('0.0');

    // OutsideServicesLFCost (OptionsCost / GrossFinalLF)
    ASummary := lvReport.GridView.DataController.Summary;
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colOutsideServicesCost)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colGrossFinalLF)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then AResult := (V1 / V2);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colOutsideServicesLFCost)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colOutsideServicesLFCost)] := strToFloat('0.0');

    // DeliveryLFCost (DeliveryCost / GrossFinalLF)
    ASummary := lvReport.GridView.DataController.Summary;
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colDeliveryCost)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colGrossFinalLF)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then AResult := (V1 / V2);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colDeliveryLFCost)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colDeliveryLFCost)] := strToFloat('0.0');

    // InstallLFCost (InstallCost / GrossFinalLF)
    ASummary := lvReport.GridView.DataController.Summary;
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colInstallCost)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colGrossFinalLF)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then AResult := (V1 / V2);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colInstallLFCost)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colInstallLFCost)] := strToFloat('0.0');

    // GrossProfitMfgShopHours (Gross Profit) / MfgSHopHours)
    ASummary := lvReport.GridView.DataController.Summary;
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colGrossProfit)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colMfgShopHours)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) AND (NOT VarIsNull(V3)) then
    begin
      AResult := 0;
      if (V2 > 0) then AResult := (V1 / V2);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colGrossProfitMfgShopHours)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colGrossProfitMfgShopHours)] := strToFloat('0.0');

  end;
  {$endregion}

  {$region'Calc Group Summaries}
  procedure CalcGropSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if lvReport.GridView = tvReport then Result := tvReport.DataController.Groups
    end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V1, V2, V3, V4, AResult: Variant;
      ASummaryItems: TcxDataSummaryItems;
      colJobMargin, colTotalCost, colFinalGross : TcxGridColumn;
      colCabinetMarkup, colCabinetCost, colComputerCost : TcxGridColumn;
      colSalesAmount, colSalesLF, colSalePricePerLF : TcxGridColumn;
      colFinalizedLiftPerLF, colGrossFinalizedSalesAmount, colGrossFinalLF : TcxGridColumn;
      colGrossFinalPricePerLF, colLFCost, colLFGrossProfit : TcxGridColumn;
      colComputerLFCost, colOptionsLFCost, colFinishLFCost : TcxGridColumn;
      colOutsideServicesLFCost, colDeliveryLFCost, colInstallLFCost : TcxGridColumn;
      colOptionsCost, colFinishCost : TcxGridColumn;
      colOutsideServicesCost, colDeliveryCost, colInstallCost : TcxGridColumn;
      colMfgShopHours, colGrossProfitMfgShopHours, colGrossProfit : TcxGridColumn;
      colTotalCostAvg, colFinalGrossAvg : TcxGridColumn;
    begin
      {$region 'Initialize TcxGridColumns'}
      colJobMargin := nil; colTotalCost := nil; colFinalGross := nil;
      colCabinetMarkup := nil; colCabinetCost := nil; colComputerCost := nil;
      colSalesAmount := nil; colSalesLF := nil; colSalePricePerLF := nil;
      colFinalizedLiftPerLF := nil; colGrossFinalizedSalesAmount := nil; colGrossFinalLF := nil;
      colGrossFinalPricePerLF := nil; colLFCost := nil; colLFGrossProfit := nil;
      colComputerLFCost := nil; colOptionsLFCost := nil; colFinishLFCost := nil;
      colOutsideServicesLFCost := nil; colDeliveryLFCost := nil; colInstallLFCost := nil;
      colOptionsCost := nil; colFinishCost := nil;
      colOutsideServicesCost := nil; colDeliveryCost := nil; colInstallCost := nil;
      colMfgShopHours := nil; colGrossProfitMfgShopHours := nil; colGrossProfit := nil;
      colTotalCostAvg := nil; colFinalGrossAvg := nil;;
      {$endregion}

      // year to date view
      if lvReport.GridView = tvReport then
      begin
        colJobMargin  := tvReportJobMargin;
        colTotalCost  := tvReportTotalCost;
        colFinalGross  := tvReportGrossFinalizedSalesAmount;
        colTotalCostAvg  := tvReportTotalCostAvg;
        colFinalGrossAvg  := tvReportGrossFinalizedSalesAmountAvg;

        colCabinetMarkup := tvReportCabinetMarkup;
        colCabinetCost  := tvReportCabinetCost;
        colComputerCost := tvReportComputerCost;

        colSalesAmount := tvReportSalesAmount;
        colSalesLF := tvReportSalesLF;
        colSalePricePerLF := tvReportSalesPricePerLF;

        colFinalizedLiftPerLF := tvReportFinalizedLiftPerLF;
        colGrossFinalizedSalesAmount := tvReportGrossFinalizedSalesAmount;
        colGrossFinalLF := tvReportGrossFinalLF;

        colGrossFinalPricePerLF := tvReportGrossFinalPricePerLF;
        colLFCost := tvReportLFCost;
        colLFGrossProfit := tvReportLFGrossProfit;

        colOptionsCost := tvReportOptionsCost;
        colFinishCost := tvReportFinishCost;
        colOutsideServicesCost := tvReportOutsideServicesCost;
        colDeliveryCost := tvReportDeliveryCost;
        colInstallCost := tvReportInstallCost;
        colComputerLFCost := tvReportComputerLFCost;
        colOptionsLFCost := tvReportOptionsLFCost;
        colFinishLFCost := tvReportFinishLFCost;
        colOutsideServicesLFCost := tvReportOutsideServicesLFCost;
        colDeliveryLFCost := tvReportDeliveryLFCost;
        colInstallLFCost := tvReportInstallLFCost;

        colGrossProfit :=  tvReportGrossProfit;
        colMfgShopHours := tvReportMfgShopHours;
        colGrossProfitMfgShopHours := tvReportGrossProfitMfgShopHours
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];

      //Job Margin
      if cbGridView.ItemIndex = 0 then
      begin
        V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colFinalGross)];
        V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColTotalCost)];
      end
      else
      begin
        V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colFinalGrossAvg)];
        V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColTotalCostAvg)];
      end;

      AResult := 0;
      if (V1 > 0) then AResult := (1 - (V2 / V1)) * 100;
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colJobMargin)] := AResult;

      //Cabinet Markup
      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colCabinetCost)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colComputerCost)];
      AResult := 0;
      if (V2 > 0) then AResult := (V1 / V2);
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colCabinetMarkup)] := AResult;

      //SalesPricePerLF
      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colSalesAmount)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colSalesLF)];
      AResult := 0;
      if (V2 > 0) then AResult := (V1 / V2);
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colSalePricePerLF)] := AResult;

      // Finalized Lift   (GrossFinalizedSalesAmount / GrossFinalLF) - (SalesAmount / SalesLF)
      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colGrossFinalizedSalesAmount)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colGrossFinalLF)];
      V3 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colSalesAmount)];
      V4 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colSalesLF)];
      AResult := 0;
      if (V2 > 0) and (V4 > 0) then AResult := (V1 / V2) - (V3 / V4);
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colFinalizedLiftPerLF)] := AResult;

      // Gross Final Price Per LF  (FinalizedSalesAmountGross / GrossFinalLF)
      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colGrossFinalizedSalesAmount)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colGrossFinalLF)];
      AResult := 0;
      if (V2 > 0) then AResult := (V1 / V2);
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colGrossFinalPricePerLF)] := AResult;

      // LF Cost = Total Cost / Gross Final LF
      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colTotalCost)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colGrossFinalLF)];
      AResult := 0;
      if (V2 > 0) then AResult := (V1 / V2);
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colLFCost)] := AResult;

      // LFGrossProfit = (GrossFinalizedSalesAmount - TotalCost) / GrossFinalLF
      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colGrossProfit)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colGrossFinalLF)];
      AResult := 0;
      if (V2 > 0) then AResult := (V1 / V2);
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colLFGrossProfit)] := AResult;

      // ComputerLFCost (ComputerCost / GrossFinalLF)
      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colComputerCost)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colGrossFinalLF)];
      AResult := 0;
      if (V2 > 0) then AResult := (V1 / V2);
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colComputerLFCost)] := AResult;

      // OptionsLFCost (OptionsCost / GrossFinalLF)
      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colOptionsCost)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colGrossFinalLF)];
      AResult := 0;
      if (V2 > 0) then AResult := (V1 / V2);
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colOptionsLFCost)] := AResult;

      // FinishLFCost (FinishCost / GrossFinalLF)
      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colFinishCost)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colGrossFinalLF)];
      AResult := 0;
      if (V2 > 0) then AResult := (V1 / V2);
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colFinishLFCost)] := AResult;

      // OutsideServicesLFCost (OptionsCost / GrossFinalLF)
      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colOutsideServicesCost)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colGrossFinalLF)];
      AResult := 0;
      if (V2 > 0) then AResult := (V1 / V2);
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colOutsideServicesLFCost)] := AResult;

      // DeliveryLFCost (DeliveryCost / GrossFinalLF)
      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colDeliveryCost)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colGrossFinalLF)];
      AResult := 0;
      if (V2 > 0) then AResult := (V1 / V2);
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colDeliveryLFCost)] := AResult;

      // InstallLFCost (InstallCost / GrossFinalLF)
      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colInstallCost)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colGrossFinalLF)];
      AResult := 0;
      if (V2 > 0) then AResult := (V1 / V2);
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colInstallLFCost)] := AResult;

      // Gross Profit Mfg Shop Hours (Gross Profit / Mfg Shop Hours)
      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colGrossProfit)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colMfgShopHours)];
      AResult := 0;
      if (V2 > 0) then AResult := (V1 / V2);
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colGrossProfitMfgShopHours)] := AResult;

    end;

    // calc all groups
    procedure CalcGroupSummariesByDataGroupIndex(ADataGroupIndex: Integer);
    var
      I: Integer;
    begin
      if Groups.Level[ADataGroupIndex] >= Groups.GroupingItemCount - 1 then
        Exit;
      for I := 0 to Groups.ChildCount[ADataGroupIndex] - 1 do
      begin
        CalcGroupSummary(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
        CalcGroupSummariesByDataGroupIndex(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
      end;
    end;

  begin
    CalcGroupSummariesByDataGroupIndex(-1);
  end;
  {$endregion}

// perform the summary calculations.
begin
  CalcFooterSummary;
  CalcGropSummaries;
end;

procedure TfrmBuilderMarginAmountsReport.tvReportDblClick(Sender: TObject);
var
  iRecordID: Integer;
  frmProjectDetails: TfrmProjectDetails;
  frmSchedulingDEF: TfrmSchedulingDEF;
  sJobID, sPCProjectType, sStage: String;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  if tvReport.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvReport.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvReport.DataController.GetValue(iRecordID, tvReportJobID.Index));
  sPCProjectType := VarToStr(tvReport.DataController.GetValue(iRecordID, tvReportProjectType.Index));
  sStage := VarToStr(tvReport.DataController.GetValue(iRecordID, tvReportSelectionsStage.Index));

  if sPCProjectType = 'Production Job' then
  begin
    frmSchedulingDEF := TfrmSchedulingDEF.Create(Self);
    try
      frmSchedulingDEF.JobID := StrToIntDef(sJobID,0);
      frmSchedulingDEF.UserID := gasBinder.UserID;
      frmSchedulingDEF.ShowDates := False;
      frmSchedulingDEF.Selection := True;
      frmSchedulingDEF.Calling := 'Project';
      frmSchedulingDEF.ShowModal;
    finally
      frmSchedulingDEF.Free;
      //UpdateStages;
      btnRefreshGrid.Click;
    end;
  end
  else
  begin
    frmProjectDetails := TfrmProjectDetails.Create(Self);
    try
      frmProjectDetails.JobID := StrToIntDef(sJobID,0);
      frmProjectDetails.UserID := gasBinder.UserID;
      frmProjectDetails.Stage := sStage;
      frmProjectDetails.ShowModal;
    finally
      frmProjectDetails.Free;
      btnRefreshGrid.Click;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmBuilderMarginAmountsReport.tvReportEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmBuilderMarginAmountsReport.tvReportMouseDown(Sender: TObject;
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
      end;
    end
  end;
end;

end.

