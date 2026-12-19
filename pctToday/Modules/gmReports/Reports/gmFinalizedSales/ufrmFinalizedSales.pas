unit ufrmFinalizedSales;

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
  cxNavigator, dxDateRanges, System.UITypes, System.Types,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPScxDBEditorLnks, dxPSTextLnk,
  dxScrollbarAnnotations, cxHyperLinkEdit, dxBarBuiltInMenu, dxPSPrVwAdv,
  dxPSPrVwRibbon, Vcl.AppEvnts, dxScreenTip, dxCustomHint, cxHint,
  System.ImageList, Vcl.ImgList, cxImageList, dxUIAClasses, Data.Win.ADODB;

type
  TfrmFinalizedSales = class(TPCTSecureForm)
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
    grdFinalizedSales: TcxGrid;
    tvFinalizedSales: TcxGridDBTableView;
    tvFinalizedSalesJobNum: TcxGridDBColumn;
    tvFinalizedSalesPart: TcxGridDBColumn;
    tvFinalizedSalesSales_Class: TcxGridDBColumn;
    tvFinalizedSalesBidtype: TcxGridDBColumn;
    tvFinalizedSalesContractor: TcxGridDBColumn;
    tvFinalizedSalesBuyer: TcxGridDBColumn;
    tvFinalizedSalesOwner: TcxGridDBColumn;
    tvFinalizedSalesJob_Name: TcxGridDBColumn;
    tvFinalizedSalesstreet_num: TcxGridDBColumn;
    tvFinalizedSalesstreet_name: TcxGridDBColumn;
    tvFinalizedSalesJob_Location: TcxGridDBColumn;
    tvFinalizedSalesSales_Initial: TcxGridDBColumn;
    tvFinalizedSalesDepartment: TcxGridDBColumn;
    tvFinalizedSalesteam: TcxGridDBColumn;
    tvFinalizedSalesTotalTimeOnJob: TcxGridDBColumn;
    tvFinalizedSalesTotalTimeOnJobEng: TcxGridDBColumn;
    tvFinalizedSalesbidlogtype: TcxGridDBColumn;
    tvFinalizedSalesbidsubmitted: TcxGridDBColumn;
    tvFinalizedSalesbidamount: TcxGridDBColumn;
    tvFinalizedSalesLFbid: TcxGridDBColumn;
    tvFinalizedSalesNumber_Of_Units: TcxGridDBColumn;
    tvFinalizedSalesctJobID: TcxGridDBColumn;
    tvFinalizedSalesApproved_Sales: TcxGridDBColumn;
    tvFinalizedSalesSales_Amount: TcxGridDBColumn;
    tvFinalizedSalesLF_SIZE: TcxGridDBColumn;
    tvFinalizedSalesFinalized_Sales: TcxGridDBColumn;
    tvFinalizedSalesFinalized_Sales_Amount: TcxGridDBColumn;
    tvFinalizedSalesLF_Size_Final: TcxGridDBColumn;
    tvFinalizedSalesFactor: TcxGridDBColumn;
    tvFinalizedSalesJobMargin: TcxGridDBColumn;
    tvFinalizedSalesbidresultdate: TcxGridDBColumn;
    tvFinalizedSalesbidresult: TcxGridDBColumn;
    tvFinalizedSalesClose_Detail_ID: TcxGridDBColumn;
    tvFinalizedSalesawardedto: TcxGridDBColumn;
    tvFinalizedSalesawardreason: TcxGridDBColumn;
    tvFinalizedSalesStaticStatus: TcxGridDBColumn;
    tvFinalizedSalesStaticStatusDetail: TcxGridDBColumn;
    tvFinalizedSalesLost_Sales_Date: TcxGridDBColumn;
    tvFinalizedSalesSite_Ready_Date: TcxGridDBColumn;
    tvFinalizedSalesCity_Region: TcxGridDBColumn;
    tvFinalizedSalesSub_Region: TcxGridDBColumn;
    tvFinalizedSalesCounty: TcxGridDBColumn;
    tvFinalizedSalesLead_Type: TcxGridDBColumn;
    tvFinalizedSaleslead_category: TcxGridDBColumn;
    tvFinalizedSaleslead_source: TcxGridDBColumn;
    tvFinalizedSaleslead_provider: TcxGridDBColumn;
    tvFinalizedSalesDeposit_Invoiced: TcxGridDBColumn;
    tvFinalizedSalesDeposit_Received: TcxGridDBColumn;
    tvFinalizedSalesShipped: TcxGridDBColumn;
    lvFinalizedSales: TcxGridLevel;
    tvFinalizedSalesCabinetCost: TcxGridDBColumn;
    tvFinalizedSalesComputerCost: TcxGridDBColumn;
    tvFinalizedSalesTotalCost: TcxGridDBColumn;
    tvFinalizedSalesMfg_Start: TcxGridDBColumn;
    tvFinalizedSalesDesign_Deposit_Received: TcxGridDBColumn;
    tvFinalizedSalesConstruction_Type: TcxGridDBColumn;
    tvFinalizedSalesFinalized_Sales_Amount_Gross: TcxGridDBColumn;
    tvFinalizedSalesTotalTime_Calc_Final_DesEng: TcxGridDBColumn;
    tvFinalizedSalesTrueJobMargin: TcxGridDBColumn;
    tvFinalizedSalesMarkupAmount: TcxGridDBColumn;
    tvFinalizedSalesCabinetsCost: TcxGridDBColumn;
    tvFinalizedSalesOptionsCost: TcxGridDBColumn;
    tvFinalizedSalesFinishCost: TcxGridDBColumn;
    tvFinalizedSalesDeliveryCost: TcxGridDBColumn;
    tvFinalizedSalesInstallCost: TcxGridDBColumn;
    tvFinalizedSalesTouchUpCost: TcxGridDBColumn;
    tvFinalizedSalesReferralCost: TcxGridDBColumn;
    btnCost: TToolButton;
    ToolButton7: TToolButton;
    ToolButton8: TToolButton;
    tvFinalizedSalesGreen_Folder_Completed: TcxGridDBColumn;
    btnShipped: TToolButton;
    ToolButton9: TToolButton;
    tvFinalizedSalesQualifying_Close_Date: TcxGridDBColumn;
    tvFinalizedSalesZip: TcxGridDBColumn;
    tvFinalizedSalesBidPerLF: TcxGridDBColumn;
    tvFinalizedSalesSalesPerLF: TcxGridDBColumn;
    tvFinalizedSalesFinalPerLF: TcxGridDBColumn;
    tvFinalizedSalesWood_Type_Final: TcxGridDBColumn;
    tvFinalizedSalesFinish_Type: TcxGridDBColumn;
    tvFinalizedSalesCommitted_Delivery_Date: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    tvFinalizedSalesJobFolderLink: TcxGridDBColumn;
    tvFinalizedSalesBusinessFolderLink: TcxGridDBColumn;
    tvFinalizedSalesFinalTimeonJob: TcxGridDBColumn;
    tvFinalizedSalesAdjustedLF: TcxGridDBColumn;
    tvFinalizedSalesGrossProfit: TcxGridDBColumn;
    tvFinalizedSalesGrossFinalPricePerLF: TcxGridDBColumn;
    btnMFGStart: TToolButton;
    tvFinalizedSalesOutsideSevicesTotalCost: TcxGridDBColumn;
    tvFinalizedSalesFinalizedSalesComments: TcxGridDBColumn;
    cxHintStyleController1: TcxHintStyleController;
    pmPeriod: TPopupMenu;
    GroupThisColumnByDay1: TMenuItem;
    GroupThisColumnByWeek1: TMenuItem;
    GroupThisColumnByMonth1: TMenuItem;
    GroupByQuarter1: TMenuItem;
    GroupThisColumnByYear1: TMenuItem;
    N3: TMenuItem;
    Clear1: TMenuItem;
    imgLstSortGlyphs: TcxImageList;
    tvFinalizedSalesArchitect: TcxGridDBColumn;
    tvFinalizedSalesDesigner: TcxGridDBColumn;
    tvFinalizedSalespd_pctDES: TcxGridDBColumn;
    tvFinalizedSalesBaseHouseAmount: TcxGridDBColumn;
    qryFinalShipped: TADODataSet;
    qryMfgStartFinal: TADODataSet;
    qryFinal: TADODataSet;
    dsFinalizedSales: TDataSource;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure btnRefreshClick(Sender: TObject);
    procedure btnResetFiltersClick(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure tvFinalizedSalesDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure tvFinalizedSalesCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
//    procedure tvFinalizedSalesPercentOfTotal_FinalizedAmountGetDisplayText(
  //    Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
//      var AText: String);
    procedure btnDateRangeClick(Sender: TObject);
    procedure tvFinalizedSalesCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure tvFinalizedSalesDblClick(Sender: TObject);
    procedure ExecuteApp(sAppName, sPath: String);
    procedure GetLatestAppVersion(sSentAppName: String);
    procedure tvFinalizedSalesDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure tvFinalizedSalesTrueJobMarginGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvFinalizedSalesTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems21GetText(
      Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
      var AText: string);
    procedure btnCostClick(Sender: TObject);
    procedure btnShippedClick(Sender: TObject);
    procedure tvFinalizedSalesEditing(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
      var AAllow: Boolean);
    procedure btnMFGStartClick(Sender: TObject);
    procedure tvFinalizedSalesMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure GroupThisColumnByDay1Click(Sender: TObject);
    procedure GroupThisColumnByWeek1Click(Sender: TObject);
    procedure GroupThisColumnByMonth1Click(Sender: TObject);
    procedure GroupByQuarter1Click(Sender: TObject);
    procedure GroupThisColumnByYear1Click(Sender: TObject);
    procedure Clear1Click(Sender: TObject);
    procedure tvFinalizedSalesMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
  private
    HitColumn: integer;
    { Private declarations }
  public
    { Public declarations }
    YearBeginning,
    YearEnding: TDateTime;
    sFinalizedAmount, sTotalTime, sCaller : String;
  end;

const
  // grouping constants
  cGroupByWeek    = 2;
  cGroupByMonth   = 3;
  cGroupByQuarter = 4;
  cGroupByYear    = 5;

var
  frmFinalizedSales: TfrmFinalizedSales;
  LOCAL_APP_FOLDER:   String;
  SHARED_APP_FOLDER:  String;
  SHARED_ROOT_FOLDER: String;

implementation

uses
  udmFinalizedSales, StrUtils, ufrmDateRange, uGridOperations, ufrmAbout,
  uAssocExec, pctUserClass, uGasBinder, ufrmProgress, udmGasBinder;

{$R *.dfm}

// implement a date range
procedure TfrmFinalizedSales.btnCostClick(Sender: TObject);
var
  I: integer;
begin
  inherited;
  for I := 0 to tvFinalizedSales.ColumnCount - 1 do
  begin
    tvFinalizedSales.Columns[i].Visible := False;
  end;

  if btnCost.Down = True then
  begin
    tvFinalizedSalesJobNum.Visible := True;
    tvFinalizedSalesPart.Visible := True;
    tvFinalizedSalesBidtype.Visible := True;
    tvFinalizedSalesContractor.Visible := True;
    tvFinalizedSalesJob_Name.Visible := True;
    tvFinalizedSalesJob_Location.Visible := True;
    tvFinalizedSalesSales_Initial.Visible := True;
    tvFinalizedSalesDepartment.Visible := True;
    tvFinalizedSalesFinalized_Sales.Visible := True;
    tvFinalizedSalesFinalized_Sales_Amount.Visible := True;
    tvFinalizedSalesLF_Size_Final.Visible := True;
    tvFinalizedSalesFinalPerLF.Visible := True;
    tvFinalizedSalesFactor.Visible := True;
    tvFinalizedSalesFinalized_Sales_Amount_Gross.Visible := True;
    tvFinalizedSalesAdjustedLF.Visible := True;
    tvFinalizedSalesGrossFinalPricePerLF.Visible := True;
    tvFinalizedSalesGrossProfit.Visible := True;
    tvFinalizedSalesTrueJobMargin.Visible := True;
    tvFinalizedSalesTotalCost.Visible := True;
    tvFinalizedSalesCabinetCost.Visible := True;
    tvFinalizedSalesComputerCost.Visible := True;
    tvFinalizedSalesCabinetsCost.Visible := True;
    tvFinalizedSalesOptionsCost.Visible := True;
    tvFinalizedSalesFinishCost.Visible := True;
    tvFinalizedSalesDeliveryCost.Visible := True;
    tvFinalizedSalesInstallCost.Visible := True;
    tvFinalizedSalesTouchUpCost.Visible := True;
    tvFinalizedSalesReferralCost.Visible := True;
    tvFinalizedSalesMarkupAmount.Visible := True;
    tvFinalizedSalesSite_Ready_Date.Visible := True;
    tvFinalizedSalesJobFolderLink.Visible := True;
  end
  else
  begin
    tvFinalizedSalesJobNum.Visible := True;
    tvFinalizedSalesPart.Visible := True;
    tvFinalizedSalesBidtype.Visible := True;
    tvFinalizedSalesContractor.Visible := True;
    tvFinalizedSalesJob_Name.Visible := True;
    tvFinalizedSalesJob_Location.Visible := True;
    tvFinalizedSalesSales_Initial.Visible := True;
    tvFinalizedSalesDepartment.Visible := True;
    tvFinalizedSalesFinalized_Sales.Visible := True;
    tvFinalizedSalesFinalized_Sales_Amount.Visible := True;
    tvFinalizedSalesLF_Size_Final.Visible := True;
    tvFinalizedSalesFinalPerLF.Visible := True;
    tvFinalizedSalesFactor.Visible := True;
    tvFinalizedSalesFinalized_Sales_Amount_Gross.Visible := True;
    tvFinalizedSalesAdjustedLF.Visible := True;
    tvFinalizedSalesGrossFinalPricePerLF.Visible := True;
    tvFinalizedSalesTotalCost.Visible := True;
    tvFinalizedSalesSite_Ready_Date.Visible := True;
    tvFinalizedSalesJobFolderLink.Visible := True;
  end;
end;

procedure TfrmFinalizedSales.btnDateRangeClick(Sender: TObject);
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

procedure TfrmFinalizedSales.btnExportClick(Sender: TObject);
begin
  inherited;
    with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, grdFinalizedSales, False, True, True, 'xls');
  end;
