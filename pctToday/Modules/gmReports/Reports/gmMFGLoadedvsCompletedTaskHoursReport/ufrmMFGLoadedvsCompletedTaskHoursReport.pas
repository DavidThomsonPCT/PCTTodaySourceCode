unit ufrmMFGLoadedvsCompletedTaskHoursReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore,
  dxSkinscxPCPainter, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxCurrencyEdit, cxCalendar,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxControls, cxGridCustomView, cxGrid, cxPC, cxContainer, cxLabel,
  ToolWin, DateUtils, cxDateUtils, cxVariants, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, PCTRefreshButton, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid, cxGridExportLink,
  JvCreateProcess, dxPSContainerLnk, cxDBLookupComboBox, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges, System.Math,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxScrollbarAnnotations, dxBarBuiltInMenu,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, cxHyperLinkEdit, Data.Win.ADODB,
  dxPScxDBEditorLnks, dxPSTextLnk, dxPSImgLnk, dxUIAClasses, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGeometry, dxCustomData,
  cxCustomCanvas, dxCoreGraphics, dxChartCore, dxChartData, dxChartLegend,
  dxChartSimpleDiagram, dxChartXYDiagram, dxChartXYSeriesLineView,
  dxChartXYSeriesAreaView, dxChartMarkers, dxChartXYSeriesBarView,
  dxChartPalette, dxChartControl, dxChartDBData, dxCoreClasses, Vcl.StdCtrls,
  dxmdaset;

type
  TfrmMFGLoadedvsCompletedTaskHoursReport = class(TPCTSecureForm)
    dxComponentPrinter1: TdxComponentPrinter;
    cxGridPopupMenu1: TcxGridPopupMenu;
    SaveDialog1: TSaveDialog;
    dxComponentPrinter1Link1: TdxGridReportLink;
    dsReport: TDataSource;
    qryReport: TFDQuery;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    cxTabSheet2: TcxTabSheet;
    cxTabControl1: TcxTabControl;
    grdReport: TcxGrid;
    tvReport: TcxGridDBTableView;
    tvReportWeekDays: TcxGridDBColumn;
    tvReportCalendarDays: TcxGridDBColumn;
    tvReportOfficeWorkdays: TcxGridDBColumn;
    tvReportTotalTeamMembers: TcxGridDBColumn;
    tvReportMfgWorkHours: TcxGridDBColumn;
    tvReportLoadTaskHoursAct: TcxGridDBColumn;
    tvReportLoadedShopHour: TcxGridDBColumn;
    tvReportCompletedLoad: TcxGridDBColumn;
    tvReportCompletedShopHour: TcxGridDBColumn;
    tvReportCompletedLoadAdjusted: TcxGridDBColumn;
    tvReportLoadedCompleteHours: TcxGridDBColumn;
    tvReportLoadCompletedDiff: TcxGridDBColumn;
    tvReportHoursBehind: TcxGridDBColumn;
    tvReportLoadTaskHoursSWO: TcxGridDBColumn;
    tvReportCompletedLoadSWO: TcxGridDBColumn;
    tvReportFinalized: TcxGridDBColumn;
    lvReport: TcxGridLevel;
    dxChartControl1: TdxChartControl;
    qryGraph: TFDQuery;
    dsGraph: TDataSource;
    dxChartControl1XYDiagram1: TdxChartXYDiagram;
    dxChartControl1XYSeries1: TdxChartXYSeries;
    dxChartControl1XYSeries2: TdxChartXYSeries;
    tvReportCompletedLoadAdjustedEstAct: TcxGridDBColumn;
    tvReportLoadTaskHoursEst: TcxGridDBColumn;
    tvReportLoadTaskHours: TcxGridDBColumn;
    tvReportCalcLoadTaskHours: TcxGridDBColumn;
    tvReportAdjCompPerShopHours: TcxGridDBColumn;
    tvReportWeekOffset: TcxGridDBColumn;
    qryStartEndDates: TFDQuery;
    qryMemory: TdxMemData;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TToolButton;
    ToolButton3: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnSetUp: TPCTPageSetup;
    ToolButton4: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExport: TToolButton;
    ToolButton5: TToolButton;
    btnDateRange: TToolButton;
    lblDateRange: TcxLabel;
    tvReportLoadedCompleteAdjustedHours: TcxGridDBColumn;
    tvReportCumulativeAmount2: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdSalesByQuarterCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure tvReportDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvReportCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure cxTabControl1Change(Sender: TObject);
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    function GetDateQuarterValue(ADate: TDateTime): String;
    procedure btnDateRangeClick(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure btnResetGridClick(Sender: TObject);
    procedure tvReportEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvReportWeekDaysStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure cxPageControl1Change(Sender: TObject);
    procedure tvReportCompletedLoadAdjustedStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvReportLoadTaskHoursStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvReportStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
    procedure tvReportDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure tvReportTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems18GetText(
      Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
      var AText: string);
    procedure qryReportAfterOpen(DataSet: TDataSet);
  private
    { Private declarations }
    procedure StartEndDates(var sStartDate, sEndDate: string);
    procedure GetLastValues(const aDate:String; var sHoursBehind, sCumulative: String);
  public
    { Public declarations }
    YearBeginning,
    YearEnding: TDateTime;
  end;

var
  frmMFGLoadedvsCompletedTaskHoursReport: TfrmMFGLoadedvsCompletedTaskHoursReport;
  LOCAL_APP_FOLDER:   String;
  SHARED_APP_FOLDER:  String;
  SHARED_ROOT_FOLDER: String;

  const
    cGroupByWeek    = 1;
    cGroupByMonth   = 2;
    cGroupByQuarter = 3;
    cGroupByYear    = 4;

implementation

uses
  udmMFGLoadedvsCompletedTaskHoursReport, ufrmDateRange, ufrmAbout, uAssocExec, pctUserClass,
  uGasBinder, ufrmProgress, strUtils, udmGasBinder, uGridOperations;

{$R *.dfm}

procedure TfrmMFGLoadedvsCompletedTaskHoursReport.FormCreate(Sender: TObject);
begin
  FormRev:= '1.1n';
  inherited;
  TdxVisualRefinements.Reset;

  // set app server var
  LOCAL_APP_FOLDER   := '.\modules\';
  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';
end;

procedure TfrmMFGLoadedvsCompletedTaskHoursReport.FormShow(Sender: TObject);
var
  sStartDate, sEndDate: String;
begin
  inherited;
  cxPageControl1.ActivePageIndex := 0;

  StartEndDates(sStartDate, sEndDate);

  tvReport.DataController.Filter.BeginUpdate;
  try
    tvReport.DataController.Filter.Root.Clear;
    tvReport.DataController.Filter.Root.AddItem(tvReportCalendarDays, foGreaterEqual, sStartDate, sStartDate);
    tvReport.DataController.Filter.Root.AddItem(tvReportCalendarDays, foLessEqual, sEndDate, sEndDate);
  finally
    tvReport.DataController.Filter.Active := True;
    tvReport.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvReport);
  YearBeginning:= StrToDate(sStartDate);
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(Now)+1));
  lblDateRange.Caption:= 'Start Date: 1/1/' + sStartDate + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now)+1);
  cxTabControl1Change(self);
