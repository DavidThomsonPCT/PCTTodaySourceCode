unit ufrmSolidSurfaceTracking;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, Data.DB, cxDBData, cxTextEdit, cxCalendar, cxCurrencyEdit,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, PCTExpandAll, PCTCollapseAll, dxPSCore,
  dxPScxCommon, cxClasses, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxGridCustomView, cxGrid, cxMemo,
  cxHyperLinkEdit, uGridOperations, dxScrollbarAnnotations,
  cxGridCustomPopupMenu, cxGridPopupMenu, dxPScxDBEditorLnks, dxPSTextLnk,
  JvCreateProcess, Vcl.StdCtrls, System.UITypes, ShellAPI, cxCheckBox,
  cxDBLookupComboBox, System.ImageList, Vcl.ImgList, cxImageList,
  System.DateUtils, cxDateUtils, System.Types, cxVariants, cxImageComboBox,
  cxDropDownEdit, cxEditRepositoryItems, Data.Win.ADODB, dxPScxExtDBEditorLnks,
  Vcl.AppEvnts, dxPSPrVwAdv, dxPSPrVwRibbon, dxBarBuiltInMenu,
  dxSpellCheckerCore, dxSpellChecker, cxGridExportLink, dxPSImgLnk;

type
  TfrmSolidSurfaceTracking = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefreshGrid: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    tvSalesLog: TcxGridDBTableView;
    lvSalesLog: TcxGridLevel;
    grdCounterTop: TcxGrid;
    tvSalesLogJobID: TcxGridDBColumn;
    tvSalesLogJobNum: TcxGridDBColumn;
    tvSalesLogPart: TcxGridDBColumn;
    tvSalesLogJob_Name: TcxGridDBColumn;
    tvSalesLogSales_Initial: TcxGridDBColumn;
    tvSalesLogCounterTopID: TcxGridDBColumn;
    tvSalesLogSold_Date: TcxGridDBColumn;
    tvSalesLogSold_Amount: TcxGridDBColumn;
    tvSalesLogFinalized_Date: TcxGridDBColumn;
    tvSalesLogFinalized_Amount: TcxGridDBColumn;
    tvSalesLogDeposit_Received: TcxGridDBColumn;
    tvSalesLogDeposit_Amount: TcxGridDBColumn;
    tvSalesLogOrdered_Date: TcxGridDBColumn;
    tvSalesLogOrderConfirmed_Date: TcxGridDBColumn;
    tvSalesLogInstallQuote_Sent: TcxGridDBColumn;
    tvSalesLogInstallQuote_Received: TcxGridDBColumn;
    tvSalesLogSiteInspection_Scheduled: TcxGridDBColumn;
    tvSalesLogSiteInspection_Complete: TcxGridDBColumn;
    tvSalesLogSiteIssues_Count: TcxGridDBColumn;
    tvSalesLogSiteIssues_Sent: TcxGridDBColumn;
    tvSalesLogSiteIssues_Complete: TcxGridDBColumn;
    tvSalesLogDeliveryInstall_Scheduled: TcxGridDBColumn;
    tvSalesLogDeliveryInstall_Complete: TcxGridDBColumn;
    tvSalesLogInstallInspected_Scheduled: TcxGridDBColumn;
    tvSalesLogInstallInspected_Complete: TcxGridDBColumn;
    tvSalesLogLostBid_Date: TcxGridDBColumn;
    tvSalesLogLostBid_Reason: TcxGridDBColumn;
    tvSalesLogLostBid_Detail: TcxGridDBColumn;
    tvSalesLogLostBid_AwardedTo: TcxGridDBColumn;
    tvSalesLogLostBid_Comments: TcxGridDBColumn;
    tvSalesLogJobFolderLink: TcxGridDBColumn;
    tvSalesLogStage: TcxGridDBColumn;
    tvSalesLogContractor: TcxGridDBColumn;
    tvSalesLogJob_Location: TcxGridDBColumn;
    tvSalesLogCurrentPrice: TcxGridDBColumn;
    tvSalesLogComments: TcxGridDBColumn;
    tvSalesLogTargetDelivery: TcxGridDBColumn;
    tvSalesLogNextFollowup: TcxGridDBColumn;
    tvSalesLogLoggedIn_By: TcxGridDBColumn;
    tvSalesLogLoggedIn_Date: TcxGridDBColumn;
    tvSalesLogReviewPM_Date: TcxGridDBColumn;
    tvSalesLogPaySent_Date: TcxGridDBColumn;
    tvSalesLogPaySent_Closed: TcxGridDBColumn;
    tvSalesLogPayReceived_Date: TcxGridDBColumn;
    tvSalesLogPayReceived_Closed: TcxGridDBColumn;
    tvSalesLogCounterTopActionNeeded: TcxGridDBColumn;
    tvSalesLogCabinetJobStage: TcxGridDBColumn;
    tvSalesLogPDSSalesRep: TcxGridDBColumn;
    tvSalesLogCurrentDate: TcxGridDBColumn;
    tvSalesLogCommitted_Delivery_Date: TcxGridDBColumn;
    tvSalesLogMaterials_Delivered: TcxGridDBColumn;
    tvSalesLogClosed_By_Payment: TcxGridDBColumn;
    tvSalesLogClosedByPaymentUser: TcxGridDBColumn;
    tvSalesLogClosedByPaymentDate: TcxGridDBColumn;
    tvSalesLogFirstMeeting: TcxGridDBColumn;
    tvSalesLogMeetingCount: TcxGridDBColumn;
    tvSalesLogDescription: TcxGridDBColumn;
    tvSalesLogCustomerJobStatus: TcxGridDBColumn;
    tvSalesLogCabinetJobStageDate: TcxGridDBColumn;
    tvSalesLogCabinetJobStageAmount: TcxGridDBColumn;
    tvSalesLogRequested_By: TcxGridDBColumn;
    tvSalesLogRequested_Date: TcxGridDBColumn;
    tvSalesLogComplete_By: TcxGridDBColumn;
    tvSalesLogComplete_Date: TcxGridDBColumn;
    tvSalesLogBidSent_By: TcxGridDBColumn;
    tvSalesLogBidSent_Date: TcxGridDBColumn;
    tvSalesLogBidSent_Amount: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton4: TToolButton;
    btnAddNew: TToolButton;
    cxLookAndFeelController1: TcxLookAndFeelController;
    ToolButton5: TToolButton;
    cxGridPopupMenu1: TcxGridPopupMenu;
    MainMenu1: TMainMenu;
    Reports1: TMenuItem;
    CountertopOverviewReport1: TMenuItem;
    JvCreateProcess: TJvCreateProcess;
    gbJobSearch: TGroupBox;
    edtJobSearch: TEdit;
    LostSolidSurfaceBids1: TMenuItem;
    lvContractor: TcxGridLevel;
    tvContractor: TcxGridDBTableView;
    tvContractorName: TcxGridDBColumn;
    tvContractorOwner: TcxGridDBColumn;
    tvContractorOffice_Location: TcxGridDBColumn;
    tvContractorSales_Person: TcxGridDBColumn;
    tvContractorNext_Follow_Up: TcxGridDBColumn;
    tvContractorRanking: TcxGridDBColumn;
    tvContractorStatus: TcxGridDBColumn;
    tvContractorLoggedInBy: TcxGridDBColumn;
    tvContractorLogInDate: TcxGridDBColumn;
    tvContractorLastChangedBy: TcxGridDBColumn;
    tvContractorLastChangeDate: TcxGridDBColumn;
    tvContractorNotesToAdmin: TcxGridDBColumn;
    tvContractorLicenseNumber: TcxGridDBColumn;
    tvContractorBilling_Terms: TcxGridDBColumn;
    tvContractorStatusDetail: TcxGridDBColumn;
    tvContractorID: TcxGridDBColumn;
    tvContractorCustomer_Type: TcxGridDBColumn;
    tvContractorJob_Site_Signs_Approved: TcxGridDBColumn;
    tvContractorLast_12_Mo_Finalized_Sales: TcxGridDBColumn;
    tvContractorLast_24_mo_Finalized_Sales: TcxGridDBColumn;
    tvContractorActiveBidAmount: TcxGridDBColumn;
    tvContractorActiveSalesAmount: TcxGridDBColumn;
    tvContractorFirstFinalizedSalesDate: TcxGridDBColumn;
    tvContractorTotalBidAmount: TcxGridDBColumn;
    tvContractorTotalSalesAmount: TcxGridDBColumn;
    tvContractorProject_Coord: TcxGridDBColumn;
    tvContractorTotalFinalizedAmount: TcxGridDBColumn;
    tvContractorStatus_Note: TcxGridDBColumn;
    tvContractorArea_Region: TcxGridDBColumn;
    tvContractorStage_Last_Change_DT: TcxGridDBColumn;
    tvContractorLastAssignedDate: TcxGridDBColumn;
    tvContractorPriority: TcxGridDBColumn;
    tvContractorStreet_Number: TcxGridDBColumn;
    tvContractorStreet_Name: TcxGridDBColumn;
    tvContractorAddress2: TcxGridDBColumn;
    tvContractorState: TcxGridDBColumn;
    tvContractorZip: TcxGridDBColumn;
    tvContractorPhone: TcxGridDBColumn;
    tvContractorRegion: TcxGridDBColumn;
    tvContractorSales_Person_Last_Assigned: TcxGridDBColumn;
    tvContractorBusinessProfile: TcxGridDBColumn;
    tvContractorLast_Posted_Status: TcxGridDBColumn;
    tvContractorLast_Posted_Stage: TcxGridDBColumn;
    tvContractorLast_Edit_Date: TcxGridDBColumn;
    tvContractorTotalLostBidAmount: TcxGridDBColumn;
    tvContractorLast_Status_Comment: TcxGridDBColumn;
    tvContractorLast_Status_Date: TcxGridDBColumn;
    tvContractorPrimary_Const_Type: TcxGridDBColumn;
    tvContractorAreas: TcxGridDBColumn;
    tvContractorProjectValues: TcxGridDBColumn;
    tvContractorProjectsPerYear: TcxGridDBColumn;
    tvContractorUsesDesigner: TcxGridDBColumn;
    tvContractorCompanyFit: TcxGridDBColumn;
    tvContractorBuyingProfile_Comments: TcxGridDBColumn;
    tvContractorPrimaryContactID: TcxGridDBColumn;
    tvContractorSubmit_Proposal_To: TcxGridDBColumn;
    tvContractorPrevious_Cabinet_Suppliers: TcxGridDBColumn;
    tvContractorYearsInBusiness: TcxGridDBColumn;
    tvContractorShowroomVisit: TcxGridDBColumn;
    tvContractorAvgCabCost: TcxGridDBColumn;
    tvContractorUsesCabs: TcxGridDBColumn;
    tvContractorUsesSelections: TcxGridDBColumn;
    tvContractorUsesCounters: TcxGridDBColumn;
    tvContractorUsesFlooring: TcxGridDBColumn;
    tvContractorUsesAppliances: TcxGridDBColumn;
    tvContractorUsesWindowCovers: TcxGridDBColumn;
    tvContractorServiceComments: TcxGridDBColumn;
    tvContractorPDSTargetCustomer: TcxGridDBColumn;
    tvContractorPrivateTourDate: TcxGridDBColumn;
    tvContractorLastFollowupComment: TcxGridDBColumn;
    tvContractorBusinessFolderLink: TcxGridDBColumn;
    tvContractorDocsAvailable: TcxGridDBColumn;
    tvContractorJobCount: TcxGridDBColumn;
    lvDeliveryLog: TcxGridLevel;
    tvDeliveryLog: TcxGridDBTableView;
    tvDeliveryLogID: TcxGridDBColumn;
    tvDeliveryLogJobNum: TcxGridDBColumn;
    tvDeliveryLogPart: TcxGridDBColumn;
    tvDeliveryLogContractor: TcxGridDBColumn;
    tvDeliveryLogJob_Name: TcxGridDBColumn;
    tvDeliveryLogJob_Location: TcxGridDBColumn;
    tvDeliveryLogSales_Initial: TcxGridDBColumn;
    tvDeliveryLogApproved_Sales: TcxGridDBColumn;
    tvDeliveryLogloggedin: TcxGridDBColumn;
    tvDeliveryLogbidsubmitted: TcxGridDBColumn;
    tvDeliveryLognextfollowupdate: TcxGridDBColumn;
    tvDeliveryLogbidresult: TcxGridDBColumn;
    tvDeliveryLogbidamount: TcxGridDBColumn;
    tvDeliveryLogbidresultdate: TcxGridDBColumn;
    tvDeliveryLogawardedto: TcxGridDBColumn;
    tvDeliveryLogawardreason: TcxGridDBColumn;
    tvDeliveryLogLost_Sales_Date: TcxGridDBColumn;
    tvDeliveryLogFinalized_Date: TcxGridDBColumn;
    tvDeliveryLogLoggedInBy: TcxGridDBColumn;
    tvDeliveryLogClose_Detail_ID: TcxGridDBColumn;
    tvDeliveryLogGreenFolderLink: TcxGridDBColumn;
    tvDeliveryLogCommitted_Delivery_Date: TcxGridDBColumn;
    tvDeliveryLogJobStage: TcxGridDBColumn;
    tvDeliveryLogLF_SIZE: TcxGridDBColumn;
    tvDeliveryLogSales_Amount: TcxGridDBColumn;
    tvDeliveryLogFinalized_Amount: TcxGridDBColumn;
    tvDeliveryLogGreen_Folder_Completed: TcxGridDBColumn;
    tvDeliveryLogQualifying_Close_Date: TcxGridDBColumn;
    tvDeliveryLogCustomer_Expected_Delivery: TcxGridDBColumn;
    tvDeliveryLogMfg_Start: TcxGridDBColumn;
    tvDeliveryLogPlanned_Install_Date: TcxGridDBColumn;
    tvDeliveryLogLast_FollowedUp_On: TcxGridDBColumn;
    tvDeliveryLogDelComments: TcxGridDBColumn;
    tvDeliveryLogLFbid: TcxGridDBColumn;
    tvDeliveryLogShipped: TcxGridDBColumn;
    tvDeliveryLogCommittedDeliveryWeeks: TcxGridDBColumn;
    tvDeliveryLogDelivery_Comments: TcxGridDBColumn;
    tvDeliveryLogRecordType: TcxGridDBColumn;
    tvDeliveryLogCounterTopID: TcxGridDBColumn;
    tvDeliveryLogGreenFolder_Complete: TcxGridDBColumn;
    tvDeliveryLogOrdered_Date: TcxGridDBColumn;
    tvDeliveryLogSiteInspection_Complete: TcxGridDBColumn;
    tvDeliveryLogDeliveryInstall_Scheduled: TcxGridDBColumn;
    tvDeliveryLogInstallInspected_Complete: TcxGridDBColumn;
    tvDeliveryLogFinalized_Sales: TcxGridDBColumn;
    tvDeliveryLogJobSiteShutdown: TcxGridDBColumn;
    tvDeliveryLogSolidSurfaceStage: TcxGridDBColumn;
    tvDeliveryLogOrderPO_Num: TcxGridDBColumn;
    tvDeliveryLogJobFolderLink: TcxGridDBColumn;
    popSalesLog: TPopupMenu;
    GroupThisColumnByDay1: TMenuItem;
    GroupThisColumnByWeek1: TMenuItem;
    GroupThisColumnByMonth1: TMenuItem;
    GroupByQuarter1: TMenuItem;
    GroupThisColumnByYear1: TMenuItem;
    cxEditRepository1: TcxEditRepository;
    cxEditRepository1ImageComboBoxItem1: TcxEditRepositoryImageComboBoxItem;
    tvContractorFirstFinalizedDate: TcxGridDBColumn;
    tvContractorPastTwoYearsVolume: TcxGridDBColumn;
    tvContractorClosedRatio: TcxGridDBColumn;
    SolidSurfaceFollowUpReport1: TMenuItem;
    lvCustomerService: TcxGridLevel;
    tvCustomerService: TcxGridDBTableView;
    tvCustomerServiceJobID: TcxGridDBColumn;
    tvCustomerServiceJobNum: TcxGridDBColumn;
    tvCustomerServicePart: TcxGridDBColumn;
    tvCustomerServiceContractor: TcxGridDBColumn;
    tvCustomerServiceJob_Name: TcxGridDBColumn;
    tvCustomerServiceJob_Location: TcxGridDBColumn;
    tvCustomerServiceSales_Initial: TcxGridDBColumn;
    tvCustomerServiceJobStage: TcxGridDBColumn;
    tvCustomerServiceSolidSurfaceCommittedDeliveryDate: TcxGridDBColumn;
    tvCustomerServiceMfg_Start: TcxGridDBColumn;
    tvCustomerServiceCabinetShippedDate: TcxGridDBColumn;
    tvCustomerServiceSolidSurfaceID: TcxGridDBColumn;
    tvCustomerServiceSolidSurfaceInstallComletedDate: TcxGridDBColumn;
    tvCustomerServiceSolidSurfaceStage: TcxGridDBColumn;
    tvCustomerServiceJobFolderLink: TcxGridDBColumn;
    tvCustomerServiceCustomerServiceID: TcxGridDBColumn;
    tvCustomerServiceCSLoginBy: TcxGridDBColumn;
    tvCustomerServiceCSLoginDate: TcxGridDBColumn;
    tvCustomerServiceCSType: TcxGridDBColumn;
    tvCustomerServiceCSFollowUpDate: TcxGridDBColumn;
    tvCustomerServiceCSComments: TcxGridDBColumn;
    tvCustomerServiceDeliveryInstall_Complete: TcxGridDBColumn;
    tvCustomerServiceCSClosedDate: TcxGridDBColumn;
    tvCustomerServiceCSClosedBy: TcxGridDBColumn;
    tvCustomerServiceCSAssignedTo: TcxGridDBColumn;
    tvCustomerServiceCabinetCommittedDeliveryDate: TcxGridDBColumn;
    tvCustomerServiceFollowUpNotes: TcxGridDBColumn;
    GroupBox1: TGroupBox;
    edtCSJobNum: TEdit;
    qryFindCS: TADODataSet;
    SolidSurfacePLReport1: TMenuItem;
    SolidSurfaceMarginReport1: TMenuItem;
    SolidSurfacePOReport1: TMenuItem;
    SolidSurfaceActivityReport1: TMenuItem;
    tvDeliveryLogSSSalesRep: TcxGridDBColumn;
    tvCustomerServiceSSSalesRep: TcxGridDBColumn;
    imgLstSortGlyphs: TcxImageList;
    tvContractorSalesRep: TcxGridDBColumn;
    tvContractorNotes: TcxGridDBColumn;
    Panel1: TPanel;
    tvDeliveryLogMaterialsScheduledDate: TcxGridDBColumn;
    tvDeliveryLogMaterialsReceivedDate: TcxGridDBColumn;
    tvSalesLogProductCost: TcxGridDBColumn;
    tvSalesLogProductPOCount: TcxGridDBColumn;
    tvSalesLogInstallCost: TcxGridDBColumn;
    tvSalesLogInstallPOCount: TcxGridDBColumn;
    tvSalesLogContractorCFSalesRep: TcxGridDBColumn;
    tvSalesLogConSSRepMatch: TcxGridDBColumn;
    Modules1: TMenuItem;
    PriceSchedule1: TMenuItem;
    tvSalesLogSalesProbability: TcxGridDBColumn;
    tvSalesLogPriceSchedule: TcxGridDBColumn;
    dxSpellChecker1: TdxSpellChecker;
    tvDeliveryLogJobSuperContact: TcxGridDBColumn;
    tvDeliveryLogOwnerContact: TcxGridDBColumn;
    btnExportToExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    ToolButton7: TToolButton;
    tvSalesLogClosedBidDetail: TcxGridDBColumn;
    tvSalesLogClosedSaleDetail: TcxGridDBColumn;
    qryContractor: TADODataSet;
    dsContractor: TDataSource;
    qrySalesLog: TADODataSet;
    dsSalesLog: TDataSource;
    qryDeliveryLog: TADODataSet;
    dsDeliveryLog: TDataSource;
    qryCustomerService: TADODataSet;
    dsCustomerService: TDataSource;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvSalesLogDblClick(Sender: TObject);
    procedure btnAddNewClick(Sender: TObject);
    procedure tvSalesLogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure CountertopOverviewReport1Click(Sender: TObject);
    procedure edtJobSearchKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure LostSolidSurfaceBids1Click(Sender: TObject);
    procedure grdCounterTopActiveTabChanged(Sender: TcxCustomGrid;
      ALevel: TcxGridLevel);
    procedure tvContractorCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvContractorCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvContractorMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure tvContractorNext_Follow_UpStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvContractorPermitRanking1GetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvContractorActiveBidAmountGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvDeliveryLogDblClick(Sender: TObject);
    procedure tvDeliveryLogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvDeliveryLogJobSiteShutdownStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure SolidSurfaceFollowUpReport1Click(Sender: TObject);
    procedure tvCustomerServiceEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure edtCSJobNumKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvCustomerServiceDblClick(Sender: TObject);
    procedure tvCustomerServiceCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure SolidSurfacePLReport1Click(Sender: TObject);
    procedure SolidSurfaceMarginReport1Click(Sender: TObject);
    procedure SolidSurfacePOReport1Click(Sender: TObject);
    procedure tvSalesLogCounterTopActionNeededStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure SolidSurfaceActivityReport1Click(Sender: TObject);
    procedure GroupThisColumnByDay1Click(Sender: TObject);
    procedure GroupThisColumnByWeek1Click(Sender: TObject);
    procedure GroupThisColumnByMonth1Click(Sender: TObject);
    procedure GroupByQuarter1Click(Sender: TObject);
    procedure GroupThisColumnByYear1Click(Sender: TObject);
    procedure tvSalesLogDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvSalesLogCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure tvSalesLogMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure tvSalesLogCustomerJobStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvSalesLogPDSSalesRepStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure PriceSchedule1Click(Sender: TObject);
    procedure btnExportToExcelClick(Sender: TObject);
  private
    { Private declarations }
    HitColumn: Integer;
    procedure ExecuteApp(sAppName, sPath: String);
    procedure GetLatestAppVersion(sSentAppName: String);
    procedure JobSearch(const aSearch: String);
    procedure LaunchReports(const sFile: string);
    procedure CSSearch(const aJobNum: String);
    function GetDateQuarterValue(ADate: TDateTime): String;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
  public
    { Public declarations }
  end;

