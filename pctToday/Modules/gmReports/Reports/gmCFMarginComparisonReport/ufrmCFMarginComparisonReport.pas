unit ufrmCFMarginComparisonReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxSkinscxPCPainter, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB,
  cxDBData, cxTextEdit, cxCurrencyEdit, cxCalendar, cxCalc, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, cxPC, dxPSCore, dxPScxCommon,
   cxGridCustomPopupMenu, cxGridPopupMenu, cxContainer, cxLabel,
  ToolWin, cxGridExportLink, DateUtils, cxDateUtils, PCTExpandAll,
  PCTCollapseAll, cxVariants, PCTPageSetup, PCTPrintPreview, PCTPrint,
  JvCreateProcess, cxDBLookupComboBox, cxLookAndFeels, cxLookAndFeelPainters,
  cxNavigator, dxDateRanges, System.UITypes, System.StrUtils,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPScxDBEditorLnks, dxPSTextLnk,
  dxScrollbarAnnotations, Data.Win.ADODB, Vcl.StdCtrls, dxBarBuiltInMenu,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, cxImageComboBox, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, PCTRefreshButton, PCTResetGrid;

type
  TfrmCFMarginComparisonReport = class(TPCTSecureForm)
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter1: TdxComponentPrinter;
    cxTabControl1: TcxTabControl;
    SaveDialog1: TSaveDialog;
    JvCreateProcess: TJvCreateProcess;
    dxComponentPrinter1Link1: TdxGridReportLink;
    grdOverview: TcxGrid;
    tvOverview: TcxGridDBTableView;
    lvOverview: TcxGridLevel;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton4: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton5: TToolButton;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExport: TToolButton;
    btnDateRange: TToolButton;
    ToolButton3: TToolButton;
    lblDateRange: TcxLabel;
    dsOverview: TDataSource;
    ToolButton7: TToolButton;
    qryOverview: TFDQuery;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    btnCollapseAll: TPCTCollapseAll;
    tvOverviewJobID: TcxGridDBColumn;
    tvOverviewProductLineID: TcxGridDBColumn;
    tvOverviewProductLine: TcxGridDBColumn;
    tvOverviewJobNum: TcxGridDBColumn;
    tvOverviewPart: TcxGridDBColumn;
    tvOverviewContractor: TcxGridDBColumn;
    tvOverviewJob_Name: TcxGridDBColumn;
    tvOverviewFloorPriceSchedule: TcxGridDBColumn;
    tvOverviewCounterTopPriceSchedule: TcxGridDBColumn;
    tvOverviewFinalized_Amount: TcxGridDBColumn;
    tvOverviewFinalizedDate: TcxGridDBColumn;
    tvOverviewBidSent_Margin: TcxGridDBColumn;
    tvOverviewSold_Margin: TcxGridDBColumn;
    tvOverviewFinalized_Margin: TcxGridDBColumn;
    tvOverviewPOTotalCost: TcxGridDBColumn;
    tvOverviewMaterialPOCost: TcxGridDBColumn;
    tvOverviewSubLaborCost: TcxGridDBColumn;
    tvOverviewPOOrderedCompleteMargin: TcxGridDBColumn;
    tvOverviewPOOrderedCompleteDate: TcxGridDBColumn;
    tvOverviewActualMargin: TcxGridDBColumn;
    tvOverviewInstallCompleteDate: TcxGridDBColumn;
    tvOverviewKeyField: TcxGridDBColumn;
    tvOverviewInHouseLaborCost: TcxGridDBColumn;
    tvOverviewCabSalesRep: TcxGridDBColumn;
    tvOverviewProductSalesRep: TcxGridDBColumn;
    tvOverviewFinalMarginCost: TcxGridDBColumn;
    tvOverviewPOMarginCost: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure btnDateRangeClick(Sender: TObject);
    procedure tvOverviewCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvOverviewCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure tvOverviewDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvOverviewProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvOverviewDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
  private
    { Private declarations }
  public
    { Public declarations }
    YearBeginning, YearEnding: TDateTime;
    WeekBeginning, WeekEnding: TDateTime;
  end;

const
  // grouping constants
  cGroupByWeek    = 2;
  cGroupByMonth   = 3;
  cGroupByQuarter = 4;
  cGroupByYear    = 5;

