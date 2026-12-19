unit ufrmFinalizedSalesReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, dxPSCore, dxPScxCommon, ImgList, DB, ADODB,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxPC, ComCtrls, ToolWin,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxControls, cxGridCustomView, cxGrid, DateUtils, cxCustomData,
  cxVariants, cxCalendar, cxGraphics, cxContainer,
  cxEdit, cxLabel, dxPScxGrid6Lnk, udmFinalizedSalesReport, cxStyles,
  dxSkinsCore, dxSkinsDefaultPainters, dxSkinscxPCPainter, cxFilter, cxData,
  cxDataStorage, cxDBData, cxCurrencyEdit, cxCalc, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, ugasBinder, upctSecureForm, cxTextEdit, cxGridExportLink,
  cxDateUtils;

type
  TfrmFinalizedSalesReport = class(TPCTSecureForm)
    grdFinalizedSalesReport: TcxGrid;
    grdFinalizedSalesReportLastWeek: TcxGridDBTableView;
    grdFinalizedSalesReportLastWeekJobNum: TcxGridDBColumn;
    grdFinalizedSalesReportLastWeekPart: TcxGridDBColumn;
    grdFinalizedSalesReportLastWeekSales_Class: TcxGridDBColumn;
    grdFinalizedSalesReportLastWeekContractor: TcxGridDBColumn;
    grdFinalizedSalesReportLastWeekBuyer: TcxGridDBColumn;
    grdFinalizedSalesReportLastWeekOwner: TcxGridDBColumn;
    grdFinalizedSalesReportLastWeekJob_Name: TcxGridDBColumn;
    grdFinalizedSalesReportLastWeekJob_Location: TcxGridDBColumn;
    grdFinalizedSalesReportLastWeekSales_Initial: TcxGridDBColumn;
    grdFinalizedSalesReportLastWeekteam: TcxGridDBColumn;
    grdFinalizedSalesReportLastWeekFinalized_Sales: TcxGridDBColumn;
    grdFinalizedSalesReportLastWeekFinalized_Sales_Amount: TcxGridDBColumn;
    grdFinalizedSalesReportLastWeekLF_Size_Final: TcxGridDBColumn;
    grdFinalizedSalesReportLastWeekNumber_Of_Units: TcxGridDBColumn;
    grdFinalizedSalesReportCurrentWeek: TcxGridDBTableView;
    grdFinalizedSalesReportCurrentWeekPart: TcxGridDBColumn;
    grdFinalizedSalesReportCurrentWeekSales_Class: TcxGridDBColumn;
    grdFinalizedSalesReportCurrentWeekContractor: TcxGridDBColumn;
    grdFinalizedSalesReportCurrentWeekBuyer: TcxGridDBColumn;
    grdFinalizedSalesReportCurrentWeekOwner: TcxGridDBColumn;
    grdFinalizedSalesReportCurrentWeekJob_Name: TcxGridDBColumn;
    grdFinalizedSalesReportCurrentWeekJob_Location: TcxGridDBColumn;
    grdFinalizedSalesReportCurrentWeekSales_Initial: TcxGridDBColumn;
    grdFinalizedSalesReportCurrentWeekteam: TcxGridDBColumn;
    grdFinalizedSalesReportCurrentWeekFinalized_Sales: TcxGridDBColumn;
    grdFinalizedSalesReportCurrentWeekFinalized_Sales_Amount: TcxGridDBColumn;
    grdFinalizedSalesReportCurrentWeekLF_Size_Final: TcxGridDBColumn;
    grdFinalizedSalesReportCurrentWeekNumber_Of_Units: TcxGridDBColumn;
    grdFinalizedSalesReportYearToDate: TcxGridDBTableView;
    grdFinalizedSalesReportYearToDateJobNum: TcxGridDBColumn;
    grdFinalizedSalesReportYearToDatePart: TcxGridDBColumn;
    grdFinalizedSalesReportYearToDateSales_Class: TcxGridDBColumn;
    grdFinalizedSalesReportYearToDateContractor: TcxGridDBColumn;
    grdFinalizedSalesReportYearToDateBuyer: TcxGridDBColumn;
    grdFinalizedSalesReportYearToDateOwner: TcxGridDBColumn;
    grdFinalizedSalesReportYearToDateJob_Name: TcxGridDBColumn;
    grdFinalizedSalesReportYearToDateJob_Location: TcxGridDBColumn;
    grdFinalizedSalesReportYearToDateSales_Initial: TcxGridDBColumn;
    grdFinalizedSalesReportYearToDateteam: TcxGridDBColumn;
    grdFinalizedSalesReportYearToDateFinalized_Sales: TcxGridDBColumn;
    grdFinalizedSalesReportYearToDateFinalized_Sales_Amount: TcxGridDBColumn;
    grdFinalizedSalesReportYearToDateLF_Size_Final: TcxGridDBColumn;
    grdFinalizedSalesReportYearToDateNumber_Of_Units: TcxGridDBColumn;
    grdFinalizedSalesReportLevel1: TcxGridLevel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefresh: TToolButton;
    btnResetFilters: TToolButton;
    ToolButton4: TToolButton;
    btnPrint: TToolButton;
    btnPreview: TToolButton;
    btnConfigureReport: TToolButton;
    btnPageSetup: TToolButton;
    ToolButton9: TToolButton;
    btnCollapseAll: TToolButton;
    btnExpandAll: TToolButton;
    cxTabControl1: TcxTabControl;
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    grdFinalizedSalesReportLastWeekLost_Finalized_Date: TcxGridDBColumn;
    grdFinalizedSalesReportCurrentWeekLost_Finalized_Date: TcxGridDBColumn;
    grdFinalizedSalesReportYearToDateLost_Finalized_Date: TcxGridDBColumn;
    grdFinalizedSalesReportYearToDateBidtype: TcxGridDBColumn;
    grdFinalizedSalesReportCurrentWeekBidtype: TcxGridDBColumn;
    grdFinalizedSalesReportLastWeekBidtype: TcxGridDBColumn;
    grdFinalizedSalesReportYearToDatePercentOfTotal_FinalizedAmount: TcxGridDBColumn;
    grdFinalizedSalesReportYearToDatePercentOfTotal_LFFinalized: TcxGridDBColumn;
    ToolButton2: TToolButton;
    btnDateRange: TToolButton;
    lblDateRange: TcxLabel;
    ToolButton3: TToolButton;
    grdFinalizedSalesReportYearToDateFactor: TcxGridDBColumn;
    grdFinalizedSalesReportLastWeekFactor: TcxGridDBColumn;
    grdFinalizedSalesReportCurrentWeekFactor: TcxGridDBColumn;
    grdFinalizedSalesReportYearToDateComputerCost: TcxGridDBColumn;
    grdFinalizedSalesReportCurrentWeekComputerCost: TcxGridDBColumn;
    grdFinalizedSalesReportCurrentWeekCabinetCost: TcxGridDBColumn;
    grdFinalizedSalesReportLastWeekCabinetCost: TcxGridDBColumn;
    grdFinalizedSalesReportLastWeekComputerCost: TcxGridDBColumn;
    grdFinalizedSalesReportCurrentWeekJobNum: TcxGridDBColumn;
    grdFinalizedSalesReportYearToDateCabinetCost: TcxGridDBColumn;
    grdFinalizedSalesReportCurrentWeekJobID: TcxGridDBColumn;
    grdFinalizedSalesReportLastWeekJobID: TcxGridDBColumn;
    grdFinalizedSalesReportYearToDateJobID: TcxGridDBColumn;
    grdFinalizedSalesReportCurrentWeekComments: TcxGridDBColumn;
    grdFinalizedSalesReportLastWeekComments: TcxGridDBColumn;
    grdFinalizedSalesReportYearToDateComments: TcxGridDBColumn;
    grdFinalizedSalesReportCurrentWeekCounty: TcxGridDBColumn;
    grdFinalizedSalesReportCurrentWeekRegion: TcxGridDBColumn;
    grdFinalizedSalesReportCurrentWeekSub_Region: TcxGridDBColumn;
    grdFinalizedSalesReportLastWeekID: TcxGridDBColumn;
    grdFinalizedSalesReportLastWeekcounty: TcxGridDBColumn;
    grdFinalizedSalesReportLastWeekcity_region: TcxGridDBColumn;
    grdFinalizedSalesReportLastWeeksub_region: TcxGridDBColumn;
    grdFinalizedSalesReportYearToDatecounty: TcxGridDBColumn;
    grdFinalizedSalesReportYearToDatecity_region: TcxGridDBColumn;
    grdFinalizedSalesReportYearToDatesub_region: TcxGridDBColumn;
    btnExport: TToolButton;
    SaveDialog1: TSaveDialog;
    grdFinalizedSalesReportCurrentWeekApproved_Sales: TcxGridDBColumn;
    grdFinalizedSalesReportCurrentWeekLF_Size: TcxGridDBColumn;
    grdFinalizedSalesReportCurrentWeekBidSubmitted: TcxGridDBColumn;
    grdFinalizedSalesReportCurrentWeekBidAmount: TcxGridDBColumn;
    grdFinalizedSalesReportCurrentWeekLFBid: TcxGridDBColumn;
    grdFinalizedSalesReportLastWeekApproved_Sales: TcxGridDBColumn;
    grdFinalizedSalesReportLastWeekLF_Size: TcxGridDBColumn;
    grdFinalizedSalesReportLastWeekBidSubmitted: TcxGridDBColumn;
    grdFinalizedSalesReportLastWeekBidAmount: TcxGridDBColumn;
    grdFinalizedSalesReportLastWeekLFBid: TcxGridDBColumn;
    grdFinalizedSalesReportCurrentWeekID: TcxGridDBColumn;
    grdFinalizedSalesReportYearToDateApproved_Sales: TcxGridDBColumn;
    grdFinalizedSalesReportYearToDateLF_Size: TcxGridDBColumn;
    grdFinalizedSalesReportYearToDateBidSubmitted: TcxGridDBColumn;
    grdFinalizedSalesReportYearToDateBidAmount: TcxGridDBColumn;
    grdFinalizedSalesReportYearToDateLFBid: TcxGridDBColumn;
    grdFinalizedSalesReportByQuarter: TcxGridDBTableView;
    grdFinalizedSalesReportByQuarterJobID: TcxGridDBColumn;
    grdFinalizedSalesReportByQuarterJobNum: TcxGridDBColumn;
    grdFinalizedSalesReportByQuarterPart: TcxGridDBColumn;
    grdFinalizedSalesReportByQuarterSales_Class: TcxGridDBColumn;
    grdFinalizedSalesReportByQuarterContractor: TcxGridDBColumn;
    grdFinalizedSalesReportByQuarterBuyer: TcxGridDBColumn;
    grdFinalizedSalesReportByQuarterOwner: TcxGridDBColumn;
    grdFinalizedSalesReportByQuarterJob_Name: TcxGridDBColumn;
    grdFinalizedSalesReportByQuarterJob_Location: TcxGridDBColumn;
    grdFinalizedSalesReportByQuarterSales_Initial: TcxGridDBColumn;
    grdFinalizedSalesReportByQuarterteam: TcxGridDBColumn;
    grdFinalizedSalesReportByQuarterFinalized_Sales: TcxGridDBColumn;
    grdFinalizedSalesReportByQuarterFinalized_Sales_Amount: TcxGridDBColumn;
    grdFinalizedSalesReportByQuartercomputercost: TcxGridDBColumn;
    grdFinalizedSalesReportByQuartercabinetcost: TcxGridDBColumn;
    grdFinalizedSalesReportByQuarterLF_SIZE_Final: TcxGridDBColumn;
    grdFinalizedSalesReportByQuarterNumber_Of_Units: TcxGridDBColumn;
    grdFinalizedSalesReportByQuarterbidtype: TcxGridDBColumn;
    grdFinalizedSalesReportByQuarterFactor: TcxGridDBColumn;
    grdFinalizedSalesReportByQuartercomments: TcxGridDBColumn;
    grdFinalizedSalesReportByQuartercounty: TcxGridDBColumn;
    grdFinalizedSalesReportByQuartercity_region: TcxGridDBColumn;
    grdFinalizedSalesReportByQuartersub_region: TcxGridDBColumn;
    grdFinalizedSalesReportByQuarterApproved_Sales: TcxGridDBColumn;
    grdFinalizedSalesReportByQuarterLF_Size: TcxGridDBColumn;
    grdFinalizedSalesReportByQuarterBidSubmitted: TcxGridDBColumn;
    grdFinalizedSalesReportByQuarterBidAmount: TcxGridDBColumn;
    grdFinalizedSalesReportByQuarterLFBid: TcxGridDBColumn;
    grdFinalizedSalesReportByQuarterPercentOfTotal_FinalizedAmount: TcxGridDBColumn;
    grdFinalizedSalesReportByQuarterPercentOfTotal_LFFinalized: TcxGridDBColumn;
    grdFinalizedSalesReportByQuarterLost_Finalized_Date: TcxGridDBColumn;
    grdFinalizedSalesReportLastWeekLead_Provider: TcxGridDBColumn;
    grdFinalizedSalesReportLastWeekLead_Category: TcxGridDBColumn;
    grdFinalizedSalesReportLastWeekLead_Source: TcxGridDBColumn;
    grdFinalizedSalesReportCurrentWeekLead_Category: TcxGridDBColumn;
    grdFinalizedSalesReportCurrentWeekLead_Source: TcxGridDBColumn;
    grdFinalizedSalesReportCurrentWeekLead_Provider: TcxGridDBColumn;
    grdFinalizedSalesReportYearToDateLead_Category: TcxGridDBColumn;
    grdFinalizedSalesReportYearToDateLead_Source: TcxGridDBColumn;
    grdFinalizedSalesReportYearToDateLead_Provider: TcxGridDBColumn;
    grdFinalizedSalesReportByQuarterLead_Category: TcxGridDBColumn;
    grdFinalizedSalesReportByQuarterLead_Source: TcxGridDBColumn;
    grdFinalizedSalesReportByQuarterLead_Provider: TcxGridDBColumn;
    procedure btnRefreshClick(Sender: TObject);
    procedure btnResetFiltersClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure btnPreviewClick(Sender: TObject);
    procedure btnConfigureReportClick(Sender: TObject);
    procedure btnPageSetupClick(Sender: TObject);
    procedure btnCollapseAllClick(Sender: TObject);
    procedure btnExpandAllClick(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure grdFinalizedSalesReportYearToDateDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1,
      ARecordIndex2, AItemIndex: Integer; const V1, V2: Variant;
      var Compare: Integer);
    procedure grdFinalizedSalesReportYearToDateCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure FormShow(Sender: TObject);
    procedure grdFinalizedSalesReportYearToDatePercentOfTotal_FinalizedAmountGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: String);
    procedure btnDateRangeClick(Sender: TObject);
    procedure grdFinalizedSalesReportYearToDateCellDblClick(
      Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure grdFinalizedSalesReportYearToDateCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure grdFinalizedSalesReportYearToDateDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure btnExportClick(Sender: TObject);
  private
    { Private declarations }
    procedure mitmAboutClick(Sender: TObject);
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    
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
  frmFinalizedSalesReport: TfrmFinalizedSalesReport;

implementation

uses StrUtils, ufrmDateRange, uGridOperations, ufrmJobCosting, ufrmMain, ufrmLeads;

{$R *.dfm}


procedure TfrmFinalizedSalesReport.FormCreate(Sender: TObject);
begin
  AppLog.Msg := 'ENTER frmFinalizedSalesReport.FormCreate()';
  FormRev := '1.7';
  inherited;
  AppLog.Msg := '  EXIT inherited pctSecureForm';
  WindowState := wsMaximized;
  AppLog.Msg := 'EXIT frmFinalizedSalesReport.FormCreate()';
end;


procedure TfrmFinalizedSalesReport.FormShow(Sender: TObject);
begin
  inherited;
  AppLog.Msg := 'ENTER frmFinalizedSalesReport.FormShow()';
  SaveGridToRegistry(grdFinalizedSalesReportYearToDate);
  SaveGridToRegistry(grdFinalizedSalesReportLastWeek);
  SaveGridToRegistry(grdFinalizedSalesReportCurrentWeek); 
  AppLog.Msg := '  FINISH saveGridConfig.. YTD,LW,CW';  
  YearBeginning := StrToDate('1/1/' + IntToStr(YearOf(Now)));
  YearEnding := StrToDate('12/31/' + IntToStr(YearOf(Now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  cxTabControl1Change(self);
  AppLog.Msg := 'EXIT frmFinalizedSalesReport.FormShow()';  
end;



procedure TfrmFinalizedSalesReport.mitmAboutClick(Sender: TObject);
begin
  inherited;
  frmLeads.mitmAboutClick(Self);
end;



procedure TfrmFinalizedSalesReport.btnExportClick(Sender: TObject);
begin
  inherited;
                                      
  with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
      ExportGridToExcel(SaveDialog1.FileName, grdFinalizedSalesReport, False, True, True, 'xls');
  end;
end;



procedure TfrmFinalizedSalesReport.btnRefreshClick(Sender: TObject);
begin
  inherited;
  cxTabControl1Change(self);
end;



procedure TfrmFinalizedSalesReport.btnResetFiltersClick(Sender: TObject);
begin
  inherited;
  YearBeginning:= StrToDate('1/1/' + IntToStr(YearOf(now)));
  YearEnding:= StrToDate('12/31/' + IntToStr(YearOf(now)));
  lblDateRange.Caption:= 'Start Date: 1/1/' + IntToStr(YearOf(Now)) + #10#13 + 'End Date: 12/31/' + IntToStr(YearOf(Now));
  LoadGridFromRegistry(TcxGridDBTableView(grdFinalizedSalesReportLevel1.GridView));
  btnRefresh.Click;
end;



procedure TfrmFinalizedSalesReport.btnPrintClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.Print(True, nil, nil);
end;



procedure TfrmFinalizedSalesReport.btnPreviewClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.Preview(True,nil);
end;



procedure TfrmFinalizedSalesReport.btnConfigureReportClick(
  Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.ShowCustomizeDlg;
end;



procedure TfrmFinalizedSalesReport.btnPageSetupClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.PageSetup(nil);
end;



procedure TfrmFinalizedSalesReport.btnCollapseAllClick(Sender: TObject);
begin
  inherited;
  TcxGridDBTableView(grdFinalizedSalesReportLevel1.GridView).ViewData.Collapse(True);
end;



procedure TfrmFinalizedSalesReport.btnExpandAllClick(Sender: TObject);
begin
  inherited;
  TcxGridDBTableView(grdFinalizedSalesReportLevel1.GridView).ViewData.Expand(True);
end;



procedure TfrmFinalizedSalesReport.cxTabControl1Change(Sender: TObject);
var
  WeekBeginning, WeekEnding: TDateTime;
  i: Integer;
  j: Integer;
  sSQLString: String;

begin
  AppLog.Msg := 'ENTER frmFinalizedSalesReport.cxTabControl1Change()';
  inherited;
  AppLog.Msg := '  EXIT inherit pctSecureForm';  
  try
    btnDateRange.Enabled:= False;
    screen.Cursor:= crSQLWait;

    // Last week gridview
    if cxTabControl1.TabIndex = 1 then begin   
      AppLog.Msg := ' ENTER setup LastWeekGridView';      
      WeekBeginning:= (DateOf(Now - 7));   //somewhere in last week.
      WeekEnding:= (DateOf(Now - 7));
      i:= 0;
      j:= 0;  
      while DayOfTheWeek(WeekEnding + i ) <> 7 do //move forward to sunday
        inc(i);
      while DayOfTheWeek(WeekBeginning - j) <> 7 do //move backward to sunday.
        Inc(j);

      grdFinalizedSalesReportLevel1.GridView:= grdFinalizedSalesReportLastWeek;
      // last week query
      with dmFinalizedSalesReport.qryReport do begin
        Close;
        SQL.Clear;       
        sSQLString:='(SELECT ctJobID, JobNum, Part, expr1, Sales_Class, Contractor, Buyer, ' +
                'Owner, Job_Name, Job_Location, Sales_Initial, team, finalized_sales, finalized_sales_amount, ' +
                'Factor, computercost, cabinetcost, LF_SIZE_Final, Number_Of_Units, bidtype,  comments, county, city_region, sub_region, ' +
                'Approved_Sales, LF_Size, BidSubmitted, BidAmount, LFBid, Lead_Category, Lead_Source, Lead_Provider ' + 
                ' FROM DataEntryView ' +
                ' WHERE (Finalized_Sales >= ''' + DateToStr(WeekBeginning -j) + ''')' +
                ' AND (Finalized_Sales <= ''' +  DateToStr(WeekEnding + i ) + '''))'   +
                ' UNION ALL ' + 
                '(SELECT ctJobID, JobNum, Part, expr1, Sales_Class, Contractor, Buyer, ' +
                'Owner, Job_Name, Job_Location, Sales_Initial, team, finalized_sales, -finalized_sales_amount, ' +
                'Factor, computercost, cabinetcost, -LF_SIZE_Final, -Number_Of_Units, bidtype,  comments, county, city_region, sub_region, ' +
                'Approved_Sales, LF_Size, BidSubmitted, BidAmount, LFBid, Lead_Category, Lead_Source, Lead_Provider ' + 
                ' FROM DataEntryView ' +
                ' WHERE (Lost_Finalized_Date >= ''' + DateToStr(WeekBeginning -j) + ''')' +
                ' AND (Lost_Finalized_Date <= ''' +  DateToStr(WeekEnding + i ) + '''))';                
        SQL.Add(sSQLString);
        Open;
      end;    // with
      btnExpandAll.Click;
      grdFinalizedSalesReportYearToDateComputerCost.Visible := False;
      grdFinalizedSalesReportYearToDateCabinetCost.Visible := False;
      SaveGridToRegistry(grdFinalizedSalesReportLastWeek);
      AppLog.Msg := ' EXIT setup LastWeekGridView';      
    end 
    
    // Current Week gridview
    else if cxTabControl1.TabIndex = 0 then begin  //Bid - Current Week
      AppLog.Msg := ' EXIT setup CurrentWeekGridView';
      WeekBeginning:= (DateOf(Now));
      WeekEnding:= (DateOf(Now));
      i:= 0;
      j:= 0; 
      while DayOfTheWeek(WeekEnding + i ) <> 7 do //move forward to sunday      
        inc(i);  
      while DayOfTheWeek(WeekBeginning - j) <> 7 do //move backward to sunday.      
        Inc(j);
  
      grdFinalizedSalesReportLevel1.GridView:= grdFinalizedSalesReportCurrentWeek;
      with dmFinalizedSalesReport.qryReport do begin
        Close;
        SQL.Clear;        
        sSQLString:='(SELECT ctJobID, JobNum, Part, expr1, Sales_Class, Contractor, Buyer, ' +
                'Owner, Job_Name, Job_Location, Sales_Initial, team, finalized_sales, finalized_sales_amount, ' +
                'Factor, computercost, cabinetcost, LF_SIZE_Final, Number_Of_Units, bidtype,  comments, county, city_region, sub_region, ' +
                'Approved_Sales, LF_Size, BidSubmitted, BidAmount, LFBid, Lead_Category, Lead_Source, Lead_Provider ' + 
                ' FROM DataEntryView ' +
                ' WHERE (Finalized_Sales >= ''' + DateToStr(WeekBeginning -j) + ''')' +
                ' AND (Finalized_Sales <= ''' +  DateToStr(WeekEnding + i ) + '''))' +
                ' UNION ALL ' + 
                '(SELECT ctJobID, JobNum, Part, expr1, Sales_Class, Contractor, Buyer, ' +
                'Owner, Job_Name, Job_Location, Sales_Initial, team, finalized_sales, -finalized_sales_amount, ' +
                'Factor, computercost, cabinetcost, -LF_SIZE_Final, -Number_Of_Units, bidtype,  comments, county, city_region, sub_region, ' +
                'Approved_Sales, LF_Size, BidSubmitted, BidAmount, LFBid, Lead_Category, Lead_Source, Lead_Provider ' + 
                ' FROM DataEntryView ' +
                ' WHERE (Lost_Finalized_Date >= ''' + DateToStr(WeekBeginning -j) + ''')' +
                ' AND (Lost_Finalized_Date <= ''' +  DateToStr(WeekEnding + i ) + '''))'; 
        SQL.Add(sSQLString);
        Open;
      end;    // with
      grdFinalizedSalesReportYearToDateComputerCost.Visible := False;
      grdFinalizedSalesReportYearToDateCabinetCost.Visible := False;      
      SaveGridToRegistry(grdFinalizedSalesReportCurrentWeek);
      btnExpandAll.Click;
      AppLog.Msg := ' EXIT setup CurrentWeekGridView';       
    end 

    // Date Range 
    else if (cxTabControl1.TabIndex >= 2) or (cxTabControl1.TabIndex <= 6) then begin  //Finalized by Year
      AppLog.Msg := ' ENTER setup YTDGridView';
      for I := 0 to grdFinalizedSalesReportYearToDate.ColumnCount - 1 do begin    // Iterate
        grdFinalizedSalesReportYearToDate.Columns[I].Summary.SortByGroupFooterSummary:= False;
      end;    // for

      btnDateRange.Enabled:= True;
      grdFinalizedSalesReportYearToDateBidtype.GroupIndex := -1;
      grdFinalizedSalesReportYearToDateBidtype.SortOrder  := soNone;
      grdFinalizedSalesReportYearToDateFinalized_Sales.GroupIndex := 0;
      grdFinalizedSalesReportYearToDateTeam.GroupIndex := 1;
      grdFinalizedSalesReportYearToDatePercentOfTotal_LFFinalized.Visible := False;
      grdFinalizedSalesReportYearToDatePercentOfTotal_FinalizedAmount.Visible := False;

      // group by week 
      if cxTabControl1.TabIndex = 2 then
        grdFinalizedSalesReportYearToDateFinalized_Sales.Tag := cGroupByWeek
      // group by month 
      else if cxTabControl1.TabIndex = 3 then
        grdFinalizedSalesReportYearToDateFinalized_Sales.Tag := cGroupByMonth
      // group by quarter 
      else if cxTabControl1.TabIndex = 4 then
        grdFinalizedSalesReportYearToDateFinalized_Sales.Tag := cGroupByQuarter
      // group by quarteryear 
      else if cxTabControl1.TabIndex = 5 then
        grdFinalizedSalesReportYearToDateFinalized_Sales.Tag := cGroupByYear        
      // group by market  
      else if cxTabControl1.TabIndex = 6 then begin
        grdFinalizedSalesReportYearToDateFinalized_Sales.Tag:= 0;
        grdFinalizedSalesReportYearToDateFinalized_Sales.GroupIndex:= -1;
        grdFinalizedSalesReportYearToDateFinalized_Sales.SortOrder:= soNone;
        grdFinalizedSalesReportYearToDateteam.GroupIndex:= -1;
        grdFinalizedSalesReportYearToDateteam.SortOrder:= soNone;
        grdFinalizedSalesReportYearToDateBidtype.GroupIndex:= 0;
        grdFinalizedSalesReportYearToDatePercentOfTotal_LFFinalized.Visible := True;
        grdFinalizedSalesReportYearToDatePercentOfTotal_FinalizedAmount.Visible := True;
        grdFinalizedSalesReportYearToDateComputerCost.Visible := False;
        grdFinalizedSalesReportYearToDateCabinetCost.Visible := False;
        grdFinalizedSalesReportYearToDatePercentOfTotal_FinalizedAmount.Summary.SortByGroupFooterSummary:= True;
      end;
  
      grdFinalizedSalesReportLevel1.GridView:= grdFinalizedSalesReportYearToDate;
      with dmFinalizedSalesReport.qryReport do begin
        Close;
        SQL.Clear;  

        // STATEMENT INCLUDES FINALIZED SALES WHERE THE LOST_FINALIZED_DATE HAS A VALUE
        // THIS UNION NEGATES THE finalized SALES_AMOUNT, LF_SIZE_FINAL AND NUMBER_OF_UNITS COLUMNS
        // NOTE THAT FINALIZED_SALES AMOUNT is not negated 
        with SQL do begin 
          Clear;
          Add('SELECT     ctJobID, JobNum, Part, Sales_Class, Contractor, Buyer, Owner, Job_Name, Job_Location, Sales_Initial, team, Finalized_Sales, ');
          Add('           Finalized_Sales_Amount, Factor, ComputerCost, CabinetCost, LF_Size_Final, Number_Of_Units, bidtype, comments, County, City_Region, Sub_Region, ');
          Add('           Approved_Sales, LF_SIZE, bidsubmitted, bidamount, LFbid, Lead_Category, Lead_Source, Lead_Provider, Lost_Finalized_Date,'); 
          Add('           CONVERT(FLOAT, Finalized_Sales_Amount) / ');
          Add('             (SELECT     CONVERT(Float, SUM(Finalized_Sales_Amount)) AS PcntFinal ');
          Add('               FROM          DataEntryView ');
          Add('               WHERE      (Finalized_Sales >= ''' + DateToStr(YearBeginning) + ''') AND (Finalized_Sales <= ''' + DateToStr(YearEnding)+ ''')) * 100 AS PcntFinal, CONVERT(FLOAT, LF_Size_Final) / ');
          Add('(SELECT     CONVERT(FLOAT, SUM(LF_Size_Final)) AS PcntLF');
          Add('FROM          DataEntryView AS DataEntryView_2 ');
          Add('WHERE      (Finalized_Sales >= ''' + DateToStr(YearBeginning) + ''') AND (Finalized_Sales <= ''' + DateToStr(YearEnding) + ''')) * 100 AS PcnLF ');
          Add('FROM         DataEntryView AS DataEntryView_1 ');
          Add('WHERE     (Finalized_Sales >= ''' + DateToStr(YearBeginning) + ''') AND (Finalized_Sales <= ''' + DateToStr(YearEnding) + ''') ');
          Add('UNION ALL ');  //-- retrieve negated finalized sales
          Add('SELECT     ctJobID, JobNum, Part, Sales_Class, Contractor, Buyer, Owner, Job_Name, Job_Location, Sales_Initial, team, Finalized_Sales, ');
          Add('           -Finalized_Sales_Amount, Factor, ComputerCost, CabinetCost, -LF_Size_Final, -Number_Of_Units, bidtype, comments, County, City_Region, Sub_Region, ');
          Add('           Approved_Sales, LF_SIZE, bidsubmitted, bidamount, LFbid, Lead_Category, Lead_Source, Lead_Provider, Lost_Finalized_Date,'); 
          Add('           CONVERT(FLOAT, Finalized_Sales_Amount) / ');
          Add('             (SELECT     CONVERT(Float, SUM(Finalized_Sales_Amount)) AS PcntFinal ');
          Add('               FROM          DataEntryView AS DataEntryView_3  ');
          Add('               WHERE      (Lost_Finalized_Date >= ''' + DateToStr(YearBeginning) + ''') AND (Lost_Finalized_Date <= ''' + DateToStr(YearEnding) + ''')) * 100 AS PcntFinal, CONVERT(FLOAT, LF_Size_Final) / ');
          Add('             (SELECT     CONVERT(FLOAT, SUM(LF_Size_Final)) AS PcntLF');
          Add('               FROM          DataEntryView AS DataEntryView_2 ');
          Add('               WHERE      (Lost_Finalized_Date >= ''' + DateToStr(YearBeginning) + ''') AND (Lost_Finalized_Date <= ''' + DateToStr(YearEnding) + ''')) * 100 AS PcnLF ');
          Add('               FROM         DataEntryView AS DataEntryView_1 ');
//          Add('WHERE     (Finalized_Sales >= ''' + DateToStr(YearBeginning) + ''') AND (Finalized_Sales <= ''' + DateToStr(YearEnding) + ''')');
          Add('WHERE     (Lost_Finalized_Date >= ''' + DateToStr(YearBeginning) + ''') AND (Lost_Finalized_Date <= ''' + DateToStr(YearEnding) + ''')');
          Add('ORDER BY Finalized_Sales');
        end;    // with 
        Open;
      end;

      btnCollapseAll.Click;
      
      SaveGridToRegistry(grdFinalizedSalesReportYearToDate);
      AppLog.Msg := ' EXIT setup YTDGridView';       
    end;
  finally
  	// free resources
    screen.Cursor:= crArrow;

  end;  // try/finally
  AppLog.Msg := 'EXIT frmFinalizedSalesReport.cxTabControl1Change()';  
end;


// custom compare for  mo/ qtr/ yr
procedure TfrmFinalizedSalesReport.grdFinalizedSalesReportYearToDateDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;

    //group by week
  if (TcxGridDBTableView(grdFinalizedSalesReportLevel1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(grdFinalizedSalesReportLevel1.GridView).Items[AItemIndex].Tag = cGroupByWeek){2} and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(grdFinalizedSalesReportLevel1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end 
  //group by month
  else if (TcxGridDBTableView(grdFinalizedSalesReportLevel1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(grdFinalizedSalesReportLevel1.GridView).Items[AItemIndex].Tag = cGroupByMonth{3}) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(grdFinalizedSalesReportLevel1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else if (TcxGridDBTableView(grdFinalizedSalesReportLevel1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(grdFinalizedSalesReportLevel1.GridView).Items[AItemIndex].Tag = cGroupByQuarter{4}) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(grdFinalizedSalesReportLevel1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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
  else if (TcxGridDBTableView(grdFinalizedSalesReportLevel1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(grdFinalizedSalesReportLevel1.GridView).Items[AItemIndex].Tag = cGroupByYear{5}) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(grdFinalizedSalesReportLevel1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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



// show custom group text
procedure TfrmFinalizedSalesReport.grdFinalizedSalesReportYearToDateCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(grdFinalizedSalesReportLevel1.GridView).ItemCount - 1 do begin   // Iterate
    // by week tag = 2
    if (Pos(TcxGridDBTableView(grdFinalizedSalesReportLevel1.GridView).Items[I].Caption,AViewInfo.Text) = 1) and 
       (TcxGridDBTableView(grdFinalizedSalesReportLevel1.GridView).Items[I].Tag = {1}cGroupByWeek) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end 
    // by month tag = 3
    else if (Pos(TcxGridDBTableView(grdFinalizedSalesReportLevel1.GridView).Items[I].Caption,AViewInfo.Text) = 1) and 
        (TcxGridDBTableView(grdFinalizedSalesReportLevel1.GridView).Items[I].Tag = {2}cGroupByMonth) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then  begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=4
    else if (Pos(TcxGridDBTableView(grdFinalizedSalesReportLevel1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and 
      (TcxGridDBTableView(grdFinalizedSalesReportLevel1.GridView).Items[I].Tag = {3}cGroupByQuarter) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=5
    else if (Pos(TcxGridDBTableView(grdFinalizedSalesReportLevel1.GridView).Items[I].Caption, AViewInfo.Text) = 1) and 
      (TcxGridDBTableView(grdFinalizedSalesReportLevel1.GridView).Items[I].Tag = {3}cGroupByYear) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';      
      end      
      else
        AViewInfo.Text := 'YearQtr: (BLANK) ';
    end;          
  end;    // for
end;


// format percent of total finalized amount
procedure TfrmFinalizedSalesReport.grdFinalizedSalesReportYearToDatePercentOfTotal_FinalizedAmountGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: String);
begin
  inherited;
  AText:= StringReplace(AText, '$', '', [rfReplaceAll]);
  if AText <> '' then
    AText:= LeftStr(AText, Pos('.', AText) + 4) + '%'; 
end;


// implement a date range
procedure TfrmFinalizedSalesReport.btnDateRangeClick(Sender: TObject);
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



// display the jobcosting form
procedure TfrmFinalizedSalesReport.grdFinalizedSalesReportYearToDateCellDblClick(
  Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  iJobID: integer;
begin
  inherited;
  try
    if frmJobCosting = nil then
      Application.CreateForm(TfrmJobCosting, frmJobCosting);

    iJobID:= TcxGridDBTableView(Sender).DataController.DataSet.FieldByName('ctJobID').AsInteger;
    with frmJobCosting do begin
      LoadForm(iJobID);
      ShowModal;
    end;    // with
  finally
  	// free resources
    FreeAndNil(frmJobCosting);
  end;  // try/finally
end;


// display filtered columns in sky blue
procedure TfrmFinalizedSalesReport.grdFinalizedSalesReportYearToDateCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;


// average the group cabinet cost and computer cost to factor
// group and footer margins
procedure TfrmFinalizedSalesReport.grdFinalizedSalesReportYearToDateDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
  // calc footer summaries
  procedure CalcFooterSummary;
  var V1, V2, AResult: Variant;
    ColCabCost, ColCompCost, ColFactor: TcxGridColumn;
    ASummary: TcxDataSummary;
  begin
    // current week view
    if grdFinalizedSalesReportLevel1.GridView = grdFinalizedSalesReportCurrentWeek then begin
      ColCabCost  := grdFinalizedSalesReportcurrentWeekCabinetCost;
      ColCompCost := grdFinalizedSalesReportCurrentWeekComputerCost;
      ColFactor   := grdFinalizedSalesReportCurrentWeekFactor;
    end
    // last week view
    else if grdFinalizedSalesReportLevel1.GridView = grdFinalizedSalesReportLastWeek then begin
      ColCabCost  := grdFinalizedSalesReportLastWeekCabinetCost;
      ColCompCost := grdFinalizedSalesReportLastWeekComputerCost;
      ColFactor   := grdFinalizedSalesReportLastWeekFactor;
    end
    // year to date view
    else if grdFinalizedSalesReportLevel1.GridView = grdFinalizedSalesReportYearToDate then begin
      ColCabCost  := grdFinalizedSalesReportYearToDateCabinetCost;
      ColCompCost := grdFinalizedSalesReportYearToDateComputerCost;
      ColFactor   := grdFinalizedSalesReportYearToDateFactor;
    end 
    // by quarter view
    else if grdFinalizedSalesReportLevel1.GridView = grdFinalizedSalesReportByQuarter then begin
      ColCabCost  := grdFinalizedSalesReportByQuarterCabinetCost;
      ColCompCost := grdFinalizedSalesReportByQuarterComputerCost;
      ColFactor   := grdFinalizedSalesReportByQuarterFactor;
    end;  

    ASummary := grdFinalizedSalesReportLevel1.GridView.DataController.Summary;
        
    V1 := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColCabCost)];
    V2 := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColCompCost)];
    
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then begin
      AResult := 0;
      if (V2 > 0) then
        AResult :=   Round((V1 / V2) * 100)/100;  // V1 / V2;   
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFactor)] := strToFloat(AResult);
    end
    else 
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFactor)] := strToFloat('0.0');
  end;

  // calc group summaries
  procedure CalcGropSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if grdFinalizedSalesReportLevel1.GridView = grdFinalizedSalesReportCurrentWeek then
        Result := grdFinalizedSalesReportCurrentWeek.Datacontroller.Groups
      else if grdFinalizedSalesReportLevel1.GridView = grdFinalizedSalesReportLastWeek then
        Result := grdFinalizedSalesReportLastWeek.DataController.Groups
      else if grdFinalizedSalesReportLevel1.GridView = grdFinalizedSalesReportYearToDate then
        Result := grdFinalizedSalesReportYearToDate.DataController.Groups
      else if grdFinalizedSalesReportLevel1.GridView = grdFinalizedSalesReportByQuarter then
        Result := grdFinalizedSalesReportByQuarter.DataController.Groups; 
    end;

    // calc an individual group 
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V1, V2, AResult: Variant;
      ASummaryItems: TcxDataSummaryItems;
      ColCabCost, ColCompCost, ColFactor: TcxGridColumn;
    begin 
      // current week view
      if grdFinalizedSalesReportLevel1.GridView = grdFinalizedSalesReportCurrentWeek then begin
        ColCabCost  := grdFinalizedSalesReportcurrentWeekCabinetCost;
        ColCompCost := grdFinalizedSalesReportCurrentWeekComputerCost;
        ColFactor   := grdFinalizedSalesReportCurrentWeekFactor;
      end
      // last week view
      else if grdFinalizedSalesReportLevel1.GridView = grdFinalizedSalesReportLastWeek then begin
        ColCabCost  := grdFinalizedSalesReportLastWeekCabinetCost;
        ColCompCost := grdFinalizedSalesReportLastWeekComputerCost;
        ColFactor   := grdFinalizedSalesReportLastWeekFactor;
      end
      // year to date view
      else if grdFinalizedSalesReportLevel1.GridView = grdFinalizedSalesReportYearToDate then begin
        ColCabCost  := grdFinalizedSalesReportYearToDateCabinetCost;
        ColCompCost := grdFinalizedSalesReportYearToDateComputerCost;
        ColFactor   := grdFinalizedSalesReportYearToDateFactor;
      end 
      // by quarter view
      else if grdFinalizedSalesReportLevel1.GridView = grdFinalizedSalesReportByQuarter then begin
        ColCabCost  := grdFinalizedSalesReportByQuarterCabinetCost;
        ColCompCost := grdFinalizedSalesReportByQuarterComputerCost;
        ColFactor   := grdFinalizedSalesReportByQuarterFactor;
      end;     
    
      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,
        ASummaryItems.IndexOfItemLink(colCabCost)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,
        ASummaryItems.IndexOfItemLink(colCompCost)];
      AResult := 0;
      if (V2 > 0) then
        AResult := (Round((V1 / V2) * 100))/100; 
      ASender.GroupSummaryValues[ADataGroupIndex,
        ASummaryItems.IndexOfItemLink(ColFactor)] := AResult;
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
function TfrmFinalizedSalesReport.GetDateQuarterValue(ADate: TDateTime): String;
var sqtr, sYr: string;
    i, iQtr: integer;
begin
//   i := GetDateElement(Adate, deMonth) div 4 + 1;
  i := GetDateElement(ADate, demonth);
  if (i >= 1) and (i <= 3 ) then
    iQtr := 1
  else if (i >= 4) and (i <= 6) then
    iQtr := 2
  else if (i >= 7) and (i <= 9) then
    iQtr := 3
  else if (i >= 10) and (i <= 12) then
    iQtr := 4;
    
   sQtr := IntToStr(iQtr);
   i := GetDateElement(ADate, deYear);
   sYr := IntToStr(i);
   Result := sQtr + ': ' +sYr;
end;


// return starting month of quarter
function TfrmFinalizedSalesReport.StartMonthOfQuarter(const ADate: TDateTime): Integer;
var iMonth: Integer;
begin
  iMonth := GetDateElement(ADate, demonth);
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
function TfrmFinalizedSalesReport.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(GetDateElement(ADate, deYear),
              StartMonthOfQuarter(Adate), 1);
end; 



// return a dates ending quarter date
function TfrmFinalizedSalesReport.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
var
  AMonth, AYear, aMonthDays: Integer;
begin
  AYear := GetDateElement(ADate, deYear);
  AMonth := StartMonthOfQuarter(ADate) + 2;
  aMonthDays := MonthDays[IsLeapYear(AYear), AMonth];
  Result := EncodeDate(AYear, AMonth, aMonthDays);
  if not AIgnoreTime then
    Result := Result + EncodeTime(23,59,59,999);
end;  





end.
