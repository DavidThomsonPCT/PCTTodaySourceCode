unit ufrmMfgWorkloadCompleteReport;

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
  cxNavigator, dxDateRanges, System.Types,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPScxDBEditorLnks, dxPSTextLnk,
  dxScrollbarAnnotations, cxImageComboBox, cxHyperLinkEdit, System.ImageList,
  Vcl.ImgList, cxImageList, dxBarBuiltInMenu, dxPSPrVwAdv, dxPSPrVwRibbon,
  Vcl.AppEvnts, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxScreenTip, dxCustomHint, cxHint, dxUIAClasses, Vcl.StdCtrls, cxButtons;

type
  TfrmMfgWorkloadCompleteReport = class(TPCTSecureForm)
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter1: TdxComponentPrinter;
    cxTabControl1: TcxTabControl;
    SaveDialog1: TSaveDialog;
    dxComponentPrinter1Link1: TdxGridReportLink;
    grdWorkload: TcxGrid;
    tvWorkload: TcxGridDBTableView;
    lvWorkload: TcxGridLevel;
    popAppliancePO: TPopupMenu;
    GroupByDayMeet: TMenuItem;
    GroupByWeekMeet: TMenuItem;
    GroupByMonthMeet: TMenuItem;
    GroupByQuarterMeet: TMenuItem;
    GroupYearMeet: TMenuItem;
    imgLstSortGlyphs: TcxImageList;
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
    lblDateRange: TcxLabel;
    qryReportSummary: TFDQuery;
    dsReport: TDataSource;
    tvWorkloadDepartment: TcxGridDBColumn;
    tvWorkloadReportDate: TcxGridDBColumn;
    tvWorkloadToday: TcxGridDBColumn;
    tvWorkloadNotToday: TcxGridDBColumn;
    tvWorkloadLate: TcxGridDBColumn;
    tvWorkloadDailyTotal: TcxGridDBColumn;
    tvWorkloadTodayPercentage: TcxGridDBColumn;
    tvWorkloadLatePercentage: TcxGridDBColumn;
    tvWorkloadWeekday: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    tvWorkloadDailyCompletedTotal: TcxGridDBColumn;
    tvWorkloadFuturePercentage: TcxGridDBColumn;
    cxHintStyleController1: TcxHintStyleController;
    qryReportDetail: TFDQuery;
    tvWorkloadWorkStation: TcxGridDBColumn;
    tvWorkloadTask: TcxGridDBColumn;
    tvWorkloadProductivityPercentage: TcxGridDBColumn;
    btnShowDetail: TToolButton;
    tvWorkloadEmpTaskHours: TcxGridDBColumn;
    tvWorkloadActualBodies: TcxGridDBColumn;
    tvWorkloadScheduledBodies: TcxGridDBColumn;
    tvWorkloadDifference: TcxGridDBColumn;
    btnSamples: TcxButton;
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
    procedure tvWorkloadCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvWorkloadCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure tvWorkloadEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvWorkloadDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvWorkloadMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure GroupByDayMeetClick(Sender: TObject);
    procedure GroupByWeekMeetClick(Sender: TObject);
    procedure GroupByMonthMeetClick(Sender: TObject);
    procedure GroupByQuarterMeetClick(Sender: TObject);
    procedure GroupYearMeetClick(Sender: TObject);
    procedure tvWorkloadDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure tvWorkloadDblClick(Sender: TObject);
    procedure tvWorkloadWeekdayStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvWorkloadMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure tvWorkloadTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems1GetText(
      Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
      var AText: string);
    procedure tvWorkloadTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems5GetText(
      Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
      var AText: string);
    procedure btnShowDetailClick(Sender: TObject);
    procedure tvWorkloadTodayGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure tvWorkloadTodayPercentageGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure btnSamplesClick(Sender: TObject);
  private
    { Private declarations }
    HitColumn: Integer;
    LOCAL_APP_FOLDER:   String;
    SHARED_APP_FOLDER:  String;
    SHARED_ROOT_FOLDER: String;
    bInclude: boolean;
  public
    { Public declarations }
    YearBeginning,YearEnding: TDateTime;
    MonthBeginning,MonthEnding: TDateTime;
  end;

