unit ufrmAccounting;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxGridLevel, cxClasses, cxControls, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  PCTExpandAll, PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint,
  PCTResetGrid, PCTRefreshButton, ToolWin, cxTextEdit, cxCalendar,
  cxCurrencyEdit, cxGridCustomPopupMenu, cxGridPopupMenu, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPScxCommon,
  cxPC, cxHyperLinkEdit, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, System.UITypes,
  dxScrollbarAnnotations, Data.Win.ADODB, cxImageComboBox, StrUtils,
  DateUtils, dxBarBuiltInMenu, dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, cxMemo,
  System.ImageList, Vcl.ImgList, cxImageList, cxVariants, cxDateUtils,
  System.Types, cxBlobEdit, Vcl.StdCtrls, dxPScxDBEditorLnks, dxPSTextLnk,
  dxUIAClasses, cxCheckBox, cxGridExportLink, Winapi.ShellAPI, JvCreateProcess,
  cxButtons, Datasnap.Provider, Datasnap.DBClient, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.Actions, Vcl.ActnList,
  udmAccounting;

type
  TfrmAccounting = class(TPCTSecureForm)
    tvInProcess: TcxGridDBTableView;
    grdAccounting: TcxGrid;
    tvInProcessctJobID: TcxGridDBColumn;
    tvInProcessJobNum: TcxGridDBColumn;
    tvInProcessPart: TcxGridDBColumn;
    tvInProcessSales_Class: TcxGridDBColumn;
    tvInProcessContractor: TcxGridDBColumn;
    tvInProcessJob_Name: TcxGridDBColumn;
    tvInProcessJob_Location: TcxGridDBColumn;
    tvInProcessSales_Initial: TcxGridDBColumn;
    tvInProcessFinalized_Sales: TcxGridDBColumn;
    tvInProcessFinalized_Sales_Amount: TcxGridDBColumn;
    tvInProcessLF_Size_Final: TcxGridDBColumn;
    tvInProcessFinish_Type: TcxGridDBColumn;
    tvInProcessInstall: TcxGridDBColumn;
    tvInProcessPercent_Complete_Of_Job: TcxGridDBColumn;
    tvInProcessCommitted_Delivery_Date: TcxGridDBColumn;
    tvInProcessPlanned_Shipped_Date: TcxGridDBColumn;
    tvInProcessPlanned_Install_Date: TcxGridDBColumn;
    tvInProcessShipped: TcxGridDBColumn;
    tvInProcessDeposit_Received: TcxGridDBColumn;
    tvInProcessFinal_Invoice: TcxGridDBColumn;
    tvInProcessClosed_By_Payment: TcxGridDBColumn;
    tvInProcessDelivery_Comments: TcxGridDBColumn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    tvInProcessApproved_Sales: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    tvInProcessSales_Amount: TcxGridDBColumn;
    tvInProcessLF_Size: TcxGridDBColumn;
    tvInProcessBidSubmitted: TcxGridDBColumn;
    tvInProcessBidAmount: TcxGridDBColumn;
    tvInProcessLFBid: TcxGridDBColumn;
    tvInProcessPreBill_Sent: TcxGridDBColumn;
    tvInProcessBuyer: TcxGridDBColumn;
    lvInProcess: TcxGridLevel;
    tvPreBill: TcxGridDBTableView;
    tvPreBillctJobID: TcxGridDBColumn;
    tvPreBillJobNum: TcxGridDBColumn;
    tvPreBillPart: TcxGridDBColumn;
    tvPreBillSales_Class: TcxGridDBColumn;
    tvPreBillContractor: TcxGridDBColumn;
    tvPreBillJob_Name: TcxGridDBColumn;
    tvPreBillJob_Location: TcxGridDBColumn;
    tvPreBillSales_Initial: TcxGridDBColumn;
    tvPreBillFinalized_Sales: TcxGridDBColumn;
    tvPreBillFinalized_Sales_Amount: TcxGridDBColumn;
    tvPreBillLF_Size_Final: TcxGridDBColumn;
    tvPreBillFinish_Type: TcxGridDBColumn;
    tvPreBillInstall: TcxGridDBColumn;
    tvPreBillPercent_Complete_Of_Job: TcxGridDBColumn;
    tvPreBillCommitted_Delivery_Date: TcxGridDBColumn;
    tvPreBillPlanned_Shipped_Date: TcxGridDBColumn;
    tvPreBillPlanned_Install_Date: TcxGridDBColumn;
    tvPreBillShipped: TcxGridDBColumn;
    tvPreBillDeposit_Received: TcxGridDBColumn;
    tvPreBillFinal_Invoice: TcxGridDBColumn;
    tvPreBillClosed_By_Payment: TcxGridDBColumn;
    tvPreBillExpr3: TcxGridDBColumn;
    tvPreBillProjectSuper: TcxGridDBColumn;
    tvPreBillOfficePhone: TcxGridDBColumn;
    tvPreBillCellPhone: TcxGridDBColumn;
    tvPreBillApproved_Sales: TcxGridDBColumn;
    tvPreBillSales_Amount: TcxGridDBColumn;
    tvPreBillLF_Size: TcxGridDBColumn;
    tvPreBillBidSubmitted: TcxGridDBColumn;
    tvPreBillBidAmount: TcxGridDBColumn;
    tvPreBillLFBid: TcxGridDBColumn;
    tvPreBillBuyer: TcxGridDBColumn;
    tvPreBillPreBill_Sent: TcxGridDBColumn;
    tvPreLien: TcxGridDBTableView;
    tvPreLienctJobID: TcxGridDBColumn;
    tvPreLienJobNum: TcxGridDBColumn;
    tvPreLienPart: TcxGridDBColumn;
    tvPreLienSales_Class: TcxGridDBColumn;
    tvPreLienContractor: TcxGridDBColumn;
    tvPreLienJob_Name: TcxGridDBColumn;
    tvPreLienJob_Location: TcxGridDBColumn;
    tvPreLienSales_Initial: TcxGridDBColumn;
    tvPreLienFinalized_Sales: TcxGridDBColumn;
    tvPreLienFinalized_Sales_Amount: TcxGridDBColumn;
    tvPreLienLF_Size_Final: TcxGridDBColumn;
    tvPreLienFinish_Type: TcxGridDBColumn;
    tvPreLienInstall: TcxGridDBColumn;
    tvPreLienPercent_Complete_Of_Job: TcxGridDBColumn;
    tvPreLienCommitted_Delivery_Date: TcxGridDBColumn;
    tvPreLienPlanned_Shipped_Date: TcxGridDBColumn;
    tvPreLienPlanned_Install_Date: TcxGridDBColumn;
    tvPreLienShipped: TcxGridDBColumn;
    tvPreLienDeposit_Received: TcxGridDBColumn;
    tvPreLienFinal_Invoice: TcxGridDBColumn;
    tvPreLienClosed_By_Payment: TcxGridDBColumn;
    tvPreLienExpr3: TcxGridDBColumn;
    tvPreLienProjectSuper: TcxGridDBColumn;
    tvPreLienOfficePhone: TcxGridDBColumn;
    tvPreLienCellPhone: TcxGridDBColumn;
    tvPreLienApproved_Sales: TcxGridDBColumn;
    tvPreLienSales_Amount: TcxGridDBColumn;
    tvPreLienLF_Size: TcxGridDBColumn;
    tvPreLienBidSubmitted: TcxGridDBColumn;
    tvPreLienBidAmount: TcxGridDBColumn;
    tvPreLienLFBid: TcxGridDBColumn;
    tvPreLienBuyer: TcxGridDBColumn;
    tvPreLienPreLien_Sent: TcxGridDBColumn;
    tvPreLienPreBill_Sent: TcxGridDBColumn;
    tvInProcessAcctng_Next_Followup: TcxGridDBColumn;
    tvPreBillAcctng_Next_Followup: TcxGridDBColumn;
    tvPreLienAcctng_Next_Followup: TcxGridDBColumn;
    tvInCollections: TcxGridDBTableView;
    tvInCollectionsctJobID: TcxGridDBColumn;
    tvInCollectionsJobNum: TcxGridDBColumn;
    tvInCollectionsPart: TcxGridDBColumn;
    tvInCollectionsSales_Class: TcxGridDBColumn;
    tvInCollectionsContractor: TcxGridDBColumn;
    tvInCollectionsJob_Name: TcxGridDBColumn;
    tvInCollectionsJob_Location: TcxGridDBColumn;
    tvInCollectionsSales_Initial: TcxGridDBColumn;
    tvInCollectionsFinalized_Sales: TcxGridDBColumn;
    tvInCollectionsFinalized_Sales_Amount: TcxGridDBColumn;
    tvInCollectionsLF_Size_Final: TcxGridDBColumn;
    tvInCollectionsFinish_Type: TcxGridDBColumn;
    tvInCollectionsInstall: TcxGridDBColumn;
    tvInCollectionsPercent_Complete_Of_Job: TcxGridDBColumn;
    tvInCollectionsCommitted_Delivery_Date: TcxGridDBColumn;
    tvInCollectionsPlanned_Shipped_Date: TcxGridDBColumn;
    tvInCollectionsPlanned_Install_Date: TcxGridDBColumn;
    tvInCollectionsShipped: TcxGridDBColumn;
    tvInCollectionsDeposit_Received: TcxGridDBColumn;
    tvInCollectionsFinal_Invoice: TcxGridDBColumn;
    tvInCollectionsClosed_By_Payment: TcxGridDBColumn;
    tvInCollectionsExpr3: TcxGridDBColumn;
    tvInCollectionsProjectSuper: TcxGridDBColumn;
    tvInCollectionsOfficePhone: TcxGridDBColumn;
    tvInCollectionsCellPhone: TcxGridDBColumn;
    tvInCollectionsApproved_Sales: TcxGridDBColumn;
    tvInCollectionsSales_Amount: TcxGridDBColumn;
    tvInCollectionsLF_Size: TcxGridDBColumn;
    tvInCollectionsBidSubmitted: TcxGridDBColumn;
    tvInCollectionsBidAmount: TcxGridDBColumn;
    tvInCollectionsLFBid: TcxGridDBColumn;
    tvInCollectionsBuyer: TcxGridDBColumn;
    tvInCollectionsPreLien_Sent: TcxGridDBColumn;
    tvInCollectionsPreBill_Sent: TcxGridDBColumn;
    tvInCollectionsAcctng_Next_Followup: TcxGridDBColumn;
    tvInCollectionsIn_Collections: TcxGridDBColumn;
    tvInProcessDeposit_Invoiced: TcxGridDBColumn;
    tvInProcessPreLien_Sent: TcxGridDBColumn;
    tvInProcessIn_Collections: TcxGridDBColumn;
    tvPreBillDeposit_Invoiced: TcxGridDBColumn;
    tvPreLienDeposit_Invoiced: TcxGridDBColumn;
    tvInCollectionsDeposit_Invoiced: TcxGridDBColumn;
    tvInProcessDesign_Deposit_Received: TcxGridDBColumn;
    tvInProcessComments: TcxGridDBColumn;
    tvInProcessInstallComments: TcxGridDBColumn;
    tvPCTWO: TcxGridDBTableView;
    tvPCTWOjobnum: TcxGridDBColumn;
    tvPCTWOpart: TcxGridDBColumn;
    tvPCTWOwonum: TcxGridDBColumn;
    tvPCTWOwocomments: TcxGridDBColumn;
    tvPCTWOwoclass: TcxGridDBColumn;
    tvPCTWOwoFinalizedDate: TcxGridDBColumn;
    tvPCTWOwoFinalizedAmount: TcxGridDBColumn;
    tvPCTWOwoPaymentReceived: TcxGridDBColumn;
    tvPCTWOwoapptdate: TcxGridDBColumn;
    tvPCTWOContractor: TcxGridDBColumn;
    tvPCTWOwoLinktoPDF: TcxGridDBColumn;
    tvPCTWOStage_5_Complete_DT: TcxGridDBColumn;
    tvPCTWOwoRegion: TcxGridDBColumn;
    tvPCTWOwoInvoiceDate: TcxGridDBColumn;
    tvInProcesstr_CKatDel: TcxGridDBColumn;
    tvPCTWOPONumber: TcxGridDBColumn;
    tvPCTWOInvNumber: TcxGridDBColumn;
    tvPCTWOBuilderCost: TcxGridDBColumn;
    tvPCTWOpd_LinkToBuilderPO: TcxGridDBColumn;
    tvInProcessdesign_deposit_Amount: TcxGridDBColumn;
    tvInProcessdeposit_Amount: TcxGridDBColumn;
    tvInProcesslost_sales_Date: TcxGridDBColumn;
    qryInProcess: TADODataSet;
    qryPreBill: TADODataSet;
    qryPreLien: TADODataSet;
    qryInCollections: TADODataSet;
    dsInProcess: TDataSource;
    dsPreBill: TDataSource;
    dsPreLien: TDataSource;
    dsInCollections: TDataSource;
    tvInProcessProductLine: TcxGridDBColumn;
    lvPreBill: TcxGridLevel;
    lvPreLien: TcxGridLevel;
    lvInCollections: TcxGridLevel;
    lvPCTWO: TcxGridLevel;
    qryPCTWO: TADOQuery;
    dsPCTWO: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    qryPreBillwithPL: TADODataSet;
    tvPreBillProductLine: TcxGridDBColumn;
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
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton4: TToolButton;
    btnSearch: TToolButton;
    ToolButton5: TToolButton;
    btnShowAllPLs: TToolButton;
    ToolButton6: TToolButton;
    tvPCTWOpdMISCComments: TcxGridDBColumn;
    tvInProcessDescription: TcxGridDBColumn;
    tvPCTWOSalesInitial: TcxGridDBColumn;
    tvPCTWOBidType: TcxGridDBColumn;
    pmPeriod: TPopupMenu;
    MenuItem1: TMenuItem;
    MenuItem2: TMenuItem;
    MenuItem3: TMenuItem;
    MenuItem4: TMenuItem;
    MenuItem5: TMenuItem;
    N2: TMenuItem;
    Clear2: TMenuItem;
    imgLstSortGlyphs: TcxImageList;
    lvPDSWO: TcxGridLevel;
    tvPDSWO: TcxGridDBTableView;
    tvPDSWOID: TcxGridDBColumn;
    tvPDSWOJobID: TcxGridDBColumn;
    tvPDSWOProductID: TcxGridDBColumn;
    tvPDSWOProductLineID: TcxGridDBColumn;
    tvPDSWOLoginBy: TcxGridDBColumn;
    tvPDSWOLoginDate: TcxGridDBColumn;
    tvPDSWOAssignedToID: TcxGridDBColumn;
    tvPDSWOTypeID: TcxGridDBColumn;
    tvPDSWOComments: TcxGridDBColumn;
    tvPDSWOCancelledBy: TcxGridDBColumn;
    tvPDSWOCancelledDate: TcxGridDBColumn;
    tvPDSWOJobNum: TcxGridDBColumn;
    tvPDSWOPart: TcxGridDBColumn;
    tvPDSWOJobName: TcxGridDBColumn;
    tvPDSWOProductDescription: TcxGridDBColumn;
    tvPDSWOStage: TcxGridDBColumn;
    tvPDSWOStageDate: TcxGridDBColumn;
    tvPDSWOProductLine: TcxGridDBColumn;
    tvPDSWOAssignedTo: TcxGridDBColumn;
    tvPDSWOWOType: TcxGridDBColumn;
    tvPDSWOContractor: TcxGridDBColumn;
    tvPDSWODescription: TcxGridDBColumn;
    tvPDSWOBillable: TcxGridDBColumn;
    tvPDSWOAmount: TcxGridDBColumn;
    tvPDSWOProcessedDate: TcxGridDBColumn;
    tvPDSWOProcessedBy: TcxGridDBColumn;
    tvPDSWOReadyToScheduleDate: TcxGridDBColumn;
    tvPDSWOReadyToScheduleBy: TcxGridDBColumn;
    tvPDSWOStartDate: TcxGridDBColumn;
    tvPDSWOCompleteDate: TcxGridDBColumn;
    tvPDSWOCompleteBy: TcxGridDBColumn;
    tvPDSWOStartBy: TcxGridDBColumn;
    tvPDSWOWOPOCount: TcxGridDBColumn;
    tvPDSWODaysInStage: TcxGridDBColumn;
    tvPDSWONextFollowUpDate: TcxGridDBColumn;
    tvPDSWOFollowUpNotes: TcxGridDBColumn;
    tvPDSWOReworkCount: TcxGridDBColumn;
    tvPDSWOLaborCost: TcxGridDBColumn;
    tvPDSWOMaterialCost: TcxGridDBColumn;
    tvPDSWOAdminCost: TcxGridDBColumn;
    tvPDSWOTotalCost: TcxGridDBColumn;
    dsPDSWO: TDataSource;
    qryPDSWO: TADODataSet;
    tvPDSWOCSRegion: TcxGridDBColumn;
    tvInProcessProductLineID: TcxGridDBColumn;
    tvPreBillProductLineID: TcxGridDBColumn;
    tvInProcessProductID: TcxGridDBColumn;
    lvPayments: TcxGridLevel;
    tvPayments: TcxGridDBTableView;
    dsPayments: TDataSource;
    tvPaymentsPaymentReceived: TcxGridDBColumn;
    tvPaymentsLoggedBy: TcxGridDBColumn;
    tvPaymentsMethod: TcxGridDBColumn;
    tvPaymentsTotalPaymentAmount: TcxGridDBColumn;
    tvPaymentsJobNum: TcxGridDBColumn;
    tvPaymentsReference: TcxGridDBColumn;
    tvPreBillPreBillStage: TcxGridDBColumn;
    tvPreBillSchedMaterialDelv: TcxGridDBColumn;
    tvPreBillSchedInstallComplete: TcxGridDBColumn;
    tvPDSWOMiscChargeAmount: TcxGridDBColumn;
    tvPDSWOMiscChargeSentBy: TcxGridDBColumn;
    tvPDSWOMiscChargeSent: TcxGridDBColumn;
    tvPDSWOPaidBy: TcxGridDBColumn;
    tvPDSWOPaidDate: TcxGridDBColumn;
    tvPDSWOBuilderPOLink: TcxGridDBColumn;
    tvPDSWOPaymentNotes: TcxGridDBColumn;
    tvPCTWOwoLinktoMiscCharges: TcxGridDBColumn;
    tvPCTWOwoLinkToApproval: TcxGridDBColumn;
    tvPCTWOMiscChargeBillMethod: TcxGridDBColumn;
    tvInProcessBillingTerms: TcxGridDBColumn;
    tvPreBillBillingTerms: TcxGridDBColumn;
    tvPreLienBillingTerms: TcxGridDBColumn;
    tvInCollectionsBillingTerms: TcxGridDBColumn;
    tvPCTWOBillingTerms: TcxGridDBColumn;
    tvPDSWOBillingTerms: TcxGridDBColumn;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    InvoiceProcesses1: TMenuItem;
    lvShipped: TcxGridLevel;
    tvShipped: TcxGridDBTableView;
    tvShippedctJobID: TcxGridDBColumn;
    tvShippedJobNum: TcxGridDBColumn;
    tvShippedPart: TcxGridDBColumn;
    tvShippedSales_Class: TcxGridDBColumn;
    tvShippedContractor: TcxGridDBColumn;
    tvShippedBuyer: TcxGridDBColumn;
    tvShippedOwner: TcxGridDBColumn;
    tvShippedJob_Name: TcxGridDBColumn;
    tvShippedJob_Location: TcxGridDBColumn;
    tvShippedSales_Initial: TcxGridDBColumn;
    tvShippedFinalized_Sales: TcxGridDBColumn;
    tvShippedFinalized_Sales_Amount: TcxGridDBColumn;
    tvShippedsite_ready_date: TcxGridDBColumn;
    tvShippedcommitted_delivery_date: TcxGridDBColumn;
    tvShippedorders: TcxGridDBColumn;
    tvShippedshipped: TcxGridDBColumn;
    tvShippedplanned_install_date: TcxGridDBColumn;
    tvShippedFinal_Invoice: TcxGridDBColumn;
    tvShippedLF_SIZE_Final: TcxGridDBColumn;
    tvShippedMiles_From_Shop: TcxGridDBColumn;
    tvShippedDaysBetween_ShippedDelivery: TcxGridDBColumn;
    qryShipped: TADODataSet;
    dsShipped: TDataSource;
    tvShippedClosed_by_payment: TcxGridDBColumn;
    tvInProcessDiscountAmount: TcxGridDBColumn;
    tvInProcessContractLessDiscount: TcxGridDBColumn;
    tvPreBillDiscountAmount: TcxGridDBColumn;
    tvPreBillContractLessDiscount: TcxGridDBColumn;
    btnExportToExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    qryReceivable: TADODataSet;
    dsReceivable: TDataSource;
    lvReceivable: TcxGridLevel;
    tvReceivable: TcxGridDBTableView;
    tvReceivableJobID: TcxGridDBColumn;
    tvReceivableJobNum: TcxGridDBColumn;
    tvReceivablePart: TcxGridDBColumn;
    tvReceivableContractorID: TcxGridDBColumn;
    tvReceivableContractor: TcxGridDBColumn;
    tvReceivableProductLine: TcxGridDBColumn;
    tvReceivableOWNER: TcxGridDBColumn;
    tvReceivableBillingTerms: TcxGridDBColumn;
    tvReceivableNetDays: TcxGridDBColumn;
    tvReceivableRetention: TcxGridDBColumn;
    tvReceivableJobName: TcxGridDBColumn;
    tvReceivableStreetName: TcxGridDBColumn;
    tvReceivableJobLocation: TcxGridDBColumn;
    tvReceivableSalesRep: TcxGridDBColumn;
    tvReceivableFinalizedAmount: TcxGridDBColumn;
    tvReceivableDiscountAmount: TcxGridDBColumn;
    tvReceivableScheduledMaterialDelivery: TcxGridDBColumn;
    tvReceivableScheduleInstallCompleteDate: TcxGridDBColumn;
    tvReceivablePreBill_Sent: TcxGridDBColumn;
    tvReceivableFinalPaymentDate: TcxGridDBColumn;
    tvReceivableContractlessDiscount: TcxGridDBColumn;
    tvReceivableJobFolderLink: TcxGridDBColumn;
    tvReceivableStage: TcxGridDBColumn;
    tvReceivableProductLineID: TcxGridDBColumn;
    tvReceivableRemainingBalance: TcxGridDBColumn;
    Reports1: TMenuItem;
    JvCreateProcess1: TJvCreateProcess;
    lvPDSShipped: TcxGridLevel;
    tvPDSShipped: TcxGridDBTableView;
    qryPDSShipped: TADODataSet;
    dsPDSShipped: TDataSource;
    tvPDSShippedKeyField: TcxGridDBColumn;
    tvPDSShippedJobID: TcxGridDBColumn;
    tvPDSShippedJobNum: TcxGridDBColumn;
    tvPDSShippedPart: TcxGridDBColumn;
    tvPDSShippedContractor: TcxGridDBColumn;
    tvPDSShippedJob_Name: TcxGridDBColumn;
    tvPDSShippedJob_Location: TcxGridDBColumn;
    tvPDSShippedPCTJobRep: TcxGridDBColumn;
    tvPDSShippedPDSJobRep: TcxGridDBColumn;
    tvPDSShippedJobFolderLink: TcxGridDBColumn;
    tvPDSShippedProductLine: TcxGridDBColumn;
    tvPDSShippedProductLineID: TcxGridDBColumn;
    tvPDSShippedInstalledDate: TcxGridDBColumn;
    tvPDSShippedFinalizedAmount: TcxGridDBColumn;
    tvPDSShippedSalesTaxAmount: TcxGridDBColumn;
    tvPDSShippedPOTotalCost: TcxGridDBColumn;
    tvPDSShippedPOProductCost: TcxGridDBColumn;
    tvPDSShippedPOInstallCost: TcxGridDBColumn;
    tvPDSShippedTotalCost: TcxGridDBColumn;
    tvPDSShippedAccruedDate: TcxGridDBColumn;
    tvPDSShippedProductID: TcxGridDBColumn;
    tvPDSShippedFinalInvoiceDate: TcxGridDBColumn;
    JobPaymentsReport1: TMenuItem;
    PaymentAllocationReport1: TMenuItem;
    tvPaymentsPaymentID: TcxGridDBColumn;
    tvPaymentsContractor: TcxGridDBColumn;
    NewRevenueReports1: TMenuItem;
    CabinetsRevenueReport1: TMenuItem;
    MiscChargeRevenueReport1: TMenuItem;
    PDSRevenueReport1: TMenuItem;
    tvReceivableCompleteInstall: TcxGridDBColumn;
    tvReceivableCompletePunchlist: TcxGridDBColumn;
    tvReceivableOpenWorkOrders: TcxGridDBColumn;
    PDSMiscChargeRevenueReport1: TMenuItem;
    tvReceivableBillingNotes: TcxGridDBColumn;
    ManufacturingRevenueReport1: TMenuItem;
    btnPayments: TcxButton;
    tvPaymentsPaymentType: TcxGridDBColumn;
    tvPaymentsAllocatedAmount: TcxGridDBColumn;
    tvPaymentsDifference: TcxGridDBColumn;
    tvPaymentsSupportDocument: TcxGridDBColumn;
    AccountsReceivableReport1: TMenuItem;
    tvPaymentsMerchantFees: TcxGridDBColumn;
    tvPaymentsAmount: TcxGridDBColumn;
    tvPaymentsAllocationChecked: TcxGridDBColumn;
    tvPaymentsSageChecked: TcxGridDBColumn;
    tvPaymentsBankChecked: TcxGridDBColumn;
    datPayments: TFDQuery;
    datPaymentsPaymentID: TIntegerField;
    datPaymentsTotalPaymentAmount: TCurrencyField;
    datPaymentsMerchantFees: TCurrencyField;
    datPaymentsPaymentReceivedDate: TSQLTimeStampField;
    datPaymentsMethodID: TIntegerField;
    datPaymentsLoggedBy: TWideStringField;
    datPaymentsPaymentMethod: TStringField;
    datPaymentsReference: TWideStringField;
    datPaymentsContractor: TWideStringField;
    datPaymentsPaymentTypeID: TIntegerField;
    datPaymentsPaymentType: TStringField;
    datPaymentsAllocatedAmount: TCurrencyField;
    datPaymentsSupportDocument: TWideStringField;
    datPaymentsAllocationChecked: TBooleanField;
    datPaymentsAllocationCheckedBy: TStringField;
    datPaymentsAllocationCheckedDate: TSQLTimeStampField;
    datPaymentsSageChecked: TBooleanField;
    datPaymentsSageCheckedBy: TStringField;
    datPaymentsSageCheckedDate: TSQLTimeStampField;
    datPaymentsBankChecked: TBooleanField;
    datPaymentsBankCheckedBy: TStringField;
    datPaymentsBankCheckedDate: TSQLTimeStampField;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    ToolButton8: TToolButton;
    ToolButton9: TToolButton;
    ToolButton10: TToolButton;
    updChecked: TFDCommand;
    datPaymentsChanged: TBooleanField;
    tvPaymentsCancelledBy: TcxGridDBColumn;
    tvPaymentsCancelledDate: TcxGridDBColumn;
    tvPaymentsCancelledReason: TcxGridDBColumn;
    datPaymentsCancelledBy: TStringField;
    datPaymentsCancelledDate: TSQLTimeStampField;
    datPaymentsCancelledReason: TStringField;
    datPaymentsScore: TIntegerField;
    tvPaymentsScore: TcxGridDBColumn;
    datPaymentsJobNum: TIntegerField;
    tvPaymentsPaymentReceivedDateIdx: TcxGridDBColumn;
    tvPCTWOJobName: TcxGridDBColumn;
    tvPCTWOProjectName: TcxGridDBColumn;
    tvPCTWOStage: TcxGridDBColumn;
    MiscChargesByShippedDate1: TMenuItem;
    datPaymentsJobID: TIntegerField;
    datPaymentsJobNumPart: TWideStringField;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvInProcessCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvInProcessDblClick(Sender: TObject);
    procedure tvPreBillDblClick(Sender: TObject);
    procedure tvPreLienDblClick(Sender: TObject);
    procedure tvPreBillPreBill_SentGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvInCollectionsDblClick(Sender: TObject);
    procedure btnSearchClick(Sender: TObject);
    procedure tvPCTWODblClick(Sender: TObject);
    procedure tvPCTWOEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPCTWOpd_LinkToBuilderPOGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvInProcessProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure grdAccountingActiveTabChanged(Sender: TcxCustomGrid;
      ALevel: TcxGridLevel);
    procedure btnShowAllPLsClick(Sender: TObject);
    procedure MenuItem1Click(Sender: TObject);
    procedure MenuItem2Click(Sender: TObject);
    procedure MenuItem3Click(Sender: TObject);
    procedure MenuItem4Click(Sender: TObject);
    procedure MenuItem5Click(Sender: TObject);
    procedure Clear2Click(Sender: TObject);
    procedure tvPCTWODataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvPCTWOCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure tvPCTWOMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure tvPDSWODblClick(Sender: TObject);
    procedure tvPDSWOEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPaymentsDblClick(Sender: TObject);
    procedure tvPaymentsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure InvoiceProcesses1Click(Sender: TObject);
    procedure btnExportToExcelClick(Sender: TObject);
    procedure tvReceivableCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvReceivableEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvReceivableDblClick(Sender: TObject);
    procedure tvPDSShippedProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvPDSShippedCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvPDSShippedEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPDSShippedCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure tvPDSShippedMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure tvPDSShippedDblClick(Sender: TObject);
    procedure JobPaymentsReport1Click(Sender: TObject);
    procedure PaymentAllocationReport1Click(Sender: TObject);
    procedure CabinetsRevenueReport1Click(Sender: TObject);
    procedure PDSRevenueReport1Click(Sender: TObject);
    procedure MiscChargeRevenueReport1Click(Sender: TObject);
    procedure PDSMiscChargeRevenueReport1Click(Sender: TObject);
    procedure ManufacturingRevenueReport1Click(Sender: TObject);
    procedure btnPaymentsClick(Sender: TObject);
    procedure tvPaymentsCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure tvPaymentsMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure AccountsReceivableReport1Click(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datPaymentsBeforePost(DataSet: TDataSet);
    procedure tvPaymentsSupportDocumentGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure MiscChargesByShippedDate1Click(Sender: TObject);
  private
    { Private declarations }
    HitColumn: Integer;
    dmAccounting : TdmAccounting;
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure GetPayments;
    procedure LaunchReports(const sFile: string);
    procedure ExecuteApp(sAppName, sPath: String);
    procedure SaveChecked;
  public
    { Public declarations }
    sJobNum : String;
    constructor Create(AOnwer: TComponent); override;
  end;

const
  // grouping constants
  cGroupByWeek    = 1;
  cGroupByMonth   = 2;
  cGroupByQuarter = 3;
  cGroupByYear    = 4;

var
  frmAccounting: TfrmAccounting;

implementation

uses
  ufrmAccountingDataEntry, ufrmAbout, uVersioning, pctuserClass,
  ufrmSearchResults, ufrmSearchAccounting, uGridOperations, //ufrmWorkorderPayPCT,
  ufrmProductWorkOrderDEF, ugasBinder, ufrmWorkorderPayPDS,
  ufrmCustomerPaymentSummary, ufrmFindJobPayments, ufrmAccountingWOBillingDEF,
  ufrmBuilderInvoiceInstructionsDEF, ufrmProgress, ufrmMfgRevenue, ufrmPayments;

{$R *.dfm}

procedure TfrmAccounting.acCancelExecute(Sender: TObject);
begin
  inherited;
  datPayments.Cancel;
  datPayments.CancelUpdates;
end;

procedure TfrmAccounting.AccountsReceivableReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmAccountsReceivableReport.exe');
end;

procedure TfrmAccounting.acSaveExecute(Sender: TObject);
begin
  inherited;
  if datPayments.State in dsEditModes then datPayments.Post;
  SaveChecked;
end;

procedure TfrmAccounting.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled :=
    datPayments.Active and ((datPayments.State in dsEditModes) or (datPayments.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmAccounting.btnExportToExcelClick(Sender: TObject);
begin
  inherited;
  SaveDialog1.Filter := 'Excel Files (*.xls)|*.XLS';
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdAccounting, False, True, True, 'xls');
    ShellExecute(Handle,'open', PChar(SaveDialog1.FileName), nil, nil, SW_SHOWNORMAL);
  end;
end;

procedure TfrmAccounting.btnPaymentsClick(Sender: TObject);
var
  frmPayments: TfrmPayments;
begin
  inherited;
  frmPayments := TfrmPayments.Create(Self);
  try
    frmPayments.PaymentID := -1;
    frmPayments.UserID := gasBinder.UserID;
    frmPayments.NewPayment := True;
    frmPayments.ShowModal;
  finally
    frmPayments.Release;
  end;
end;

procedure TfrmAccounting.btnSearchClick(Sender: TObject);
var
  frmSearchAccounting : TfrmSearchAccounting;
  frmSearchResults : TfrmSearchResults;
  sSearchValue : String;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  Toolbar1.SetFocus;

  frmSearchAccounting := TfrmSearchAccounting.Create(Self);
  try
    frmSearchAccounting.ShowModal;
    sSearchValue := frmSearchAccounting.SearchValue;
  finally
    frmSearchAccounting.Release;
  end;

  if (Length(sSearchValue) > 0) then
  begin
    frmSearchResults := TfrmSearchResults.Create(Self);
    sJobNum := sSearchValue;
    try
      frmSearchResults.dmAccounting := dmAccounting;
      frmSearchResults.JobNum := sJobNum;
      frmSearchResults.ShowModal;
    finally
      frmSearchResults.Release;
    end;
  end;

  Screen.Cursor := crDefault;
end;

procedure TfrmAccounting.btnShowAllPLsClick(Sender: TObject);
begin
  inherited;
  if not(qryPreBillwithPL.Active) then qryPreBillwithPL.Open;

  if btnShowAllPLs.Down then
  begin
    dsPreBill.DataSet := qryPreBillwithPL;
    btnShowAllPLs.Hint := 'Show Cabinets Only';
  end
  else
  begin
    dsPreBill.DataSet := qryPreBill;
    btnShowAllPLs.Hint := 'Show All Product Lines';
  end;
end;

procedure TfrmAccounting.CabinetsRevenueReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmCabinetRevenueReport.exe');
end;

procedure TfrmAccounting.Clear2Click(Sender: TObject);
var
  CurrentView: TcxGridDBTableView;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdAccounting.ActiveView);
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByYear;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
end;

constructor TfrmAccounting.Create(AOnwer: TComponent);
begin
  inherited;
  dmAccounting := TdmAccounting.Create(Self);
end;

procedure TfrmAccounting.datPaymentsBeforePost(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('Changed').AsBoolean := True;
end;

function TfrmAccounting.EndDateOfQuarter(ADate: TDateTime;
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

procedure TfrmAccounting.ExecuteApp(sAppName, sPath: String);
var
  sCommandLine, sAppName1: String;
  sCurrDir: String;
begin
  try
    AppLog.Msg := '  Enter Execute App: [' + sAppName+', '+ sPath + ']';

    with frmProgress do
    begin
      frmProgress := TfrmProgress.Create(application);
      frmProgress.lblCaption.Caption := 'Executing... ';// + ExtractFilePath(sAppName);
      frmProgress.lblStatement.Caption := '';
      frmProgress.ProgressBar.Visible := false;
      frmProgress.btnCancel.Visible := False;
      frmProgress.Update;
      AppLog.Msg := 'Executing: ' + sAppName;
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
      AppLog.Msg := '  Update required for ' + ExtractFileName(sAppName1);
      exit;
    end;
    frmProgress.Update;
    Application.ProcessMessages;
    sCommandLine := sAppName;

    with jvCreateProcess1 do
    begin
      // execute the app
      frmProgress.Update;
      Application.ProcessMessages;
      AppLog.Msg := '  Executing: ['+ sCommandLine + ']';
      Commandline  := sCommandLine;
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
    AppLog.Msg := '  EXIT ExecuteApp';
  end;  // try/except
end;

procedure TfrmAccounting.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if  datPayments.Active and ((datPayments.State in dsEditModes) or (datPayments.ChangeCount > 0)) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if (datPayments.State in dsEditModes) then datPayments.Post;
      SaveChecked;
    end
    else
      datPayments.Cancel;
    end;
end;

procedure TfrmAccounting.FormCreate(Sender: TObject);
begin
  FormRev := '1.7b';
  inherited;
  TdxVisualRefinements.Reset;
  WindowState := wsMaximized;
end;

procedure TfrmAccounting.FormShow(Sender: TObject);
var
  fci: TcxFilterCriteriaItemList;
  dtFilter: TDateTime;
begin
  inherited;
  Screen.Cursor := crSQLWait;

  with tvInProcess.DataController.Filter do
  begin
    Clear;
    tvInProcess.DataController.Filter.AddItem(Root,tvInProcessSales_Initial, foNotLike, 'PD%', 'PD%');
    tvInProcess.DataController.Filter.AddItem(Root,tvInProcesslost_sales_Date, foLike, '', 'blank');
    Active := True;
  end;

  with tvPreBill.DataController.Filter do
  begin
    Clear;
    tvPreBill.DataController.Filter.AddItem(Root,tvPreBillSales_Initial, foNotLike, 'PD%', 'PD%');
    Active := True;
  end;

  dtFilter := IncDay(Date, 21);
  with tvPreLien.DataController.Filter do
  begin
      Clear;
      tvPreLien.DataController.Filter.AddItem(Root,tvPreLienCommitted_Delivery_Date, foLess, dtFilter, DateToStr(dtFilter));
      tvPreLien.DataController.Filter.AddItem(Root,tvPreLienCommitted_Delivery_Date, foNotEqual, NULL, 'Blank');
      Active := True;
  end;

  with tvInCollections.DataController.Filter do
  begin
    Clear;
    tvInCollections.DataController.Filter.AddItem(Root,tvInCollectionsClosed_by_Payment, foEqual, NULL, 'Blank');
    Active := True;
  end;

  with tvPCTWO.DataController.Filter do
  begin
    Clear;
    Root.BoolOperatorKind := fboAND;
    fci := Root.AddItemList(fboOR);
    fci.AddItem(tvPCTWOwoPaymentReceived, foEqual, NULL, 'Blank');
    fci.AddItem(tvPCTWOwoPaymentReceived, foEqual, '1/1/1900', '1/1/1900');
    Active := True;
  end;

  tvPDSWO.DataController.Filter.BeginUpdate;
  try
    tvPDSWO.DataController.Filter.Root.Clear;
    tvPDSWO.DataController.Filter.Root.AddItem(tvPDSWOCancelledDate, foEqual,NULL ,'Not Cancelled');
    tvPDSWO.DataController.Filter.Root.AddItem(tvPDSWOPaidDate, foEqual,NULL ,'Blank');
  finally
    tvPDSWO.DataController.Filter.Active := True;
    tvPDSWO.DataController.Filter.EndUpdate;
  end;

  tvReceivable.DataController.Filter.BeginUpdate;
  try
    tvReceivable.DataController.Filter.Root.Clear;
    tvReceivable.DataController.Filter.Root.AddItem(tvReceivableStage, foNotEqual,NULL ,'No Stage');
    tvReceivable.DataController.Filter.Root.AddItem(tvReceivableFinalizedAmount,foGreater,0,'0');
  finally
    tvReceivable.DataController.Filter.Active := True;
    tvReceivable.DataController.Filter.EndUpdate;
  end;

  tvPayments.DataController.Filter.BeginUpdate;
  try
    tvPayments.DataController.Filter.Root.Clear;
    tvPayments.DataController.Filter.Root.AddItem(tvPaymentsPaymentReceived,foNotEqual,NULL ,'No Payments');
    tvPayments.DataController.Filter.Root.AddItem(tvPaymentsCancelledDate,foEqual,NULL ,'Not Cancelled');
  finally
    tvPayments.DataController.Filter.Active := True;
    tvPayments.DataController.Filter.EndUpdate;
  end;

  if not(qryInProcess.Active) then qryInProcess.Open;

  SaveGridToRegistry(tvInProcess);
  SaveGridToRegistry(tvReceivable);
  SaveGridToRegistry(tvPreBill);
  SaveGridToRegistry(tvPreLien);
  SaveGridToRegistry(tvInCollections);
  SaveGridToRegistry(tvPCTWO);
  SaveGridToRegistry(tvPDSWO);
  SaveGridToRegistry(tvPDSShipped);
  SaveGridToRegistry(tvShipped);
  SaveGridToRegistry(tvPayments);

  Screen.Cursor := crDefault;
end;

function TfrmAccounting.GetDateQuarterValue(ADate: TDateTime): String;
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

procedure TfrmAccounting.GetPayments;
begin
//  qryPayments.Close;
//  qryPayments.Open;
  datPayments.Close;
  datPayments.Open;
end;

procedure TfrmAccounting.grdAccountingActiveTabChanged(Sender: TcxCustomGrid;
  ALevel: TcxGridLevel);
begin
  inherited;
  var StartTime := Now;
  Screen.Cursor := crSQLWait;
  btnShowAllPLs.Enabled := False;
  if ALevel = lvInProcess then
  begin
    if not(qryInProcess.Active) then qryInProcess.Open;
  end
  else
  if ALevel = lvShipped then
  begin
    if not(qryShipped.Active) then qryShipped.Open;
  end
  else
  if ALevel = lvPreBill then
  begin
    if not(qryPreBill.Active) then qryPreBill.Open;
    btnShowAllPLs.Enabled := True;
  end
  else
  if ALevel = lvPreLien then
  begin
    if not(qryPreLien.Active) then qryPreLien.Open;
  end
  else
  if ALevel = lvPDSShipped then
  begin
    if not(qryPDSShipped.Active) then
    begin
      qryPDSShipped.Close;
      qryPDSShipped.Parameters.ParamByName('StartDate').Value := StartOfTheYear(Now);
      qryPDSShipped.Parameters.ParamByName('EndDate').Value := EndOfTheYear(Now);
      qryPDSShipped.Open;
    end;
  end
  else
  if ALevel = lvInCollections then
  begin
    if not(qryPreLien.Active) then qryPreLien.Open;
  end
  else
  if ALevel = lvPCTWO then
  begin
    if not(qryPCTWO.Active) then qryPCTWO.Open;
  end
  else
  if ALevel = lvPDSWO then
  begin
    if not(qryPDSWO.Active) then qryPDSWO.Open;
    tvPDSWO.DataController.Groups.FullExpand;
  end
  else
  if ALevel = lvPayments then
  begin
    if not(datPayments.Active) then datPayments.Open;
    tvPayments.DataController.Groups.FullExpand;
  end
  else
  if ALevel = lvReceivable then
  begin
    if not(qryReceivable.Active) then qryReceivable.Open;
  end;
  var TotalTime:= SecondsBetween(StartTime, Now);
  Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');

 Screen.Cursor := crDefault;
end;

procedure TfrmAccounting.InvoiceProcesses1Click(Sender: TObject);
var
  frmBuilderInvoiceInstructionsDEF: TfrmBuilderInvoiceInstructionsDEF;
begin
  inherited;
  frmBuilderInvoiceInstructionsDEF := TfrmBuilderInvoiceInstructionsDEF.Create(Self);
  try
    frmBuilderInvoiceInstructionsDEF.UserID := gasBinder.UserID;
    frmBuilderInvoiceInstructionsDEF.dmAccounting := dmAccounting;
    frmBuilderInvoiceInstructionsDEF.ShowModal;
  finally
    frmBuilderInvoiceInstructionsDEF.Release;
  end;
end;

procedure TfrmAccounting.JobPaymentsReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmJobPaymentsReport.exe');
end;

procedure TfrmAccounting.LaunchReports(const sFile: string);
begin
  Screen.Cursor := crHourGlass;
  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True',
     ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

procedure TfrmAccounting.ManufacturingRevenueReport1Click(Sender: TObject);
var
  frmMfgRevenue: TfrmMfgRevenue;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  frmMfgRevenue := TfrmMfgRevenue.Create(Application);
  try
    frmMfgRevenue.Show;
  finally
   // frmMfgRevenue.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmAccounting.MenuItem1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdAccounting.ActiveView);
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

procedure TfrmAccounting.MenuItem2Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdAccounting.ActiveView);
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

procedure TfrmAccounting.MenuItem3Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdAccounting.ActiveView);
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

procedure TfrmAccounting.MenuItem4Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdAccounting.ActiveView);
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

