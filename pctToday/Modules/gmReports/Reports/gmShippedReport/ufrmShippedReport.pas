unit ufrmShippedReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, dxPSCore, dxPScxCommon, ImgList, DB, ADODB,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxPC, ComCtrls, ToolWin,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxControls, cxGridCustomView, cxGrid, DateUtils, cxCustomData,
  cxVariants, cxCalendar, cxGraphics, cxContainer, cxEdit, cxLabel, cxStyles,
  dxSkinsCore, dxSkinscxPCPainter, cxFilter, cxData, cxDataStorage, cxDBData,
  cxCurrencyEdit, cxCalc, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, ugasBinder,
  upctSecureForm, cxTextEdit, cxGridExportLink, cxDateUtils, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, ExtCtrls, JvExControls, JvGradient,
  PCTCollapseAll, PCTExpandAll, PCTPageSetup, PCTPrintPreview, PCTPrint,
  PCTResetGrid, PCTRefreshButton, cxMemo, cxDBLookupComboBox, cxCheckBox,
  cxLookAndFeelPainters, cxGroupBox, cxRadioGroup, cxLookAndFeels, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxScrollbarAnnotations,
  dxBarBuiltInMenu, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxDBEditorLnks,
  dxPSTextLnk, Vcl.AppEvnts, dxPSImgLnk, System.ImageList, cxImageList,
  dxUIAClasses, System.UITypes, System.Types;