var
  frmCFMarginComparisonReport: TfrmCFMarginComparisonReport;

implementation

uses
  udmCFMarginComparisonReport, ufrmDateRange, uGridOperations, ugasBinder;

{$R *.dfm}

// implement a date range
procedure TfrmCFMarginComparisonReport.btnDateRangeClick(Sender: TObject);
begin
  inherited;
  try
    if frmDateRange = nil then
      Application.CreateForm(TfrmDateRange, frmDateRange);

    frmDateRange.Top:= btnDateRange.Top + 20;
    frmDateRange.Left:= btnDateRange.Left + btnDateRange.Width;

    if frmDateRange.ShowModal = mrOK then
    begin
      YearBeginning := frmDateRange.dtStartDate;
      YearEnding    := frmDateRange.dtEndDate;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      cxTabControl1Change(cxTabControl1);
    end;
  finally
    FreeAndNil(frmDateRange);
  end;
end;

procedure TfrmCFMarginComparisonReport.btnExportClick(Sender: TObject);
begin
  inherited;
    with SaveDialog1 do
    begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute then
      ExportGridToExcel(SaveDialog1.FileName, grdOverview, False, True, True, 'xls');
  end;
end;

procedure TfrmCFMarginComparisonReport.FormCreate(Sender: TObject);
begin
  FormRev := '1.0g';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmCFMarginComparisonReport.FormShow(Sender: TObject);
begin
  inherited;
  WeekBeginning := StartOfTheWeek(DateOf(Now));
  WeekEnding    := EndOfTheWeek(DateOf(Now));

  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));

  lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);

  SaveGridToRegistry(tvOverview);
  cxTabControl1Change(self);
end;

procedure TfrmCFMarginComparisonReport.cxTabControl1Change(Sender: TObject);
begin
  inherited;

  Screen.Cursor := crSQLWait;
  Self.ShowStatusMsg('Loading Task Time Data...');
  dxComponentPrinter1Link1.ReportTitle.Text := 'Production Task Time Report';
  lvOverview.GridView:= tvOverview;

  btnDateRange.Enabled := (cxTabControl1.TabIndex > 1);

  tvOverviewPOOrderedCompleteDate.GroupIndex := 0;

  tvOverviewPOOrderedCompleteDate.Tag := 0;

  if (cxTabControl1.TabIndex < 3) then
    tvOverviewPOOrderedCompleteDate.DateTimeGrouping := dtgbyDate
  else
    tvOverviewPOOrderedCompleteDate.DateTimeGrouping := dtgbyDateAndTime;

  if cxTabControl1.TabIndex = 3 then tvOverviewPOOrderedCompleteDate.Tag := cGroupByWeek;
  if cxTabControl1.TabIndex = 4 then tvOverviewPOOrderedCompleteDate.Tag := cGroupByMonth;
  if cxTabControl1.TabIndex = 5 then tvOverviewPOOrderedCompleteDate.Tag := cGroupByQuarter;
  if cxTabControl1.TabIndex = 6 then tvOverviewPOOrderedCompleteDate.Tag := cGroupByYear;

  lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
  qryOverview.Close;
  if (cxtabControl1.TabIndex = 0) then
  begin
    WeekBeginning := StartOfTheWeek(DateOf(Now));
    WeekEnding    := EndOfTheWeek(DateOf(Now));
    qryOverview.ParamByName('StartDate').AsDateTime := WeekBeginning;
    qryOverview.ParamByName('EndDate').AsDateTime := WeekEnding;
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
  end
  //  last week
  else
  if  (cxtabControl1.TabIndex = 1) then
  begin
    WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
    WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);
    qryOverview.ParamByName('StartDate').AsDateTime := WeekBeginning;
    qryOverview.ParamByName('EndDate').AsDateTime := WeekEnding;
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
  end
  //other views
  else
  begin
    qryOverview.ParamByName('StartDate').AsDateTime := YearBeginning;
    qryOverview.ParamByName('EndDate').AsDateTime := YearEnding;
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
  end;
  qryOverview.Open();
  Screen.Cursor:= crDefault;
  Self.ShowStatusMsg(' ');
end;

// return the quarter a date is in
function TfrmCFMarginComparisonReport.GetDateQuarterValue(ADate: TDateTime): String;
var
  sQtr, sYr: string;
  i, iQtr: integer;