end;

procedure TfrmFinalizedSales.btnMFGStartClick(Sender: TObject);
begin
  inherited;
  btnShipped.Down := False;
  qryFinal.Close;
  qryFinalShipped.Close;
  qryMfgStartFinal.Close;

  tvFinalizedSalesFinalized_Sales.GroupIndex := -1;
  tvFinalizedSalesShipped.GroupIndex := -1;
  tvFinalizedSalesMfg_Start.GroupIndex := -1;
  tvFinalizedSalesSales_Initial.GroupIndex := -1;
  tvFinalizedSalesBidType.GroupIndex := -1;
  cxTabControl1Change(self);
end;

procedure TfrmFinalizedSales.btnRefreshClick(Sender: TObject);
begin
  inherited;
  cxTabControl1Change(self);
end;

procedure TfrmFinalizedSales.btnResetFiltersClick(Sender: TObject);
begin
  inherited;
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  LoadGridFromRegistry(TcxGridDBTableView(lvFinalizedSales.GridView));
  btnShipped.Down := False;
  btnMFGStart.Down := False;
//  btnRefresh.Click;
  cxTabControl1Change(self);
end;

procedure TfrmFinalizedSales.btnShippedClick(Sender: TObject);
begin
  inherited;
  btnMFGStart.Down := False;
  qryFinal.Close;
  qryFinalShipped.Close;
  qryMfgStartFinal.Close;
  tvFinalizedSalesFinalized_Sales.GroupIndex := -1;
  tvFinalizedSalesShipped.GroupIndex := -1;
  tvFinalizedSalesMfg_Start.GroupIndex := -1;
  tvFinalizedSalesSales_Initial.GroupIndex := -1;
  tvFinalizedSalesBidType.GroupIndex := -1;
  cxTabControl1Change(self);
