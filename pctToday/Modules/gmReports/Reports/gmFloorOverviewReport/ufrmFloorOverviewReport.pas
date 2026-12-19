unit ufrmFloorOverviewReport;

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
  cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPScxDBEditorLnks, dxPSTextLnk,
  dxScrollbarAnnotations, cxMemo, Data.Win.ADODB, dxBarBuiltInMenu, dxPSPrVwAdv,
  dxPSPrVwRibbon, Vcl.AppEvnts;

type
  TfrmFloorOverviewReport = class(TPCTSecureForm)
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter1: TdxComponentPrinter;
    cxTabControl1: TcxTabControl;
    SaveDialog1: TSaveDialog;
    JvCreateProcess: TJvCreateProcess;
    dxComponentPrinter1Link1: TdxGridReportLink;
    grdOverview: TcxGrid;
    tvOverview: TcxGridDBTableView;
    lvOverview: TcxGridLevel;
    tvOverviewFloorID: TcxGridDBColumn;
    tvOverviewID: TcxGridDBColumn;
    tvOverviewJobNum: TcxGridDBColumn;
    tvOverviewPart: TcxGridDBColumn;
    tvOverviewContractor: TcxGridDBColumn;
    tvOverviewJob_Name: TcxGridDBColumn;
    tvOverviewJob_Location: TcxGridDBColumn;
    tvOverviewSales_Initial: TcxGridDBColumn;
    tvOverviewShipped: TcxGridDBColumn;
    tvOverviewLogBy: TcxGridDBColumn;
    tvOverviewAppStage: TcxGridDBColumn;
    tvOverviewMarkets: TcxGridDBColumn;
    tvOverviewReportDate: TcxGridDBColumn;
    tvOverviewReportAmount: TcxGridDBColumn;
    tvOverviewBidDate: TcxGridDBColumn;
    tvOverviewBidAmount: TcxGridDBColumn;
    tvOverviewSoldDate: TcxGridDBColumn;
    tvOverviewSoldAmount: TcxGridDBColumn;
    tvOverviewFinalizedDate: TcxGridDBColumn;
    tvOverviewFinalizedAmount: TcxGridDBColumn;
    tvOverviewShippedDate: TcxGridDBColumn;
    tvOverviewShippedAmount: TcxGridDBColumn;
    tvOverviewLostBidDate: TcxGridDBColumn;
    tvOverviewLostBidAmount: TcxGridDBColumn;
    tvOverviewLostSaleDate: TcxGridDBColumn;
    tvOverviewLostSaleAmount: TcxGridDBColumn;
    tvOverviewSSJobDescription: TcxGridDBColumn;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefresh: TToolButton;
    btnResetFilters: TToolButton;
    ToolButton4: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton5: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExport: TToolButton;
    btnDateRange: TToolButton;
    ToolButton7: TToolButton;
    tvOverviewSSSalesRep: TcxGridDBColumn;
    tvOverviewmFinalizedAmount: TcxGridDBColumn;
    tvOverviewmGrossProfit: TcxGridDBColumn;
    tvOverviewMargin: TcxGridDBColumn;
    dsOverview: TDataSource;
    Panel1: TPanel;
    tvOverviewAccountManager: TcxGridDBColumn;
    tvOverviewProductLine: TcxGridDBColumn;
    srProductLines: TcxStyleRepository;
    styDesignService: TcxStyle;
    styCabinets: TcxStyle;
    stySolidSurface: TcxStyle;
    styFloor: TcxStyle;
    styAppliances: TcxStyle;
    styWindow: TcxStyle;
    styAccountManager: TcxStyle;
    styAdmin: TcxStyle;
    styWood: TcxStyle;
    styCarpet: TcxStyle;
    styTile: TcxStyle;
    qryOverview: TADODataSet;
    tvOverviewInstalledDate: TcxGridDBColumn;
    qryOverviewinclFloor: TADODataSet;
    lblDateRange: TcxLabel;
    btnInclFloor: TToolButton;
    tvOverviewKeyID: TcxGridDBColumn;
    tvOverviewCabBidAmount: TcxGridDBColumn;
    tvOverviewCabBidDate: TcxGridDBColumn;
    tvOverviewSalesMargin: TcxGridDBColumn;
    tvOverviewGrossProfit: TcxGridDBColumn;
    tvOverviewMarginPOComplete: TcxGridDBColumn;
    tvOverviewPOCompleteGrossProfit: TcxGridDBColumn;
    tvOverviewDifference: TcxGridDBColumn;
    tvOverviewFinalized_Margin: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure btnRefreshClick(Sender: TObject);
    procedure btnResetFiltersClick(Sender: TObject);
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
    procedure tvAppOverviewDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvOverviewDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure tvOverviewProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure btnInclFloorClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    YearBeginning,
    YearEnding: TDateTime;
  end;

