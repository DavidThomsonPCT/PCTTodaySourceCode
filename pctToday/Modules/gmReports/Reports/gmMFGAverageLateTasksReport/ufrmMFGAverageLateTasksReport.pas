unit ufrmMFGAverageLateTasksReport;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, uPCTSecureForm, Vcl.ExtCtrls, Vcl.Menus,
  JvMenus, JvComponentBase, JvSystemPopup, Vcl.ComCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges, cxGridExportLink,
  cxDataControllerConditionalFormattingRulesManagerDialog, Data.DB, cxDBData,
  Data.Win.ADODB, cxClasses, System.ImageList, Vcl.ImgList, cxPC, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, PCTExpandAll, PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint,
  PCTResetGrid, PCTRefreshButton, Vcl.ToolWin, cxTextEdit, cxCalendar, strUtils,
  cxCurrencyEdit, cxContainer, cxLabel, JvCreateProcess, DateUtils, cxDateUtils,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, cxVariants,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPSCore, dxPScxCommon, dxScrollbarAnnotations,
  dxBarBuiltInMenu, dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, Vcl.StdCtrls,
  cxBlobEdit, dxUIAClasses, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxGridCustomPopupMenu, cxGridPopupMenu, cxGeometry,
  dxCustomData, cxCustomCanvas, dxCoreGraphics, dxChartCore, dxChartData,
  dxChartLegend, dxChartSimpleDiagram, dxChartXYDiagram,
  dxChartXYSeriesLineView, dxChartXYSeriesAreaView, dxChartMarkers,
  dxChartXYSeriesBarView, dxChartDBData, dxCoreClasses, dxChartPalette,
  dxChartControl, cxGridBandedTableView, cxGridDBBandedTableView;