procedure TfrmAccounting.MenuItem5Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdAccounting.ActiveView);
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

procedure TfrmAccounting.MiscChargeRevenueReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmCabinetMiscChargeRevenueReport.exe');
end;

procedure TfrmAccounting.MiscChargesByShippedDate1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmCabinetMiscChargeRevenueShippedReport.exe');
end;

procedure TfrmAccounting.PaymentAllocationReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmPaymentAllocationReport.exe');
end;

procedure TfrmAccounting.PDSMiscChargeRevenueReport1Click(Sender: TObject);
begin
  inherited;
    LaunchReports('gmPDSMiscChargeRevenueReport.exe');
end;

procedure TfrmAccounting.PDSRevenueReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmPDSRevenueReport.exe');
end;

procedure TfrmAccounting.SaveChecked;
begin
  Screen.Cursor := crSQLWait;
  datPayments.DisableControls;
  datPayments.Filtered := True;
  datPayments.First;
  while not datPayments.eof do
  begin
    updChecked.ParamByName('PaymentID').AsInteger := datPayments.FieldByName('PaymentID').AsInteger;
    updChecked.ParamByName('UserID').AsString := gasBinder.UserID;
    updChecked.ParamByName('AllocationChecked').AsBoolean := datPayments.FieldByName('AllocationChecked').AsBoolean;
    updChecked.ParamByName('SageChecked').AsBoolean := datPayments.FieldByName('SageChecked').AsBoolean;
    updChecked.ParamByName('BankChecked').AsBoolean := datPayments.FieldByName('BankChecked').AsBoolean;
    updChecked.Execute();
    datPayments.Next;
  end;
  datPayments.EnableControls;
  datPayments.Filtered := False;
  GetPayments;
  tvPayments.DataController.Groups.FullExpand;
  Screen.Cursor := crDefault;
