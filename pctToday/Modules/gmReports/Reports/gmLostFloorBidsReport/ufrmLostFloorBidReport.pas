unit ufrmLostFloorBidReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore,
  dxSkinscxPCPainter, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxDBLookupComboBox,
  cxCalendar, cxCurrencyEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, System.StrUtils,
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
  dxPSPrVwRibbon, Vcl.AppEvnts, Data.Win.ADODB;

type
  TfrmLostFloorBidReport = class(TPCTSecureForm)
    cxTabControl1: TcxTabControl;
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter1: TdxComponentPrinter;
    SaveDialog1: TSaveDialog;
    dxComponentPrinter1Link1: TdxGridReportLink;
    grdLostBid: TcxGrid;
    tvLostBid: TcxGridDBTableView;
    tvLostBidJobNum: TcxGridDBColumn;
    tvLostBidPart: TcxGridDBColumn;
    tvLostBidSales_Class: TcxGridDBColumn;
    tvLostBidBidtype: TcxGridDBColumn;
    tvLostBidContractor: TcxGridDBColumn;
    tvLostBidBuyer: TcxGridDBColumn;
    tvLostBidOwner: TcxGridDBColumn;
    tvLostBidJob_Name: TcxGridDBColumn;
    tvLostBidstreet_num: TcxGridDBColumn;
    tvLostBidstreet_name: TcxGridDBColumn;
    tvLostBidJob_Location: TcxGridDBColumn;
    tvLostBidSales_Initial: TcxGridDBColumn;
    tvLostBidbidamount: TcxGridDBColumn;
    tvLostBidLostBid_Date: TcxGridDBColumn;
    tvLostBidLost_Sales_Date: TcxGridDBColumn;
    tvLostBidLead_Type: TcxGridDBColumn;
    tvLostBidlead_category: TcxGridDBColumn;
    tvLostBidlead_source: TcxGridDBColumn;
    tvLostBidlead_provider: TcxGridDBColumn;
    lvLostBid: TcxGridLevel;
    tvLostBidZip: TcxGridDBColumn;
    tvLostBidCustomerJobStatus: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    tvLostBidArchitectID: TcxGridDBColumn;
    tvLostBidDesignerID: TcxGridDBColumn;
    tvLostBidJobID: TcxGridDBColumn;
    tvLostBidSSSalesRep: TcxGridDBColumn;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    Separator1: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    Separator2: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    Separator3: TToolButton;
    btnExport: TToolButton;
    btnDateRange: TToolButton;
    lblDateRange: TcxLabel;
    Panel1: TPanel;
    qryLostBids: TADODataSet;
    dsLostBids: TDataSource;
    tvLostBidCabinetJobStage: TcxGridDBColumn;
    tvLostBidCabinetJobStageDate: TcxGridDBColumn;
    tvLostBidCabinetJobStageAmount: TcxGridDBColumn;
    tvLostBidCabLostBidDate: TcxGridDBColumn;
    tvLostBidCabLostBidReason: TcxGridDBColumn;
    tvLostBidCabLostBidDetail: TcxGridDBColumn;
    tvLostBidCabLostBidAwardedTo: TcxGridDBColumn;
    tvLostBidCabLostComments: TcxGridDBColumn;
    tvLostBidBidSent_Date: TcxGridDBColumn;
    tvLostBidOldLostBidReason: TcxGridDBColumn;
    tvLostBidOldLostBidDetail: TcxGridDBColumn;
    tvLostBidOldAwardedTo: TcxGridDBColumn;
    tvLostBidNewLostBidReason: TcxGridDBColumn;
    tvLostBidNewLostBidDetail: TcxGridDBColumn;
    tvLostBidCompetitor: TcxGridDBColumn;
    tvLostBidLostBidComments: TcxGridDBColumn;
    tvLostBidClosedBy: TcxGridDBColumn;
    tvLostBidLostBidReason: TcxGridDBColumn;
    tvLostBidLostBidDetail: TcxGridDBColumn;
    tvLostBidAwardedTo: TcxGridDBColumn;
    tvLostBidProductLine: TcxGridDBColumn;
    srProductLines: TcxStyleRepository;
    styDesignService: TcxStyle;
    styCabinets: TcxStyle;
    stySolidSurface: TcxStyle;
    styFloor: TcxStyle;
    styAppliances: TcxStyle;
    styWindow: TcxStyle;
    styAccountManager: TcxStyle;
    styAdmin: TcxStyle;
    styWood: TcxStyle;
    styCarpet: TcxStyle;
    styTile: TcxStyle;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure btnDateRangeClick(Sender: TObject);
    procedure grdLostBidCurrentWeekCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure tvLostBidCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure tvLostBidDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure btnExportClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure tvLostBidEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvLostBidProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);

  private
    { Private declarations }
  public
    { Public declarations }
     YearBeginning, YearEnding: TDateTime;
  end;

