unit ufrmFloorTracking;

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
  dxPSPrVwAdv, dxPSPrVwRibbon, dxBarBuiltInMenu, dxSpellCheckerCore,
  dxSpellChecker, Vcl.AppEvnts, cxGridExportLink, dxPSImgLnk, dxUIAClasses;

type
  TfrmFloorTracking = class(TPCTSecureForm)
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
    grdFloor: TcxGrid;
    tvSalesLogJobID: TcxGridDBColumn;
    tvSalesLogJobNum: TcxGridDBColumn;
    tvSalesLogPart: TcxGridDBColumn;
    tvSalesLogJob_Name: TcxGridDBColumn;
    tvSalesLogSales_Initial: TcxGridDBColumn;
    tvSalesLogFloorID: TcxGridDBColumn;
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
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    tvSalesLogBidSentDate: TcxGridDBColumn;
    tvSalesLogBidSentAmount: TcxGridDBColumn;
    tvSalesLogSentToContractor: TcxGridDBColumn;
    tvSalesLogReceivedByContractor: TcxGridDBColumn;
    tvSalesLogLostBid_Date: TcxGridDBColumn;
    tvSalesLogLostBid_Reason: TcxGridDBColumn;
    tvSalesLogLostBid_Detail: TcxGridDBColumn;
    tvSalesLogLostBid_AwardedTo: TcxGridDBColumn;
    tvSalesLogLostBid_Comments: TcxGridDBColumn;
    ToolButton4: TToolButton;
    btnAddNew: TToolButton;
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
    cxLookAndFeelController1: TcxLookAndFeelController;
    ToolButton5: TToolButton;
    tvSalesLogFloorActionNeeded: TcxGridDBColumn;
    tvSalesLogCabinetJobStage: TcxGridDBColumn;
    tvSalesLogPDSSalesRep: TcxGridDBColumn;
    tvSalesLogCurrentDate: TcxGridDBColumn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    tvSalesLogPDSContractorRep: TcxGridDBColumn;
    tvSalesLogPDSJobRep: TcxGridDBColumn;
    tvSalesLogPCTContractorRep: TcxGridDBColumn;
    tvSalesLogPCTJobRep: TcxGridDBColumn;
    MainMenu1: TMainMenu;
    Reports1: TMenuItem;
    FloorOverviewReport1: TMenuItem;
    JvCreateProcess: TJvCreateProcess;
    gbJobSearch: TGroupBox;
    edtJobSearch: TEdit;
    tvSalesLogCommitted_Delivery_Date: TcxGridDBColumn;
    LostFloorBids1: TMenuItem;
    lvContractor: TcxGridLevel;
    tvContractor: TcxGridDBTableView;
    tvContractorName: TcxGridDBColumn;
    tvContractorOwner: TcxGridDBColumn;
    tvContractorOffice_Location: TcxGridDBColumn;
    tvContractorSales_Person: TcxGridDBColumn;
    tvContractorNext_Follow_Up: TcxGridDBColumn;
    tvContractorRanking: TcxGridDBColumn;
    tvContractorContractorStatus: TcxGridDBColumn;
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
    tvDeliveryLogFloorID: TcxGridDBColumn;
    tvDeliveryLogGreenFolder_Complete: TcxGridDBColumn;
    tvDeliveryLogOrdered_Date: TcxGridDBColumn;
    tvDeliveryLogSiteInspection_Complete: TcxGridDBColumn;
    tvDeliveryLogDeliveryInstall_Scheduled: TcxGridDBColumn;
    tvDeliveryLogInstallInspected_Complete: TcxGridDBColumn;
    tvDeliveryLogFinalized_Sales: TcxGridDBColumn;
    tvDeliveryLogFloorStage: TcxGridDBColumn;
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
    tvSalesLogMaterials_Delivered: TcxGridDBColumn;
    tvSalesLogClosed_By_Payment: TcxGridDBColumn;
    tvSalesLogClosedByPaymentUser: TcxGridDBColumn;
    tvSalesLogClosedByPaymentDate: TcxGridDBColumn;
    FloorFollowUpReport1: TMenuItem;
    tvSalesLogFirstMeeting: TcxGridDBColumn;
    tvSalesLogMeetingCount: TcxGridDBColumn;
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
    tvCustomerServiceFloorCommittedDeliveryDate: TcxGridDBColumn;
    tvCustomerServiceMfg_Start: TcxGridDBColumn;
    tvCustomerServiceCabinetShippedDate: TcxGridDBColumn;
    tvCustomerServiceFloorID: TcxGridDBColumn;
    tvCustomerServiceFloorInstallComletedDate: TcxGridDBColumn;
    tvCustomerServiceFloorStage: TcxGridDBColumn;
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
    FloorPLReport1: TMenuItem;
    FloorMarginReport1: TMenuItem;
    FloorPOReport1: TMenuItem;
    FloorActivityReport1: TMenuItem;
    tvSalesLogDescription: TcxGridDBColumn;
    tvDeliveryLogSSSalesRep: TcxGridDBColumn;
    tvCustomerServiceSSSalesRep: TcxGridDBColumn;
    tvSalesLogCustomerJobStatus: TcxGridDBColumn;
    tvSalesLogCabinetJobStageDate: TcxGridDBColumn;
    tvSalesLogCabinetJobStageAmount: TcxGridDBColumn;
    tvSalesLogRequested_By: TcxGridDBColumn;
    tvSalesLogRequested_Date: TcxGridDBColumn;
    tvSalesLogComplete_By: TcxGridDBColumn;
    tvSalesLogComplete_Date: TcxGridDBColumn;
    tvSalesLogBidSent_By: TcxGridDBColumn;
    imgLstSortGlyphs: TcxImageList;
    Panel1: TPanel;
    dsSalesLog: TDataSource;
    qryDeliveryLog: TADODataSet;
    dsDeliveryLog: TDataSource;
    qryContractor: TADODataSet;
    dsContractor: TDataSource;
    qrySalesLog: TADODataSet;
    qryCustomerService: TADODataSet;
    dsCustomerService: TDataSource;
    tvSalesLogHasProductLines: TcxGridDBColumn;
    dxSpellChecker1: TdxSpellChecker;
    tvDeliveryLogJobSuperContact: TcxGridDBColumn;
    tvDeliveryLogOwnerContact: TcxGridDBColumn;
    btnExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    tvSalesLogClosedBidDetail: TcxGridDBColumn;
    tvSalesLogClosedSaleDetail: TcxGridDBColumn;
    tvDeliveryLogFloorType: TcxGridDBColumn;
    tvCustomerServiceFloorType: TcxGridDBColumn;
    tvSalesLogProductLine: TcxGridDBColumn;
    tvSalesLogSquareFootage: TcxGridDBColumn;
    Modules1: TMenuItem;
    ilePriceSchedule1: TMenuItem;
    WoodPriceSchedule1: TMenuItem;
    CarpetPriceSchedule1: TMenuItem;
    tvSalesLogHasFloorLines: TcxGridDBColumn;
    N1: TMenuItem;
    FloorPriceSchedule1: TMenuItem;
    tvDeliveryLogKeyID: TcxGridDBColumn;
    tvContractorCFSalesRep: TcxGridDBColumn;
    tvContractorBusinessType: TcxGridDBColumn;
    tvSalesLogProjectName: TcxGridDBColumn;
    tvSalesLogProjectType: TcxGridDBColumn;
    CountertopPriceSchedule1: TMenuItem;
    ToolButton6: TToolButton;
    btnShowAll: TToolButton;
    qrySalesLogAll: TADODataSet;
    tvSalesLogFloorProcessStep: TcxGridDBColumn;
    pmRequest: TPopupMenu;
    CreateCustomMaterialRequest1: TMenuItem;
    tvSalesLogProductLineID: TcxGridDBColumn;
    tvSalesLogCMRCount: TcxGridDBColumn;
    N2: TMenuItem;
    SalesMeasureIssues1: TMenuItem;
    GFCIssues1: TMenuItem;
    tvSalesLogSpecHome: TcxGridDBColumn;
    tvSalesLogFloorPriceSchedule: TcxGridDBColumn;
    tvSalesLogBidDueDate: TcxGridDBColumn;
    tvSalesLogAccountManager: TcxGridDBColumn;
    tvSalesLogPriority: TcxGridDBColumn;
    tvSalesLogSalesProbability: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvSalesLogDblClick(Sender: TObject);
    procedure btnAddNewClick(Sender: TObject);
    procedure tvSalesLogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FloorOverviewReport1Click(Sender: TObject);
    procedure edtJobSearchKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure LostFloorBids1Click(Sender: TObject);
    procedure grdFloorActiveTabChanged(Sender: TcxCustomGrid;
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
    procedure FloorFollowUpReport1Click(Sender: TObject);
    procedure tvCustomerServiceEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure edtCSJobNumKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvCustomerServiceDblClick(Sender: TObject);
    procedure tvCustomerServiceCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure FloorPLReport1Click(Sender: TObject);
    procedure FloorMarginReport1Click(Sender: TObject);
    procedure FloorPOReport1Click(Sender: TObject);
    procedure tvSalesLogFloorActionNeededStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure FloorActivityReport1Click(Sender: TObject);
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
    procedure btnExcelClick(Sender: TObject);
    procedure ilePriceSchedule1Click(Sender: TObject);
    procedure WoodPriceSchedule1Click(Sender: TObject);
    procedure CarpetPriceSchedule1Click(Sender: TObject);
    procedure FloorPriceSchedule1Click(Sender: TObject);
    procedure tvSalesLogProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure CountertopPriceSchedule1Click(Sender: TObject);
    procedure btnShowAllClick(Sender: TObject);
    procedure CreateCustomMaterialRequest1Click(Sender: TObject);
    procedure SalesMeasureIssues1Click(Sender: TObject);
    procedure GFCIssues1Click(Sender: TObject);
    procedure tvSalesLogPriorityStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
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
  frmFloorTracking: TfrmFloorTracking;
  LOCAL_APP_FOLDER:   String;
  SHARED_APP_FOLDER:  String;
  SHARED_ROOT_FOLDER: String;

implementation

uses uGasBinder, udmFloorTracking, ufrmFloorJobSelect,
  udmProductLines, ufrmProductLines, ufrmProgress, udmGASBinder,
  uAssocExec, ufrmFindFloorJob, ufrmLeadsDataEntry, ufrmSolidSurfacePriceSchedule,
  ufrmFloorCustomerService, ufrmFloorCustomerServiceDEF, ufrmTilePriceSchedule,
  ufrmWoodPriceSchedule, ufrmCarpetPriceSchedule, ufrmFloorPriceSchedule,
  ufrmCustomMaterialRequestDEF, ufrmProductMeasureIssuesDEF, ufrmProductGFCIssuesDEF;

{$R *.dfm}

procedure TfrmFloorTracking.FloorOverviewReport1Click(
  Sender: TObject);
begin
  inherited;
  LaunchReports('gmFloorOverviewReport.exe');
end;

procedure TfrmFloorTracking.btnExcelClick(Sender: TObject);
begin
  inherited;
  SaveDialog1.Filter := 'Excel Files (*.xls)|*.XLS';
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdFloor, False, True, True, 'xls');
  end;