type
  TfrmMFGAverageLateTasksReport = class(TPCTSecureForm)
    cxTabControl1: TcxTabControl;
    dsReport: TDataSource;
    JvCreateProcess: TJvCreateProcess;
    SaveDialog1: TSaveDialog;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton2: TToolButton;
    btnPrintGrid: TPCTPrint;
    btnPrintPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    ToolButton3: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton4: TToolButton;
    btnExport: TToolButton;
    btnDateRange: TToolButton;
    ToolButton5: TToolButton;
    lblDateRange: TcxLabel;
    qryReport_Old: TFDQuery;
    cxGridPopupMenu1: TcxGridPopupMenu;
    btnShop: TButton;
    cxPageControl1: TcxPageControl;
    tsGrid: TcxTabSheet;
    tsGraphTaskCount: TcxTabSheet;
    dsEngineeringTC: TDataSource;

    ccTaskCount: TdxChartControl;
    chartXYTaskCount: TdxChartXYDiagram;
    xyEngineeringTC: TdxChartXYSeries;
    xyEngineeringAverageTC: TdxChartXYSeries;
    xyMillingTC: TdxChartXYSeries;
    xyMillingAverageTC: TdxChartXYSeries;
    xyFaceFrameTC: TdxChartXYSeries;
    xyFaceFrameAverageTC: TdxChartXYSeries;
    dsEngineeringAverageTC: TDataSource;
    dsMillingTC: TDataSource;
    dsMillingAverageTC: TDataSource;
    dsFaceFrameTC: TDataSource;
    dsFaceFrameAverageTC: TDataSource;
    xyNailingTC: TdxChartXYSeries;
    xyNailingAverageTC: TdxChartXYSeries;
    dsNailingTC: TDataSource;
    dsNailingAverageTC: TDataSource;
    xySandingTC: TdxChartXYSeries;
    xySandingAverageTC: TdxChartXYSeries;
    dsSandingTC: TDataSource;
    dsSandingAverageTC: TDataSource;
    xyDoorTC: TdxChartXYSeries;
    xyDoorAverageTC: TdxChartXYSeries;
    dsDoorTC: TDataSource;
    dsDoorAverageTC: TDataSource;
    xyCustomTC: TdxChartXYSeries;
    xyCustomAverageTC: TdxChartXYSeries;
    dsCustomTC: TDataSource;
    dsCustomAverageTC: TDataSource;
    xyFinishingTC: TdxChartXYSeries;
    xyFinishingAverageTC: TdxChartXYSeries;
    dsFinishingTC: TDataSource;
    dsFinishingAverageTC: TDataSource;
    xyFinalAssemblyTC: TdxChartXYSeries;
    xyFinalAssemblyAverageTC: TdxChartXYSeries;
    xyMoldingTC: TdxChartXYSeries;
    xyMoldingAverageTC: TdxChartXYSeries;
    dsMoldingTC: TDataSource;
    dsMoldingAverageTC: TDataSource;
    xyStorageTC: TdxChartXYSeries;
    xyStorageAverageTC: TdxChartXYSeries;
    dsStorageTC: TDataSource;
    dsStorageAverageTC: TDataSource;
    xyShopTC: TdxChartXYSeries;
    xyShopAverageTC: TdxChartXYSeries;
    dsShopTC: TDataSource;
    dsShopAverageTC: TDataSource;

    ccTaskHours: TdxChartControl;
    chartXYTaskHours: TdxChartXYDiagram;
    xyEngineeringTH: TdxChartXYSeries;
    xyEngineeringAverageTH: TdxChartXYSeries;
    xyMillingTH: TdxChartXYSeries;
    xyMillingAverageTH: TdxChartXYSeries;
    xyFaceFrameTH: TdxChartXYSeries;
    xyFaceFrameAverageTH: TdxChartXYSeries;
    dsEngineeringAverageTH: TDataSource;
    dsMillingAverageTH: TDataSource;
    dsFaceFrameTH: TDataSource;
    dsFaceFrameAverageTH: TDataSource;
    xyNailingTH: TdxChartXYSeries;
    xyNailingAverageTH: TdxChartXYSeries;
    dsNailingTH: TDataSource;
    dsNailingAverageTH: TDataSource;
    xySandingTH: TdxChartXYSeries;
    xySandingAverageTH: TdxChartXYSeries;
    dsSandingAverageTH: TDataSource;
    xyDoorTH: TdxChartXYSeries;
    xyDoorAverageTH: TdxChartXYSeries;
    dsDoorTH: TDataSource;
    dsDoorAverageTH: TDataSource;
    xyCustomTH: TdxChartXYSeries;
    xyCustomAverageTH: TdxChartXYSeries;
    dsCustomTH: TDataSource;
    dsCustomAverageTH: TDataSource;
    xyFinishingTH: TdxChartXYSeries;
    xyFinishingAverageTH: TdxChartXYSeries;
    dsFinishingTH: TDataSource;
    dsFinishingAverageTH: TDataSource;
    xyFinalAssemblyTH: TdxChartXYSeries;
    xyFinalAssemblyAverageTH: TdxChartXYSeries;
    xyMoldingTH: TdxChartXYSeries;
    xyMoldingAverageTH: TdxChartXYSeries;
    dsMoldingTH: TDataSource;
    dsMoldingAverageTH: TDataSource;
    xyStorageTH: TdxChartXYSeries;
    xyStorageAverageTH: TdxChartXYSeries;
    dsStorageTH: TDataSource;
    xyShopTH: TdxChartXYSeries;
    xyShopAverageTH: TdxChartXYSeries;
    dsShopTH: TDataSource;
    lvReport: TcxGridLevel;
    grdReport: TcxGrid;
    tvReport: TcxGridDBBandedTableView;
    qryReport: TFDQuery;
    tvReportTodayWas: TcxGridDBBandedColumn;
    tvReportShopStaffLevel: TcxGridDBBandedColumn;
    tvReportMfgWorkHours: TcxGridDBBandedColumn;
    tvReportEngLateCount: TcxGridDBBandedColumn;
    tvReportMilLateCount: TcxGridDBBandedColumn;
    tvReportFacLateCount: TcxGridDBBandedColumn;
    tvReportNalLateCount: TcxGridDBBandedColumn;
    tvReportSanLateCount: TcxGridDBBandedColumn;
    tvReportDorLateCount: TcxGridDBBandedColumn;
    tvReportCusLateCount: TcxGridDBBandedColumn;
    tvReportFinLateCount: TcxGridDBBandedColumn;
    tvReportFasLateCount: TcxGridDBBandedColumn;
    tvReportMolLateCount: TcxGridDBBandedColumn;
    tvReportStoLateCount: TcxGridDBBandedColumn;
    tvReportShpLateCount: TcxGridDBBandedColumn;
    tvReportEngLateHours: TcxGridDBBandedColumn;
    tvReportMilLateHours: TcxGridDBBandedColumn;
    tvReportFacLateHours: TcxGridDBBandedColumn;
    tvReportNalLateHours: TcxGridDBBandedColumn;
    tvReportSanLateHours: TcxGridDBBandedColumn;
    tvReportDorLateHours: TcxGridDBBandedColumn;
    tvReportCusLateHours: TcxGridDBBandedColumn;
    tvReportFinLateHours: TcxGridDBBandedColumn;
    tvReportFasLateHours: TcxGridDBBandedColumn;
    tvReportMolLateHours: TcxGridDBBandedColumn;
    tvReportStoLateHours: TcxGridDBBandedColumn;
    tvReportShpLateHours: TcxGridDBBandedColumn;
    tsGraphTaskHours: TcxTabSheet;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure btnDateRangeClick(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure tvReportCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure tvReportCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvReportEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvReportDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
  private
    { Private declarations }
    FShowShop: Boolean;
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
  public
    { Public declarations }
    YearBeginning,YearEnding: TDateTime;
  end;

var
  frmMFGAverageLateTasksReport: TfrmMFGAverageLateTasksReport;

  LOCAL_APP_FOLDER:   String;
  SHARED_APP_FOLDER:  String;
  SHARED_ROOT_FOLDER: String;

const
  cRangeByWeek    = 1;
  cRangeByMonth   = 2;
  cRangeByQuarter = 3;
  cRangeByYear    = 4;
  cRangeByMarket  = 5;

implementation

uses udmMFGAverageLateTasksReport, ufrmDateRange, ugasBinder, uGridOperations,
  udmLateTasks;

{$R *.dfm}

procedure TfrmMFGAverageLateTasksReport.btnDateRangeClick(Sender: TObject);
var
  frmDateRange: TfrmDateRange;
begin
  inherited;
  frmDateRange := TfrmDateRange.Create(self);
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
      btnRefreshGrid.Click;

      if  (cxtabControl1.TabIndex = 7) then
      begin
        dmLateTasks.RefreshTaskCountData(YearBeginning,YearEnding);
      end
      else
      if  (cxtabControl1.TabIndex = 8) then
      begin
        dmLateTasks.RefreshTaskHoursData(YearBeginning,YearEnding);
      end;
    end;
  finally
    FreeAndNil(frmDateRange);
  end;
end;

procedure TfrmMFGAverageLateTasksReport.btnExportClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, grdReport, False, True, True, 'xls');
  end;
