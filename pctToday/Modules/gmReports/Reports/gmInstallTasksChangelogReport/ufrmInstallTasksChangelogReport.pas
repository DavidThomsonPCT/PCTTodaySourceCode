unit ufrmInstallTasksChangelogReport;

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
  dxScrollbarAnnotations, cxMemo, dxBarBuiltInMenu, dxPSPrVwAdv,
  dxPSPrVwRibbon, Vcl.AppEvnts, cxImageComboBox, cxHyperLinkEdit,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxUIAClasses, System.ImageList, Vcl.ImgList, cxImageList;

type
  TfrmInstallTasksChangelogReport = class(TPCTSecureForm)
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
    ToolButton3: TToolButton;
    ToolButton7: TToolButton;
    dsOverview: TDataSource;
    tvOverviewLoggedDate: TcxGridDBColumn;
    tvOverviewLoggedBy: TcxGridDBColumn;
    tvOverviewJobNum: TcxGridDBColumn;
    tvOverviewPart: TcxGridDBColumn;
    tvOverviewContractor: TcxGridDBColumn;
    tvOverviewJob_Name: TcxGridDBColumn;
    tvOverviewRoomNumber: TcxGridDBColumn;
    tvOverviewRoomName: TcxGridDBColumn;
    tvOverviewTask: TcxGridDBColumn;
    tvOverviewPercentageComplete: TcxGridDBColumn;
    tvOverviewQtyCompleted: TcxGridDBColumn;
    tvOverviewTotalQty: TcxGridDBColumn;
    tvOverviewCompletedHours: TcxGridDBColumn;
    tvOverviewTotalHours: TcxGridDBColumn;
    tvOverviewUniqueKey: TcxGridDBColumn;
    tvOverviewJobID: TcxGridDBColumn;
    tvOverviewID: TcxGridDBColumn;
    tvOverviewTaskID: TcxGridDBColumn;
    tvOverviewcQtyCompleted: TcxGridDBColumn;
    tvOverviewcTotalQty: TcxGridDBColumn;
    qryOverview: TFDQuery;
    tvOverviewQtyChanged: TcxGridDBColumn;
    tvOverviewChangedHours: TcxGridDBColumn;
    tvOverviewcQtyChanged: TcxGridDBColumn;
    tvOverviewPercentageChanged: TcxGridDBColumn;
    lblDateRange: TcxLabel;
    pmPeriod: TPopupMenu;
    GroupByDayMeet: TMenuItem;
    GroupByWeekMeet: TMenuItem;
    GroupByMonthMeet: TMenuItem;
    GroupByQuarterMeet: TMenuItem;
    GroupYearMeet: TMenuItem;
    N1: TMenuItem;
    Clear1: TMenuItem;
    imgLstSortGlyphs: TcxImageList;
    tvOverviewDateWorked: TcxGridDBColumn;
    tvOverviewNewQty: TcxGridDBColumn;
    tvOverviewOldQty: TcxGridDBColumn;
    tvOverviewNewHours: TcxGridDBColumn;
    tvOverviewOldHours: TcxGridDBColumn;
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
    procedure tvOverviewDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvOverviewDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure GroupByDayMeetClick(Sender: TObject);
    procedure GroupByWeekMeetClick(Sender: TObject);
    procedure GroupByMonthMeetClick(Sender: TObject);
    procedure GroupByQuarterMeetClick(Sender: TObject);
    procedure GroupYearMeetClick(Sender: TObject);
    procedure Clear1Click(Sender: TObject);
    procedure tvOverviewMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
  private
    { Private declarations }
    HitColumn: Integer;
  public
    { Public declarations }
    YearBeginning,YearEnding: TDateTime;
  end;

const
  // grouping constants
  cGroupByWeek    = 2;
  cGroupByMonth   = 3;
  cGroupByQuarter = 4;
  cGroupByYear    = 5;

var
  frmInstallTasksChangelogReport: TfrmInstallTasksChangelogReport;
  LOCAL_APP_FOLDER:   String;
  SHARED_APP_FOLDER:  String;
  SHARED_ROOT_FOLDER: String;

implementation

uses
  udmInstallTasksChangelogReport, StrUtils, ufrmDateRange, uGridOperations, ufrmAbout,
  uAssocExec, pctUserClass, uGasBinder, ufrmProgress, udmGasBinder;

{$R *.dfm}

// implement a date range
procedure TfrmInstallTasksChangelogReport.btnDateRangeClick(Sender: TObject);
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

procedure TfrmInstallTasksChangelogReport.btnExportClick(Sender: TObject);
begin
  inherited;
    with SaveDialog1 do
    begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute then
      ExportGridToExcel(SaveDialog1.FileName, grdOverview, False, True, True, 'xls');
  end;
