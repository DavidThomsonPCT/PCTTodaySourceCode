unit ufrmLateChangesReport;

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
  TfrmLateChangesReport = class(TPCTSecureForm)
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
    tvReportBuilder: TcxGridDBColumn;
    tvReportBuilderID: TcxGridDBColumn;
    tvReportProjectName: TcxGridDBColumn;
    tvReportProjectID: TcxGridDBColumn;
    tvReportJobNum: TcxGridDBColumn;
    tvReportPart: TcxGridDBColumn;
    tvReportJobID: TcxGridDBColumn;
    tvReportLot_Num: TcxGridDBColumn;
    tvReportPlan: TcxGridDBColumn;
    tvReportArchitecturalLayout: TcxGridDBColumn;
    tvReportpd_Release: TcxGridDBColumn;
    tvReportPCONumber: TcxGridDBColumn;
    tvReportLateChangeCategoryID: TcxGridDBColumn;
    tvReportLateChangeCategory: TcxGridDBColumn;
    tvReportLateChangeRequestDate: TcxGridDBColumn;
    tvReportLateChangeRequestBy: TcxGridDBColumn;
    tvReportLateChangeComments: TcxGridDBColumn;
    tvReportBidMerch: TcxGridDBColumn;
    tvReportBidMerchComplete: TcxGridDBColumn;
    tvReportBidMerchComments: TcxGridDBColumn;
    tvReportBidMerchCompleteDate: TcxGridDBColumn;
    tvReportBidMerchCompleteBy: TcxGridDBColumn;
    tvReportCabinetDesign: TcxGridDBColumn;
    tvReportCabinetDesignComplete: TcxGridDBColumn;
    tvReportCabinetDesignComments: TcxGridDBColumn;
    tvReportCabinetDesignCompleteDate: TcxGridDBColumn;
    tvReportCabinetDesignCompleteBy: TcxGridDBColumn;
    tvReportSelectionsProcessing: TcxGridDBColumn;
    tvReportSelectionsProcessingComplete: TcxGridDBColumn;
    tvReportSelectionsProcessingComments: TcxGridDBColumn;
    tvReportSelectionsProcessingCompleteDate: TcxGridDBColumn;
    tvReportSelectionsProcessingCompleteBy: TcxGridDBColumn;
    tvReportOrderProcessing: TcxGridDBColumn;
    tvReportOrderProcessingComplete: TcxGridDBColumn;
    tvReportOrderProcessingComments: TcxGridDBColumn;
    tvReportOrderProcessingCompleteDate: TcxGridDBColumn;
    tvReportOrderProcessingCompleteBy: TcxGridDBColumn;
    tvReportSalesEngineering: TcxGridDBColumn;
    tvReportSalesEngineeringComplete: TcxGridDBColumn;
    tvReportSalesEngineeringComments: TcxGridDBColumn;
    tvReportSalesEngineeringCompleteDate: TcxGridDBColumn;
    tvReportSalesEngineeringCompleteBy: TcxGridDBColumn;
    tvReportManufacturing: TcxGridDBColumn;
    tvReportManufacturingComplete: TcxGridDBColumn;
    tvReportManufacturingComments: TcxGridDBColumn;
    tvReportManufacturingCompleteDate: TcxGridDBColumn;
    tvReportManufacturingCompleteBy: TcxGridDBColumn;
    tvReportOutsideServices: TcxGridDBColumn;
    tvReportOutsideServicesComplete: TcxGridDBColumn;
    tvReportOutsideServicesComments: TcxGridDBColumn;
    tvReportOutsideServicesCompleteDate: TcxGridDBColumn;
    tvReportOutsideServicesCompleteBy: TcxGridDBColumn;
    tvReportLateChangeCompleteDate: TcxGridDBColumn;
    tvReportLateChangeCompleteBy: TcxGridDBColumn;
    tvReportLateChangeCompleteComments: TcxGridDBColumn;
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
  frmLateChangesReport: TfrmLateChangesReport;

