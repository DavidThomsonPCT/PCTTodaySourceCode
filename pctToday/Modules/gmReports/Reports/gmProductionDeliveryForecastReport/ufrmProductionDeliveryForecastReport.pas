unit ufrmProductionDeliveryForecastReport;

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
  System.UiTypes, cxImageComboBox;

type
  TfrmProductionDeliveryForecastReport = class(TPCTSecureForm)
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
    tvReportID: TcxGridDBColumn;
    tvReportJobNum: TcxGridDBColumn;
    tvReportPart: TcxGridDBColumn;
    tvReportCommitted_Delivery_Date: TcxGridDBColumn;
    tvReportProjectName: TcxGridDBColumn;
    tvReportBuilder: TcxGridDBColumn;
    tvReportMarketingName: TcxGridDBColumn;
    tvReportLot_Num: TcxGridDBColumn;
    tvReportPlan: TcxGridDBColumn;
    tvReportElevation: TcxGridDBColumn;
    tvReportArchitecturalLayout: TcxGridDBColumn;
    tvReportLotStatus: TcxGridDBColumn;
    tvReportStage: TcxGridDBColumn;
    tvReportSelectionStatus: TcxGridDBColumn;
    tvReportpd_Release: TcxGridDBColumn;
    tvReportReleaseDate: TcxGridDBColumn;
    tvReportFinalized_Sales: TcxGridDBColumn;
    tvReportFinalized_Sales_Amount: TcxGridDBColumn;
    tvReportTrueJobMargin: TcxGridDBColumn;
    tvReportCabinetCost: TcxGridDBColumn;
    tvReportComputerCost: TcxGridDBColumn;
    tvReportFactor: TcxGridDBColumn;
    tvReportTotalCost: TcxGridDBColumn;
    tvReportShipped: TcxGridDBColumn;
    tvReportFinalized_Sales_Amount_Gross: TcxGridDBColumn;
    tvReportJobName: TcxGridDBColumn;
    tvReportSalesInitial: TcxGridDBColumn;
    tvReportManagedSelfManaged: TcxGridDBColumn;
    tvReportNoOfUnits: TcxGridDBColumn;
    tvReportSiteReadyDate: TcxGridDBColumn;
    tvReportWeeksToSiteReady: TcxGridDBColumn;
    tvReportWeeksToCommittedDelivery: TcxGridDBColumn;
    qryReportDefault: TFDQuery;
    tvReportIgnoreUnitCount: TcxGridDBColumn;
    tvReportTargetFinalizedAmount: TcxGridDBColumn;
    tvReportpd_POAmount: TcxGridDBColumn;
    tvReportBuildingNumber: TcxGridDBColumn;
    tvReportCalculatedFinalizedColor: TcxGridDBColumn;
    tvReportProjectedReleaseDate: TcxGridDBColumn;
    tvReportProjectType: TcxGridDBColumn;
    tvReportPMComments: TcxGridDBColumn;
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
    procedure tvReportSelectionStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvReportCommitted_Delivery_DateGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvReportCommitted_Delivery_DateGetFilterDisplayText(
      Sender: TcxCustomGridTableItem; const AValue: Variant;
      var ADisplayText: string);
    procedure tvReportDblClick(Sender: TObject);
  private
    YearBeginning,
    YearEnding: TDateTime;
    HitColumn: Integer;
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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
  frmProductionDeliveryForecastReport: TfrmProductionDeliveryForecastReport;

implementation

uses uGasBinder, uGridOperations, udmProductionDeliveryForecastReport, ufrmDateRange,
  ufrmIgnoreUnitCount, uGridComparisons, ufrmSchedulingDEF, ufrmProjectDetails;

{$R *.dfm}

procedure TfrmProductionDeliveryForecastReport.btnDateRangeClick(Sender: TObject);
var
  frmDateRange: TfrmDateRange;
begin
  inherited;
  dsReport.DataSet := qryReport;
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

procedure TfrmProductionDeliveryForecastReport.btnExcelClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdReport, False, True, True, 'xls');
  end;
end;

procedure TfrmProductionDeliveryForecastReport.Clear1Click(Sender: TObject);
var
  CurrentView: TcxGridDBTableView;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdReport.ActiveLevel.GridView);
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
end;