end;

procedure TfrmFloorTracking.btnShowAllClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  qrySalesLog.Close;
  qrySalesLogAll.Close;
  if btnShowAll.Down then
  begin
    dsSalesLog.DataSet := qrySalesLogAll;
    qrySalesLogAll.Open;
  end
  else
  begin
    dsSalesLog.DataSet := qrySalesLog;
    qrySalesLog.Open;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmFloorTracking.CarpetPriceSchedule1Click(Sender: TObject);
var
  frmCarpetPriceSchedule: TfrmCarpetPriceSchedule;
begin
  inherited;
  frmCarpetPriceSchedule := TfrmCarpetPriceSchedule.Create(self);
  try
    frmCarpetPriceSchedule.UserID := gasBinder.UserID;
    frmCarpetPriceSchedule.ShowModal;
  finally
    frmCarpetPriceSchedule.Release;
  end;
end;

procedure TfrmFloorTracking.CountertopPriceSchedule1Click(Sender: TObject);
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

procedure TfrmFloorTracking.CreateCustomMaterialRequest1Click(Sender: TObject);
var
  frmCustomMaterialRequestDEF: TfrmCustomMaterialRequestDEF;
  iRecordID : integer;
  iJobID, iProductLineID: integer;
  FBookMark : TBookmark;
