unit ufrmProductionSalesReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore,
  dxSkinscxPCPainter, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxCurrencyEdit, cxCalendar,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxControls, cxGridCustomView, cxGrid, cxPC, cxContainer, cxLabel,
  ToolWin, DateUtils, cxDateUtils, cxVariants, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, PCTRefreshButton, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid, cxGridExportLink,
  JvCreateProcess, dxPSContainerLnk, cxDBLookupComboBox, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxScrollbarAnnotations, dxBarBuiltInMenu,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, cxHyperLinkEdit, Data.Win.ADODB,
  dxPScxDBEditorLnks, dxPSTextLnk, dxPSImgLnk, dxUIAClasses, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmProductionSalesReport = class(TPCTSecureForm)
    cxTabControl1: TcxTabControl;
    dxComponentPrinter1: TdxComponentPrinter;
    cxGridPopupMenu1: TcxGridPopupMenu;
    SaveDialog1: TSaveDialog;
    dxComponentPrinter1Link1: TdxGridReportLink;
    grdSales: TcxGrid;
    tvSales: TcxGridDBTableView;
    tvSalesJobNum: TcxGridDBColumn;
    tvSalesPart: TcxGridDBColumn;
    tvSalesSales_Class: TcxGridDBColumn;
    tvSalesBidtype: TcxGridDBColumn;
    tvSalesContractor: TcxGridDBColumn;
    tvSalesBuyer: TcxGridDBColumn;
    tvSalesOwner: TcxGridDBColumn;
    tvSalesJob_Name: TcxGridDBColumn;
    tvSalesstreet_num: TcxGridDBColumn;
    tvSalesstreet_name: TcxGridDBColumn;
    tvSalesJob_Location: TcxGridDBColumn;
    tvSalesSales_Initial: TcxGridDBColumn;
    tvSalesDepartment: TcxGridDBColumn;
    tvSalesteam: TcxGridDBColumn;
    tvSalesTotalTimeOnJob: TcxGridDBColumn;
    tvSalesTotalTimeOnJobEng: TcxGridDBColumn;
    tvSalesbidlogtype: TcxGridDBColumn;
    tvSalesbidsubmitted: TcxGridDBColumn;
    tvSalesbidamount: TcxGridDBColumn;
    tvSalesLFbid: TcxGridDBColumn;
    tvSalesctJobID: TcxGridDBColumn;
    tvSalesApproved_Sales: TcxGridDBColumn;
    tvSalesSales_Amount: TcxGridDBColumn;
    tvSalesLF_SIZE: TcxGridDBColumn;
    tvSalesFinalized_Sales: TcxGridDBColumn;
    tvSalesFinalized_Sales_Amount: TcxGridDBColumn;
    tvSalesLF_Size_Final: TcxGridDBColumn;
    tvSalesFactor: TcxGridDBColumn;
    tvSalesJobMargin: TcxGridDBColumn;
    tvSalesbidresultdate: TcxGridDBColumn;
    tvSalesawardedto: TcxGridDBColumn;
    tvSalesawardreason: TcxGridDBColumn;
    tvSalesLost_Sales_Date: TcxGridDBColumn;
    tvSalesSite_Ready_Date: TcxGridDBColumn;
    tvSalesCity_Region: TcxGridDBColumn;
    tvSalesSub_Region: TcxGridDBColumn;
    tvSalesCounty: TcxGridDBColumn;
    tvSalesLead_Type: TcxGridDBColumn;
    tvSaleslead_category: TcxGridDBColumn;
    tvSaleslead_source: TcxGridDBColumn;
    tvSaleslead_provider: TcxGridDBColumn;
    tvSalesDeposit_Invoiced: TcxGridDBColumn;
    tvSalesDeposit_Received: TcxGridDBColumn;
    tvSalesCut_Job: TcxGridDBColumn;
    tvSalesShipped: TcxGridDBColumn;
    lvSales: TcxGridLevel;
    tvSalesConstruction_Type: TcxGridDBColumn;
    tvSalesDesign_Deposit_Received: TcxGridDBColumn;
    tvSalesCloset_Bid: TcxGridDBColumn;
    tvSalesCloset_Bid_Amount: TcxGridDBColumn;
    tvSalesZip: TcxGridDBColumn;
    tvSalesBidPerLF: TcxGridDBColumn;
    tvSalesSalesPerLF: TcxGridDBColumn;
    tvSalesFinalPerLF: TcxGridDBColumn;
    tvSalesDesignAgreementDate: TcxGridDBColumn;
    tvSalesDesignAgreementAmount: TcxGridDBColumn;
    tvSalesCabClosedByPayment: TcxGridDBColumn;
    tvSalesCabClosedByPaymentUser: TcxGridDBColumn;
    tvSalesCabClosedByPaymentDate: TcxGridDBColumn;
    tvSalesSalesTimeOnJob: TcxGridDBColumn;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    btnResetGrid: TToolButton;
    ToolButton3: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton4: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    btnExport: TToolButton;
    ToolButton2: TToolButton;
    btnDateRange: TToolButton;
    ToolButton5: TToolButton;
    lblDateRange: TcxLabel;
    tvSalesSMBD: TcxGridDBColumn;
    tvSalesAccountManager: TcxGridDBColumn;
    tvSalesJobFolderLink: TcxGridDBColumn;
    tvSalesCabBidToSalesWks: TcxGridDBColumn;
    tvSalesLostReason: TcxGridDBColumn;
    tvSalesLostDetail: TcxGridDBColumn;
    tvSalesCompetitorAwardedTo: TcxGridDBColumn;
    dsSales: TDataSource;
    tvSalesContractorStage: TcxGridDBColumn;
    tvSalesContractorStatus: TcxGridDBColumn;
    tvSalesProjectID: TcxGridDBColumn;
    tvSalesProjectName: TcxGridDBColumn;
    qrySales: TFDQuery;
    tvSalesLot_Num: TcxGridDBColumn;
    tvSalesPlan: TcxGridDBColumn;
    tvSalesArchitecturalLayout: TcxGridDBColumn;
    tvSalesGarageLocation: TcxGridDBColumn;
    tvSalespd_pctPM: TcxGridDBColumn;
    tvSalespd_pctDES: TcxGridDBColumn;
    tvSalesNoOfUnits: TcxGridDBColumn;
    tvSalesLotStatus: TcxGridDBColumn;
    tvSalesBuildingNumber: TcxGridDBColumn;
    tvSalesTarget_Finalized_Amount: TcxGridDBColumn;
    tvSalespd_POApproval: TcxGridDBColumn;
    tvSalesFinalized: TcxGridDBColumn;
    tvSalespd_POAmount: TcxGridDBColumn;
    tvSalesSalesAmount: TcxGridDBColumn;
    tvSalesMarketingName: TcxGridDBColumn;
    tvSalesFinalized_Sales_Amount_Gross: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure grdSalesByQuarterCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure tvSalesDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvSalesCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure cxTabControl1Change(Sender: TObject);
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    function GetDateQuarterValue(ADate: TDateTime): String;
    procedure btnDateRangeClick(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure btnResetGridClick(Sender: TObject);
    procedure tvSalesDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure tvSalesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvSalesMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
  private
    { Private declarations }
  public
    { Public declarations }
    YearBeginning,
    YearEnding: TDateTime;
  end;

var
  frmProductionSalesReport: TfrmProductionSalesReport;
  LOCAL_APP_FOLDER:   String;
  SHARED_APP_FOLDER:  String;
  SHARED_ROOT_FOLDER: String;

const
  cRangeByWeek   = 1;
  cRangeByMonth  = 2;
  cRangeByQtr    = 3;
  cRangeByYear   = 4;
  cRangeByMarket = 5;

implementation

uses
  udmProductionSalesReport, ufrmDateRange, ufrmAbout, uAssocExec, pctUserClass,
  uGasBinder, ufrmProgress, strUtils, udmGasBinder, uGridOperations, ufrmIgnoreUnitCount;

{$R *.dfm}

procedure TfrmProductionSalesReport.FormCreate(Sender: TObject);
begin
  FormRev:= '1.0o';
  inherited;
  TdxVisualRefinements.Reset;
  WindowState := wsMaximized;

  // set app server var
  LOCAL_APP_FOLDER   := '.\modules\';
  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';
end;

procedure TfrmProductionSalesReport.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(tvSales);

  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(Now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  cxTabControl1Change(self);
end;

procedure TfrmProductionSalesReport.grdSalesByQuarterCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
    if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProductionSalesReport.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
  i, j: Integer;
  TotalTime: Integer;
  StartTime: TDateTime;
begin
  inherited;
  try
    Screen.Cursor := crSQLWait;
    Self.ShowStatusMsg('Loading grid view...');
    btnDateRange.Enabled := False;

    qrySales.Close;
    tvSalesSales_Initial.GroupIndex := 1;

    // Sold - YTD   set grouping based on tab
    if (cxTabControl1.TabIndex >= 0) AND (cxTabControl1.TabIndex <= 6) then
    begin
      // current week
      if cxTabControl1.TabIndex = 0 then
      begin
        tvSalesApproved_Sales.Tag := 0;
        tvSalesApproved_Sales.GroupIndex := -1;
        tvSalesBidtype.GroupIndex := -1;
      end;
      // last week
      if cxTabControl1.TabIndex = 1 then
      begin
        tvSalesApproved_Sales.Tag := 0;
        tvSalesApproved_Sales.GroupIndex := -1;
        tvSalesBidtype.GroupIndex := -1;
      end;
      // group by week
      if cxTabControl1.TabIndex = 2 then
      begin
        tvSalesApproved_Sales.Tag := cRangeByWeek;
        tvSalesApproved_Sales.GroupIndex := 0;
        tvSalesApproved_Sales.Sortindex  := 0;
        tvSalesBidtype.GroupIndex := -1;
        btnDateRange.Enabled := True;
      end
      // group by month
      else
      if cxTabControl1.TabIndex = 3 then
      begin
        tvSalesApproved_Sales.Tag := cRangeByMonth;
        tvSalesApproved_Sales.GroupIndex := 0;
        tvSalesApproved_Sales.Sortindex  := 0;
        tvSalesBidtype.GroupIndex := -1;
        btnDateRange.Enabled := True;
      end
      // group by quarter
      else
      if cxTabControl1.TabIndex = 4 then
      begin
        tvSalesApproved_Sales.Tag := cRangeByQtr;
        tvSalesApproved_Sales.GroupIndex := 0;
        tvSalesApproved_Sales.Sortindex  := 0;
        tvSalesBidtype.GroupIndex := -1;
        btnDateRange.Enabled := True;
      end
      // group by year
      else
      if cxTabControl1.TabIndex = 5 then
      begin
        tvSalesApproved_Sales.Tag := cRangeByYear;
        tvSalesApproved_Sales.GroupIndex := 0;
        tvSalesApproved_Sales.Sortindex  := 0;
        tvSalesBidtype.GroupIndex := -1;
        btnDateRange.Enabled := True;
      end
      // group by markets
      else
      if cxTabControl1.TabIndex = 6 then
      begin
        tvSalesBidtype.GroupIndex := 0;
        tvSalesBidtype.Sortindex  := 0;
        tvSalesApproved_Sales.GroupIndex := -1;
        tvSalesApproved_Sales.Tag := cRangeByMarket;
        btnDateRange.Enabled := True;
      end;

      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      lvSales.GridView:= tvSales;

      // current week
      if (cxtabControl1.TabIndex = 0) then
      begin
        WeekBeginning := StartOfTheWeek(Now);
        WeekEnding    := WeekBeginning + 6;
        qrySales.ParamByName('StartDate').Value := WeekBeginning;
        qrySales.ParamByName('EndDate').Value := WeekEnding;
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
      end
      //  last week
      else
      if (cxtabControl1.TabIndex = 1) then
      begin
        WeekBeginning := StartOfTheWeek(Now - 7);
        WeekEnding    := WeekBeginning + 6;
        qrySales.ParamByName('StartDate').Value := WeekBeginning;
        qrySales.ParamByName('EndDate').Value := WeekEnding;
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
      end
      //other views
      else
      begin
        qrySales.ParamByName('StartDate').Value := YearBeginning;
        qrySales.ParamByName('EndDate').Value := YearEnding;
        lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      end;
    end;
    StartTime := Now;
    qrySales.Open();
  finally
  	// free resources
    PCTCollapseAll1.Click;
    Screen.Cursor:= crDefault;
    TotalTime:= SecondsBetween(StartTime, Now);
    Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');
  end;  // try/finally
end;

procedure TfrmProductionSalesReport.tvSalesDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;

  // group by week tag=1
  if (TcxGridDBTableView(lvSales.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvSales.GridView).Items[AItemIndex].Tag = cRangeByWeek{1}) and (VarType(V1) = VarType(V2)) and ((VarType(V1) = varDate) or (VarType(V2) = varDate)) and
    (TcxGridDBTableView(lvSales.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    //check to see if this record has been canceled, if so check to see if the sold amount is negative (the canceled instance)
      //if so, sort by canceled date, not sold date.
    if ((lvSales.GridView).Name = 'tvSales') and (ARecordIndex1 >= 0) and (ARecordIndex2 >= 0) then
    begin
      if V1 = NULL then
      begin
        if ADataController.GetValue(ARecordIndex1, tvSalesLost_Sales_Date.Index) <> Null then
        begin
          if ADataController.GetValue(ARecordIndex1, tvSalesSales_Amount.Index) < 0 then
          begin
            T:= EndOfTheWeek(ADataController.GetValue(ARecordIndex1, tvSalesLost_Sales_Date.Index));
          end
          else
          begin
            if VarType(V2) = varNull then
              Compare := 0
            else
              Compare := 1;
            exit;
          end;
        end
        else
            if VarType(V2) = varNull then
              Compare := 0
            else
              Compare := 1;
            exit;
      end
      // V1 NOT NULL
      else begin
        if ADataController.GetValue(ARecordIndex1, tvSalesLost_Sales_Date.Index) <> Null then
        begin
          if ADataController.GetValue(ARecordIndex1, tvSalesSales_Amount.Index) < 0 then
          begin
            T:= EndOfTheWeek(ADataController.GetValue(ARecordIndex1, tvSalesLost_Sales_Date.Index));
          end
          else
          begin
            T:= EndOfTheWeek(TDateTime(V1));
          end;
        end
        else
          T:= EndOfTheWeek(TDateTime(V1));
      end;
      // V2 NULL
      if V2 = NULL then
      begin
        if ADataController.GetValue(ARecordIndex2, tvSalesLost_Sales_Date.Index) <> Null then
        begin
          if ADataController.GetValue(ARecordIndex2, tvSalesSales_Amount.Index) < 0 then
          begin
            V:= EndOfTheWeek(ADataController.GetValue(ARecordIndex2, tvSalesLost_Sales_Date.Index));
          end
          else
          begin
            Compare:= -1;
            exit;
          end;
        end
        else
          Compare:= -1;

        exit;
      end
      // V2 NOT NULL
      else
      begin
        if ADataController.GetValue(ARecordIndex2, tvSalesLost_Sales_Date.Index) <> Null then
        begin
          if ADataController.GetValue(ARecordIndex2, tvSalesSales_Amount.Index) < 0 then
          begin
            V:= EndOfTheWeek(ADataController.GetValue(ARecordIndex2, tvSalesLost_Sales_Date.Index));
          end
          else
          begin
            V:= EndOfTheWeek(TDateTime(V2));
          end;
        end
        else
          V:= EndOfTheWeek(TDateTime(V2));
      end;
    end
    // default grouping
    else
    begin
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
      begin
        T := EndOfTheWeek(TDateTime(V1));
        V := EndOfTheWeek(TDateTime(V2));//WeekOfTheYear(V2));
      end;
    end;

    If T = V then Compare := 0
    else
    if T < V then Compare := -1
    else
    if T > V then Compare := 1;
  end // end group by week

  // group by Month Tag=2
  else
  if (TcxGridDBTableView(lvSales.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvSales.GridView).Items[AItemIndex].Tag = cRangeByMonth{2}) and
    (VarType(V1) = VarType(V2)) and ((VarType(V1) = varDate) or (VarType(V2) = varDate)) and
    (TcxGridDBTableView(lvSales.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    // is this the column?
    if ((lvSales.GridView).Name = 'tvSales') and (ARecordIndex1 >= 0) and (ARecordIndex2 >= 0) then
    begin
      if V1 = NULL then
      begin
        if ADataController.GetValue(ARecordIndex1, tvSalesLost_Sales_Date.Index) <> Null then
        begin
          if ADataController.GetValue(ARecordIndex1, tvSalesSales_Amount.Index) < 0 then
          begin
            T:= EndOfTheMonth(ADataController.GetValue(ARecordIndex1, tvSalesLost_Sales_Date.Index));
          end
          else
          begin
            if VarType(V2) = varNull then
            Compare := 0
            else
              Compare := 1;

            exit;
          end;
        end
        else
          if VarType(V2) = varNull then
            Compare := 0
          else
            Compare := 1;
          exit;
      end
      else
      begin
        if ADataController.GetValue(ARecordIndex1, tvSalesLost_Sales_Date.Index) <> Null then
        begin
          if ADataController.GetValue(ARecordIndex1, tvSalesSales_Amount.Index) < 0 then
          begin
            T:= EndOfTheMonth(ADataController.GetValue(ARecordIndex1, tvSalesLost_Sales_Date.Index));
          end
          else
          begin
            T:= EndOfTheMonth(TDateTime(V1));
          end;
        end
        else
          T:= EndOfTheMonth(TDateTime(V1));
      end;

      if V2 = NULL then
      begin
        if ADataController.GetValue(ARecordIndex2, tvSalesLost_Sales_Date.Index) <> Null then
        begin
          if ADataController.GetValue(ARecordIndex2, tvSalesSales_Amount.Index) < 0 then
          begin
            V:= EndOfTheMonth(ADataController.GetValue(ARecordIndex2, tvSalesLost_Sales_Date.Index));
          end
          else
          begin
            Compare:= -1;
            exit;
          end;
        end
        else
          Compare:= -1;

        exit;
      end
      //  V2 NOT NULL
      else
      begin
        if ADataController.GetValue(ARecordIndex2, tvSalesLost_Sales_Date.Index) <> Null then
        begin
          if ADataController.GetValue(ARecordIndex2, tvSalesSales_Amount.Index) < 0 then
          begin
            V:= EndOfTheMonth(ADataController.GetValue(ARecordIndex2, tvSalesLost_Sales_Date.Index));
          end
          else
          begin
            V:= EndOfTheMonth(TDateTime(V2));
          end;
        end
        else
          V:= EndOfTheMonth(TDateTime(V2));
      end;
    end
    // V1 and V2 NOT NULL
    else begin
      if VarType(V1) = varNull then
      begin
        if VarType(V2) = varNull
        then
          Compare := 0
        else
          Compare := 1
      end
      else
      if VarType(V2) = varNull then
        Compare := -1
      else
      begin
        T := EndOfTheMonth(TDateTime(V1));
        V := EndOfTheMonth(TDateTime(V2));//WeekOfTheYear(V2));
      end;
    end;

    If T = V then Compare := 0
    else
    if T < V then Compare := -1
    else
    if T > V then Compare := 1;
  end // end gropu by month

  // group by Quarter Tag=3
  else
  if (TcxGridDBTableView(lvSales.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvSales.GridView).Items[AItemIndex].Tag = cRangeByQtr{3}) and
    (VarType(V1) = VarType(V2)) and ((VarType(V1) = varDate) or (VarType(V2) = varDate)) and
    (TcxGridDBTableView(lvSales.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
    // is this the column?
    if ((lvSales.GridView).Name = 'tvSales') and (ARecordIndex1 >= 0) and (ARecordIndex2 >= 0) then
    begin
      if V1 = NULL then
      begin
        if ADataController.GetValue(ARecordIndex1, tvSalesLost_Sales_Date.Index) <> Null then
        begin
          if ADataController.GetValue(ARecordIndex1, tvSalesSales_Amount.Index) < 0 then
          begin
            T:= StartDateOfQuarter(ADataController.GetValue(ARecordIndex1, tvSalesLost_Sales_Date.Index));
          end
          else
          begin
            if VarType(V2) = varNull then
              Compare := 0
            else
              Compare := 1;
            exit;
          end;
        end
        else
          if VarType(V2) = varNull then
            Compare := 0
          else
            Compare := 1;

        exit;
      end
      else
      begin
        if ADataController.GetValue(ARecordIndex1, tvSalesLost_Sales_Date.Index) <> Null then
        begin
          if ADataController.GetValue(ARecordIndex1, tvSalesSales_Amount.Index) < 0 then
          begin
            T:= StartDateOfQuarter(ADataController.GetValue(ARecordIndex1, tvSalesLost_Sales_Date.Index));
          end
          else
          begin
            T:= StartDateOfQuarter(TDateTime(V1));
          end;
        end
        else
          T:= StartDateOfQuarter(TDateTime(V1));
      end;

      if V2 = NULL then
      begin
        if ADataController.GetValue(ARecordIndex2, tvSalesLost_Sales_Date.Index) <> Null then
        begin
          if ADataController.GetValue(ARecordIndex2, tvSalesSales_Amount.Index) < 0 then
          begin
            V:= StartDateOfQuarter(ADataController.GetValue(ARecordIndex2, tvSalesLost_Sales_Date.Index));
          end
          else
          begin
            Compare:= -1;
            exit;
          end;
        end
        else
          Compare:= -1;

        exit;
      end
      //  V2 NOT NULL
      else
      begin
        if ADataController.GetValue(ARecordIndex2, tvSalesLost_Sales_Date.Index) <> Null then
        begin
          if ADataController.GetValue(ARecordIndex2, tvSalesSales_Amount.Index) < 0 then
          begin
            V:= StartDateOfQuarter(ADataController.GetValue(ARecordIndex2, tvSalesLost_Sales_Date.Index));
          end
          else
          begin
            V:= StartDateOfQuarter(TDateTime(V2));
          end;
        end
        else
          V:= StartDateOfQuarter(TDateTime(V2));
      end;
    end
    // V1 and V2 NOT NULL
    else
    begin
      if VarType(V1) = varNull then
      begin
        if VarType(V2) = varNull then
          Compare := 0
        else
          Compare := 1
      end
      else
        if VarType(V2) = varNull then Compare := -1
      else
      begin
        T := StartDateOfQuarter(TDateTime(V1));
        V := StartDateOfQuarter(TDateTime(V2));//WeekOfTheYear(V2));
      end;
    end;

    If T = V then Compare := 0
    else
    if T < V then Compare := -1
    else
    if T > V then Compare := 1;
  end // end gropu by quarter
  // group by Year
  else
  if (TcxGridDBTableView(lvSales.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvSales.GridView).Items[AItemIndex].Tag = cRangeByYear{4}) and
    (VarType(V1) = VarType(V2)) and ((VarType(V1) = varDate) or (VarType(V2) = varDate)) and
    (TcxGridDBTableView(lvSales.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    // is this the column?
    if ((lvSales.GridView).Name = 'tvSales') and (ARecordIndex1 >= 0) and (ARecordIndex2 >= 0) then
    begin
      if V1 = NULL then
      begin
        if ADataController.GetValue(ARecordIndex1, tvSalesLost_Sales_Date.Index) <> Null then
        begin
          if ADataController.GetValue(ARecordIndex1, tvSalesSales_Amount.Index) < 0 then
          begin
            T:= EndOfTheYear(ADataController.GetValue(ARecordIndex1, tvSalesLost_Sales_Date.Index));
          end
          else
          begin
            if VarType(V2) = varNull then
              Compare := 0
            else
              Compare := 1;
            exit;
          end;
        end
        else
          if VarType(V2) = varNull then
            Compare := 0
          else
            Compare := 1;

        exit;
      end
      else
      begin
        if ADataController.GetValue(ARecordIndex1, tvSalesLost_Sales_Date.Index) <> Null then
        begin
          if ADataController.GetValue(ARecordIndex1, tvSalesSales_Amount.Index) < 0 then
          begin
            T:= EndOfTheYear(ADataController.GetValue(ARecordIndex1, tvSalesLost_Sales_Date.Index));
          end
          else
          begin
            T:= EndOfTheYear(TDateTime(V1));
          end;
        end
        else
          T:= EndOfTheYear(TDateTime(V1));
      end;

      if V2 = NULL then
      begin
        if ADataController.GetValue(ARecordIndex2, tvSalesLost_Sales_Date.Index) <> Null then
        begin
          if ADataController.GetValue(ARecordIndex2, tvSalesSales_Amount.Index) < 0 then begin
            V:= StartDateOfQuarter(ADataController.GetValue(ARecordIndex2, tvSalesLost_Sales_Date.Index));
          end else begin
            Compare:= -1;
            exit;
          end;
        end else
          Compare:= -1;
          exit;
      end
      //  V2 NOT NULL
      else begin
        if ADataController.GetValue(ARecordIndex2, tvSalesLost_Sales_Date.Index) <> Null then begin
          if ADataController.GetValue(ARecordIndex2, tvSalesSales_Amount.Index) < 0 then begin
            V:= EndOfTheYear(ADataController.GetValue(ARecordIndex2, tvSalesLost_Sales_Date.Index));
          end else begin
            V:= EndOfTheYear(TDateTime(V2));
          end;
        end else
          V:= EndOfTheYear(TDateTime(V2));
      end;
    end
    // V1 and V2 NOT NULL
    else begin
      if VarType(V1) = varNull then begin
        if VarType(V2) = varNull then
          Compare := 0
        else
          Compare := 1
      end else
        if VarType(V2) = varNull then
          Compare := -1
      else begin
        T := EndOfTheYear(TDateTime(V1));
        V := EndOfTheYear(TDateTime(V2));//WeekOfTheYear(V2));
      end;
    end;

    If T = V then
      Compare := 0
    else
    if T < V then
      Compare := -1
    else
    if T > V then
      Compare := 1;
  end // end group by year

  // default column grouping
  else if VarType(V1) = varNull then begin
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

procedure TfrmProductionSalesReport.tvSalesDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
// calc footer summaries
  procedure CalcFooterSummary;
  var V1, V2, V3, V4, V5, V6, V7, V8, V9, AResult, BResult, CResult, DResult: Variant;
    colBidAmount, colBidLF, colSalesAmount, colSalesLF, colFinalAmount, colFinalLF, colBidPerLF, colSalesPerLF, colFinalPerLF : TcxGridColumn;
    ASummary: TcxDataSummary;
  begin

    // year to date view
    if lvSales.GridView = tvSales then begin
      colBidAmount    := tvSalesbidamount;
      colBidLF        := tvSalesLFbid;
      colSalesAmount  := tvSalesSales_Amount;
      colSalesLF      := tvSalesLF_SIZE;
      colFinalAmount  := tvSalesFinalized_Sales_Amount;
      colFinalLF      := tvSalesLF_Size_Final;

      colBidPerLF     := tvSalesBidPerLF;
      colSalesPerLF   := tvSalesSalesPerLF;
      colFinalPerLF   := tvSalesFinalPerLF;


    end;

    ASummary := lvSales.GridView.DataController.Summary;

    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colBidAmount)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colBidLF)];

    V3  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colSalesAmount)];
    V4  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colSalesLF)];

    V5  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colFinalAmount)];
    V6  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colFinalLF)];

    V7  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colBidPerLF)];
    V8  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colSalesPerLF)];
    V9  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colFinalPerLF)];

    //BID
    if (V1 > 0) AND (V2 > 0) then begin
      AResult := 0;
      if (V2 > 0) then
        AResult :=   Round((V1 / V2) * 100)/100;  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colBidPerLF)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colBidPerLF)] := strToFloat('0.0');

    //SALES
    if (V3 > 0) AND (V4 > 0) then begin
      BResult := 0;
      if (V4 > 0) then
        BResult :=   Round((V3 / V4) * 100)/100;  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colSalesPerLF)] := strToFloat(BResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colSalesPerLF)] := strToFloat('0.0');

    //FINAL
    if (V5 > 0) AND (V6 > 0) then begin
      CResult := 0;
      if (V6 > 0) then
        CResult :=   Round((V5 / V6) * 100)/100;  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colFinalPerLF)] := strToFloat(CResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colFinalPerLF)] := strToFloat('0.0');

  end;

  // calc group summaries
  procedure CalcGropSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if lvSales.GridView = tvSales then
        Result := tvSales.DataController.Groups
        end;

    // calc an individual group 
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V1, V2, V3, V4, V5, V6, AResult, BResult, CResult, DResult: Variant;
      ASummaryItems: TcxDataSummaryItems;
      colBidAmount, colBidLF, colSalesAmount, colSalesLF, colFinalAmount, colFinalLF, colBidPerLF, colSalesPerLF, colFinalPerLF : TcxGridColumn;
    begin
      // year to date view
      if lvSales.GridView = tvSales then
      begin
        colBidAmount    := tvSalesbidamount;
        colBidLF        := tvSalesLFbid;
        colSalesAmount  := tvSalesSales_Amount;
        colSalesLF      := tvSalesLF_SIZE;
        colFinalAmount  := tvSalesFinalized_Sales_Amount;
        colFinalLF      := tvSalesLF_Size_Final;

        colBidPerLF     := tvSalesBidPerLF;
        colSalesPerLF   := tvSalesSalesPerLF;
        colFinalPerLF   := tvSalesFinalPerLF;
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];

      //BID
      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colBidAmount)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colBidLF)];
      AResult := 0;
      if (V1 > 0) AND (V2 > 0) then
      begin
          AResult := (Round((V1 / V2) * 100))/100;
        ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colBidPerLF)] := AResult;
      end
     else
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colBidPerLF)]:= strToFloat('0.0');

      //SALES
      V3 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colSalesAmount)];
      V4 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colSalesLF)];
      BResult := 0;
      if (V3 > 0) AND (V4 > 0) then
      begin
        BResult := (Round((V3 / V4) * 100))/100;
        ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colSalesPerLF)] := BResult;
      end
      else
        ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colSalesPerLF)] := strToFloat('0.0');

      //FINAL
      V5 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colFinalAmount)];
      V6 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colFinalLF)];
      CResult := 0;
      if (V5 > 0) AND (V6 > 0) then
      begin
        CResult := (Round((V5 / V6) * 100))/100;
        ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colFinalPerLF)] := CResult;
      end
      else
        ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colFinalPerLF)] := strToFloat('0.0');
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