const
  // grouping constants
  cGroupByWeek    = 2;
  cGroupByMonth   = 3;
  cGroupByQuarter = 4;
  cGroupByYear    = 5;

var
  frmMfgWorkloadCompleteReport: TfrmMfgWorkloadCompleteReport;

implementation

uses
  udmMfgWorkloadCompleteReport, StrUtils, ufrmDateRange, uGridOperations, ufrmAbout,
  uAssocExec, pctUserClass, uGasBinder, ufrmProgress, udmGasBinder, ufrmTasks;

{$R *.dfm}

// implement a date range
procedure TfrmMfgWorkloadCompleteReport.btnDateRangeClick(Sender: TObject);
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
      MonthBeginning := frmDateRange.dtStartDate;
      MonthEnding    := frmDateRange.dtEndDate;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      cxTabControl1Change(cxTabControl1);
    end;
  finally
    FreeAndNil(frmDateRange);
  end;
end;

procedure TfrmMfgWorkloadCompleteReport.btnExportClick(Sender: TObject);
begin
  inherited;
    with SaveDialog1 do
    begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute then
      ExportGridToExcel(SaveDialog1.FileName, grdWorkload, False, True, True, 'xls');
  end;
end;

procedure TfrmMfgWorkloadCompleteReport.btnRefreshClick(Sender: TObject);
begin
  inherited;
  TdxVisualRefinements.Reset;
  cxTabControl1Change(self);
end;

procedure TfrmMfgWorkloadCompleteReport.btnResetFiltersClick(Sender: TObject);
begin
  inherited;
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  LoadGridFromRegistry(TcxGridDBTableView(lvWorkload.GridView));
  btnRefresh.Click;
end;

procedure TfrmMfgWorkloadCompleteReport.btnSamplesClick(Sender: TObject);
begin
  inherited;
  if not(bInclude) then
  begin
    bInclude := True;
    btnSamples.Caption := 'Exclude Samples && Remakes';
  end
  else
  begin
    bInclude := False;
    btnSamples.Caption := 'Include Samples && Remakes';
  end;
  cxTabControl1Change(self);
end;

procedure TfrmMfgWorkloadCompleteReport.btnShowDetailClick(Sender: TObject);
begin
  inherited;
  dsReport.DataSet.Close;
  if btnShowDetail.Down then
  begin
    dsReport.DataSet := qryReportDetail;
    tvWorkloadWorkStation.Visible := True;
    tvWorkloadWorkStation.VisibleForCustomization := True;
    tvWorkloadTask.Visible := True;
    tvWorkloadTask.VisibleForCustomization := True;
  end
  else
  begin
    dsReport.DataSet := qryReportSummary;
    tvWorkloadWorkStation.Visible := False;
    tvWorkloadWorkStation.VisibleForCustomization := False;
    tvWorkloadTask.Visible := False;
    tvWorkloadTask.VisibleForCustomization := False;
  end;
  cxTabControl1Change(self);
end;

procedure TfrmMfgWorkloadCompleteReport.FormCreate(Sender: TObject);
begin
  FormRev := '1.0p';
  inherited;
  TdxVisualRefinements.Reset;
  LOCAL_APP_FOLDER   := '.\modules\';
  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';
end;

procedure TfrmMfgWorkloadCompleteReport.FormShow(Sender: TObject);
begin
  inherited;
  bInclude := False;
  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(Now)));
  MonthBeginning := StartOfTheMonth(Now);
  MonthEnding := EndOfTheMonth(Now);

  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));

  tvWorkload.DataController.Filter.BeginUpdate;
  try
    tvWorkload.DataController.Filter.Root.Clear;
    tvWorkload.DataController.Filter.Root.AddItem
          (tvWorkloadDepartment, foNotEqual, '01 - Engineering','01 - Engineering');
  finally
    tvWorkload.DataController.Filter.Active := True;
    tvWorkload.DataController.Filter.EndUpdate;
  end;

  dsReport.DataSet := qryReportSummary;
  tvWorkloadWorkStation.Visible := False;
  tvWorkloadWorkStation.VisibleForCustomization := False;
  tvWorkloadTask.Visible := False;
  tvWorkloadTask.VisibleForCustomization := False;

  SaveGridToRegistry(tvWorkload);

  cxTabControl1Change(self);
