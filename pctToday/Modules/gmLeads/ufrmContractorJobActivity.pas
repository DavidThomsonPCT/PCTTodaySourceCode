unit ufrmContractorJobActivity;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, uPCTSecureForm, Vcl.ExtCtrls, Vcl.Menus,
  JvMenus, JvComponentBase, JvSystemPopup, Vcl.ComCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges, System.StrUtils,
  cxDataControllerConditionalFormattingRulesManagerDialog, Data.DB, cxDBData,
  cxTextEdit, cxCalendar, cxCurrencyEdit, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton,
  Vcl.ToolWin, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, cxPC, Vcl.StdCtrls,
  uGridOperations, Data.Win.ADODB, cxDBLookupComboBox, dxScrollbarAnnotations,
  dxBarBuiltInMenu, dxUIAClasses;

type
  TfrmContractorJobActivity = class(TForm)
    GroupBox2: TGroupBox;
    cxTabControl1: TcxTabControl;
    grdActivities: TcxGrid;
    tvActivities: TcxGridDBTableView;
    tvActivitiesJobStage: TcxGridDBColumn;
    tvActivitiesctjobid: TcxGridDBColumn;
    tvActivitiesJobNum: TcxGridDBColumn;
    tvActivitiesPart: TcxGridDBColumn;
    tvActivitiesbidtype: TcxGridDBColumn;
    tvActivitiesSales_Initial: TcxGridDBColumn;
    tvActivitiesJob_Name: TcxGridDBColumn;
    tvActivitiesJob_Location: TcxGridDBColumn;
    tvActivitiesCustomer_Expected_Delivery: TcxGridDBColumn;
    tvActivitiesnextfollowupdate: TcxGridDBColumn;
    tvActivitiesbidsubmitted: TcxGridDBColumn;
    tvActivitiesbidamount: TcxGridDBColumn;
    tvActivitiesLFbid: TcxGridDBColumn;
    tvActivitiesApproved_Sales: TcxGridDBColumn;
    tvActivitiesSales_Amount: TcxGridDBColumn;
    tvActivitiesLF_SIZE: TcxGridDBColumn;
    tvActivitiesFinalized_Sales: TcxGridDBColumn;
    tvActivitiesFinalized_Sales_Amount: TcxGridDBColumn;
    tvActivitiesLF_Size_Final: TcxGridDBColumn;
    tvActivitiesbidresultdate: TcxGridDBColumn;
    tvActivitiesLost_Sales_Date: TcxGridDBColumn;
    lvActivities: TcxGridLevel;
    ToolBar2: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetFilters: TPCTResetGrid;
    Separator1: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton4: TToolButton;
    tvActivitiesbidresult: TcxGridDBColumn;
    tvActivitiesawardedto: TcxGridDBColumn;
    tvActivitiesawardreason: TcxGridDBColumn;
    tvActivitiesClose_Detail_ID: TcxGridDBColumn;
    tvActivitiesContractor: TcxGridDBColumn;
    tvActivitiesDesigner: TcxGridDBColumn;
    tvActivitiesArchitect: TcxGridDBColumn;
    tvActivitiesProductLine: TcxGridDBColumn;
    tvActivitiesCommitted_Delivery_Date: TcxGridDBColumn;
    tvActivitiesShipped: TcxGridDBColumn;
    qryActivities: TADODataSet;
    dsActivities: TDataSource;
    tvActivitiesNewStage: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure tvActivitiesDblClick(Sender: TObject);
    procedure tvActivitiesProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    FViewName, FAsBusiness: String;
    FProductLine: String;
    FUserID: String;
    procedure SetAsBusiness(const Value: String);
    procedure SetProductLine(const Value: String);
    procedure SetUserID(const Value: String);
    { Private declarations }

  public
    { Public declarations }
    iContractorID : integer;
    property AsBusiness: String read FAsBusiness write SetAsBusiness;
    property ProductLine: String read FProductLine write SetProductLine;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmContractorJobActivity: TfrmContractorJobActivity;

implementation

uses udmLeads, ufrmProductLines, ugasBinder;

{$R *.dfm}

procedure TfrmContractorJobActivity.cxTabControl1Change(Sender: TObject);
var
  sThreeYears : String;
  SQLBusinessID : String;
begin
//   inherited;
  Screen.Cursor := crSQLWait;
  sThreeYears := DateTimeToStr(Date - 1095);

  SQLBusinessID := 'ContractorID';
  if ContainsText(FAsBusiness,'Designer') then SQLBusinessID := 'DesignerID';
  if ContainsText(FAsBusiness,'Architect') then SQLBusinessID := 'ArchitectID';
  if ContainsText(FAsBusiness,'Contractor') then SQLBusinessID := 'ContractorID';

  with cxTabControl1 do
  begin
    {$region ' Tab 0 Open Activities'}
    if TabIndex = 0 then
    begin
      qryActivities.Close;
      qryActivities.CommandText := '';
      {$region 'Product Lines'}
      qryActivities.CommandText :=

        'DECLARE @BUSINESSID INT = ' + IntToStr(iContractorID) +
        ' '+
        'SELECT ACT.* '+
        '  ,CASE WHEN ACT.Stage IN (''08 - Job Complete'',''07 - Delivered'',''08 - Install Start'') THEN ''07 - Shipped'' ELSE ACT.Stage END AS NewStage '+
        'FROM '+
        '  (SELECT JobStage AS Stage '+
        '	,Contractor '+
        '	,Designer '+
        '	,Architect '+
        '	,ctjobid AS JobID '+
        '	,JobNum '+
        '	,Part '+
        '	,Job_Name '+
        '	,Job_Location '+
        '	,Sales_Initial AS SalesRep '+
        '	,Sales_Class '+
        '	,Customer_Expected_Delivery '+
        '	,Site_Ready_Date '+
        '	,nextfollowupdate AS NextFollowUpDate '+
        '	,bidsubmitted AS Bid_Date '+
        '	,bidamount AS Bid_Amount '+
        '	,LFbid '+
        '	,Approved_Sales AS Sold_Date '+
        '	,Sales_Amount AS Sold_Amount '+
        '	,LF_SIZE '+
        '	,Finalized_Sales AS Finalized_Date '+
        '	,Finalized_Sales_Amount AS Finalized_Amount '+
        '	,LF_Size_Final '+
        '	,bidtype AS BidType '+
        '	,bidresultdate AS Lost_Bid_Date '+
        '	,Lost_Sales_Date AS Lost_Sale_Date '+
        '	,bidresult AS Lost_Bid_Reason '+
        '	,BidCloseDetail.Detail AS Lost_Bid_Detail '+
        '	,Awardedto AS Lost_Bid_Awarded_To '+
        '	,AwardReason AS Lost_Bid_Comments '+
        '	,''Cabinets'' AS ProductLine '+
        '	,Committed_Delivery_Date '+
        '	,Shipped '+
        'FROM '+FViewName + ' SV '+
        '	LEFT OUTER JOIN BidCloseDetail ON BidCloseDetail.ID = close_detail_ID '+