const
  cRangeByWeek    = 1;
  cRangeByMonth   = 2;
  cRangeByQuarter = 3;
  cRangeByYear    = 4;

var
  frmLostFloorBidReport: TfrmLostFloorBidReport;

implementation

uses udmLostFloorBidReport, uGridOperations, ufrmDateRange, ufrmAbout, cxGridExportLink;

{$R *.dfm}


procedure TfrmLostFloorBidReport.btnDateRangeClick(Sender: TObject);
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

procedure TfrmLostFloorBidReport.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  Action := caFree;
end;

procedure TfrmLostFloorBidReport.FormCreate(Sender: TObject);
begin
  FormRev := '1.0p';
  inherited;
  WindowState := wsMaximized;
end;

// show form
procedure TfrmLostFloorBidReport.FormShow(Sender: TObject);
var
  I, iYear: Integer;
begin
  inherited;

  SaveGridToRegistry(tvLostBid);

  iYear := YearOf(Now);
  YearBeginning := StrToDateTime('1/1/' + IntToStr(iYear));   //somewhere in last week.
  YearEnding    := StrToDateTime('12/31/' + IntToStr(iYear));

  cxTabControl1Change(self);
end;

procedure TfrmLostFloorBidReport.btnExportClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
      ExportGridToExcel(SaveDialog1.FileName, grdLostBid, False, True, True, 'xls');
  end;
end;

