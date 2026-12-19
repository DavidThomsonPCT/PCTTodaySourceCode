unit ufrmApplianceProviderandBrands;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxSkinscxPCPainter, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB,
  cxDBData, cxTextEdit, cxCurrencyEdit, cxCalendar, cxCalc, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, cxPC, dxPSCore, dxPScxCommon,
   cxGridCustomPopupMenu, cxGridPopupMenu, cxContainer, cxLabel,
  ToolWin, cxGridExportLink, DateUtils, cxDateUtils, PCTExpandAll,
  PCTCollapseAll, cxVariants, PCTPageSetup, PCTPrintPreview, PCTPrint,
  JvCreateProcess, cxDBLookupComboBox, cxLookAndFeels, cxLookAndFeelPainters,
  cxNavigator, dxDateRanges, MidasLib,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPScxDBEditorLnks, dxPSTextLnk,
  dxScrollbarAnnotations, Data.Win.ADODB, cxHyperLinkEdit, cxImageComboBox,
  Datasnap.DBClient, Datasnap.Provider, dxBarBuiltInMenu, dxPSPrVwAdv,
  dxPSPrVwRibbon, Vcl.AppEvnts;

type
  TfrmApplianceProviderandBrands = class(TPCTSecureForm)
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter1: TdxComponentPrinter;
    cxTabControl1: TcxTabControl;
    SaveDialog1: TSaveDialog;
    JvCreateProcess: TJvCreateProcess;
    dxComponentPrinter1Link1: TdxGridReportLink;
    grdOverview: TcxGrid;
    tvOverview: TcxGridDBTableView;
    lvOverview: TcxGridLevel;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefresh: TToolButton;
    btnResetFilters: TToolButton;
    ToolButton4: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton5: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExport: TToolButton;
    btnDateRange: TToolButton;
    ToolButton3: TToolButton;
    lblDateRange: TcxLabel;
    Panel1: TPanel;
    qryApplianceProviderandBrands: TADOQuery;
    dsApplianceProviderandBrands: TDataSource;
    tvOverviewID: TcxGridDBColumn;
    tvOverviewJobNum: TcxGridDBColumn;
    tvOverviewPart: TcxGridDBColumn;
    tvOverviewMarkets: TcxGridDBColumn;
    tvOverviewContractor: TcxGridDBColumn;
    tvOverviewJob_Name: TcxGridDBColumn;
    tvOverviewJob_Location: TcxGridDBColumn;
    tvOverviewSales_Initial: TcxGridDBColumn;
    tvOverviewFinalized_Sales: TcxGridDBColumn;
    tvOverviewFinalized_Sales_Amount_Gross: TcxGridDBColumn;
    tvOverviewLF_Size_Final: TcxGridDBColumn;
    tvOverviewJobFolderLink: TcxGridDBColumn;
    tvOverviewRequiresAppliances: TcxGridDBColumn;
    tvOverviewProvider: TcxGridDBColumn;
    tvOverviewRefrigerator: TcxGridDBColumn;
    tvOverviewRange: TcxGridDBColumn;
    tvOverviewCooktop: TcxGridDBColumn;
    tvOverviewHood: TcxGridDBColumn;
    tvOverviewOven: TcxGridDBColumn;
    tvOverviewMicrowave: TcxGridDBColumn;
    tvOverviewWarmingDrawer: TcxGridDBColumn;
    tvOverviewDishwasher: TcxGridDBColumn;
    tvOverviewCompactor: TcxGridDBColumn;
    tvOverviewUCRefrigerator: TcxGridDBColumn;
    tvOverviewUCBeverage: TcxGridDBColumn;
    tvOverviewWineCooler: TcxGridDBColumn;
    tvOverviewUCIceMaker: TcxGridDBColumn;
    tvOverviewCoffeeMaker: TcxGridDBColumn;
    tvOverviewWashingMachine: TcxGridDBColumn;
    tvOverviewDryer: TcxGridDBColumn;
    cdsApplianceProviderandBrands: TClientDataSet;
    dspApplianceProviderandBrands: TDataSetProvider;
    cdsApplianceProviderandBrandsID: TBCDField;
    cdsApplianceProviderandBrandsJobNum: TFloatField;
    cdsApplianceProviderandBrandsPart: TWideStringField;
    cdsApplianceProviderandBrandsMarkets: TWideStringField;
    cdsApplianceProviderandBrandsContractor: TWideStringField;
    cdsApplianceProviderandBrandsJob_Name: TWideStringField;
    cdsApplianceProviderandBrandsJob_Location: TWideStringField;
    cdsApplianceProviderandBrandsSales_Initial: TWideStringField;
    cdsApplianceProviderandBrandsFinalized_Sales: TDateTimeField;
    cdsApplianceProviderandBrandsFinalized_Sales_Amount_Gross: TBCDField;
    cdsApplianceProviderandBrandsLF_Size: TFloatField;
    cdsApplianceProviderandBrandsJobFolderLink: TWideStringField;
    cdsApplianceProviderandBrandsRequiresAppliances: TBooleanField;
    cdsApplianceProviderandBrandsProvider: TStringField;
    cdsApplianceProviderandBrandsJobID: TIntegerField;
    cdsApplianceProviderandBrandsRefrigerator: TStringField;
    cdsApplianceProviderandBrandsRange: TStringField;
    cdsApplianceProviderandBrandsCooktop: TStringField;
    cdsApplianceProviderandBrandsHood: TStringField;
    cdsApplianceProviderandBrandsOven: TStringField;
    cdsApplianceProviderandBrandsMicrowave: TStringField;
    cdsApplianceProviderandBrandsWarmingDrawer: TStringField;
    cdsApplianceProviderandBrandsDishwasher: TStringField;
    cdsApplianceProviderandBrandsCompactor: TStringField;
    cdsApplianceProviderandBrandsUCRefrigerator: TStringField;
    cdsApplianceProviderandBrandsUCBeverage: TStringField;
    cdsApplianceProviderandBrandsWineCooler: TStringField;
    cdsApplianceProviderandBrandsUCIceMaker: TStringField;
    cdsApplianceProviderandBrandsCoffeeMaker: TStringField;
    cdsApplianceProviderandBrandsWashingMachine: TStringField;
    cdsApplianceProviderandBrandsDryer: TStringField;
    cdsApplianceProviderandBrandsAppCount: TIntegerField;
    tvOverviewAppCount: TcxGridDBColumn;
    cdsApplianceProviderandBrandsApplianceBid: TBooleanField;
    cdsApplianceProviderandBrandsApplianceBidComment: TWideStringField;
    cdsApplianceProviderandBrandsNoApplianceBidReasonID: TIntegerField;
    cdsApplianceProviderandBrandsNoApplianceBidReason: TStringField;
    cdsApplianceProviderandBrandsApplianceStage: TStringField;
    cdsApplianceProviderandBrandsApplianceStageAmount: TFMTBCDField;
    cdsApplianceProviderandBrandsApplianceStageDate: TDateTimeField;
    tvOverviewApplianceBid: TcxGridDBColumn;
    tvOverviewApplianceBidComment: TcxGridDBColumn;
    tvOverviewNoApplianceBidReason: TcxGridDBColumn;
    tvOverviewApplianceStage: TcxGridDBColumn;
    tvOverviewApplianceStageAmount: TcxGridDBColumn;
    tvOverviewApplianceStageDate: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure btnRefreshClick(Sender: TObject);
    procedure btnResetFiltersClick(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure btnDateRangeClick(Sender: TObject);
    procedure tvOverviewCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvOverviewCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure tvOverviewDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure cdsApplianceProviderandBrandsCalcFields(DataSet: TDataSet);
    procedure tvOverviewDblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    YearBeginning,
    YearEnding: TDateTime;
  end;

const
  // grouping constants
  cGroupByWeek    = 2;
  cGroupByMonth   = 3;
  cGroupByQuarter = 4;
  cGroupByYear    = 5;

var
  frmApplianceProviderandBrands: TfrmApplianceProviderandBrands;
  LOCAL_APP_FOLDER:   String;
  SHARED_APP_FOLDER:  String;
  SHARED_ROOT_FOLDER: String;

implementation

uses
  udmApplianceProviderandBrands, StrUtils, ufrmDateRange, uGridOperations, ufrmAbout,
  uAssocExec, pctUserClass, uGasBinder, ufrmProgress, udmGasBinder,
  ufrmJobApplianceBrands;

{$R *.dfm}

// implement a date range
procedure TfrmApplianceProviderandBrands.btnDateRangeClick(Sender: TObject);
begin
  inherited;
  try
    if frmDateRange = nil then
      Application.CreateForm(TfrmDateRange, frmDateRange);

    frmDateRange.Top:= btnDateRange.Top + 20;
    frmDateRange.Left:= btnDateRange.Left + btnDateRange.Width;

    if frmDateRange.ShowModal = mrOK then
    begin
      YearBeginning := frmDateRange.dtStartDate;
      YearEnding    := frmDateRange.dtEndDate;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      cxTabControl1Change(cxTabControl1);
    end;
  finally
    FreeAndNil(frmDateRange);
  end;
end;

procedure TfrmApplianceProviderandBrands.btnExportClick(Sender: TObject);
begin
  inherited;
    with SaveDialog1 do
    begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute then
      ExportGridToExcel(SaveDialog1.FileName, grdOverview, False, True, True, 'xls');
  end;
end;

procedure TfrmApplianceProviderandBrands.btnRefreshClick(Sender: TObject);
begin
  inherited;
  cxTabControl1Change(self);
end;

procedure TfrmApplianceProviderandBrands.btnResetFiltersClick(Sender: TObject);
begin
  inherited;
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  LoadGridFromRegistry(TcxGridDBTableView(lvOverview.GridView));
  btnRefresh.Click;
end;

procedure TfrmApplianceProviderandBrands.FormCreate(Sender: TObject);
begin
  FormRev := '1.0i';
  inherited;
  WindowState := wsMaximized;

  LOCAL_APP_FOLDER   := '.\modules\';
  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';
end;

procedure TfrmApplianceProviderandBrands.FormShow(Sender: TObject);
begin
  inherited;
  tvOverview.DataController.Filter.BeginUpdate;
  try
    tvOverview.DataController.Filter.Root.Clear;
    tvOverview.DataController.Filter.Root.AddItem
          (tvOverviewRequiresAppliances, foEqual, '1','Yes');
  finally
    tvOverview.DataController.Filter.Active := True;
    tvOverview.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvOverview);

  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(Now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  cxTabControl1Change(self);
end;

 procedure TfrmApplianceProviderandBrands.cdsApplianceProviderandBrandsCalcFields(
  DataSet: TDataSet);
var
  CountThis: Integer;
begin
  inherited;
  CountThis := 0;
  if (Length(DataSet.FieldByName('Refrigerator').AsString) > 0) and
      not(ContainsText(DataSet.FieldByName('Refrigerator').AsString,'N/A')) then Inc(CountThis);

  if (Length(DataSet.FieldByName('Range').AsString) > 0) and
      not(ContainsText(DataSet.FieldByName('Range').AsString,'N/A')) then Inc(CountThis);

  if (Length(DataSet.FieldByName('Cooktop').AsString) > 0) and
      not(ContainsText(DataSet.FieldByName('Cooktop').AsString,'N/A')) then Inc(CountThis);

  if (Length(DataSet.FieldByName('Hood').AsString) > 0) and
      not(ContainsText(DataSet.FieldByName('Hood').AsString,'N/A')) then Inc(CountThis);

  if (Length(DataSet.FieldByName('Oven').AsString) > 0) and
      not(ContainsText(DataSet.FieldByName('Oven').AsString,'N/A')) then Inc(CountThis);

  if (Length(DataSet.FieldByName('Microwave').AsString) > 0) and
      not(ContainsText(DataSet.FieldByName('Microwave').AsString,'N/A')) then Inc(CountThis);

  if (Length(DataSet.FieldByName('Warming Drawer').AsString) > 0) and
      not(ContainsText(DataSet.FieldByName('Warming Drawer').AsString,'N/A')) then Inc(CountThis);

  if (Length(DataSet.FieldByName('Dishwasher').AsString) > 0) and
      not(ContainsText(DataSet.FieldByName('Dishwasher').AsString,'N/A')) then Inc(CountThis);

  if (Length(DataSet.FieldByName('Compactor').AsString) > 0) and
      not(ContainsText(DataSet.FieldByName('Compactor').AsString,'N/A')) then Inc(CountThis);

  if (Length(DataSet.FieldByName('UC Refrigerator').AsString) > 0) and
      not(ContainsText(DataSet.FieldByName('UC Refrigerator').AsString,'N/A')) then Inc(CountThis);

  if (Length(DataSet.FieldByName('UC Beverage').AsString) > 0) and
      not(ContainsText(DataSet.FieldByName('UC Beverage').AsString,'N/A')) then Inc(CountThis);

  if (Length(DataSet.FieldByName('Wine Cooler').AsString) > 0) and
      not(ContainsText(DataSet.FieldByName('Wine Cooler').AsString,'N/A')) then Inc(CountThis);

  if (Length(DataSet.FieldByName('UC Ice Maker').AsString) > 0) and
      not(ContainsText(DataSet.FieldByName('UC Ice Maker').AsString,'N/A')) then Inc(CountThis);

  if (Length(DataSet.FieldByName('Coffee Maker').AsString) > 0) and
      not(ContainsText(DataSet.FieldByName('Coffee Maker').AsString,'N/A')) then Inc(CountThis);

  if (Length(DataSet.FieldByName('Washing Machine').AsString) > 0) and
      not(ContainsText(DataSet.FieldByName('Washing Machine').AsString,'N/A')) then Inc(CountThis);

  if (Length(DataSet.FieldByName('Dryer').AsString) > 0) and
      not(ContainsText(DataSet.FieldByName('Dryer').AsString,'N/A')) then Inc(CountThis);

  DataSet.FieldByName('AppCount').AsInteger := CountThis;
end;

procedure TfrmApplianceProviderandBrands.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
  i: Integer;
  j: Integer;
begin
  inherited;

  Screen.Cursor := crSQLWait;
  Self.ShowStatusMsg('Loading Appliance Overview Data...');
  dxComponentPrinter1Link1.ReportTitle.Text := 'Appliance Overview';
  lvOverview.GridView:= tvOverview;

  btnDateRange.Enabled := (cxTabControl1.TabIndex > 1);

  tvOverviewFinalized_Sales.GroupIndex := 0;
  tvOverviewID.SortIndex := 1;

  if (cxTabControl1.TabIndex < 2) then
    tvOverviewFinalized_Sales.DateTimeGrouping := dtgbyDate
  else
    tvOverviewFinalized_Sales.DateTimeGrouping := dtgbyDateAndTime;

  if cxTabControl1.TabIndex = 2 then tvOverviewFinalized_Sales.Tag := cGroupByWeek ;
  if cxTabControl1.TabIndex = 3 then tvOverviewFinalized_Sales.Tag := cGroupByMonth;
  if cxTabControl1.TabIndex = 4 then tvOverviewFinalized_Sales.Tag := cGroupByQuarter;
  if cxTabControl1.TabIndex = 5 then tvOverviewFinalized_Sales.Tag := cGroupByYear;

  lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
  cdsApplianceProviderandBrands.Close;

  if (cxtabControl1.TabIndex = 0) then
  begin
    WeekBeginning := StartOfTheWeek(DateOf(Now));
    WeekEnding    := EndOfTheWeek(DateOf(Now));
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
    qryApplianceProviderandBrands.Parameters.ParamByName('FromDate').Value := WeekBeginning;
    qryApplianceProviderandBrands.Parameters.ParamByName('ToDate').Value := WeekEnding;
  end
  else
  if  (cxtabControl1.TabIndex = 1) then
  begin
    WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
    WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
    qryApplianceProviderandBrands.Parameters.ParamByName('FromDate').Value := WeekBeginning;
    qryApplianceProviderandBrands.Parameters.ParamByName('ToDate').Value := WeekEnding;
  end
  else
  begin
    lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
    qryApplianceProviderandBrands.Parameters.ParamByName('FromDate').Value := YearBeginning;
    qryApplianceProviderandBrands.Parameters.ParamByName('ToDate').Value := YearEnding;
  end;

  cdsApplianceProviderandBrands.Open;
  // free resources
  PCTCollapseAll1.Click;
  Screen.Cursor:= crDefault;
  Self.ShowStatusMsg(' ');
end;

// return the quarter a date is in
function TfrmApplianceProviderandBrands.GetDateQuarterValue(ADate: TDateTime): String;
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
function TfrmApplianceProviderandBrands.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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

procedure TfrmApplianceProviderandBrands.tvOverviewCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmApplianceProviderandBrands.tvOverviewCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvOverview.GridView).ItemCount - 1 do
  begin   // Iterate
     // check column text against grouping text and grouping columns tag #
    // by week tag=1
    if (Pos(TcxGridDBTableView(lvOverview.GridView).Items[I].Caption, AViewInfo.Text) > 0 {= cRangeByWeek}) and
         (TcxGridDBTableView(lvOverview.GridView).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end
    // by month tag=2
    else
    if (Pos(TcxGridDBTableView(lvOverview.GridView).Items[I].Caption, AViewInfo.Text) > 0 {=cRangeByMonth}) and
        (TcxGridDBTableView(lvOverview.GridView).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=3
    else
    if (Pos(TcxGridDBTableView(lvOverview.GridView).Items[I].Caption, AViewInfo.Text) > 0 {= cRangeByQuarter}) and
        (TcxGridDBTableView(lvOverview.GridView).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=4
    else
    if (Pos(TcxGridDBTableView(lvOverview.GridView).Items[I].Caption, AViewInfo.Text) > 0 {= cRangeByYear}) and
        (TcxGridDBTableView(lvOverview.GridView).Items[I].Tag = cGroupByYear) then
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

procedure TfrmApplianceProviderandBrands.tvOverviewDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
begin
  inherited;
    //group records with the same week
    if (TcxGridDBTableView(lvOverview.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvOverview.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvOverview.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear2, AMonth2, ADay);
      Compare := VarCompare(EndoftheWeek(V1), EndOfTheWeek(V2));
    end
    //group records with the same month
    else
    if (TcxGridDBTableView(lvOverview.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvOverview.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvOverview.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
    end
    // group records by quarter
    else
    if (TcxGridDBTableView(lvOverview.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvOverview.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvOverview.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare := VarCompare(EndDateOfQuarter(V1, True), EndDateOfQuarter(v2, True));
    end
    //group records with the same year
    else
    if (TcxGridDBTableView(lvOverview.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvOverview.GridView).Items[AItemIndex].Tag = cGroupByYear) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvOverview.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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
      end else
      if VarType(V2) = varNull then
        Compare := -1
      else
        Compare := VarCompare(V1, V2);
end;

procedure TfrmApplianceProviderandBrands.tvOverviewDblClick(Sender: TObject);
var
  iRecordID, FID : Integer;
  frmJobApplianceBrands : TfrmJobApplianceBrands;
  FBookMark : TBookmark;
  sJobID: string;
begin
  Screen.Cursor := crSQLWait;
  FID := -1;
  try
    iRecordID := tvOverview.Controller.SelectedRecords[0].RecordIndex;
    FID := StrToIntDef(VarToStr(tvOverview.DataController.GetValue(iRecordID, tvOverviewID.Index)),0);
    FBookMark := TcxGridDBTableView(grdOverview.ActiveView).DataController.DataSet.BookMark;

    sJobID := VarToStr(tvOverview.DataController.GetValue(iRecordID, tvOverviewID.Index));

    tvOverview.Controller.GoToNext(False);
    iRecordID := tvOverview.Controller.SelectedRecords[0].RecordIndex;
//    FID := StrToIntDef(VarToStr(tvOverview.DataController.GetValue(iRecordID, tvOverviewID.Index)),0);

    frmJobApplianceBrands := TfrmJobApplianceBrands.Create(Self);
    try
    frmJobApplianceBrands := TfrmJobApplianceBrands.Create(Self);
    frmJobApplianceBrands.JobID := StrToIntDef(sJobID,-1);
    frmJobApplianceBrands.UserID := gasBinder.UserID;
    frmJobApplianceBrands.ShowModal;
    finally
    frmJobApplianceBrands.Release;
    end;
  finally
    cdsApplianceProviderandBrands.Close;
    cdsApplianceProviderandBrands.Open;

    TcxGridDBTableView(grdOverview.ActiveView).DataController.DataSet.BookMark := FBookMark;

	  if tvOverview.DataController.Search.Locate(tvOverviewID.Index, IntToStr(FID)) then
    begin
      if not(tvOverview.Controller.FocusedRow.IsData) then
      begin
        tvOverview.Controller.FocusedRow.Expand(false);
        tvOverview.Controller.GoToNext(False);
      end;
    end
    else
    begin
      tvOverview.Controller.GoToNext(true);
      tvOverview.Controller.FocusedRow.Expand(false);
    end;
    tvOverview.Controller.MakeFocusedRecordVisible;
    Screen.Cursor := crDefault;
  end;
end;

function TfrmApplianceProviderandBrands.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear),
              StartMonthOfQuarter(Adate), 1);
end;

function TfrmApplianceProviderandBrands.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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
