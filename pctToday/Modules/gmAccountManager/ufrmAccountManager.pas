unit ufrmAccountManager;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, cxCurrencyEdit,
  cxTextEdit, cxCalendar, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, Vcl.AppEvnts, cxHyperLinkEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPSCore, dxPScxCommon, PCTPrintPreview,
  PCTPageSetup, PCTPrint, PCTExpandAll, PCTCollapseAll, PCTResetGrid,
  PCTRefreshButton, cxGridExportLink, cxGridBandedTableView,
  cxGridDBBandedTableView, Vcl.StdCtrls, cxMemo, cxDBLookupComboBox, cxCheckBox,
  cxImageComboBox, dxPScxDBEditorLnks, dxPSTextLnk, System.DateUtils,
  cxVariants, cxDateUtils, System.ImageList, Vcl.ImgList, cxImageList,
  System.UITypes, System.Types, JvCreateProcess, dxBarBuiltInMenu,
  cxGridCustomPopupMenu, cxGridPopupMenu, ShellAPI, cxCalc, dxPSImgLnk,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.Client, FireDAC.Comp.DataSet,
  dxUIAClasses, dxPSLbxLnk, cxButtons;

type
  TfrmAccountManager = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    lvAccountActivity: TcxGridLevel;
    grd: TcxGrid;
    dsAccountActivity: TDataSource;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    Separator1: TToolButton;
    Separator2: TToolButton;
    Separator3: TToolButton;
    btnExport: TToolButton;
    ToolButton1: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    dxComponentPrinter1: TdxComponentPrinter;
    btnPrint: TPCTPrint;
    PCTPageSetup1: TPCTPageSetup;
    btnPageSetUp: TPCTPageSetup;
    btnPrintPreview: TPCTPrintPreview;
    dxComponentPrinter1Link1: TdxGridReportLink;
    SaveDialog1: TSaveDialog;
    cxLookAndFeelController1: TcxLookAndFeelController;
    dsBidLog: TDataSource;
    btvAccountActivity: TcxGridDBBandedTableView;
    btvAccountActivityContractorID: TcxGridDBBandedColumn;
    btvAccountActivityAcctStatus: TcxGridDBBandedColumn;
    btvAccountActivityName: TcxGridDBBandedColumn;
    btvAccountActivityBusinessFolderLink: TcxGridDBBandedColumn;
    btvAccountActivityAssignedCabRep: TcxGridDBBandedColumn;
    btvAccountActivityAssignedAppRep: TcxGridDBBandedColumn;
    btvAccountActivityAssignedSSRep: TcxGridDBBandedColumn;
    btvAccountActivityAssignedDSRep: TcxGridDBBandedColumn;
    btvAccountActivityAssignedFLRep: TcxGridDBBandedColumn;
    btvAccountActivityAssignedWCRep: TcxGridDBBandedColumn;
    btvAccountActivityNextFollowUp: TcxGridDBBandedColumn;
    btvAccountActivityComments: TcxGridDBBandedColumn;
    btvAccountActivityPermitRankingTotal: TcxGridDBBandedColumn;
    btvAccountActivitySales_Person: TcxGridDBBandedColumn;
    btvAccountActivityActCabBidAmount: TcxGridDBBandedColumn;
    btvAccountActivityActCabSalesAmount: TcxGridDBBandedColumn;
    btvAccountActivityActAppBidAmount: TcxGridDBBandedColumn;
    btvAccountActivityActAppSalesAmount: TcxGridDBBandedColumn;
    btvAccountActivityActSSBidAmount: TcxGridDBBandedColumn;
    btvAccountActivityActSSSalesAmount: TcxGridDBBandedColumn;
    btvAccountActivityActDSBidAmount: TcxGridDBBandedColumn;
    btvAccountActivityActDSSalesAmount: TcxGridDBBandedColumn;
    btvAccountActivityActFLBidAmount: TcxGridDBBandedColumn;
    btvAccountActivityActFLSalesAmount: TcxGridDBBandedColumn;
    btvAccountActivityActWCBidAmount: TcxGridDBBandedColumn;
    btvAccountActivityActWCSalesAmount: TcxGridDBBandedColumn;
    btvAccountActivityProjectCoordinator: TcxGridDBBandedColumn;
    srProductLines: TcxStyleRepository;
    styDesignService: TcxStyle;
    styCabinets: TcxStyle;
    stySolidSurface: TcxStyle;
    styTile: TcxStyle;
    styWood: TcxStyle;
    styCarpet: TcxStyle;
    styAppliances: TcxStyle;
    styWindow: TcxStyle;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    AccountManagers1: TMenuItem;
    lvContractors: TcxGridLevel;
    tvContractors: TcxGridDBTableView;
    tvContractorsName: TcxGridDBColumn;
    tvContractorsOwner: TcxGridDBColumn;
    tvContractorsOffice_Location: TcxGridDBColumn;
    tvContractorsAccountManager: TcxGridDBColumn;
    tvContractorsNext_Follow_Up: TcxGridDBColumn;
    tvContractorsLeadTimeRank: TcxGridDBColumn;
    tvContractorsLast_Years_Volume: TcxGridDBColumn;
    tvContractorsStatus: TcxGridDBColumn;
    tvContractors2009_Finalized_Sales: TcxGridDBColumn;
    tvContractorsLoggedInBy: TcxGridDBColumn;
    tvContractorsLogInDate: TcxGridDBColumn;
    tvContractorsLastChangedBy: TcxGridDBColumn;
    tvContractorsLastChangeDate: TcxGridDBColumn;
    tvContractorsNotesToAdmin: TcxGridDBColumn;
    tvContractorsLicenseNumber: TcxGridDBColumn;
    tvContractorsLead_Provider: TcxGridDBColumn;
    tvContractorsLead_Category: TcxGridDBColumn;
    tvContractorsLead_Source: TcxGridDBColumn;
    tvContractorsBilling_Terms: TcxGridDBColumn;
    tvContractorsStatusDetail: TcxGridDBColumn;
    tvContractorsID: TcxGridDBColumn;
    tvContractorsCustomer_Type: TcxGridDBColumn;
    tvContractorsJob_Site_Signs_Approved: TcxGridDBColumn;
    tvContractorsLast_12_Mo_Finalized_Sales: TcxGridDBColumn;
    tvContractorsLast_36_mo_Finalized_Sales: TcxGridDBColumn;
    tvContractorsActive_Bid_Amount: TcxGridDBColumn;
    tvContractorsActive_Sales_Amount: TcxGridDBColumn;
    tvContractorsLead_Type: TcxGridDBColumn;
    tvContractorsTotalBidAmount: TcxGridDBColumn;
    tvContractorsTotalSalesAmount: TcxGridDBColumn;
    tvContractorsProject_Coord: TcxGridDBColumn;
    tvContractorsTotal_Finalized_Sales: TcxGridDBColumn;
    tvContractorsStatus_Note: TcxGridDBColumn;
    tvContractorsArea_Region: TcxGridDBColumn;
    tvContractorsStage_Last_Change_DT: TcxGridDBColumn;
    tvContractorsLastAssignedDate: TcxGridDBColumn;
    tvContractorsPriority: TcxGridDBColumn;
    tvContractorsPermitCount6Months: TcxGridDBColumn;
    tvContractorsPermitAmount6Months: TcxGridDBColumn;
    tvContractorsStreet_Number: TcxGridDBColumn;
    tvContractorsStreet_Name: TcxGridDBColumn;
    tvContractorsAddress2: TcxGridDBColumn;
    tvContractorsState: TcxGridDBColumn;
    tvContractorsZip: TcxGridDBColumn;
    tvContractorsPhone: TcxGridDBColumn;
    tvContractorsCurrent_Years_Volume: TcxGridDBColumn;
    tvContractors2008_Finalized_Sales: TcxGridDBColumn;
    tvContractors2007_Finalized_Sales: TcxGridDBColumn;
    tvContractors2006_Finalized_Sales: TcxGridDBColumn;
    tvContractors2005_Finalized_Sales: TcxGridDBColumn;
    tvContractors2004_Finalized_Sales: TcxGridDBColumn;
    tvContractors2003_Finalized_Sales: TcxGridDBColumn;
    tvContractors2002_Finalized_Sales: TcxGridDBColumn;
    tvContractors2001_Finalized_Sales: TcxGridDBColumn;
    tvContractors2000_Finalized_Sales: TcxGridDBColumn;
    tvContractors1999_Finalized_Sales: TcxGridDBColumn;
    tvContractorsRegion: TcxGridDBColumn;
    tvContractors2011_Finalized_Sales: TcxGridDBColumn;
    tvContractors2010_Finalized_Sales: TcxGridDBColumn;
    tvContractors2012_Finalized_Sales: TcxGridDBColumn;
    tvContractors2013_Finalized_Sales: TcxGridDBColumn;
    tvContractors2014_Finalized_Sales: TcxGridDBColumn;
    tvContractorsSales_Person_Last_Assigned: TcxGridDBColumn;
    tvContractorsBusinessProfile: TcxGridDBColumn;
    tvContractors2015_Finalized_Sales: TcxGridDBColumn;
    tvContractors2016_Finalized_Sales: TcxGridDBColumn;
    tvContractors2017_Finalized_Sales: TcxGridDBColumn;
    tvContractorsLast_Status_Comment: TcxGridDBColumn;
    tvContractorsLast_Status_Date: TcxGridDBColumn;
    tvContractorsPrimary_Const_Type: TcxGridDBColumn;
    tvContractorsAreas: TcxGridDBColumn;
    tvContractorsProjectValues: TcxGridDBColumn;
    tvContractorsProjectsPerYear: TcxGridDBColumn;
    tvContractorsUsesDesigner: TcxGridDBColumn;
    tvContractorsCompanyFit: TcxGridDBColumn;
    tvContractorsBuyingProfile_Comments: TcxGridDBColumn;
    tvContractorsPrimaryContactID: TcxGridDBColumn;
    tvContractorsSubmit_Proposal_To: TcxGridDBColumn;
    tvContractorsPrevious_Cabinet_Suppliers: TcxGridDBColumn;
    tvContractorsYearsInBusiness: TcxGridDBColumn;
    tvContractorsShowroomVisit: TcxGridDBColumn;
    tvContractorsAvgCabCost: TcxGridDBColumn;
    tvContractorsUsesCabs: TcxGridDBColumn;
    tvContractorsUsesDesignServies: TcxGridDBColumn;
    tvContractorsUsesCounters: TcxGridDBColumn;
    tvContractorsUsesFlooring: TcxGridDBColumn;
    tvContractorsUsesAppliances: TcxGridDBColumn;
    tvContractorsUsesWindowCovers: TcxGridDBColumn;
    tvContractorsServiceComments: TcxGridDBColumn;
    tvContractorsPermitRanking1: TcxGridDBColumn;
    tvContractorsPermitRanking2: TcxGridDBColumn;
    tvContractorsPermitRanking3: TcxGridDBColumn;
    tvContractorsPermitRanking4: TcxGridDBColumn;
    tvContractorsPermitRankingTotal: TcxGridDBColumn;
    tvContractorsPDSTargetCustomer: TcxGridDBColumn;
    tvContractorsPrivateTourDate: TcxGridDBColumn;
    tvContractorsLastFollowupComment: TcxGridDBColumn;
    tvContractors2018_Finalized_Sales: TcxGridDBColumn;
    tvContractorsBusinessFolderLink: TcxGridDBColumn;
    tvContractorsDocsAvailable: TcxGridDBColumn;
    tvContractors2019_Finalized_Sales: TcxGridDBColumn;
    tvContractorsMeetingCount: TcxGridDBColumn;
    tvContractorsLast_24_Mo_Finalized_Sales: TcxGridDBColumn;
    tvContractorsProposedSalesRep: TcxGridDBColumn;
    tvContractorsComment: TcxGridDBColumn;
    tvContractorsLeadTime: TcxGridDBColumn;
    tvContractorsHasSpecialLeadTime: TcxGridDBColumn;
    tvContractorsDaysFromLastFollowUp: TcxGridDBColumn;
    tvContractorsSchDaysBetweenFollowUp: TcxGridDBColumn;
    tvContractorsActionTaken: TcxGridDBColumn;
    tvContractorsDaysCount: TcxGridDBColumn;
    tvContractorsSchDaysCount: TcxGridDBColumn;
    tvContractorsUserName: TcxGridDBColumn;
    dsContractors: TDataSource;
    btvAccountActivityAccountManager: TcxGridDBBandedColumn;
    tvContractorsSales_Person: TcxGridDBColumn;
    lvCabBidLog: TcxGridLevel;
    tvCabBidLog: TcxGridDBTableView;
    tvCabBidLogID: TcxGridDBColumn;
    tvCabBidLogJobNum: TcxGridDBColumn;
    tvCabBidLogPart: TcxGridDBColumn;
    tvCabBidLogContractor: TcxGridDBColumn;
    tvCabBidLogJob_Name: TcxGridDBColumn;
    tvCabBidLogJob_Location: TcxGridDBColumn;
    tvCabBidLogSales_Initial: TcxGridDBColumn;
    tvCabBidLogApproved_Sales: TcxGridDBColumn;
    tvCabBidLogSite_Ready_Date: TcxGridDBColumn;
    tvCabBidLogloggedin: TcxGridDBColumn;
    tvCabBidLogCabinetJobStageLF: TcxGridDBColumn;
    tvCabBidLogCabinetJobStageDate: TcxGridDBColumn;
    tvCabBidLognextfollowupdate: TcxGridDBColumn;
    tvCabBidLogbidresult: TcxGridDBColumn;
    tvCabBidLogCabinetJobStageAmount: TcxGridDBColumn;
    tvCabBidLogbidlogtype: TcxGridDBColumn;
    tvCabBidLogbidresultdate: TcxGridDBColumn;
    tvCabBidLogawardedto: TcxGridDBColumn;
    tvCabBidLogawardreason: TcxGridDBColumn;
    tvCabBidLogLead_Category: TcxGridDBColumn;
    tvCabBidLogLead_Source: TcxGridDBColumn;
    tvCabBidLogLead_Provider: TcxGridDBColumn;
    tvCabBidLogLost_Sales_Date: TcxGridDBColumn;
    tvCabBidLogFinalized_Sales: TcxGridDBColumn;
    tvCabBidLogLoggedInBy: TcxGridDBColumn;
    tvCabBidLogClose_Detail_ID: TcxGridDBColumn;
    tvCabBidLogStreet_Num: TcxGridDBColumn;
    tvCabBidLogStreet_Name: TcxGridDBColumn;
    tvCabBidLogSuitePOBox: TcxGridDBColumn;
    tvCabBidLogState: TcxGridDBColumn;
    tvCabBidLogZip: TcxGridDBColumn;
    tvCabBidLogTotalTimeOnJob: TcxGridDBColumn;
    tvCabBidLogTotalTimeOnJobEng: TcxGridDBColumn;
    tvCabBidLogLF_SIZE: TcxGridDBColumn;
    tvCabBidLogSales_Amount: TcxGridDBColumn;
    tvCabBidLogFinalized_Sales_Amount: TcxGridDBColumn;
    tvCabBidLogLF_Size_Final: TcxGridDBColumn;
    tvCabBidLogGreen_Folder_Completed: TcxGridDBColumn;
    tvCabBidLogDeposit_Invoiced: TcxGridDBColumn;
    tvCabBidLogJobStage: TcxGridDBColumn;
    tvCabBidLogDeposit_Received: TcxGridDBColumn;
    tvCabBidLogCustomer_Expected_Delivery: TcxGridDBColumn;
    tvCabBidLogDesign_Deposit_Received: TcxGridDBColumn;
    tvCabBidLogDesignAgreementDate: TcxGridDBColumn;
    tvCabBidLogDesignAgreementAmount: TcxGridDBColumn;
    tvCabBidLogCommitted_Delivery_Date: TcxGridDBColumn;
    tvCabBidLogNew_Sales_Initial: TcxGridDBColumn;
    tvCabBidLogMfg_Start: TcxGridDBColumn;
    tvCabBidLogPlanned_Install_Date: TcxGridDBColumn;
    tvCabBidLogCloset_Bid: TcxGridDBColumn;
    tvCabBidLogCloset_Bid_Amount: TcxGridDBColumn;
    tvCabBidLogCustomerJobStatus: TcxGridDBColumn;
    tvCabBidLogLastFollowupNote: TcxGridDBColumn;
    tvCabBidLogJobFolderLink: TcxGridDBColumn;
    tvCabBidLogArchitect: TcxGridDBColumn;
    tvCabBidLogDesignerID: TcxGridDBColumn;
    tvCabBidLogRequestCounterTopBid: TcxGridDBColumn;
    tvCabBidLogReasonForNoCounterTopBid: TcxGridDBColumn;
    tvCabBidLogApplianceActionNeeded: TcxGridDBColumn;
    tvCabBidLogCounterTopStage: TcxGridDBColumn;
    tvCabBidLogCounterTopLogginDate: TcxGridDBColumn;
    tvCabBidLogCounterTopBidAmount: TcxGridDBColumn;
    tvCabBidLogCounterTopActionNeeded: TcxGridDBColumn;
    tvCabBidLogCounterTopBidDate: TcxGridDBColumn;
    tvCabBidLogNoApplianceBidReason: TcxGridDBColumn;
    tvCabBidLogNoCounterTopBidReason: TcxGridDBColumn;
    tvCabBidLogCurrentAppliancePrice: TcxGridDBColumn;
    tvCabBidLogCurrentApplianceDate: TcxGridDBColumn;
    tvCabBidLogCurrentCounterTopPrice: TcxGridDBColumn;
    tvCabBidLogCurrentCounterTopDate: TcxGridDBColumn;
    tvCabBidLogApplianceFinalizedDate: TcxGridDBColumn;
    tvCabBidLogApplianceFinalizedAmount: TcxGridDBColumn;
    tvCabBidLogApplianceSoldDate: TcxGridDBColumn;
    tvCabBidLogApplianceSoldAmount: TcxGridDBColumn;
    tvCabBidLogApplianceLostBidDate: TcxGridDBColumn;
    tvCabBidLogApplianceLostSalesDate: TcxGridDBColumn;
    tvCabBidLogCounterTopFinalizedDate: TcxGridDBColumn;
    tvCabBidLogCounterTopFinalizedAmount: TcxGridDBColumn;
    tvCabBidLogCounterTopSoldDate: TcxGridDBColumn;
    tvCabBidLogCounterTopSoldAmount: TcxGridDBColumn;
    tvCabBidLogCounterTopLostBidDate: TcxGridDBColumn;
    tvCabBidLogCounterTopLostSalesDate: TcxGridDBColumn;
    tvCabBidLogPCTContractorRep: TcxGridDBColumn;
    tvCabBidLogLinkedCount: TcxGridDBColumn;
    tvCabBidLogFirstMeeting: TcxGridDBColumn;
    tvCabBidLogMeetingCount: TcxGridDBColumn;
    tvCabBidLogConJobRepMatch: TcxGridDBColumn;
    tvCabBidLogJobDescription: TcxGridDBColumn;
    tvCabBidLogAppSalesRep: TcxGridDBColumn;
    tvCabBidLogSSSalesRep: TcxGridDBColumn;
    tvCabBidLogSalesProbability: TcxGridDBColumn;
    tvCabBidLogJobPriceSchedule: TcxGridDBColumn;
    tvCabBidLogCabLeadWeeks: TcxGridDBColumn;
    tvCabBidLogLeadWeeks: TcxGridDBColumn;
    tvCabBidLogLeadTimeRank: TcxGridDBColumn;
    tvCabBidLogProposedSalesRep: TcxGridDBColumn;
    tvCabBidLogComment: TcxGridDBColumn;
    tvCabBidLogNewJobFolderStructure: TcxGridDBColumn;
    tvCabBidLogHasProductLines: TcxGridDBColumn;
    tvCabBidLogContractorID: TcxGridDBColumn;
    tvCabBidLogLeadType: TcxGridDBColumn;
    tvCabBidLogLFbid: TcxGridDBColumn;
    tvCabBidLogCabinetBidDate: TcxGridDBColumn;
    tvCabBidLogCabinetBidAmount: TcxGridDBColumn;
    tvCabBidLogActionTaken: TcxGridDBColumn;
    tvCabBidLogDaysFromLastFollowUp: TcxGridDBColumn;
    tvCabBidLogSchDaysBetweenFollowUp: TcxGridDBColumn;
    tvCabBidLogAccountManager: TcxGridDBColumn;
    dsCabBidLog: TDataSource;
    pmPeriod: TPopupMenu;
    GroupThisColumnByDay1: TMenuItem;
    GroupThisColumnByWeek1: TMenuItem;
    GroupThisColumnByMonth1: TMenuItem;
    GroupByQuarter1: TMenuItem;
    GroupThisColumnByYear1: TMenuItem;
    pmCabBidLog: TPopupMenu;
    OpenTaskTracking: TMenuItem;
    OpenCustomApps: TMenuItem;
    OpenSalesIssues: TMenuItem;
    N1: TMenuItem;
    JobFollowUpHistory1: TMenuItem;
    lvAppBidSoldLog: TcxGridLevel;
    tvAppBidSoldLog: TcxGridDBTableView;
    tvAppBidSoldLogJobID: TcxGridDBColumn;
    tvAppBidSoldLogJobNum: TcxGridDBColumn;
    tvAppBidSoldLogPart: TcxGridDBColumn;
    tvAppBidSoldLogJob_Name: TcxGridDBColumn;
    tvAppBidSoldLogApp_Job_ID: TcxGridDBColumn;
    tvAppBidSoldLogSold_Date: TcxGridDBColumn;
    tvAppBidSoldLogSold_Amount: TcxGridDBColumn;
    tvAppBidSoldLogFinalized_Date: TcxGridDBColumn;
    tvAppBidSoldLogFinalized_Amount: TcxGridDBColumn;
    tvAppBidSoldLogDeposit_Received: TcxGridDBColumn;
    tvAppBidSoldLogDeposit_Amount: TcxGridDBColumn;
    tvAppBidSoldLogOrdered_Date: TcxGridDBColumn;
    tvAppBidSoldLogSiteInspection_Scheduled: TcxGridDBColumn;
    tvAppBidSoldLogSiteInspection_Complete: TcxGridDBColumn;
    tvAppBidSoldLogSiteIssues_Count: TcxGridDBColumn;
    tvAppBidSoldLogSiteIssues_Sent: TcxGridDBColumn;
    tvAppBidSoldLogSiteIssues_Complete: TcxGridDBColumn;
    tvAppBidSoldLogDeliveryInstall_Scheduled: TcxGridDBColumn;
    tvAppBidSoldLogDeliveryInstall_Complete: TcxGridDBColumn;
    tvAppBidSoldLogInstallInspected_Scheduled: TcxGridDBColumn;
    tvAppBidSoldLogInstallInspected_Complete: TcxGridDBColumn;
    tvAppBidSoldLogLostBid_Date: TcxGridDBColumn;
    tvAppBidSoldLogLostBid_Reason: TcxGridDBColumn;
    tvAppBidSoldLogLostBid_Detail: TcxGridDBColumn;
    tvAppBidSoldLogLostBid_AwardedTo: TcxGridDBColumn;
    tvAppBidSoldLogLostBid_Comments: TcxGridDBColumn;
    tvAppBidSoldLogJobFolderLink: TcxGridDBColumn;
    tvAppBidSoldLogStage: TcxGridDBColumn;
    tvAppBidSoldLogContractor: TcxGridDBColumn;
    tvAppBidSoldLogJob_Location: TcxGridDBColumn;
    tvAppBidSoldLogCurrentPrice: TcxGridDBColumn;
    tvAppBidSoldLogComments: TcxGridDBColumn;
    tvAppBidSoldLogNextFollowup: TcxGridDBColumn;
    tvAppBidSoldLogLoggedIn_By: TcxGridDBColumn;
    tvAppBidSoldLogLoggedIn_Date: TcxGridDBColumn;
    tvAppBidSoldLogPaySent_Date: TcxGridDBColumn;
    tvAppBidSoldLogPaySent_Closed: TcxGridDBColumn;
    tvAppBidSoldLogPayReceived_Date: TcxGridDBColumn;
    tvAppBidSoldLogPayReceived_Closed: TcxGridDBColumn;
    tvAppBidSoldLogApplianceActionNeeded: TcxGridDBColumn;
    tvAppBidSoldLogCabinetJobStage: TcxGridDBColumn;
    tvAppBidSoldLogAccountManager: TcxGridDBColumn;
    tvAppBidSoldLogCurrentDate: TcxGridDBColumn;
    tvAppBidSoldLogDiscountAmount: TcxGridDBColumn;
    tvAppBidSoldLogSalesTaxAmount: TcxGridDBColumn;
    tvAppBidSoldLogFreightAmount: TcxGridDBColumn;
    tvAppBidSoldLogInstallAmount: TcxGridDBColumn;
    tvAppBidSoldLogProductAmount: TcxGridDBColumn;
    tvAppBidSoldLogOrder_Requested_Date: TcxGridDBColumn;
    tvAppBidSoldLogOrder_Available_Date: TcxGridDBColumn;
    tvAppBidSoldLogProductCost: TcxGridDBColumn;
    tvAppBidSoldLogProductPOCount: TcxGridDBColumn;
    tvAppBidSoldLogInstallCost: TcxGridDBColumn;
    tvAppBidSoldLogInstallPOCount: TcxGridDBColumn;
    tvAppBidSoldLogFirstMeeting: TcxGridDBColumn;
    tvAppBidSoldLogMeetingCount: TcxGridDBColumn;
    tvAppBidSoldLogRequested_By: TcxGridDBColumn;
    tvAppBidSoldLogRequested_Date: TcxGridDBColumn;
    tvAppBidSoldLogComplete_By: TcxGridDBColumn;
    tvAppBidSoldLogComplete_Date: TcxGridDBColumn;
    tvAppBidSoldLogBidSent_By: TcxGridDBColumn;
    tvAppBidSoldLogBidSent_Date: TcxGridDBColumn;
    tvAppBidSoldLogBidSent_Amount: TcxGridDBColumn;
    tvAppBidSoldLogName: TcxGridDBColumn;
    tvAppBidSoldLogAppSalesRep: TcxGridDBColumn;
    tvAppBidSoldLogCustomerJobStatus: TcxGridDBColumn;
    tvAppBidSoldLogContractorAppSalesRep: TcxGridDBColumn;
    tvAppBidSoldLogConAppRepMatch: TcxGridDBColumn;
    tvAppBidSoldLogSalesProbability: TcxGridDBColumn;
    tvAppBidSoldLogDescription: TcxGridDBColumn;
    dsAppBidSoldLog: TDataSource;
    lvSSBidSoldLog: TcxGridLevel;
    tvSSBidSoldLog: TcxGridDBTableView;
    tvSSBidSoldLogJobID: TcxGridDBColumn;
    tvSSBidSoldLogJobNum: TcxGridDBColumn;
    tvSSBidSoldLogPart: TcxGridDBColumn;
    tvSSBidSoldLogJob_Name: TcxGridDBColumn;
    tvSSBidSoldLogSales_Initial: TcxGridDBColumn;
    tvSSBidSoldLogCounterTopID: TcxGridDBColumn;
    tvSSBidSoldLogSold_Date: TcxGridDBColumn;
    tvSSBidSoldLogSold_Amount: TcxGridDBColumn;
    tvSSBidSoldLogFinalized_Date: TcxGridDBColumn;
    tvSSBidSoldLogFinalized_Amount: TcxGridDBColumn;
    tvSSBidSoldLogDeposit_Received: TcxGridDBColumn;
    tvSSBidSoldLogDeposit_Amount: TcxGridDBColumn;
    tvSSBidSoldLogOrdered_Date: TcxGridDBColumn;
    tvSSBidSoldLogOrderConfirmed_Date: TcxGridDBColumn;
    tvSSBidSoldLogInstallQuote_Sent: TcxGridDBColumn;
    tvSSBidSoldLogInstallQuote_Received: TcxGridDBColumn;
    tvSSBidSoldLogSiteInspection_Scheduled: TcxGridDBColumn;
    tvSSBidSoldLogSiteInspection_Complete: TcxGridDBColumn;
    tvSSBidSoldLogSiteIssues_Count: TcxGridDBColumn;
    tvSSBidSoldLogSiteIssues_Sent: TcxGridDBColumn;
    tvSSBidSoldLogSiteIssues_Complete: TcxGridDBColumn;
    tvSSBidSoldLogDeliveryInstall_Scheduled: TcxGridDBColumn;
    tvSSBidSoldLogDeliveryInstall_Complete: TcxGridDBColumn;
    tvSSBidSoldLogInstallInspected_Scheduled: TcxGridDBColumn;
    tvSSBidSoldLogInstallInspected_Complete: TcxGridDBColumn;
    tvSSBidSoldLogLostBid_Date: TcxGridDBColumn;
    tvSSBidSoldLogLostBid_Reason: TcxGridDBColumn;
    tvSSBidSoldLogLostBid_Detail: TcxGridDBColumn;
    tvSSBidSoldLogLostBid_AwardedTo: TcxGridDBColumn;
    tvSSBidSoldLogLostBid_Comments: TcxGridDBColumn;
    tvSSBidSoldLogJobFolderLink: TcxGridDBColumn;
    tvSSBidSoldLogStage: TcxGridDBColumn;
    tvSSBidSoldLogContractor: TcxGridDBColumn;
    tvSSBidSoldLogJob_Location: TcxGridDBColumn;
    tvSSBidSoldLogCurrentPrice: TcxGridDBColumn;
    tvSSBidSoldLogComments: TcxGridDBColumn;
    tvSSBidSoldLogTargetDelivery: TcxGridDBColumn;
    tvSSBidSoldLogNextFollowup: TcxGridDBColumn;
    tvSSBidSoldLogLoggedIn_By: TcxGridDBColumn;
    tvSSBidSoldLogLoggedIn_Date: TcxGridDBColumn;
    tvSSBidSoldLogReviewPM_Date: TcxGridDBColumn;
    tvSSBidSoldLogPaySent_Date: TcxGridDBColumn;
    tvSSBidSoldLogPaySent_Closed: TcxGridDBColumn;
    tvSSBidSoldLogPayReceived_Date: TcxGridDBColumn;
    tvSSBidSoldLogPayReceived_Closed: TcxGridDBColumn;
    tvSSBidSoldLogCounterTopActionNeeded: TcxGridDBColumn;
    tvSSBidSoldLogCabinetJobStage: TcxGridDBColumn;
    tvSSBidSoldLogPDSSalesRep: TcxGridDBColumn;
    tvSSBidSoldLogCurrentDate: TcxGridDBColumn;
    tvSSBidSoldLogCommitted_Delivery_Date: TcxGridDBColumn;
    tvSSBidSoldLogMaterials_Delivered: TcxGridDBColumn;
    tvSSBidSoldLogClosed_By_Payment: TcxGridDBColumn;
    tvSSBidSoldLogClosedByPaymentUser: TcxGridDBColumn;
    tvSSBidSoldLogClosedByPaymentDate: TcxGridDBColumn;
    tvSSBidSoldLogFirstMeeting: TcxGridDBColumn;
    tvSSBidSoldLogMeetingCount: TcxGridDBColumn;
    tvSSBidSoldLogDescription: TcxGridDBColumn;
    tvSSBidSoldLogCustomerJobStatus: TcxGridDBColumn;
    tvSSBidSoldLogCabinetJobStageDate: TcxGridDBColumn;
    tvSSBidSoldLogCabinetJobStageAmount: TcxGridDBColumn;
    tvSSBidSoldLogRequested_By: TcxGridDBColumn;
    tvSSBidSoldLogRequested_Date: TcxGridDBColumn;
    tvSSBidSoldLogComplete_By: TcxGridDBColumn;
    tvSSBidSoldLogComplete_Date: TcxGridDBColumn;
    tvSSBidSoldLogBidSent_By: TcxGridDBColumn;
    tvSSBidSoldLogBidSent_Date: TcxGridDBColumn;
    tvSSBidSoldLogBidSent_Amount: TcxGridDBColumn;
    tvSSBidSoldLogProductCost: TcxGridDBColumn;
    tvSSBidSoldLogProductPOCount: TcxGridDBColumn;
    tvSSBidSoldLogInstallCost: TcxGridDBColumn;
    tvSSBidSoldLogInstallPOCount: TcxGridDBColumn;
    tvSSBidSoldLogContractorCFSalesRep: TcxGridDBColumn;
    tvSSBidSoldLogConSSRepMatch: TcxGridDBColumn;
    tvSSBidSoldLogSalesProbability: TcxGridDBColumn;
    tvSSBidSoldLogPriceSchedule: TcxGridDBColumn;
    dsSSBidSoldLog: TDataSource;
    Reports1: TMenuItem;
    ContractorFollowUps1: TMenuItem;
    ProductLineOverview1: TMenuItem;
    JvCreateProcess: TJvCreateProcess;
    BidFollowUpReport1: TMenuItem;
    ApplianceFollowUpReport1: TMenuItem;
    SolidSurfaceFollowUpReport1: TMenuItem;
    FloorFollowUpReport1: TMenuItem;
    DesignServicesFollowUpReport1: TMenuItem;
    WindowCoveringsFollowUpReport1: TMenuItem;
    lvNewBidLog: TcxGridLevel;
    tvNewBidLog: TcxGridDBTableView;
    dsNewBidLog: TDataSource;
    tvNewBidLogID: TcxGridDBColumn;
    tvNewBidLogJobNum: TcxGridDBColumn;
    tvNewBidLogPart: TcxGridDBColumn;
    tvNewBidLogUserID: TcxGridDBColumn;
    tvNewBidLogJob_Name: TcxGridDBColumn;
    tvNewBidLogContractor: TcxGridDBColumn;
    tvNewBidLogJob_Location: TcxGridDBColumn;
    tvNewBidLogloggedin: TcxGridDBColumn;
    tvNewBidLogLastFollowUpComment: TcxGridDBColumn;
    tvNewBidLogDesignStage: TcxGridDBColumn;
    tvNewBidLogCabinetJobStage: TcxGridDBColumn;
    tvNewBidLogCounterTopStage: TcxGridDBColumn;
    tvNewBidLogApplianceStage: TcxGridDBColumn;
    tvNewBidLogFloorStage: TcxGridDBColumn;
    tvNewBidLogWindowStage: TcxGridDBColumn;
    tvNewBidLogStage: TcxGridDBColumn;
    tvNewBidLogDSSalesRep: TcxGridDBColumn;
    tvNewBidLogCabSalesRep: TcxGridDBColumn;
    tvNewBidLogSSSalesRep: TcxGridDBColumn;
    tvNewBidLogAppSalesRep: TcxGridDBColumn;
    tvNewBidLogFLSalesRep: TcxGridDBColumn;
    tvNewBidLogWCSalesRep: TcxGridDBColumn;
    srStage: TcxStyleRepository;
    styNoBid: TcxStyle;
    styQualify: TcxStyle;
    styBid: TcxStyle;
    styLost: TcxStyle;
    stySold: TcxStyle;
    pmContractor: TPopupMenu;
    ContractorFollowUpHistory1: TMenuItem;
    cxGridPopupMenu1: TcxGridPopupMenu;
    btnNewContractor: TToolButton;
    ToolButton2: TToolButton;
    ContractorOpenClosedReason1: TMenuItem;
    tvContractorsContractorStage: TcxGridDBColumn;
    tvContractorsContractorStatus: TcxGridDBColumn;
    tvContractorsContractorOpenClosed: TcxGridDBColumn;
    tvContractors2022_Finalized_Sales: TcxGridDBColumn;
    tvContractorsFirstBidDate: TcxGridDBColumn;
    tvContractorsFirstBidAmount: TcxGridDBColumn;
    tvContractorsFirstSoldDate: TcxGridDBColumn;
    tvContractorsFirstSoldAmount: TcxGridDBColumn;
    tvContractorsFirstFinalizedDate: TcxGridDBColumn;
    tvContractorsFirstFinalizedAmount: TcxGridDBColumn;
    tvContractorsLastBidDate: TcxGridDBColumn;
    tvContractorsLastBidAmount: TcxGridDBColumn;
    tvContractorsLastSoldDate: TcxGridDBColumn;
    tvContractorsLastSoldAmount: TcxGridDBColumn;
    tvContractorsLastFinalizedDate: TcxGridDBColumn;
    tvContractorsLastFinalizedAmount: TcxGridDBColumn;
    N3: TMenuItem;
    UpdateContractor1stBidSoldFinalized1: TMenuItem;
    btnDateRange: TToolButton;
    lvJobDups: TcxGridLevel;
    tvJobDups: TcxGridDBTableView;
    dsJobDups: TDataSource;
    tvJobDupsJobID: TcxGridDBColumn;
    tvJobDupsJobNum: TcxGridDBColumn;
    tvJobDupsPart: TcxGridDBColumn;
    tvJobDupsContractorID: TcxGridDBColumn;
    tvJobDupsContractor: TcxGridDBColumn;
    tvJobDupsCustomerJobStatus: TcxGridDBColumn;
    tvJobDupsArchitectID: TcxGridDBColumn;
    tvJobDupsArcitect: TcxGridDBColumn;
    tvJobDupsDesignerID: TcxGridDBColumn;
    tvJobDupsDesigner: TcxGridDBColumn;
    tvJobDupsJob_Name: TcxGridDBColumn;
    tvJobDupsStreet_Num: TcxGridDBColumn;
    tvJobDupsStreet_Name: TcxGridDBColumn;
    tvJobDupsJob_Location: TcxGridDBColumn;
    tvJobDupsAccountManagerID: TcxGridDBColumn;
    tvJobDupsJobAcctManager: TcxGridDBColumn;
    tvJobDupsSales_Initial: TcxGridDBColumn;
    tvJobDupsLoginDate: TcxGridDBColumn;
    tvJobDupsCabinetJobStage: TcxGridDBColumn;
    tvJobDupsCurrentDate: TcxGridDBColumn;
    tvJobDupsCurrentAmount: TcxGridDBColumn;
    tvJobDupsCurrentLF: TcxGridDBColumn;
    tvJobDupsPermitID: TcxGridDBColumn;
    tvJobDupsPossibleMatches: TcxGridDBColumn;
    tvJobDupsLinkedCount: TcxGridDBColumn;
    tvJobDupsClosedReason: TcxGridDBColumn;
    tvJobDupsClosedDetail: TcxGridDBColumn;
    tvJobDupsBidDate: TcxGridDBColumn;
    tvJobDupsSoldDate: TcxGridDBColumn;
    tvJobDupsFinalizedDate: TcxGridDBColumn;
    tvJobDupsBidAmount: TcxGridDBColumn;
    tvJobDupsSoldAmount: TcxGridDBColumn;
    tvJobDupsFinalizedAmount: TcxGridDBColumn;
    tvJobDupsGrossFinalizedAmount: TcxGridDBColumn;
    pmJobDups: TPopupMenu;
    ProductInputForm1: TMenuItem;
    PermitForm1: TMenuItem;
    tvJobDupsDescription: TcxGridDBColumn;
    tvJobDupsProjectType: TcxGridDBColumn;
    tvJobDupsBidLF: TcxGridDBColumn;
    tvJobDupsSoldLF: TcxGridDBColumn;
    tvJobDupsFinalizedFL: TcxGridDBColumn;
    tvJobDupsGrossFinalizedLF: TcxGridDBColumn;
    tvJobDupsClosedDate: TcxGridDBColumn;
    tvContractorsPermitRanking1and2: TcxGridDBColumn;
    ViewOpenPermits1: TMenuItem;
    PermitClosedReasons1: TMenuItem;
    lvDSBidSoldLog: TcxGridLevel;
    tvDSBidSoldLog: TcxGridDBTableView;
    dsDSBidSoldLog: TDataSource;
    tvDSBidSoldLogJobID: TcxGridDBColumn;
    tvDSBidSoldLogJobNum: TcxGridDBColumn;
    tvDSBidSoldLogPart: TcxGridDBColumn;
    tvDSBidSoldLogJob_Name: TcxGridDBColumn;
    tvDSBidSoldLogSales_Initial: TcxGridDBColumn;
    tvDSBidSoldLogDesignID: TcxGridDBColumn;
    tvDSBidSoldLogSold_Date: TcxGridDBColumn;
    tvDSBidSoldLogSold_Amount: TcxGridDBColumn;
    tvDSBidSoldLogFinalized_Date: TcxGridDBColumn;
    tvDSBidSoldLogFinalized_Amount: TcxGridDBColumn;
    tvDSBidSoldLogDeposit_Received: TcxGridDBColumn;
    tvDSBidSoldLogDeposit_Amount: TcxGridDBColumn;
    tvDSBidSoldLogOrdered_Date: TcxGridDBColumn;
    tvDSBidSoldLogOrderConfirmed_Date: TcxGridDBColumn;
    tvDSBidSoldLogInstallQuote_Sent: TcxGridDBColumn;
    tvDSBidSoldLogInstallQuote_Received: TcxGridDBColumn;
    tvDSBidSoldLogSiteInspection_Scheduled: TcxGridDBColumn;
    tvDSBidSoldLogSiteInspection_Complete: TcxGridDBColumn;
    tvDSBidSoldLogSiteIssues_Count: TcxGridDBColumn;
    tvDSBidSoldLogSiteIssues_Sent: TcxGridDBColumn;
    tvDSBidSoldLogSiteIssues_Complete: TcxGridDBColumn;
    tvDSBidSoldLogDeliveryInstall_Scheduled: TcxGridDBColumn;
    tvDSBidSoldLogDeliveryInstall_Complete: TcxGridDBColumn;
    tvDSBidSoldLogInstallInspected_Scheduled: TcxGridDBColumn;
    tvDSBidSoldLogInstallInspected_Complete: TcxGridDBColumn;
    tvDSBidSoldLogLostBid_Date: TcxGridDBColumn;
    tvDSBidSoldLogLostBid_Reason: TcxGridDBColumn;
    tvDSBidSoldLogLostBid_Detail: TcxGridDBColumn;
    tvDSBidSoldLogLostBid_AwardedTo: TcxGridDBColumn;
    tvDSBidSoldLogLostBid_Comments: TcxGridDBColumn;
    tvDSBidSoldLogJobFolderLink: TcxGridDBColumn;
    tvDSBidSoldLogStage: TcxGridDBColumn;
    tvDSBidSoldLogContractor: TcxGridDBColumn;
    tvDSBidSoldLogJob_Location: TcxGridDBColumn;
    tvDSBidSoldLogCurrentPrice: TcxGridDBColumn;
    tvDSBidSoldLogComments: TcxGridDBColumn;
    tvDSBidSoldLogTargetDelivery: TcxGridDBColumn;
    tvDSBidSoldLogNextFollowup: TcxGridDBColumn;
    tvDSBidSoldLogLoggedIn_By: TcxGridDBColumn;
    tvDSBidSoldLogLoggedIn_Date: TcxGridDBColumn;
    tvDSBidSoldLogReviewPM_Date: TcxGridDBColumn;
    tvDSBidSoldLogPaySent_Date: TcxGridDBColumn;
    tvDSBidSoldLogPaySent_Closed: TcxGridDBColumn;
    tvDSBidSoldLogPayReceived_Date: TcxGridDBColumn;
    tvDSBidSoldLogPayReceived_Closed: TcxGridDBColumn;
    tvDSBidSoldLogDesignActionNeeded: TcxGridDBColumn;
    tvDSBidSoldLogCabinetJobStage: TcxGridDBColumn;
    tvDSBidSoldLogPDSSalesRep: TcxGridDBColumn;
    tvDSBidSoldLogCurrentDate: TcxGridDBColumn;
    tvDSBidSoldLogCommitted_Delivery_Date: TcxGridDBColumn;
    tvDSBidSoldLogClosed_By_Payment: TcxGridDBColumn;
    tvDSBidSoldLogClosedByPaymentUser: TcxGridDBColumn;
    tvDSBidSoldLogClosedByPaymentDate: TcxGridDBColumn;
    tvDSBidSoldLogFirstMeeting: TcxGridDBColumn;
    tvDSBidSoldLogMeetingCount: TcxGridDBColumn;
    tvDSBidSoldLogDescription: TcxGridDBColumn;
    tvDSBidSoldLogCustomerJobStatus: TcxGridDBColumn;
    tvDSBidSoldLogCabinetJobStageDate: TcxGridDBColumn;
    tvDSBidSoldLogCabinetJobStageAmount: TcxGridDBColumn;
    tvDSBidSoldLogRequested_By: TcxGridDBColumn;
    tvDSBidSoldLogRequested_Date: TcxGridDBColumn;
    tvDSBidSoldLogComplete_By: TcxGridDBColumn;
    tvDSBidSoldLogComplete_Date: TcxGridDBColumn;
    tvDSBidSoldLogBidSent_By: TcxGridDBColumn;
    tvDSBidSoldLogBidSent_Date: TcxGridDBColumn;
    tvDSBidSoldLogBidSent_Amount: TcxGridDBColumn;
    tvDSBidSoldLogProductCost: TcxGridDBColumn;
    tvDSBidSoldLogProductPOCount: TcxGridDBColumn;
    tvDSBidSoldLogInstallCost: TcxGridDBColumn;
    tvDSBidSoldLogInstallPOCount: TcxGridDBColumn;
    tvDSBidSoldLogContractorDSSalesRep: TcxGridDBColumn;
    tvDSBidSoldLogConDSRepMatch: TcxGridDBColumn;
    tvDSBidSoldLogSalesProbability: TcxGridDBColumn;
    dsFLBidSoldLog: TDataSource;
    lvFLBidSoldLog: TcxGridLevel;
    tvFLBidSoldLog: TcxGridDBTableView;
    tvFLBidSoldLogJobID: TcxGridDBColumn;
    tvFLBidSoldLogJobNum: TcxGridDBColumn;
    tvFLBidSoldLogPart: TcxGridDBColumn;
    tvFLBidSoldLogJob_Name: TcxGridDBColumn;
    tvFLBidSoldLogSales_Initial: TcxGridDBColumn;
    tvFLBidSoldLogDesignID: TcxGridDBColumn;
    tvFLBidSoldLogSold_Date: TcxGridDBColumn;
    tvFLBidSoldLogSold_Amount: TcxGridDBColumn;
    tvFLBidSoldLogFinalized_Date: TcxGridDBColumn;
    tvFLBidSoldLogFinalized_Amount: TcxGridDBColumn;
    tvFLBidSoldLogDeposit_Received: TcxGridDBColumn;
    tvFLBidSoldLogDeposit_Amount: TcxGridDBColumn;
    tvFLBidSoldLogOrdered_Date: TcxGridDBColumn;
    tvFLBidSoldLogOrderConfirmed_Date: TcxGridDBColumn;
    tvFLBidSoldLogInstallQuote_Sent: TcxGridDBColumn;
    tvFLBidSoldLogInstallQuote_Received: TcxGridDBColumn;
    tvFLBidSoldLogSiteInspection_Scheduled: TcxGridDBColumn;
    tvFLBidSoldLogSiteInspection_Complete: TcxGridDBColumn;
    tvFLBidSoldLogSiteIssues_Count: TcxGridDBColumn;
    tvFLBidSoldLogSiteIssues_Sent: TcxGridDBColumn;
    tvFLBidSoldLogSiteIssues_Complete: TcxGridDBColumn;
    tvFLBidSoldLogDeliveryInstall_Scheduled: TcxGridDBColumn;
    tvFLBidSoldLogDeliveryInstall_Complete: TcxGridDBColumn;
    tvFLBidSoldLogInstallInspected_Scheduled: TcxGridDBColumn;
    tvFLBidSoldLogInstallInspected_Complete: TcxGridDBColumn;
    tvFLBidSoldLogLostBid_Date: TcxGridDBColumn;
    tvFLBidSoldLogLostBid_Reason: TcxGridDBColumn;
    tvFLBidSoldLogLostBid_Detail: TcxGridDBColumn;
    tvFLBidSoldLogLostBid_AwardedTo: TcxGridDBColumn;
    tvFLBidSoldLogLostBid_Comments: TcxGridDBColumn;
    tvFLBidSoldLogJobFolderLink: TcxGridDBColumn;
    tvFLBidSoldLogStage: TcxGridDBColumn;
    tvFLBidSoldLogContractor: TcxGridDBColumn;
    tvFLBidSoldLogJob_Location: TcxGridDBColumn;
    tvFLBidSoldLogCurrentPrice: TcxGridDBColumn;
    tvFLBidSoldLogComments: TcxGridDBColumn;
    tvFLBidSoldLogTargetDelivery: TcxGridDBColumn;
    tvFLBidSoldLogNextFollowup: TcxGridDBColumn;
    tvFLBidSoldLogLoggedIn_By: TcxGridDBColumn;
    tvFLBidSoldLogLoggedIn_Date: TcxGridDBColumn;
    tvFLBidSoldLogReviewPM_Date: TcxGridDBColumn;
    tvFLBidSoldLogPaySent_Date: TcxGridDBColumn;
    tvFLBidSoldLogPaySent_Closed: TcxGridDBColumn;
    tvFLBidSoldLogPayReceived_Date: TcxGridDBColumn;
    tvFLBidSoldLogPayReceived_Closed: TcxGridDBColumn;
    tvFLBidSoldLogDesignActionNeeded: TcxGridDBColumn;
    tvFLBidSoldLogCabinetJobStage: TcxGridDBColumn;
    tvFLBidSoldLogPDSSalesRep: TcxGridDBColumn;
    tvFLBidSoldLogCurrentDate: TcxGridDBColumn;
    tvFLBidSoldLogCommitted_Delivery_Date: TcxGridDBColumn;
    tvFLBidSoldLogClosed_By_Payment: TcxGridDBColumn;
    tvFLBidSoldLogClosedByPaymentUser: TcxGridDBColumn;
    tvFLBidSoldLogClosedByPaymentDate: TcxGridDBColumn;
    tvFLBidSoldLogFirstMeeting: TcxGridDBColumn;
    tvFLBidSoldLogMeetingCount: TcxGridDBColumn;
    tvFLBidSoldLogDescription: TcxGridDBColumn;
    tvFLBidSoldLogCustomerJobStatus: TcxGridDBColumn;
    tvFLBidSoldLogCabinetJobStageDate: TcxGridDBColumn;
    tvFLBidSoldLogCabinetJobStageAmount: TcxGridDBColumn;
    tvFLBidSoldLogRequested_By: TcxGridDBColumn;
    tvFLBidSoldLogRequested_Date: TcxGridDBColumn;
    tvFLBidSoldLogComplete_By: TcxGridDBColumn;
    tvFLBidSoldLogComplete_Date: TcxGridDBColumn;
    tvFLBidSoldLogBidSent_By: TcxGridDBColumn;
    tvFLBidSoldLogBidSent_Date: TcxGridDBColumn;
    tvFLBidSoldLogBidSent_Amount: TcxGridDBColumn;
    tvFLBidSoldLogProductCost: TcxGridDBColumn;
    tvFLBidSoldLogProductPOCount: TcxGridDBColumn;
    tvFLBidSoldLogInstallCost: TcxGridDBColumn;
    tvFLBidSoldLogInstallPOCount: TcxGridDBColumn;
    tvFLBidSoldLogContractorCFSalesRep: TcxGridDBColumn;
    tvFLBidSoldLogConCFRepMatch: TcxGridDBColumn;
    tvFLBidSoldLogSalesProbability: TcxGridDBColumn;
    dsArchitects: TDataSource;
    lvArchitects: TcxGridLevel;
    tvArchitects: TcxGridDBTableView;
    tvArchitectsName: TcxGridDBColumn;
    tvArchitectsOwner: TcxGridDBColumn;
    tvArchitectsOffice_Location: TcxGridDBColumn;
    tvArchitectsSales_Person: TcxGridDBColumn;
    tvArchitectsNext_Follow_Up: TcxGridDBColumn;
    tvArchitectsLeadTimeRank: TcxGridDBColumn;
    tvArchitectsLast_Years_Volume: TcxGridDBColumn;
    tvArchitectsStatus: TcxGridDBColumn;
    tvArchitectsLoggedInBy: TcxGridDBColumn;
    tvArchitectsLogInDate: TcxGridDBColumn;
    tvArchitectsLastChangedBy: TcxGridDBColumn;
    tvArchitectsLastChangeDate: TcxGridDBColumn;
    tvArchitectsNotesToAdmin: TcxGridDBColumn;
    tvArchitectsLicenseNumber: TcxGridDBColumn;
    tvArchitectsLead_Provider: TcxGridDBColumn;
    tvArchitectsLead_Category: TcxGridDBColumn;
    tvArchitectsLead_Source: TcxGridDBColumn;
    tvArchitectsBilling_Terms: TcxGridDBColumn;
    tvArchitectsStatusDetail: TcxGridDBColumn;
    tvArchitectsID: TcxGridDBColumn;
    tvArchitectsCustomer_Type: TcxGridDBColumn;
    tvArchitectsJob_Site_Signs_Approved: TcxGridDBColumn;
    tvArchitectsLast_12_Mo_Finalized_Sales: TcxGridDBColumn;
    tvArchitectsLast_24_mo_Finalized_Sales: TcxGridDBColumn;
    tvArchitectsActive_Bid_Amount: TcxGridDBColumn;
    tvArchitectsActive_Sales_Amount: TcxGridDBColumn;
    tvArchitectsLead_Type: TcxGridDBColumn;
    tvArchitectsFirstFinalizedSalesDate: TcxGridDBColumn;
    tvArchitectsTotalBidAmount: TcxGridDBColumn;
    tvArchitectsTotalSalesAmount: TcxGridDBColumn;
    tvArchitectsProject_Coord: TcxGridDBColumn;
    tvArchitectsTotal_Finalized_Sales: TcxGridDBColumn;
    tvArchitectsStatus_Note: TcxGridDBColumn;
    tvArchitectsArea_Region: TcxGridDBColumn;
    tvArchitectsStage_Last_Change_DT: TcxGridDBColumn;
    tvArchitectsLastAssignedDate: TcxGridDBColumn;
    tvArchitectsPriority: TcxGridDBColumn;
    tvArchitectsStreet_Number: TcxGridDBColumn;
    tvArchitectsStreet_Name: TcxGridDBColumn;
    tvArchitectsAddress2: TcxGridDBColumn;
    tvArchitectsState: TcxGridDBColumn;
    tvArchitectsZip: TcxGridDBColumn;
    tvArchitectsPhone: TcxGridDBColumn;
    tvArchitectsCurrent_Years_Volume: TcxGridDBColumn;
    tvArchitectsRegion: TcxGridDBColumn;
    tvArchitectsSales_Person_Last_Assigned: TcxGridDBColumn;
    tvArchitectsBusinessProfile: TcxGridDBColumn;
    tvArchitectsLast_Posted_Status: TcxGridDBColumn;
    tvArchitectsLast_Posted_Stage: TcxGridDBColumn;
    tvArchitectsLast_Edit_Date: TcxGridDBColumn;
    tvArchitectsTotal_Lost_Bid: TcxGridDBColumn;
    tvArchitectsLast_Status_Comment: TcxGridDBColumn;
    tvArchitectsLast_Status_Date: TcxGridDBColumn;
    tvArchitectsPrimary_Const_Type: TcxGridDBColumn;
    tvArchitectsAreas: TcxGridDBColumn;
    tvArchitectsProjectValues: TcxGridDBColumn;
    tvArchitectsProjectsPerYear: TcxGridDBColumn;
    tvArchitectsUsesDesigner: TcxGridDBColumn;
    tvArchitectsCompanyFit: TcxGridDBColumn;
    tvArchitectsBuyingProfile_Comments: TcxGridDBColumn;
    tvArchitectsPrimaryContactID: TcxGridDBColumn;
    tvArchitectsSubmit_Proposal_To: TcxGridDBColumn;
    tvArchitectsPrevious_Cabinet_Suppliers: TcxGridDBColumn;
    tvArchitectsYearsInBusiness: TcxGridDBColumn;
    tvArchitectsShowroomVisit: TcxGridDBColumn;
    tvArchitectsAvgCabCost: TcxGridDBColumn;
    tvArchitectsUsesCabs: TcxGridDBColumn;
    tvArchitectsUsesSelections: TcxGridDBColumn;
    tvArchitectsUsesCounters: TcxGridDBColumn;
    tvArchitectsUsesFlooring: TcxGridDBColumn;
    tvArchitectsUsesAppliances: TcxGridDBColumn;
    tvArchitectsUsesWindowCovers: TcxGridDBColumn;
    tvArchitectsServiceComments: TcxGridDBColumn;
    tvArchitectsPDSTargetCustomer: TcxGridDBColumn;
    tvArchitectsPrivateTourDate: TcxGridDBColumn;
    tvArchitectsLastFollowupComment: TcxGridDBColumn;
    tvArchitectsBusinessFolderLink: TcxGridDBColumn;
    tvArchitectsJobCount: TcxGridDBColumn;
    tvArchitectsMeetingCount: TcxGridDBColumn;
    pmFollowUps: TPopupMenu;
    MenuItem16: TMenuItem;
    lvDesigners: TcxGridLevel;
    tvDesigners: TcxGridDBTableView;
    dsDesigners: TDataSource;
    tvDesignersName: TcxGridDBColumn;
    tvDesignersOwner: TcxGridDBColumn;
    tvDesignersOffice_Location: TcxGridDBColumn;
    tvDesignersSales_Person: TcxGridDBColumn;
    tvDesignersNext_Follow_Up: TcxGridDBColumn;
    tvDesignersLeadTimeRank: TcxGridDBColumn;
    tvDesignersLast_Years_Volume: TcxGridDBColumn;
    tvDesignersStatus: TcxGridDBColumn;
    tvDesignersLoggedInBy: TcxGridDBColumn;
    tvDesignersLogInDate: TcxGridDBColumn;
    tvDesignersLastChangedBy: TcxGridDBColumn;
    tvDesignersLastChangeDate: TcxGridDBColumn;
    tvDesignersNotesToAdmin: TcxGridDBColumn;
    tvDesignersLicenseNumber: TcxGridDBColumn;
    tvDesignersLead_Provider: TcxGridDBColumn;
    tvDesignersLead_Category: TcxGridDBColumn;
    tvDesignersLead_Source: TcxGridDBColumn;
    tvDesignersBilling_Terms: TcxGridDBColumn;
    tvDesignersStatusDetail: TcxGridDBColumn;
    tvDesignersID: TcxGridDBColumn;
    tvDesignersCustomer_Type: TcxGridDBColumn;
    tvDesignersJob_Site_Signs_Approved: TcxGridDBColumn;
    tvDesignersLast_12_Mo_Finalized_Sales: TcxGridDBColumn;
    tvDesignersLast_24_mo_Finalized_Sales: TcxGridDBColumn;
    tvDesignersActive_Bid_Amount: TcxGridDBColumn;
    tvDesignersActive_Sales_Amount: TcxGridDBColumn;
    tvDesignersLead_Type: TcxGridDBColumn;
    tvDesignersFirstFinalizedSalesDate: TcxGridDBColumn;
    tvDesignersTotalBidAmount: TcxGridDBColumn;
    tvDesignersTotalSalesAmount: TcxGridDBColumn;
    tvDesignersProject_Coord: TcxGridDBColumn;
    tvDesignersTotal_Finalized_Sales: TcxGridDBColumn;
    tvDesignersStatus_Note: TcxGridDBColumn;
    tvDesignersArea_Region: TcxGridDBColumn;
    tvDesignersStage_Last_Change_DT: TcxGridDBColumn;
    tvDesignersLastAssignedDate: TcxGridDBColumn;
    tvDesignersPriority: TcxGridDBColumn;
    tvDesignersStreet_Number: TcxGridDBColumn;
    tvDesignersStreet_Name: TcxGridDBColumn;
    tvDesignersAddress2: TcxGridDBColumn;
    tvDesignersState: TcxGridDBColumn;
    tvDesignersZip: TcxGridDBColumn;
    tvDesignersPhone: TcxGridDBColumn;
    tvDesignersCurrent_Years_Volume: TcxGridDBColumn;
    tvDesignersRegion: TcxGridDBColumn;
    tvDesignersSales_Person_Last_Assigned: TcxGridDBColumn;
    tvDesignersBusinessProfile: TcxGridDBColumn;
    tvDesignersLast_Posted_Status: TcxGridDBColumn;
    tvDesignersLast_Posted_Stage: TcxGridDBColumn;
    tvDesignersLast_Edit_Date: TcxGridDBColumn;
    tvDesignersTotal_Lost_Bid: TcxGridDBColumn;
    tvDesignersLast_Status_Comment: TcxGridDBColumn;
    tvDesignersLast_Status_Date: TcxGridDBColumn;
    tvDesignersPrimary_Const_Type: TcxGridDBColumn;
    tvDesignersAreas: TcxGridDBColumn;
    tvDesignersProjectValues: TcxGridDBColumn;
    tvDesignersProjectsPerYear: TcxGridDBColumn;
    tvDesignersUsesDesigner: TcxGridDBColumn;
    tvDesignersCompanyFit: TcxGridDBColumn;
    tvDesignersBuyingProfile_Comments: TcxGridDBColumn;
    tvDesignersPrimaryContactID: TcxGridDBColumn;
    tvDesignersSubmit_Proposal_To: TcxGridDBColumn;
    tvDesignersPrevious_Cabinet_Suppliers: TcxGridDBColumn;
    tvDesignersYearsInBusiness: TcxGridDBColumn;
    tvDesignersShowroomVisit: TcxGridDBColumn;
    tvDesignersAvgCabCost: TcxGridDBColumn;
    tvDesignersUsesCabs: TcxGridDBColumn;
    tvDesignersUsesSelections: TcxGridDBColumn;
    tvDesignersUsesCounters: TcxGridDBColumn;
    tvDesignersUsesFlooring: TcxGridDBColumn;
    tvDesignersUsesAppliances: TcxGridDBColumn;
    tvDesignersUsesWindowCovers: TcxGridDBColumn;
    tvDesignersServiceComments: TcxGridDBColumn;
    tvDesignersPDSTargetCustomer: TcxGridDBColumn;
    tvDesignersPrivateTourDate: TcxGridDBColumn;
    tvDesignersLastFollowupComment: TcxGridDBColumn;
    tvDesignersBusinessFolderLink: TcxGridDBColumn;
    tvDesignersJobCount: TcxGridDBColumn;
    tvDesignersMeetingCount: TcxGridDBColumn;
    tvArchitectsLast_36_Mo_Finalized_Sales: TcxGridDBColumn;
    tvDesignersLast_36_Mo_Finalized_Sales: TcxGridDBColumn;
    dsWCBidSoldLog: TDataSource;
    lvWCBidSoldLog: TcxGridLevel;
    tvWCBidSoldLog: TcxGridDBTableView;
    tvWCBidSoldLogJobID: TcxGridDBColumn;
    tvWCBidSoldLogJobNum: TcxGridDBColumn;
    tvWCBidSoldLogPart: TcxGridDBColumn;
    tvWCBidSoldLogJob_Name: TcxGridDBColumn;
    tvWCBidSoldLogSales_Initial: TcxGridDBColumn;
    tvWCBidSoldLogWindowID: TcxGridDBColumn;
    tvWCBidSoldLogSold_Date: TcxGridDBColumn;
    tvWCBidSoldLogSold_Amount: TcxGridDBColumn;
    tvWCBidSoldLogFinalized_Date: TcxGridDBColumn;
    tvWCBidSoldLogFinalized_Amount: TcxGridDBColumn;
    tvWCBidSoldLogDeposit_Received: TcxGridDBColumn;
    tvWCBidSoldLogDeposit_Amount: TcxGridDBColumn;
    tvWCBidSoldLogOrdered_Date: TcxGridDBColumn;
    tvWCBidSoldLogOrderConfirmed_Date: TcxGridDBColumn;
    tvWCBidSoldLogInstallQuote_Sent: TcxGridDBColumn;
    tvWCBidSoldLogInstallQuote_Received: TcxGridDBColumn;
    tvWCBidSoldLogSiteInspection_Scheduled: TcxGridDBColumn;
    tvWCBidSoldLogSiteInspection_Complete: TcxGridDBColumn;
    tvWCBidSoldLogSiteIssues_Count: TcxGridDBColumn;
    tvWCBidSoldLogSiteIssues_Sent: TcxGridDBColumn;
    tvWCBidSoldLogSiteIssues_Complete: TcxGridDBColumn;
    tvWCBidSoldLogDeliveryInstall_Scheduled: TcxGridDBColumn;
    tvWCBidSoldLogDeliveryInstall_Complete: TcxGridDBColumn;
    tvWCBidSoldLogInstallInspected_Scheduled: TcxGridDBColumn;
    tvWCBidSoldLogInstallInspected_Complete: TcxGridDBColumn;
    tvWCBidSoldLogLostBid_Date: TcxGridDBColumn;
    tvWCBidSoldLogLostBid_Reason: TcxGridDBColumn;
    tvWCBidSoldLogLostBid_Detail: TcxGridDBColumn;
    tvWCBidSoldLogLostBid_AwardedTo: TcxGridDBColumn;
    tvWCBidSoldLogLostBid_Comments: TcxGridDBColumn;
    tvWCBidSoldLogJobFolderLink: TcxGridDBColumn;
    tvWCBidSoldLogStage: TcxGridDBColumn;
    tvWCBidSoldLogContractor: TcxGridDBColumn;
    tvWCBidSoldLogJob_Location: TcxGridDBColumn;
    tvWCBidSoldLogCurrentPrice: TcxGridDBColumn;
    tvWCBidSoldLogComments: TcxGridDBColumn;
    tvWCBidSoldLogTargetDelivery: TcxGridDBColumn;
    tvWCBidSoldLogNextFollowup: TcxGridDBColumn;
    tvWCBidSoldLogLoggedIn_By: TcxGridDBColumn;
    tvWCBidSoldLogLoggedIn_Date: TcxGridDBColumn;
    tvWCBidSoldLogReviewPM_Date: TcxGridDBColumn;
    tvWCBidSoldLogPaySent_Date: TcxGridDBColumn;
    tvWCBidSoldLogPaySent_Closed: TcxGridDBColumn;
    tvWCBidSoldLogPayReceived_Date: TcxGridDBColumn;
    tvWCBidSoldLogPayReceived_Closed: TcxGridDBColumn;
    tvWCBidSoldLogWindowActionNeeded: TcxGridDBColumn;
    tvWCBidSoldLogCabinetJobStage: TcxGridDBColumn;
    tvWCBidSoldLogPDSSalesRep: TcxGridDBColumn;
    tvWCBidSoldLogCurrentDate: TcxGridDBColumn;
    tvWCBidSoldLogCommitted_Delivery_Date: TcxGridDBColumn;
    tvWCBidSoldLogClosed_By_Payment: TcxGridDBColumn;
    tvWCBidSoldLogClosedByPaymentUser: TcxGridDBColumn;
    tvWCBidSoldLogClosedByPaymentDate: TcxGridDBColumn;
    tvWCBidSoldLogFirstMeeting: TcxGridDBColumn;
    tvWCBidSoldLogMeetingCount: TcxGridDBColumn;
    tvWCBidSoldLogDescription: TcxGridDBColumn;
    tvWCBidSoldLogCustomerJobStatus: TcxGridDBColumn;
    tvWCBidSoldLogCabinetJobStageDate: TcxGridDBColumn;
    tvWCBidSoldLogCabinetJobStageAmount: TcxGridDBColumn;
    tvWCBidSoldLogRequested_By: TcxGridDBColumn;
    tvWCBidSoldLogRequested_Date: TcxGridDBColumn;
    tvWCBidSoldLogComplete_By: TcxGridDBColumn;
    tvWCBidSoldLogComplete_Date: TcxGridDBColumn;
    tvWCBidSoldLogBidSent_By: TcxGridDBColumn;
    tvWCBidSoldLogBidSent_Date: TcxGridDBColumn;
    tvWCBidSoldLogBidSent_Amount: TcxGridDBColumn;
    tvWCBidSoldLogProductCost: TcxGridDBColumn;
    tvWCBidSoldLogProductPOCount: TcxGridDBColumn;
    tvWCBidSoldLogInstallCost: TcxGridDBColumn;
    tvWCBidSoldLogInstallPOCount: TcxGridDBColumn;
    tvWCBidSoldLogContractorWCSalesRep: TcxGridDBColumn;
    tvWCBidSoldLogConWCRepMatch: TcxGridDBColumn;
    tvWCBidSoldLogSalesProbability: TcxGridDBColumn;
    View1: TMenuItem;
    Flooring1: TMenuItem;
    DesignServices1: TMenuItem;
    WindowCovering1: TMenuItem;
    tvContractorsTimeInOpenClosed: TcxGridDBColumn;
    tvContractorsTimeInStage: TcxGridDBColumn;
    tvContractorsTimeInStatus: TcxGridDBColumn;
    FollowUpPurpose1: TMenuItem;
    MethodofContact1: TMenuItem;
    tvContractorsPurposeID: TcxGridDBColumn;
    dsFollowupPurpose: TDataSource;
    PickfromLists1: TMenuItem;
    dsMethodOfContactBusiness: TDataSource;
    BusinessType1: TMenuItem;
    NewJobRecordsReport1: TMenuItem;
    tvContractorsTotalLostBid: TcxGridDBColumn;
    tvContractorsBusinessType: TcxGridDBColumn;
    tvArchitectsBusinessType: TcxGridDBColumn;
    tvDesignersBusinessType: TcxGridDBColumn;
    gbSearchForJob: TGroupBox;
    edtJobSearch: TEdit;
    Panel1: TPanel;
    lblDateRange: TLabel;
    lvCompetitors: TcxGridLevel;
    tvCompetitors: TcxGridDBTableView;
    tvCompetitorsID: TcxGridDBColumn;
    tvCompetitorsProductLine: TcxGridDBColumn;
    tvCompetitorsCompanyName: TcxGridDBColumn;
    tvCompetitorsCity: TcxGridDBColumn;
    tvCompetitorsWebSiteURL: TcxGridDBColumn;
    tvCompetitorsLostBidQty3Yrs: TcxGridDBColumn;
    tvCompetitorsLostBidAmount3Yrs: TcxGridDBColumn;
    tvCompetitorsClosedDate: TcxGridDBColumn;
    tvCompetitorsClosedBy: TcxGridDBColumn;
    tvCompetitorsClosedComments: TcxGridDBColumn;
    tvCompetitorsLoggedBy: TcxGridDBColumn;
    tvCompetitorsLoggedDate: TcxGridDBColumn;
    dsCompetitors: TDataSource;
    pmLostJobs: TPopupMenu;
    LostJobsReport1: TMenuItem;
    JobClosedReasons1: TMenuItem;
    tvJobDupsLinkID: TcxGridDBColumn;
    tvJobDupsLinkedBy: TcxGridDBColumn;
    tvJobDupsLinkedDate: TcxGridDBColumn;
    LeadRequirements1: TMenuItem;
    tvContractorsOpenClosed: TcxGridDBColumn;
    tvContractorsFirstLeadLoginDate: TcxGridDBColumn;
    tvContractorsFirstJobLoginDate: TcxGridDBColumn;
    tvContractorsFirstLeadJobDate: TcxGridDBColumn;
    tvContractorsLastLeadLoginDate: TcxGridDBColumn;
    tvContractorsLastJobLoginDate: TcxGridDBColumn;
    tvContractorsLastLeadJobDate: TcxGridDBColumn;
    dsNotAwarded: TDataSource;
    lvNotAwarded: TcxGridLevel;
    tvNotAwarded: TcxGridDBTableView;
    tvNotAwardedID: TcxGridDBColumn;
    tvNotAwardedJobNum: TcxGridDBColumn;
    tvNotAwardedPart: TcxGridDBColumn;
    tvNotAwardedContractor: TcxGridDBColumn;
    tvNotAwardedJob_Name: TcxGridDBColumn;
    tvNotAwardedJob_Location: TcxGridDBColumn;
    tvNotAwardedSales_Initial: TcxGridDBColumn;
    tvNotAwardedApproved_Sales: TcxGridDBColumn;
    tvNotAwardedSite_Ready_Date: TcxGridDBColumn;
    tvNotAwardedloggedin: TcxGridDBColumn;
    tvNotAwardedCabinetJobStageLF: TcxGridDBColumn;
    tvNotAwardedCabinetJobStageDate: TcxGridDBColumn;
    tvNotAwardednextfollowupdate: TcxGridDBColumn;
    tvNotAwardedbidresult: TcxGridDBColumn;
    tvNotAwardedCabinetJobStageAmount: TcxGridDBColumn;
    tvNotAwardedbidlogtype: TcxGridDBColumn;
    tvNotAwardedbidresultdate: TcxGridDBColumn;
    tvNotAwardedawardedto: TcxGridDBColumn;
    tvNotAwardedawardreason: TcxGridDBColumn;
    tvNotAwardedLead_Category: TcxGridDBColumn;
    tvNotAwardedLead_Source: TcxGridDBColumn;
    tvNotAwardedLead_Provider: TcxGridDBColumn;
    tvNotAwardedLost_Sales_Date: TcxGridDBColumn;
    tvNotAwardedFinalized_Sales: TcxGridDBColumn;
    tvNotAwardedLoggedInBy: TcxGridDBColumn;
    tvNotAwardedClose_Detail_ID: TcxGridDBColumn;
    tvNotAwardedStreet_Num: TcxGridDBColumn;
    tvNotAwardedStreet_Name: TcxGridDBColumn;
    tvNotAwardedSuitePOBox: TcxGridDBColumn;
    tvNotAwardedState: TcxGridDBColumn;
    tvNotAwardedZip: TcxGridDBColumn;
    tvNotAwardedTotalTimeOnJob: TcxGridDBColumn;
    tvNotAwardedTotalTimeOnJobEng: TcxGridDBColumn;
    tvNotAwardedLF_SIZE: TcxGridDBColumn;
    tvNotAwardedSales_Amount: TcxGridDBColumn;
    tvNotAwardedFinalized_Sales_Amount: TcxGridDBColumn;
    tvNotAwardedLF_Size_Final: TcxGridDBColumn;
    tvNotAwardedGreen_Folder_Completed: TcxGridDBColumn;
    tvNotAwardedDeposit_Invoiced: TcxGridDBColumn;
    tvNotAwardedJobStage: TcxGridDBColumn;
    tvNotAwardedDeposit_Received: TcxGridDBColumn;
    tvNotAwardedCustomer_Expected_Delivery: TcxGridDBColumn;
    tvNotAwardedDesign_Deposit_Received: TcxGridDBColumn;
    tvNotAwardedDesignAgreementDate: TcxGridDBColumn;
    tvNotAwardedDesignAgreementAmount: TcxGridDBColumn;
    tvNotAwardedCommitted_Delivery_Date: TcxGridDBColumn;
    tvNotAwardedNew_Sales_Initial: TcxGridDBColumn;
    tvNotAwardedMfg_Start: TcxGridDBColumn;
    tvNotAwardedPlanned_Install_Date: TcxGridDBColumn;
    tvNotAwardedCloset_Bid: TcxGridDBColumn;
    tvNotAwardedCloset_Bid_Amount: TcxGridDBColumn;
    tvNotAwardedCustomerJobStatus: TcxGridDBColumn;
    tvNotAwardedLastFollowupNote: TcxGridDBColumn;
    tvNotAwardedJobFolderLink: TcxGridDBColumn;
    tvNotAwardedArchitectID: TcxGridDBColumn;
    tvNotAwardedDesignerID: TcxGridDBColumn;
    tvNotAwardedRequestCounterTopBid: TcxGridDBColumn;
    tvNotAwardedReasonForNoCounterTopBid: TcxGridDBColumn;
    tvNotAwardedApplianceActionNeeded: TcxGridDBColumn;
    tvNotAwardedCounterTopStage: TcxGridDBColumn;
    tvNotAwardedCounterTopLogginDate: TcxGridDBColumn;
    tvNotAwardedCounterTopBidAmount: TcxGridDBColumn;
    tvNotAwardedCounterTopActionNeeded: TcxGridDBColumn;
    tvNotAwardedCounterTopBidDate: TcxGridDBColumn;
    tvNotAwardedNoApplianceBidReason: TcxGridDBColumn;
    tvNotAwardedNoCounterTopBidReason: TcxGridDBColumn;
    tvNotAwardedCurrentAppliancePrice: TcxGridDBColumn;
    tvNotAwardedCurrentApplianceDate: TcxGridDBColumn;
    tvNotAwardedCurrentCounterTopPrice: TcxGridDBColumn;
    tvNotAwardedCurrentCounterTopDate: TcxGridDBColumn;
    tvNotAwardedApplianceFinalizedDate: TcxGridDBColumn;
    tvNotAwardedApplianceFinalizedAmount: TcxGridDBColumn;
    tvNotAwardedApplianceSoldDate: TcxGridDBColumn;
    tvNotAwardedApplianceSoldAmount: TcxGridDBColumn;
    tvNotAwardedApplianceLostBidDate: TcxGridDBColumn;
    tvNotAwardedApplianceLostSalesDate: TcxGridDBColumn;
    tvNotAwardedCounterTopFinalizedDate: TcxGridDBColumn;
    tvNotAwardedCounterTopFinalizedAmount: TcxGridDBColumn;
    tvNotAwardedCounterTopSoldDate: TcxGridDBColumn;
    tvNotAwardedCounterTopSoldAmount: TcxGridDBColumn;
    tvNotAwardedCounterTopLostBidDate: TcxGridDBColumn;
    tvNotAwardedCounterTopLostSalesDate: TcxGridDBColumn;
    tvNotAwardedPCTContractorRep: TcxGridDBColumn;
    tvNotAwardedLinkedCount: TcxGridDBColumn;
    tvNotAwardedFirstMeeting: TcxGridDBColumn;
    tvNotAwardedMeetingCount: TcxGridDBColumn;
    tvNotAwardedConJobRepMatch: TcxGridDBColumn;
    tvNotAwardedJobDescription: TcxGridDBColumn;
    tvNotAwardedAppSalesRep: TcxGridDBColumn;
    tvNotAwardedSSSalesRep: TcxGridDBColumn;
    tvNotAwardedSalesProbability: TcxGridDBColumn;
    tvNotAwardedJobPriceSchedule: TcxGridDBColumn;
    tvNotAwardedCabLeadWeeks: TcxGridDBColumn;
    tvNotAwardedLeadWeeks: TcxGridDBColumn;
    tvNotAwardedLeadTimeRank: TcxGridDBColumn;
    tvNotAwardedProposedSalesRep: TcxGridDBColumn;
    tvNotAwardedComment: TcxGridDBColumn;
    tvNotAwardedNewJobFolderStructure: TcxGridDBColumn;
    tvNotAwardedHasProductLines: TcxGridDBColumn;
    tvNotAwardedContractorID: TcxGridDBColumn;
    tvNotAwardedLeadType: TcxGridDBColumn;
    tvNotAwardedLFbid: TcxGridDBColumn;
    tvNotAwardedCabinetBidDate: TcxGridDBColumn;
    tvNotAwardedCabinetBidAmount: TcxGridDBColumn;
    tvNotAwardedActionTaken: TcxGridDBColumn;
    tvNotAwardedDaysFromLastFollowUp: TcxGridDBColumn;
    tvNotAwardedSchDaysBetweenFollowUp: TcxGridDBColumn;
    tvNotAwardedNotAwardedReviewBy: TcxGridDBColumn;
    tvNotAwardedNotAwardedReviewDate: TcxGridDBColumn;
    tvNotAwardedNotAwardedReviewComments: TcxGridDBColumn;
    pmNotAwarded: TPopupMenu;
    ViewJobDupInfo1: TMenuItem;
    tvContractorsProfileLoggedBy: TcxGridDBColumn;
    tvContractorsProfileLoggedDate: TcxGridDBColumn;
    tvNotAwardedNotAwardedReviewReason: TcxGridDBColumn;
    tvContractorsFLSalesRep: TcxGridDBColumn;
    tvContractorsSSSalesRep: TcxGridDBColumn;
    tvContractorsCFSalesRep: TcxGridDBColumn;
    ToolButton3: TToolButton;
    btnLoadAllBids: TToolButton;
    tvNewBidLogTileStage: TcxGridDBColumn;
    tvNewBidLogWoodStage: TcxGridDBColumn;
    tvNewBidLogCarpetStage: TcxGridDBColumn;
    tvNewBidLogTLSalesRep: TcxGridDBColumn;
    tvNewBidLogWDSalesRep: TcxGridDBColumn;
    tvNewBidLogCPSalesRep: TcxGridDBColumn;
    styFloor: TcxStyle;
    tvCabBidLogLeadCompleteDate: TcxGridDBColumn;
    tvCabBidLogBidDueDate: TcxGridDBColumn;
    tvAppBidSoldLogBidDueDate: TcxGridDBColumn;
    tvSSBidSoldLogBidDueDate: TcxGridDBColumn;
    tvFLBidSoldLogBidDueDate: TcxGridDBColumn;
    tvDSBidSoldLogBidDueDate: TcxGridDBColumn;
    tvWCBidSoldLogBidDueDate: TcxGridDBColumn;
    tvCabBidLogRequestFloorBid: TcxGridDBColumn;
    tvCabBidLogNoFloorBidReason: TcxGridDBColumn;
    tvCabBidLogReasonForNoFloorBid: TcxGridDBColumn;
    tvNewBidLogApplianceStageDate: TcxGridDBColumn;
    tvNewBidLogCountertopStageDate: TcxGridDBColumn;
    tvNewBidLogFloorStageDate: TcxGridDBColumn;
    tvNewBidLogTileStageDate: TcxGridDBColumn;
    tvNewBidLogWoodStageDate: TcxGridDBColumn;
    tvNewBidLogCarpetStageDate: TcxGridDBColumn;
    tvNewBidLogWindowStageDate: TcxGridDBColumn;
    tvNewBidLogDesignStageDate: TcxGridDBColumn;
    tvNewBidLogApplianceStageAmount: TcxGridDBColumn;
    tvNewBidLogCountertopStageAmount: TcxGridDBColumn;
    tvNewBidLogFloorStageAmount: TcxGridDBColumn;
    tvNewBidLogTileStageAmount: TcxGridDBColumn;
    tvNewBidLogWoodStageAmount: TcxGridDBColumn;
    tvNewBidLogCarpetStageAmount: TcxGridDBColumn;
    tvNewBidLogWindowStageAmount: TcxGridDBColumn;
    tvNewBidLogDesignStageAmount: TcxGridDBColumn;
    tvNewBidLogCabinetJobStageDate: TcxGridDBColumn;
    tvNewBidLogCabinetJobStageAmount: TcxGridDBColumn;
    tvNewBidLogOwner: TcxGridDBColumn;
    tvNewBidLogBuyer: TcxGridDBColumn;
    tvNewBidLogCommittedDeliveryDate: TcxGridDBColumn;
    tvNewBidLogSiteReadyDate: TcxGridDBColumn;
    tvNewBidLogCabBidDate: TcxGridDBColumn;
    tvNewBidLogProjectName: TcxGridDBColumn;
    imgLstSortGlyphs: TcxImageList;
    ProductLineActivityReport1: TMenuItem;
    lvBidDays: TcxGridLevel;
    tvBidDays: TcxGridDBTableView;
    dsBidDays: TDataSource;
    tvBidDaysID: TcxGridDBColumn;
    tvBidDaysJobNum: TcxGridDBColumn;
    tvBidDaysPart: TcxGridDBColumn;
    tvBidDaysJob_Name: TcxGridDBColumn;
    tvBidDaysContractor: TcxGridDBColumn;
    tvBidDaysJob_Location: TcxGridDBColumn;
    tvBidDaysOwner: TcxGridDBColumn;
    tvBidDaysBuyer: TcxGridDBColumn;
    tvBidDaysCommitted_Delivery_Date: TcxGridDBColumn;
    tvBidDaysSite_Ready_Date: TcxGridDBColumn;
    tvBidDaysCabBidDate: TcxGridDBColumn;
    tvBidDaysCabBidAmount: TcxGridDBColumn;
    tvBidDaysloggedin: TcxGridDBColumn;
    tvBidDaysAppBidDate: TcxGridDBColumn;
    tvBidDaysAppBidAmount: TcxGridDBColumn;
    tvBidDaysAppStageCurrent: TcxGridDBColumn;
    tvBidDaysAppNoBidID: TcxGridDBColumn;
    tvBidDaysAppNoBidReason: TcxGridDBColumn;
    tvBidDaysAppBidDays: TcxGridDBColumn;
    tvBidDaysSSBidDate: TcxGridDBColumn;
    tvBidDaysSSBidAmount: TcxGridDBColumn;
    tvBidDaysSSStageCurrent: TcxGridDBColumn;
    tvBidDaysSSNoBidID: TcxGridDBColumn;
    tvBidDaysSSNoBidReason: TcxGridDBColumn;
    tvBidDaysSSBidDays: TcxGridDBColumn;
    tvBidDaysFLBidDate: TcxGridDBColumn;
    tvBidDaysFLBidAmount: TcxGridDBColumn;
    tvBidDaysFLStageCurrent: TcxGridDBColumn;
    tvBidDaysFLNoBidID: TcxGridDBColumn;
    tvBidDaysFLNoBidReason: TcxGridDBColumn;
    tvBidDaysFLBidDays: TcxGridDBColumn;
    tvBidDaysTLBidDate: TcxGridDBColumn;
    tvBidDaysTLBidAmount: TcxGridDBColumn;
    tvBidDaysTLStageCurrent: TcxGridDBColumn;
    tvBidDaysTLNoBidID: TcxGridDBColumn;
    tvBidDaysTLNoBidReason: TcxGridDBColumn;
    tvBidDaysTLBidDays: TcxGridDBColumn;
    tvBidDaysWDBidDate: TcxGridDBColumn;
    tvBidDaysWDBidAmount: TcxGridDBColumn;
    tvBidDaysWDStageCurrent: TcxGridDBColumn;
    tvBidDaysWDNoBidID: TcxGridDBColumn;
    tvBidDaysWDNoBidReason: TcxGridDBColumn;
    tvBidDaysWDBidDays: TcxGridDBColumn;
    tvBidDaysCPBidDate: TcxGridDBColumn;
    tvBidDaysCPBidAmount: TcxGridDBColumn;
    tvBidDaysCPStageCurrent: TcxGridDBColumn;
    tvBidDaysCPNoBidID: TcxGridDBColumn;
    tvBidDaysCPNoBidReason: TcxGridDBColumn;
    tvBidDaysCPBidDays: TcxGridDBColumn;
    tvBidDaysWCBidDate: TcxGridDBColumn;
    tvBidDaysWCBidAmount: TcxGridDBColumn;
    tvBidDaysWCStageCurrent: TcxGridDBColumn;
    tvBidDaysWCNoBidID: TcxGridDBColumn;
    tvBidDaysWCNoBidReason: TcxGridDBColumn;
    tvBidDaysWCBidDays: TcxGridDBColumn;
    tvBidDaysCabSalesRep: TcxGridDBColumn;
    tvBidDaysAccountManager: TcxGridDBColumn;
    tvBidDaysAppSalesRep: TcxGridDBColumn;
    tvBidDaysSSSalesRep: TcxGridDBColumn;
    tvBidDaysFLSalesRep: TcxGridDBColumn;
    tvBidDaysTLSalesRep: TcxGridDBColumn;
    tvBidDaysWDSalesRep: TcxGridDBColumn;
    tvBidDaysCPSalesRep: TcxGridDBColumn;
    tvBidDaysWCSalesRep: TcxGridDBColumn;
    tvBidDaysAppLostReason: TcxGridDBColumn;
    tvBidDaysSSLostReason: TcxGridDBColumn;
    tvBidDaysFLLostReason: TcxGridDBColumn;
    tvBidDaysTLLostReason: TcxGridDBColumn;
    tvBidDaysWDLostReason: TcxGridDBColumn;
    tvBidDaysCPLostReason: TcxGridDBColumn;
    tvBidDaysWCLostReason: TcxGridDBColumn;
    tvBidDaysCabinetStage: TcxGridDBColumn;
    tvBidDaysCabinetStageDate: TcxGridDBColumn;
    tvBidDaysLeadLoginDate: TcxGridDBColumn;
    tvBidDaysCabCurrentStage: TcxGridDBColumn;
    tvBidDaysCabCurrentStageAmount: TcxGridDBColumn;
    srBidDays: TcxStyleRepository;
    styDaysLeads: TcxStyle;
    styDaysNoBid: TcxStyle;
    styDaysQualified: TcxStyle;
    styDaysBid: TcxStyle;
    styDaysLost: TcxStyle;
    tvBidDaysCabCurrentStageDate: TcxGridDBColumn;
    tvBidDaysSalesProbability: TcxGridDBColumn;
    tvBidDaysCustomerJobStatus: TcxGridDBColumn;
    tvBidDaysLeadProvider: TcxGridDBColumn;
    DuplicateBusinessReport1: TMenuItem;
    tvNotAwardedLead_Comments: TcxGridDBColumn;
    qryFollowupPurpose: TFDQuery;
    spContractorAnalysis: TFDStoredProc;
    qryMethodOfContactBusiness: TFDQuery;
    qryLicenseStatusCount: TFDQuery;
    spRemoveDuplicateContractors: TFDStoredProc;
    qryContractors: TFDQuery;
    qryArchitects: TFDQuery;
    qryDesigners: TFDQuery;
    qryCompetitors: TFDQuery;
    qryAccountActivity: TFDQuery;
    qryCabBidLogAll: TFDQuery;
    qryCabBidLog: TFDQuery;
    qryAppBidSoldLog: TFDQuery;
    qrySSBidSoldLog: TFDQuery;
    qryBidLog: TFDQuery;
    qryJobDups: TFDQuery;
    qryDSBidSoldLog: TFDQuery;
    qryFLBidSoldLog: TFDQuery;
    qryWCBidSoldLog: TFDQuery;
    qryNewBidLog: TFDQuery;
    qryNotAwarded: TFDQuery;
    qryBidDays: TFDQuery;
    pmGroups: TPopupMenu;
    ExpandFirstGrouping1: TMenuItem;
    tvContractorsLastAccountManager: TcxGridDBColumn;
    tvContractorsLastAccountManagerDate: TcxGridDBColumn;
    tvContractorsCreatedFrom: TcxGridDBColumn;
    tvContractors2023_Finalized_Sales: TcxGridDBColumn;
    tvContractors2021_Finalized_Sales: TcxGridDBColumn;
    tvContractors2020_Finalized_Sales: TcxGridDBColumn;
    NewLeadReport1: TMenuItem;
    NewLeadReport2: TMenuItem;
    RepChangelogReport1: TMenuItem;
    tvContractors2024_Finalized_Sales: TcxGridDBColumn;
    tvCompetitorsProduction: TcxGridDBColumn;
    btnAMAddNewLead: TcxButton;
    btnFindCompetitor: TcxButton;
    btnFindContractor: TcxButton;
    btnLicenseExceptions: TcxButton;
    btnActionNeeded: TcxButton;
    qryActionNeeded: TFDQuery;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure AccountManagers1Click(Sender: TObject);
    procedure tvContractorsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvContractorsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvContractorsNext_Follow_UpStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvContractorsLeadTimeStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvContractorsActive_Bid_AmountGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvCabBidLogCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure btvAccountActivityEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btvAccountActivityMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure OpenTaskTrackingClick(Sender: TObject);
    procedure OpenCustomAppsClick(Sender: TObject);
    procedure OpenSalesIssuesClick(Sender: TObject);
    procedure JobFollowUpHistory1Click(Sender: TObject);
    procedure tvCabBidLogSales_InitialStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvCabBidLogCustomerJobStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvCabBidLogLinkedCountStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvCabBidLogCabLeadWeeksStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvCabBidLognextfollowupdateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvCabBidLogApplianceActionNeededStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure grdActiveTabChanged(Sender: TcxCustomGrid; ALevel: TcxGridLevel);
    procedure tvAppBidSoldLogCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvAppBidSoldLogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvAppBidSoldLogAppSalesRepStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvAppBidSoldLogApplianceActionNeededStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvSSBidSoldLogDblClick(Sender: TObject);
    procedure tvSSBidSoldLogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvSSBidSoldLogPDSSalesRepStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvSSBidSoldLogCounterTopActionNeededStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure ContractorFollowUps1Click(Sender: TObject);
    procedure ProductLineOverview1Click(Sender: TObject);
    procedure BidFollowUpReport1Click(Sender: TObject);
    procedure ApplianceFollowUpReport1Click(Sender: TObject);
    procedure SolidSurfaceFollowUpReport1Click(Sender: TObject);
    procedure FloorFollowUpReport1Click(Sender: TObject);
    procedure DesignServicesFollowUpReport1Click(Sender: TObject);
    procedure WindowCoveringsFollowUpReport1Click(Sender: TObject);
    procedure tvNewBidLogDesignStageStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvNewBidLogCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvContractorsMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure ContractorFollowUpHistory1Click(Sender: TObject);
    procedure tvContractorsCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure tvContractorsDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure btnNewContractorClick(Sender: TObject);
    procedure ContractorOpenClosedReason1Click(Sender: TObject);
    procedure btnFindContractorClick(Sender: TObject);
    procedure btnLicenseExceptionsClick(Sender: TObject);
    procedure UpdateContractor1stBidSoldFinalized1Click(Sender: TObject);
    procedure btnDateRangeClick(Sender: TObject);
    procedure tvJobDupsCustomerJobStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvJobDupsDblClick(Sender: TObject);
    procedure ProductInputForm1Click(Sender: TObject);
    procedure PermitForm1Click(Sender: TObject);
    procedure pmJobDupsPopup(Sender: TObject);
    procedure tvJobDupsMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure tvContractorsCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure ViewOpenPermits1Click(Sender: TObject);
    procedure PermitClosedReasons1Click(Sender: TObject);
    procedure tvDSBidSoldLogDblClick(Sender: TObject);
    procedure tvDSBidSoldLogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvDSBidSoldLogPDSSalesRepStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvFLBidSoldLogDblClick(Sender: TObject);
    procedure tvFLBidSoldLogPDSSalesRepStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvFLBidSoldLogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvArchitectsCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvArchitectsDblClick(Sender: TObject);
    procedure tvArchitectsMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure tvDesignersCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvDesignersDblClick(Sender: TObject);
    procedure tvWCBidSoldLogDblClick(Sender: TObject);
    procedure tvWCBidSoldLogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvWCBidSoldLogPDSSalesRepStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure Flooring1Click(Sender: TObject);
    procedure DesignServices1Click(Sender: TObject);
    procedure WindowCovering1Click(Sender: TObject);
    procedure grdRootLevelStylesGetTabStyle(Sender, ATabLevel: TcxGridLevel;
      var AStyle: TcxStyle);
    procedure tvContractorsTimeInOpenClosedGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure FollowUpPurpose1Click(Sender: TObject);
    procedure MethodofContact1Click(Sender: TObject);
    procedure BusinessType1Click(Sender: TObject);
    procedure NewJobRecordsReport1Click(Sender: TObject);
    procedure edtJobSearchKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnFindCompetitorClick(Sender: TObject);
    procedure tvCompetitorsDblClick(Sender: TObject);
    procedure tvCompetitorsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvCompetitorsMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure tvCompetitorsProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure LostJobsReport1Click(Sender: TObject);
    procedure JobClosedReasons1Click(Sender: TObject);
    procedure tvJobDupsCabinetJobStageStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure btnAMAddNewLeadClick(Sender: TObject);
    procedure LeadRequirements1Click(Sender: TObject);
    procedure tvNotAwardedCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvNotAwardedEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure ViewJobDupInfo1Click(Sender: TObject);
    procedure tvNotAwardedMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure pmNotAwardedPopup(Sender: TObject);
    procedure btnLoadAllBidsClick(Sender: TObject);
    procedure GroupThisColumnByDay1Click(Sender: TObject);
    procedure GroupThisColumnByWeek1Click(Sender: TObject);
    procedure GroupThisColumnByMonth1Click(Sender: TObject);
    procedure GroupByQuarter1Click(Sender: TObject);
    procedure GroupThisColumnByYear1Click(Sender: TObject);
    procedure ProductLineActivityReport1Click(Sender: TObject);
    procedure tvBidDaysDblClick(Sender: TObject);
    procedure tvBidDaysCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvBidDaysCabinetStageStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure DuplicateBusinessReport1Click(Sender: TObject);
    procedure ExpandFirstGrouping1Click(Sender: TObject);
    procedure NewLeadReport1Click(Sender: TObject);
    procedure NewLeadReport2Click(Sender: TObject);
    procedure RepChangelogReport1Click(Sender: TObject);
    procedure btnActionNeededClick(Sender: TObject);
  private
    { Private declarations }
    HitColumn: Integer;
    DateBeginning, DateEnding: TDateTime;
    TotalTime: Integer;
    StartTime: TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure JobSearch(const aSearch: String);
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function GetDateQuarterValue(ADate: TDateTime): String;
    procedure LaunchReports(const sFile: string);
    procedure ExecuteApp(sAppName, sPath: String);
    procedure GetActionNeeded;
  public
    { Public declarations }
  end;