procedure TfrmProductionSalesReport.tvSalesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvSalesJobFolderLink then AAllow := True;
end;

procedure TfrmProductionSalesReport.tvSalesMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  iRecordID : Integer;
  frmIgnoreUnitCount: TfrmIgnoreUnitCount;
  sJobID: String;
begin
  inherited;

  if (Button = mbRight)  then
  begin
    Site := Sender as TcxGridSite;
    HitTest := Site.GridView.ViewInfo.GetHitTest(X, Y);

//    if (HitTest is TcxGridColumnHeaderHitTest) then
    if HitTest is TcxGridRecordHitTest then
    begin
//      iRecordID := TcxGridColumnHeaderHitTest(HitTest).Column.Index;
      iRecordID := tvSales.Controller.SelectedRecords[0].RecordIndex;
      sJobID := tvSales.DataController.GetValue(iRecordID, tvSalesctJobID.Index);
      frmIgnoreUnitCount := TfrmIgnoreUnitCount.Create(Self);
      try
        frmIgnoreUnitCount.JobID := StrToIntDef(sJobID,0);
        frmIgnoreUnitCount.ShowModal;
      finally
        frmIgnoreUnitCount.Release;
      end;

//      if TcxGridDBTableView(Site.GridView).Items[s].Properties is TcxDateEditProperties then
//      begin
//        APoint := Point(X, Y);
//        APoint := Site.ClientToScreen(APoint);
//        HitColumn := s;
//        pmPeriod.Popup(APoint.X,Apoint.Y)
//      end;
    end;
  end;