end;

function TfrmAccounting.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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

procedure TfrmAccounting.tvInProcessCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmAccounting.tvInProcessDblClick(Sender: TObject);
var
  iRecordID : Integer;
  sJobID, sProductID, sProductLineID: String;
  frmAccountingDataEntry: TfrmAccountingDataEntry;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  if not ((pctuser.GroupID = 34) or (pctuser.SecLvl = 111)) then exit;

  iRecordID := tvInProcess.Controller.SelectedRecords[0].RecordIndex;
  sJobID := tvInProcess.DataController.GetValue(iRecordID, tvInProcessctJobID.Index);
  sProductID := tvInProcess.DataController.GetValue(iRecordID, tvInProcessProductID.Index);
  sProductLineID := tvInProcess.DataController.GetValue(iRecordID, tvInProcessProductLineID.Index);

  frmAccountingDataEntry := TfrmAccountingDataEntry.Create(self);
  try
    frmAccountingDataEntry.JobID := StrToIntDef(sJobID,-1);
    frmAccountingDataEntry.ProductID := StrToIntDef(sProductID,-1);
    frmAccountingDataEntry.ProductLineID := StrToIntDef(sProductLineID,-1);
    frmAccountingDataEntry.UserID := gasBinder.UserID;
    frmAccountingDataEntry.dmAccounting := dmAccounting;
    frmAccountingDataEntry.ShowModal;
  finally
    frmAccountingDataEntry.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmAccounting.tvInProcessProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := VarToStr((ARecord.Values[AItem.Index]));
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

