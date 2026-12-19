unit ufrmOperationsOverviewReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, uGridOperations,
  dxSkinsCore, dxSkinscxPCPainter, cxStyles, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxCalendar,
  cxCurrencyEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  cxGridCustomPopupMenu, cxGridPopupMenu, dxPSCore, dxPScxCommon,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxControls, cxGridCustomView, cxGrid, cxPC, cxContainer, cxLabel,
  PCTExpandAll, PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint,
  PCTResetGrid, PCTRefreshButton, ToolWin, DateUtils, cxDateUtils, cxVariants,
  cxGridExportLink, cxMRUEdit, cxLookAndFeels, cxLookAndFeelPainters,
  cxNavigator, dxDateRanges, System.StrUtils,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxScrollbarAnnotations, dxBarBuiltInMenu,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, Data.Win.ADODB;

type
  TfrmOperationsOverviewReport = class(TPCTSecureForm)
    SaveDialog1: TSaveDialog;
    dxComponentPrinter1: TdxComponentPrinter;
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter1Link1: TdxGridReportLink;
    pnlTop: TPanel;
    TToolbar: TToolBar;
    ToolButton1: TToolButton;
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
    ToolButton5: TToolButton;
    pnlMain: TPanel;
    cxTabControl1: TcxTabControl;
    grdOverview: TcxGrid;
    tvOverview: TcxGridDBTableView;
    tvOverviewJobID: TcxGridDBColumn;
    tvOverviewJobNum: TcxGridDBColumn;
    tvOverviewPart: TcxGridDBColumn;
    tvOverviewProjectType: TcxGridDBColumn;
    tvOverviewContractor: TcxGridDBColumn;
    tvOverviewBuyer: TcxGridDBColumn;
    tvOverviewOwner: TcxGridDBColumn;
    tvOverviewJob_Name: TcxGridDBColumn;
    tvOverviewJob_Location: TcxGridDBColumn;
    tvOverviewSalesRep: TcxGridDBColumn;
    tvOverviewDate: TcxGridDBColumn;
    tvOverviewAmount: TcxGridDBColumn;
    tvOverviewStage: TcxGridDBColumn;
    lvOverview: TcxGridLevel;
    lblDateRange: TcxLabel;
    dsReport: TDataSource;
    qryReport: TADODataSet;
    tvOverviewProductLine: TcxGridDBColumn;
    btnRefresh: TPCTRefreshButton;
    tvOverviewServicesProvided: TcxGridDBColumn;
    tvOverviewFinalized_Date: TcxGridDBColumn;
    tvOverviewOrderComplete_Date: TcxGridDBColumn;
    tvOverviewMaterials_Received_Date: TcxGridDBColumn;
    tvOverviewDeliveryInstall_Complete: TcxGridDBColumn;
    tvOverviewInstallStart_Date: TcxGridDBColumn;
    tvOverviewInstallInspected_Complete: TcxGridDBColumn;
    tvOverviewJobReviewDate: TcxGridDBColumn;
    tvOverviewSalesTaxAmount: TcxGridDBColumn;
    tvOverviewProjectName: TcxGridDBColumn;
    tvOverviewProductID: TcxGridDBColumn;
    tvOverviewContractorID: TcxGridDBColumn;
    tvOverviewProjectID: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure tvOverviewCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure btnDateRangeClick(Sender: TObject);
    procedure tvOverviewCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure cxTabControl1Change(Sender: TObject);
    procedure tvOverviewDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1,
      ARecordIndex2, AItemIndex: Integer; const V1, V2: Variant;
      var Compare: Integer);
    procedure btnExportClick(Sender: TObject);
    procedure btnResetGridClick(Sender: TObject);
    procedure tvOverviewProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    { Private declarations }

  public
    { Public declarations }
    YearBeginning,
    YearEnding: TDateTime;
    sKeyField : integer;
  end;

var
  frmOperationsOverviewReport: TfrmOperationsOverviewReport;

const
  cRangeByWeek    = 1;
  cRangeByMonth   = 2;
  cRangeByQuarter = 3;
  cRangeByYear    = 4;

implementation

uses
  udmOperationsOverviewReport, ufrmDateRange, ufrmAbout, uAssocExec, pctUserClass,
  uGasBinder, udmGasBinder, ufrmProgress;