begin
  inherited;
  if tvSalesLog.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crHourGlass;

  FBookMark := TcxGridDBTableView(grdFloor.ActiveView).DataController.DataSet.BookMark;
  iRecordID := tvSalesLog.Controller.SelectedRecords[0].RecordIndex;
  iJobID := StrToIntDef(VarToStr(tvSalesLog.DataController.GetValue(iRecordID, tvSalesLogJobID.Index)),0);
  iProductLineID := StrToIntDef(VarToStr(tvSalesLog.DataController.GetValue(iRecordID, tvSalesLogProductLineID.Index)),0);

  frmCustomMaterialRequestDEF := TfrmCustomMaterialRequestDEF.Create(Self);
  try
    frmCustomMaterialRequestDEF.JobID := iJobID;
    frmCustomMaterialRequestDEF.UserID := gasBinder.UserID;
    frmCustomMaterialRequestDEF.ShowModal;
  finally
    frmCustomMaterialRequestDEF.release;
  end;
end;

procedure TfrmFloorTracking.CSSearch(const aJobNum: String);
var
  FFloorID, FJobID, FSearchProductLineID: Integer;
  frmFloorCustomerService: TfrmFloorCustomerService;
begin
  Screen.Cursor := crSQLWait;
  if FindFloorJob(edtCSJobNum.Text, FFloorID, FJobID, FSearchProductLineID) then
  begin
    try
      frmFloorCustomerService := TfrmFloorCustomerService.Create(Self);
      frmFloorCustomerService.JobID := FJobID;
      frmFloorCustomerService.FloorID := FFloorID;
      frmFloorCustomerService.UserID := gasBinder.UserID;
      frmFloorCustomerService.ShowModal;
    finally
      frmFloorCustomerService.Release;
      btnRefreshGrid.Click;
    end;
  end;
  Screen.Cursor := crDefault;
  btnRefreshGrid.Click;