procedure TfrmAccounting.tvInCollectionsDblClick(Sender: TObject);
var
  iRecordID : Integer;
  sJobID: String;
  frmAccountingDataEntry: TfrmAccountingDataEntry;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  if not ((pctuser.GroupID = 34) or (pctuser.SecLvl = 111)) then exit;

  iRecordID := tvInCollections.Controller.SelectedRecords[0].RecordIndex;
  sJobID := tvInCollections.DataController.GetValue(iRecordID, tvInCollectionsctJobID.Index);
  frmAccountingDataEntry := TfrmAccountingDataEntry.Create(Self);

  try
    frmAccountingDataEntry.edDepositReceived.Enabled := False;
    frmAccountingDataEntry.edPreLienSent.Enabled     := False;
    frmAccountingDataEntry.edFinalInvoice.Enabled    := False;
    frmAccountingDataEntry.edPreBillSent.Enabled     := False;
    frmAccountingDataEntry.JobID := StrToIntDef(sJobID, 0);
    frmAccountingDataEntry.ProductLineID := 1;
    frmAccountingDataEntry.dmAccounting := dmAccounting;
    frmAccountingDataEntry.ShowModal;
  finally
    frmAccountingDataEntry.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmAccounting.tvPreBillDblClick(Sender: TObject);