type
  TfrmShippedReport = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton4: TToolButton;
    ToolButton9: TToolButton;
    ToolButton2: TToolButton;
    btnDateRange: TToolButton;
    btnExport: TToolButton;
    ToolButton3: TToolButton;
    lblDateRange: TcxLabel;
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    SaveDialog1: TSaveDialog;
    cxStyleRepository1: TcxStyleRepository;
    styOddRow: TcxStyle;
    cxTabControl1: TcxTabControl;
    grdReport: TcxGrid;
    tvReport: TcxGridDBTableView;
    lvReport: TcxGridLevel;
    tvReportctJobID: TcxGridDBColumn;
    tvReportJobNum: TcxGridDBColumn;
    tvReportPart: TcxGridDBColumn;
    tvReportSales_Class: TcxGridDBColumn;
    tvReportbidtype: TcxGridDBColumn;
    tvReportContractor: TcxGridDBColumn;
    tvReportBuyer: TcxGridDBColumn;
    tvReportOwner: TcxGridDBColumn;
    tvReportJob_Name: TcxGridDBColumn;
    tvReportJob_Location: TcxGridDBColumn;
    tvReportSales_Initial: TcxGridDBColumn;
    tvReportteam: TcxGridDBColumn;
    tvReportFinalized_Sales: TcxGridDBColumn;
    tvReportFinalized_Sales_Amount: TcxGridDBColumn;
    tvReportsite_ready_date: TcxGridDBColumn;
    tvReportcommitted_delivery_date: TcxGridDBColumn;
    tvReportorders: TcxGridDBColumn;
    tvReportshipped: TcxGridDBColumn;
    tvReportplanned_install_date: TcxGridDBColumn;
    tvReportplanned_shipped_date: TcxGridDBColumn;
    tvReportclosed_by_payment: TcxGridDBColumn;
    tvReportFinal_Invoice: TcxGridDBColumn;
    tvReportLF_SIZE_Final: TcxGridDBColumn;
    tvReportNumber_Of_Units: TcxGridDBColumn;
    tvReportinstalled: TcxGridDBColumn;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    PCTExpandAll1: TPCTExpandAll;
    PCTCollapseAll1: TPCTCollapseAll;
    tvReportMiles_From_Shop: TcxGridDBColumn;
    tvReportMfg_Start: TcxGridDBColumn;
    tvReportClosed_By_Mfg: TcxGridDBColumn;
    tvReportShipped_Complete: TcxGridDBColumn;
    tvReportMissing_Items: TcxGridDBColumn;
    tvReportMissing_Comments: TcxGridDBColumn;
    tvReportMissing_LoggedInBy: TcxGridDBColumn;
    tvReportMissing_LoggedInDate: TcxGridDBColumn;
    tvReportDays_StartClosed: TcxGridDBColumn;
    tvReportDays_ClosedShipped: TcxGridDBColumn;
    tvReportWeekdays: TcxGridDBColumn;
    tvReportPercent_Complete_Of_Job: TcxGridDBColumn;
    tvReportpd_DaysStartCommit: TcxGridDBColumn;
    cxStyle1: TcxStyle;
    tvReportDaysBetween_ShippedDelivery: TcxGridDBColumn;
    tvReportDelivery_Complete: TcxGridDBColumn;
    tvReportPercent_Complete_Delivery: TcxGridDBColumn;
    tvReportDelivery_Missing_LoggedInBy: TcxGridDBColumn;
    tvReportDelivery_Missing_LoggedInDate: TcxGridDBColumn;
    tvReportClosed_By_Delivery: TcxGridDBColumn;
    tvReportCommitted_CabInstall: TcxGridDBColumn;
    tvReportInstallScorecardDate: TcxGridDBColumn;
    tvReportCabInstall_Complete: TcxGridDBColumn;
    tvReportPercent_Complete_CabInstall: TcxGridDBColumn;
    tvReportCabInstall_Missing_LoggedInBy: TcxGridDBColumn;
    tvReportCabInstall_Missing_LoggedInDate: TcxGridDBColumn;
    tvReportDaysBetween_CommCabInstall: TcxGridDBColumn;
    tvReportCabInstall_Missing_Items: TcxGridDBColumn;
    tvReportCabInstall_Missing_Comments: TcxGridDBColumn;
    ToolButton6: TToolButton;
    tvReportPunch_Inst_CommitDate: TcxGridDBColumn;
    tvReportPunch_Inst_Complete: TcxGridDBColumn;
    tvReportPercent_Complete_InstPL: TcxGridDBColumn;
    tvReportPunch_Inst_CompleteDate: TcxGridDBColumn;
    tvReportPunch_Inst_MissingItems: TcxGridDBColumn;
    tvReportPunch_Inst_MissingComments: TcxGridDBColumn;
    tvReportPunch_Inst_LoggedInBy: TcxGridDBColumn;
    tvReportPunch_Inst_LoggedInDate: TcxGridDBColumn;
    tvReportCabInstall_Missing_Reasons: TcxGridDBColumn;
    tvReportPunch_Inst_MissingReasons: TcxGridDBColumn;
    tvReportPunchMfg_SalesPer: TcxGridDBColumn;
    tvReportPunchMfg_SalesCom: TcxGridDBColumn;
    tvReportPunchMfg_MfgPer: TcxGridDBColumn;
    tvReportPunchMfg_MfgCom: TcxGridDBColumn;
    tvReportPunchMfg_OSPer: TcxGridDBColumn;
    tvReportPunchMfg_OSCom: TcxGridDBColumn;
    tvReportPunchMfg_SalesCheck: TcxGridDBColumn;
    tvReportPunchMfg_OSCheck: TcxGridDBColumn;
    tvReportPunchMfg_MfgCheck: TcxGridDBColumn;
    tvReportMissing_SubDept: TcxGridDBColumn;
    tvReportMissing_SubDept_Mfg: TcxGridDBColumn;
    tvReportMissing_SubDept_OS: TcxGridDBColumn;
    tvReportMissing_MainDept: TcxGridDBColumn;
    tvReportConstruction_Type: TcxGridDBColumn;
    btnUpdate: TToolButton;
    tvReportPunch_Main_Dept: TcxGridDBColumn;
    ToolButton5: TToolButton;
    btnDoors: TToolButton;
    ToolButton8: TToolButton;
    tvReportInstallCrew: TcxGridDBColumn;
    tvReportPunch_Mfg_Complete: TcxGridDBColumn;
    tvReportPunch_Mfg_LoggedInBy: TcxGridDBColumn;
    tvReportPunch_Mfg_LoggedInDate: TcxGridDBColumn;
    tvReportPunch_Del_Complete: TcxGridDBColumn;
    tvReportPunch_Del_LoggedInBy: TcxGridDBColumn;
    tvReportPunch_Del_LoggedInDate: TcxGridDBColumn;
    tvReportPunch_Inst_Complete2: TcxGridDBColumn;
    tvReporttr_Shift: TcxGridDBColumn;
    tvReporttr_Truck: TcxGridDBColumn;
    tvReporttr_Stop: TcxGridDBColumn;
    tvReporttr_DepartureTime: TcxGridDBColumn;
    tvReporttr_OnsiteTime: TcxGridDBColumn;
    tvReporttr_CKatDel: TcxGridDBColumn;
    tvReporttr_Driver: TcxGridDBColumn;
    tvReporttr_Helper1: TcxGridDBColumn;
    tvReporttr_Helper2: TcxGridDBColumn;
    tvReporttr_Helper3: TcxGridDBColumn;
    tvReporttr_Route: TcxGridDBColumn;
    tvReportServices: TcxGridDBColumn;
    tvReportContractAmount: TcxGridDBColumn;
    tvReportDiscountAmount: TcxGridDBColumn;
    dsReport: TDataSource;
    qryReport: TADOQuery;
    cxLookAndFeelController1: TcxLookAndFeelController;
    tvReportFinalizedSalesComments: TcxGridDBColumn;
    cxGridPopupMenu2: TcxGridPopupMenu;
    pmPeriod: TPopupMenu;
    GroupThisColumnByDay1: TMenuItem;
    GroupThisColumnByWeek1: TMenuItem;
    GroupThisColumnByMonth1: TMenuItem;
    GroupByQuarter1: TMenuItem;
    GroupThisColumnByYear1: TMenuItem;
    N3: TMenuItem;
    Clear1: TMenuItem;
    imgLstSortGlyphs: TcxImageList;
    tvReportsvc_CompletedBy: TcxGridDBColumn;
    tvReportProjectName: TcxGridDBColumn;
    tvReportZip: TcxGridDBColumn;
    tvReportCounty: TcxGridDBColumn;
    tvReportCustomProduction: TcxGridDBColumn;
    tvReportStreetNum: TcxGridDBColumn;
    tvReportStreetName: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure btnDateRangeClick(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure grdFinalizedSalesReportYearToDateDataControllerCompare(
    ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
    AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvReportCustomDrawGroupCell(
    Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
    AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure grdFinalizedSalesReportYearToDatePercentOfTotal_FinalizedAmountGetDisplayText(
    Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord; var AText: String);
    procedure tvReportCustomDrawColumnHeader(
    Sender: TcxGridTableView; ACanvas: TcxCanvas;
    AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure tvReportTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems3GetText(
      Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
      var AText: string);
    function VarNullToString(varValue: Variant):String;
    procedure tvReportTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems3GetText(
      Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
      var AText: string);
    procedure gvWOscorecardTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems1GetText(
      Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
      var AText: string);
    procedure tvReportDblClick(Sender: TObject);
    procedure btnUpdateClick(Sender: TObject);
    procedure btnDoorsClick(Sender: TObject);
    procedure tvReportPunchMfg_SalesPerGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvReportPunchMfg_SalesComStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvReportPunchMfg_MfgComStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvReportPunchMfg_OSComStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvReportCabInstall_Missing_LoggedInDateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure GroupThisColumnByDay1Click(Sender: TObject);
    procedure GroupThisColumnByWeek1Click(Sender: TObject);
    procedure GroupThisColumnByMonth1Click(Sender: TObject);
    procedure GroupByQuarter1Click(Sender: TObject);
    procedure GroupThisColumnByYear1Click(Sender: TObject);
    procedure Clear1Click(Sender: TObject);
    procedure tvReportMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
  private
    { Private declarations }
    HitColumn: Integer;
    procedure CalculateDaysBetween;
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
  public
    { Public declarations }
    YearBeginning, YearEnding: TDateTime;
    sCaller : String;
  end;

var
  frmShippedReport: TfrmShippedReport;
const
  // grouping constants
  cGroupByWeek    = 2;
  cGroupByMonth   = 3;
  cGroupByQuarter = 4;
  cGroupByYear    = 5;

implementation

uses
  StrUtils, ufrmDateRange, uSaveGrid, uGridOperations, udmShippedReport,
  ufrmAbout, ufrmDataEntry, ufrmDoorOrders;

{$R *.dfm}

procedure TfrmShippedReport.FormCreate(Sender: TObject);
var
  I : integer;
begin
  FormRev := '2.1k';
  inherited;
  TdxVisualRefinements.Reset;
  WindowState := wsMaximized;

  for I := 1 to System.ParamCount do
  begin
    if UpperCase(ParamStr(i)) = 'SCORECARD'        then sCaller := ParamStr(I);
    if UpperCase(ParamStr(i)) = 'DELIVERY'         then sCaller := ParamStr(I);
    if UpperCase(ParamStr(i)) = 'INSTALLSCORECARD' then sCaller := ParamStr(I);
  end;
end;

procedure TfrmShippedReport.FormShow(Sender: TObject);
begin
  inherited;

  if sCaller = '' then sCaller := 'DELIVERY';

  if sCaller = 'DELIVERY'         then Caption := 'Shipped Report';
  if sCaller = 'SCORECARD'        then Caption := 'Delivery Completion Scorecard';
  if sCaller = 'INSTALLSCORECARD' then Caption := 'Install Completion Scorecard';
  if sCaller = 'INSTALLPUNCH'     then Caption := 'Install Punch List Scorecard';

  CalculateDaysBetween;
  SaveGridToRegistry(tvReport);
  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(Now)));
  cxTabControl1Change(self);
end;

procedure TfrmShippedReport.CalculateDaysBetween;
var
  sSql1 : String;
begin
  //Calculate days between Delivery Start and Delivery Complete  NEGATIVE
  sSql1 := ' UPDATE PCJobData SET DaysBetween_ShippedDelivery = -(SELECT (COUNT(ID) - 1) AS DaysBetween_ShippedDelivery From Calendar WHERE (OfficeWorkdays = ''Workday'')';
  sSql1 := sSql1 + ' AND (CalendarDays BETWEEN PCJobData.Shipped AND PCJobData.Closed_By_Delivery ))';
  sSql1 := sSql1 + ' WHERE Mfg_Start >= ''1/1/2011'' AND Closed_By_Delivery > Shipped ' ;
  dmShippedReport.ADOCommand1.CommandText:= sSql1;
  dmShippedReport.ADOCommand1.Execute;
  //Calculate days between Delivery Start and Delivery Complete
  sSql1 := ' UPDATE PCJobData SET DaysBetween_ShippedDelivery = (SELECT (COUNT(ID) - 1) AS DaysBetween_ShippedDelivery From Calendar WHERE (OfficeWorkdays = ''Workday'')';
  sSql1 := sSql1 + ' AND (CalendarDays BETWEEN PCJobData.Closed_By_Delivery AND PCJobData.Shipped ))';
  sSql1 := sSql1 + ' WHERE Mfg_Start >= ''1/1/2011'' AND Closed_By_Delivery < Shipped ' ;
  dmShippedReport.ADOCommand1.CommandText:= sSql1;
  dmShippedReport.ADOCommand1.Execute;
  //CALCULATE SAME DAY DELIVERY
  sSql1 := ' UPDATE PCJobData SET DaysBetween_ShippedDelivery = 0';
  sSql1 := sSql1 + ' WHERE Mfg_Start >= ''1/1/2011'' AND Closed_By_Delivery = Shipped ' ;
  dmShippedReport.ADOCommand1.CommandText:= sSql1;
  dmShippedReport.ADOCommand1.Execute;

  //Calculate days between Committed Install and Install Complete - LATE
  sSql1 := ' UPDATE PCJobData SET DaysBetween_CommCabInstall = (SELECT (COUNT(ID) - 1) AS DaysBetween_CommCabInstall From Calendar WHERE ((OfficeWorkdays = ''Workday'') OR (OfficeWorkdays = ''Closure''))';
  sSql1 := sSql1 + ' AND (CalendarDays BETWEEN PCJobData.Committed_CabInstall AND PCJobData.InstallScorecardDate ))';
  sSql1 := sSql1 + ' WHERE Mfg_Start >= ''1/1/2011'' AND InstallScorecardDate > Committed_CabInstall ' ;
  dmShippedReport.ADOCommand1.CommandText:= sSql1;
  dmShippedReport.ADOCommand1.Execute;

  //Calculate days between Committed Install and Install Complete - EARLY
  sSql1 := ' UPDATE PCJobData SET DaysBetween_CommCabInstall = -(SELECT (COUNT(ID) - 1) AS DaysBetween_CommCabInstall From Calendar WHERE ((OfficeWorkdays = ''Workday'') OR (OfficeWorkdays = ''Closure''))';
  sSql1 := sSql1 + ' AND (CalendarDays BETWEEN PCJobData.InstallScorecardDate AND PCJobData.Committed_CabInstall ))';
  sSql1 := sSql1 + ' WHERE Mfg_Start >= ''1/1/2011'' AND InstallScorecardDate < Committed_CabInstall ' ;
  dmShippedReport.ADOCommand1.CommandText:= sSql1;
  dmShippedReport.ADOCommand1.Execute;

  //Calculate days between Committed Install and Install Complete - SAME DAY
  sSql1 := ' UPDATE PCJobData SET DaysBetween_CommCabInstall = 0';
  sSql1 := sSql1 + ' WHERE Mfg_Start >= ''1/1/2011'' AND InstallScorecardDate = Committed_CabInstall ' ;
  dmShippedReport.ADOCommand1.CommandText:= sSql1;
  dmShippedReport.ADOCommand1.Execute;

  //Calculate days between Committed Install and Install Complete - NULL
  sSql1 := ' UPDATE PCJobData SET DaysBetween_CommCabInstall = NULL';
  sSql1 := sSql1 + ' WHERE Mfg_Start >= ''1/1/2011'' AND DaysBetween_CommCabInstall IS NOT NULL AND InstallScorecardDate IS NULL ' ;
  dmShippedReport.ADOCommand1.CommandText:= sSql1;
  dmShippedReport.ADOCommand1.Execute;
end;


procedure TfrmShippedReport.Clear1Click(Sender: TObject);
var
  CurrentView: TcxGridDBTableView;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdReport.ActiveLevel.GridView);
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
end;

procedure TfrmShippedReport.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if sCaller <> 'DELIVERY' then FreeAndNil(frmShippedReport);
end;


procedure TfrmShippedReport.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
  i: Integer;
  j: Integer;
  sSQL, sField : String;
  var fci : TcxFilterCriteriaItemList;
begin
  inherited;
  try
    btnDateRange.Enabled:= False;
    screen.Cursor:= crSQLWait;
    lvReport.GridView := tvReport;

  //PRINT TITLE
    if sCaller = 'DELIVERY'         then dxComponentPrinter1Link1.ReportTitle.Text := 'Shipped Report';
    if sCaller = 'SCORECARD'        then dxComponentPrinter1Link1.ReportTitle.Text := 'Delivery Completion Scorecard';
    if sCaller = 'INSTALLSCORECARD' then dxComponentPrinter1Link1.ReportTitle.Text := 'Install Completion Scorecard';
    if sCaller = 'INSTALLPUNCH'     then dxComponentPrinter1Link1.ReportTitle.Text := 'Install Punch List Scorecard';

    //VISIBLE FIELDS------------------------------------------------------------------------

    {$region 'ScoreCard'}
    if (sCaller = 'SCORECARD') then
    begin
      //HIDE
      tvReportSales_Class.Visible := False;
      tvReportContractor.Visible := False;
      tvReportBuyer.Visible := False;
      tvReportOwner.Visible := False;
      tvReportSales_Initial.Visible := False;
      tvReportFinalized_Sales.Visible := False;
      tvReportFinalized_Sales_Amount.Visible := False;
      tvReportContractAmount.Visible := False;
      tvReportDiscountAmount.Visible := False;
      tvReportsite_ready_date.Visible := False;
      tvReportcommitted_delivery_date.Visible := False;
      tvReportplanned_install_date.Visible := False;
      tvReportorders.Visible := False;
      tvReportclosed_by_payment.Visible := False;
      tvReportFinal_Invoice.Visible := False;
      tvReportJob_Location.Visible := False;
      tvReportPunch_Inst_CommitDate.Visible := False;
      tvReportPunch_Inst_Complete.Visible := False;
      tvReportPercent_Complete_InstPL.Visible := False;
      tvReportPunch_Inst_CompleteDate.Visible := False;
      tvReportPunch_Inst_MissingItems.Visible := False;
      tvReportPunch_Inst_MissingComments.Visible := False;
      tvReportPunch_Inst_LoggedInBy.Visible := False;
      tvReportPunch_Inst_LoggedInDate.Visible := False;
      tvReportPunchMfg_SalesCom.Visible := True;
      tvReportPunchMfg_MfgCom.Visible := True;
      tvReportPunchMfg_OSCom.Visible := True;
      tvReportMiles_From_Shop.Visible := True;
      tvReportShipped_Complete.Visible := True;
      tvReportMissing_Items.Visible := True;
      tvReportMissing_Comments.Visible := True;
      tvReportDaysBetween_ShippedDelivery.Visible := True;
      tvReportDelivery_Complete.Visible := True;
      tvReportDelivery_Complete.Visible := True;
      tvReportClosed_By_Delivery.Visible := True;
      tvReportCabInstall_Missing_Reasons.Visible := False;
      tvReportPunch_Inst_MissingReasons.Visible := False;
      tvReportSales_Initial.Visible := False;
      tvReportPunch_Inst_LoggedInBy.Visible := False;
      tvReportPunch_Inst_LoggedInDate.Visible := False;
      tvReportMissing_SubDept.Visible := False;
      tvReportMissing_SubDept_Mfg.Visible := False;
      tvReportMissing_SubDept_OS.Visible := False;
      tvReportPunchMfg_SalesPer.Visible := False;
      tvReportPunchMfg_MfgPer.Visible := False;
      tvReportPunchMfg_OSPer.Visible := False;
      tvReportPunch_Main_Dept.Visible := False;
      tvReportPunch_Mfg_Complete.Visible := False;
      tvReportPunch_Mfg_LoggedInBy.Visible := False;
      tvReportPunch_Mfg_LoggedInDate.Visible := False;
      tvReportPunch_Del_Complete.Visible := False;
      tvReportPunch_Del_LoggedInBy.Visible := False;
      tvReportPunch_Del_LoggedInDate.Visible := False;
      tvReportPunch_Inst_Complete2.Visible := False;

      if (cxTabControl1.TabIndex >= 0) or (cxTabControl1.TabIndex <= 5) then
      begin  //Finalized by Year
        btnDateRange.Enabled:= True;
        tvReportBidType.GroupIndex := -1;
        tvReportshipped.GroupIndex := 0;
        tvReportCommitted_CabInstall.GroupIndex := -1;
        tvReportPunch_Inst_CommitDate.GroupIndex:= -1;
        // current week
        if cxTabControl1.TabIndex = 0 then tvReportshipped.Tag := 0;
        // last week
        if cxTabControl1.TabIndex = 1 then tvReportshipped.Tag := 0;
        // group by week
        if cxTabControl1.TabIndex = 2 then tvReportshipped.Tag := cGroupByWeek
        // group by month
        else
        if cxTabControl1.TabIndex = 3 then tvReportshipped.Tag := cGroupByMonth
        // group by quarter
        else
        if cxTabControl1.TabIndex = 4 then tvReportshipped.Tag := cGroupByQuarter
        // group by year
        else
        if cxTabControl1.TabIndex = 5 then tvReportshipped.Tag := cGroupByYear;
      end;

    end;
    {$endregion}

    {$region 'Install Scorecard'}
    if (sCaller = 'INSTALLSCORECARD') then
    begin
      //HIDE
      tvReportSales_Class.Visible := False;
      tvReportContractor.Visible := False;
      tvReportBuyer.Visible := False;
      tvReportOwner.Visible := False;
      tvReportSales_Initial.Visible := False;
      tvReportFinalized_Sales.Visible := False;
      tvReportFinalized_Sales_Amount.Visible := False;
      tvReportContractAmount.Visible := False;
      tvReportDiscountAmount.Visible := False;
      tvReportsite_ready_date.Visible := False;
      tvReportcommitted_delivery_date.Visible := False;
      tvReportplanned_install_date.Visible := False;
      tvReportorders.Visible := False;
      tvReportshipped.Visible := False;
      tvReportclosed_by_payment.Visible := False;
      tvReportFinal_Invoice.Visible := False;
      tvReportJob_Location.Visible := False;
      tvReportPunch_Inst_CommitDate.Visible := False;
      tvReportPunch_Inst_Complete.Visible := True;
      tvReportPercent_Complete_InstPL.Visible := False;
      tvReportPunch_Inst_CompleteDate.Visible := False;
      tvReportPunch_Inst_MissingItems.Visible := False;
      tvReportPunch_Inst_MissingComments.Visible := False;
      tvReportPunch_Inst_LoggedInBy.Visible := False;
      tvReportPunch_Inst_LoggedInDate.Visible := False;
      tvReportCabInstall_Missing_Reasons.Visible := True;
      tvReportPunch_Inst_MissingReasons.Visible := False;
      tvReportPunchMfg_SalesCom.Visible := True;
      tvReportPunchMfg_MfgCom.Visible := True;
      tvReportPunchMfg_OSCom.Visible := True;
      tvReportMiles_From_Shop.Visible := True;
      tvReportShipped_Complete.Visible := False;
      tvReportDelivery_Complete.Visible := False;
      tvReportCabInstall_Missing_Items.Visible := True;
      tvReportCabInstall_Missing_Comments.Visible := True;
      tvReportCommitted_CabInstall.Visible := True;
      tvReportInstallScorecardDate.Visible := True;
      tvReportCabInstall_Complete.Visible := True;
      tvReportDaysBetween_CommCabInstall.Visible := True;
      tvReportPunchMfg_SalesCheck.Visible := False;
      tvReportPunchMfg_MfgCheck.Visible := False;
      tvReportPunchMfg_OSCheck.Visible := False;
      tvReportMissing_SubDept.Visible := True;
      tvReportMissing_SubDept_Mfg.Visible := True;
      tvReportMissing_SubDept_OS.Visible := True;
      tvReportSales_Initial.Visible := True;
      tvReportPunch_Inst_LoggedInBy.Visible := False;
      tvReportPunch_Inst_LoggedInDate.Visible := False;
      tvReportMissing_SubDept.Visible := False;
      tvReportMissing_SubDept_Mfg.Visible := False;
      tvReportMissing_SubDept_OS.Visible := False;
      tvReportPunchMfg_SalesPer.Visible := False;
      tvReportPunchMfg_MfgPer.Visible := False;
      tvReportPunchMfg_OSPer.Visible := False;
      tvReportPunch_Main_Dept.Visible := False;
      tvReportPunch_Mfg_Complete.Visible := False;
      tvReportPunch_Mfg_LoggedInBy.Visible := False;
      tvReportPunch_Mfg_LoggedInDate.Visible := False;
      tvReportPunch_Del_Complete.Visible := False;
      tvReportPunch_Del_LoggedInBy.Visible := False;
      tvReportPunch_Del_LoggedInDate.Visible := False;
      tvReportPunch_Inst_Complete2.Visible := False;

      if (cxTabControl1.TabIndex >= 0) or (cxTabControl1.TabIndex <= 5) then
      begin  //Finalized by Year
        btnDateRange.Enabled:= True;
        tvReportBidType.GroupIndex := -1;
        tvReportshipped.GroupIndex := -1;
        tvReportCommitted_CabInstall.GroupIndex := 0;
        tvReportPunch_Inst_CommitDate.GroupIndex:= -1;
        // current week
        if cxTabControl1.TabIndex = 0 then tvReportCommitted_CabInstall.Tag := 0
        else
        // last week
        if cxTabControl1.TabIndex = 1 then tvReportCommitted_CabInstall.Tag := 0
        else
        // group by week
        if cxTabControl1.TabIndex = 2 then tvReportCommitted_CabInstall.Tag := cGroupByWeek
        else
        // group by month
        if cxTabControl1.TabIndex = 3 then tvReportCommitted_CabInstall.Tag := cGroupByMonth
        else
        // group by quarter
        if cxTabControl1.TabIndex = 4 then tvReportCommitted_CabInstall.Tag := cGroupByQuarter
        else
        // group by year
        if cxTabControl1.TabIndex = 5 then tvReportCommitted_CabInstall.Tag := cGroupByYear;
      end;

    end;
    {$endregion}

    {$region 'Install Punch'}
    if (sCaller = 'INSTALLPUNCH') then begin
      //HIDE
      tvReportSales_Class.Visible := False;
      tvReportContractor.Visible := False;
      tvReportBuyer.Visible := False;
      tvReportOwner.Visible := False;
      tvReportFinalized_Sales.Visible := False;
      tvReportFinalized_Sales_Amount.Visible := False;
      tvReportContractAmount.Visible := False;
      tvReportDiscountAmount.Visible := False;
      tvReportsite_ready_date.Visible := False;
      tvReportcommitted_delivery_date.Visible := False;
      tvReportplanned_install_date.Visible := False;
      tvReportorders.Visible := False;
      tvReportshipped.Visible := False;
      tvReportclosed_by_payment.Visible := False;
      tvReportFinal_Invoice.Visible := False;
      tvReportJob_Location.Visible := False;
      tvReportShipped_Complete.Visible := False;
      tvReportDelivery_Complete.Visible := False;
      tvReportPunch_Inst_CommitDate.Visible := False;
      tvReportPercent_Complete_InstPL.Visible := False;
      tvReportPunchMfg_SalesCom.Visible := False;
      tvReportPunchMfg_MfgCom.Visible := False;
      tvReportPunchMfg_OSCom.Visible := False;
      //SHOW
      tvReportMiles_From_Shop.Visible := True;
      tvReportCabInstall_Missing_Items.Visible := True;
      tvReportCabInstall_Missing_Comments.Visible := True;
      tvReportCabInstall_Complete.Visible := True;

      tvReportPunch_Inst_Complete.Visible := True;
      tvReportPercent_Complete_InstPL.Visible := True;
      tvReportPunch_Inst_CompleteDate.Visible := False;
      tvReportPunch_Inst_MissingItems.Visible := False;
      tvReportPunch_Inst_MissingComments.Visible := False;
      tvReportCabInstall_Missing_Reasons.Visible := False;
      tvReportPunch_Inst_MissingReasons.Visible := False;
      tvReportSales_Initial.Visible := True;

      tvReportPunch_Inst_LoggedInBy.Visible := True;
      tvReportPunch_Inst_LoggedInDate.Visible := True;
      tvReportMissing_SubDept.Visible := True;
      tvReportMissing_SubDept_Mfg.Visible := True;
      tvReportMissing_SubDept_OS.Visible := True;
      tvReportPunchMfg_SalesPer.Visible := False;
      tvReportPunchMfg_MfgPer.Visible := False;
      tvReportPunchMfg_OSPer.Visible := False;
      tvReportPunch_Main_Dept.Visible := True;

      tvReportPunch_Mfg_Complete.Visible := False;
      tvReportPunch_Mfg_LoggedInBy.Visible := False;
      tvReportPunch_Mfg_LoggedInDate.Visible := False;
      tvReportPunch_Del_Complete.Visible := False;
      tvReportPunch_Del_LoggedInBy.Visible := False;
      tvReportPunch_Del_LoggedInDate.Visible := False;
      tvReportPunch_Inst_Complete2.Visible := False;

      tvReportPunchMfg_SalesCom.Visible := True;
      tvReportPunchMfg_MfgCom.Visible := True;
      tvReportPunchMfg_OSCom.Visible := True;

      if (cxTabControl1.TabIndex >= 0) or (cxTabControl1.TabIndex <= 5) then
      begin  //Finalized by Year
        btnDateRange.Enabled:= True;
        tvReportBidType.GroupIndex := -1;
        tvReportshipped.GroupIndex := -1;
        tvReportCommitted_CabInstall.GroupIndex := -1;
        tvReportPunch_Inst_CommitDate.GroupIndex:= 0;
        // current week
        if cxTabControl1.TabIndex = 0 then tvReportPunch_Inst_CommitDate.Tag := 0
        else
        // last week
        if cxTabControl1.TabIndex = 1 then tvReportPunch_Inst_CommitDate.Tag := 0
        else
        // group by week
        if cxTabControl1.TabIndex = 2 then tvReportPunch_Inst_CommitDate.Tag := cGroupByWeek
        // group by month
        else
        if cxTabControl1.TabIndex = 3 then tvReportPunch_Inst_CommitDate.Tag := cGroupByMonth
        // group by quarter
        else
        if cxTabControl1.TabIndex = 4 then tvReportPunch_Inst_CommitDate.Tag := cGroupByQuarter
        // group by year
        else
        if cxTabControl1.TabIndex = 5 then tvReportPunch_Inst_CommitDate.Tag := cGroupByYear
      end;

    end;
    {$endregion}

    //QUERY------------------------------------------------------------------------
    {$region 'Delivery or Scorecard'}
    if ((sCaller = 'DELIVERY') OR (sCaller = 'SCORECARD'))  then
    begin
      // Date Range / Market views
      if (cxTabControl1.TabIndex >= 0) or (cxTabControl1.TabIndex <= 5) then
      begin  //Finalized by Year
        tvReportBidType.GroupIndex := -1;
        tvReportshipped.GroupIndex := 0;
        tvReportCommitted_CabInstall.GroupIndex := -1;
        tvReportPunch_Inst_CommitDate.GroupIndex:= -1;
        // current week
        if cxTabControl1.TabIndex = 0 then tvReportshipped.Tag := 0
        // last week
        else
        if cxTabControl1.TabIndex = 1 then tvReportshipped.Tag := 0
        // group by week
        else
        if cxTabControl1.TabIndex = 2 then tvReportshipped.Tag := cGroupByWeek
        // group by month
        else
        if cxTabControl1.TabIndex = 3 then tvReportshipped.Tag := cGroupByMonth
        // group by quarter
        else
        if cxTabControl1.TabIndex = 4 then tvReportshipped.Tag := cGroupByQuarter
        // group by year
        else
        if cxTabControl1.TabIndex = 5 then tvReportshipped.Tag := cGroupByYear
      end;

      with qryReport do
      begin
        Close;
        SQL.Clear;
        sSQL :=
//          'SELECT * FROM DataEntryView  ';
          'DECLARE @STARTDATE DATETIME = :StartDate '+
          'DECLARE @ENDDATE DATETIME = :EndDate '+
          'SELECT * '+
          'FROM DataEntryView '+
          'WHERE Shipped BETWEEN @STARTDATE AND @ENDDATE ';

        // current week
        if (cxtabControl1.TabIndex = 0) then
        begin
          WeekBeginning := DateOf(Now);
          WeekEnding    := (DateOf(Now));
          j := 0;
          i := 0;
          while DayOfTheWeek(WeekEnding + i) <> 7 do inc(i);
          WeekEnding := WeekEnding + i;
          while DayOfTheWeek(WeekBeginning - j) <> 7 do Inc(j);
          WeekBeginning := WeekBeginning - j;
          sSQL := StringReplace(sSQl,':StartDate',QuotedStr(FormatDateTime('mm/dd/yyyy', WeekBeginning)),[]);
          sSQL := StringReplace(sSQl,':EndDate',QuotedStr(FormatDateTime('mm/dd/yyyy', WeekEnding)),[]);
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
          btnDateRange.Enabled:= False;
          PCTExpandAll1.Click;
        end
        //  last week
        else
        if  (cxtabControl1.TabIndex = 1) then
        begin
          WeekBeginning := DateOf(Now - 7);
          WeekEnding    := DateOf(Now - 7);
          j := 0;
          i := 0;
          while DayOfTheWeek(WeekEnding + i) <> 7 do inc(i);
          WeekEnding := WeekEnding + i;
          while DayOfTheWeek(WeekBeginning - j) <> 7 do Inc(j);
          WeekBeginning := WeekBeginning - j;
          sSQL := StringReplace(sSQl,':StartDate',QuotedStr(FormatDateTime('mm/dd/yyyy', WeekBeginning)),[]);
          sSQL := StringReplace(sSQl,':EndDate',QuotedStr(FormatDateTime('mm/dd/yyyy', WeekEnding)),[]);
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
          btnDateRange.Enabled:= False;
          PCTExpandAll1.Click;
        end
        //other views
        else
        begin
          sSQL := StringReplace(sSQl,':StartDate',QuotedStr(FormatDateTime('mm/dd/yyyy', YearBeginning)),[]);
          sSQL := StringReplace(sSQl,':EndDate',QuotedStr(FormatDateTime('mm/dd/yyyy', YearEnding)),[]);
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
          btnDateRange.Enabled:= True;
          PCTCollapseAll1.Click;
        end;    // with
        sSql := sSql + 'ORDER BY shipped';
        Sql.Add(sSql);
        Open;
      end;
    end
    {$endregion}
    else
    {$region 'Install Scorecard'}
    if sCaller = 'INSTALLSCORECARD' then
    begin
      with qryReport do
      begin
        Close;
        SQL.Clear;
        sSQL := 'SELECT * FROM InstView  ';
        // current week
        if (cxtabControl1.TabIndex = 0) then
        begin
          WeekBeginning := DateOf(Now);
          WeekEnding    := (DateOf(Now));
          j := 0;
          i := 0;
          while DayOfTheWeek(WeekEnding + i) <> 7 do inc(i);
          WeekEnding := WeekEnding + i;
          while DayOfTheWeek(WeekBeginning - j) <> 7 do Inc(j);
          WeekBeginning := WeekBeginning - j;
          sSql := sSql + 'WHERE (Committed_CabInstall > ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + '   AND (Committed_CabInstall <= ''' + DateToStr(WeekEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
          PCTExpandAll1.Click;
        end
        //  last week
        else
        if (cxtabControl1.TabIndex = 1) then
        begin
          WeekBeginning := DateOf(Now - 7);
          WeekEnding    := DateOf(Now - 7);
          j := 0;
          i := 0;
          while DayOfTheWeek(WeekEnding + i) <> 7 do inc(i);
          WeekEnding := WeekEnding + i;
          while DayOfTheWeek(WeekBeginning - j) <> 7 do Inc(j);
          WeekBeginning := WeekBeginning - j;
          sSql := sSql + 'WHERE (Committed_CabInstall > ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + '   AND (Committed_CabInstall <= ''' + DateToStr(WeekEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
          PCTExpandAll1.Click;
        end
        //other views
        else begin
          WeekEnding    := DateOf(Now);
          i := 0;
          while DayOfTheWeek(WeekEnding + i) <> 7 do inc(i);
          WeekEnding := WeekEnding + i;
          sSql := sSql + 'WHERE (Committed_CabInstall >= ''' + DateToStr(YearBeginning) + ''') ';
          sSql := sSql + '   AND (Committed_CabInstall <= ''' + DateToStr(YearEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
          PCTCollapseAll1.Click;
        end;    // with
        sSql := sSql + 'ORDER BY Committed_CabInstall';
        Sql.Add(sSql);
        Open;
      end;
    end
    {$endregion}
    else
    {$region 'Install Punch'}
    if sCaller = 'INSTALLPUNCH' then
    begin
      with qryReport do
      begin
        Close;
        SQL.Clear;
        sSQL := 'SELECT * FROM InstView WHERE CabInstall_Complete like ''No'' AND  ';
        // current week
        if (cxtabControl1.TabIndex = 0) then
        begin
          WeekBeginning := DateOf(Now);
          WeekEnding    := (DateOf(Now));
          j := 0;
          i := 0;
          while DayOfTheWeek(WeekEnding + i) <> 7 do inc(i);
          WeekEnding := WeekEnding + i;
          while DayOfTheWeek(WeekBeginning - j) <> 7 do Inc(j);
          WeekBeginning := WeekBeginning - j;
          sSql := sSql + ' (Punch_Inst_CommitDate > ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + '   AND (Punch_Inst_CommitDate <= ''' + DateToStr(WeekEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
          PCTExpandAll1.Click;
        end
        //  last week
        else
        if  (cxtabControl1.TabIndex = 1) then
        begin
          WeekBeginning := DateOf(Now - 7);
          WeekEnding    := DateOf(Now - 7);
          j := 0;
          i := 0;
          while DayOfTheWeek(WeekEnding + i) <> 7 do inc(i);
          WeekEnding := WeekEnding + i;
          while DayOfTheWeek(WeekBeginning - j) <> 7 do Inc(j);
          WeekBeginning := WeekBeginning - j;
          sSql := sSql + ' (Punch_Inst_CommitDate > ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + '   AND (Punch_Inst_CommitDate <= ''' + DateToStr(WeekEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning + 1) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
          PCTExpandAll1.Click;
        end
        //other views
        else
        begin
          WeekEnding    := DateOf(Now);
          i := 0;
          while DayOfTheWeek(WeekEnding + i) <> 7 do inc(i);
          WeekEnding := WeekEnding + i;
          sSql := sSql + ' (Punch_Inst_CommitDate >= ''' + DateToStr(YearBeginning) + ''') ';
          sSql := sSql + '   AND (Punch_Inst_CommitDate <= ''' + DateToStr(YearEnding)    + ''') ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
          PCTCollapseAll1.Click;
        end;    // with
        sSql := sSql + 'ORDER BY Punch_Inst_CommitDate';
        Sql.Add(sSql);
        Open;
      end;
    end;
    {$endregion}

    //FILTERS------------------------------------------------------------------------
    {$region 'Scorecard or Install Scorecard'}
    if ((sCaller = 'SCORECARD') OR (sCaller = 'INSTALLSCORECARD')) then
    with tvReport.DataController.Filter do
    begin
      Clear;
      Root.AddItem(tvReportWeekdays, foNotLike, 'Sunday', 'Sunday');
      Root.AddItem(tvReportbidtype, foNotLike, 'Samples', 'Samples');
      Root.AddItem(tvReportSales_Class, foNotLike, 'Repair', 'Repair');
      if sCaller = 'INSTALLSCORECARD' then
        Root.AddItem(tvReportCabInstall_Complete, foNotLike, '', 'Blank');
      Active := True;
    end
    {$endregion}
    else
    {$region 'Install Punch'}
    if (sCaller = 'INSTALLPUNCH') then
    with tvReport.DataController.Filter do
    begin
      Clear;
      Root.AddItem(tvReportWeekdays, foNotLike, 'Sunday', 'Sunday');
      Root.AddItem(tvReportbidtype, foNotLike, 'Samples', 'Samples');
      Root.AddItem(tvReportSales_Class, foNotLike, 'Repair', 'Repair');
      Active := True;
    end;
    {$endregion}

    btnUpdate.Click;

  finally
    // free resources
    screen.Cursor:= crDefault;
    SaveGridToRegistry(tvReport);
  end;  // try/finally
end;

procedure TfrmShippedReport.btnExportClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
      ExportGridToExcel(SaveDialog1.FileName, grdReport, False, True, True, 'xls');
  end;
end;

procedure TfrmShippedReport.btnUpdateClick(Sender: TObject);
begin
  inherited;
  screen.Cursor:= crSQLWait;

  dmShippedReport.ADOCommand1.CommandText := 'UPDATE Update_SubDept SET Missing_SubDept = Description WHERE MainDept = ''1'' ';
  dmShippedReport.ADOCommand1.Execute;

  dmShippedReport.ADOCommand1.CommandText := 'UPDATE Update_SubDept SET Missing_SubDept_Mfg = Description WHERE MainDept = ''2'' ';
  dmShippedReport.ADOCommand1.Execute;

  dmShippedReport.ADOCommand1.CommandText := 'UPDATE Update_SubDept SET Missing_SubDept_OS = Description WHERE MainDept = ''3'' ';
  dmShippedReport.ADOCommand1.Execute;

  PCTRefreshButton1.Click;
  screen.Cursor:= crDefault;
end;

// custom compare for  mo/ qtr/ yr
procedure TfrmShippedReport.grdFinalizedSalesReportYearToDateDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
begin
  inherited;

  //group by week
  if (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
      (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(lvReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
        (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
          (TcxGridDBTableView(lvReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
        (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
          (TcxGridDBTableView(lvReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    Compare := VarCompare(StartDateOfQuarter(V1), StartDateOfQuarter(V2));
  end
  //group by year
  else
  if (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Tag = cGroupByYear) and
      (VarType(V1) = VarType(V2)) and
        (VarType(V1) = varDate) and
          (TcxGridDBTableView(lvReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(AYear, AYear2); //AYear - AYear2;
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

// show custom group text
procedure TfrmShippedReport.tvReportCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvReport.GridView).ItemCount - 1 do
  begin   // Iterate
    // by week tag = 2
    if (Pos(TcxGridDBTableView(lvReport.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
        (TcxGridDBTableView(lvReport.GridView).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
      else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end
    // by month tag = 3
    else
    if (Pos(TcxGridDBTableView(lvReport.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
        (TcxGridDBTableView(lvReport.GridView).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=4
    else
    if (Pos(TcxGridDBTableView(lvReport.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvReport.GridView).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=5
    else
    if (Pos(TcxGridDBTableView(lvReport.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
       (TcxGridDBTableView(lvReport.GridView).Items[I].Tag = cGroupByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
      else
        AViewInfo.Text := 'YearQtr: (BLANK) ';
    end;
  end;    // for
end;

procedure TfrmShippedReport.tvReportDblClick(Sender: TObject);
var
  iRecordID : integer;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
  frmDataEntry: TfrmDataEntry;
  tmpJobNum, tmpPart, tmpJobID, tmpSalesClass, tmpDelvDate, tmpInstallDate: String;
begin
  inherited;
  if tvReport.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crSQLWait;
  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);
  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvReport.Controller.SelectedRecords[0].RecordIndex;
      tmpJobNum := VarToStr(tvReport.DataController.GetValue(iRecordID, tvReportJobNum.Index));
      tmpPart := VarToStr(tvReport.DataController.GetValue(iRecordID, tvReportPart.Index));
      tmpJobID := VarToStr(tvReport.DataController.GetValue(iRecordID, tvReportctJobID.Index));
      tmpSalesClass := VarToStr(tvReport.DataController.GetValue(iRecordID, tvReportSales_Class.Index));
      tmpDelvDate := VarToStr(tvReport.DataController.GetValue(iRecordID, tvReportCommitted_Delivery_Date.Index));
      tmpInstallDate := VarToStr(tvReport.DataController.GetValue(iRecordID, tvReportplanned_install_date.Index));
      try
        frmDataEntry := TfrmDataEntry.Create(Self);
        frmDataEntry.sJobnum := tmpJobNum;
        frmDataEntry.sPart   := tmpPart;
        frmDataEntry.sJobID  := tmpJobID;
        frmDataEntry.sClass  := tmpSalesClass;
        frmDataEntry.sDelivery := tmpDelvDate;
        frmDataEntry.sInstall  := tmpInstallDate;
        frmDataEntry.ShowModal;
      finally
        frmDataEntry.Release;
        PCTRefreshButton1.Click;
      end;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmShippedReport.tvReportMouseDown(Sender: TObject;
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
      end
    end;
  end;
end;

function TfrmShippedReport.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmShippedReport.tvReportPunchMfg_MfgComStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (VarNullToString(ARecord.Values[tvReportPunchMfg_MfgCom.Index]) = 'Yes') then AStyle := dmShippedReport.cxGreen;
end;

procedure TfrmShippedReport.tvReportPunchMfg_OSComStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (VarNullToString(ARecord.Values[tvReportPunchMfg_OSCom.Index]) = 'Yes') then AStyle := dmShippedReport.cxGreen;
end;

procedure TfrmShippedReport.tvReportPunchMfg_SalesComStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (VarNullToString(ARecord.Values[tvReportPunchMfg_SalesCom.Index]) = 'Yes') then AStyle := dmShippedReport.cxGreen;
end;

procedure TfrmShippedReport.tvReportPunchMfg_SalesPerGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

procedure TfrmShippedReport.tvReportTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems3GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then
  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

procedure TfrmShippedReport.tvReportTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems3GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then
  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

// format percent of total finalized amount
procedure TfrmShippedReport.grdFinalizedSalesReportYearToDatePercentOfTotal_FinalizedAmountGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: String);
begin
  inherited;
  AText:= StringReplace(AText, '$', '', [rfReplaceAll]);
  if AText <> '' then
    AText:= LeftStr(AText, Pos('.', AText) + 4) + '%';
end;

procedure TfrmShippedReport.GroupByQuarter1Click(Sender: TObject);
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
  imgLstSortGlyphs.GetBitMap(4,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmShippedReport.GroupThisColumnByDay1Click(Sender: TObject);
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
  imgLstSortGlyphs.GetBitMap(0,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp)
end;

procedure TfrmShippedReport.GroupThisColumnByMonth1Click(Sender: TObject);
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
  imgLstSortGlyphs.GetBitMap(2,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmShippedReport.GroupThisColumnByWeek1Click(Sender: TObject);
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
  imgLstSortGlyphs.GetBitMap(1,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmShippedReport.GroupThisColumnByYear1Click(Sender: TObject);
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
  imgLstSortGlyphs.GetBitMap(3,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmShippedReport.btnDateRangeClick(Sender: TObject);
begin
  inherited;
  try
    if frmDateRange = nil then
      Application.CreateForm(TfrmDateRange, frmDateRange);

    frmDateRange.Top:= btnDateRange.Top + 20; //page header height = 20;
    frmDateRange.Left:= btnDateRange.Left + btnDateRange.Width;

    if frmDateRange.ShowModal = mrOK then
    begin //will set yearbeginning and yearending variables.
      YearBeginning := frmDateRange.dtStartDate;
      YearEnding    := frmDateRange.dtEndDate;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      cxTabControl1Change(cxTabControl1);
    end;
  finally
  	// free resources
    FreeAndNil(frmDateRange);
  end;  // try/finally
end;

procedure TfrmShippedReport.btnDoorsClick(Sender: TObject);
begin
  inherited;
  if not Assigned(frmDoorOrders) then
      frmDoorOrders := TfrmDoorOrders.Create(Self);

  with frmDoorOrders do
  begin
    sJobID  := TcxGridDBTableView(lvReport.GridView).DataController.dataset.FieldValues['ctJobID'];
    ShowModal;
  end;
  FreeandNil(frmDoorOrders);
end;

// display filtered columns in sky blue
procedure TfrmShippedReport.gvWOscorecardTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems1GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then
  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

procedure TfrmShippedReport.tvReportCabInstall_Missing_LoggedInDateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sPlanned, sScored : String;
  dPlanned, dScored : TDateTime;
begin
  inherited;
  sPlanned := VarNullToString(ARecord.Values[tvReportCommitted_CabInstall.Index]);
  sScored  := VarNullToString(ARecord.Values[tvReportCabInstall_Missing_LoggedInDate.Index]);
  if (sScored <> '') then
  begin
    dPlanned  := StrToDate(sPlanned);
    dScored   := StrToDate(sScored);

    if DaysBetween(dPlanned, dScored) > 2 then AStyle := dmShippedReport.cxRed;
  end
end;

procedure TfrmShippedReport.tvReportCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

// return the quarter a date is in
function TfrmShippedReport.GetDateQuarterValue(ADate: TDateTime): String;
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
function TfrmShippedReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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

// return a dates starting quarter date
function TfrmShippedReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear),
              StartMonthOfQuarter(Adate), 1);
end;

end.
