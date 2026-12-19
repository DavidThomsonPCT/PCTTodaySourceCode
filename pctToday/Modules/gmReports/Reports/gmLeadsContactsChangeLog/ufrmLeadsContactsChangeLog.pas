unit ufrmLeadsContactsChangeLog;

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
  dxPScxExtEditorProducers, dxBarBuiltInMenu, dxPSPrVwAdv, dxPSPrVwRibbon,
  Vcl.AppEvnts;

type
  TfrmLeadsContactsChangeLog = class(TPCTSecureForm)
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
    cxGrid: TcxGrid;
    gvYearToDate: TcxGridDBTableView;
    Level1: TcxGridLevel;
    About1: TMenuItem;
    ToolButton5: TToolButton;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    cxLookAndFeelController1: TcxLookAndFeelController;
    gvYearToDateID: TcxGridDBColumn;
    gvYearToDateContactID: TcxGridDBColumn;
    gvYearToDateCompany_Name: TcxGridDBColumn;
    gvYearToDateSalutation: TcxGridDBColumn;
    gvYearToDateFirst_Name: TcxGridDBColumn;
    gvYearToDateLast_Name: TcxGridDBColumn;
    gvYearToDateTitle: TcxGridDBColumn;
    gvYearToDatePhone: TcxGridDBColumn;
    gvYearToDatePhone_ext: TcxGridDBColumn;
    gvYearToDateCell: TcxGridDBColumn;
    gvYearToDateHomePhone: TcxGridDBColumn;
    gvYearToDateFax: TcxGridDBColumn;
    gvYearToDateEmail: TcxGridDBColumn;
    gvYearToDateStreet_Number: TcxGridDBColumn;
    gvYearToDateStreet_Name: TcxGridDBColumn;
    gvYearToDateCity: TcxGridDBColumn;
    gvYearToDateZip: TcxGridDBColumn;
    gvYearToDateTrade: TcxGridDBColumn;
    gvYearToDateAssigned_Sales_Person: TcxGridDBColumn;
    gvYearToDateMailing_Other: TcxGridDBColumn;
    gvYearToDateCalendar_Mailing_List: TcxGridDBColumn;
    gvYearToDateQrt_News_Letter: TcxGridDBColumn;
    gvYearToDateLogin_Date: TcxGridDBColumn;
    gvYearToDateLogin_By: TcxGridDBColumn;
    gvYearToDateAddress2: TcxGridDBColumn;
    gvYearToDateNextFollowUp: TcxGridDBColumn;
    gvYearToDateState: TcxGridDBColumn;
    gvYearToDateComments: TcxGridDBColumn;
    gvYearToDateContact_Type: TcxGridDBColumn;
    gvYearToDateLead_Number: TcxGridDBColumn;
    gvYearToDateJob_Number: TcxGridDBColumn;
    gvYearToDateAddReturnDate: TcxGridDBColumn;
    gvYearToDateAddFixDate: TcxGridDBColumn;
    gvYearToDateCloseDate: TcxGridDBColumn;
    gvYearToDateCloseMemo: TcxGridDBColumn;
    gvYearToDateCloseBy: TcxGridDBColumn;
    gvYearToDateWebUserID: TcxGridDBColumn;
    gvYearToDateWebPassword: TcxGridDBColumn;
    gvYearToDateWebSecurityLevel: TcxGridDBColumn;
    gvYearToDateLast_Update_On: TcxGridDBColumn;
    gvYearToDateLast_Update_By: TcxGridDBColumn;
    gvYearToDateVerified_Date: TcxGridDBColumn;
    gvYearToDateVerified_By: TcxGridDBColumn;
    gvYearToDateLinked: TcxGridDBColumn;
    gvYearToDateLinkID: TcxGridDBColumn;
    gvYearToDateLinked_Date: TcxGridDBColumn;
    gvYearToDateLinked_By: TcxGridDBColumn;
    gvYearToDateOther_Phone: TcxGridDBColumn;
    gvYearToDateOther_Phone_Type: TcxGridDBColumn;
    gvYearToDateBest_Contact_Time: TcxGridDBColumn;
    gvYearToDateAlternate_Email: TcxGridDBColumn;
    gvYearToDateLinkedIn: TcxGridDBColumn;
    gvYearToDateCompany_Primary_Address: TcxGridDBColumn;
    gvYearToDateContact_Primary_Address: TcxGridDBColumn;
    gvYearToDatePrimaryPhone: TcxGridDBColumn;
    gvYearToDateUnsubscribe_Primary: TcxGridDBColumn;
    gvYearToDateUnsubscribe_Alternate: TcxGridDBColumn;
    gvYearToDateQuarterlyNewsletters: TcxGridDBColumn;
    gvYearToDateYearlyCalendar: TcxGridDBColumn;
    gvYearToDateBiWeeklyEPhoto: TcxGridDBColumn;
    gvYearToDateStandardPacket: TcxGridDBColumn;
    gvYearToDateWebsiteUpdates: TcxGridDBColumn;
    gvYearToDateIdeaBook: TcxGridDBColumn;
    gvYearToDateEMarketing: TcxGridDBColumn;
    gvYearToDatePromotions: TcxGridDBColumn;
    gvYearToDateStage: TcxGridDBColumn;
    gvYearToDateLastSent: TcxGridDBColumn;
    gvYearToDateLastSentBy: TcxGridDBColumn;
    gvYearToDateAssignPD: TcxGridDBColumn;
    gvYearToDateContractorID: TcxGridDBColumn;
    gvYearToDateName: TcxGridDBColumn;
    gvYearToDateVendorID: TcxGridDBColumn;
    gvYearToDateCompanyName: TcxGridDBColumn;
    gvYearToDateJobNumber: TcxGridDBColumn;
    gvYearToDateChangeType: TcxGridDBColumn;
    gvYearToDateChangeDate: TcxGridDBColumn;
    gvYearToDateChangeBy: TcxGridDBColumn;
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
    procedure gvYearToDateCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure grdFinalizedSalesReportYearToDatePercentOfTotal_FinalizedAmountGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord; var AText: String);
    procedure gvYearToDateCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure gvYearToDateOldReadyDateGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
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
  frmLeadsContactsChangeLog: TfrmLeadsContactsChangeLog;