const
  // grouping constants
  cGroupByWeek    = 2;
  cGroupByMonth   = 3;
  cGroupByQuarter = 4;
  cGroupByYear    = 5;

var
  frmSolidSurfaceTracking: TfrmSolidSurfaceTracking;
  LOCAL_APP_FOLDER:   String;
  SHARED_APP_FOLDER:  String;
  SHARED_ROOT_FOLDER: String;

implementation

uses uGasBinder, udmSolidSurfaceTracking, ufrmSolidSurfaceJobSelect,
  udmProductLines, ufrmProductLines, ufrmProgress, udmGASBinder,
  uAssocExec, ufrmFindSolidSurfaceJob, ufrmLeadsDataEntry,
  ufrmSolidSurfaceCustomerService, ufrmSolidSurfaceCustomerServiceDEF,
  ufrmSolidSurfacePriceSchedule;

{$R *.dfm}

procedure TfrmSolidSurfaceTracking.CountertopOverviewReport1Click(
  Sender: TObject);
begin
  inherited;
  LaunchReports('gmSolidSurfaceOverviewReport.exe');
end;

procedure TfrmSolidSurfaceTracking.CSSearch(const aJobNum: String);
var
  FSolidSurfaceID, FJobID: Integer;
  frmSolidSurfaceCustomerService: TfrmSolidSurfaceCustomerService;
