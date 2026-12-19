unit ufrmApplianceTracking;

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
  cxHyperLinkEdit, uGridOperations, dxScrollbarAnnotations, dxPScxDBEditorLnks,
  dxPSTextLnk, dxPScxExtDBEditorLnks, JvCreateProcess,
  cxImageComboBox, cxDropDownEdit, Vcl.StdCtrls, cxGridCustomPopupMenu,
  cxGridPopupMenu, System.UITypes, System.ImageList, Vcl.ImgList, cxImageList,
  System.DateUtils, cxDateUtils, System.Types, cxVariants, cxGridExportLink,
  cxCheckBox, cxDBLookupComboBox, ShellAPI, cxEditRepositoryItems, Vcl.AppEvnts,
  dxPSPrVwAdv, dxPSPrVwRibbon, dxBarBuiltInMenu, dxSpellCheckerCore,
  dxSpellChecker, cxTimeEdit, dxPSImgLnk, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, dxUIAClasses;

type
  TfrmApplianceTracking = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    tvSalesLog: TcxGridDBTableView;
    lvSalesLog: TcxGridLevel;
    grdAppliance: TcxGrid;
    tvSalesLogJobID: TcxGridDBColumn;
    tvSalesLogJobNum: TcxGridDBColumn;
    tvSalesLogPart: TcxGridDBColumn;
    tvSalesLogJob_Name: TcxGridDBColumn;
    tvSalesLogApp_Job_ID: TcxGridDBColumn;
    tvSalesLogSold_Date: TcxGridDBColumn;
    tvSalesLogSold_Amount: TcxGridDBColumn;
    tvSalesLogFinalized_Date: TcxGridDBColumn;
    tvSalesLogFinalized_Amount: TcxGridDBColumn;
    tvSalesLogDeposit_Received: TcxGridDBColumn;
    tvSalesLogDeposit_Amount: TcxGridDBColumn;
    tvSalesLogOrdered_Date: TcxGridDBColumn;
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
    tvSalesLogNextFollowup: TcxGridDBColumn;
    tvSalesLogLoggedIn_By: TcxGridDBColumn;
    tvSalesLogLoggedIn_Date: TcxGridDBColumn;
    tvSalesLogPaySent_Date: TcxGridDBColumn;
    tvSalesLogPaySent_Closed: TcxGridDBColumn;
    tvSalesLogPayReceived_Date: TcxGridDBColumn;
    tvSalesLogPayReceived_Closed: TcxGridDBColumn;
    tvSalesLogApplianceActionNeeded: TcxGridDBColumn;
    tvSalesLogCabinetJobStage: TcxGridDBColumn;
    tvSalesLogPDSSalesRep: TcxGridDBColumn;
    tvSalesLogCurrentDate: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton4: TToolButton;
    btnAddNew: TToolButton;
    cxLookAndFeelController1: TcxLookAndFeelController;
    ToolButton5: TToolButton;
    MainMenu1: TMainMenu;
    Reports1: TMenuItem;
    ApplianceOverviewReport1: TMenuItem;
    JvCreateProcess: TJvCreateProcess;
    BidsFollowupReport1: TMenuItem;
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
    tvDeliveryLogbidamount: TcxGridDBColumn;
    tvDeliveryLogbidlogtype: TcxGridDBColumn;
    tvDeliveryLogFinalized_Date: TcxGridDBColumn;
    tvDeliveryLogLoggedInBy: TcxGridDBColumn;
    tvDeliveryLogGreenFolderLink: TcxGridDBColumn;
    tvDeliveryLogCommitted_Delivery_Date: TcxGridDBColumn;
    tvDeliveryLogStreet_Num: TcxGridDBColumn;
    tvDeliveryLogStreet_Name: TcxGridDBColumn;
    tvDeliveryLogSuitePOBox: TcxGridDBColumn;
    tvDeliveryLogState: TcxGridDBColumn;
    tvDeliveryLogZip: TcxGridDBColumn;
    tvDeliveryLogTotalTimeOnJob: TcxGridDBColumn;
    tvDeliveryLogJobStage: TcxGridDBColumn;
    tvDeliveryLogLF_SIZE: TcxGridDBColumn;
    tvDeliveryLogSales_Amount: TcxGridDBColumn;
    tvDeliveryLogFinalized_Amount: TcxGridDBColumn;
    tvDeliveryLogDeposit_Received: TcxGridDBColumn;
    tvDeliveryLogDeposit_Invoiced: TcxGridDBColumn;
    tvDeliveryLogCustomer_Expected_Delivery: TcxGridDBColumn;
    tvDeliveryLogMfg_Start: TcxGridDBColumn;
    tvDeliveryLogPlanned_Install_Date: TcxGridDBColumn;
    tvDeliveryLogDelComments: TcxGridDBColumn;
    tvDeliveryLogLFbid: TcxGridDBColumn;
    tvDeliveryLogShipped: TcxGridDBColumn;
    tvDeliveryLogCommittedDeliveryWeeks: TcxGridDBColumn;
    tvDeliveryLogDelivery_Comments: TcxGridDBColumn;
    tvDeliveryLogRecordType: TcxGridDBColumn;
    tvDeliveryLogApp_Job_ID: TcxGridDBColumn;
    tvDeliveryLogOrdered_Date: TcxGridDBColumn;
    tvDeliveryLogSiteInspection_Complete: TcxGridDBColumn;
    tvDeliveryLogDeliveryInstall_Scheduled: TcxGridDBColumn;
    tvDeliveryLogInstallInspected_Complete: TcxGridDBColumn;
    tvDeliveryLogFinalized_Sales: TcxGridDBColumn;
    tvDeliveryLogApplianceStage: TcxGridDBColumn;
    tvDeliveryLogOrderPO_Num: TcxGridDBColumn;
    tvDeliveryLogJobFolderLink: TcxGridDBColumn;
    tvDeliveryLogAppSalesRep: TcxGridDBColumn;
    tvDeliveryLogOrder_Requested_Date: TcxGridDBColumn;
    tvDeliveryLogOrder_Available_Date: TcxGridDBColumn;
    tvDeliveryLogWksCabDelToAppDel: TcxGridDBColumn;
    tvDeliveryLogCustomerAppTargetDate: TcxGridDBColumn;
    gbJobSearch: TGroupBox;
    edtJobSearch: TEdit;
    tvSalesLogDiscountAmount: TcxGridDBColumn;
    tvSalesLogSalesTaxAmount: TcxGridDBColumn;
    tvSalesLogFreightAmount: TcxGridDBColumn;
    tvSalesLogInstallAmount: TcxGridDBColumn;
    tvSalesLogProductAmount: TcxGridDBColumn;
    tvSalesLogOrder_Requested_Date: TcxGridDBColumn;
    tvSalesLogOrder_Available_Date: TcxGridDBColumn;
    tvSalesLogProductCost: TcxGridDBColumn;
    tvSalesLogProductPOCount: TcxGridDBColumn;
    tvSalesLogInstallCost: TcxGridDBColumn;
    tvSalesLogInstallPOCount: TcxGridDBColumn;
    PDSCostReport1: TMenuItem;
    ApplianceShipReport1: TMenuItem;
    lvRebate: TcxGridLevel;
    tvRebate: TcxGridDBTableView;
    tvRebateID: TcxGridDBColumn;
    tvRebateJobNum: TcxGridDBColumn;
    tvRebatePart: TcxGridDBColumn;
    tvRebateSales_Class: TcxGridDBColumn;
    tvRebateContractor: TcxGridDBColumn;
    tvRebateJob_Name: TcxGridDBColumn;
    tvRebateJob_Location: TcxGridDBColumn;
    tvRebateSales_Initial: TcxGridDBColumn;
    tvRebateApproved_Sales: TcxGridDBColumn;
    tvRebateloggedin: TcxGridDBColumn;
    tvRebatebidsubmitted: TcxGridDBColumn;
    tvRebatenextfollowupdate: TcxGridDBColumn;
    tvRebatebidresult: TcxGridDBColumn;
    tvRebatebidamount: TcxGridDBColumn;
    tvRebatebidlogtype: TcxGridDBColumn;
    tvRebateNumber_Of_Units: TcxGridDBColumn;
    tvRebatebidresultdate: TcxGridDBColumn;
    tvRebateawardedto: TcxGridDBColumn;
    tvRebateawardreason: TcxGridDBColumn;
    tvRebateteam: TcxGridDBColumn;
    tvRebateLead_Category: TcxGridDBColumn;
    tvRebateLead_Source: TcxGridDBColumn;
    tvRebateLead_Provider: TcxGridDBColumn;
    tvRebateLost_Sales_Date: TcxGridDBColumn;
    tvRebateFinalized_Date: TcxGridDBColumn;
    tvRebateLoggedInBy: TcxGridDBColumn;
    tvRebateClose_Detail_ID: TcxGridDBColumn;
    tvRebateGreenFolderLink: TcxGridDBColumn;
    tvRebateCommitted_Delivery_Date: TcxGridDBColumn;
    tvRebateStreet_Num: TcxGridDBColumn;
    tvRebateStreet_Name: TcxGridDBColumn;
    tvRebateSuitePOBox: TcxGridDBColumn;
    tvRebateState: TcxGridDBColumn;
    tvRebateZip: TcxGridDBColumn;
    tvRebateTotalTimeOnJob: TcxGridDBColumn;
    tvRebateTotalTimeOnJobEng: TcxGridDBColumn;
    tvRebateJobStage: TcxGridDBColumn;
    tvRebateLF_SIZE: TcxGridDBColumn;
    tvRebateSales_Amount: TcxGridDBColumn;
    tvRebateFinalized_Amount: TcxGridDBColumn;
    tvRebateDepartment: TcxGridDBColumn;
    tvRebateGreen_Folder_Completed: TcxGridDBColumn;
    tvRebateDeposit_Received: TcxGridDBColumn;
    tvRebateDeposit_Invoiced: TcxGridDBColumn;
    tvRebateEst_Date: TcxGridDBColumn;
    tvRebateEst_LowAmount: TcxGridDBColumn;
    tvRebateEst_LF: TcxGridDBColumn;
    tvRebateEst_HighAmount: TcxGridDBColumn;
    tvRebateQualifying_Close_Date: TcxGridDBColumn;
    tvRebateCustomer_Expected_Delivery: TcxGridDBColumn;
    tvRebateDesign_Deposit_Received: TcxGridDBColumn;
    tvRebateDesignAgreementDate: TcxGridDBColumn;
    tvRebateDesignAgreementAmount: TcxGridDBColumn;
    tvRebateNew_Sales_Initial: TcxGridDBColumn;
    tvRebateMfg_Start: TcxGridDBColumn;
    tvRebatePlanned_Install_Date: TcxGridDBColumn;
    tvRebateLast_FollowedUp_On: TcxGridDBColumn;
    tvRebateDelComments: TcxGridDBColumn;
    tvRebateLFbid: TcxGridDBColumn;
    tvRebateShipped: TcxGridDBColumn;
    tvRebateCommittedDeliveryWeeks: TcxGridDBColumn;
    tvRebateDelivery_Comments: TcxGridDBColumn;
    tvRebateRecordType: TcxGridDBColumn;
    tvRebateApp_Job_ID: TcxGridDBColumn;
    tvRebateGreenFolder_Complete: TcxGridDBColumn;
    tvRebateOrdered_Date: TcxGridDBColumn;
    tvRebateSiteInspection_Complete: TcxGridDBColumn;
    tvRebateDeliveryInstall_Scheduled: TcxGridDBColumn;
    tvRebateInstallInspected_Complete: TcxGridDBColumn;
    tvRebateFinalized_Sales: TcxGridDBColumn;
    tvRebateJobSiteShutdown: TcxGridDBColumn;
    tvRebateApplianceStage: TcxGridDBColumn;
    tvRebateOrderPO_Num: TcxGridDBColumn;
    tvRebateJobFolderLink: TcxGridDBColumn;
    tvRebateDeliveryInstall_Complete: TcxGridDBColumn;
    tvRebateRebate_Sent: TcxGridDBColumn;
    tvRebateRebate_Comment: TcxGridDBColumn;
    tvRebateSpiff_Sent: TcxGridDBColumn;
    tvRebateSpiff_Amount: TcxGridDBColumn;
    tvRebateSpiff_Received: TcxGridDBColumn;
    tvRebateSpiff_Comment: TcxGridDBColumn;
    tvRebateClosed_By_Rebate: TcxGridDBColumn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    popApplianceRebate: TPopupMenu;
    GroupByDayMeet: TMenuItem;
    GroupByWeekMeet: TMenuItem;
    GroupByMonthMeet: TMenuItem;
    GroupByQuarterMeet: TMenuItem;
    GroupYearMeet: TMenuItem;
    tvSalesLogLostSale_Date: TcxGridDBColumn;
    tvSalesLogLostSale_Reason: TcxGridDBColumn;
    tvSalesLogLostSale_Detail: TcxGridDBColumn;
    tvSalesLogLostSale_AwardedTo: TcxGridDBColumn;
    tvSalesLogLostSale_Comments: TcxGridDBColumn;
    btnExporttoExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    LostApplianceBids1: TMenuItem;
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
    tvContractorFirstFinalizedDate: TcxGridDBColumn;
    tvContractorPastTwoYearsVolume: TcxGridDBColumn;
    tvContractorClosedRatio: TcxGridDBColumn;
    cxEditRepository1: TcxEditRepository;
    cxEditRepository1ImageComboBoxItem1: TcxEditRepositoryImageComboBoxItem;
    tvSalesLogFirstMeeting: TcxGridDBColumn;
    tvSalesLogMeetingCount: TcxGridDBColumn;
    AppliancePLReport1: TMenuItem;
    tvSalesLogRequested_By: TcxGridDBColumn;
    tvSalesLogRequested_Date: TcxGridDBColumn;
    tvSalesLogComplete_By: TcxGridDBColumn;
    tvSalesLogComplete_Date: TcxGridDBColumn;
    tvSalesLogBidSent_By: TcxGridDBColumn;
    tvSalesLogBidSent_Date: TcxGridDBColumn;
    tvSalesLogBidSent_Amount: TcxGridDBColumn;
    ApplianceActivityReport1: TMenuItem;
    Modules1: TMenuItem;
    PriceSchedule1: TMenuItem;
    tvSalesLogName: TcxGridDBColumn;
    tvSalesLogAppSalesRep: TcxGridDBColumn;
    tvSalesLogCustomerJobStatus: TcxGridDBColumn;
    tvContractorSalesRep: TcxGridDBColumn;
    tvContractorNotes: TcxGridDBColumn;
    Panel1: TPanel;
    tvSalesLogDescription: TcxGridDBColumn;
    tvRebateDeliveryInstallComplete: TcxGridDBColumn;
    dsSalesLog: TDataSource;
    dsDeliveryLog: TDataSource;
    dsRebate: TDataSource;
    dsContractor: TDataSource;
    dsWorkOrders: TDataSource;
    tvSalesLogContractorAppSalesRep: TcxGridDBColumn;
    tvSalesLogConAppRepMatch: TcxGridDBColumn;
    tvSalesLogSalesProbability: TcxGridDBColumn;
    ApplianceProviderandBrands1: TMenuItem;
    lvDeliveriesLog: TcxGridLevel;
    tvDeliveriesLog: TcxGridDBTableView;
    tvDeliveriesLogID: TcxGridDBColumn;
    tvDeliveriesLogJobNum: TcxGridDBColumn;
    tvDeliveriesLogPart: TcxGridDBColumn;
    tvDeliveriesLogContractor: TcxGridDBColumn;
    tvDeliveriesLogJob_Name: TcxGridDBColumn;
    tvDeliveriesLogJob_Location: TcxGridDBColumn;
    tvDeliveriesLogSales_Initial: TcxGridDBColumn;
    tvDeliveriesLogApproved_Sales: TcxGridDBColumn;
    tvDeliveriesLogloggedin: TcxGridDBColumn;
    tvDeliveriesLogbidsubmitted: TcxGridDBColumn;
    tvDeliveriesLognextfollowupdate: TcxGridDBColumn;
    tvDeliveriesLogbidamount: TcxGridDBColumn;
    tvDeliveriesLogbidlogtype: TcxGridDBColumn;
    tvDeliveriesLogFinalized_Date: TcxGridDBColumn;
    tvDeliveriesLogLoggedInBy: TcxGridDBColumn;
    tvDeliveriesLogGreenFolderLink: TcxGridDBColumn;
    tvDeliveriesLogCommitted_Delivery_Date: TcxGridDBColumn;
    tvDeliveriesLogStreet_Num: TcxGridDBColumn;
    tvDeliveriesLogStreet_Name: TcxGridDBColumn;
    tvDeliveriesLogSuitePOBox: TcxGridDBColumn;
    tvDeliveriesLogState: TcxGridDBColumn;
    tvDeliveriesLogZip: TcxGridDBColumn;
    tvDeliveriesLogTotalTimeOnJob: TcxGridDBColumn;
    tvDeliveriesLogJobStage: TcxGridDBColumn;
    tvDeliveriesLogLF_SIZE: TcxGridDBColumn;
    tvDeliveriesLogSales_Amount: TcxGridDBColumn;
    tvDeliveriesLogFinalized_Amount: TcxGridDBColumn;
    tvDeliveriesLogDeposit_Received: TcxGridDBColumn;
    tvDeliveriesLogDeposit_Invoiced: TcxGridDBColumn;
    tvDeliveriesLogCustomer_Expected_Delivery: TcxGridDBColumn;
    tvDeliveriesLogMfg_Start: TcxGridDBColumn;
    tvDeliveriesLogPlanned_Install_Date: TcxGridDBColumn;
    tvDeliveriesLogDelComments: TcxGridDBColumn;
    tvDeliveriesLogLFbid: TcxGridDBColumn;
    tvDeliveriesLogShipped: TcxGridDBColumn;
    tvDeliveriesLogCommittedDeliveryWeeks: TcxGridDBColumn;
    tvDeliveriesLogDelivery_Comments: TcxGridDBColumn;
    tvDeliveriesLogRecordType: TcxGridDBColumn;
    tvDeliveriesLogApp_Job_ID: TcxGridDBColumn;
    tvDeliveriesLogOrdered_Date: TcxGridDBColumn;
    tvDeliveriesLogSiteInspection_Complete: TcxGridDBColumn;
    tvDeliveriesLogDeliveryInstall_Scheduled: TcxGridDBColumn;
    tvDeliveriesLogInstallInspected_Complete: TcxGridDBColumn;
    tvDeliveriesLogFinalized_Sales: TcxGridDBColumn;
    tvDeliveriesLogApplianceStage: TcxGridDBColumn;
    tvDeliveriesLogOrderPO_Num: TcxGridDBColumn;
    tvDeliveriesLogJobFolderLink: TcxGridDBColumn;
    tvDeliveriesLogAppSalesRep: TcxGridDBColumn;
    tvDeliveriesLogOrder_Requested_Date: TcxGridDBColumn;
    tvDeliveriesLogOrder_Available_Date: TcxGridDBColumn;
    tvDeliveriesLogWksCabDelToAppDel: TcxGridDBColumn;
    tvDeliveriesLogCustomerAppTargetDate: TcxGridDBColumn;
    tvDeliveriesLogPONum: TcxGridDBColumn;
    tvDeliveriesLogRequestDate: TcxGridDBColumn;
    tvDeliveriesLogAvailableDate: TcxGridDBColumn;
    tvDeliveriesLogCommittedSiteInspection: TcxGridDBColumn;
    tvDeliveriesLogSiteInspectionComplete: TcxGridDBColumn;
    tvDeliveriesLogCommittedDeliveryDate: TcxGridDBColumn;
    tvDeliveriesLogShipDate: TcxGridDBColumn;
    tvDeliveriesLogInstallCompleteDate: TcxGridDBColumn;
    tvDeliveriesLogComments: TcxGridDBColumn;
    dsDeliveriesLog: TDataSource;
    tvDeliveryLogDeliveryCount: TcxGridDBColumn;
    dxSpellChecker1: TdxSpellChecker;
    tvDeliveriesLogDeliveries: TcxGridDBColumn;
    tvDeliveryLogJobSuperContact: TcxGridDBColumn;
    tvDeliveryLogOwnerContact: TcxGridDBColumn;
    tvDeliveryLogDeliveryInstallComments: TcxGridDBColumn;
    tvDeliveriesLogDeliveryInstallComments: TcxGridDBColumn;
    tvSalesLogClosedBidDetail: TcxGridDBColumn;
    tvSalesLogClosedSaleDetail: TcxGridDBColumn;
    lvJobSchedule: TcxGridLevel;
    tvJobSchedule: TcxGridDBTableView;
    tvJobScheduleID: TcxGridDBColumn;
    tvJobScheduleJobNum: TcxGridDBColumn;
    tvJobSchedulePart: TcxGridDBColumn;
    tvJobScheduleJob_Name: TcxGridDBColumn;
    tvJobScheduleJob_Location: TcxGridDBColumn;
    tvJobScheduleCommittedDeliveryDate: TcxGridDBColumn;
    tvJobScheduleContractorID: TcxGridDBColumn;
    tvJobScheduleSales_Initial: TcxGridDBColumn;
    tvJobScheduleProjectID: TcxGridDBColumn;
    tvJobScheduleBuilder: TcxGridDBColumn;
    tvJobScheduleFinalizedAmount: TcxGridDBColumn;
    tvJobScheduleProjectName: TcxGridDBColumn;
    tvJobScheduleProductLineID: TcxGridDBColumn;
    tvJobScheduleMaterialDelivery: TcxGridDBColumn;
    tvJobScheduleSchedMaterialDelv: TcxGridDBColumn;
    tvJobScheduleInstallStart: TcxGridDBColumn;
    tvJobScheduleSchedInstallStart: TcxGridDBColumn;
    tvJobScheduleInstallComplete: TcxGridDBColumn;
    tvJobScheduleSchedInstallComplete: TcxGridDBColumn;
    tvJobScheduleProductLine: TcxGridDBColumn;
    tvJobScheduleNextFollowUpDate: TcxGridDBColumn;
    tvJobScheduleNextFollowUpNotes: TcxGridDBColumn;
    tvJobScheduleMaterialOrdered: TcxGridDBColumn;
    tvJobScheduleMaterialReceivedPerc: TcxGridDBColumn;
    tvJobScheduleMaterialDeliveredPerc: TcxGridDBColumn;
    tvJobScheduleUOM: TcxGridDBColumn;
    tvJobScheduleSalesRep: TcxGridDBColumn;
    tvJobScheduleProjectType: TcxGridDBColumn;
    tvJobScheduleProductStage: TcxGridDBColumn;
    tvJobScheduleMaterialJobAdj: TcxGridDBColumn;
    tvJobScheduleInstallStartJobAdj: TcxGridDBColumn;
    tvJobScheduleInstallCompleteJobAdj: TcxGridDBColumn;
    tvJobScheduleCabinetStage: TcxGridDBColumn;
    tvJobScheduleDeliveryNotes: TcxGridDBColumn;
    tvJobScheduleOwner: TcxGridDBColumn;
    tvJobScheduleShipped: TcxGridDBColumn;
    tvJobScheduleDaysInStage: TcxGridDBColumn;
    tvJobSchedulePOMaterialCount: TcxGridDBColumn;
    tvJobSchedulePOLaborCount: TcxGridDBColumn;
    tvJobSchedulePOMaterialAmount: TcxGridDBColumn;
    tvJobSchedulePOLaborAmount: TcxGridDBColumn;
    tvJobScheduleSentPerc: TcxGridDBColumn;
    tvJobScheduleAckPerc: TcxGridDBColumn;
    tvJobScheduleCustomerExpectedDelivery: TcxGridDBColumn;
    tvJobScheduleDescription: TcxGridDBColumn;
    tvJobScheduleSoldDate: TcxGridDBColumn;
    tvJobScheduleFinalizedDate: TcxGridDBColumn;
    tvJobScheduleMaterialOrderComplete: TcxGridDBColumn;
    tvJobScheduleJobMaterialReceived: TcxGridDBColumn;
    tvJobScheduleMaterialDelivered: TcxGridDBColumn;
    tvJobScheduleJobInstallComplete: TcxGridDBColumn;
    tvJobScheduleKeyField: TcxGridDBColumn;
    tvJobScheduleJobInstallStart: TcxGridDBColumn;
    tvJobScheduleCabinetStageDate: TcxGridDBColumn;
    tvJobScheduleSoldAmount: TcxGridDBColumn;
    tvJobScheduleWOCount: TcxGridDBColumn;
    tvJobScheduleProductID: TcxGridDBColumn;
    tvJobSchedulePOTotalAmount: TcxGridDBColumn;
    tvJobScheduleGrossProfit: TcxGridDBColumn;
    tvJobScheduleMargin: TcxGridDBColumn;
    tvJobScheduleMarginComments: TcxGridDBColumn;
    tvJobScheduleServicesProvided: TcxGridDBColumn;
    tvJobScheduleInHouseLabor: TcxGridDBColumn;
    tvJobSchedulePOLaborAmountIn: TcxGridDBColumn;
    tvJobSchedulePOLaborCountIn: TcxGridDBColumn;
    tvJobScheduleInHouseBy: TcxGridDBColumn;
    tvJobSchedulePOTotalCount: TcxGridDBColumn;
    tvJobSchedulePOOrdersLateDays: TcxGridDBColumn;
    tvJobSchedulePOOrdersLate: TcxGridDBColumn;
    tvJobScheduleJobReviewBy: TcxGridDBColumn;
    tvJobScheduleJobReviewDate: TcxGridDBColumn;
    tvJobScheduleJobReviewComments: TcxGridDBColumn;
    tvJobScheduleSchedMaterialRecv: TcxGridDBColumn;
    tvJobScheduleMaterialReceived: TcxGridDBColumn;
    tvJobScheduleMaterialJobRecAdj: TcxGridDBColumn;
    tvJobScheduleSalesTaxAmount: TcxGridDBColumn;
    tvJobScheduleJobLocation: TcxGridDBColumn;
    tvJobScheduleMaterialReceivedDate: TcxGridDBColumn;
    tvJobScheduleMaterialDeliveryDate: TcxGridDBColumn;
    tvJobScheduleInstallStartDate: TcxGridDBColumn;
    tvJobScheduleInstallCompleteDate: TcxGridDBColumn;
    tvJobScheduleProcessSteps: TcxGridDBColumn;
    tvJobScheduleDiscountAmount: TcxGridDBColumn;
    tvJobScheduleScheduledPreWalkDate: TcxGridDBColumn;
    tvJobScheduleScheduledPreWalkBy: TcxGridDBColumn;
    tvJobScheduleActualPreWalkDate: TcxGridDBColumn;
    tvJobScheduleActualPreWalkBy: TcxGridDBColumn;
    dsJobSchedule: TDataSource;
    pmPeriod: TPopupMenu;
    MenuItem1: TMenuItem;
    MenuItem2: TMenuItem;
    MenuItem3: TMenuItem;
    MenuItem4: TMenuItem;
    MenuItem5: TMenuItem;
    N1: TMenuItem;
    Clear1: TMenuItem;
    imgLstSortGlyphs: TcxImageList;
    lvPurchaseOrders: TcxGridLevel;
    tvPurchaseOrders: TcxGridDBTableView;
    pmJobSchedule: TPopupMenu;
    JobSchedule3: TMenuItem;
    ShowPOs1: TMenuItem;
    ShowWOs1: TMenuItem;
    N3: TMenuItem;
    SalesMeasureIssues1: TMenuItem;
    dsPurchaseOrders: TDataSource;
    tvPurchaseOrdersPONum: TcxGridDBColumn;
    tvPurchaseOrdersDate_Issued: TcxGridDBColumn;
    tvPurchaseOrdersIssued_By: TcxGridDBColumn;
    tvPurchaseOrdersJobID: TcxGridDBColumn;
    tvPurchaseOrdersDepartment: TcxGridDBColumn;
    tvPurchaseOrdersVendor: TcxGridDBColumn;
    tvPurchaseOrdersDescription: TcxGridDBColumn;
    tvPurchaseOrdersJobNum: TcxGridDBColumn;
    tvPurchaseOrdersShippedDate: TcxGridDBColumn;
    tvPurchaseOrdersProductLine: TcxGridDBColumn;
    tvPurchaseOrdersAmount: TcxGridDBColumn;
    tvPurchaseOrdersJob_Name: TcxGridDBColumn;
    tvPurchaseOrdersJob_Location: TcxGridDBColumn;
    tvPurchaseOrdersPCTJobRep: TcxGridDBColumn;
    tvPurchaseOrdersPDSJobRep: TcxGridDBColumn;
    tvPurchaseOrdersContractor: TcxGridDBColumn;
    tvPurchaseOrdersJobFolderLink: TcxGridDBColumn;
    tvPurchaseOrdersActionNeeded: TcxGridDBColumn;
    tvPurchaseOrdersInstallPO: TcxGridDBColumn;
    tvPurchaseOrdersPOCategory: TcxGridDBColumn;
    tvPurchaseOrdersPOStage: TcxGridDBColumn;
    tvPurchaseOrdersCancelledDate: TcxGridDBColumn;
    tvPurchaseOrdersCancelledBy: TcxGridDBColumn;
    tvPurchaseOrdersCancelledReason: TcxGridDBColumn;
    tvPurchaseOrdersPart: TcxGridDBColumn;
    tvPurchaseOrdersProductLineID: TcxGridDBColumn;
    tvPurchaseOrdersSentToVendorDate: TcxGridDBColumn;
    tvPurchaseOrdersSentToVendorBy: TcxGridDBColumn;
    tvPurchaseOrdersAckByVendorDate: TcxGridDBColumn;
    tvPurchaseOrdersAckByVendorBy: TcxGridDBColumn;
    tvPurchaseOrdersCompleteDate: TcxGridDBColumn;
    tvPurchaseOrdersCompleteBy: TcxGridDBColumn;
    tvPurchaseOrdersMaterialReceivedDate: TcxGridDBColumn;
    tvPurchaseOrdersMaterialReceivedBy: TcxGridDBColumn;
    tvPurchaseOrdersMaterialDeliveredDate: TcxGridDBColumn;
    tvPurchaseOrdersMaterialDeliveredBy: TcxGridDBColumn;
    tvPurchaseOrdersInvoiceReceivedDate: TcxGridDBColumn;
    tvPurchaseOrdersInvoiceReceivedBy: TcxGridDBColumn;
    tvPurchaseOrdersPaidDate: TcxGridDBColumn;
    tvPurchaseOrdersPaidBy: TcxGridDBColumn;
    tvPurchaseOrdersVendorID: TcxGridDBColumn;
    tvPurchaseOrdersProductLineVendor: TcxGridDBColumn;
    tvPurchaseOrdersNextFollowUp: TcxGridDBColumn;
    tvPurchaseOrdersNextFollowUpComments: TcxGridDBColumn;
    tvPurchaseOrdersProductStage: TcxGridDBColumn;
    tvPurchaseOrdersProductStageDate: TcxGridDBColumn;
    tvPurchaseOrdersAccruedDate: TcxGridDBColumn;
    tvPurchaseOrdersSplitNumber: TcxGridDBColumn;
    tvPurchaseOrdersSplitCount: TcxGridDBColumn;
    tvPurchaseOrdersPONumMain: TcxGridDBColumn;
    tvPurchaseOrdersInstallCompleted: TcxGridDBColumn;
    tvPurchaseOrdersPOStageDate: TcxGridDBColumn;
    tvPurchaseOrdersMaterialDeliveryDate: TcxGridDBColumn;
    tvPurchaseOrdersDaysInStage: TcxGridDBColumn;
    tvPurchaseOrdersPOClass: TcxGridDBColumn;
    tvPurchaseOrdersLatePOReason: TcxGridDBColumn;
    tvPurchaseOrdersLatePOBy: TcxGridDBColumn;
    tvPurchaseOrdersLatePODate: TcxGridDBColumn;
    tvPurchaseOrdersJobInHouseLabor: TcxGridDBColumn;
    tvPurchaseOrdersPOInhouseVendor: TcxGridDBColumn;
    tvPurchaseOrdersWorkOrderType: TcxGridDBColumn;
    tvPurchaseOrdersCostDate: TcxGridDBColumn;
    tvPurchaseOrdersJobPOOrderComplete: TcxGridDBColumn;
    tvPurchaseOrdersOperationsLateRegular: TcxGridDBColumn;
    tvPurchaseOrdersWOID: TcxGridDBColumn;
    tvPurchaseOrdersEstimateArrivalDate: TcxGridDBColumn;
    tvPurchaseOrdersItemCount: TcxGridDBColumn;
    tvPurchaseOrdersReceived: TcxGridDBColumn;
    tvPurchaseOrdersDelivered: TcxGridDBColumn;
    pmPurchaseOrders: TPopupMenu;
    MenuItem7: TMenuItem;
    ShowWO1: TMenuItem;
    lvPOSchedule: TcxGridLevel;
    tvPOSchedule: TcxGridDBTableView;
    dsPOSchedule: TDataSource;
    tvPOSchedulePONum: TcxGridDBColumn;
    tvPOScheduleDate_Issued: TcxGridDBColumn;
    tvPOScheduleIssued_By: TcxGridDBColumn;
    tvPOScheduleJobID: TcxGridDBColumn;
    tvPOScheduleDepartment: TcxGridDBColumn;
    tvPOScheduleVendor: TcxGridDBColumn;
    tvPOScheduleDescription: TcxGridDBColumn;
    tvPOScheduleJobNum: TcxGridDBColumn;
    tvPOScheduleShippedDate: TcxGridDBColumn;
    tvPOScheduleProductLine: TcxGridDBColumn;
    tvPOScheduleAmount: TcxGridDBColumn;
    tvPOScheduleJob_Name: TcxGridDBColumn;
    tvPOScheduleJob_Location: TcxGridDBColumn;
    tvPOSchedulePCTJobRep: TcxGridDBColumn;
    tvPOSchedulePDSJobRep: TcxGridDBColumn;
    tvPOScheduleContractor: TcxGridDBColumn;
    tvPOScheduleJobFolderLink: TcxGridDBColumn;
    tvPOScheduleActionNeeded: TcxGridDBColumn;
    tvPOScheduleInstallPO: TcxGridDBColumn;
    tvPOSchedulePOCategory: TcxGridDBColumn;
    tvPOSchedulePOStage: TcxGridDBColumn;
    tvPOScheduleCancelledDate: TcxGridDBColumn;
    tvPOScheduleCancelledBy: TcxGridDBColumn;
    tvPOScheduleCancelledReason: TcxGridDBColumn;
    tvPOSchedulePart: TcxGridDBColumn;
    tvPOScheduleProductLineID: TcxGridDBColumn;
    tvPOScheduleSentToVendorDate: TcxGridDBColumn;
    tvPOScheduleSentToVendorBy: TcxGridDBColumn;
    tvPOScheduleAckByVendorDate: TcxGridDBColumn;
    tvPOScheduleAckByVendorBy: TcxGridDBColumn;
    tvPOScheduleCompleteDate: TcxGridDBColumn;
    tvPOScheduleCompleteBy: TcxGridDBColumn;
    tvPOScheduleMaterialReceivedDate: TcxGridDBColumn;
    tvPOScheduleMaterialReceivedBy: TcxGridDBColumn;
    tvPOScheduleMaterialDeliveredDate: TcxGridDBColumn;
    tvPOScheduleMaterialDeliveredBy: TcxGridDBColumn;
    tvPOScheduleInvoiceReceivedDate: TcxGridDBColumn;
    tvPOScheduleInvoiceReceivedBy: TcxGridDBColumn;
    tvPOSchedulePaidDate: TcxGridDBColumn;
    tvPOSchedulePaidBy: TcxGridDBColumn;
    tvPOScheduleVendorID: TcxGridDBColumn;
    tvPOScheduleProductLineVendor: TcxGridDBColumn;
    tvPOScheduleNextFollowUp: TcxGridDBColumn;
    tvPOScheduleNextFollowUpComments: TcxGridDBColumn;
    tvPOScheduleProductStage: TcxGridDBColumn;
    tvPOScheduleProductStageDate: TcxGridDBColumn;
    tvPOScheduleAccruedDate: TcxGridDBColumn;
    tvPOScheduleSplitNumber: TcxGridDBColumn;
    tvPOScheduleSplitCount: TcxGridDBColumn;
    tvPOSchedulePONumMain: TcxGridDBColumn;
    tvPOScheduleInstallCompleted: TcxGridDBColumn;
    tvPOSchedulePOStageDate: TcxGridDBColumn;
    tvPOScheduleMaterialDeliveryDate: TcxGridDBColumn;
    tvPOScheduleDaysInStage: TcxGridDBColumn;
    tvPOScheduleWeeksOut: TcxGridDBColumn;
    tvPOScheduleMaterialsScheduledDate: TcxGridDBColumn;
    tvPOSchedulePOClass: TcxGridDBColumn;
    tvPOScheduleWOID: TcxGridDBColumn;
    tvPOScheduleInstallStartDate: TcxGridDBColumn;
    tvPOScheduleOperationsLateRegular: TcxGridDBColumn;
    tvPOScheduleLatePOReason: TcxGridDBColumn;
    tvPOScheduleLatePOBy: TcxGridDBColumn;
    tvPOScheduleLatePODate: TcxGridDBColumn;
    tvPOScheduleEstimatedArrivalDate: TcxGridDBColumn;
    tvPOScheduleJobInstallCompeteDate: TcxGridDBColumn;
    pmPOSchedule: TPopupMenu;
    MenuItem6: TMenuItem;
    MenuItem8: TMenuItem;
    lvWorkOrders: TcxGridLevel;
    tvWorkOrders: TcxGridDBTableView;
    tvWorkOrdersID: TcxGridDBColumn;
    tvWorkOrdersJobID: TcxGridDBColumn;
    tvWorkOrdersProductID: TcxGridDBColumn;
    tvWorkOrdersProductLineID: TcxGridDBColumn;
    tvWorkOrdersLoginBy: TcxGridDBColumn;
    tvWorkOrdersLoginDate: TcxGridDBColumn;
    tvWorkOrdersAssignedToID: TcxGridDBColumn;
    tvWorkOrdersTypeID: TcxGridDBColumn;
    tvWorkOrdersComments: TcxGridDBColumn;
    tvWorkOrdersCancelledBy: TcxGridDBColumn;
    tvWorkOrdersCancelledDate: TcxGridDBColumn;
    tvWorkOrdersJobNum: TcxGridDBColumn;
    tvWorkOrdersPart: TcxGridDBColumn;
    tvWorkOrdersJobName: TcxGridDBColumn;
    tvWorkOrdersProductDescription: TcxGridDBColumn;
    tvWorkOrdersStage: TcxGridDBColumn;
    tvWorkOrdersStageDate: TcxGridDBColumn;
    tvWorkOrdersProductLine: TcxGridDBColumn;
    tvWorkOrdersAssignedTo: TcxGridDBColumn;
    tvWorkOrdersWOType: TcxGridDBColumn;
    tvWorkOrdersContractor: TcxGridDBColumn;
    tvWorkOrdersDescription: TcxGridDBColumn;
    tvWorkOrdersBillable: TcxGridDBColumn;
    tvWorkOrdersAmount: TcxGridDBColumn;
    tvWorkOrdersProcessedDate: TcxGridDBColumn;
    tvWorkOrdersProcessedBy: TcxGridDBColumn;
    tvWorkOrdersReadyToScheduleDate: TcxGridDBColumn;
    tvWorkOrdersReadyToScheduleBy: TcxGridDBColumn;
    tvWorkOrdersStartDate: TcxGridDBColumn;
    tvWorkOrdersCompleteDate: TcxGridDBColumn;
    tvWorkOrdersCompleteBy: TcxGridDBColumn;
    tvWorkOrdersStartBy: TcxGridDBColumn;
    tvWorkOrdersWOPOCount: TcxGridDBColumn;
    tvWorkOrdersDaysInStage: TcxGridDBColumn;
    tvWorkOrdersNextFollowUpDate: TcxGridDBColumn;
    tvWorkOrdersFollowUpNotes: TcxGridDBColumn;
    tvWorkOrdersReworkCount: TcxGridDBColumn;
    tvWorkOrdersLaborCost: TcxGridDBColumn;
    tvWorkOrdersMaterialCost: TcxGridDBColumn;
    tvWorkOrdersAdminCost: TcxGridDBColumn;
    tvWorkOrdersTotalCost: TcxGridDBColumn;
    tvWorkOrdersTechnician: TcxGridDBColumn;
    tvWorkOrdersAppointmentDate: TcxGridDBColumn;
    tvWorkOrdersAppointmentTime: TcxGridDBColumn;
    tvWorkOrdersStopNumber: TcxGridDBColumn;
    tvWorkOrdersMiscChargeAmount: TcxGridDBColumn;
    tvWorkOrdersBuilderPOReceivedBy: TcxGridDBColumn;
    tvWorkOrdersBuilderPOReceivedDate: TcxGridDBColumn;
    tvWorkOrdersPaidDate: TcxGridDBColumn;
    gbPOSearch: TGroupBox;
    edtPOSearch: TEdit;
    gbWOSearch: TGroupBox;
    edtWOSearch: TEdit;
    qryPurchaseOrders: TFDQuery;
    qryPOSchedule: TFDQuery;
    qryJobSchedule: TFDQuery;
    qryDeliveriesLog: TFDQuery;
    qryWorkOrders: TFDQuery;
    qryRebate: TFDQuery;
    qryDeliveryLog: TFDQuery;
    qrySalesLog: TFDQuery;
    qryContractor: TFDQuery;
    qrySalesRep: TFDQuery;
    tvJobScheduleSSSchedInstallComplete: TcxGridDBColumn;
    tvJobSchedulecInstallCompleteDate: TcxGridDBColumn;
    tvJobSchedulecInstallStartDate: TcxGridDBColumn;
    tvJobSchedulecMaterialDeliveryDate: TcxGridDBColumn;
    tvJobSchedulecMaterialReceivedDate: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnAddNewClick(Sender: TObject);
    procedure tvSalesLogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure ApplianceOverviewReport1Click(Sender: TObject);
    procedure BidsFollowupReport1Click(Sender: TObject);
    procedure tvDeliveryLogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvDeliveryLogJobSiteShutdownStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure edtJobSearchKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure PDSCostReport1Click(Sender: TObject);
    procedure ApplianceShipReport1Click(Sender: TObject);
    procedure tvRebateDblClick(Sender: TObject);
    procedure tvRebateEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvRebateMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure tvSalesLogCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnExporttoExcelClick(Sender: TObject);
    procedure LostApplianceBids1Click(Sender: TObject);
    procedure grdApplianceActiveTabChanged(Sender: TcxCustomGrid;
      ALevel: TcxGridLevel);
    procedure tvContractorPermitRanking1GetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvContractorCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvContractorNext_Follow_UpStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvContractorActiveBidAmountGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvWOsnextfollowupdateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure AppliancePLReport1Click(Sender: TObject);
    procedure tvDeliveryLogCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvSalesLogApplianceActionNeededStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure ApplianceActivityReport1Click(Sender: TObject);
    procedure PriceSchedule1Click(Sender: TObject);
    procedure tvSalesLogCustomerJobStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvSalesLogBidScoreStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvSalesLogCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvSalesLogAppSalesRepStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure ApplianceProviderandBrands1Click(Sender: TObject);
    procedure tvDeliveryLogWksCabDelToAppDelGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvDeliveriesLogCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvDeliveriesLogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvJobScheduleSchedMaterialRecvStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvJobScheduleSchedMaterialDelvStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvJobScheduleSchedInstallStartStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvJobScheduleSchedInstallCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvJobScheduleNextFollowUpDateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvJobScheduleCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvJobScheduleCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure tvJobScheduleEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvJobScheduleMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure MenuItem1Click(Sender: TObject);
    procedure MenuItem2Click(Sender: TObject);
    procedure MenuItem3Click(Sender: TObject);
    procedure MenuItem4Click(Sender: TObject);
    procedure MenuItem5Click(Sender: TObject);
    procedure tvJobScheduleDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvJobScheduleDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure tvJobScheduleMarginStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure JobSchedule3Click(Sender: TObject);
    procedure ShowPOs1Click(Sender: TObject);
    procedure ShowWOs1Click(Sender: TObject);
    procedure SalesMeasureIssues1Click(Sender: TObject);
    procedure tvPurchaseOrdersDblClick(Sender: TObject);
    procedure tvPurchaseOrdersMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure MenuItem7Click(Sender: TObject);
    procedure ShowWO1Click(Sender: TObject);
    procedure tvPOScheduleDblClick(Sender: TObject);
    procedure tvPOScheduleMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure MenuItem6Click(Sender: TObject);
    procedure MenuItem8Click(Sender: TObject);
    procedure tvWorkOrdersDblClick(Sender: TObject);
    procedure edtPOSearchKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtWOSearchKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvJobScheduleScheduledPreWalkDateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    { Private declarations }
    HitColumn: Integer;
    TotalTime: Integer;
    StartTime: TDateTime;
    procedure ExecuteApp(sAppName, sPath: String);
    procedure LaunchReports(const sFile: string);
    procedure GetLatestAppVersion(sSentAppName: String);
    procedure JobSearch(const aSearch: String);
    function SalesRep(const aUserID: String): String;
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure POSearch(const aSearch: String);
    procedure WOSearch(const aSearch: String);
  public
    { Public declarations }
  end;

