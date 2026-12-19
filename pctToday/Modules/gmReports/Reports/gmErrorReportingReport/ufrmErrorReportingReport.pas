unit ufrmErrorReportingReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, dxPSCore, dxPScxCommon, ImgList, DB, ADODB, cxDateUtils,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxPC, ComCtrls, ToolWin,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxControls, cxGridCustomView, cxGrid, DateUtils, cxCustomData,
  cxVariants, cxCalendar, cxGraphics, cxContainer,  cxEdit, cxLabel,
  cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxFilter, cxData, cxDataStorage,
  cxDBData, cxCurrencyEdit, cxCalc, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, ugasBinder, upctSecureForm, cxTextEdit, cxGridExportLink,
  ExtCtrls, Menus, JvMenus, JvComponentBase, JvSystemPopup, JvExControls,
  JvGradient, uGridOperations, cxMemo, cxDBLookupComboBox, cxHyperLinkEdit,
  cxCheckBox, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, System.ImageList, dxPScxDBEditorLnks, dxPSTextLnk,
  System.UITypes, dxScrollbarAnnotations, dxPSImgLnk, Vcl.StdCtrls,
  System.StrUtils, PCTResetGrid, PCTRefreshButton, PCTExpandAll, PCTCollapseAll,
  dxBarBuiltInMenu, dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts;