{$R *.dfm}

procedure TfrmOperationsOverviewReport.FormCreate(Sender: TObject);
begin
  Formrev := '1.0g';
  inherited;
  TdxVisualRefinements.Reset;
  WindowState := wsMaximized;
end;

procedure TfrmOperationsOverviewReport.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(tvOverview);

  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  cxTabControl1Change(self);
end;

function TfrmOperationsOverviewReport.GetDateQuarterValue(ADate: TDateTime): String;
var sqtr, sYr: string;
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


function TfrmOperationsOverviewReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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


procedure TfrmOperationsOverviewReport.btnResetGridClick(Sender: TObject);
begin
  inherited;
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  LoadGridFromRegistry(TcxGridDBTableView(lvOverview.GridView));
  btnRefresh.Click;
end;

function TfrmOperationsOverviewReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result :=
    EncodeDate(dxGetDateElement(ADate, deYear), StartMonthOfQuarter(Adate), 1);
end;

procedure TfrmOperationsOverviewReport.btnExportClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, grdOverview, False, True, True, 'xls');
  end;
end;

procedure TfrmOperationsOverviewReport.cxTabControl1Change(Sender: TObject);
var
  StartDate, EndDate: TDateTime;
begin
  inherited;
  qryReport.Close;
  try
    Screen.Cursor := crSQLWait;
    Self.ShowStatusMsg('Loading grid view...');
    btnDateRange.Enabled := False;

    // Sold - YTD   set grouping based on tab
    if (cxTabControl1.TabIndex >= 0) AND (cxTabControl1.TabIndex <= 6) then
    begin
      // current week
      if cxTabControl1.TabIndex = 0 then
      begin
        tvOverviewDate.Tag := 0;
        tvOverviewDate.GroupIndex := 0;
        tvOverviewStage.GroupIndex := 1;
        tvOverviewDate.DateTimeGrouping := dtgbyDate;
      end
      else
      // last week
      if cxTabControl1.TabIndex = 1 then
      begin
        tvOverviewDate.Tag := 0;
        tvOverviewDate.GroupIndex := 0;
        tvOverviewStage.GroupIndex := 1;
        tvOverviewDate.DateTimeGrouping := dtgbyDate;
      end
      else
      // group by week
      if cxTabControl1.TabIndex = 2 then
      begin
        tvOverviewDate.Tag := cRangebyWeek;
        tvOverviewDate.GroupIndex := 0;
        tvOverviewStage.GroupIndex := 1;
        tvOverviewDate.DateTimeGrouping := dtgbyDateAndTime;
        btnDateRange.Enabled := True;
      end
      // group by month
      else
      if cxTabControl1.TabIndex = 3 then
      begin
        tvOverviewDate.Tag := cRangeByMonth;
        tvOverviewDate.GroupIndex := 0;
        tvOverviewStage.GroupIndex := 1;
        tvOverviewDate.DateTimeGrouping := dtgbyDateAndTime;
        btnDateRange.Enabled := True;
      end
      // group by quarter
      else
      if cxTabControl1.TabIndex = 4 then
      begin
        tvOverviewDate.Tag := cRangeByQuarter;
        tvOverviewDate.GroupIndex := 0;
        tvOverviewStage.GroupIndex := 1;
        tvOverviewDate.DateTimeGrouping := dtgbyDateAndTime;
        btnDateRange.Enabled := True;
      end
      // group by year
      else
      if cxTabControl1.TabIndex = 5 then
      begin
        tvOverviewDate.Tag := cRangeByYear;
        tvOverviewDate.GroupIndex := 0;
        tvOverviewStage.GroupIndex := 1;
        tvOverviewDate.DateTimeGrouping := dtgbyDateAndTime;
        btnDateRange.Enabled := True;
      end;

      // current week
      if (cxtabControl1.TabIndex = 0) then
      begin

      //Set Week variable equal to beginning and ending dates of week
        StartDate := StartOfTheWeek(DateOf(Now));
        EndDate   := EndOfTheWeek(DateOf(Now));

        lblDateRange.Caption:= 'Start Date: ' + DateToStr(StartDate) + #10#13 + 'End Date: ' + DateToStr(EndDate);
      end
      //  last week
      else
      if (cxtabControl1.TabIndex = 1) then
      begin
        //Set Week variable equal to beginning and ending dates of week
        StartDate := StartOfTheWeek(DateOf(Now) - 7);
        EndDate    := EndOfTheWeek(DateOf(Now) - 7);
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(StartDate) + #10#13 + 'End Date: ' + DateToStr(EndDate);
      end
      //other views
      else
      if (cxtabControl1.TabIndex > 1) then
      begin
        StartDate := YearBeginning;
        EndDate    := YearEnding;
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      end;    // with

      qryReport.Parameters.ParamByName('StartDate').Value := StartDate;
      qryReport.Parameters.ParamByName('EndDate').Value := EndDate;
      qryReport.Open;
    end;
  finally
  	// free resources
    PCTCollapseAll1.Click;
    PCTCollapseAll1.Click;
    Screen.Cursor:= crDefault;
    Self.ShowStatusMsg(' ');
  end;  // try/finally