var
  frmAccountManager: TfrmAccountManager;

const
  cGroupByWeek    = 1;
  cGroupByMonth   = 2;
  cGroupByQuarter = 4;
  cGroupByYear    = 3;

implementation

uses uGasBinder, udmAccountManager, uGridOperations, ufrmAccountManagerDEF,
  ufrmLeadsDataEntry, ufrmSearchResultsForm, ufrmSalesIssuesForm,
  ufrmTaskTracking, ufrmNJLDataEntry, ufrmJobFollowUpHistory, ufrmProductLines,
  ufrmProgress, ufrmCustomerAllFollowUps, ufrmAccountManagerActionNeeded,
  ufrmContractorOpenClosedReason, ufrmBusinessSearch, ufrmPermitClosedReason,
  ufrmLicenseExceptions, ufrmJobDupsDateRange, ufrmPossibleJobDuplicates,
  ufrmPermitMaintenance, ufrmPermitHistory, ufrmFollowUpPurpose,
  ufrmMethodOfContactForBusiness, ufrmBusinessType, ufrmFindAccountManagerJob,
  ufrmCompetitorSearch, ufrmCompetitorDEF, udmCompetitors, ufrmLostJobs,
  ufrmClosedBidReasons, udmJobSearch, ufrmJobSearch, ufrmLeadRequirements,
  ufrmLinkedJobs, uGridComparisons;