//        'WHERE BusinessID = @BUSINESSID '+
        ' WHERE ContractorID = @BUSINESSID OR DesignerID = @BUSINESSID OR ArchitectID = @BUSINESSID '+
        '	AND (Lost_Sales_Date IS NULL) '+
        '	AND (BidResultDate IS NULL) '+
        '	AND (Sales_Class <> ''CC'') '+
        '	AND (JobStage IN (''01 - Qualified'',''02 - Bid'',''03 - Sold'')) '+
        ' '+
        'UNION ALL '+
        ' '+
        'SELECT  '+
        '	 APS.ApplianceStage '+
        '	,CONT.Name AS Contractor '+
        '	,DESN.Name AS Designer '+
        '	,ARCH.Name AS Architect '+
        '	,AJ.JobID '+
        '	,JD.JobNum '+
        '	,JD.Part '+
        '	,JD.Job_Name '+
        '	,JD.Job_Location '+
        '	,AJ.SalesRep '+
        '	,NULL AS Sales_Class '+
        '	,AJ.DeliveryInstall_Scheduled AS Customer_Expected_Delivery '+
        '	,JD.Site_Ready_Date '+
        '	,nextfollowupdate '+
        '	,AJ.BidSent_Date AS Bid_Date '+
        '	,AJ.BidSent_Amount AS Bid_Amount '+
        '	,NULL '+
        '	,AJ.Sold_Date '+
        '	,AJ.Sold_Amount '+
        '	,NULL  '+
        '	,AJ.Finalized_Date '+
        '	,AJ.Finalized_Amount '+
        '	,NULL '+
        '	,NULL '+
        '	,AJ.LostBid_Date '+
        '	,AJ.LostSale_Date '+
        '	,AJ.LostBid_Reason '+
        '	,AJ.LostBid_Detail '+
        '	,AJ.LostBid_AwardedTo '+
        '	,AJ.LostBid_Comments '+
        '	,''Appliance'' AS ProductLine '+
        '	,JD.Committed_Delivery_Date '+
        '	,JD.Shipped '+
        'FROM dbo.Contractor AS C '+
        '	INNER JOIN dbo.PCJobData AS JD ON JD.ContractorID = C.ID '+
        '	INNER JOIN dbo.customteamlog CTL ON CTL.jobnum = JD.ID '+
        '	INNER JOIN Appliance_Jobs AJ ON AJ.JobID = JD.ID '+
        '	INNER JOIN vApplianceStage APS ON APS.App_Job_ID = AJ.App_Job_ID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor) AS CONT ON CONT.ID = JD.ContractorID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor AS Contractor_2) AS DESN ON DESN.ID = JD.DesignerID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor AS Contractor_1) AS ARCH ON ARCH.ID = JD.ArchitectID '+
        'WHERE JD.'+SQLBusinessID+' = @BUSINESSID '+
        '	AND ApplianceStage IN (''01 - Qualified'', ''02 - Bid'', ''03 - Sold'') '+
        ' '+
        'UNION ALL '+
        ' '+
        'SELECT  '+
        '	 CTS.CounterTopStage '+
        '	,CONT.Name AS Contractor '+
        '	,DESN.Name AS Designer '+
        '	,ARCH.Name AS Architect '+
        '	,CJ.JobID '+
        '	,JD.JobNum '+
        '	,JD.Part '+
        '	,JD.Job_Name '+
        '	,JD.Job_Location '+
        '	,CJ.SalesRep '+
        '	,NULL AS Sales_Class '+
        '	,CJ.DeliveryInstall_Scheduled AS Customer_Expected_Delivery '+
        '	,JD.Site_Ready_Date '+
        '	,nextfollowupdate '+
        '	,CJ.BidSent_Date AS Bid_Date '+
        '	,CJ.BidSent_Amount AS Bid_Amount '+
        '	,NULL '+
        '	,CJ.Sold_Date '+
        '	,CJ.Sold_Amount '+
        '	,NULL  '+
        '	,CJ.Finalized_Date '+
        '	,CJ.Finalized_Amount '+
        '	,NULL '+
        '	,NULL '+
        '	,CJ.LostBid_Date '+
        '	,CJ.LostSale_Date '+
        '	,CJ.LostBid_Reason '+
        '	,CJ.LostBid_Detail '+
        '	,CJ.LostBid_AwardedTo '+
        '	,CJ.LostBid_Comments '+
        '	,''Solid Surface'' AS ProductLine '+
        '	,JD.Committed_Delivery_Date '+
        '	,JD.Shipped '+
        'FROM dbo.Contractor AS C '+
        '	INNER JOIN dbo.PCJobData AS JD ON JD.ContractorID = C.ID '+
        '	INNER JOIN dbo.customteamlog CTL ON CTL.jobnum = JD.ID '+
        '	INNER JOIN CounterTop_Jobs CJ ON CJ.JobID = JD.ID '+
        '	INNER JOIN vCounterTopStage CTS ON CTS.ID = CJ.ID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor) AS CONT ON CONT.ID = JD.ContractorID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor AS Contractor_2) AS DESN ON DESN.ID = JD.DesignerID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor AS Contractor_1) AS ARCH ON ARCH.ID = JD.ArchitectID '+
        'WHERE JD.'+SQLBusinessID+' = @BUSINESSID '+
        '	AND CounterTopStage IN (''01 - Qualified'', ''02 - Bid'', ''03 - Sold'') ' +
        ' '+
        'UNION ALL '+
        ' '+
        'SELECT  '+
        '	 CTS.TileStage '+
        '	,CONT.Name AS Contractor '+
        '	,DESN.Name AS Designer '+
        '	,ARCH.Name AS Architect '+
        '	,CJ.JobID '+
        '	,JD.JobNum '+
        '	,JD.Part '+
        '	,JD.Job_Name '+
        '	,JD.Job_Location '+
        '	,CJ.SalesRep '+
        '	,NULL AS Sales_Class '+
        '	,CJ.DeliveryInstall_Scheduled AS Customer_Expected_Delivery '+
        '	,JD.Site_Ready_Date '+
        '	,nextfollowupdate '+
        '	,CJ.BidSent_Date AS Bid_Date '+
        '	,CJ.BidSent_Amount AS Bid_Amount '+
        '	,NULL '+
        '	,CJ.Sold_Date '+
        '	,CJ.Sold_Amount '+
        '	,NULL  '+
        '	,CJ.Finalized_Date '+
        '	,CJ.Finalized_Amount '+
        '	,NULL '+
        '	,NULL '+
        '	,CJ.LostBid_Date '+
        '	,CJ.LostSale_Date '+
        '	,CJ.LostBid_Reason '+
        '	,CJ.LostBid_Detail '+
        '	,CJ.LostBid_AwardedTo '+
        '	,CJ.LostBid_Comments '+
        '	,''Tile'' AS ProductLine '+
        '	,JD.Committed_Delivery_Date '+
        '	,JD.Shipped '+
        'FROM dbo.Contractor AS C '+
        '	INNER JOIN dbo.PCJobData AS JD ON JD.ContractorID = C.ID '+
        '	INNER JOIN dbo.customteamlog CTL ON CTL.jobnum = JD.ID '+
        '	INNER JOIN Tile_Jobs CJ ON CJ.JobID = JD.ID '+
        '	INNER JOIN vTileStage CTS ON CTS.ID = CJ.ID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor) AS CONT ON CONT.ID = JD.ContractorID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor AS Contractor_2) AS DESN ON DESN.ID = JD.DesignerID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor AS Contractor_1) AS ARCH ON ARCH.ID = JD.ArchitectID '+
        'WHERE JD.'+SQLBusinessID+' = @BUSINESSID '+
        '	AND TileStage IN (''01 - Qualified'', ''02 - Bid'', ''03 - Sold'') '+
        ' '+
        'UNION ALL '+
        ' '+
        'SELECT  '+
        '	 CTS.WoodStage '+
        '	,CONT.Name AS Contractor '+
        '	,DESN.Name AS Designer '+
        '	,ARCH.Name AS Architect '+
        '	,CJ.JobID '+
        '	,JD.JobNum '+
        '	,JD.Part '+
        '	,JD.Job_Name '+
        '	,JD.Job_Location '+
        '	,CJ.SalesRep '+
        '	,NULL AS Sales_Class '+
        '	,CJ.DeliveryInstall_Scheduled AS Customer_Expected_Delivery '+
        '	,JD.Site_Ready_Date '+
        '	,nextfollowupdate '+
        '	,CJ.BidSent_Date AS Bid_Date '+
        '	,CJ.BidSent_Amount AS Bid_Amount '+
        '	,NULL '+
        '	,CJ.Sold_Date '+
        '	,CJ.Sold_Amount '+
        '	,NULL  '+
        '	,CJ.Finalized_Date '+
        '	,CJ.Finalized_Amount '+
        '	,NULL '+
        '	,NULL '+
        '	,CJ.LostBid_Date '+
        '	,CJ.LostSale_Date '+
        '	,CJ.LostBid_Reason '+
        '	,CJ.LostBid_Detail '+
        '	,CJ.LostBid_AwardedTo '+
        '	,CJ.LostBid_Comments '+
        '	,''Wood'' AS ProductLine '+
        '	,JD.Committed_Delivery_Date '+
        '	,JD.Shipped '+
        'FROM dbo.Contractor AS C '+
        '	INNER JOIN dbo.PCJobData AS JD ON JD.ContractorID = C.ID '+
        '	INNER JOIN dbo.customteamlog CTL ON CTL.jobnum = JD.ID '+
        '	INNER JOIN Wood_Jobs CJ ON CJ.JobID = JD.ID '+
        '	INNER JOIN vWoodStage CTS ON CTS.ID = CJ.ID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor) AS CONT ON CONT.ID = JD.ContractorID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor AS Contractor_2) AS DESN ON DESN.ID = JD.DesignerID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor AS Contractor_1) AS ARCH ON ARCH.ID = JD.ArchitectID '+
        'WHERE JD.'+SQLBusinessID+' = @BUSINESSID '+
        '	AND WoodStage IN (''01 - Qualified'', ''02 - Bid'', ''03 - Sold'') '+
        ' '+
        'UNION ALL '+
        ' '+
        'SELECT  '+
        '	 CTS.CarpetStage '+
        '	,CONT.Name AS Contractor '+
        '	,DESN.Name AS Designer '+
        '	,ARCH.Name AS Architect '+
        '	,CJ.JobID '+
        '	,JD.JobNum '+
        '	,JD.Part '+
        '	,JD.Job_Name '+
        '	,JD.Job_Location '+
        '	,CJ.SalesRep '+
        '	,NULL AS Sales_Class '+
        '	,CJ.DeliveryInstall_Scheduled AS Customer_Expected_Delivery '+
        '	,JD.Site_Ready_Date '+
        '	,nextfollowupdate '+
        '	,CJ.BidSent_Date AS Bid_Date '+
        '	,CJ.BidSent_Amount AS Bid_Amount '+
        '	,NULL '+
        '	,CJ.Sold_Date '+
        '	,CJ.Sold_Amount '+
        '	,NULL  '+
        '	,CJ.Finalized_Date '+
        '	,CJ.Finalized_Amount '+
        '	,NULL '+
        '	,NULL '+
        '	,CJ.LostBid_Date '+
        '	,CJ.LostSale_Date '+
        '	,CJ.LostBid_Reason '+
        '	,CJ.LostBid_Detail '+
        '	,CJ.LostBid_AwardedTo '+
        '	,CJ.LostBid_Comments '+
        '	,''Carpet'' AS ProductLine '+
        '	,JD.Committed_Delivery_Date '+
        '	,JD.Shipped '+
        'FROM dbo.Contractor AS C '+
        '	INNER JOIN dbo.PCJobData AS JD ON JD.ContractorID = C.ID '+
        '	INNER JOIN dbo.customteamlog CTL ON CTL.jobnum = JD.ID '+
        '	INNER JOIN Carpet_Jobs CJ ON CJ.JobID = JD.ID '+
        '	INNER JOIN vCarpetStage CTS ON CTS.ID = CJ.ID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor) AS CONT ON CONT.ID = JD.ContractorID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor AS Contractor_2) AS DESN ON DESN.ID = JD.DesignerID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor AS Contractor_1) AS ARCH ON ARCH.ID = JD.ArchitectID '+
        'WHERE JD.'+SQLBusinessID+' = @BUSINESSID '+
        '	AND CarpetStage IN (''01 - Qualified'', ''02 - Bid'', ''03 - Sold'') '+
        ' '+
        'UNION ALL '+
        ' '+
        'SELECT  '+
        '	 CTS.DesignStage '+
        '	,CONT.Name AS Contractor '+
        '	,DESN.Name AS Designer '+
        '	,ARCH.Name AS Architect '+
        '	,CJ.JobID '+
        '	,JD.JobNum '+
        '	,JD.Part '+
        '	,JD.Job_Name '+
        '	,JD.Job_Location '+
        '	,CJ.SalesRep '+
        '	,NULL AS Sales_Class '+
        '	,CJ.DeliveryInstall_Scheduled AS Customer_Expected_Delivery '+
        '	,JD.Site_Ready_Date '+
        '	,nextfollowupdate '+
        '	,CJ.BidSent_Date AS Bid_Date '+
        '	,CJ.BidSent_Amount AS Bid_Amount '+
        '	,NULL '+
        '	,CJ.Sold_Date '+
        '	,CJ.Sold_Amount '+
        '	,NULL  '+
        '	,CJ.Finalized_Date '+
        '	,CJ.Finalized_Amount '+
        '	,NULL '+
        '	,NULL '+
        '	,CJ.LostBid_Date '+
        '	,CJ.LostSale_Date '+
        '	,CJ.LostBid_Reason '+
        '	,CJ.LostBid_Detail '+
        '	,CJ.LostBid_AwardedTo '+
        '	,CJ.LostBid_Comments '+
        '	,''Design Service'' AS ProductLine '+
        '	,JD.Committed_Delivery_Date '+
        '	,JD.Shipped '+
        'FROM dbo.Contractor AS C '+
        '	INNER JOIN dbo.PCJobData AS JD ON JD.ContractorID = C.ID '+
        '	INNER JOIN dbo.customteamlog CTL ON CTL.jobnum = JD.ID '+
        '	INNER JOIN Design_Jobs CJ ON CJ.JobID = JD.ID '+
        '	INNER JOIN vDesignStage CTS ON CTS.ID = CJ.ID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor) AS CONT ON CONT.ID = JD.ContractorID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor AS Contractor_2) AS DESN ON DESN.ID = JD.DesignerID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor AS Contractor_1) AS ARCH ON ARCH.ID = JD.ArchitectID '+
        'WHERE JD.'+SQLBusinessID+' = @BUSINESSID '+
        '	AND DesignStage IN (''01 - Qualified'', ''02 - Bid'', ''03 - Sold'') '+
        ' '+
        'UNION ALL '+
        ' '+
        'SELECT  '+
        '	 CTS.WindowStage '+
        '	,CONT.Name AS Contractor '+
        '	,DESN.Name AS Designer '+
        '	,ARCH.Name AS Architect '+
        '	,CJ.JobID '+
        '	,JD.JobNum '+
        '	,JD.Part '+
        '	,JD.Job_Name '+
        '	,JD.Job_Location '+
        '	,CJ.SalesRep '+
        '	,NULL AS Sales_Class '+
        '	,CJ.DeliveryInstall_Scheduled AS Customer_Expected_Delivery '+
        '	,JD.Site_Ready_Date '+
        '	,nextfollowupdate '+
        '	,CJ.BidSent_Date AS Bid_Date '+
        '	,CJ.BidSent_Amount AS Bid_Amount '+
        '	,NULL '+
        '	,CJ.Sold_Date '+
        '	,CJ.Sold_Amount '+
        '	,NULL  '+
        '	,CJ.Finalized_Date '+
        '	,CJ.Finalized_Amount '+
        '	,NULL '+
        '	,NULL '+
        '	,CJ.LostBid_Date '+
        '	,CJ.LostSale_Date '+
        '	,CJ.LostBid_Reason '+
        '	,CJ.LostBid_Detail '+
        '	,CJ.LostBid_AwardedTo '+
        '	,CJ.LostBid_Comments '+
        '	,''Window Covering'' AS ProductLine '+
        '	,JD.Committed_Delivery_Date '+
        '	,JD.Shipped '+
        'FROM dbo.Contractor AS C '+
        '	INNER JOIN dbo.PCJobData AS JD ON JD.ContractorID = C.ID '+
        '	INNER JOIN dbo.customteamlog CTL ON CTL.jobnum = JD.ID '+
        '	INNER JOIN Window_Jobs CJ ON CJ.JobID = JD.ID '+
        '	INNER JOIN vWindowStage CTS ON CTS.ID = CJ.ID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor) AS CONT ON CONT.ID = JD.ContractorID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor AS Contractor_2) AS DESN ON DESN.ID = JD.DesignerID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor AS Contractor_1) AS ARCH ON ARCH.ID = JD.ArchitectID '+
        'WHERE JD.ContractorID = @BUSINESSID '+
        '	AND WindowStage IN (''01 - Qualified'', ''02 - Bid'', ''03 - Sold'')) ACT ';
        {$endregion}
      qryActivities.Open;
    end
    {$endregion}
    else
    {$region ' Tab 1 2 Years Activities'}
    if TabIndex = 1 then
    begin
      qryActivities.Close;
      qryActivities.CommandText := '';
      {$region 'Product Lines'}
      qryActivities.CommandText :=
        'DECLARE @BUSINESSID INT = ' + IntToStr(iContractorID) +
        'DECLARE @THREEYEARS VARCHAR(10) =  '+ QuotedStr(sThreeYears) +' '+
        ' '+
        'SELECT ACT.* '+
        '  ,CASE WHEN ACT.Stage IN (''08 - Job Complete'',''07 - Delivered'',''08 - Install Start'') THEN ''07 - Shipped'' ELSE ACT.Stage END AS NewStage '+
        'FROM '+
        '  (SELECT JobStage AS Stage '+
        '	,Contractor '+
        '	,Designer '+
        '	,Architect '+
        '	,ctjobid AS JobID '+
        '	,JobNum '+
        '	,Part '+
        '	,Job_Name '+
        '	,Job_Location '+
        '	,Sales_Initial AS PCTSalesRep '+
        '	,Sales_Initial AS PDSSalesRep '+
        '	,Sales_Class '+
        '	,Customer_Expected_Delivery '+
        '	,Site_Ready_Date '+
        '	,nextfollowupdate AS NextFollowUpDate '+
        '	,bidsubmitted AS Bid_Date '+
        '	,bidamount AS Bid_Amount '+
        '	,LFbid '+
        '	,Approved_Sales AS Sold_Date '+
        '	,Sales_Amount AS Sold_Amount '+
        '	,LF_SIZE '+
        '	,Finalized_Sales AS Finalized_Date '+
        '	,Finalized_Sales_Amount AS Finalized_Amount '+
        '	,LF_Size_Final '+
        '	,bidtype AS BidType '+
        '	,bidresultdate AS Lost_Bid_Date '+
        '	,Lost_Sales_Date AS Lost_Sale_Date '+
        '	,bidresult AS Lost_Bid_Reason '+
        '	,BidCloseDetail.Detail AS Lost_Bid_Detail '+
        '	,Awardedto AS Lost_Bid_Awarded_To '+
        '	,AwardReason AS Lost_Bid_Comments '+
        '	,''Cabinets'' AS ProductLine '+
        '	,Committed_Delivery_Date '+
        '	,Shipped '+
        'FROM '+FViewName + ' SV '+
        '	LEFT OUTER JOIN BidCloseDetail ON BidCloseDetail.ID = close_detail_ID '+