end;

procedure TfrmMFGLoadedvsCompletedTaskHoursReport.grdSalesByQuarterCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
    if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmMFGLoadedvsCompletedTaskHoursReport.qryReportAfterOpen(
  DataSet: TDataSet);
begin
  inherited;
  qryMemory.Close;
  qryMemory.LoadFromDataSet(DataSet);
  qryMemory.Open;
end;

procedure TfrmMFGLoadedvsCompletedTaskHoursReport.cxPageControl1Change(
  Sender: TObject);
begin
  inherited;
  if cxPageControl1.ActivePageIndex = 0 then
  begin
    btnRefreshGrid.Enabled := True;
    btnResetGrid.Enabled := True;
    btnPrint.Enabled := True;
    btnPreview.Enabled := True;
    btnSetUp.Enabled := True;
    btnCollapseAll.Enabled := True;
    btnExpandAll.Enabled := True;
    btnExport.Enabled := True;
  end
  else
  begin
    btnRefreshGrid.Enabled := False;
    btnResetGrid.Enabled := False;
    btnPrint.Enabled := False;
    btnPreview.Enabled := False;
    btnSetUp.Enabled := False;
    btnCollapseAll.Enabled := False;
    btnExpandAll.Enabled := False;
    btnExport.Enabled := False;
//    if not(qryGraph.Active) then
//    begin
//      qryGraph.Close;
//      qryGraph.ParamByName('StartDate').AsDateTime := YearBeginning;
//      qryGraph.ParamByName('EndDate').AsDateTime := YearEnding;
//      qryGraph.Open();
//    end;
  end;