implementation

uses uGasBinder, uGridOperations, udmLateChangesReport, ufrmDateRange, ufrmLateChanges;

{$R *.dfm}

procedure TfrmLateChangesReport.btnDateRangeClick(Sender: TObject);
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

procedure TfrmLateChangesReport.btnExcelClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdReport, False, True, True, 'xls');
  end;
end;

procedure TfrmLateChangesReport.Clear1Click(Sender: TObject);
var
  CurrentView: TcxGridDBTableView;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdReport.ActiveLevel.GridView);
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
end;

procedure TfrmLateChangesReport.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  Self.ShowStatusMsg('Loading View...');

  btnDateRange.Enabled := (cxTabControl1.TabIndex > 1);

  if (cxTabControl1.TabIndex < 2) then
    tvReportLateChangeRequestDate.DateTimeGrouping := dtgbyDate
  else
    tvReportLateChangeRequestDate.DateTimeGrouping := dtgbyDateAndTime;

  if (cxTabControl1.TabIndex >= 0) AND (cxTabControl1.TabIndex <= 5) then
  begin
    tvReport.DateTimeHandling.Grouping := dtgByDateAndTime;
  end;

  if cxTabControl1.TabIndex = 2 then tvReportLateChangeRequestDate.Tag := cGroupByWeek ;
  if cxTabControl1.TabIndex = 3 then tvReportLateChangeRequestDate.Tag := cGroupByMonth;
  if cxTabControl1.TabIndex = 4 then tvReportLateChangeRequestDate.Tag := cGroupByQuarter;
  if cxTabControl1.TabIndex = 5 then tvReportLateChangeRequestDate.Tag := cGroupByYear;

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

function TfrmLateChangesReport.EndDateOfQuarter(ADate: TDateTime;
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

procedure TfrmLateChangesReport.FormCreate(Sender: TObject);
begin
  FormRev := '1.0b';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmLateChangesReport.FormShow(Sender: TObject);
begin
  inherited;

  cxTabControl1Change(Self);
  tvReport.DataController.Groups.FullExpand;
  tvReport.Controller.FocusedRowIndex := 0;

  SaveGridToRegistry(tvReport);

  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding    := StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption := 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
end;

function TfrmLateChangesReport.GetDateQuarterValue(ADate: TDateTime): String;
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

procedure TfrmLateChangesReport.GroupByDayMeetClick(Sender: TObject);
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

procedure TfrmLateChangesReport.GroupByMonthMeetClick(Sender: TObject);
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

procedure TfrmLateChangesReport.GroupByQuarterMeetClick(Sender: TObject);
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

procedure TfrmLateChangesReport.GroupByWeekMeetClick(Sender: TObject);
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

procedure TfrmLateChangesReport.GroupYearMeetClick(Sender: TObject);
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

function TfrmLateChangesReport.StartMonthOfQuarter(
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

procedure TfrmLateChangesReport.tvReportCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmLateChangesReport.tvReportCustomDrawGroupCell(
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

procedure TfrmLateChangesReport.tvReportDataControllerCompare(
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

procedure TfrmLateChangesReport.tvReportDblClick(Sender: TObject);
var
  frmLateChanges: TfrmLateChanges;
  iRecordID : integer;
  sJobID, sJobNum: String;
begin
  inherited;
  if tvReport.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvReport.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvReport.DataController.GetValue(iRecordID, tvReportJobID.Index));

  frmLateChanges := TfrmLateChanges.Create(self);
  try
    frmLateChanges.JobID := StrToIntDef(sJobID,0);
    frmLateChanges.UserID := gasBinder.UserID;
    frmLateChanges.ShowModal;
  finally
    frmLateChanges.Release;
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmLateChangesReport.tvReportEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmLateChangesReport.tvReportMouseDown(Sender: TObject;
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