const
  // grouping constants
  cGroupByWeek    = 1;
  cGroupByMonth   = 2;
  cGroupByQuarter = 3;
  cGroupByYear    = 4;

var
  frmApplianceTracking: TfrmApplianceTracking;
  LOCAL_APP_FOLDER:   String;
  SHARED_APP_FOLDER:  String;
  SHARED_ROOT_FOLDER: String;

implementation

uses uGasBinder, udmApplianceTracking, udmProductLines, ufrmApplianceJobSelect,
  ufrmProgress, ufrmProductLines, uAssocExec, udmGASBinder, ufrmFindApplianceJob,
  ufrmCustomerRebateDEF, ufrmLeadsDataEntry, ufrmProductWorkOrderDEF,
  ufrmApplianceOrderReferences, ufrmAppliancePriceSchedule, ufrmProductsMarginComments,
  ufrmOperationsJobSchedule, ufrmProductPurchaseOrders, ufrmProductWorkOrders,
  ufrmProductMeasureIssuesDEF, ufrmProductPurchaseOrderDEF, ufrmFindOperationsPOs,
  ufrmFindOperationsWOs;

{$R *.dfm}

procedure TfrmApplianceTracking.FormCreate(Sender: TObject);
begin
  FormRev := '2.4q';
  inherited;
  TdxVisualRefinements.Reset;
  //used for running standalone report apps
  LOCAL_APP_FOLDER   := '.\modules\';
  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';
