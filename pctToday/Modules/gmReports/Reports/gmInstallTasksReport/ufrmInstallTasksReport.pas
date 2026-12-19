unit ufrmInstallTasksReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient,
  dxSkinscxPCPainter, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxCalendar, cxCurrencyEdit,
  cxCalc, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxControls, cxGridCustomView, cxGrid, cxPC,
  cxContainer, cxLabel, ToolWin, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  PCTExpandAll, PCTCollapseAll, dxPSCore, dxPScxCommon,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTRefreshButton, PCTResetGrid,
  cxDateUtils, DateUtils, uGridOperations, cxVariants, cxGridCustomPopupMenu,
  cxGridPopupMenu, cxGridExportLink, strUtils, JvCreateProcess,
  cxDBLookupComboBox, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, cxMemo, cxBlobEdit,
  Vcl.StdCtrls, Data.Win.ADODB, dxPScxDBEditorLnks, dxPSTextLnk,
  dxScrollbarAnnotations, cxHyperLinkEdit, dxBarBuiltInMenu, dxPSPrVwAdv,
  dxPSPrVwRibbon, Vcl.AppEvnts, dxPSImgLnk, dxUIAClasses, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmInstallTasksReport = class(TPCTSecureForm)
    cxTabControl1: TcxTabControl;
    grdInstallTasksReport: TcxGrid;
    tvInstallTasksReport: TcxGridDBTableView;
    lvInstallTasksReport: TcxGridLevel;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    cxGridPopupMenu1: TcxGridPopupMenu;
    SaveDialog1: TSaveDialog;
    JvCreateProcess: TJvCreateProcess;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    btnResetGrid: TToolButton;
    ToolButton3: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton4: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExport: TToolButton;
    btnDateRange: TToolButton;
    lblDateRange: TcxLabel;
    lbSpacer: TLabel;
    cxLookAndFeelController1: TcxLookAndFeelController;
    qryReport: TFDQuery;
    dsReport: TDataSource;
    tvInstallTasksReportID: TcxGridDBColumn;
    tvInstallTasksReportJobNum: TcxGridDBColumn;
    tvInstallTasksReportPart: TcxGridDBColumn;
    tvInstallTasksReportContractor: TcxGridDBColumn;
    tvInstallTasksReportJob_Name: TcxGridDBColumn;
    tvInstallTasksReportCabSalesRep: TcxGridDBColumn;
    tvInstallTasksReportLF_Size_Final_Gross: TcxGridDBColumn;
    tvInstallTasksReportFinalized_Sales_Amount_Gross: TcxGridDBColumn;
    tvInstallTasksReportFinalized_Sales: TcxGridDBColumn;
    tvInstallTasksReportSite_Ready_Date: TcxGridDBColumn;
    tvInstallTasksReportMfg_Start: TcxGridDBColumn;
    tvInstallTasksReportCommitted_Delivery_Date: TcxGridDBColumn;
    tvInstallTasksReportPlanned_Install_Date: TcxGridDBColumn;
    tvInstallTasksReportConstruction_Type: TcxGridDBColumn;
    tvInstallTasksReportEstimateCompleteDate: TcxGridDBColumn;
    tvInstallTasksReportRoomName: TcxGridDBColumn;
    tvInstallTasksReportRoomNumber: TcxGridDBColumn;
    tvInstallTasksReportRoomType: TcxGridDBColumn;
    tvInstallTasksReportTaskID: TcxGridDBColumn;
    tvInstallTasksReportTask: TcxGridDBColumn;
    tvInstallTasksReportTaskQty: TcxGridDBColumn;
    tvInstallTasksReportEstimatedHours: TcxGridDBColumn;
    tvInstallTasksReportSpecialty: TcxGridDBColumn;
    tvInstallTasksReportTaskLevel: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure grdBidReporYearToDateDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1,
      ARecordIndex2, AItemIndex: Integer; const V1, V2: Variant;
      var Compare: Integer);
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure tvInstallTasksReportCustomDrawGroupCell(
    Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
    AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure btnDateRangeClick(Sender: TObject);
//    procedure ToolButton6Click(Sender: TObject);
    procedure PCTRefreshButton1Click(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure tvInstallTasksReportCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure btnResetGridClick(Sender: TObject);
    procedure tvInstallTasksReportEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);

  private
    { Private declarations }
  public
    { Public declarations }
    YearBeginning, YearEnding: TDateTime;
  end;

var
  frmInstallTasksReport: TfrmInstallTasksReport;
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

uses
  udmInstallTasksReport, ufrmDateRange, ugasBinder;

{$R *.dfm}

procedure TfrmInstallTasksReport.FormCreate(Sender: TObject);
begin
  Formrev := '2.0g';
  inherited;
  TdxVisualRefinements.Reset;
  WindowState := wsMaximized;

    // set app server var
  LOCAL_APP_FOLDER   := '.\modules\';
  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';
end;

procedure TfrmInstallTasksReport.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(tvInstallTasksReport);

  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  cxTabControl1Change(self);
end;

procedure TfrmInstallTasksReport.btnExportClick(Sender: TObject);
begin
  inherited;
    with SaveDialog1 do
    begin
      Filter := 'Excel Files (*.xls)|*.XLS';
      if Execute  then
        ExportGridToExcel(SaveDialog1.FileName, grdInstallTasksReport, False, True, True, 'xls');
  end;
end;

procedure TfrmInstallTasksReport.btnResetGridClick(Sender: TObject);
begin
  inherited;
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  LoadGridFromRegistry(TcxGridDBTableView(lvInstallTasksReport.GridView));
  PCTRefreshButton1.Click;
end;

procedure TfrmInstallTasksReport.grdBidReporYearToDateDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group records with the same week
  if (TcxGridDBTableView(lvInstallTasksReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvInstallTasksReport.GridView).Items[AItemIndex].Tag = cRangeByWeek) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
          (TcxGridDBTableView(lvInstallTasksReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndoftheWeek(V1), EndOfTheWeek(V2));
  end
  //group records with the same month
  else
  if (TcxGridDBTableView(lvInstallTasksReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvInstallTasksReport.GridView).Items[AItemIndex].Tag = cRangeByMonth) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvInstallTasksReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(lvInstallTasksReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvInstallTasksReport.GridView).Items[AItemIndex].Tag = cRangeByQuarter) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(lvInstallTasksReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare := VarCompare(EndDateOfQuarter(V1, True), EndDateOfQuarter(v2, True));
  end
  //group records with the same year
  else
  if (TcxGridDBTableView(lvInstallTasksReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvInstallTasksReport.GridView).Items[AItemIndex].Tag = cRangeByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(lvInstallTasksReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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

procedure TfrmInstallTasksReport.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
  i: Integer;
  j: Integer;
begin
  inherited;
  try
    Screen.Cursor := crSQLWait;
    Self.ShowStatusMsg('Loading grid view...');
    btnDateRange.Enabled := False;

    tvInstallTasksReportTask.GroupIndex := 0;

//    tvInstallTasksReportEstimateCompleteDate.GroupIndex := 0;
//    tvInstallTasksReportJobNum.GroupIndex := 1;

    // Sold - YTD   set grouping based on tab
    if (cxTabControl1.TabIndex >= 0) AND (cxTabControl1.TabIndex <= 6) then
    begin
      // current week
      if cxTabControl1.TabIndex = 0 then
      begin
        for i := 0 to tvInstallTasksReport.ColumnCount - 1 do
        if tvInstallTasksReport.Columns[i].Properties is TcxDateEditProperties then
        begin
          tvInstallTasksReport.Columns[i].Tag := 0;
        end;
      end;
      // last week
      if cxTabControl1.TabIndex = 1 then
      begin
        for i := 0 to tvInstallTasksReport.ColumnCount - 1 do
        if tvInstallTasksReport.Columns[i].Properties is TcxDateEditProperties then
        begin
          tvInstallTasksReport.Columns[i].Tag := 0;
        end;
      end;
      // group by week
      if cxTabControl1.TabIndex = 2 then
      begin
        for i := 0 to tvInstallTasksReport.ColumnCount - 1 do
        if tvInstallTasksReport.Columns[i].Properties is TcxDateEditProperties then
        begin
          tvInstallTasksReport.Columns[i].Tag := cRangebyWeek;
        end;
        tvInstallTasksReportEstimateCompleteDate.Tag := cRangebyWeek;
        btnDateRange.Enabled := True;
      end
      // group by month
      else
      if cxTabControl1.TabIndex = 3 then
      begin
        for i := 0 to tvInstallTasksReport.ColumnCount - 1 do
        if tvInstallTasksReport.Columns[i].Properties is TcxDateEditProperties then
        begin
          tvInstallTasksReport.Columns[i].Tag := cRangeByMonth;
        end;
        btnDateRange.Enabled := True;
      end
      // group by quarter
      else
      if cxTabControl1.TabIndex = 4 then
      begin
        for i := 0 to tvInstallTasksReport.ColumnCount - 1 do
        if tvInstallTasksReport.Columns[i].Properties is TcxDateEditProperties then
        begin
          tvInstallTasksReport.Columns[i].Tag := cRangeByQuarter;
        end;
        btnDateRange.Enabled := True;
      end
      // group by year
      else
      if cxTabControl1.TabIndex = 5 then
      begin
        for i := 0 to tvInstallTasksReport.ColumnCount - 1 do
        if tvInstallTasksReport.Columns[i].Properties is TcxDateEditProperties then
        begin
          tvInstallTasksReport.Columns[i].Tag := cRangeByYear;
        end;
        btnDateRange.Enabled := True;
      end;

      lvInstallTasksReport.GridView:= tvInstallTasksReport;

      qryReport.Close;

      // current week
      if (cxtabControl1.TabIndex = 0) then
      begin
        WeekBeginning := StartOfTheWeek(DateOf(Now));
        WeekEnding    := EndOfTheWeek(DateOf(Now));
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
        qryReport.ParamByName('StartDate').AsDateTime := WeekBeginning;
        qryReport.ParamByName('EndDate').AsDateTime := WeekEnding;
      end
      else
      //  last week
      if  (cxtabControl1.TabIndex = 1) then
      begin
        WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
        WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
        qryReport.ParamByName('StartDate').AsDateTime := WeekBeginning;
        qryReport.ParamByName('EndDate').AsDateTime := WeekEnding;
      end
      else
      //other views
      begin
        qryReport.ParamByName('StartDate').AsDateTime := YearBeginning;
        qryReport.ParamByName('EndDate').AsDateTime := YearEnding;
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      end;
      qryReport.Open();
    end;
  finally
    PCTCollapseAll1.Click;
    Screen.Cursor:= crDefault;
    Self.ShowStatusMsg(' ');
  end;  // try/finally
end;

procedure TfrmInstallTasksReport.PCTRefreshButton1Click(Sender: TObject);
begin
  inherited;
  cxTabControl1Change(Self);
end;

function TfrmInstallTasksReport.GetDateQuarterValue(ADate: TDateTime): String;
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

function TfrmInstallTasksReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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

function TfrmInstallTasksReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear), StartMonthOfQuarter(Adate), 1);
end;

function TfrmInstallTasksReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
var
  AMonth, AYear: Integer;
begin
  AYear := dxGetDateElement(ADate, deYear);
  AMonth := StartMonthOfQuarter(ADate) + 2;
  Result := EncodeDate(AYear, AMonth, MonthDays[IsLeapYear(AYear), AMonth]);
  if not AIgnoreTime then
    Result := Result + EncodeTime(23,59,59,999);
end;

procedure TfrmInstallTasksReport.tvInstallTasksReportCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmInstallTasksReport.tvInstallTasksReportCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvInstallTasksReport.GridView).ItemCount - 1 do
  begin   // Iterate
     // check column text against grouping text and grouping columns tag #
    // by week tag=1
    if (Pos(TcxGridDBTableView(lvInstallTasksReport.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
       (TcxGridDBTableView(lvInstallTasksReport.GridView).Items[I].Tag = cRangeByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end
    // by month tag=2
    else
    if (Pos(TcxGridDBTableView(lvInstallTasksReport.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvInstallTasksReport.GridView).Items[I].Tag = cRangeByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=4
    else
    if (Pos(TcxGridDBTableView(lvInstallTasksReport.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvInstallTasksReport.GridView).Items[I].Tag = cRangeByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end 
    // by year Tag=4
    else
    if (Pos(TcxGridDBTableView(lvInstallTasksReport.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvInstallTasksReport.GridView).Items[I].Tag = cRangeByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';      
      end
      else
        AViewInfo.Text := 'Year: (BLANK) ';
    end     
  end;    // for
end;

procedure TfrmInstallTasksReport.tvInstallTasksReportEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmInstallTasksReport.btnDateRangeClick(Sender: TObject);
var
  frmDateRange: TfrmDateRange;
begin
  inherited;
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
      PCTRefreshButton1.Click;
    end;
  finally
    frmDateRange.Release;
  end;
end;

end.
