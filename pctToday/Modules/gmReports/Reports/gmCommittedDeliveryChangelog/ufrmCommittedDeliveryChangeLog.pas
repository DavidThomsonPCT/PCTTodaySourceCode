unit ufrmCommittedDeliveryChangeLog;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, dxPSCore, dxPScxCommon, ImgList, DB, ADODB,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxPC, ComCtrls, ToolWin,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxControls, cxGridCustomView, cxGrid, DateUtils, cxCustomData,
  cxVariants, cxCalendar, cxGraphics, cxContainer,
  cxEdit, cxLabel, cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxFilter, cxData,
  cxDataStorage, cxDBData, cxCurrencyEdit, cxCalc, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, ugasBinder, upctSecureForm, cxTextEdit, cxGridExportLink,
  cxDateUtils, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ExtCtrls, JvExControls, JvGradient, cxMemo, cxDBLookupComboBox, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxBarBuiltInMenu, dxScrollbarAnnotations,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts;

  type
    TfrmCommittedDeliveryChangeLog = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefresh: TToolButton;
    btnResetFilters: TToolButton;
    ToolButton4: TToolButton;
    btnPrint: TToolButton;
    btnPreview: TToolButton;
    btnPageSetup: TToolButton;
    ToolButton9: TToolButton;
    btnCollapseAll: TToolButton;
    btnExpandAll: TToolButton;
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
    ToolButton5: TToolButton;
    tvReportLogInDate: TcxGridDBColumn;
    tvReportLoggedInBy: TcxGridDBColumn;
    tvReportContact: TcxGridDBColumn;
    tvReportComment: TcxGridDBColumn;
    tvReportSiteReady: TcxGridDBColumn;
    tvReportMfgStart: TcxGridDBColumn;
    tvReportCommittedDelivery: TcxGridDBColumn;
    tvReportPlannedInstall: TcxGridDBColumn;
    tvReportID: TcxGridDBColumn;
    tvReportJobNum: TcxGridDBColumn;
    tvReportPart: TcxGridDBColumn;
    tvReportContractor: TcxGridDBColumn;
    tvReportJob_Name: TcxGridDBColumn;
    tvReportOwner: TcxGridDBColumn;
    tvReportSales_Initial: TcxGridDBColumn;
    tvReportFinalized_Sales: TcxGridDBColumn;
    tvReportFinalized_Sales_Amount: TcxGridDBColumn;
    tvReportLF_Size_Final: TcxGridDBColumn;
    tvReportJobID: TcxGridDBColumn;
    tvReportDays_Between_Start_Commit: TcxGridDBColumn;
    tvReportDays_Between_Del_Inst: TcxGridDBColumn;
    tvReportJob_SiteReady: TcxGridDBColumn;
    tvReportJob_PlannedInstall: TcxGridDBColumn;
    tvReportJob_CommitDel: TcxGridDBColumn;
    tvReportJob_MfgStart: TcxGridDBColumn;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    tvReportDaysBetween_CommitSite: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    tvReportDeliveryStatus: TcxGridDBColumn;
    tvReportNextFollowUp: TcxGridDBColumn;
    dsReport: TDataSource;
    qryReport: TADODataSet;
    tvReportpd_POApproval: TcxGridDBColumn;
    tvReportWeeksBetweenTodayCommit: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure btnRefreshClick(Sender: TObject);
    procedure btnResetFiltersClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure btnPreviewClick(Sender: TObject);
    procedure btnConfigureReportClick(Sender: TObject);
    procedure btnPageSetupClick(Sender: TObject);
    procedure btnCollapseAllClick(Sender: TObject);
    procedure btnExpandAllClick(Sender: TObject);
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
    procedure gvYearToDateOldReadyDateGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvReportDblClick(Sender: TObject);
    function VarNullToString(varValue: Variant):String;
  private
    { Private declarations }
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;

  public
    { Public declarations }
    YearBeginning, YearEnding: TDateTime;
    sJobNum, sPart, sJobID, sDelivery, sInstall, sStart, sSite : String;
  end;

var
  frmCommittedDeliveryChangeLog: TfrmCommittedDeliveryChangeLog;

