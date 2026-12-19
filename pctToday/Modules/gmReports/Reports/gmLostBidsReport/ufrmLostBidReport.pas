unit ufrmLostBidReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore,
  dxSkinscxPCPainter, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxDBLookupComboBox,
  cxCalendar, cxCurrencyEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSCore, dxPScxCommon, cxGridCustomPopupMenu,
  cxGridPopupMenu, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxControls, cxGridCustomView, cxGrid, cxPC,
  cxContainer, cxLabel, PCTExpandAll, PCTCollapseAll, PCTPageSetup,
  PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton, ToolWin, cxVariants,
  cxDateUtils, DateUtils, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxScrollbarAnnotations,
  cxHyperLinkEdit, cxImageComboBox, dxBarBuiltInMenu, dxPSPrVwAdv,
  dxPSPrVwRibbon, Vcl.AppEvnts;

type
  TfrmLostBidReport = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    PCTRefreshButton1: TPCTRefreshButton;
    Separator1: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    Separator2: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    Separator3: TToolButton;
    btnDateRange: TToolButton;
    lblDateRange: TcxLabel;
    cxTabControl1: TcxTabControl;
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter1: TdxComponentPrinter;
    btnExport: TToolButton;
    SaveDialog1: TSaveDialog;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton1: TToolButton;
    dxComponentPrinter1Link1: TdxGridReportLink;
    grdLostBidReport: TcxGrid;
    grdLostBidReportYearToDate: TcxGridDBTableView;
    grdLostBidReportYearToDateJobNum: TcxGridDBColumn;
    grdLostBidReportYearToDatePart: TcxGridDBColumn;
    grdLostBidReportYearToDateSales_Class: TcxGridDBColumn;
    grdLostBidReportYearToDateBidtype: TcxGridDBColumn;
    grdLostBidReportYearToDateContractor: TcxGridDBColumn;
    grdLostBidReportYearToDateBuyer: TcxGridDBColumn;
    grdLostBidReportYearToDateOwner: TcxGridDBColumn;
    grdLostBidReportYearToDateJob_Name: TcxGridDBColumn;
    grdLostBidReportYearToDatestreet_num: TcxGridDBColumn;
    grdLostBidReportYearToDatestreet_name: TcxGridDBColumn;
    grdLostBidReportYearToDateJob_Location: TcxGridDBColumn;
    grdLostBidReportYearToDateSales_Initial: TcxGridDBColumn;
    grdLostBidReportYearToDateDepartment: TcxGridDBColumn;
    grdLostBidReportYearToDateteam: TcxGridDBColumn;
    grdLostBidReportYearToDateTotalTimeOnJob: TcxGridDBColumn;
    grdLostBidReportYearToDateTotalTimeOnJobEng: TcxGridDBColumn;
    grdLostBidReportYearToDatebidlogtype: TcxGridDBColumn;
    grdLostBidReportYearToDatebidsubmitted: TcxGridDBColumn;
    grdLostBidReportYearToDatebidamount: TcxGridDBColumn;
    grdLostBidReportYearToDateLFbid: TcxGridDBColumn;
    grdLostBidReportYearToDateNumber_Of_Units: TcxGridDBColumn;
    grdLostBidReportYearToDatectJobID: TcxGridDBColumn;
    grdLostBidReportYearToDateApproved_Sales: TcxGridDBColumn;
    grdLostBidReportYearToDateSales_Amount: TcxGridDBColumn;
    grdLostBidReportYearToDateLF_SIZE: TcxGridDBColumn;
    grdLostBidReportYearToDateFinalized_Sales: TcxGridDBColumn;
    grdLostBidReportYearToDateFinalized_Sales_Amount: TcxGridDBColumn;
    grdLostBidReportYearToDateLF_Size_Final: TcxGridDBColumn;
    grdLostBidReportYearToDateFactor: TcxGridDBColumn;
    grdLostBidReportYearToDateJobMargin: TcxGridDBColumn;
    grdLostBidReportYearToDatebidresultdate: TcxGridDBColumn;
    grdLostBidReportYearToDatebidresult: TcxGridDBColumn;
    grdLostBidReportYearToDateClose_Detail_ID: TcxGridDBColumn;
    grdLostBidReportYearToDateawardedto: TcxGridDBColumn;
    grdLostBidReportYearToDateawardreason: TcxGridDBColumn;
    grdLostBidReportYearToDateStaticStatus: TcxGridDBColumn;
    grdLostBidReportYearToDateStaticStatusDetail: TcxGridDBColumn;
    grdLostBidReportYearToDateLost_Sales_Date: TcxGridDBColumn;
    grdLostBidReportYearToDateSite_Ready_Date: TcxGridDBColumn;
    grdLostBidReportYearToDateCity_Region: TcxGridDBColumn;
    grdLostBidReportYearToDateSub_Region: TcxGridDBColumn;
    grdLostBidReportYearToDateCounty: TcxGridDBColumn;
    grdLostBidReportYearToDateLead_Type: TcxGridDBColumn;
    grdLostBidReportYearToDatelead_category: TcxGridDBColumn;
    grdLostBidReportYearToDatelead_source: TcxGridDBColumn;
    grdLostBidReportYearToDatelead_provider: TcxGridDBColumn;
    grdLostBidReportYearToDateDeposit_Invoiced: TcxGridDBColumn;
    grdLostBidReportYearToDateDeposit_Received: TcxGridDBColumn;
    grdLostBidReportYearToDateCut_Job: TcxGridDBColumn;
    grdLostBidReportYearToDateShipped: TcxGridDBColumn;
    grdLostBidReportLevel1: TcxGridLevel;
    grdLostBidReportYearToDateZip: TcxGridDBColumn;
    grdLostBidReportYearToDateAcctStage: TcxGridDBColumn;
    grdLostBidReportYearToDateActive_Bid_Amount: TcxGridDBColumn;
    grdLostBidReportYearToDateActive_Sales_Amount: TcxGridDBColumn;
    grdLostBidReportYearToDateFirst_Finalized_Sale_DT: TcxGridDBColumn;
    grdLostBidReportYearToDateTotal_Bid_Amount: TcxGridDBColumn;
    grdLostBidReportYearToDateTotal_Sales_Amount: TcxGridDBColumn;
    grdLostBidReportYearToDateTotal_Finalized_Amount: TcxGridDBColumn;
    grdLostBidReportYearToDateStatus: TcxGridDBColumn;
    grdLostBidReportYearToDateLost_Bid_Status: TcxGridDBColumn;
    grdLostBidReportYearToDateLost_Bid_Stage: TcxGridDBColumn;
    grdLostBidReportYearToDateBidPerLF: TcxGridDBColumn;
    grdLostBidReportYearToDateJobStatus: TcxGridDBColumn;
    grdLostBidReportYearToDateShowroomLastVisit: TcxGridDBColumn;
    grdLostBidReportYearToDateCustomerJobStatus: TcxGridDBColumn;
    grdLostBidReportYearToDateJobFolderLink: TcxGridDBColumn;
    grdLostBidReportYearToDateBusinessFolderLink: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    grdLostBidReportYearToDateArchitectID: TcxGridDBColumn;
    grdLostBidReportYearToDateDesignerID: TcxGridDBColumn;
    grdLostBidReportYearToDateLostBidTimeonJob: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure btnDateRangeClick(Sender: TObject);
    procedure grdLostBidReportCurrentWeekCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure grdLostBidReportYearToDateCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure grdLostBidReportYearToDateDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure btnExportClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure grdLostBidReportYearToDateEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);

  private
    { Private declarations }
  public
    { Public declarations }
     YearBeginning, YearEnding: TDateTime;
  end;