begin
  Screen.Cursor := crSQLWait;
  if FindSolidSurfaceJob(edtCSJobNum.Text, FSolidSurfaceID, FJobID) then
  begin
    try
      frmSolidSurfaceCustomerService := TfrmSolidSurfaceCustomerService.Create(Self);
      frmSolidSurfaceCustomerService.JobID := FJobID;
      frmSolidSurfaceCustomerService.SolidSurfaceID := FSolidSurfaceID;
      frmSolidSurfaceCustomerService.UserID := gasBinder.UserID;
      frmSolidSurfaceCustomerService.ShowModal;
    finally
      frmSolidSurfaceCustomerService.Release;
      btnRefreshGrid.Click;
    end;
  end;
  Screen.Cursor := crDefault;
  btnRefreshGrid.Click;
end;

procedure TfrmSolidSurfaceTracking.edtCSJobNumKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then
  begin
    if (Length(edtCSJobNum.Text) > 0) then CSSearch(edtCSJobNum.Text);
    edtCSJobNum.Clear;
  end;
end;

procedure TfrmSolidSurfaceTracking.edtJobSearchKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then
  begin
    if (Length(edtJobSearch.Text) > 0) then JobSearch(edtJobSearch.Text);
    edtJobSearch.Clear;
  end;
end;