//        'WHERE BusinessID = @BUSINESSID AND SV.loggedin >= @THREEYEARS ' +
        ' WHERE ContractorID = @BUSINESSID OR DesignerID = @BUSINESSID OR ArchitectID = @BUSINESSID '+
        '  AND SV.loggedin >= @THREEYEARS ' +
        ' '+
        'UNION ALL '+
        ' '+
        'SELECT  '+
        '	 APS.ApplianceStage '+
        '	,CONT.Name AS Contractor '+
        '	,DESN.Name AS Designer '+
        '	,ARCH.Name AS Architect '+
        '	,AJ.JobID '+
        '	,JD.JobNum '+
        '	,JD.Part '+
        '	,JD.Job_Name '+
        '	,JD.Job_Location '+
        '	,JD.Sales_Initial AS PCTSalesRep '+
        '	,JD.PDSSalesRep '+
        '	,NULL AS Sales_Class '+
        '	,AJ.DeliveryInstall_Scheduled AS Customer_Expected_Delivery '+
        '	,JD.Site_Ready_Date '+
        '	,nextfollowupdate '+
        '	,AJ.BidSent_Date AS Bid_Date '+
        '	,AJ.BidSent_Amount AS Bid_Amount '+
        '	,NULL '+
        '	,AJ.Sold_Date '+
        '	,AJ.Sold_Amount '+
        '	,NULL  '+
        '	,AJ.Finalized_Date '+
        '	,AJ.Finalized_Amount '+
        '	,NULL '+
        '	,NULL '+
        '	,AJ.LostBid_Date '+
        '	,AJ.LostSale_Date '+
        '	,AJ.LostBid_Reason '+
        '	,AJ.LostBid_Detail '+
        '	,AJ.LostBid_AwardedTo '+
        '	,AJ.LostBid_Comments '+
        '	,''Appliance'' AS ProductLine '+
        '	,JD.Committed_Delivery_Date '+
        '	,JD.Shipped '+
        'FROM dbo.Contractor AS C '+
        '	INNER JOIN dbo.PCJobData AS JD ON JD.ContractorID = C.ID '+
        '	INNER JOIN dbo.customteamlog CTL ON CTL.jobnum = JD.ID '+
        '	INNER JOIN Appliance_Jobs AJ ON AJ.JobID = JD.ID '+
        '	INNER JOIN vApplianceStage APS ON APS.App_Job_ID = AJ.App_Job_ID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor) AS CONT ON CONT.ID = JD.ContractorID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor AS Contractor_2) AS DESN ON DESN.ID = JD.DesignerID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor AS Contractor_1) AS ARCH ON ARCH.ID = JD.ArchitectID '+
        'WHERE JD.'+SQLBusinessID+' = @BUSINESSID '+
        '  AND AJ.LoggedIn_Date >= @THREEYEARS '+
        ' '+
        'UNION ALL '+
        ' '+
        'SELECT  '+
        '	 CTS.CounterTopStage '+
        '	,CONT.Name AS Contractor '+
        '	,DESN.Name AS Designer '+
        '	,ARCH.Name AS Architect '+
        '	,CJ.JobID '+
        '	,JD.JobNum '+
        '	,JD.Part '+
        '	,JD.Job_Name '+
        '	,JD.Job_Location '+
        '	,JD.Sales_Initial AS PCTSalesRep '+
        '	,JD.PDSSalesRep '+
        '	,NULL AS Sales_Class '+
        '	,CJ.DeliveryInstall_Scheduled AS Customer_Expected_Delivery '+
        '	,JD.Site_Ready_Date '+
        '	,nextfollowupdate '+
        '	,CJ.BidSent_Date AS Bid_Date '+
        '	,CJ.BidSent_Amount AS Bid_Amount '+
        '	,NULL '+
        '	,CJ.Sold_Date '+
        '	,CJ.Sold_Amount '+
        '	,NULL  '+
        '	,CJ.Finalized_Date '+
        '	,CJ.Finalized_Amount '+
        '	,NULL '+
        '	,NULL '+
        '	,CJ.LostBid_Date '+
        '	,CJ.LostSale_Date '+
        '	,CJ.LostBid_Reason '+
        '	,CJ.LostBid_Detail '+
        '	,CJ.LostBid_AwardedTo '+
        '	,CJ.LostBid_Comments '+
        '	,''Solid Surface'' AS ProductLine '+
        '	,JD.Committed_Delivery_Date '+
        '	,JD.Shipped '+
        'FROM dbo.Contractor AS C '+
        '	INNER JOIN dbo.PCJobData AS JD ON JD.ContractorID = C.ID '+
        '	INNER JOIN dbo.customteamlog CTL ON CTL.jobnum = JD.ID '+
        '	INNER JOIN CounterTop_Jobs CJ ON CJ.JobID = JD.ID '+
        '	INNER JOIN vCounterTopStage CTS ON CTS.ID = CJ.ID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor) AS CONT ON CONT.ID = JD.ContractorID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor AS Contractor_2) AS DESN ON DESN.ID = JD.DesignerID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor AS Contractor_1) AS ARCH ON ARCH.ID = JD.ArchitectID '+
        'WHERE JD.'+SQLBusinessID+' = @BUSINESSID '+
        '   AND CJ.LoggedIn_Date >= @THREEYEARS '+
        ' '+
        'UNION ALL '+
        ' '+
        'SELECT  '+
        '	 CTS.TileStage '+
        '	,CONT.Name AS Contractor '+
        '	,DESN.Name AS Designer '+
        '	,ARCH.Name AS Architect '+
        '	,CJ.JobID '+
        '	,JD.JobNum '+
        '	,JD.Part '+
        '	,JD.Job_Name '+
        '	,JD.Job_Location '+
        '	,JD.Sales_Initial AS PCTSalesRep '+
        '	,JD.PDSSalesRep '+
        '	,NULL AS Sales_Class '+
        '	,CJ.DeliveryInstall_Scheduled AS Customer_Expected_Delivery '+
        '	,JD.Site_Ready_Date '+
        '	,nextfollowupdate '+
        '	,CJ.BidSent_Date AS Bid_Date '+
        '	,CJ.BidSent_Amount AS Bid_Amount '+
        '	,NULL '+
        '	,CJ.Sold_Date '+
        '	,CJ.Sold_Amount '+
        '	,NULL  '+
        '	,CJ.Finalized_Date '+
        '	,CJ.Finalized_Amount '+
        '	,NULL '+
        '	,NULL '+
        '	,CJ.LostBid_Date '+
        '	,CJ.LostSale_Date '+
        '	,CJ.LostBid_Reason '+
        '	,CJ.LostBid_Detail '+
        '	,CJ.LostBid_AwardedTo '+
        '	,CJ.LostBid_Comments '+
        '	,''Tile'' AS ProductLine '+
        '	,JD.Committed_Delivery_Date '+
        '	,JD.Shipped '+
        'FROM dbo.Contractor AS C '+
        '	INNER JOIN dbo.PCJobData AS JD ON JD.ContractorID = C.ID '+
        '	INNER JOIN dbo.customteamlog CTL ON CTL.jobnum = JD.ID '+
        '	INNER JOIN Tile_Jobs CJ ON CJ.JobID = JD.ID '+
        '	INNER JOIN vTileStage CTS ON CTS.ID = CJ.ID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor) AS CONT ON CONT.ID = JD.ContractorID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor AS Contractor_2) AS DESN ON DESN.ID = JD.DesignerID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor AS Contractor_1) AS ARCH ON ARCH.ID = JD.ArchitectID '+
        'WHERE JD.'+SQLBusinessID+' = @BUSINESSID '+
        ' AND CJ.LoggedIn_Date >= @THREEYEARS '+
        ' '+
        'UNION ALL '+
        ' '+
        'SELECT  '+
        '	 CTS.WoodStage '+
        '	,CONT.Name AS Contractor '+
        '	,DESN.Name AS Designer '+
        '	,ARCH.Name AS Architect '+
        '	,CJ.JobID '+
        '	,JD.JobNum '+
        '	,JD.Part '+
        '	,JD.Job_Name '+
        '	,JD.Job_Location '+
        '	,JD.Sales_Initial AS PCTSalesRep '+
        '	,JD.PDSSalesRep '+
        '	,NULL AS Sales_Class '+
        '	,CJ.DeliveryInstall_Scheduled AS Customer_Expected_Delivery '+
        '	,JD.Site_Ready_Date '+
        '	,nextfollowupdate '+
        '	,CJ.BidSent_Date AS Bid_Date '+
        '	,CJ.BidSent_Amount AS Bid_Amount '+
        '	,NULL '+
        '	,CJ.Sold_Date '+
        '	,CJ.Sold_Amount '+
        '	,NULL  '+
        '	,CJ.Finalized_Date '+
        '	,CJ.Finalized_Amount '+
        '	,NULL '+
        '	,NULL '+
        '	,CJ.LostBid_Date '+
        '	,CJ.LostSale_Date '+
        '	,CJ.LostBid_Reason '+
        '	,CJ.LostBid_Detail '+
        '	,CJ.LostBid_AwardedTo '+
        '	,CJ.LostBid_Comments '+
        '	,''Wood'' AS ProductLine '+
        '	,JD.Committed_Delivery_Date '+
        '	,JD.Shipped '+
        'FROM dbo.Contractor AS C '+
        '	INNER JOIN dbo.PCJobData AS JD ON JD.ContractorID = C.ID '+
        '	INNER JOIN dbo.customteamlog CTL ON CTL.jobnum = JD.ID '+
        '	INNER JOIN Wood_Jobs CJ ON CJ.JobID = JD.ID '+
        '	INNER JOIN vWoodStage CTS ON CTS.ID = CJ.ID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor) AS CONT ON CONT.ID = JD.ContractorID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor AS Contractor_2) AS DESN ON DESN.ID = JD.DesignerID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor AS Contractor_1) AS ARCH ON ARCH.ID = JD.ArchitectID '+
        'WHERE JD.'+SQLBusinessID+' = @BUSINESSID '+
        ' AND CJ.LoggedIn_Date >= @THREEYEARS '+
        ' '+
        'UNION ALL '+
        ' '+
        'SELECT  '+
        '	 CTS.CarpetStage '+
        '	,CONT.Name AS Contractor '+
        '	,DESN.Name AS Designer '+
        '	,ARCH.Name AS Architect '+
        '	,CJ.JobID '+
        '	,JD.JobNum '+
        '	,JD.Part '+
        '	,JD.Job_Name '+
        '	,JD.Job_Location '+
        '	,JD.Sales_Initial AS PCTSalesRep '+
        '	,JD.PDSSalesRep '+
        '	,NULL AS Sales_Class '+
        '	,CJ.DeliveryInstall_Scheduled AS Customer_Expected_Delivery '+
        '	,JD.Site_Ready_Date '+
        '	,nextfollowupdate '+
        '	,CJ.BidSent_Date AS Bid_Date '+
        '	,CJ.BidSent_Amount AS Bid_Amount '+
        '	,NULL '+
        '	,CJ.Sold_Date '+
        '	,CJ.Sold_Amount '+
        '	,NULL  '+
        '	,CJ.Finalized_Date '+
        '	,CJ.Finalized_Amount '+
        '	,NULL '+
        '	,NULL '+
        '	,CJ.LostBid_Date '+
        '	,CJ.LostSale_Date '+
        '	,CJ.LostBid_Reason '+
        '	,CJ.LostBid_Detail '+
        '	,CJ.LostBid_AwardedTo '+
        '	,CJ.LostBid_Comments '+
        '	,''Carpet'' AS ProductLine '+
        '	,JD.Committed_Delivery_Date '+
        '	,JD.Shipped '+
        'FROM dbo.Contractor AS C '+
        '	INNER JOIN dbo.PCJobData AS JD ON JD.ContractorID = C.ID '+
        '	INNER JOIN dbo.customteamlog CTL ON CTL.jobnum = JD.ID '+
        '	INNER JOIN Carpet_Jobs CJ ON CJ.JobID = JD.ID '+
        '	INNER JOIN vCarpetStage CTS ON CTS.ID = CJ.ID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor) AS CONT ON CONT.ID = JD.ContractorID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor AS Contractor_2) AS DESN ON DESN.ID = JD.DesignerID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor AS Contractor_1) AS ARCH ON ARCH.ID = JD.ArchitectID '+
        'WHERE JD.'+SQLBusinessID+' = @BUSINESSID '+
        ' AND CJ.LoggedIn_Date >= @THREEYEARS '+
        ' '+
        'UNION ALL '+
        ' '+
        'SELECT  '+
        '	 CTS.DesignStage '+
        '	,CONT.Name AS Contractor '+
        '	,DESN.Name AS Designer '+
        '	,ARCH.Name AS Architect '+
        '	,CJ.JobID '+
        '	,JD.JobNum '+
        '	,JD.Part '+
        '	,JD.Job_Name '+
        '	,JD.Job_Location '+
        '	,JD.Sales_Initial AS PCTSalesRep '+
        '	,JD.PDSSalesRep '+
        '	,NULL AS Sales_Class '+
        '	,CJ.DeliveryInstall_Scheduled AS Customer_Expected_Delivery '+
        '	,JD.Site_Ready_Date '+
        '	,nextfollowupdate '+
        '	,CJ.BidSent_Date AS Bid_Date '+
        '	,CJ.BidSent_Amount AS Bid_Amount '+
        '	,NULL '+
        '	,CJ.Sold_Date '+
        '	,CJ.Sold_Amount '+
        '	,NULL  '+
        '	,CJ.Finalized_Date '+
        '	,CJ.Finalized_Amount '+
        '	,NULL '+
        '	,NULL '+
        '	,CJ.LostBid_Date '+
        '	,CJ.LostSale_Date '+
        '	,CJ.LostBid_Reason '+
        '	,CJ.LostBid_Detail '+
        '	,CJ.LostBid_AwardedTo '+
        '	,CJ.LostBid_Comments '+
        '	,''Design Service'' AS ProductLine '+
        '	,JD.Committed_Delivery_Date '+
        '	,JD.Shipped '+
        'FROM dbo.Contractor AS C '+
        '	INNER JOIN dbo.PCJobData AS JD ON JD.ContractorID = C.ID '+
        '	INNER JOIN dbo.customteamlog CTL ON CTL.jobnum = JD.ID '+
        '	INNER JOIN Design_Jobs CJ ON CJ.JobID = JD.ID '+
        '	INNER JOIN vDesignStage CTS ON CTS.ID = CJ.ID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor) AS CONT ON CONT.ID = JD.ContractorID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor AS Contractor_2) AS DESN ON DESN.ID = JD.DesignerID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor AS Contractor_1) AS ARCH ON ARCH.ID = JD.ArchitectID '+
        'WHERE JD.'+SQLBusinessID+' = @BUSINESSID '+
        ' AND CJ.LoggedIn_Date >= @THREEYEARS '+
        ' '+
        'UNION ALL '+
        ' '+
        'SELECT  '+
        '	 CTS.WindowStage '+
        '	,CONT.Name AS Contractor '+
        '	,DESN.Name AS Designer '+
        '	,ARCH.Name AS Architect '+
        '	,CJ.JobID '+
        '	,JD.JobNum '+
        '	,JD.Part '+
        '	,JD.Job_Name '+
        '	,JD.Job_Location '+
        '	,JD.Sales_Initial AS PCTSalesRep '+
        '	,JD.PDSSalesRep '+
        '	,NULL AS Sales_Class '+
        '	,CJ.DeliveryInstall_Scheduled AS Customer_Expected_Delivery '+
        '	,JD.Site_Ready_Date '+
        '	,nextfollowupdate '+
        '	,CJ.BidSent_Date AS Bid_Date '+
        '	,CJ.BidSent_Amount AS Bid_Amount '+
        '	,NULL '+
        '	,CJ.Sold_Date '+
        '	,CJ.Sold_Amount '+
        '	,NULL  '+
        '	,CJ.Finalized_Date '+
        '	,CJ.Finalized_Amount '+
        '	,NULL '+
        '	,NULL '+
        '	,CJ.LostBid_Date '+
        '	,CJ.LostSale_Date '+
        '	,CJ.LostBid_Reason '+
        '	,CJ.LostBid_Detail '+
        '	,CJ.LostBid_AwardedTo '+
        '	,CJ.LostBid_Comments '+
        '	,''Window Covering'' AS ProductLine '+
        '	,JD.Committed_Delivery_Date '+
        '	,JD.Shipped '+
        'FROM dbo.Contractor AS C '+
        '	INNER JOIN dbo.PCJobData AS JD ON JD.ContractorID = C.ID '+
        '	INNER JOIN dbo.customteamlog CTL ON CTL.jobnum = JD.ID '+
        '	INNER JOIN Window_Jobs CJ ON CJ.JobID = JD.ID '+
        '	INNER JOIN vWindowStage CTS ON CTS.ID = CJ.ID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor) AS CONT ON CONT.ID = JD.ContractorID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor AS Contractor_2) AS DESN ON DESN.ID = JD.DesignerID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor AS Contractor_1) AS ARCH ON ARCH.ID = JD.ArchitectID '+
        'WHERE JD.'+SQLBusinessID+' = @BUSINESSID '+
        ' AND CJ.LoggedIn_Date >= @THREEYEARS) ACT ';
      qryActivities.Open;
    end
    {$endregion}
    {$endregion}
    else
    {$region ' Tab 2 Activities History'}
    if TabIndex = 2 then
    begin
      qryActivities.Close;
      qryActivities.CommandText := '';
      {$region 'Product Lines'}
      qryActivities.CommandText :=
        'DECLARE @BUSINESSID INT = ' + IntToStr(iContractorID) +
        ' '+
        'SELECT ACT.* '+
        '  ,CASE WHEN ACT.Stage IN (''08 - Job Complete'',''07 - Delivered'',''08 - Install Start'') THEN ''07 - Shipped'' ELSE ACT.Stage END AS NewStage '+
        'FROM '+
        '  (SELECT JobStage AS Stage '+
        '	,Contractor '+
        '	,Designer '+
        '	,Architect '+
        '	,ctjobid AS JobID '+
        '	,JobNum '+
        '	,Part '+
        '	,Job_Name '+
        '	,Job_Location '+
        '	,Sales_Initial AS SalesRep '+
        '	,Sales_Class '+
        '	,Customer_Expected_Delivery '+
        '	,Site_Ready_Date '+
        '	,nextfollowupdate AS NextFollowUpDate '+
        '	,bidsubmitted AS Bid_Date '+
        '	,bidamount AS Bid_Amount '+
        '	,LFbid '+
        '	,Approved_Sales AS Sold_Date '+
        '	,Sales_Amount AS Sold_Amount '+
        '	,LF_SIZE '+
        '	,Finalized_Sales AS Finalized_Date '+
        '	,Finalized_Sales_Amount AS Finalized_Amount '+
        '	,LF_Size_Final '+
        '	,bidtype AS BidType '+
        '	,bidresultdate AS Lost_Bid_Date '+
        '	,Lost_Sales_Date AS Lost_Sale_Date '+
        '	,bidresult AS Lost_Bid_Reason '+
        '	,BidCloseDetail.Detail AS Lost_Bid_Detail '+
        '	,Awardedto AS Lost_Bid_Awarded_To '+
        '	,AwardReason AS Lost_Bid_Comments '+
        '	,''Cabinets'' AS ProductLine '+
        '	,Committed_Delivery_Date '+
        '	,Shipped '+
        'FROM '+FViewName + ' SV '+
        '	LEFT OUTER JOIN BidCloseDetail ON BidCloseDetail.ID = close_detail_ID '+
