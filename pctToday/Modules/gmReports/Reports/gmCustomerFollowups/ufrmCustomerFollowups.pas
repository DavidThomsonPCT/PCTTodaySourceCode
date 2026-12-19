unit ufrmCustomerFollowups;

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
  upctSecureForm, cxTextEdit, cxGridExportLink, cxDateUtils, cxDBLookupComboBox,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, Vcl.ExtCtrls, Vcl.Menus, JvMenus, JvComponentBase,
  JvSystemPopup, dxScrollbarAnnotations, dxBarBuiltInMenu, dxPSPrVwAdv,
  dxPSPrVwRibbon, Vcl.AppEvnts, Vcl.StdCtrls, dxPScxDBEditorLnks, dxPSTextLnk,
  PCTExpandAll, PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint,
  PCTResetGrid, PCTRefreshButton, Datasnap.DBClient, Datasnap.Provider,
  dxUIAClasses, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmCustomerFollowups = class(TPCTSecureForm)
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    SaveDialog1: TSaveDialog;
    cxTabControl1: TcxTabControl;
    grdFollowUps: TcxGrid;
    tvFollowUps: TcxGridDBTableView;
    lvFollowUps: TcxGridLevel;
    tvFollowUpsContractor: TcxGridDBColumn;
    tvFollowUpsEntryDate: TcxGridDBColumn;
    tvFollowUpsUserName: TcxGridDBColumn;
    tvFollowUpsContact: TcxGridDBColumn;
    tvFollowUpsComments: TcxGridDBColumn;
    tvFollowUpsNextFollowUp: TcxGridDBColumn;
    tvFollowUpsMethodOfContact: TcxGridDBColumn;
    tvFollowUpsPriority: TcxGridDBColumn;
    tvFollowUpsSales_Person: TcxGridDBColumn;
    tvFollowUpsAcctStatus: TcxGridDBColumn;
    tvFollowUpsstatusdetail: TcxGridDBColumn;
    tvFollowUpsTotal_Bid_Amount: TcxGridDBColumn;
    tvFollowUpsTotal_Sales_Amount: TcxGridDBColumn;
    tvFollowUpsTotal_Finalized_Sales: TcxGridDBColumn;
    tvFollowUpsAcctStage: TcxGridDBColumn;
    tvFollowUpsFollowUpSource: TcxGridDBColumn;
    tvFollowUpsDaysFromLastFollowUp: TcxGridDBColumn;
    tvFollowUpsDaysCount: TcxGridDBColumn;
    tvFollowUpsSchDaysBetweenFollowUp: TcxGridDBColumn;
    tvFollowUpsBetweenCount: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    btnDateRange: TToolButton;
    ToolButton3: TToolButton;
    lblDateRange: TLabel;
    tvFollowUpsCustomerType: TcxGridDBColumn;
    tvFollowUpsContractorID: TcxGridDBColumn;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton6: TToolButton;
    btnPrint: TPCTPrint;
    btnPrintPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    ToolButton4: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    dsFollowUps: TDataSource;
    btnExportToExcel: TToolButton;
    tvFollowUpsAccountManager: TcxGridDBColumn;
    tvFollowUpsContractorCabSalesRep: TcxGridDBColumn;
    tvFollowUpsCustomer: TcxGridDBColumn;
    tvFollowUpsID: TcxGridDBColumn;
    tvFollowUpsPurpose: TcxGridDBColumn;
    tvFollowUpsOpenClosed: TcxGridDBColumn;
    tvFollowUpsCurrentContractorStatus: TcxGridDBColumn;
    tvFollowUpsCurrentAccountManager: TcxGridDBColumn;
    tvFollowUpsCurrentContractorCabRep: TcxGridDBColumn;
    qryFollowUps: TFDQuery;
    tvFollowUpsContractorStatus: TcxGridDBColumn;
    tvFollowUpsBusinessType: TcxGridDBColumn;
    tvFollowUpsCalculateStatusStage: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure btnRefreshGridClick(Sender: TObject);
    procedure btnExpandAllClick(Sender: TObject);
    procedure btnDateRangeClick(Sender: TObject);
    procedure tvFollowUpsCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure grdFinalizedSalesReportYearToDatePercentOfTotal_FinalizedAmountGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord; var AText: String);
    procedure tvFollowUpsCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure DataControllerCompare(ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvFollowUpsDblClick(Sender: TObject);
    procedure btnExportToExcelClick(Sender: TObject);
  private
    FCaller: String;
    { Private declarations }
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    procedure SetCaller(const Value: String);

  public
    { Public declarations }
    YearBeginning, YearEnding: TDateTime;
    property Caller: String read FCaller write SetCaller;
  end;

var
  frmCustomerFollowups: TfrmCustomerFollowups;
const
  // grouping constants
  cGroupByDay     = 1;
  cGroupByWeek    = 2;
  cGroupByMonth   = 3;
  cGroupByQuarter = 4;
  cGroupByYear    = 5;

implementation

uses
  StrUtils, ufrmDateRange, uGridOperations, udmCustomerFollowups, ufrmAbout,
  uVersioning, ufrmCustomerAllFollowUpsNJA;

{$R *.dfm}

procedure TfrmCustomerFollowups.FormCreate(Sender: TObject);
begin
  FormRev := '1.1j';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmCustomerFollowups.FormShow(Sender: TObject);
var
  AItemList: TcxFilterCriteriaItemList;
begin
  inherited;

  var sFollowUpSource: String := 'Cab';
  if FCaller = 'AccountManager' then sFollowUpSource := 'AM';

  tvFollowUps.DataController.Filter.BeginUpdate;
  try
    tvFollowUps.DataController.Filter.Root.Clear;
    AItemList := tvFollowUps.DataController.Filter.Root.AddItemList(fboOr);
    AItemList.AddItem(tvFollowUpsFollowUpSource, foEqual, sFollowUpSource,sFollowUpSource);
    AItemList.AddItem(tvFollowUpsFollowUpSource, foEqual, 'Admin','Admin');
  finally
    tvFollowUps.DataController.Filter.Active := True;
    tvFollowUps.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvFollowUps);

  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(Now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));

  cxTabControl1Change(self);
