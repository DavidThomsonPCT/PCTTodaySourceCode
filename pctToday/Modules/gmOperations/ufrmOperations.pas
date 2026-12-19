unit ufrmOperations;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, Data.Win.ADODB,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.AppEvnts, cxCurrencyEdit,
  cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, JvCreateProcess, dxBarBuiltInMenu,
  cxGridCustomPopupMenu, cxGridPopupMenu, System.ImageList, Vcl.ImgList,
  cxImageList, System.DateUtils, cxDateUtils, cxVariants, System.Types,
  cxDBLookupComboBox, cxHyperLinkEdit, cxImageComboBox, cxMemo, cxGridExportLink,
  cxContainer, cxLabel, dxPScxDBEditorLnks, dxPSTextLnk, cxTimeEdit, cxButtons, dxCore,
  dxPSLbxLnk, dxUIAClasses;

type
  TfrmOperations = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    lvOperations: TcxGridLevel;
    grdOperations: TcxGrid;
    dsJobSchedule: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    ToolButton3: TToolButton;
    qryJobSchedule: TFDQuery;
    tvOperations: TcxGridDBTableView;
    tvOperationsID: TcxGridDBColumn;
    tvOperationsJobNum: TcxGridDBColumn;
    tvOperationsPart: TcxGridDBColumn;
    tvOperationsJob_Name: TcxGridDBColumn;
    tvOperationsJob_Location: TcxGridDBColumn;
    tvOperationsCommittedDeliveryDate: TcxGridDBColumn;
    tvOperationsContractorID: TcxGridDBColumn;
    tvOperationsSales_Initial: TcxGridDBColumn;
    tvOperationsProjectID: TcxGridDBColumn;
    tvOperationsBuilder: TcxGridDBColumn;
    tvOperationsFinalizedAmount: TcxGridDBColumn;
    tvOperationsProjectName: TcxGridDBColumn;
    tvOperationsProductLineID: TcxGridDBColumn;
    tvOperationsMaterialDelivery: TcxGridDBColumn;
    tvOperationsSchedMaterialDelv: TcxGridDBColumn;
    tvOperationsInstallStart: TcxGridDBColumn;
    tvOperationsSchedInstallStart: TcxGridDBColumn;
    tvOperationsInstallComplete: TcxGridDBColumn;
    tvOperationsSchedInstallComplete: TcxGridDBColumn;
    tvOperationsProductLine: TcxGridDBColumn;
    tvOperationsNextFollowUpDate: TcxGridDBColumn;
    tvOperationsNextFollowUpNotes: TcxGridDBColumn;
    tvOperationsMaterialOrdered: TcxGridDBColumn;
    tvOperationsMaterialReceivedPerc: TcxGridDBColumn;
    tvOperationsMaterialDeliveredPerc: TcxGridDBColumn;
    tvOperationsUOM: TcxGridDBColumn;
    tvOperationsSalesRep: TcxGridDBColumn;
    tvOperationsProjectType: TcxGridDBColumn;
    tvOperationsProductStage: TcxGridDBColumn;
    tvOperationsMaterialJobAdj: TcxGridDBColumn;
    tvOperationsInstallStartJobAdj: TcxGridDBColumn;
    tvOperationsInstallCompleteJobAdj: TcxGridDBColumn;
    tvOperationsCabinetStage: TcxGridDBColumn;
    tvOperationsDeliveryNotes: TcxGridDBColumn;
    tvOperationsOwner: TcxGridDBColumn;
    tvOperationsShipped: TcxGridDBColumn;
    tvOperationsDaysInStage: TcxGridDBColumn;
    tvOperationsPOMaterialCount: TcxGridDBColumn;
    tvOperationsPOLaborCount: TcxGridDBColumn;
    tvOperationsPOMaterialAmount: TcxGridDBColumn;
    tvOperationsPOLaborAmount: TcxGridDBColumn;
    tvOperationsSentPerc: TcxGridDBColumn;
    tvOperationsAckPerc: TcxGridDBColumn;
    tvOperationsCustomerExpectedDelivery: TcxGridDBColumn;
    tvOperationsDescription: TcxGridDBColumn;
    tvOperationsSoldDate: TcxGridDBColumn;
    tvOperationsFinalizedDate: TcxGridDBColumn;
    tvOperationsMaterialOrderComplete: TcxGridDBColumn;
    tvOperationsJobMaterialReceived: TcxGridDBColumn;
    tvOperationsMaterialDelivered: TcxGridDBColumn;
    tvOperationsJobInstallComplete: TcxGridDBColumn;
    tvOperationsKeyField: TcxGridDBColumn;
    tvOperationsJobInstallStart: TcxGridDBColumn;
    tvOperationsCabinetStageDate: TcxGridDBColumn;
    tvOperationsSoldAmount: TcxGridDBColumn;
    tvOperationsWOCount: TcxGridDBColumn;
    tvOperationsProductID: TcxGridDBColumn;
    tvOperationsPOTotalAmount: TcxGridDBColumn;
    tvOperationsGrossProfit: TcxGridDBColumn;
    tvOperationsMargin: TcxGridDBColumn;
    tvOperationsMarginComments: TcxGridDBColumn;
    tvOperationsServicesProvided: TcxGridDBColumn;
    tvOperationsInHouseLabor: TcxGridDBColumn;
    tvOperationsPOLaborAmountIn: TcxGridDBColumn;
    tvOperationsPOLaborCountIn: TcxGridDBColumn;
    tvOperationsInHouseBy: TcxGridDBColumn;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    JvCreateProcess: TJvCreateProcess;
    cxGridPopupMenu1: TcxGridPopupMenu;
    pmJSPeriod: TPopupMenu;
    GroupByDayMeet: TMenuItem;
    GroupByWeekMeet: TMenuItem;
    GroupByMonthMeet: TMenuItem;
    GroupByQuarterMeet: TMenuItem;
    GroupYearMeet: TMenuItem;
    imgLstSortGlyphs: TcxImageList;
    N1: TMenuItem;
    Clear1: TMenuItem;
    pmOperations: TPopupMenu;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    ProjectTimeline1: TMenuItem;
    qryPOs: TFDQuery;
    dsPOs: TDataSource;
    lvPOs: TcxGridLevel;
    tvPOs: TcxGridDBTableView;
    tvPOsPONum: TcxGridDBColumn;
    tvPOsDate_Issued: TcxGridDBColumn;
    tvPOsIssued_By: TcxGridDBColumn;
    tvPOsJobID: TcxGridDBColumn;
    tvPOsDepartment: TcxGridDBColumn;
    tvPOsVendor: TcxGridDBColumn;
    tvPOsDescription: TcxGridDBColumn;
    tvPOsJobNum: TcxGridDBColumn;
    tvPOsShippedDate: TcxGridDBColumn;
    tvPOsProductLine: TcxGridDBColumn;
    tvPOsAmount: TcxGridDBColumn;
    tvPOsJob_Name: TcxGridDBColumn;
    tvPOsJob_Location: TcxGridDBColumn;
    tvPOsPCTJobRep: TcxGridDBColumn;
    tvPOsPDSJobRep: TcxGridDBColumn;
    tvPOsContractor: TcxGridDBColumn;
    tvPOsJobFolderLink: TcxGridDBColumn;
    tvPOsActionNeeded: TcxGridDBColumn;
    tvPOsInstallPO: TcxGridDBColumn;
    tvPOsPOCategory: TcxGridDBColumn;
    tvPOsPOStage: TcxGridDBColumn;
    tvPOsCancelledDate: TcxGridDBColumn;
    tvPOsCancelledBy: TcxGridDBColumn;
    tvPOsCancelledReason: TcxGridDBColumn;
    tvPOsPart: TcxGridDBColumn;
    tvPOsProductLineID: TcxGridDBColumn;
    tvPOsSentToVendorDate: TcxGridDBColumn;
    tvPOsSentToVendorBy: TcxGridDBColumn;
    tvPOsAckByVendorDate: TcxGridDBColumn;
    tvPOsAckByVendorBy: TcxGridDBColumn;
    tvPOsCompleteDate: TcxGridDBColumn;
    tvPOsCompleteBy: TcxGridDBColumn;
    tvPOsMaterialReceivedDate: TcxGridDBColumn;
    tvPOsMaterialReceivedBy: TcxGridDBColumn;
    tvPOsMaterialDeliveredDate: TcxGridDBColumn;
    tvPOsMaterialDeliveredBy: TcxGridDBColumn;
    tvPOsInvoiceReceivedDate: TcxGridDBColumn;
    tvPOsInvoiceReceivedBy: TcxGridDBColumn;
    tvPOsPaidDate: TcxGridDBColumn;
    tvPOsPaidBy: TcxGridDBColumn;
    tvPOsVendorID: TcxGridDBColumn;
    tvPOsProductLineVendor: TcxGridDBColumn;
    tvPOsNextFollowUp: TcxGridDBColumn;
    tvPOsNextFollowUpComments: TcxGridDBColumn;
    tvPOsProductStage: TcxGridDBColumn;
    tvPOsProductStageDate: TcxGridDBColumn;
    tvPOsAccruedDate: TcxGridDBColumn;
    tvPOsSplitNumber: TcxGridDBColumn;
    tvPOsSplitCount: TcxGridDBColumn;
    tvPOsPONumMain: TcxGridDBColumn;
    tvPOsInstallCompleted: TcxGridDBColumn;
    tvPOsPOStageDate: TcxGridDBColumn;
    tvPOsMaterialDeliveryDate: TcxGridDBColumn;
    tvPOsDaysInStage: TcxGridDBColumn;
    tvPOsPOClass: TcxGridDBColumn;
    tvPOsLatePOReason: TcxGridDBColumn;
    tvPOsLatePOBy: TcxGridDBColumn;
    tvPOsLatePODate: TcxGridDBColumn;
    tvPOsJobInHouseLabor: TcxGridDBColumn;
    tvPOsPOInhouseVendor: TcxGridDBColumn;
    tvPOsWorkOrderType: TcxGridDBColumn;
    tvPOsCostDate: TcxGridDBColumn;
    tvPOsJobPOOrderComplete: TcxGridDBColumn;
    tvPOsOperationsLateRegular: TcxGridDBColumn;
    tvPOsWOID: TcxGridDBColumn;
    tvPOsEstimateArrivalDate: TcxGridDBColumn;
    tvPOsItemCount: TcxGridDBColumn;
    tvPOsReceived: TcxGridDBColumn;
    tvPOsDelivered: TcxGridDBColumn;
    pmPOPeriod: TPopupMenu;
    MenuItem1: TMenuItem;
    MenuItem2: TMenuItem;
    MenuItem3: TMenuItem;
    MenuItem4: TMenuItem;
    MenuItem5: TMenuItem;
    N2: TMenuItem;
    Clear2: TMenuItem;
    ToolButton2: TToolButton;
    btnExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    ShowPOs1: TMenuItem;
    pmPO: TPopupMenu;
    MenuItem7: TMenuItem;
    Reports1: TMenuItem;
    gbJobSearch: TGroupBox;
    edtJobSearch: TEdit;
    ShowWOs1: TMenuItem;
    lvWOs: TcxGridLevel;
    tvWOs: TcxGridDBTableView;
    qryWOs: TFDQuery;
    dsWOs: TDataSource;
    tvWOsID: TcxGridDBColumn;
    tvWOsJobID: TcxGridDBColumn;
    tvWOsProductID: TcxGridDBColumn;
    tvWOsProductLineID: TcxGridDBColumn;
    tvWOsLoginBy: TcxGridDBColumn;
    tvWOsLoginDate: TcxGridDBColumn;
    tvWOsAssignedToID: TcxGridDBColumn;
    tvWOsTypeID: TcxGridDBColumn;
    tvWOsComments: TcxGridDBColumn;
    tvWOsCancelledBy: TcxGridDBColumn;
    tvWOsCancelledDate: TcxGridDBColumn;
    tvWOsJobNum: TcxGridDBColumn;
    tvWOsPart: TcxGridDBColumn;
    tvWOsJobName: TcxGridDBColumn;
    tvWOsProductDescription: TcxGridDBColumn;
    tvWOsStage: TcxGridDBColumn;
    tvWOsStageDate: TcxGridDBColumn;
    tvWOsProductLine: TcxGridDBColumn;
    tvWOsAssignedTo: TcxGridDBColumn;
    tvWOsWOType: TcxGridDBColumn;
    tvWOsContractor: TcxGridDBColumn;
    tvWOsDescription: TcxGridDBColumn;
    tvWOsBillable: TcxGridDBColumn;
    tvWOsAmount: TcxGridDBColumn;
    tvWOsProcessedDate: TcxGridDBColumn;
    tvWOsProcessedBy: TcxGridDBColumn;
    tvWOsReadyToScheduleDate: TcxGridDBColumn;
    tvWOsReadyToScheduleBy: TcxGridDBColumn;
    tvWOsStartDate: TcxGridDBColumn;
    tvWOsCompleteDate: TcxGridDBColumn;
    tvWOsCompleteBy: TcxGridDBColumn;
    tvWOsStartBy: TcxGridDBColumn;
    tvWOsWOPOCount: TcxGridDBColumn;
    tvWOsDaysInStage: TcxGridDBColumn;
    tvWOsNextFollowUpDate: TcxGridDBColumn;
    tvWOsFollowUpNotes: TcxGridDBColumn;
    tvWOsReworkCount: TcxGridDBColumn;
    tvWOsLaborCost: TcxGridDBColumn;
    tvWOsMaterialCost: TcxGridDBColumn;
    tvWOsAdminCost: TcxGridDBColumn;
    tvWOsTotalCost: TcxGridDBColumn;
    tvWOsTechnician: TcxGridDBColumn;
    tvWOsAppointmentDate: TcxGridDBColumn;
    tvWOsAppointmentTime: TcxGridDBColumn;
    tvWOsStopNumber: TcxGridDBColumn;
    tvWOsMiscChargeAmount: TcxGridDBColumn;
    tvWOsBuilderPOReceivedBy: TcxGridDBColumn;
    tvWOsBuilderPOReceivedDate: TcxGridDBColumn;
    tvWOsPaidDate: TcxGridDBColumn;
    lvLatePO: TcxGridLevel;
    tvLatePO: TcxGridDBTableView;
    tvLatePOID: TcxGridDBColumn;
    tvLatePOJobNum: TcxGridDBColumn;
    tvLatePOPart: TcxGridDBColumn;
    tvLatePOJob_Name: TcxGridDBColumn;
    tvLatePOJob_Location: TcxGridDBColumn;
    tvLatePOCommittedDeliveryDate: TcxGridDBColumn;
    tvLatePOContractorID: TcxGridDBColumn;
    tvLatePOSales_Initial: TcxGridDBColumn;
    tvLatePOProjectID: TcxGridDBColumn;
    tvLatePOBuilder: TcxGridDBColumn;
    tvLatePOFinalizedAmount: TcxGridDBColumn;
    tvLatePOProjectName: TcxGridDBColumn;
    tvLatePOProductLineID: TcxGridDBColumn;
    tvLatePOMaterialDelivery: TcxGridDBColumn;
    tvLatePOSchedMaterialDelv: TcxGridDBColumn;
    tvLatePOInstallStart: TcxGridDBColumn;
    tvLatePOSchedInstallStart: TcxGridDBColumn;
    tvLatePOInstallComplete: TcxGridDBColumn;
    tvLatePOSchedInstallComplete: TcxGridDBColumn;
    tvLatePOProductLine: TcxGridDBColumn;
    tvLatePONextFollowUpDate: TcxGridDBColumn;
    tvLatePONextFollowUpNotes: TcxGridDBColumn;
    tvLatePOMaterialOrdered: TcxGridDBColumn;
    tvLatePOMaterialReceivedPerc: TcxGridDBColumn;
    tvLatePOMaterialDeliveredPerc: TcxGridDBColumn;
    tvLatePOUOM: TcxGridDBColumn;
    tvLatePOSalesRep: TcxGridDBColumn;
    tvLatePOProjectType: TcxGridDBColumn;
    tvLatePOProductStage: TcxGridDBColumn;
    tvLatePOMaterialJobAdj: TcxGridDBColumn;
    tvLatePOInstallStartJobAdj: TcxGridDBColumn;
    tvLatePOInstallCompleteJobAdj: TcxGridDBColumn;
    tvLatePOCabinetStage: TcxGridDBColumn;
    tvLatePODeliveryNotes: TcxGridDBColumn;
    tvLatePOOwner: TcxGridDBColumn;
    tvLatePOShipped: TcxGridDBColumn;
    tvLatePODaysInStage: TcxGridDBColumn;
    tvLatePOPOMaterialCount: TcxGridDBColumn;
    tvLatePOPOLaborCount: TcxGridDBColumn;
    tvLatePOPOMaterialAmount: TcxGridDBColumn;
    tvLatePOPOLaborAmount: TcxGridDBColumn;
    tvLatePOSentPerc: TcxGridDBColumn;
    tvLatePOAckPerc: TcxGridDBColumn;
    tvLatePOCustomerExpectedDelivery: TcxGridDBColumn;
    tvLatePODescription: TcxGridDBColumn;
    tvLatePOSoldDate: TcxGridDBColumn;
    tvLatePOFinalizedDate: TcxGridDBColumn;
    tvLatePOMaterialOrderComplete: TcxGridDBColumn;
    tvLatePOMaterialReceived: TcxGridDBColumn;
    tvLatePOMaterialDelivered: TcxGridDBColumn;
    tvLatePOJobInstallComplete: TcxGridDBColumn;
    tvLatePOKeyField: TcxGridDBColumn;
    tvLatePOJobInstallStart: TcxGridDBColumn;
    tvLatePOCabinetStageDate: TcxGridDBColumn;
    tvLatePOSoldAmount: TcxGridDBColumn;
    tvLatePOWOCount: TcxGridDBColumn;
    tvLatePOProductID: TcxGridDBColumn;
    tvLatePOPOTotalAmount: TcxGridDBColumn;
    tvLatePOGrossProfit: TcxGridDBColumn;
    tvLatePOMargin: TcxGridDBColumn;
    tvLatePOMarginComments: TcxGridDBColumn;
    tvLatePOServicesProvided: TcxGridDBColumn;
    tvLatePOInHouseLabor: TcxGridDBColumn;
    tvLatePOPOLaborAmountIn: TcxGridDBColumn;
    tvLatePOPOLaborCountIn: TcxGridDBColumn;
    tvLatePOInHouseBy: TcxGridDBColumn;
    lvLateInstall: TcxGridLevel;
    tvLateInstall: TcxGridDBTableView;
    tvLateInstallID: TcxGridDBColumn;
    tvLateInstallJobNum: TcxGridDBColumn;
    tvLateInstallPart: TcxGridDBColumn;
    tvLateInstallJob_Name: TcxGridDBColumn;
    tvLateInstallJob_Location: TcxGridDBColumn;
    tvLateInstallCommittedDeliveryDate: TcxGridDBColumn;
    tvLateInstallContractorID: TcxGridDBColumn;
    tvLateInstallSales_Initial: TcxGridDBColumn;
    tvLateInstallProjectID: TcxGridDBColumn;
    tvLateInstallBuilder: TcxGridDBColumn;
    tvLateInstallFinalizedAmount: TcxGridDBColumn;
    tvLateInstallProjectName: TcxGridDBColumn;
    tvLateInstallProductLineID: TcxGridDBColumn;
    tvLateInstallMaterialDelivery: TcxGridDBColumn;
    tvLateInstallSchedMaterialDelv: TcxGridDBColumn;
    tvLateInstallInstallStart: TcxGridDBColumn;
    tvLateInstallSchedInstallStart: TcxGridDBColumn;
    tvLateInstallInstallComplete: TcxGridDBColumn;
    tvLateInstallSchedInstallComplete: TcxGridDBColumn;
    tvLateInstallProductLine: TcxGridDBColumn;
    tvLateInstallNextFollowUpDate: TcxGridDBColumn;
    tvLateInstallNextFollowUpNotes: TcxGridDBColumn;
    tvLateInstallMaterialOrdered: TcxGridDBColumn;
    tvLateInstallMaterialReceivedPerc: TcxGridDBColumn;
    tvLateInstallMaterialDeliveredPerc: TcxGridDBColumn;
    tvLateInstallUOM: TcxGridDBColumn;
    tvLateInstallSalesRep: TcxGridDBColumn;
    tvLateInstallProjectType: TcxGridDBColumn;
    tvLateInstallProductStage: TcxGridDBColumn;
    tvLateInstallMaterialJobAdj: TcxGridDBColumn;
    tvLateInstallInstallStartJobAdj: TcxGridDBColumn;
    tvLateInstallInstallCompleteJobAdj: TcxGridDBColumn;
    tvLateInstallCabinetStage: TcxGridDBColumn;
    tvLateInstallDeliveryNotes: TcxGridDBColumn;
    tvLateInstallOwner: TcxGridDBColumn;
    tvLateInstallShipped: TcxGridDBColumn;
    tvLateInstallDaysInStage: TcxGridDBColumn;
    tvLateInstallPOMaterialCount: TcxGridDBColumn;
    tvLateInstallPOLaborCount: TcxGridDBColumn;
    tvLateInstallPOMaterialAmount: TcxGridDBColumn;
    tvLateInstallPOLaborAmount: TcxGridDBColumn;
    tvLateInstallSentPerc: TcxGridDBColumn;
    tvLateInstallAckPerc: TcxGridDBColumn;
    tvLateInstallCustomerExpectedDelivery: TcxGridDBColumn;
    tvLateInstallDescription: TcxGridDBColumn;
    tvLateInstallSoldDate: TcxGridDBColumn;
    tvLateInstallFinalizedDate: TcxGridDBColumn;
    tvLateInstallMaterialOrderComplete: TcxGridDBColumn;
    tvLateInstallMaterialReceived: TcxGridDBColumn;
    tvLateInstallMaterialDelivered: TcxGridDBColumn;
    tvLateInstallJobInstallComplete: TcxGridDBColumn;
    tvLateInstallKeyField: TcxGridDBColumn;
    tvLateInstallJobInstallStart: TcxGridDBColumn;
    tvLateInstallCabinetStageDate: TcxGridDBColumn;
    tvLateInstallSoldAmount: TcxGridDBColumn;
    tvLateInstallWOCount: TcxGridDBColumn;
    tvLateInstallProductID: TcxGridDBColumn;
    tvLateInstallPOTotalAmount: TcxGridDBColumn;
    tvLateInstallGrossProfit: TcxGridDBColumn;
    tvLateInstallMargin: TcxGridDBColumn;
    tvLateInstallMarginComments: TcxGridDBColumn;
    tvLateInstallServicesProvided: TcxGridDBColumn;
    tvLateInstallInHouseLabor: TcxGridDBColumn;
    tvLateInstallPOLaborAmountIn: TcxGridDBColumn;
    tvLateInstallPOLaborCountIn: TcxGridDBColumn;
    tvLateInstallInHouseBy: TcxGridDBColumn;
    tvOperationsPOTotalCount: TcxGridDBColumn;
    tvLatePOPOTotalCount: TcxGridDBColumn;
    tvLateInstallPOTotalCount: TcxGridDBColumn;
    tvOperationsPOOrdersLateDays: TcxGridDBColumn;
    tvLatePOPOOrdersLateDays: TcxGridDBColumn;
    tvLateInstallPOOrdersLateDays: TcxGridDBColumn;
    tvOperationsPOOrdersLate: TcxGridDBColumn;
    tvLatePOPOOrdersLate: TcxGridDBColumn;
    tvLateInstallPOOrdersLate: TcxGridDBColumn;
    pnlLate: TPanel;
    btnJobSchedule: TButton;
    lblPOOrders: TcxLabel;
    lblLateInstallStart: TcxLabel;
    qryLatePOOrdersCount: TFDQuery;
    qryLateInstallStart: TFDQuery;
    pmLatePO: TPopupMenu;
    JobSchedule1: TMenuItem;
    JobSchedule2: TMenuItem;
    ShowWos2: TMenuItem;
    JobSchedule3: TMenuItem;
    pmLateInstall: TPopupMenu;
    JobSchedule4: TMenuItem;
    ShowPOs2: TMenuItem;
    ShowWOs3: TMenuItem;
    gbPOSearch: TGroupBox;
    edtPOSearch: TEdit;
    gbWOSearch: TGroupBox;
    edtWOSearch: TEdit;
    lvPOSchedule: TcxGridLevel;
    tvPOSchedule: TcxGridDBTableView;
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
    qryPOSchedule: TFDQuery;
    dsPOSchedule: TDataSource;
    tvOperationsJobReviewBy: TcxGridDBColumn;
    tvOperationsJobReviewDate: TcxGridDBColumn;
    tvOperationsJobReviewComments: TcxGridDBColumn;
    InstallComplete1: TMenuItem;
    PDSRevenueForecastReport1: TMenuItem;
    PDSCalendar1: TMenuItem;
    ShowWO1: TMenuItem;
    pmPOSchedule: TPopupMenu;
    MenuItem6: TMenuItem;
    MenuItem8: TMenuItem;
    btnLateMaterial: TButton;
    btnLateLabor: TButton;
    tvOperationsSchedMaterialRecv: TcxGridDBColumn;
    tvOperationsMaterialReceived: TcxGridDBColumn;
    tvOperationsMaterialJobRecAdj: TcxGridDBColumn;
    lblLateMaterial: TcxLabel;
    lblLateLabor: TcxLabel;
    tvOperationsSalesTaxAmount: TcxGridDBColumn;
    qryEstimates: TFDQuery;
    dsEstimates: TDataSource;
    lvEstimates: TcxGridLevel;
    tvEstimates: TcxGridDBTableView;
    tvEstimatesJobID: TcxGridDBColumn;
    tvEstimatesJobNum: TcxGridDBColumn;
    tvEstimatesPart: TcxGridDBColumn;
    tvEstimatesContractorID: TcxGridDBColumn;
    tvEstimatesBuilder: TcxGridDBColumn;
    tvEstimatesProjectID: TcxGridDBColumn;
    tvEstimatesProjectType: TcxGridDBColumn;
    tvEstimatesProjectName: TcxGridDBColumn;
    tvEstimatesJob_Name: TcxGridDBColumn;
    tvEstimatesJobFolderLink: TcxGridDBColumn;
    tvEstimatesEstimateType: TcxGridDBColumn;
    tvEstimatesProductID: TcxGridDBColumn;
    tvEstimatesProductJobDescription: TcxGridDBColumn;
    tvEstimatesRequested_By: TcxGridDBColumn;
    tvEstimatesRequested_Date: TcxGridDBColumn;
    tvEstimatesComplete_By: TcxGridDBColumn;
    tvEstimatesComplete_Date: TcxGridDBColumn;
    tvEstimatesEstReview_By: TcxGridDBColumn;
    tvEstimatesEstReview_Date: TcxGridDBColumn;
    tvEstimatesEstimateStage: TcxGridDBColumn;
    tvEstimatesDaysInStage: TcxGridDBColumn;
    tvEstimatesKeyField: TcxGridDBColumn;
    lblLateInstallComplete: TcxLabel;
    qryLateInstallComplete: TFDQuery;
    tvEstimatesCFSalesRep: TcxGridDBColumn;
    tvEstimatesFloorStage: TcxGridDBColumn;
    tvEstimatesCounterTopStage: TcxGridDBColumn;
    tvEstimatesTileStage: TcxGridDBColumn;
    tvEstimatesCarpetStage: TcxGridDBColumn;
    tvEstimatesWoodStage: TcxGridDBColumn;
    OperationsOverviewReport1: TMenuItem;
    tvOperationsJobLocation: TcxGridDBColumn;
    N3: TMenuItem;
    SalesMeasureIssues1: TMenuItem;
    GFCIssues1: TMenuItem;
    tvOperationsProcessSteps: TcxGridDBColumn;
    tvOperationsMaterialReceivedDate: TcxGridDBColumn;
    tvOperationsMaterialDeliveryDate: TcxGridDBColumn;
    tvOperationsInstallStartDate: TcxGridDBColumn;
    tvOperationsInstallCompleteDate: TcxGridDBColumn;
    timerLatePOBlinkRate: TTimer;
    btnLatePO: TcxButton;
    btnLateInstallComplete: TcxButton;
    timerLateCompleteBlinkRate: TTimer;
    btnLateInstallStart: TcxButton;
    timerLateStartBlinkRate: TTimer;
    tvOperationsDiscountAmount: TcxGridDBColumn;
    POOverviewReport1: TMenuItem;
    SplitPOReport1: TMenuItem;
    WOOverviewReport1: TMenuItem;
    tvOperationsScheduledTemplateDate: TcxGridDBColumn;
    tvOperationsScheduledTemplateBy: TcxGridDBColumn;
    tvOperationsActualTemplateDate: TcxGridDBColumn;
    tvOperationsActualTemplateBy: TcxGridDBColumn;
    tvPOsLatePOComment: TcxGridDBColumn;
    btnMaterialDelivery: TButton;
    tvWOsPaymentNotes: TcxGridDBColumn;
    tvWOsBuilderPOLink: TcxGridDBColumn;
    lvVendorSchedule: TcxGridLevel;
    tvVendorSchedule: TcxGridDBTableView;
    qryVendorSchedule: TFDQuery;
    dsVendorSchedule: TDataSource;
    tvVendorSchedulePO_Num: TcxGridDBColumn;
    tvVendorScheduleVendor: TcxGridDBColumn;
    tvVendorScheduleScheduledInstallDate: TcxGridDBColumn;
    tvVendorScheduleJobID: TcxGridDBColumn;
    tvVendorScheduleJobNum: TcxGridDBColumn;
    tvVendorSchedulePart: TcxGridDBColumn;
    tvVendorScheduleProductLine: TcxGridDBColumn;
    tvVendorScheduleProjectType: TcxGridDBColumn;
    tvVendorScheduleContractor: TcxGridDBColumn;
    tvVendorScheduleJob_Name: TcxGridDBColumn;
    tvVendorScheduleStreetAddress: TcxGridDBColumn;
    tvVendorScheduleCity: TcxGridDBColumn;
    tvVendorScheduleProductSalesRep: TcxGridDBColumn;
    tvVendorScheduleComments: TcxGridDBColumn;
    tvVendorScheduleScheduledMaterialDelivery: TcxGridDBColumn;
    tvVendorScheduleJobPercMaterialRecieved: TcxGridDBColumn;
    tvVendorScheduleCabinetCommittedDelivery: TcxGridDBColumn;
    tvVendorScheduleCabinetPlannedInstall: TcxGridDBColumn;
    tvVendorScheduleScheduledTemplateDate: TcxGridDBColumn;
    tvVendorScheduleScheduleInstallDate: TcxGridDBColumn;
    tvVendorScheduleJobSuper: TcxGridDBColumn;
    tvVendorScheduleJobSuperCell: TcxGridDBColumn;
    tvVendorScheduleOwner: TcxGridDBColumn;
    tvVendorScheduleOwnerCell: TcxGridDBColumn;
    tvVendorScheduleInstallCompleteDate: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvOperationsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvOperationsProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure GroupByDayMeetClick(Sender: TObject);
    procedure GroupByWeekMeetClick(Sender: TObject);
    procedure GroupByMonthMeetClick(Sender: TObject);
    procedure GroupByQuarterMeetClick(Sender: TObject);
    procedure GroupYearMeetClick(Sender: TObject);
    procedure tvOperationsMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure tvOperationsDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvOperationsCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure Clear1Click(Sender: TObject);
    procedure ProjectTimeline1Click(Sender: TObject);
    procedure tvPOsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvPOsMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure tvPOsCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure MenuItem1Click(Sender: TObject);
    procedure MenuItem2Click(Sender: TObject);
    procedure MenuItem3Click(Sender: TObject);
    procedure MenuItem4Click(Sender: TObject);
    procedure MenuItem5Click(Sender: TObject);
    procedure Clear2Click(Sender: TObject);
    procedure grdOperationsActiveTabChanged(Sender: TcxCustomGrid;
      ALevel: TcxGridLevel);
    procedure tvPOsProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvPOsDblClick(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure ShowPOs1Click(Sender: TObject);
    procedure tvOperationsNextFollowUpDateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure MenuItem7Click(Sender: TObject);
    procedure edtJobSearchKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure pmOperationsPopup(Sender: TObject);
    procedure ShowWOs1Click(Sender: TObject);
    procedure pnlToolBarDblClick(Sender: TObject);
    procedure tvOperationsMarginStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvOperationsCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvLatePOCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvLateInstallCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure pmLatePOPopup(Sender: TObject);
    procedure pmLateInstallPopup(Sender: TObject);
    procedure tvLatePOMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure btnLatePOClick(Sender: TObject);
    procedure btnJobScheduleClick(Sender: TObject);
    procedure btnLateInstallStartClick(Sender: TObject);
    procedure JobSchedule3Click(Sender: TObject);
    procedure JobSchedule1Click(Sender: TObject);
    procedure JobSchedule2Click(Sender: TObject);
    procedure ShowWos2Click(Sender: TObject);
    procedure tvLateInstallMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure JobSchedule4Click(Sender: TObject);
    procedure ShowPOs2Click(Sender: TObject);
    procedure ShowWOs3Click(Sender: TObject);
    procedure tvPOsDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvWOsDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvWOsDblClick(Sender: TObject);
    procedure edtPOSearchKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtWOSearchKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvPOScheduleDblClick(Sender: TObject);
    procedure InstallComplete1Click(Sender: TObject);
    procedure PDSRevenueForecastReport1Click(Sender: TObject);
    procedure PDSCalendar1Click(Sender: TObject);
    procedure tvOperationsDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure ShowWO1Click(Sender: TObject);
    procedure pmPOPopup(Sender: TObject);
    procedure pmPOSchedulePopup(Sender: TObject);
    procedure MenuItem6Click(Sender: TObject);
    procedure tvPOScheduleMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure btnLateMaterialClick(Sender: TObject);
    procedure btnLateLaborClick(Sender: TObject);
    procedure tvEstimatesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvEstimatesEstimateTypeStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvEstimatesDblClick(Sender: TObject);
    procedure btnLateInstallCompleteClick(Sender: TObject);
    procedure tvLateInstallDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvPOScheduleDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvLatePODataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvOperationsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure OperationsOverviewReport1Click(Sender: TObject);
    procedure SalesMeasureIssues1Click(Sender: TObject);
    procedure GFCIssues1Click(Sender: TObject);
    procedure tvOperationsSchedMaterialDelvStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvOperationsSchedInstallStartStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvOperationsSchedInstallCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvOperationsSchedMaterialRecvStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure timerLatePOBlinkRateTimer(Sender: TObject);
    procedure timerLateCompleteBlinkRateTimer(Sender: TObject);
    procedure timerLateStartBlinkRateTimer(Sender: TObject);
    procedure MenuItem8Click(Sender: TObject);
    procedure POOverviewReport1Click(Sender: TObject);
    procedure SplitPOReport1Click(Sender: TObject);
    procedure WOOverviewReport1Click(Sender: TObject);
    procedure btnMaterialDeliveryClick(Sender: TObject);
    procedure btnRefreshGridClick(Sender: TObject);
    procedure tvVendorScheduleEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvVendorScheduleMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure tvVendorScheduleDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
  private
    { Private declarations }
    HitColumn: Integer;
    TotalTime: Integer;
    StartTime: TDateTime;
    procedure GetTimelines;
    procedure ExecuteApp(sAppName, sPath: String);
    procedure LaunchReports(const sFile: string);
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure JobSearch(const aSearch: String);
    procedure POSearch(const aSearch: String);
    procedure WOSearch(const aSearch: String);
    procedure GetLatePOCount;
    procedure GetLateInstallStart;
    procedure GetLateInstallComplete;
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
  frmOperations: TfrmOperations;

implementation

uses uGasBinder, udmOperations, ufrmOperationsJobSchedule, uGridOperations, ufrmProgress,
  ufrmProductLines, ufrmProductPurchaseOrderDEF, ufrmProductPurchaseOrders,
  ufrmFindOperationsJob, ufrmProductWorkOrders, ufrmProductsMarginComments,
  ufrmProductWorkOrderDEF, ufrmFindOperationsPOs, ufrmFindOperationsWOs,
  ufrmPDSCalendar, ufrmProductMeasureIssuesDEF, ufrmProductGFCIssuesDEF,
  uGridComparisons;

{$R *.dfm}

procedure TfrmOperations.btnExcelClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdOperations, False, True, True, 'xls');
  end;