end;

procedure TfrmApplianceTracking.FormShow(Sender: TObject);
var
  POFilter, POScheduleFilter: TcxFilterCriteriaItemList;
  SalesFilter, DeliveryFilter: TcxFilterCriteriaItemList;
  sSalesRep: string;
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

    sSalesRep := SalesRep(gasBinder.UserID);
    if Length(sSalesRep) > 0 then
    begin
      SalesFilter := tvSalesLog.DataController.Filter.Root.AddItemList(fboAnd);
      SalesFilter.AddItem(tvSalesLogAppSalesRep, foEqual, sSalesRep, sSalesRep);
    end;
  finally
    tvSalesLog.DataController.Filter.Active := True;
    tvSalesLog.DataController.Filter.EndUpdate;
  end;

//  tvDeliveryLog.DataController.Filter.BeginUpdate;
//  try
//    tvDeliveryLog.DataController.Filter.Root.Clear;
//    DeliveryFilter := tvDeliveryLog.DataController.Filter.Root.AddItemList(fboOr);
//    DeliveryFilter.AddItem(tvDeliveryLogApplianceStage, foEqual, '04 - Finalized', '04 - Finalized');
//    DeliveryFilter.AddItem(tvDeliveryLogApplianceStage, foEqual, '05 - Material Ordered', '05 - Material Ordered');
//  finally
//    tvDeliveryLog.DataController.Filter.Active := True;
//    tvDeliveryLog.DataController.Filter.EndUpdate;
//  end;

  tvRebate.DataController.Filter.BeginUpdate;
  try
    tvRebate.DataController.Filter.Root.Clear;
    tvRebate.DataController.Filter.Root.AddItem(tvRebateClosed_By_Rebate, foEqual, null,'blank');
  finally
    tvRebate.DataController.Filter.Active := True;
    tvRebate.DataController.Filter.EndUpdate;
  end;

  grdAppliance.ActiveLevel := lvSalesLog;

  tvJobSchedule.DataController.Filter.BeginUpdate;
  try
    tvJobSchedule.DataController.Filter.Root.Clear;
    tvJobSchedule.DataController.Filter.Root.AddItem(tvJobScheduleProcessSteps, foNotEqual, '3.1 Request Measure', '3.1 Request Measure');
    tvJobSchedule.DataController.Filter.Root.AddItem(tvJobScheduleProcessSteps, foNotEqual, '3.5 Answer Sales Issues', '3.5 Answer Sales Issues');
    tvJobSchedule.DataController.Filter.Root.AddItem(tvJobScheduleProcessSteps, foNotEqual, '3.7 Finalize', '3.7 Finalize');
    tvJobSchedule.DataController.Filter.Root.AddItem(tvJobScheduleProductStage, foNotEqual, '09 - Install Complete', '09 - Install Complete');
    tvJobSchedule.DataController.Filter.Root.AddItem(tvJobScheduleProductStage, foNotEqual, '10 - Job Review Complete', '10 - Job Review Complete');
    tvJobSchedule.DataController.Filter.Root.AddItem(tvJobScheduleProductStage, foNotEqual, '12 - Lost', '12 - Lost');
    tvJobSchedule.DataController.Filter.Root.AddItem(tvJobSchedulePart, foNotLike, '%CC%', 'Contract Changes');
  finally
    tvJobSchedule.DataController.Filter.Active := True;
    tvJobSchedule.DataController.Filter.EndUpdate;
  end;

  tvPurchaseOrders.DataController.Filter.BeginUpdate;
  try
    tvPurchaseOrders.DataController.Filter.Root.Clear;
    POFilter := tvPurchaseOrders.DataController.Filter.Root.AddItemList(fboOr);
    POFilter.AddItem(tvPurchaseOrdersPOStage, foEqual, '01 - PO Issued', '01 - PO Issued');
    POFilter.AddItem(tvPurchaseOrdersPOStage, foEqual, '02 - PO Sent to Vendor', '02 - PO Sent to Vendor');
    POFilter.AddItem(tvPurchaseOrdersPOStage, foEqual, '03 - PO Ack. by Vendor', '03 - PO Ack. by Vendor');
    POFilter.AddItem(tvPurchaseOrdersPOStage, foEqual, '04 - PO Complete', '04 - PO Complete');
    POFilter.AddItem(tvPurchaseOrdersPOStage, foEqual, '05 - PO Material Received', '05 - PO Material Received');
    POFilter.AddItem(tvPurchaseOrdersPOStage, foEqual, '07 - Install Start', '07 - Install Start');
  finally
    tvPurchaseOrders.DataController.Filter.Active := True;
    tvPurchaseOrders.DataController.Filter.EndUpdate;
  end;

  tvPOSchedule.DataController.Filter.BeginUpdate;
  try
    tvPOSchedule.DataController.Filter.Root.Clear;
    POScheduleFilter := tvPOSchedule.DataController.Filter.Root.AddItemList(fboOr);
    POScheduleFilter.AddItem(tvPOSchedulePOStage, foEqual, '02 - PO Sent to Vendor', '02 - PO Sent to Vendor');
    POScheduleFilter.AddItem(tvPOSchedulePOStage, foEqual, '03 - PO Ack. by Vendor', '03 - PO Ack. by Vendor');
    POScheduleFilter.AddItem(tvPOSchedulePOStage, foEqual, '04 - PO Complete', '04 - PO Complete');
    POScheduleFilter.AddItem(tvPOSchedulePOStage, foEqual, '07 - Install Start', '07 - Install Start');
  finally
    tvPOSchedule.DataController.Filter.Active := True;
    tvPOSchedule.DataController.Filter.EndUpdate;
  end;

  tvWorkOrders.DataController.Filter.BeginUpdate;
  try
    tvWorkOrders.DataController.Filter.Root.Clear;
    tvWorkOrders.DataController.Filter.Root.AddItem(tvWorkOrdersCancelledDate, foEqual,NULL ,'Not Cancelled');
    tvWorkOrders.DataController.Filter.Root.AddItem(tvWorkOrdersCompleteDate, foEqual,NULL ,'Not Completed');
  finally
    tvWorkOrders.DataController.Filter.Active := True;
    tvWorkOrders.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvSalesLog);
  SaveGridToRegistry(tvJobSchedule);
  SaveGridToRegistry(tvPurchaseOrders);
  SaveGridToRegistry(tvPOSchedule);
  SaveGridToRegistry(tvWorkOrders);