const
  // grouping constants
  cGroupByWeek    = 2;
  cGroupByMonth   = 3;
  cGroupByQuarter = 4;
  cGroupByYear    = 5;

var
  frmFloorOverviewReport: TfrmFloorOverviewReport;
  LOCAL_APP_FOLDER:   String;
  SHARED_APP_FOLDER:  String;
  SHARED_ROOT_FOLDER: String;

implementation

uses
  udmFloorOverviewReport, StrUtils, ufrmDateRange, uGridOperations, ufrmAbout,
  uAssocExec, pctUserClass, uGasBinder, ufrmProgress, udmGasBinder;

{$R *.dfm}

// implement a date range
procedure TfrmFloorOverviewReport.btnDateRangeClick(Sender: TObject);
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

procedure TfrmFloorOverviewReport.btnExportClick(Sender: TObject);
begin
  inherited;
    with SaveDialog1 do
    begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute then
      ExportGridToExcel(SaveDialog1.FileName, grdOverview, False, True, True, 'xls');
  end;
end;

procedure TfrmFloorOverviewReport.btnInclFloorClick(Sender: TObject);
begin
  inherited;
  cxTabControl1Change(self);
end;

procedure TfrmFloorOverviewReport.btnRefreshClick(Sender: TObject);
begin
  inherited;
  cxTabControl1Change(self);
end;

procedure TfrmFloorOverviewReport.btnResetFiltersClick(Sender: TObject);
begin
  inherited;
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  LoadGridFromRegistry(TcxGridDBTableView(lvOverview.GridView));
  btnRefresh.Click;
end;

procedure TfrmFloorOverviewReport.FormCreate(Sender: TObject);
begin
  FormRev := '2.0q';
  inherited;
  TdxVisualRefinements.Reset;
  WindowState := wsMaximized;

  LOCAL_APP_FOLDER   := '.\modules\';
  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';
end;