end;

procedure TfrmOperations.btnJobScheduleClick(Sender: TObject);
begin
  inherited;
  grdOperations.RootLevelOptions.DetailTabsPosition := dtpTop;

  lvOperations.Visible := True;
  lvPOs.Visible := True;
  lvPOSchedule.Visible := True;
  lvWOs.Visible := True;
//  lvEstimates.Visible := True;

  lvLatePO.Visible := False;
  lvLateInstall.Visible := False;

  pnlLate.Visible := False;
  lblLateInstallComplete.Visible := False;
  lblLateInstallStart.Visible := False;
  lblLateLabor.Visible := False;
  lblLateMaterial.Visible := False;
  lblPOOrders.Visible := False;

  btnResetGrid.Click;
  btnExpandAll.Click;
end;

procedure TfrmOperations.btnLateInstallStartClick(Sender: TObject);
begin
  inherited;
  grdOperations.RootLevelOptions.DetailTabsPosition := dtpNone;

  grdOperations.ActiveLevel := lvLateInstall;
  lvLateInstall.Visible := True;
  lvLateInstall.Active := True;

  lvOperations.Visible := False;
  lvPOs.Visible := False;
  lvPOSchedule.Visible := False;
  lvWOs.Visible := False;
  lvLatePO.Visible := False;