//  SaveGridToRegistry(tvDeliveryLog);
  SaveGridToRegistry(tvRebate);
end;

function TfrmApplianceTracking.GetDateQuarterValue(ADate: TDateTime): String;
var
  sQtr, sYr: string;
  i, iQtr: integer;
begin
  sQtr := '';
  iQtr := -1;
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

procedure TfrmApplianceTracking.GetLatestAppVersion(sSentAppName: String);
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

procedure TfrmApplianceTracking.grdApplianceActiveTabChanged(
  Sender: TcxCustomGrid; ALevel: TcxGridLevel);
begin
  inherited;
  Screen.Cursor := crSQLWait;

  if (ALevel = lvContractor) and not(qryContractor.Active) then
  begin
    ToolBar1.SetFocus;
    qryContractor.Close;
    qryContractor.Open;
  end
  else
  if (ALevel = lvSalesLog) and not(qrySalesLog.Active) then
  begin
    ToolBar1.SetFocus;
    qrySalesLog.Close;
    qrySalesLog.Open;
  end
  else
  if (ALevel = lvDeliveryLog) and not(qryDeliveryLog.Active) then
  begin
    ToolBar1.SetFocus;
    qryDeliveryLog.Close;
    qryDeliveryLog.Open;
  end
  else
  if (ALevel = lvDeliveriesLog) and not(qryDeliveriesLog.Active) then
  begin
    ToolBar1.SetFocus;
    qryDeliveriesLog.Close;
    qryDeliveriesLog.Open;
  end
  else
  if (ALevel = lvWorkOrders) and not(qryWorkOrders.Active) then
  begin
    ToolBar1.SetFocus;
    StartTime := Now;
    qryWorkOrders.Close;
    qryWorkOrders.Open;
    TotalTime:= SecondsBetween(StartTime, Now);
    Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');
    gbJobSearch.Visible := True;
    gbJobSearch.Align := alLeft;
    gbPOSearch.Visible := False;
    gbWOSearch.Visible := True;
    gbWOSearch.Align := alLeft;
    tvWorkOrders.DataController.Groups.FullExpand;
  end
  else
  if (ALevel = lvRebate) and not(qryRebate.Active) then
  begin
    ToolBar1.SetFocus;
    qryRebate.Close;
    qryRebate.Open;
  end
  else
  if (ALevel = lvJobSchedule) and not(qryJobSchedule.Active) then
  begin
    ToolBar1.SetFocus;
    StartTime := Now;
    qryJobSchedule.Close;
    qryJobSchedule.Open;
    TotalTime:= SecondsBetween(StartTime, Now);
    Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');
    gbJobSearch.Visible := True;
    gbPOSearch.Visible := False;
    gbWOSearch.Visible := False;
    gbJobSearch.Align := alLeft;
    tvJobSchedule.DataController.Groups.FullExpand;
  end
  else
  if (ALevel = lvPurchaseOrders) and not(qryPurchaseOrders.Active) then
  begin
    ToolBar1.SetFocus;

    StartTime := Now;
    qryPurchaseOrders.Close;
    qryPurchaseOrders.Open;
    TotalTime:= SecondsBetween(StartTime, Now);
    Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');
    gbJobSearch.Visible := True;
    gbJobSearch.Align := alLeft;
    gbPOSearch.Visible := True;
    gbPOSearch.Align := alLeft;
    gbWOSearch.Visible := False;
    tvPurchaseOrders.DataController.Groups.FullExpand;
 end
  else
  if (ALevel = lvPOSchedule) and not(qryPOSchedule.Active) then
  begin
    ToolBar1.SetFocus;
    StartTime := Now;
    qryPOSchedule.Close;
    qryPOSchedule.Open;
    TotalTime:= SecondsBetween(StartTime, Now);
    Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');
    gbJobSearch.Visible := True;
    gbJobSearch.Align := alLeft;
    gbPOSearch.Visible := True;
    gbPOSearch.Align := alLeft;
    gbWOSearch.Visible := False;
    tvPOSchedule.DataController.Groups.FullExpand;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmApplianceTracking.JobSchedule3Click(Sender: TObject);