end;

procedure TfrmMFGLoadedvsCompletedTaskHoursReport.cxTabControl1Change(Sender: TObject);
var
  StartTime: TDateTime;
  TotalTime: Integer;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  Self.ShowStatusMsg('Loading grid view...');

  if (cxTabControl1.TabIndex >= 0) AND (cxTabControl1.TabIndex <= 3) then
  begin
    tvReport.DateTimeHandling.Grouping := dtgByDateAndTime;
  end;

  if cxTabControl1.TabIndex = 0 then tvReportCalendarDays.Tag := cGroupByWeek ;
  if cxTabControl1.TabIndex = 1 then tvReportCalendarDays.Tag := cGroupByMonth;
  if cxTabControl1.TabIndex = 2 then tvReportCalendarDays.Tag := cGroupByQuarter;
  if cxTabControl1.TabIndex = 3 then tvReportCalendarDays.Tag := cGroupByYear;

  qryReport.Close;
  qryReport.ParamByName('StartDate').Value := YearBeginning;
  qryReport.ParamByName('EndDate').Value := YearEnding;
  StartTime := Now;
  qryReport.Open();
  lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);

  btnCollapseAll.Click;
  Screen.Cursor:= crDefault;
  TotalTime:= SecondsBetween(StartTime, Now);
  Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');
end;

procedure TfrmMFGLoadedvsCompletedTaskHoursReport.tvReportDataControllerCompare(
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

procedure TfrmMFGLoadedvsCompletedTaskHoursReport.tvReportDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);

  procedure CalcFooterSummary;
  var
    V1, V2, V3: Variant;
    colDiff, colHours, colDate : TcxGridColumn;
    ASummary: TcxDataSummary;
    sHoursBehind, sCumulative: String;
  begin
    colDiff := nil;
    colHours := nil;
    colDate := nil;

    if lvReport.GridView = tvReport then
    begin
      colDiff  := tvReportLoadCompletedDiff;
      colHours := tvReportHoursBehind;
      colDate := tvReportCalendarDays;
    end;

    ASummary := lvReport.GridView.DataController.Summary;

    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colDiff)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colHours)];
    V3  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colDate)];

    if not(VarIsNull(V3)) and (qryMemory.Active) then
    begin
      GetLastValues(VartoStr(V3), sHoursBehind, sCumulative);
      if Length(sHoursBehind) > 0 then ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colHours)] := strToFloat(sHoursBehind);
      if Length(sCumulative) > 0 then ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colDiff)] := strToFloat(sCumulative);
    end;
  end;

  // calc group summaries
  procedure CalcGropSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if lvReport.GridView = tvReport then Result := tvReport.DataController.Groups
    end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V1, V2, V3: Variant;
      colDiff, colHours, colDate : TcxGridColumn;
      ASummaryItems: TcxDataSummaryItems;
      sHoursBehind, sCumulative: String;
    begin
      colDiff := nil;
      colHours := nil;
      colDate := nil;

      if lvReport.GridView = tvReport then
      begin
        colDiff  := tvReportLoadCompletedDiff;
        colHours := tvReportHoursBehind;
        colDate := tvReportCalendarDays;
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];
      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colDiff)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colHours)];
      V3 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colDate)];

      if not(VarIsNull(V3)) and (qryMemory.Active) then
      begin
        GetLastValues(VartoStr(V3), sHoursBehind, sCumulative);

        if Length(sHoursBehind) > 0 then ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colHours)] := strToFloat(sHoursBehind);
        if Length(sCumulative) > 0 then ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colDiff)] := strToFloat(sCumulative);
      end;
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

begin
  CalcGropSummaries;
  CalcFooterSummary;
end;

procedure TfrmMFGLoadedvsCompletedTaskHoursReport.tvReportEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmMFGLoadedvsCompletedTaskHoursReport.tvReportLoadTaskHoursStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Load, Actual, Estimated, Calculated: TcxCustomGridTableItem;
  rLoad, rActual, rEstimated, rCalculated: Real;