//        'WHERE BusinessID = @BUSINESSID  ' +
        'WHERE ContractorID = @BUSINESSID OR DesignerID = @BUSINESSID OR ArchitectID = @BUSINESSID '+

        ' '+
        'UNION ALL '+
        ' '+
        'SELECT  '+
        '	 APS.ApplianceStage '+
        '	,CONT.Name AS Contractor '+
        '	,DESN.Name AS Designer '+
        '	,ARCH.Name AS Architect '+
        '	,AJ.JobID '+
        '	,JD.JobNum '+
        '	,JD.Part '+
        '	,JD.Job_Name '+
        '	,JD.Job_Location '+
        '	,AJ.SalesRep '+
        '	,NULL AS Sales_Class '+
        '	,AJ.DeliveryInstall_Scheduled AS Customer_Expected_Delivery '+
        '	,JD.Site_Ready_Date '+
        '	,nextfollowupdate '+
        '	,AJ.BidSent_Date AS Bid_Date '+
        '	,AJ.BidSent_Amount AS Bid_Amount '+
        '	,NULL '+
        '	,AJ.Sold_Date '+
        '	,AJ.Sold_Amount '+
        '	,NULL  '+
        '	,AJ.Finalized_Date '+
        '	,AJ.Finalized_Amount '+
        '	,NULL '+
        '	,NULL '+
        '	,AJ.LostBid_Date '+
        '	,AJ.LostSale_Date '+
        '	,AJ.LostBid_Reason '+
        '	,AJ.LostBid_Detail '+
        '	,AJ.LostBid_AwardedTo '+
        '	,AJ.LostBid_Comments '+
        '	,''Appliance'' AS ProductLine '+
        '	,JD.Committed_Delivery_Date '+
        '	,JD.Shipped '+
        'FROM dbo.Contractor AS C '+
        '	INNER JOIN dbo.PCJobData AS JD ON JD.ContractorID = C.ID '+
        '	INNER JOIN dbo.customteamlog CTL ON CTL.jobnum = JD.ID '+
        '	INNER JOIN Appliance_Jobs AJ ON AJ.JobID = JD.ID '+
        '	INNER JOIN vApplianceStage APS ON APS.App_Job_ID = AJ.App_Job_ID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor) AS CONT ON CONT.ID = JD.ContractorID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor AS Contractor_2) AS DESN ON DESN.ID = JD.DesignerID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor AS Contractor_1) AS ARCH ON ARCH.ID = JD.ArchitectID '+
        'WHERE JD.'+SQLBusinessID+' = @BUSINESSID '+
        ' '+
        'UNION ALL '+
        ' '+
        'SELECT  '+
        '	 CTS.CounterTopStage '+
        '	,CONT.Name AS Contractor '+
        '	,DESN.Name AS Designer '+
        '	,ARCH.Name AS Architect '+
        '	,CJ.JobID '+
        '	,JD.JobNum '+
        '	,JD.Part '+
        '	,JD.Job_Name '+
        '	,JD.Job_Location '+
        '	,CJ.SalesRep '+
        '	,NULL AS Sales_Class '+
        '	,CJ.DeliveryInstall_Scheduled AS Customer_Expected_Delivery '+
        '	,JD.Site_Ready_Date '+
        '	,nextfollowupdate '+
        '	,CJ.BidSent_Date AS Bid_Date '+
        '	,CJ.BidSent_Amount AS Bid_Amount '+
        '	,NULL '+
        '	,CJ.Sold_Date '+
        '	,CJ.Sold_Amount '+
        '	,NULL  '+
        '	,CJ.Finalized_Date '+
        '	,CJ.Finalized_Amount '+
        '	,NULL '+
        '	,NULL '+
        '	,CJ.LostBid_Date '+
        '	,CJ.LostSale_Date '+
        '	,CJ.LostBid_Reason '+
        '	,CJ.LostBid_Detail '+
        '	,CJ.LostBid_AwardedTo '+
        '	,CJ.LostBid_Comments '+
        '	,''Solid Surface'' AS ProductLine '+
        '	,JD.Committed_Delivery_Date '+
        '	,JD.Shipped '+
        'FROM dbo.Contractor AS C '+
        '	INNER JOIN dbo.PCJobData AS JD ON JD.ContractorID = C.ID '+
        '	INNER JOIN dbo.customteamlog CTL ON CTL.jobnum = JD.ID '+
        '	INNER JOIN CounterTop_Jobs CJ ON CJ.JobID = JD.ID '+
        '	INNER JOIN vCounterTopStage CTS ON CTS.ID = CJ.ID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor) AS CONT ON CONT.ID = JD.ContractorID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor AS Contractor_2) AS DESN ON DESN.ID = JD.DesignerID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor AS Contractor_1) AS ARCH ON ARCH.ID = JD.ArchitectID '+
        'WHERE JD.'+SQLBusinessID+' = @BUSINESSID '+
        ' '+
        'UNION ALL '+
        ' '+
        'SELECT  '+
        '	 CTS.TileStage '+
        '	,CONT.Name AS Contractor '+
        '	,DESN.Name AS Designer '+
        '	,ARCH.Name AS Architect '+
        '	,CJ.JobID '+
        '	,JD.JobNum '+
        '	,JD.Part '+
        '	,JD.Job_Name '+
        '	,JD.Job_Location '+
        '	,CJ.SalesRep '+
        '	,NULL AS Sales_Class '+
        '	,CJ.DeliveryInstall_Scheduled AS Customer_Expected_Delivery '+
        '	,JD.Site_Ready_Date '+
        '	,nextfollowupdate '+
        '	,CJ.BidSent_Date AS Bid_Date '+
        '	,CJ.BidSent_Amount AS Bid_Amount '+
        '	,NULL '+
        '	,CJ.Sold_Date '+
        '	,CJ.Sold_Amount '+
        '	,NULL  '+
        '	,CJ.Finalized_Date '+
        '	,CJ.Finalized_Amount '+
        '	,NULL '+
        '	,NULL '+
        '	,CJ.LostBid_Date '+
        '	,CJ.LostSale_Date '+
        '	,CJ.LostBid_Reason '+
        '	,CJ.LostBid_Detail '+
        '	,CJ.LostBid_AwardedTo '+
        '	,CJ.LostBid_Comments '+
        '	,''Tile'' AS ProductLine '+
        '	,JD.Committed_Delivery_Date '+
        '	,JD.Shipped '+
        'FROM dbo.Contractor AS C '+
        '	INNER JOIN dbo.PCJobData AS JD ON JD.ContractorID = C.ID '+
        '	INNER JOIN dbo.customteamlog CTL ON CTL.jobnum = JD.ID '+
        '	INNER JOIN Tile_Jobs CJ ON CJ.JobID = JD.ID '+
        '	INNER JOIN vTileStage CTS ON CTS.ID = CJ.ID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor) AS CONT ON CONT.ID = JD.ContractorID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor AS Contractor_2) AS DESN ON DESN.ID = JD.DesignerID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor AS Contractor_1) AS ARCH ON ARCH.ID = JD.ArchitectID '+
        'WHERE JD.'+SQLBusinessID+' = @BUSINESSID '+
        ' '+
        'UNION ALL '+
        ' '+
        'SELECT  '+
        '	 CTS.WoodStage '+
        '	,CONT.Name AS Contractor '+
        '	,DESN.Name AS Designer '+
        '	,ARCH.Name AS Architect '+
        '	,CJ.JobID '+
        '	,JD.JobNum '+
        '	,JD.Part '+
        '	,JD.Job_Name '+
        '	,JD.Job_Location '+
        '	,CJ.SalesRep '+
        '	,NULL AS Sales_Class '+
        '	,CJ.DeliveryInstall_Scheduled AS Customer_Expected_Delivery '+
        '	,JD.Site_Ready_Date '+
        '	,nextfollowupdate '+
        '	,CJ.BidSent_Date AS Bid_Date '+
        '	,CJ.BidSent_Amount AS Bid_Amount '+
        '	,NULL '+
        '	,CJ.Sold_Date '+
        '	,CJ.Sold_Amount '+
        '	,NULL  '+
        '	,CJ.Finalized_Date '+
        '	,CJ.Finalized_Amount '+
        '	,NULL '+
        '	,NULL '+
        '	,CJ.LostBid_Date '+
        '	,CJ.LostSale_Date '+
        '	,CJ.LostBid_Reason '+
        '	,CJ.LostBid_Detail '+
        '	,CJ.LostBid_AwardedTo '+
        '	,CJ.LostBid_Comments '+
        '	,''Wood'' AS ProductLine '+
        '	,JD.Committed_Delivery_Date '+
        '	,JD.Shipped '+
        'FROM dbo.Contractor AS C '+
        '	INNER JOIN dbo.PCJobData AS JD ON JD.ContractorID = C.ID '+
        '	INNER JOIN dbo.customteamlog CTL ON CTL.jobnum = JD.ID '+
        '	INNER JOIN Wood_Jobs CJ ON CJ.JobID = JD.ID '+
        '	INNER JOIN vWoodStage CTS ON CTS.ID = CJ.ID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor) AS CONT ON CONT.ID = JD.ContractorID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor AS Contractor_2) AS DESN ON DESN.ID = JD.DesignerID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor AS Contractor_1) AS ARCH ON ARCH.ID = JD.ArchitectID '+
        'WHERE JD.'+SQLBusinessID+' = @BUSINESSID '+
        ' '+
        'UNION ALL '+
        ' '+
        'SELECT  '+
        '	 CTS.CarpetStage '+
        '	,CONT.Name AS Contractor '+
        '	,DESN.Name AS Designer '+
        '	,ARCH.Name AS Architect '+
        '	,CJ.JobID '+
        '	,JD.JobNum '+
        '	,JD.Part '+
        '	,JD.Job_Name '+
        '	,JD.Job_Location '+
        '	,CJ.SalesRep '+
        '	,NULL AS Sales_Class '+
        '	,CJ.DeliveryInstall_Scheduled AS Customer_Expected_Delivery '+
        '	,JD.Site_Ready_Date '+
        '	,nextfollowupdate '+
        '	,CJ.BidSent_Date AS Bid_Date '+
        '	,CJ.BidSent_Amount AS Bid_Amount '+
        '	,NULL '+
        '	,CJ.Sold_Date '+
        '	,CJ.Sold_Amount '+
        '	,NULL  '+
        '	,CJ.Finalized_Date '+
        '	,CJ.Finalized_Amount '+
        '	,NULL '+
        '	,NULL '+
        '	,CJ.LostBid_Date '+
        '	,CJ.LostSale_Date '+
        '	,CJ.LostBid_Reason '+
        '	,CJ.LostBid_Detail '+
        '	,CJ.LostBid_AwardedTo '+
        '	,CJ.LostBid_Comments '+
        '	,''Carpet'' AS ProductLine '+
        '	,JD.Committed_Delivery_Date '+
        '	,JD.Shipped '+
        'FROM dbo.Contractor AS C '+
        '	INNER JOIN dbo.PCJobData AS JD ON JD.ContractorID = C.ID '+
        '	INNER JOIN dbo.customteamlog CTL ON CTL.jobnum = JD.ID '+
        '	INNER JOIN Carpet_Jobs CJ ON CJ.JobID = JD.ID '+
        '	INNER JOIN vCarpetStage CTS ON CTS.ID = CJ.ID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor) AS CONT ON CONT.ID = JD.ContractorID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor AS Contractor_2) AS DESN ON DESN.ID = JD.DesignerID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor AS Contractor_1) AS ARCH ON ARCH.ID = JD.ArchitectID '+
        'WHERE JD.'+SQLBusinessID+' = @BUSINESSID '+
        ' '+
        'UNION ALL '+
        ' '+
        'SELECT  '+
        '	 CTS.DesignStage '+
        '	,CONT.Name AS Contractor '+
        '	,DESN.Name AS Designer '+
        '	,ARCH.Name AS Architect '+
        '	,CJ.JobID '+
        '	,JD.JobNum '+
        '	,JD.Part '+
        '	,JD.Job_Name '+
        '	,JD.Job_Location '+
        '	,CJ.SalesRep '+
        '	,NULL AS Sales_Class '+
        '	,CJ.DeliveryInstall_Scheduled AS Customer_Expected_Delivery '+
        '	,JD.Site_Ready_Date '+
        '	,nextfollowupdate '+
        '	,CJ.BidSent_Date AS Bid_Date '+
        '	,CJ.BidSent_Amount AS Bid_Amount '+
        '	,NULL '+
        '	,CJ.Sold_Date '+
        '	,CJ.Sold_Amount '+
        '	,NULL  '+
        '	,CJ.Finalized_Date '+
        '	,CJ.Finalized_Amount '+
        '	,NULL '+
        '	,NULL '+
        '	,CJ.LostBid_Date '+
        '	,CJ.LostSale_Date '+
        '	,CJ.LostBid_Reason '+
        '	,CJ.LostBid_Detail '+
        '	,CJ.LostBid_AwardedTo '+
        '	,CJ.LostBid_Comments '+
        '	,''Design Service'' AS ProductLine '+
        '	,JD.Committed_Delivery_Date '+
        '	,JD.Shipped '+
        'FROM dbo.Contractor AS C '+
        '	INNER JOIN dbo.PCJobData AS JD ON JD.ContractorID = C.ID '+
        '	INNER JOIN dbo.customteamlog CTL ON CTL.jobnum = JD.ID '+
        '	INNER JOIN Design_Jobs CJ ON CJ.JobID = JD.ID '+
        '	INNER JOIN vDesignStage CTS ON CTS.ID = CJ.ID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor) AS CONT ON CONT.ID = JD.ContractorID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor AS Contractor_2) AS DESN ON DESN.ID = JD.DesignerID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor AS Contractor_1) AS ARCH ON ARCH.ID = JD.ArchitectID '+
        'WHERE JD.'+SQLBusinessID+' = @BUSINESSID '+
        ' '+
        'UNION ALL '+
        ' '+
        'SELECT  '+
        '	 CTS.WindowStage '+
        '	,CONT.Name AS Contractor '+
        '	,DESN.Name AS Designer '+
        '	,ARCH.Name AS Architect '+
        '	,CJ.JobID '+
        '	,JD.JobNum '+
        '	,JD.Part '+
        '	,JD.Job_Name '+
        '	,JD.Job_Location '+
        '	,CJ.SalesRep '+
        '	,NULL AS Sales_Class '+
        '	,CJ.DeliveryInstall_Scheduled AS Customer_Expected_Delivery '+
        '	,JD.Site_Ready_Date '+
        '	,nextfollowupdate '+
        '	,CJ.BidSent_Date AS Bid_Date '+
        '	,CJ.BidSent_Amount AS Bid_Amount '+
        '	,NULL '+
        '	,CJ.Sold_Date '+
        '	,CJ.Sold_Amount '+
        '	,NULL  '+
        '	,CJ.Finalized_Date '+
        '	,CJ.Finalized_Amount '+
        '	,NULL '+
        '	,NULL '+
        '	,CJ.LostBid_Date '+
        '	,CJ.LostSale_Date '+
        '	,CJ.LostBid_Reason '+
        '	,CJ.LostBid_Detail '+
        '	,CJ.LostBid_AwardedTo '+
        '	,CJ.LostBid_Comments '+
        '	,''Window Covering'' AS ProductLine '+
        '	,JD.Committed_Delivery_Date '+
        '	,JD.Shipped '+
        'FROM dbo.Contractor AS C '+
        '	INNER JOIN dbo.PCJobData AS JD ON JD.ContractorID = C.ID '+
        '	INNER JOIN dbo.customteamlog CTL ON CTL.jobnum = JD.ID '+
        '	INNER JOIN Window_Jobs CJ ON CJ.JobID = JD.ID '+
        '	INNER JOIN vWindowStage CTS ON CTS.ID = CJ.ID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor) AS CONT ON CONT.ID = JD.ContractorID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor AS Contractor_2) AS DESN ON DESN.ID = JD.DesignerID '+
        '	LEFT OUTER JOIN (SELECT ID ,Name FROM dbo.Contractor AS Contractor_1) AS ARCH ON ARCH.ID = JD.ArchitectID '+
        'WHERE JD.'+SQLBusinessID+' = @BUSINESSID) ACT ';
        qryActivities.Open;
    end;
  end;    // with
  {$endregion}
  {$endregion}

  btnExpandAll.Click;

  SaveGridtoRegistry(tvActivities);
  Screen.Cursor := crDefault;