var
  iRecordID : integer;
  sJobID, sProjectID: String;
  frmOperationsJobSchedule : TfrmOperationsJobSchedule;
  FBookMark : TBookmark;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  FBookMark := TcxGridDBTableView(grdAppliance.ActiveView).DataController.DataSet.BookMark;
  iRecordID := tvJobSchedule.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvJobSchedule.DataController.GetValue(iRecordID, tvJobScheduleID.Index));
  sProjectID := VarToStr(tvJobSchedule.DataController.GetValue(iRecordID, tvJobScheduleProjectID.Index));

  frmOperationsJobSchedule := TfrmOperationsJobSchedule.Create(self);
  try
    frmOperationsJobSchedule.JobID :=  StrToIntDef(sJobID,0);
    frmOperationsJobSchedule.ProjectID := StrToIntDef(sProjectID,0);
    frmOperationsJobSchedule.UserID := gasBinder.UserID;
    frmOperationsJobSchedule.ShowModal;
  finally
    frmOperationsJobSchedule.Release;
  end;

  btnExpandAll.Click;
  TcxGridDBTableView(grdAppliance.ActiveView).DataController.DataSet.BookMark := FBookMark;
  tvJobSchedule.DataController.Search.Locate(tvJobScheduleID.Index, sJobID);
  Screen.Cursor := crDefault;
end;

procedure TfrmApplianceTracking.JobSearch(const aSearch: String);
var
  FApplianceID, FJobID: Integer;
  frmProductLines: TfrmProductLines;
begin
  Screen.Cursor := crSQLWait;
  if FindApplianceJob(edtJobSearch.Text, FApplianceID, FJobID) then
  begin
    try
      frmProductLines := TfrmProductLines.Create(Self);
      frmProductLines.JobID := FJobID;
      frmProductLines.UserID := gasBinder.UserID;
      frmProductLines.ShowAppliance := True;
      frmProductLines.ShowCounterTop := False;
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

procedure TfrmApplianceTracking.tvContractorActiveBidAmountGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText = '$0' then AText := '';
end;

procedure TfrmApplianceTracking.tvContractorCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID, iContractorID : Integer;
  sFolderName, sContractor : String;
  SelectedContractor: String;
//  frmLeadsDataEntry: TfrmLeadsDataEntry;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  if ACellViewInfo.Item.Name = 'tvContractorBusinessFolderLink' then
  begin
    iRecordID := tvContractor.Controller.SelectedRecords[0].RecordIndex;
    sFolderName := VarToStr(tvContractor.DataController.GetValue(iRecordID, tvContractorBusinessFolderLink.Index));
    if (Length(sFolderName) > 0) and (DirectoryExists(sFolderName)) then
    begin
      ShellExecute(Application.Handle, 'open', 'explorer.exe',
          PChar('/open,"' + sFolderName+'"'), nil, SW_NORMAL);
    end;
  end
  else
  begin
    if tvContractor.Controller.SelectedRecordCount < 1 then exit;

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
      frmLeadsDataEntry.ProductLine := 'Appliance';
      frmLeadsDataEntry.AsBusiness := 'Contractor';
      frmLeadsDataEntry.ShowModal;
    finally
//      frmLeadsDataEntry.Release;
    end;
    btnRefreshGrid.Click;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmApplianceTracking.tvContractorNext_Follow_UpStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ARecord.Values[AItem.Index] < Date then AStyle := dmApplianceTracking.styRed;
  if ARecord.Values[AItem.Index] = Date then AStyle := dmApplianceTracking.styGreen;
end;

procedure TfrmApplianceTracking.tvContractorPermitRanking1GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText = '0' then AText := '';
end;

procedure TfrmApplianceTracking.tvWorkOrdersDblClick(Sender: TObject);
var
  frmProductWorkOrderDEF: TfrmProductWorkOrderDEF;
  iProductID, iJobID, iProductLineID, iWOID: integer;
  iRecordID, iPONumMain : integer;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
  FBookMark : TBookmark;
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
      FBookMark := TcxGridDBTableView(grdAppliance.ActiveView).DataController.DataSet.BookMark;
      iRecordID := tvWorkOrders.Controller.SelectedRecords[0].RecordIndex;
      iProductID := StrToIntDef(VarToStr(tvWorkOrders.DataController.GetValue(iRecordID, tvWorkOrdersProductID.Index)),0);
      iJobID := StrToIntDef(VarToStr(tvWorkOrders.DataController.GetValue(iRecordID, tvWorkOrdersJobID.Index)),0);
      iProductLineID := StrToIntDef(VarToStr(tvWorkOrders.DataController.GetValue(iRecordID, tvWorkOrdersProductLineID.Index)),0);
      iWOID := StrToIntDef(VarToStr(tvWorkOrders.DataController.GetValue(iRecordID, tvWorkOrdersID.Index)),0);

      frmProductWorkOrderDEF := TfrmProductWorkOrderDEF.Create(Self);
      try
        frmProductWorkOrderDEF.ProductID := iProductID;
        frmProductWorkOrderDEF.JobID := iJobID;
        frmProductWorkOrderDEF.UserID := gasBinder.UserID;
        frmProductWorkOrderDEF.ProductLineID := iProductLineID;
        frmProductWorkOrderDEF.Operations := True;
        frmProductWorkOrderDEF.WOID := iWOID;
        frmProductWorkOrderDEF.ShowModal;
      finally
        frmProductWorkOrderDEF.Release;
        qryWorkOrders.Close;
        qryWorkOrders.Open();
        TcxGridDBTableView(grdAppliance.ActiveView).DataController.DataSet.BookMark := FBookMark;
        tvWorkOrders.DataController.Search.Locate(tvWorkOrdersID.Index, IntToStr(iWOID));
      end;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmApplianceTracking.tvWOsnextfollowupdateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ARecord.Values[Aitem.Index] < Date then AStyle := dmApplianceTracking.styRed;
  if ARecord.Values[Aitem.Index] = Date then AStyle := dmApplianceTracking.styGreen;
end;

procedure TfrmApplianceTracking.WOSearch(const aSearch: String);
var
  FWOID, FJobID, FSearchProductID, FSearchProductLineID: Integer;
  frmProductWorkOrderDEF: TfrmProductWorkOrderDEF;
begin
  Screen.Cursor := crSQLWait;
  if FindOperationsWO(edtWOSearch.Text, FWOID, FJobID, FSearchProductID, FSearchProductLineID) then
  begin
    frmProductWorkOrderDEF := TfrmProductWorkOrderDEF.Create(Self);
    try
      frmProductWorkOrderDEF.ProductID := FSearchProductID;
      frmProductWorkOrderDEF.JobID := FJobID;
      frmProductWorkOrderDEF.UserID := gasBinder.UserID;
      frmProductWorkOrderDEF.ProductLineID := FSearchProductLineID;
      frmProductWorkOrderDEF.Operations := True;
      frmProductWorkOrderDEF.WOID := FWOID;
      frmProductWorkOrderDEF.ShowModal;
    finally
      frmProductWorkOrderDEF.Release;
    end;
  end;
  Screen.Cursor := crDefault;
  btnRefreshGrid.Click;
end;

procedure TfrmApplianceTracking.tvDeliveriesLogCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
  iRecordID : integer;
  frmProductLines: TfrmProductLines;
  frmApplianceOrderReferences: TfrmApplianceOrderReferences;