//  lvEstimates.Visible := False;

  pnlLate.Visible := True;
  lblPOOrders.Visible := False;
  lblLateInstallStart.Visible := True;
  lblLateInstallComplete.Visible := False;
  lblLateMaterial.Visible := False;
  lblLateLabor.Visible := False;

  btnExpandAll.Click;
end;

procedure TfrmOperations.btnLateInstallCompleteClick(Sender: TObject);
begin
  inherited;
  grdOperations.RootLevelOptions.DetailTabsPosition := dtpNone;

  lvLateInstall.Visible := True;
  grdOperations.ActiveLevel := lvLateInstall;
  lvOperations.Visible := False;
  lvPOs.Visible := False;
  lvPOSchedule.Visible := False;
  lvWOs.Visible := False;
  lvLatePO.Visible := False;
//  lvEstimates.Visible := False;

  pnlLate.Visible := True;
  lblPOOrders.Visible := False;
  lblLateInstallStart.Visible := False;
  lblLateInstallComplete.Visible := True;
  lblLateMaterial.Visible := False;
  lblLateLabor.Visible := False;

  tvLateInstall.DataController.Filter.BeginUpdate;
  try
    tvLateInstall.DataController.Filter.Root.Clear;
    tvLateInstall.DataController.Filter.Root.AddItem(tvLateInstallSchedInstallComplete, foLess, Today, 'Today');
    tvLateInstall.DataController.Filter.Root.AddItem(tvLateInstallProductStage, foNotEqual, '03 - Sold', '03 - Sold');
    tvLateInstall.DataController.Filter.Root.AddItem(tvLateInstallProductStage, foNotEqual, '09 - Install Complete', '09 - Install Complete');
    tvLateInstall.DataController.Filter.Root.AddItem(tvLateInstallProductStage, foNotEqual, '10 - Job Review Complete', '10 - Job Review Complete');
    tvLateInstall.DataController.Filter.Root.AddItem(tvLateInstallProductStage, foNotEqual, '12 - Lost', '10 - Lost');
    tvLateInstall.DataController.Filter.Root.AddItem(tvLateInstallPart, foNotLike, '%CC%', 'Contract Changes');
  finally
    tvLateInstall.DataController.Filter.Active := True;
    tvLateInstall.DataController.Filter.EndUpdate;
  end;
  btnExpandAll.Click;
  SaveGridToRegistry(tvLateInstall);
end;