function TfrmSolidSurfaceTracking.EndDateOfQuarter(ADate: TDateTime;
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

procedure TfrmSolidSurfaceTracking.ExecuteApp(sAppName, sPath: String);
var
  sPswrd, sColSec, sCommandLine, sAppName1, sDir, sAppType, sCurrDir: String;
  AssExc: TAssocExec;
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

procedure TfrmSolidSurfaceTracking.FormCreate(Sender: TObject);
begin
  FormRev := '2.2f';
  inherited;
  TdxVisualRefinements.Reset;

  LOCAL_APP_FOLDER   := '.\modules\';
  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';
end;

procedure TfrmSolidSurfaceTracking.FormShow(Sender: TObject);
var
  SalesFilter, DeliveryFilter: TcxFilterCriteriaItemList;
begin
  inherited;
  with tvContractor.DataController.Filter do
  begin
    BeginUpdate;
    Clear;
    tvContractor.DataController.Filter.AddItem(Root,tvContractorStatus, foNotLike, '%Closed%', 'Closed');
    Active := True;
    EndUpdate;
  end;

  tvSalesLog.DataController.Filter.BeginUpdate;
  try
    tvSalesLog.DataController.Filter.Root.Clear;
    SalesFilter := tvSalesLog.DataController.Filter.Root.AddItemList(fboOr);
    SalesFilter.AddItem(tvSalesLogStage, foEqual, '01 - Qualified', '01 - Qualified');
    SalesFilter.AddItem(tvSalesLogStage, foEqual, '02 - Bid', '02 - Bid');
    SalesFilter.AddItem(tvSalesLogStage, foEqual, '03 - Sold', '03 - Sold');
  finally
    tvSalesLog.DataController.Filter.Active := True;
    tvSalesLog.DataController.Filter.EndUpdate;
  end;

  tvDeliveryLog.DataController.Filter.BeginUpdate;
  try
    tvDeliveryLog.DataController.Filter.Root.Clear;
    DeliveryFilter := tvDeliveryLog.DataController.Filter.Root.AddItemList(fboOr);
    DeliveryFilter.AddItem(tvDeliveryLogSolidSurfaceStage, foEqual, '04 - Finalized', '04 - Finalized');
    DeliveryFilter.AddItem(tvDeliveryLogSolidSurfaceStage, foEqual, '05 - Material Ordered', '05 - Material Ordered');
    DeliveryFilter.AddItem(tvDeliveryLogSolidSurfaceStage, foEqual, '06 - Material Received', '06 - Material Received');
  finally
    tvDeliveryLog.DataController.Filter.Active := True;
    tvDeliveryLog.DataController.Filter.EndUpdate;
  end;

  tvCustomerService.DataController.Filter.BeginUpdate;
  try
    tvCustomerService.DataController.Filter.Root.Clear;
    tvCustomerService.DataController.Filter.Root.AddItem
          (tvCustomerServiceCSClosedDate, foEqual, NULL ,'Not Closed');
  finally
    tvCustomerService.DataController.Filter.Active := True;
    tvCustomerService.DataController.Filter.EndUpdate;
  end;

  grdCounterTop.ActiveLevel := lvSalesLog;

  SaveGridToRegistry(tvContractor);
  SaveGridToRegistry(tvSalesLog);
  SaveGridToRegistry(tvDeliveryLog);
  SaveGridToRegistry(tvCustomerService);
end;

function TfrmSolidSurfaceTracking.GetDateQuarterValue(ADate: TDateTime): String;
var
  sqtr, sYr: string;
  i, iQtr: integer;
begin
  iQtr := 0;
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

procedure TfrmSolidSurfaceTracking.GetLatestAppVersion(sSentAppName: String);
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

  sAppParams:= 'AppParams="' + RightStr(sSentAppName, Length(sSentAppName) - Pos('.exe', sSentAppName) - 4) + '"';
  sAppName:= LeftStr(sSentAppName, Pos('.exe', sSentAppName) + 3);
  sWorkingDirectory:=  GetCurrentDir;
  sWorkingDirectory := 'C:\pcttoday\modules';
  if pos('.\', sWorkingDirectory) = 1 then
  begin
    sWorkingDirectory:= RightStr(sWorkingDirectory, Length(sWorkingDirectory) - 2);
    sWorkingDirectory:= ExtractFilePath(Application.ExeName) + sWorkingDirectory;
  end;

  sAppName:= ExtractFileName(sAppName);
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
  end;

  sCommandLine :=
    SHARED_APP_FOLDER + 'gasGUM.EXE AppID=' + sAppName +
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
    bWaitForTerminate:= WaitForTerminate;
    WaitForTerminate:= True;
    Run;
    while state = psWaiting do
    begin
      Sleep(100);
      Application.ProcessMessages;
    end;
    WaitForTerminate:= bWaitForTerminate;
  end;

  AppLog.Msg := '    Exit GetLatestAppVersion: [' + sSentAppName + ']';
end;

procedure TfrmSolidSurfaceTracking.grdCounterTopActiveTabChanged(
  Sender: TcxCustomGrid; ALevel: TcxGridLevel);
begin
  inherited;
  Screen.Cursor := crSQLWait;

  if (ALevel = lvContractor) and not(qryContractor.Active) then
  begin
    qryContractor.Close;
    qryContractor.Open;
  end;

  if (ALevel = lvSalesLog) and not(qrySalesLog.Active) then
  begin
    qrySalesLog.Close;
    qrySalesLog.Open;
  end;

  if (ALevel = lvDeliveryLog) and not(qryDeliveryLog.Active) then
  begin
    qryDeliveryLog.Close;
    qryDeliveryLog.Open;
  end;

  if (ALevel = lvCustomerService) and not(qryCustomerService.Active) then
  begin
    qryCustomerService.Close;
    qryCustomerService.Open;
  end;

  Screen.Cursor := crDefault;
end;

procedure TfrmSolidSurfaceTracking.GroupByQuarter1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(lvSalesLog.GridView);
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

procedure TfrmSolidSurfaceTracking.GroupThisColumnByDay1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(lvSalesLog.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(0,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp);
end;

procedure TfrmSolidSurfaceTracking.GroupThisColumnByMonth1Click(
  Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(lvSalesLog.GridView);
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

procedure TfrmSolidSurfaceTracking.GroupThisColumnByWeek1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(lvSalesLog.GridView);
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

procedure TfrmSolidSurfaceTracking.GroupThisColumnByYear1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(lvSalesLog.GridView);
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

procedure TfrmSolidSurfaceTracking.JobSearch(const aSearch: String);
var
  FCounterTopID, FJobID: Integer;
  frmProductLine: TfrmProductLines;
begin
  Screen.Cursor := crSQLWait;
  if FindSolidSurfaceJob(edtJobSearch.Text, FCounterTopID, FJobID) then
  begin
    try
      frmProductLines := TfrmProductLines.Create(Self);
      frmProductLines.JobID := FJobID;
      frmProductLines.UserID := gasBinder.UserID;
      frmProductLines.ShowCabinets := False;
      frmProductLines.ShowAppliance := False;
      frmProductLines.ShowCounterTop := True;
      frmProductLines.ShowFloor := False;
      frmProductLines.ShowDesign := False;
      frmProductLines.ShowWindow := False;
      frmProductLines.ShowModal;
    finally
      frmProductLines.Release;
    end;
  end;
  Screen.Cursor := crDefault;
  btnRefreshGrid.Click;
end;

procedure TfrmSolidSurfaceTracking.LaunchReports(const sFile: string);
begin
  Screen.Cursor := crHourGlass;

  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + gasBinder.UserID
     + ' AutoUpdate=True',
     ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

procedure TfrmSolidSurfaceTracking.LostSolidSurfaceBids1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmLostSolidSurfaceBidsReport.exe');
end;

procedure TfrmSolidSurfaceTracking.PriceSchedule1Click(Sender: TObject);
var
  frmSolidSurfacePriceSchedule: TfrmSolidSurfacePriceSchedule;
begin
  inherited;
  frmSolidSurfacePriceSchedule := TfrmSolidSurfacePriceSchedule.Create(self);
  try
    frmSolidSurfacePriceSchedule.UserID := gasBinder.UserID;
    frmSolidSurfacePriceSchedule.ShowModal;
  finally
    frmSolidSurfacePriceSchedule.Release;
  end;
end;

procedure TfrmSolidSurfaceTracking.tvContractorActiveBidAmountGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText = '$0' then AText := '';
end;

procedure TfrmSolidSurfaceTracking.tvContractorCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID, iContractorID : Integer;
  sFolderName, sContractor : String;
  SelectedContractor: String;
//  frmLeadsDataEntry: TfrmLeadsDataEntry;
begin
  inherited;
  if tvContractor.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crSQLWait;
  if ACellViewInfo.Item.Name = 'tvContractorBusinessFolderLink' then
  begin
    iRecordID := tvContractor.Controller.SelectedRecords[0].RecordIndex;
    sFolderName := VarToStr(tvContractor.DataController.GetValue(iRecordID, tvContractorBusinessFolderLink.Index));
    if (Length(sFolderName) > 0) and (DirectoryExists(sFolderName)) then
    begin
      ShellExecute(Application.Handle, 'open', 'explorer.exe', PChar('/open,"' + sFolderName+'"'), nil, SW_NORMAL);
    end;
  end
  else
  begin
    iRecordID:= tvContractor.Controller.SelectedRecords[0].RecordIndex;
    SelectedContractor:= tvContractor.DataController.GetValue(iRecordID, tvContractorName.Index);
    iContractorID := tvContractor.DataController.GetValue(iRecordID, tvContractorID.Index);
    sContractor := tvContractor.DataController.GetValue(iRecordID, tvContractorName.Index);
    try
      if frmLeadsDataEntry = nil then
        frmLeadsDataEntry := TfrmLeadsDataEntry.Create(Self);
      frmLeadsDataEntry.SelectedContractor := SelectedContractor;
      frmLeadsDataEntry.iContractorID := iContractorID;
      frmLeadsDataEntry.sContractor := sContractor;
      frmLeadsDataEntry.ProductLine := 'Solid Surface';
      frmLeadsDataEntry.AsBusiness := 'Contractor';
      frmLeadsDataEntry.ShowModal;
    finally
//      frmLeadsDataEntry.Release;
    end;
    btnRefreshGrid.Click;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmSolidSurfaceTracking.tvContractorCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmSolidSurfaceTracking.tvContractorMouseDown(Sender: TObject;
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
        popSalesLog.Popup(APoint.X,Apoint.Y)
      end;
    end
  end;
end;

procedure TfrmSolidSurfaceTracking.tvContractorNext_Follow_UpStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ARecord.Values[AItem.Index] < Date then AStyle := dmSolidSurfaceTracking.styRed;
  if ARecord.Values[AItem.Index] = Date then AStyle := dmSolidSurfaceTracking.styGreen;
end;

procedure TfrmSolidSurfaceTracking.tvContractorPermitRanking1GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText = '0' then AText := '';
end;

procedure TfrmSolidSurfaceTracking.tvCustomerServiceCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmSolidSurfaceTracking.tvCustomerServiceDblClick(Sender: TObject);
var
  Site: TcxGridSite;
  p: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
  iRecordID, FCSID, FJobID, FSolidSurfaceID : integer;
  frmSolidSurfaceCustomerServiceDEF: TfrmSolidSurfaceCustomerServiceDEF;
begin
  Screen.Cursor := crSQLWait;
  Site := Sender as TcxGridSite;
  p := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(p);

  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvCustomerService.Controller.SelectedRecords[0].RecordIndex;
      FJobID := tvCustomerService.DataController.GetValue(iRecordID, tvCustomerServiceJobID.Index);
      FSolidSurfaceID := tvCustomerService.DataController.GetValue(iRecordID, tvCustomerServiceSolidSurfaceID.Index);
      FCSID := tvCustomerService.DataController.GetValue(iRecordID, tvCustomerServiceCustomerServiceID.Index);

      try
        frmSolidSurfaceCustomerServiceDEF := TfrmSolidSurfaceCustomerServiceDEF.Create(Self);
        frmSolidSurfaceCustomerServiceDEF.CSID := FCSID;
        frmSolidSurfaceCustomerServiceDEF.SolidSurfaceID := FSolidSurfaceID;
        frmSolidSurfaceCustomerServiceDEF.UserID := gasBinder.UserID;
        frmSolidSurfaceCustomerServiceDEF.JobID := FJobID;
        frmSolidSurfaceCustomerServiceDEF.ShowModal;
      finally
        frmSolidSurfaceCustomerServiceDEF.Release;
        btnRefreshGrid.Click;
      end;
    end
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmSolidSurfaceTracking.tvCustomerServiceEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if AItem = tvCustomerServiceJobFolderLink then AAllow := True else AAllow := False;
end;

procedure TfrmSolidSurfaceTracking.tvDeliveryLogDblClick(Sender: TObject);
var
  iRecordID : integer;
  frmProductLines: TfrmProductLines;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
    iRecordID := tvDeliveryLog.Controller.SelectedRecords[0].RecordIndex;

    frmProductLines := TfrmProductLines.Create(Self);
    frmProductLines.JobID := tvDeliveryLog.DataController.GetValue(iRecordID, tvDeliveryLogID.Index);
    frmProductLines.UserID := gasBinder.UserID;
    frmProductLines.ShowCabinets := False;
    frmProductLines.ShowAppliance := False;
    frmProductLines.ShowCounterTop := True;
    frmProductLines.ShowFloor := False;
    frmProductLines.ShowDesign := False;
    frmProductLines.ShowWindow := False;
    frmProductLines.ShowModal;
  finally
    frmProductLines.Release;
  end;

  btnRefreshGrid.Click;
  Screen.Cursor := crArrow;
end;

procedure TfrmSolidSurfaceTracking.tvDeliveryLogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvDeliveryLogJobFolderLink then AAllow := True;
end;

procedure TfrmSolidSurfaceTracking.tvDeliveryLogJobSiteShutdownStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (UpperCase(VarToStr(ARecord.Values[AItem.Index])) = 'TRUE') then aStyle := dmSolidSurfaceTracking.styClosed;
  if (UpperCase(VarToStr(ARecord.Values[AItem.Index])) = 'FALSE') then aStyle := dmSolidSurfaceTracking.styOpen;
end;

procedure TfrmSolidSurfaceTracking.tvSalesLogCounterTopActionNeededStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  cellValue: String;
begin
  inherited;
   cellValue := VarToStr(ARecord.Values[Aitem.Index]);

  if (ContainsText(cellValue, 'Request')) or
      (ContainsText(cellValue, 'Send')) then aStyle := dmSolidSurfaceTracking.styRed;

  if ContainsText(cellValue, 'Follow-Up') then aStyle := dmSolidSurfaceTracking.styGreen;
end;

procedure TfrmSolidSurfaceTracking.tvSalesLogCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvSalesLog.GridView).ItemCount - 1 do
  begin   // Iterate
     // check column text against grouping text and grouping columns tag #
    // by week tag=1
    if (Pos(TcxGridDBTableView(lvSalesLog.GridView).Items[I].Caption, AViewInfo.Text) > 0 {= cRangeByWeek}) and
         (TcxGridDBTableView(lvSalesLog.GridView).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end
    // by month tag=2
    else
    if (Pos(TcxGridDBTableView(lvSalesLog.GridView).Items[I].Caption, AViewInfo.Text) > 0 {=cRangeByMonth}) and
        (TcxGridDBTableView(lvSalesLog.GridView).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=3
    else
    if (Pos(TcxGridDBTableView(lvSalesLog.GridView).Items[I].Caption, AViewInfo.Text) > 0 {= cRangeByQuarter}) and
        (TcxGridDBTableView(lvSalesLog.GridView).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=4
    else
    if (Pos(TcxGridDBTableView(lvSalesLog.GridView).Items[I].Caption, AViewInfo.Text) > 0 {= cRangeByYear}) and
        (TcxGridDBTableView(lvSalesLog.GridView).Items[I].Tag = cGroupByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
      else
        AViewInfo.Text := 'Year: (BLANK) ';
    end
  end;    // for
end;

procedure TfrmSolidSurfaceTracking.tvSalesLogCustomerJobStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  aStyle := dmSolidSurfaceTracking.styRed;

  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Not Awarded') then aStyle := dmSolidSurfaceTracking.styRed
  else
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Awarded') then aStyle := dmSolidSurfaceTracking.styGreen
  else
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Bidding') then aStyle := dmSolidSurfaceTracking.styYellow;
end;

procedure TfrmSolidSurfaceTracking.tvSalesLogDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
begin
  inherited;
    //group records with the same week
    if (TcxGridDBTableView(lvSalesLog.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvSalesLog.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvSalesLog.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear2, AMonth2, ADay);
      Compare := VarCompare(EndoftheWeek(V1), EndOfTheWeek(V2));
    end
    //group records with the same month
    else
    if (TcxGridDBTableView(lvSalesLog.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvSalesLog.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvSalesLog.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
    end
    // group records by quarter
    else
    if (TcxGridDBTableView(lvSalesLog.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvSalesLog.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvSalesLog.GridView).Columns[AItemIndex].GroupIndex >= 0) then
    begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare := VarCompare(EndDateOfQuarter(V1, True), EndDateOfQuarter(v2, True));
    end
    //group records with the same year
    else
    if (TcxGridDBTableView(lvSalesLog.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
        (TcxGridDBTableView(lvSalesLog.GridView).Items[AItemIndex].Tag = cGroupByYear) and
          (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
            (TcxGridDBTableView(lvSalesLog.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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
      end else
      if VarType(V2) = varNull then
        Compare := -1
      else
        Compare := VarCompare(V1, V2);

end;

procedure TfrmSolidSurfaceTracking.tvSalesLogDblClick(Sender: TObject);
var
  iRecordID : integer;
  frmProductLines: TfrmProductLines;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
    iRecordID := tvSalesLog.Controller.SelectedRecords[0].RecordIndex;

    frmProductLines := TfrmProductLines.Create(Self);
    frmProductLines.JobID := tvSalesLog.DataController.GetValue(iRecordID, tvSalesLogJobID.Index);
    frmProductLines.UserID := gasBinder.UserID;
    frmProductLines.ShowCabinets := False;
    frmProductLines.ShowAppliance := False;
    frmProductLines.ShowCounterTop := True;
    frmProductLines.ShowFloor := False;
    frmProductLines.ShowDesign := False;
    frmProductLines.ShowWindow := False;
    frmProductLines.ShowModal;
  finally
    frmProductLines.Release;
  end;

  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmSolidSurfaceTracking.tvSalesLogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if AItem = tvSalesLogJobFolderLink then AAllow := True else AAllow := False;
end;

procedure TfrmSolidSurfaceTracking.tvSalesLogMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  s: Integer;
begin
  inherited;

  if (Button = mbRight)  then begin   //And (ssCtrl in Shift)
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
        popSalesLog.Popup(APoint.X,Apoint.Y)
      end;
    end
  end;
end;

procedure TfrmSolidSurfaceTracking.tvSalesLogPDSSalesRepStylesGetContentStyle(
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

  if (ContractrRep <> SSRep) then aStyle := dmSolidSurfaceTracking.styRed;
end;

procedure TfrmSolidSurfaceTracking.btnAddNewClick(Sender: TObject);
begin
  inherited;
  try
  if frmSolidSurfaceJobSelect = nil then
    Application.CreateForm(TfrmSolidSurfaceJobSelect, frmSolidSurfaceJobSelect);
    frmSolidSurfaceJobSelect.ShowModal;
  finally
    FreeAndNil(frmSolidSurfaceJobSelect);
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmSolidSurfaceTracking.SolidSurfaceActivityReport1Click(
  Sender: TObject);
begin
  inherited;
  LaunchReports('gmSolidSurfaceActivityReport.exe');
end;

procedure TfrmSolidSurfaceTracking.SolidSurfaceFollowUpReport1Click(
  Sender: TObject);
begin
  inherited;
  LaunchReports('gmSolidSurfaceFollowUpReport.exe');
end;

procedure TfrmSolidSurfaceTracking.SolidSurfaceMarginReport1Click(
  Sender: TObject);
begin
  inherited;
  LaunchReports('gmSolidSurfaceMarginReport.exe');
end;

procedure TfrmSolidSurfaceTracking.SolidSurfacePLReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmSolidSurfacePLReport.exe');
end;

procedure TfrmSolidSurfaceTracking.SolidSurfacePOReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmSolidSurfacePOReport.exe');
end;

function TfrmSolidSurfaceTracking.StartMonthOfQuarter(
  const ADate: TDateTime): Integer;
var
  iMonth: Integer;
begin
  Result := 0;
  iMonth := dxGetDateElement(ADate, demonth);
  if (iMonth >= 1) and (iMonth <= 3 ) then Result := 1
  else
  if (iMonth >= 4) and (iMonth <= 6) then Result := 4
  else
  if (iMonth >= 7) and (iMonth <= 9) then Result := 7
  else
  if (iMonth >= 10) and (iMonth <= 12) then Result := 10
end;

procedure TfrmSolidSurfaceTracking.btnExportToExcelClick(Sender: TObject);
begin
  inherited;
  SaveDialog1.Filter := 'Excel Files (*.xls)|*.XLS';
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdCounterTop, False, True, True, 'xls');
  end;
end;

end.