{$R *.dfm}

procedure TfrmAccountManager.AccountManagers1Click(Sender: TObject);
var
  frmAccountManagerDEF: TfrmAccountManagerDEF;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmAccountManagerDEF := TfrmAccountManagerDEF.Create(Self);
  try
    frmAccountManagerDEF.ShowModal;
  finally
    frmAccountManagerDEF.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmAccountManager.ApplianceFollowUpReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmApplianceFollowUpReport.exe');
end;

procedure TfrmAccountManager.BidFollowUpReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmBidFollowUpReport.exe');
end;

procedure TfrmAccountManager.btnActionNeededClick(Sender: TObject);
var
  frmAccountManagerActionNeeded: TfrmAccountManagerActionNeeded;
begin
  inherited;
  frmAccountManagerActionNeeded := TfrmAccountManagerActionNeeded.Create(Self);
  try
    frmAccountManagerActionNeeded.StartDate := DateBeginning;
    frmAccountManagerActionNeeded.EndDate := DateEnding;
    frmAccountManagerActionNeeded.ShowModal;
  finally
    frmAccountManagerActionNeeded.Release;
  end;
end;

procedure TfrmAccountManager.btnAMAddNewLeadClick(Sender: TObject);
var
  frmJobSearch : TfrmJobSearch;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmJobSearch := TfrmJobSearch.Create(self);
  try
    frmJobSearch.UserID := gasBinder.UserID;
    frmJobSearch.NewJobLead := True;
    frmJobSearch.Sales := False;
    frmJobSearch.ShowModal;
  finally
    frmJobSearch.Release;
    btnRefreshGrid.Click;
    qryAppBidSoldLog.Close;
    qrySSBidSoldLog.Close;
    qryFLBidSoldLog.Close;
    qryDSBidSoldLog.Close;
    qryWCBidSoldLog.Close;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmAccountManager.btnDateRangeClick(Sender: TObject);