procedure TfrmOperations.btnLateLaborClick(Sender: TObject);
begin
  inherited;
  grdOperations.RootLevelOptions.DetailTabsPosition := dtpNone;

  grdOperations.ActiveLevel := lvLatePO;
  lvOperations.Visible := False;
  lvPOs.Visible := False;
  lvPOSchedule.Visible := True;
  lvWOs.Visible := False;
  lvLatePO.Visible := False;
  lvLateInstall.Visible := True;

  pnlLate.Visible := True;
  lblPOOrders.Visible := False;
  lblLateInstallStart.Visible := False;
  lblLateInstallComplete.Visible := False;
  lblLateMaterial.Visible := False;
  lblLateLabor.Visible := True;
  tvPOSchedule.DataController.Filter.BeginUpdate;
  try
    tvPOSchedule.DataController.Filter.Root.Clear;
    tvPOSchedule.DataController.Filter.Root.AddItem(tvPOScheduleInstallPO, foEqual, 'Labor', 'Labor');
    tvPOSchedule.DataController.Filter.Root.AddItem(tvPOScheduleInstallStartDate, foLess, today, 'Today');
    tvPOSchedule.DataController.Filter.Root.AddItem(tvPOSchedulePOStage, foNotEqual, '07 - Install Start', '07 - Install Start');
    tvPOSchedule.DataController.Filter.Root.AddItem(tvPOSchedulePOStage, foNotEqual, '08 - Install Complete', '08 - Install Complete');
    tvPOSchedule.DataController.Filter.Root.AddItem(tvPOSchedulePOStage, foNotEqual, '10 - PO Paid', '10 - PO Paid');
    tvPOSchedule.DataController.Filter.Root.AddItem(tvPOSchedulePOStage, foNotEqual, '11 - PO Cancelled', '11 - PO Cancelled');
  finally
    tvPOSchedule.DataController.Filter.Active := True;
    tvPOSchedule.DataController.Filter.EndUpdate;
  end;
end;

procedure TfrmOperations.btnLateMaterialClick(Sender: TObject);
begin
  inherited;
  grdOperations.RootLevelOptions.DetailTabsPosition := dtpNone;

  grdOperations.ActiveLevel := lvLatePO;
  lvOperations.Visible := False;
  lvPOs.Visible := False;
  lvPOSchedule.Visible := True;
  lvWOs.Visible := False;
  lvLatePO.Visible := False;
  lvLateInstall.Visible := True;

  pnlLate.Visible := True;
  lblPOOrders.Visible := False;
  lblLateInstallStart.Visible := False;
  lblLateInstallComplete.Visible := False;
  lblLateMaterial.Visible := True;
  lblLateLabor.Visible := False;
//  btnResetGrid.Click;
//  btnExpandAll.Click;


  tvPOSchedule.DataController.Filter.BeginUpdate;
  try
    tvPOSchedule.DataController.Filter.Root.Clear;
    tvPOSchedule.DataController.Filter.Root.AddItem(tvPOScheduleInstallPO, foEqual, 'Material', 'Material');
    tvPOSchedule.DataController.Filter.Root.AddItem(tvPOScheduleMaterialsScheduledDate, foLess, today, 'Today');
    tvPOSchedule.DataController.Filter.Root.AddItem(tvPOSchedulePOStage, foNotEqual, '05 - PO Material Received', '05 - PO Material Received');
    tvPOSchedule.DataController.Filter.Root.AddItem(tvPOSchedulePOStage, foNotEqual, '06 - PO Material Del. to Job', '06 - PO Material Del. to Job');
    tvPOSchedule.DataController.Filter.Root.AddItem(tvPOSchedulePOStage, foNotEqual, '10 - PO Paid', '10 - PO Paid');
    tvPOSchedule.DataController.Filter.Root.AddItem(tvPOSchedulePOStage, foNotEqual, '11 - PO Cancelled', '11 - PO Cancelled');
  finally
    tvPOSchedule.DataController.Filter.Active := True;
    tvPOSchedule.DataController.Filter.EndUpdate;
  end;
end;

procedure TfrmOperations.btnLatePOClick(Sender: TObject);
begin
  inherited;
  grdOperations.RootLevelOptions.DetailTabsPosition := dtpNone;

  lvLatePO.Visible := True;
  grdOperations.ActiveLevel := lvLatePO;

  lvOperations.Visible := False;
  lvPOs.Visible := False;
  lvPOSchedule.Visible := False;
  lvWOs.Visible := False;
//  lvEstimates.Visible := False;

  lvLateInstall.Visible := False;

  pnlLate.Visible := True;
  lblLateInstallComplete.Visible := False;
  lblLateInstallStart.Visible := False;
  lblLateLabor.Visible := False;
  lblLateMaterial.Visible := False;
  lblPOOrders.Visible := True;

  btnResetGrid.Click;
  btnExpandAll.Click;
end;

procedure TfrmOperations.btnMaterialDeliveryClick(Sender: TObject);
var
  AItemList: TcxFilterCriteriaItemList;
  I: Integer;
begin
  inherited;
  btnResetGrid.Click;
  tvPOScheduleInstallPO.GroupIndex := -1;

  tvPOSchedule.DataController.Filter.BeginUpdate;
  try
    tvPOSchedule.DataController.Filter.Root.Clear;
    AItemList := tvPOSchedule.DataController.Filter.Root.AddItemList(fboOr);
    AItemList.AddItem(tvPOSchedulePOStage, foEqual, '01 - PO Issued','01 - PO Issued');
    AItemList.AddItem(tvPOSchedulePOStage, foEqual, '02 - PO Sent to Vendor','02 - PO Sent to Vendor');
    AItemList.AddItem(tvPOSchedulePOStage, foEqual, '03 - PO Ack. by Vendor','03 - PO Ack. by Vendor');
    AItemList.AddItem(tvPOSchedulePOStage, foEqual, '04 - PO Complete','04 - PO Complete');
    AItemList.AddItem(tvPOSchedulePOStage, foEqual, '05 - PO Material Received','05 - PO Material Received');

    AItemList := tvPOSchedule.DataController.Filter.Root.AddItemList(fboAnd);
    AItemList.AddItem(tvPOScheduleInstallPO, foEqual, 'Material','Material');
  finally
    tvPOSchedule.DataController.Filter.Active := True;
    tvPOSchedule.DataController.Filter.EndUpdate;
  end;

  tvPOScheduleMaterialDeliveryDate.GroupIndex := 0;
  tvPOScheduleMaterialDeliveryDate.Tag := 0;
  tvPOScheduleProductLine.SortOrder := dxCore.soDescending;
  tvPOScheduleProductLine.SortIndex := 1;

  for I := 0 to tvPOSchedule.ColumnCount - 1 do
  begin
    tvPOSchedule.Columns[i].Visible := False;
  end;


  tvPOScheduleJobNum.Visible := True;
  tvPOSchedulePart.Visible := True;
  tvPOScheduleProductLine.Visible := True;
  tvPOScheduleContractor.Visible := True;
  tvPOScheduleJob_Name.Visible := True;
  tvPOScheduleProductStageDate.Visible := True;
  tvPOSchedulePONumMain.Visible := True;
  tvPOScheduleSplitCount.Visible := True;
  tvPOSchedulePOStage.Visible := True;
  tvPOScheduleVendor.Visible := True;
  tvPOScheduleMaterialsScheduledDate.Visible := True;
  tvPOScheduleMaterialDeliveryDate.Visible := True;
  tvPOScheduleWeeksOut.Visible := True;
  tvPOScheduleDescription.Visible := True;
  tvPOScheduleEstimatedArrivalDate.Visible := True;
  tvPOScheduleAmount.Visible := True;
  tvPOScheduleWOID.Visible := True;

  tvPOScheduleJobNum.Index := 0;
  tvPOSchedulePart.Index := 1;
  tvPOScheduleProductLine.Index := 2;
  tvPOScheduleContractor.Index := 3;
  tvPOScheduleJob_Name.Index := 4;
  tvPOScheduleProductStageDate.Index := 5;
  tvPOSchedulePONumMain.Index := 6;
  tvPOScheduleSplitCount.Index := 7;
  tvPOSchedulePOStage.Index := 8;
  tvPOScheduleVendor.Index := 9;
  tvPOScheduleMaterialsScheduledDate.Index := 10;
  tvPOScheduleMaterialDeliveryDate.Index := 11;
  tvPOScheduleWeeksOut.Index := 12;
  tvPOScheduleDescription.Index := 13;
  tvPOScheduleEstimatedArrivalDate.Index := 14;
  tvPOScheduleAmount.Index := 15;
  tvPOScheduleWOID.Index := 16;

  tvPOSchedule.DataController.Groups.FullExpand;
end;

procedure TfrmOperations.btnRefreshGridClick(Sender: TObject);
begin
  inherited;
  GetLatePOCount;
  GetLateInstallStart;
  GetLateInstallComplete;
end;

procedure TfrmOperations.Clear1Click(Sender: TObject);
var
  CurrentView: TcxGridDBTableView;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdOperations.ActiveLevel.GridView);
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
end;

procedure TfrmOperations.Clear2Click(Sender: TObject);
var
  CurrentView: TcxGridDBTableView;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdOperations.ActiveView);
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := cGroupByYear;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
end;

procedure TfrmOperations.edtJobSearchKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then
  begin
    if (Length(edtJobSearch.Text) > 0) then JobSearch(edtJobSearch.Text);
  end;
end;

procedure TfrmOperations.edtPOSearchKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then
  begin
    if (Length(edtPOSearch.Text) > 0) then POSearch(edtPOSearch.Text);
  end;
end;

procedure TfrmOperations.edtWOSearchKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then
  begin
    if (Length(edtWOSearch.Text) > 0) then WOSearch(edtWOSearch.Text);
  end;
end;

function TfrmOperations.EndDateOfQuarter(ADate: TDateTime;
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

procedure TfrmOperations.ExecuteApp(sAppName, sPath: String);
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

procedure TfrmOperations.FormCreate(Sender: TObject);
begin
  FormRev := '2.8k';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmOperations.FormShow(Sender: TObject);
var
  POFilter, POScheduleFilter: TcxFilterCriteriaItemList;
  sToday: String;
begin
  inherited;
  lvEstimates.Visible := False;
//  tvEstimatesFloorStage.Styles.Header := gasBinder.styFlooring;
//  tvEstimatesCounterTopStage.Styles.Header := gasBinder.stySolidSurface;
//  tvEstimatesTileStage.Styles.Header := gasBinder.styTile;
//  tvEstimatesWoodStage.Styles.Header := gasBinder.styWood;
//  tvEstimatesCarpetStage.Styles.Header := gasBinder.styCarpet;

//  gbPOSearch.Left := gbJobSearch.Left;
//  gbWOSearch.Left := gbJobSearch.Left;

  grdOperations.RootLevelOptions.DetailTabsPosition := dtpTop;

  lvOperations.Visible := True;
  lvPOs.Visible := True;
  lvPOSchedule.Visible := True;
  lvWOs.Visible := True;
//  lvEstimates.Visible := True;

  lvLatePO.Visible := False;
  lvLateInstall.Visible := False;

  pnlLate.Visible := False;
  lblLateInstallComplete.Visible := False;
  lblLateInstallStart.Visible := False;
  lblLateLabor.Visible := False;
  lblLateMaterial.Visible := False;
  lblPOOrders.Visible := False;

  tvOperations.DataController.Filter.BeginUpdate;
  try
    tvOperations.DataController.Filter.Root.Clear;
    tvOperations.DataController.Filter.Root.AddItem(tvOperationsProcessSteps, foNotEqual, '3.1 Request Measure', '3.1 Request Measure');
    tvOperations.DataController.Filter.Root.AddItem(tvOperationsProcessSteps, foNotEqual, '3.5 Answer Sales Issues', '3.5 Answer Sales Issues');
    tvOperations.DataController.Filter.Root.AddItem(tvOperationsProcessSteps, foNotEqual, '3.7 Finalize', '3.7 Finalize');
    tvOperations.DataController.Filter.Root.AddItem(tvOperationsProductStage, foNotEqual, '09 - Install Complete', '09 - Install Complete');
    tvOperations.DataController.Filter.Root.AddItem(tvOperationsProductStage, foNotEqual, '10 - Job Review Complete', '10 - Job Review Complete');
    tvOperations.DataController.Filter.Root.AddItem(tvOperationsProductStage, foNotEqual, '12 - Lost', '12 - Lost');
    tvOperations.DataController.Filter.Root.AddItem(tvOperationsPart, foNotLike, '%CC%', 'Contract Changes');
  finally
    tvOperations.DataController.Filter.Active := True;
    tvOperations.DataController.Filter.EndUpdate;
  end;

  tvPOs.DataController.Filter.BeginUpdate;
  try
    tvPOs.DataController.Filter.Root.Clear;
    POFilter := tvPOs.DataController.Filter.Root.AddItemList(fboOr);
    POFilter.AddItem(tvPOsPOStage, foEqual, '01 - PO Issued', '01 - PO Issued');
    POFilter.AddItem(tvPOsPOStage, foEqual, '02 - PO Sent to Vendor', '02 - PO Sent to Vendor');
    POFilter.AddItem(tvPOsPOStage, foEqual, '03 - PO Ack. by Vendor', '03 - PO Ack. by Vendor');
    POFilter.AddItem(tvPOsPOStage, foEqual, '04 - PO Complete', '04 - PO Complete');
    POFilter.AddItem(tvPOsPOStage, foEqual, '05 - PO Material Received', '05 - PO Material Received');
    POFilter.AddItem(tvPOsPOStage, foEqual, '07 - Install Start', '07 - Install Start');
  finally
    tvPOs.DataController.Filter.Active := True;
    tvPOs.DataController.Filter.EndUpdate;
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

  tvLatePO.DataController.Filter.BeginUpdate;
  try
    tvLatePO.DataController.Filter.Root.Clear;
    tvLatePO.DataController.Filter.Root.AddItem(tvLatePoPOOrdersLate, foGreater, '0', '0');
    tvLatePO.DataController.Filter.Root.AddItem(tvLatePOProductStage, foNotEqual, '03 - Sold', '03 - Sold');
    tvLatePO.DataController.Filter.Root.AddItem(tvLatePOProductStage, foNotEqual, '09 - Install Complete', '09 - Install Complete');
    tvLatePO.DataController.Filter.Root.AddItem(tvLatePOProductStage, foNotEqual, '12 - Lost', '12 - Lost');
    tvLatePO.DataController.Filter.Root.AddItem(tvLatePOPart, foNotLike, '%CC%', 'Contract Changes');
    tvLatePO.DataController.Filter.Root.AddItem(tvLatePOProductLine, foNotEqual, 'Window Covering', 'Window Covering');
  finally
    tvLatePO.DataController.Filter.Active := True;
    tvLatePO.DataController.Filter.EndUpdate;
  end;

  tvWOs.DataController.Filter.BeginUpdate;
  try
    tvWOs.DataController.Filter.Root.Clear;
    tvWOs.DataController.Filter.Root.AddItem(tvWOsCancelledDate, foEqual,NULL ,'Not Cancelled');
    tvWOs.DataController.Filter.Root.AddItem(tvWOsCompleteDate, foEqual,NULL ,'Not Completed');
  finally
    tvWOs.DataController.Filter.Active := True;
    tvWOs.DataController.Filter.EndUpdate;
  end;

  tvEstimates.DataController.Filter.BeginUpdate;
  try
    tvEstimates.DataController.Filter.Root.Clear;
    tvEstimates.DataController.Filter.Root.AddItem(tvEstimatesEstimateStage, foNotEqual, '03 - Estimate Reviewed', '03 - Estimate Reviewed');
  finally
    tvEstimates.DataController.Filter.Active := True;
    tvEstimates.DataController.Filter.EndUpdate;
  end;

  sToday := DateToStr(Date);
  tvVendorSchedule.DataController.Filter.BeginUpdate;
  try
    tvVendorSchedule.DataController.Filter.Root.Clear;
    tvVendorSchedule.DataController.Filter.Root.AddItem(tvVendorScheduleInstallCompleteDate, foNotEqual, NULL, 'Install Complete');
    tvVendorSchedule.DataController.Filter.Root.AddItem(tvVendorScheduleCabinetCommittedDelivery, foGreaterEqual, sToday, 'Today');
  finally
    tvVendorSchedule.DataController.Filter.Active := True;
    tvVendorSchedule.DataController.Filter.EndUpdate;
  end;

  tvLateInstall.DataController.Filter.BeginUpdate;
  try
    tvLateInstall.DataController.Filter.Root.Clear;
    tvLateInstall.DataController.Filter.Root.AddItem(tvLateInstallSchedInstallStart, foLess, Today, 'Today');
    tvLateInstall.DataController.Filter.Root.AddItem(tvLateInstallProductStage, foNotEqual, '03 - Sold', '03 - Sold');
    tvLateInstall.DataController.Filter.Root.AddItem(tvLateInstallProductStage, foNotEqual, '08 - Install Start', '08 - Install Start');
    tvLateInstall.DataController.Filter.Root.AddItem(tvLateInstallProductStage, foNotEqual, '09 - Install Complete', '09 - Install Complete');
    tvLateInstall.DataController.Filter.Root.AddItem(tvLateInstallProductStage, foNotEqual, '10 - Job Review Complete', '10 - Job Review Complete');
    tvLateInstall.DataController.Filter.Root.AddItem(tvLateInstallProductStage, foNotEqual, '12 - Lost', '10 - Lost');
    tvLateInstall.DataController.Filter.Root.AddItem(tvLateInstallPart, foNotLike, '%CC%', 'Contract Changes');
  finally
    tvLateInstall.DataController.Filter.Active := True;
    tvLateInstall.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvLateInstall);
  SaveGridToRegistry(tvOperations);
  SaveGridToRegistry(tvPOs);
  SaveGridToRegistry(tvWOs);
  SaveGridToRegistry(tvPOSchedule);
  SaveGridToRegistry(tvLatePO);
  SaveGridToRegistry(tvEstimates);
  SaveGridToRegistry(tvVendorSchedule);

  StartTime := Now;
  GetTimelines;
  btnExpandAll.Click;
  TotalTime:= SecondsBetween(StartTime, Now);
  Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');
