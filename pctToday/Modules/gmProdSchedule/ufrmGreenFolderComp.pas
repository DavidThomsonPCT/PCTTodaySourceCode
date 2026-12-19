unit ufrmGreenFolderComp;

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
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSImgLnk, dxBarBuiltInMenu,
  dxScrollbarAnnotations, dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts,
  dxUIAClasses;

type
  TfrmGreenFolderComp = class(TPCTSecureForm)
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
   // procedure grdFinalizedSalesReportYearToDateDataControllerSummaryAfterSummary(
//      ASender: TcxDataSummary);
    procedure mitmAboutClick(Sender: TObject);
    procedure gvGreenFolderDblClick(Sender: TObject);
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
    procedure btnCostClick(Sender: TObject);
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
  frmGreenFolderComp: TfrmGreenFolderComp;
  LOCAL_APP_FOLDER:   String;
  SHARED_APP_FOLDER:  String;
  SHARED_ROOT_FOLDER: String;

implementation

uses  udmProdSchedule, ufrmProdSchedule, StrUtils, ufrmDateRange, uGridOperations, ufrmAbout, uAssocExec,
  pctUserClass, uGasBinder, ufrmProgress, udmGasBinder;

{$R *.dfm}

// implement a date range
procedure TfrmGreenFolderComp.btnCostClick(Sender: TObject);
begin
  inherited;
//  grdFinalizedSalesReportYearToDateCabinetsCost.Visible := True;
//  grdFinalizedSalesReportYearToDateOptionsCost.Visible := True;
//  grdFinalizedSalesReportYearToDateFinishCost.Visible := True;
//  grdFinalizedSalesReportYearToDateDeliveryCost.Visible := True;
//  grdFinalizedSalesReportYearToDateInstallCost.Visible := True;
//  grdFinalizedSalesReportYearToDateTouchUpCost.Visible := True;
//  grdFinalizedSalesReportYearToDateReferralCost.Visible := True;
//  grdFinalizedSalesReportYearToDateTotalCost.Visible := True;
//  grdFinalizedSalesReportYearToDateTrueJobMargin.Visible := True;
//  grdFinalizedSalesReportYearToDateMarkupAmount.Visible := True;
//  grdFinalizedSalesReportYearToDateCabinetCost.Visible := True;
//  grdFinalizedSalesReportYearToDateComputerCost.Visible := True;

end;

procedure TfrmGreenFolderComp.btnDateRangeClick(Sender: TObject);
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

procedure TfrmGreenFolderComp.btnExportClick(Sender: TObject);
begin
  inherited;
    with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, grdGreenFolder, False, True, True, 'xls');
  end;
end;

procedure TfrmGreenFolderComp.btnRefreshClick(Sender: TObject);
begin
  inherited;
  cxTabControl1Change(self);
end;

procedure TfrmGreenFolderComp.btnResetFiltersClick(Sender: TObject);
begin
  inherited;
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  LoadGridFromRegistry(TcxGridDBTableView(grdGreenFolderLevel1.GridView));
  btnRefresh.Click;
end;


procedure TfrmGreenFolderComp.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
//  FreeAndNil(frmFinalizedSales);
end;

procedure TfrmGreenFolderComp.FormCreate(Sender: TObject);
begin
  FormRev := '1.4d';
  inherited;
  WindowState := wsMaximized;

      // set app server var
  LOCAL_APP_FOLDER   := '.\modules\';
  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';
end;