const
  // grouping constants
  cGroupByWeek    = 2;
  cGroupByMonth   = 3;
  cGroupByQuarter = 4;
  cGroupByYear    = 5;
  cSQL =
   {$region 'tChangeLog_LeadsContacts'}
    'SELECT CL.ID '+
    '      ,CL.ContactID '+
    '      ,CL.Company_Name '+
    '      ,CL.Salutation '+
    '      ,CL.First_Name '+
    '      ,CL.Last_Name '+
    '      ,CL.Title '+
    '      ,CL.Phone '+
    '      ,CL.Phone_ext '+
    '      ,CL.Cell '+
    '      ,CL.HomePhone '+
    '      ,CL.Fax '+
    '      ,CL.Email '+
    '      ,CL.Street_Number '+
    '      ,CL.Street_Name '+
    '      ,CL.City '+
    '      ,CL.Zip '+
    '      ,CL.Trade '+
    '      ,CL.Assigned_Sales_Person '+
    '      ,CL.Mailing_Other '+
    '      ,CL.Calendar_Mailing_List '+
    '      ,CL.Qrt_News_Letter '+
    '      ,CL.Login_Date '+
    '      ,CL.Login_By '+
    '      ,CL.Address2 '+
    '      ,CL.NextFollowUp '+
    '      ,CL.State '+
    '      ,CL.Comments '+
    '      ,CL.Contact_Type '+
    '      ,CL.Lead_Number '+
    '      ,CL.Job_Number '+
    '      ,CL.AddReturnDate '+
    '      ,CL.AddFixDate '+
    '      ,CL.CloseDate '+
    '      ,CL.CloseMemo '+
    '      ,CL.CloseBy '+
    '      ,CL.WebUserID '+
    '      ,CL.WebPassword '+
    '      ,CL.WebSecurityLevel '+
    '      ,CL.Last_Update_On '+
    '      ,CL.Last_Update_By '+
    '      ,CL.Verified_Date '+
    '      ,CL.Verified_By '+
    '      ,CL.Linked '+
    '      ,CL.LinkID '+
    '      ,CL.Linked_Date '+
    '      ,CL.Linked_By '+
    '      ,CL.Other_Phone '+
    '      ,CL.Other_Phone_Type '+
    '      ,CL.Best_Contact_Time '+
    '      ,CL.Alternate_Email '+
    '      ,CL.LinkedIn '+
    '      ,CL.Company_Primary_Address '+
    '      ,CL.Contact_Primary_Address '+
    '      ,CL.PrimaryPhone '+
    '      ,CL.Unsubscribe_Primary '+
    '      ,CL.Unsubscribe_Alternate '+
    '      ,CL.QuarterlyNewsletters '+
    '      ,CL.YearlyCalendar '+
    '      ,CL.BiWeeklyEPhoto '+
    '      ,CL.StandardPacket '+
    '      ,CL.WebsiteUpdates '+
    '      ,CL.IdeaBook '+
    '      ,CL.EMarketing '+
    '      ,CL.Promotions '+
    '      ,CL.Stage '+
    '      ,CL.LastSent '+
    '      ,CL.LastSentBy '+
    '      ,CL.AssignPD '+
    '      ,CL.ContractorID '+
    '      ,C.Name '+
    '      ,CL.VendorID '+
    '      ,V.CompanyName '+
    '      ,CL.JobNumber '+
    '      ,CL.ChangeType '+
    '      ,CL.ChangeDate '+
    '      ,CL.ChangeBy '+
    '  FROM tChangeLog_LeadsContacts CL '+
    '  LEFT OUTER JOIN Contractor C ON C.ID = CL.ContractorID '+
    '  LEFT OUTER JOIN Vendor V ON V.VendorID = CL.VendorID ';
    {$endregion}