end;

 procedure TfrmMfgWorkloadCompleteReport.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
  TotalTime: Integer;
  StartTime: TDateTime;
begin
  inherited;
  Screen.Cursor := crSQLWait;

  Self.ShowStatusMsg('Loading view...');
  dxComponentPrinter1Link1.ReportTitle.Text := 'Mfg Workload Complete Report';
  lvWorkload.GridView:= tvWorkload;
  StartTime := Now;

  btnDateRange.Enabled := (cxTabControl1.TabIndex > 1);

  // Sold - YTD   set grouping based on tab
  if (cxTabControl1.TabIndex >= 0) AND (cxTabControl1.TabIndex <= 6) then
  begin
    tvWorkloadReportDate.GroupIndex := 0;
    tvWorkloadDepartment.GroupIndex := 1;
  end;

  tvWorkloadReportDate.Tag := 0;
  if cxTabControl1.TabIndex = 3 then tvWorkloadReportDate.Tag := cGroupByWeek ;
  if cxTabControl1.TabIndex = 4 then tvWorkloadReportDate.Tag := cGroupByMonth;
  if cxTabControl1.TabIndex = 5 then tvWorkloadReportDate.Tag := cGroupByQuarter;
  if cxTabControl1.TabIndex = 6 then tvWorkloadReportDate.Tag := cGroupByYear;

  dsReport.DataSet.Close;

  lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);

  if (cxtabControl1.TabIndex = 0) then
  begin
    WeekBeginning := StartOfTheWeek(DateOf(Now));
    WeekEnding    := EndOfTheWeek(DateOf(Now));
    TFDQuery(dsReport.DataSet).ParamByName('StartDate').AsDate := WeekBeginning;
    TFDQuery(dsReport.DataSet).ParamByName('EndDate').AsDate := WeekEnding;
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
  end
  //  last week
  else
  if  (cxtabControl1.TabIndex = 1) then
  begin
    WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
    WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);
    TFDQuery(dsReport.DataSet).ParamByName('StartDate').AsDate := WeekBeginning;
    TFDQuery(dsReport.DataSet).ParamByName('EndDate').AsDate := WeekEnding;
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
  end
  //other views
  else
  if  (cxtabControl1.TabIndex = 2) then
  begin
    TFDQuery(dsReport.DataSet).ParamByName('StartDate').AsDate := MonthBeginning;
    TFDQuery(dsReport.DataSet).ParamByName('EndDate').AsDate := MonthEnding;
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(MonthBeginning) + #10#13 + 'End Date: ' + DateToStr(MonthEnding);
  end
  else
  begin
    TFDQuery(dsReport.DataSet).ParamByName('StartDate').AsDate := YearBeginning;
    TFDQuery(dsReport.DataSet).ParamByName('EndDate').AsDate := YearEnding;
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
  end;

  TFDQuery(dsReport.DataSet).ParamByName('IncludeSamples').AsBoolean := bInclude;

  dsReport.DataSet.Open;

  TotalTime:= SecondsBetween(StartTime, Now);

  Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');

  PCTCollapseAll1.Click;
  Screen.Cursor:= crDefault;
end;

// return the quarter a date is in
function TfrmMfgWorkloadCompleteReport.GetDateQuarterValue(ADate: TDateTime): String;
var
  sqtr, sYr: string;
  i, iQtr: integer;
begin
  iQtr := 0;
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

procedure TfrmMfgWorkloadCompleteReport.GroupByDayMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(lvWorkload.GridView);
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

procedure TfrmMfgWorkloadCompleteReport.GroupByMonthMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(lvWorkload.GridView);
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

procedure TfrmMfgWorkloadCompleteReport.GroupByQuarterMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(lvWorkload.GridView);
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

procedure TfrmMfgWorkloadCompleteReport.GroupByWeekMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(lvWorkload.GridView);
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

procedure TfrmMfgWorkloadCompleteReport.GroupYearMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(lvWorkload.GridView);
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
function TfrmMfgWorkloadCompleteReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
var
  iMonth: Integer;