end;

procedure TfrmFinalizedSales.Clear1Click(Sender: TObject);
var
  CurrentView: TcxGridDBTableView;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdFinalizedSales.ActiveLevel.GridView);
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
end;

procedure TfrmFinalizedSales.FormCreate(Sender: TObject);
begin
  FormRev := '1.4p';
  inherited;
  WindowState := wsMaximized;
  TdxVisualRefinements.Reset;

      // set app server var
  LOCAL_APP_FOLDER   := '.\modules\';
  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';
end;

procedure TfrmFinalizedSales.FormShow(Sender: TObject);
var
  I: Integer;
begin
  inherited;
  SaveGridToRegistry(tvFinalizedSales);

  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(Now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));

  dmFinalizedSales.tblCloseDetail.Open;
  dmFinalizedSales.tblRegion.Open;
  dmFinalizedSales.tblLeadTypes.Open;
  dmFinalizedSales.tblLeadCategories.Open;
  dmFinalizedSales.tblLostStage.Open;

  for I := 0 to tvFinalizedSales.ColumnCount - 1 do
  begin
    tvFinalizedSales.Columns[i].Visible := False;
  end;

  tvFinalizedSalesJobNum.Visible := True;
  tvFinalizedSalesPart.Visible := True;
  tvFinalizedSalesBidtype.Visible := True;
  tvFinalizedSalesContractor.Visible := True;
  tvFinalizedSalesJob_Name.Visible := True;
  tvFinalizedSalesJob_Location.Visible := True;
  tvFinalizedSalesSales_Initial.Visible := True;
  tvFinalizedSalesDepartment.Visible := True;
  tvFinalizedSalesFinalized_Sales.Visible := True;
  tvFinalizedSalesFinalized_Sales_Amount.Visible := True;
  tvFinalizedSalesLF_Size_Final.Visible := True;
  tvFinalizedSalesFinalPerLF.Visible := True;
  tvFinalizedSalesFactor.Visible := True;
  tvFinalizedSalesFinalized_Sales_Amount_Gross.Visible := True;
  tvFinalizedSalesAdjustedLF.Visible := True;
  tvFinalizedSalesGrossFinalPricePerLF.Visible := True;
  tvFinalizedSalesTotalCost.Visible := True;
  tvFinalizedSalesTrueJobMargin.Visible := True;
  tvFinalizedSalesSite_Ready_Date.Visible := True;
  tvFinalizedSalesJobFolderLink.Visible := True;

  cxTabControl1Change(self);