var
  iRecordID : Integer;
  sJobID, sProductLineID: String;
  frmAccountingDataEntry: TfrmAccountingDataEntry;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  if not ((pctuser.GroupID = 34) or (pctuser.SecLvl = 111)) then exit;
  iRecordID := tvPreBill.Controller.SelectedRecords[0].RecordIndex;
  sJobID := tvPreBill.DataController.GetValue(iRecordID, tvPreBillctJobID.Index);
  sProductLineID := tvPreBill.DataController.GetValue(iRecordID, tvPreBillProductLineID.Index);

  frmAccountingDataEntry := TfrmAccountingDataEntry.Create(Self);
  try
    frmAccountingDataEntry.edDepositReceived.enabled := False;
    frmAccountingDataEntry.edPreLienSent.enabled     := False;
    frmAccountingDataEntry.edFinalInvoice.enabled    := False;
    frmAccountingDataEntry.edClosedByPayment.enabled := False;
    frmAccountingDataEntry.JobID := StrToIntDef(sJobID, 0);
    frmAccountingDataEntry.ProductLineID := StrToIntDef(sProductLineID,0);
    frmAccountingDataEntry.dmAccounting := dmAccounting;
    frmAccountingDataEntry.ShowModal;
  finally
    frmAccountingDataEntry.Release;
    btnRefreshGrid.Click;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmAccounting.tvPreBillPreBill_SentGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText = '1/1/1900' then
  AText := 'NA';