begin
  Result := 0;
  iMonth := dxGetDateElement(ADate, demonth);
  if (iMonth >= 1) and (iMonth <= 3 ) then Result := 1
  else
  if (iMonth >= 4) and (iMonth <= 6) then Result := 4
  else
  if (iMonth >= 7) and (iMonth <= 9) then Result := 7
  else
  if (iMonth >= 10) and (iMonth <= 12) then Result := 10
end;

procedure TfrmMfgWorkloadCompleteReport.tvWorkloadCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmMfgWorkloadCompleteReport.tvWorkloadCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvWorkload.GridView).ItemCount - 1 do
  begin   // Iterate
     // check column text against grouping text and grouping columns tag #
    // by week tag=1
    if (Pos(TcxGridDBTableView(lvWorkload.GridView).Items[I].Caption, AViewInfo.Text) > 0 {= cRangeByWeek}) and
         (TcxGridDBTableView(lvWorkload.GridView).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end
    // by month tag=2
    else
    if (Pos(TcxGridDBTableView(lvWorkload.GridView).Items[I].Caption, AViewInfo.Text) > 0 {=cRangeByMonth}) and
        (TcxGridDBTableView(lvWorkload.GridView).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=3
    else
    if (Pos(TcxGridDBTableView(lvWorkload.GridView).Items[I].Caption, AViewInfo.Text) > 0 {= cRangeByQuarter}) and
        (TcxGridDBTableView(lvWorkload.GridView).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=4
    else
    if (Pos(TcxGridDBTableView(lvWorkload.GridView).Items[I].Caption, AViewInfo.Text) > 0 {= cRangeByYear}) and
        (TcxGridDBTableView(lvWorkload.GridView).Items[I].Tag = cGroupByYear) then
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

procedure TfrmMfgWorkloadCompleteReport.tvWorkloadDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
begin
  inherited;
    //group records with the same week
    if (TcxGridDBTableView(lvWorkload.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvWorkload.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvWorkload.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear2, AMonth2, ADay);
      Compare := VarCompare(EndoftheWeek(V1), EndOfTheWeek(V2));
    end
    //group records with the same month
    else
    if (TcxGridDBTableView(lvWorkload.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvWorkload.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvWorkload.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
    end
    // group records by quarter
    else
    if (TcxGridDBTableView(lvWorkload.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvWorkload.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvWorkload.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare := VarCompare(EndDateOfQuarter(V1, True), EndDateOfQuarter(v2, True));
    end
    //group records with the same year
    else
    if (TcxGridDBTableView(lvWorkload.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvWorkload.GridView).Items[AItemIndex].Tag = cGroupByYear) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvWorkload.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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

procedure TfrmMfgWorkloadCompleteReport.tvWorkloadDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);

  procedure CalcFooterSummary;
  var
    V1, V2, BResult: Variant;
    colToday, colLate, colTotal, colTodayPerc, colLatePerc,
    colNotToday, colCompleted, colFuturePerc, colProductPerc: TcxGridColumn;
    ASummary: TcxDataSummary;
  begin
    if lvWorkload.GridView = tvWorkload then
    begin
      colToday := tvWorkloadToday;
      colLate := tvWorkloadLate;
      colTotal := tvWorkloadDailyTotal;
      colTodayPerc := tvWorkloadTodayPercentage;
      colLatePerc := tvWorkloadLatePercentage;
      colNotToday := tvWorkloadNotToday;
      colCompleted:= tvWorkloadDailyCompletedTotal;
      colFuturePerc := tvWorkloadFuturePercentage;
      colProductPerc := tvWorkloadProductivityPercentage;
    end;

    ASummary := lvWorkload.GridView.DataController.Summary;

    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colToday)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colTotal)];

    if (not(VarIsNull(V1))) and (not(VarIsNull(V2))) then
    begin
      BResult := 0;
      if (V2 > 0) then BResult :=  ((V1 / V2) * 100);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colTodayPerc)] := strToFloat(BResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colTodayPerc)] := strToFloat('0.00');

    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colLate)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colTotal)];

    if (not(VarIsNull(V1))) and (not(VarIsNull(V2))) then
    begin
      BResult := 0;
      if (V2 > 0) then BResult :=  ((V1 / V2) * 100);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colLatePerc)] := strToFloat(BResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colLatePerc)] := strToFloat('0.00');

    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colNotToday)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colCompleted)];

    if (not(VarIsNull(V1))) and (not(VarIsNull(V2))) then
    begin
      BResult := 0;
      if (V2 > 0) then BResult :=  ((V1 / V2) * 100);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colFuturePerc)] := strToFloat(BResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colFuturePerc)] := strToFloat('0.00');

    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colCompleted)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colTotal)];

    if (not(VarIsNull(V1))) and (not(VarIsNull(V2))) then
    begin
      BResult := 0;
      if (V2 > 0) then BResult :=  ((V1 / V2) * 100);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colProductPerc)] := strToFloat(BResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colProductPerc)] := strToFloat('0.00');

  end;

  // calc group summaries
  procedure CalcGroupSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if lvWorkload.GridView = tvWorkload then Result := tvWorkload.DataController.Groups
    end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V1, V2, BResult: Variant;
      ASummaryItems: TcxDataSummaryItems;
      colToday, colLate, colTotal, colTodayPerc, colLatePerc,
      colNotToday, colCompleted, colFuturePerc, colProductPerc: TcxGridColumn;
    begin
      // year to date view
      if lvWorkload.GridView = tvWorkload then
      begin
        colToday := tvWorkloadToday;
        colLate := tvWorkloadLate;
        colTotal := tvWorkloadDailyTotal;