end;

procedure TfrmInstallTasksChangelogReport.btnRefreshClick(Sender: TObject);
begin
  inherited;
  cxTabControl1Change(self);
end;

procedure TfrmInstallTasksChangelogReport.btnResetFiltersClick(Sender: TObject);
begin
  inherited;
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  LoadGridFromRegistry(TcxGridDBTableView(lvOverview.GridView));
  btnRefresh.Click;
end;

procedure TfrmInstallTasksChangelogReport.Clear1Click(Sender: TObject);
var
  CurrentView: TcxGridDBTableView;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdOverview.ActiveLevel.GridView);
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
end;

procedure TfrmInstallTasksChangelogReport.FormCreate(Sender: TObject);
begin
  FormRev := '1.0p';
  inherited;
  TdxVisualRefinements.Reset;
  WindowState := wsMaximized;

  LOCAL_APP_FOLDER   := '.\modules\';
  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';
end;

procedure TfrmInstallTasksChangelogReport.FormShow(Sender: TObject);
begin
  inherited;
  qryOverview.Close;
  qryOverview.Open;
  SaveGridToRegistry(tvOverview);

  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(Now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  cxTabControl1Change(self);
end;

 procedure TfrmInstallTasksChangelogReport.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
begin
  inherited;

  Screen.Cursor := crSQLWait;
  dxComponentPrinter1Link1.ReportTitle.Text := 'Install Tasks Changelog Report';
  lvOverview.GridView:= tvOverview;

  btnDateRange.Enabled := (cxTabControl1.TabIndex > 1);

  if (cxTabControl1.TabIndex < 2) then
    tvOverviewDateWorked.DateTimeGrouping := dtgbyDate
  else
    tvOverviewDateWorked.DateTimeGrouping := dtgbyDateAndTime;

  if (cxTabControl1.TabIndex >= 0) AND (cxTabControl1.TabIndex <= 5) then
  begin
    tvOverviewDateWorked.GroupIndex := 0;
    tvOverviewJobNum.GroupIndex := 1;
    tvOverviewRoomNumber.GroupIndex := 2;
    tvOverview.DateTimeHandling.Grouping := dtgByDateAndTime;
  end;

  tvOverviewDateWorked.Tag := 0;
  if cxTabControl1.TabIndex = 2 then tvOverviewDateWorked.Tag := cGroupByWeek ;
  if cxTabControl1.TabIndex = 3 then tvOverviewDateWorked.Tag := cGroupByMonth;
  if cxTabControl1.TabIndex = 4 then tvOverviewDateWorked.Tag := cGroupByQuarter;
  if cxTabControl1.TabIndex = 5 then tvOverviewDateWorked.Tag := cGroupByYear;

  lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);

  qryOverview.Close;
  if (cxtabControl1.TabIndex = 0) then
  begin
    WeekBeginning := StartOfTheWeek(DateOf(Now));
    WeekEnding    := EndOfTheWeek(DateOf(Now));
    qryOverview.ParamByName('StartDate').Value := WeekBeginning;
    qryOverview.ParamByName('EndDate').Value := WeekEnding;
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
  end
  else
  if  (cxtabControl1.TabIndex = 1) then
  begin
    WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
    WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);
    qryOverview.ParamByName('StartDate').Value := WeekBeginning;
    qryOverview.ParamByName('EndDate').Value := WeekEnding;
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
  end
  else
  begin
    qryOverview.ParamByName('StartDate').Value := YearBeginning;
    qryOverview.ParamByName('EndDate').Value := YearEnding;
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
  end;

  qryOverview.Open;
  PCTCollapseAll1.Click;
  Screen.Cursor:= crDefault;
  Self.ShowStatusMsg(' ');
end;

// return the quarter a date is in
function TfrmInstallTasksChangelogReport.GetDateQuarterValue(ADate: TDateTime): String;
var
  sqtr, sYr: string;
  i, iQtr: integer;
begin
  iQtr := 0;
  i := dxGetDateElement(ADate, demonth);
  if (i >= 1) and (i <= 3 ) then
    iQtr := 1
  else
  if (i >= 4) and (i <= 6) then
    iQtr := 2
  else
  if (i >= 7) and (i <= 9) then
    iQtr := 3
  else
  if (i >= 10) and (i <= 12) then
    iQtr := 4;

   sQtr := IntToStr(iQtr);
   i := dxGetDateElement(ADate, deYear);
   sYr := IntToStr(i);
   Result := sQtr + ': ' +sYr;
end;