end;

procedure TfrmAccounting.tvPreLienDblClick(Sender: TObject);
var
  iRecordID: Integer;
  sJobID: String;
  frmAccountingDataEntry: TfrmAccountingDataEntry;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  if not ((pctuser.GroupID = 34) or (pctuser.SecLvl = 111)) then exit;

  iRecordID := tvPreLien.Controller.SelectedRecords[0].RecordIndex;
  sJobID := tvPreLien.DataController.GetValue(iRecordID, tvPreLienctJobID.Index);

  frmAccountingDataEntry := TfrmAccountingDataEntry.Create(Self);
  try
    frmAccountingDataEntry.edDepositReceived.enabled := False;
    frmAccountingDataEntry.edPreBillSent.enabled     := False;
    frmAccountingDataEntry.edFinalInvoice.enabled    := False;
    frmAccountingDataEntry.edClosedByPayment.enabled := False;
    frmAccountingDataEntry.JobID := StrToIntDef(sJobID, 0);
    frmAccountingDataEntry.ProductLineID := 1;
    frmAccountingDataEntry.dmAccounting := dmAccounting;
    frmAccountingDataEntry.ShowModal;
  finally
    frmAccountingDataEntry.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmAccounting.tvReceivableCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmAccounting.tvReceivableDblClick(Sender: TObject);
