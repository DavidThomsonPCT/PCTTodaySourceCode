unit ufrmContractorHistory;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, dxPSCore, dxPScxCommon, ComCtrls, ToolWin, DB,
  ADODB, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxControls, cxGridCustomView, cxGrid,
  cxCustomData, cxVariants, cxCalendar, cxGraphics, DateUtils, Menus,
  JvMenus, cxGridCustomPopupMenu, cxGridPopupMenu, cxPC, ImgList, uPCTSecureForm,
  cxStyles, cxFilter, cxData, cxDataStorage, cxEdit, cxDBData,
  cxTextEdit, cxDropDownEdit, cxCurrencyEdit, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, PCTResetGrid, PCTRefreshButton, cxHyperLinkEdit,
  dxSkinsCore, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, System.ImageList, cxImageList,
  dxPScxExtDBEditorLnks, dxScrollbarAnnotations, dxBarBuiltInMenu, dxPSPrVwAdv,
  dxPSPrVwRibbon;

type
  TfrmContractorHistory = class(TPCTSecureForm)
    cxGrid1: TcxGrid;
    gvSales: TcxGridDBTableView;
    gvSalesJobNum: TcxGridDBColumn;
    gvSalesPart: TcxGridDBColumn;
    gvSalesContractor: TcxGridDBColumn;
    gvSalesJob_Name: TcxGridDBColumn;
    gvSalesStreetAddress: TcxGridDBColumn;
    gvSalesCity: TcxGridDBColumn;
    gvSalesTeam: TcxGridDBColumn;
    gvSalesSoldBy: TcxGridDBColumn;
    gvSalesApproved_Sales: TcxGridDBColumn;
    gvSalesSales_Amount: TcxGridDBColumn;
    gvSalesLF_Final: TcxGridDBColumn;
    Level1: TcxGridLevel;
    ToolBar1: TToolBar;
    ToolButton2: TToolButton;
    ToolButton4: TToolButton;
    btnPrintGrid: TToolButton;
    btnPrintPreview: TToolButton;
    btnConfigureReport: TToolButton;
    btnPageSetup: TToolButton;
    ToolButton9: TToolButton;
    btnCollapseGrid: TToolButton;
    btnExpandGrid: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    JvPopupMenu1: TJvPopupMenu;
    EditContractorForThisRecord1: TMenuItem;
    gvSalesID: TcxGridDBColumn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    ToolButton1: TToolButton;
    btnForecastForm: TToolButton;
    ToolButton5: TToolButton;
    cxTabControl1: TcxTabControl;
    gvBids: TcxGridDBTableView;
    gvBidsJobNum: TcxGridDBColumn;
    gvBidsPart: TcxGridDBColumn;
    gvBidsContractor: TcxGridDBColumn;
    gvBidsJob_Name: TcxGridDBColumn;
    gvBidsSales_Initial: TcxGridDBColumn;
    gvBidsSite_Ready_Date: TcxGridDBColumn;
    gvBidsloggedin: TcxGridDBColumn;
    gvBidsbidtype: TcxGridDBColumn;
    gvBidsstreetadress: TcxGridDBColumn;
    gvBidsLFbid: TcxGridDBColumn;
    gvBidsbidsubmitted: TcxGridDBColumn;
    gvBidsnextfollowupdate: TcxGridDBColumn;
    gvBidsbidamount: TcxGridDBColumn;
    gvBidsteam: TcxGridDBColumn;
    gvBidsID: TcxGridDBColumn;
    btnDataEntry: TToolButton;
    popChangeSortingFormat: TPopupMenu;
    GroupThisColumnByDay1: TMenuItem;
    GroupThisColumnByWeek1: TMenuItem;
    GroupThisColumnByMonth1: TMenuItem;
    GroupThisColumnByYear1: TMenuItem;
    CopyColumn1: TMenuItem;
    gvSalesBidtype: TcxGridDBColumn;
    gvSalesLoggedInBy: TcxGridDBColumn;
    gvBidsLoggedInBy: TcxGridDBColumn;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetFilters: TPCTResetGrid;
    gvSalesSite_ready_date: TcxGridDBColumn;
    gvBidsCity: TcxGridDBColumn;
    gvSalesNextFollowupDate: TcxGridDBColumn;
    gvSalesLFBid: TcxGridDBColumn;
    gvSalesBidSubmitted: TcxGridDBColumn;
    gvSalesBidAmount: TcxGridDBColumn;
    gvSalesLoggedIn: TcxGridDBColumn;
    gvFinalizedSales: TcxGridDBTableView;
    gvFinalizedSalesctJobID: TcxGridDBColumn;
    gvFinalizedSalesJobnum: TcxGridDBColumn;
    gvFinalizedSalesPart: TcxGridDBColumn;
    gvFinalizedSalesbidtype: TcxGridDBColumn;
    gvFinalizedSalesContractor: TcxGridDBColumn;
    gvFinalizedSalesJob_Name: TcxGridDBColumn;
    gvFinalizedSalesstreetadress: TcxGridDBColumn;
    gvFinalizedSalesteam: TcxGridDBColumn;
    gvFinalizedSalessales_initial: TcxGridDBColumn;
    gvFinalizedSalessite_ready_date: TcxGridDBColumn;
    gvFinalizedSalesnextfollowupdate: TcxGridDBColumn;
    gvFinalizedSalesLFBid: TcxGridDBColumn;
    gvFinalizedSalesbidsubmitted: TcxGridDBColumn;
    gvFinalizedSalesbidamount: TcxGridDBColumn;
    gvFinalizedSalescity: TcxGridDBColumn;
    gvFinalizedSalesLoggedIn: TcxGridDBColumn;
    gvFinalizedSalesbidcomments: TcxGridDBColumn;
    gvFinalizedSalesloggedinby: TcxGridDBColumn;
    gvFinalizedSalesfinalized_sales: TcxGridDBColumn;
    gvFinalizedSalesfinalized_Sales_Amount: TcxGridDBColumn;
    gvFinalizedSalesLF_Size_Final: TcxGridDBColumn;
    gvLostBidsSales: TcxGridDBTableView;
    gvLostBidsSalesctJobID: TcxGridDBColumn;
    gvLostBidsSalesJobnum: TcxGridDBColumn;
    gvLostBidsSalesPart: TcxGridDBColumn;
    gvLostBidsSalesbidtype: TcxGridDBColumn;
    gvLostBidsSalesContractor: TcxGridDBColumn;
    gvLostBidsSalesJob_Name: TcxGridDBColumn;
    gvLostBidsSalesstreetadress: TcxGridDBColumn;
    gvLostBidsSalesteam: TcxGridDBColumn;
    gvLostBidsSalessales_initial: TcxGridDBColumn;
    gvLostBidsSalesLFBid: TcxGridDBColumn;
    gvLostBidsSalesbidsubmitted: TcxGridDBColumn;
    gvLostBidsSalesbidamount: TcxGridDBColumn;
    gvLostBidsSalesbidresult: TcxGridDBColumn;
    gvLostBidsSalescity: TcxGridDBColumn;
    gvLostBidsSalesbidresultdate: TcxGridDBColumn;
    gvLostBidsSalesawardedto: TcxGridDBColumn;
    gvLostBidsSalesawardreason: TcxGridDBColumn;
    gvLostBidsSalescomments: TcxGridDBColumn;
    gvLostBidsSalesLoggedIn: TcxGridDBColumn;
    gvLostBidsSalesbidcomments: TcxGridDBColumn;
    gvLostBidsSalesloggedinby: TcxGridDBColumn;
    gvFinalizedSalesApproved_Sales: TcxGridDBColumn;
    gvFinalizedSalesSalesAmount: TcxGridDBColumn;
    gvFinalizedSalesLFSold: TcxGridDBColumn;
    gvFinalizedSalesgreenFolderLink: TcxGridDBColumn;
    gvAllHistory: TcxGridDBTableView;
    gvAllHistoryctJobID: TcxGridDBColumn;
    gvAllHistoryJobnum: TcxGridDBColumn;
    gvAllHistoryPart: TcxGridDBColumn;
    gvAllHistoryMarkets: TcxGridDBColumn;
    gvAllHistoryContractor: TcxGridDBColumn;
    gvAllHistoryJob_Name: TcxGridDBColumn;
    gvAllHistorystreetadress: TcxGridDBColumn;
    gvAllHistoryteam: TcxGridDBColumn;
    gvAllHistorysales_initial: TcxGridDBColumn;
    gvAllHistorysite_ready_date: TcxGridDBColumn;
    gvAllHistorynextfollowupdate: TcxGridDBColumn;
    gvAllHistoryLFBid: TcxGridDBColumn;
    gvAllHistorybidsubmitted: TcxGridDBColumn;
    gvAllHistorybidamount: TcxGridDBColumn;
    gvAllHistorybidresult: TcxGridDBColumn;
    gvAllHistorycity: TcxGridDBColumn;
    gvAllHistorybidresultdate: TcxGridDBColumn;
    gvAllHistoryawardedto: TcxGridDBColumn;
    gvAllHistoryawardreason: TcxGridDBColumn;
    gvAllHistoryapproved_sales: TcxGridDBColumn;
    gvAllHistoryLoggedIn: TcxGridDBColumn;
    gvAllHistoryfinalized_sales: TcxGridDBColumn;
    gvAllHistoryfinalized_Sales_Amount: TcxGridDBColumn;
    gvAllHistoryLF_Size_Final: TcxGridDBColumn;
    gvAllHistorysales_amount: TcxGridDBColumn;
    gvAllHistorylf_size: TcxGridDBColumn;
    gvAllHistorygreenFolderLink: TcxGridDBColumn;
    gvAllHistoryowner: TcxGridDBColumn;
    gvAllHistorylost_sales_date: TcxGridDBColumn;
    gvAllHistorygreen_Folder_Completed: TcxGridDBColumn;
    gvAllHistoryJobStage: TcxGridDBColumn;
    gvAllHistoryBidType: TcxGridDBColumn;
    imgLstFinalizedGrid: TcxImageList;
    procedure btnRefreshGridClick(Sender: TObject);
    procedure btnResetFiltersClick(Sender: TObject);
    procedure btnPrintGridClick(Sender: TObject);
    procedure btnPrintPreviewClick(Sender: TObject);
    procedure btnConfigureReportClick(Sender: TObject);
    procedure btnPageSetupClick(Sender: TObject);
    procedure btnCollapseGridClick(Sender: TObject);
    procedure btnExpandGridClick(Sender: TObject);
    procedure cxGrid1DBTableViewContractorHistoryDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1,
      ARecordIndex2, AItemIndex: Integer; const V1, V2: Variant;
      var Compare: Integer);
    procedure gvSalesCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure EditContractorForThisRecord1Click(Sender: TObject);
    procedure gvSalesMouseUp(Sender: TObject;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure btnForecastFormClick(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure gvBidsCellClick(
      Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure btnDataEntryClick(Sender: TObject);
    procedure gvBidsDblClick(
      Sender: TObject);
    procedure gvSalesDblClick(Sender: TObject);
    procedure gvSalesMouseDown(Sender: TObject;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure GroupThisColumnByDay1Click(Sender: TObject);
    procedure GroupThisColumnByWeek1Click(Sender: TObject);
    procedure GroupThisColumnByMonth1Click(Sender: TObject);
    procedure GroupThisColumnByYear1Click(Sender: TObject);
    procedure CopyColumn1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure mitmAboutClick(Sender: TObject);
    procedure gvBidsCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure gvFinalizedSalesDblClick(Sender: TObject);
    procedure gvLostBidsSalesDblClick(Sender: TObject);
    procedure gvFinalizedSalesgreenFolderLinkGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvFinalizedSalesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvAllHistoryJobStageCustomDrawHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure gvAllHistoryJobStageGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure gvAllHistoryEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvAllHistoryDblClick(Sender: TObject);
  private
    { Private declarations }
    HitColumn: Integer;
  public
    { Public declarations }
    sContractor, sJobID, sGrid: String;
  end;

var
  frmContractorHistory: TfrmContractorHistory;

implementation

{$R *.dfm}

uses
  ufrmChangeSelectedRecordSpelling, ufrmLeadsDataEntry, ufrmChangeLog,
  ufrmSalesForm, udmContacts, udmLeads, uGridOperations, ufrmLeads,
  uHandleQuotes;


procedure TfrmContractorHistory.FormCreate(Sender: TObject);
var
  I: Integer;
  bOpenDocMgt: Boolean;
begin
  FormRev:= '1.2b';
  inherited;

  AppLog.Msg := '  ENTER frmContractorHistory.FormCreate('+TComponent(Sender).Name+')';
  WindowState:= wsMaximized;
  bOpenDocMgt := False;

  with cxGrid1 do begin
    for I := 0 to ViewCount - 1 do
      SaveGridToRegistry(TcxCustomGridTableView(Views[I]));
  end;
  AppLog.Msg := '    Saved gridviews to registry';
  
  with dmLeads do begin
    if dbDocManagement.Connected = False then begin
      AppLog.Msg := '    Opening non-active database: dbDocManagement';
      dbDocManagement.Open;
      bOpenDocMgt := True;
    end;
    if not tblSvcDefaults.Active then begin
      AppLog.Msg := '    Opening non-active table: tblSvcDefaults';
      tblSvcDefaults.Open;
      AppLog.Msg := '    Opened non-active table: tblSvcDefaults';
    end;
    with TcxHyperLinkEditProperties(gvFinalizedSalesGreenFolderLink.Properties) do begin
      Prefix:= tblSvcDefaults.FieldByName('RootFolder').AsString;
      if Prefix[Length(Prefix)] <> '\' then
        Prefix:= Prefix + '\';
      UsePrefix:= upAlways;
      ReadOnly:= True;
      SingleClick:= True;
    end;
    AppLog.Msg := '    Rootfolder Hyperlink properties set';
  end;
  if bOpenDocMgt then begin
    dmLeads.dbDocManagement.Close;
    AppLog.Msg := '    Closing previously opened dbDocManagement';
  end;

  // connect hyperlink objects to path prefix
//  TcxHyperLinkEditProperties(gvAllHistoryGreenFolderLink.Properties).prefix := dmLeads.sOldServer;
  AppLog.Msg := '  EXIT frmContractorHistory.FormCreate('+TComponent(Sender).Name+')';
end;



procedure TfrmContractorHistory.FormShow(Sender: TObject);
var i: Integer;
begin
  inherited;
  AppLog.Msg := '  ENTER frmContractorHistory.FormShow';
  self.Caption:= 'Contractor History  -  ' + sContractor;
  cxTabControl1Change(self);
  
  with btnRefreshGrid.GridLink do begin
    for I := 0 to ViewCount - 1 do
      SaveGridToRegistry(TcxCustomGridTableView(Views[I]));
  end;
  
//  with dmLeads.qryContractorHistory do begin
//    if Active then begin
//      sContractor:= FieldByName('Contractor').AsString;
      Self.Caption:= Self.Caption + '  -  ' + sContractor;
//    end;
//  end;    // with

  AppLog.Msg := '  EXIT frmContractoryHistory.FormShow';
end;



procedure TfrmContractorHistory.cxTabControl1Change(Sender: TObject);
var sSql: String;
begin
  inherited;

  AppLog.Msg := '  ENTER cxTabControl1Change('+TComponent(Sender).Name+')';
  with cxTabControl1 do begin
   // submitted bids
   if TabIndex = 0 then begin  
      AppLog.Msg := '    Showing non-Finalized (bids) history view';
      //btnDataEntry.Enabled:= True;
      Level1.GridView := gvBids;
      with dmLeads.qryContractorHistory do begin
        Close;
        SQL.Clear;
        sSql := 'Select ctJobID,Jobnum, Part, bidtype, Contractor, Job_Name, ' +
                'streetadress, city, team, sales_initial, site_ready_date, ' +
                'nextfollowupDate, LFBid, ' +
                'BidSubmitted, BidAmount, lf_size_final, lf_size, Sales_Amount, ' +
                'approved_sales, BidResult, BidResultDate, Awardedto, AwardReason, ' +
                 'LoggedIn, LoggedInBy FROM DataEntryView ' +
                'WHERE Contractor = ''' + HandleQuotes(sContractor) + ''' ';
        sSql := sSql + '  AND Approved_Sales IS NULL';
        sSql := sSql + '  AND Finalized_Sales IS NULL';
        sSql := sSql + '  AND BidResultDate IS NULL';

        sSql := sSql + '  AND saleslogclosed IS NULL';

        sSql := sSql + '  AND Lost_Bid_Date IS NULL';
        sSql := sSql + '  AND Lost_Sales_Date IS NULL';
        sSql := sSql + '  AND Lost_Finalized_Date IS NULL';
        sSql := sSql + '  AND BidSubmitted IS NOT NULL';
        sql.Add(sSql);
        Open;
      end;    // with
      btnExpandGrid.Click;
    end
  
    // Sales 
    else if (TabIndex = 1) OR (TabIndex = 4) then begin   
      //btnDataEntry.Enabled:= False;
      AppLog.Msg := '    Showing Sales history view';
      Level1.GridView := gvSales;
      with dmLeads.qryContractorHistory do begin
        Close;
        SQL.Clear;
        // sales view
        if TabIndex = 1 then begin
          SQL.Add('Select ctJobID, Jobnum, Part, Bidtype, Contractor, ' +
                  'Job_Name, streetadress, city, team, sales_initial, ' +
                  'site_ready_date, nextfollowupdate,  LFBid, bidsubmitted, ' +
                  'BidAmount, LF_Size_final, lf_size, Sales_Amount, approved_sales, loggedIn, '  +
                  'loggedInBy, BidResult, BidResultDate, Awardedto, AwardReason ' +
                  'FROM DataEntryView ' + 
                  'WHERE (Contractor = ''' + HandleQuotes(sContractor) + ''') ');
          Sql.Add('  AND (approved_Sales IS NOT NULL) ');
          Sql.Add('  AND (Finalized_Sales IS NULL) ');
          Sql.Add('  AND (lost_sales_date is NULL) ');
        end          
        //lost sale view... get negaTED RECORDS
        else if TabIndex = 4 then begin

          SQL.Add('Select ctJobID, Jobnum, Part, Bidtype, Contractor, ' +
                  'Job_Name, streetadress, city, team, sales_initial, ' +
                  'site_ready_date, nextfollowupdate,  LFBid, bidsubmitted, ' +
                  'BidAmount, LF_Size_final, lf_size, Sales_Amount, approved_sales, loggedIn, '  +
                  'loggedInBy, BidResult, BidResultDate, Awardedto, AwardReason ' +
                  'FROM DataEntryView ' + 
                  'WHERE (Contractor = ''' + HandleQuotes(sContractor) + ''') ');
          Sql.Add('  AND (approved_Sales IS NOT NULL) ');
          Sql.Add('  AND (Finalized_Sales IS NULL) ');
          Sql.Add('  AND (lost_sales_date is NOT NULL) ');
          SQL.Add(' UNION ALL ');
          SQL.Add('Select ctJobID, Jobnum, Part, Bidtype, Contractor, ' +
                  'Job_Name, streetadress, city, team, sales_initial, ' +
                  'site_ready_date, nextfollowupdate,  -LFBid, bidsubmitted, ' +
                  '-BidAmount, -LF_Size_final, -lf_size, -Sales_Amount, approved_sales, loggedIn, '  +
                  'loggedInBy, BidResult, BidResultDate, Awardedto, AwardReason ' +
                  'FROM DataEntryView ' + 
                  'WHERE (Contractor = ''' + HandleQuotes(sContractor) + ''') ');
          Sql.Add('  AND (approved_Sales IS NOT NULL) ');
          Sql.Add('  AND (Finalized_Sales IS NULL) ');
          Sql.Add('  AND (lost_sales_date is NOT NULL) ');
        end;
        Open;
      end;    // with
      btnExpandGrid.Click;
    end
    
    // Finalized sales
    else if TabIndex = 2 then begin
      AppLog.Msg := '    Showing Finalized (sales) history view';
      Level1.GridView := gvFinalizedSales;      
      with dmLeads.qryContractorHistory do begin
        Close;
        SQL.Clear;
        sSQL := 'Select ctJobID, Jobnum, Part, Bidtype, Contractor, ' +
                'Job_Name, streetadress, city, team, sales_initial, ' +
                'site_ready_date, nextfollowupdate,  LFBid, bidsubmitted, ' +
                'BidAmount, LF_Size_final, lf_size, Sales_Amount, approved_sales, loggedIn, '  +
                'loggedInBy, BidResult, BidResultDate, Awardedto, AwardReason, ' +
                'finalized_sales, finalized_sales_amount, lost_finalized_date, GreenFolderLink ' +
                'FROM DataEntryView ' + 
                'WHERE (Contractor = ''' + HandleQuotes(sContractor) + ''') ';
        sSql := sSql + '  AND (lost_finalized_date IS NULL) ';                
        sSql := sSql + '  AND (Finalized_Sales IS NOT NULL) ';
        Sql.Add(sSql);
        Open;
      end;    // with    gvFinalizedSales
    end

    // lost bids/sales
    else if TabIndex = 3 then begin
      AppLog.Msg := '    Showing lost bid/sales history view';
      Level1.GridView := gvLostBidsSales;
      with dmLeads.qryContractorHistory do begin
        Close;
        SQL.Clear;
        sSql := 'Select ctJobID, Jobnum, Part, Bidtype, Contractor, ' +
          'Job_Name, streetadress, city, team, sales_initial, ' +
          'site_ready_date, nextfollowupdate,  LFBid, bidsubmitted, ' +
          'BidAmount, LF_Size_final, Sales_Amount, ' +
          'approved_sales, BidResult, BidResultDate, Awardedto, AwardReason, ' +
          'LoggedIn, LoggedInBy ' +
          'FROM DataEntryView ' +
          'WHERE (Contractor = ''' + HandleQuotes(sContractor) + '''  AND bidresultdate IS NOT NULL) OR ' +
          '(Contractor = ''' + HandleQuotes(sContractor) + '''  AND lost_sales_date IS NOT NULL) OR ' +
          '(Contractor = ''' + HandleQuotes(sContractor) + '''  AND lost_finalized_date IS NOT NULL) ';
        SQL.Add(sSql);
        Open;
      end;    // with
      btnCollapseGrid.Click;
    end

    // all history
    else if TabIndex = 5 then begin
      AppLog.Msg := '    Showing all history view';
      Level1.GridView := gvAllHistory;
      with dmLeads.qryContractorHistory do begin
        Close;
        SQL.Clear;
        // bids
        sSql :=  // pre-bid
           'SELECT ctJobID, Jobnum, Part, bidtype, Contractor, Job_Name, streetadress, team, ' +
           'sales_initial, site_ready_date, stage, nextfollowupdate, bidlogtype, number_of_units, LFBid, ' +
           'bidsubmitted, bidamount, revisedbid, revisedbidamount, bidresult,city, owner, ' +
           'bidresultdate, awardedto, awardreason, comments, approved_sales, saleslogclosed, ' +
           'LoggedIn, bidcomments, loggedinby, finalized_sales, finalized_Sales_Amount, LF_Size_Final, ' +
           'sales_amount, lf_size, greenFolderLink, lost_sales_date, green_Folder_Completed, 0 as JobStage ' +
           'FROM DataEntryView ' +
           'WHERE (Contractor = ''' + HandleQuotes(sContractor) + ''') AND ' +
           '(Bidsubmitted is null) and (approved_sales IS NULL) and (finalized_sales IS NULL) and ' +
           '(bidresultdate is null) and (saleslogclosed is null) and (lost_bid_date is null) and ' +
           '(Lost_sales_date IS NULL) and (Lost_finalized_date is null) ' +
           'UNION ALL ' +

           // bids
           'SELECT ctJobID, Jobnum, Part, bidtype, Contractor, Job_Name, streetadress, team, ' +
           'sales_initial, site_ready_date, stage, nextfollowupdate, bidlogtype, number_of_units, LFBid, ' +
           'bidsubmitted, bidamount, revisedbid, revisedbidamount, bidresult,city, owner, ' +
           'bidresultdate, awardedto, awardreason, comments, approved_sales, saleslogclosed, ' +
           'LoggedIn, bidcomments, loggedinby, finalized_sales, finalized_Sales_Amount, LF_Size_Final, ' +
           'sales_amount, lf_size, greenFolderLink, lost_sales_date, green_Folder_Completed, 1 as JobStage ' +
           'FROM DataEntryView ' +
           'WHERE (Contractor = ''' + HandleQuotes(sContractor) + ''') AND ' +
           '(Bidsubmitted is not null) and (approved_sales IS NULL) and (finalized_sales IS NULL) and ' +
           '(bidresultdate is null) and (saleslogclosed is null) and (lost_bid_date is null) and ' +
           '(Lost_sales_date IS NULL) and (Lost_finalized_date is null) ' +
           'UNION ALL ' +

           // sales NOT LOST
           'SELECT ctJobID, Jobnum, Part, bidtype, Contractor, Job_Name, streetadress, team,  ' +
           'sales_initial, site_ready_date, stage, nextfollowupdate, bidlogtype, number_of_units, LFBid, ' +
           'bidsubmitted, bidamount, revisedbid, revisedbidamount, bidresult,city, owner, ' +
           'bidresultdate, awardedto, awardreason, comments, approved_sales, saleslogclosed, ' +
           'LoggedIn, bidcomments, loggedinby, finalized_sales, finalized_Sales_Amount, LF_Size_Final, ' +
           'sales_amount, lf_size, greenFolderLink, lost_sales_date, green_Folder_Completed, 2 as JobStage ' +
           'FROM DataEntryView ' +
           'WHERE (Contractor = ''' + HandleQuotes(sContractor) + ''') AND ' +
           '(approved_sales IS NOT NULL) and (finalized_sales IS NULL) and ' +
           '(bidresultdate is null) and (saleslogclosed is null) and (lost_bid_date is null) and ' +
           '(Lost_sales_date IS NULL) and (Lost_finalized_date is null) '+
           'UNION ALL ' +
           // sales LOST
           'SELECT ctJobID, Jobnum, Part, bidtype, Contractor, Job_Name, streetadress, team,  ' +
           'sales_initial, site_ready_date, stage, nextfollowupdate, bidlogtype, number_of_units, LFBid, ' +
           'bidsubmitted, bidamount, revisedbid, revisedbidamount, bidresult,city, owner, ' +
           'bidresultdate, awardedto, awardreason, comments, approved_sales, saleslogclosed, ' +
           'LoggedIn, bidcomments, loggedinby, finalized_sales, finalized_Sales_Amount, LF_Size_Final, ' +
           'sales_amount, lf_size, greenFolderLink, lost_sales_date, green_Folder_Completed, 2 as JobStage ' +
           'FROM DataEntryView ' +
           'WHERE (Contractor = ''' + HandleQuotes(sContractor) + ''') AND ' +
//           '(approved_sales IS NOT NULL) and (finalized_sales IS NULL) and ' +
//           '(bidresultdate is null) and (saleslogclosed is null) and (lost_bid_date is null) and ' +
//           '(Lost_sales_date IS NOT NULL) and (Lost_finalized_date is null) '+
           '(approved_sales IS NOT NULL) and (finalized_sales IS NULL) and ' +
           '(bidresultdate is null) and (saleslogclosed is null) and (lost_bid_date is null) and ' +
           '(Lost_sales_date IS NOT NULL) and (Lost_finalized_date is null) ' +
           'UNION ALL ' +

           //finalized sales
           'SELECT ctJobID, Jobnum, Part, bidtype, Contractor, Job_Name, streetadress, team, ' +
           'sales_initial, site_ready_date, stage, nextfollowupdate, bidlogtype, number_of_units, LFBid, ' +
           'bidsubmitted, bidamount, revisedbid, revisedbidamount, bidresult,city, owner, ' +
           'bidresultdate, awardedto, awardreason, comments, approved_sales, saleslogclosed, ' +
           'LoggedIn, bidcomments, loggedinby, finalized_sales, finalized_Sales_Amount, LF_Size_Final, ' +
           'sales_amount, lf_size, greenFolderLink, lost_sales_date, green_Folder_Completed, 3 as JobStage ' +
           'FROM DataEntryView ' +
           'WHERE (Contractor = ''' + HandleQuotes(sContractor) + ''') AND ' +
           '(finalized_sales IS NOT NULL) and (lost_bid_date is null) and ' +
           '(Lost_sales_date IS NULL) and (Lost_finalized_date is null) ' +
           'UNION ALL ' +

           // lost bids
           'SELECT ctJobID, Jobnum, Part, bidtype, Contractor, Job_Name, streetadress, team, ' +
           'sales_initial, site_ready_date, stage, nextfollowupdate, bidlogtype, number_of_units, LFBid, ' +
           'bidsubmitted, bidamount, revisedbid, revisedbidamount, bidresult,city, owner, ' +
           'bidresultdate, awardedto, awardreason, comments, approved_sales, saleslogclosed, ' +
           'LoggedIn, bidcomments, loggedinby, finalized_sales, finalized_Sales_Amount, LF_Size_Final, ' +
           'sales_amount, lf_size, greenFolderLink, lost_sales_date, green_Folder_Completed, 4 as JobStage ' +
           'FROM DataEntryView ' +
           'WHERE (Contractor = ''' + HandleQuotes(sContractor) + '''  AND bidresultdate IS NOT NULL) OR ' +
           '(Contractor = ''' + HandleQuotes(sContractor) + '''  AND lost_sales_date IS NOT NULL) OR ' +
           '(Contractor = ''' + HandleQuotes(sContractor) + '''  AND lost_finalized_date IS NOT NULL) ' +
           'UNION ALL ' +
           // lost sales
           'SELECT ctJobID, Jobnum, Part, bidtype, Contractor, Job_Name, streetadress, team, ' +
           'sales_initial, site_ready_date, stage, nextfollowupdate, bidlogtype, number_of_units, -LFBid, ' +
           'bidsubmitted, -bidamount, revisedbid, -revisedbidamount, bidresult,city, owner, ' +
           'bidresultdate, awardedto, awardreason, comments, approved_sales, saleslogclosed, ' +
           'LoggedIn, bidcomments, loggedinby, finalized_sales, -finalized_Sales_Amount, -LF_Size_Final, ' +
           '-sales_amount, -lf_size, greenFolderLink, lost_sales_date, green_Folder_Completed, 5 as JobStage ' +
           'FROM DataEntryView ' +
           'WHERE (Contractor = ''' + HandleQuotes(sContractor) + ''') AND ' +
           '(approved_sales IS NOT NULL) and (finalized_sales IS NULL) and ' +
           '(bidresultdate is null) and (saleslogclosed is null) and (lost_bid_date is null) and ' +
           '(Lost_sales_date IS NOT NULL) and (Lost_finalized_date is null) ';
        SQL.Add(sSql);
        Open;
      end;    // with
      btnCollapseGridClick(Self);
    end;

  end;    // with


  AppLog.Msg := '  EXIT cxTabControl1Change('+TComponent(Sender).Name+')';
end;


  
(*******************************************************************************
Function: btnRefreshGridClick
  Refreshes the grid

Parameters:
  none

Returns:
  none

See Also:
*******************************************************************************)
procedure TfrmContractorHistory.btnRefreshGridClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor:= crHourGlass;
  //dmLeads.qryContractorHistory.Close;
  //dmLeads.qryContractorHistory.Open;
  //btnExpandGrid.Click;
  cxTabControl1Change(cxTabControl1);
  Screen.Cursor:= crArrow;
end;

(*******************************************************************************
Function: btnResetFiltersClick
  Clears any filters for the grid

Parameters:
  none

Returns:
  none

See Also:
*******************************************************************************)
procedure TfrmContractorHistory.btnResetFiltersClick(Sender: TObject);
begin
  inherited;
  LoadGridFromRegistry(TcxGridDBTableView(Level1.GridView));//, '\\pctshare\pcti$\Applications\File Streams\Leads\Contractor History');
  btnExpandGrid.Click;
end;

(*******************************************************************************
Function: btnPrintGridClick
  Prints the grid

Parameters:
  none

Returns:
  none

See Also:
  <btnConfigureReportClick>, <btnPageSetupClick>, <btnPrintPreviewClick>
*******************************************************************************)
procedure TfrmContractorHistory.btnPrintGridClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.Print(True,nil,nil);
end;

(*******************************************************************************
Function: btnPrintPreviewClick
  Shows the grid as it will be printed.

Parameters:
  none

Returns:
  none

See Also:
  <btnConfigureReportClick>, <btnPageSetupClick>, <btnPrintGridClick>
*******************************************************************************)
procedure TfrmContractorHistory.btnPrintPreviewClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.Preview(true, nil);
end;

(*******************************************************************************
Function: btnConfigureReportClick
  Calls built in report designer.  For customizing the look of the printed
  report

Parameters:
  none

Returns:
  none

See Also:
  <btnPrintPreviewClick>, <btnPageSetupClick>, <btnPrintGridClick>
*******************************************************************************)
procedure TfrmContractorHistory.btnConfigureReportClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.DesignReport(nil);
end;

(*******************************************************************************
Function: btnPageSetupClick
  Sets page defaults.  Paper size, margins, etc.

Parameters:
  none

Returns:
  none

See Also:
  <btnPrintPreviewClick>, <btnConfigureReportClick>, <btnPrintGridClick>
*******************************************************************************)
procedure TfrmContractorHistory.btnPageSetupClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.PageSetup(nil);
end;

(*******************************************************************************
Function: btnCollapseGridClick
  Collapses all groups on the grid.

Parameters:
  none

Returns:
  none

See Also:
  <btnExpandGridClick>
*******************************************************************************)
procedure TfrmContractorHistory.btnCollapseGridClick(Sender: TObject);
begin
  inherited;
  TcxGridDBTableView(Level1.GridView).ViewData.Collapse(true);
end;

(*******************************************************************************
Function: btnExpandGridClick
  Expands all groups on the grid.

Parameters:
  none

Returns:
  none

See Also:
  <btnCollapseGridClick>
*******************************************************************************)
procedure TfrmContractorHistory.btnExpandGridClick(Sender: TObject);
begin
  inherited;
  TcxGridDBTableView(Level1.GridView).ViewData.Expand(true);
end;

(*******************************************************************************
Function: cxGrid1DBTableViewContractorHistoryDataControllerCompare
  Used to sort date columns with a tag of 1 by year, instead of by individual
  date.  This way we can group all the data by year.

Parameters:
  none

Returns:
  none

See Also:
*******************************************************************************)
procedure TfrmContractorHistory.cxGrid1DBTableViewContractorHistoryDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
const
  SortValueA: array [Boolean] of Integer = (-1, 1);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
  View2Set: TcxGridDBTableView;
begin
  inherited;

  View2Set := TcxGridDBTableView(Level1.GridView);

  // group by month
  if (View2Set.Items[AItemIndex].Properties is TcxDateEditProperties) and
    (View2Set.Items[AItemIndex].Tag = 2) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (View2Set.Columns[AItemIndex].GroupIndex >= 0) then begin
    //DecodeDate(V1, AYear, AMonth1, ADay);
    //DecodeDate(V2, AYear, AMonth2, ADay);
    //Compare := AMonth1 - AMonth2;
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end 
  //group by year 
  else if (View2Set.Items[AItemIndex].Properties is TcxDateEditProperties) and
    (View2Set.Items[AItemIndex].Tag = 3) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (View2Set.Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);      
    Compare := AYear - AYear2;
  end 
  // group by week
  else if (View2Set.Items[AItemIndex].Properties is TcxDateEditProperties) and
    (View2Set.Items[AItemIndex].Tag = 1) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (View2Set.Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    //group records with the same week
    T := EndOfTheWeek(TDateTime(V1));
    V := EndOfTheWeek(TDateTime(V2));//WeekOfTheYear(V2));
    If T = V then
      Compare := 0
    else
    if T < V then
      Compare := -1
    else
    if T > V then
      Compare := 1;
  end 
  else
    if VarType(V1) = varNull then begin
      if VarType(V2) = varNull then
        Compare := 0
      else
        Compare := 1
      end 
      else if VarType(V2) = varNull then
        Compare := -1
      else
        Compare := VarCompare(V1, V2);
end;

(*******************************************************************************
Function: cxGrid1DBTableViewContractorHistoryCustomDrawGroupCell
  After data has been sorted by year, we draw the group header to reflect which
  year.

Parameters:
  none

Returns:
  none

See Also:
*******************************************************************************)
procedure TfrmContractorHistory.gvSalesCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
  View2Set: TcxGridDBTableView;
begin
  inherited;

  View2Set := TcxGridDBTableView(Level1.GridView);
  
//  if Level1.GridView = gvBids then
//    View2Set := gvBids 
//  else if Level1.GridView = gvSales then
//    View2Set := gvSales
//  else if Level1.GridView = gvFinalizedSales then
//    View2Set := gvFinalizedSales
//  else if Level1.GridView = gvLostBidsSales then
//    View2Set := gvLostBidsSales;
  
  for I := 0 to View2Set.ItemCount - 1 do    // Iterate
  begin
    if (Pos(View2Set.Items[I].Caption,AViewInfo.Text) = 1) and (View2Set.Items[I].Tag = 3) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end else
        AViewInfo.Text := 'Year: (BLANK) ';
    end 

    else if (Pos(View2Set.Items[I].Caption,AViewInfo.Text) = 1) and (View2Set.Items[I].Tag = 2) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        case AMonth of
          1: AViewInfo.Text := 'January';
          2: AViewInfo.Text := 'February';
          3: AViewInfo.Text := 'March';
          4: AViewInfo.Text := 'April';
          5: AViewInfo.Text := 'May';
          6: AViewInfo.Text := 'June';
          7: AViewInfo.Text := 'July';
          8: AViewInfo.Text := 'August';
          9: AViewInfo.Text := 'September';
          10: AViewInfo.Text := 'October';
          11: AViewInfo.Text := 'November';
          12: AViewInfo.Text := 'December';
        end;
        AViewInfo.Text:= AViewInfo.Text + ' ' + VarToStr(AYear);
      end;
    end

    else if (Pos(View2Set.Items[I].Caption,AViewInfo.Text) = 1) and (View2Set.Items[I].Tag = 1) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text:= 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end;
    end;
  end;    // for

end;

(*******************************************************************************
Function: EditContractorForThisRecord1Click
  Right-Click routine that calls frmChangeSelectedRecordSpelling with the
  selected record.

Parameters:
  none

Returns:
  none

See Also:
*******************************************************************************)
procedure TfrmContractorHistory.EditContractorForThisRecord1Click(
  Sender: TObject);
var
  RecordID: Integer;
  SelectedContractor, sID: String;
begin
  inherited;
  try
    if frmChangeSelectedRecordSpelling = nil then
      Application.CreateForm(TfrmChangeSelectedRecordSpelling, frmChangeSelectedRecordSpelling);
    if gvSales.Controller.SelectedRecordCount < 1 then
      exit;
    RecordID:= gvSales.Controller.SelectedRecords[0].RecordIndex;
    sID:= gvSales.DataController.GetValue(RecordID, gvSalesContractor.Index);
    SelectedContractor:= gvSales.DataController.GetValue(RecordID, gvSalesContractor.Index);
    frmChangeSelectedRecordSpelling.sSelectedID:= sID;
    frmChangeSelectedRecordSpelling.edtCurrentSpelling.Text:= SelectedContractor;
    frmChangeSelectedRecordSpelling.ShowModal;
    //view name change form.
    //cxGrid1DBTableView1.Columns[HitColumn].
    //frmChangeOrphanSpelling.edtCurrentSpelling.Text:= SelectedContractor;
    //frmChangeOrphanSpelling.ShowModal;
  finally
  	// free resources
    FreeAndNil(frmChangeSelectedRecordSpelling);
  end;  // try/finally

end;

(*******************************************************************************
Function: cxGrid1DBTableViewContractorHistoryMouseUp
  Checks to see if the mouse button clicked is a right click.  If so, and if the
  user is in Admin Mode, the right click menu JvPopupMenu1 will be shown.

Parameters:
  none

Returns:
  none

See Also:
*******************************************************************************)
procedure TfrmContractorHistory.gvSalesMouseUp(
  Sender: TObject; Button: TMouseButton; Shift: TShiftState; X,
  Y: Integer);
var
  CurrentPosition: TPoint;
begin
  inherited;
  if Button = mbRight then begin
    if {ParamStr(1) = 'AdminMode'} frmLeadsDataEntry.bUserIsAdmin then begin
      GetCursorPos(CurrentPosition);
      JvPopupMenu1.Popup(CurrentPosition.X, CurrentPosition.Y);
    end;
  end;
end;

procedure TfrmContractorHistory.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  dmLeads.qryDataEntryView.Close;
  //Hide;
  //self.Position:= poScreenCenter;
  //self.WindowState:= wsMaximized;
  
end;



procedure TfrmContractorHistory.btnForecastFormClick(Sender: TObject);
begin
  inherited;
  if frmLeadsDataEntry = nil then
    Application.CreateForm(TfrmLeadsDataEntry, frmLeadsDataEntry);

  try
    with frmLeadsDataEntry do begin
      frmLeads.bOpenForcastForm:= True;
      ShowForm(sContractor);
      frmLeads.bOpenForcastForm:= False;
      FreeAndNil(frmLeadsDataEntry);
    end;    // with
  except
    on e: Exception do
      MessageDlg('The Contractor Data Entry form is already open. ' + #10#13 +
                'Please open the forcast form from there.', mtWarning, [mbOK], 0);
  end;  // try/except 
end;


procedure TfrmContractorHistory.gvAllHistoryDblClick(Sender: TObject);
var
  RecordID: Integer;
  sTempJobNum,
  sTempPart,
  sTempJobID: String;
begin
  inherited;

  if gvAllHistory.Controller.SelectedRecordCount < 1 then
    exit;
  if frmSalesForm = nil then
    Application.CreateForm(TfrmSalesForm, frmSalesForm);

  RecordID    := gvAllHistory.Controller.SelectedRecords[0].RecordIndex;
  sTempJobNum := gvAllHistory.DataController.GetValue(RecordID, gvAllHistoryJobNum.Index);
  sTempPart   := gvAllHistory.DataController.GetValue(RecordID, gvAllHistoryPart.Index);
  sTempJobID  := gvAllHistory.DataController.GetValue(RecordID, gvAllHistoryctJobID.Index);
  with frmSalesForm do begin
    frmSalesForm.sPart    := sTempPart;
    frmSalesForm.sJobNum  := sTempJobNum;
    frmSalesForm.sJobID   := sTempJobID;
    frmSalesForm.sGrid    := 'HISTORY';
    frmSalesForm.ShowModal;
  end;    // with
  FreeAndNil(frmSalesForm);

end;

procedure TfrmContractorHistory.gvAllHistoryEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if AItem.Index <> gvAllHistoryGreenFolderLink.Index then
    AAllow := False;
end;

procedure TfrmContractorHistory.gvAllHistoryJobStageCustomDrawHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmContractorHistory.gvAllHistoryJobStageGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText = 'Job Stage : 0' then
    AText := 'Job Stage : Pre-Bid'
  else if AText = 'Job Stage : 1' then
    AText := 'Job Stage : Bids'
  else if AText = 'Job Stage : 2' then
    AText := 'Job Stage : Sales'
  else if AText = 'Job Stage : 3' then
    AText := 'Job Stage : Finalized'
  else if AText = 'Job Stage : 4' then
    AText := 'Job Stage : Lost Bids'
  else if AText = 'Job Stage : 5' then
    AText := 'Job Stage : Lost Sales'
end;

procedure TfrmContractorHistory.gvBidsCellClick(
  Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID: Integer;
  sTempPart,
  sTempJobNum,
  sTempJobID: String;
begin
  inherited;
  if AButton = mbRight then begin
    if ACellViewInfo.Item.Index  = gvBidsnextfollowupdate.Index then begin
      //cxGrid1DBTableViewSalesLognextfollowupdatePropertiesButtonClick(Sender,ACellViewInfo.Item.Index)
      iRecordID:= Sender.Controller.SelectedRecords[0].RecordIndex;
      if True then
      
      sTempPart   := Sender.DataController.GetValue(iRecordID, gvBidsPart.Index);
      sTempJobNum := Sender.DataController.GetValue(iRecordID, gvBidsJobNum.Index);
      sTempJobID  := Sender.DataController.GetValue(iRecordID, gvBidsID.Index);

      if frmSalesForm = nil then
        Application.CreateForm(TfrmSalesForm, frmSalesForm);

      with frmSalesForm do begin
      frmSalesForm.sPart    := sTempPart;
      frmSalesForm.sJobNum  := sTempJobNum;
      frmSalesForm.sJobID   := sTempJobID;
      frmSalesForm.sGrid    := 'HISTORY';
      frmSalesForm.ShowModal;
      end;    // with
      FreeAndNil(frmSalesForm);
    end;
  end;
end;



procedure TfrmContractorHistory.gvBidsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmContractorHistory.btnDataEntryClick(Sender: TObject);
begin
  inherited;
  gvBidsDblClick(self);
end;

procedure TfrmContractorHistory.gvBidsDblClick(
  Sender: TObject);
var
  RecordID: Integer;
  sTempJobNum,
  sTempPart,
  sTempJobID: String;
begin
  inherited;
  if frmSalesForm = nil then
    Application.CreateForm(TfrmSalesForm, frmSalesForm);

  if gvBids.Controller.SelectedRecordCount < 1 then
    exit;
  RecordID:= gvBids.Controller.SelectedRecords[0].RecordIndex;
  sTempJobNum:= gvBids.DataController.GetValue(RecordID, gvBidsJobNum.Index);
  sTempPart:= gvBids.DataController.GetValue(RecordID, gvBidsPart.Index);
  sTempJobID:= gvBids.DataController.GetValue(RecordID, gvBidsID.Index);
  with frmSalesForm do begin
    frmSalesForm.sPart    := sTempPart;
    frmSalesForm.sJobNum  := sTempJobNum;
    frmSalesForm.sJobID   := sTempJobID;
    frmSalesForm.sGrid    := 'HISTORY';
    frmSalesForm.ShowModal;
  end;    // with
  FreeAndNil(frmSalesForm);
end;

procedure TfrmContractorHistory.gvFinalizedSalesDblClick(Sender: TObject);
var
  RecordID: Integer;
  sTempJobNum,
  sTempPart,
  sTempJobID: String;
begin
  inherited;
  if frmSalesForm = nil then
    Application.CreateForm(TfrmSalesForm, frmSalesForm);

  if gvFinalizedSales.Controller.SelectedRecordCount < 1 then
    exit;
  RecordID:= gvFinalizedSales.Controller.SelectedRecords[0].RecordIndex;
  sTempJobNum:= gvFinalizedSales.DataController.GetValue(RecordID, gvFinalizedSalesJobNum.Index);
  sTempPart:= gvFinalizedSales.DataController.GetValue(RecordID, gvFinalizedSalesPart.Index);
  sTempJobID:= gvFinalizedSales.DataController.GetValue(RecordID, gvFinalizedSalesctJobID.Index);
  with frmSalesForm do begin
    frmSalesForm.sPart    := sTempPart;
    frmSalesForm.sJobNum  := sTempJobNum;
    frmSalesForm.sJobID   := sTempJobID;
    frmSalesForm.sGrid    := 'HISTORY';
    frmSalesForm.ShowModal;
  end;    // with
  FreeAndNil(frmSalesForm);
end;

procedure TfrmContractorHistory.gvFinalizedSalesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if gvFinalizedSales.Controller.FocusedColumn = gvFinalizedSalesGreenFolderLink then
    AAllow := True;  
end;

procedure TfrmContractorHistory.gvFinalizedSalesgreenFolderLinkGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  AText := ExtractFilename(AText);
end;

procedure TfrmContractorHistory.gvLostBidsSalesDblClick(Sender: TObject);
var
  RecordID: Integer;
  sTempJobNum,
  sTempPart,
  sTempJobID: String;
begin
  inherited;
  if frmSalesForm = nil then
    Application.CreateForm(TfrmSalesForm, frmSalesForm);

  if gvLostBidsSales.Controller.SelectedRecordCount < 1 then
    exit;
  RecordID    := gvLostBidsSales.Controller.SelectedRecords[0].RecordIndex;
  sTempJobNum := gvLostBidsSales.DataController.GetValue(RecordID, gvLostBidsSalesJobNum.Index);
  sTempPart   := gvLostBidsSales.DataController.GetValue(RecordID,   gvLostBidsSalesPart.Index);
  sTempJobID  := gvLostBidsSales.DataController.GetValue(RecordID,  gvLostBidsSalesctJobID.Index);
  with frmSalesForm do begin
    frmSalesForm.sPart    := sTempPart;
    frmSalesForm.sJobNum  := sTempJobNum;
    frmSalesForm.sJobID   := sTempJobID;
    frmSalesForm.sGrid    := 'HISTORY';
    frmSalesForm.ShowModal;
  end;    // with
  FreeAndNil(frmSalesForm);
end;

procedure TfrmContractorHistory.gvSalesDblClick(
  Sender: TObject);
var
  RecordID: Integer;
  sTempJobNum,
  sTempPart,
  sTempJobID: String;
begin
  inherited;
  if frmSalesForm = nil then
    Application.CreateForm(TfrmSalesForm, frmSalesForm);

  if gvSales.Controller.SelectedRecordCount < 1 then
    exit;
  RecordID    := gvSales.Controller.SelectedRecords[0].RecordIndex;
  sTempJobNum := gvSales.DataController.GetValue(RecordID, gvSalesJobNum.Index);
  sTempPart   := gvSales.DataController.GetValue(RecordID,   gvSalesPart.Index);
  sTempJobID  := gvSales.DataController.GetValue(RecordID,  gvSalesID.Index);
  with frmSalesForm do begin
    frmSalesForm.sPart    := sTempPart;
    frmSalesForm.sJobNum  := sTempJobNum;
    frmSalesForm.sJobID   := sTempJobID;
    frmSalesForm.sGrid    := 'HISTORY';
    frmSalesForm.ShowModal;
  end;    // with
  FreeAndNil(frmSalesForm);
end;

procedure TfrmContractorHistory.gvSalesMouseDown(
  Sender: TObject; Button: TMouseButton; Shift: TShiftState; X,
  Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  s: Integer;

begin
  inherited;
  if (Button = mbRight) And (ssCtrl in Shift) then begin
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
        popChangeSortingFormat.Popup(APoint.X,Apoint.Y)
      end;
    end
  end;
end;

procedure TfrmContractorHistory.GroupThisColumnByDay1Click(
  Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(Level1.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstFinalizedGrid.GetBitMap(0,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
//  imgLstFinalizedGrid.GetBitmap(CurrentView.Items[HitColumn].Tag,CurrentView.Columns[HitColumn].HeaderGlyph);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.DataController.Refresh;
  CurrentView.ViewData.Collapse(true);
  btnRefreshGrid.Click;
  FreeAndNil(Abmp);
end;

procedure TfrmContractorHistory.GroupThisColumnByWeek1Click(
  Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(Level1.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 1;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstFinalizedGrid.GetBitMap(1,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
//  imgLstFinalizedGrid.GetBitmap(CurrentView.Items[HitColumn].Tag,CurrentView.Columns[HitColumn].HeaderGlyph);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.DataController.Refresh;
  CurrentView.ViewData.Collapse(true);
  btnRefreshGrid.Click;
  FreeAndNil(Abmp);
end;

procedure TfrmContractorHistory.GroupThisColumnByMonth1Click(
  Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(Level1.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 2;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstFinalizedGrid.GetBitMap(2,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
//  imgLstFinalizedGrid.GetBitmap(CurrentView.Items[HitColumn].Tag,CurrentView.Columns[HitColumn].HeaderGlyph);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.DataController.Refresh;
  CurrentView.ViewData.Collapse(true);
  btnRefreshGrid.Click;
  FreeAndNil(Abmp);
end;

procedure TfrmContractorHistory.GroupThisColumnByYear1Click(
  Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(Level1.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 3;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstFinalizedGrid.GetBitMap(3,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
//  imgLstFinalizedGrid.GetBitmap(CurrentView.Items[HitColumn].Tag,CurrentView.Columns[HitColumn].HeaderGlyph);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.DataController.Refresh;
  CurrentView.ViewData.Collapse(true);
  btnRefreshGrid.Click;
  FreeAndNil(Abmp);
end;

procedure TfrmContractorHistory.CopyColumn1Click(Sender: TObject);
var
  NewColumn: TcxGridDBColumn;
  CurrentView: TcxGridDBTableView;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(Level1.GridView);
  //iColumnCounter:= cxGrid1DBTableView1.ItemCount;
  NewColumn:= CurrentView.CreateColumn;
  // iColumnCounter:= cxGrid1DBTableView1.ItemCount;
  //iColumnCounter:= cxGrid1DBTableView1.ColumnCount; //DEBUG
  NewColumn.Caption:= 'Copy of ' + CurrentView.Columns[HitColumn].Caption;
  NewColumn.DataBinding.FieldName:= CurrentView.Columns[HitColumn].DataBinding.FieldName;
  NewColumn.DataBinding.ValueType:= CurrentView.Columns[HitColumn].DataBinding.ValueType;
  //NewColumn.Properties:= cxGrid1DBTableView1.Columns[HitColumn].GetProperties;
  NewColumn.PropertiesClass:= CurrentView.Columns[HitColumn].PropertiesClass;
  NewColumn.Properties.Update(CurrentView.Columns[HitColumn].GetProperties);
end;



procedure TfrmContractorHistory.mitmAboutClick(Sender: TObject);
begin
  frmLeads.mitmAboutClick(Sender);
end;

end.