begin
  inherited;
  rLoad := 0;
  rActual := 0;
  rEstimated := 0;
  rCalculated := 0;

  Load := (Sender as TcxGridDBTableView).GetColumnByFieldName('LoadTaskHours');
  Actual := (Sender as TcxGridDBTableView).GetColumnByFieldName('LoadTaskHoursAct');
  Estimated := (Sender as TcxGridDBTableView).GetColumnByFieldName('LoadTaskHoursEst');
  Calculated := (Sender as TcxGridDBTableView).GetColumnByFieldName('CalcLoadTaskHours');

  if (Load <> nil) then rLoad := StrToFLoatDEF(VarToStr(ARecord.Values[Load.Index]),0);
  if (Actual <> nil) then rActual := StrToFLoatDEF(VarToStr(ARecord.Values[Actual.Index]),0);
  if (Estimated <> nil) then rEstimated := StrToFLoatDEF(VarToStr(ARecord.Values[Estimated.Index]),0);
  if (Calculated <> nil) then rCalculated := StrToFLoatDEF(VarToStr(ARecord.Values[Calculated.Index]),0);

  if (RoundTo(rLoad, -1) = RoundTo(rActual, -1)) and (RoundTo(rCalculated, -1) > 0) then AStyle := dmMFGLoadedvsCompletedTaskHoursReport.styActual
  else
  if (RoundTo(rLoad, -1) = RoundTo(rEstimated, -1)) and (RoundTo(rCalculated, -1) > 0) then AStyle := dmMFGLoadedvsCompletedTaskHoursReport.styEstimated
  else
    if RoundTo(rCalculated, -1) > 0 then AStyle := dmMFGLoadedvsCompletedTaskHoursReport.styCalculated;
end;

procedure TfrmMFGLoadedvsCompletedTaskHoursReport.tvReportStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  calDate: TcxCustomGridTableItem;
  today: string;
begin
  inherited;
  calDate := (Sender as TcxGridDBTableView).GetColumnByFieldName('CalendarDays');
  today := FormatDateTime('m/d/yyyy',Now);

  if (calDate <> nil) and
      (VarToStr(ARecord.Values[calDate.Index]) = today) then
    aStyle := dmMFGLoadedvsCompletedTaskHoursReport.styBold;
end;

procedure TfrmMFGLoadedvsCompletedTaskHoursReport.tvReportTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems18GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: string);
begin
  inherited;
  AText := '';
end;

procedure TfrmMFGLoadedvsCompletedTaskHoursReport.tvReportWeekDaysStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  cellValue: String;
begin
  inherited;
  cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if (ContainsText(cellValue, 'Monday')) then aStyle := dmMFGLoadedvsCompletedTaskHoursReport.styMonday
  else
  if (ContainsText(cellValue, 'Tuesday')) then aStyle := dmMFGLoadedvsCompletedTaskHoursReport.styTuesday
  else
  if (ContainsText(cellValue, 'Wednesday')) then aStyle := dmMFGLoadedvsCompletedTaskHoursReport.styWednesday
  else
  if (ContainsText(cellValue, 'Thursday')) then aStyle := dmMFGLoadedvsCompletedTaskHoursReport.styThursday
  else
  if (ContainsText(cellValue, 'Friday')) then aStyle := dmMFGLoadedvsCompletedTaskHoursReport.styFriday
  else
  if (ContainsText(cellValue, 'Sauturday')) then aStyle := dmMFGLoadedvsCompletedTaskHoursReport.stySaturday;
end;

function TfrmMFGLoadedvsCompletedTaskHoursReport.GetDateQuarterValue(ADate: TDateTime): String;
var
  sqtr, sYr: string;
  i, iQtr: integer;
begin
  iQtr := 0;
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


procedure TfrmMFGLoadedvsCompletedTaskHoursReport.GetLastValues(
  const aDate: String; var sHoursBehind, sCumulative: String);
var
  sDate: String;
  dtDate: TDateTime;
begin
  sHoursBehind := '';
  sCumulative := '';

  if not(qryMemory.Active) then exit;

  dtDate := StrToDate(aDate);
  for var I := 0 to 10 do
  begin
    sDate := FormatDateTime('MM/DD/YYYY', dtDate-I);
    if qryMemory.Locate('CalendarDays',sDate,[]) then
    begin
      sHoursBehind := qryMemory.FieldByName('HoursBehind').AsString;
      sCumulative := qryMemory.FieldByName('CumulativeAmount').AsString;
      exit;
    end;
  end;
end;

function TfrmMFGLoadedvsCompletedTaskHoursReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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


procedure TfrmMFGLoadedvsCompletedTaskHoursReport.btnExportClick(Sender: TObject);
begin
  inherited;
    with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, grdReport, False, True, True, 'xls');
  end;
end;