begin
  inherited;
  APoint := GetMouseCursorPos;
  APoint := Sender.Site.ScreenToClient((APoint));
  AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);

  if AHitTest is TcxGridRecordHitTest then
  begin
    iRecordID := tvDeliveriesLog.Controller.SelectedRecords[0].RecordIndex;
    AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;
    if AColumn.DataBinding.FieldName = 'OrderRefs' then
    begin
      frmApplianceOrderReferences := TfrmApplianceOrderReferences.Create(self);
      try
        frmApplianceOrderReferences.JobID := tvDeliveriesLog.DataController.GetValue(iRecordID, tvDeliveriesLogID.Index);
        frmApplianceOrderReferences.ShowModal;
      finally
        frmApplianceOrderReferences.Release;
      end;
    end
    else
    begin
      Screen.Cursor := crSQLWait;
      try
        frmProductLines := TfrmProductLines.Create(Self);
        frmProductLines.JobID := tvDeliveriesLog.DataController.GetValue(iRecordID, tvDeliveriesLogID.Index);
        frmProductLines.UserID := gasBinder.UserID;
        frmProductLines.ShowAppliance := True;
        frmProductLines.ShowCounterTop := False;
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
  end;
end;

procedure TfrmApplianceTracking.tvDeliveriesLogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvDeliveryLogJobFolderLink then AAllow := True;
end;

procedure TfrmApplianceTracking.tvDeliveryLogCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
  iRecordID : integer;
  frmProductLines: TfrmProductLines;
  frmApplianceOrderReferences: TfrmApplianceOrderReferences;
begin
  inherited;
  APoint := GetMouseCursorPos;
  APoint := Sender.Site.ScreenToClient((APoint));
  AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);

  if AHitTest is TcxGridRecordHitTest then
  begin
    iRecordID := tvDeliveryLog.Controller.SelectedRecords[0].RecordIndex;
    AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;
    if AColumn.DataBinding.FieldName = 'OrderRefs' then
    begin
      frmApplianceOrderReferences := TfrmApplianceOrderReferences.Create(self);
      try
        frmApplianceOrderReferences.JobID := tvDeliveryLog.DataController.GetValue(iRecordID, tvDeliveryLogID.Index);
        frmApplianceOrderReferences.ShowModal;
      finally
        frmApplianceOrderReferences.Release;
      end;
    end
    else
    begin
      Screen.Cursor := crSQLWait;
      try
        frmProductLines := TfrmProductLines.Create(Self);
        frmProductLines.JobID := tvDeliveryLog.DataController.GetValue(iRecordID, tvDeliveryLogID.Index);
        frmProductLines.UserID := gasBinder.UserID;
        frmProductLines.ShowAppliance := True;
        frmProductLines.ShowCounterTop := False;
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
  end;
end;


procedure TfrmApplianceTracking.tvDeliveryLogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvDeliveryLogJobFolderLink then AAllow := True;
end;

procedure TfrmApplianceTracking.tvDeliveryLogJobSiteShutdownStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (UpperCase(VarToStr(ARecord.Values[AItem.Index])) = 'TRUE') then aStyle := dmApplianceTracking.styClosed;
  if (UpperCase(VarToStr(ARecord.Values[AItem.Index])) = 'FALSE') then aStyle := dmApplianceTracking.styOpen;
end;

procedure TfrmApplianceTracking.tvDeliveryLogWksCabDelToAppDelGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if Length(AText) > 0 then
    AText := AText + ' Wks';
end;

procedure TfrmApplianceTracking.tvJobScheduleCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
  frmProductsMarginComments: TfrmProductsMarginComments;
  iRecordID : integer;
  frmProductLines: TfrmProductLines;
  FBookMark : TBookmark;
  sKeyField, sJobID, sProductLine : String;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  APoint := GetMouseCursorPos;
  APoint := Sender.Site.ScreenToClient((APoint));
  AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);
  if AHitTest is TcxGridRecordHitTest then
  begin
    AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;
    iRecordID := tvJobSchedule.Controller.SelectedRecords[0].RecordIndex;
    FBookMark := TcxGridDBTableView(grdAppliance.ActiveView).DataController.DataSet.BookMark;
    sKeyField := VarToStr(tvJobSchedule.DataController.GetValue(iRecordID, tvJobScheduleKeyField.Index));

    if (AColumn.DataBinding.FieldName = 'Margin') or (AColumn.DataBinding.FieldName = 'MarginComments') then
    begin
      frmProductsMarginComments := TfrmProductsMarginComments.Create(Self);
      try
        frmProductsMarginComments.ProductID :=
          StrToIntDef(VarToStr(tvJobSchedule.DataController.GetValue(iRecordID, tvJobScheduleProductID.Index)),0);
        frmProductsMarginComments.ProductLineID :=
          StrToIntDef(VarToStr(tvJobSchedule.DataController.GetValue(iRecordID, tvJobScheduleProductLineID.Index)),0);
        frmProductsMarginComments.ShowModal;
      finally
        frmProductsMarginComments.Release;
      end;
    end
    else
    begin
      sJobID := VarToStr(tvJobSchedule.DataController.GetValue(iRecordID, tvJobScheduleID.Index));
      sProductLine := VarToStr(tvJobSchedule.DataController.GetValue(iRecordID, tvJobScheduleProductLine.Index));
      sKeyField := VarToStr(tvJobSchedule.DataController.GetValue(iRecordID, tvJobScheduleKeyField.Index));
      try
        frmProductLines := TfrmProductLines.Create(Self);
        frmProductLines.JobID := StrToIntDef(sJobID,0);
        frmProductLines.UserID := gasBinder.UserID;
        frmProductLines.ShowAppliance := sProductLine = 'Appliance';
        frmProductLines.ShowCounterTop := sProductLine = 'Solid Surface';
        frmProductLines.ShowFloor := sProductLine = 'Flooring';
        frmProductLines.ShowTile := sProductLine = 'Tile';
        frmProductLines.ShowWood := sProductLine = 'Wood';
        frmProductLines.ShowCarpet := sProductLine = 'Carpet';
        frmProductLines.ShowDesign := False;
        frmProductLines.ShowWindow := sProductLine = 'Window Covering';
        frmProductLines.AccountManager := False;
        frmProductLines.Operations := True;
        frmProductLines.ShowModal;
      finally
        frmProductLines.Release;
      end;
    end;
  end;
  btnRefreshGrid.Click;
  TcxGridDBTableView(grdAppliance.ActiveView).DataController.DataSet.BookMark := FBookMark;
  TcxGridDBTableView(grdAppliance.ActiveView).DataController.Search.Locate(tvJobScheduleKeyField.Index, sKeyField);
  Screen.Cursor := crDefault;
end;