end;

procedure TfrmFinalizedSales.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
  i, j: Integer;
  sSQL, sSQL2: String;
  StartTime: TDateTime;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
  StartTime := Now;

  if btnShipped.Down then
  begin
    Self.ShowStatusMsg('Loading shipped view...');
    btnDateRange.Enabled := False;
    dxComponentPrinter1Link1.ReportTitle.Text := 'Finalized Sales';

    tvFinalizedSalesShipped.GroupIndex := 0;
    tvFinalizedSalesSales_Initial.GroupIndex := 1;

    tvFinalizedSalesShipped.Tag := 0;
    if cxTabControl1.TabIndex = 2 then tvFinalizedSalesShipped.Tag := cGroupByWeek;
    if cxTabControl1.TabIndex = 3 then tvFinalizedSalesShipped.Tag := cGroupByMonth;
    if cxTabControl1.TabIndex = 4 then tvFinalizedSalesShipped.Tag := cGroupByQuarter;
    if cxTabControl1.TabIndex = 5 then tvFinalizedSalesShipped.Tag := cGroupByYear;

    tvFinalizedSalesBidtype.GroupIndex := -1;
    if (cxTabControl1.TabIndex = 0) or (cxTabControl1.TabIndex = 1) then
    begin
      btnDateRange.Enabled := False;
    end
    else
    // group by week
    if (cxTabControl1.TabIndex > 1) and (cxTabControl1.TabIndex < 6) then
    begin
      btnDateRange.Enabled := True;
    end
    else
    if cxTabControl1.TabIndex = 6 then
    begin
      tvFinalizedSalesFinalized_Sales.GroupIndex := -1;
      tvFinalizedSalesShipped.GroupIndex := -1;
      tvFinalizedSalesMfg_Start.GroupIndex := -1;
      tvFinalizedSalesSales_Initial.GroupIndex := -1;

      tvFinalizedSalesShipped.GroupIndex := 0;
      tvFinalizedSalesSales_Initial.GroupIndex := 1;
      btnDateRange.Enabled := True;
    end;

    //SET FILTERS for PD
    if sCaller = 'Production' then
    begin
      with tvFinalizedSales.DataController.Filter do
      begin
        Clear;
        tvFinalizedSales.DataController.Filter.AddItem(Root,tvFinalizedSalesSales_Initial, foEqual, 'PD', 'PD');
        Active := True;
      end;
    end;

    qryFinalShipped.Close;
    if (cxtabControl1.TabIndex = 0) then
    begin
      WeekBeginning := StartOfTheWeek(DateOf(Now));
      WeekEnding    := EndOfTheWeek(DateOf(Now));
      qryFinalShipped.Parameters.ParamByName('StartDate').Value := WeekBeginning;
      qryFinalShipped.Parameters.ParamByName('EndDate').Value := WeekEnding;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
    end
      //  last week
    else
    if  (cxtabControl1.TabIndex = 1) then
    begin
      WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
      WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);
      qryFinalShipped.Parameters.ParamByName('StartDate').Value := WeekBeginning;
      qryFinalShipped.Parameters.ParamByName('EndDate').Value := WeekEnding;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
    end
    //other views
    else
    begin
      qryFinalShipped.Parameters.ParamByName('StartDate').Value := YearBeginning;
      qryFinalShipped.Parameters.ParamByName('EndDate').Value := YearEnding;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
    end;
    qryFinalShipped.Open;
    dsFinalizedSales.DataSet := qryFinalShipped;
    qryFinal.Close;
    qryMfgStartFinal.Close;
  end
  else

  if btnMfgStart.Down then
  begin
    Self.ShowStatusMsg('Loading Mfg Start view...');
    btnDateRange.Enabled := False;
    dxComponentPrinter1Link1.ReportTitle.Text := 'Mfg Start Sales';

    tvFinalizedSalesMfg_Start.Tag := 0;
    if cxTabControl1.TabIndex = 2 then tvFinalizedSalesMfg_Start.Tag := cGroupByWeek;
    if cxTabControl1.TabIndex = 3 then tvFinalizedSalesMfg_Start.Tag := cGroupByMonth;
    if cxTabControl1.TabIndex = 4 then tvFinalizedSalesMfg_Start.Tag := cGroupByQuarter;
    if cxTabControl1.TabIndex = 5 then tvFinalizedSalesMfg_Start.Tag := cGroupByYear;

    tvFinalizedSalesBidtype.GroupIndex := -1;
    if (cxTabControl1.TabIndex = 0) or (cxTabControl1.TabIndex = 1) then
    begin
      tvFinalizedSalesSales_Initial.GroupIndex := 0;
      btnDateRange.Enabled := False;
    end
    else
    // group by week
    if (cxTabControl1.TabIndex > 1) and (cxTabControl1.TabIndex < 6) then
    begin
      tvFinalizedSalesMfg_Start.GroupIndex := 0;
      tvFinalizedSalesSales_Initial.GroupIndex := 1;
      btnDateRange.Enabled := True;
    end
    else
    if cxTabControl1.TabIndex = 6 then
    begin
      tvFinalizedSalesFinalized_Sales.GroupIndex := -1;
      tvFinalizedSalesShipped.GroupIndex := -1;
      tvFinalizedSalesMfg_Start.GroupIndex := -1;
      tvFinalizedSalesSales_Initial.GroupIndex := -1;

      tvFinalizedSalesBidtype.GroupIndex := 0;
      tvFinalizedSalesSales_Initial.GroupIndex := 1;
      btnDateRange.Enabled := True;
    end;

    qryMfgStartFinal.Close;
    if (cxtabControl1.TabIndex = 0) then
    begin
      WeekBeginning := StartOfTheWeek(DateOf(Now));
      WeekEnding    := EndOfTheWeek(DateOf(Now));
      qryMfgStartFinal.Parameters.ParamByName('StartDate').Value := WeekBeginning;
      qryMfgStartFinal.Parameters.ParamByName('EndDate').Value := WeekEnding;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
    end
    //  last week
    else
    if  (cxtabControl1.TabIndex = 1) then
    begin
      WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
      WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);
      qryMfgStartFinal.Parameters.ParamByName('StartDate').Value := WeekBeginning;
      qryMfgStartFinal.Parameters.ParamByName('EndDate').Value := WeekEnding;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
    end
    //other views
    else
    begin
      qryMfgStartFinal.Parameters.ParamByName('StartDate').Value := YearBeginning;
      qryMfgStartFinal.Parameters.ParamByName('EndDate').Value := YearEnding;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
    end;
    qryMfgStartFinal.Open;
    dsFinalizedSales.DataSet := qryMfgStartFinal;
    qryFinal.Close;
    qryFinalShipped.Close;

      //SET FILTERS for PD
    if sCaller = 'Production' then
    begin
      with tvFinalizedSales.DataController.Filter do
      begin
        Clear;
        tvFinalizedSales.DataController.Filter.AddItem(Root,tvFinalizedSalesSales_Initial, foEqual, 'PD', 'PD');
        Active := True;
      end;
    end;
  end
  else                                                                                                                                                    //
  begin
    Self.ShowStatusMsg('Loading finalized view...');
    dxComponentPrinter1Link1.ReportTitle.Text := 'Finalized Sales';
    btnDateRange.Enabled := False;

    lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);

    tvFinalizedSalesFinalized_Sales.Tag := 0;
    if cxTabControl1.TabIndex = 2 then tvFinalizedSalesFinalized_Sales.Tag := cGroupByWeek;
    if cxTabControl1.TabIndex = 3 then tvFinalizedSalesFinalized_Sales.Tag := cGroupByMonth;
    if cxTabControl1.TabIndex = 4 then tvFinalizedSalesFinalized_Sales.Tag := cGroupByQuarter;
    if cxTabControl1.TabIndex = 5 then tvFinalizedSalesFinalized_Sales.Tag := cGroupByYear;

    tvFinalizedSalesBidtype.GroupIndex := -1;
    if (cxTabControl1.TabIndex = 0) or (cxTabControl1.TabIndex = 1) then
    begin
      tvFinalizedSalesSales_Initial.GroupIndex := 0;
      btnDateRange.Enabled := False;
    end
    else
    // group by week
    if (cxTabControl1.TabIndex > 1) and (cxTabControl1.TabIndex < 6) then
    begin
      tvFinalizedSalesFinalized_Sales.GroupIndex := 0;
      tvFinalizedSalesSales_Initial.GroupIndex := 1;
      btnDateRange.Enabled := True;
    end
    else
    if cxTabControl1.TabIndex = 6 then
    begin
      tvFinalizedSalesFinalized_Sales.GroupIndex := -1;
      tvFinalizedSalesFinalized_Sales.GroupIndex := -1;
      tvFinalizedSalesMfg_Start.GroupIndex := -1;
      tvFinalizedSalesSales_Initial.GroupIndex := -1;

      tvFinalizedSalesBidtype.GroupIndex := 0;
      tvFinalizedSalesSales_Initial.GroupIndex := 1;
      btnDateRange.Enabled := True;
    end;

    qryFinal.Close;
    if (cxtabControl1.TabIndex = 0) then
    begin
      WeekBeginning := StartOfTheWeek(DateOf(Now));
      WeekEnding    := EndOfTheWeek(DateOf(Now));
      qryFinal.Parameters.ParamByName('StartDate').Value := WeekBeginning;
      qryFinal.Parameters.ParamByName('EndDate').Value := WeekEnding;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
    end
    //  last week
    else
    if  (cxtabControl1.TabIndex = 1) then
    begin
      WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
      WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);
      qryFinal.Parameters.ParamByName('StartDate').Value := WeekBeginning;
      qryFinal.Parameters.ParamByName('EndDate').Value := WeekEnding;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
    end
    //other views
    else
    begin
      qryFinal.Parameters.ParamByName('StartDate').Value := YearBeginning;
      qryFinal.Parameters.ParamByName('EndDate').Value := YearEnding;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
    end;
    qryFinal.Open;
    dsFinalizedSales.DataSet := qryFinal;
    qryFinalShipped.Close;
    qryMfgStartFinal.Close;

      //SET FILTERS for PD
    if sCaller = 'Production' then
    begin
      with tvFinalizedSales.DataController.Filter do
      begin
        Clear;
        tvFinalizedSales.DataController.Filter.AddItem(Root,tvFinalizedSalesSales_Initial, foEqual, 'PD', 'PD');
        Active := True;
      end;
    end;
  end;

  Screen.Cursor:= crDefault;
  Self.ShowStatusMsg('Grid loaded in '+ IntToStr(SecondsBetween(StartTime, Now)) + ' seconds');
  PCTCollapseAll1.Click;
