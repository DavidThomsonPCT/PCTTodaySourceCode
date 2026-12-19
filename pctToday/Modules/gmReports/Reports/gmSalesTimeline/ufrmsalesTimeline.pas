unit ufrmSalesTimeline;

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
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, dxUIAClasses;

type
  TfrmSalesTimeline = class(TPCTSecureForm)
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
    grdSalesTimeline: TcxGrid;
    tvSalesTimeline: TcxGridDBTableView;
    tvSalesTimelineJobNum: TcxGridDBColumn;
    tvSalesTimelinePart: TcxGridDBColumn;
    tvSalesTimelineSales_Class: TcxGridDBColumn;
    tvSalesTimelineBidtype: TcxGridDBColumn;
    tvSalesTimelineContractor: TcxGridDBColumn;
    tvSalesTimelineBuyer: TcxGridDBColumn;
    tvSalesTimelineOwner: TcxGridDBColumn;
    tvSalesTimelineJob_Name: TcxGridDBColumn;
    tvSalesTimelinestreet_num: TcxGridDBColumn;
    tvSalesTimelinestreet_name: TcxGridDBColumn;
    tvSalesTimelineJob_Location: TcxGridDBColumn;
    tvSalesTimelineSales_Initial: TcxGridDBColumn;
    tvSalesTimelineDepartment: TcxGridDBColumn;
    tvSalesTimelineteam: TcxGridDBColumn;
    tvSalesTimelineTotalTimeOnJob: TcxGridDBColumn;
    tvSalesTimelineTotalTimeOnJobEng: TcxGridDBColumn;
    tvSalesTimelinebidlogtype: TcxGridDBColumn;
    tvSalesTimelinebidsubmitted: TcxGridDBColumn;
    tvSalesTimelinebidamount: TcxGridDBColumn;
    tvSalesTimelineLFbid: TcxGridDBColumn;
    tvSalesTimelineNumber_Of_Units: TcxGridDBColumn;
    tvSalesTimelinectJobID: TcxGridDBColumn;
    tvSalesTimelineApproved_Sales: TcxGridDBColumn;
    tvSalesTimelineSales_Amount: TcxGridDBColumn;
    tvSalesTimelineLF_SIZE: TcxGridDBColumn;
    tvSalesTimelineFinalized_Sales: TcxGridDBColumn;
    tvSalesTimelineFinalized_Sales_Amount: TcxGridDBColumn;
    tvSalesTimelineLF_Size_Final: TcxGridDBColumn;
    tvSalesTimelineFactor: TcxGridDBColumn;
    tvSalesTimelineJobMargin: TcxGridDBColumn;
    tvSalesTimelinebidresultdate: TcxGridDBColumn;
    tvSalesTimelinebidresult: TcxGridDBColumn;
    tvSalesTimelineClose_Detail_ID: TcxGridDBColumn;
    tvSalesTimelineawardedto: TcxGridDBColumn;
    tvSalesTimelineawardreason: TcxGridDBColumn;
    tvSalesTimelineStaticStatus: TcxGridDBColumn;
    tvSalesTimelineStaticStatusDetail: TcxGridDBColumn;
    tvSalesTimelineLost_Sales_Date: TcxGridDBColumn;
    tvSalesTimelineSite_Ready_Date: TcxGridDBColumn;
    tvSalesTimelineCity_Region: TcxGridDBColumn;
    tvSalesTimelineSub_Region: TcxGridDBColumn;
    tvSalesTimelineCounty: TcxGridDBColumn;
    tvSalesTimelineLead_Type: TcxGridDBColumn;
    tvSalesTimelinelead_category: TcxGridDBColumn;
    tvSalesTimelinelead_source: TcxGridDBColumn;
    tvSalesTimelinelead_provider: TcxGridDBColumn;
    tvSalesTimelineDeposit_Invoiced: TcxGridDBColumn;
    tvSalesTimelineDeposit_Received: TcxGridDBColumn;
    tvSalesTimelineShipped: TcxGridDBColumn;
    lvSalesTimeline: TcxGridLevel;
    tvSalesTimelineCabinetCost: TcxGridDBColumn;
    tvSalesTimelineComputerCost: TcxGridDBColumn;
    tvSalesTimelineTotalCost: TcxGridDBColumn;
    tvSalesTimelineMfg_Start: TcxGridDBColumn;
    tvSalesTimelineDesign_Deposit_Received: TcxGridDBColumn;
    tvSalesTimelineConstruction_Type: TcxGridDBColumn;
    tvSalesTimelineFinalized_Sales_Amount_Gross: TcxGridDBColumn;
    tvSalesTimelineTotalTime_Calc_Final_DesEng: TcxGridDBColumn;
    tvSalesTimelineTrueJobMargin: TcxGridDBColumn;
    tvSalesTimelineMarkupAmount: TcxGridDBColumn;
    tvSalesTimelineCabinetsCost: TcxGridDBColumn;
    tvSalesTimelineOptionsCost: TcxGridDBColumn;
    tvSalesTimelineFinishCost: TcxGridDBColumn;
    tvSalesTimelineDeliveryCost: TcxGridDBColumn;
    tvSalesTimelineInstallCost: TcxGridDBColumn;
    tvSalesTimelineTouchUpCost: TcxGridDBColumn;
    tvSalesTimelineReferralCost: TcxGridDBColumn;
    btnCost: TToolButton;
    ToolButton7: TToolButton;
    ToolButton8: TToolButton;
    tvSalesTimelineGreen_Folder_Completed: TcxGridDBColumn;
    tvSalesTimelineCloset_Bid: TcxGridDBColumn;
    tvSalesTimelineCloset_Bid_Amount: TcxGridDBColumn;
    tvSalesTimelineQualifying_Close_Date: TcxGridDBColumn;
    tvSalesTimelineZip: TcxGridDBColumn;
    tvSalesTimelineBidPerLF: TcxGridDBColumn;
    tvSalesTimelineSalesPerLF: TcxGridDBColumn;
    tvSalesTimelineFinalPerLF: TcxGridDBColumn;
    tvSalesTimelineBidToSalesWks: TcxGridDBColumn;
    tvSalesTimelineFinalToMfgStartWks: TcxGridDBColumn;
    tvSalesTimelineSoldToGreenWks: TcxGridDBColumn;
    tvSalesTimelineGreenToFinalWks: TcxGridDBColumn;
    tvSalesTimelineMfgStartToShipWks: TcxGridDBColumn;
    tvSalesTimelineBidToShipWks: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure btnRefreshClick(Sender: TObject);
    procedure btnResetFiltersClick(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure tvSalesTimelineDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure tvSalesTimelineCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
//    procedure tvSalesTimelinePercentOfTotal_FinalizedAmountGetDisplayText(
  //    Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
//      var AText: String);
    procedure btnDateRangeClick(Sender: TObject);
    procedure tvSalesTimelineCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure tvSalesTimelineDblClick(Sender: TObject);
    procedure ExecuteApp(sAppName, sPath: String);
    procedure GetLatestAppVersion(sSentAppName: String);
    procedure tvSalesTimelineDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure tvSalesTimelineAmountPerTimeGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvSalesTimelineTrueJobMarginGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvSalesTimelineTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems21GetText(
      Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
      var AText: string);
    procedure btnCostClick(Sender: TObject);
    procedure tvSalesTimelineTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems21GetText(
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
  frmSalesTimeline: TfrmSalesTimeline;
  LOCAL_APP_FOLDER:   ShortString;
  SHARED_APP_FOLDER:  ShortString;
  SHARED_ROOT_FOLDER: ShortString;

implementation

uses
  udmSalesTimeline, StrUtils, ufrmDateRange, uGridOperations, ufrmAbout, uAssocExec,
  pctUserClass, uGasBinder, ufrmProgress, udmGasBinder;

{$R *.dfm}

// implement a date range
procedure TfrmSalesTimeline.btnCostClick(Sender: TObject);
begin
  inherited;
  if btnCost.Down = True then
  begin

  tvSalesTimelineCabinetsCost.Visible := True;
  tvSalesTimelineOptionsCost.Visible := True;
  tvSalesTimelineFinishCost.Visible := True;
  tvSalesTimelineDeliveryCost.Visible := True;
  tvSalesTimelineInstallCost.Visible := True;
  tvSalesTimelineTouchUpCost.Visible := True;
  tvSalesTimelineReferralCost.Visible := True;
  tvSalesTimelineTotalCost.Visible := True;
  tvSalesTimelineTrueJobMargin.Visible := True;
  tvSalesTimelineMarkupAmount.Visible := True;
  tvSalesTimelineCabinetCost.Visible := True;
  tvSalesTimelineComputerCost.Visible := True;
  end
  else
  begin
  tvSalesTimelineCabinetsCost.Visible := False;
  tvSalesTimelineOptionsCost.Visible := False;
  tvSalesTimelineFinishCost.Visible := False;
  tvSalesTimelineDeliveryCost.Visible := False;
  tvSalesTimelineInstallCost.Visible := False;
  tvSalesTimelineTouchUpCost.Visible := False;
  tvSalesTimelineReferralCost.Visible := False;
  tvSalesTimelineTotalCost.Visible := False;
  tvSalesTimelineTrueJobMargin.Visible := False;
  tvSalesTimelineMarkupAmount.Visible := False;
  tvSalesTimelineCabinetCost.Visible := False;
  tvSalesTimelineComputerCost.Visible := False;
  end;

end;

procedure TfrmSalesTimeline.btnDateRangeClick(Sender: TObject);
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

procedure TfrmSalesTimeline.btnExportClick(Sender: TObject);
begin
  inherited;
    with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, grdSalesTimeline, False, True, True, 'xls');
  end;
end;

procedure TfrmSalesTimeline.btnRefreshClick(Sender: TObject);
begin
  inherited;
  cxTabControl1Change(self);
end;

procedure TfrmSalesTimeline.btnResetFiltersClick(Sender: TObject);
begin
  inherited;
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  LoadGridFromRegistry(TcxGridDBTableView(lvSalesTimeline.GridView));
  btnRefresh.Click;
end;

procedure TfrmSalesTimeline.FormCreate(Sender: TObject);
begin
  FormRev := '1.0h';
  inherited;
  TdxVisualRefinements.Reset;
  WindowState := wsMaximized;

      // set app server var
  LOCAL_APP_FOLDER   := '.\modules\';
  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';
end;

procedure TfrmSalesTimeline.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(tvSalesTimeline);

  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(Now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  cxTabControl1Change(self);
  dmSalesTimeline.tblCloseDetail.Open;
  dmSalesTimeline.tblRegion.Open;
  dmSalesTimeline.tblLeadTypes.Open;
  dmSalesTimeline.tblLeadCategories.Open;
  dmSalesTimeline.tblLostStage.Open;
end;

procedure TfrmSalesTimeline.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
  i: Integer;
  j: Integer;
  sSQL, sSQL2: String;
begin
  inherited;
  bshipped := true;
  if bShipped then
  begin                                                                                                                   //
    try
      Screen.Cursor := crSQLWait;
      Self.ShowStatusMsg('Loading shipped view...');
      btnDateRange.Enabled := False;
      dxComponentPrinter1Link1.ReportTitle.Text := 'Sales Timeline Report';
//      tvSalesTimelineFinalized_Sales.GroupIndex := -1;
//      tvSalesTimelineShipped.GroupIndex   := 0;
      // Sold - YTD   set grouping based on tab
      if (cxTabControl1.TabIndex >= 0) AND (cxTabControl1.TabIndex <= 6) then
      begin
        // current week
        if cxTabControl1.TabIndex = 0 then
        begin
          tvSalesTimelineSales_Initial.Tag := 0;
//          tvSalesTimelineSales_Initial.GroupIndex := 1;
          tvSalesTimelineShipped.GroupIndex := -1;
          tvSalesTimelineBidtype.GroupIndex := - 1;
        end;
        // last week
        if cxTabControl1.TabIndex = 1 then
        begin
          tvSalesTimelineSales_Initial.Tag := 0;
//          tvSalesTimelineSales_Initial.GroupIndex := 1;
          tvSalesTimelineShipped.GroupIndex := -1;
          tvSalesTimelineBidtype.GroupIndex := - 1;
        end;
        // group by week
        if cxTabControl1.TabIndex = 2 then
        begin
          tvSalesTimelineShipped.Tag := cGroupByWeek;
          tvSalesTimelineShipped.GroupIndex := 0;
          tvSalesTimelineBidtype.GroupIndex := - 1;
          btnDateRange.Enabled := True;
        end
        // group by month
        else if cxTabControl1.TabIndex = 3 then
        begin
          tvSalesTimelineShipped.Tag := cGroupByMonth;
          tvSalesTimelineShipped.GroupIndex := 0;
          tvSalesTimelineBidtype.GroupIndex := - 1;
          btnDateRange.Enabled := True;
        end
        // group by quarter
        else if cxTabControl1.TabIndex = 4 then
        begin
          tvSalesTimelineShipped.Tag := cGroupByQuarter;
          tvSalesTimelineShipped.GroupIndex := 0;
          tvSalesTimelineBidtype.GroupIndex := - 1;
          btnDateRange.Enabled := True;
        end
        // group by year
        else if cxTabControl1.TabIndex = 5 then
        begin
          tvSalesTimelineShipped.Tag := cGroupByYear;
          tvSalesTimelineShipped.GroupIndex := 0;
          tvSalesTimelineBidtype.GroupIndex := - 1;
          btnDateRange.Enabled := True;
        end
        // group by markets
        else if cxTabControl1.TabIndex = 6 then
        begin
          tvSalesTimelineBidtype.GroupIndex := 0;
          tvSalesTimelineShipped.GroupIndex := - 1;
  //        tvSalesTimelineSales_Initial.GroupIndex := - 1;
          btnDateRange.Enabled := True;
        end;

        lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
        lvSalesTimeline.GridView:= tvSalesTimeline;
        with dmSalesTimeline.qrySalesTimeline do
        begin
          Close;
          SQL.Clear;
          sSql := 'SELECT * FROM vSalesTimeline ';

          if (cxtabControl1.TabIndex = 0) then
          begin
            WeekBeginning := StartOfTheWeek(DateOf(Now));
            WeekEnding    := EndOfTheWeek(DateOf(Now));
            sSql := sSql + 'WHERE Finalized_Sales_Amount_Gross <> 0 AND Finalized_Sales IS NOT NULL AND Part IN ('''',''A'') AND ((Shipped >= ''' + DateToStr(WeekBeginning) + ''') ';
            sSql := sSql + ' AND (Shipped <= ''' + DateToStr(WeekEnding)    + ''') OR Shipped iS NULL) ';
            lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
          end
          //  last week
          else if  (cxtabControl1.TabIndex = 1) then
          begin
            WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
            WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);
            sSql := sSql + 'WHERE Finalized_Sales_Amount_Gross <> 0 AND Finalized_Sales IS NOT NULL AND Part IN ('''',''A'') AND ((Shipped >= ''' + DateToStr(WeekBeginning) + ''') ';
            sSql := sSql + ' AND (Shipped <= ''' + DateToStr(WeekEnding)    + ''') OR Shipped iS NULL) ';
            lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
          end
          //other views
          else
          begin
            sSql := sSql + 'WHERE Finalized_Sales_Amount_Gross <> 0 AND Finalized_Sales IS NOT NULL  AND Part IN ('''',''A'') AND ((Shipped >= ''' + DateToStr(YearBeginning) + ''') ';
            sSql := sSql + ' AND (Shipped <= ''' + DateToStr(YearEnding)    + ''') OR Shipped iS NULL) ';
            lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
          end;
          sSql := sSql + 'ORDER BY Finalized_Sales';
          Sql.Add(sSql);
          Open;
        end;    // with

        //SET FILTERS for PD
        if sCaller = 'Production' then
        begin
          with tvSalesTimeline.DataController.Filter do
          begin
          Clear;
          tvSalesTimeline.DataController.Filter.AddItem(Root,tvSalesTimelineSales_Initial, foEqual, 'PD', 'PD');
          Active := True;
          end;
        end;

      end;

    finally
      // free resources
      PCTCollapseAll1.Click;
      Screen.Cursor:= crArrow;
      Self.ShowStatusMsg(' ');
    end;  // try/finally
  end
  else                                                                                                                                                    //
  begin
    try
      Screen.Cursor := crSQLWait;
      Self.ShowStatusMsg('Loading finalized view...');
      dxComponentPrinter1Link1.ReportTitle.Text := 'Sales Timeline Report';
      btnDateRange.Enabled := False;
//      tvSalesTimelineFinalized_Sales.GroupIndex   := -1;

      // Sold - YTD   set grouping based on tab
      if (cxTabControl1.TabIndex >= 0) AND (cxTabControl1.TabIndex <= 6) then
      begin
        // current week
        if cxTabControl1.TabIndex = 0 then
        begin
          tvSalesTimelineSales_Initial.Tag := 0;
//          tvSalesTimelineSales_Initial.GroupIndex := 1;
          tvSalesTimelineFinalized_Sales.GroupIndex := -1;
          tvSalesTimelineBidtype.GroupIndex := - 1;
        end;
        // last week
        if cxTabControl1.TabIndex = 1 then
        begin
          tvSalesTimelineSales_Initial.Tag := 0;
//          tvSalesTimelineSales_Initial.GroupIndex := 1;
          tvSalesTimelineFinalized_Sales.GroupIndex := -1;
          tvSalesTimelineBidtype.GroupIndex := - 1;
        end;
        // group by week
        if cxTabControl1.TabIndex = 2 then
        begin
          tvSalesTimelineFinalized_Sales.Tag := cGroupByWeek;
          tvSalesTimelineFinalized_Sales.GroupIndex := 0;
          tvSalesTimelineBidtype.GroupIndex := - 1;
          btnDateRange.Enabled := True;
        end
        // group by month
        else
        if cxTabControl1.TabIndex = 3 then
        begin
          tvSalesTimelineFinalized_Sales.Tag := cGroupByMonth;
          tvSalesTimelineFinalized_Sales.GroupIndex := 0;
          tvSalesTimelineBidtype.GroupIndex := - 1;
          btnDateRange.Enabled := True;
        end
        // group by quarter
        else
        if cxTabControl1.TabIndex = 4 then
        begin
          tvSalesTimelineFinalized_Sales.Tag := cGroupByQuarter;
          tvSalesTimelineFinalized_Sales.GroupIndex := 0;
          tvSalesTimelineBidtype.GroupIndex := - 1;
          btnDateRange.Enabled := True;
        end
        // group by year
        else
        if cxTabControl1.TabIndex = 5 then
        begin
          tvSalesTimelineFinalized_Sales.Tag := cGroupByYear;
          tvSalesTimelineFinalized_Sales.GroupIndex := 0;
          tvSalesTimelineBidtype.GroupIndex := - 1;
          btnDateRange.Enabled := True;
        end
        // group by markets
        else
        if cxTabControl1.TabIndex = 6 then
        begin
          tvSalesTimelineBidtype.GroupIndex := 0;
          tvSalesTimelineFinalized_Sales.GroupIndex := - 1;
  //        tvSalesTimelineSales_Initial.GroupIndex := - 1;
          btnDateRange.Enabled := True;
        end;

        lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
        lvSalesTimeline.GridView:= tvSalesTimeline;
        with dmSalesTimeline.qrySalesTimeline do
        begin
          Close;
          SQL.Clear;
          sSql := 'SELECT * FROM vSalesTimeline ';

          if (cxtabControl1.TabIndex = 0) then
          begin
            WeekBeginning := StartOfTheWeek(DateOf(Now));
            WeekEnding    := EndOfTheWeek(DateOf(Now));
            sSql := sSql + 'WHERE Finalized_Sales_Amount_Gross <> 0 AND Finalized_Sales IS NOT NULL AND Part IN ('''',''A'') AND ((Shipped >= ''' + DateToStr(WeekBeginning) + ''') ';
            sSql := sSql + ' AND (Shipped <= ''' + DateToStr(WeekEnding)    + ''') OR Shipped iS NULL) ';
            lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
          end
          //  last week
          else
          if  (cxtabControl1.TabIndex = 1) then
          begin
            //Set Week variable equal to beginning and ending dates of week
            WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
            WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);
            sSql := sSql + 'WHERE Finalized_Sales_Amount_Gross <> 0 AND Finalized_Sales IS NOT NULL AND Part IN ('''',''A'') AND ((Shipped >= ''' + DateToStr(WeekBeginning) + ''') ';
            sSql := sSql + ' AND (Shipped <= ''' + DateToStr(WeekEnding)    + ''') OR Shipped iS NULL) ';
            lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
          end
          //other views
          else
          begin
            sSql := sSql + 'WHERE Finalized_Sales_Amount_Gross <> 0 AND Finalized_Sales IS NOT NULL AND Part IN ('''',''A'') AND ((Shipped >= ''' + DateToStr(YearBeginning) + ''') ';
            sSql := sSql + ' AND (Shipped <= ''' + DateToStr(YearEnding)    + ''') OR Shipped iS NULL) ';
            lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
          end;
          sSql := sSql + 'ORDER BY Finalized_Sales';
          Sql.Add(sSql);
          Open;
        end;    // with

        //SET FILTERS for PD
        if sCaller = 'Production' then begin
          with tvSalesTimeline.DataController.Filter do begin
          Clear;
          tvSalesTimeline.DataController.Filter.AddItem(Root,tvSalesTimelineSales_Initial, foEqual, 'PD', 'PD');
          Active := True;
          end;
        end;

      end;

    finally
      // free resources
      PCTCollapseAll1.Click;
      Screen.Cursor:= crArrow;
      Self.ShowStatusMsg(' ');
    end;  // try/finally
  end;
end;


// display filtered columns in sky blue
procedure TfrmSalesTimeline.tvSalesTimelineAmountPerTimeGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
//  if ((tvSalesTimelineTotalTimeOnJob.DataBinding.Field.Value > 0) AND
//     (tvSalesTimelineFinalized_Sales_Amount.DataBinding.Field.Value > 0)) then
//     tvSalesTimelineAmountPerTime.DataBinding.Field.Value := (tvSalesTimelineFinalized_Sales_Amount.DataBinding.Field.Value)/(tvSalesTimelineTotalTimeOnJob.DataBinding.Field.Value);
end;

procedure TfrmSalesTimeline.tvSalesTimelineCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmSalesTimeline.tvSalesTimelineCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvSalesTimeline.GridView).ItemCount - 1 do begin   // Iterate
    // by week tag = 2
    if (Pos(TcxGridDBTableView(lvSalesTimeline.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
       (TcxGridDBTableView(lvSalesTimeline.GridView).Items[I].Tag = {1}cGroupByWeek) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end 
    // by month tag = 3
    else if (Pos(TcxGridDBTableView(lvSalesTimeline.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
        (TcxGridDBTableView(lvSalesTimeline.GridView).Items[I].Tag = {2}cGroupByMonth) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then  begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=4
    else if (Pos(TcxGridDBTableView(lvSalesTimeline.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvSalesTimeline.GridView).Items[I].Tag = {3}cGroupByQuarter) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=5
    else if (Pos(TcxGridDBTableView(lvSalesTimeline.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(lvSalesTimeline.GridView).Items[I].Tag = {3}cGroupByYear) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';      
      end
      else
        AViewInfo.Text := 'YearQtr: (BLANK) ';
    end;
  end;    // for
end;


procedure TfrmSalesTimeline.tvSalesTimelineDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;

    //group by week
  if (TcxGridDBTableView(lvSalesTimeline.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvSalesTimeline.GridView).Items[AItemIndex].Tag = cGroupByWeek){2} and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvSalesTimeline.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end 
  //group by month
  else if (TcxGridDBTableView(lvSalesTimeline.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvSalesTimeline.GridView).Items[AItemIndex].Tag = cGroupByMonth{3}) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvSalesTimeline.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else if (TcxGridDBTableView(lvSalesTimeline.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvSalesTimeline.GridView).Items[AItemIndex].Tag = cGroupByQuarter{4}) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvSalesTimeline.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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
  else if (TcxGridDBTableView(lvSalesTimeline.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvSalesTimeline.GridView).Items[AItemIndex].Tag = cGroupByYear{5}) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvSalesTimeline.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := AYear - AYear2;
  end 

  // default compare
  else if VarType(V1) = varNull then begin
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

procedure TfrmSalesTimeline.tvSalesTimelineDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
  // calc footer summaries
  procedure CalcFooterSummary;
  var V1, V2, V3, V4, V5, V6, V7, V8, V9, V10, V11, V12, V13, V14, V15, AResult, BResult, CResult, DResult, EResult, FResult, GResult: Variant;
    ColCabCost, ColCompCost, ColFactor, ColFinalized, ColFinalized2, ColTotalCost, ColJobMargin, ColTimeOnJob, ColAmountPerTime, ColFinalDesTime,
    ColTrueJobMargin, colBidAmount, colBidLF, colSalesAmount, colSalesLF, coLFinalAmount, colFinalLF, colBidPerLF, colSalesPerLF, colFinalPerLF: TcxGridColumn;
    ASummary: TcxDataSummary;
  begin

    // year to date view
    if lvSalesTimeline.GridView = tvSalesTimeline then begin
      ColCabCost  := tvSalesTimelineCabinetCost;
      ColCompCost := tvSalesTimelineComputerCost;
      ColFactor   := tvSalesTimelineFactor;

      ColFinalized  := tvSalesTimelineFinalized_Sales_Amount_Gross;
      ColFinalized2 := tvSalesTimelineFinalized_Sales_Amount;
      ColTotalCost  := tvSalesTimelineTotalCost;
      ColJobMargin  := tvSalesTimelineJobMargin;

      colBidAmount  := tvSalesTimelinebidamount;
      colBidLF      := tvSalesTimelineLFbid;
      colSalesAmount:= tvSalesTimelineSales_Amount;
      colSalesLF    := tvSalesTimelineLF_SIZE;
      colFinalAmount:= tvSalesTimelineFinalized_Sales_Amount;
      colFinalLF    := tvSalesTimelineLF_Size_Final;

      colBidPerLF   := tvSalesTimelineBidPerLF;
      colSalesPerLF := tvSalesTimelineSalesPerLF;
      colFinalPerLF := tvSalesTimelineFinalPerLF;


      ColTimeOnJob      := tvSalesTimelineTotalTimeOnJob;
      ColFinalDesTime   := tvSalesTimelineTotalTime_Calc_Final_DesEng;

      ColTrueJobMargin  := tvSalesTimelineTrueJobMargin;

    end;

    ASummary := lvSalesTimeline.GridView.DataController.Summary;

    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColCabCost)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColCompCost)];

    V3  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColFinalized)];
    V4  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColTotalCost)];

    V5  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColTimeOnJob)];
    V7  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColFinalized2)];

    V10 := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colBidAmount)];
    V11 := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colBidLF)];
    V12 := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colSalesAmount)];
    V13 := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colSalesLF)];
    V14 := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colFinalAmount)];
    V15 := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colFinalLF)];

    
    //Cabinet Markup
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then begin
      AResult := 0;
      if (V2 > 0) then
        AResult :=   Round((V1 / V2) * 100)/100;  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFactor)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFactor)] := strToFloat('0.0');

    //Job Markup
    if (NOT VarIsNull(V3)) AND (NOT VarIsNull(V4)) then begin
      BResult := 0;
      if (V4 > 0) then
        BResult :=   Round((V3 / V4) * 100)/100;  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColJobMargin)] := strToFloat(BResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColJobMargin)] := strToFloat('0.0');

    //Job Margin
    if (NOT VarIsNull(V3)) AND (NOT VarIsNull(V4)) then begin
      CResult := 0;
      if (V3 > 0) then
        CResult :=   (((V3 - V4)/ V3) * 10000)/10000;  // V1 / V2;
//        CResult := Round((V3 - V4 / V3) * 100)/100;  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColTrueJobMargin)] := strToFloat(CResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColTrueJobMargin)] := strToFloat('0.0');

    //Revenue per Des Eng Time
    if (NOT VarIsNull(V5)) AND (NOT VarIsNull(V7)) then begin
      DResult := 0;
      if (V5 > 0) then
        DResult :=   Round((V7 / V5) * 100)/100;  //
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFinalDesTime)] := strToFloat(DResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFinalDesTime)] := strToFloat('0.0');


    //Bid Amount per LF
    if (NOT VarIsNull(V10)) AND (NOT VarIsNull(V11)) then begin
      EResult := 0;
      if (V10 > 0) AND (V11 > 0) then
        EResult :=   Round((V10 / V11) * 100)/100;  //
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colBidPerLF)] := strToFloat(EResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colBidPerLF)] := strToFloat('0.0');

    //Sales Amount per LF
    if (NOT VarIsNull(V12)) AND (NOT VarIsNull(V13)) then begin
      FResult := 0;
      if (V12 > 0) AND (V13 > 0) then
        FResult :=   Round((V12 / V13) * 100)/100;  //
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colSalesPerLF)] := strToFloat(FResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colSalesPerLF)] := strToFloat('0.0');

    //Final Amount per LF
    if (NOT VarIsNull(V14)) AND (NOT VarIsNull(V15)) then begin
      GResult := 0;
      if (V14 > 0) AND (V15 > 0) then
        GResult :=   Round((V14 / V15) * 100)/100;  //
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colFinalPerLF)] := strToFloat(GResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colFinalPerLF)] := strToFloat('0.0');

  end;

  // calc group summaries
  procedure CalcGropSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if lvSalesTimeline.GridView = tvSalesTimeline then
        Result := tvSalesTimeline.DataController.Groups
        end;

    // calc an individual group 
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V1, V2, V3, V4, V5, V6, V10, V11, V12, V13, V14, V15,  AResult, BResult, CResult, DResult, EResult, FResult, GResult: Variant;
      ASummaryItems: TcxDataSummaryItems;
      ColCabCost, ColCompCost, ColFactor, ColFinalized, ColFinalized2, ColTotalCost, ColJobMargin, ColTimeOnJob, ColAmountPerTime, ColFinalDesTime,
      colBidAmount, colBidLF, colSalesAmount, colSalesLF, coLFinalAmount, colFinalLF, colBidPerLF, colSalesPerLF, colFinalPerLF, ColTrueJobMargin: TcxGridColumn;
    begin
      // year to date view
      if lvSalesTimeline.GridView = tvSalesTimeline then
      begin
        ColCabCost  := tvSalesTimelineCabinetCost;
        ColCompCost := tvSalesTimelineComputerCost;
        ColFactor   := tvSalesTimelineFactor;

        ColFinalized  := tvSalesTimelineFinalized_Sales_Amount_Gross;
        ColFinalized2 := tvSalesTimelineFinalized_Sales_Amount;
        ColTotalCost  := tvSalesTimelineTotalCost;
        ColJobMargin  := tvSalesTimelineJobMargin;

        ColTimeOnJob      := tvSalesTimelineTotalTimeOnJob;
        ColFinalDesTime   := tvSalesTimelineTotalTime_Calc_Final_DesEng;

      colBidAmount  := tvSalesTimelinebidamount;
      colBidLF      := tvSalesTimelineLFbid;
      colSalesAmount:= tvSalesTimelineSales_Amount;
      colSalesLF    := tvSalesTimelineLF_SIZE;
      colFinalAmount:= tvSalesTimelineFinalized_Sales_Amount;
      colFinalLF    := tvSalesTimelineLF_Size_Final;

      colBidPerLF   := tvSalesTimelineBidPerLF;
      colSalesPerLF := tvSalesTimelineSalesPerLF;
      colFinalPerLF := tvSalesTimelineFinalPerLF;

        ColTrueJobMargin  := tvSalesTimelineTrueJobMargin;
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
      V3 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColFinalized)];
      V4 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColTotalCost)];
      BResult := 0;
      if (V4 > 0) then
        BResult := (Round((V3 / V4) * 100))/100;
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColJobMargin)] := BResult;

      //True Job Margin
      V3 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColFinalized)];
      V4 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColTotalCost)];
      CResult := 0;
      if (V3 > 0) then
        CResult :=   (((V3 - V4) / V3) * 10000)/10000;  // V1 / V2;
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColTrueJobMargin)] := CResult;

      //Revenue per Des Eng Time
      V5 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColFinalized2)];
      V6 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(ColTimeOnJob)];
      DResult := 0;
      if (V6 > 0) then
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
function TfrmSalesTimeline.GetDateQuarterValue(ADate: TDateTime): String;
var sqtr, sYr: string;
    i, iQtr: integer;
begin
//   i := GetDateElement(Adate, deMonth) div 4 + 1;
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
function TfrmSalesTimeline.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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
//  Result := GetDateElement(ADate, deMonth) div 4 * 3 + 1;
end;




// return a dates starting quarter date
function TfrmSalesTimeline.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear),
              StartMonthOfQuarter(Adate), 1);
end;



// return a dates ending quarter date
function TfrmSalesTimeline.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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

procedure TfrmSalesTimeline.tvSalesTimelineDblClick(
  Sender: TObject);
var oldCurs: TCursor;  iRecordID : Integer; sJobID, sFile : String;
begin
  inherited;

  iRecordID   := tvSalesTimeline.Controller.SelectedRecords[0].RecordIndex;
  sJobID      := tvSalesTimeline.DataController.GetValue(iRecordID, tvSalesTimelinectJobID.Index);

  oldCurs := screen.Cursor;
  screen.Cursor := crHourGlass;
  sFile := 'gmBidSalesForm.exe';
  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True sCaller=VIEW sJobID=' + sJobID
     + ' dbServer=' + dmSalesTimeline.sServer,
     ExtractFilePath(Application.exename));
  screen.Cursor := oldCurs;
end;


procedure TfrmSalesTimeline.tvSalesTimelineTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems21GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FormatFloat('0.00',(StrToFloatDef(AText,0) * 100));
    AText := AText + '%';
  end;
end;

procedure TfrmSalesTimeline.tvSalesTimelineTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems21GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FormatFloat('0.00',(StrToFloatDef(AText,0) * 100));
    AText := AText + '%';
  end;
end;

procedure TfrmSalesTimeline.tvSalesTimelineTrueJobMarginGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

//-----------------------------------------------------------------------------
// execute an application... note sAppName must have full path if sPath is empty or null
// if sPath is empty, then application comes from the MyApps location.
// if sPath contains a value, then the application is a pctToday module.
//-----------------------------------------------------------------------------
procedure TfrmSalesTimeline.ExecuteApp(sAppName, sPath: String);
var sPswrd, sColSec, sCommandLine, sAppName1, sDir: String;
    AssExc: TAssocExec;
    sAppType,sCurrDir: String;
begin
  try

    with frmProgress do begin
      frmProgress := TfrmProgress.Create(application);
      frmProgress.lblCaption.Caption := 'Executing... ';// + ExtractFilePath(sAppName);
      frmProgress.lblStatement.Caption := '';
      frmProgress.ProgressBar.Visible := false;
      frmProgress.btnCancel.Visible := False;
//      frmProgress.Show;
//      frmProgress.Update;
//      AppLog.Msg := 'Executing: ' + sAppName;
    end;    // with
    Application.ProcessMessages;

    // remove the application parameters
    if Pos('.exe',sAppName) > 0 then
      sAppName1:= LeftStr(sAppName, Pos('.exe', sAppName) + 3);

    sCurrDir := GetCurrentDir;
//    sCurrDir := RemoveLastPart(sCurrDir);
    ShowStatusMsg(sCurrDir);
//    sAppName1 := ExtractFileName(sAppName);
    if (not FileExists(sAppName1)) then begin
      frmProgress.lblCaption.Caption:= 'Application not found!';
      frmProgress.lblStatement.Caption:= 'Getting latest version of ' + sAppName1;
      frmProgress.Show;
      GetLatestAppVersion(sAppName); //calls gasGUM, which will execute the app.
//      AppLog.Msg := '  Update required for ' + ExtractFileName(sAppName1);
      exit;
    end;
    frmProgress.Update;
    Application.ProcessMessages;
    sCommandLine := sAppName;

    with JvCreateProcess do begin
      // execute the app
      frmProgress.Update;
      Application.ProcessMessages;
//      AppLog.Msg := '  Executing: ['+ sCommandLine + ']';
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
//    AppLog.Msg := '  EXIT ExecuteApp';
  end;  // try/except

end;

//GET LASTEST APP VERSION
procedure TfrmSalesTimeline.GetLatestAppVersion(sSentAppName: String);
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
  with dmGASBinder.qrySearch3 do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM gasApps WHERE AppID = ''' + sAppName + ''' AND Active = 1');
    Open;
    if not Eof then begin
      sAppVer:= FieldByName('CurrentVersion').AsString;
      AppLog.Msg := '    APP Version FOUND';
    end else begin
      MessageDlg('Cannot find a current version of ' + sAppName + '. Please notify IT',
                 mtError, [mbOK], 0);
      AppLog.Msg := '      Could not find an active version of ' + sAppName;
      AppLog.Msg := '    Exit GetLatestAppVersion: [' + sSentAppName + ']';
      exit;
    end;
  end;    // with

  sCommandLine := SHARED_APP_FOLDER + 'gasGUM.EXE AppID=' + sAppName + //debug
                    ' AppVer=' + sAppVer + ' AppDir=' + sWorkingDirectory +
                    ' AutoUpdate=True ' + sDBServer + ' ' + sAppParams;
  AppLog.Msg := 'CommandLine = ' + sCommandLine;
  Applog.Msg := 'Current Directory = ' + GetCurrentDir;
  Applog.Msg := '    Working Directory = ' + sWorkingDirectory;
  Applog.Msg := 'Calling gasGUM: ' + sCommandline;

  with JvCreateProcess do begin
    CommandLine:= sCommandLine;
    CurrentDirectory:= '';
    bWaitForTerminate:= WaitForTerminate;  //save last wait state
    WaitForTerminate:= True;
    Run;
    while state = psWaiting do begin
      Sleep(100);
      Application.ProcessMessages;
    end;    // while
    WaitForTerminate:= bWaitForTerminate;  //restore previous wait state.
  end;    // with

  AppLog.Msg := '    Exit GetLatestAppVersion: [' + sSentAppName + ']';

end;


end.