var
  frmJobDupsDateRange : TfrmJobDupsDateRange;
begin
  inherited;
  frmJobDupsDateRange := TfrmJobDupsDateRange.Create(Self);
  try
    frmJobDupsDateRange.Top:= btnDateRange.Top + 20;
    frmJobDupsDateRange.Left:= btnDateRange.Left + btnDateRange.Width;
    frmJobDupsDateRange.StartDate := DateBeginning;
    frmJobDupsDateRange.EndDate := DateEnding;

    if frmJobDupsDateRange.ShowModal = mrOK then
    begin
      DateBeginning := frmJobDupsDateRange.StartDate;
      DateEnding    := frmJobDupsDateRange.EndDate;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(DateBeginning) + #10#13 + 'End Date: ' + DateToStr(DateEnding);
    end;
  finally
    frmJobDupsDateRange.Release;
    qryJobDups.Close;
    qryJobDups.ParamByName('StartDate').AsDateTime := DateBeginning;
    qryJobDups.ParamByName('EndDate').AsDateTime := DateEnding;
    qryJobDups.Open;
  end;
end;

procedure TfrmAccountManager.btnExportClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  SaveDialog1.Filter := 'Excel Files (*.xls)|*.XLS';
  if SaveDialog1.Execute then
    ExportGridToExcel(SaveDialog1.FileName, grd, False, True, True, 'xls');
  Screen.Cursor := crDefault;