procedure TfrmMFGLoadedvsCompletedTaskHoursReport.btnResetGridClick(Sender: TObject);
begin
  inherited;
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)+1));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now)+1);
  LoadGridFromRegistry(TcxGridDBTableView(lvReport.GridView));
  btnRefreshGrid.Click;
end;

function TfrmMFGLoadedvsCompletedTaskHoursReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear),StartMonthOfQuarter(Adate), 1);
end;

procedure TfrmMFGLoadedvsCompletedTaskHoursReport.StartEndDates(var sStartDate,
  sEndDate: string);
begin
  qryStartEndDates.Close;
  qryStartEndDates.Open();
  if qryStartEndDates.RecordCount = 1 then
  begin
    sStartDate := qryStartEndDates.FieldByName('StartDate').AsString;
    sEndDate := qryStartEndDates.FieldByName('EndDate').AsString;
  end;
  qryStartEndDates.Close;
end;

function TfrmMFGLoadedvsCompletedTaskHoursReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
var
  AMonth, AYear: Integer;
begin
  AYear := dxGetDateElement(ADate, deYear);
  AMonth := StartMonthOfQuarter(ADate) + 2;
  Result := EncodeDate(AYear, AMonth, MonthDays[IsLeapYear(AYear), AMonth]);
  if not AIgnoreTime then
    Result := Result + EncodeTime(23,59,59,999);
end;

procedure TfrmMFGLoadedvsCompletedTaskHoursReport.tvReportCompletedLoadAdjustedStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  UhOhColumn: TcxCustomGridTableItem;
begin
  inherited;
  UhOhColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('CompletedLoadAdjustedEstAct');

  if (UhOhColumn <> nil) and
     (VarToStr(ARecord.Values[UhOhColumn.Index]) = 'Est') then
    aStyle := dmMFGLoadedvsCompletedTaskHoursReport.styEstimate;
end;

procedure TfrmMFGLoadedvsCompletedTaskHoursReport.tvReportCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
  sWeekNumber: String;
begin
  inherited;

  with TcxGridDBTableView(Sender) do
  begin
    sWeekNumber := '         Week #: '+VarToStr(DataController.DisplayTexts[AViewInfo.GridRecord.Recordindex,GetColumnByFieldName('WeekOffset').Index]);
  end;

  for I := 0 to TcxGridDBTableView(lvReport.GridView).ItemCount - 1 do
  begin   // Iterate
    // by week
    if (Pos(TcxGridDBTableView(lvReport.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
       (TcxGridDBTableView(lvReport.GridView).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I]))) + sWeekNumber
      else
        AViewInfo.Text := 'Week ending: (BLANK) '+sWeekNumber;
    end                                                                             
    // by month 
    else
    if (Pos(TcxGridDBTableView(lvReport.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
        (TcxGridDBTableView(lvReport.GridView).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I]))) + sWeekNumber
      else
        AViewInfo.Text := 'Month ending: (BLANK) ' + sWeekNumber;
    end
    // by quarter Tag=4
    else
    if (Pos(TcxGridDBTableView(lvReport.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvReport.GridView).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I])) + sWeekNumber
      else
        AViewInfo.Text := 'Qtr: (BLANK) ' + sWeekNumber;
    end
    // by year Tag=5
    else if (Pos(TcxGridDBTableView(lvReport.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvReport.GridView).Items[I].Tag = cGroupByYear) then
      begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ' + sWeekNumber;
      end
      else
        AViewInfo.Text := 'Year: (BLANK) ' + sWeekNumber;
    end;
  end;    // for
end;

procedure TfrmMFGLoadedvsCompletedTaskHoursReport.btnDateRangeClick(Sender: TObject);
begin
  inherited;
  if frmDateRange = nil then
    Application.CreateForm(TfrmDateRange, frmDateRange);

  with frmDateRange do
  begin
    top:= btnDateRange.Top + 20; //header height
    left:= btnDateRange.Left + btnDateRange.Width;
    if ShowModal = mrOK then
    begin
      YearBeginning := dtStartDate;
      YearEnding    := dtEndDate;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      Application.ProcessMessages;
      cxTabControl1Change(self);

//      qryGraph.Close;
//      qryGraph.ParamByName('StartDate').AsDateTime := YearBeginning;
//      qryGraph.ParamByName('EndDate').AsDateTime := YearEnding;
//      qryGraph.Open();

    end;
  end;    // with
    
end;

end.