end;

procedure TfrmCustomerFollowups.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding, StartTime: TDateTime;
  TotalTime: integer;
begin
  inherited;
  StartTime := 0;
  try
    Screen.Cursor := crSQLWait;
    tvFollowUps.DataController.DataSource := nil;
    StartTime := Now;
    Self.ShowStatusMsg('Loading grid view...');
    btnDateRange.Enabled := False;

    if cxTabControl1.TabIndex < 2 then
      tvFollowUps.DateTimeHandling.Grouping := dtgByDate
    else
      tvFollowUps.DateTimeHandling.Grouping := dtgByDateAndTime;

    // Sold - YTD   set grouping based on tab
    if (cxTabControl1.TabIndex >= 0) AND (cxTabControl1.TabIndex <= 6) then
    begin
      // current week
      if cxTabControl1.TabIndex = 0 then
      begin
        tvFollowUpsEntryDate.Tag := 0;
        tvFollowUpsEntryDate.GroupIndex := -1;
      end
      // last week
      else
      if cxTabControl1.TabIndex = 1 then
      begin
        tvFollowUpsEntryDate.Tag := 0;
        tvFollowUpsEntryDate.GroupIndex := -1;
      end
      // group by day
      else
        if cxTabControl1.TabIndex = 2 then
      begin
        tvFollowUpsEntryDate.Tag := cGroupByDay;
        tvFollowUpsEntryDate.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end
      // group by week
      else
        if cxTabControl1.TabIndex = 3 then
      begin
        tvFollowUpsEntryDate.Tag := cGroupByWeek;
        tvFollowUpsEntryDate.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end
      // group by month
      else
      if cxTabControl1.TabIndex = 4 then
      begin
        tvFollowUpsEntryDate.Tag := cGroupByMonth;
        tvFollowUpsEntryDate.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end
      // group by quarter
      else
      if cxTabControl1.TabIndex = 5 then
      begin
        tvFollowUpsEntryDate.Tag := cGroupByQuarter;
        tvFollowUpsEntryDate.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end
      // group by year
      else
      if cxTabControl1.TabIndex = 6 then
      begin
        tvFollowUpsEntryDate.Tag := cGroupByYear;
        tvFollowUpsEntryDate.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end;

      lvFollowUps.GridView:= tvFollowUps;

      qryFollowUps.Close;
      // current week
      if (cxtabControl1.TabIndex = 0) then
      begin
      //Set Week variable equal to beginning and ending dates of week
        WeekBeginning := StartOfTheWeek(DateOf(Now));
        WeekEnding    := EndOfTheWeek(DateOf(Now));

        qryFollowUps.ParamByName('DateFrom').AsDateTime := WeekBeginning;
        qryFollowUps.ParamByName('DateTo').AsDateTime := WeekEnding;

        lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
      end
      //  last week
      else
      if  (cxtabControl1.TabIndex = 1) then
      begin
        //Set Week variable equal to beginning and ending dates of week
        WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
        WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);

        qryFollowUps.ParamByName('DateFrom').AsDateTime := WeekBeginning;
        qryFollowUps.ParamByName('DateTo').AsDateTime := WeekEnding;

        lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
      end
      //other views
      else
      begin
        qryFollowUps.ParamByName('DateFrom').AsDateTime := YearBeginning;
        qryFollowUps.ParamByName('DateTo').AsDateTime := YearEnding;

        lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      end;
      qryFollowUps.Open
    end;
  finally
  	// free resources
    TotalTime:= SecondsBetween(StartTime, Now);
    Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');
    tvFollowUps.DataController.DataSource := dsFollowups;
    btnCollapseAll.Click;
    Screen.Cursor:= crDefault;
  end;  // try/finally
  btnRefreshGrid.Click;