type
  TfrmErrorReportingReport = class(TPCTSecureForm)
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    cxGridPopupMenu1: TcxGridPopupMenu;
    imgLstButtonGlyphs: TImageList;
    cxTabControl1: TcxTabControl;
    lvCompanyErrors: TcxGridLevel;
    SaveDialog1: TSaveDialog;
    grdCompanyErrors: TcxGrid;
    tvCompanyErrors: TcxGridDBTableView;
    tvCompanyErrorsID: TcxGridDBColumn;
    tvCompanyErrorswonum: TcxGridDBColumn;
    tvCompanyErrorsMainDepartment: TcxGridDBColumn;
    tvCompanyErrorsMainItem: TcxGridDBColumn;
    tvCompanyErrorsSpecificItem: TcxGridDBColumn;
    tvCompanyErrorsMainError: TcxGridDBColumn;
    tvCompanyErrorsErrorCost: TcxGridDBColumn;
    tvCompanyErrorsErrorDocLink: TcxGridDBColumn;
    tvCompanyErrorsLoginDate: TcxGridDBColumn;
    tvCompanyErrorsLoginBy: TcxGridDBColumn;
    tvCompanyErrorsLastChangeDate: TcxGridDBColumn;
    tvCompanyErrorsLastChangeBy: TcxGridDBColumn;
    tvCompanyErrorsjobnum: TcxGridDBColumn;
    tvCompanyErrorspart: TcxGridDBColumn;
    tvCompanyErrorsRptdByDept: TcxGridDBColumn;
    tvCompanyErrorsRptdBySubDept: TcxGridDBColumn;
    tvCompanyErrorsContractor: TcxGridDBColumn;
    tvCompanyErrorsSales_Initial: TcxGridDBColumn;
    tvCompanyErrorsJob_Location: TcxGridDBColumn;
    tvCompanyErrorsJob_Name: TcxGridDBColumn;
    tvCompanyErrorsworkorderDocLink: TcxGridDBColumn;
    tvCompanyErrorsGreenFolderDocLink: TcxGridDBColumn;
    tvCompanyErrorsReviewCompleteDate: TcxGridDBColumn;
    tvCompanyErrorsErrorEntryCompleteDate: TcxGridDBColumn;
    tvCompanyErrorsSubDept: TcxGridDBColumn;
    tvCompanyErrorsJobsDocLink: TcxGridDBColumn;
    tvCompanyErrorspcJobDataID: TcxGridDBColumn;
    tvCompanyErrorsStage: TcxGridDBColumn;
    tvCompanyErrorsErrorEntryCompletedBy: TcxGridDBColumn;
    tvCompanyErrorsSubDeptCompleteDate: TcxGridDBColumn;
    tvCompanyErrorsReviewCompletedBy: TcxGridDBColumn;
    tvCompanyErrorsErrorCompleteDate: TcxGridDBColumn;
    tvCompanyErrorsErrorCompletedBy: TcxGridDBColumn;
    tvCompanyErrorsVendorName: TcxGridDBColumn;
    tvCompanyErrorsVendorCommonCause: TcxGridDBColumn;
    tvCompanyErrorsAwarenessCompleteby: TcxGridDBColumn;
    tvCompanyErrorsAwarnessCompleteDate: TcxGridDBColumn;
    tvCompanyErrorswoRegion: TcxGridDBColumn;
    tvCompanyErrorsDepartment: TcxGridDBColumn;
    tvCompanyErrorsErrorComments: TcxGridDBColumn;
    tvCompanyErrorsFinalized_Sales: TcxGridDBColumn;
    tvCompanyErrorsFinalized_Sales_Amount: TcxGridDBColumn;
    tvCompanyErrorsActionTaken: TcxGridDBColumn;
    tvCompanyErrorsTheStoryComments: TcxGridDBColumn;
    tvCompanyErrorsMfg_Start: TcxGridDBColumn;
    tvCompanyErrorsOwner: TcxGridDBColumn;
    tvCompanyErrorsSlsAdmin: TcxGridDBColumn;
    tvCompanyErrorsSlsMaterials: TcxGridDBColumn;
    tvCompanyErrorsSlsSubTot: TcxGridDBColumn;
    tvCompanyErrorsMfgAdmin: TcxGridDBColumn;
    tvCompanyErrorsMfgMaterials: TcxGridDBColumn;
    tvCompanyErrorsMfgLabor: TcxGridDBColumn;
    tvCompanyErrorsMfgFinish: TcxGridDBColumn;
    tvCompanyErrorsMfgSubTot: TcxGridDBColumn;
    tvCompanyErrorsOSAdmin: TcxGridDBColumn;
    tvCompanyErrorsOSMaterials: TcxGridDBColumn;
    tvCompanyErrorsOSLabor: TcxGridDBColumn;
    tvCompanyErrorsOSFinish: TcxGridDBColumn;
    tvCompanyErrorsOSDelivery: TcxGridDBColumn;
    tvCompanyErrorsOSInstall: TcxGridDBColumn;
    tvCompanyErrorsOSSubTot: TcxGridDBColumn;
    tvCompanyErrorsErrorTotal: TcxGridDBColumn;
    tvCompanyErrorsLastUpDate: TcxGridDBColumn;
    tvCompanyErrorsLastUpDateBy: TcxGridDBColumn;
    tvCompanyErrorsCommitted_Delivery_Date: TcxGridDBColumn;
    tvCompanyErrorswoclass: TcxGridDBColumn;
    tvCompanyErrorsManager: TcxGridDBColumn;
    tvCompanyErrorsPunchList: TcxGridDBColumn;
    tvCompanyErrorsFinish_Type: TcxGridDBColumn;
    tvCompanyErrorsAwareness: TcxGridDBColumn;
    tvCompanyErrorsEmployeeID: TcxGridDBColumn;
    tvCompanyErrorsTeamReview: TcxGridDBColumn;
    tvCompanyErrorsReassigned: TcxGridDBColumn;
    tvCompanyErrorsTaskName: TcxGridDBColumn;
    tvCompanyErrorsInstallCrew: TcxGridDBColumn;
    tvCompanyErrorsInstallComments: TcxGridDBColumn;
    tvCompanyErrorsLoginErrorEntryDays: TcxGridDBColumn;
    tvCompanyErrorsErrorEntrySubDeptDays: TcxGridDBColumn;
    tvCompanyErrorsSubDeptReviewDays: TcxGridDBColumn;
    tvCompanyErrorsReviewAwarenessDays: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    pnlToolBar: TPanel;
    PCTCollapseAll1: TPCTCollapseAll;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton3: TToolButton;
    btnPrint: TToolButton;
    btnPreview: TToolButton;
    btnConfigureReport: TToolButton;
    btnPageSetup: TToolButton;
    ToolButton4: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExport: TToolButton;
    btnDateRange: TToolButton;
    lblDateRange: TcxLabel;
    ToolButton6: TToolButton;
    btnRefreshGrid: TToolButton;
    btnResetGrid: TToolButton;
    qryAllErrors: TADOQuery;
    dsAllErrors: TDataSource;
    qryCalendar: TADOQuery;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure DataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvCompanyErrorsCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure CustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure tvCompanyErrorsDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure btnDateRangeClick(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure btnPreviewClick(Sender: TObject);
    procedure btnConfigureReportClick(Sender: TObject);
    procedure btnPageSetupClick(Sender: TObject);
    procedure tvCompanyErrorsLinkToPDFGetDataText(
      Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
    procedure tvCompanyErrorsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure grdCompanyErrorsLastWeekErrorDocLinkGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure btnPrePaidClick(Sender: TObject);
    procedure tvCompanyErrorsIDStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure btnResetGridClick(Sender: TObject);
    procedure btnRefreshGridClick(Sender: TObject);
  private
    { Private declarations }
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure SetReportName;
  public
    { Public declarations }
    YearBeginning,
    YearEnding: TDateTime;
    vSearchValue: Variant;
  end;

const
  // grouping constants
  cGroupByWeek        = 2;
  cGroupByMonth       = 3;
  cGroupByQuarter     = 4;
  cGroupByYear        = 5;
  cGroupByDepartment  = 6;
  cGroupByProcess     = 7;
  cGroupByVendor      = 8;

var
  frmErrorReportingReport: TfrmErrorReportingReport;

implementation

uses
  ufrmDateRange, uAssocExec, uVersioning, udmErrorReportingReport,
  ufrmAbout, uExecuteApp, udmGasBinder;

{$R *.dfm}

procedure TfrmErrorReportingReport.FormCreate(Sender: TObject);
begin
  FormRev := '1.0a';
  inherited;

  WindowState := wsMaximized;
end;

procedure TfrmErrorReportingReport.FormShow(Sender: TObject);
begin
  inherited;

  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding    := StrToDate('12/31/' + IntToStr(YearOf(Now)));
  lblDateRange.Caption :=
    'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 +
    'End Date: 12/31/' + IntToStr(YearOf(Now));

  SaveGridToRegistry(tvCompanyErrors);

  cxTabControl1Change(Self);  // show default grid (from tabcontrol
//  btnExpandAll.Click;
end;


procedure TfrmErrorReportingReport.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding, dtStartTime, dtStopTime: TDateTime;
  i, j: Integer;
begin
  inherited;
  btnDateRange.Enabled := False;
  Screen.Cursor := crSQLWait;

  {$region 'Tab 0 - Current Week'}
  if cxTabControl1.TabIndex = 0 then
  begin
    tvCompanyErrors.DateTimeHandling.Grouping := dtgByDate;
    tvCompanyErrorsErrorEntryCompleteDate.Tag := 0;

    dtStartTime := Time;
    ShowStatusMsg('Loading grid...');
    WeekBeginning := (DateOf(Now));  // date in this week
    WeekEnding    := (DateOf(Now));  //       "
    i:= 0; j:= 0;
    //move forward to sunday
    while DayOfTheWeek(WeekEnding + i ) <> 7 do inc(i);
    //move backward to last sunday.
    while DayOfTheWeek(WeekBeginning - j) <> 7 do Inc(j);

    // execute query
    with qryAllErrors do
    begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT * '); // basic select
      SQL.ADD('FROM CompanyErrorsViewNEW ');
      SQL.Add('WHERE ((ErrorEntryCompleteDate >= ''' + DateToStr(WeekBeginning -j) + ''') ');
      SQL.Add(' AND (ErrorEntryCompleteDate <= ''' + DateToStr(WeekEnding + i )  + ''')) AND ((SubDept NOT LIKE ''PrePaid'') OR (SubDept IS NULL)) ');
      Open;
    end;
  end
  {$endregion}
  else
  {$region 'Tab 1 - Last Week'}
  if cxTabControl1.TabIndex = 1 then
  begin
    tvCompanyErrors.DateTimeHandling.Grouping := dtgByDateAndTime;
    tvCompanyErrorsErrorEntryCompleteDate.Tag := cGroupByWeek;
    dtStartTime := Time;
    ShowStatusMsg('Loading grid...');
    WeekBeginning := (DateOf(Now - 7));   // somewhere in last week.
    WeekEnding    := (DateOf(Now - 7));   //           "
    i:= 0;
    j:= 0;
    //move forward to sunday
    while DayOfTheWeek(WeekEnding + i ) <> 7 do inc(i); //move forward to sunday
    //move backward to last sunday.
    while DayOfTheWeek(WeekBeginning - j) <> 7 do Inc(j); //move backward to sunday.

    with qryAllErrors do
    begin
      Close;
      SQL.Clear;
      SQL.Add(
        'SELECT * '+
        'FROM CompanyErrorsViewNEW '+
        'WHERE ErrorEntryCompleteDate BETWEEN '''+DateToStr(WeekBeginning -j)+''' AND '''+DateToStr(WeekEnding+i)+''' '+
        '  AND ((SubDept NOT LIKE ''PrePaid'') OR (SubDept IS NULL)) ');
      Open;
    end;
  end // end last week view
  {$endregion}
  else
  {$region 'Tab 2 thru 6 - Last week/By week/Month/Quarter/Year/Dept'}
  if (cxTabControl1.TabIndex >= 2) and (cxTabControl1.TabIndex <= 6) then
  begin
    tvCompanyErrors.DateTimeHandling.Grouping := dtgByDateAndTime;
    qryAllErrors.Close;

    dtStartTime := Time;
    ShowStatusMsg('Loading grid...');
    btnDateRange.Enabled := True;

    if cxTabControl1.TabIndex = 2 then tvCompanyErrorsErrorEntryCompleteDate.Tag := cGroupByWeek
    else
    if cxTabControl1.TabIndex = 3 then tvCompanyErrorsErrorEntryCompleteDate.Tag := cGroupByMonth
    else
    if cxTabControl1.TabIndex = 4 then tvCompanyErrorsErrorEntryCompleteDate.Tag := cGroupByQuarter
    else
    if cxTabControl1.TabIndex = 5 then tvCompanyErrorsErrorEntryCompleteDate.Tag := cGroupByYear
    else
    if cxTabControl1.TabIndex = 6 then
    begin
      tvCompanyErrorsMainDepartment.Tag := cGroupByDepartment;
      tvCompanyErrorsErrorEntryCompleteDate.GroupIndex := -1;
    end;

    qryAllErrors.SQL.Clear;
    qryAllErrors.SQL.Add(
        'SELECT * '+
        'FROM CompanyErrorsViewNEW '+
        'WHERE ErrorEntryCompleteDate BETWEEN '''+DateToStr(YearBeginning)+''' AND '''+DateToStr(YearEnding)+''' ');
    qryAllErrors.Open;
  end;
  {$endregion}

  dtStopTime := Time;
  ShowStatusMsg('View generated in ' + FormatDateTime('s.z', dtStopTime - dtStartTime) + ' seconds.');
  Screen.Cursor := crDefault;
end;

procedure TfrmErrorReportingReport.CustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmErrorReportingReport.grdCompanyErrorsLastWeekErrorDocLinkGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText <> NULL then
    AText := ExtractFilename(AText);
end;

procedure TfrmErrorReportingReport.tvCompanyErrorsCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I,j: Integer;
  AYear, AMonth, ADay: Word;
  sStage: String;
begin
  inherited;

  for I := 0 to TcxGridDBTableView(lvCompanyErrors.GridView).ItemCount - 1 do
  begin   // Iterate
    if I = 29 then
      j := Pos(TcxGridDBTableView(lvCompanyErrors.GridView).Items[I].Caption, AViewInfo.Text);
    // by week tag = 2
    if (Pos(TcxGridDBTableView(lvCompanyErrors.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
       (TcxGridDBTableView(lvCompanyErrors.GridView).Items[I].Tag = cGroupByWeek) then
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
    if (Pos(TcxGridDBTableView(lvCompanyErrors.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
        (TcxGridDBTableView(lvCompanyErrors.GridView).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
      else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=4
    else
    if (Pos(TcxGridDBTableView(lvCompanyErrors.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvCompanyErrors.GridView).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=5
    else
    if (Pos(TcxGridDBTableView(lvCompanyErrors.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvCompanyErrors.GridView).Items[I].Tag = cGroupByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
      else
        AViewInfo.Text := 'Year: (BLANK) ';
    end;
  end;    // for
end;

// on edit column cell
procedure TfrmErrorReportingReport.tvCompanyErrorsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if (AItem.index = tvCompanyErrorsErrorDocLink.Index) OR
      (AItem.index = tvCompanyErrorsWorkorderDocLink.Index) OR
       (AItem.index = tvCompanyErrorsJobsDocLink.Index) OR
        (AItem.index = tvCompanyErrorsGreenFolderDocLink.Index) OR
         (AItem.index = tvCompanyErrorsTeamReview.Index) then
    AAllow := True
end;

procedure TfrmErrorReportingReport.tvCompanyErrorsIDStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sOne, sTwo, sThree, sFour, sFive : String;
  sGray, sRed, sOrange, sYellow, sBlue, sToday : String;
begin
  inherited;
  sToday := DateToStr(Now);

  with qryCalendar do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT TOP(5) CalendarDays FROM CALENDAR WHERE ((CalendarDays < '''+sToday+''') AND (OfficeWorkdays = ''Workday'')) ORDER BY CalendarDays DESC ');
    Open;
    First;
    sOne   := DateToStr(FieldValues['CalendarDays']);
    Next;
    sTwo   := DateToStr(FieldValues['CalendarDays']);
    Next;
    sThree := DateToStr(FieldValues['CalendarDays']);
    Next;
    sFour  := DateToStr(FieldValues['CalendarDays']);
    Next;
    sFive  := DateToStr(FieldValues['CalendarDays']);
  end;

  if (ARecord.Values[tvCompanyErrorsStage.Index] = ' 1 - Incomplete Error Data Entry (Day 1)') AND (ARecord.Values[tvCompanyErrorsLoginDate.Index] <= sOne) then AStyle := dmErrorReportingReport.cxRed;
  if (ARecord.Values[tvCompanyErrorsStage.Index] = ' 2 - Incomplete Sub-Department Assignments (Day 2)') AND (ARecord.Values[tvCompanyErrorsLoginDate.Index] <= sTwo) then AStyle := dmErrorReportingReport.cxRed;
  if (ARecord.Values[tvCompanyErrorsStage.Index] = ' 3 - Incomplete Review and Cause Identification (Day 3)') AND (ARecord.Values[tvCompanyErrorsLoginDate.Index] <= sThree) then AStyle := dmErrorReportingReport.cxRed;
  if (ARecord.Values[tvCompanyErrorsStage.Index] = ' 4 - Incomplete Building Awareness (Day 4)') AND (ARecord.Values[tvCompanyErrorsLoginDate.Index] <= sFour) then AStyle := dmErrorReportingReport.cxRed;
end;

// show job related documents
procedure TfrmErrorReportingReport.DataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
//  iCompare: Integer;
begin
  inherited;
    //group by week
  if (TcxGridDBTableView(lvCompanyErrors.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvCompanyErrors.GridView).Items[AItemIndex].Tag = cGroupByWeek){2} and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvCompanyErrors.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else if (TcxGridDBTableView(lvCompanyErrors.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvCompanyErrors.GridView).Items[AItemIndex].Tag = cGroupByMonth{3}) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvCompanyErrors.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else if (TcxGridDBTableView(lvCompanyErrors.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvCompanyErrors.GridView).Items[AItemIndex].Tag = cGroupByQuarter{4}) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvCompanyErrors.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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
  else if (TcxGridDBTableView(lvCompanyErrors.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvCompanyErrors.GridView).Items[AItemIndex].Tag = cGroupByYear{5}) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvCompanyErrors.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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
  end
  else
    if VarType(V2) = varNull then
      Compare := -1
    else
      Compare := VarCompare(V1, V2);
end;

procedure TfrmErrorReportingReport.btnExportClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do
  begin
    if Execute  then
      ExportGridToExcel(SaveDialog1.FileName, grdCompanyErrors, False, True, True, 'xls');
  end;
end;

procedure TfrmErrorReportingReport.btnConfigureReportClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.ShowCustomizeDlg;
end;

procedure TfrmErrorReportingReport.btnPageSetupClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.PageSetup(nil);
end;

procedure TfrmErrorReportingReport.btnPreviewClick(Sender: TObject);
begin
  inherited;
  SetReportName;
  dxComponentPrinter1.Preview(True,nil);
end;

procedure TfrmErrorReportingReport.btnPrintClick(Sender: TObject);
begin
  inherited;
  SetReportName;
  dxComponentPrinter1.Print(True, nil, nil);
end;

// sets report name based on current view
procedure TfrmErrorReportingReport.SetReportName;
var
  sText : String;
begin
  sText := 'Process Improvement - ';

  if cxTabControl1.TabIndex = 0 then
     dxComponentPrinter1.CurrentLink.ReportTitle.Text := sText + cxTabControl1.Tabs[0].Caption
  else if cxTabControl1.TabIndex = 1 then
    dxComponentPrinter1.CurrentLink.ReportTitle.Text := sText + cxTabControl1.Tabs[1].Caption
  else if cxTabControl1.TabIndex = 2 then
    dxComponentPrinter1.CurrentLink.ReportTitle.Text := sText + cxTabControl1.Tabs[2].Caption
  else if cxTabControl1.TabIndex = 3 then
     dxComponentPrinter1.CurrentLink.ReportTitle.Text := sText + cxTabControl1.Tabs[3].Caption
  else if cxTabControl1.TabIndex = 4 then
     dxComponentPrinter1.CurrentLink.ReportTitle.Text := sText + cxTabControl1.Tabs[4].Caption
  else if cxTabControl1.TabIndex = 5 then
    dxComponentPrinter1.CurrentLink.ReportTitle.Text := sText + cxTabControl1.Tabs[5].Caption
  else if cxTabControl1.TabIndex = 6 then
    dxComponentPrinter1.CurrentLink.ReportTitle.Text := sText + cxTabControl1.Tabs[6].Caption;
end;

// custom calculate group and footer summaries
procedure TfrmErrorReportingReport.tvCompanyErrorsDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
  // calc footer summaries
  procedure CalcFooterSummary;
  var
    V1, V2, AResult: Variant;
    ColCabCost, ColCompCost, ColFactor: TcxGridColumn;
    ASummary: TcxDataSummary;
  begin
    ASummary := lvCompanyErrors.GridView.DataController.Summary;

    V1 := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColCabCost)];
    V2 := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColCompCost)];

    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then begin
      AResult := 0;
      if (V2 > 0) then
        AResult :=   Round((V1 / V2) * 100)/100;  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFactor)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFactor)] := strToFloat('0.0');
  end;
  // calc group summaries
  procedure CalcGropSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
        if lvCompanyErrors.GridView = tvCompanyErrors then Result := tvCompanyErrors.DataController.Groups end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V1, V2, AResult: Variant;
      ASummaryItems: TcxDataSummaryItems;
      ColCabCost, ColCompCost, ColFactor: TcxGridColumn;
    begin
      // current week view

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,
        ASummaryItems.IndexOfItemLink(colCabCost)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,
        ASummaryItems.IndexOfItemLink(colCompCost)];
      AResult := 0;
      if (V2 > 0) then
        AResult := (Round((V1 / V2) * 100))/100;
      ASender.GroupSummaryValues[ADataGroupIndex,
        ASummaryItems.IndexOfItemLink(ColFactor)] := AResult;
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

// retrieve filename
procedure TfrmErrorReportingReport.tvCompanyErrorsLinkToPDFGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  inherited;
  if AText <> NULL then AText := ExtractFilename(AText);
end;

procedure TfrmErrorReportingReport.btnDateRangeClick(Sender: TObject);
begin
  inherited;
    Screen.Cursor := crSQLWait;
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
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmErrorReportingReport.btnRefreshGridClick(Sender: TObject);
begin
  inherited;
  cxTabControl1Change(self);
end;

procedure TfrmErrorReportingReport.btnResetGridClick(Sender: TObject);
begin
  inherited;
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  LoadGridFromRegistry(TcxGridDBTableView(lvCompanyErrors.GridView));
  btnRefreshGrid.Click;
end;

// return the quarter a date is in
function TfrmErrorReportingReport.GetDateQuarterValue(ADate: TDateTime): String;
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

// return starting month of quarter
function TfrmErrorReportingReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
var
  iMonth: Integer;
begin
  Result := 0;
  iMonth := dxGetDateElement(ADate, demonth);
  if (iMonth >= 1) and (iMonth <= 3 ) then
    Result := 1
  else if (iMonth >= 4) and (iMonth <= 6) then
    Result := 4
  else if (iMonth >= 7) and (iMonth <= 9) then
    Result := 7
  else if (iMonth >= 10) and (iMonth <= 12) then
    Result := 10
  {Result := dxGetDateElement(ADate, deMonth) div 4 * 3 + 1;}
end;

// return a dates ending quarter date
function TfrmErrorReportingReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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

procedure TfrmErrorReportingReport.btnPrePaidClick(Sender: TObject);
var
  WeekBeginning, WeekEnding,dtStartTime, dtStopTime: TDateTime;
  i, j: Integer;
  sSQL: String;
begin
  inherited;

  Screen.Cursor := crSQLWait;
  sSQL := 'SELECT * ';

  {$region 'Tab 0 - Current Week'}
  if cxTabControl1.TabIndex = 0 then
  begin
    AppLog.Msg := ' ENTER cxTabControl1.TabIndex = 0 CurrentWeekGridView';
    dtStartTime := Time;
    ShowStatusMsg('Loading grid...');
    WeekBeginning := (DateOf(Now));  // date in this week
    WeekEnding    := (DateOf(Now));  //       "
    i:= 0;
    j:= 0;
    //move forward to sunday
    while DayOfTheWeek(WeekEnding + i ) <> 7 do inc(i);
    //move backward to last sunday.
    while DayOfTheWeek(WeekBeginning - j) <> 7 do Inc(j);

    // execute query
    with qryAllErrors do
    begin
      Close;
      SQL.Clear;
      SQL.Add(sSQL); // basic select
      SQL.ADD('FROM CompanyErrorsViewNEW');
      SQL.Add(' WHERE ((ErrorEntryCompleteDate >= ''' + DateToStr(WeekBeginning -j) + ''') ');
      SQL.Add(' AND    (ErrorEntryCompleteDate <= ''' + DateToStr(WeekEnding + i )  + ''')) ');
      Open;
    end;
    // custom settings
    tvCompanyErrorsLoginDate.Tag := 0;
    tvCompanyErrorsLoginDate.GroupIndex := -1;
    tvCompanyErrorsErrorCost.SortIndex  := 0;
    tvCompanyErrorsErrorCost.SortOrder  := TcxDataSortOrder.soDescending;
    // display grid
    lvCompanyErrors.GridView := tvCompanyErrors;
    AppLog.Msg := ' EXIT cxTabControl1.TabIndex = 0 CurrentWeekGridView';
  end // end current week view
  {$endregion}
  else
  {$region 'Tab 1 - Last Week'}
  if cxTabControl1.TabIndex = 1 then
  begin
    AppLog.Msg := ' ENTER cxTabControl1.TabIndex = 1 LastWeekGridView';
    dtStartTime := Time;
    ShowStatusMsg('Loading grid...');
    WeekBeginning := (DateOf(Now - 7));   // somewhere in last week.
    WeekEnding    := (DateOf(Now - 7));   //           "
    i:= 0;
    j:= 0;
    //move forward to sunday
    while DayOfTheWeek(WeekEnding + i ) <> 7 do inc(i); //move forward to sunday
    //move backward to last sunday.
    while DayOfTheWeek(WeekBeginning - j) <> 7 do Inc(j); //move backward to sunday.

    // execute query
    with qryAllErrors do
    begin
      Close;
      SQL.Clear;
      SQL.Add(sSQL); // basic select statement
      SQL.ADD('FROM CompanyErrorsViewNEW');
      SQL.Add(' WHERE  ((ErrorEntryCompleteDate >= ''' + DateToStr(WeekBeginning -j) + ''') ');// +
      SQL.Add(' AND    (ErrorEntryCompleteDate <= ''' + DateToStr(WeekEnding + i )  + ''')) ');// +
      Open;
    end;
    // custom settings
    tvCompanyErrorsLoginDate.Tag             := 0;
    tvCompanyErrorsLoginDate.GroupIndex      := -1;
    tvCompanyErrorsErrorCost.SortIndex       := 0;
    tvCompanyErrorsErrorCost.SortOrder       := TcxDataSortOrder.soDescending;
    // display grid
    lvCompanyErrors.GridView := tvCompanyErrors;
    AppLog.Msg := ' EXIT cxTabControl1.TabIndex = 1 LastWeekGridView';
  end // end last week view
  {$endregion}
  else
  {$region 'Tab 2 thru 7 - By Week/Month/Quarter/Year/Dept'}

  if (cxTabControl1.TabIndex >= 2) and (cxTabControl1.TabIndex <= 7) then
  begin
    AppLog.Msg := ' ENTER cxTabControl1.TabIndex = ' + IntToStr(cxTabControl1.TabIndex) + ' DateRange View';
    dtStartTime := Time;
    ShowStatusMsg('Loading grid...');
    btnDateRange.Enabled := True;
    // defaults
    tvCompanyErrorsLoginDate.GroupIndex := 0;
    tvCompanyErrorsMainDepartment.GroupIndex := 1;
    tvCompanyErrorsMainItem.GroupIndex := -1;
    tvCompanyErrorsStage.GroupIndex := -1;
    tvCompanyErrorsVendorName.GroupIndex := -1;
    tvCompanyErrorsErrorCost.SortIndex := -1;

    if cxTabControl1.TabIndex = 2 then
      tvCompanyErrorsErrorEntryCompleteDate.Tag := cGroupByWeek
    else
    if cxTabControl1.TabIndex = 3 then
      tvCompanyErrorsErrorEntryCompleteDate.Tag := cGroupByMonth
    else
    if cxTabControl1.TabIndex = 4 then
      tvCompanyErrorsLoginDate.Tag := cGroupByQuarter
    else
    if cxTabControl1.TabIndex = 5 then
      tvCompanyErrorsLoginDate.Tag := cGroupByYear
    else
    if cxTabControl1.TabIndex = 6 then
    begin
      tvCompanyErrorsMainDepartment.Tag := cGroupByDepartment;
      tvCompanyErrorsLoginDate.GroupIndex := -1;
    end
    else
    if cxTabControl1.TabIndex = 7 then
    begin
      tvCompanyErrorsStage.Visible := False;
      tvCompanyErrorsStage.Tag := cGroupByProcess;
      tvCompanyErrorsLoginDate.GroupIndex := -1;
      tvCompanyErrorsMainDepartment.GroupIndex := -1;
      tvCompanyErrorsStage.GroupIndex := 1;

      with qryAllErrors do
      begin
        Close;
        SQL.Clear;
        SQL.Add(
          'SELECT ErrorID, Jobnum, Part, Wonum, LoginDate, LoginBy '+
          '  ,MainDept, MainItem, SpecificItem, MainError, ErrorCost '+
          '  ,Quantity, UnitOfMeasure, ErrorDocLink, ErrorComments '+
          '  ,ActionTaken, TheStoryComments, RootCauseComments, SubDept '+
          '  ,SpecificError, CauseOfError, RptdByDept, RptdBySubDept '+
          '  ,DeptComments, Manager, ErrorEntryCompleteDate '+
          '  ,ErrorEntryCompletedBy, SubDeptCompleteDate, ReviewCompleteDate '+
          '  ,ReviewCompletedBy, SolutionsAcceptedDate, SolutionsAcceptedBy '+
          '  ,ErrorCompleteDate, ErrorCompletedBy, ErrorCompleted '+
          '  ,LastChangeDate, LastChangeBy, pcJobDataID, Contractor '+
          '  ,sales_initial, job_location, job_name, VendorName '+
          '  ,VendorCommonCause, WorkorderDocLink, GreenfolderDocLink '+
          '  ,JobsDocLink, AwarenessCompleteBy, AwarnessCompleteDate '+
          '  ,DeleteDate, woRegion, woClass, TeamSuggestion, ShopIncomplete '+
          '  ,ShippedIncomplete, Department, ErrorComments, TaskName, OWNER '+
          '  ,Mfg_Start, Reassigned, Committed_Delivery_Date, SlsAdmin '+
          '  ,SlsMaterials, SlsSubTot, MfgAdmin, MfgMaterials, MfgLabor '+
          '  ,MfgFinish, MfgSubTot, OSAdmin, OSMaterials, OSLabor, OSFinish '+
          '  ,OSDelivery, OSInstall, OSSubTot, ErrorTotal, LastUpdate, LastUpdateBy '+
          '  ,CASE '+
          '    WHEN (Reassigned IS NOT NULL) THEN 0 '+
          '    WHEN (ErrorEntryCompleteDate IS NULL) '+
          '      AND (SubDeptCompleteDate IS NULL) '+
          '      AND (ReviewCompleteDate IS NULL) '+
          '      AND (AwarnessCompleteDate IS NULL) '+
          '      AND (Reassigned IS NULL) THEN 1 '+
          '    WHEN (ErrorEntryCompleteDate IS NOT NULL) '+
          '      AND (SubDeptCompleteDate IS NULL) '+
          '      AND (ReviewCompleteDate IS NULL) '+
          '      AND (AwarnessCompleteDate IS NULL) '+
          '      AND (Reassigned IS NULL) THEN 2 '+
          '    WHEN (ErrorEntryCompleteDate IS NOT NULL) '+
          '      AND (SubDeptCompleteDate IS NOT NULL) '+
          '      AND (ReviewCompleteDate IS NULL) '+
          '      AND (AwarnessCompleteDate IS NULL) '+
          '      AND (Reassigned IS NULL) THEN 3 '+
          '    WHEN (SubDept NOT LIKE ''PrePaid'') '+
          '      AND (ErrorEntryCompleteDate IS NOT NULL) '+
          '      AND (SubDeptCompleteDate IS NOT NULL) '+
          '      AND (ReviewCompleteDate IS NOT NULL) '+
          '      AND (AwarnessCompleteDate IS NULL) '+
          '      AND (Reassigned IS NULL) THEN 4 '+
          '    WHEN (ErrorEntryCompleteDate IS NOT NULL) '+
          '      AND (SubDeptCompleteDate IS NOT NULL) '+
          '      AND (ReviewCompleteDate IS NOT NULL) '+
          '      AND (AwarnessCompleteDate IS NOT NULL) '+
          '      AND (Reassigned IS NULL) THEN 5 '+
          '   END AS Stage '+
          'FROM CompanyErrors_ProcessView ');
        Open;
      end;
    end
    else
    if (cxTabControl1.TabIndex >= 2) and (cxTabControl1.TabIndex <= 6) then
    begin
      with qryAllErrors do
      begin
        Close;
        SQL.Clear;
        SQL.ADD(
          'SELECT * '+
          'FROM CompanyErrorsViewNEW '+
          'WHERE  ((LoginDate >= ''' + DateToStr(YearBeginning) + ''') '+
          '  AND  (LoginDate <= ''' + DateToStr(YearEnding)  + ''')) ');
        Open;
      end;
    end;
    lvCompanyErrors.GridView := tvCompanyErrors;
    AppLog.Msg := ' EXIT cxTabControl1.TabIndex = ' + IntToStr(cxTabControl1.TabIndex) + ' DateRange View';
  end;
  {$endregion}
  dtStopTime := Time;
  ShowStatusMsg('View generated in ' + FormatDateTime('s.z', dtStopTime - dtStartTime) + ' seconds.');
  Screen.Cursor := crDefault;
  AppLog.Msg := 'EXIT frmCompanyErrors.cxTabControl1Change()';
end;

end.