procedure TfrmInstallTasksChangelogReport.GroupByDayMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdOverview.ActiveLevel.GridView);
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

procedure TfrmInstallTasksChangelogReport.GroupByMonthMeetClick(
  Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdOverview.ActiveLevel.GridView);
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

procedure TfrmInstallTasksChangelogReport.GroupByQuarterMeetClick(
  Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdOverview.ActiveLevel.GridView);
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

procedure TfrmInstallTasksChangelogReport.GroupByWeekMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdOverview.ActiveLevel.GridView);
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

procedure TfrmInstallTasksChangelogReport.GroupYearMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdOverview.ActiveLevel.GridView);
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

// return starting month of quarter
function TfrmInstallTasksChangelogReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
var
  iMonth: Integer;
begin
  Result := 0;
  iMonth := dxGetDateElement(ADate, demonth);
  if (iMonth >= 1) and (iMonth <= 3 ) then
    Result := 1
  else
  if (iMonth >= 4) and (iMonth <= 6) then
    Result := 4
  else
  if (iMonth >= 7) and (iMonth <= 9) then
    Result := 7
  else
  if (iMonth >= 10) and (iMonth <= 12) then
    Result := 10
end;

procedure TfrmInstallTasksChangelogReport.tvOverviewCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmInstallTasksChangelogReport.tvOverviewCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;

begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvOverview.GridView).ItemCount - 1 do
  begin
    if (Pos(TcxGridDBTableView(lvOverview.GridView).Items[I].Caption, AViewInfo.Text) > 0) and
         (TcxGridDBTableView(lvOverview.GridView).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end
    else
    if (Pos(TcxGridDBTableView(lvOverview.GridView).Items[I].Caption, AViewInfo.Text) > 0) and
        (TcxGridDBTableView(lvOverview.GridView).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
      else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    else
    if (Pos(TcxGridDBTableView(lvOverview.GridView).Items[I].Caption, AViewInfo.Text) > 0) and
        (TcxGridDBTableView(lvOverview.GridView).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    else
    if (Pos(TcxGridDBTableView(lvOverview.GridView).Items[I].Caption, AViewInfo.Text) > 0) and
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
  end;
end;

procedure TfrmInstallTasksChangelogReport.tvOverviewDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
begin
  inherited;
    if (TcxGridDBTableView(lvOverview.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvOverview.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvOverview.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear2, AMonth2, ADay);
      Compare := VarCompare(EndoftheWeek(V1), EndOfTheWeek(V2));
    end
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

procedure TfrmInstallTasksChangelogReport.tvOverviewDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
  procedure CalcFooterSummary;
  var
    vTotal, vComplete, BResult: Variant;
    colTotal, colCompleted, colPercentage: TcxGridColumn;
    ASummary: TcxDataSummary;
  begin
    if lvOverview.GridView = tvOverview then
    begin
      colTotal := tvOverviewTotalQty;
      colCompleted := tvOverviewQtyCompleted;
      colPercentage := tvOverviewPercentageComplete;
    end;

    ASummary := lvOverview.GridView.DataController.Summary;
    vTotal  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colTotal)];
    vComplete  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colCompleted)];

    if (not(VarIsNull(vTotal))) and (not(VarIsNull(vComplete))) then
    begin
      BResult := 0;
      if (vTotal > 0) then BResult :=  (vComplete/vTotal) * 100;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colPercentage)] := strToFloat(BResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colPercentage)] := StrToFloat('0.0');
  end;

  // calc group summaries
  procedure CalcGroupSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if lvOverview.GridView = tvOverview then Result := tvOverview.DataController.Groups;
    end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      vTotal, vComplete, BResult: Variant;
      colTotal, colCompleted, colPercentage: TcxGridColumn;
      ASummaryItems: TcxDataSummaryItems;
    begin
      // year to date view
      if lvOverview.GridView = tvOverview then
      begin
        colTotal := tvOverviewTotalQty;
        colCompleted := tvOverviewQtyCompleted;
        colPercentage := tvOverviewPercentageComplete;
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];
      vTotal := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colTotal)];
      vComplete := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colCompleted)];
      BResult := 0;

      if (not(VarIsNull(vTotal))) and (not(VarIsNull(vComplete))) then
      begin
        if (vTotal > 0) then BResult :=  (vComplete/vTotal) * 100;
      end;

      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colPercentage)] := BResult;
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

procedure TfrmInstallTasksChangelogReport.tvOverviewMouseDown(Sender: TObject;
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
    end;
  end;
end;

function TfrmInstallTasksChangelogReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear), StartMonthOfQuarter(Adate), 1);
end;

function TfrmInstallTasksChangelogReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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