const
  // grouping constants
  cGroupByWeek    = 2;
  cGroupByMonth   = 3;
  cGroupByQuarter = 4;
  cGroupByYear    = 5;

implementation

uses
  StrUtils, ufrmDateRange, uSaveGrid, uGridOperations, // ufrmJobCosting,
  udmCommittedDeliveryChangeLog, uVersioning, ufrmChangeLogForm;

{$R *.dfm}

procedure TfrmCommittedDeliveryChangeLog.FormCreate(Sender: TObject);
begin
  FormRev := '1.0r';
  inherited;
  TdxVisualRefinements.Reset;
  WindowState := wsMaximized;
  dmCommittedDeliveryChangeLog.dbMPCS.Connected := True;
end;

procedure TfrmCommittedDeliveryChangeLog.FormShow(Sender: TObject);
var I: Integer; sSql1 : String;
begin
  inherited;
  AppLog.Msg := 'ENTER frmCommittedDeliveryChangeLog.FormShow()';

  for I := 0 to ComponentCount - 1 do
    if Components[I] is TcxGridDBTableView then
      SaveGridToRegistry(TcxGridDBTableView(Components[I]));

  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(Now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));

  //Calculate days between START & COMMIT - LATE
  sSql1 := ' UPDATE PCJobData SET pd_DaysStartCommit = (SELECT (COUNT(ID) - 1) AS pd_DaysStartCommit From Calendar WHERE ((OfficeWorkdays = ''Workday''))';
  sSql1 := sSql1 + ' AND (CalendarDays BETWEEN PCJobData.Mfg_Start AND PCJobData.Committed_Delivery_Date ))';
  sSql1 := sSql1 + ' WHERE Mfg_Start >= ''1/1/2011'' AND Committed_Delivery_Date > Mfg_Start ' ;
  dmCommittedDeliveryChangeLog.ADOCommand1.CommandText:= sSql1;
  dmCommittedDeliveryChangeLog.ADOCommand1.Execute;
  //Calculate days between START & COMMIT - EARLY
  sSql1 := ' UPDATE PCJobData SET pd_DaysStartCommit = -(SELECT (COUNT(ID) - 1) AS pd_DaysStartCommit From Calendar WHERE ((OfficeWorkdays = ''Workday''))';
  sSql1 := sSql1 + ' AND (CalendarDays BETWEEN PCJobData.Committed_Delivery_Date AND PCJobData.Mfg_Start ))';
  sSql1 := sSql1 + ' WHERE Mfg_Start >= ''1/1/2011'' AND Committed_Delivery_Date < Mfg_Start ' ;
  dmCommittedDeliveryChangeLog.ADOCommand1.CommandText:= sSql1;
  dmCommittedDeliveryChangeLog.ADOCommand1.Execute;
  //Calculate days between START & COMMIT - SAME DAY
  sSql1 := ' UPDATE PCJobData SET pd_DaysStartCommit = 0';
  sSql1 := sSql1 + ' WHERE Mfg_Start >= ''1/1/2011'' AND Committed_Delivery_Date = Mfg_Start ' ;
  dmCommittedDeliveryChangeLog.ADOCommand1.CommandText:= sSql1;
  dmCommittedDeliveryChangeLog.ADOCommand1.Execute;

  //  Calculate days between COMMIT & SITE - LATE
  sSql1 := ' UPDATE PCJobData SET DaysBetween_CommitSite = -(SELECT (COUNT(ID) - 1) AS DaysBetween_CommitSite From Calendar WHERE ((OfficeWorkdays = ''Workday''))';
  sSql1 := sSql1 + ' AND (CalendarDays BETWEEN PCJobData.Committed_Delivery_Date AND PCJobData.Site_Ready_Date ))';
  sSql1 := sSql1 + ' WHERE Committed_Delivery_Date >= ''1/1/2011'' AND Committed_Delivery_Date > Site_Ready_Date ' ;
  dmCommittedDeliveryChangeLog.ADOCommand1.CommandText:= sSql1;
  dmCommittedDeliveryChangeLog.ADOCommand1.Execute;
  //Calculate days between COMMIT & SITE - EARLY
  sSql1 := ' UPDATE PCJobData SET DaysBetween_CommitSite = (SELECT (COUNT(ID) - 1) AS DaysBetween_CommitSite From Calendar WHERE ((OfficeWorkdays = ''Workday''))';
  sSql1 := sSql1 + ' AND (CalendarDays BETWEEN PCJobData.Site_Ready_Date AND PCJobData.Committed_Delivery_Date ))';
  sSql1 := sSql1 + ' WHERE Committed_Delivery_Date >= ''1/1/2011'' AND Site_Ready_Date < Committed_Delivery_Date ' ;
  dmCommittedDeliveryChangeLog.ADOCommand1.CommandText:= sSql1;
  dmCommittedDeliveryChangeLog.ADOCommand1.Execute;
  //Calculate days between COMMIT & SITE - SAME DAY
  sSql1 := ' UPDATE PCJobData SET DaysBetween_CommitSite = 0';
  sSql1 := sSql1 + ' WHERE Committed_Delivery_Date >= ''1/1/2011'' AND Site_Ready_Date = Committed_Delivery_Date ' ;
  dmCommittedDeliveryChangeLog.ADOCommand1.CommandText:= sSql1;
  dmCommittedDeliveryChangeLog.ADOCommand1.Execute;

  //Calculate days between DEL & INST - LATE
  sSql1 := ' UPDATE PCJobData SET DaysBetween_Del_Inst = (SELECT (COUNT(ID) - 1) AS Days_Between_Del_Inst From Calendar WHERE ((OfficeWorkdays = ''Workday''))';
  sSql1 := sSql1 + ' AND (CalendarDays BETWEEN PCJobData.Committed_Delivery_Date AND PCJobData.Planned_Install_Date ))';
  sSql1 := sSql1 + ' WHERE Mfg_Start >= ''1/1/2011'' AND Committed_Delivery_Date > Planned_Install_Date ' ;
  dmCommittedDeliveryChangeLog.ADOCommand1.CommandText:= sSql1;
  dmCommittedDeliveryChangeLog.ADOCommand1.Execute;
  //Calculate days between DEL & INST - EARLY
  sSql1 := ' UPDATE PCJobData SET DaysBetween_Del_Inst = -(SELECT (COUNT(ID) - 1) AS Days_Between_Del_Inst From Calendar WHERE ((OfficeWorkdays = ''Workday''))';
  sSql1 := sSql1 + ' AND (CalendarDays BETWEEN PCJobData.Planned_Install_Date AND PCJobData.Committed_Delivery_Date ))';
  sSql1 := sSql1 + ' WHERE Mfg_Start >= ''1/1/2011'' AND Committed_Delivery_Date < Planned_Install_Date ' ;
  dmCommittedDeliveryChangeLog.ADOCommand1.CommandText:= sSql1;
  dmCommittedDeliveryChangeLog.ADOCommand1.Execute;
  //Calculate days between DEL & INST - SAME DAY
  sSql1 := ' UPDATE PCJobData SET DaysBetween_Del_Inst = 0';
  sSql1 := sSql1 + ' WHERE Mfg_Start >= ''1/1/2011'' AND Committed_Delivery_Date = Planned_Install_Date ' ;
  dmCommittedDeliveryChangeLog.ADOCommand1.CommandText:= sSql1;
  dmCommittedDeliveryChangeLog.ADOCommand1.Execute;

  cxTabControl1Change(self);