end;

function TfrmOperations.GetDateQuarterValue(ADate: TDateTime): String;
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

procedure TfrmOperations.GetTimelines;
begin
  Screen.Cursor := crSQLWait;
  StartTime := Now;
  qryJobSchedule.Close;
  qryJobSchedule.Open;
  TotalTime:= SecondsBetween(StartTime, Now);
  Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');
  Screen.Cursor := crDefault;
  GetLatePOCount;
  GetLateInstallStart;
  GetLateInstallComplete;
end;

procedure TfrmOperations.GFCIssues1Click(Sender: TObject);
var
  iRecordID, iJobID, iProductID, iProductLineID : Integer;
  frmProductGFCIssuesDEF: TfrmProductGFCIssuesDEF;
begin
  inherited;
  if tvOperations.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crSQLWait;
  iRecordID := tvOperations.Controller.SelectedRecords[0].RecordIndex;
  iJobID := StrToIntDef(VarToStr(tvOperations.DataController.GetValue(iRecordID, tvOperationsID.Index)),0);
  iProductID := StrToIntDef(VarToStr(tvOperations.DataController.GetValue(iRecordID, tvOperationsProductID.Index)),0);
  iProductLineID := StrToIntDef(VarToStr(tvOperations.DataController.GetValue(iRecordID, tvOperationsProductLineID.Index)),0);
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

procedure TfrmOperations.grdOperationsActiveTabChanged(Sender: TcxCustomGrid;
  ALevel: TcxGridLevel);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  btnLatePO.Visible := False;
  btnLateInstallStart.Visible := False;
  btnLateInstallComplete.Visible := False;
  btnLateMaterial.Visible := False;
  btnLateLabor.Visible := False;
  btnMaterialDelivery.Visible := False;

  if ALevel = lvOperations then
  begin
    StartTime := Now;
    if not(qryJobSchedule.Active) then GetTimelines;
    TotalTime:= SecondsBetween(StartTime, Now);
    Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');
    gbJobSearch.Visible := True;
    gbPOSearch.Visible := False;
    gbWOSearch.Visible := False;
    gbJobSearch.Align := alLeft;

    tvOperations.DataController.Groups.FullExpand;
    btnLatePO.Visible := True;
    btnLateInstallStart.Visible := True;
    btnLateInstallComplete.Visible := True;
  end
  else
  if ALevel = lvPOs then
  begin
    StartTime := Now;
    if not(qryPOs.Active) then qryPOs.Open;
    TotalTime:= SecondsBetween(StartTime, Now);
    Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');
    gbJobSearch.Visible := True;
    gbJobSearch.Align := alLeft;
    gbPOSearch.Visible := True;
    gbPOSearch.Align := alLeft;
    gbWOSearch.Visible := False;
    tvPOs.DataController.Groups.FullExpand;
  end
  else
  if ALevel = lvPOSchedule then
  begin
    StartTime := Now;
    if not(qryPOSchedule.Active) then qryPOSchedule.Open;
    TotalTime:= SecondsBetween(StartTime, Now);
    Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');
    gbJobSearch.Visible := True;
    gbJobSearch.Align := alLeft;
    gbPOSearch.Visible := True;
    gbPOSearch.Align := alLeft;
    gbWOSearch.Visible := False;
    tvPOSchedule.DataController.Groups.FullExpand;
    btnLateMaterial.Visible := True;
    btnLateLabor.Visible := True;
    btnMaterialDelivery.Visible := True;
  end
  else
  if ALevel = lvWOs then
  begin
    StartTime := Now;
    if not(qryWOs.Active) then qryWOs.Open;
    TotalTime:= SecondsBetween(StartTime, Now);
    Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');
    gbJobSearch.Visible := True;
    gbJobSearch.Align := alLeft;
    gbPOSearch.Visible := False;
    gbWOSearch.Visible := True;
    gbWOSearch.Align := alLeft;
    tvWOs.DataController.Groups.FullExpand;
  end
  else
  if ALevel = lvEstimates then
  begin
    StartTime := Now;
    if not(qryEstimates.Active) then qryEstimates.Open;
    TotalTime:= SecondsBetween(StartTime, Now);
    Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');
    gbJobSearch.Visible := False;
    gbPOSearch.Visible := False;
    gbWOSearch.Visible := False;
    tvEstimates.DataController.Groups.FullExpand;
  end
  else
  if ALevel = lvVendorSchedule then
  begin
    StartTime := Now;
    if not(qryVendorSchedule.Active) then qryVendorSchedule.Open;
    TotalTime:= SecondsBetween(StartTime, Now);
    Self.ShowStatusMsg('Grid loaded in '+ IntToStr(TotalTime) + ' seconds');
    tvVendorSchedule.DataController.Groups.FullExpand;
    tvVendorSchedule.Controller.FocusedRowIndex := 0;
  end;

  Screen.Cursor := crDefault;
end;

procedure TfrmOperations.GroupByDayMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdOperations.ActiveLevel.GridView);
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

procedure TfrmOperations.GroupByMonthMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdOperations.ActiveLevel.GridView);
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

procedure TfrmOperations.GroupByQuarterMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdOperations.ActiveLevel.GridView);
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

procedure TfrmOperations.GroupByWeekMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdOperations.ActiveLevel.GridView);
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

procedure TfrmOperations.GroupYearMeetClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdOperations.ActiveLevel.GridView);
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

procedure TfrmOperations.InstallComplete1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmPDSInstallCompleteReport.exe');
end;

procedure TfrmOperations.JobSchedule1Click(Sender: TObject);
var
  iRecordID : integer;
  sJobID, sProjectID: String;
  frmOperationsJobSchedule : TfrmOperationsJobSchedule;
  FBookMark : TBookmark;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  FBookMark := TcxGridDBTableView(grdOperations.ActiveView).DataController.DataSet.BookMark;
  iRecordID := tvLatePO.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvLatePO.DataController.GetValue(iRecordID, tvLatePOID.Index));
  sProjectID := VarToStr(tvLatePO.DataController.GetValue(iRecordID, tvLatePOProjectID.Index));

  frmOperationsJobSchedule := TfrmOperationsJobSchedule.Create(self);
  try
    frmOperationsJobSchedule.JobID := StrToIntDef(sJobID,0);
    frmOperationsJobSchedule.ProjectID := StrToIntDef(sProjectID,0);
    frmOperationsJobSchedule.UserID := gasBinder.UserID;
    frmOperationsJobSchedule.ShowModal;
  finally
    frmOperationsJobSchedule.Release;
    GetTimelines;
    btnExpandAll.Click;

    TcxGridDBTableView(grdOperations.ActiveView).DataController.DataSet.BookMark := FBookMark;
    tvLatePO.DataController.Search.Locate(tvLatePOID.Index, sJobID);
    Screen.Cursor := crDefault;
  end;end;

procedure TfrmOperations.JobSchedule2Click(Sender: TObject);
var
  frmProductPurchaseOrders: TfrmProductPurchaseOrders;
  iRecordID : integer;
  sJobID, sProductLineID: String;
  FBookMark : TBookmark;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  FBookMark := TcxGridDBTableView(grdOperations.ActiveView).DataController.DataSet.BookMark;
  iRecordID := tvLatePO.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvLatePO.DataController.GetValue(iRecordID, tvLatePOID.Index));
  sProductLineID := VarToStr(tvLatePO.DataController.GetValue(iRecordID, tvLatePOProductLineID.Index));

  frmProductPurchaseOrders := TfrmProductPurchaseOrders.Create(Self);
  try
    frmProductPurchaseOrders.JobID := StrToIntDef(sJobID,0);
    frmProductPurchaseOrders.ProductLineID := StrToIntDef(sProductLineID,0);
    frmProductPurchaseOrders.UserID := gasBinder.UserID;;
    frmProductPurchaseOrders.Operations := True;
    frmProductPurchaseOrders.ShowModal;
  finally
    frmProductPurchaseOrders.Release;
    GetTimelines;
    btnExpandAll.Click;

    TcxGridDBTableView(grdOperations.ActiveView).DataController.DataSet.BookMark := FBookMark;
    tvLatePO.DataController.Search.Locate(tvLatePOID.Index, sJobID);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmOperations.JobSchedule3Click(Sender: TObject);
var
  iRecordID : integer;
  sJobID, sProjectID: String;
  frmOperationsJobSchedule : TfrmOperationsJobSchedule;
  FBookMark : TBookmark;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  FBookMark := TcxGridDBTableView(grdOperations.ActiveView).DataController.DataSet.BookMark;
  iRecordID := tvOperations.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvOperations.DataController.GetValue(iRecordID, tvOperationsID.Index));
  sProjectID := VarToStr(tvOperations.DataController.GetValue(iRecordID, tvOperationsProjectID.Index));

  frmOperationsJobSchedule := TfrmOperationsJobSchedule.Create(self);
  try
    frmOperationsJobSchedule.JobID := StrToIntDef(sJobID,0);
    frmOperationsJobSchedule.ProjectID := StrToIntDef(sProjectID,0);
    frmOperationsJobSchedule.UserID := gasBinder.UserID;
    frmOperationsJobSchedule.ShowModal;
  finally
    frmOperationsJobSchedule.Release;
    GetTimelines;
    btnExpandAll.Click;

    TcxGridDBTableView(grdOperations.ActiveView).DataController.DataSet.BookMark := FBookMark;
    tvOperations.DataController.Search.Locate(tvOperationsID.Index, sJobID);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmOperations.JobSchedule4Click(Sender: TObject);