end;

procedure TfrmMFGAverageLateTasksReport.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
  GraphBeginning, GraphEnding: TDateTime;
begin
  inherited;
  try
    Screen.Cursor := crSQLWait;
    Self.ShowStatusMsg('Loading grid view...');
    btnDateRange.Enabled := False;
    tvReport.BeginUpdate;

    if cxTabControl1.TabIndex = 7 then
      cxpageControl1.ActivePageIndex := 1
    else
    if cxTabControl1.TabIndex = 8 then
      cxpageControl1.ActivePageIndex := 2
    else
      cxpageControl1.ActivePageIndex := 0;

    GraphBeginning := YearBeginning;
    GraphEnding := YearEnding;

    // Sold - YTD   set grouping based on tab
    if (cxTabControl1.TabIndex >= 0) and (cxTabControl1.TabIndex <= 6) then
    begin
      // current week
      if cxTabControl1.TabIndex = 0 then
      begin
        tvReportTodayWas.Tag := 0;
        tvReportTodayWas.DateTimeGrouping := dtgbyDate;
      end
      else
      // last week
      if cxTabControl1.TabIndex = 1 then
      begin
        tvReportTodayWas.Tag := 0;
        tvReportTodayWas.DateTimeGrouping := dtgbyDate;
      end
      else
      //group by day
      if cxTabControl1.TabIndex = 2 then
      begin
        tvReportTodayWas.Tag := 0;
        tvReportTodayWas.DateTimeGrouping := dtgbyDate;
        btnDateRange.Enabled := True;
      end
      else
      // group by week
      if cxTabControl1.TabIndex = 3 then
      begin
        tvReportTodayWas.Tag := cRangebyWeek;
        tvReportTodayWas.GroupIndex := 0;
        tvReportTodayWas.DateTimeGrouping := dtgbyDateAndTime;
        btnDateRange.Enabled := True;
      end
      // group by month
      else
      if cxTabControl1.TabIndex = 4 then
      begin
        tvReportTodayWas.Tag := cRangeByMonth;
        tvReportTodayWas.GroupIndex := 0;
        tvReportTodayWas.DateTimeGrouping := dtgbyDateAndTime;
        btnDateRange.Enabled := True;
      end
      // group by quarter
      else
      if cxTabControl1.TabIndex = 5 then
      begin
        tvReportTodayWas.Tag := cRangeByQuarter;
        tvReportTodayWas.GroupIndex := 0;
        tvReportTodayWas.DateTimeGrouping := dtgbyDateAndTime;
        btnDateRange.Enabled := True;
      end
      // group by year
      else
      if cxTabControl1.TabIndex = 6 then
      begin
        tvReportTodayWas.Tag := cRangeByYear;
        tvReportTodayWas.GroupIndex := 0;
        tvReportTodayWas.DateTimeGrouping := dtgbyDateAndTime;
        btnDateRange.Enabled := True;
      end;

      qryReport.Close;

      // current week
      if (cxtabControl1.TabIndex = 0) then
      begin
      //Set Week variable equal to beginning and ending dates of week
        WeekBeginning := StartOfTheWeek(DateOf(Now));
        WeekEnding    := EndOfTheWeek(DateOf((Now)+6));
        qryReport.ParamByName('StartDate').Value := WeekBeginning;
        qryReport.ParamByName('EndDate').Value := WeekEnding;
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
        GraphBeginning := WeekBeginning;
        GraphEnding := WeekEnding;
      end
      //  last week
      else
      if  (cxtabControl1.TabIndex = 1) then
      begin
        //Set Week variable equal to beginning and ending dates of week
        WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
        WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);
        qryReport.ParamByName('StartDate').Value := WeekBeginning;
        qryReport.ParamByName('EndDate').Value := WeekEnding;
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
        GraphBeginning := WeekBeginning;
        GraphEnding := WeekEnding;
      end
      //other views
      else
      begin
        qryReport.ParamByName('StartDate').Value := YearBeginning;
        qryReport.ParamByName('EndDate').Value := YearEnding;
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
        GraphBeginning := YearBeginning;
        GraphEnding := YearEnding;
      end;
      qryReport.Open;
    end;

    if  (cxtabControl1.TabIndex = 7) then
    begin
      btnDateRange.Enabled := True;
      dmLateTasks.RefreshTaskCountData(GraphBeginning,GraphEnding);
    end;

    if  (cxtabControl1.TabIndex = 8) then
    begin
      btnDateRange.Enabled := True;
      dmLateTasks.RefreshTaskHoursData(GraphBeginning,GraphEnding);
    end;

  finally
    tvReport.EndUpdate;
    btnCollapseAll.Click;
    Screen.Cursor:= crDefault;
    Self.ShowStatusMsg(' ');
  end;