procedure TfrmGreenFolderComp.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(gvGreenFolder);

  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(Now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  cxTabControl1Change(self);
//  dmFinalizedSales.tblCloseDetail.Open;
//  dmFinalizedSales.tblRegion.Open;
//  dmFinalizedSales.tblLeadTypes.Open;
//  dmFinalizedSales.tblLeadCategories.Open;
//  dmFinalizedSales.tblLostStage.Open;
end;

 procedure TfrmGreenFolderComp.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
  sSQL, sSql2: String;
begin
  inherited;
  try
    Screen.Cursor := crSQLWait;
    Self.ShowStatusMsg('Loading grid view...');
    btnDateRange.Enabled := False;
    gvGreenFolderGreen_Folder_Completed.GroupIndex   := -1;
//    gvNewJobLeadsProject_Type.GroupIndex := -1;

    // Sold - YTD   set grouping based on tab
    if (cxTabControl1.TabIndex >= 0) AND (cxTabControl1.TabIndex <= 6) then begin
      // current week
      if cxTabControl1.TabIndex = 0 then
        gvGreenFolderSales_Initial.Tag := 0;
        gvGreenFolderSales_Initial.GroupIndex := 1;
        gvGreenFolderGreen_Folder_Completed.GroupIndex := -1;
      // last week
      if cxTabControl1.TabIndex = 1 then
        gvGreenFolderSales_Initial.Tag := 0;
        gvGreenFolderSales_Initial.GroupIndex := 1;
        gvGreenFolderGreen_Folder_Completed.GroupIndex := -1;
      // group by week
      if cxTabControl1.TabIndex = 2 then begin
        gvGreenFolderGreen_Folder_Completed.Tag := cGroupByWeek;
        gvGreenFolderGreen_Folder_Completed.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end
      // group by month
      else if cxTabControl1.TabIndex = 3 then begin
        gvGreenFolderGreen_Folder_Completed.Tag := cGroupByMonth;
        gvGreenFolderGreen_Folder_Completed.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end
      // group by quarter
      else if cxTabControl1.TabIndex = 4 then begin
        gvGreenFolderGreen_Folder_Completed.Tag := cGroupByQuarter;
        gvGreenFolderGreen_Folder_Completed.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end
      // group by year
      else if cxTabControl1.TabIndex = 5 then begin
        gvGreenFolderGreen_Folder_Completed.Tag := cGroupByYear;
        gvGreenFolderGreen_Folder_Completed.GroupIndex := 0;
        btnDateRange.Enabled := True;
      end;


      lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
      grdGreenFolderLevel1.GridView:= gvGreenFolder;
      with dmProdSchedule.qryGreen do begin
        Close;
        SQL.Clear;
        sSql := 'SELECT JobNum, Contractor, Sales_Class, Job_Name, Buyer, Owner, Part, Approved_Sales, Sales_Amount, Sales_Initial, LF_SIZE, Job_Location, ' +
        'Finalized_Sales, Finalized_Sales_Amount, LF_Size_Final, TotalTimeOnJob, TotalTimeOnJobEng, Department, Street_Name, Street_Num, LFbid, ' +
        'bidsubmitted, bidamount, bidresult, Number_Of_Units, bidresultdate, awardedto, awardreason, Lost_Sales_Date, Lead_Category, Lead_Source, ' +
        'Lead_Provider, Close_Detail_ID, team, bidtype, bidlogtype, Construction_Type, ctjobid, nextfollowupdate, JobStage, loggedin, Site_Ready_Date, Lead_Type, Region, ' +
        'County, City_Region, Sub_Region, JobMargin, Factor, StaticStatus, StaticStatusDetail, Design_Deposit_Received, Deposit_Received, Deposit_Invoiced, Cut_Job, Mfg_Start, Shipped, ' +
        'Finalized_Sales_Amount_Gross, CabinetCost, ComputerCost, TotalCost, TotalTime_Calc_Final_DesEng, TrueJobMargin, MarkupAmount, '+
        'CabinetsCost, OptionsCost, FinishCost, ReferralCost, TouchupCost, DeliveryCost, InstallCost, Green_Folder_Completed  FROM SalesReports_View  ';
        sSql2:= 'UNION ALL ' +
        'SELECT JobNum, Contractor, Sales_Class, Job_Name, Buyer, Owner, Part, Approved_Sales, Sales_Amount, Sales_Initial, LF_SIZE, Job_Location, ' +
        'Finalized_Sales, -Finalized_Sales_Amount, -LF_Size_Final, TotalTimeOnJob, TotalTimeOnJobEng, Department, Street_Name, Street_Num, LFbid, ' +
        'bidsubmitted, bidamount, bidresult, -Number_Of_Units, bidresultdate, awardedto, awardreason, Lost_Sales_Date, Lead_Category, Lead_Source, ' +
        'Lead_Provider, Close_Detail_ID, team, bidtype, bidlogtype, Construction_Type, ctjobid, nextfollowupdate, JobStage, loggedin, Site_Ready_Date, Lead_Type, Region, ' +
        'County, City_Region, Sub_Region, JobMargin, Factor, StaticStatus, StaticStatusDetail, Design_Deposit_Received, Deposit_Received, Deposit_Invoiced, Cut_Job, Mfg_Start, Shipped, ' +
        '-Finalized_Sales_Amount_Gross, CabinetCost, ComputerCost, TotalCost, TotalTime_Calc_Final_DesEng, TrueJobMargin, MarkupAmount, '+
        'CabinetsCost, OptionsCost, FinishCost, ReferralCost, TouchupCost, DeliveryCost, InstallCost, Green_Folder_Completed  FROM SalesReports_View  ';

        if (cxtabControl1.TabIndex = 0) then begin
          WeekBeginning := StartOfTheWeek(DateOf(Now));
          WeekEnding    := EndOfTheWeek(DateOf(Now));
//          j := 0;
//          i := 0;
//          while DayOfTheWeek(WeekEnding + i) <> 7 do inc(i);
//          WeekEnding := WeekEnding + i;
//          while DayOfTheWeek(WeekBeginning - j) <> 7 do Inc(j);
//          WeekBeginning := WeekBeginning - j;
          sSql := sSql + ' WHERE (Green_Folder_Completed >= ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + ' AND (Green_Folder_Completed <= ''' + DateToStr(WeekEnding) + ''') ';
          sSql := sSql + '   AND (Qualifying_Close_Date IS NULL) ';
          sSql := sSql + sSQL2;
          sSql := sSql + ' WHERE (Green_Folder_Completed >= ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + ' AND (Green_Folder_Completed <= ''' + DateToStr(WeekEnding) + ''') ';
          sSql := sSql + ' AND (Lost_Sales_Date IS NOT NULL) ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
        end
        //  last week
        else if  (cxtabControl1.TabIndex = 1) then begin
          WeekBeginning := StartOfTheWeek(DateOf(Now) - 7);
          WeekEnding    := EndOfTheWeek(DateOf(Now) - 7);
//          j := 0;
//          i := 0;
//          while DayOfTheWeek(WeekEnding + i) <> 7 do inc(i);
//          WeekEnding := WeekEnding + i;
//          while DayOfTheWeek(WeekBeginning - j) <> 7 do Inc(j);
//          WeekBeginning := WeekBeginning - j;
          sSql := sSql + ' WHERE (Green_Folder_Completed >= ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + ' AND (Green_Folder_Completed <= ''' + DateToStr(WeekEnding) + ''') ';
          sSql := sSql + '   AND (Qualifying_Close_Date IS NULL) ';
          sSql := sSql + sSQL2;
          sSql := sSql + ' WHERE (Green_Folder_Completed >= ''' + DateToStr(WeekBeginning) + ''') ';
          sSql := sSql + ' AND (Green_Folder_Completed <= ''' + DateToStr(WeekEnding) + ''') ';
          sSql := sSql + ' AND (Lost_Sales_Date IS NOT NULL) ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(WeekBeginning) + #10#13 + 'End Date: ' + DateToStr(WeekEnding);
        end
        //other views
        else begin
          sSql := sSql + ' WHERE (Green_Folder_Completed >= ''' + DateToStr(YearBeginning) + ''') ';
          sSql := sSql + ' AND (Green_Folder_Completed <= ''' + DateToStr(YearEnding) + ''') ';
          sSql := sSql + '   AND (Qualifying_Close_Date IS NULL) ';
          sSql := sSql + sSQL2;
          sSql := sSql + ' WHERE (Green_Folder_Completed >= ''' + DateToStr(YearBeginning) + ''') ';
          sSql := sSql + ' AND (Green_Folder_Completed <= ''' + DateToStr(YearEnding) + ''') ';
          sSql := sSql + ' AND (Lost_Sales_Date IS NOT NULL) ';
          lblDateRange.Caption:= 'Start Date: ' + DateToStr(YearBeginning) + #10#13 + 'End Date: ' + DateToStr(YearEnding);
        end;
        sSql := sSql + 'ORDER BY Green_Folder_Completed';
        Sql.Add(sSql);
        Open;
      end;    // with

    //SET FILTERS for PD
    if sCaller = 'Production' then begin
      with gvGreenFolder.DataController.Filter do begin
      Clear;
      gvGreenFolder.DataController.Filter.AddItem(Root,gvGreenFolderSales_Initial, foEqual, 'PD', 'PD');
      Active := True;
      end;
    end;

//      if cxtabControl1.TabIndex <= 1 then
    end;

  finally
  	// free resources
    PCTCollapseAll1.Click;
//    PCTCollapseAll1.Click;
    Screen.Cursor:= crArrow;
    Self.ShowStatusMsg(' ');
  end;  // try/finally
end;






// display filtered columns in sky blue
procedure TfrmGreenFolderComp.gvGreenFolderCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmGreenFolderComp.gvGreenFolderCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(grdGreenFolderLevel1.GridView).ItemCount - 1 do begin   // Iterate
    // by week tag = 2
    if (Pos(TcxGridDBTableView(grdGreenFolderLevel1.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
       (TcxGridDBTableView(grdGreenFolderLevel1.GridView).Items[I].Tag = {1}cGroupByWeek) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end 
    // by month tag = 3
    else if (Pos(TcxGridDBTableView(grdGreenFolderLevel1.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
        (TcxGridDBTableView(grdGreenFolderLevel1.GridView).Items[I].Tag = {2}cGroupByMonth) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then  begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=4
    else if (Pos(TcxGridDBTableView(grdGreenFolderLevel1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(grdGreenFolderLevel1.GridView).Items[I].Tag = {3}cGroupByQuarter) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=5
    else if (Pos(TcxGridDBTableView(grdGreenFolderLevel1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and
      (TcxGridDBTableView(grdGreenFolderLevel1.GridView).Items[I].Tag = {3}cGroupByYear) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';      
      end
      else
        AViewInfo.Text := 'YearQtr: (BLANK) ';
    end;
  end;    // for
end;


procedure TfrmGreenFolderComp.grdFinalizedSalesReportYearToDateDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;

    //group by week
  if (TcxGridDBTableView(grdGreenFolderLevel1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(grdGreenFolderLevel1.GridView).Items[AItemIndex].Tag = cGroupByWeek){2} and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(grdGreenFolderLevel1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end 
  //group by month
  else if (TcxGridDBTableView(grdGreenFolderLevel1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(grdGreenFolderLevel1.GridView).Items[AItemIndex].Tag = cGroupByMonth{3}) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(grdGreenFolderLevel1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else if (TcxGridDBTableView(grdGreenFolderLevel1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(grdGreenFolderLevel1.GridView).Items[AItemIndex].Tag = cGroupByQuarter{4}) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(grdGreenFolderLevel1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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
  else if (TcxGridDBTableView(grdGreenFolderLevel1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(grdGreenFolderLevel1.GridView).Items[AItemIndex].Tag = cGroupByYear{5}) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(grdGreenFolderLevel1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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

procedure TfrmGreenFolderComp.grdFinalizedSalesReportYearToDateDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
  // calc footer summaries
  procedure CalcFooterSummary;
  var V1, V2, V3, V4, V5, V6, V7, V8, V9, AResult, BResult, CResult, DResult: Variant;
    ColCabCost, ColCompCost, ColFactor, ColFinalized, ColFinalized2, ColTotalCost, ColJobMargin, ColTimeOnJob, ColAmountPerTime, ColFinalDesTime,
    ColTrueJobMargin: TcxGridColumn;
    ASummary: TcxDataSummary;
  begin
//
//    // year to date view
//    if grdGreenFolderLevel1.GridView = gvGreenFolder then begin
//      ColCabCost  := grdFinalizedSalesReportYearToDateCabinetCost;
//      ColCompCost := grdFinalizedSalesReportYearToDateComputerCost;
//      ColFactor   := grdFinalizedSalesReportYearToDateFactor;
//
//      ColFinalized  := grdFinalizedSalesReportYearToDateFinalized_Sales_Amount_Gross;
//      ColFinalized2 := grdFinalizedSalesReportYearToDateFinalized_Sales_Amount;
//      ColTotalCost  := grdFinalizedSalesReportYearToDateTotalCost;
//      ColJobMargin  := grdFinalizedSalesReportYearToDateJobMargin;
//
//      ColTimeOnJob      := grdFinalizedSalesReportYearToDateTotalTimeOnJob;
//      ColFinalDesTime   := grdFinalizedSalesReportYearToDateTotalTime_Calc_Final_DesEng;
//
//      ColTrueJobMargin  := grdFinalizedSalesReportYearToDateTrueJobMargin;
//
//    end;
//
//    ASummary := grdFinalizedSalesReportLevel1.GridView.DataController.Summary;
//
//    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColCabCost)];
//    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColCompCost)];
//
//    V3  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColFinalized)];
//    V4  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColTotalCost)];
//
//    V5  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColTimeOnJob)];
//    V7  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColFinalized2)];
//
////    V9  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColTrueJobMargin)];
//
//    //Cabinet Markup
//    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then begin
//      AResult := 0;
//      if (V2 > 0) then
//        AResult :=   Round((V1 / V2) * 100)/100;  // V1 / V2;
//      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFactor)] := strToFloat(AResult);
//    end
//    else
//      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFactor)] := strToFloat('0.0');
//
//    //Job Markup
//    if (NOT VarIsNull(V3)) AND (NOT VarIsNull(V4)) then begin
//      BResult := 0;
//      if (V4 > 0) then
//        BResult :=   Round((V3 / V4) * 100)/100;  // V1 / V2;
//      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColJobMargin)] := strToFloat(BResult);
//    end
//    else
//      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColJobMargin)] := strToFloat('0.0');
//
//    //Job Margin
//    if (NOT VarIsNull(V3)) AND (NOT VarIsNull(V4)) then begin
//      CResult := 0;
//      if (V4 > 0) then
//        CResult :=   Round(((V3 - V4)/ V3) * 100)/100;  // V1 / V2;
////        CResult := Round((V3 - V4 / V3) * 100)/100;  // V1 / V2;
//      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColTrueJobMargin)] := strToFloat(CResult);
//    end
//    else
//      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColTrueJobMargin)] := strToFloat('0.0');
//
//    //Revenue per Des Eng Time
//    if (NOT VarIsNull(V5)) AND (NOT VarIsNull(V7)) then begin
//      DResult := 0;
//      if (V5 > 0) then
//        DResult :=   Round((V7 / V5) * 100)/100;  //
//      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFinalDesTime)] := strToFloat(DResult);
//    end
//    else
//      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFinalDesTime)] := strToFloat('0.0');
//
//  end;
//
//  // calc group summaries
//  procedure CalcGropSummaries;

//    // get group
//    function Groups: TcxDataControllerGroups;
//    begin
//      if grdFinalizedSalesReportLevel1.GridView = grdFinalizedSalesReportYearToDate then
//        Result := grdFinalizedSalesReportYearToDate.DataController.Groups
//        end;
//
//    // calc an individual group
//    procedure CalcGroupSummary(ADataGroupIndex: Integer);
//    var
//      V1, V2, V3, V4, V5, V6, AResult, BResult, CResult, DResult: Variant;
//      ASummaryItems: TcxDataSummaryItems;
//      ColCabCost, ColCompCost, ColFactor, ColFinalized, ColFinalized2, ColTotalCost, ColJobMargin, ColTimeOnJob, ColAmountPerTime, ColFinalDesTime, ColTrueJobMargin: TcxGridColumn;
//    begin
//      // year to date view
//      if grdFinalizedSalesReportLevel1.GridView = grdFinalizedSalesReportYearToDate then begin
//        ColCabCost  := grdFinalizedSalesReportYearToDateCabinetCost;
//        ColCompCost := grdFinalizedSalesReportYearToDateComputerCost;
//        ColFactor   := grdFinalizedSalesReportYearToDateFactor;
//
//        ColFinalized  := grdFinalizedSalesReportYearToDateFinalized_Sales_Amount_Gross;
//        ColFinalized2 := grdFinalizedSalesReportYearToDateFinalized_Sales_Amount;
//        ColTotalCost  := grdFinalizedSalesReportYearToDateTotalCost;
//        ColJobMargin  := grdFinalizedSalesReportYearToDateJobMargin;
//
//        ColTimeOnJob      := grdFinalizedSalesReportYearToDateTotalTimeOnJob;
//        ColFinalDesTime   := grdFinalizedSalesReportYearToDateTotalTime_Calc_Final_DesEng;
//
//        ColTrueJobMargin  := grdFinalizedSalesReportYearToDateTrueJobMargin;
//      end;
//
//      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];
//
//      //Cabinet Markup
//      V1 := ASender.GroupSummaryValues[ADataGroupIndex,
//        ASummaryItems.IndexOfItemLink(colCabCost)];
//      V2 := ASender.GroupSummaryValues[ADataGroupIndex,
//        ASummaryItems.IndexOfItemLink(colCompCost)];
//      AResult := 0;
//      if (V2 > 0) then
//        AResult := (Round((V1 / V2) * 100))/100;
//      ASender.GroupSummaryValues[ADataGroupIndex,
//        ASummaryItems.IndexOfItemLink(ColFactor)] := AResult;
//
//      //Job Markup
//      V3 := ASender.GroupSummaryValues[ADataGroupIndex,
//        ASummaryItems.IndexOfItemLink(ColFinalized)];
//      V4 := ASender.GroupSummaryValues[ADataGroupIndex,
//        ASummaryItems.IndexOfItemLink(ColTotalCost)];
//      BResult := 0;
//      if (V4 > 0) then
//        BResult := (Round((V3 / V4) * 100))/100;
//      ASender.GroupSummaryValues[ADataGroupIndex,
//        ASummaryItems.IndexOfItemLink(ColJobMargin)] := BResult;
//
//      //True Job Margin
//      V3 := ASender.GroupSummaryValues[ADataGroupIndex,
//        ASummaryItems.IndexOfItemLink(ColFinalized)];
//      V4 := ASender.GroupSummaryValues[ADataGroupIndex,
//        ASummaryItems.IndexOfItemLink(ColTotalCost)];
//      CResult := 0;
//      if (V4 > 0) then
//        CResult :=   Round(((V3 - V4) / V3) * 100)/100;  // V1 / V2;
////        CResult := (Round((V3 - V4 / V3) * 100)/100);
//      ASender.GroupSummaryValues[ADataGroupIndex,
//        ASummaryItems.IndexOfItemLink(ColTrueJobMargin)] := CResult;
//
//      //Revenue per Des Eng Time
//      V5 := ASender.GroupSummaryValues[ADataGroupIndex,
//        ASummaryItems.IndexOfItemLink(ColFinalized2)];
//      V6 := ASender.GroupSummaryValues[ADataGroupIndex,
//        ASummaryItems.IndexOfItemLink(ColTimeOnJob)];
//      DResult := 0;
//      if (V6 > 0) then
//        DResult := (Round((V5 / V6) * 100))/100;
//      ASender.GroupSummaryValues[ADataGroupIndex,
//        ASummaryItems.IndexOfItemLink(ColFinalDesTime)] := DResult;
//
//    end;
//
//    // calc all groups
//    procedure CalcGroupSummariesByDataGroupIndex(ADataGroupIndex: Integer);
//    var
//      I: Integer;
//    begin
//      if Groups.Level[ADataGroupIndex] >= Groups.GroupingItemCount - 1 then
//        Exit;
//      for I := 0 to Groups.ChildCount[ADataGroupIndex] - 1 do begin
//        CalcGroupSummary(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
//        CalcGroupSummariesByDataGroupIndex(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
//      end;
//    end;
//
//  begin
//    CalcGroupSummariesByDataGroupIndex(-1);
  end;

// perform the summary calculations.  
begin
//  CalcFooterSummary;
//  CalcGropSummaries;
end;


// return the quarter a date is in
function TfrmGreenFolderComp.GetDateQuarterValue(ADate: TDateTime): String;
var sqtr, sYr: string;
    i, iQtr: integer;
begin
//   i := dxGetDateElement(Adate, deMonth) div 4 + 1;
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
function TfrmGreenFolderComp.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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
//  Result := dxGetDateElement(ADate, deMonth) div 4 * 3 + 1;
end;




// return a dates starting quarter date
function TfrmGreenFolderComp.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear),
              StartMonthOfQuarter(Adate), 1);
end;



// return a dates ending quarter date
function TfrmGreenFolderComp.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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

//procedure TfrmFinalizedSales.grdFinalizedSalesReportYearToDatePercentOfTotal_FinalizedAmountGetDisplayText(
//  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
//  var AText: String);
//begin
//  inherited;
//  AText:= StringReplace(AText, '$', '', [rfReplaceAll]);
//  if AText <> '' then
//    AText:= LeftStr(AText, Pos('.', AText) + 4) + '%';
//end;
//
procedure TfrmGreenFolderComp.mitmAboutClick(Sender: TObject);
begin
  inherited;
  with frmAbout do begin
    memAppDescription.Lines.Clear;
    memAppDescription.Lines.Add('');  //Description
    ShowModal;
  end;
end;
//
// average the group cabinet cost and computer cost to factor
// group and footer margins
//procedure TfrmFinalizedSales.grdFinalizedSalesReportYearToDateDataControllerSummaryAfterSummary(
//  ASender: TcxDataSummary);
//  // calc footer summaries
//  procedure CalcFooterSummary;
//  var V1, V2, AResult: Variant;
//    ColCabCost, ColCompCost, ColFactor: TcxGridColumn;
//    ASummary: TcxDataSummary;
//  begin
//    // current week view
//    if grdFinalizedSalesReportLevel1.GridView = grdFinalizedSalesReportCurrentWeek then begin
//      ColCabCost  := grdFinalizedSalesReportcurrentWeekCabinetCost;
//      ColCompCost := grdFinalizedSalesReportCurrentWeekComputerCost;
//      ColFactor   := grdFinalizedSalesReportCurrentWeekFactor;
//    end
//    // last week view
//    else if grdFinalizedSalesReportLevel1.GridView = grdFinalizedSalesReportLastWeek then begin
//      ColCabCost  := grdFinalizedSalesReportLastWeekCabinetCost;
//      ColCompCost := grdFinalizedSalesReportLastWeekComputerCost;
//      ColFactor   := grdFinalizedSalesReportLastWeekFactor;
//    end
//    // year to date view
//    else if grdFinalizedSalesReportLevel1.GridView = grdFinalizedSalesReportYearToDate then begin
//      ColCabCost  := grdFinalizedSalesReportYearToDateCabinetCost;
//      ColCompCost := grdFinalizedSalesReportYearToDateComputerCost;
//      ColFactor   := grdFinalizedSalesReportYearToDateFactor;
//    end
//    // by quarter view
//    else if grdFinalizedSalesReportLevel1.GridView = grdFinalizedSalesReportByQuarter then begin
//      ColCabCost  := grdFinalizedSalesReportByQuarterCabinetCost;
//      ColCompCost := grdFinalizedSalesReportByQuarterComputerCost;
//      ColFactor   := grdFinalizedSalesReportByQuarterFactor;
//    end;
//
//    ASummary := grdFinalizedSalesReportLevel1.GridView.DataController.Summary;
//
//    V1 := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColCabCost)];
//    V2 := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColCompCost)];
//
//    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then begin
//      AResult := 0;
//      if (V2 > 0) then
//        AResult :=   Round((V1 / V2) * 100)/100;  // V1 / V2;
//      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFactor)] := strToFloat(AResult);
//    end
//    else
//      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFactor)] := strToFloat('0.0');
//end;
//
//  // calc group summaries
//  procedure CalcGropSummaries;
//
//    // get group
//    function Groups: TcxDataControllerGroups;
//    begin
//      if grdFinalizedSalesReportLevel1.GridView = grdFinalizedSalesReportCurrentWeek then
//        Result := grdFinalizedSalesReportCurrentWeek.Datacontroller.Groups
//      else if grdFinalizedSalesReportLevel1.GridView = grdFinalizedSalesReportLastWeek then
//        Result := grdFinalizedSalesReportLastWeek.DataController.Groups
//      else if grdFinalizedSalesReportLevel1.GridView = grdFinalizedSalesReportYearToDate then
//        Result := grdFinalizedSalesReportYearToDate.DataController.Groups
//      else if grdFinalizedSalesReportLevel1.GridView = grdFinalizedSalesReportByQuarter then
//        Result := grdFinalizedSalesReportByQuarter.DataController.Groups;
//    end;
//
//    // calc an individual group
//    procedure CalcGroupSummary(ADataGroupIndex: Integer);
//    var
//      V1, V2, AResult: Variant;
//      ASummaryItems: TcxDataSummaryItems;
//      ColCabCost, ColCompCost, ColFactor: TcxGridColumn;
//    begin
//      // current week view
//      if grdFinalizedSalesReportLevel1.GridView = grdFinalizedSalesReportCurrentWeek then begin
//        ColCabCost  := grdFinalizedSalesReportcurrentWeekCabinetCost;
//        ColCompCost := grdFinalizedSalesReportCurrentWeekComputerCost;
//        ColFactor   := grdFinalizedSalesReportCurrentWeekFactor;
//      end
//      // last week view
//      else if grdFinalizedSalesReportLevel1.GridView = grdFinalizedSalesReportLastWeek then begin
//        ColCabCost  := grdFinalizedSalesReportLastWeekCabinetCost;
//        ColCompCost := grdFinalizedSalesReportLastWeekComputerCost;
//        ColFactor   := grdFinalizedSalesReportLastWeekFactor;
//      end
//      // year to date view
//      else if grdFinalizedSalesReportLevel1.GridView = grdFinalizedSalesReportYearToDate then begin
//        ColCabCost  := grdFinalizedSalesReportYearToDateCabinetCost;
//        ColCompCost := grdFinalizedSalesReportYearToDateComputerCost;
//        ColFactor   := grdFinalizedSalesReportYearToDateFactor;
//      end
//      // by quarter view
//      else if grdFinalizedSalesReportLevel1.GridView = grdFinalizedSalesReportByQuarter then begin
//        ColCabCost  := grdFinalizedSalesReportByQuarterCabinetCost;
//        ColCompCost := grdFinalizedSalesReportByQuarterComputerCost;
//        ColFactor   := grdFinalizedSalesReportByQuarterFactor;
//      end;
//
//      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];
//      V1 := ASender.GroupSummaryValues[ADataGroupIndex,
//        ASummaryItems.IndexOfItemLink(colCabCost)];
//      V2 := ASender.GroupSummaryValues[ADataGroupIndex,
//        ASummaryItems.IndexOfItemLink(colCompCost)];
//      AResult := 0;
//      if (V2 > 0) then
//        AResult := (Round((V1 / V2) * 100))/100;
//      ASender.GroupSummaryValues[ADataGroupIndex,
//        ASummaryItems.IndexOfItemLink(ColFactor)] := AResult;
//    end;
//
//    // calc all groups
//    procedure CalcGroupSummariesByDataGroupIndex(ADataGroupIndex: Integer);
//    var
//      I: Integer;
//    begin
//      if Groups.Level[ADataGroupIndex] >= Groups.GroupingItemCount - 1 then
//        Exit;
//      for I := 0 to Groups.ChildCount[ADataGroupIndex] - 1 do begin
//        CalcGroupSummary(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
//        CalcGroupSummariesByDataGroupIndex(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
//      end;
//    end;
//
//  begin
//    CalcGroupSummariesByDataGroupIndex(-1);
//  end;
//
//// perform the summary calculations.
//begin
//  CalcFooterSummary;
//  CalcGropSummaries;
//end;


procedure TfrmGreenFolderComp.gvGreenFolderDblClick(
  Sender: TObject);
//var oldCurs: TCursor;  iRecordID : Integer; sJobID, sFile : String;
begin
  inherited;

//  iRecordID   := grdFinalizedSalesReportYearToDate.Controller.SelectedRecords[0].RecordIndex;
//  sJobID      := grdFinalizedSalesReportYearToDate.DataController.GetValue(iRecordID, grdFinalizedSalesReportYearToDatectJobID.Index);
//
//  oldCurs := screen.Cursor;
//  screen.Cursor := crHourGlass;
//  sFile := 'gmBidSalesForm.exe';
//  ExecuteApp(sFile  + ' Key=pctToday'
//     + ' User=' + pctUser.UserID
//     + ' AutoUpdate=True sCaller=VIEW sJobID=' + sJobID
//     + ' dbServer=' + dmFinalizedSales.sServer,
//     ExtractFilePath(Application.exename));
//  screen.Cursor := oldCurs;
end;


procedure TfrmGreenFolderComp.grdFinalizedSalesReportYearToDateTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems21GetText(
  Sender: TcxDataSummaryItem; const AValue: Variant; AIsFooter: Boolean;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

procedure TfrmGreenFolderComp.gvGreenFolderTrueJobMarginGetDisplayText(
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
procedure TfrmGreenFolderComp.ExecuteApp(sAppName, sPath: String);
var
  sCommandLine, sAppName1: String;
  sCurrDir: String;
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
procedure TfrmGreenFolderComp.GetLatestAppVersion(sSentAppName: String);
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
