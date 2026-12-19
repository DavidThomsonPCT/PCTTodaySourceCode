unit ufrmCommissionsReport;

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
  cxNavigator, dxDateRanges, System.UITypes,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxBarBuiltInMenu, dxScrollbarAnnotations,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts;

type
  TfrmCommissionsReport = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefresh: TToolButton;
    btnResetFilters: TToolButton;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    ToolButton2: TToolButton;
    btnDateRange: TToolButton;
    btnExport: TToolButton;
    ToolButton3: TToolButton;
    lblDateRange: TcxLabel;
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter1: TdxComponentPrinter;
    cxTabControl1: TcxTabControl;
    SaveDialog1: TSaveDialog;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    JvCreateProcess: TJvCreateProcess;
    dxComponentPrinter1Link1: TdxGridReportLink;
    grdCommissionsReport: TcxGrid;
    gvCommissions: TcxGridDBTableView;
    gvCommissionsJobNum: TcxGridDBColumn;
    gvCommissionsPart: TcxGridDBColumn;
    gvCommissionsSales_Class: TcxGridDBColumn;
    gvCommissionsBidtype: TcxGridDBColumn;
    gvCommissionsContractor: TcxGridDBColumn;
    gvCommissionsBuyer: TcxGridDBColumn;
    gvCommissionsOwner: TcxGridDBColumn;
    gvCommissionsJob_Name: TcxGridDBColumn;
    gvCommissionsstreet_num: TcxGridDBColumn;
    gvCommissionsstreet_name: TcxGridDBColumn;
    gvCommissionsJob_Location: TcxGridDBColumn;
    gvCommissionsSales_Initial: TcxGridDBColumn;
    gvCommissionsDepartment: TcxGridDBColumn;
    gvCommissionsteam: TcxGridDBColumn;
    gvCommissionsTotalTimeOnJob: TcxGridDBColumn;
    gvCommissionsTotalTimeOnJobEng: TcxGridDBColumn;
    gvCommissionsbidlogtype: TcxGridDBColumn;
    gvCommissionsbidsubmitted: TcxGridDBColumn;
    gvCommissionsbidamount: TcxGridDBColumn;
    gvCommissionsLFbid: TcxGridDBColumn;
    gvCommissionsNumber_Of_Units: TcxGridDBColumn;
    gvCommissionsctJobID: TcxGridDBColumn;
    gvCommissionsApproved_Sales: TcxGridDBColumn;
    gvCommissionsSales_Amount: TcxGridDBColumn;
    gvCommissionsLF_SIZE: TcxGridDBColumn;
    gvCommissionsFinalized_Sales: TcxGridDBColumn;
    gvCommissionsFinalized_Sales_Amount: TcxGridDBColumn;
    gvCommissionsLF_Size_Final: TcxGridDBColumn;
    gvCommissionsFactor: TcxGridDBColumn;
    gvCommissionsJobMargin: TcxGridDBColumn;
    gvCommissionsbidresultdate: TcxGridDBColumn;
    gvCommissionsbidresult: TcxGridDBColumn;
    gvCommissionsClose_Detail_ID: TcxGridDBColumn;
    gvCommissionsawardedto: TcxGridDBColumn;
    gvCommissionsawardreason: TcxGridDBColumn;
    gvCommissionsStaticStatus: TcxGridDBColumn;
    gvCommissionsStaticStatusDetail: TcxGridDBColumn;
    gvCommissionsLost_Sales_Date: TcxGridDBColumn;
    gvCommissionsSite_Ready_Date: TcxGridDBColumn;
    gvCommissionsCity_Region: TcxGridDBColumn;
    gvCommissionsSub_Region: TcxGridDBColumn;
    gvCommissionsCounty: TcxGridDBColumn;
    gvCommissionsLead_Type: TcxGridDBColumn;
    gvCommissionslead_category: TcxGridDBColumn;
    gvCommissionslead_source: TcxGridDBColumn;
    gvCommissionslead_provider: TcxGridDBColumn;
    gvCommissionsDeposit_Invoiced: TcxGridDBColumn;
    gvCommissionsDeposit_Received: TcxGridDBColumn;
    gvCommissionsShipped: TcxGridDBColumn;
    grdCommissionsReportLevel1: TcxGridLevel;
    gvCommissionsCabinetCost: TcxGridDBColumn;
    gvCommissionsComputerCost: TcxGridDBColumn;
    gvCommissionsTotalCost: TcxGridDBColumn;
    gvCommissionsMfg_Start: TcxGridDBColumn;
    gvCommissionsDesign_Deposit_Received: TcxGridDBColumn;
    gvCommissionsConstruction_Type: TcxGridDBColumn;
    gvCommissionsFinalized_Sales_Amount_Gross: TcxGridDBColumn;
    gvCommissionsTotalTime_Calc_Final_DesEng: TcxGridDBColumn;
    gvCommissionsTrueJobMargin: TcxGridDBColumn;
    gvCommissionsMarkupAmount: TcxGridDBColumn;
    gvCommissionsCabinetsCost: TcxGridDBColumn;
    gvCommissionsOptionsCost: TcxGridDBColumn;
    gvCommissionsFinishCost: TcxGridDBColumn;
    gvCommissionsDeliveryCost: TcxGridDBColumn;
    gvCommissionsInstallCost: TcxGridDBColumn;
    gvCommissionsTouchUpCost: TcxGridDBColumn;
    gvCommissionsReferralCost: TcxGridDBColumn;
    ToolButton7: TToolButton;
    gvCommissionsGreen_Folder_Completed: TcxGridDBColumn;
    gvCommissionsCloset_Bid: TcxGridDBColumn;
    gvCommissionsCloset_Bid_Amount: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure btnRefreshClick(Sender: TObject);
    procedure btnResetFiltersClick(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure gvCommissionsDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure gvCommissionsCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure btnDateRangeClick(Sender: TObject);
    procedure gvCommissionsCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure mitmAboutClick(Sender: TObject);
    procedure gvCommissionsDblClick(Sender: TObject);
    procedure ExecuteApp(sAppName, sPath: String);
    procedure GetLatestAppVersion(sSentAppName: String);
    procedure gvCommissionsDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure gvCommissionsTrueJobMarginGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvCommissionsTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems21GetText(
      Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
      var AText: string);
  private
    { Private declarations }
  public
    { Public declarations }
    YearBeginning,
    YearEnding: TDateTime;
    sFinalizedAmount, sTotalTime, sCaller : String;
    bShipped : Boolean;
  end;

const
  // grouping constants
  cGroupByWeek    = 2;   
  cGroupByMonth   = 3;
  cGroupByQuarter = 4;
  cGroupByYear    = 5;

var
  frmCommissionsReport: TfrmCommissionsReport;
  LOCAL_APP_FOLDER:   String;
  SHARED_APP_FOLDER:  String;
  SHARED_ROOT_FOLDER: String;

implementation

uses udmCommissionsReport, StrUtils, ufrmDateRange, uGridOperations, ufrmAbout,
  uAssocExec, pctUserClass, uGasBinder, ufrmProgress, udmGasBinder;

{$R *.dfm}

procedure TfrmCommissionsReport.btnDateRangeClick(Sender: TObject);
begin
  inherited;
  try
    if frmDateRange = nil then Application.CreateForm(TfrmDateRange, frmDateRange);
    frmDateRange.Top:= btnDateRange.Top + 20; //page header height = 20;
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
  end;  // try/finally
end;

procedure TfrmCommissionsReport.btnExportClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute then
      ExportGridToExcel(SaveDialog1.FileName, grdCommissionsReport, False, True, True, 'xls');
  end;
end;

procedure TfrmCommissionsReport.btnRefreshClick(Sender: TObject);
begin
  inherited;
  cxTabControl1Change(self);
end;

procedure TfrmCommissionsReport.btnResetFiltersClick(Sender: TObject);
begin
  inherited;
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  LoadGridFromRegistry(TcxGridDBTableView(grdCommissionsReportLevel1.GridView));
  btnRefresh.Click;
end;

procedure TfrmCommissionsReport.FormCreate(Sender: TObject);
begin
  FormRev := '1.3l';
  inherited;
  TdxVisualRefinements.Reset;
  WindowState := wsMaximized;

  LOCAL_APP_FOLDER   := '.\modules\';
  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';
end;

procedure TfrmCommissionsReport.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(gvCommissions);

  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(Now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  cxTabControl1Change(self);
  dmCommissionsReport.tblCloseDetail.Open;
  dmCommissionsReport.tblRegion.Open;
  dmCommissionsReport.tblLeadTypes.Open;
  dmCommissionsReport.tblLeadCategories.Open;
  dmCommissionsReport.tblLostStage.Open;
end;

 procedure TfrmCommissionsReport.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
  sSQL: String;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  Self.ShowStatusMsg('Loading shipped view...');
  btnDateRange.Enabled := False;
  dxComponentPrinter1Link1.ReportTitle.Text := 'Delivery Sales';
  gvCommissionsFinalized_Sales.GroupIndex   := -1;
  gvCommissionsShipped.GroupIndex   := 0;
    // Sold - YTD   set grouping based on tab
  if (cxTabControl1.TabIndex >= 0) AND (cxTabControl1.TabIndex <= 6) then
  begin
    // current week
    if cxTabControl1.TabIndex = 0 then
    begin
      gvCommissionsSales_Initial.Tag := 0;
      gvCommissionsSales_Initial.GroupIndex := 1; // was 1
      gvCommissionsShipped.GroupIndex := 0;              // was -1
      gvCommissionsBidtype.GroupIndex := - 1;
    end;

    // last week
    if cxTabControl1.TabIndex = 1 then
    begin
      gvCommissionsSales_Initial.Tag := 0;
      gvCommissionsSales_Initial.GroupIndex := 1;
      gvCommissionsShipped.GroupIndex := 0;
      gvCommissionsBidtype.GroupIndex := - 1;
    end;
    // group by week
    if cxTabControl1.TabIndex = 2 then
    begin
      gvCommissionsShipped.Tag := cGroupByWeek;
      gvCommissionsShipped.GroupIndex := 0;
      gvCommissionsBidtype.GroupIndex := - 1;
      btnDateRange.Enabled := True;
    end
    // group by month
    else
    if cxTabControl1.TabIndex = 3 then
    begin
      gvCommissionsShipped.Tag := cGroupByMonth;
      gvCommissionsShipped.GroupIndex := 0;
      gvCommissionsBidtype.GroupIndex := - 1;
      btnDateRange.Enabled := True;
    end
    // group by quarter
    else
    if cxTabControl1.TabIndex = 4 then
    begin
      gvCommissionsShipped.Tag := cGroupByQuarter;
      gvCommissionsShipped.GroupIndex := 0;
      gvCommissionsBidtype.GroupIndex := - 1;
      btnDateRange.Enabled := True;
    end
    // group by year
    else
    if cxTabControl1.TabIndex = 5 then
    begin
      gvCommissionsShipped.Tag := cGroupByYear;
      gvCommissionsShipped.GroupIndex := 0;
      gvCommissionsBidtype.GroupIndex := - 1;
      btnDateRange.Enabled := True;
    end
    // group by markets
    else
    if cxTabControl1.TabIndex = 6 then
    begin
      gvCommissionsBidtype.GroupIndex := 0;
      gvCommissionsShipped.GroupIndex := - 1;
      btnDateRange.Enabled := True;
    end;

    lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
    grdCommissionsReportLevel1.GridView:= gvCommissions;
    with dmCommissionsReport.qryFinalizedSales do
    begin
      Close;
      SQL.Clear;
      sSql :=
      {$region 'SQL'}
        'SELECT JobNum '+
        '  ,Contractor '+
        '  ,Sales_Class '+
        '  ,Job_Name '+
        '  ,Buyer '+
        '  ,OWNER '+
        '  ,Part '+
        '  ,Approved_Sales '+
        '  ,Sales_Amount '+
        '  ,Sales_Initial '+
        '  ,LF_SIZE '+
        '  ,Job_Location '+
        '  ,Finalized_Sales '+
        '  ,Finalized_Sales_Amount '+
        '  ,LF_Size_Final '+
        '  ,TotalTimeOnJob '+
        '  ,TotalTimeOnJobEng '+
        '  ,Department '+
        '  ,Street_Name '+
        '  ,Street_Num '+
        '  ,LFbid '+
        '  ,bidsubmitted '+
        '  ,bidamount '+
        '  ,bidresult '+
        '  ,Number_Of_Units '+
        '  ,bidresultdate '+
        '  ,awardedto '+
        '  ,awardreason '+
        '  ,Lost_Sales_Date '+
        '  ,Lead_Category '+
        '  ,Lead_Source '+
        '  ,Lead_Provider '+
        '  ,Close_Detail_ID '+
        '  ,team '+
        '  ,bidtype '+
        '  ,bidlogtype '+
        '  ,Construction_Type '+
        '  ,ctjobid '+
        '  ,nextfollowupdate '+
        '  ,JobStage '+
        '  ,loggedin '+
        '  ,Site_Ready_Date '+
        '  ,Lead_Type '+
        '  ,Region '+
        '  ,County '+
        '  ,City_Region '+
        '  ,Sub_Region '+
        '  ,JobMargin '+
        '  ,Factor '+
        '  ,StaticStatus '+
        '  ,StaticStatusDetail '+
        '  ,Design_Deposit_Received '+
        '  ,Deposit_Received '+
        '  ,Deposit_Invoiced '+
        '  ,Cut_Job '+
        '  ,Mfg_Start '+
        '  ,Shipped '+
        '  ,Finalized_Sales_Amount_Gross '+
        '  ,CabinetCost '+
        '  ,ComputerCost '+
        '  ,TotalCost '+
        '  ,TotalTime_Calc_Final_DesEng '+
        '  ,TrueJobMargin '+
        '  ,MarkupAmount '+
        '  ,Green_Folder_Completed '+
        '  ,CabinetsCost '+
        '  ,OptionsCost '+
        '  ,FinishCost '+
        '  ,ReferralCost '+
        '  ,TouchupCost '+
        '  ,DeliveryCost '+
        '  ,InstallCost '+
        'FROM SalesReports_View ';
        {$endregion}

      if (cxtabControl1.TabIndex = 0) then
      begin
        WeekBeginning := StartOfTheWeek(DateOf(Now));
        WeekEnding    := EndOfTheWeek(DateOf(Now));
        sSql := sSql + ' WHERE (Shipped >= ''' + DateToStr(WeekBeginning) + ''') ';
        sSql := sSql + ' AND (Shipped <= ''' + DateToStr(WeekEnding) + ''') ';
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
      end
      //  last week
      else
      if  (cxtabControl1.TabIndex = 1) then
      begin
        WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
        WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);
        sSql := sSql + ' WHERE (Shipped >= ''' + DateToStr(WeekBeginning) + ''') ';
        sSql := sSql + ' AND (Shipped <= ''' + DateToStr(WeekEnding) + ''') ';
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
      end
      //other views
      else
      begin
        sSql := sSql + ' WHERE (Shipped >= ''' + DateToStr(YearBeginning) + ''') ';
        sSql := sSql + ' AND (Shipped <= ''' + DateToStr(YearEnding) + ''') ';
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      end;
      sSql := sSql + 'ORDER BY Shipped';
      Sql.Add(sSql);
      Open;
    end;    // with

    //SET FILTERS for PD
    if sCaller = 'Production' then
    begin
      with gvCommissions.DataController.Filter do
      begin
        Clear;
        gvCommissions.DataController.Filter.AddItem(Root,gvCommissionsSales_Initial, foEqual, 'PD', 'PD');
        Active := True;
      end;
    end;
  end;

  PCTCollapseAll1.Click;
  Screen.Cursor:= crArrow;
  Self.ShowStatusMsg(' ');
end;  // try/finally

// display filtered columns in sky blue
procedure TfrmCommissionsReport.gvCommissionsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCommissionsReport.gvCommissionsCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(grdCommissionsReportLevel1.GridView).ItemCount - 1 do
  begin   // Iterate
    // by week tag = 2
    if (Pos(TcxGridDBTableView(grdCommissionsReportLevel1.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
         (TcxGridDBTableView(grdCommissionsReportLevel1.GridView).Items[I].Tag = {1}cGroupByWeek) then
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
    if (Pos(TcxGridDBTableView(grdCommissionsReportLevel1.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
        (TcxGridDBTableView(grdCommissionsReportLevel1.GridView).Items[I].Tag = {2}cGroupByMonth) then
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
    if (Pos(TcxGridDBTableView(grdCommissionsReportLevel1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
        (TcxGridDBTableView(grdCommissionsReportLevel1.GridView).Items[I].Tag = {3}cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=5
    else
    if (Pos(TcxGridDBTableView(grdCommissionsReportLevel1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
        (TcxGridDBTableView(grdCommissionsReportLevel1.GridView).Items[I].Tag = {3}cGroupByYear) then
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

procedure TfrmCommissionsReport.gvCommissionsDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;

  //group by week
  if (TcxGridDBTableView(grdCommissionsReportLevel1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdCommissionsReportLevel1.GridView).Items[AItemIndex].Tag = cGroupByWeek){2} and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdCommissionsReportLevel1.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear2, AMonth2, ADay);
      Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
    end
  //group by month
  else
  if (TcxGridDBTableView(grdCommissionsReportLevel1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdCommissionsReportLevel1.GridView).Items[AItemIndex].Tag = cGroupByMonth{3}) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdCommissionsReportLevel1.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(grdCommissionsReportLevel1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(grdCommissionsReportLevel1.GridView).Items[AItemIndex].Tag = cGroupByQuarter{4}) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(grdCommissionsReportLevel1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
//      Compare := VarCompare(EndDateOfQuarter(V1, True), EndDateOfQuarter(V2, True));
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
  else
  if (TcxGridDBTableView(grdCommissionsReportLevel1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdCommissionsReportLevel1.GridView).Items[AItemIndex].Tag = cGroupByYear{5}) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdCommissionsReportLevel1.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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

procedure TfrmCommissionsReport.gvCommissionsDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
  // calc footer summaries
  procedure CalcFooterSummary;
  var V1, V2, V3, V4, V5, V6, AResult, BResult, CResult, DResult: Variant;
    ColCabCost, ColCompCost, ColFactor, ColFinalized, ColFinalized2, ColTotalCost,
    ColJobMargin, ColTimeOnJob, ColFinalDesTime, ColTrueJobMargin: TcxGridColumn;
    ASummary: TcxDataSummary;
  begin

    // year to date view
    if grdCommissionsReportLevel1.GridView = gvCommissions then begin
      ColCabCost  := gvCommissionsCabinetCost;
      ColCompCost := gvCommissionsComputerCost;
      ColFactor   := gvCommissionsFactor;

      ColFinalized  := gvCommissionsFinalized_Sales_Amount_Gross;
      ColFinalized2 := gvCommissionsFinalized_Sales_Amount;
      ColTotalCost  := gvCommissionsTotalCost;
      ColJobMargin  := gvCommissionsJobMargin;

      ColTimeOnJob      := gvCommissionsTotalTimeOnJob;
      ColFinalDesTime   := gvCommissionsTotalTime_Calc_Final_DesEng;

      ColTrueJobMargin  := gvCommissionsTrueJobMargin;

    end;

    ASummary := grdCommissionsReportLevel1.GridView.DataController.Summary;

    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColCabCost)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColCompCost)];

    V3  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColFinalized)];
    V4  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColTotalCost)];

    V5  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColTimeOnJob)];
    V6  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColFinalized2)];

    //Cabinet Markup
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then
        AResult :=   Round((V1 / V2) * 100)/100;  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFactor)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFactor)] := strToFloat('0.0');

    //Job Markup
    if (NOT VarIsNull(V3)) AND (NOT VarIsNull(V4)) then
    begin
      BResult := 0;
      if (V4 > 0) then
        BResult :=   Round((V3 / V4) * 100)/100;  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColJobMargin)] := strToFloat(BResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColJobMargin)] := strToFloat('0.0');

    //Job Margin
    if (NOT VarIsNull(V3)) AND (NOT VarIsNull(V4)) then
    begin
      CResult := 0;
      if (V3 > 0) then
        CResult :=   Round(((V3 - V4)/ V3) * 100)/100;  // V1 / V2;
//        CResult := Round((V3 - V4 / V3) * 100)/100;  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColTrueJobMargin)] := strToFloat(CResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColTrueJobMargin)] := strToFloat('0.0');

    //Revenue per Des Eng Time
    if (NOT VarIsNull(V5)) AND (NOT VarIsNull(V6)) then
    begin
      DResult := 0;
      if (V5 > 0) then
        DResult :=   Round((V6 / V5) * 100)/100;  //
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFinalDesTime)] := strToFloat(DResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFinalDesTime)] := strToFloat('0.0');

  end;

  // calc group summaries
  procedure CalcGropSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if grdCommissionsReportLevel1.GridView = gvCommissions then
        Result := gvCommissions.DataController.Groups
    end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V1, V2, V3, V4, V5, V6, AResult, BResult, CResult, DResult: Variant;
      ASummaryItems: TcxDataSummaryItems;
      ColCabCost, ColCompCost, ColFactor, ColFinalized, ColFinalized2,
      ColTotalCost, ColJobMargin, ColTimeOnJob,
      ColFinalDesTime, ColTrueJobMargin: TcxGridColumn;
    begin
      // year to date view
      if grdCommissionsReportLevel1.GridView = gvCommissions then
      begin
        ColCabCost  := gvCommissionsCabinetCost;
        ColCompCost := gvCommissionsComputerCost;
        ColFactor   := gvCommissionsFactor;

        ColFinalized  := gvCommissionsFinalized_Sales_Amount_Gross;
        ColFinalized2 := gvCommissionsFinalized_Sales_Amount;
        ColTotalCost  := gvCommissionsTotalCost;
        ColJobMargin  := gvCommissionsJobMargin;

        ColTimeOnJob      := gvCommissionsTotalTimeOnJob;
        ColFinalDesTime   := gvCommissionsTotalTime_Calc_Final_DesEng;

        ColTrueJobMargin  := gvCommissionsTrueJobMargin;
      end;
      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];

      //Cabinet Markup
      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colCabCost)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colCompCost)];
      AResult := 0;
      if (V2 > 0) then AResult := (Round((V1 / V2) * 100))/100;
      ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColFactor)] := AResult;

      //Job Markup
      V3 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColFinalized)];
      V4 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColTotalCost)];
      BResult := 0;
      if (V4 > 0) then BResult := (Round((V3 / V4) * 100))/100;
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColJobMargin)] := BResult;

      //True Job Margin
      V3 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColFinalized)];
      V4 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColTotalCost)];
      CResult := 0;
      if (V3 > 0) then CResult :=   Round(((V3 - V4) / V3) * 100)/100;  // V1 / V2;
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColTrueJobMargin)] := CResult;

      //Revenue per Des Eng Time
      V5 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColFinalized2)];
      V6 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColTimeOnJob)];
      DResult := 0;

      if (V6 > 0) then DResult := (Round((V5 / V6) * 100))/100;
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColFinalDesTime)] := DResult;
    end;

    // calc all groups
    procedure CalcGroupSummariesByDataGroupIndex(ADataGroupIndex: Integer);
    var
      I: Integer;
    begin
      if Groups.Level[ADataGroupIndex] >= Groups.GroupingItemCount - 1 then Exit;
      for I := 0 to Groups.ChildCount[ADataGroupIndex] - 1 do
      begin
        CalcGroupSummary(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
        CalcGroupSummariesByDataGroupIndex(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
      end;
    end;
  begin
    CalcGroupSummariesByDataGroupIndex(-1);
  end;

begin
  CalcFooterSummary;
  CalcGropSummaries;
end;

function TfrmCommissionsReport.GetDateQuarterValue(ADate: TDateTime): String;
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

function TfrmCommissionsReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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

function TfrmCommissionsReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear), StartMonthOfQuarter(Adate), 1);
end;

function TfrmCommissionsReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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

procedure TfrmCommissionsReport.mitmAboutClick(Sender: TObject);
begin
  inherited;
  with frmAbout do
  begin
    memAppDescription.Lines.Clear;
    memAppDescription.Lines.Add('');  //Description
    ShowModal;
  end;
end;

procedure TfrmCommissionsReport.gvCommissionsDblClick(
  Sender: TObject);
var
  iRecordID : Integer; sJobID, sFile : String;
begin
  inherited;

  iRecordID   := gvCommissions.Controller.SelectedRecords[0].RecordIndex;
  sJobID      := gvCommissions.DataController.GetValue(iRecordID, gvCommissionsctJobID.Index);
  screen.Cursor := crHourGlass;
  sFile := 'gmBidSalesForm.exe';
  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True sCaller=VIEW sJobID=' + sJobID
     + ' dbServer=' + dmCommissionsReport.sServer,
     ExtractFilePath(Application.exename));
  screen.Cursor := crDefault;
end;

procedure TfrmCommissionsReport.gvCommissionsTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems21GetText(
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

procedure TfrmCommissionsReport.gvCommissionsTrueJobMarginGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then
  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

procedure TfrmCommissionsReport.ExecuteApp(sAppName, sPath: String);
var
  sCommandLine, sAppName1: String;
  sCurrDir: String;
begin
  try

    with frmProgress do
    begin
      frmProgress := TfrmProgress.Create(application);
      frmProgress.lblCaption.Caption := 'Executing... ';// + ExtractFilePath(sAppName);
      frmProgress.lblStatement.Caption := '';
      frmProgress.ProgressBar.Visible := false;
      frmProgress.btnCancel.Visible := False;
    end;    // with
    Application.ProcessMessages;

      // remove the application parameters
    if Pos('.exe',sAppName) > 0 then sAppName1:= LeftStr(sAppName, Pos('.exe', sAppName) + 3);

    sCurrDir := GetCurrentDir;
    ShowStatusMsg(sCurrDir);
    if (not FileExists(sAppName1)) then
    begin
      frmProgress.lblCaption.Caption:= 'Application not found!';
      frmProgress.lblStatement.Caption:= 'Getting latest version of ' + sAppName1;
      frmProgress.Show;
      GetLatestAppVersion(sAppName); //calls gasGUM, which will execute the app.
      exit;
    end;
    frmProgress.Update;
    Application.ProcessMessages;
    sCommandLine := sAppName;

    with JvCreateProcess do
    begin
      frmProgress.Update;
      Application.ProcessMessages;
      CommandLine  := sCommandLine;
      CurrentDirectory := sPath;
      WaitForTerminate := False;
      Run;
      Application.ProcessMessages;
      frmProgress.Update;
    end; // with createprocess

    Application.ProcessMessages;
    frmProgress.Update;
  finally
    frmProgress.Close;
    FreeAndNil(frmProgress);
  end;  // try/except
end;

//GET LASTEST APP VERSION
procedure TfrmCommissionsReport.GetLatestAppVersion(sSentAppName: String);
var
  sAppName,
  sAppParams,
  sWorkingDirectory,
  sAppVer,
  sDBServer,
  sCommandLine: String;
  bWaitForTerminate: Boolean;
begin
  AppLog.Msg := '    Enter GetLatestAppVersion: [' + sSentAppName + ']';

  sAppParams:= 'AppParams="' + RightStr(sSentAppName, Length(sSentAppName) - Pos('.exe', sSentAppName) - 4) + '"';  //get parameter for app being called
  sAppName:= LeftStr(sSentAppName, Pos('.exe', sSentAppName) + 3);  //strip off parameters
  sWorkingDirectory:=  GetCurrentDir; //ExtractFileDir(sAppName);
  sWorkingDirectory := 'C:\pcttoday\modules';
  if pos('.\', sWorkingDirectory) = 1 then
  begin
    sWorkingDirectory:= RightStr(sWorkingDirectory, Length(sWorkingDirectory) - 2);
    sWorkingDirectory:= ExtractFilePath(Application.ExeName) + sWorkingDirectory;
  end;

  sAppName:= ExtractFileName(sAppName);                                          //strip off any blanks
  sDBServer:= 'dbServer=' + dmgasBinder.sServer;
  AppLog.Msg := '    Searching for Active App: ' + sAppName;
  with dmGASBinder.qrySearch3 do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM gasApps WHERE AppID = ''' + sAppName + ''' AND Active = 1');
    Open;
    if not Eof then
    begin
      sAppVer:= FieldByName('CurrentVersion').AsString;
      AppLog.Msg := '    APP Version FOUND';
    end
    else
    begin
      MessageDlg('Cannot find a current version of ' + sAppName + '. Please notify IT',
                 mtError, [mbOK], 0);
      AppLog.Msg := '      Could not find an active version of ' + sAppName;
      AppLog.Msg := '    Exit GetLatestAppVersion: [' + sSentAppName + ']';
      exit;
    end;
  end;    // with
  sCommandLine :=
    SHARED_APP_FOLDER + 'gasGUM.EXE AppID=' + sAppName + //debug
                    ' AppVer=' + sAppVer + ' AppDir=' + sWorkingDirectory +
                    ' AutoUpdate=True ' + sDBServer + ' ' + sAppParams;
  AppLog.Msg := 'CommandLine = ' + sCommandLine;
  Applog.Msg := 'Current Directory = ' + GetCurrentDir;
  Applog.Msg := '    Working Directory = ' + sWorkingDirectory;
  Applog.Msg := 'Calling gasGUM: ' + sCommandline;

  with JvCreateProcess do
  begin
    CommandLine:= sCommandLine;
    CurrentDirectory:= '';
    bWaitForTerminate:= WaitForTerminate;  //save last wait state
    WaitForTerminate:= True;
    Run;
    while state = psWaiting do
    begin
      Sleep(100);
      Application.ProcessMessages;
    end;    // while
    WaitForTerminate:= bWaitForTerminate;  //restore previous wait state.
  end;    // with
  AppLog.Msg := '    Exit GetLatestAppVersion: [' + sSentAppName + ']';
end;

end.