end;

procedure TfrmFinalizedSales.tvFinalizedSalesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmFinalizedSales.tvFinalizedSalesCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvFinalizedSales.GridView).ItemCount - 1 do
  begin   // Iterate
    // by week tag = 2
    if (Pos(TcxGridDBTableView(lvFinalizedSales.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
       (TcxGridDBTableView(lvFinalizedSales.GridView).Items[I].Tag = {1}cGroupByWeek) then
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
    if (Pos(TcxGridDBTableView(lvFinalizedSales.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
        (TcxGridDBTableView(lvFinalizedSales.GridView).Items[I].Tag = {2}cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=4
    else
    if (Pos(TcxGridDBTableView(lvFinalizedSales.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
        (TcxGridDBTableView(lvFinalizedSales.GridView).Items[I].Tag = {3}cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=5
    else
    if (Pos(TcxGridDBTableView(lvFinalizedSales.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvFinalizedSales.GridView).Items[I].Tag = {3}cGroupByYear) then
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

procedure TfrmFinalizedSales.tvFinalizedSalesDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;

    //group by week
  if (TcxGridDBTableView(lvFinalizedSales.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvFinalizedSales.GridView).Items[AItemIndex].Tag = cGroupByWeek){2} and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(lvFinalizedSales.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(lvFinalizedSales.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvFinalizedSales.GridView).Items[AItemIndex].Tag = cGroupByMonth{3}) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(lvFinalizedSales.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(lvFinalizedSales.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvFinalizedSales.GridView).Items[AItemIndex].Tag = cGroupByQuarter{4}) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(lvFinalizedSales.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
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
  else
  if (TcxGridDBTableView(lvFinalizedSales.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(lvFinalizedSales.GridView).Items[AItemIndex].Tag = cGroupByYear{5}) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(lvFinalizedSales.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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

procedure TfrmFinalizedSales.tvFinalizedSalesDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
  // calc footer summaries
  procedure CalcFooterSummary;
  var
    V1, V2, V3, V4, V5, V6, V7, V8, V9, V10, V11, V12, V13, V14, V15, V16, V17, AResult,
    BResult, CResult, DResult, EResult, FResult, GResult: Variant;
    ColCabCost, ColCompCost, ColFactor, ColFinalGross, ColFinalized,
    ColTotalCost, ColJobMargin, ColTimeOnJob, ColAmountPerTime, ColFinalDesTime,
    ColTrueJobMargin, colBidAmount, colBidLF, colSalesAmount, colSalesLF,
    coLFinalAmount, colFinalLF, colBidPerLF, colSalesPerLF, colFinalPerLF,
    colAdjustLF, colGrossPerLF: TcxGridColumn;
    ASummary: TcxDataSummary;
  begin

    // year to date view
    if lvFinalizedSales.GridView = tvFinalizedSales then
    begin
      ColCabCost  := tvFinalizedSalesCabinetCost;
      ColCompCost := tvFinalizedSalesComputerCost;
      ColFactor   := tvFinalizedSalesFactor;

      ColFinalGross  := tvFinalizedSalesFinalized_Sales_Amount_Gross;
      ColFinalized := tvFinalizedSalesFinalized_Sales_Amount;
      ColTotalCost  := tvFinalizedSalesTotalCost;
      ColJobMargin  := tvFinalizedSalesJobMargin;

      colBidAmount  := tvFinalizedSalesbidamount;
      colBidLF      := tvFinalizedSalesLFbid;
      colSalesAmount:= tvFinalizedSalesSales_Amount;
      colSalesLF    := tvFinalizedSalesLF_SIZE;
      colFinalAmount:= tvFinalizedSalesFinalized_Sales_Amount;
      colFinalLF    := tvFinalizedSalesLF_Size_Final;

      colBidPerLF   := tvFinalizedSalesBidPerLF;
      colSalesPerLF := tvFinalizedSalesSalesPerLF;
      colFinalPerLF := tvFinalizedSalesFinalPerLF;

      ColTimeOnJob := tvFinalizedSalesTotalTimeOnJob;
      ColFinalDesTime   := tvFinalizedSalesTotalTime_Calc_Final_DesEng;

      ColTrueJobMargin  := tvFinalizedSalesTrueJobMargin;

      colAdjustLF := tvFinalizedSalesAdjustedLF;
      colGrossPerLF := tvFinalizedSalesGrossFinalPricePerLF;
    end;

    ASummary := lvFinalizedSales.GridView.DataController.Summary;

    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColCabCost)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColCompCost)];
    V3  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColFinalGross)];
    V4  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColTotalCost)];
    V5  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColTimeOnJob)];
    V7  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColFinalized)];
    V10 := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colBidAmount)];
    V11 := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colBidLF)];
    V12 := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colSalesAmount)];
    V13 := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colSalesLF)];
    V14 := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colFinalAmount)];
    V15 := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colFinalLF)];
    V16 := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColFinalGross)];
    V17 := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colAdjustLF)];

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
        CResult :=   (((V3 - V4)/ V3) * 10000)/10000;  // V1 / V2;
