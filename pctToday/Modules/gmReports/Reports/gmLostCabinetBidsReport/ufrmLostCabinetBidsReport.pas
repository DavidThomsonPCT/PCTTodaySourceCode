unit ufrmLostCabinetBidsReport;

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
  dxPSPrVwRibbon, Vcl.AppEvnts, Data.Win.ADODB, dxPScxDBEditorLnks, dxPSTextLnk,
  dxUIAClasses;

type
  TfrmLostCabinetBidsReport = class(TPCTSecureForm)
    cxTabControl1: TcxTabControl;
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter1: TdxComponentPrinter;
    SaveDialog1: TSaveDialog;
    dxComponentPrinter1Link1: TdxGridReportLink;
    grdLost: TcxGrid;
    tvLost: TcxGridDBTableView;
    tvLostJobNum: TcxGridDBColumn;
    tvLostPart: TcxGridDBColumn;
    tvLostSales_Class: TcxGridDBColumn;
    tvLostBidtype: TcxGridDBColumn;
    tvLostContractor: TcxGridDBColumn;
    tvLostBuyer: TcxGridDBColumn;
    tvLostOwner: TcxGridDBColumn;
    tvLostJob_Name: TcxGridDBColumn;
    tvLoststreet_num: TcxGridDBColumn;
    tvLoststreet_name: TcxGridDBColumn;
    tvLostJob_Location: TcxGridDBColumn;
    tvLostSales_Initial: TcxGridDBColumn;
    tvLostDepartment: TcxGridDBColumn;
    tvLostteam: TcxGridDBColumn;
    tvLostbidlogtype: TcxGridDBColumn;
    tvLostbidsubmitted: TcxGridDBColumn;
    tvLostbidamount: TcxGridDBColumn;
    tvLostLFbid: TcxGridDBColumn;
    tvLostNumber_Of_Units: TcxGridDBColumn;
    tvLostctJobID: TcxGridDBColumn;
    tvLostApproved_Sales: TcxGridDBColumn;
    tvLostSales_Amount: TcxGridDBColumn;
    tvLostLF_SIZE: TcxGridDBColumn;
    tvLostFinalized_Sales: TcxGridDBColumn;
    tvLostFinalized_Sales_Amount: TcxGridDBColumn;
    tvLostLF_Size_Final: TcxGridDBColumn;
    tvLostFactor: TcxGridDBColumn;
    tvLostJobMargin: TcxGridDBColumn;
    tvLostbidresultdate: TcxGridDBColumn;
    tvLostbidresult: TcxGridDBColumn;
    tvLostClose_Detail_ID: TcxGridDBColumn;
    tvLostCompetitorName: TcxGridDBColumn;
    tvLostawardreason: TcxGridDBColumn;
    tvLostStaticStatus: TcxGridDBColumn;
    tvLostStaticStatusDetail: TcxGridDBColumn;
    tvLostLost_Sales_Date: TcxGridDBColumn;
    tvLostSite_Ready_Date: TcxGridDBColumn;
    tvLostCity_Region: TcxGridDBColumn;
    tvLostSub_Region: TcxGridDBColumn;
    tvLostCounty: TcxGridDBColumn;
    tvLostLead_Type: TcxGridDBColumn;
    tvLostlead_category: TcxGridDBColumn;
    tvLostlead_source: TcxGridDBColumn;
    tvLostlead_provider: TcxGridDBColumn;
    tvLostDeposit_Invoiced: TcxGridDBColumn;
    tvLostDeposit_Received: TcxGridDBColumn;
    tvLostCut_Job: TcxGridDBColumn;
    tvLostShipped: TcxGridDBColumn;
    lvLost: TcxGridLevel;
    tvLostZip: TcxGridDBColumn;
    tvLostAcctStage: TcxGridDBColumn;
    tvLostActive_Bid_Amount: TcxGridDBColumn;
    tvLostActive_Sales_Amount: TcxGridDBColumn;
    tvLostFirst_Finalized_Sale_DT: TcxGridDBColumn;
    tvLostTotal_Bid_Amount: TcxGridDBColumn;
    tvLostTotal_Sales_Amount: TcxGridDBColumn;
    tvLostTotal_Finalized_Amount: TcxGridDBColumn;
    tvLostStatus: TcxGridDBColumn;
    tvLostLost_Bid_Status: TcxGridDBColumn;
    tvLostLost_Bid_Stage: TcxGridDBColumn;
    tvLostBidPerLF: TcxGridDBColumn;
    tvLostJobStatus: TcxGridDBColumn;
    tvLostShowroomLastVisit: TcxGridDBColumn;
    tvLostCustomerJobStatus: TcxGridDBColumn;
    tvLostJobFolderLink: TcxGridDBColumn;
    tvLostBusinessFolderLink: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    tvLostArchitect: TcxGridDBColumn;
    tvLostDesigner: TcxGridDBColumn;
    tvLostSMBD: TcxGridDBColumn;
    tvLostAccountManager: TcxGridDBColumn;
    tvLostCabBidToLostWks: TcxGridDBColumn;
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
    dsLost: TDataSource;
    tvLostContractorStage: TcxGridDBColumn;
    tvLostContractorStatus: TcxGridDBColumn;
    tvLostAwardedTo: TcxGridDBColumn;
    qryLost: TADODataSet;
    tvLostTotalSalesEngHours: TcxGridDBColumn;
    tvLostTotalDesignEngHours: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure btnDateRangeClick(Sender: TObject);
    procedure grdLostCurrentWeekCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure tvLostCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure tvLostDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure btnExportClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure tvLostEditing(Sender: TcxCustomGridTableView;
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
  frmLostCabinetBidsReport: TfrmLostCabinetBidsReport;

implementation

uses udmLostCabinetBidsReport, uGridOperations, ufrmDateRange, ufrmAbout, cxGridExportLink;

{$R *.dfm}


procedure TfrmLostCabinetBidsReport.btnDateRangeClick(Sender: TObject);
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

procedure TfrmLostCabinetBidsReport.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  Action := caFree;
end;

procedure TfrmLostCabinetBidsReport.FormCreate(Sender: TObject);
begin
  FormRev := '1.1i';
  inherited;
  TdxVisualRefinements.Reset;
  WindowState := wsMaximized;
end;

// show form
procedure TfrmLostCabinetBidsReport.FormShow(Sender: TObject);
var
  iYear: Integer;
begin
  inherited;
  SaveGridToRegistry(tvLost);

  iYear := YearOf(Now);
  YearBeginning := StrToDateTime('1/1/' + IntToStr(iYear));   //somewhere in last week.
  YearEnding    := StrToDateTime('12/31/' + IntToStr(iYear));

  cxTabControl1Change(self);
end;

procedure TfrmLostCabinetBidsReport.btnExportClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
      ExportGridToExcel(SaveDialog1.FileName, grdLost, False, True, True, 'xls');
  end;
end;

procedure TfrmLostCabinetBidsReport.grdLostCurrentWeekCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmLostCabinetBidsReport.tvLostCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  ADay,AMonth,AYear: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvLost.GridView).ItemCount - 1 do
  begin
    // by week
    if (Pos(TcxGridDBTableView(lvLost.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
        (TcxGridDBTableView(lvLost.GridView).Items[I].Tag = tagGroupByWeek) then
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
    if (Pos(TcxGridDBTableView(lvLost.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
        (TcxGridDBTableView(lvLost.GridView).Items[I].Tag = tagGroupByMonth) then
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
    if (Pos(TcxGridDBTableView(lvLost.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
        (TcxGridDBTableView(lvLost.GridView).Items[I].Tag = tagGroupByQtr) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=4
    else
    if (Pos(TcxGridDBTableView(lvLost.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
        (TcxGridDBTableView(lvLost.GridView).Items[I].Tag = tagGroupByYear) then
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

procedure TfrmLostCabinetBidsReport.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
  TotalTime: Integer;
  StartTime: TDateTime;
begin
  inherited;
  try
    Screen.Cursor := crSQLWait;
    Self.ShowStatusMsg('Loading grid view...');
    btnDateRange.Enabled := False;
    qryLost.Close;

    // Sold - YTD   set grouping based on tab
    if (cxTabControl1.TabIndex >= 0) and (cxTabControl1.TabIndex <= 6) then
    begin
      if cxTabControl1.TabIndex = 2 then
      begin
        tvLostbidresultdate.Tag := tagGroupByWeek;
        btnDateRange.Enabled := True;
      end
      // group by month
      else
      if cxTabControl1.TabIndex = 3 then
      begin
        tvLostbidresultdate.Tag := tagGroupByMonth;
        btnDateRange.Enabled := True;
      end
      // group by quarter
      else
      if cxTabControl1.TabIndex = 4 then
      begin
        tvLostbidresultdate.Tag := tagGroupByQtr;
        btnDateRange.Enabled := True;
      end
      // group by year
      else
      if cxTabControl1.TabIndex = 5 then
      begin
        tvLostbidresultdate.Tag := tagGroupByYear;
        btnDateRange.Enabled := True;
      end;
    end;

    // current week
    if (cxtabControl1.TabIndex = 0) then
    begin
      WeekBeginning := StartOfTheWeek(DateOf(Now));
      WeekEnding    := EndOfTheWeek(DateOf(Now));
      qryLost.Parameters.ParamByName('StartDate').Value := WeekBeginning;
      qryLost.Parameters.ParamByName('EndDate').Value := WeekEnding;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
    end
    //  last week
    else
    if  (cxtabControl1.TabIndex = 1) then
    begin
      WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
      WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);
      qryLost.Parameters.ParamByName('StartDate').Value := WeekBeginning;
      qryLost.Parameters.ParamByName('EndDate').Value := WeekEnding;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
    end
    //other views
    else
    begin
      qryLost.Parameters.ParamByName('StartDate').Value := YearBeginning;
      qryLost.Parameters.ParamByName('EndDate').Value := YearEnding;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
    end;
    StartTime := Now;

    qryLost.Open;

    if cxTabControl1.TabIndex <= 1 then
    PCTExpandAll1.Click;
  finally
  	// free resources
    Screen.Cursor:= crDefault;
    TotalTime:= SecondsBetween(StartTime, Now);
    Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');
  end;  // try/finally
end;

procedure TfrmLostCabinetBidsReport.tvLostDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
begin
  inherited;

  // group records by week
  if (TcxGridDBTableView(lvLost.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvLost.GridView).Items[AItemIndex].Tag = 1) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(lvLost.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    Compare := VarCompare(EndOfTheWeek(V1), EndOfTheWeek(V2));
  end
  //group by month
  else
  if (TcxGridDBTableView(lvLost.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvLost.GridView).Items[AItemIndex].Tag = tagGroupByMonth) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(lvLost.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(lvLost.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvLost.GridView).Items[AItemIndex].Tag = tagGroupByQtr) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(lvLost.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    Compare := VarCompare(StartDateOfQuarter(V1), StartDateOfQuarter(V2));
  end
  //group records with the same year
  else
  if (TcxGridDBTableView(lvLost.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvLost.GridView).Items[AItemIndex].Tag = tagGroupByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(lvLost.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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

procedure TfrmLostCabinetBidsReport.tvLostEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if (AItem = tvLostJobFolderLink) or
      (AItem = tvLostBusinessFolderLink) then
    AAllow := True
  else
    AAllow := False;
end;

function TfrmLostCabinetBidsReport.GetDateQuarterValue(ADate: TDateTime): String;
var
  sqtr, sYr: string;
  i,j: integer;
begin
   j := dxGetDateElement(Adate, deMonth);

   i := j div 3;
   i := i + 1;
   sQtr := IntToStr(i);
   i := dxGetDateElement(ADate, deYear);
   sYr := IntToStr(i);
   Result := sQtr + ': ' +sYr;
end;

function TfrmLostCabinetBidsReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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

function TfrmLostCabinetBidsReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result :=
    EncodeDate(dxGetDateElement(ADate, deYear), StartMonthOfQuarter(Adate), 1);
end;

function TfrmLostCabinetBidsReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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