end;

procedure TfrmContractorJobActivity.FormShow(Sender: TObject);
begin
//   inherited;
  FViewName := 'SalesReports_View';

  if Length(FProductLine) = 0 then FProductLine := 'Cabinets';
  if Length(FAsBusiness) = 0 then FAsBusiness := 'Contractor';

//  if ContainsText(FAsBusiness,'Designer') then FViewName := 'vSalesReports_Designer_View';
//  if ContainsText(FAsBusiness,'Architect') then FViewName := 'vSalesReports_Architect_View';
//  if ContainsText(FAsBusiness,'Contractor') then FViewName := 'vSalesReports_Contractor_View';

  if ContainsText(FAsBusiness,'Designer') then FViewName := 'vSalesReports_Business_View';
  if ContainsText(FAsBusiness,'Architect') then FViewName := 'vSalesReports_Business_View';
  if ContainsText(FAsBusiness,'Contractor') then FViewName := 'vSalesReports_Business_View';

  if FProductLine <> 'AccountManager' then
  begin
    tvActivities.DataController.Filter.BeginUpdate;
    try
      tvActivities.DataController.Filter.Root.Clear;
      tvActivities.DataController.Filter.Root.AddItem
            (tvActivitiesProductLine, foEqual, ProductLine, ProductLine);
    finally
      tvActivities.DataController.Filter.Active := True;
      tvActivities.DataController.Filter.EndUpdate;
    end;
  end;
  if cxTabControl1.TabIndex <> 2 then
    cxTabControl1.TabIndex := 2
  else
    cxTabControl1Change(self);

  Self.Caption := FAsBusiness + ' Job Activity Form';