//        CResult := Round((V3 - V4 / V3) * 100)/100;  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColTrueJobMargin)] := strToFloat(CResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColTrueJobMargin)] := strToFloat('0.0');

    //Revenue per Des Eng Time
    if (NOT VarIsNull(V5)) AND (NOT VarIsNull(V7)) then
    begin
      DResult := 0;
      if (V5 > 0) then
        DResult :=   Round((V7 / V5) * 100)/100;  //
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFinalDesTime)] := strToFloat(DResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFinalDesTime)] := strToFloat('0.0');


    //Bid Amount per LF
    if (NOT VarIsNull(V10)) AND (NOT VarIsNull(V11)) then
    begin
      EResult := 0;
      if (V10 > 0) AND (V11 > 0) then
        EResult :=   Round((V10 / V11) * 100)/100;  //
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colBidPerLF)] := strToFloat(EResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colBidPerLF)] := strToFloat('0.0');

    //Sales Amount per LF
    if (NOT VarIsNull(V12)) AND (NOT VarIsNull(V13)) then
    begin
      FResult := 0;
      if (V12 > 0) AND (V13 > 0) then
        FResult :=   Round((V12 / V13) * 100)/100;  //
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colSalesPerLF)] := strToFloat(FResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colSalesPerLF)] := strToFloat('0.0');

    //Final Amount per LF
    if (NOT VarIsNull(V14)) AND (NOT VarIsNull(V15)) then
    begin
      GResult := 0;
      if (V14 > 0) AND (V15 > 0) then
        GResult :=   Round((V14 / V15) * 100)/100;  //
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colFinalPerLF)] := strToFloat(GResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colFinalPerLF)] := strToFloat('0.0');

    //Gross Final Price per LF
    if (NOT VarIsNull(V16)) AND (NOT VarIsNull(V17)) then
    begin
      GResult := 0;
      if (V16 > 0) AND (V17 > 0) then
        GResult :=   Round((V16 / V17) * 100)/100;  //
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colGrossPerLF)] := strToFloat(GResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colGrossPerLF)] := strToFloat('0.0');

  end;

  // calc group summaries
  procedure CalcGropSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if lvFinalizedSales.GridView = tvFinalizedSales then
        Result := tvFinalizedSales.DataController.Groups
        end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V1, V2, V3, V4, V5, V6, V10, V11, V12, V13, V14, V15, V16, V17, AResult, BResult, CResult, DResult, EResult, FResult, GResult: Variant;
      ASummaryItems: TcxDataSummaryItems;
      ColCabCost, ColCompCost, ColFactor, ColFinalGross, ColFinalized,
      ColTotalCost, ColJobMargin, ColTimeOnJob, ColAmountPerTime, ColFinalDesTime,
      colBidAmount, colBidLF, colSalesAmount, colSalesLF, coLFinalAmount,
      colFinalLF, colBidPerLF, colSalesPerLF, colFinalPerLF, ColTrueJobMargin,
      colAdjustLF, colGrossPerLF: TcxGridColumn;
    begin
      // year to date view
      if lvFinalizedSales.GridView = tvFinalizedSales then
      begin
        ColCabCost  := tvFinalizedSalesCabinetCost;
        ColCompCost := tvFinalizedSalesComputerCost;
        ColFactor   := tvFinalizedSalesFactor;

        ColFinalGross  := tvFinalizedSalesFinalized_Sales_Amount_Gross;
        ColFinalized := tvFinalizedSalesFinalized_Sales_Amount;
        ColTotalCost  := tvFinalizedSalesTotalCost;
        ColJobMargin  := tvFinalizedSalesJobMargin;

        ColTimeOnJob      := tvFinalizedSalesTotalTimeOnJob;
        ColFinalDesTime   := tvFinalizedSalesTotalTime_Calc_Final_DesEng;

        colBidAmount  := tvFinalizedSalesbidamount;
        colBidLF      := tvFinalizedSalesLFbid;
        colSalesAmount:= tvFinalizedSalesSales_Amount;
        colSalesLF    := tvFinalizedSalesLF_SIZE;
        colFinalAmount:= tvFinalizedSalesFinalized_Sales_Amount;
        colFinalLF    := tvFinalizedSalesLF_Size_Final;

        colBidPerLF   := tvFinalizedSalesBidPerLF;
        colSalesPerLF := tvFinalizedSalesSalesPerLF;
        colFinalPerLF := tvFinalizedSalesFinalPerLF;
        colGrossPerLF := tvFinalizedSalesGrossFinalPricePerLF;

        ColTrueJobMargin  := tvFinalizedSalesTrueJobMargin;

        colAdjustLF := tvFinalizedSalesAdjustedLF;
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];

      //Cabinet Markup
      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colCabCost)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colCompCost)];
      AResult := 0;
      if (V2 > 0) then
        AResult := (Round((V1 / V2) * 100))/100;
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColFactor)] := AResult;

      //Job Markup
      V3 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColFinalGross)];
      V4 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColTotalCost)];
      BResult := 0;
      if (V4 > 0) then
        BResult := (Round((V3 / V4) * 100))/100;
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColJobMargin)] := BResult;

      //True Job Margin
      V3 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColFinalGross)];
      V4 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColTotalCost)];
      CResult := 0;
      if (V3 > 0) then
        CResult :=   (((V3 - V4) / V3) * 10000)/10000;  // V1 / V2;