begin
  i := dxGetDateElement(ADate, demonth);
  iQtr := 0;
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

// return starting month of quarter
function TfrmCFMarginComparisonReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
var
  iMonth: Integer;
begin
  Result := 0;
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

procedure TfrmCFMarginComparisonReport.tvOverviewCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCFMarginComparisonReport.tvOverviewCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvOverview.GridView).ItemCount - 1 do
  begin   // Iterate
     // check column text against grouping text and grouping columns tag #
    // by week tag=1
    if (Pos(TcxGridDBTableView(lvOverview.GridView).Items[I].Caption, AViewInfo.Text) > 0 {= cRangeByWeek}) and
         (TcxGridDBTableView(lvOverview.GridView).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end
    // by month tag=2
    else
    if (Pos(TcxGridDBTableView(lvOverview.GridView).Items[I].Caption, AViewInfo.Text) > 0 {=cRangeByMonth}) and
        (TcxGridDBTableView(lvOverview.GridView).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=3
    else
    if (Pos(TcxGridDBTableView(lvOverview.GridView).Items[I].Caption, AViewInfo.Text) > 0 {= cRangeByQuarter}) and
        (TcxGridDBTableView(lvOverview.GridView).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=4
    else
    if (Pos(TcxGridDBTableView(lvOverview.GridView).Items[I].Caption, AViewInfo.Text) > 0 {= cRangeByYear}) and
        (TcxGridDBTableView(lvOverview.GridView).Items[I].Tag = cGroupByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
      else
        AViewInfo.Text := 'Year: (BLANK) ';
    end
  end;    // for
end;

procedure TfrmCFMarginComparisonReport.tvOverviewDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
begin
  inherited;
    //group records with the same week
    if (TcxGridDBTableView(lvOverview.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvOverview.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvOverview.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear2, AMonth2, ADay);
      Compare := VarCompare(EndoftheWeek(V1), EndOfTheWeek(V2));
    end
    //group records with the same month
    else
    if (TcxGridDBTableView(lvOverview.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvOverview.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvOverview.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
    end
    // group records by quarter
    else
    if (TcxGridDBTableView(lvOverview.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvOverview.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvOverview.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare := VarCompare(EndDateOfQuarter(V1, True), EndDateOfQuarter(v2, True));
    end
    //group records with the same year
    else
    if (TcxGridDBTableView(lvOverview.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvOverview.GridView).Items[AItemIndex].Tag = cGroupByYear) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvOverview.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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
      end else
      if VarType(V2) = varNull then
        Compare := -1
      else
        Compare := VarCompare(V1, V2);
end;

procedure TfrmCFMarginComparisonReport.tvOverviewDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);

  procedure CalcFooterSummary;
  var
    vFinalAmount, vFinalCost, BResult: Variant;
    vFinalMarginCost, vPOMarginCost: Variant;
    colFinalAmount, colFinalCost, colActualMargin: TcxGridColumn;
    colFinalMarginCost, colFinalMargin, colPOMarginCost: TcxGridColumn;
    ASummary: TcxDataSummary;
  begin
    if lvOverview.GridView = tvOverview then
    begin
      colFinalAmount := tvOverviewFinalized_Amount;
      colFinalCost := tvOverviewPOTotalCost;
      colFinalMarginCost := tvOverviewFinalMarginCost;
      colActualMargin := tvOverviewActualMargin;
      colFinalMargin := tvOverviewFinalized_Margin;
      colPOMarginCost := tvOverviewPOOrderedCompleteMargin;
    end;

    ASummary := lvOverview.GridView.DataController.Summary;

    vFinalAmount  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colFinalAmount)];
    vFinalCost  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colFinalCost)];

    if (not(VarIsNull(vFinalAmount))) and (not(VarIsNull(vFinalCost))) then
    begin
      BResult := 0;
      if (vFinalAmount > 0) then BResult := (((vFinalAmount - vFinalCost) / vFinalAmount) * 100);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colActualMargin)] := strToFloat(BResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colActualMargin)] := strToFloat('0.00');

    vFinalMarginCost  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colFinalMarginCost)];
    if (not(VarIsNull(vFinalAmount))) and (not(VarIsNull(vFinalMarginCost))) then
    begin
      BResult := 0;
      if (vFinalAmount > 0) then BResult := (((vFinalAmount - vFinalMarginCost) / vFinalAmount) * 100);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colFinalMargin)] := strToFloat(BResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colFinalMargin)] := strToFloat('0.00');

    vPOMarginCost  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colFinalMarginCost)];
    if (not(VarIsNull(vFinalAmount))) and (not(VarIsNull(vPOMarginCost))) then
    begin
      BResult := 0;
      if (vFinalAmount > 0) then BResult := (((vFinalAmount - vPOMarginCost) / vFinalAmount) * 100);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colPOMarginCost)] := strToFloat(BResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colPOMarginCost)] := strToFloat('0.00');
  end;

  // calc group summaries
  procedure CalcGroupSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if lvOverview.GridView = tvOverview then Result := tvOverview.DataController.Groups
    end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      vFinalAmount, vFinalCost, BResult: Variant;
      vFinalMarginCost, vPOMarginCost: Variant;
      colFinalAmount, colFinalCost, colActualMargin, colPOMarginCost: TcxGridColumn;
      colFinalMarginCost, colFinalMargin: TcxGridColumn;
      ASummaryItems: TcxDataSummaryItems;
    begin
      // year to date view
      if lvOverview.GridView = tvOverview then
      begin
        colFinalAmount := tvOverviewFinalized_Amount;
        colFinalCost := tvOverviewPOTotalCost;
        colFinalMarginCost := tvOverviewFinalMarginCost;
        colActualMargin := tvOverviewActualMargin;
        colFinalMargin := tvOverviewFinalized_Margin;
        colPOMarginCost := tvOverviewPOOrderedCompleteMargin;
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];

      vFinalAmount := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colFinalAmount)];
      vFinalCost := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colFinalCost)];
      BResult := 0;
      if (vFinalAmount > 0) then BResult := (((vFinalAmount - vFinalCost) / vFinalAmount) * 100);

      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colActualMargin)] := BResult;

      vFinalMarginCost := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colFinalMarginCost)];
      BResult := 0;
      if (vFinalAmount > 0) then BResult := (((vFinalAmount - vFinalMarginCost) / vFinalAmount) * 100);

      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colFinalMargin)] := BResult;

      vPOMarginCost := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colPOMarginCost)];
      BResult := 0;
      if (vFinalAmount > 0) then BResult := (((vFinalAmount - vPOMarginCost) / vFinalAmount) * 100);

      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colPOMarginCost)] := BResult;
    end;

    // calc all groups
    procedure CalcGroupSummariesByDataGroupIndex(ADataGroupIndex: Integer);
    var
      I: Integer;
    begin
      if Groups.Level[ADataGroupIndex] >= Groups.GroupingItemCount - 1 then exit;

      for I := 0 to Groups.ChildCount[ADataGroupIndex] - 1 do
      begin
        CalcGroupSummary(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
        CalcGroupSummariesByDataGroupIndex(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
      end;
    end;

  begin
    CalcGroupSummariesByDataGroupIndex(-1);
  end;

begin
  CalcFooterSummary;
  CalcGroupSummaries;

end;

procedure TfrmCFMarginComparisonReport.tvOverviewProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := VarToStr((ARecord.Values[AItem.Index]));
  if (ContainsText(ProductLine, 'Manager')) then aStyle := gasBinder.styAccountManager;
  if (ContainsText(ProductLine, 'Design Service')) then AStyle := gasBinder.styDesign;
  if (ContainsText(ProductLine, 'Cabinet')) then AStyle := gasBinder.styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then AStyle := gasBinder.stySolidSurface;
  if (ContainsText(ProductLine, 'CounterTop')) then AStyle := gasBinder.styCounterTop;
  if (ContainsText(ProductLine, 'Flooring')) then AStyle := gasBinder.styFlooring;
  if (ContainsText(ProductLine, 'Tile')) then AStyle := gasBinder.styTile;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then AStyle := gasBinder.styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := gasBinder.styAppliance;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := gasBinder.styWindow;
end;

function TfrmCFMarginComparisonReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result :=
    EncodeDate(dxGetDateElement(ADate, deYear),StartMonthOfQuarter(Adate), 1);
end;

function TfrmCFMarginComparisonReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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

end.