procedure TfrmLostFloorBidReport.grdLostBidCurrentWeekCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmLostFloorBidReport.tvLostBidCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  ADay,AMonth,AYear: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvLostBid.GridView).ItemCount - 1 do
  begin
    // by week
    if (Pos(TcxGridDBTableView(lvLostBid.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
        (TcxGridDBTableView(lvLostBid.GridView).Items[I].Tag = cRangeByWeek) then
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
    if (Pos(TcxGridDBTableView(lvLostBid.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
        (TcxGridDBTableView(lvLostBid.GridView).Items[I].Tag = cRangeByMonth) then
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
    if (Pos(TcxGridDBTableView(lvLostBid.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
        (TcxGridDBTableView(lvLostBid.GridView).Items[I].Tag = cRangeByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=4
    else
    if (Pos(TcxGridDBTableView(lvLostBid.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
        (TcxGridDBTableView(lvLostBid.GridView).Items[I].Tag = cRangeByYear) then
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

procedure TfrmLostFloorBidReport.cxTabControl1Change(Sender: TObject);
var
  StartDate, EndDate: TDateTime;
  i, j: Integer;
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
      // current week
      if cxTabControl1.TabIndex = 0 then
      begin
        tvLostBidLostBid_Date.Tag := 0;
        tvLostBidLostBid_Date.GroupIndex := 0;
        tvLostBidSales_Initial.GroupIndex := 1;
        tvLostBidLostBid_Date.DateTimeGrouping := dtgbyDate;
      end
      else
      // last week
      if cxTabControl1.TabIndex = 1 then
      begin
        tvLostBidLostBid_Date.Tag := 0;
        tvLostBidLostBid_Date.GroupIndex := 0;
        tvLostBidSales_Initial.GroupIndex := 1;
        tvLostBidLostBid_Date.DateTimeGrouping := dtgbyDate;
      end
      else
      // group by week
      if cxTabControl1.TabIndex = 2 then
      begin
        tvLostBidLostBid_Date.Tag := cRangebyWeek;
        tvLostBidLostBid_Date.GroupIndex := 0;
        tvLostBidSales_Initial.GroupIndex := 1;
        tvLostBidLostBid_Date.DateTimeGrouping := dtgbyDateAndTime;
        btnDateRange.Enabled := True;
      end
      // group by month
      else
      if cxTabControl1.TabIndex = 3 then
      begin
        tvLostBidLostBid_Date.Tag := cRangeByMonth;
        tvLostBidLostBid_Date.GroupIndex := 0;
        tvLostBidSales_Initial.GroupIndex := 1;
        tvLostBidLostBid_Date.DateTimeGrouping := dtgbyDateAndTime;
        btnDateRange.Enabled := True;
      end
      // group by quarter
      else
      if cxTabControl1.TabIndex = 4 then
      begin
        tvLostBidLostBid_Date.Tag := cRangeByQuarter;
        tvLostBidLostBid_Date.GroupIndex := 0;
        tvLostBidSales_Initial.GroupIndex := 1;
        tvLostBidLostBid_Date.DateTimeGrouping := dtgbyDateAndTime;
        btnDateRange.Enabled := True;
      end
      // group by year
      else
      if cxTabControl1.TabIndex = 5 then
      begin
        tvLostBidLostBid_Date.Tag := cRangeByYear;
        tvLostBidLostBid_Date.GroupIndex := 0;
        tvLostBidSales_Initial.GroupIndex := 1;
        tvLostBidLostBid_Date.DateTimeGrouping := dtgbyDateAndTime;
        btnDateRange.Enabled := True;
      end;

      with qryLostBids do
      begin
        Close;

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

      {$region 'Formatted SQL'}
      sSQL :=
        'DECLARE @STARTDATE DATETIME = '+QuotedStr(DateToStr(StartDate))+' '+
        'DECLARE @ENDDATE DATETIME = '+QuotedStr(DateToStr(EndDate))+' '+
        ' '+
        // Proposals
        'SELECT * '+
        'FROM vLostFloorBids '+
        'WHERE (LostBid_Date >= @STARTDATE) '+
        '	AND (LostBid_Date <= @ENDDATE) ';
      {$endregion}

      CommandText := sSql;
      Open;
    end;
   end;
  finally
  	// free resources
    PCTCollapseAll1.Click;
    Screen.Cursor:= crDefault;
    Self.ShowStatusMsg(' ');
  end;  // try/finally
end;


procedure TfrmLostFloorBidReport.tvLostBidDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;

  //group records with the same week
  if (TcxGridDBTableView(lvLostBid.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvLostBid.GridView).Items[AItemIndex].Tag = cRangeByWeek) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvLostBid.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndoftheWeek(V1), EndOfTheWeek(V2));
  end
  //group records with the same month
  else
  if (TcxGridDBTableView(lvLostBid.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvLostBid.GridView).Items[AItemIndex].Tag = cRangeByMonth) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(lvLostBid.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(lvLostBid.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvLostBid.GridView).Items[AItemIndex].Tag = cRangeByQuarter) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(lvLostBid.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare := VarCompare(EndDateOfQuarter(V1, True), EndDateOfQuarter(v2, True));
  end
  //group records with the same year
  else
  if (TcxGridDBTableView(lvLostBid.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvLostBid.GridView).Items[AItemIndex].Tag = cRangeByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(lvLostBid.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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

procedure TfrmLostFloorBidReport.tvLostBidEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmLostFloorBidReport.tvLostBidProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := VarToStr(ARecord.Values[AItem.Index]);
  if (ContainsText(ProductLine, 'Manager')) then aStyle := styAccountManager;
  if (ContainsText(ProductLine, 'Design Service')) then AStyle := styDesignService;
  if (ContainsText(ProductLine, 'Cabinet')) then AStyle := styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then AStyle := stySolidSurface;
  if (ContainsText(ProductLine, 'Flooring')) then AStyle := styFloor;
  if (ContainsText(ProductLine, 'Tile')) then AStyle := styTile;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := styWood;
  if (ContainsText(ProductLine, 'Carpet')) then AStyle := styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := styAppliances;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := styWindow;
end;

function TfrmLostFloorBidReport.GetDateQuarterValue(ADate: TDateTime): String;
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

function TfrmLostFloorBidReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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

function TfrmLostFloorBidReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result :=
    EncodeDate(dxGetDateElement(ADate, deYear), StartMonthOfQuarter(Adate), 1);
end;

function TfrmLostFloorBidReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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