//        colTodayPerc := tvWorkloadTodayPercentage;
//        colLatePerc := tvWorkloadLatePercentage;
        colNotToday := tvWorkloadNotToday;
        colCompleted:= tvWorkloadDailyCompletedTotal;
//        colFuturePerc := tvWorkloadFuturePercentage;
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];

      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colToday)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colTotal)];
      BResult := 0;
      if (V2 > 0) then BResult := ((V1 / V2) * 100);
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(tvWorkloadTodayPercentage)] := BResult;

      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colLate)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colTotal)];
      BResult := 0;
      if (V2 > 0) then BResult := ((V1 / V2) * 100);
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(tvWorkloadLatePercentage)] := BResult;

      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colNotToday)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colCompleted)];
      BResult := 0;
      if (V2 > 0) then BResult := ((V1 / V2) * 100);
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(tvWorkloadFuturePercentage)] := BResult;

      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colCompleted)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colTotal)];
      BResult := 0;
      if (V2 > 0) then BResult := ((V1 / V2) * 100);
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(tvWorkloadProductivityPercentage)] := BResult;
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

procedure TfrmMfgWorkloadCompleteReport.tvWorkloadDblClick(Sender: TObject);
var
  iRecordID : integer;
  sDepartment, sDate: String;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
  frmTasks : TfrmTasks;
begin
  inherited;
  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);

  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvWorkload.Controller.SelectedRecords[0].RecordIndex;
      sDepartment := VarToStr(tvWorkload.DataController.GetValue(iRecordID, tvWorkloadDepartment.Index));
      sDate := VarToStr(tvWorkload.DataController.GetValue(iRecordID, tvWorkloadReportDate.Index));

      frmTasks := TfrmTasks.Create(Self);
      try
        frmTasks.Department := sDepartment;
        frmTasks.Date := StrToDate(sDate);
        frmTasks.ShowModal;
      finally
        frmTasks.Release;
      end;
    end;
  end;
end;

procedure TfrmMfgWorkloadCompleteReport.tvWorkloadEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmMfgWorkloadCompleteReport.tvWorkloadMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  s: Integer;
begin
  inherited;

  if (Button = mbRight)  then begin   //And (ssCtrl in Shift)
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
        popAppliancePO.Popup(APoint.X,Apoint.Y)
      end;
    end
  end;
end;

procedure TfrmMfgWorkloadCompleteReport.tvWorkloadMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
var
  AHitTest: TcxCustomGridHitTest;
  AHint: string;
  AColumn: TcxGridColumn;