var
  iRecordID : Integer;
  sJobID, sProductID, sProductLineID: String;
  frmAccountingDataEntry: TfrmAccountingDataEntry;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  if tvReceivable.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvReceivable.Controller.SelectedRecords[0].RecordIndex;
  sJobID := tvReceivable.DataController.GetValue(iRecordID, tvReceivableJobID.Index);
  sProductID := tvReceivable.DataController.GetValue(iRecordID, tvReceivableJobID.Index);
  sProductLineID := tvReceivable.DataController.GetValue(iRecordID, tvReceivableProductLineID.Index);

  frmAccountingDataEntry := TfrmAccountingDataEntry.Create(self);
  try
    frmAccountingDataEntry.JobID := StrToIntDef(sJobID,-1);
    frmAccountingDataEntry.ProductID := StrToIntDef(sProductID,-1);
    frmAccountingDataEntry.ProductLineID := StrToIntDef(sProductLineID,-1);
    frmAccountingDataEntry.dmAccounting := dmAccounting;
    frmAccountingDataEntry.ShowModal;
  finally
    frmAccountingDataEntry.Release;
    Screen.Cursor := crDefault;
  end;

end;

procedure TfrmAccounting.tvReceivableEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvReceivableJobFolderLink then AAllow := True;
end;

procedure TfrmAccounting.tvPaymentsCustomDrawGroupCell(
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

procedure TfrmAccounting.tvPaymentsDblClick(Sender: TObject);
var
  iRecordID : integer;
  sPaymentID: String;
  frmPayments : TfrmPayments;
begin
  inherited;
  if tvPayments.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crHourGlass;

  iRecordID := tvPayments.Controller.SelectedRecords[0].RecordIndex;
  sPaymentID := VarToStr(tvPayments.DataController.GetValue(iRecordID, tvPaymentsPaymentID.Index));

  frmPayments := TfrmPayments.Create(self);
  try
    frmPayments.PaymentID := StrToIntDef(sPaymentID,0);
    frmPayments.UserID := gasBinder.UserID;
    frmPayments.NewPayment := False;
    frmPayments.ShowModal;
  finally
    frmPayments.Release;
    GetPayments;
    btnExpandAll.Click;
    tvPayments.DataController.Search.Locate(tvPaymentsPaymentID.Index, sPaymentID);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmAccounting.tvPaymentsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if (AItem = tvPaymentsSupportDocument) or
//      (AItem = tvPaymentsAllocationChecked) or
       (AItem = tvPaymentsSageChecked) or
        (AItem = tvPaymentsBankChecked) then
    AAllow := True;
end;

procedure TfrmAccounting.tvPaymentsMouseDown(Sender: TObject;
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

procedure TfrmAccounting.tvPaymentsSupportDocumentGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if Length(AText) > 0 then
    AText := ExtractFileName(AText);
end;

procedure TfrmAccounting.tvPCTWOCustomDrawGroupCell(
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

procedure TfrmAccounting.tvPCTWODataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
  if not(lvPCTWO.Visible) then exit;

  if (TcxGridDBTableView(grdAccounting.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdAccounting.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdAccounting.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(grdAccounting.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdAccounting.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdAccounting.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(grdAccounting.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdAccounting.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdAccounting.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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
  if (TcxGridDBTableView(grdAccounting.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdAccounting.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByYear) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdAccounting.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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

procedure TfrmAccounting.tvPCTWODblClick(Sender: TObject);
var
  iRecordID : Integer;
  frmAccountingWOBillingDEF: TfrmAccountingWOBillingDEF;
begin
  inherited;
  if not ((pctuser.GroupID = 34) or (pctuser.SecLvl = 111)) then exit;

  Screen.Cursor := crHourGlass;
  iRecordID   := tvPCTWO.Controller.SelectedRecords[0].RecordIndex;

  frmAccountingWOBillingDEF := TfrmAccountingWOBillingDEF.Create(Self);
  try
    frmAccountingWOBillingDEF.WONum := StrToIntDef(VarToStr(tvPCTWO.DataController.GetValue(iRecordID, tvPCTWOwonum.Index)),0);
    frmAccountingWOBillingDEF.UserID := gasBinder.UserID;
    frmAccountingWOBillingDEF.dmAccounting := dmAccounting;
    frmAccountingWOBillingDEF.ShowModal;
  finally
    frmAccountingWOBillingDEF.Release;
    btnRefreshGrid.Click;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmAccounting.tvPCTWOEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if ((AItem = tvPCTWOwoLinktoPDF) OR (AItem = tvPCTWOpd_LinkToBuilderPO)) then AAllow := True;
end;

procedure TfrmAccounting.tvPCTWOMouseDown(Sender: TObject;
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
    end;
  end;
end;

procedure TfrmAccounting.tvPCTWOpd_LinkToBuilderPOGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  AText := ExtractFilename(AText);
end;

procedure TfrmAccounting.tvPDSShippedCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmAccounting.tvPDSShippedCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvPDSShipped.GridView).ItemCount - 1 do
  begin   // Iterate
     // check column text against grouping text and grouping columns tag #
    // by week tag=1
    if (Pos(TcxGridDBTableView(lvPDSShipped.GridView).Items[I].Caption, AViewInfo.Text) > 0 {= cRangeByWeek}) and
         (TcxGridDBTableView(lvPDSShipped.GridView).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end
    // by month tag=2
    else
    if (Pos(TcxGridDBTableView(lvPDSShipped.GridView).Items[I].Caption, AViewInfo.Text) > 0 {=cRangeByMonth}) and
        (TcxGridDBTableView(lvPDSShipped.GridView).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])))
      else
        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=3
    else
    if (Pos(TcxGridDBTableView(lvPDSShipped.GridView).Items[I].Caption, AViewInfo.Text) > 0 {= cRangeByQuarter}) and
        (TcxGridDBTableView(lvPDSShipped.GridView).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
      else
        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=4
    else
    if (Pos(TcxGridDBTableView(lvPDSShipped.GridView).Items[I].Caption, AViewInfo.Text) > 0 {= cRangeByYear}) and
        (TcxGridDBTableView(lvPDSShipped.GridView).Items[I].Tag = cGroupByYear) then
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

procedure TfrmAccounting.tvPDSShippedDblClick(Sender: TObject);
var
  iRecordID : Integer;
  sJobID, sProductID, sProductLineID: String;
  frmAccountingDataEntry: TfrmAccountingDataEntry;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  iRecordID := tvPDSShipped.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvPDSShipped.DataController.GetValue(iRecordID, tvPDSShippedJobID.Index));
  sProductID := VarToStr(tvPDSShipped.DataController.GetValue(iRecordID, tvPDSShippedProductID.Index));
  sProductLineID := VarToStr(tvPDSShipped.DataController.GetValue(iRecordID, tvPDSShippedProductLineID.Index));

  frmAccountingDataEntry := TfrmAccountingDataEntry.Create(self);
  try
    frmAccountingDataEntry.JobID := StrToIntDef(sJobID,-1);
    frmAccountingDataEntry.ProductID := StrToIntDef(sProductID,-1);
    frmAccountingDataEntry.ProductLineID := StrToIntDef(sProductLineID,-1);
    frmAccountingDataEntry.dmAccounting := dmAccounting;
    frmAccountingDataEntry.ShowModal;
  finally
    frmAccountingDataEntry.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmAccounting.tvPDSShippedEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvPDSShippedJobFolderLink then AAllow := True;
end;

procedure TfrmAccounting.tvPDSShippedMouseDown(Sender: TObject;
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
        pmPeriod.Popup(APoint.X,Apoint.Y)
      end;
    end
  end;
end;

procedure TfrmAccounting.tvPDSShippedProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := VarToStr((ARecord.Values[AItem.Index]));
  if (ContainsText(ProductLine, 'Manager')) then aStyle := gasBinder.styAccountManager;
  if (ContainsText(ProductLine, 'Design Service')) then AStyle := gasBinder.styDesign;
  if (ContainsText(ProductLine, 'Cabinet')) then AStyle := gasBinder.styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then AStyle := gasBinder.stySolidSurface;
  if (ContainsText(ProductLine, 'CounterTop')) then AStyle := gasBinder.styCounterTop;
  if (ContainsText(ProductLine, 'Flooring')) then AStyle := gasBinder.styFlooring;
  if (ContainsText(ProductLine, 'Tile')) then AStyle := gasBinder.styTile;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then AStyle := gasBinder.styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := gasBinder.styAppliance;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := gasBinder.styWindow;
end;

procedure TfrmAccounting.tvPDSWODblClick(Sender: TObject);
var
  iRecordID : Integer;
  frmWorkorderPayPDS: TfrmWorkorderPayPDS;
begin
  inherited;
  if not ((pctuser.GroupID = 34) or (pctuser.SecLvl = 111)) then exit;

  Screen.Cursor := crHourGlass;
  iRecordID := tvPDSWO.Controller.SelectedRecords[0].RecordIndex;
  frmWorkorderPayPDS := TfrmWorkorderPayPDS.Create(Self);
  try
    frmWorkorderPayPDS.WONum := StrToIntDef(VarToStr(tvPDSWO.DataController.GetValue(iRecordID, tvPDSWOID.Index)),0);
    frmWorkorderPayPDS.JobID := StrToIntDef(VarToStr(tvPDSWO.DataController.GetValue(iRecordID, tvPDSWOJobID.Index)),0);
    frmWorkorderPayPDS.ProductLineID := StrToIntDef(VarToStr(tvPDSWO.DataController.GetValue(iRecordID, tvPDSWOProductLineID.Index)),0);
    frmWorkorderPayPDS.UserID := gasBinder.UserID;
    frmWorkorderPayPDS.dmAccounting := dmAccounting;
    frmWorkorderPayPDS.ShowModal;
  finally
    frmWorkorderPayPDS.Release;
    btnRefreshGrid.Click;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmAccounting.tvPDSWOEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvPDSWOBuilderPOLink then AAllow := True;
end;


end.