end;

procedure TfrmCustomerFollowups.btnRefreshGridClick(Sender: TObject);
begin
  inherited;
  cxTabControl1Change(self);
end;

procedure TfrmCustomerFollowups.btnExpandAllClick(Sender: TObject);
begin
  inherited;
end;

// custom compare for  mo/ qtr/ yr
procedure TfrmCustomerFollowups.DataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
//  T,V: TDateTime;
begin
  inherited;
    //group by day
  if (TcxGridDBTableView(lvFollowUps.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvFollowUps.GridView).Items[AItemIndex].Tag = cGroupByDay) and
        (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
          (TcxGridDBTableView(lvFollowUps.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare := VarCompare(FormatDateTime('mm/dd/yyyy',(V1)), FormatDateTime('mm/dd/yyyy',(V2)));
  end
  else
    //group by week
  if (TcxGridDBTableView(lvFollowUps.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvFollowUps.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
        (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
          (TcxGridDBTableView(lvFollowUps.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(lvFollowUps.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvFollowUps.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
        (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
          (TcxGridDBTableView(lvFollowUps.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(lvFollowUps.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvFollowUps.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
        (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
          (TcxGridDBTableView(lvFollowUps.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    Compare := VarCompare(StartDateOfQuarter(V1{, True}), StartDateOfQuarter(V2{, True}));
  end
  //group by year
  else
  if (TcxGridDBTableView(lvFollowUps.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvFollowUps.GridView).Items[AItemIndex].Tag = cGroupByYear) and
        (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
          (TcxGridDBTableView(lvFollowUps.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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
      Compare := -1
  end
  else
    if VarType(V2) = varNull then
      Compare := 1
    else
      Compare := VarCompare(V1, V2);
end;

// show custom group text
procedure TfrmCustomerFollowups.tvFollowUpsCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvFollowUps.GridView).ItemCount - 1 do
  begin   // Iterate
    // by week tag = 1
    if (Pos(TcxGridDBTableView(lvFollowUps.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
         (TcxGridDBTableView(lvFollowUps.GridView).Items[I].Tag = cGroupByDay) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Day: ' + DateToStr(TDate(AViewInfo.GridRecord.Values[I]));
      end else
        AViewInfo.Text := 'Daye: (BLANK) ';
    end
    else
    // by week tag = 2
    if (Pos(TcxGridDBTableView(lvFollowUps.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
         (TcxGridDBTableView(lvFollowUps.GridView).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end
    // by month tag = 3
    else
    if (Pos(TcxGridDBTableView(lvFollowUps.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
        (TcxGridDBTableView(lvFollowUps.GridView).Items[I].Tag = cGroupByMonth) then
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
    if (Pos(TcxGridDBTableView(lvFollowUps.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
        (TcxGridDBTableView(lvFollowUps.GridView).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=5
    else
    if (Pos(TcxGridDBTableView(lvFollowUps.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
        (TcxGridDBTableView(lvFollowUps.GridView).Items[I].Tag = cGroupByYear) then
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


procedure TfrmCustomerFollowups.tvFollowUpsDblClick(Sender: TObject);
var
  frmCustomerAllFollowUpsNJA: TfrmCustomerAllFollowUpsNJA;
  iRecordID, iContractorID : integer;
  stFilterStream : TMemoryStream;
  sContractorName : String;
begin
  inherited;
  Screen.Cursor := crSQLWait;

  iRecordID := tvFollowUps.Controller.SelectedRecords[0].RecordIndex;

  stFilterStream := TMemoryStream.Create;
  stFilterStream.Position := 0;
  tvFollowUps.DataController.Filter.SaveToStream(stFilterStream);

  iContractorID := StrToIntDef(VarToStr(tvFollowUps.DataController.GetValue(iRecordID, tvFollowUpsContractorID.Index)),0);
  if iContractorID = 0 then
  begin
    sContractorName := VarToStr(tvFollowUps.DataController.GetValue(iRecordID, tvFollowUpsContractor.Index));
  end;

  frmCustomerAllFollowUpsNJA := TfrmCustomerAllFollowUpsNJA.Create(Self);
  try
    frmCustomerAllFollowUpsNJA.ContractorID := iContractorID;
    frmCustomerAllFollowUpsNJA.ContractorName := sContractorName;
    frmCustomerAllFollowUpsNJA.ShowModal;
  finally
    frmCustomerAllFollowUpsNJA.Release;
  end;
  stFilterStream.Free;
  Screen.Cursor := crDefault;
end;

procedure TfrmCustomerFollowups.grdFinalizedSalesReportYearToDatePercentOfTotal_FinalizedAmountGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: String);
begin
  inherited;
  AText:= StringReplace(AText, '$', '', [rfReplaceAll]);
  if AText <> '' then
    AText:= LeftStr(AText, Pos('.', AText) + 4) + '%';
end;

procedure TfrmCustomerFollowups.btnDateRangeClick(Sender: TObject);
var
  frmDateRange: TfrmDateRange;
begin
  inherited;
  frmDateRange := TfrmDateRange.Create(Self);
  try
    frmDateRange.Top := btnDateRange.Top + 20;
    frmDateRange.Left := btnDateRange.Left + btnDateRange.Width;

    if frmDateRange.ShowModal = mrOK then
    begin
      YearBeginning := frmDateRange.dtStartDate;
      YearEnding    := frmDateRange.dtEndDate;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      cxTabControl1Change(cxTabControl1);
    end;
  finally
    frmDateRange.Release;
  end;
end;

procedure TfrmCustomerFollowups.tvFollowUpsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

// return the quarter a date is in
function TfrmCustomerFollowups.GetDateQuarterValue(ADate: TDateTime): String;
var
  sqtr, sYr: string;
  i, iQtr: integer;
begin
  iQtr := 0;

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
function TfrmCustomerFollowups.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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

procedure TfrmCustomerFollowups.btnExportToExcelClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
      ExportGridToExcel(SaveDialog1.FileName, grdFollowUps, False, True, True, 'xls');
  end;
end;

procedure TfrmCustomerFollowups.SetCaller(const Value: String);
begin
  FCaller := Value;
end;

function TfrmCustomerFollowups.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear), StartMonthOfQuarter(Adate), 1);
end;

end.
