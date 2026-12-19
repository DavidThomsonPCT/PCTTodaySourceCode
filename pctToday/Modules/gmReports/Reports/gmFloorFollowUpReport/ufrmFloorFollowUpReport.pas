unit ufrmFloorFollowUpReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore,
  dxSkinscxPCPainter, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxCalendar, cxMemo,
  cxCurrencyEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  cxGridCustomPopupMenu, cxGridPopupMenu, dxPSCore, dxPScxCommon,
  cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxControls, cxGridCustomView, cxGrid, cxPC,
  cxContainer, cxLabel, ToolWin, DateUtils, cxDateUtils, cxVariants,
  PCTExpandAll, PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint,
  PCTResetGrid, PCTRefreshButton, cxLookAndFeels, cxLookAndFeelPainters,
  cxNavigator, dxDateRanges, System.StrUtils,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, cxDBLookupComboBox, dxScrollbarAnnotations,
  dxBarBuiltInMenu, dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, Data.Win.ADODB;

type
  TfrmFloorFollowUpReport = class(TPCTSecureForm)
    cxTabControl1: TcxTabControl;
    grdFloorFollowUp: TcxGrid;
    tvFloorFollowUp: TcxGridDBTableView;
    tvFloorFollowUpJobID: TcxGridDBColumn;
    tvFloorFollowUpJobNum: TcxGridDBColumn;
    tvFloorFollowUpPart: TcxGridDBColumn;
    tvFloorFollowUpContractor: TcxGridDBColumn;
    tvFloorFollowUpJob_Name: TcxGridDBColumn;
    tvFloorFollowUpSales_Initial: TcxGridDBColumn;
    tvFloorFollowUpdatelogged: TcxGridDBColumn;
    tvFloorFollowUpuserlogged: TcxGridDBColumn;
    tvFloorFollowUpContact: TcxGridDBColumn;
    tvFloorFollowUpwhy: TcxGridDBColumn;
    tvFloorFollowUpchangeto: TcxGridDBColumn;
    tvFloorFollowUpDaysIdle: TcxGridDBColumn;
    tvFloorFollowUpbidsubmitted: TcxGridDBColumn;
    tvFloorFollowUpbidamount: TcxGridDBColumn;
    tvFloorFollowUpLFbid: TcxGridDBColumn;
    tvFloorFollowUpApproved_Sales: TcxGridDBColumn;
    tvFloorFollowUpSales_Amount: TcxGridDBColumn;
    tvFloorFollowUpLF_SIZE: TcxGridDBColumn;
    lvFloorFollowUp: TcxGridLevel;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    cxGridPopupMenu1: TcxGridPopupMenu;
    tvFloorFollowUpdepartment: TcxGridDBColumn;
    Panel1: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton4: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton3: TToolButton;
    btnDateRange: TToolButton;
    ToolButton5: TToolButton;
    lblDateRange: TcxLabel;
    tvFloorFollowUpActionTaken: TcxGridDBColumn;
    tvFloorFollowUpAppSalesRep: TcxGridDBColumn;
    Panel2: TPanel;
    tvFloorFollowUpDescription: TcxGridDBColumn;
    tvFloorFollowUpAccountManager: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    qryFollowUps: TADODataSet;
    dsFollowUps: TDataSource;
    tvFloorFollowUpProductLine: TcxGridDBColumn;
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
    tvFloorFollowUpBidSent_Amount: TcxGridDBColumn;
    tvFloorFollowUpSold_Amount: TcxGridDBColumn;
    tvFloorFollowUpFinalized_Amount: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    function GetDateQuarterValue(ADate: TDateTime): String;
    procedure cxTabControl1Change(Sender: TObject);
    procedure gvLastWeekCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure gvLastWeekCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure gvLastWeekDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure btnDateRangeClick(Sender: TObject);
    procedure mitmAboutClick(Sender: TObject);
    procedure PCTResetGrid1Click(Sender: TObject);
    procedure tvFloorFollowUpProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    { Private declarations }
    YearBeginning,
    YearEnding: TDateTime;

  public
    { Public declarations }
  end;

var
  frmFloorFollowUpReport: TfrmFloorFollowUpReport;

const
  cRangeByWeek    = 1;
  cRangeByMonth   = 2;
  cRangeByQuarter = 3;
  cRangeByYear    = 4;