end;

procedure TfrmMFGAverageLateTasksReport.FormCreate(Sender: TObject);
begin
  FormRev := '2.0g';
  inherited;
    // set app server var
  LOCAL_APP_FOLDER   := '.\modules\';
  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';

  TdxVisualRefinements.Reset;
end;

procedure TfrmMFGAverageLateTasksReport.FormShow(Sender: TObject);
begin
  inherited;
  FShowShop := False;
  cxpageControl1.ActivePageIndex := 0;
  cxPageControl1.HideTabs := True;

  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));

  SaveGridToRegistry(tvReport);

  dmLateTasks.SetUpGraphDataSets;

  cxTabControl1Change(self);
end;

function TfrmMFGAverageLateTasksReport.GetDateQuarterValue(ADate: TDateTime): String;
var sqtr, sYr: string;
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

function TfrmMFGAverageLateTasksReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
var iMonth: Integer;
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

function TfrmMFGAverageLateTasksReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
var
  AMonth, AYear: Integer;
begin
  AYear := dxGetDateElement(ADate, deYear);
  AMonth := StartMonthOfQuarter(ADate) + 2;
  Result := EncodeDate(AYear, AMonth, MonthDays[IsLeapYear(AYear), AMonth]);
  if not AIgnoreTime then
    Result := Result + EncodeTime(23,59,59,999);
end;

procedure TfrmMFGAverageLateTasksReport.tvReportCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmMFGAverageLateTasksReport.tvReportCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvReport.GridView).ItemCount - 1 do begin
  // Iterate
     // check column text against grouping text and grouping columns tag #
    // by week tag=1
    if (Pos(TcxGridDBTableView(lvReport.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
       (TcxGridDBTableView(lvReport.GridView).Items[I].Tag = cRangeByWeek) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end
    // by month tag=2
    else if (Pos(TcxGridDBTableView(lvReport.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvReport.GridView).Items[I].Tag = cRangeByMonth) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=4
    else if (Pos(TcxGridDBTableView(lvReport.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvReport.GridView).Items[I].Tag = cRangeByQuarter) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=4
    else if (Pos(TcxGridDBTableView(lvReport.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvReport.GridView).Items[I].Tag = cRangeByYear) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
      else
        AViewInfo.Text := 'Year: (BLANK) ';
    end
  end;
end;

procedure TfrmMFGAverageLateTasksReport.tvReportDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
begin
  inherited;
    //group records with the same week
    if (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Tag = cRangeByWeek) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(lvReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear2, AMonth2, ADay);
      Compare := VarCompare(EndoftheWeek(V1), EndOfTheWeek(V2));
    end
    //group records with the same month
    else if (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Tag = cRangeByMonth) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(lvReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
    end
    // group records by quarter
    else if (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Tag = cRangeByQuarter) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(lvReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare := VarCompare(EndDateOfQuarter(V1, True), EndDateOfQuarter(v2, True));
    end
    //group records with the same year
    else if (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Tag = cRangeByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(lvReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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
      end else
      if VarType(V2) = varNull then
        Compare := -1
      else
        Compare := VarCompare(V1, V2);
end;

procedure TfrmMFGAverageLateTasksReport.tvReportEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.