procedure TfrmApplianceTracking.tvJobScheduleCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(Sender).ItemCount - 1 do
  begin
    // by week tag = 1
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by month tag = 2
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by quarter Tag=4
    if (TcxGridDBTableView(Sender).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
    end
    else // by year Tag=3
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

procedure TfrmApplianceTracking.tvJobScheduleDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
  if not(lvJobSchedule.Visible) then exit;

  if (TcxGridDBTableView(grdAppliance.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdAppliance.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdAppliance.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(grdAppliance.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdAppliance.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdAppliance.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(grdAppliance.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdAppliance.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdAppliance.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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
  if (TcxGridDBTableView(grdAppliance.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdAppliance.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByYear) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdAppliance.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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

procedure TfrmApplianceTracking.tvJobScheduleDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);

  procedure CalcFooterSummary;
  var V3, V4, V5, BResult: Variant;
    colFinalized, colGrossProfit, colMargin, colDiscountAmount: TcxGridColumn;
    ASummary: TcxDataSummary;
  begin
    if lvJobSchedule.GridView = tvJobSchedule then
    begin
      colFinalized := tvJobScheduleFinalizedAmount;
      colGrossProfit := tvJobScheduleGrossProfit;
      colMargin := tvJobScheduleMargin;
      colDiscountAmount := tvJobScheduleDiscountAmount;
    end;

    ASummary := lvJobSchedule.GridView.DataController.Summary;

    V3  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colGrossProfit)];
    V4  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colFinalized)];
    V5  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colDiscountAmount)];

    if VarIsNull(V5) then V5 := 0;

    if (not(VarIsNull(V3))) and (not(VarIsNull(V4))) then
    begin
      BResult := 0;
      if ((V4-V5) > 0) then BResult :=  (V3 / (V4-V5)) * 100;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colMargin)] := strToFloat(BResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colMargin)] := strToFloat('0.00');
  end;

  // calc group summaries
  procedure CalcGroupSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if lvJobSchedule.GridView = tvJobSchedule then Result := tvJobSchedule.DataController.Groups
    end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V3, V4, V5, BResult: Variant;
      ASummaryItems: TcxDataSummaryItems;
      colFinalized, colGrossProfit, colMargin, colDiscountAmount: TcxGridColumn;
    begin
      // year to date view
      if lvJobSchedule.GridView = tvJobSchedule then
      begin
        colFinalized := tvJobScheduleFinalizedAmount;
        colGrossProfit := tvJobScheduleGrossProfit;
        colMargin := tvJobScheduleMargin;
        colDiscountAmount := tvJobScheduleDiscountAmount;
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];

      //Job Markup
      V3 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colGrossProfit)];
      V4 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colFinalized)];
      V5 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colDiscountAmount)];
      BResult := 0;

      if VarIsNull(V5) then V5 := 0;
      if (not(VarIsNull(V3))) and (not(VarIsNull(V4))) then
      begin
        if ((V4-V5) > 0) then BResult := (V3 / (V4-V5)) * 100;
      end;

      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colMargin)] := BResult;
    end;

    // calc all groups
    procedure CalcGroupSummariesByDataGroupIndex(ADataGroupIndex: Integer);
    var
      I: Integer;
    begin
      if Groups.Level[ADataGroupIndex] >= Groups.GroupingItemCount - 1 then exit;

      for I := 0 to Groups.ChildCount[ADataGroupIndex] - 1 do
      begin
        CalcGroupSummary(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
        CalcGroupSummariesByDataGroupIndex(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
      end;
    end;

  begin
    CalcGroupSummariesByDataGroupIndex(-1);
  end;

begin
  CalcFooterSummary;
  CalcGroupSummaries;
end;

procedure TfrmApplianceTracking.tvJobScheduleEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmApplianceTracking.tvJobScheduleMarginStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  CommentsColumn: TcxCustomGridTableItem;
begin
  inherited;
  CommentsColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('MarginComments');

  if (CommentsColumn <> nil) and
     (Length(VarToStr(ARecord.Values[CommentsColumn.Index])) > 0) then
    aStyle := dmApplianceTracking.styBold;
end;

procedure TfrmApplianceTracking.tvJobScheduleMouseDown(Sender: TObject;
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
      pmJobSchedule.Popup(APoint.X,Apoint.Y)
    end;
  end;
end;

procedure TfrmApplianceTracking.tvJobScheduleNextFollowUpDateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ARecord.Values[AItem.Index] < Date then AStyle := dmApplianceTracking.styRed;
  if ARecord.Values[AItem.Index] = Date then AStyle := dmApplianceTracking.styGreen;
end;

procedure TfrmApplianceTracking.tvJobScheduleSchedInstallCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  CalcScheduleColumn, ProductLineColumn: TcxCustomGridTableItem;
  Schedule, CalcSchedule, ProductLine: String;
begin
  CalcScheduleColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('cInstallCompleteDate');
  CalcSchedule := VarToStr(ARecord.Values[CalcScheduleColumn.Index]);
  Schedule := VarToStr(ARecord.Values[AItem.Index]);

  if (ProductLine <> 'Cabinets') and (Length(CalcSchedule) > 0) and (Schedule <> CalcSchedule) then aStyle := dmApplianceTracking.styRed;
end;

procedure TfrmApplianceTracking.tvJobScheduleSchedInstallStartStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  CalcScheduleColumn, ProductLineColumn: TcxCustomGridTableItem;
  Schedule, CalcSchedule, ProductLine: String;
begin
  CalcScheduleColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('cInstallStartDate');
  CalcSchedule := VarToStr(ARecord.Values[CalcScheduleColumn.Index]);

  Schedule := VarToStr(ARecord.Values[AItem.Index]);

  if (Length(CalcSchedule) > 0) and (Schedule <> CalcSchedule) then aStyle := dmApplianceTracking.styRed;
end;

procedure TfrmApplianceTracking.tvJobScheduleSchedMaterialDelvStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  CalcScheduleColumn, ProductLineColumn: TcxCustomGridTableItem;
  Schedule, CalcSchedule, ProductLine: String;
begin
  CalcScheduleColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('cMaterialDeliveryDate');
  CalcSchedule := VarToStr(ARecord.Values[CalcScheduleColumn.Index]);

  Schedule := VarToStr(ARecord.Values[AItem.Index]);

  if (Length(CalcSchedule) > 0) and (Schedule <> CalcSchedule) then aStyle := dmApplianceTracking.styRed;
end;

procedure TfrmApplianceTracking.tvJobScheduleSchedMaterialRecvStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  CalcScheduleColumn, ProductLineColumn: TcxCustomGridTableItem;
  Schedule, CalcSchedule: String;
begin
  CalcScheduleColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('cMaterialReceivedDate');
  CalcSchedule := VarToStr(ARecord.Values[CalcScheduleColumn.Index]);

  Schedule := VarToStr(ARecord.Values[AItem.Index]);

  if (Length(CalcSchedule) > 0) and (Schedule <> CalcSchedule) then aStyle := dmApplianceTracking.styRed;
end;

procedure TfrmApplianceTracking.tvJobScheduleScheduledPreWalkDateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  UhOhColumn: TcxCustomGridTableItem;
  sPreWalk, sInstallComplete: String;
  dtPreWalk, dtInstallComplete: TDateTime;
begin
  inherited;
  UhOhColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('SchedInstallStart');
  sPreWalk := VarToStr(ARecord.Values[Aitem.Index]);
  sInstallComplete := VarToStr(ARecord.Values[UhOhColumn.Index]);

  if Length(sPreWalk) > 0  then dtPreWalk := StrToDate(sPreWalk);
  if Length(sInstallComplete) > 0  then dtInstallComplete := StrToDate(sInstallComplete);

  if dtPreWalk < dtInstallComplete then aStyle := dmApplianceTracking.styRed;
end;

procedure TfrmApplianceTracking.tvPOScheduleDblClick(Sender: TObject);
var
  frmProductPurchaseOrderDEF: TfrmProductPurchaseOrderDEF;
  iRecordID, iPONumMain : integer;
  sJobID, sPONum, sProductLineID: String;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
  FBookMark : TBookmark;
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
      FBookMark := TcxGridDBTableView(grdAppliance.ActiveView).DataController.DataSet.BookMark;
      iRecordID := tvPOSchedule.Controller.SelectedRecords[0].RecordIndex;
      sPONum := VarToStr(tvPOSchedule.DataController.GetValue(iRecordID, tvPOSchedulePONum.Index));
      sJobID := VarToStr(tvPOSchedule.DataController.GetValue(iRecordID, tvPOScheduleJobID.Index));
      sProductLineID := VarToStr(tvPOSchedule.DataController.GetValue(iRecordID, tvPOScheduleProductLineID.Index));
      iPONumMain := StrToIntDef(VarToStr(tvPOSchedule.DataController.GetValue(iRecordID, tvPOSchedulePONumMain.Index)),0);

      frmProductPurchaseOrderDEF := TfrmProductPurchaseOrderDEF.Create(Self);
      try
        frmProductPurchaseOrderDEF.PONum := StrToIntDef(sPONum,0);
        frmProductPurchaseOrderDEF.PONumMain := iPONumMain;
        frmProductPurchaseOrderDEF.JobID := StrToIntDef(sJobID,0);
        frmProductPurchaseOrderDEF.UserID := gasBinder.UserID;
        frmProductPurchaseOrderDEF.ProductLineID := StrToIntDef(sProductLineID,0);
        frmProductPurchaseOrderDEF.Operations := True;
        frmProductPurchaseOrderDEF.ShowInput := True;
        frmProductPurchaseOrderDEF.ShowModal;
      finally
        frmProductPurchaseOrderDEF.Release;
        qryPOSchedule.Close;
        qryPOSchedule.Open();
        TcxGridDBTableView(grdAppliance.ActiveView).DataController.DataSet.BookMark := FBookMark;
        tvPOSchedule.DataController.Search.Locate(tvPOSchedulePONum.Index, sPONum);
      end;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmApplianceTracking.tvPOScheduleMouseDown(Sender: TObject;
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
      pmPOSchedule.Popup(APoint.X,Apoint.Y)
    end;
  end;
end;

procedure TfrmApplianceTracking.tvPurchaseOrdersDblClick(Sender: TObject);
var
  frmProductPurchaseOrderDEF: TfrmProductPurchaseOrderDEF;
  iRecordID, iPONumMain : integer;
  sJobID, sPONum, sProductLineID: String;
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
//      FBookMark := TcxGridDBTableView(grdOperations.ActiveView).DataController.DataSet.BookMark;
      iRecordID := tvPurchaseOrders.Controller.SelectedRecords[0].RecordIndex;
      sPONum := VarToStr(tvPurchaseOrders.DataController.GetValue(iRecordID, tvPurchaseOrdersPONum.Index));
      sJobID := VarToStr(tvPurchaseOrders.DataController.GetValue(iRecordID, tvPurchaseOrdersJobID.Index));
      sProductLineID := VarToStr(tvPurchaseOrders.DataController.GetValue(iRecordID, tvPurchaseOrdersProductLineID.Index));
      iPONumMain := StrToIntDef(VarToStr(tvPurchaseOrders.DataController.GetValue(iRecordID, tvPurchaseOrdersPONumMain.Index)),0);

      frmProductPurchaseOrderDEF := TfrmProductPurchaseOrderDEF.Create(Self);
      try
        frmProductPurchaseOrderDEF.PONum := StrToIntDef(sPONum,0);
        frmProductPurchaseOrderDEF.PONumMain := iPONumMain;
        frmProductPurchaseOrderDEF.JobID := StrToIntDef(sJobID,0);
        frmProductPurchaseOrderDEF.UserID := gasBinder.UserID;
        frmProductPurchaseOrderDEF.ProductLineID := StrToIntDef(sProductLineID,0);
        frmProductPurchaseOrderDEF.Operations := True;
        frmProductPurchaseOrderDEF.ShowInput := True;
        frmProductPurchaseOrderDEF.ShowModal;
      finally
        frmProductPurchaseOrderDEF.Release;
        qryPurchaseOrders.Close;
        qryPurchaseOrders.Open();
//        TcxGridDBTableView(grdOperations.ActiveView).DataController.DataSet.BookMark := FBookMark;
        tvPurchaseOrders.DataController.Search.Locate(tvPurchaseOrdersPONum.Index, sPONum);
      end;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmApplianceTracking.tvPurchaseOrdersMouseDown(Sender: TObject;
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
      pmPurchaseOrders.Popup(APoint.X,Apoint.Y)
    end;
  end;
end;

procedure TfrmApplianceTracking.tvRebateDblClick(Sender: TObject);
var
  iRecordID : integer;
  frmCustomerRebateDEF: TfrmCustomerRebateDEF;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  begin
    try
      frmCustomerRebateDEF := TfrmCustomerRebateDEF.Create(self);

      iRecordID := tvRebate.Controller.SelectedRecords[0].RecordIndex;
      frmCustomerRebateDEF.JobID := tvRebate.DataController.GetValue(iRecordID, tvRebateID.Index);
      frmCustomerRebateDEF.ApplianceID := tvRebate.DataController.GetValue(iRecordID, tvRebateApp_Job_ID.Index);
      frmCustomerRebateDEF.UserID := gasBinder.UserID;
      frmCustomerRebateDEF.ShowModal;
    finally
      frmCustomerRebateDEF.Release;
    end;
  end;

  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmApplianceTracking.tvRebateEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvRebateJobFolderLink then AAllow := True;
end;

procedure TfrmApplianceTracking.tvRebateMouseDown(Sender: TObject;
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
        popApplianceRebate.Popup(APoint.X,Apoint.Y)
      end;
    end
  end;
end;

procedure TfrmApplianceTracking.tvSalesLogApplianceActionNeededStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  cellValue: String;
begin
  inherited;
  cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if (ContainsText(cellValue, 'Request')) or
      (ContainsText(cellValue, 'Send')) then aStyle := dmApplianceTracking.styRed;

  if ContainsText(cellValue, 'Follow-Up') then aStyle := dmApplianceTracking.styGreen;
end;

procedure TfrmApplianceTracking.tvSalesLogAppSalesRepStylesGetContentStyle(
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

  if (ContractrRep <> AppRep) then aStyle := dmApplianceTracking.styRed;
end;

procedure TfrmApplianceTracking.tvSalesLogBidScoreStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  cellValue: String;
begin
  inherited;
  cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if (ContainsText(cellValue, 'Pass')) then aStyle := dmApplianceTracking.styGreen
  else
  if (ContainsText(cellValue, 'Fail')) then aStyle := dmApplianceTracking.styRed
  else
  if (ContainsText(cellValue, 'Corrected')) then aStyle := dmApplianceTracking.styYellow;
end;

procedure TfrmApplianceTracking.tvSalesLogCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  APoint: TPoint;
//  AColumn: TcxGridDBColumn;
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

  iRecordID := tvSalesLog.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvSalesLog.DataController.GetValue(iRecordID, tvSalesLogJobID.Index));
  sProductLineID := VarToStr(tvSalesLog.DataController.GetValue(iRecordID, tvSalesLogApp_Job_ID.Index));
  sStage := VarToStr(tvSalesLog.DataController.GetValue(iRecordID, tvSalesLogStage.Index));
  sStage := Copy(sStage,6, Length(sStage) - 4);
  sProductLine := 'Appliance';
  if sStage = 'Ordered' then sStage := 'Finalized';

  if AHitTest is TcxGridRecordHitTest then
  begin
//    AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;
    try
      frmProductLines := TfrmProductLines.Create(Self);
      frmProductLines.JobID := tvSalesLog.DataController.GetValue(iRecordID, tvSalesLogJobID.Index);
      frmProductLines.UserID := gasBinder.UserID;
      frmProductLines.ShowAppliance := True;
      frmProductLines.ShowCounterTop := False;
      frmProductLines.ShowFloor := False;
      frmProductLines.ShowDesign := False;
      frmProductLines.ShowWindow := False;
      frmProductLines.ShowModal;
    finally
      frmProductLines.Release;
    end;
  end;
  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmApplianceTracking.tvSalesLogCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmApplianceTracking.tvSalesLogCustomerJobStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  aStyle := dmApplianceTracking.styRed;

  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Not Awarded') then aStyle := dmApplianceTracking.styRed
  else
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Awarded') then aStyle := dmApplianceTracking.styGreen
  else
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Bidding') then aStyle := dmApplianceTracking.styYellow;
end;

procedure TfrmApplianceTracking.tvSalesLogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if AItem = tvSalesLogJobFolderLink then AAllow := True else AAllow := False;
end;

procedure TfrmApplianceTracking.LaunchReports(const sFile: string);
begin
  Screen.Cursor := crHourGlass;

  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + gasBinder.UserID
     + ' AutoUpdate=True',
     ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

procedure TfrmApplianceTracking.LostApplianceBids1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmLostApplianceBidsReport.exe');
end;

procedure TfrmApplianceTracking.MenuItem1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdAppliance.ActiveLevel.GridView);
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

procedure TfrmApplianceTracking.MenuItem2Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdAppliance.ActiveLevel.GridView);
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

procedure TfrmApplianceTracking.MenuItem3Click(Sender: TObject);
 var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdAppliance.ActiveLevel.GridView);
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

procedure TfrmApplianceTracking.MenuItem4Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdAppliance.ActiveLevel.GridView);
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

procedure TfrmApplianceTracking.MenuItem5Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdAppliance.ActiveLevel.GridView);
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

procedure TfrmApplianceTracking.MenuItem6Click(Sender: TObject);
var
  frmProductPurchaseOrders: TfrmProductPurchaseOrders;
  iRecordID : integer;
  sPONum, sJobID, sProductLineID: String;
  FBookMark : TBookmark;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  FBookMark := TcxGridDBTableView(grdAppliance.ActiveView).DataController.DataSet.BookMark;
  iRecordID := tvPOSchedule.Controller.SelectedRecords[0].RecordIndex;
  sPONum := VarToStr(tvPOSchedule.DataController.GetValue(iRecordID, tvPOSchedulePONum.Index));
  sJobID := VarToStr(tvPOSchedule.DataController.GetValue(iRecordID, tvPOScheduleJobID.Index));
  sProductLineID := VarToStr(tvPOSchedule.DataController.GetValue(iRecordID, tvPOScheduleProductLineID.Index));

  frmProductPurchaseOrders := TfrmProductPurchaseOrders.Create(self);
  try
    frmProductPurchaseOrders.JobID := StrToIntDef(sJobID,0);
    frmProductPurchaseOrders.ProductLineID := StrToIntDef(sProductLineID,0);
    frmProductPurchaseOrders.UserID := gasBinder.UserID;
    frmProductPurchaseOrders.Operations := True;
    frmProductPurchaseOrders.ShowModal;
  finally
    frmProductPurchaseOrders.Release;
    qryJobSchedule.Close;
    qryJobSchedule.Open;
    btnExpandAll.Click;

    TcxGridDBTableView(grdAppliance.ActiveView).DataController.DataSet.BookMark := FBookMark;
    tvPOSchedule.DataController.Search.Locate(tvPOSchedulePONum.Index, sPONum);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmApplianceTracking.MenuItem7Click(Sender: TObject);
var
  frmProductPurchaseOrders: TfrmProductPurchaseOrders;
  iRecordID : integer;
  sPONum, sJobID, sProductLineID: String;
  FBookMark : TBookmark;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  FBookMark := TcxGridDBTableView(grdAppliance.ActiveView).DataController.DataSet.BookMark;
  iRecordID := tvPurchaseOrders.Controller.SelectedRecords[0].RecordIndex;
  sPONum := VarToStr(tvPurchaseOrders.DataController.GetValue(iRecordID, tvPurchaseOrdersPONum.Index));
  sJobID := VarToStr(tvPurchaseOrders.DataController.GetValue(iRecordID, tvPurchaseOrdersJobID.Index));
  sProductLineID := VarToStr(tvPurchaseOrders.DataController.GetValue(iRecordID, tvPurchaseOrdersProductLineID.Index));

  frmProductPurchaseOrders := TfrmProductPurchaseOrders.Create(self);
  try
    frmProductPurchaseOrders.JobID := StrToIntDef(sJobID,0);
    frmProductPurchaseOrders.ProductLineID := StrToIntDef(sProductLineID,0);
    frmProductPurchaseOrders.UserID := gasBinder.UserID;
    frmProductPurchaseOrders.Operations := True;
    frmProductPurchaseOrders.ShowModal;
  finally
    frmProductPurchaseOrders.Release;
    qryJobSchedule.Close;
    qryJobSchedule.Open;
    btnExpandAll.Click;

    TcxGridDBTableView(grdAppliance.ActiveView).DataController.DataSet.BookMark := FBookMark;
    tvPurchaseOrders.DataController.Search.Locate(tvPurchaseOrdersPONum.Index, sPONum);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmApplianceTracking.MenuItem8Click(Sender: TObject);
var
  frmProductWorkOrders: TfrmProductWorkOrders;
  iRecordID : integer;
  sWONum, sJobID, sProductLineID: String;
  FBookMark : TBookmark;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  FBookMark := TcxGridDBTableView(grdAppliance.ActiveView).DataController.DataSet.BookMark;
  iRecordID := tvPOSchedule.Controller.SelectedRecords[0].RecordIndex;
  sWONum := VarToStr(tvPOSchedule.DataController.GetValue(iRecordID, tvPOScheduleWOID.Index));
  sJobID := VarToStr(tvPOSchedule.DataController.GetValue(iRecordID, tvPOScheduleJobID.Index));
  sProductLineID := VarToStr(tvPOSchedule.DataController.GetValue(iRecordID, tvPOScheduleProductLineID.Index));

  frmProductWorkOrders := TfrmProductWorkOrders.Create(self);
  try
    frmProductWorkOrders.JobID := StrToIntDef(sJobID,0);
    frmProductWorkOrders.ProductLineID := StrToIntDef(sProductLineID,0);
    frmProductWorkOrders.UserID := gasBinder.UserID;
    frmProductWorkOrders.Operations := True;
    frmProductWorkOrders.ShowModal;
  finally
    frmProductWorkOrders.Release;
    qryJobSchedule.Close;
    qryJobSchedule.Open;
    btnExpandAll.Click;

    TcxGridDBTableView(grdAppliance.ActiveView).DataController.DataSet.BookMark := FBookMark;
    tvPOSchedule.DataController.Search.Locate(tvPOScheduleWOID.Index, sWONum);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmApplianceTracking.PDSCostReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmAppliancePOReport.exe');
end;

procedure TfrmApplianceTracking.POSearch(const aSearch: String);
var
  FPOID, FPONumMain, FJobID, FSearchProductLineID: Integer;
  frmProductPurchaseOrderDEF: TfrmProductPurchaseOrderDEF;
begin
  Screen.Cursor := crSQLWait;
  if FindOperationsPO(edtPOSearch.Text, FPOID, FPONumMain, FJobID, FSearchProductLineID) then
  begin
    frmProductPurchaseOrderDEF := TfrmProductPurchaseOrderDEF.Create(Self);
    try
      frmProductPurchaseOrderDEF.PONum := FPOID;
      frmProductPurchaseOrderDEF.PONumMain := FPONumMain;
      frmProductPurchaseOrderDEF.JobID := FJobID;
      frmProductPurchaseOrderDEF.UserID := gasBinder.UserID;
      frmProductPurchaseOrderDEF.ProductLineID := FSearchProductLineID;
      frmProductPurchaseOrderDEF.Operations := True;
      frmProductPurchaseOrderDEF.ShowInput := True;
      frmProductPurchaseOrderDEF.ShowModal;
    finally
      frmProductPurchaseOrderDEF.Release;
    end;
  end;
  Screen.Cursor := crDefault;
  btnRefreshGrid.Click;
end;

procedure TfrmApplianceTracking.PriceSchedule1Click(Sender: TObject);
var
  frmAppliancePriceSchedule: TfrmAppliancePriceSchedule;
begin
  inherited;
  frmAppliancePriceSchedule := TfrmAppliancePriceSchedule.Create(self);
  try
    frmAppliancePriceSchedule.UserID := gasBinder.UserID;
    frmAppliancePriceSchedule.ShowModal;
  finally
    frmAppliancePriceSchedule.Release;
  end;
end;

procedure TfrmApplianceTracking.SalesMeasureIssues1Click(Sender: TObject);
var
  iRecordID, iJobID, iProductID, iProductLineID : Integer;
  frmProductMeasureIssuesDEF: TfrmProductMeasureIssuesDEF;
begin
  inherited;
  if tvJobSchedule.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crSQLWait;
  iRecordID := tvJobSchedule.Controller.SelectedRecords[0].RecordIndex;
  iJobID := StrToIntDef(VarToStr(tvJobSchedule.DataController.GetValue(iRecordID, tvJobScheduleID.Index)),0);
  iProductID := StrToIntDef(VarToStr(tvJobSchedule.DataController.GetValue(iRecordID, tvJobScheduleProductID.Index)),0);
  iProductLineID := StrToIntDef(VarToStr(tvJobSchedule.DataController.GetValue(iRecordID, tvJobScheduleProductLineID.Index)),0);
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

function TfrmApplianceTracking.SalesRep(const aUserID: String): String;
begin
  Result := '';
  qrySalesRep.Close;
  qrySalesRep.ParamByName('UserID').Value := aUserID;
  qrySalesRep.Open;
  if qrySalesRep.RecordCount = 1 then
    Result := qrySalesRep.FieldByName('SalesRep').AsString;

  if Result = 'PT' then Result := '';
  qrySalesRep.Close;
end;

procedure TfrmApplianceTracking.ShowPOs1Click(Sender: TObject);
var
  frmProductPurchaseOrders: TfrmProductPurchaseOrders;
  iRecordID : integer;
  sJobID, sProductLineID: String;
  FBookMark : TBookmark;
begin
  inherited;
  if tvJobSchedule.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crHourGlass;

  FBookMark := TcxGridDBTableView(grdAppliance.ActiveView).DataController.DataSet.BookMark;
  iRecordID := tvJobSchedule.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvJobSchedule.DataController.GetValue(iRecordID, tvJobScheduleID.Index));
  sProductLineID := VarToStr(tvJobSchedule.DataController.GetValue(iRecordID, tvJobScheduleProductLineID.Index));

  frmProductPurchaseOrders := TfrmProductPurchaseOrders.Create(Self);
  try
    frmProductPurchaseOrders.JobID := StrToIntDef(sJobID,0);
    frmProductPurchaseOrders.ProductLineID := StrToIntDef(sProductLineID,0);
    frmProductPurchaseOrders.UserID := gasBinder.UserID;
    frmProductPurchaseOrders.Operations := True;
    frmProductPurchaseOrders.ShowModal;
  finally
    frmProductPurchaseOrders.Release;
    qryJobSchedule.Close;
    qryJobSchedule.Open;
    btnExpandAll.Click;

    TcxGridDBTableView(grdAppliance.ActiveView).DataController.DataSet.BookMark := FBookMark;
    tvJobSchedule.DataController.Search.Locate(tvJobScheduleID.Index, sJobID);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmApplianceTracking.ShowWO1Click(Sender: TObject);