begin
  if not Assigned(Sender) then exit;
  if not (Sender is TcxGridSite) then exit;

  //determine the current mouse position
  AHitTest := TcxGridSite(Sender).ViewInfo.GetHitTest(X, Y);

  //hide displayed hint if mouse is not over a grid header
  if AHitTest.HitTestCode <> htColumnHeader then
  begin
    TcxCustomHintStyleController(cxHintStyleController1).HideHint;
    Exit;
  end;

  if AHitTest.HitTestCode = htColumnHeader then
  with TcxGridColumnHeaderHitTest(AHitTest) do
  begin
    {check the current column over which the mouse is placed}
    AColumn := Column;
    if TcxGridDBColumn(AColumn).DataBinding.FieldName = 'DailyTotal' then
    begin
      AHint := 'Today + Late';
      with tvWorkload.Site.ClientToScreen(Point(X, Y)) do
      begin
        cxHintStyleController1.ShowHint(X+5, Y+5, '', AHint);
      end;
    end
    else
    if TcxGridDBColumn(AColumn).DataBinding.FieldName = 'TodayPercentage' then
    begin
      AHint := 'Today/Daily Scheduled';
      with tvWorkload.Site.ClientToScreen(Point(X, Y)) do
      begin
        cxHintStyleController1.ShowHint(X+5, Y+5, '', AHint);
      end;
    end
    else
    if TcxGridDBColumn(AColumn).DataBinding.FieldName = 'LatePercentage' then
    begin
      AHint := 'Late/Daily Scheduled';
      with tvWorkload.Site.ClientToScreen(Point(X, Y)) do
      begin
        cxHintStyleController1.ShowHint(X+5, Y+5, '', AHint);
      end;
    end
    else
    if TcxGridDBColumn(AColumn).DataBinding.FieldName = 'DailyCompletedTotal' then
    begin
      AHint := 'Today + Future';
      with tvWorkload.Site.ClientToScreen(Point(X, Y)) do
      begin
        cxHintStyleController1.ShowHint(X+5, Y+5, '', AHint);
      end;
    end
    else
    if TcxGridDBColumn(AColumn).DataBinding.FieldName = 'FuturePercentage' then
    begin
      AHint := 'Future/Daily Completed';
      with tvWorkload.Site.ClientToScreen(Point(X, Y)) do
      begin
        cxHintStyleController1.ShowHint(X+5, Y+5, '', AHint);
      end;
    end

    else
    if TcxGridDBColumn(AColumn).DataBinding.FieldName = 'ProductivityPercentage' then
    begin
      AHint := 'Daily Completed/Daily Schedule';
      with tvWorkload.Site.ClientToScreen(Point(X, Y)) do
      begin
        cxHintStyleController1.ShowHint(X+5, Y+5, '', AHint);
      end;
    end
    else
      cxHintStyleController1.HideHint;
  end;
end;

procedure TfrmMfgWorkloadCompleteReport.tvWorkloadTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems1GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: string);
begin
  inherited;
  if AText = '0.00' then AText := '';
end;

procedure TfrmMfgWorkloadCompleteReport.tvWorkloadTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems5GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: string);
begin
  inherited;
  if (AText = '0.0%') or (AText = '0%') then AText := '';
end;

procedure TfrmMfgWorkloadCompleteReport.tvWorkloadTodayGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText = '0.00' then AText := '';
end;

procedure TfrmMfgWorkloadCompleteReport.tvWorkloadTodayPercentageGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText = '0.0%' then AText :='';
end;

procedure TfrmMfgWorkloadCompleteReport.tvWorkloadWeekdayStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (ARecord.Values[AItem.Index]) = 'Monday' then  AStyle := dmMfgWorkloadCompleteReport.styMonday;
  if (ARecord.Values[AItem.Index]) = 'Tuesday' then  AStyle := dmMfgWorkloadCompleteReport.styTuesday;
  if (ARecord.Values[AItem.Index]) = 'Wednesday' then  AStyle := dmMfgWorkloadCompleteReport.styWednesday;
  if (ARecord.Values[AItem.Index]) = 'Thursday' then  AStyle := dmMfgWorkloadCompleteReport.styThursday;
  if (ARecord.Values[AItem.Index]) = 'Friday' then  AStyle := dmMfgWorkloadCompleteReport.styFriday;
  if (ARecord.Values[AItem.Index]) = 'Saturday' then  AStyle := dmMfgWorkloadCompleteReport.stySaturday;
end;

function TfrmMfgWorkloadCompleteReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear), StartMonthOfQuarter(Adate), 1);
end;

function TfrmMfgWorkloadCompleteReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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