procedure TfrmFloorOverviewReport.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(tvOverview);

  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(Now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  cxTabControl1Change(self);
end;

 procedure TfrmFloorOverviewReport.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
  i: Integer;
  j: Integer;
begin
  inherited;

  Screen.Cursor := crSQLWait;
  Self.ShowStatusMsg('Loading finalized view...');
  dxComponentPrinter1Link1.ReportTitle.Text := 'Finalized Sales';
  lvOverview.GridView:= tvOverview;
  qryOverview.Close;
  qryOverviewinclFloor.Close;
  btnDateRange.Enabled := (cxTabControl1.TabIndex > 1);

  if (cxTabControl1.TabIndex < 2) then
    tvOverviewReportDate.DateTimeGrouping := dtgbyDate
  else
    tvOverviewReportDate.DateTimeGrouping := dtgbyDateAndTime;


  // Sold - YTD   set grouping based on tab
  if (cxTabControl1.TabIndex >= 0) AND (cxTabControl1.TabIndex <= 5) then
  begin
    tvOverviewReportDate.GroupIndex := 0;
    tvOverviewAppStage.GroupIndex := 1;
    tvOverviewSSSalesRep.GroupIndex := 2;
    tvOverviewMarkets.GroupIndex := -1;
  end;

  if cxTabControl1.TabIndex = 6 then
  begin
    tvOverviewReportDate.GroupIndex := 0;
    tvOverviewAppStage.GroupIndex := -1;
    tvOverviewSSSalesRep.GroupIndex := -1;
    tvOverviewMarkets.GroupIndex := 1;
  end;

  tvOverviewReportDate.Tag := 0;
  if cxTabControl1.TabIndex = 2 then tvOverviewReportDate.Tag := cGroupByWeek ;
  if cxTabControl1.TabIndex = 3 then tvOverviewReportDate.Tag := cGroupByMonth;
  if cxTabControl1.TabIndex = 4 then tvOverviewReportDate.Tag := cGroupByQuarter;
  if cxTabControl1.TabIndex = 5 then tvOverviewReportDate.Tag := cGroupByYear;

  lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);

  if (cxtabControl1.TabIndex = 0) then
  begin
    WeekBeginning := StartOfTheWeek(DateOf(Now));
    WeekEnding    := EndOfTheWeek(DateOf(Now));
    if btnInclFloor.Down then
    begin
      qryOverviewinclFloor.Parameters.ParamByName('StartDate').Value := WeekBeginning;
      qryOverviewinclFloor.Parameters.ParamByName('EndDate').Value := WeekEnding;
    end
    else
    begin
      qryOverview.Parameters.ParamByName('StartDate').Value := WeekBeginning;
      qryOverview.Parameters.ParamByName('EndDate').Value := WeekEnding;
    end;
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
  end
  //  last week
  else
  if  (cxtabControl1.TabIndex = 1) then
  begin
    WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
    WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);
    if btnInclFloor.Down then
    begin
      qryOverviewinclFloor .Parameters.ParamByName('StartDate').Value := WeekBeginning;
      qryOverviewinclFloor.Parameters.ParamByName('EndDate').Value := WeekEnding;
    end
    else
    begin
      qryOverview.Parameters.ParamByName('StartDate').Value := WeekBeginning;
      qryOverview.Parameters.ParamByName('EndDate').Value := WeekEnding;
    end;
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
  end
  //other views
  else
  begin
    if btnInclFloor.Down then
    begin
      qryOverviewinclFloor .Parameters.ParamByName('StartDate').Value := YearBeginning;
      qryOverviewinclFloor.Parameters.ParamByName('EndDate').Value := YearEnding;
    end
    else
    begin
      qryOverview.Parameters.ParamByName('StartDate').Value := YearBeginning;
      qryOverview.Parameters.ParamByName('EndDate').Value := YearEnding;
    end;
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
  end;
  if btnInclFloor.Down then
  begin
    dsOverview.DataSet := qryOverviewinclFloor;
    qryOverviewinclFloor.Open;
  end
  else
  begin
    dsOverview.DataSet := qryOverview;
    qryOverview.Open;
  end;

	// free resources
  PCTCollapseAll1.Click;
  Screen.Cursor:= crDefault;
  Self.ShowStatusMsg(' ');
end;

// return the quarter a date is in
function TfrmFloorOverviewReport.GetDateQuarterValue(ADate: TDateTime): String;
var
  sqtr, sYr: string;
  i, iQtr: integer;
begin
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

// return starting month of quarter
function TfrmFloorOverviewReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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