end;

procedure TfrmContractorJobActivity.tvActivitiesDblClick(Sender: TObject);
var
  iRecordID, iLeadNumber: integer;
  frmProductLines: TfrmProductLines;
  sTempJobID, sTempJobNum: String;
  sProductLine: String;
begin
  inherited;

  iRecordID := tvActivities.Controller.SelectedRecords[0].RecordIndex;
  sTempJobID := VarToStr(tvActivities.DataController.GetValue(iRecordID, tvActivitiesctjobid.Index));
  sTempJobNum := VarToStr(tvActivities.DataController.GetValue(iRecordID, tvActivitiesJobNum.Index));
  sProductLine := VarToStr(tvActivities.DataController.GetValue(iRecordID, tvActivitiesProductLine.Index));
  if Length(sTempJobNum) > 0 then
  begin
    try
      frmProductLines := TfrmProductLines.Create(Self);
      frmProductLines.JobID := StrToIntDef(sTempJobID,0);
      frmProductLines.UserID := FUserID;
      frmProductLines.ShowAppliance := ContainsText(sProductLine, 'Appliance');
      frmProductLines.ShowCounterTop := ContainsText(sProductLine, 'Solid Surface');
      frmProductLines.ShowFloor := ContainsText(sProductLine, 'Flooring');
      frmProductLines.ShowDesign := ContainsText(sProductLine, 'Design Service');
      frmProductLines.ShowWindow := ContainsText(sProductLine, 'Window Covering');
      frmProductLines.ShowModal;
    finally
      frmProductLines.Release;
      btnRefreshGrid.Click;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmContractorJobActivity.tvActivitiesProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  ProductLine := (ARecord.Values[Aitem.Index]);
  if (ContainsText(ProductLine, 'Manager')) then aStyle := gasBinder.styAccountManager;
  if (ContainsText(ProductLine, 'Design Service')) then AStyle := gasBinder.styDesign;
  if (ContainsText(ProductLine, 'Cabinet')) then AStyle := gasBinder.styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then AStyle := gasBinder.stySolidSurface;
  if (ContainsText(ProductLine, 'Flooring')) then AStyle := gasBinder.styFlooring;
  if (ContainsText(ProductLine, 'Tile')) then AStyle := gasBinder.styTile;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then AStyle := gasBinder.styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := gasBinder.styAppliance;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := gasBinder.styWindow;
end;

procedure TfrmContractorJobActivity.SetAsBusiness(const Value: String);
begin
  FAsBusiness := Value;
end;

procedure TfrmContractorJobActivity.SetProductLine(const Value: String);
begin
  FProductLine := Value;
end;

procedure TfrmContractorJobActivity.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.