const
  tagGroupByWeek  = 1;
  tagGroupByMonth = 2;
  tagGroupByQtr   = 3;
  tagGroupByYear  = 4;

var
  frmLostBidReport: TfrmLostBidReport;

implementation

uses udmLostBidReport, uGridOperations, ufrmDateRange, ufrmAbout, cxGridExportLink;

{$R *.dfm}


procedure TfrmLostBidReport.btnDateRangeClick(Sender: TObject);
begin
  inherited;
  try
    if frmDateRange = nil then
      Application.CreateForm(TfrmDateRange, frmDateRange);

    with frmDateRange do
    begin
      Top:= btnDateRange.Top + 20;
      Left:= btnDateRange.Left + btnDateRange.Width;
    end;    // with

    if frmDateRange.ShowModal = mrOK then
    begin
      YearBeginning := frmDateRange.edStartDate.Date;
      YearEnding    := frmDateRange.edEndDate.Date;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      cxTabControl1Change(cxTabControl1);
    end;
  finally
  	// free resources
    FreeAndNil(frmDateRange);
  end;  // try/finally
end;

procedure TfrmLostBidReport.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  Action := caFree;
end;

procedure TfrmLostBidReport.FormCreate(Sender: TObject);
begin
  FormRev := '1.0v';
  inherited;
  WindowState := wsMaximized;