end;

procedure TfrmAccountManager.btnNewContractorClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
    if frmLeadsDataEntry = nil then
      Application.CreateForm(TfrmLeadsDataEntry, frmLeadsDataEntry);

    with frmLeadsDataEntry do
    begin
      //if WindowState = wsMinimized then WindowState:= wsMaximized;
      sEditMode := 'INSERT';
      ProductLine := 'Cabinets';
      iContractorID := -1;
      AsBusiness := 'Contractor';
      ShowModal;
    end;
  finally
    FreeAndNil(frmLeadsDataEntry);
  end;
  spRemoveDuplicateContractors.ExecProc;
  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmAccountManager.btvAccountActivityEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if (AItem = tvCabBidLogJobFolderLink) then
    AAllow := True
  else
    AAllow := False;
end;

procedure TfrmAccountManager.btvAccountActivityMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  s: Integer;
begin
  inherited;
  if (Button = mbRight) then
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
      end;
    end;
  end;
end;

procedure TfrmAccountManager.BusinessType1Click(Sender: TObject);
var
  frmBusinessType: TfrmBusinessType;
begin
  inherited;
  frmBusinessType := TfrmBusinessType.Create(Self);
  try
    frmBusinessType.ShowModal;
  finally
    frmBusinessType.Release;
  end;
end;

procedure TfrmAccountManager.btnFindCompetitorClick(Sender: TObject);
var
  frmCompetitorSearch: TfrmCompetitorSearch;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmCompetitorSearch := TfrmCompetitorSearch.Create(Self);
  try
    frmCompetitorSearch.UserID := gasBinder.UserID;
    frmCompetitorSearch.ShowModal;
  finally
    frmCompetitorSearch.Release;
  end;
  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmAccountManager.btnFindContractorClick(Sender: TObject);
//var
//  frmBusinessSearch: TfrmBusinessSearch;
begin
  inherited;
//  Screen.Cursor := crSQLWait;
//  frmBusinessSearch := TfrmBusinessSearch.Create(Self);
//  try
    frmBusinessSearch.UserID := gasBinder.UserID;
//    frmBusinessSearch.ShowModal;
    frmBusinessSearch.CallingApp := 'AccountManager';
    frmBusinessSearch.Show;
//  finally
//    frmBusinessSearch.Release;
//  end;
//  btnRefreshGrid.Click;
//  Screen.Cursor := crDefault;
end;

procedure TfrmAccountManager.btnLicenseExceptionsClick(Sender: TObject);
//var
//  frmLicenseExceptions: TfrmLicenseExceptions;
begin
  inherited;
//  Screen.Cursor := crSQLWait;
//  frmLicenseExceptions := TfrmLicenseExceptions.Create(Self);
//  try
    frmLicenseExceptions.Show;
//  finally
//    frmLicenseExceptions.Release;
//  end;
//  Screen.Cursor := crDefault;
end;

procedure TfrmAccountManager.btnLoadAllBidsClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  StartTime := Now;
  qryCabBidLogAll.Close;
  qryCabBidLog.Close;

  if btnLoadAllBids.Down then
  begin
    dsCabBidLog.DataSet := qryCabBidLogAll;
    qryCabBidLogAll.Open;
  end
  else
  begin
    dsCabBidLog.DataSet := qryCabBidLog;
    qryCabBidLog.Open;
  end;

  TotalTime:= SecondsBetween(StartTime, Now);
  Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');
  Screen.Cursor := crDefault;
end;

procedure TfrmAccountManager.ContractorFollowUpHistory1Click(Sender: TObject);
var
  frmCustomerAllFollowUps: TfrmCustomerAllFollowUps;
  iRecordID : integer;
begin
  inherited;
  Screen.Cursor := crSQLWait;

  if grd.ActiveView = tvContractors then
  begin
    iRecordID := tvContractors.Controller.SelectedRecords[0].RecordIndex;

    frmCustomerAllFollowUps := TfrmCustomerAllFollowUps.Create(Self);
    try
      frmCustomerAllFollowUps.ContractorID :=
        StrToIntDef(VarToStr(tvContractors.DataController.GetValue(iRecordID, tvContractorsID.Index)),0);
      frmCustomerAllFollowUps.UserID := gasBinder.UserID;
      frmCustomerAllFollowUps.Team := 'AM';
      frmCustomerAllFollowUps.ShowModal;
    finally
      frmCustomerAllFollowUps.Release;
    end;
  end;

  if grd.ActiveView = tvArchitects then
  begin
    iRecordID := tvArchitects.Controller.SelectedRecords[0].RecordIndex;

    frmCustomerAllFollowUps := TfrmCustomerAllFollowUps.Create(Self);
    try
      frmCustomerAllFollowUps.ContractorID :=
        StrToIntDef(VarToStr(tvArchitects.DataController.GetValue(iRecordID, tvArchitectsID.Index)),0);
      frmCustomerAllFollowUps.UserID := gasBinder.UserID;
      frmCustomerAllFollowUps.Team := 'AM';
      frmCustomerAllFollowUps.ShowModal;
    finally
      frmCustomerAllFollowUps.Release;
    end;
  end;

  if grd.ActiveView = tvDesigners then
  begin
    iRecordID := tvDesigners.Controller.SelectedRecords[0].RecordIndex;

    frmCustomerAllFollowUps := TfrmCustomerAllFollowUps.Create(Self);
    try
      frmCustomerAllFollowUps.ContractorID :=
        StrToIntDef(VarToStr(tvArchitects.DataController.GetValue(iRecordID, tvDesignersID.Index)),0);
      frmCustomerAllFollowUps.UserID := gasBinder.UserID;
      frmCustomerAllFollowUps.Team := 'AM';
      frmCustomerAllFollowUps.ShowModal;
    finally
      frmCustomerAllFollowUps.Release;
    end;
  end;

  Screen.Cursor := crDefault;
end;

procedure TfrmAccountManager.ContractorFollowUps1Click(Sender: TObject);
//var
//  frmCustomerFollowups : TfrmCustomerFollowups;
begin
  inherited;
  LaunchReports('gmCustomerFollowups.exe');

//  frmCustomerFollowups := TfrmCustomerFollowups.Create(self);
//  try
//    frmCustomerFollowups.Caller := 'AccountManager';
//    frmCustomerFollowups.ShowModal;
//  finally
//    frmCustomerFollowups.Release;
//  end;
end;

procedure TfrmAccountManager.ContractorOpenClosedReason1Click(Sender: TObject);
var
  frmContractorOpenClosedReason: TfrmContractorOpenClosedReason;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmContractorOpenClosedReason := TfrmContractorOpenClosedReason.Create(Self);
  try
    frmContractorOpenClosedReason.ShowModal;
  finally
    frmContractorOpenClosedReason.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmAccountManager.DesignServices1Click(Sender: TObject);
begin
  inherited;
  if ContainsText(DesignServices1.Caption, 'Show') then
  begin
    DesignServices1.Caption := 'Hide &Design Services';
    lvDSBidSoldLog.Visible := True;
  end
  else
  begin
    DesignServices1.Caption := 'Show &Design Services';
    lvDSBidSoldLog.Visible := False;
  end;
end;

procedure TfrmAccountManager.WindowCovering1Click(Sender: TObject);
begin
  inherited;
  if ContainsText(WindowCovering1.Caption, 'Show') then
  begin
    WindowCovering1.Caption := 'Hide &Window Covering';
    lvWCBidSoldLog.Visible := True;
  end
  else
  begin
    WindowCovering1.Caption := 'Show &Window Covering';
    lvWCBidSoldLog.Visible := False;
  end;
end;

procedure TfrmAccountManager.DesignServicesFollowUpReport1Click(
  Sender: TObject);
begin
  inherited;
  LaunchReports('gmDesignFollowUpReport.exe');
end;

procedure TfrmAccountManager.DuplicateBusinessReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmDuplicateBusinessReport.exe');
end;

procedure TfrmAccountManager.edtJobSearchKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then
  begin
    if (Length(edtJobSearch.Text) > 0) then JobSearch(edtJobSearch.Text);
  end;
end;

function TfrmAccountManager.EndDateOfQuarter(ADate: TDateTime;
  AIgnoreTime: Boolean): TDateTime;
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

procedure TfrmAccountManager.ExecuteApp(sAppName, sPath: String);
var
  sCommandLine, sAppName1, sCurrDir: String;
begin
  try
    AppLog.Msg := '  Enter Execute App: [' + sAppName+', '+ sPath + ']';

    with frmProgress do
    begin
      frmProgress := TfrmProgress.Create(application);
      frmProgress.lblCaption.Caption := 'Executing... ';
      frmProgress.lblStatement.Caption := '';
      frmProgress.ProgressBar.Visible := false;
      frmProgress.btnCancel.Visible := False;
      frmProgress.Update;
      AppLog.Msg := 'Executing: ' + sAppName;
    end;
    Application.ProcessMessages;

    if Pos('.exe',sAppName) > 0 then
      sAppName1:= LeftStr(sAppName, Pos('.exe', sAppName) + 3);

    sCurrDir := GetCurrentDir;
    ShowStatusMsg(sCurrDir);
    if (not FileExists(sAppName1)) then
    begin
      frmProgress.lblCaption.Caption:= 'Application not found!';
      frmProgress.lblStatement.Caption:= 'Getting latest version of ' + sAppName1;
      frmProgress.Show;
      GetLatestAppVersion(sAppName);
      AppLog.Msg := '  Update required for ' + ExtractFileName(sAppName1);
      exit;
    end;
    frmProgress.Update;
    Application.ProcessMessages;
    sCommandLine := sAppName;

    with jvCreateProcess do
    begin
      frmProgress.Update;
      Application.ProcessMessages;
      AppLog.Msg := '  Executing: ['+ sCommandLine + ']';
      Commandline  := sCommandLine;
      CurrentDirectory := sPath;
      WaitForTerminate := False;
      Run;
      Application.ProcessMessages;
      frmProgress.Update;
    end;

    Application.ProcessMessages;
    frmProgress.Update;
  finally
    frmProgress.Close;
    FreeAndNil(frmProgress);
    AppLog.Msg := '  EXIT ExecuteApp';
  end;

end;

procedure TfrmAccountManager.ExpandFirstGrouping1Click(Sender: TObject);
var
  I: Integer;
  tvView: TcxGridDBTableView;
begin
  inherited;
  tvView := TcxGridDBTableView(grd.ActiveView);
  tvView.ViewData.Collapse(True);
  for I := tvView.ViewData.RowCount -1 downto 0 do
    if (not tvView.ViewData.Rows[I].IsData ) and (tvView.ViewData.Rows[I].AsGroupRow.GroupedColumn.GroupIndex = 0) then
      tvView.ViewData.Rows[I].Expand(False);
end;

procedure TfrmAccountManager.FloorFollowUpReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmFloorFollowUpReport.exe');
end;

procedure TfrmAccountManager.Flooring1Click(Sender: TObject);
begin
  inherited;
  if ContainsText(Flooring1.Caption, 'Show') then
  begin
    Flooring1.Caption := 'Hide &Flooring';
    lvFLBidSoldLog.Visible := True;
  end
  else
  begin
    Flooring1.Caption := 'Show &Flooring';
    lvFLBidSoldLog.Visible := False;
  end;
end;

procedure TfrmAccountManager.FollowUpPurpose1Click(Sender: TObject);
var
  frmFollowUpPurpose: TfrmFollowUpPurpose;
begin
  inherited;
  frmFollowUpPurpose := TfrmFollowUpPurpose.Create(Self);
  try
    frmFollowUpPurpose.ShowModal;
  finally
    frmFollowUpPurpose.Release;
  end;
end;

procedure TfrmAccountManager.FormCreate(Sender: TObject);
begin
  FormRev := '1.9w';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmAccountManager.FormShow(Sender: TObject);