var
  frmProductWorkOrders: TfrmProductWorkOrders;
  iRecordID : integer;
  sWONum, sJobID, sProductLineID: String;
  FBookMark : TBookmark;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  FBookMark := TcxGridDBTableView(grdAppliance.ActiveView).DataController.DataSet.BookMark;
  iRecordID := tvPurchaseOrders.Controller.SelectedRecords[0].RecordIndex;
  sWONum := VarToStr(tvPurchaseOrders.DataController.GetValue(iRecordID, tvPurchaseOrdersWOID.Index));
  sJobID := VarToStr(tvPurchaseOrders.DataController.GetValue(iRecordID, tvPurchaseOrdersJobID.Index));
  sProductLineID := VarToStr(tvPurchaseOrders.DataController.GetValue(iRecordID, tvPurchaseOrdersProductLineID.Index));

  frmProductWorkOrders := TfrmProductWorkOrders.Create(self);
  try
    frmProductWorkOrders.JobID := StrToIntDef(sJobID,0);
    frmProductWorkOrders.ProductLineID := StrToIntDef(sProductLineID,0);
    frmProductWorkOrders.UserID := gasBinder.UserID;
    frmProductWorkOrders.Operations := True;
    frmProductWorkOrders.ShowModal;
  finally
    frmProductWorkOrders.Release;
    qryJobSchedule.Close;
    qryJobSchedule.Open;
    btnExpandAll.Click;

    TcxGridDBTableView(grdAppliance.ActiveView).DataController.DataSet.BookMark := FBookMark;
    tvPurchaseOrders.DataController.Search.Locate(tvPurchaseOrdersWOID.Index, sWONum);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmApplianceTracking.ShowWOs1Click(Sender: TObject);
var
  frmProductWorkOrders: TfrmProductWorkOrders;
  iRecordID, FJobID, FProductLineID: integer;
begin
  inherited;

  Screen.Cursor := crHourglass;
  iRecordID := tvJobSchedule.Controller.SelectedRecords[0].RecordIndex;
  FJobID := StrToIntDef(VarToStr(tvJobSchedule.DataController.GetValue(iRecordID, tvJobScheduleID.Index)),0);
  FProductLineID := StrToIntDef(VarToStr(tvJobSchedule.DataController.GetValue(iRecordID, tvJobScheduleProductLineID.Index)),0);

  frmProductWorkOrders := TfrmProductWorkOrders.Create(Self);
  try
    frmProductWorkOrders.JobID := FJobID;
    frmProductWorkOrders.ProductLineID := FProductLineID;
    frmProductWorkOrders.UserID := gasBinder.UserID;
    frmProductWorkOrders.AccountManager := False;
    frmProductWorkOrders.Operations := True;
    frmProductWorkOrders.ShowModal;
  finally
    frmProductWorkOrders.Release;
  end;
  Screen.Cursor := crDefault;
end;

function TfrmApplianceTracking.StartMonthOfQuarter(
  const ADate: TDateTime): Integer;
var
  iMonth: Integer;
begin
  Result := -1;
  iMonth := dxGetDateElement(ADate, demonth);
  if (iMonth >= 1) and (iMonth <= 3 ) then Result := 1
  else
    if (iMonth >= 4) and (iMonth <= 6) then Result := 4
  else
    if (iMonth >= 7) and (iMonth <= 9) then Result := 7
  else
    if (iMonth >= 10) and (iMonth <= 12) then Result := 10
end;

procedure TfrmApplianceTracking.ApplianceActivityReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmApplianceActivityReport.exe');
end;

procedure TfrmApplianceTracking.ApplianceOverviewReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmApplianceOverviewReport.exe');
end;

procedure TfrmApplianceTracking.AppliancePLReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmAppliancePLReport.exe');
end;

procedure TfrmApplianceTracking.ApplianceProviderandBrands1Click(
  Sender: TObject);
begin
  inherited;
  LaunchReports('gmApplianceProviderandBrands.exe');
end;

procedure TfrmApplianceTracking.ApplianceShipReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmApplianceMarginReport.exe');
end;

procedure TfrmApplianceTracking.BidsFollowupReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmApplianceFollowUpReport.exe');
end;

procedure TfrmApplianceTracking.btnAddNewClick(Sender: TObject);
begin
  inherited;
   try
  if frmApplianceJobSelect = nil then
    Application.CreateForm(TfrmApplianceJobSelect, frmApplianceJobSelect);
    frmApplianceJobSelect.ShowModal;
  finally
    FreeAndNil(frmApplianceJobSelect);
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmApplianceTracking.btnExporttoExcelClick(Sender: TObject);
begin
  inherited;
  SaveDialog1.Filter := 'Excel Files (*.xls)|*.XLS';
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdAppliance, False, True, True, 'xls');
  end;
end;

procedure TfrmApplianceTracking.edtJobSearchKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then
  begin
    if (Length(edtJobSearch.Text) > 0) then JobSearch(edtJobSearch.Text);
  end;
end;

procedure TfrmApplianceTracking.edtPOSearchKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then
  begin
    if (Length(edtPOSearch.Text) > 0) then POSearch(edtPOSearch.Text);
  end;
end;

procedure TfrmApplianceTracking.edtWOSearchKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then
  begin
    if (Length(edtWOSearch.Text) > 0) then WOSearch(edtWOSearch.Text);
  end;
end;

function TfrmApplianceTracking.EndDateOfQuarter(ADate: TDateTime;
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

procedure TfrmApplianceTracking.ExecuteApp(sAppName, sPath: String);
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

end.