end;

function TfrmOperationsOverviewReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
var
  AMonth, AYear: Integer;
begin
  AYear := dxGetDateElement(ADate, deYear);
  AMonth := StartMonthOfQuarter(ADate) + 2;
  Result := EncodeDate(AYear, AMonth, MonthDays[IsLeapYear(AYear), AMonth]);
  if not AIgnoreTime then
    Result := Result + EncodeTime(23,59,59,999);
end;

procedure TfrmOperationsOverviewReport.tvOverviewCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmOperationsOverviewReport.tvOverviewCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
  sTaskNum : string;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvOverview.GridView).ItemCount - 1 do
  begin
    // by week tag=1
    if (Pos(TcxGridDBTableView(lvOverview.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
       (TcxGridDBTableView(lvOverview.GridView).Items[I].Tag = cRangeByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end
    // by month tag=2
    else
    if (Pos(TcxGridDBTableView(lvOverview.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvOverview.GridView).Items[I].Tag = cRangeByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=4
    else
    if (Pos(TcxGridDBTableView(lvOverview.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvOverview.GridView).Items[I].Tag = cRangeByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=4
    else
    if (Pos(TcxGridDBTableView(lvOverview.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvOverview.GridView).Items[I].Tag = cRangeByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
      else
        AViewInfo.Text := 'Year: (BLANK) ';
      end;
  end;
end;

procedure TfrmOperationsOverviewReport.tvOverviewDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;

  //group records with the same week
  if (TcxGridDBTableView(lvOverview.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvOverview.GridView).Items[AItemIndex].Tag = cRangeByWeek) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvOverview.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndoftheWeek(V1), EndOfTheWeek(V2));
  end
  //group records with the same month
  else
  if (TcxGridDBTableView(lvOverview.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvOverview.GridView).Items[AItemIndex].Tag = cRangeByMonth) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(lvOverview.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(lvOverview.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvOverview.GridView).Items[AItemIndex].Tag = cRangeByQuarter) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(lvOverview.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare := VarCompare(EndDateOfQuarter(V1, True), EndDateOfQuarter(v2, True));
  end
  //group records with the same year
  else
  if (TcxGridDBTableView(lvOverview.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvOverview.GridView).Items[AItemIndex].Tag = cRangeByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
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
  end
  else
    if VarType(V2) = varNull then
      Compare := -1
    else
      Compare := VarCompare(V1, V2);
end;

procedure TfrmOperationsOverviewReport.tvOverviewProductLineStylesGetContentStyle(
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

procedure TfrmOperationsOverviewReport.btnDateRangeClick(Sender: TObject);
var
  frmDateRange: TfrmDateRange;
begin
  inherited;
  try
    frmDateRange := TfrmDateRange.Create(Self);
    frmDateRange.Top := btnDateRange.Top + 20;
    frmDateRange.Left := btnDateRange.Left + btnDateRange.Width;

    if frmDateRange.ShowModal = mrOK then
    begin
      YearBeginning := frmDateRange.dtStartDate;
      YearEnding := frmDateRange.dtEndDate;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      cxTabControl1Change(cxTabControl1);
    end;
  finally
    frmDateRange.Release;
  end;
end;

end.
