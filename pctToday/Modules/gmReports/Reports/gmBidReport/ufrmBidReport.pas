unit ufrmBidReport;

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
  TfrmBidReport = class(TPCTSecureForm)
    cxTabControl1: TcxTabControl;
    grdBidReport: TcxGrid;
    tvBidReport: TcxGridDBTableView;
    tvBidReportJobNum: TcxGridDBColumn;
    tvBidReportPart: TcxGridDBColumn;
    tvBidReportTotalTimeOnJob: TcxGridDBColumn;
    tvBidReportTotalTimeOnJobEng: TcxGridDBColumn;
    tvBidReportSales_Class: TcxGridDBColumn;
    tvBidReportBidtype: TcxGridDBColumn;
    tvBidReportContractor: TcxGridDBColumn;
    tvBidReportBuyer: TcxGridDBColumn;
    tvBidReportOwner: TcxGridDBColumn;
    tvBidReportJob_Name: TcxGridDBColumn;
    tvBidReportstreet_num: TcxGridDBColumn;
    tvBidReportstreet_name: TcxGridDBColumn;
    tvBidReportJob_Location: TcxGridDBColumn;
    tvBidReportSales_Initial: TcxGridDBColumn;
    tvBidReportteam: TcxGridDBColumn;
    tvBidReportbidsubmitted: TcxGridDBColumn;
    tvBidReportbidamount: TcxGridDBColumn;
    tvBidReportLFbid: TcxGridDBColumn;
    tvBidReportNumber_Of_Units: TcxGridDBColumn;
    tvBidReportbidlogtype: TcxGridDBColumn;
    tvBidReportlead_category: TcxGridDBColumn;
    tvBidReportlead_source: TcxGridDBColumn;
    tvBidReportlead_provider: TcxGridDBColumn;
    lvBidReport: TcxGridLevel;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    cxGridPopupMenu1: TcxGridPopupMenu;
    SaveDialog1: TSaveDialog;
    tvBidReportDepartment: TcxGridDBColumn;
    JvCreateProcess: TJvCreateProcess;
    tvBidReportbidresult: TcxGridDBColumn;
    tvBidReportawardedto: TcxGridDBColumn;
    tvBidReportawardreason: TcxGridDBColumn;
    tvBidReportApproved_Sales: TcxGridDBColumn;
    tvBidReportFinalized_Sales: TcxGridDBColumn;
    tvBidReportFinalized_Sales_Amount: TcxGridDBColumn;
    tvBidReportbidresultdate: TcxGridDBColumn;
    tvBidReportLost_Sales_Date: TcxGridDBColumn;
    tvBidReportLF_SIZE: TcxGridDBColumn;
    tvBidReportLF_Size_Final: TcxGridDBColumn;
    tvBidReportSales_Amount: TcxGridDBColumn;
    tvBidReportClose_Detail_ID: TcxGridDBColumn;
    tvBidReportSite_Ready_Date: TcxGridDBColumn;
    tvBidReportLead_Type: TcxGridDBColumn;
    tvBidReportCounty: TcxGridDBColumn;
    tvBidReportSub_Region: TcxGridDBColumn;
    tvBidReportJobMargin: TcxGridDBColumn;
    tvBidReportFactor: TcxGridDBColumn;
    tvBidReportCity_Region: TcxGridDBColumn;
    tvBidReportStaticStatus: TcxGridDBColumn;
    tvBidReportStaticStatusDetail: TcxGridDBColumn;
    tvBidReportDeposit_Received: TcxGridDBColumn;
    tvBidReportDeposit_Invoiced: TcxGridDBColumn;
    tvBidReportCut_Job: TcxGridDBColumn;
    tvBidReportShipped: TcxGridDBColumn;
    tvBidReportloggedin: TcxGridDBColumn;
    tvBidReportLoggedInBy: TcxGridDBColumn;
    tvBidReportZip: TcxGridDBColumn;
    tvBidReportCloset_Bid: TcxGridDBColumn;
    tvBidReportCloset_Bid_Amount: TcxGridDBColumn;
    tvBidReportBidPerLF: TcxGridDBColumn;
    tvBidReportSalesPerLF: TcxGridDBColumn;
    tvBidReportFinalPerLF: TcxGridDBColumn;
    tvBidReportcomments: TcxGridDBColumn;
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
    tvBidReportGreen_Folder_Completed: TcxGridDBColumn;
    tvBidReportBidToLostDays: TcxGridDBColumn;
    tvBidReportBidToSalesDays: TcxGridDBColumn;
    tvBidReportSoldToGreenDays: TcxGridDBColumn;
    tvBidReportGreenToFinalDays: TcxGridDBColumn;
    tvBidReportSoldToLostSalesDays: TcxGridDBColumn;
    tvBidReportFinalToShipDays: TcxGridDBColumn;
    tvBidReportReportDate: TcxGridDBColumn;
    tvBidReportPermitID: TcxGridDBColumn;
    tvBidReportJobFolderLink: TcxGridDBColumn;
    tvBidReportBusinessFolderLink: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    tvBidReportBidTimeonJob: TcxGridDBColumn;
    tvBidReportBidJobMargin: TcxGridDBColumn;
    tvBidReportBidLF: TcxGridDBColumn;
    tvBidReportBidRevision: TcxGridDBColumn;
    tvBidReportBidCabinets: TcxGridDBColumn;
    tvBidReportBidFeatures: TcxGridDBColumn;
    tvBidReportBidHandling: TcxGridDBColumn;
    tvBidReportBidFactoryFinish: TcxGridDBColumn;
    tvBidReportBidTotalAmount: TcxGridDBColumn;
    qryReport: TFDQuery;
    dsReport: TDataSource;
    tvBidReportProjectID: TcxGridDBColumn;
    tvBidReportProjectName: TcxGridDBColumn;
    tvBidReportProjectSoldDate: TcxGridDBColumn;
    tvBidReportProjectType: TcxGridDBColumn;
    tvBidReportJobID: TcxGridDBColumn;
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
    procedure tvBidReportCustomDrawGroupCell(
    Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
    AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure btnDateRangeClick(Sender: TObject);
//    procedure ToolButton6Click(Sender: TObject);
    procedure PCTRefreshButton1Click(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure tvBidReportCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure btnResetGridClick(Sender: TObject);
    procedure tvBidReportDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure tvBidReportCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvBidReportEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);

  private
    { Private declarations }
  public
    { Public declarations }
    YearBeginning, YearEnding: TDateTime;
  end;

var
  frmBidReport: TfrmBidReport;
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
  udmBidReport, ufrmDateRange, ufrmAbout, uAssocExec, pctUserClass, uGasBinder,
  udmGasBinder, ufrmProgress, ufrmBidComments;

{$R *.dfm}

procedure TfrmBidReport.FormCreate(Sender: TObject);
begin
  Formrev := '2.0j';
  inherited;
  TdxVisualRefinements.Reset;
  WindowState := wsMaximized;

    // set app server var
  LOCAL_APP_FOLDER   := '.\modules\';
  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';
end;

procedure TfrmBidReport.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(tvBidReport);

  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  cxTabControl1Change(self);
end;

procedure TfrmBidReport.btnExportClick(Sender: TObject);
begin
  inherited;
    with SaveDialog1 do
    begin
      Filter := 'Excel Files (*.xls)|*.XLS';
      if Execute  then
        ExportGridToExcel(SaveDialog1.FileName, grdBidReport, False, True, True, 'xls');
  end;
end;

procedure TfrmBidReport.btnResetGridClick(Sender: TObject);
begin
  inherited;
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  LoadGridFromRegistry(TcxGridDBTableView(lvBidReport.GridView));
  PCTRefreshButton1.Click;
end;

procedure TfrmBidReport.grdBidReporYearToDateDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group records with the same week
  if (TcxGridDBTableView(lvBidReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvBidReport.GridView).Items[AItemIndex].Tag = cRangeByWeek) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
          (TcxGridDBTableView(lvBidReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndoftheWeek(V1), EndOfTheWeek(V2));
  end
  //group records with the same month
  else
  if (TcxGridDBTableView(lvBidReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvBidReport.GridView).Items[AItemIndex].Tag = cRangeByMonth) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvBidReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(lvBidReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvBidReport.GridView).Items[AItemIndex].Tag = cRangeByQuarter) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(lvBidReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare := VarCompare(EndDateOfQuarter(V1, True), EndDateOfQuarter(v2, True));
  end
  //group records with the same year
  else
  if (TcxGridDBTableView(lvBidReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvBidReport.GridView).Items[AItemIndex].Tag = cRangeByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(lvBidReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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

procedure TfrmBidReport.cxTabControl1Change(Sender: TObject);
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

    if (cxTabControl1.TabIndex > 1) and (tvBidReport.GroupedColumnCount = 1) then
      tvBidReportbidsubmitted.GroupIndex := 0;

    // Sold - YTD   set grouping based on tab
    if (cxTabControl1.TabIndex >= 0) AND (cxTabControl1.TabIndex <= 6) then
    begin
      // current week
      if cxTabControl1.TabIndex = 0 then
      begin
        for i := 0 to tvBidReport.ColumnCount - 1 do
        if tvBidReport.Columns[i].Properties is TcxDateEditProperties then
        begin
          tvBidReport.Columns[i].Tag := 0;
        end;
      end;
      // last week
      if cxTabControl1.TabIndex = 1 then
      begin
        for i := 0 to tvBidReport.ColumnCount - 1 do
        if tvBidReport.Columns[i].Properties is TcxDateEditProperties then
        begin
          tvBidReport.Columns[i].Tag := 0;
        end;
      end;
      // group by week
      if cxTabControl1.TabIndex = 2 then
      begin
        for i := 0 to tvBidReport.ColumnCount - 1 do
        if tvBidReport.Columns[i].Properties is TcxDateEditProperties then
        begin
          tvBidReport.Columns[i].Tag := cRangebyWeek;
        end;
        tvBidReportbidsubmitted.Tag := cRangebyWeek;
        btnDateRange.Enabled := True;
      end
      // group by month
      else
      if cxTabControl1.TabIndex = 3 then
      begin
        for i := 0 to tvBidReport.ColumnCount - 1 do
        if tvBidReport.Columns[i].Properties is TcxDateEditProperties then
        begin
          tvBidReport.Columns[i].Tag := cRangeByMonth;
        end;
        btnDateRange.Enabled := True;
      end
      // group by quarter
      else
      if cxTabControl1.TabIndex = 4 then
      begin
        for i := 0 to tvBidReport.ColumnCount - 1 do
        if tvBidReport.Columns[i].Properties is TcxDateEditProperties then
        begin
          tvBidReport.Columns[i].Tag := cRangeByQuarter;
        end;
        btnDateRange.Enabled := True;
      end
      // group by year
      else
      if cxTabControl1.TabIndex = 5 then
      begin
        for i := 0 to tvBidReport.ColumnCount - 1 do
        if tvBidReport.Columns[i].Properties is TcxDateEditProperties then
        begin
          tvBidReport.Columns[i].Tag := cRangeByYear;
        end;
        btnDateRange.Enabled := True;
      end
      // group by markets
      else
      if cxTabControl1.TabIndex = 6 then
      begin
        for i := 0 to tvBidReport.ColumnCount - 1 do
        if tvBidReport.Columns[i].Properties is TcxDateEditProperties then
        begin
          tvBidReport.Columns[i].Tag := cRangeByMarket;
        end;
        tvBidReportbidsubmitted.GroupIndex := -1;
        btnDateRange.Enabled := True;
      end;

      lvBidReport.GridView:= tvBidReport;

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

procedure TfrmBidReport.PCTRefreshButton1Click(Sender: TObject);
begin
  inherited;
  cxTabControl1Change(Self);
end;

function TfrmBidReport.GetDateQuarterValue(ADate: TDateTime): String;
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

function TfrmBidReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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

function TfrmBidReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear), StartMonthOfQuarter(Adate), 1);
end;

function TfrmBidReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
var
  AMonth, AYear: Integer;
begin
  AYear := dxGetDateElement(ADate, deYear);
  AMonth := StartMonthOfQuarter(ADate) + 2;
  Result := EncodeDate(AYear, AMonth, MonthDays[IsLeapYear(AYear), AMonth]);
  if not AIgnoreTime then
    Result := Result + EncodeTime(23,59,59,999);
end;

procedure TfrmBidReport.tvBidReportCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
  sJobID: String;
  frmBidComments: TfrmBidComments;
  TopRow, FocusedRow : integer;
  DataController: TcxGridDataController;
  View: TcxGridTableView;
begin
  inherited;

  View := grdBidReport.FocusedView as TcxGridTableView;
  DataController := View.DataController;
  TopRow := View.Controller.TopRowIndex;
  FocusedRow := DataController.FocusedRowIndex;

  iRecordID := tvBidReport.Controller.SelectedRecords[0].RecordIndex;
  sJobID    := VarToStr(tvBidReport.DataController.GetValue(iRecordID, tvBidReportJobID.Index));

  if (TcxGridDBColumn(AcellViewInfo.Item).DataBinding.FieldName = 'comments') then
  begin
    Screen.Cursor := crHourGlass;
    frmBidComments := TfrmBidComments.Create(Self);
    try
      frmBidComments.JobID := StrToIntDef(sJobID, -1);
      frmBidComments.ShowModal;
    finally
      frmBidComments.Free;
    end;
    qryReport.Close;
    qryReport.Open;

    PCTExpandAll1.Click;

    DataController.FocusedRowIndex := FocusedRow;
    View.Controller.TopRowIndex := TopRow;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmBidReport.tvBidReportCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmBidReport.tvBidReportCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvBidReport.GridView).ItemCount - 1 do
  begin   // Iterate
     // check column text against grouping text and grouping columns tag #
    // by week tag=1
    if (Pos(TcxGridDBTableView(lvBidReport.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
       (TcxGridDBTableView(lvBidReport.GridView).Items[I].Tag = cRangeByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end
    // by month tag=2
    else
    if (Pos(TcxGridDBTableView(lvBidReport.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvBidReport.GridView).Items[I].Tag = cRangeByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=4
    else
    if (Pos(TcxGridDBTableView(lvBidReport.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvBidReport.GridView).Items[I].Tag = cRangeByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end 
    // by year Tag=4
    else
    if (Pos(TcxGridDBTableView(lvBidReport.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvBidReport.GridView).Items[I].Tag = cRangeByYear) then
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

procedure TfrmBidReport.tvBidReportDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
// calc footer summaries
  procedure CalcFooterSummary;
  var V1, V2, V3, V4, V5, V6, V7, V8, V9, AResult, BResult, CResult, DResult: Variant;
    colBidAmount, colBidLF, colSalesAmount, colSalesLF, colFinalAmount, colFinalLF, colBidPerLF, colSalesPerLF, colFinalPerLF : TcxGridColumn;
    ASummary: TcxDataSummary;
  begin

    // year to date view
    if lvBidReport.GridView = tvBidReport then
    begin
      colBidAmount    := tvBidReportbidamount;
      colBidLF        := tvBidReportLFbid;
      colSalesAmount  := tvBidReportSales_Amount;
      colSalesLF      := tvBidReportLF_SIZE;
      colFinalAmount  := tvBidReportFinalized_Sales_Amount;
      colFinalLF      := tvBidReportLF_Size_Final;

      colBidPerLF     := tvBidReportBidPerLF;
      colSalesPerLF   := tvBidReportSalesPerLF;
      colFinalPerLF   := tvBidReportFinalPerLF;
    end;

    ASummary := lvBidReport.GridView.DataController.Summary;

    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colBidAmount)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colBidLF)];

    V3  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colSalesAmount)];
    V4  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colSalesLF)];

    V5  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colFinalAmount)];
    V6  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colFinalLF)];

    V7  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colBidPerLF)];
    V8  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colSalesPerLF)];
    V9  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colFinalPerLF)];

    //BID
    if ((V1 > 0) AND (V2 > 0)) then
    begin
      AResult := 0;
      if (V2 > 0) then AResult :=   Round((V1 / V2) * 100)/100;  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colBidPerLF)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colBidPerLF)] := strToFloat('0.0');

    //SALES
    if ((V3 > 0) AND (V4 > 0)) then
    begin
      BResult := 0;
      if (V4 > 0) then BResult :=   Round((V3 / V4) * 100)/100;  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colSalesPerLF)] := strToFloat(BResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colSalesPerLF)] := strToFloat('0.0');

    //FINAL
    if ((V5 > 0) AND (V6 > 0)) then
    begin
      CResult := 0;
      if (V6 > 0) then
        CResult :=   Round((V5 / V6) * 100)/100;  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colFinalPerLF)] := strToFloat(CResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colFinalPerLF)] := strToFloat('0.0');

  end;

  // calc group summaries
  procedure CalcGropSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if lvBidReport.GridView = tvBidReport then
        Result := tvBidReport.DataController.Groups
    end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V1, V2, V3, V4, V5, V6, AResult, BResult, CResult, DResult: Variant;
      ASummaryItems: TcxDataSummaryItems;
      colBidAmount, colBidLF, colSalesAmount, colSalesLF, colFinalAmount,
      colFinalLF, colBidPerLF, colSalesPerLF, colFinalPerLF : TcxGridColumn;
    begin
    // year to date view
      if lvBidReport.GridView = tvBidReport then
      begin
        colBidAmount    := tvBidReportbidamount;
        colBidLF        := tvBidReportLFbid;
        colSalesAmount  := tvBidReportSales_Amount;
        colSalesLF      := tvBidReportLF_SIZE;
        colFinalAmount  := tvBidReportFinalized_Sales_Amount;
        colFinalLF      := tvBidReportLF_Size_Final;

        colBidPerLF     := tvBidReportBidPerLF;
        colSalesPerLF   := tvBidReportSalesPerLF;
        colFinalPerLF   := tvBidReportFinalPerLF;
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];

      //Cabinet Markup
      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colBidAmount)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colBidLF)];
      AResult := 0;
      if ((V1 > 0) AND (V2 > 0)) then
      begin
        if (V2 > 0) then AResult := (Round((V1 / V2) * 100))/100;
        ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colBidPerLF)] := AResult;
      end;

      //Job Markup
      V3 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colSalesAmount)];
      V4 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colSalesLF)];
      BResult := 0;
      if ((V3 > 0) AND (V4 > 0)) then
      begin
        if (V4 > 0) then BResult := (Round((V3 / V4) * 100))/100;
        ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colSalesPerLF)] := BResult;
     end;

     //True Job Margin
     V5 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colFinalAmount)];
     V6 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colFinalLF)];
     CResult := 0;
      if ((V5 > 0) AND (V6 > 0)) then begin
      if (V6 > 0) then
        CResult := (Round((V5 / V6) * 100))/100;
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colFinalPerLF)] := CResult;
    end;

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

procedure TfrmBidReport.tvBidReportEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if (AItem = tvBidReportJobFolderLink) or (AItem = tvBidReportBusinessFolderLink) then
    AAllow := True
  else
    AAllow := False;
end;

procedure TfrmBidReport.btnDateRangeClick(Sender: TObject);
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