var
  iRecordID : integer;
  sJobID, sProjectID: String;
  frmOperationsJobSchedule : TfrmOperationsJobSchedule;
  FBookMark : TBookmark;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  FBookMark := TcxGridDBTableView(grdOperations.ActiveView).DataController.DataSet.BookMark;
  iRecordID := tvLateInstall.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvLateInstall.DataController.GetValue(iRecordID, tvLateInstallID.Index));
  sProjectID := VarToStr(tvLateInstall.DataController.GetValue(iRecordID, tvLateInstallProjectID.Index));

  frmOperationsJobSchedule := TfrmOperationsJobSchedule.Create(self);
  try
    frmOperationsJobSchedule.JobID := StrToIntDef(sJobID,0);
    frmOperationsJobSchedule.ProjectID := StrToIntDef(sProjectID,0);
    frmOperationsJobSchedule.UserID := gasBinder.UserID;
    frmOperationsJobSchedule.ShowModal;
  finally
    frmOperationsJobSchedule.Release;
    GetTimelines;
    btnExpandAll.Click;

    TcxGridDBTableView(grdOperations.ActiveView).DataController.DataSet.BookMark := FBookMark;
    tvLateInstall.DataController.Search.Locate(tvLateInstallID.Index, sJobID);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmOperations.JobSearch(const aSearch: String);
var
  FID, FJobID, FSearchProductLineID: Integer;
  frmProductLines: TfrmProductLines;
begin
  Screen.Cursor := crSQLWait;
  if FindOperationsJob(edtJobSearch.Text, FID, FJobID, FSearchProductLineID) then
  begin
    frmProductLines := TfrmProductLines.Create(Self);
    try
      frmProductLines.JobID := FJobID;
      frmProductLines.UserID := gasBinder.UserID;
      frmProductLines.ShowAppliance :=  FSearchProductLineID = 2;
      frmProductLines.ShowCounterTop := FSearchProductLineID = 3;
      frmProductLines.ShowFloor := False;
      frmProductLines.ShowTile := FSearchProductLineID = 5;
      frmProductLines.ShowWood := FSearchProductLineID = 6;
      frmProductLines.ShowCarpet := FSearchProductLineID = 7;
      frmProductLines.ShowWindow := FSearchProductLineID = 8;
      frmProductLines.ShowDesign := FSearchProductLineID = 9;
      frmProductLines.Operations := True;
      frmProductLines.ShowModal;
    finally
      frmProductLines.Release;
    end;
  end;
  Screen.Cursor := crDefault;
  btnRefreshGrid.Click;
end;

procedure TfrmOperations.GetLatePOCount;
begin
  TimerLatePOBlinkRate.Enabled := False;
  btnLatePO.Font.Style := [];
  qryLatePOOrdersCount.Close;
  qryLatePOOrdersCount.Open;
  if qryLatePOOrdersCount.RecordCount = 1 then
  begin
    btnLatePO.Caption := 'Late PO Orders (' + qryLatePOOrdersCount.Fields[0].AsString + ')';
    if qryLatePOOrdersCount.Fields[0].AsInteger > 0 then
    begin
      timerLatePOBlinkRate.Enabled := true;
      btnLatePO.Font.Style := [fsBold];
    end;
  end;
  qryLatePOOrdersCount.Close;
end;

procedure TfrmOperations.GetLateInstallComplete;
begin
  timerLateCompleteBlinkRate.Enabled := False;
  btnLateInstallComplete.Font.Style := [];
  qryLateInstallComplete.Close;
  qryLateInstallComplete.Open;
  if qryLateInstallComplete.RecordCount = 1 then
    btnLateInstallComplete.Caption := 'Late Sched. Install Complete (' + qryLateInstallComplete.Fields[0].AsString + ')';
    if qryLateInstallComplete.Fields[0].AsInteger > 0 then
    begin
      timerLateCompleteBlinkRate.Enabled := true;
      btnLateInstallComplete.Font.Style := [fsBold];
    end;
  qryLateInstallComplete.Close;
end;

procedure TfrmOperations.GetLateInstallStart;
begin
  timerLateStartBlinkRate.Enabled := False;
  btnLateInstallStart.Font.Style := [];
  qryLateInstallStart.Close;
  qryLateInstallStart.Open;
  if qryLateInstallStart.RecordCount = 1 then
    btnLateInstallStart.Caption := 'Late Sched. Install Start (' + qryLateInstallStart.Fields[0].AsString + ')';
    if qryLateInstallStart.Fields[0].AsInteger > 0 then
    begin
      timerLateStartBlinkRate.Enabled := true;
      btnLateInstallStart.Font.Style := [fsBold];
    end;
  qryLateInstallStart.Close;
end;

procedure TfrmOperations.LaunchReports(const sFile: string);
begin
  Screen.Cursor := crHourGlass;
  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + gasBinder.UserID
     + ' AutoUpdate=True',
     ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

procedure TfrmOperations.MenuItem1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdOperations.ActiveView);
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

procedure TfrmOperations.MenuItem2Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdOperations.ActiveView);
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

procedure TfrmOperations.MenuItem3Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdOperations.ActiveView);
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

procedure TfrmOperations.MenuItem4Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdOperations.ActiveView);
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

procedure TfrmOperations.MenuItem5Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdOperations.ActiveView);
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

procedure TfrmOperations.MenuItem6Click(Sender: TObject);
var
  frmProductPurchaseOrders: TfrmProductPurchaseOrders;
  iRecordID : integer;
  sPONum, sJobID, sProductLineID: String;
  FBookMark : TBookmark;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  FBookMark := TcxGridDBTableView(grdOperations.ActiveView).DataController.DataSet.BookMark;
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
    GetTimelines;
    btnExpandAll.Click;

    TcxGridDBTableView(grdOperations.ActiveView).DataController.DataSet.BookMark := FBookMark;
    tvPOSchedule.DataController.Search.Locate(tvPOSchedulePONum.Index, sPONum);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmOperations.MenuItem7Click(Sender: TObject);
var
  frmProductPurchaseOrders: TfrmProductPurchaseOrders;
  iRecordID : integer;
  sPONum, sJobID, sProductLineID: String;
  FBookMark : TBookmark;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  FBookMark := TcxGridDBTableView(grdOperations.ActiveView).DataController.DataSet.BookMark;
  iRecordID := tvPOs.Controller.SelectedRecords[0].RecordIndex;
  sPONum := VarToStr(tvPOs.DataController.GetValue(iRecordID, tvPOsPONum.Index));
  sJobID := VarToStr(tvPOs.DataController.GetValue(iRecordID, tvPOsJobID.Index));
  sProductLineID := VarToStr(tvPOs.DataController.GetValue(iRecordID, tvPOsProductLineID.Index));

  frmProductPurchaseOrders := TfrmProductPurchaseOrders.Create(self);
  try
    frmProductPurchaseOrders.JobID := StrToIntDef(sJobID,0);
    frmProductPurchaseOrders.ProductLineID := StrToIntDef(sProductLineID,0);
    frmProductPurchaseOrders.UserID := gasBinder.UserID;
    frmProductPurchaseOrders.Operations := True;
    frmProductPurchaseOrders.ShowModal;
  finally
    frmProductPurchaseOrders.Release;
    GetTimelines;
    btnExpandAll.Click;

    TcxGridDBTableView(grdOperations.ActiveView).DataController.DataSet.BookMark := FBookMark;
    tvPOs.DataController.Search.Locate(tvPOsPONum.Index, sPONum);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmOperations.MenuItem8Click(Sender: TObject);
var
  frmProductWorkOrders: TfrmProductWorkOrders;
  iRecordID : integer;
  sWONum, sJobID, sProductLineID: String;
  FBookMark : TBookmark;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  FBookMark := TcxGridDBTableView(grdOperations.ActiveView).DataController.DataSet.BookMark;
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
    GetTimelines;
    btnExpandAll.Click;

    TcxGridDBTableView(grdOperations.ActiveView).DataController.DataSet.BookMark := FBookMark;
    tvPOSchedule.DataController.Search.Locate(tvPOScheduleWOID.Index, sWONum);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmOperations.OperationsOverviewReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmOperationsOverviewReport.exe');
end;

procedure TfrmOperations.PDSCalendar1Click(Sender: TObject);
var
  frmPDSCalendar: TfrmPDSCalendar;
begin
  inherited;
  frmPDSCalendar := TfrmPDSCalendar.Create(Self);
  try
    frmPDSCalendar.ShowModal;
  finally
    frmPDSCalendar.Release;
  end;
end;

procedure TfrmOperations.PDSRevenueForecastReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmPDSRevenueForecastReport.exe');
end;

procedure TfrmOperations.pmPOPopup(Sender: TObject);
var
  iRecordID : integer;
  sWOs: String;
begin
  inherited;
  iRecordID := tvPOs.Controller.SelectedRecords[0].RecordIndex;
  sWOs := VarToStr(tvPOs.DataController.GetValue(iRecordID, tvPOsWOID.Index));
  ShowWO1.Enabled := not((Length(sWos) = 0) or (sWOs = '0'));
end;

procedure TfrmOperations.pmPOSchedulePopup(Sender: TObject);
var
  iRecordID : integer;
  sWOs: String;
begin
  inherited;
  iRecordID := tvPOSchedule.Controller.SelectedRecords[0].RecordIndex;
  sWOs := VarToStr(tvPOSchedule.DataController.GetValue(iRecordID, tvPOScheduleWOID.Index));
  MenuItem8.Enabled := not((Length(sWos) = 0) or (sWOs = '0'));
end;

procedure TfrmOperations.pmLateInstallPopup(Sender: TObject);
var
  iRecordID : integer;
  sJobID, sProjectID: String;
  frmOperationsJobSchedule : TfrmOperationsJobSchedule;
  FBookMark : TBookmark;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  FBookMark := TcxGridDBTableView(grdOperations.ActiveView).DataController.DataSet.BookMark;
  iRecordID := tvLateInstall.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvLateInstall.DataController.GetValue(iRecordID, tvLateInstallID.Index));
  sProjectID := VarToStr(tvLateInstall.DataController.GetValue(iRecordID, tvLateInstallProjectID.Index));

  frmOperationsJobSchedule := TfrmOperationsJobSchedule.Create(self);
  try
    frmOperationsJobSchedule.JobID := StrToIntDef(sJobID,0);
    frmOperationsJobSchedule.ProjectID := StrToIntDef(sProjectID,0);
    frmOperationsJobSchedule.UserID := gasBinder.UserID;
    frmOperationsJobSchedule.ShowModal;
  finally
    frmOperationsJobSchedule.Release;
    GetTimelines;
    btnExpandAll.Click;

    TcxGridDBTableView(grdOperations.ActiveView).DataController.DataSet.BookMark := FBookMark;
    tvLateInstall.DataController.Search.Locate(tvLateInstallID.Index, sJobID);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmOperations.pmLatePOPopup(Sender: TObject);
var
  iRecordID : integer;
  sJobID, sProjectID: String;
  frmOperationsJobSchedule : TfrmOperationsJobSchedule;
  FBookMark : TBookmark;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  FBookMark := TcxGridDBTableView(grdOperations.ActiveView).DataController.DataSet.BookMark;
  iRecordID := tvLatePO.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvLatePO.DataController.GetValue(iRecordID, tvLatePOID.Index));
  sProjectID := VarToStr(tvLatePO.DataController.GetValue(iRecordID, tvLatePOProjectID.Index));

  frmOperationsJobSchedule := TfrmOperationsJobSchedule.Create(self);
  try
    frmOperationsJobSchedule.JobID := StrToIntDef(sJobID,0);
    frmOperationsJobSchedule.ProjectID := StrToIntDef(sProjectID,0);
    frmOperationsJobSchedule.UserID := gasBinder.UserID;
    frmOperationsJobSchedule.ShowModal;
  finally
    frmOperationsJobSchedule.Release;
    GetTimelines;
    btnExpandAll.Click;

    TcxGridDBTableView(grdOperations.ActiveView).DataController.DataSet.BookMark := FBookMark;
    tvLatePO.DataController.Search.Locate(tvLatePOID.Index, sJobID);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmOperations.pmOperationsPopup(Sender: TObject);
var
  iRecordID : integer;
  sWOs: String;
begin
  inherited;
  iRecordID := tvOperations.Controller.SelectedRecords[0].RecordIndex;
  sWOs := VarToStr(tvOperations.DataController.GetValue(iRecordID, tvOperationsWOCount.Index));
  ShowWOs1.Enabled := not((Length(sWos) = 1) and (sWOs = '0'));
end;

procedure TfrmOperations.pnlToolBarDblClick(Sender: TObject);
begin
  inherited;
  lvWos.Visible := not(lvWos.Visible);
end;

procedure TfrmOperations.POOverviewReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmPOOverviewReport.exe');
end;

procedure TfrmOperations.POSearch(const aSearch: String);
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