end;

function TfrmProductionSalesReport.GetDateQuarterValue(ADate: TDateTime): String;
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


function TfrmProductionSalesReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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


procedure TfrmProductionSalesReport.btnExportClick(Sender: TObject);
begin
  inherited;
    with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, grdSales, False, True, True, 'xls');
  end;
end;

procedure TfrmProductionSalesReport.btnResetGridClick(Sender: TObject);
begin
  inherited;
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  LoadGridFromRegistry(TcxGridDBTableView(lvSales.GridView));
  PCTRefreshButton1.Click;
end;

function TfrmProductionSalesReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear),
              StartMonthOfQuarter(Adate), 1);
end;


function TfrmProductionSalesReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
var
  AMonth, AYear: Integer;
begin
  AYear := dxGetDateElement(ADate, deYear);
  AMonth := StartMonthOfQuarter(ADate) + 2;
  Result := EncodeDate(AYear, AMonth, MonthDays[IsLeapYear(AYear), AMonth]);
  if not AIgnoreTime then
    Result := Result + EncodeTime(23,59,59,999);
end;

procedure TfrmProductionSalesReport.tvSalesCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvSales.GridView).ItemCount - 1 do begin   // Iterate
    // by week
    if (Pos(TcxGridDBTableView(lvSales.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
       (TcxGridDBTableView(lvSales.GridView).Items[I].Tag = cRangeByWeek) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end                                                                             
    // by month 
    else if (Pos(TcxGridDBTableView(lvSales.GridView).Items[I].Caption,AViewInfo.Text) = 1) and 
      (TcxGridDBTableView(lvSales.GridView).Items[I].Tag = cRangeByMonth) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=4
    else if (Pos(TcxGridDBTableView(lvSales.GridView).Items[I].Caption, AViewInfo.Text) = 1) and 
      (TcxGridDBTableView(lvSales.GridView).Items[I].Tag = cRangeByQtr) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end     
    // by year Tag=5
    else if (Pos(TcxGridDBTableView(lvSales.GridView).Items[I].Caption, AViewInfo.Text) = 1) and 
      (TcxGridDBTableView(lvSales.GridView).Items[I].Tag = cRangeByYear) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
      else
        AViewInfo.Text := 'Year: (BLANK) ';
    end     
    
  end;    // for
end;

procedure TfrmProductionSalesReport.btnDateRangeClick(Sender: TObject);
begin
  inherited;
  if frmDateRange = nil then
    Application.CreateForm(TfrmDateRange, frmDateRange);

  with frmDateRange do begin
    top:= btnDateRange.Top + 20; //header height
    left:= btnDateRange.Left + btnDateRange.Width;
    if ShowModal = mrOK then begin
      YearBeginning := dtStartDate;
      YearEnding    := dtEndDate;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      Application.ProcessMessages;
      cxTabControl1Change(self);
    end;
  end;    // with
    
end;

end.