var
  CapBidFilter, AppBidSoldFilter, SSBidSoldFilter: TcxFilterCriteriaItemList;
  DSBidSoldFilter, FLBidSoldFilter: TcxFilterCriteriaItemList;
  ContractorFilter: TcxFilterCriteriaItemList;
  SalesRep, sSalesInitial: string;
  I: Integer;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  for I := 0 to ComponentCount - 1 do
  begin
    if (components[I] is TMenuItem) then
    begin
      if TMenuItem(components[i]).Tag > 0 then
         TMenuItem(components[i]).Caption := gasBinder.GetReportName(TMenuItem(components[i]).Tag);
    end;
  end;

  DateEnding := Date;
  DateBeginning := DateEnding - (365 * 3);

  lblDateRange.Caption:= 'Start Date: ' + DateToStr(DateBeginning) + #10#13 + 'End Date: ' + DateToStr(DateEnding);

  sSalesInitial := dmAccountManager.GetSalesInitial(gasBinder.UserID);

  tvContractors.DataController.Filter.BeginUpdate;
  try
    tvContractors.DataController.Filter.Root.Clear;
    ContractorFilter := tvContractors.DataController.Filter.Root.AddItemList(fboOr);
    ContractorFilter.AddItem(tvContractorsOpenClosed, foLike, '%Open%', 'Open');
    ContractorFilter.AddItem(tvContractorsOpenClosed, foEqual, NULL, 'Blank');
  finally
    tvContractors.DataController.Filter.Active := True;
    tvContractors.DataController.Filter.EndUpdate;
  end;

  with btvAccountActivity.DataController.Filter do
  begin
    BeginUpdate;
    Clear;
    btvAccountActivity.DataController.Filter.AddItem(Root,btvAccountActivityAcctStatus, foNotLike, '%Closed%', 'Closed');
    Active := True;
    EndUpdate;
  end;

  SalesRep := dmAccountManager.GetSalesInitial(gasBinder.UserID);
  with tvCabBidLog.DataController.Filter do
  begin
    Clear;
    Root.Clear;
    if Length(SalesRep) > 0 then
    begin
      CapBidFilter := Root.AddItemList(fboAND);
      CapBidFilter.AddItem(tvCabBidLogSales_Initial,foEqual, SalesRep, SalesRep);
    end;
    CapBidFilter := tvCabBidLog.DataController.Filter.Root.AddItemList(fboOr);
    CapBidFilter.AddItem(tvCabBidLogJobStage, foEqual, '00 - Leads', '00 - Leads');
    CapBidFilter.AddItem(tvCabBidLogJobStage, foEqual, '01 - Qualified', '01 - Qualified');
    CapBidFilter.AddItem(tvCabBidLogJobStage, foEqual, '02 - Bid', '02 - Bid');
    Active := True;
  end;

  tvAppBidSoldLog.DataController.Filter.BeginUpdate;
  try
    tvAppBidSoldLog.DataController.Filter.Root.Clear;
    AppBidSoldFilter := tvAppBidSoldLog.DataController.Filter.Root.AddItemList(fboOr);
    AppBidSoldFilter.AddItem(tvAppBidSoldLogStage, foEqual, '01 - Qualified', '01 - Qualified');
    AppBidSoldFilter.AddItem(tvAppBidSoldLogStage, foEqual, '02 - Bid', '02 - Bid');
    AppBidSoldFilter.AddItem(tvAppBidSoldLogStage, foEqual, '03 - Sold', '03 - Sold');
  finally
    tvAppBidSoldLog.DataController.Filter.Active := True;
    tvAppBidSoldLog.DataController.Filter.EndUpdate;
  end;

  tvSSBidSoldLog.DataController.Filter.BeginUpdate;
  try
    tvSSBidSoldLog.DataController.Filter.Root.Clear;
    SSBidSoldFilter := tvSSBidSoldLog.DataController.Filter.Root.AddItemList(fboOr);
    SSBidSoldFilter.AddItem(tvSSBidSoldLogStage, foEqual, '01 - Qualified', '01 - Qualified');
    SSBidSoldFilter.AddItem(tvSSBidSoldLogStage, foEqual, '02 - Bid', '02 - Bid');
    SSBidSoldFilter.AddItem(tvSSBidSoldLogStage, foEqual, '03 - Sold', '03 - Sold');
  finally
    tvSSBidSoldLog.DataController.Filter.Active := True;
    tvSSBidSoldLog.DataController.Filter.EndUpdate;
  end;

  tvDSBidSoldLog.DataController.Filter.BeginUpdate;
  try
    tvDSBidSoldLog.DataController.Filter.Root.Clear;
    DSBidSoldFilter := tvDSBidSoldLog.DataController.Filter.Root.AddItemList(fboOr);
    DSBidSoldFilter.AddItem(tvDSBidSoldLogStage, foEqual, '01 - Qualified', '01 - Qualified');
    DSBidSoldFilter.AddItem(tvDSBidSoldLogStage, foEqual, '02 - Bid', '02 - Bid');
    DSBidSoldFilter.AddItem(tvDSBidSoldLogStage, foEqual, '03 - Sold', '03 - Sold');
  finally
    tvDSBidSoldLog.DataController.Filter.Active := True;
    tvDSBidSoldLog.DataController.Filter.EndUpdate;
  end;

  tvFLBidSoldLog.DataController.Filter.BeginUpdate;
  try
    tvFLBidSoldLog.DataController.Filter.Root.Clear;
    FLBidSoldFilter := tvFLBidSoldLog.DataController.Filter.Root.AddItemList(fboOr);
    FLBidSoldFilter.AddItem(tvFLBidSoldLogStage, foEqual, '01 - Qualified', '01 - Qualified');
    FLBidSoldFilter.AddItem(tvFLBidSoldLogStage, foEqual, '02 - Bid', '02 - Bid');
    FLBidSoldFilter.AddItem(tvFLBidSoldLogStage, foEqual, '03 - Sold', '03 - Sold');
  finally
    tvFLBidSoldLog.DataController.Filter.Active := True;
    tvFLBidSoldLog.DataController.Filter.EndUpdate;
  end;

  tvWCBidSoldLog.DataController.Filter.BeginUpdate;
  try
    tvWCBidSoldLog.DataController.Filter.Root.Clear;
    FLBidSoldFilter := tvWCBidSoldLog.DataController.Filter.Root.AddItemList(fboOr);
    FLBidSoldFilter.AddItem(tvWCBidSoldLogStage, foEqual, '01 - Qualified', '01 - Qualified');
    FLBidSoldFilter.AddItem(tvWCBidSoldLogStage, foEqual, '02 - Bid', '02 - Bid');
    FLBidSoldFilter.AddItem(tvWCBidSoldLogStage, foEqual, '03 - Sold', '03 - Sold');
  finally
    tvWCBidSoldLog.DataController.Filter.Active := True;
    tvWCBidSoldLog.DataController.Filter.EndUpdate;
  end;

  with tvNewBidLog.DataController.Filter do
  begin
    BeginUpdate;
    Clear;
    tvNewBidLog.DataController.Filter.AddItem(Root,tvNewBidLogStage, foEqual, 'Open', 'Open');
    Active := True;
    EndUpdate;
  end;

  with tvJobDups.DataController.Filter do
  begin
    BeginUpdate;
    Clear;
    tvJobDups.DataController.Filter.AddItem(Root,tvJobDupsPossibleMatches, foGreater, '0', '0');
    Active := True;
    EndUpdate;
  end;

  with tvBidDays.DataController.Filter do
  begin
    BeginUpdate;
    Clear;
    tvBidDays.DataController.Filter.AddItem(Root,tvBidDaysCabSalesRep, foNotEqual, 'PD', 'PD');
    Active := True;
    EndUpdate;
  end;

  tvBidDaysCabBidDate.Tag := cGroupByMonth;
  tvBidDays.DataController.Groups.FullCollapse;

  SaveGridtoRegistry(tvContractors);
  SaveGridtoRegistry(tvArchitects);
  SaveGridtoRegistry(tvDesigners);
  SaveGridtoRegistry(btvAccountActivity);
  SaveGridtoRegistry(tvCabBidLog);
  SaveGridtoRegistry(tvAppBidSoldLog);
  SaveGridtoRegistry(tvSSBidSoldLog);
  SaveGridtoRegistry(tvFLBidSoldLog);
  SaveGridtoRegistry(tvDSBidSoldLog);
  SaveGridtoRegistry(tvNewBidLog);
  SaveGridtoRegistry(tvJobDups);
  SaveGridtoRegistry(tvNotAwarded);
  SaveGridtoRegistry(tvBidDays);

  qryAccountActivity.Close;

  qryMethodOfContactBusiness.Close;
  qryMethodOfContactBusiness.Open;

  qryFollowupPurpose.Close;
  qryFollowupPurpose.Open;

  StartTime := Now;
  grd.ActiveLevel := lvContractors;
  if not(qryContractors.Active) then
  begin
    qryContractors.Open;
  end;

  TotalTime:= SecondsBetween(StartTime, Now);
  Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');

//  edtJobSearch.SetFocus;
  ToolBar1.SetFocus;
  GetActionNeeded;
  Screen.Cursor := crDefault;
end;

procedure TfrmAccountManager.GetActionNeeded;
begin
  qryActionNeeded.Close;
  qryActionNeeded.ParamByName('StartDate').AsDateTime := DateBeginning;
  qryActionNeeded.ParamByName('EndDate').AsDateTime := DateEnding;
  qryActionNeeded.Open;
  if qryActionNeeded.RecordCount > 0 then
    btnActionNeeded.Caption := 'Action Needed ('+qryActionNeeded.FieldByName('ActionNeeded').AsString+')';

  if qryActionNeeded.FieldByName('ActionNeeded').AsString ='0' then
  begin
    btnActionNeeded.Colors.Normal := clMoneyGreen;
  end
  else
  begin
    btnActionNeeded.Colors.Normal := $008080FF;
  end;
  qryActionNeeded.Close;
end;

function TfrmAccountManager.GetDateQuarterValue(ADate: TDateTime): String;
var
  sqtr, sYr: string;
  i, iQtr: integer;
begin
  iQtr := 0;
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

procedure TfrmAccountManager.grdActiveTabChanged(Sender: TcxCustomGrid;
  ALevel: TcxGridLevel);
begin
  inherited;
  Screen.Cursor := crSQLWait;

  btnDateRange.Enabled := False;
  lblDateRange.Visible := False;
  btnLoadAllBids.Enabled := False;
  StartTime := Now;

  if Alevel = lvContractors then
  begin
    if not(qryContractors.Active) then
    begin
      qryContractors.Open;
      TotalTime:= SecondsBetween(StartTime, Now);
      Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');
    end;
  end
  else
  if Alevel = lvArchitects then
  begin
    if not(qryArchitects.Active) then
    begin
      qryArchitects.Open;
      TotalTime:= SecondsBetween(StartTime, Now);
      Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');
    end;
  end
  else
  if Alevel = lvDesigners then
  begin
    if not(qryDesigners.Active) then
    begin
      qryDesigners.Open;
      TotalTime:= SecondsBetween(StartTime, Now);
      Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');
    end;
  end
  else
  if Alevel = lvCompetitors then
  begin
    if not(qryCompetitors.Active) then
    begin
      qryCompetitors.Open;
      TotalTime:= SecondsBetween(StartTime, Now);
      Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');
    end;
  end
  else
  if Alevel = lvAccountActivity then
  begin
    if not(qryAccountActivity.Active) then
    begin
      qryAccountActivity.Open;
      TotalTime:= SecondsBetween(StartTime, Now);
      Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');
    end;
  end
  else
  if Alevel = lvCabBidLog then
  begin
    btnLoadAllBids.Enabled := True;
    if not(qryCabBidLog.Active) then
    begin
      qryCabBidLog.Open;
      TotalTime:= SecondsBetween(StartTime, Now);
      Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');
    end;
  end
  else
  if Alevel = lvAppBidSoldLog then
  begin
    if not(qryAppBidSoldLog.Active) then
    begin
      qryAppBidSoldLog.Open;
      TotalTime:= SecondsBetween(StartTime, Now);
      Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');
    end;
  end
  else
  if Alevel = lvSSBidSoldLog then
  begin
    if not(qrySSBidSoldLog.Active) then
    begin
      qrySSBidSoldLog.Open;
      TotalTime:= SecondsBetween(StartTime, Now);
      Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');
    end;
  end
  else
  if Alevel = lvFLBidSoldLog then
  begin
    if not(qryFLBidSoldLog.Active) then
    begin
      TotalTime:= SecondsBetween(StartTime, Now);
      Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');
      qryFLBidSoldLog.Open;
    end;
  end
  else
  if Alevel = lvDSBidSoldLog then
  begin
    if not(qryDSBidSoldLog.Active) then
    begin
      qryDSBidSoldLog.Open;
      TotalTime:= SecondsBetween(StartTime, Now);
      Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');
    end;
  end
  else
  if Alevel = lvWCBidSoldLog then
  begin
    if not(qryWCBidSoldLog.Active) then
    begin
      qryWCBidSoldLog.Open;
      TotalTime:= SecondsBetween(StartTime, Now);
      Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');
    end;
  end
  else
  if Alevel = lvNewBidLog then
  begin
    if not(qryNewBidLog.Active) then
    begin
      qryNewBidLog.Open;
      TotalTime:= SecondsBetween(StartTime, Now);
      Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');
    end;
  end
  else
  if Alevel = lvJobDups then
  begin
    if not(qryJobDups.Active) then
    begin
      qryJobDups.Close;
      qryJobDups.ParamByName('StartDate').AsDateTime := DateBeginning;
      qryJobDups.ParamByName('EndDate').AsDateTime := DateEnding;
      qryJobDups.Open;

      TotalTime:= SecondsBetween(StartTime, Now);
      Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');
    end;
    btnDateRange.Enabled := True;
    lblDateRange.Visible := True;
  end
  else
  if Alevel = lvNotAwarded then
  begin
    if not(qryNotAwarded.Active) then
    begin
      qryNotAwarded.Open;
      TotalTime:= SecondsBetween(StartTime, Now);
      Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');
    end;
  end
  else
  if Alevel = lvBidDays then
  begin
    if not(qryBidDays.Active) then
    begin
      qryBidDays.ParamByName('StartDate').AsDateTime := DateBeginning;
      qryBidDays.ParamByName('EndDate').AsDateTime := DateEnding;
      qryBidDays.Open;
      TotalTime:= SecondsBetween(StartTime, Now);
      Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');
      HitColumn := 12;
      GroupThisColumnByMonth1Click(Self);
    end;
//    btnDateRange.Enabled := True;
    lblDateRange.Visible := True;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmAccountManager.grdRootLevelStylesGetTabStyle(Sender,
  ATabLevel: TcxGridLevel; var AStyle: TcxStyle);
begin
  inherited;
  if ATabLevel = lvCabBidLog then AStyle := gasBinder.styCabinets;
  if ATabLevel = lvAppBidSoldLog then AStyle := gasBinder.styAppliance;
  if ATabLevel = lvSSBidSoldLog then AStyle := gasBinder.stySolidSurface;
  if ATabLevel = lvFLBidSoldLog then AStyle := gasBinder.styTile;
  if ATabLevel = lvDSBidSoldLog then AStyle := gasBinder.styDesign;
  if ATabLevel = lvWCBidSoldLog then AStyle := gasBinder.styWindow;
end;

procedure TfrmAccountManager.GroupByQuarter1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grd.ActiveLevel.GridView);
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

procedure TfrmAccountManager.GroupThisColumnByDay1Click(Sender: TObject);
var
  CurrentView: TcxGridDBTableView;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grd.ActiveLevel.GridView);
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
end;

procedure TfrmAccountManager.GroupThisColumnByMonth1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grd.ActiveLevel.GridView);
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

procedure TfrmAccountManager.GroupThisColumnByWeek1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grd.ActiveLevel.GridView);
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

procedure TfrmAccountManager.GroupThisColumnByYear1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grd.ActiveLevel.GridView);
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

procedure TfrmAccountManager.JobClosedReasons1Click(Sender: TObject);
var
  frmClosedBidReasons: TfrmClosedBidReasons;
begin
  inherited;
  frmClosedBidReasons := TfrmClosedBidReasons.Create(Self);
  try
    frmClosedBidReasons.ShowModal;
  finally
    frmClosedBidReasons.Release;
  end;
end;

procedure TfrmAccountManager.JobFollowUpHistory1Click(Sender: TObject);
var
  frmJobFollowUpHistory : TfrmJobFollowUpHistory;
  iRecordID : integer;
begin
  inherited;
  Screen.Cursor := crSQLWait;

  iRecordID := tvCabBidLog.Controller.SelectedRecords[0].RecordIndex;

  frmJobFollowUpHistory := TfrmJobFollowUpHistory.Create(Self);
  try
    frmJobFollowUpHistory.JobID :=
      StrToIntDef(VarToStr(tvCabBidLog.DataController.GetValue(iRecordID, tvCabBidLogID.Index)),0);
    frmJobFollowUpHistory.UserID := gasBinder.UserID;
    frmJobFollowUpHistory.ShowModal;
  finally
    frmJobFollowUpHistory.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmAccountManager.JobSearch(const aSearch: String);
var
  FFloorID, FJobID, FProductLineID: Integer;
  frmProductLines: TfrmProductLines;
begin
  Screen.Cursor := crSQLWait;
  if FindAccountManagerJob(edtJobSearch.Text, FFloorID, FJobID, FProductLineID) then
  begin
    frmProductLines := TfrmProductLines.Create(Self);
    try
      frmProductLines.JobID := FJobID;
      frmProductLines.UserID := gasBinder.UserID;
      frmProductLines.ShowAppliance := False;
      frmProductLines.ShowCounterTop := False;
      frmProductLines.ShowFloor := False;
      frmProductLines.ShowDesign := False;
      frmProductLines.ShowWindow := False;
      frmProductLines.AccountManager := True;
      frmProductLines.ShowModal;
    finally
      frmProductLines.Release;
      btnRefreshGrid.Click;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmAccountManager.LaunchReports(const sFile: string);
begin
  Screen.Cursor := crHourGlass;

  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + gasBinder.UserID
     + ' AutoUpdate=True',
     ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

procedure TfrmAccountManager.LeadRequirements1Click(Sender: TObject);
var
  frmLeadRequirements: TfrmLeadRequirements;
begin
  inherited;
  frmLeadRequirements := TfrmLeadRequirements.Create(Self);
  try
    frmLeadRequirements.Showmodal;
  finally
    frmLeadRequirements.Release;
  end;
end;

procedure TfrmAccountManager.LostJobsReport1Click(Sender: TObject);
var
  frmLostJobs : TfrmLostJobs;
  FBookMark : TBookmark;
  iRecordID: integer;
  sCompetitorID, sProductLine: String;
begin
  inherited;

  if tvCompetitors.Controller.SelectedRecordCount < 1 then exit;

  FBookMark := TcxGridDBTableView(grd.ActiveView).DataController.DataSet.BookMark;
  iRecordID := tvCompetitors.Controller.SelectedRecords[0].RecordIndex;
  sCompetitorID := VarToStr(tvCompetitors.DataController.GetValue(iRecordID, tvCompetitorsID.Index));
  sProductLine := VarToStr(tvCompetitors.DataController.GetValue(iRecordID, tvCompetitorsProductLine.Index));


  frmLostJobs := TfrmLostJobs.Create(self);
  try
    frmLostJobs.CompetitorID := StrToIntDef(sCompetitorID,0);
    frmLostJobs.ProductLine := sProductLine;
    frmLostJobs.ShowModal;
  finally
    frmLostJobs.Release;
  end;
  TcxGridDBTableView(grd.ActiveView).DataController.DataSet.BookMark := FBookMark;
  Screen.Cursor := crDefault;
end;

procedure TfrmAccountManager.MethodofContact1Click(Sender: TObject);
var
  frmMethodOfContactForBusiness: TfrmMethodOfContactForBusiness;
begin
  inherited;
  frmMethodOfContactForBusiness := TfrmMethodOfContactForBusiness.Create(Self);
  try
    frmMethodOfContactForBusiness.ShowModal;
  finally
    frmMethodOfContactForBusiness.Release;
  end;
end;

procedure TfrmAccountManager.NewJobRecordsReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmJobNumberLogInReport.exe');
end;

procedure TfrmAccountManager.NewLeadReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmNewLeadReport.exe');
end;

procedure TfrmAccountManager.NewLeadReport2Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmNewCustomerReport.exe');
end;

procedure TfrmAccountManager.OpenCustomAppsClick(Sender: TObject);
var
  iRecordID : Integer;
  tmpJobID: string;
begin
  inherited;

  if grd.ActiveView = tvCabBidLog then
  begin
    if tvCabBidLog.Controller.SelectedRecordCount < 1 then exit;
    iRecordID := tvCabBidLog.Controller.SelectedRecords[0].RecordIndex;
    tmpJobID := VarToStr(tvCabBidLog.DataController.GetValue(iRecordID, tvCabBidLogID.Index));
  end;

  Screen.Cursor := crSQLWait;
  try
    if frmSearchResultsForm = nil then
      Application.CreateForm(TfrmSearchResultsForm, frmSearchResultsForm);

    frmSearchResultsForm.JobID   := StrToIntDef(tmpJobID,0);
    frmSearchResultsForm.sAction  := 'VIEW';
    frmSearchResultsForm.ShowModal;
  finally
    FreeAndNil(frmSearchResultsForm);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmAccountManager.OpenSalesIssuesClick(Sender: TObject);
var
  iRecordID : Integer;
  tmpJobID: string;
begin
  inherited;
  if grd.ActiveView = tvCabBidLog then
  begin
    if tvCabBidLog.Controller.SelectedRecordCount < 1 then exit;
    iRecordID := tvCabBidLog.Controller.SelectedRecords[0].RecordIndex;
    tmpJobID := VarToStr(tvCabBidLog.DataController.GetValue(iRecordID, tvCabBidLogID.Index));
  end;


  Screen.Cursor := crSQLWait;
  try
    if frmSalesIssuesForm = nil then
      Application.CreateForm(TfrmSalesIssuesForm, frmSalesIssuesForm);

    with frmSalesIssuesForm do
    begin
      frmSalesIssuesForm.JobID := StrToIntDef(tmpJobID,-1);
      frmSalesIssuesForm.Show;
    end;
  finally
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmAccountManager.OpenTaskTrackingClick(Sender: TObject);
var
  iRecordID : Integer;
  FJobID, FJobNum, FPart: String;
begin
  inherited;

  Screen.Cursor := crSQLWait;

  if grd.ActiveView = tvCabBidLog then
  begin
    if tvCabBidLog.Controller.SelectedRecordCount < 1 then exit;

    iRecordID := tvCabBidLog.Controller.SelectedRecords[0].RecordIndex;
    FJobID := VarToStr(tvCabBidLog.DataController.GetValue(iRecordID, tvCabBidLogID.Index));
    FJobNum := VarToStr(tvCabBidLog.DataController.GetValue(iRecordID, tvCabBidLogJobNum.Index));
    FPart := VarToStr(tvCabBidLog.DataController.GetValue(iRecordID, tvCabBidLogPart.Index));
  end;

  if Length(Trim(FJobNum)) = 0 then
  begin
    MessageDlg('The selected record does not have a Job Number.', mtConfirmation, [mbOK], 0);
  end
  else
  begin
    try
      if frmTaskTracking = nil then
        Application.CreateForm(TfrmTaskTracking, frmTaskTracking);

      frmTaskTracking.DepartmentID := 7; //Custom Design Engineer
      frmTaskTracking.JobID := StrToInt(FJobID);
      frmTaskTracking.ShowModal;
    finally
      FreeAndNil(frmTaskTracking);
    end;
  end;

  Screen.Cursor := crDefault;
end;

procedure TfrmAccountManager.PermitClosedReasons1Click(Sender: TObject);
var
  frmPermitClosedReason: TfrmPermitClosedReason;