procedure TfrmOperations.ProjectTimeline1Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;

  ExecuteApp('gmProjectTimeline.exe' + ' Key=pctToday'
     + ' User=' + gasBinder.UserID
     + ' AutoUpdate=True',
     ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

procedure TfrmOperations.SalesMeasureIssues1Click(Sender: TObject);
var
  iRecordID, iJobID, iProductID, iProductLineID : Integer;
  frmProductMeasureIssuesDEF: TfrmProductMeasureIssuesDEF;
begin
  inherited;
  if tvOperations.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crSQLWait;
  iRecordID := tvOperations.Controller.SelectedRecords[0].RecordIndex;
  iJobID := StrToIntDef(VarToStr(tvOperations.DataController.GetValue(iRecordID, tvOperationsID.Index)),0);
  iProductID := StrToIntDef(VarToStr(tvOperations.DataController.GetValue(iRecordID, tvOperationsProductID.Index)),0);
  iProductLineID := StrToIntDef(VarToStr(tvOperations.DataController.GetValue(iRecordID, tvOperationsProductLineID.Index)),0);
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

procedure TfrmOperations.ShowPOs1Click(Sender: TObject);
var
  frmProductPurchaseOrders: TfrmProductPurchaseOrders;
  iRecordID : integer;
  sJobID, sProductLineID: String;
  FBookMark : TBookmark;
begin
  inherited;
  if tvOperations.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crHourGlass;

  FBookMark := TcxGridDBTableView(grdOperations.ActiveView).DataController.DataSet.BookMark;
  iRecordID := tvOperations.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvOperations.DataController.GetValue(iRecordID, tvOperationsID.Index));
  sProductLineID := VarToStr(tvOperations.DataController.GetValue(iRecordID, tvOperationsProductLineID.Index));

  frmProductPurchaseOrders := TfrmProductPurchaseOrders.Create(Self);
  try
    frmProductPurchaseOrders.JobID := StrToIntDef(sJobID,0);
    frmProductPurchaseOrders.ProductLineID := StrToIntDef(sProductLineID,0);
    frmProductPurchaseOrders.UserID := gasBinder.UserID;
    frmProductPurchaseOrders.Operations := True;
    frmProductPurchaseOrders.ShowModal;
  finally
    frmProductPurchaseOrders.Release;
    GetTimelines;
    btnExpandAll.Click;

    TcxGridDBTableView(grdOperations.ActiveView).DataController.DataSet.BookMark := FBookMark;
    tvOperations.DataController.Search.Locate(tvOperationsID.Index, sJobID);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmOperations.ShowPOs2Click(Sender: TObject);
var
  frmProductPurchaseOrders: TfrmProductPurchaseOrders;
  iRecordID : integer;
  sJobID, sProductLineID: String;
  FBookMark : TBookmark;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  FBookMark := TcxGridDBTableView(grdOperations.ActiveView).DataController.DataSet.BookMark;
  iRecordID := tvLateInstall.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvLateInstall.DataController.GetValue(iRecordID, tvLateInstallID.Index));
  sProductLineID := VarToStr(tvLateInstall.DataController.GetValue(iRecordID, tvLateInstallProductLineID.Index));

  frmProductPurchaseOrders := TfrmProductPurchaseOrders.Create(Self);
  try
    frmProductPurchaseOrders.JobID := StrToIntDef(sJobID,0);
    frmProductPurchaseOrders.ProductLineID := StrToIntDef(sProductLineID,0);
    frmProductPurchaseOrders.UserID := gasBinder.UserID;;
    frmProductPurchaseOrders.Operations := True;
    frmProductPurchaseOrders.ShowModal;
  finally
    frmProductPurchaseOrders.Release;
    GetTimelines;
    btnExpandAll.Click;

    TcxGridDBTableView(grdOperations.ActiveView).DataController.DataSet.BookMark := FBookMark;
    tvLateInstall.DataController.Search.Locate(tvLateInstallID.Index, sJobID);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmOperations.ShowWO1Click(Sender: TObject);
var
  frmProductWorkOrders: TfrmProductWorkOrders;
  iRecordID : integer;
  sWONum, sJobID, sProductLineID: String;
  FBookMark : TBookmark;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  FBookMark := TcxGridDBTableView(grdOperations.ActiveView).DataController.DataSet.BookMark;
  iRecordID := tvPOs.Controller.SelectedRecords[0].RecordIndex;
  sWONum := VarToStr(tvPOs.DataController.GetValue(iRecordID, tvPOsWOID.Index));
  sJobID := VarToStr(tvPOs.DataController.GetValue(iRecordID, tvPOsJobID.Index));
  sProductLineID := VarToStr(tvPOs.DataController.GetValue(iRecordID, tvPOsProductLineID.Index));

  frmProductWorkOrders := TfrmProductWorkOrders.Create(self);
  try
    frmProductWorkOrders.JobID := StrToIntDef(sJobID,0);
    frmProductWorkOrders.ProductLineID := StrToIntDef(sProductLineID,0);
    frmProductWorkOrders.UserID := gasBinder.UserID;
    frmProductWorkOrders.Operations := True;
    frmProductWorkOrders.ShowModal;
  finally
    frmProductWorkOrders.Release;
    GetTimelines;
    btnExpandAll.Click;

    TcxGridDBTableView(grdOperations.ActiveView).DataController.DataSet.BookMark := FBookMark;
    tvPOs.DataController.Search.Locate(tvPOsWOID.Index, sWONum);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmOperations.ShowWOs1Click(Sender: TObject);
var
  frmProductWorkOrders: TfrmProductWorkOrders;
  iRecordID, FJobID, FProductLineID: integer;
begin
  inherited;

  Screen.Cursor := crHourglass;
  iRecordID := tvOperations.Controller.SelectedRecords[0].RecordIndex;
  FJobID := StrToIntDef(VarToStr(tvOperations.DataController.GetValue(iRecordID, tvOperationsID.Index)),0);
  FProductLineID := StrToIntDef(VarToStr(tvOperations.DataController.GetValue(iRecordID, tvOperationsProductLineID.Index)),0);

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

procedure TfrmOperations.ShowWos2Click(Sender: TObject);
var
  frmProductWorkOrders: TfrmProductWorkOrders;
  iRecordID, FJobID, FProductLineID: integer;
begin
  inherited;

  Screen.Cursor := crHourglass;
  iRecordID := tvLatePO.Controller.SelectedRecords[0].RecordIndex;
  FJobID := StrToIntDef(VarToStr(tvLatePO.DataController.GetValue(iRecordID, tvLatePOID.Index)),0);
  FProductLineID := StrToIntDef(VarToStr(tvLatePO.DataController.GetValue(iRecordID, tvLatePOProductLineID.Index)),0);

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

procedure TfrmOperations.ShowWOs3Click(Sender: TObject);
var
  frmProductWorkOrders: TfrmProductWorkOrders;
  iRecordID, FJobID, FProductLineID: integer;
begin
  inherited;

  Screen.Cursor := crHourglass;
  iRecordID := tvLateInstall.Controller.SelectedRecords[0].RecordIndex;
  FJobID := StrToIntDef(VarToStr(tvLateInstall.DataController.GetValue(iRecordID, tvLateInstallID.Index)),0);
  FProductLineID := StrToIntDef(VarToStr(tvLateInstall.DataController.GetValue(iRecordID, tvLateInstallProductLineID.Index)),0);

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

procedure TfrmOperations.SplitPOReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmPOSplitReport.exe');
end;

function TfrmOperations.StartMonthOfQuarter(const ADate: TDateTime): Integer;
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