end;

// show form
procedure TfrmLostBidReport.FormShow(Sender: TObject);
var
  I, iYear: Integer;
begin
  inherited;

  dmLostBidReport.qryBusiness.Open;
  dmLostBidReport.tblBidCloseDetail.Open;

  SaveGridToRegistry(grdLostBidReportYearToDate);

  iYear := YearOf(Now);
  YearBeginning := StrToDateTime('1/1/' + IntToStr(iYear));   //somewhere in last week.
  YearEnding    := StrToDateTime('12/31/' + IntToStr(iYear));

  cxTabControl1Change(self);
  dmLostBidReport.tblCloseDetail.Open;
  dmLostBidReport.tblRegion.Open;
  dmLostBidReport.tblLeadType.Open;
  dmLostBidReport.tblLeadCategory.Open;
  dmLostBidReport.tblLostStage.Open;
end;


procedure TfrmLostBidReport.btnExportClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
      ExportGridToExcel(SaveDialog1.FileName, grdLostBidReport, False, True, True, 'xls');
  end;
end;

procedure TfrmLostBidReport.grdLostBidReportCurrentWeekCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmLostBidReport.grdLostBidReportYearToDateCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  ADay,AMonth,AYear: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(grdLostBidReportLevel1.GridView).ItemCount - 1 do
  begin
    // by week
    if (Pos(TcxGridDBTableView(grdLostBidReportLevel1.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
        (TcxGridDBTableView(grdLostBidReportLevel1.GridView).Items[I].Tag = tagGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
      else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end
    // by month
    else
    if (Pos(TcxGridDBTableView(grdLostBidReportLevel1.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
        (TcxGridDBTableView(grdLostBidReportLevel1.GridView).Items[I].Tag = tagGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
      else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag
    else
    if (Pos(TcxGridDBTableView(grdLostBidReportLevel1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
        (TcxGridDBTableView(grdLostBidReportLevel1.GridView).Items[I].Tag = tagGroupByQtr) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=4
    else
    if (Pos(TcxGridDBTableView(grdLostBidReportLevel1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
        (TcxGridDBTableView(grdLostBidReportLevel1.GridView).Items[I].Tag = tagGroupByYear) then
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

procedure TfrmLostBidReport.cxTabControl1Change(Sender: TObject);
var
 AItemList: TcxFilterCriteriaItemList;
  WeekBeginning, WeekEnding: TDateTime;
  i: Integer;
  j: Integer;
  sSQL: String;
begin
  inherited;
  try
    Screen.Cursor := crSQLWait;
    Self.ShowStatusMsg('Loading grid view...');
    btnDateRange.Enabled := False;

    // Sold - YTD   set grouping based on tab
    if (cxTabControl1.TabIndex >= 0) AND (cxTabControl1.TabIndex <= 6) then
    begin
      if cxTabControl1.TabIndex = 2 then
      begin
        grdLostBidReportYearToDatebidresultdate.Tag := tagGroupByWeek;
        btnDateRange.Enabled := True;
      end
      // group by month
      else
      if cxTabControl1.TabIndex = 3 then
      begin
        grdLostBidReportYearToDatebidresultdate.Tag := tagGroupByMonth;
        btnDateRange.Enabled := True;
      end
      // group by quarter
      else
      if cxTabControl1.TabIndex = 4 then
      begin
        grdLostBidReportYearToDatebidresultdate.Tag := tagGroupByQtr;
        btnDateRange.Enabled := True;
      end
      // group by year
      else
      if cxTabControl1.TabIndex = 5 then
      begin
        grdLostBidReportYearToDatebidresultdate.Tag := tagGroupByYear;
        btnDateRange.Enabled := True;
      end;
    end;

    with dmLostBidReport.qryLostBid do
    begin
      Close;
      SQL.Clear;
      sSQL :=
          'SELECT SV.*, DT.DesEngTime AS LostBidTimeonJob '+
          'FROM SalesReports_View SV '+
          '  LEFT OUTER JOIN '+
          '    (SELECT '+
          '       JobID '+
          '      ,SUM(TotalTimeOnTask) AS DesEngTime '+
          '    FROM vDesEngTimeOnTask T '+
          '      INNER JOIN PCJobData JD ON JD.ID = T.JobID '+
          '      INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID '+
          '         AND CONVERT(VARCHAR(10),T.LoggedInDate ,120) <= CONVERT(VARCHAR(10),CTL.BidResultDate,120) '+
          '    GROUP BY JobID) DT ON DT.JobID = SV.ctJobID ';
      // current week
      if (cxtabControl1.TabIndex = 0) then
      begin
        WeekBeginning := StartOfTheWeek(DateOf(Now));
        WeekEnding    := EndOfTheWeek(DateOf(Now));
        sSql := sSql + ' WHERE (BidResultDate >= ''' + DateToStr(WeekBeginning) + ''') ';
        sSql := sSql + '   AND (BidResultDate <= ''' + DateToStr(WeekEnding)    + ''') ';
        sSql := sSql + '   AND (Qualifying_Close_Date IS NULL) ' ;
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
      end
      //  last week
      else
      if  (cxtabControl1.TabIndex = 1) then
      begin
        WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
        WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);
        sSql := sSql + ' WHERE (BidResultDate >= ''' + DateToStr(WeekBeginning) + ''') ';
        sSql := sSql + '   AND (BidResultDate <= ''' + DateToStr(WeekEnding)    + ''') ';
        sSql := sSql + '   AND (Qualifying_Close_Date IS NULL) ' ;
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
      end
      //other views
      else
      begin
        sSql := sSql + ' WHERE (BidResultDate >= ''' + DateToStr(YearBeginning) + ''') ';
        sSql := sSql + '   AND (BidResultDate <= ''' + DateToStr(YearEnding)    + ''') ';
        sSql := sSql + '   AND (Qualifying_Close_Date IS NULL) ' ;
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      end;
      sSql := sSql + 'ORDER BY BidResultDate';
      Sql.Add(sSql);
      Open;

    end;    // with
    if cxTabControl1.TabIndex <= 1 then
    PCTExpandAll1.Click;
  finally
  	// free resources
    Screen.Cursor:= crArrow;
    Self.ShowStatusMsg(' ');
  end;  // try/finally
end;


procedure TfrmLostBidReport.grdLostBidReportYearToDateDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;

  // group records by week
  if (TcxGridDBTableView(grdLostBidReportLevel1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdLostBidReportLevel1.GridView).Items[AItemIndex].Tag = 1) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdLostBidReportLevel1.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    Compare := VarCompare(EndOfTheWeek(V1), EndOfTheWeek(V2));
  end
  //group by month
  else
  if (TcxGridDBTableView(grdLostBidReportLevel1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdLostBidReportLevel1.GridView).Items[AItemIndex].Tag = tagGroupByMonth) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdLostBidReportLevel1.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(grdLostBidReportLevel1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdLostBidReportLevel1.GridView).Items[AItemIndex].Tag = tagGroupByQtr) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdLostBidReportLevel1.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    Compare := VarCompare(StartDateOfQuarter(V1), StartDateOfQuarter(V2));
  end
  //group records with the same year
  else
  if (TcxGridDBTableView(grdLostBidReportLevel1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdLostBidReportLevel1.GridView).Items[AItemIndex].Tag = tagGroupByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdLostBidReportLevel1.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := AYear - AYear2;
  end
  // default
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

procedure TfrmLostBidReport.grdLostBidReportYearToDateEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if (AItem = grdLostBidReportYearToDateJobFolderLink) or
      (AItem = grdLostBidReportYearToDateBusinessFolderLink) then
    AAllow := True
  else
    AAllow := False;
end;

function TfrmLostBidReport.GetDateQuarterValue(ADate: TDateTime): String;
var
  sqtr, sYr: string;
  i,j: integer;
begin
   j := dxGetDateElement(Adate, deMonth);

   if j = 7 then i := 0;

   i := j div 3;
   i := i + 1;
   sQtr := IntToStr(i);
   i := dxGetDateElement(ADate, deYear);
   sYr := IntToStr(i);
   Result := sQtr + ': ' +sYr;
end;

function TfrmLostBidReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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

function TfrmLostBidReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result :=
    EncodeDate(dxGetDateElement(ADate, deYear), StartMonthOfQuarter(Adate), 1);
end;

function TfrmLostBidReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
var
  AMonth, AYear: Integer;
begin
  AYear := dxGetDateElement(ADate, deYear);
  AMonth := StartMonthOfQuarter(ADate) + 2;
  Result := EncodeDate(AYear, AMonth, MonthDays[IsLeapYear(AYear), AMonth]);
  if not AIgnoreTime then
    Result := Result + EncodeTime(23,59,59,999);
end;

end.