procedure TfrmProductionDeliveryForecastReport.cxTabControl1Change(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  Self.ShowStatusMsg('Loading View...');

  if (cxTabControl1.TabIndex >= 0) AND (cxTabControl1.TabIndex <= 3) then
  begin
    tvReport.DateTimeHandling.Grouping := dtgByDateAndTime;
  end;

  if cxTabControl1.TabIndex = 0 then tvReportCommitted_Delivery_Date.Tag := cGroupByWeek ;
  if cxTabControl1.TabIndex = 1 then tvReportCommitted_Delivery_Date.Tag := cGroupByMonth;
  if cxTabControl1.TabIndex = 2 then tvReportCommitted_Delivery_Date.Tag := cGroupByQuarter;
  if cxTabControl1.TabIndex = 3 then tvReportCommitted_Delivery_Date.Tag := cGroupByYear;


  dsReport.DataSet.Close;
  if TFDQuery(dsReport.DataSet).Params.Count > 0 then
  begin
    qryReport.ParamByName('StartDate').Value := YearBeginning;
    qryReport.ParamByName('EndDate').Value := YearEnding;
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
  end;

  dsReport.DataSet.Open;
  btnCollapseAll.Click;
  Screen.Cursor:= crDefault;
  Self.ShowStatusMsg(' ');
end;

function TfrmProductionDeliveryForecastReport.EndDateOfQuarter(ADate: TDateTime;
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

procedure TfrmProductionDeliveryForecastReport.FormCreate(Sender: TObject);
begin
  FormRev := '1.1c';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmProductionDeliveryForecastReport.FormShow(Sender: TObject);
begin
  inherited;

  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding    := StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption := 'Start Date: 1/1/' + IntToStr(YearOf(Now));

  cxTabControl1Change(Self);
  tvReport.DataController.Groups.FullExpand;
  tvReport.Controller.FocusedRowIndex := 0;

  SaveGridToRegistry(tvReport);
end;

function TfrmProductionDeliveryForecastReport.GetDateQuarterValue(ADate: TDateTime): String;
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

procedure TfrmProductionDeliveryForecastReport.GroupByDayMeetClick(Sender: TObject);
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

procedure TfrmProductionDeliveryForecastReport.GroupByMonthMeetClick(Sender: TObject);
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

procedure TfrmProductionDeliveryForecastReport.GroupByQuarterMeetClick(Sender: TObject);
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

procedure TfrmProductionDeliveryForecastReport.GroupByWeekMeetClick(Sender: TObject);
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

procedure TfrmProductionDeliveryForecastReport.GroupYearMeetClick(Sender: TObject);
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

function TfrmProductionDeliveryForecastReport.StartMonthOfQuarter(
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

procedure TfrmProductionDeliveryForecastReport.tvReportCommitted_Delivery_DateGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText = '12/31/10' then AText := '';
end;

procedure TfrmProductionDeliveryForecastReport.tvReportCommitted_Delivery_DateGetFilterDisplayText(
  Sender: TcxCustomGridTableItem; const AValue: Variant;
  var ADisplayText: string);
begin
  inherited;
  if ADisplayText = '12/31/10' then ADisplayText := '';
end;

procedure TfrmProductionDeliveryForecastReport.tvReportCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProductionDeliveryForecastReport.tvReportCustomDrawGroupCell(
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
        if AViewInfo.GridRecord.Values[I] = '12/31/2310' then
          AViewInfo.Text := 'Week ending: '
        else
          AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by month tag = 2
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        if AViewInfo.GridRecord.Values[I] = '12/31/2310' then
          AViewInfo.Text := 'Month ending: '
        else
          AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by quarter Tag=4
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        if AViewInfo.GridRecord.Values[I] = '12/31/2310' then
          AViewInfo.Text := 'Qtr: '
        else
          AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]));
      end;
    end
    else // by year Tag=3
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        if AViewInfo.GridRecord.Values[I] = '12/31/2310' then
          AViewInfo.Text := 'Year: '
        else
        begin
          DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
          AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
        end;
      end
    end;
  end;
end;

procedure TfrmProductionDeliveryForecastReport.tvReportDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
	iCompare: Integer;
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
  else
  begin
  	CompareGridNullToBottom(TcxGridDBTableView(grdReport.ActiveLevel.GridView), ADataController,
                          ARecordIndex1, ARecordIndex2, AItemIndex, V1, V2, iCompare);
	  Compare:= iCompare;
  end;

//  // default compare
//  else
//  if VarType(V1) = varNull then
//  begin
//    if VarType(V2) = varNull then
//      Compare := 0
//    else
//      Compare := 1
//  end
//  else
//    if VarType(V2) = varNull then
//      Compare := -1
//    else
//      Compare := VarCompare(V1, V2);
end;

procedure TfrmProductionDeliveryForecastReport.tvReportDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
  procedure CalcFooterSummary;
  var
    V1, V2, V3, V4, AResult, BResult: Variant;
    ColCabCost, ColCompCost, ColFactor, ColTrueJobMargin, ColFinalGross, ColTotalCost: TcxGridColumn;
    ASummary: TcxDataSummary;
  begin
    ColCabCost := nil;
    ColCompCost := nil;
    ColFactor := nil;
    ColTrueJobMargin := nil;
    ColFinalGross := nil;
    ColTotalCost := nil;

    // year to date view
    if lvReport.GridView = tvReport then
    begin
      ColCabCost  := tvReportCabinetCost;
      ColCompCost := tvReportComputerCost;
      ColFactor   := tvReportFactor;
      ColTrueJobMargin  := tvReportTrueJobMargin;
      ColFinalGross  := tvReportFinalized_Sales_Amount_Gross;
      ColTotalCost  := tvReportTotalCost;
    end;

    ASummary := lvReport.GridView.DataController.Summary;

    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColCabCost)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColCompCost)];
    V3  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColFinalGross)];
    V4  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColTotalCost)];

    //Cabinet Markup
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then AResult :=   Round((V1 / V2) * 100)/100;  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFactor)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFactor)] := strToFloat('0.0');

    //Job Margin
    if (NOT VarIsNull(V3)) AND (NOT VarIsNull(V4)) then
    begin
      BResult := 0;
      if (V3 > 0) then BResult :=   (((V3 - V4)/ V3) * 100);  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColTrueJobMargin)] := strToFloat(BResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColTrueJobMargin)] := strToFloat('0.0');
  end;

  // calc group summaries
  procedure CalcGropSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if lvReport.GridView = tvReport then
        Result := tvReport.DataController.Groups
      end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V1, V2, V3, V4, AResult, BResult: Variant;
      ColCabCost, ColCompCost, ColFactor, ColTrueJobMargin, ColFinalGross, ColTotalCost: TcxGridColumn;
      ASummaryItems: TcxDataSummaryItems;
    begin
      ColCabCost := nil;
      ColCompCost := nil;
      ColFactor := nil;
      ColTrueJobMargin := nil;
      ColFinalGross := nil;
      ColTotalCost := nil;

      // year to date view
      if lvReport.GridView = tvReport then
      begin
        ColCabCost  := tvReportCabinetCost;
        ColCompCost := tvReportComputerCost;
        ColFactor   := tvReportFactor;
        ColTrueJobMargin  := tvReportTrueJobMargin;
        ColFinalGross  := tvReportFinalized_Sales_Amount_Gross;
        ColTotalCost  := tvReportTotalCost;
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];

      //Cabinet Markup
      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colCabCost)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colCompCost)];
      AResult := 0;
      if (V2 > 0) then AResult := (Round((V1 / V2) * 100))/100;
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColFactor)] := AResult;

      //True Job Margin
      V3 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColFinalGross)];
      V4 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColTotalCost)];
      BResult := 0;
      if (V3 > 0) then BResult :=   (((V3 - V4) / V3) * 100);
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColTrueJobMargin)] := BResult;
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

