unit ufrmGFCReport;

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
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, cxHyperLinkEdit, System.UITypes, dxBarBuiltInMenu,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts;

type
  TfrmGFCReport = class(TPCTSecureForm)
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
    grdGreenFolder: TcxGrid;
    gvGreenFolder: TcxGridDBTableView;
    gvGreenFolderJobNum: TcxGridDBColumn;
    gvGreenFolderPart: TcxGridDBColumn;
    gvGreenFolderSales_Class: TcxGridDBColumn;
    gvGreenFolderBidtype: TcxGridDBColumn;
    gvGreenFolderContractor: TcxGridDBColumn;
    gvGreenFolderBuyer: TcxGridDBColumn;
    gvGreenFolderOwner: TcxGridDBColumn;
    gvGreenFolderJob_Name: TcxGridDBColumn;
    gvGreenFolderstreet_num: TcxGridDBColumn;
    gvGreenFolderstreet_name: TcxGridDBColumn;
    gvGreenFolderJob_Location: TcxGridDBColumn;
    gvGreenFolderSales_Initial: TcxGridDBColumn;
    gvGreenFolderDepartment: TcxGridDBColumn;
    gvGreenFolderteam: TcxGridDBColumn;
    gvGreenFolderTotalTimeOnJob: TcxGridDBColumn;
    gvGreenFolderTotalTimeOnJobEng: TcxGridDBColumn;
    gvGreenFolderbidlogtype: TcxGridDBColumn;
    gvGreenFolderbidsubmitted: TcxGridDBColumn;
    gvGreenFolderbidamount: TcxGridDBColumn;
    gvGreenFolderLFbid: TcxGridDBColumn;
    gvGreenFolderNumber_Of_Units: TcxGridDBColumn;
    gvGreenFolderctJobID: TcxGridDBColumn;
    gvGreenFolderApproved_Sales: TcxGridDBColumn;
    gvGreenFolderSales_Amount: TcxGridDBColumn;
    gvGreenFolderLF_SIZE: TcxGridDBColumn;
    gvGreenFolderFinalized_Sales: TcxGridDBColumn;
    gvGreenFolderFinalized_Sales_Amount: TcxGridDBColumn;
    gvGreenFolderLF_Size_Final: TcxGridDBColumn;
    gvGreenFolderSite_Ready_Date: TcxGridDBColumn;
    gvGreenFolderCity_Region: TcxGridDBColumn;
    gvGreenFolderSub_Region: TcxGridDBColumn;
    gvGreenFolderCounty: TcxGridDBColumn;
    gvGreenFolderDeposit_Invoiced: TcxGridDBColumn;
    gvGreenFolderDeposit_Received: TcxGridDBColumn;
    gvGreenFolderShipped: TcxGridDBColumn;
    grdGreenFolderLevel1: TcxGridLevel;
    gvGreenFolderMfg_Start: TcxGridDBColumn;
    gvGreenFolderDesign_Deposit_Received: TcxGridDBColumn;
    gvGreenFolderConstruction_Type: TcxGridDBColumn;
    gvGreenFolderFinalized_Sales_Amount_Gross: TcxGridDBColumn;
    gvGreenFolderTotalTime_Calc_Final_DesEng: TcxGridDBColumn;
    ToolButton7: TToolButton;
    gvGreenFolderGreen_Folder_Completed: TcxGridDBColumn;
    gvGreenFolderLost_Sales_Date: TcxGridDBColumn;
    gvGreenFolderCloset_Bid: TcxGridDBColumn;
    gvGreenFolderCloset_Bid_Amount: TcxGridDBColumn;
    gvGreenFolderZip: TcxGridDBColumn;
    gvGreenFolderGreenFolderLink: TcxGridDBColumn;
    gvGreenFolderJobLinkFolder: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure btnRefreshClick(Sender: TObject);
    procedure btnResetFiltersClick(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure grdFinalizedSalesReportYearToDateDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure gvGreenFolderCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
//    procedure grdFinalizedSalesReportYearToDatePercentOfTotal_FinalizedAmountGetDisplayText(
  //    Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
//      var AText: String);
    procedure btnDateRangeClick(Sender: TObject);
    procedure gvGreenFolderCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure ExecuteApp(sAppName, sPath: String);
    procedure GetLatestAppVersion(sSentAppName: String);
    procedure grdFinalizedSalesReportYearToDateDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure gvGreenFolderTrueJobMarginGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure grdFinalizedSalesReportYearToDateTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems21GetText(
      Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
      var AText: string);
    procedure gvGreenFolderEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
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
  frmGFCReport: TfrmGFCReport;
  LOCAL_APP_FOLDER:   String;
  SHARED_APP_FOLDER:  String;
  SHARED_ROOT_FOLDER: String;

implementation
uses udmGFCReport, StrUtils, ufrmDateRange, uGridOperations, ufrmAbout, uAssocExec,
pctUserClass, uGasBinder, ufrmProgress, udmGasBinder;

{$R *.dfm}

// implement a date range
procedure TfrmGFCReport.btnDateRangeClick(Sender: TObject);
begin
  inherited;
    Screen.Cursor := crSQLWait;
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
    Screen.Cursor := crArrow;
end;

procedure TfrmGFCReport.btnExportClick(Sender: TObject);
begin
  inherited;
    with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, grdGreenFolder, False, True, True, 'xls');
  end;