//        CResult := (Round((V3 - V4 / V3) * 100)/100);
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColTrueJobMargin)] := CResult;

      //Revenue per Des Eng Time
      V5 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColFinalized)];
      V6 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColTimeOnJob)];
      DResult := 0;
      if (V5 > 0) AND (V6 > 0) then
        DResult := (Round((V5 / V6) * 100))/100;
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColFinalDesTime)] := DResult;

      //Bid Price per LF
      V10 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colBidAmount)];
      V11 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colBidLF)];
      EResult := 0;
      if (V10 > 0) AND (V11 > 0) then
        EResult := (Round((V10 / V11) * 100))/100;
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colBidPerLF)] := EResult;

      //Sales Price per LF
      V12 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colSalesAmount)];
      V13 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colSalesLF)];
      FResult := 0;
      if (V12 > 0) AND (V13 > 0) then
        FResult := (Round((V12 / V13) * 100))/100;
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colSalesPerLF)] := FResult;

      //Final Price per LF
      V14 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colFinalAmount)];
      V15 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colFinalLF)];
      GResult := 0;
      if (V14 > 0) AND (V15 > 0) then
        GResult := (Round((V14 / V15) * 100))/100;
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colFinalPerLF)] := GResult;


      V16 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColFinalGross)];
      V17 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colAdjustLF)];
      GResult := 0;
      if (V16 > 0) AND (V17 > 0) then
        GResult := (Round((V16 / V17) * 100))/100;
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colGrossPerLF)] := GResult;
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