end;

procedure TfrmCommittedDeliveryChangeLog.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  Action := caFree;
  dmCommittedDeliveryChangeLog.dbMPCS.Connected := False;
  FreeAndNil(dmCommittedDeliveryChangeLog);
end;

procedure TfrmCommittedDeliveryChangeLog.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
  i,j: Integer;
  sSQL: String;
begin
  inherited;

  Screen.Cursor := crSQLWait;
  Self.ShowStatusMsg('Loading finalized view...');
  dxComponentPrinter1Link1.ReportTitle.Text := 'Committed Delivery ChangeLog';

  btnDateRange.Enabled := (cxTabControl1.TabIndex > 1);

  if (cxTabControl1.TabIndex < 2) then
    tvReportLogInDate.DateTimeGrouping := dtgbyDate
  else
    tvReportLogInDate.DateTimeGrouping := dtgbyDateAndTime;

  tvReportLogInDate.GroupIndex := 0;

  tvReportLogInDate.Tag := 0;
  if cxTabControl1.TabIndex = 2 then tvReportLogInDate.Tag := cGroupByWeek ;
  if cxTabControl1.TabIndex = 3 then tvReportLogInDate.Tag := cGroupByMonth;
  if cxTabControl1.TabIndex = 4 then tvReportLogInDate.Tag := cGroupByQuarter;
  if cxTabControl1.TabIndex = 5 then tvReportLogInDate.Tag := cGroupByYear;

  lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);

  qryReport.Close;

  if (cxtabControl1.TabIndex = 0) then
  begin
    WeekBeginning := StartOfTheWeek(DateOf(Now));
    WeekEnding    := EndOfTheWeek(DateOf(Now));
    qryReport.Parameters.ParamByName('StartDate').Value := WeekBeginning;
    qryReport.Parameters.ParamByName('EndDate').Value := WeekEnding;
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
  end
  //  last week
  else
  if  (cxtabControl1.TabIndex = 1) then
  begin
    WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
    WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);
    qryReport.Parameters.ParamByName('StartDate').Value := WeekBeginning;
    qryReport.Parameters.ParamByName('EndDate').Value := WeekEnding;
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
  end
  //other views
  else
  begin
    qryReport.Parameters.ParamByName('StartDate').Value := YearBeginning;
    qryReport.Parameters.ParamByName('EndDate').Value := YearEnding;
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
  end;
  qryReport.Open;
  // free resources
  btnCollapseAll.Click;
  Screen.Cursor:= crDefault;
  Self.ShowStatusMsg(' ');