implementation
uses udmFloorFollowUpReport, uGridOperations, ufrmDateRange, ufrmAbout;

{$R *.dfm}

procedure TfrmFloorFollowUpReport.cxTabControl1Change(Sender: TObject);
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
    tvFloorFollowUpUserLogged.GroupIndex := 1;
    qryFollowUps.Close;
    // Sold - YTD   set grouping based on tab
    if (cxTabControl1.TabIndex >= 0) and (cxTabControl1.TabIndex <= 6) then
    begin

      // current week
      if cxTabControl1.TabIndex = 0 then
      begin
        tvFloorFollowUpUserLogged.Tag := 0;
        tvFloorFollowUpDateLogged.GroupIndex := -1;
      end
      else

      // last week
      if cxTabControl1.TabIndex = 1 then
      begin
        tvFloorFollowUpUserLogged.Tag := 0;
        tvFloorFollowUpDateLogged.GroupIndex := -1;
      end
      else

      // group by week
      if cxTabControl1.TabIndex = 2 then
      begin
        tvFloorFollowUpDateLogged.Tag := cRangeByWeek;
        tvFloorFollowUpDateLogged.GroupIndex    := 0;
        btnDateRange.Enabled := True;
      end
      else

      // group by month
      if cxTabControl1.TabIndex = 3 then
      begin
        tvFloorFollowUpDateLogged.Tag := cRangeByMonth;
        tvFloorFollowUpDateLogged.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end
      else

      // group by quarter
      if cxTabControl1.TabIndex = 4 then
      begin
        tvFloorFollowUpDateLogged.Tag := cRangeByQuarter;
        tvFloorFollowUpDateLogged.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end
      else

      // group by year
      if cxTabControl1.TabIndex = 5 then
      begin
        tvFloorFollowUpDateLogged.Tag := cRangeByYear;
        tvFloorFollowUpDateLogged.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end;

      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      lvFloorFollowUp.GridView:= tvFloorFollowUp;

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
        qryFollowUps.Parameters.ParamByName('StartDate').Value := WeekBeginning;
        qryFollowUps.Parameters.ParamByName('EndDate').Value := WeekEnding;
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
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
        qryFollowUps.Parameters.ParamByName('StartDate').Value := WeekBeginning;
        qryFollowUps.Parameters.ParamByName('EndDate').Value := WeekEnding;
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
      end
      //other views
      else
      begin
        qryFollowUps.Parameters.ParamByName('StartDate').Value := YearBeginning;
        qryFollowUps.Parameters.ParamByName('EndDate').Value := YearEnding;
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      end;
      qryFollowUps.Open;
    end;
  finally
  	// free resources
    Screen.Cursor:= crDefault;
    Self.ShowStatusMsg(' ');
  end;  // try/finally
end;

procedure TfrmFloorFollowUpReport.FormCreate(Sender: TObject);
begin
  FormRev := '1.0k';
  inherited;
  WindowState := wsMaximized;
end;

procedure TfrmFloorFollowUpReport.FormShow(Sender: TObject);
begin
  inherited;
  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding    := StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption := 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  cxTabControl1Change(Self);
  SaveGridToRegistry(tvFloorFollowUp);
  dmFloorFollowUpReport.qryLookup.Close;
  dmFloorFollowUpReport.qryLookup.Open;
end;

procedure TfrmFloorFollowUpReport.gvLastWeekCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
  begin
  inherited;
    if AViewInfo.Column.Filtered then
       ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
  end;