begin
  inherited;
  frmPermitClosedReason := TfrmPermitClosedReason.Create(Self);
  try
    frmPermitClosedReason.ShowModal;
  finally
    frmPermitClosedReason.Release;
  end;
end;

procedure TfrmAccountManager.PermitForm1Click(Sender: TObject);
var
  FBookMark : TBookmark;
  iRecordID: integer;
  frmPermitMaint : TfrmPermitMaint;
begin
  inherited;
  if tvJobDups.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvJobDups.Controller.SelectedRecords[0].RecordIndex;

  Screen.Cursor := crSQLWait;
  FBookMark := TcxGridDBTableView(grd.ActiveView).DataController.DataSet.BookMark;
  frmPermitMaint := TfrmPermitMaint.Create(Self);
  try
    frmPermitMaint.ContractorName :=
      VarToStr(tvJobDups.DataController.GetValue(iRecordID, tvJobDupsContractor.Index));
    frmPermitMaint.ContractorID :=
      StrToIntDef(VarToStr(tvJobDups.DataController.GetValue(iRecordID, tvJobDupsContractorID.Index)),0);
    frmPermitMaint.PermitID :=
      StrToIntDef(VarToStr(tvJobDups.DataController.GetValue(iRecordID, tvJobDupsPermitID.Index)), 0);
    frmPermitMaint.UserID := gasBinder.UserID;
    frmPermitMaint.ShowModal;
  finally
    frmPermitMaint.Release;
  end;
  TcxGridDBTableView(grd.ActiveView).DataController.DataSet.BookMark := FBookMark;
  Screen.Cursor := crDefault;
end;

procedure TfrmAccountManager.pmJobDupsPopup(Sender: TObject);
var
  iRecordID: integer;
  sPermitID: String;
begin
  inherited;
  if tvJobDups.Controller.SelectedRecordCount < 1 then
  begin
    PermitForm1.Enabled := False;
    exit;
  end;

  iRecordID := tvJobDups.Controller.SelectedRecords[0].RecordIndex;
  sPermitID := VarToStr(tvJobDups.DataController.GetValue(iRecordID, tvJobDupsPermitID.Index));

  PermitForm1.Enabled := (Length(sPermitID) > 0) and (sPermitID <> '0');
end;

procedure TfrmAccountManager.pmNotAwardedPopup(Sender: TObject);
var
  iRecordID, iLinkedCount: Integer;
begin
  inherited;
  if tvNotAwarded.Controller.SelectedRecordCount < 1 then
  begin
    ViewJobDupInfo1.Enabled := False;
    exit;
  end;

  iRecordID := tvNotAwarded.Controller.SelectedRecords[0].RecordIndex;
  iLinkedCount := StrToIntDef(VarToStr(tvNotAwarded.DataController.GetValue(iRecordID, tvNotAwardedLinkedCount.Index)),0);

  ViewJobDupInfo1.Enabled := iLinkedCount > 0;
end;

procedure TfrmAccountManager.ProductInputForm1Click(Sender: TObject);
var
  frmProductLines: TfrmProductLines;
  iRecordID : integer;
  sJobID: String;
begin
  inherited;
  Screen.Cursor := crSQLWait;

  iRecordID := tvJobDups.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvJobDups.DataController.GetValue(iRecordID, tvJobDupsJobID.Index));
  frmProductLines := TfrmProductLines.Create(Self);
  try
    frmProductLines.JobID := tvJobDups.DataController.GetValue(iRecordID, tvJobDupsJobID.Index);
    frmProductLines.UserID := gasBinder.UserID;
    frmProductLines.ShowAppliance := False;
    frmProductLines.ShowCounterTop := False;
    frmProductLines.ShowFloor := False;
    frmProductLines.ShowDesign := False;
    frmProductLines.ShowWindow := False;
    frmProductLines.AccountManager := True;
    frmProductLines.ShowModal;
  finally
    frmProductLines.Release;
  end;
  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmAccountManager.ProductLineActivityReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmProductlineActivityReport.exe');
end;

procedure TfrmAccountManager.ProductLineOverview1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmProductLinesOverviewReport.exe');
end;

procedure TfrmAccountManager.RepChangelogReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmRepChangelogReport.exe');
end;

procedure TfrmAccountManager.SolidSurfaceFollowUpReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmSolidSurfaceFollowUpReport.exe');
end;

function TfrmAccountManager.StartMonthOfQuarter(
  const ADate: TDateTime): Integer;
var
  iMonth: Integer;
begin
  Result := 0;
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

procedure TfrmAccountManager.tvAppBidSoldLogApplianceActionNeededStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  cellValue: String;
begin
  inherited;
  cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if (ContainsText(cellValue, 'Request')) or
      (ContainsText(cellValue, 'Send')) then aStyle := dmAccountManager.styRed;

  if ContainsText(cellValue, 'Follow-Up') then aStyle := dmAccountManager.styGreen;
end;

procedure TfrmAccountManager.tvAppBidSoldLogAppSalesRepStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Column: TcxCustomGridTableItem;
  ContractrRep: String;
  AppRep: String;
begin
  inherited;
  AppRep := VarToStr(ARecord.Values[Aitem.Index]);
  Column := (Sender as TcxGridDBTableView).GetColumnByFieldName('ContractorAppSalesRep');
  ContractrRep := VarToStr(ARecord.Values[Column.Index]);

  if (ContractrRep <> AppRep) then aStyle := dmAccountManager.styRed;
end;

procedure TfrmAccountManager.tvAppBidSoldLogCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  APoint: TPoint;
  AHitTest: TcxCustomGridHitTest;
  frmProductLines: TfrmProductLines;
  iRecordID : integer;
  sJobID, sProductLine, sProductLineID, sStage: String;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  APoint := GetMouseCursorPos;
  APoint := Sender.Site.ScreenToClient((APoint));
  AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);

  iRecordID := tvAppBidSoldLog.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvAppBidSoldLog.DataController.GetValue(iRecordID, tvAppBidSoldLogJobID.Index));
  sProductLineID := VarToStr(tvAppBidSoldLog.DataController.GetValue(iRecordID, tvAppBidSoldLogApp_Job_ID.Index));
  sStage := VarToStr(tvAppBidSoldLog.DataController.GetValue(iRecordID, tvAppBidSoldLogStage.Index));
  sStage := Copy(sStage,6, Length(sStage) - 4);
  sProductLine := 'Appliance';
  if sStage = 'Ordered' then sStage := 'Finalized';

  if AHitTest is TcxGridRecordHitTest then
  begin
    frmProductLines := TfrmProductLines.Create(Self);
    try
      frmProductLines.JobID := tvAppBidSoldLog.DataController.GetValue(iRecordID, tvAppBidSoldLogJobID.Index);
      frmProductLines.UserID := gasBinder.UserID;
      frmProductLines.ShowAppliance := True;
      frmProductLines.ShowCounterTop := False;
      frmProductLines.ShowFloor := False;
      frmProductLines.ShowDesign := False;
      frmProductLines.ShowWindow := False;
      frmProductLines.AccountManager := True;
      frmProductLines.ShowModal;
    finally
      frmProductLines.Release;
    end;
  end;
  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmAccountManager.tvAppBidSoldLogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if AItem = tvAppBidSoldLogJobFolderLink then AAllow := True else AAllow := False;
end;

procedure TfrmAccountManager.tvArchitectsCellClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
  sFolderName : String;
begin
  inherited;
  if ACellViewInfo.Item.Name <> 'tvArchitectsBusinessFolderLink' then exit;

  iRecordID := tvArchitects.Controller.SelectedRecords[0].RecordIndex;
  sFolderName := VarToStr(tvArchitects.DataController.GetValue(iRecordID, tvArchitectsBusinessFolderLink.Index));
  if (Length(sFolderName) > 0) and (DirectoryExists(sFolderName)) then
  begin
    ShellExecute(Application.Handle, 'open', 'explorer.exe',
        PChar('/open,"' + sFolderName+'"'), nil, SW_NORMAL);
  end;
end;

procedure TfrmAccountManager.tvArchitectsDblClick(Sender: TObject);
var
  RecordID, iContractorID: Integer;
  sContractor : string;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  if tvArchitects.Controller.SelectedRecordCount < 1 then exit;

  RecordID:= tvArchitects.Controller.SelectedRecords[0].RecordIndex;
  iContractorID := tvArchitects.DataController.GetValue(RecordID, tvArchitectsID.Index);
  sContractor := tvArchitects.DataController.GetValue(RecordID, tvArchitectsName.Index);
  try
    if frmLeadsDataEntry = nil then
      Application.CreateForm(TfrmLeadsDataEntry, frmLeadsDataEntry);

    frmLeadsDataEntry.SelectedContractor := sContractor;
    frmLeadsDataEntry.iContractorID := iContractorID;
    frmLeadsDataEntry.sContractor := sContractor;
    frmLeadsDataEntry.ProductLine := 'Cabinets';
    frmLeadsDataEntry.AsBusiness := 'Architect';
    frmLeadsDataEntry.ShowModal;
  finally
    FreeAndNil(frmLeadsDataEntry);
  end;
  spRemoveDuplicateContractors.ExecProc;
  btnRefreshGrid.Click;
  Screen.Cursor := crDefault
end;

procedure TfrmAccountManager.tvArchitectsMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  s: Integer;
begin
  inherited;
  if (Button = mbRight) then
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
    end
    else
    if (HitTest.HitTestCode = htCell) and
        (HitTest is TcxGridRecordCellHitTest) and
          Assigned(TcxGridRecordCellHitTest(HitTest).GridRecord) and
           TcxGridRecordCellHitTest(hitTEst).GridRecord.IsData then
    begin
      APoint := Point(X, Y);
      APoint := Site.ClientToScreen(APoint);
      pmFollowUps.Popup(APoint.X,Apoint.Y)
    end
  end;
end;

procedure TfrmAccountManager.tvBidDaysCabinetStageStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Stage: String;
begin
  inherited;
  Stage := VarToStr((ARecord.Values[AItem.Index]));
  if ContainsText(Stage,'Leads') then aStyle := styDaysLeads
  else
  if ContainsText(Stage,'No Bid') then aStyle := styDaysNoBid
  else
  if ContainsText(Stage,'Qual') then aStyle := styDaysQualified
  else
  if ContainsText(Stage,'02 - Bid') then aStyle := styDaysBid
  else
  if ContainsText(Stage,'Lost') then aStyle := styDaysLost;
end;

procedure TfrmAccountManager.tvBidDaysCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,$00F7E3BF);
end;

procedure TfrmAccountManager.tvBidDaysDblClick(Sender: TObject);
var
  iRecordID : integer;
  frmProductLines: TfrmProductLines;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  iRecordID := tvBidDays.Controller.SelectedRecords[0].RecordIndex;
  frmProductLines := TfrmProductLines.Create(Self);
  try

    frmProductLines.JobID := tvBidDays.DataController.GetValue(iRecordID,tvBidDaysID.Index);
    frmProductLines.UserID := gasBinder.UserID;
    frmProductLines.ShowAppliance := False;
    frmProductLines.ShowCounterTop := False;
    frmProductLines.ShowFloor := False;
    frmProductLines.ShowDesign := False;
    frmProductLines.ShowWindow := False;
    frmProductLines.AccountManager := True;
    frmProductLines.ShowModal;
  finally
    frmProductLines.Release;
  end;

  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmAccountManager.tvCabBidLogApplianceActionNeededStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  cellValue: String;
begin
  inherited;
   cellValue := VarToStr(ARecord.Values[Aitem.Index]);

  if (ContainsText(cellValue, 'Request')) or
      (ContainsText(cellValue, 'Send')) then aStyle := dmAccountManager.styRed
  else
    if (ContainsText(cellValue, 'Finalized')) then aStyle := dmAccountManager.styGreen
  else
    aStyle := dmAccountManager.styGrey;
end;

procedure TfrmAccountManager.tvCabBidLogCabLeadWeeksStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Column: TcxCustomGridTableItem;
  sExpWks, sLeadWks: String;
  fExpWks, fLeadWks, fWksDiff: real;
begin
  inherited;
  sExpWks := VarToStr(ARecord.Values[Aitem.Index]);
  Column := (Sender as TcxGridDBTableView).GetColumnByFieldName('LeadWeeks');
  sLeadWks := VarToStr(ARecord.Values[Column.Index]);

  if Length(sExpWks) = 0 then exit;

  fExpWks := StrToFloatDef(sExpWks,0);
  fLeadWks := StrToFloatDef(sLeadWks,0);

  fWksDiff := (fExpWks - fLeadWks);

  if (fWksDiff < 0) then AStyle := dmAccountManager.styRed
  else
  if (fWksDiff >= 0) and (fWksDiff < 1) then AStyle := dmAccountManager.styOrange
  else
  if (fWksDiff >= 1) and (fWksDiff < 2) then AStyle := dmAccountManager.styYellow;
end;

procedure TfrmAccountManager.tvCabBidLogCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  APoint: TPoint;
  AHitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
  iRecordID, iLeadNumber: integer;
  frmProductLines: TfrmProductLines;
  sTempJobID, sTempJobNum: String;
begin
  inherited;

  APoint := GetMouseCursorPos;
  APoint := Sender.Site.ScreenToClient((APoint));
  AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);
  Screen.Cursor := crSQLWait;

  if AHitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(AHitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvCabBidLog.Controller.SelectedRecords[0].RecordIndex;
      sTempJobID := VarToStr(tvCabBidLog.DataController.GetValue(iRecordID, tvCabBidLogID.Index));
      sTempJobNum := VarToStr(tvCabBidLog.DataController.GetValue(iRecordID, tvCabBidLogJobNum.Index));
      if Length(sTempJobNum) > 0 then
      begin
        frmProductLines := TfrmProductLines.Create(Self);
        try
          frmProductLines.JobID := StrToIntDef(sTempJobID,0);
          frmProductLines.UserID := gasBinder.UserID;
          frmProductLines.ShowCabinets := True;
          frmProductLines.ShowAppliance := False;
          frmProductLines.ShowCounterTop := False;
          frmProductLines.ShowFloor := False;
          frmProductLines.ShowDesign := False;
          frmProductLines.ShowWindow := False;
          frmProductLines.AccountManager := True;
          frmProductLines.ShowModal;
        finally
          frmProductLines.Release;
          btnRefreshGrid.Click;
        end;
      end
      else
      begin
      if frmNJLDataEntry = nil then
        Application.CreateForm(TfrmNJLDataEntry, frmNJLDataEntry);
        iLeadNumber := tvCabBidLog.DataController.GetValue(iRecordID, tvCabBidLogID.Index);
        frmNJLDataEntry.ShowForm(iLeadNumber);
        FreeAndNil(frmNJLDataEntry);
        btnRefreshGrid.Click;
        tvCabBidLog.DataController.Search.Locate(tvCabBidLogID.Index, IntToStr(iRecordID));
      end;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmAccountManager.tvCabBidLogCustomerJobStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  aStyle := dmAccountManager.styRed;

  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Not Awarded') then aStyle := dmAccountManager.styRed
  else
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Awarded') then aStyle := dmAccountManager.styGreen
  else
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Bidding') then aStyle := dmAccountManager.styYellow;
end;

procedure TfrmAccountManager.tvCabBidLogLinkedCountStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (Length(VarToStr(ARecord.Values[AItem.Index])) > 0) then aStyle := dmAccountManager.styRed;
end;

procedure TfrmAccountManager.tvCabBidLognextfollowupdateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ARecord.Values[AItem.Index] < Date then AStyle := dmAccountManager.styRed;
  if ARecord.Values[AItem.Index] = Date then AStyle := dmAccountManager.styGreen;
end;

procedure TfrmAccountManager.tvCabBidLogSales_InitialStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Column: TcxCustomGridTableItem;
  ContractrRep: String;
  JobRep: String;
begin
  inherited;
  JobRep := VarToStr(ARecord.Values[Aitem.Index]);
  Column := (Sender as TcxGridDBTableView).GetColumnByFieldName('PCTContractorRep');
  ContractrRep := VarToStr(ARecord.Values[Column.Index]);

  if (ContractrRep <> JobRep) then aStyle := dmAccountManager.styRed;
end;

procedure TfrmAccountManager.tvCompetitorsDblClick(Sender: TObject);
var
  iRecordID : integer;
  iID : Integer;
  frmCompetitorDEF : TfrmCompetitorDEF;
  FBookMark : TBookmark;
begin
  inherited;
  FBookMark := TcxGridDBTableView(grd.ActiveView).DataController.DataSet.BookMark;
  iRecordID := tvCompetitors.Controller.SelectedRecords[0].RecordIndex;
  iID := StrTointDef(VarToStr(tvCompetitors.DataController.GetValue(iRecordID, tvCompetitorsID.Index)),0);

  frmCompetitorDEF := TfrmCompetitorDEF.Create(self);
  try
    frmCompetitorDEF.CompetitorID := iID;
    frmCompetitorDEF.UserID := gasBinder.UserID;
    frmCompetitorDEF.ShowModal;
  finally
    frmCompetitorDEF.Release;
  end;
  qryCompetitors.Close;
  qryCompetitors.Open;

  TcxGridDBTableView(grd.ActiveView).DataController.DataSet.BookMark := FBookMark;
  if tvCompetitors.DataController.Search.Locate(tvCompetitorsID.Index, IntToStr(iID)) then
  begin
    if not(tvCompetitors.Controller.FocusedRow.IsData) then
    begin
      tvCompetitors.Controller.FocusedRow.Expand(false);
      tvCompetitors.Controller.GoToNext(False);
    end;
  end
  else
  begin
    tvCompetitors.Controller.GoToNext(true);
    tvCompetitors.Controller.FocusedRow.Expand(false);
  end;
  tvCompetitors.Controller.MakeFocusedRecordVisible;
end;

procedure TfrmAccountManager.tvCompetitorsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvCompetitorsWebSiteURL then AAllow := True;
end;

procedure TfrmAccountManager.tvCompetitorsMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  s: Integer;
begin
  inherited;
  if (Button = mbRight) then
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
    end
    else
    if (HitTest.HitTestCode = htCell) and
        (HitTest is TcxGridRecordCellHitTest) and
          Assigned(TcxGridRecordCellHitTest(HitTest).GridRecord) and
           TcxGridRecordCellHitTest(hitTEst).GridRecord.IsData then
    begin
      APoint := Point(X, Y);
      APoint := Site.ClientToScreen(APoint);
      pmLostJobs.Popup(APoint.X,Apoint.Y)
    end
  end;
end;

procedure TfrmAccountManager.tvCompetitorsProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := (ARecord.Values[AItem.Index]);
  if (ContainsText(ProductLine, 'Design Service')) then AStyle := dmCompetitors.styDesignService;
  if (ContainsText(ProductLine, 'Cabinet')) then AStyle := dmCompetitors.styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then AStyle := dmCompetitors.stySolidSurface;
  if (ContainsText(ProductLine, 'Flooring')) then AStyle := dmCompetitors.styTile;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := dmCompetitors.styAppliances;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := dmCompetitors.styWindow;
end;

procedure TfrmAccountManager.tvContractorsActive_Bid_AmountGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText = '$0' then AText := '';
end;

procedure TfrmAccountManager.tvContractorsCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
  iRecordID, iContractorID : Integer;
  sContractor : String;
  FBookMark : TBookmark;
begin
  inherited;
  if tvContractors.Controller.SelectedRecordCount < 1 then exit;

  APoint := GetMouseCursorPos;
  APoint := Sender.Site.ScreenToClient((APoint));
  AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);

  if AHitTest is TcxGridRecordHitTest then
  begin
    AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;
    if AColumn.DataBinding.FieldName = 'PermitRanking1and2' then
    begin
      if frmPermitHistory = nil then Application.CreateForm(TfrmPermitHistory, frmPermitHistory);

      iRecordID:= tvContractors.Controller.SelectedRecords[0].RecordIndex;
      sContractor := tvContractors.DataController.GetValue(iRecordID, tvContractorsName.Index);
      try
        frmPermitHistory.CompanyName := sContractor;
        frmPermitHistory.UserID := gasBinder.UserID;
        frmPermitHistory.ContractorID := StrToIntDef(VarToStr(tvContractors.DataController.GetValue(iRecordID, tvContractorsID.Index)),0);
        frmPermitHistory.Show;
      finally
    //    frmPermitHistory.Release;
      end;
    end
  	else
 	  begin
      FBookMark := TcxGridDBTableView(grd.ActiveView).DataController.DataSet.BookMark;

      iRecordID:= tvContractors.Controller.SelectedRecords[0].RecordIndex;
      iContractorID := tvContractors.DataController.GetValue(iRecordID, tvContractorsID.Index);
      sContractor := tvContractors.DataController.GetValue(iRecordID, tvContractorsName.Index);

      if frmLeadsDataEntry = nil then Application.CreateForm(TfrmLeadsDataEntry, frmLeadsDataEntry);

      try
        frmLeadsDataEntry.SelectedContractor := sContractor;
        frmLeadsDataEntry.iContractorID := iContractorID;
        frmLeadsDataEntry.sContractor := sContractor;
        frmLeadsDataEntry.ProductLine := 'AccountManager';
        frmLeadsDataEntry.AsBusiness := 'Contractor';
        frmLeadsDataEntry.ShowModal;
      finally
    //    FreeAndNil(frmLeadsDataEntry);
        Screen.Cursor := crSQLWait;

        StartTime := Now;
        spRemoveDuplicateContractors.ExecProc;
        qryContractors.Close;
        qryContractors.Open;
        TotalTime:= SecondsBetween(StartTime, Now);
        Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');

        Screen.Cursor := crDefault;

        TcxGridDBTableView(grd.ActiveView).DataController.DataSet.BookMark := FBookMark;

        if tvContractors.DataController.Search.Locate(tvContractorsID.Index, IntToStr(iContractorID)) then
        begin
          if not(tvContractors.Controller.FocusedRow.IsData) then
          begin
            tvContractors.Controller.FocusedRow.Expand(false);
            tvContractors.Controller.GoToNext(False);
          end;
        end
        else
        begin
          tvContractors.Controller.GoToNext(true);
          tvContractors.Controller.FocusedRow.Expand(false);
        end;
        tvContractors.Controller.MakeFocusedRecordVisible;
      end;
    end;
  end;
end;

procedure TfrmAccountManager.tvContractorsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmAccountManager.tvContractorsCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(Sender).ItemCount - 1 do
  begin
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
    end
    else
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
    end;
  end;
end;

procedure TfrmAccountManager.tvContractorsDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
  iCompare: Integer;