procedure TfrmProductionDeliveryForecastReport.tvReportDblClick(
  Sender: TObject);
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
  sJobID := VarToStr(tvReport.DataController.GetValue(iRecordID, tvReportID.Index));
  sPCProjectType := VarToStr(tvReport.DataController.GetValue(iRecordID, tvReportProjectType.Index));
  sStage := VarToStr(tvReport.DataController.GetValue(iRecordID, tvReportStage.Index));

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

procedure TfrmProductionDeliveryForecastReport.tvReportEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmProductionDeliveryForecastReport.tvReportMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  s, iRecordID: Integer;
  sJobID: String;
  frmIgnoreUnitCount: TfrmIgnoreUnitCount;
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
    else
    if (HitTest is TcxGridRecordCellHitTest) then
    begin
      if tvReport.Controller.SelectedRecordCount < 1 then exit;
      iRecordID := tvReport.Controller.SelectedRecords[0].RecordIndex;

      frmIgnoreUnitCount := TfrmIgnoreUnitCount.Create(Self);
      try
        sJobID := VarToStr(tvReport.DataController.GetValue(iRecordID, tvReportID.Index));
        frmIgnoreUnitCount.JobID := StrToIntDef(sJobID,0);
        frmIgnoreUnitCount.ShowModal;
      finally
        frmIgnoreUnitCount.Release;
        cxTabControl1Change(Self);
        tvReport.DataController.Groups.FullExpand;
        tvReport.DataController.Search.Locate(tvReportID.Index, sJobID)
      end;
    end;
  end;
end;

procedure TfrmProductionDeliveryForecastReport.tvReportSelectionStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Hold: String;
begin
  inherited;
  Hold := VarToStr(ARecord.Values[Aitem.Index]);
  if (ContainsText(Hold, 'Hold')) then aStyle := dmProductionDeliveryForecastReport.styRed;
  if (ContainsText(Hold, 'Complete')) then aStyle := dmProductionDeliveryForecastReport.styGreen;
  if (ContainsText(Hold, 'Ignore')) then aStyle := dmProductionDeliveryForecastReport.styYellow;
end;

end.