implementation

uses
  StrUtils, ufrmDateRange, uSaveGrid, uGridOperations,
  udmLeadsContactsChangeLog, ufrmAbout, uVersioning;

{$R *.dfm}

procedure TfrmLeadsContactsChangeLog.FormCreate(Sender: TObject);
begin
  FormRev := '1.0i';
  inherited;
  WindowState := wsMaximized;
end;

procedure TfrmLeadsContactsChangeLog.FormShow(Sender: TObject);
var I: Integer; sSql1 : String;
begin
  inherited;
  AppLog.Msg := 'ENTER frmCommittedDeliveryChangeLog.FormShow()';

  for I := 0 to ComponentCount - 1 do
  begin
    if Components[I] is TcxGridDBTableView then
      SaveGridToRegistry(TcxGridDBTableView(Components[I]));
  end;

  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(Now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));

  cxTabControl1Change(self);
end;

procedure TfrmLeadsContactsChangeLog.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
  i: Integer;
  j: Integer;
  sSQLString: String;
begin
  inherited;
  try
    btnDateRange.Enabled:= False;
    screen.Cursor:= crSQLWait;
    Level1.GridView:= gvYearToDate;

    // current week
    if (cxtabControl1.TabIndex = 0) then
    begin
      gvYearToDateChangeDate.DateTimeGrouping := dtgbyDate;
      gvYearToDateChangeDate.Tag := 0;
      gvYearToDateChangeDate.GroupIndex := 1;
      //Set Week variable equal to beginning and ending dates of week
      WeekBeginning := StartOfTheWeek(DateOf(Now));
      WeekEnding    := EndOfTheWeek(DateOf(Now));
      with dmLeadsContactsChangeLog.qryReport do
      begin
        Close;
        SQL.Clear;
        sSqlString :=
          cSQL+' WHERE (CL.ChangeDate >= ''' + DateToStr(WeekBeginning) + ''') ' +
              '   AND (CL.ChangeDate <= ''' + DateToStr(WeekEnding)    + ''') '+
              ' ORDER BY CL.ChangeDate ';
        SQL.Add(sSQLString);
        Open;
      end;
     lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
    end
    //  last week
    else
    if (cxtabControl1.TabIndex = 1) then
    begin
      gvYearToDateChangeDate.DateTimeGrouping := dtgbyDate;
      gvYearToDateChangeDate.Tag := 0;
      gvYearToDateChangeDate.GroupIndex := 1;
      //Set Week variable equal to beginning and ending dates of week
      WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
      WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);
      with dmLeadsContactsChangeLog.qryReport do
      begin
        Close;
        SQL.Clear;
        sSqlString :=
          cSQL+' WHERE (CL.ChangeDate >= ''' + DateToStr(WeekBeginning) + ''') ' +
               '   AND (CL.ChangeDate <= ''' + DateToStr(WeekEnding)    + ''') ' +
               ' ORDER BY CL.ChangeDate ';
        SQL.Add(sSQLString);
        Open;
      end;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
    end
    // Date Range / Market views
    else
    if (cxTabControl1.TabIndex >= 2) or (cxTabControl1.TabIndex <= 5) then
    begin  //Finalized by Year
      btnDateRange.Enabled:= True;
      gvYearToDateChangeDate.DateTimeGrouping := dtgbyDateAndTime;
      gvYearToDateChangeDate.GroupIndex := 0;
      with dmLeadsContactsChangeLog.qryReport do begin
        Close;
        SQL.Clear;
        sSQLString :=
                cSQL +
                ' WHERE (CL.ChangeDate >= ''' + DateTimeToStr(YearBeginning) + ''') '+
                '  AND (CL.ChangeDate <= ''' + DateTimeToStr(YearEnding) + ''') ' +
                ' ORDER BY CL.ChangeDate ';
        SQL.Add(sSQLString);
        Open;
      end;
      // group by week
      if cxTabControl1.TabIndex = 2 then
        gvYearToDateChangeDate.Tag := cGroupByWeek
      // group by month
      else if cxTabControl1.TabIndex = 3 then
        gvYearToDateChangeDate.Tag := cGroupByMonth
      // group by quarter
      else if cxTabControl1.TabIndex = 4 then
        gvYearToDateChangeDate.Tag := cGroupByQuarter
      // group by year
      else if cxTabControl1.TabIndex = 5 then
        gvYearToDateChangeDate.Tag := cGroupByYear
      end;
      btnCollapseAll.Click;
  finally
    screen.Cursor:= crDefault;
  end;  // try/finally
end;

procedure TfrmLeadsContactsChangeLog.btnExportClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xlsx)|*.XLSX';
    if Execute  then
      ExportGridToExcel(SaveDialog1.FileName, cxGrid, False, True, True, 'xlsx');
  end;
end;

procedure TfrmLeadsContactsChangeLog.btnRefreshClick(Sender: TObject);
begin
  inherited;
  cxTabControl1Change(self);
end;

procedure TfrmLeadsContactsChangeLog.btnResetFiltersClick(Sender: TObject);
begin
  inherited;
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  LoadGridFromRegistry(TcxGridDBTableView(Level1.GridView));
  btnRefresh.Click;
end;

procedure TfrmLeadsContactsChangeLog.btnPrintClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.Print(True, nil, nil);
end;

procedure TfrmLeadsContactsChangeLog.btnPreviewClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.Preview(True,nil);
end;

procedure TfrmLeadsContactsChangeLog.btnConfigureReportClick(
  Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.ShowCustomizeDlg;
end;

procedure TfrmLeadsContactsChangeLog.btnPageSetupClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.PageSetup(nil);
end;

procedure TfrmLeadsContactsChangeLog.btnCollapseAllClick(Sender: TObject);
begin
  inherited;
  TcxGridDBTableView(Level1.GridView).ViewData.Collapse(True);
end;

procedure TfrmLeadsContactsChangeLog.btnExpandAllClick(Sender: TObject);
begin
  inherited;
  TcxGridDBTableView(Level1.GridView).ViewData.Expand(True);
end;

// custom compare for  mo/ qtr/ yr
procedure TfrmLeadsContactsChangeLog.grdFinalizedSalesReportYearToDateDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;

  //group by week
  if (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Tag = cGroupByWeek) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
        (VarType(V1) = VarType(V2)) and
          (VarType(V1) = varDate) and
            (TcxGridDBTableView(Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
        (VarType(V1) = VarType(V2)) and
          (VarType(V1) = varDate) and
            (TcxGridDBTableView(Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    Compare := VarCompare(StartDateOfQuarter(V1), StartDateOfQuarter(V2));
  end
  //group by year
  else
  if (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(Level1.GridView).Items[AItemIndex].Tag = cGroupByYear) and
        (VarType(V1) = VarType(V2)) and
          (VarType(V1) = varDate) and (TcxGridDBTableView(Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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
procedure TfrmLeadsContactsChangeLog.gvYearToDateCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(Level1.GridView).ItemCount - 1 do
  begin   // Iterate
    // by week tag = 2
    if (Pos(TcxGridDBTableView(Level1.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
         (TcxGridDBTableView(Level1.GridView).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end
    // by month tag = 3
    else
    if (Pos(TcxGridDBTableView(Level1.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
        (TcxGridDBTableView(Level1.GridView).Items[I].Tag = cGroupByMonth) then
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
    if (Pos(TcxGridDBTableView(Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
        (TcxGridDBTableView(Level1.GridView).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=5
    else
    if (Pos(TcxGridDBTableView(Level1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
        (TcxGridDBTableView(Level1.GridView).Items[I].Tag = cGroupByYear) then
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

function TfrmLeadsContactsChangeLog.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue)  then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmLeadsContactsChangeLog.gvYearToDateOldReadyDateGetDisplayText(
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
procedure TfrmLeadsContactsChangeLog.grdFinalizedSalesReportYearToDatePercentOfTotal_FinalizedAmountGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: String);
begin
  inherited;
  AText:= StringReplace(AText, '$', '', [rfReplaceAll]);
  if AText <> '' then
    AText:= LeftStr(AText, Pos('.', AText) + 4) + '%';
end;

// implement a date range
procedure TfrmLeadsContactsChangeLog.btnDateRangeClick(Sender: TObject);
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
procedure TfrmLeadsContactsChangeLog.gvYearToDateCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

// return the quarter a date is in
function TfrmLeadsContactsChangeLog.GetDateQuarterValue(ADate: TDateTime): String;
var
  sqtr, sYr: string;
  i, iQtr: integer;
begin
//   i := GetDateElement(Adate, deMonth) div 4 + 1;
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

// return starting month of quarter
function TfrmLeadsContactsChangeLog.StartMonthOfQuarter(const ADate: TDateTime): Integer;
var
  iMonth: Integer;
begin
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

// return a dates starting quarter date
function TfrmLeadsContactsChangeLog.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear), StartMonthOfQuarter(Adate), 1);
end;

// return a dates ending quarter date
function TfrmLeadsContactsChangeLog.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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