procedure TfrmOperations.tvPOScheduleDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
  if not(lvPOSchedule.Visible) then exit;

  if (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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
  if (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByYear) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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

procedure TfrmOperations.tvPOScheduleDblClick(Sender: TObject);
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
      FBookMark := TcxGridDBTableView(grdOperations.ActiveView).DataController.DataSet.BookMark;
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
        TcxGridDBTableView(grdOperations.ActiveView).DataController.DataSet.BookMark := FBookMark;
        tvPOSchedule.DataController.Search.Locate(tvPOSchedulePONum.Index, sPONum);
      end;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmOperations.tvPOScheduleMouseDown(Sender: TObject;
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
        pmPOPeriod.Popup(APoint.X,Apoint.Y)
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

procedure TfrmOperations.tvPOsCustomDrawColumnHeader(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmOperations.tvPOsCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvPOs.GridView).ItemCount - 1 do
  begin
    // by week tag = 1
    if (TcxGridDBTableView(lvPOs.GridView).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by month tag = 2
    if (TcxGridDBTableView(lvPOs.GridView).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by quarter Tag=4
    if (TcxGridDBTableView(lvPOs.GridView).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
    end
    else // by year Tag=3
    if (TcxGridDBTableView(lvPOs.GridView).Items[I].Tag = cGroupByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
    end;
  end;
end;

procedure TfrmOperations.tvPOsDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
  if not(lvPOs.Visible) then exit;

  if (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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
  if (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByYear) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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

procedure TfrmOperations.tvPOsDblClick(Sender: TObject);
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
//      FBookMark := TcxGridDBTableView(grdOperations.ActiveView).DataController.DataSet.BookMark;
      iRecordID := tvPOs.Controller.SelectedRecords[0].RecordIndex;
      sPONum := VarToStr(tvPOs.DataController.GetValue(iRecordID, tvPOsPONum.Index));
      sJobID := VarToStr(tvPOs.DataController.GetValue(iRecordID, tvPOsJobID.Index));
      sProductLineID := VarToStr(tvPOs.DataController.GetValue(iRecordID, tvPOsProductLineID.Index));
      iPONumMain := StrToIntDef(VarToStr(tvPOs.DataController.GetValue(iRecordID, tvPOsPONumMain.Index)),0);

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
        qryPOs.Close;
        qryPOs.Open();
//        TcxGridDBTableView(grdOperations.ActiveView).DataController.DataSet.BookMark := FBookMark;
        tvPOs.DataController.Search.Locate(tvPOsPONum.Index, sPONum);
      end;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmOperations.tvPOsMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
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
        pmPOPeriod.Popup(APoint.X,Apoint.Y)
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
      pmPO.Popup(APoint.X,Apoint.Y)
    end;
  end;
end;

procedure TfrmOperations.tvPOsProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := VarToStr((ARecord.Values[Aitem.Index]));
  if (ContainsText(ProductLine, 'Cabinet')) then aStyle := gasBinder.styCabinets;
  if (ContainsText(ProductLine, 'Appliance')) then aStyle := gasBinder.styAppliance;
  if (ContainsText(ProductLine, 'Solid Surface')) then aStyle := gasBinder.stySolidSurface;
  if (ContainsText(ProductLine, 'Tile')) then aStyle := gasBinder.styTile;
  if (ContainsText(ProductLine, 'Wood')) then aStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then aStyle := gasBinder.styCarpet;
  if (ContainsText(ProductLine, 'Design')) then aStyle := gasBinder.styDesign;
  if (ContainsText(ProductLine, 'Window')) then aStyle := gasBinder.styWindow;
end;

procedure TfrmOperations.tvVendorScheduleDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
  iCompare: Integer;
begin
  inherited;
    //group by week
  if not(lvOperations.Visible) then exit;

  if (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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
  if (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByYear) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := AYear - AYear2;
  end

  // default compare
  else
  begin
  	CompareGridNullToBottom(TcxGridDBTableView(grdOperations.ActiveLevel.GridView), ADataController,
                          ARecordIndex1, ARecordIndex2, AItemIndex, V1, V2, iCompare);
	  Compare:= iCompare;
  end;

//  if VarType(V1) = varNull then
//  begin
//    if VarType(V2) = varNull then
//      Compare := 0
//    else
//      Compare := 1
//  end
//  else
//    if VarType(V2) = varNull then
//      Compare := -1
//    else
//      Compare := VarCompare(V1, V2);

end;

procedure TfrmOperations.tvVendorScheduleEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmOperations.tvVendorScheduleMouseDown(Sender: TObject;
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
        pmJSPeriod.Popup(APoint.X,Apoint.Y)
      end
    end;
  end;
end;

procedure TfrmOperations.tvWOsDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
  if not(lvWOs.Visible) then exit;
  if (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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
  if (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByYear) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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

procedure TfrmOperations.tvWOsDblClick(Sender: TObject);
var
  frmProductWorkOrderDEF: TfrmProductWorkOrderDEF;
  FProductID, FJobID, FProductLineID, FWOID: integer;
  iRecordID: integer;
begin
  inherited;
  iRecordID := tvWOs.Controller.SelectedRecords[0].RecordIndex;
  FProductID := StrToIntDef(VarToStr(tvWOs.DataController.GetValue(iRecordID, tvWOsProductID.Index)),0);
  FJobID := StrToIntDef(VarToStr(tvWOs.DataController.GetValue(iRecordID, tvWOsJobID.Index)),0);
  FProductLineID := StrToIntDef(VarToStr(tvWOs.DataController.GetValue(iRecordID, tvWOsProductLineID.Index)),0);
  FWOID := StrToIntDef(VarToStr(tvWOs.DataController.GetValue(iRecordID, tvWOsID.Index)),0);

  frmProductWorkOrderDEF := TfrmProductWorkOrderDEF.Create(Self);
  try
    frmProductWorkOrderDEF.ProductID := FProductID;
    frmProductWorkOrderDEF.JobID := FJobID;
    frmProductWorkOrderDEF.UserID := gasBinder.UserID;
    frmProductWorkOrderDEF.ProductLineID := FProductLineID;
    frmProductWorkOrderDEF.Operations := True;
//    frmProductWorkOrderDEF.AccountManager := FAccountManager;
    frmProductWorkOrderDEF.WOID := FWOID;
    frmProductWorkOrderDEF.ShowModal;
  finally
    frmProductWorkOrderDEF.Release;
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmOperations.timerLateCompleteBlinkRateTimer(Sender: TObject);
begin
  inherited;
  if btnLateInstallComplete.Colors.NormalText = clRed then
    btnLateInstallComplete.Colors.NormalText := clDefault
  else
    btnLateInstallComplete.Colors.NormalText := clRed;
end;

procedure TfrmOperations.timerLatePOBlinkRateTimer(Sender: TObject);
begin
  inherited;
  if btnLatePO.Colors.NormalText = clRed then
    btnLatePO.Colors.NormalText := clDefault
  else
    btnLatePO.Colors.NormalText := clRed;
end;

procedure TfrmOperations.timerLateStartBlinkRateTimer(Sender: TObject);
begin
  inherited;
  if btnLateInstallStart.Colors.NormalText = clRed then
    btnLateInstallStart.Colors.NormalText := clDefault
  else
    btnLateInstallStart.Colors.NormalText := clRed;
end;

procedure TfrmOperations.tvEstimatesDblClick(Sender: TObject);
var
  iRecordID : integer;
  frmProductLines: TfrmProductLines;
  FBookMark : TBookmark;
  sKeyField, sJobID, sProductLine : String;
begin
  inherited;
  if tvEstimates.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crSQLWait;
  FBookMark := TcxGridDBTableView(grdOperations.ActiveView).DataController.DataSet.BookMark;
  iRecordID := tvEstimates.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvEstimates.DataController.GetValue(iRecordID, tvEstimatesJobID.Index));
  sProductLine := VarToStr(tvEstimates.DataController.GetValue(iRecordID, tvEstimatesEstimateType.Index));
  sKeyField := VarToStr(tvEstimates.DataController.GetValue(iRecordID, tvEstimatesKeyField.Index));
  frmProductLines := TfrmProductLines.Create(Self);
  try
    frmProductLines.JobID := StrToIntDef(sJobID,0);
    frmProductLines.UserID := gasBinder.UserID;
    frmProductLines.ShowAppliance := False;
    frmProductLines.ShowCounterTop := sProductLine = 'Solid Surface';
    frmProductLines.ShowFloor := sProductLine = 'Floor';
    frmProductLines.ShowTile := False;
    frmProductLines.ShowWood := False;
    frmProductLines.ShowCarpet := False;
    frmProductLines.ShowDesign := False;
    frmProductLines.ShowWindow := False;
    frmProductLines.AccountManager := False;
    frmProductLines.Operations := True;
    frmProductLines.ShowModal;
  finally
    frmProductLines.Release;
    qryEstimates.Close;
    qryEstimates.Open;
  end;
  TcxGridDBTableView(grdOperations.ActiveView).DataController.DataSet.BookMark := FBookMark;
  TcxGridDBTableView(grdOperations.ActiveView).DataController.Search.Locate(tvEstimatesKeyField.Index, sKeyField);
  Screen.Cursor := crDefault;
end;

procedure TfrmOperations.tvEstimatesEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvEstimatesJobFolderLink then AAllow := True;
end;

procedure TfrmOperations.tvEstimatesEstimateTypeStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := VarToStr((ARecord.Values[Aitem.Index]));
  if (ContainsText(ProductLine, 'Solid Surface')) then aStyle := gasBinder.stySolidSurface;
  if (ContainsText(ProductLine, 'Floor')) then aStyle := gasBinder.styFlooring;
end;

procedure TfrmOperations.tvLateInstallCellDblClick(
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
    iRecordID := tvLateInstall.Controller.SelectedRecords[0].RecordIndex;
    FBookMark := TcxGridDBTableView(grdOperations.ActiveView).DataController.DataSet.BookMark;
    sKeyField := VarToStr(tvLateInstall.DataController.GetValue(iRecordID, tvLateInstallKeyField.Index));

    if (AColumn.DataBinding.FieldName = 'Margin') or (AColumn.DataBinding.FieldName = 'MarginComments') then
    begin
      frmProductsMarginComments := TfrmProductsMarginComments.Create(Self);
      try
        frmProductsMarginComments.ProductID :=
          StrToIntDef(VarToStr(tvLateInstall.DataController.GetValue(iRecordID, tvLateInstallProductID.Index)),0);
        frmProductsMarginComments.ProductLineID :=
          StrToIntDef(VarToStr(tvLateInstall.DataController.GetValue(iRecordID, tvLateInstallProductLineID.Index)),0);
        frmProductsMarginComments.ShowModal;
      finally
        frmProductsMarginComments.Release;
      end;
    end
    else
    begin
      sJobID := VarToStr(tvLateInstall.DataController.GetValue(iRecordID, tvLateInstallID.Index));
      sProductLine := VarToStr(tvLateInstall.DataController.GetValue(iRecordID, tvLateInstallProductLine.Index));
      sKeyField := VarToStr(tvLateInstall.DataController.GetValue(iRecordID, tvLateInstallKeyField.Index));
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
  GetLateInstallStart;
  GetLateInstallComplete;
  TcxGridDBTableView(grdOperations.ActiveView).DataController.DataSet.BookMark := FBookMark;
  TcxGridDBTableView(grdOperations.ActiveView).DataController.Search.Locate(tvLateInstallKeyField.Index, sKeyField);
  Screen.Cursor := crDefault;
end;

procedure TfrmOperations.tvLateInstallDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
  if not(lvLateInstall.Visible) then exit;

  if (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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
  if (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByYear) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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

procedure TfrmOperations.tvLateInstallMouseDown(Sender: TObject;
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
        pmJSPeriod.Popup(APoint.X,Apoint.Y)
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
      pmLateInstall.Popup(APoint.X+1,Apoint.Y+1)
    end;
  end;
end;

procedure TfrmOperations.tvLatePOCellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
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
    iRecordID := tvLatePO.Controller.SelectedRecords[0].RecordIndex;
    FBookMark := TcxGridDBTableView(grdOperations.ActiveView).DataController.DataSet.BookMark;
    sKeyField := VarToStr(tvLatePO.DataController.GetValue(iRecordID, tvLatePOKeyField.Index));

    if (AColumn.DataBinding.FieldName = 'Margin') or (AColumn.DataBinding.FieldName = 'MarginComments') then
    begin
      frmProductsMarginComments := TfrmProductsMarginComments.Create(Self);
      try
        frmProductsMarginComments.ProductID :=
          StrToIntDef(VarToStr(tvLatePO.DataController.GetValue(iRecordID, tvLatePOProductID.Index)),0);
        frmProductsMarginComments.ProductLineID :=
          StrToIntDef(VarToStr(tvLatePO.DataController.GetValue(iRecordID, tvLatePOProductLineID.Index)),0);
        frmProductsMarginComments.ShowModal;
      finally
        frmProductsMarginComments.Release;
      end;
    end
    else
    begin
      sJobID := VarToStr(tvLatePO.DataController.GetValue(iRecordID, tvLatePOID.Index));
      sProductLine := VarToStr(tvLatePO.DataController.GetValue(iRecordID, tvLatePOProductLine.Index));
      sKeyField := VarToStr(tvLatePO.DataController.GetValue(iRecordID, tvLatePOKeyField.Index));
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
  GetLatePOCount;
  TcxGridDBTableView(grdOperations.ActiveView).DataController.DataSet.BookMark := FBookMark;
  TcxGridDBTableView(grdOperations.ActiveView).DataController.Search.Locate(tvLatePOKeyField.Index, sKeyField);
  Screen.Cursor := crDefault;
end;

procedure TfrmOperations.tvLatePODataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
  if not(lvLatePO.Visible) then exit;

  if (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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
  if (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByYear) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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

procedure TfrmOperations.tvLatePOMouseDown(Sender: TObject;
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
        pmJSPeriod.Popup(APoint.X,Apoint.Y)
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
      pmLatePO.Popup(APoint.X+1,Apoint.Y+1)
    end;
  end;
end;

procedure TfrmOperations.tvOperationsCellDblClick(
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
    iRecordID := tvOperations.Controller.SelectedRecords[0].RecordIndex;
    FBookMark := TcxGridDBTableView(grdOperations.ActiveView).DataController.DataSet.BookMark;
    sKeyField := VarToStr(tvOperations.DataController.GetValue(iRecordID, tvOperationsKeyField.Index));

    if (AColumn.DataBinding.FieldName = 'Margin') or (AColumn.DataBinding.FieldName = 'MarginComments') then
    begin
      frmProductsMarginComments := TfrmProductsMarginComments.Create(Self);
      try
        frmProductsMarginComments.ProductID :=
          StrToIntDef(VarToStr(tvOperations.DataController.GetValue(iRecordID, tvOperationsProductID.Index)),0);
        frmProductsMarginComments.ProductLineID :=
          StrToIntDef(VarToStr(tvOperations.DataController.GetValue(iRecordID, tvOperationsProductLineID.Index)),0);
        frmProductsMarginComments.ShowModal;
      finally
        frmProductsMarginComments.Release;
      end;
    end
    else
    begin
      sJobID := VarToStr(tvOperations.DataController.GetValue(iRecordID, tvOperationsID.Index));
      sProductLine := VarToStr(tvOperations.DataController.GetValue(iRecordID, tvOperationsProductLine.Index));
      sKeyField := VarToStr(tvOperations.DataController.GetValue(iRecordID, tvOperationsKeyField.Index));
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
  TcxGridDBTableView(grdOperations.ActiveView).DataController.DataSet.BookMark := FBookMark;
  TcxGridDBTableView(grdOperations.ActiveView).DataController.Search.Locate(tvOperationsKeyField.Index, sKeyField);
  Screen.Cursor := crDefault;
end;

procedure TfrmOperations.tvOperationsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmOperations.tvOperationsCustomDrawGroupCell(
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

procedure TfrmOperations.tvOperationsDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
  if not(lvOperations.Visible) then exit;

  if (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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
  if (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByYear) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdOperations.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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

procedure TfrmOperations.tvOperationsDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);

  procedure CalcFooterSummary;
  var V3, V4, V5, BResult: Variant;
    colFinalized, colGrossProfit, colMargin, colDiscountAmount: TcxGridColumn;
    ASummary: TcxDataSummary;
  begin
    if lvOperations.GridView = tvOperations then
    begin
      colFinalized := tvOperationsFinalizedAmount;
      colGrossProfit := tvOperationsGrossProfit;
      colMargin := tvOperationsMargin;
      colDiscountAmount := tvOperationsDiscountAmount;
    end;

    ASummary := lvOperations.GridView.DataController.Summary;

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
      if lvOperations.GridView = tvOperations then Result := tvOperations.DataController.Groups
    end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V3, V4, V5, BResult: Variant;
      ASummaryItems: TcxDataSummaryItems;
      colFinalized, colGrossProfit, colMargin, colDiscountAmount: TcxGridColumn;
    begin
      // year to date view
      if lvOperations.GridView = tvOperations then
      begin
        colFinalized := tvOperationsFinalizedAmount;
        colGrossProfit := tvOperationsGrossProfit;
        colMargin := tvOperationsMargin;
        colDiscountAmount := tvOperationsDiscountAmount;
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

procedure TfrmOperations.tvOperationsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvWOsBuilderPOLink then AAllow := True;
end;

procedure TfrmOperations.tvOperationsMarginStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  CommentsColumn: TcxCustomGridTableItem;
begin
  inherited;
  CommentsColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('MarginComments');

  if (CommentsColumn <> nil) and
     (Length(VarToStr(ARecord.Values[CommentsColumn.Index])) > 0) then
    aStyle := dmOperations.styBold;
end;

procedure TfrmOperations.tvOperationsMouseDown(Sender: TObject;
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
        pmJSPeriod.Popup(APoint.X,Apoint.Y)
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
      pmOperations.Popup(APoint.X,Apoint.Y)
    end;
  end;
end;

procedure TfrmOperations.tvOperationsNextFollowUpDateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ARecord.Values[AItem.Index] < Date then AStyle := dmOperations.styRed;
  if ARecord.Values[AItem.Index] = Date then AStyle := dmOperations.styGreen;
end;

procedure TfrmOperations.tvOperationsProductLineStylesGetContentStyle(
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

procedure TfrmOperations.tvOperationsSchedInstallCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  CalcScheduleColumn: TcxCustomGridTableItem;
  Schedule, CalcSchedule: String;
begin
  inherited;
  CalcScheduleColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('InstallCompleteDate');
  CalcSchedule := VarToStr(ARecord.Values[CalcScheduleColumn.Index]);
  Schedule := VarToStr(ARecord.Values[AItem.Index]);

  if (Length(CalcSchedule) > 0) and (Schedule <> CalcSchedule) then aStyle := dmOperations.styRed;
end;

procedure TfrmOperations.tvOperationsSchedInstallStartStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  CalcScheduleColumn: TcxCustomGridTableItem;
  Schedule, CalcSchedule: String;
begin
  inherited;
  CalcScheduleColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('InstallStartDate');
  CalcSchedule := VarToStr(ARecord.Values[CalcScheduleColumn.Index]);
  Schedule := VarToStr(ARecord.Values[AItem.Index]);

  if (Length(CalcSchedule) > 0) and (Schedule <> CalcSchedule) then aStyle := dmOperations.styRed;
end;

procedure TfrmOperations.tvOperationsSchedMaterialDelvStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  CalcScheduleColumn: TcxCustomGridTableItem;
  Schedule, CalcSchedule: String;
begin
  inherited;
  CalcScheduleColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('MaterialDeliveryDate');
  CalcSchedule := VarToStr(ARecord.Values[CalcScheduleColumn.Index]);
  Schedule := VarToStr(ARecord.Values[AItem.Index]);

  if (Length(CalcSchedule) > 0) and (Schedule <> CalcSchedule) then aStyle := dmOperations.styRed;
end;

procedure TfrmOperations.tvOperationsSchedMaterialRecvStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  CalcScheduleColumn: TcxCustomGridTableItem;
  Schedule, CalcSchedule: String;
begin
  inherited;
  CalcScheduleColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('MaterialReceivedDate');
  CalcSchedule := VarToStr(ARecord.Values[CalcScheduleColumn.Index]);
  Schedule := VarToStr(ARecord.Values[AItem.Index]);

  if (Length(CalcSchedule) > 0) and (Schedule <> CalcSchedule) then aStyle := dmOperations.styRed;
end;

procedure TfrmOperations.WOOverviewReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmWOOverviewReport.exe');
end;

procedure TfrmOperations.WOSearch(const aSearch: String);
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

end.