procedure TfrmFloorOverviewReport.tvOverviewCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmFloorOverviewReport.tvOverviewCustomDrawGroupCell(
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

procedure TfrmFloorOverviewReport.tvOverviewDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);

  procedure CalcFooterSummary;
  var
    V1, V2, BResult: Variant;
    colFinalized, colmGrossProfit, colMargin, colAmount, colSalesMargin,
    colPOProfit, colPOMargin, colSalesGrossProfit, colFinalMargin: TcxGridColumn;
    ASummary: TcxDataSummary;
  begin
    if lvOverview.GridView = tvOverview then
    begin
      colFinalized   := tvOverviewmFinalizedAmount;
      colmGrossProfit := tvOverviewmGrossProfit;
      colMargin      := tvOverviewMargin;
      colSalesGrossProfit := tvOverviewGrossProfit;
      colAmount := tvOverviewReportAmount;
      colSalesMargin := tvOverviewSalesMargin;
      colPOProfit := tvOverviewPOCompleteGrossProfit;
      colPOMargin := tvOverviewMarginPOComplete;
      colFinalMargin := tvOverviewFinalized_Margin;
    end;

    ASummary := lvOverview.GridView.DataController.Summary;

    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colmGrossProfit)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColFinalized)];

    if (not(VarIsNull(V1))) and (not(VarIsNull(V2))) then
    begin
      BResult := 0;
      if (V2 > 0) then BResult :=  ((V1 / V2) * 100);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colMargin)] := strToFloat(BResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colMargin)] := strToFloat('0.00');

    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colSalesGrossProfit)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colAmount)];

    if (not(VarIsNull(V1))) and (not(VarIsNull(V2))) then
    begin
      BResult := 0;
      if (V2 > 0) then BResult :=  ((V1 / V2) * 100);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colSalesMargin)] := strToFloat(BResult);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colFinalMargin)] := strToFloat(BResult);
    end
    else
    begin
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colSalesMargin)] := strToFloat('0.00');
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colFinalMargin)] := strToFloat('0.00');
    end;

    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colPOProfit)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colAmount)];

    if (not(VarIsNull(V1))) and (not(VarIsNull(V2))) then
    begin
      BResult := 0;
      if (V2 > 0) then BResult :=  ((V1 / V2) * 100);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colPOMargin)] := strToFloat(BResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colPOMargin)] := strToFloat('0.00');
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
      V1, V2, BResult: Variant;
      ASummaryItems: TcxDataSummaryItems;
      colFinalized, colmGrossProfit, colMargin, colAmount, colSalesMargin,
      colPOProfit, colPOMargin, colSalesGrossProfit, colFinalMargin: TcxGridColumn;
    begin
      // year to date view
      if lvOverview.GridView = tvOverview then
      begin
        ColFinalized := tvOverviewmFinalizedAmount;
        colmGrossProfit := tvOverviewmGrossProfit;
        colMargin := tvOverviewMargin;

        colSalesGrossProfit := tvOverviewGrossProfit;
        colAmount := tvOverviewReportAmount;
        colSalesMargin := tvOverviewSalesMargin;
        colPOProfit := tvOverviewPOCompleteGrossProfit;
        colPOMargin := tvOverviewMarginPOComplete;
        colFinalMargin := tvOverviewFinalized_Margin;
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];

      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colmGrossProfit)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColFinalized)];
      BResult := 0;
      if (V2 > 0) then BResult := ((V1 / V2) * 100);
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colMargin)] := BResult;

      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colSalesGrossProfit)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colAmount)];
      BResult := 0;
      if (V2 > 0) then BResult := ((V1 / V2) * 100);
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colSalesMargin)] := BResult;
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colFinalMargin)] := BResult;

      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colPOProfit)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colAmount)];
      BResult := 0;
      if (V2 > 0) then BResult := ((V1 / V2) * 100);
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colPOMargin)] := BResult;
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

procedure TfrmFloorOverviewReport.tvOverviewProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := VarToStr(ARecord.Values[AItem.Index]);
  if (ContainsText(ProductLine, 'Manager')) then aStyle := styAccountManager;
  if (ContainsText(ProductLine, 'Design Service')) then AStyle := styDesignService;
  if (ContainsText(ProductLine, 'Cabinet')) then AStyle := styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then AStyle := stySolidSurface;
  if (ContainsText(ProductLine, 'Flooring')) then AStyle := styFloor;
  if (ContainsText(ProductLine, 'Tile')) then AStyle := styTile;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := styWood;
  if (ContainsText(ProductLine, 'Carpet')) then AStyle := styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := styAppliances;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := styWindow;
end;

procedure TfrmFloorOverviewReport.tvAppOverviewDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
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

function TfrmFloorOverviewReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear),
              StartMonthOfQuarter(Adate), 1);
end;

function TfrmFloorOverviewReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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