procedure TfrmFloorFollowUpReport.gvLastWeekCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvFloorFollowUp.GridView).ItemCount - 1 do
  begin   // Iterate
     // check column text against grouping text and grouping columns tag #
    // by week tag=1
    if (Pos(TcxGridDBTableView(lvFloorFollowUp.GridView).Items[I].Caption, AViewInfo.Text) > 0) and
        (TcxGridDBTableView(lvFloorFollowUp.GridView).Items[I].Tag = cRangeByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end
    // by month tag=2
    else
    if (Pos(TcxGridDBTableView(lvFloorFollowUp.GridView).Items[I].Caption, AViewInfo.Text) > 0) and
        (TcxGridDBTableView(lvFloorFollowUp.GridView).Items[I].Tag = cRangeByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=3
    else
    if (Pos(TcxGridDBTableView(lvFloorFollowUp.GridView).Items[I].Caption, AViewInfo.Text) > 0) and
        (TcxGridDBTableView(lvFloorFollowUp.GridView).Items[I].Tag = cRangeByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=4
    else
    if (Pos(TcxGridDBTableView(lvFloorFollowUp.GridView).Items[I].Caption, AViewInfo.Text) > 0) and
        (TcxGridDBTableView(lvFloorFollowUp.GridView).Items[I].Tag = cRangeByYear) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
      else
        AViewInfo.Text := 'Year: (BLANK) ';
    end
  end;    // for
end;

procedure TfrmFloorFollowUpReport.gvLastWeekDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
begin
  inherited;
    //group records with the same week
    if (TcxGridDBTableView(lvFloorFollowUp.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvFloorFollowUp.GridView).Items[AItemIndex].Tag = cRangeByWeek) and
         (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
          (TcxGridDBTableView(lvFloorFollowUp.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear2, AMonth2, ADay);
      Compare := VarCompare(EndoftheWeek(V1), EndOfTheWeek(V2));
    end
    //group records with the same month
    else
    if (TcxGridDBTableView(lvFloorFollowUp.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvFloorFollowUp.GridView).Items[AItemIndex].Tag = cRangeByMonth) and
         (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
          (TcxGridDBTableView(lvFloorFollowUp.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
    end
    // group records by quarter
    else
    if (TcxGridDBTableView(lvFloorFollowUp.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvFloorFollowUp.GridView).Items[AItemIndex].Tag = cRangeByQuarter) and
         (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
          (TcxGridDBTableView(lvFloorFollowUp.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare := VarCompare(EndDateOfQuarter(V1, True), EndDateOfQuarter(v2, True));
    end
    //group records with the same year
    else
    if (TcxGridDBTableView(lvFloorFollowUp.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvFloorFollowUp.GridView).Items[AItemIndex].Tag = cRangeByYear) and
         (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
          (TcxGridDBTableView(lvFloorFollowUp.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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

procedure TfrmFloorFollowUpReport.mitmAboutClick(Sender: TObject);
 begin
  inherited;
    with frmAbout do begin

    memAppDescription.Lines.Clear;
    memAppDescription.Lines.Add('');  //Description
    ShowModal;
 end;
end;

procedure TfrmFloorFollowUpReport.PCTResetGrid1Click(Sender: TObject);
begin
  inherited;
  if cxTabControl1.TabIndex > 1 then
    tvFloorFollowUpDateLogged.GroupIndex := 0;
end;

function TfrmFloorFollowUpReport.GetDateQuarterValue(ADate: TDateTime): String;
var
  sqtr, sYr: string;
  i, iQtr: integer;
begin
  Result := '';
  iQtr := -1;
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

function TfrmFloorFollowUpReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
var
  iMonth: Integer;
begin
  Result := -1;
  iMonth := dxGetDateElement(ADate, demonth);
  if (iMonth >= 1) and (iMonth <= 3 ) then Result := 1
  else
  if (iMonth >= 4) and (iMonth <= 6) then Result := 4
  else
  if (iMonth >= 7) and (iMonth <= 9) then Result := 7
  else
  if (iMonth >= 10) and (iMonth <= 12) then Result := 10
end;

procedure TfrmFloorFollowUpReport.tvFloorFollowUpProductLineStylesGetContentStyle(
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

function TfrmFloorFollowUpReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear),
              StartMonthOfQuarter(Adate), 1);
end;

function TfrmFloorFollowUpReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
var
  AMonth, AYear: Integer;
begin
  AYear := dxGetDateElement(ADate, deYear);
  AMonth := StartMonthOfQuarter(ADate) + 2;
  Result := EncodeDate(AYear, AMonth, MonthDays[IsLeapYear(AYear), AMonth]);
  if not AIgnoreTime then
    Result := Result + EncodeTime(23,59,59,999);
end;

procedure TfrmFloorFollowUpReport.btnDateRangeClick(Sender: TObject);
begin
  inherited;
  try
    if frmDateRange = nil then
      Application.CreateForm(TfrmDateRange, frmDateRange);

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
    end;
  finally
  	// free resources
    FreeAndNil(frmDateRange);
    cxTabControl1Change(Self);
  end;  // try/finally
end;

end.