begin
  inherited;
    //group by week
  if (TcxGridDBTableView(grd.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grd.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grd.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(grd.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grd.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grd.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(grd.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grd.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grd.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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
  if (TcxGridDBTableView(grd.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grd.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByYear) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grd.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := AYear - AYear2;
  end
  else
  begin
  	CompareGridNullToBottom(TcxGridDBTableView(grd.ActiveLevel.GridView), ADataController,
                          ARecordIndex1, ARecordIndex2, AItemIndex, V1, V2, iCompare);
	  Compare:= iCompare;
  end;

//  // default compare
//  else
//  if VarType(V1) = varNull then
//  begin
//    if VarType(V2) = varNull then
//      Compare := 0
//    else
//      Compare := -1
//  end
//  else
//    if VarType(V2) = varNull then
//      Compare := 1
//    else
//      Compare := VarCompare(V1, V2);
end;

procedure TfrmAccountManager.tvContractorsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmAccountManager.tvContractorsLeadTimeStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Special: TcxCustomGridTableItem;
  sSpecial: String;
begin
  inherited;
  Special := (Sender as TcxGridDBTableView).GetColumnByFieldName('HasSpecialLeadTime');

  sSpecial := VarToStr(ARecord.Values[Special.Index]);

  if sSpecial = '1' then aStyle := dmAccountManager.styYellow;
end;

procedure TfrmAccountManager.tvContractorsMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  s: Integer;
begin
  inherited;
  if (Button = mbRight) then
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
    end
    else
    if (HitTest.HitTestCode = htCell) and
        (HitTest is TcxGridRecordCellHitTest) and
          Assigned(TcxGridRecordCellHitTest(HitTest).GridRecord) and
           TcxGridRecordCellHitTest(hitTEst).GridRecord.IsData then
    begin
      APoint := Point(X, Y);
      APoint := Site.ClientToScreen(APoint);
      pmContractor.Popup(APoint.X,Apoint.Y)
    end
  end;
end;

procedure TfrmAccountManager.tvContractorsNext_Follow_UpStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ARecord.Values[AItem.Index] < Date then AStyle := dmAccountManager.styRed;
  if ARecord.Values[AItem.Index] = Date then AStyle := dmAccountManager.styGreen;
end;

procedure TfrmAccountManager.tvContractorsTimeInOpenClosedGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if Length(AText) > 0 then AText := AText + ' Yrs';
end;

procedure TfrmAccountManager.tvDesignersCellClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
  sFolderName : String;
begin
  inherited;
  if ACellViewInfo.Item.Name <> 'tvTradesBusinessFolderLink' then exit;

  iRecordID := tvDesigners.Controller.SelectedRecords[0].RecordIndex;
  sFolderName := VarToStr(tvDesigners.DataController.GetValue(iRecordID, tvDesignersBusinessFolderLink.Index));
  if (Length(sFolderName) > 0) and (DirectoryExists(sFolderName)) then
  begin
    ShellExecute(Application.Handle, 'open', 'explorer.exe',
        PChar('/open,"' + sFolderName+'"'), nil, SW_NORMAL);
  end;
end;

procedure TfrmAccountManager.tvDesignersDblClick(Sender: TObject);
var
  RecordID, iContractorID: Integer;
  sContractor : string;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);

  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      if tvDesigners.Controller.SelectedRecordCount < 1 then exit;

      RecordID:= tvDesigners.Controller.SelectedRecords[0].RecordIndex;
      iContractorID := tvDesigners.DataController.GetValue(RecordID, tvDesignersID.Index);
      sContractor := tvDesigners.DataController.GetValue(RecordID, tvDesignersName.Index);
      try
        if frmLeadsDataEntry = nil then
          Application.CreateForm(TfrmLeadsDataEntry, frmLeadsDataEntry);

        frmLeadsDataEntry.SelectedContractor := sContractor;
        frmLeadsDataEntry.iContractorID := iContractorID;
        frmLeadsDataEntry.sContractor := sContractor;
        frmLeadsDataEntry.ProductLine := 'Cabinets';
        frmLeadsDataEntry.AsBusiness := 'Designer';
        frmLeadsDataEntry.ShowModal;
      finally
        FreeAndNil(frmLeadsDataEntry);
        spRemoveDuplicateContractors.ExecProc;
      end;
    end;
  end;

  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmAccountManager.tvDSBidSoldLogDblClick(Sender: TObject);
var
  iRecordID : integer;
  frmProductLines: TfrmProductLines;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  iRecordID := tvDSBidSoldLog.Controller.SelectedRecords[0].RecordIndex;

  frmProductLines := TfrmProductLines.Create(Self);
  try
    frmProductLines.JobID := tvDSBidSoldLog.DataController.GetValue(iRecordID, tvDSBidSoldLogJobID.Index);
    frmProductLines.UserID := gasBinder.UserID;
    frmProductLines.ShowAppliance := False;
    frmProductLines.ShowCounterTop := False;
    frmProductLines.ShowFloor := False;
    frmProductLines.ShowDesign := True;
    frmProductLines.ShowWindow := False;
    frmProductLines.AccountManager := True;
    frmProductLines.ShowModal;
  finally
    frmProductLines.Release;
  end;

  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmAccountManager.tvDSBidSoldLogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if AItem = tvDSBidSoldLogJobFolderLink then AAllow := True else AAllow := False;
end;

procedure TfrmAccountManager.tvDSBidSoldLogPDSSalesRepStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Column: TcxCustomGridTableItem;
  ContractrRep: String;
  DSRep: String;
begin
  inherited;
  DSRep := VarToStr(ARecord.Values[Aitem.Index]);
  Column := (Sender as TcxGridDBTableView).GetColumnByFieldName('ContractorDSSalesRep');
  ContractrRep := VarToStr(ARecord.Values[Column.Index]);
  if (ContractrRep <> DSRep) then aStyle := dmAccountManager.styRed;
end;

procedure TfrmAccountManager.tvFLBidSoldLogDblClick(Sender: TObject);
var
  iRecordID : integer;
  frmProductLines: TfrmProductLines;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  iRecordID := tvFLBidSoldLog.Controller.SelectedRecords[0].RecordIndex;
  frmProductLines := TfrmProductLines.Create(Self);
  try
    frmProductLines.JobID := tvFLBidSoldLog.DataController.GetValue(iRecordID, tvFLBidSoldLogJobID.Index);
    frmProductLines.UserID := gasBinder.UserID;
    frmProductLines.ShowAppliance := False;
    frmProductLines.ShowCounterTop := False;
    frmProductLines.ShowFloor := True;
    frmProductLines.ShowDesign := False;
    frmProductLines.ShowWindow := False;
    frmProductLines.AccountManager := True;
    frmProductLines.ShowModal;
  finally
    frmProductLines.Release;
  end;

  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmAccountManager.tvFLBidSoldLogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if AItem = tvFLBidSoldLogJobFolderLink then AAllow := True else AAllow := False;
end;

procedure TfrmAccountManager.tvFLBidSoldLogPDSSalesRepStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Column: TcxCustomGridTableItem;
  ContractrRep: String;
  FLRep: String;
begin
  inherited;
  FLRep := VarToStr(ARecord.Values[Aitem.Index]);
  Column := (Sender as TcxGridDBTableView).GetColumnByFieldName('ContractorCFSalesRep');
  ContractrRep := VarToStr(ARecord.Values[Column.Index]);

  if (ContractrRep <> FLRep) then aStyle := dmAccountManager.styRed;
end;

procedure TfrmAccountManager.tvJobDupsCabinetJobStageStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'01 - Qualified') then aStyle := dmAccountManager.styYellow
  else
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'02 - Bid') then aStyle := dmAccountManager.styYellow
  else
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'03 - Sold') then aStyle := dmAccountManager.styGreen
  else
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'04 - Sales Engineering') then aStyle := dmAccountManager.styGreen
  else
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'05 - Manufacturing') then aStyle := dmAccountManager.styGreen
  else
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'06 - Storage') then aStyle := dmAccountManager.styGreen
  else
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'07 - Delivered') then aStyle := dmAccountManager.styGreen
  else
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'08 - Job Complete') then aStyle := dmAccountManager.styGreen
  else
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Lost') then aStyle := dmAccountManager.styRed;
end;

procedure TfrmAccountManager.tvJobDupsCustomerJobStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Awarded') then aStyle := dmAccountManager.styGreen;
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Bidding') then aStyle := dmAccountManager.styYellow;
  if Length(VarToStr(ARecord.Values[AItem.Index])) = 0 then aStyle := dmAccountManager.styRed;
end;

procedure TfrmAccountManager.tvJobDupsDblClick(Sender: TObject);
var
  frmPossibleJobDuplicates : TfrmPossibleJobDuplicates;
  iRecordID : integer;
  FBookMark : TBookmark;
  sThisJobID: String;
begin
  inherited;
  if tvJobDups.Controller.SelectedRecordCount <> 1 then exit;
  Screen.Cursor := crSQLWait;

  FBookMark := TcxGridDBTableView(grd.ActiveView).DataController.DataSet.BookMark;
  iRecordID := tvJobDups.Controller.SelectedRecords[0].RecordIndex;
  sThisJobID := VarToStr(tvJobDups.DataController.GetValue(iRecordID, tvJobDupsJobID.Index));

  frmPossibleJobDuplicates := TfrmPossibleJobDuplicates.Create(self);
  try
    frmPossibleJobDuplicates.JobID := StrToIntDef(VarToStr(tvJobDups.DataController.GetValue(iRecordID, tvJobDupsJobID.Index)),0);
    frmPossibleJobDuplicates.StreetNumber := VarToStr(tvJobDups.DataController.GetValue(iRecordID, tvJobDupsStreet_Num.Index));
    frmPossibleJobDuplicates.City := VarToStr(tvJobDups.DataController.GetValue(iRecordID, tvJobDupsJob_Location.Index));
    frmPossibleJobDuplicates.StreetInitial := Copy(VarToStr(tvJobDups.DataController.GetValue(iRecordID, tvJobDupsStreet_Name.Index)),1,1);
    frmPossibleJobDuplicates.UserID := gasBinder.UserID;
    frmPossibleJobDuplicates.ShowModal;
  finally
    frmPossibleJobDuplicates.Release;
  end;

  btnRefreshGrid.Click;
  TcxGridDBTableView(grd.ActiveView).DataController.DataSet.BookMark := FBookMark;

  if (tvJobDups.DataController.Search.Locate(tvJobDupsJobID.Index, sThisJobID)) then
  begin
    if not(tvJobDups.Controller.FocusedRow.IsData) then
    begin
      tvJobDups.Controller.FocusedRow.Expand(false);
      tvJobDups.Controller.GoToNext(False);
    end
    else
    begin
      tvJobDups.Controller.GoToNext(true);
      tvJobDups.Controller.FocusedRow.Expand(false);
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmAccountManager.tvJobDupsMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  s: Integer;
begin
  inherited;
  if (Button = mbRight) then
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
    end
    else
    if (HitTest.HitTestCode = htCell) and
        (HitTest is TcxGridRecordCellHitTest) and
          Assigned(TcxGridRecordCellHitTest(HitTest).GridRecord) and
           TcxGridRecordCellHitTest(hitTEst).GridRecord.IsData then
    begin
      APoint := Point(X, Y);
      APoint := Site.ClientToScreen(APoint);
      pmJobDups.Popup(APoint.X,Apoint.Y)
    end
  end;
end;

procedure TfrmAccountManager.tvNewBidLogCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  APoint: TPoint;
  AHitTest: TcxCustomGridHitTest;
  frmProductLines: TfrmProductLines;
  iRecordID : integer;
  sProductLine : String;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  APoint := GetMouseCursorPos;
  APoint := Sender.Site.ScreenToClient((APoint));
  AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);

  if TcxGridDBColumn(ACellViewInfo.Item).DataBinding.FieldName = 'DesignStage' then sProductLine := 'DesignStage'
  else
  if TcxGridDBColumn(ACellViewInfo.Item).DataBinding.FieldName = 'CabinetJobStage' then sProductLine := 'CabinetJobStage'
  else
  if TcxGridDBColumn(ACellViewInfo.Item).DataBinding.FieldName = 'CounterTopStage' then sProductLine := 'CounterTopStage'
  else
  if TcxGridDBColumn(ACellViewInfo.Item).DataBinding.FieldName = 'ApplianceStage' then sProductLine := 'ApplianceStage'
  else
  if TcxGridDBColumn(ACellViewInfo.Item).DataBinding.FieldName = 'FloorStage' then sProductLine := 'FloorStage'
  else
  if TcxGridDBColumn(ACellViewInfo.Item).DataBinding.FieldName = 'WindowStage' then sProductLine := 'WindowStage'
  else
    sProductLine := 'CabinetJobStage';

  if AHitTest is TcxGridRecordHitTest then
  begin
    iRecordID := tvNewBidLog.Controller.SelectedRecords[0].RecordIndex;
    frmProductLines := TfrmProductLines.Create(Self);
    try
      frmProductLines.JobID := tvNewBidLog.DataController.GetValue(iRecordID, tvNewBidLogID.Index);
      frmProductLines.UserID := gasBinder.UserID;
      frmProductLines.ShowAppliance := sProductLine = 'ApplianceStage';
      frmProductLines.ShowCounterTop := sProductLine = 'CounterTopStage';
      frmProductLines.ShowFloor := sProductLine = 'FloorStage';
      frmProductLines.ShowDesign := sProductLine = 'DesignStage';
      frmProductLines.ShowWindow := sProductLine = 'WindowStage';
      frmProductLines.AccountManager := True;
      frmProductLines.ShowModal;
    finally
      frmProductLines.Release;
    end;
  end;
  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmAccountManager.tvNewBidLogDesignStageStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  cellValue: String;
begin
  inherited;
  cellValue := VarToStr(ARecord.Values[Aitem.Index]);

  if (ContainsText(cellValue, 'No Bid')) then AStyle := styNoBid
  else
  if (ContainsText(cellValue, 'Qual')) then AStyle := styQualify
  else
  if (ContainsText(cellValue, 'Bid')) then AStyle := styBid
  else
  if (ContainsText(cellValue, 'Lost')) then AStyle := styLost
  else
  if (ContainsText(cellValue, 'Sold')) then AStyle := stySold;

end;

procedure TfrmAccountManager.tvNotAwardedCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  APoint: TPoint;
  AHitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
  iRecordID, iLeadNumber: integer;
  frmProductLines: TfrmProductLines;
  sTempJobID, sTempJobNum: String;
begin
  inherited;

  APoint := GetMouseCursorPos;
  APoint := Sender.Site.ScreenToClient((APoint));
  AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);
  Screen.Cursor := crSQLWait;

  if AHitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(AHitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvNotAwarded.Controller.SelectedRecords[0].RecordIndex;
      sTempJobID := VarToStr(tvNotAwarded.DataController.GetValue(iRecordID, tvNotAwardedID.Index));
      sTempJobNum := VarToStr(tvNotAwarded.DataController.GetValue(iRecordID, tvNotAwardedJobNum.Index));
      if Length(sTempJobNum) > 0 then
      begin
        frmProductLines := TfrmProductLines.Create(Self);
        try
          frmProductLines.JobID := StrToIntDef(sTempJobID,0);
          frmProductLines.UserID := gasBinder.UserID;
          frmProductLines.ShowAppliance := False;
          frmProductLines.ShowCounterTop := False;
          frmProductLines.ShowFloor := False;
          frmProductLines.ShowDesign := False;
          frmProductLines.ShowWindow := False;
          frmProductLines.AccountManager := True;
          frmProductLines.ShowModal;
        finally
          frmProductLines.Release;
          btnRefreshGrid.Click;
        end;
      end
      else
      begin
      if frmNJLDataEntry = nil then
        Application.CreateForm(TfrmNJLDataEntry, frmNJLDataEntry);
        iLeadNumber := tvNotAwarded.DataController.GetValue(iRecordID, tvNotAwardedID.Index);
        frmNJLDataEntry.ShowForm(iLeadNumber);
        FreeAndNil(frmNJLDataEntry);
        btnRefreshGrid.Click;
        tvNotAwarded.DataController.Search.Locate(tvNotAwardedID.Index, IntToStr(iRecordID));
      end;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmAccountManager.tvNotAwardedEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if (AItem = tvNotAwardedJobFolderLink) then
    AAllow := True
  else
    AAllow := False
end;

procedure TfrmAccountManager.tvNotAwardedMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  s: Integer;
begin
  inherited;
  if (Button = mbRight) then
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
    end
    else
    if (HitTest.HitTestCode = htCell) and
        (HitTest is TcxGridRecordCellHitTest) and
          Assigned(TcxGridRecordCellHitTest(HitTest).GridRecord) and
           TcxGridRecordCellHitTest(hitTEst).GridRecord.IsData then
    begin
      APoint := Point(X, Y);
      APoint := Site.ClientToScreen(APoint);
      pmNotAwarded.Popup(APoint.X,Apoint.Y)
    end
  end;
end;

procedure TfrmAccountManager.tvSSBidSoldLogCounterTopActionNeededStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  cellValue: String;
begin
  inherited;
   cellValue := VarToStr(ARecord.Values[Aitem.Index]);

  if (ContainsText(cellValue, 'Request')) or
      (ContainsText(cellValue, 'Send')) then aStyle := dmAccountManager.styRed;

  if ContainsText(cellValue, 'Follow-Up') then aStyle := dmAccountManager.styGreen;
end;

procedure TfrmAccountManager.tvSSBidSoldLogDblClick(Sender: TObject);
var
  iRecordID : integer;
  frmProductLines: TfrmProductLines;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  iRecordID := tvSSBidSoldLog.Controller.SelectedRecords[0].RecordIndex;
  frmProductLines := TfrmProductLines.Create(Self);
  try
    frmProductLines.JobID := tvSSBidSoldLog.DataController.GetValue(iRecordID, tvSSBidSoldLogJobID.Index);
    frmProductLines.UserID := gasBinder.UserID;
    frmProductLines.ShowAppliance := False;
    frmProductLines.ShowCounterTop := True;
    frmProductLines.ShowFloor := False;
    frmProductLines.ShowDesign := False;
    frmProductLines.ShowWindow := False;
    frmProductLines.AccountManager := True;
    frmProductLines.ShowModal;
  finally
    frmProductLines.Release;
  end;

  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmAccountManager.tvSSBidSoldLogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if AItem = tvSSBidSoldLogJobFolderLink then AAllow := True else AAllow := False;
end;

procedure TfrmAccountManager.tvSSBidSoldLogPDSSalesRepStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Column: TcxCustomGridTableItem;
  ContractrRep: String;
  SSRep: String;
begin
  inherited;
  SSRep := VarToStr(ARecord.Values[Aitem.Index]);
  Column := (Sender as TcxGridDBTableView).GetColumnByFieldName('ContractorCFSalesRep');
  ContractrRep := VarToStr(ARecord.Values[Column.Index]);

  if (ContractrRep <> SSRep) then aStyle := dmAccountManager.styRed;
end;

procedure TfrmAccountManager.tvWCBidSoldLogDblClick(Sender: TObject);
var
  iRecordID : integer;
  frmProductLines: TfrmProductLines;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  iRecordID := tvWCBidSoldLog.Controller.SelectedRecords[0].RecordIndex;
  frmProductLines := TfrmProductLines.Create(Self);
  try
    frmProductLines.JobID := tvWCBidSoldLog.DataController.GetValue(iRecordID, tvDSBidSoldLogJobID.Index);
    frmProductLines.UserID := gasBinder.UserID;
    frmProductLines.ShowAppliance := False;
    frmProductLines.ShowCounterTop := False;
    frmProductLines.ShowFloor := False;
    frmProductLines.ShowDesign := False;
    frmProductLines.ShowWindow := True;
    frmProductLines.AccountManager := True;
    frmProductLines.ShowModal;
  finally
    frmProductLines.Release;
  end;

  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmAccountManager.tvWCBidSoldLogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if AItem = tvFLBidSoldLogJobFolderLink then AAllow := True else AAllow := False;
end;

procedure TfrmAccountManager.tvWCBidSoldLogPDSSalesRepStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Column: TcxCustomGridTableItem;
  ContractrRep: String;
  WCRep: String;
begin
  inherited;
  WCRep := VarToStr(ARecord.Values[Aitem.Index]);
  Column := (Sender as TcxGridDBTableView).GetColumnByFieldName('ContractorWCSalesRep');
  ContractrRep := VarToStr(ARecord.Values[Column.Index]);
  if (ContractrRep <> WCRep) then aStyle := dmAccountManager.styRed;
end;

procedure TfrmAccountManager.UpdateContractor1stBidSoldFinalized1Click(
  Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  spContractorAnalysis.ExecProc;
  qryContractors.Close;
  qryContractors.Open;
  Screen.Cursor := crDefault;
  MessageDlg('Contractor 1st Bid, Sold and Finalized data updated.', mtInformation, [mbOK], 0);
end;

procedure TfrmAccountManager.ViewJobDupInfo1Click(Sender: TObject);
var
  frmLinkedJobs : TfrmLinkedJobs;
  iRecordID : integer;
  FBookMark : TBookmark;
  sThisJobID: String;
begin
  inherited;
  if tvNotAwarded.Controller.SelectedRecordCount <> 1 then exit;
  Screen.Cursor := crSQLWait;

  FBookMark := TcxGridDBTableView(grd.ActiveView).DataController.DataSet.BookMark;
  iRecordID := tvNotAwarded.Controller.SelectedRecords[0].RecordIndex;
  sThisJobID := VarToStr(tvNotAwarded.DataController.GetValue(iRecordID, tvNotAwardedID.Index));

  frmLinkedJobs := TfrmLinkedJobs.Create(self);
  try
    frmLinkedJobs.JobID := StrToIntDef(VarToStr(tvNotAwarded.DataController.GetValue(iRecordID, tvNotAwardedID.Index)),0);
    frmLinkedJobs.ShowModal;
  finally
    frmLinkedJobs.Release;
  end;

  TcxGridDBTableView(grd.ActiveView).DataController.DataSet.BookMark := FBookMark;

  if (tvNotAwarded.DataController.Search.Locate(tvNotAwardedID.Index, sThisJobID)) then
  begin
    if not(tvNotAwarded.Controller.FocusedRow.IsData) then
    begin
      tvNotAwarded.Controller.FocusedRow.Expand(false);
      tvNotAwarded.Controller.GoToNext(False);
    end
    else
    begin
      tvNotAwarded.Controller.GoToNext(true);
      tvNotAwarded.Controller.FocusedRow.Expand(false);
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmAccountManager.ViewOpenPermits1Click(Sender: TObject);
var
  iRecordID: integer;
  sContractor: String;
begin
  inherited;
  if frmPermitHistory = nil then Application.CreateForm(TfrmPermitHistory, frmPermitHistory);

  iRecordID:= tvContractors.Controller.SelectedRecords[0].RecordIndex;
  sContractor := tvContractors.DataController.GetValue(iRecordID, tvContractorsName.Index);
  try
    frmPermitHistory.CompanyName := sContractor;
    frmPermitHistory.UserID := gasBinder.UserID;
    frmPermitHistory.ContractorID := StrToIntDef(VarToStr(tvContractors.DataController.GetValue(iRecordID, tvContractorsID.Index)),0);
    frmPermitHistory.Show;
  finally
//    frmPermitHistory.Release;
  end;
end;

procedure TfrmAccountManager.WindowCoveringsFollowUpReport1Click(
  Sender: TObject);
begin
  inherited;
  LaunchReports('gmWindowFollowUpReport.exe');
end;

end.