// return the quarter a date is in
function TfrmFinalizedSales.GetDateQuarterValue(ADate: TDateTime): String;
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
function TfrmFinalizedSales.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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

// return a dates starting quarter date
function TfrmFinalizedSales.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear),
              StartMonthOfQuarter(Adate), 1);
end;

// return a dates ending quarter date
function TfrmFinalizedSales.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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

procedure TfrmFinalizedSales.tvFinalizedSalesDblClick(
  Sender: TObject);
var
  iRecordID : Integer;
  sJobID, sFile : String;
begin
  inherited;

  iRecordID   := tvFinalizedSales.Controller.SelectedRecords[0].RecordIndex;
  sJobID      := tvFinalizedSales.DataController.GetValue(iRecordID, tvFinalizedSalesctJobID.Index);

  Screen.Cursor := crHourGlass;
  sFile := 'gmBidSalesForm.exe';
  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True sCaller=VIEW sJobID=' + sJobID
     + ' dbServer=' + dmFinalizedSales.sServer,
     ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

procedure TfrmFinalizedSales.tvFinalizedSalesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if (AItem = tvFinalizedSalesJobFolderLink) or
      (AItem = tvFinalizedSalesBusinessFolderLink) then
    AAllow := True
  else
    AAllow := False;
end;

procedure TfrmFinalizedSales.tvFinalizedSalesMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  s: Integer;
begin
  inherited;
  if (Button = mbRight)  then
  begin
    Site := Sender as TcxGridSite;
    HitTest := Site.GridView.ViewInfo.GetHitTest(X, Y);
    if (HitTest is TcxGridColumnHeaderHitTest) then
    begin
      s := TcxGridColumnHeaderHitTest(HitTest).Column.Index;
      if TcxGridDBTableView(Site.GridView).Items[s].Properties is TcxDateEditProperties then
      begin
        APoint := Point(X, Y);
        APoint := Site.ClientToScreen(APoint);
        HitColumn := s;
        pmPeriod.Popup(APoint.X,Apoint.Y)
      end
    end;
  end;
end;

procedure TfrmFinalizedSales.tvFinalizedSalesMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
var
  AHitTest: TcxCustomGridHitTest;
  AHint: string;
  AColumn: TcxGridColumn;
begin
  if not Assigned(Sender) then exit;
  if not (Sender is TcxGridSite) then exit;

  //determine the current mouse position
  AHitTest := TcxGridSite(Sender).ViewInfo.GetHitTest(X, Y);

  //hide displayed hint if mouse is not over a grid header
  if AHitTest.HitTestCode <> htColumnHeader then
  begin
    TcxCustomHintStyleController(cxHintStyleController1).HideHint;
    Exit;
  end;

  if AHitTest.HitTestCode = htColumnHeader then
  with TcxGridColumnHeaderHitTest(AHitTest) do
  begin
    {check the current column over which the mouse is placed}
    AColumn := Column;
    if TcxGridDBColumn(AColumn).DataBinding.FieldName = 'Finalized_Sales_Amount_Gross' then
    begin
      AHint := 'Combined Finalized of all Split Jobs';
      with tvFinalizedSales.Site.ClientToScreen(Point(X, Y)) do
      begin
        cxHintStyleController1.ShowHint(X+5, Y+5, '', AHint);
      end;
    end
    else
    if TcxGridDBColumn(AColumn).DataBinding.FieldName = 'AdjustedLF' then
    begin
      AHint :=  'Combined LF of all Split Jobs';
      with tvFinalizedSales.Site.ClientToScreen(Point(X, Y)) do
      begin
        cxHintStyleController1.ShowHint(X+5, Y+5, '', AHint);
      end;
    end
    else
    if TcxGridDBColumn(AColumn).DataBinding.FieldName = 'GrossProfit' then
    begin
      AHint :=  'Combined Profit of all Split Jobs';
      with tvFinalizedSales.Site.ClientToScreen(Point(X, Y)) do
      begin
        cxHintStyleController1.ShowHint(X+5, Y+5, '', AHint);
      end;
    end
    else
      cxHintStyleController1.HideHint;
  end;
end;

procedure TfrmFinalizedSales.tvFinalizedSalesTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems21GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then
  begin
    AText := FormatFloat('0.00',(StrToFloatDef(AText,0) * 100));
    AText := AText + '%';
  end;
end;

procedure TfrmFinalizedSales.tvFinalizedSalesTrueJobMarginGetDisplayText(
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

procedure TfrmFinalizedSales.ExecuteApp(sAppName, sPath: String);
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
    if Pos('.exe',sAppName) > 0 then
      sAppName1:= LeftStr(sAppName, Pos('.exe', sAppName) + 3);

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
      // execute the app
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
procedure TfrmFinalizedSales.GetLatestAppVersion(sSentAppName: String);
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
  if pos('.\', sWorkingDirectory) = 1 then begin
    sWorkingDirectory:= RightStr(sWorkingDirectory, Length(sWorkingDirectory) - 2);
    sWorkingDirectory:= ExtractFilePath(Application.ExeName) + sWorkingDirectory;
  end;

  sAppName:= ExtractFileName(sAppName);                                          //strip off any blanks
  sDBServer:= 'dbServer=' + dmgasBinder.sServer;
  AppLog.Msg := '    Searching for Active App: ' + sAppName;
  with dmGASBinder.qrySearch do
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

procedure TfrmFinalizedSales.GroupByQuarter1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdFinalizedSales.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByQuarter;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(4,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmFinalizedSales.GroupThisColumnByDay1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdFinalizedSales.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(0,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp)
end;

procedure TfrmFinalizedSales.GroupThisColumnByMonth1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdFinalizedSales.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByMonth;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(2,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmFinalizedSales.GroupThisColumnByWeek1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdFinalizedSales.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByWeek;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(1,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmFinalizedSales.GroupThisColumnByYear1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdFinalizedSales.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByYear;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(3,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

end.