end;

procedure TfrmGFCReport.btnRefreshClick(Sender: TObject);
begin
  inherited;
  cxTabControl1Change(self);
end;

procedure TfrmGFCReport.btnResetFiltersClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  LoadGridFromRegistry(TcxGridDBTableView(grdGreenFolderLevel1.GridView));
  btnRefresh.Click;
  Screen.Cursor := crArrow;
end;


procedure TfrmGFCReport.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
//  FreeAndNil(frmFinalizedSales);
end;

procedure TfrmGFCReport.FormCreate(Sender: TObject);
begin
  FormRev := '2.0a';
  inherited;
  WindowState := wsMaximized;

  LOCAL_APP_FOLDER   := '.\modules\';
  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\' ;
  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';
  TdxVisualRefinements.Reset;
end;

procedure TfrmGFCReport.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(gvGreenFolder);

  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(Now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  cxTabControl1Change(self);
end;

 procedure TfrmGFCReport.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
  sSQL, sSQL2: String;
begin
  inherited;
  try
    Screen.Cursor := crSQLWait;
    Self.ShowStatusMsg('Loading grid view...');
    btnDateRange.Enabled := False;
    gvGreenFolderGreen_Folder_Completed.GroupIndex   := -1;

    // Sold - YTD   set grouping based on tab
    if (cxTabControl1.TabIndex >= 0) and (cxTabControl1.TabIndex <= 6) then
    begin
      // current week
      if cxTabControl1.TabIndex = 0 then
        gvGreenFolderSales_Initial.Tag := 0;
      // last week
      if cxTabControl1.TabIndex = 1 then
        gvGreenFolderSales_Initial.Tag := 0;

      gvGreenFolderSales_Initial.GroupIndex := 1;
      gvGreenFolderGreen_Folder_Completed.GroupIndex := -1;

      // group by week
      if cxTabControl1.TabIndex = 2 then
      begin
        gvGreenFolderGreen_Folder_Completed.Tag := cGroupByWeek;
        gvGreenFolderGreen_Folder_Completed.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end
      // group by month
      else
      if cxTabControl1.TabIndex = 3 then
      begin
        gvGreenFolderGreen_Folder_Completed.Tag := cGroupByMonth;
        gvGreenFolderGreen_Folder_Completed.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end
      // group by quarter
      else
      if cxTabControl1.TabIndex = 4 then
      begin
        gvGreenFolderGreen_Folder_Completed.Tag := cGroupByQuarter;
        gvGreenFolderGreen_Folder_Completed.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end
      // group by year
      else
      if cxTabControl1.TabIndex = 5 then
      begin
        gvGreenFolderGreen_Folder_Completed.Tag := cGroupByYear;
        gvGreenFolderGreen_Folder_Completed.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end;

      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      grdGreenFolderLevel1.GridView:= gvGreenFolder;
      with dmGFCReport.qryGreenFolder do
      begin
        Close;
        SQL.Clear;
        sSql :=
        {$region 'SQL 1'}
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
          '  ,Zip '+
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
          '  ,Closet_Bid '+
          '  ,Closet_Bid_Amount '+
          '  ,CabinetsCost '+
          '  ,OptionsCost '+
          '  ,FinishCost '+
          '  ,ReferralCost '+
          '  ,TouchupCost '+
          '  ,DeliveryCost '+
          '  ,InstallCost '+
          '  ,Green_Folder_Completed '+
          '  ,GreenFolderLink '+
          '  ,JobFolderLink '+
          ' FROM SalesReports_View ';
          {$endregion}

        sSql2 := 'UNION ALL '+

        {$region 'SQL 2'}
          'SELECT JobNum '+
          '	,Contractor '+
          '	,Sales_Class '+
          '	,Job_Name '+
          '	,Buyer '+
          '	,OWNER '+
          '	,Part '+
          '	,Approved_Sales '+
          '	,Sales_Amount '+
          '	,Sales_Initial '+
          '	,LF_SIZE '+
          '	,Job_Location '+
          '	,Zip '+
          '	,Finalized_Sales '+
          '	,- Finalized_Sales_Amount '+
          '	,- LF_Size_Final '+
          '	,TotalTimeOnJob '+
          '	,TotalTimeOnJobEng '+
          '	,Department '+
          '	,Street_Name '+
          '	,Street_Num '+
          '	,LFbid '+
          '	,bidsubmitted '+
          '	,bidamount '+
          '	,bidresult '+
          '	,- Number_Of_Units '+
          '	,bidresultdate '+
          '	,awardedto '+
          '	,awardreason '+
          '	,Lost_Sales_Date '+
          '	,Lead_Category '+
          '	,Lead_Source '+
          '	,Lead_Provider '+
          '	,Close_Detail_ID '+
          '	,team '+
          '	,bidtype '+
          '	,bidlogtype '+
          '	,Construction_Type '+
          '	,ctjobid '+
          '	,nextfollowupdate '+
          '	,JobStage '+
          '	,loggedin '+
          '	,Site_Ready_Date '+
          '	,Lead_Type '+
          '	,Region '+
          '	,County '+
          '	,City_Region '+
          '	,Sub_Region '+
          '	,JobMargin '+
          '	,Factor '+
          '	,StaticStatus '+
          '	,StaticStatusDetail '+
          '	,Design_Deposit_Received '+
          '	,Deposit_Received '+
          '	,Deposit_Invoiced '+
          '	,Cut_Job '+
          '	,Mfg_Start '+
          '	,Shipped '+
          '	,- Finalized_Sales_Amount_Gross '+
          '	,CabinetCost '+
          '	,ComputerCost '+
          '	,TotalCost '+
          '	,TotalTime_Calc_Final_DesEng '+
          '	,TrueJobMargin '+
          '	,MarkupAmount '+
          '	,Closet_Bid '+
          '	,Closet_Bid_Amount '+
          '	,CabinetsCost '+
          '	,OptionsCost '+
          '	,FinishCost '+
          '	,ReferralCost '+
          '	,TouchupCost '+
          '	,DeliveryCost '+
          '	,InstallCost '+
          '	,Green_Folder_Completed '+
          '	,GreenFolderLink '+
          ' ,JobFolderLink '+
          'FROM SalesReports_View ';
          {$endregion}

        if (cxtabControl1.TabIndex = 0) then
        begin
          WeekBeginning := StartOfTheWeek(DateOf(Now));
          WeekEnding    := EndOfTheWeek(DateOf(Now));
          sSql := sSql + ' WHERE (Green_Folder_Completed >= ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + ' AND (Green_Folder_Completed <= ''' + DateToStr(WeekEnding) + ''') ';
          sSql := sSql + '   AND (Qualifying_Close_Date IS NULL) ';
          sSql := sSql + sSQL2;
          sSql := sSql + ' WHERE (Green_Folder_Completed >= ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + ' AND (Green_Folder_Completed <= ''' + DateToStr(WeekEnding) + ''') ';
          sSql := sSql + ' AND (Lost_Sales_Date IS NOT NULL)  ORDER BY Green_Folder_Completed';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
        end
        //  last week
        else
        if  (cxtabControl1.TabIndex = 1) then
        begin
          WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
          WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);
          sSql := sSql + ' WHERE (Green_Folder_Completed >= ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + ' AND (Green_Folder_Completed <= ''' + DateToStr(WeekEnding) + ''') ';
          sSql := sSql + '   AND (Qualifying_Close_Date IS NULL) ';
          sSql := sSql + sSQL2;
          sSql := sSql + ' WHERE (Green_Folder_Completed >= ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + ' AND (Green_Folder_Completed <= ''' + DateToStr(WeekEnding) + ''') ';
          sSql := sSql + ' AND (Lost_Sales_Date IS NOT NULL)  ORDER BY Green_Folder_Completed';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
        end
        //other views
        else
        begin
          sSql := sSql + ' WHERE (Green_Folder_Completed >= ''' + DateToStr(YearBeginning) + ''') ';
          sSql := sSql + ' AND (Green_Folder_Completed <= ''' + DateToStr(YearEnding) + ''') ';
          sSql := sSql + '   AND (Qualifying_Close_Date IS NULL) ';
          sSql := sSql + sSQL2;
          sSql := sSql + ' WHERE (Green_Folder_Completed >= ''' + DateToStr(YearBeginning) + ''') ';
          sSql := sSql + ' AND (Green_Folder_Completed <= ''' + DateToStr(YearEnding) + ''') ';
          sSql := sSql + ' AND (Lost_Sales_Date IS NOT NULL)  ORDER BY Green_Folder_Completed';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
        end;
        Sql.Add(sSql);
        Open;
      end;    // with

      //SET FILTERS for PD
      if sCaller = 'Production' then
      begin
        with gvGreenFolder.DataController.Filter do
        begin
          Clear;
          gvGreenFolder.DataController.Filter.AddItem(Root,gvGreenFolderSales_Initial, foEqual, 'PD', 'PD');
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

procedure TfrmGFCReport.gvGreenFolderCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmGFCReport.gvGreenFolderCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(grdGreenFolderLevel1.GridView).ItemCount - 1 do
  begin   // Iterate
    // by week tag = 2
    if (Pos(TcxGridDBTableView(grdGreenFolderLevel1.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
        (TcxGridDBTableView(grdGreenFolderLevel1.GridView).Items[I].Tag = {1}cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
      else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end
    // by month tag = 3
    else
    if (Pos(TcxGridDBTableView(grdGreenFolderLevel1.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
          (TcxGridDBTableView(grdGreenFolderLevel1.GridView).Items[I].Tag = {2}cGroupByMonth) then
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
    if (Pos(TcxGridDBTableView(grdGreenFolderLevel1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
        (TcxGridDBTableView(grdGreenFolderLevel1.GridView).Items[I].Tag = {3}cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=5
    else
    if (Pos(TcxGridDBTableView(grdGreenFolderLevel1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
        (TcxGridDBTableView(grdGreenFolderLevel1.GridView).Items[I].Tag = {3}cGroupByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
      else
        AViewInfo.Text := 'YearQtr: (BLANK) ';
    end;
  end;    // for
end;

procedure TfrmGFCReport.gvGreenFolderEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = gvGreenFolderGreenFolderLink then AAllow := True;
end;

procedure TfrmGFCReport.grdFinalizedSalesReportYearToDateDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;

    //group by week
  if (TcxGridDBTableView(grdGreenFolderLevel1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdGreenFolderLevel1.GridView).Items[AItemIndex].Tag = cGroupByWeek){2} and
        (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
          (TcxGridDBTableView(grdGreenFolderLevel1.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(grdGreenFolderLevel1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdGreenFolderLevel1.GridView).Items[AItemIndex].Tag = cGroupByMonth{3}) and
        (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
          (TcxGridDBTableView(grdGreenFolderLevel1.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(grdGreenFolderLevel1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdGreenFolderLevel1.GridView).Items[AItemIndex].Tag = cGroupByQuarter{4}) and
        (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
          (TcxGridDBTableView(grdGreenFolderLevel1.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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
  if (TcxGridDBTableView(grdGreenFolderLevel1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdGreenFolderLevel1.GridView).Items[AItemIndex].Tag = cGroupByYear{5}) and
        (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
          (TcxGridDBTableView(grdGreenFolderLevel1.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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

procedure TfrmGFCReport.grdFinalizedSalesReportYearToDateDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
begin
end;

// return the quarter a date is in
function TfrmGFCReport.GetDateQuarterValue(ADate: TDateTime): String;
var
  sqtr, sYr: string;
  i, iQtr: integer;
begin
  iQtr:= 0;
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

// return starting month of quarter
function TfrmGFCReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
var iMonth: Integer;
begin
  Result := 1;
  iMonth := dxGetDateElement(ADate, demonth);
  if (iMonth >= 1) and (iMonth <= 3 ) then Result := 1
  else
  if (iMonth >= 4) and (iMonth <= 6) then Result := 4
  else
  if (iMonth >= 7) and (iMonth <= 9) then Result := 7
  else
  if (iMonth >= 10) and (iMonth <= 12) then Result := 10
end;

// return a dates starting quarter date
function TfrmGFCReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear),
              StartMonthOfQuarter(Adate), 1);
end;

// return a dates ending quarter date
function TfrmGFCReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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

procedure TfrmGFCReport.grdFinalizedSalesReportYearToDateTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems21GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

procedure TfrmGFCReport.gvGreenFolderTrueJobMarginGetDisplayText(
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

procedure TfrmGFCReport.ExecuteApp(sAppName, sPath: String);
var
  sAppName1, sCurrDir, sCommandLine: String;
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
procedure TfrmGFCReport.GetLatestAppVersion(sSentAppName: String);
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

  sCommandLine := SHARED_APP_FOLDER + 'gasGUM.EXE AppID=' + sAppName + //debug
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