end;

procedure TfrmCommittedDeliveryChangeLog.btnExportClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
      ExportGridToExcel(SaveDialog1.FileName, grdReport, False, True, True, 'xls');
  end;
end;

procedure TfrmCommittedDeliveryChangeLog.btnRefreshClick(Sender: TObject);
begin
  inherited;
  cxTabControl1Change(self);
end;

procedure TfrmCommittedDeliveryChangeLog.btnResetFiltersClick(Sender: TObject);
begin
  inherited;
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  LoadGridFromRegistry(TcxGridDBTableView(lvReport.GridView));
  btnRefresh.Click;
end;

procedure TfrmCommittedDeliveryChangeLog.btnPrintClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.Print(True, nil, nil);
end;

procedure TfrmCommittedDeliveryChangeLog.btnPreviewClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.Preview(True,nil);
end;

procedure TfrmCommittedDeliveryChangeLog.btnConfigureReportClick(
  Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.ShowCustomizeDlg;
end;

procedure TfrmCommittedDeliveryChangeLog.btnPageSetupClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.PageSetup(nil);
end;

procedure TfrmCommittedDeliveryChangeLog.btnCollapseAllClick(Sender: TObject);
begin
  inherited;
  TcxGridDBTableView(lvReport.GridView).ViewData.Collapse(True);
end;

procedure TfrmCommittedDeliveryChangeLog.btnExpandAllClick(Sender: TObject);
begin
  inherited;
  TcxGridDBTableView(lvReport.GridView).ViewData.Expand(True);
end;

// custom compare for  mo/ qtr/ yr
procedure TfrmCommittedDeliveryChangeLog.grdFinalizedSalesReportYearToDateDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;

  //group by week
  if (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Tag = cGroupByWeek) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Tag = cGroupByMonth) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvReport.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    Compare := VarCompare(StartDateOfQuarter(V1), StartDateOfQuarter(V2));

  end
  //group by year
  else
  if (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvReport.GridView).Items[AItemIndex].Tag = cGroupByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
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
procedure TfrmCommittedDeliveryChangeLog.tvReportCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvReport.GridView).ItemCount - 1 do
  begin   // Iterate
    // by week tag = 1
    if (Pos(TcxGridDBTableView(lvReport.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
       (TcxGridDBTableView(lvReport.GridView).Items[I].Tag = cGroupByWeek) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end
    // by month tag = 2
    else if (Pos(TcxGridDBTableView(lvReport.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
        (TcxGridDBTableView(lvReport.GridView).Items[I].Tag = cGroupByMonth) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then  begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=3
    else if (Pos(TcxGridDBTableView(lvReport.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvReport.GridView).Items[I].Tag = cGroupByQuarter) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=5
    else if (Pos(TcxGridDBTableView(lvReport.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvReport.GridView).Items[I].Tag = cGroupByYear) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';      
      end      
      else
        AViewInfo.Text := 'YearQtr: (BLANK) ';
    end;          
  end;    // for
end;

procedure TfrmCommittedDeliveryChangeLog.tvReportDblClick(Sender: TObject);
var
  frmChangeLogForm: TfrmChangeLogForm;
begin
  inherited;
  Screen.Cursor := crHourglass;
  frmChangeLogForm := TfrmChangeLogForm.Create(Self);
  try
    frmChangeLogForm.sJobnum   := VarToStr(TcxGridDBTableView(lvReport.GridView).DataController.dataset.FieldValues['Jobnum']);
    frmChangeLogForm.sPart     := VarToStr(TcxGridDBTableView(lvReport.GridView).DataController.dataset.FieldValues['Part']);
    frmChangeLogForm.JobID    := StrToIntDef(VarToStr(TcxGridDBTableView(lvReport.GridView).DataController.dataset.FieldValues['JobID']),0);
    frmChangeLogForm.sDelivery := VarToStr(TcxGridDBTableView(lvReport.GridView).DataController.dataset.FieldValues['Job_CommitDel']);
    frmChangeLogForm.sInstall  := VarToStr(TcxGridDBTableView(lvReport.GridView).DataController.dataset.FieldValues['Job_PlannedInstall']);
    frmChangeLogForm.sSite     := VarToStr(TcxGridDBTableView(lvReport.GridView).DataController.dataset.FieldValues['Job_SiteReady']);
    frmChangeLogForm.sStart    := VarToStr(TcxGridDBTableView(lvReport.GridView).DataController.dataset.FieldValues['Job_MfgStart']);
    frmChangeLogForm.ShowModal;
  finally
    frmChangeLogForm.Release;
  end;
  btnRefresh.Click;
  Screen.Cursor := crDefault;
end;

function TfrmCommittedDeliveryChangeLog.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue)  then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmCommittedDeliveryChangeLog.gvYearToDateOldReadyDateGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText = '12/30/1899' then
  AText := '-';

  if AText = '' then
  AText := '-';
end;

// format percent of total finalized amount
procedure TfrmCommittedDeliveryChangeLog.grdFinalizedSalesReportYearToDatePercentOfTotal_FinalizedAmountGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: String);
begin
  inherited;
  AText:= StringReplace(AText, '$', '', [rfReplaceAll]);
  if AText <> '' then
    AText:= LeftStr(AText, Pos('.', AText) + 4) + '%'; 
end;

// implement a date range
procedure TfrmCommittedDeliveryChangeLog.btnDateRangeClick(Sender: TObject);
begin
  inherited;
  try
    if frmDateRange = nil then
      Application.CreateForm(TfrmDateRange, frmDateRange);

    frmDateRange.Top:= btnDateRange.Top + 20; //page header height = 20;
    frmDateRange.Left:= btnDateRange.Left + btnDateRange.Width;

    if frmDateRange.ShowModal = mrOK then begin //will set yearbeginning and yearending variables.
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

// display filtered columns in sky blue
procedure TfrmCommittedDeliveryChangeLog.tvReportCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

// return the quarter a date is in
function TfrmCommittedDeliveryChangeLog.GetDateQuarterValue(ADate: TDateTime): String;
var sqtr, sYr: string;
    i, iQtr: integer;
begin
//   i := GetDateElement(Adate, deMonth) div 4 + 1;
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
function TfrmCommittedDeliveryChangeLog.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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
//  Result := GetDateElement(ADate, deMonth) div 4 * 3 + 1;
end;

// return a dates starting quarter date
function TfrmCommittedDeliveryChangeLog.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear), StartMonthOfQuarter(Adate), 1);
end;

// return a dates ending quarter date
function TfrmCommittedDeliveryChangeLog.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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