end;

procedure TfrmFloorTracking.edtCSJobNumKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then
  begin
    if (Length(edtCSJobNum.Text) > 0) then CSSearch(edtCSJobNum.Text);
    edtCSJobNum.Clear;
  end;
end;

procedure TfrmFloorTracking.edtJobSearchKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then
  begin
    if (Length(edtJobSearch.Text) > 0) then JobSearch(edtJobSearch.Text);
    edtJobSearch.Clear;
  end;
end;

function TfrmFloorTracking.EndDateOfQuarter(ADate: TDateTime;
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

procedure TfrmFloorTracking.ExecuteApp(sAppName, sPath: String);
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

procedure TfrmFloorTracking.FormCreate(Sender: TObject);
begin
  FormRev:= '2.4q';
  inherited;
  //used for running standalone report apps
  LOCAL_APP_FOLDER   := '.\modules\';
  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';
  TdxVisualRefinements.Reset;
end;

procedure TfrmFloorTracking.FormShow(Sender: TObject);
var
  SalesFilter, DeliveryFilter: TcxFilterCriteriaItemList;
begin
  inherited;
  with tvContractor.DataController.Filter do
  begin
    BeginUpdate;
    Clear;
    tvContractor.DataController.Filter.AddItem(Root,tvContractorContractorStatus, foNotLike, '%Closed%', 'Closed');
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
    DeliveryFilter.AddItem(tvDeliveryLogFloorStage, foEqual, '04 - Finalized', '04 - Finalized');
    DeliveryFilter.AddItem(tvDeliveryLogFloorStage, foEqual, '05 - Material Ordered', '04 - Material Ordered');
    DeliveryFilter.AddItem(tvDeliveryLogFloorStage, foEqual, '06 - Material Received', '06 - Material Received');
    DeliveryFilter.AddItem(tvDeliveryLogFloorStage, foEqual, '07 - Material Del. to Job', '07 - Material Del. to Job');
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

  grdFloor.ActiveLevel := lvSalesLog;

  SaveGridToRegistry(tvContractor);
  SaveGridToRegistry(tvSalesLog);
  SaveGridToRegistry(tvDeliveryLog);
  SaveGridToRegistry(tvCustomerService);
end;

function TfrmFloorTracking.GetDateQuarterValue(ADate: TDateTime): String;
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

procedure TfrmFloorTracking.GetLatestAppVersion(sSentAppName: String);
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

procedure TfrmFloorTracking.GFCIssues1Click(Sender: TObject);
var
  iRecordID, iJobID, iProductID, iProductLineID : Integer;
  frmProductGFCIssuesDEF: TfrmProductGFCIssuesDEF;
begin
  inherited;
  if tvSalesLog.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crSQLWait;
  iRecordID := tvSalesLog.Controller.SelectedRecords[0].RecordIndex;
  iJobID := StrToIntDef(VarToStr(tvSalesLog.DataController.GetValue(iRecordID, tvSalesLogJobID.Index)),0);
  iProductID := StrToIntDef(VarToStr(tvSalesLog.DataController.GetValue(iRecordID, tvSalesLogFloorID.Index)),0);
  iProductLineID := StrToIntDef(VarToStr(tvSalesLog.DataController.GetValue(iRecordID, tvSalesLogProductLineID.Index)),0);
  frmProductGFCIssuesDEF := TfrmProductGFCIssuesDEF.Create(Self);
  try
    frmProductGFCIssuesDEF.JobID := iJobID;
    frmProductGFCIssuesDEF.ProductID := iProductID;
    frmProductGFCIssuesDEF.ProductLineID := iProductLineID;
    frmProductGFCIssuesDEF.UserID := gasBinder.UserID;
    frmProductGFCIssuesDEF.ShowModal;
  finally
    frmProductGFCIssuesDEF.Release;
    btnRefreshGrid.Click;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmFloorTracking.grdFloorActiveTabChanged(
  Sender: TcxCustomGrid; ALevel: TcxGridLevel);
var
  TotalTime: Integer;
  StartTime: TDateTime;
begin
  inherited;
  StartTime := Now;
  Self.ShowStatusMsg('Loading Grid...');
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

  TotalTime:= SecondsBetween(StartTime, Now);
  Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');

  Screen.Cursor := crDefault;
end;

procedure TfrmFloorTracking.GroupByQuarter1Click(Sender: TObject);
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

procedure TfrmFloorTracking.GroupThisColumnByDay1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(lvSalesLog.GridView);
  CurrentView.DateTimeHandling.Grouping := dtgByDate;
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

procedure TfrmFloorTracking.GroupThisColumnByMonth1Click(
  Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(lvSalesLog.GridView);
  CurrentView.DateTimeHandling.Grouping := dtgByDateAndTime;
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

procedure TfrmFloorTracking.GroupThisColumnByWeek1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(lvSalesLog.GridView);
  CurrentView.DateTimeHandling.Grouping := dtgByDateAndTime;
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

procedure TfrmFloorTracking.GroupThisColumnByYear1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(lvSalesLog.GridView);
  CurrentView.DateTimeHandling.Grouping := dtgByDateAndTime;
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

procedure TfrmFloorTracking.ilePriceSchedule1Click(Sender: TObject);
var
  frmTilePriceSchedule: TfrmTilePriceSchedule;
begin
  inherited;
  frmTilePriceSchedule := TfrmTilePriceSchedule.Create(self);
  try
    frmTilePriceSchedule.UserID := gasBinder.UserID;
    frmTilePriceSchedule.ShowModal;
  finally
    frmTilePriceSchedule.Release;
  end;
end;

procedure TfrmFloorTracking.JobSearch(const aSearch: String);
var
  FFloorID, FJobID, FSearchProductLineID: Integer;
  frmProductLine: TfrmProductLines;
begin
  Screen.Cursor := crSQLWait;
  if FindFloorJob(edtJobSearch.Text, FFloorID, FJobID, FSearchProductLineID) then
  begin
    frmProductLines := TfrmProductLines.Create(Self);
    try
      frmProductLines.JobID := FJobID;
      frmProductLines.UserID := gasBinder.UserID;
      frmProductLines.ShowAppliance := False;
      frmProductLines.ShowCounterTop := FSearchProductLineID = 3;
      frmProductLines.ShowFloor := FSearchProductLineID = 4;
      frmProductLines.ShowTile := FSearchProductLineID = 5;
      frmProductLines.ShowWood := FSearchProductLineID = 6;
      frmProductLines.ShowCarpet := FSearchProductLineID = 7;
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

procedure TfrmFloorTracking.LaunchReports(const sFile: string);
begin
  Screen.Cursor := crHourGlass;

  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + gasBinder.UserID
     + ' AutoUpdate=True',
     ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

procedure TfrmFloorTracking.LostFloorBids1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmLostFloorBidsReport.exe');
end;

procedure TfrmFloorTracking.tvContractorActiveBidAmountGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText = '$0' then AText := '';
end;

procedure TfrmFloorTracking.tvContractorCellDblClick(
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
      frmLeadsDataEntry.ProductLine := 'Flooring';
      frmLeadsDataEntry.AsBusiness := 'Contractor';
      frmLeadsDataEntry.ShowModal;
    finally
//      frmLeadsDataEntry.Release;
    end;
    btnRefreshGrid.Click;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmFloorTracking.tvContractorCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmFloorTracking.tvContractorMouseDown(Sender: TObject;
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

procedure TfrmFloorTracking.tvContractorNext_Follow_UpStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ARecord.Values[AItem.Index] < Date then AStyle := dmFloorTracking.styRed;
  if ARecord.Values[AItem.Index] = Date then AStyle := dmFloorTracking.styGreen;
end;

procedure TfrmFloorTracking.tvContractorPermitRanking1GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText = '0' then AText := '';
end;

procedure TfrmFloorTracking.tvCustomerServiceCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmFloorTracking.tvCustomerServiceDblClick(Sender: TObject);
var
  Site: TcxGridSite;
  p: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
  iRecordID, FCSID, FJobID, FFloorID : integer;
  frmFloorCustomerServiceDEF: TfrmFloorCustomerServiceDEF;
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
      FFloorID := tvCustomerService.DataController.GetValue(iRecordID, tvCustomerServiceFloorID.Index);
      FCSID := tvCustomerService.DataController.GetValue(iRecordID, tvCustomerServiceCustomerServiceID.Index);

      try
        frmFloorCustomerServiceDEF := TfrmFloorCustomerServiceDEF.Create(Self);
        frmFloorCustomerServiceDEF.CSID := FCSID;
        frmFloorCustomerServiceDEF.FloorID := FFloorID;
        frmFloorCustomerServiceDEF.UserID := gasBinder.UserID;
        frmFloorCustomerServiceDEF.JobID := FJobID;
        frmFloorCustomerServiceDEF.ShowModal;
      finally
        frmFloorCustomerServiceDEF.Release;
        btnRefreshGrid.Click;
      end;
    end
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmFloorTracking.tvCustomerServiceEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if AItem = tvCustomerServiceJobFolderLink then AAllow := True else AAllow := False;
end;

procedure TfrmFloorTracking.tvDeliveryLogDblClick(Sender: TObject);
var
  iRecordID : integer;
  frmProductLines: TfrmProductLines;
  sFlooringType : String;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  iRecordID := tvDeliveryLog.Controller.SelectedRecords[0].RecordIndex;
  sFlooringType := VarToStr(tvDeliveryLog.DataController.GetValue(iRecordID, tvDeliveryLogFloorType.Index));
  frmProductLines := TfrmProductLines.Create(Self);
  try
    frmProductLines.JobID := tvDeliveryLog.DataController.GetValue(iRecordID, tvDeliveryLogID.Index);
    frmProductLines.UserID := gasBinder.UserID;
    frmProductLines.ShowAppliance := False;
    frmProductLines.ShowCounterTop := False;
    frmProductLines.ShowFloor := sFlooringType = 'Floor';
    frmProductLines.ShowTile := sFlooringType = 'Tile';
    frmProductLines.ShowWood := sFlooringType = 'Wood';
    frmProductLines.ShowCarpet := sFlooringType = 'Carpet';
    frmProductLines.ShowDesign := False;
    frmProductLines.ShowWindow := False;
    frmProductLines.ShowModal;
  finally
    frmProductLines.Release;
  end;

  btnRefreshGrid.Click;
  Screen.Cursor := crArrow;
end;

procedure TfrmFloorTracking.tvDeliveryLogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvDeliveryLogJobFolderLink then AAllow := True;
end;

procedure TfrmFloorTracking.tvDeliveryLogJobSiteShutdownStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (UpperCase(VarToStr(ARecord.Values[AItem.Index])) = 'TRUE') then aStyle := dmFloorTracking.styClosed;
  if (UpperCase(VarToStr(ARecord.Values[AItem.Index])) = 'FALSE') then aStyle := dmFloorTracking.styOpen;
end;

procedure TfrmFloorTracking.tvSalesLogFloorActionNeededStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  cellValue: String;
begin
  inherited;
   cellValue := VarToStr(ARecord.Values[Aitem.Index]);

  if (ContainsText(cellValue, 'Request')) or
      (ContainsText(cellValue, 'Send')) then aStyle := dmFloorTracking.styRed;

  if ContainsText(cellValue, 'Follow-Up') then aStyle := dmFloorTracking.styGreen;
end;

procedure TfrmFloorTracking.tvSalesLogCustomDrawGroupCell(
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

procedure TfrmFloorTracking.tvSalesLogCustomerJobStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  aStyle := dmFloorTracking.styRed;

  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Not Awarded') then aStyle := dmFloorTracking.styRed
  else
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Awarded') then aStyle := dmFloorTracking.styGreen
  else
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Bidding') then aStyle := dmFloorTracking.styYellow;
end;

procedure TfrmFloorTracking.tvSalesLogDataControllerCompare(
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

procedure TfrmFloorTracking.tvSalesLogDblClick(Sender: TObject);
var
  iRecordID : integer;
  frmProductLines: TfrmProductLines;
  sProductLine : String;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  iRecordID := tvSalesLog.Controller.SelectedRecords[0].RecordIndex;
  sProductLine := VarToStr(tvSalesLog.DataController.GetValue(iRecordID, tvSalesLogProductLine.Index));

  frmProductLines := TfrmProductLines.Create(Self);
  try
    frmProductLines.JobID := tvSalesLog.DataController.GetValue(iRecordID, tvSalesLogJobID.Index);
    frmProductLines.UserID := gasBinder.UserID;
    frmProductLines.ShowAppliance := False;
    frmProductLines.ShowCounterTop := (sProductLine = 'Solid Surface');
    frmProductLines.ShowFloor := (sProductLine = 'Floor');
    frmProductLines.ShowTile := (sProductLine = 'Tile');
    frmProductLines.ShowWood := (sProductLine = 'Wood');
    frmProductLines.ShowCarpet := (sProductLine = 'Carpet');
    frmProductLines.ShowDesign := False;
    frmProductLines.ShowWindow := False;
    frmProductLines.ShowModal;
  finally
    frmProductLines.Release;
  end;

  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmFloorTracking.tvSalesLogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if AItem = tvSalesLogJobFolderLink then AAllow := True else AAllow := False;
end;

procedure TfrmFloorTracking.tvSalesLogMouseDown(Sender: TObject;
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
        popSalesLog.Popup(APoint.X,Apoint.Y)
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
      pmRequest.Popup(APoint.X,Apoint.Y)
    end;
  end;

end;

procedure TfrmFloorTracking.tvSalesLogPriorityStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Priority: String;
begin
  inherited;
  Priority := VarToStr((ARecord.Values[AItem.Index]));
  if (ContainsText(Priority, '1')) then aStyle := dmFloorTracking.styPriority1;
  if (ContainsText(Priority, '2')) then AStyle := dmFloorTracking.styPriority2;
  if (ContainsText(Priority, '3')) then AStyle := dmFloorTracking.styPriority3;
end;

procedure TfrmFloorTracking.tvSalesLogProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := (ARecord.Values[AItem.Index]);
  if (ContainsText(ProductLine, 'Manager')) then aStyle := gasBinder.styAccountManager;
  if (ContainsText(ProductLine, 'Design Service')) then AStyle := gasBinder.styDesign;
  if (ContainsText(ProductLine, 'Cabinet')) then AStyle := gasBinder.styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then AStyle := gasBinder.stySolidSurface;
  if (ContainsText(ProductLine, 'CounterTop')) then AStyle := gasBinder.styCounterTop;
  if (ContainsText(ProductLine, 'Floor')) then AStyle := gasBinder.styFlooring;
  if (ContainsText(ProductLine, 'Tile')) then AStyle := gasBinder.styTile;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then AStyle := gasBinder.styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := gasBinder.styAppliance;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := gasBinder.styWindow;
end;

procedure TfrmFloorTracking.WoodPriceSchedule1Click(Sender: TObject);
var
  frmWoodPriceSchedule: TfrmWoodPriceSchedule;
begin
  inherited;
  frmWoodPriceSchedule := TfrmWoodPriceSchedule.Create(self);
  try
    frmWoodPriceSchedule.UserID := gasBinder.UserID;
    frmWoodPriceSchedule.ShowModal;
  finally
    frmWoodPriceSchedule.Release;
  end;
end;

procedure TfrmFloorTracking.btnAddNewClick(Sender: TObject);
begin
  inherited;
   try
  if frmFloorJobSelect = nil then
    Application.CreateForm(TfrmFloorJobSelect, frmFloorJobSelect);
    frmFloorJobSelect.ShowModal;
  finally
    FreeAndNil(frmFloorJobSelect);
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmFloorTracking.FloorActivityReport1Click(
  Sender: TObject);
begin
  inherited;
  LaunchReports('gmFloorActivityReport.exe');
end;

procedure TfrmFloorTracking.FloorFollowUpReport1Click(
  Sender: TObject);
begin
  inherited;
  LaunchReports('gmFloorFollowUpReport.exe');
end;

procedure TfrmFloorTracking.FloorMarginReport1Click(
  Sender: TObject);
begin
  inherited;
  LaunchReports('gmFloorMarginReport.exe');
end;

procedure TfrmFloorTracking.FloorPLReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmFloorPLReport.exe');
end;

procedure TfrmFloorTracking.FloorPOReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmFloorPOReport.exe');
end;

procedure TfrmFloorTracking.FloorPriceSchedule1Click(Sender: TObject);
var
  frmFloorPriceSchedule: TfrmFloorPriceSchedule;
begin
  inherited;
  frmFloorPriceSchedule := TfrmFloorPriceSchedule.Create(self);
  try
    frmFloorPriceSchedule.UserID := gasBinder.UserID;
    frmFloorPriceSchedule.ShowModal;
  finally
    frmFloorPriceSchedule.Release;
  end;
end;

procedure TfrmFloorTracking.SalesMeasureIssues1Click(Sender: TObject);
var
  iRecordID, iJobID, iProductID, iProductLineID : Integer;
  frmProductMeasureIssuesDEF: TfrmProductMeasureIssuesDEF;
begin
  inherited;
  if tvSalesLog.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crSQLWait;
  iRecordID := tvSalesLog.Controller.SelectedRecords[0].RecordIndex;
  iJobID := StrToIntDef(VarToStr(tvSalesLog.DataController.GetValue(iRecordID, tvSalesLogJobID.Index)),0);
  iProductID := StrToIntDef(VarToStr(tvSalesLog.DataController.GetValue(iRecordID, tvSalesLogFloorID.Index)),0);
  iProductLineID := StrToIntDef(VarToStr(tvSalesLog.DataController.GetValue(iRecordID, tvSalesLogProductLineID.Index)),0);
  frmProductMeasureIssuesDEF := TfrmProductMeasureIssuesDEF.Create(Self);
  try
    frmProductMeasureIssuesDEF.JobID := iJobID;
    frmProductMeasureIssuesDEF.ProductID := iProductID;
    frmProductMeasureIssuesDEF.ProductLineID := iProductLineID;
    frmProductMeasureIssuesDEF.UserID := gasBinder.UserID;
    frmProductMeasureIssuesDEF.ShowModal;
  finally
    frmProductMeasureIssuesDEF.Release;
    btnRefreshGrid.Click;
  end;
  Screen.Cursor := crDefault;
end;

function TfrmFloorTracking.StartMonthOfQuarter(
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

end.
