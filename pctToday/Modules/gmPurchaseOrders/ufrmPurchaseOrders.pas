unit ufrmPurchaseOrders;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore,
  cxStyles, cxCustomData, cxGraphics, System.StrUtils,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, PCTExpandAll,
  PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid,
  PCTRefreshButton, ToolWin, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxTextEdit, cxCalendar, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPScxCommon,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, cxGridExportLink,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, cxDBLookupComboBox,
  Data.Win.ADODB, dxScrollbarAnnotations, cxCurrencyEdit, cxHyperLinkEdit,
  System.ImageList, Vcl.ImgList, cxImageList, System.DateUtils, cxDateUtils,
  cxVariants, cxGridCustomPopupMenu, cxGridPopupMenu, cxImageComboBox,
  System.Types, JvCreateProcess, System.UITypes, Vcl.StdCtrls,
  dxPScxDBEditorLnks, dxPSTextLnk, dxPScxExtDBEditorLnks, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxBarBuiltInMenu, Vcl.AppEvnts, dxPSLbxLnk, dxUIAClasses;

type
  TfrmPurchaseOrders = class(TPCTSecureForm)
    tvAllPO: TcxGridDBTableView;
    lvAllPO: TcxGridLevel;
    tvAllPOPO_Num: TcxGridDBColumn;
    tvAllPODate_Issued: TcxGridDBColumn;
    tvAllPOIssued_By: TcxGridDBColumn;
    tvAllPOJobID: TcxGridDBColumn;
    tvAllPODepartment: TcxGridDBColumn;
    tvAllPOTypeInVendor: TcxGridDBColumn;
    tvAllPODescription: TcxGridDBColumn;
    tvAllPOJobNumPart: TcxGridDBColumn;
    tvAllPOShippedDate: TcxGridDBColumn;
    tvAllPOProductLine: TcxGridDBColumn;
    tvAllPOAmount: TcxGridDBColumn;
    tvAllPOPOType: TcxGridDBColumn;
    tvAllPOJob_Name: TcxGridDBColumn;
    tvAllPOJob_Location: TcxGridDBColumn;
    tvAllPOPCTJobRep: TcxGridDBColumn;
    tvAllPOPDSJobRep: TcxGridDBColumn;
    tvAllPOContractor: TcxGridDBColumn;
    tvAllPOJobFolderLink: TcxGridDBColumn;
    grdPO: TcxGrid;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    lvSS: TcxGridLevel;
    tvSS: TcxGridDBTableView;
    tvSSPO_Num: TcxGridDBColumn;
    tvSSDate_Issued: TcxGridDBColumn;
    tvSSIssued_By: TcxGridDBColumn;
    tvSSJobID: TcxGridDBColumn;
    tvSSTypeInVendor: TcxGridDBColumn;
    tvSSShippedDate: TcxGridDBColumn;
    tvSSProductLine: TcxGridDBColumn;
    tvSSAmount: TcxGridDBColumn;
    tvSSPOType: TcxGridDBColumn;
    tvSSApprovedBy: TcxGridDBColumn;
    tvSSApprovedDate: TcxGridDBColumn;
    tvSSJob_Name: TcxGridDBColumn;
    tvSSJob_Location: TcxGridDBColumn;
    tvSSPCTJobRep: TcxGridDBColumn;
    tvSSPDSJobRep: TcxGridDBColumn;
    tvSSContractor: TcxGridDBColumn;
    tvSSJobFolderLink: TcxGridDBColumn;
    tvSSActionNeeded: TcxGridDBColumn;
    tvSSExceptionResolved: TcxGridDBColumn;
    tvSSExceptionResolvedDate: TcxGridDBColumn;
    tvSSExceptionResolvedBy: TcxGridDBColumn;
    tvSSExceptionReason: TcxGridDBColumn;
    tvSSCostDate: TcxGridDBColumn;
    tvSSInstallPO: TcxGridDBColumn;
    tvSSCommittedDeliveryDate: TcxGridDBColumn;
    tvSSPOCategory: TcxGridDBColumn;
    tvSSInstallCompleted: TcxGridDBColumn;
    tvSSAdjustmentReason: TcxGridDBColumn;
    tvSSCancelledDate: TcxGridDBColumn;
    tvSSCancelledBy: TcxGridDBColumn;
    tvSSCancelledReason: TcxGridDBColumn;
    tvSSPOStage: TcxGridDBColumn;
    tvSSPOComplete: TcxGridDBColumn;
    qryAllPO: TADOQuery;
    dsAllPO: TDataSource;
    pmPeriod: TPopupMenu;
    GroupByDayMeet: TMenuItem;
    GroupByWeekMeet: TMenuItem;
    GroupByMonthMeet: TMenuItem;
    GroupByQuarterMeet: TMenuItem;
    GroupYearMeet: TMenuItem;
    imgLstSortGlyphs: TcxImageList;
    qryPCTPO: TADOQuery;
    dsPCTPO: TDataSource;
    lvPCTPO: TcxGridLevel;
    tvPCTPO: TcxGridDBTableView;
    tvPCTPOPO_Num: TcxGridDBColumn;
    tvPCTPODate_Issued: TcxGridDBColumn;
    tvPCTPOIssued_By: TcxGridDBColumn;
    tvPCTPOJobID: TcxGridDBColumn;
    tvPCTPODepartment: TcxGridDBColumn;
    tvPCTPOTypeInVendor: TcxGridDBColumn;
    tvPCTPODescription: TcxGridDBColumn;
    tvPCTPOJobNumPart: TcxGridDBColumn;
    tvPCTPOShippedDate: TcxGridDBColumn;
    tvPCTPOProductLine: TcxGridDBColumn;
    tvPCTPOAmount: TcxGridDBColumn;
    tvPCTPOPOType: TcxGridDBColumn;
    tvPCTPOApprovedBy: TcxGridDBColumn;
    tvPCTPOApprovedDate: TcxGridDBColumn;
    tvPCTPOJob_Name: TcxGridDBColumn;
    tvPCTPOJob_Location: TcxGridDBColumn;
    tvPCTPOPCTJobRep: TcxGridDBColumn;
    tvPCTPOPDSJobRep: TcxGridDBColumn;
    tvPCTPOContractor: TcxGridDBColumn;
    tvPCTPOJobFolderLink: TcxGridDBColumn;
    tvPCTPOVendor: TcxGridDBColumn;
    tvPCTPOJobNum: TcxGridDBColumn;
    tvPCTPOPart: TcxGridDBColumn;
    tvPCTPOVendorID: TcxGridDBColumn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    tvAllPOApprovedDate: TcxGridDBColumn;
    tvAllPOApprovedBy: TcxGridDBColumn;
    tvAllPOActionNeeded: TcxGridDBColumn;
    tvAllPOExceptionResolved: TcxGridDBColumn;
    tvAllPOExceptionResolvedDate: TcxGridDBColumn;
    tvAllPOExceptionResolvedBy: TcxGridDBColumn;
    tvAllPOExceptionReason: TcxGridDBColumn;
    MainMenu1: TMainMenu;
    Reports1: TMenuItem;
    PDSCostReport1: TMenuItem;
    tvAllPOInstallPO: TcxGridDBColumn;
    JvCreateProcess: TJvCreateProcess;
    ApplianceShipReport1: TMenuItem;
    qryAppliancePO: TADOQuery;
    dsAppliancePO: TDataSource;
    lvApp: TcxGridLevel;
    tvApp: TcxGridDBTableView;
    tvAppPO_Num: TcxGridDBColumn;
    tvAppDate_Issued: TcxGridDBColumn;
    tvAppIssued_By: TcxGridDBColumn;
    tvAppJobID: TcxGridDBColumn;
    tvAppTypeInVendor: TcxGridDBColumn;
    tvAppShippedDate: TcxGridDBColumn;
    tvAppProductLine: TcxGridDBColumn;
    tvAppAmount: TcxGridDBColumn;
    tvAppPOType: TcxGridDBColumn;
    tvAppApprovedBy: TcxGridDBColumn;
    tvAppApprovedDate: TcxGridDBColumn;
    tvAppJob_Name: TcxGridDBColumn;
    tvAppJob_Location: TcxGridDBColumn;
    tvAppPCTJobRep: TcxGridDBColumn;
    tvAppPDSJobRep: TcxGridDBColumn;
    tvAppContractor: TcxGridDBColumn;
    tvAppJobFolderLink: TcxGridDBColumn;
    tvAppActionNeeded: TcxGridDBColumn;
    tvAppExceptionResolved: TcxGridDBColumn;
    tvAppExceptionResolvedDate: TcxGridDBColumn;
    tvAppExceptionResolvedBy: TcxGridDBColumn;
    tvAppExceptionReason: TcxGridDBColumn;
    tvAppCostDate: TcxGridDBColumn;
    tvAppInstallPO: TcxGridDBColumn;
    tvAppCommittedDeliveryDate: TcxGridDBColumn;
    qrySolidSurfacePO: TADOQuery;
    dsSolidSurfacePO: TDataSource;
    qryFloorPO: TADOQuery;
    dsFloorPO: TDataSource;
    lvFL: TcxGridLevel;
    tvFL: TcxGridDBTableView;
    tvFLPO_Num: TcxGridDBColumn;
    tvFLDate_Issued: TcxGridDBColumn;
    tvFLIssued_By: TcxGridDBColumn;
    tvFLJobID: TcxGridDBColumn;
    tvFLTypeInVendor: TcxGridDBColumn;
    tvFLShippedDate: TcxGridDBColumn;
    tvFLProductLine: TcxGridDBColumn;
    tvFLAmount: TcxGridDBColumn;
    tvFLPOType: TcxGridDBColumn;
    tvFLApprovedBy: TcxGridDBColumn;
    tvFLApprovedDate: TcxGridDBColumn;
    tvFLJob_Name: TcxGridDBColumn;
    tvFLJob_Location: TcxGridDBColumn;
    tvFLPCTJobRep: TcxGridDBColumn;
    tvFLPDSJobRep: TcxGridDBColumn;
    tvFLContractor: TcxGridDBColumn;
    tvFLJobFolderLink: TcxGridDBColumn;
    tvFLActionNeeded: TcxGridDBColumn;
    tvFLExceptionResolved: TcxGridDBColumn;
    tvFLExceptionResolvedDate: TcxGridDBColumn;
    tvFLExceptionResolvedBy: TcxGridDBColumn;
    tvFLExceptionReason: TcxGridDBColumn;
    tvFLInstallPO: TcxGridDBColumn;
    tvFLCommittedDeliveryDate: TcxGridDBColumn;
    tvFLPOCategory: TcxGridDBColumn;
    tvAppPOCategory: TcxGridDBColumn;
    tvAppInstallCompleted: TcxGridDBColumn;
    tvFLInstallCompleted: TcxGridDBColumn;
    tvAppAdjustmentReason: TcxGridDBColumn;
    tvFLAdjustmentReason: TcxGridDBColumn;
    tvAllPOPOCategory: TcxGridDBColumn;
    tvAllPOPOStage: TcxGridDBColumn;
    tvAppCancelledDate: TcxGridDBColumn;
    tvAppCancelledBy: TcxGridDBColumn;
    tvAppCancelledReason: TcxGridDBColumn;
    tvAppPOStage: TcxGridDBColumn;
    tvFLCancelledDate: TcxGridDBColumn;
    tvFLCancelledBy: TcxGridDBColumn;
    tvFLCancelledReason: TcxGridDBColumn;
    tvFLPOStage: TcxGridDBColumn;
    tvAppInstallAccrueMatch: TcxGridDBColumn;
    AppliancePLReport1: TMenuItem;
    N1: TMenuItem;
    SolidSurfacePLReport1: TMenuItem;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefresh: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton5: TToolButton;
    btnLoadAllPO: TToolButton;
    ToolButton7: TToolButton;
    btnNewPO: TToolButton;
    gbJobSearch: TGroupBox;
    edtPOSearch: TEdit;
    tvAppPOComplete: TcxGridDBColumn;
    qryDesignPO: TADOQuery;
    dsDesign: TDataSource;
    qryWindowPO: TADOQuery;
    dsWindow: TDataSource;
    lvDS: TcxGridLevel;
    tvDS: TcxGridDBTableView;
    tvDSPO_Num: TcxGridDBColumn;
    tvDSDate_Issued: TcxGridDBColumn;
    tvDSIssued_By: TcxGridDBColumn;
    tvDSJobID: TcxGridDBColumn;
    tvDSTypeInVendor: TcxGridDBColumn;
    tvDSShippedDate: TcxGridDBColumn;
    tvDSProductLine: TcxGridDBColumn;
    tvDSAmount: TcxGridDBColumn;
    tvDSPOType: TcxGridDBColumn;
    tvDSApprovedBy: TcxGridDBColumn;
    tvDSApprovedDate: TcxGridDBColumn;
    tvDSJob_Name: TcxGridDBColumn;
    tvDSJob_Location: TcxGridDBColumn;
    tvDSPCTJobRep: TcxGridDBColumn;
    tvDSPDSJobRep: TcxGridDBColumn;
    tvDSContractor: TcxGridDBColumn;
    tvDSJobFolderLink: TcxGridDBColumn;
    tvDSActionNeeded: TcxGridDBColumn;
    tvDSExceptionResolved: TcxGridDBColumn;
    tvDSExceptionResolvedDate: TcxGridDBColumn;
    tvDSExceptionResolvedBy: TcxGridDBColumn;
    tvDSExceptionReason: TcxGridDBColumn;
    tvDSCostDate: TcxGridDBColumn;
    tvDSInstallPO: TcxGridDBColumn;
    tvDSCommittedDeliveryDate: TcxGridDBColumn;
    tvDSPOCategory: TcxGridDBColumn;
    tvDSInstallCompleted: TcxGridDBColumn;
    tvDSAdjustmentReason: TcxGridDBColumn;
    tvDSCancelledDate: TcxGridDBColumn;
    tvDSCancelledBy: TcxGridDBColumn;
    tvDSCancelledReason: TcxGridDBColumn;
    tvDSPOStage: TcxGridDBColumn;
    tvDSPOComplete: TcxGridDBColumn;
    lvWC: TcxGridLevel;
    tvWC: TcxGridDBTableView;
    tvWCPO_Num: TcxGridDBColumn;
    tvWCDate_Issued: TcxGridDBColumn;
    tvWCIssued_By: TcxGridDBColumn;
    tvWCJobID: TcxGridDBColumn;
    tvWCVendor: TcxGridDBColumn;
    tvWCShippedDate: TcxGridDBColumn;
    tvWCProductLine: TcxGridDBColumn;
    tvWCAmount: TcxGridDBColumn;
    tvWCPOType: TcxGridDBColumn;
    tvWCApprovedBy: TcxGridDBColumn;
    tvWCApprovedDate: TcxGridDBColumn;
    tvWCJob_Name: TcxGridDBColumn;
    tvWCJob_Location: TcxGridDBColumn;
    tvWCPCTJobRep: TcxGridDBColumn;
    tvWCPDSJobRep: TcxGridDBColumn;
    tvWCContractor: TcxGridDBColumn;
    tvWCJobFolderLink: TcxGridDBColumn;
    tvWCActionNeeded: TcxGridDBColumn;
    tvWCExceptionResolved: TcxGridDBColumn;
    tvWCExceptionResolvedDate: TcxGridDBColumn;
    tvWCExceptionResolvedBy: TcxGridDBColumn;
    tvWCExceptionReason: TcxGridDBColumn;
    tvWCCostDate: TcxGridDBColumn;
    tvWCInstallPO: TcxGridDBColumn;
    tvWCCommittedDeliveryDate: TcxGridDBColumn;
    tvWCPOCategory: TcxGridDBColumn;
    tvWCInstallCompleted: TcxGridDBColumn;
    tvWCAdjustmentReason: TcxGridDBColumn;
    tvWCCancelledDate: TcxGridDBColumn;
    tvWCCancelledBy: TcxGridDBColumn;
    tvWCCancelledReason: TcxGridDBColumn;
    tvWCPOStage: TcxGridDBColumn;
    tvWCPOComplete: TcxGridDBColumn;
    tvDSInstallAccrueMatch: TcxGridDBColumn;
    tvWCProductLineVendor: TcxGridDBColumn;
    tvWCJobNum: TcxGridDBColumn;
    tvWCPart: TcxGridDBColumn;
    tvWCAccruedDate: TcxGridDBColumn;
    tvWCInstallAccrueMatch: TcxGridDBColumn;
    tvWCPONumMain: TcxGridDBColumn;
    tvWCSplitNumber: TcxGridDBColumn;
    tvWCSplitCount: TcxGridDBColumn;
    tvWCProductLineID: TcxGridDBColumn;
    tvWCWOID: TcxGridDBColumn;
    tvWCProductID: TcxGridDBColumn;
    tvWCWorkOrderType: TcxGridDBColumn;
    N2: TMenuItem;
    FlooringPLReport1: TMenuItem;
    N3: TMenuItem;
    DesignServicePLReport1: TMenuItem;
    N4: TMenuItem;
    WindowCoveringPLReport1: TMenuItem;
    tvAllPOCancelledDate: TcxGridDBColumn;
    tvAllPOCancelledBy: TcxGridDBColumn;
    tvAllPOCancelledReason: TcxGridDBColumn;
    srProductLines: TcxStyleRepository;
    styDesignService: TcxStyle;
    styCabinets: TcxStyle;
    stySolidSurface: TcxStyle;
    styFloor: TcxStyle;
    styAppliances: TcxStyle;
    styWindow: TcxStyle;
    styAccountManager: TcxStyle;
    styAdmin: TcxStyle;
    styWood: TcxStyle;
    styCarpet: TcxStyle;
    styTile: TcxStyle;
    cxLookAndFeelController1: TcxLookAndFeelController;
    tvAllPOProductLineVendor: TcxGridDBColumn;
    tvAppProductLineVendor: TcxGridDBColumn;
    tvSSProductLineVendor: TcxGridDBColumn;
    tvFLProductLineVendor: TcxGridDBColumn;
    tvDSProductLineVendor: TcxGridDBColumn;
    tvAllPOInstallCompleted: TcxGridDBColumn;
    tvAllPOJobNum: TcxGridDBColumn;
    tvAllPOPart: TcxGridDBColumn;
    tvAppJobNum: TcxGridDBColumn;
    tvAppPart: TcxGridDBColumn;
    tvSSJobNum: TcxGridDBColumn;
    tvSSPart: TcxGridDBColumn;
    tvFLJobNum: TcxGridDBColumn;
    tvFLPart: TcxGridDBColumn;
    tvDSJobNum: TcxGridDBColumn;
    tvDSPart: TcxGridDBColumn;
    tvAppAccruedDate: TcxGridDBColumn;
    tvSSAccruedDate: TcxGridDBColumn;
    tvSSInstallAccrueMatch: TcxGridDBColumn;
    tvFLAccruedDate: TcxGridDBColumn;
    tvFLInstallAccrueMatch: TcxGridDBColumn;
    tvFLPOComplete: TcxGridDBColumn;
    tvDSAccruedDate: TcxGridDBColumn;
    tvFLCostDate: TcxGridDBColumn;
    tvAllPOPONumMain: TcxGridDBColumn;
    tvAllPOSplitNumber: TcxGridDBColumn;
    tvAppPONumMain: TcxGridDBColumn;
    tvAppSplitNumber: TcxGridDBColumn;
    tvSSPONumMain: TcxGridDBColumn;
    tvSSSplitNumber: TcxGridDBColumn;
    tvFLPONumMain: TcxGridDBColumn;
    tvFLSplitNumber: TcxGridDBColumn;
    tvDSPONumMain: TcxGridDBColumn;
    tvDSSplitNumber: TcxGridDBColumn;
    tvFLProductLineID: TcxGridDBColumn;
    tvAllPOProductLineID: TcxGridDBColumn;
    tvAppSplitCount: TcxGridDBColumn;
    tvSSSplitCount: TcxGridDBColumn;
    tvFLSplitCount: TcxGridDBColumn;
    qryPDSPO: TADOQuery;
    dsPDSPO: TDataSource;
    lvPDSPO: TcxGridLevel;
    tvPDSPO: TcxGridDBTableView;
    tvPDSPOPONumMain: TcxGridDBColumn;
    tvPDSPODate_Issued: TcxGridDBColumn;
    tvPDSPOIssued_By: TcxGridDBColumn;
    tvPDSPOJobID: TcxGridDBColumn;
    tvPDSPODepartment: TcxGridDBColumn;
    tvPDSPOTypeInVendor: TcxGridDBColumn;
    tvPDSPODescription: TcxGridDBColumn;
    tvPDSPOJobNumPart: TcxGridDBColumn;
    tvPDSPOShippedDate: TcxGridDBColumn;
    tvPDSPOProductLine: TcxGridDBColumn;
    tvPDSPOAmount: TcxGridDBColumn;
    tvPDSPOPOType: TcxGridDBColumn;
    tvPDSPOApprovedBy: TcxGridDBColumn;
    tvPDSPOApprovedDate: TcxGridDBColumn;
    tvPDSPOJob_Name: TcxGridDBColumn;
    tvPDSPOJob_Location: TcxGridDBColumn;
    tvPDSPOCabSalesRep: TcxGridDBColumn;
    tvPDSPOProductSalesRep: TcxGridDBColumn;
    tvPDSPOContractor: TcxGridDBColumn;
    tvPDSPOJobFolderLink: TcxGridDBColumn;
    tvPDSPOVendor: TcxGridDBColumn;
    tvPDSPOJobNum: TcxGridDBColumn;
    tvPDSPOPart: TcxGridDBColumn;
    tvPDSPOVendorID: TcxGridDBColumn;
    pmViews: TPopupMenu;
    ShowPO1: TMenuItem;
    tvPDSPOProductLineID: TcxGridDBColumn;
    tvPCTPOProductLineID: TcxGridDBColumn;
    tvAppProductLineID: TcxGridDBColumn;
    tvSSProductLineID: TcxGridDBColumn;
    tvDSProductLineID: TcxGridDBColumn;
    ShowWO1: TMenuItem;
    tvAllPOWOID: TcxGridDBColumn;
    tvAllPOProductID: TcxGridDBColumn;
    tvPDSPOWOID: TcxGridDBColumn;
    tvPDSPOProductID: TcxGridDBColumn;
    tvPCTPOWOID: TcxGridDBColumn;
    tvPCTPOProductID: TcxGridDBColumn;
    tvAppWOID: TcxGridDBColumn;
    tvAppProductID: TcxGridDBColumn;
    tvSSWOID: TcxGridDBColumn;
    tvSSProductID: TcxGridDBColumn;
    tvDSWOID: TcxGridDBColumn;
    tvDSProductID: TcxGridDBColumn;
    tvFLWOID: TcxGridDBColumn;
    tvFLProductID: TcxGridDBColumn;
    tvDSSplitCount: TcxGridDBColumn;
    tvAllPOSplitCount: TcxGridDBColumn;
    tvPDSPOSplitCount: TcxGridDBColumn;
    tvPDSPOSplitNumber: TcxGridDBColumn;
    tvPCTPOPONumMain: TcxGridDBColumn;
    tvPCTPOSplitNumber: TcxGridDBColumn;
    tvPCTPOSplitCount: TcxGridDBColumn;
    tvPDSPOPONum: TcxGridDBColumn;
    tvAppWorkOrderType: TcxGridDBColumn;
    tvSSWorkOrderType: TcxGridDBColumn;
    tvFLWorkOrderType: TcxGridDBColumn;
    tvDSWorkOrderType: TcxGridDBColumn;
    lvMiscCharge: TcxGridLevel;
    tvMiscCharge: TcxGridDBTableView;
    tvMiscChargePO_Num: TcxGridDBColumn;
    tvMiscChargeDate_Issued: TcxGridDBColumn;
    tvMiscChargeIssued_By: TcxGridDBColumn;
    tvMiscChargeJobID: TcxGridDBColumn;
    tvMiscChargeVendor: TcxGridDBColumn;
    tvMiscChargeShippedDate: TcxGridDBColumn;
    tvMiscChargeProductLine: TcxGridDBColumn;
    tvMiscChargeAmount: TcxGridDBColumn;
    tvMiscChargePOType: TcxGridDBColumn;
    tvMiscChargeApprovedBy: TcxGridDBColumn;
    tvMiscChargeApprovedDate: TcxGridDBColumn;
    tvMiscChargeJob_Name: TcxGridDBColumn;
    tvMiscChargeJob_Location: TcxGridDBColumn;
    tvMiscChargePCTJobRep: TcxGridDBColumn;
    tvMiscChargePDSJobRep: TcxGridDBColumn;
    tvMiscChargeContractor: TcxGridDBColumn;
    tvMiscChargeJobFolderLink: TcxGridDBColumn;
    tvMiscChargeActionNeeded: TcxGridDBColumn;
    tvMiscChargeExceptionResolved: TcxGridDBColumn;
    tvMiscChargeExceptionResolvedDate: TcxGridDBColumn;
    tvMiscChargeExceptionResolvedBy: TcxGridDBColumn;
    tvMiscChargeExceptionReason: TcxGridDBColumn;
    tvMiscChargeCostDate: TcxGridDBColumn;
    tvMiscChargeInstallPO: TcxGridDBColumn;
    tvMiscChargeCommittedDeliveryDate: TcxGridDBColumn;
    tvMiscChargePOCategory: TcxGridDBColumn;
    tvMiscChargeInstallCompleted: TcxGridDBColumn;
    tvMiscChargeAdjustmentReason: TcxGridDBColumn;
    tvMiscChargeCancelledDate: TcxGridDBColumn;
    tvMiscChargeCancelledBy: TcxGridDBColumn;
    tvMiscChargeCancelledReason: TcxGridDBColumn;
    tvMiscChargePOStage: TcxGridDBColumn;
    tvMiscChargePOComplete: TcxGridDBColumn;
    tvMiscChargeProductLineVendor: TcxGridDBColumn;
    tvMiscChargeJobNum: TcxGridDBColumn;
    tvMiscChargePart: TcxGridDBColumn;
    tvMiscChargeAccruedDate: TcxGridDBColumn;
    tvMiscChargeInstallAccrueMatch: TcxGridDBColumn;
    tvMiscChargePONumMain: TcxGridDBColumn;
    tvMiscChargeSplitNumber: TcxGridDBColumn;
    tvMiscChargeSplitCount: TcxGridDBColumn;
    tvMiscChargeProductLineID: TcxGridDBColumn;
    tvMiscChargeWOID: TcxGridDBColumn;
    tvMiscChargeProductID: TcxGridDBColumn;
    tvMiscChargeWorkOrderType: TcxGridDBColumn;    dsMiscCharge: TDataSource;
    qryMiscCharge: TADOQuery;
    tvMiscChargeCompleteBy: TcxGridDBColumn;
    tvMiscChargeCompleteDate: TcxGridDBColumn;
    tvMiscChargePOWOActionNeeded: TcxGridDBColumn;
    tvAllPOCostDate: TcxGridDBColumn;
    tvAllPOPaidDate: TcxGridDBColumn;
    tvPDSPOCostDate: TcxGridDBColumn;
    tvPDSPOPaidDate: TcxGridDBColumn;
    tvPCTPOCostDate: TcxGridDBColumn;
    tvPCTPOPaidDate: TcxGridDBColumn;
    tvAppPaidDate: TcxGridDBColumn;
    tvFLPaidDate: TcxGridDBColumn;
    tvDSPaidDate: TcxGridDBColumn;
    tvWCPaidDate: TcxGridDBColumn;
    tvMiscChargePaidDate: TcxGridDBColumn;
    tvPDSPOActionNeeded: TcxGridDBColumn;
    tvPDSPOJobInstallComplete: TcxGridDBColumn;
    tvPDSPOAutoAccruedDate: TcxGridDBColumn;
    tvPDSPOProductStage: TcxGridDBColumn;
    tvPDSPOProductStageDate: TcxGridDBColumn;
    tvPDSPOWorkOrderType: TcxGridDBColumn;
    tvPDSPOWOCompleteDate: TcxGridDBColumn;
    ToolButton4: TToolButton;
    btnExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvAllPOEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnLoadAllPOClick(Sender: TObject);
    procedure tvAllPOCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure btnNewPOClick(Sender: TObject);
    procedure tvAllPODblClick(Sender: TObject);
    procedure tvAllPOProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvSSDblClick(Sender: TObject);
    procedure tvSSEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPDSPOVendorPropertiesNewLookupDisplayText(Sender: TObject;
      const AText: TCaption);
    procedure grdPOActiveTabChanged(Sender: TcxCustomGrid;
      ALevel: TcxGridLevel);
    procedure GroupByDayAppPOClick(Sender: TObject);
    procedure GroupByWeekAppPOClick(Sender: TObject);
    procedure GroupByMonthAppPOClick(Sender: TObject);
    procedure GroupByQuarterAppPOClick(Sender: TObject);
    procedure GroupYearAppPOClick(Sender: TObject);
    procedure tvAllPOCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure tvAllPODataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvAllPOMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure tvPDSPODataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvPCTPOVendorPropertiesNewLookupDisplayText(Sender: TObject;
      const AText: TCaption);
    procedure tvPCTPODataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvPCTPODblClick(Sender: TObject);
    procedure tvPCTPOEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPDSPOExceptionStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvAllPOExceptionStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure PDSCostReport1Click(Sender: TObject);
    procedure ApplianceShipReport1Click(Sender: TObject);
    procedure tvAppDblClick(Sender: TObject);
    procedure tvAppEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvAppDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvTLDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvFLDblClick(Sender: TObject);
    procedure tvFLEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPCTPOCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure tvSSCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure tvAppCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure tvFLCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure AppliancePLReport1Click(Sender: TObject);
    procedure SolidSurfacePLReport1Click(Sender: TObject);
    procedure edtPOSearchKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvDSEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvDSDblClick(Sender: TObject);
    procedure tvWCDblClick(Sender: TObject);
    procedure tvWCEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FlooringPLReport1Click(Sender: TObject);
    procedure DesignServicePLReport1Click(Sender: TObject);
    procedure WindowCoveringPLReport1Click(Sender: TObject);
    procedure tvWCCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure tvWCDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvPDSPOCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure tvPDSPODblClick(Sender: TObject);
    procedure tvPDSPOEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure ShowPO1Click(Sender: TObject);
    procedure pmViewsPopup(Sender: TObject);
    procedure ShowWO1Click(Sender: TObject);
    procedure tvMiscChargeEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvMiscChargeDblClick(Sender: TObject);
    procedure tvMiscChargeCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure tvMiscChargeDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure btnExcelClick(Sender: TObject);
  private
    { Private declarations }
    HitColumn: Integer;
    LOCAL_APP_FOLDER:   String;
    SHARED_APP_FOLDER:  String;
    SHARED_ROOT_FOLDER: String;
    procedure AddVendor(const aVendorName: String);
    procedure ExecuteApp(sAppName, sPath: String);
    procedure LaunchReports(const sFile: string);
    procedure LoadAllPOData;
    procedure LoadPOData;
    function GetDateQuarterValue(ADate: TDateTime): String;
    procedure GetLatestAppVersion(sSentAppName: String);
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure POSearch(const aSearch: String);
    function GetProductLineID(const aProductLine: String): integer;
    procedure GetData(ALevel: TcxGridLevel);
  public
    { Public declarations }
  end;

var
  frmPurchaseOrders: TfrmPurchaseOrders;

implementation

uses udmPurchaseOrders, uGasBinder, uGridOperations, ufrmPurchaseOrderDEF,
  ufrmProductPurchaseOrderDEF, ufrmProgress, uAssocExec, udmGASBinder,
  ufrmFindPurchaseOrder, ufrmPurchaseOrderEDIT, ufrmProductPurchaseOrders,
  ufrmProductWorkOrderDEF;

{$R *.dfm}

const
  cGroupByWeek    = 1;
  cGroupByMonth   = 2;
  cGroupByQuarter = 4;
  cGroupByYear    = 3;

procedure TfrmPurchaseOrders.AddVendor(const aVendorName: String);
var
  cmd: TADOCommand;
begin
  cmd := TADOCommand.Create(Self);
  try
    cmd.Connection := dmPurchaseOrders.conMPCS;
    cmd.CommandText := 'INSERT INTO _MTO_Vendor (Name) VALUES (' +
      QuotedStr(aVendorName) + ')';
    cmd.Execute;

    cmd.CommandText := '';
    cmd.CommandText := 'WITH vendors AS ' + '	(SELECT  DISTINCT ' +
      '		Dist AS VendorName ' + 'FROM MTO_Orders MO ' +
      '		INNER JOIN MTO M ON M.ID = MO.MTO_ID ' +
      'WHERE MO.Parts_CancelledDate IS NULL ' +
      '		AND M.MTO_Cancelled_Date IS NULL ' +
      '		AND ISNULL(M.No_Orders,0) = 0 ' + '		AND Dist IS NOT NULL ' +
      '		AND LEN(Dist) <> 0 ' +
      '		AND (SELECT VendorNo FROM _MTO_Sage_Vendor WHERE VendorName = Dist) IS NULL '
      + '	) ' + ' ' + 'MERGE _MTO_Vendor su ' +
      'USING vendors sa ON su.[Name] = sa.VendorName ' +
      'WHEN NOT MATCHED BY TARGET THEN ' + '	INSERT ([Name]) ' +
      '	VALUES (sa.VendorName); ';
    cmd.Execute;
  finally
    cmd.Free;
    dmPurchaseOrders.qrySageMTOVendors.Close;
    dmPurchaseOrders.qrySageMTOVendors.Open;
  end;
end;

procedure TfrmPurchaseOrders.AppliancePLReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmAppliancePLReport.exe');
end;

procedure TfrmPurchaseOrders.ApplianceShipReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmApplianceShippedReport.exe');
end;

procedure TfrmPurchaseOrders.btnExcelClick(Sender: TObject);
begin
  inherited;
  SaveDialog1.Filter := 'Excel Files (*.xls)|*.XLS';
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdPO, False, True, True, 'xls');
  end;
end;

procedure TfrmPurchaseOrders.btnLoadAllPOClick(Sender: TObject);
begin
  inherited;
  if btnLoadAllPO.Down then
    LoadAllPOData
  else
    LoadPOData;
end;

procedure TfrmPurchaseOrders.FlooringPLReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmFloorPLReport.exe');
end;

procedure TfrmPurchaseOrders.FormCreate(Sender: TObject);
begin
  FormRev:= '2.3a';
  inherited;
  LOCAL_APP_FOLDER   := '.\modules\';
  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';
end;

procedure TfrmPurchaseOrders.FormShow(Sender: TObject);
var
  AItemList: TcxFilterCriteriaItemList;
begin
  inherited;
  LoadPOData;

  tvPDSPO.DataController.Filter.BeginUpdate;
  try
    tvPDSPO.DataController.Filter.Root.Clear;
    AItemList := tvPDSPO.DataController.Filter.Root.AddItemList(fboOr);
    AItemList.AddItem(tvPDSPOProductLine, foEqual, 'Appliance','Appliance');
    AItemList.AddItem(tvPDSPOProductLine, foEqual, 'Solid Surface','Solid Surface');
    AItemList.AddItem(tvPDSPOProductLine, foEqual, 'Tile','Tile');
    AItemList.AddItem(tvPDSPOProductLine, foEqual, 'Wood','Wood');
    AItemList.AddItem(tvPDSPOProductLine, foEqual, 'Carpet','Carpet');
    AItemList.AddItem(tvPDSPOProductLine, foEqual, 'Design Services','Design Services');
    AItemList.AddItem(tvPDSPOProductLine, foEqual, 'Window Covering','Window Covering');
    AItemList := tvPDSPO.DataController.Filter.Root.AddItemList(fboAND);
    AItemList.AddItem(tvPDSPOActionNeeded, foNotEqual, '5 - Cancelled','5 - Cancelled');
    AItemList.AddItem(tvPDSPOActionNeeded, foNotEqual, 'No Action Required','No Action Required');
  finally
    tvPDSPO.DataController.Filter.Active := True;
    tvPDSPO.DataController.Filter.EndUpdate;
  end;

  tvSS.DataController.Filter.BeginUpdate;
  try
    tvSS.DataController.Filter.Root.Clear;
    tvSS.DataController.Filter.Root.AddItem(tvSSActionNeeded, foNotEqual, '3 - None - Approved', 'Approved');
  finally
    tvSS.DataController.Filter.Active := True;
    tvSS.DataController.Filter.EndUpdate;
  end;

  tvApp.DataController.Filter.BeginUpdate;
  try
    tvApp.DataController.Filter.Root.Clear;
    tvApp.DataController.Filter.Root.AddItem
        (tvAppActionNeeded, foNotEqual, '3 - None - Approved', 'Approved');
  finally
    tvApp.DataController.Filter.Active := True;
    tvApp.DataController.Filter.EndUpdate;
  end;

  tvFL.DataController.Filter.BeginUpdate;
  try
    tvFL.DataController.Filter.Root.Clear;
    tvFL.DataController.Filter.Root.AddItem(tvFLActionNeeded, foNotEqual, '3 - None - Approved', 'Approved');
  finally
    tvFL.DataController.Filter.Active := True;
    tvFL.DataController.Filter.EndUpdate;
  end;

  tvDS.DataController.Filter.BeginUpdate;
  try
    tvDS.DataController.Filter.Root.Clear;
    tvDS.DataController.Filter.Root.AddItem(tvDSActionNeeded, foNotEqual, '3 - None - Approved', 'Approved');
  finally
    tvDS.DataController.Filter.Active := True;
    tvDS.DataController.Filter.EndUpdate;
  end;

  tvWC.DataController.Filter.BeginUpdate;
  try
    tvWC.DataController.Filter.Root.Clear;
    tvWC.DataController.Filter.Root.AddItem(tvWCActionNeeded, foNotEqual, '3 - None - Approved', 'Approved');
  finally
    tvWC.DataController.Filter.Active := True;
    tvWC.DataController.Filter.EndUpdate;
  end;

  SaveGridtoRegistry(tvAllPO);
  SaveGridtoRegistry(tvPCTPO);
  SaveGridtoRegistry(tvPDSPO);
  SaveGridtoRegistry(tvApp);
  SaveGridtoRegistry(tvSS);
  SaveGridtoRegistry(tvFL);
  SaveGridtoRegistry(tvDS);
  SaveGridtoRegistry(tvWC);
end;

function TfrmPurchaseOrders.GetDateQuarterValue(ADate: TDateTime): String;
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

procedure TfrmPurchaseOrders.GetLatestAppVersion(sSentAppName: String);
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
  with dmGASBinder.qrySearch3 do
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

function TfrmPurchaseOrders.GetProductLineID(
  const aProductLine: String): integer;
begin
  Result := 0;
  if ContainsText(aProductLine,'Cabinet') then Result := 1
  else
  if ContainsText(aProductLine,'Appliance') then Result := 2
  else
  if ContainsText(aProductLine,'Solid') then Result := 3
  else
  if ContainsText(aProductLine,'Floor') then Result := 4
  else
  if ContainsText(aProductLine,'Tile') then Result := 5
  else
  if ContainsText(aProductLine,'Wood') then Result := 6
  else
  if ContainsText(aProductLine,'Carpet') then Result := 7
  else
  if ContainsText(aProductLine,'Window') then Result := 8
  else
  if ContainsText(aProductLine,'Design') then Result := 9
end;

procedure TfrmPurchaseOrders.GetData(ALevel: TcxGridLevel);
begin
  if ALevel = lvAllPO then
  begin
    if not (qryAllPO.Active) then qryAllPO.Open;
  end
  else
  if ALevel = lvPCTPO then
  begin
    if not (qryPCTPO.Active) then qryPCTPO.Open;
  end
  else
  if ALevel = lvPDSPO then
  begin
    if not (qryPDSPO.Active) then qryPDSPO.Open;
  end
  else
  if ALevel = lvSS then
  begin
    if not (qrySolidSurfacePO.Active) then qrySolidSurfacePO.Open;
  end
  else
  if ALevel = lvApp then
  begin
    if not (qryAppliancePO.Active) then qryAppliancePO.Open;
  end
  else
  if ALevel = lvFL then
  begin
    if not (qryFloorPO.Active) then qryFloorPO.Open;
  end
  else
  if ALevel = lvDS then
  begin
    if not (qryDesignPO.Active) then qryDesignPO.Open;
  end
  else
  if ALevel = lvWC then
  begin
    if not (qryWindowPO.Active) then qryWindowPO.Open;
  end
  else
  if ALevel = lvMiscCharge then
  begin
    if not (qryMiscCharge.Active) then qryMiscCharge.Open;
  end;
end;

procedure TfrmPurchaseOrders.grdPOActiveTabChanged(Sender: TcxCustomGrid;
  ALevel: TcxGridLevel);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  btnLoadAllPO.Visible := ALevel = lvAllPO;
  ToolButton7.Visible := ALevel = lvAllPO;
  GetData(ALevel);
  Screen.Cursor := crDefault;
end;

procedure TfrmPurchaseOrders.GroupByDayAppPOClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdPO.ActiveView);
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

procedure TfrmPurchaseOrders.GroupByMonthAppPOClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdPO.ActiveView);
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

procedure TfrmPurchaseOrders.GroupByQuarterAppPOClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdPO.ActiveView);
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

procedure TfrmPurchaseOrders.GroupByWeekAppPOClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdPO.ActiveView);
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

procedure TfrmPurchaseOrders.GroupYearAppPOClick(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdPO.ActiveView);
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

procedure TfrmPurchaseOrders.tvAllPOCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmPurchaseOrders.tvAllPOCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvAllPO.GridView).ItemCount - 1 do
  begin
    // by week tag = 1
    if (TcxGridDBTableView(lvAllPO.GridView).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by month tag = 2
    if (TcxGridDBTableView(lvAllPO.GridView).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by quarter Tag=4
    if (TcxGridDBTableView(lvAllPO.GridView).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
    end
    else // by year Tag=3
    if (TcxGridDBTableView(lvAllPO.GridView).Items[I].Tag = cGroupByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
    end;
  end;
end;

procedure TfrmPurchaseOrders.tvAllPODataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
  if (TcxGridDBTableView(lvAllPO.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvAllPO.GridView).Items[AItemIndex].Tag = cGroupByWeek)and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvAllPO.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else if (TcxGridDBTableView(lvAllPO.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvAllPO.GridView).Items[AItemIndex].Tag = cGroupByMonth) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvAllPO.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else if (TcxGridDBTableView(lvAllPO.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvAllPO.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvAllPO.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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
  else if (TcxGridDBTableView(lvAllPO.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvAllPO.GridView).Items[AItemIndex].Tag = cGroupByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvAllPO.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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

procedure TfrmPurchaseOrders.tvAllPODblClick(Sender: TObject);
var
  iPONum, iPONumMain: integer;
  iRecordID, iProductLineID, iJobID: integer;
  frmPurchaseOrderEDIT: TfrmPurchaseOrderEDIT;
  frmProductPurchaseOrderDEF: TfrmProductPurchaseOrderDEF;
  sProductLine,sProductLineID, sLatePO: String;
begin
  inherited;

  Screen.Cursor := crHourGlass;
  iRecordID := tvAllPO.Controller.SelectedRecords[0].RecordIndex;
  iPONum := StrToIntDef(VarToStr(tvAllPO.DataController.GetValue(iRecordID, tvAllPOPO_Num.Index)),0);
  iPONumMain := StrToIntDef(VarToStr(tvAllPO.DataController.GetValue(iRecordID, tvAllPOPONumMain.Index)),0);
  sProductLine := VarToStr(tvAllPO.DataController.GetValue(iRecordID, tvAllPOProductLine.Index));
  sProductLineID := VarToStr(tvAllPO.DataController.GetValue(iRecordID, tvAllPOProductLineID.Index));
  sLatePO := VarToStr(tvAllPO.DataController.GetValue(iRecordID, tvAllPOPOCategory.Index));
  iJobID := StrToIntDef(VarToStr(tvAllPO.DataController.GetValue(iRecordID, tvAllPOJobID.Index)),0);

  iProductLineID := StrToIntDef(sProductLineID,0);
  if iProductLineID < 2 then
  begin
    frmPurchaseOrderEDIT := TfrmPurchaseOrderEDIT.Create(Self);
    try
      frmPurchaseOrderEDIT.PONum := iPONum;
      frmPurchaseOrderEDIT.UserID := gasBinder.UserID;
      frmPurchaseOrderEDIT.ProductLine := sProductLine;
      frmPurchaseOrderEDIT.ProductLineID := StrToIntDef(sProductLineID,0);
      frmPurchaseOrderEDIT.ShowModal;
    finally
      frmPurchaseOrderEDIT.Release;
      btnRefresh.Click;
      Screen.Cursor := crDefault;
    end;
  end
  else
  begin
    frmProductPurchaseOrderDEF := TfrmProductPurchaseOrderDEF.Create(Self);
    try
      frmProductPurchaseOrderDEF.JobID := iJobID;
      frmProductPurchaseOrderDEF.UserID := gasBinder.UserID;
      frmProductPurchaseOrderDEF.ProductLineID := iProductLineID;
      frmProductPurchaseOrderDEF.PONum := iPONum;
      frmProductPurchaseOrderDEF.PONumMain := iPONumMain;
      frmProductPurchaseOrderDEF.Operations := False;
      frmProductPurchaseOrderDEF.Accounting := True;
      frmProductPurchaseOrderDEF.ShowModal;
    finally
      frmProductPurchaseOrderDEF.Release;
      btnRefresh.Click;
      Screen.Cursor := crDefault;
    end;
  end;
end;

procedure TfrmPurchaseOrders.tvAllPOEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvAllPOJobFolderLink then AAllow := True;
end;

procedure TfrmPurchaseOrders.tvAllPOExceptionStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (UpperCase(VarToStr(ARecord.Values[AItem.Index])) = 'TRUE') then aStyle := dmPurchaseOrders.styRed;
end;

procedure TfrmPurchaseOrders.tvAllPOMouseDown(Sender: TObject;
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
      pmViews.Popup(APoint.X,Apoint.Y)
    end;
  end;
end;

procedure TfrmPurchaseOrders.tvAllPOProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := VarToStr((ARecord.Values[Aitem.Index]));
  if (ContainsText(ProductLine, 'Cabinet')) then aStyle := styCabinets;
  if (ContainsText(ProductLine, 'Appliance')) then aStyle := styAppliances;
  if (ContainsText(ProductLine, 'Counter / Floor')) then aStyle := stySolidSurface;
  if (ContainsText(ProductLine, 'Solid Surface')) then aStyle := stySolidSurface;
  if (ContainsText(ProductLine, 'Tile')) then aStyle := styTile;
  if (ContainsText(ProductLine, 'Wood')) then aStyle := styWood;
  if (ContainsText(ProductLine, 'Carpet')) then aStyle := styCarpet;
  if (ContainsText(ProductLine, 'Design')) then aStyle := styDesignService;
  if (ContainsText(ProductLine, 'Window')) then aStyle := styWindow;
end;

procedure TfrmPurchaseOrders.tvAppCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvApp.GridView).ItemCount - 1 do
  begin
    // by week tag = 1
    if (TcxGridDBTableView(lvApp.GridView).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by month tag = 2
    if (TcxGridDBTableView(lvApp.GridView).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by quarter Tag=4
    if (TcxGridDBTableView(lvApp.GridView).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
    end
    else // by year Tag=3
    if (TcxGridDBTableView(lvApp.GridView).Items[I].Tag = cGroupByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
    end;
  end;
end;

procedure TfrmPurchaseOrders.tvAppDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
  if (TcxGridDBTableView(lvApp.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvApp.GridView).Items[AItemIndex].Tag = cGroupByWeek)and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvApp.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else if (TcxGridDBTableView(lvApp.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvApp.GridView).Items[AItemIndex].Tag = cGroupByMonth) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvApp.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else if (TcxGridDBTableView(lvApp.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvApp.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvApp.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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
  else if (TcxGridDBTableView(lvApp.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvApp.GridView).Items[AItemIndex].Tag = cGroupByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvApp.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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

procedure TfrmPurchaseOrders.tvAppDblClick(Sender: TObject);
var
  iPONum, iJobID, iPONumMain: integer;
  iRecordID : integer;
  frmProductPurchaseOrderDEF: TfrmProductPurchaseOrderDEF;
begin
  inherited;

  Screen.Cursor := crHourGlass;
  iRecordID := tvApp.Controller.SelectedRecords[0].RecordIndex;
  iPONum := StrToIntDef(VarToStr(tvApp.DataController.GetValue(iRecordID, tvAppPO_Num.Index)),0);
  iJobID := StrToIntDef(VarToStr(tvApp.DataController.GetValue(iRecordID, tvAppJobID.Index)),0);
  iPONumMain := StrToIntDef(VarToStr(tvApp.DataController.GetValue(iRecordID,tvAppPONumMain.Index)),0);

  frmProductPurchaseOrderDEF := TfrmProductPurchaseOrderDEF.Create(Self);
  try
    frmProductPurchaseOrderDEF.JobID := iJobID;
    frmProductPurchaseOrderDEF.UserID := gasBinder.UserID;
    frmProductPurchaseOrderDEF.ProductLineID := 2;
    frmProductPurchaseOrderDEF.PONum := iPONum;
    frmProductPurchaseOrderDEF.PONumMain := iPONumMain;
    frmProductPurchaseOrderDEF.Operations := False;
    frmProductPurchaseOrderDEF.Accounting := True;
    frmProductPurchaseOrderDEF.ShowModal;
  finally
    frmProductPurchaseOrderDEF.Release;
    btnRefresh.Click;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPurchaseOrders.tvAppEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvAppJobFolderLink then AAllow := True;
end;

procedure TfrmPurchaseOrders.tvDSDblClick(Sender: TObject);
var
  iPONum, iPONumMain, iJobID: integer;
  iRecordID : integer;
  frmProductPurchaseOrderDEF: TfrmProductPurchaseOrderDEF;
begin
  inherited;

  Screen.Cursor := crHourGlass;
  iRecordID := tvDS.Controller.SelectedRecords[0].RecordIndex;
  iPONum := StrToIntDef(VarToStr(tvDS.DataController.GetValue(iRecordID, tvDSPO_Num.Index)),0);
  iPONumMain := StrToIntDef(VarToStr(tvDS.DataController.GetValue(iRecordID, tvDSPONumMain.Index)),0);
  iJobID := StrToIntDef(VarToStr(tvDS.DataController.GetValue(iRecordID, tvDSJobID.Index)),0);

  frmProductPurchaseOrderDEF := TfrmProductPurchaseOrderDEF.Create(Self);
  try
    frmProductPurchaseOrderDEF.JobID := iJobID;
    frmProductPurchaseOrderDEF.UserID := gasBinder.UserID;
    frmProductPurchaseOrderDEF.ProductLineID := 9;
    frmProductPurchaseOrderDEF.PONum := iPONum;
    frmProductPurchaseOrderDEF.PONumMain := iPONumMain;
    frmProductPurchaseOrderDEF.Operations := False;
    frmProductPurchaseOrderDEF.Accounting := True;
    frmProductPurchaseOrderDEF.ShowModal;
  finally
    frmProductPurchaseOrderDEF.Release;
    btnRefresh.Click;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPurchaseOrders.tvDSEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvDSJobFolderLink then AAllow := True;
end;

procedure TfrmPurchaseOrders.tvPCTPOCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvPCTPO.GridView).ItemCount - 1 do
  begin
    // by week tag = 1
    if (TcxGridDBTableView(lvPCTPO.GridView).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by month tag = 2
    if (TcxGridDBTableView(lvPCTPO.GridView).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by quarter Tag=4
    if (TcxGridDBTableView(lvPCTPO.GridView).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
    end
    else // by year Tag=3
    if (TcxGridDBTableView(lvPCTPO.GridView).Items[I].Tag = cGroupByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
    end;
  end;
end;

procedure TfrmPurchaseOrders.tvPCTPODataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
  if (TcxGridDBTableView(lvPCTPO.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvPCTPO.GridView).Items[AItemIndex].Tag = cGroupByWeek)and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvPCTPO.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else if (TcxGridDBTableView(lvPCTPO.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvPCTPO.GridView).Items[AItemIndex].Tag = cGroupByMonth) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvPCTPO.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else if (TcxGridDBTableView(lvPCTPO.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvPCTPO.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvPCTPO.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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
  else if (TcxGridDBTableView(lvPCTPO.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvPCTPO.GridView).Items[AItemIndex].Tag = cGroupByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvPCTPO.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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

procedure TfrmPurchaseOrders.tvPCTPODblClick(Sender: TObject);
var
  iRecordID, iPONum : integer;
  frmPurchaseOrderEDIT : TfrmPurchaseOrderEDIT;
  sProductLine, sProductLineID: String;
begin
  Screen.Cursor := crHourGlass;
  iRecordID := tvPCTPO.Controller.SelectedRecords[0].RecordIndex;
  iPONum := StrToIntDef(VarToStr(tvPCTPO.DataController.GetValue(iRecordID, tvPCTPOPO_Num.Index)),0);
  sProductLine := VarToStr(tvAllPO.DataController.GetValue(iRecordID, tvAllPOProductLine.Index));
  sProductLineID := VarToStr(tvAllPO.DataController.GetValue(iRecordID, tvAllPOProductLineID.Index));

  frmPurchaseOrderEDIT := TfrmPurchaseOrderEDIT.Create(Self);
  try
    frmPurchaseOrderEDIT.PONum := iPONum;
    frmPurchaseOrderEDIT.UserID := gasBinder.UserID;
    frmPurchaseOrderEDIT.ProductLine := sProductLine;
    frmPurchaseOrderEDIT.ProductLineID := StrToIntDef(sProductLineID,0);
    frmPurchaseOrderEDIT.ShowModal;
  finally
    frmPurchaseOrderEDIT.Release;
    btnRefresh.Click;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPurchaseOrders.tvPCTPOEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvPCTPOJobFolderLink then AAllow := True;
end;

procedure TfrmPurchaseOrders.tvPCTPOVendorPropertiesNewLookupDisplayText(
  Sender: TObject; const AText: TCaption);
begin
  inherited;
  if Length(Trim(AText)) > 0 then AddVendor(AText);
end;

procedure TfrmPurchaseOrders.tvPDSPOCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvPDSPO.GridView).ItemCount - 1 do
  begin
    // by week tag = 1
    if (TcxGridDBTableView(lvPDSPO.GridView).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by month tag = 2
    if (TcxGridDBTableView(lvPDSPO.GridView).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by quarter Tag=4
    if (TcxGridDBTableView(lvPDSPO.GridView).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
    end
    else // by year Tag=3
    if (TcxGridDBTableView(lvPDSPO.GridView).Items[I].Tag = cGroupByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
    end;
  end;
end;

procedure TfrmPurchaseOrders.tvPDSPODataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
  if (TcxGridDBTableView(lvSS.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvSS.GridView).Items[AItemIndex].Tag = cGroupByWeek)and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvSS.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else if (TcxGridDBTableView(lvSS.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvSS.GridView).Items[AItemIndex].Tag = cGroupByMonth) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvSS.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else if (TcxGridDBTableView(lvSS.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvSS.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvSS.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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
  else if (TcxGridDBTableView(lvSS.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvSS.GridView).Items[AItemIndex].Tag = cGroupByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvSS.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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

procedure TfrmPurchaseOrders.tvPDSPODblClick(Sender: TObject);
var
  iPONum, iPONumMain: integer;
  iRecordID, iProductLineID, iJobID: integer;
  frmProductPurchaseOrderDEF: TfrmProductPurchaseOrderDEF;
  sProductLine: String;
begin
  Screen.Cursor := crHourGlass;

  iRecordID := tvPDSPO.Controller.SelectedRecords[0].RecordIndex;
  iPONum := StrToIntDef(VarToStr(tvPDSPO.DataController.GetValue(iRecordID, tvPDSPOPONum.Index)),0);
  iPONumMain := StrToIntDef(VarToStr(tvPDSPO.DataController.GetValue(iRecordID, tvPDSPOPONumMain.Index)),0);
  sProductLine := VarToStr(tvPDSPO.DataController.GetValue(iRecordID, tvPDSPOProductLine.Index));
  iProductLineID := StrToIntDef(VarToStr(tvPDSPO.DataController.GetValue(iRecordID, tvPDSPOProductLineID.Index)),0);
  iJobID := StrToIntDef(VarToStr(tvPDSPO.DataController.GetValue(iRecordID, tvPDSPOJobID.Index)),0);

  begin
    frmProductPurchaseOrderDEF := TfrmProductPurchaseOrderDEF.Create(Self);
    try
      frmProductPurchaseOrderDEF.JobID := iJobID;
      frmProductPurchaseOrderDEF.UserID := gasBinder.UserID;
      frmProductPurchaseOrderDEF.ProductLineID := iProductLineID;
      frmProductPurchaseOrderDEF.PONum := iPONum;
      frmProductPurchaseOrderDEF.PONumMain := iPONumMain;
      frmProductPurchaseOrderDEF.Operations := False;
      frmProductPurchaseOrderDEF.Accounting := True;
      frmProductPurchaseOrderDEF.ShowModal;
    finally
      frmProductPurchaseOrderDEF.Release;
      btnRefresh.Click;
      Screen.Cursor := crDefault;
    end;
  end;

//  frmPurchaseOrderEDIT := TfrmPurchaseOrderEDIT.Create(Self);
//  try
//    frmPurchaseOrderEDIT.PONum := iPONum;
//    frmPurchaseOrderEDIT.UserID := gasBinder.UserID;
//    frmPurchaseOrderEDIT.ProductLine := sProductLine;
//    frmPurchaseOrderEDIT.ProductLineID := StrToIntDef(sProductLineID,0);
//    frmPurchaseOrderEDIT.ShowModal;
//  finally
//    frmPurchaseOrderEDIT.Release;
//    btnRefresh.Click;
//    Screen.Cursor := crDefault;
//  end;
end;

procedure TfrmPurchaseOrders.tvSSCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvSS.GridView).ItemCount - 1 do
  begin
    // by week tag = 1
    if (TcxGridDBTableView(lvSS.GridView).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by month tag = 2
    if (TcxGridDBTableView(lvSS.GridView).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by quarter Tag=4
    if (TcxGridDBTableView(lvSS.GridView).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
    end
    else // by year Tag=3
    if (TcxGridDBTableView(lvSS.GridView).Items[I].Tag = cGroupByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
    end;
  end;
end;

procedure TfrmPurchaseOrders.tvSSDblClick(Sender: TObject);
var
  iPONum, iJobID, iPONumMain: integer;
  iRecordID : integer;
  frmProductPurchaseOrderDEF: TfrmProductPurchaseOrderDEF;
begin
  inherited;

  Screen.Cursor := crHourGlass;
  iRecordID := tvSS.Controller.SelectedRecords[0].RecordIndex;
  iPONum := StrToIntDef(VarToStr(tvSS.DataController.GetValue(iRecordID, tvSSPO_Num.Index)),0);
  iJobID := StrToIntDef(VarToStr(tvSS.DataController.GetValue(iRecordID, tvSSJobID.Index)),0);
  iPONumMain := StrToIntDef(VarToStr(tvSS.DataController.GetValue(iRecordID,tvSSPONumMain.Index)),0);

  frmProductPurchaseOrderDEF := TfrmProductPurchaseOrderDEF.Create(Self);
  try
    frmProductPurchaseOrderDEF.JobID := iJobID;
    frmProductPurchaseOrderDEF.UserID := gasBinder.UserID;
    frmProductPurchaseOrderDEF.ProductLineID := 3;
    frmProductPurchaseOrderDEF.PONum := iPONum;
    frmProductPurchaseOrderDEF.PONumMain := iPONumMain;
    frmProductPurchaseOrderDEF.Operations := False;
    frmProductPurchaseOrderDEF.Accounting := True;
    frmProductPurchaseOrderDEF.ShowModal;
  finally
    frmProductPurchaseOrderDEF.Release;
    btnRefresh.Click;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPurchaseOrders.tvSSEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvSSJobFolderLink then AAllow := True;
end;

procedure TfrmPurchaseOrders.tvPDSPOEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvPDSPOJobFolderLink then AAllow := True;
end;

procedure TfrmPurchaseOrders.tvPDSPOExceptionStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (UpperCase(VarToStr(ARecord.Values[AItem.Index])) = 'TRUE') then aStyle := dmPurchaseOrders.styRed;
end;

procedure TfrmPurchaseOrders.tvFLCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvFL.GridView).ItemCount - 1 do
  begin
    // by week tag = 1
    if (TcxGridDBTableView(lvFL.GridView).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by month tag = 2
    if (TcxGridDBTableView(lvFL.GridView).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by quarter Tag=4
    if (TcxGridDBTableView(lvFL.GridView).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
    end
    else // by year Tag=3
    if (TcxGridDBTableView(lvFL.GridView).Items[I].Tag = cGroupByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
    end;
  end;
end;

procedure TfrmPurchaseOrders.tvTLDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
  if (TcxGridDBTableView(lvFL.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvFL.GridView).Items[AItemIndex].Tag = cGroupByWeek)and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvFL.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else if (TcxGridDBTableView(lvFL.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvFL.GridView).Items[AItemIndex].Tag = cGroupByMonth) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvFL.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else if (TcxGridDBTableView(lvFL.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvFL.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvFL.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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
  else if (TcxGridDBTableView(lvFL.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvFL.GridView).Items[AItemIndex].Tag = cGroupByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvFL.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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

procedure TfrmPurchaseOrders.tvWCCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvWC.GridView).ItemCount - 1 do
  begin
    // by week tag = 1
    if (TcxGridDBTableView(lvWC.GridView).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by month tag = 2
    if (TcxGridDBTableView(lvWC.GridView).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by quarter Tag=4
    if (TcxGridDBTableView(lvWC.GridView).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
    end
    else // by year Tag=3
    if (TcxGridDBTableView(lvWC.GridView).Items[I].Tag = cGroupByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
    end;
  end;
end;

procedure TfrmPurchaseOrders.tvWCDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
  if (TcxGridDBTableView(lvWC.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvWC.GridView).Items[AItemIndex].Tag = cGroupByWeek)and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvWC.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else if (TcxGridDBTableView(lvWC.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvWC.GridView).Items[AItemIndex].Tag = cGroupByMonth) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvWC.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else if (TcxGridDBTableView(lvWC.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvWC.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvWC.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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
  else if (TcxGridDBTableView(lvWC.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvWC.GridView).Items[AItemIndex].Tag = cGroupByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvWC.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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

procedure TfrmPurchaseOrders.tvWCDblClick(Sender: TObject);
var
  iPONum, iPONumMain, iJobID: integer;
  iRecordID : integer;
  frmProductPurchaseOrderDEF: TfrmProductPurchaseOrderDEF;
begin
  inherited;

  Screen.Cursor := crHourGlass;
  iRecordID := tvWC.Controller.SelectedRecords[0].RecordIndex;
  iPONum := StrToIntDef(VarToStr(tvWC.DataController.GetValue(iRecordID, tvWCPO_Num.Index)),0);
  iPONumMain := StrToIntDef(VarToStr(tvWC.DataController.GetValue(iRecordID, tvWCPONumMain.Index)),0);
  iJobID := StrToIntDef(VarToStr(tvWC.DataController.GetValue(iRecordID, tvWCJobID.Index)),0);

  frmProductPurchaseOrderDEF := TfrmProductPurchaseOrderDEF.Create(Self);
  try
    frmProductPurchaseOrderDEF.JobID := iJobID;
    frmProductPurchaseOrderDEF.UserID := gasBinder.UserID;
    frmProductPurchaseOrderDEF.ProductLineID := 8;
    frmProductPurchaseOrderDEF.PONum := iPONum;
    frmProductPurchaseOrderDEF.PONumMain := iPONumMain;
    frmProductPurchaseOrderDEF.Operations := False;
    frmProductPurchaseOrderDEF.Accounting := True;
    frmProductPurchaseOrderDEF.ShowModal;
  finally
    frmProductPurchaseOrderDEF.Release;
    btnRefresh.Click;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPurchaseOrders.tvWCEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvWCJobFolderLink then AAllow := True;
end;

procedure TfrmPurchaseOrders.WindowCoveringPLReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmWindowPLReport.exe');
end;

procedure TfrmPurchaseOrders.tvFLDblClick(Sender: TObject);
var
  iPONum, iPONumMain, iJobID, iProductLineID: integer;
  iRecordID : integer;
  frmProductPurchaseOrderDEF: TfrmProductPurchaseOrderDEF;
begin
  inherited;

  Screen.Cursor := crHourGlass;
  iRecordID := tvFL.Controller.SelectedRecords[0].RecordIndex;
  iPONum := StrToIntDef(VarToStr(tvFL.DataController.GetValue(iRecordID, tvFLPO_Num.Index)),0);
  iPONumMain := StrToIntDef(VarToStr(tvFL.DataController.GetValue(iRecordID, tvFLPONumMain.Index)),0);
  iJobID := StrToIntDef(VarToStr(tvFL.DataController.GetValue(iRecordID, tvFLJobID.Index)),0);
  iProductLineID := StrToIntDef(VarToStr(tvFL.DataController.GetValue(iRecordID, tvFLProductLineID.Index)),0);

  frmProductPurchaseOrderDEF := TfrmProductPurchaseOrderDEF.Create(Self);
  try
    frmProductPurchaseOrderDEF.JobID := iJobID;
    frmProductPurchaseOrderDEF.UserID := gasBinder.UserID;
    frmProductPurchaseOrderDEF.ProductLineID := iProductLineID;
    frmProductPurchaseOrderDEF.PONum := iPONum;
    frmProductPurchaseOrderDEF.PONumMain := iPONumMain;
    frmProductPurchaseOrderDEF.Operations := False;
    frmProductPurchaseOrderDEF.Accounting := True;
    frmProductPurchaseOrderDEF.ShowModal;
  finally
    frmProductPurchaseOrderDEF.Release;
    btnRefresh.Click;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPurchaseOrders.tvFLEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvFLJobFolderLink then AAllow := True;
end;

procedure TfrmPurchaseOrders.tvMiscChargeCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(lvMiscCharge.GridView).ItemCount - 1 do
  begin
    // by week tag = 1
    if (TcxGridDBTableView(lvMiscCharge.GridView).Items[I].Tag = cGroupByWeek) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by month tag = 2
    if (TcxGridDBTableView(lvMiscCharge.GridView).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end
    end
    else // by quarter Tag=4
    if (TcxGridDBTableView(lvMiscCharge.GridView).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
    end
    else // by year Tag=3
    if (TcxGridDBTableView(lvMiscCharge.GridView).Items[I].Tag = cGroupByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
    end;
  end;
end;

procedure TfrmPurchaseOrders.tvMiscChargeDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
  if (TcxGridDBTableView(lvMiscCharge.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvMiscCharge.GridView).Items[AItemIndex].Tag = cGroupByWeek)and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvMiscCharge.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else if (TcxGridDBTableView(lvMiscCharge.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvMiscCharge.GridView).Items[AItemIndex].Tag = cGroupByMonth) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvMiscCharge.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else if (TcxGridDBTableView(lvMiscCharge.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvMiscCharge.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvMiscCharge.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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
  else if (TcxGridDBTableView(lvMiscCharge.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvMiscCharge.GridView).Items[AItemIndex].Tag = cGroupByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvMiscCharge.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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

procedure TfrmPurchaseOrders.tvMiscChargeDblClick(Sender: TObject);
var
  iPONum, iPONumMain, iJobID, iProductLineID: integer;
  iRecordID : integer;
  frmProductPurchaseOrderDEF: TfrmProductPurchaseOrderDEF;
begin
  inherited;

  Screen.Cursor := crHourGlass;
  iRecordID := tvMiscCharge.Controller.SelectedRecords[0].RecordIndex;
  iPONum := StrToIntDef(VarToStr(tvMiscCharge.DataController.GetValue(iRecordID, tvMiscChargePO_Num.Index)),0);
  iPONumMain := StrToIntDef(VarToStr(tvMiscCharge.DataController.GetValue(iRecordID, tvMiscChargePONumMain.Index)),0);
  iJobID := StrToIntDef(VarToStr(tvMiscCharge.DataController.GetValue(iRecordID, tvMiscChargeJobID.Index)),0);
  iProductLineID := StrToIntDef(VarToStr(tvMiscCharge.DataController.GetValue(iRecordID, tvMiscChargeProductLineID.Index)),0);

  frmProductPurchaseOrderDEF := TfrmProductPurchaseOrderDEF.Create(Self);
  try
    frmProductPurchaseOrderDEF.JobID := iJobID;
    frmProductPurchaseOrderDEF.UserID := gasBinder.UserID;
    frmProductPurchaseOrderDEF.ProductLineID := iProductLineID;
    frmProductPurchaseOrderDEF.PONum := iPONum;
    frmProductPurchaseOrderDEF.PONumMain := iPONumMain;
    frmProductPurchaseOrderDEF.Operations := False;
    frmProductPurchaseOrderDEF.Accounting := True;
    frmProductPurchaseOrderDEF.MiscCharge := True;
    frmProductPurchaseOrderDEF.ShowModal;
  finally
    frmProductPurchaseOrderDEF.Release;
    btnRefresh.Click;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPurchaseOrders.tvMiscChargeEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvMiscChargeJobFolderLink then AAllow := True;
end;

procedure TfrmPurchaseOrders.tvPDSPOVendorPropertiesNewLookupDisplayText(
  Sender: TObject; const AText: TCaption);
begin
  inherited;
  if Length(Trim(AText)) > 0 then AddVendor(AText);
end;

procedure TfrmPurchaseOrders.PDSCostReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmPDSCostReport.exe');
end;

procedure TfrmPurchaseOrders.pmViewsPopup(Sender: TObject);
var
  iRecordID: integer;
  sProductLineID, sWOID: String;
begin
  inherited;
  if grdPO.ActiveLevel = lvAllPO then
  begin
    iRecordID := tvAllPO.Controller.SelectedRecords[0].RecordIndex;
    sProductLineID := VarToStr(tvAllPO.DataController.GetValue(iRecordID, tvAllPOProductLineID.Index));
    sWOID := VarToStr(tvAllPO.DataController.GetValue(iRecordID, tvAllPOWOID.Index));
  end
  else
  if grdPO.ActiveLevel = lvPDSPO then
  begin
    iRecordID := tvPDSPO.Controller.SelectedRecords[0].RecordIndex;
    sProductLineID := VarToStr(tvPDSPO.DataController.GetValue(iRecordID, tvPDSPOProductLineID.Index));
    sWOID := VarToStr(tvPDSPO.DataController.GetValue(iRecordID, tvPDSPOWOID.Index));
  end
  else
  if grdPO.ActiveLevel = lvPCTPO then
  begin
    iRecordID := tvPCTPO.Controller.SelectedRecords[0].RecordIndex;
    sProductLineID := VarToStr(tvPCTPO.DataController.GetValue(iRecordID, tvPCTPOProductLineID.Index));
    sWOID := VarToStr(tvPCTPO.DataController.GetValue(iRecordID, tvPCTPOWOID.Index));
  end
  else
  if grdPO.ActiveLevel = lvApp then
  begin
    iRecordID := tvApp.Controller.SelectedRecords[0].RecordIndex;
    sProductLineID := VarToStr(tvApp.DataController.GetValue(iRecordID, tvAppProductLineID.Index));
    sWOID := VarToStr(tvApp.DataController.GetValue(iRecordID, tvAppWOID.Index));
  end
  else
  if grdPO.ActiveLevel = lvSS then
  begin
    iRecordID := tvSS.Controller.SelectedRecords[0].RecordIndex;
    sProductLineID := VarToStr(tvSS.DataController.GetValue(iRecordID, tvSSProductLineID.Index));
    sWOID := VarToStr(tvSS.DataController.GetValue(iRecordID, tvSSWOID.Index));
  end
  else
  if grdPO.ActiveLevel = lvFL then
  begin
    iRecordID := tvFL.Controller.SelectedRecords[0].RecordIndex;
    sProductLineID := VarToStr(tvFL.DataController.GetValue(iRecordID, tvFLProductLineID.Index));
    sWOID := VarToStr(tvFL.DataController.GetValue(iRecordID, tvFLWOID.Index));
  end
  else
  if grdPO.ActiveLevel = lvDS then
  begin
    iRecordID := tvDS.Controller.SelectedRecords[0].RecordIndex;
    sProductLineID := VarToStr(tvDS.DataController.GetValue(iRecordID, tvDSProductLineID.Index));
    sWOID := VarToStr(tvDS.DataController.GetValue(iRecordID, tvDSWOID.Index));
  end
  else
  if grdPO.ActiveLevel = lvWC then
  begin
    iRecordID := tvWC.Controller.SelectedRecords[0].RecordIndex;
    sProductLineID := VarToStr(tvWC.DataController.GetValue(iRecordID, tvWCProductLineID.Index));
    sWOID := VarToStr(tvWC.DataController.GetValue(iRecordID, tvWCWOID.Index));
  end;

  ShowPO1.Enabled := StrToIntDef(sProductLineID,0) <> 0;
  ShowWO1.Enabled := StrToIntDef(sWOID,0) <> 0;
end;

procedure TfrmPurchaseOrders.POSearch(const aSearch: String);
var
  iPONum, iProductLineID, iJobID: Integer;
  frmPurchaseOrderEDIT: TfrmPurchaseOrderEDIT;
  frmProductPurchaseOrderDEF: TfrmProductPurchaseOrderDEF;
begin
  Screen.Cursor := crSQLWait;
  if FindPurchaseOrder(edtPOSearch.Text, iPONum, iProductLineID, iJobID) then
  begin
    if iProductLineID < 2 then
    begin
      frmPurchaseOrderEDIT := TfrmPurchaseOrderEDIT.Create(Self);
      try
        frmPurchaseOrderEDIT.PONum := iPONum;
        frmPurchaseOrderEDIT.UserID := gasBinder.UserID;
//        frmPurchaseOrderEDIT.ProductLine := sProductLine;
        frmPurchaseOrderEDIT.ProductLineID := iProductLineID;
        frmPurchaseOrderEDIT.ShowModal;
      finally
        frmPurchaseOrderEDIT.Release;
        btnRefresh.Click;
        Screen.Cursor := crDefault;
      end;
    end
    else
    begin
      frmProductPurchaseOrderDEF := TfrmProductPurchaseOrderDEF.Create(Self);
      try
        frmProductPurchaseOrderDEF.JobID := iJobID;
        frmProductPurchaseOrderDEF.UserID := gasBinder.UserID;
        frmProductPurchaseOrderDEF.ProductLineID := iProductLineID;
        frmProductPurchaseOrderDEF.PONum := iPONum;
        frmProductPurchaseOrderDEF.PONumMain := iPONum;
        frmProductPurchaseOrderDEF.Operations := False;
        frmProductPurchaseOrderDEF.Accounting := True;
        frmProductPurchaseOrderDEF.ShowModal;
      finally
        frmProductPurchaseOrderDEF.Release;
        btnRefresh.Click;
        Screen.Cursor := crDefault;
      end;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmPurchaseOrders.ShowPO1Click(Sender: TObject);
var
  frmProductPurchaseOrders: TfrmProductPurchaseOrders;
  iRecordID : integer;
  sJobID, sProductLineID: String;
  FBookMark : TBookmark;
begin
  inherited;
  FBookMark := TcxGridDBTableView(grdPO.ActiveView).DataController.DataSet.BookMark;

  if grdPO.ActiveLevel = lvAllPO then
  begin
    iRecordID := tvAllPO.Controller.SelectedRecords[0].RecordIndex;
    sJobID := VarToStr(tvAllPO.DataController.GetValue(iRecordID, tvAllPOJobID.Index));
    sProductLineID := VarToStr(tvAllPO.DataController.GetValue(iRecordID, tvAllPOProductLineID.Index));
  end
  else
  if grdPO.ActiveLevel = lvPDSPO then
  begin
    iRecordID := tvPDSPO.Controller.SelectedRecords[0].RecordIndex;
    sJobID := VarToStr(tvPDSPO.DataController.GetValue(iRecordID, tvPDSPOJobID.Index));
    sProductLineID := VarToStr(tvPDSPO.DataController.GetValue(iRecordID, tvPDSPOProductLineID.Index));
  end
  else
  if grdPO.ActiveLevel = lvPCTPO then
  begin
    iRecordID := tvPCTPO.Controller.SelectedRecords[0].RecordIndex;
    sJobID := VarToStr(tvPCTPO.DataController.GetValue(iRecordID, tvPCTPOJobID.Index));
    sProductLineID := VarToStr(tvPCTPO.DataController.GetValue(iRecordID, tvPCTPOProductLineID.Index));
  end
  else
  if grdPO.ActiveLevel = lvApp then
  begin
    iRecordID := tvApp.Controller.SelectedRecords[0].RecordIndex;
    sJobID := VarToStr(tvApp.DataController.GetValue(iRecordID, tvAppJobID.Index));
    sProductLineID := VarToStr(tvApp.DataController.GetValue(iRecordID, tvAppProductLineID.Index));
  end
  else
  if grdPO.ActiveLevel = lvSS then
  begin
    iRecordID := tvSS.Controller.SelectedRecords[0].RecordIndex;
    sJobID := VarToStr(tvSS.DataController.GetValue(iRecordID, tvSSJobID.Index));
    sProductLineID := VarToStr(tvSS.DataController.GetValue(iRecordID, tvSSProductLineID.Index));
  end
  else
  if grdPO.ActiveLevel = lvFL then
  begin
    iRecordID := tvFL.Controller.SelectedRecords[0].RecordIndex;
    sJobID := VarToStr(tvFL.DataController.GetValue(iRecordID, tvFLJobID.Index));
    sProductLineID := VarToStr(tvFL.DataController.GetValue(iRecordID, tvFLProductLineID.Index));
  end
  else
  if grdPO.ActiveLevel = lvDS then
  begin
    iRecordID := tvDS.Controller.SelectedRecords[0].RecordIndex;
    sJobID := VarToStr(tvDS.DataController.GetValue(iRecordID, tvDSJobID.Index));
    sProductLineID := VarToStr(tvDS.DataController.GetValue(iRecordID, tvDSProductLineID.Index));
  end
  else
  if grdPO.ActiveLevel = lvWC then
  begin
    iRecordID := tvWC.Controller.SelectedRecords[0].RecordIndex;
    sJobID := VarToStr(tvWC.DataController.GetValue(iRecordID, tvWCJobID.Index));
    sProductLineID := VarToStr(tvWC.DataController.GetValue(iRecordID, tvWCProductLineID.Index));
  end;

  if StrToIntDef(sProductLineID,0) = 0 then exit;

  Screen.Cursor := crHourGlass;
  frmProductPurchaseOrders := TfrmProductPurchaseOrders.Create(Self);
  try
    frmProductPurchaseOrders.JobID := StrToIntDef(sJobID,0);
    frmProductPurchaseOrders.ProductLineID := StrToIntDef(sProductLineID,0);
    frmProductPurchaseOrders.UserID := gasBinder.UserID;
    frmProductPurchaseOrders.ShowModal;
  finally
    frmProductPurchaseOrders.Release;
    btnRefresh.Click;
    TcxGridDBTableView(grdPO.ActiveView).DataController.DataSet.BookMark := FBookMark;
    tvAllPO.DataController.Search.Locate(tvAllPOJobID.Index, sJobID);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPurchaseOrders.ShowWO1Click(Sender: TObject);
var
  frmProductWorkOrderDEF: TfrmProductWorkOrderDEF;
  sProductID, sJobID, sProductLineID, sWOID: String;
  iRecordID: integer;
begin
  inherited;
  if grdPO.ActiveLevel = lvAllPO then
  begin
    iRecordID := tvAllPO.Controller.SelectedRecords[0].RecordIndex;
    sJobID := VarToStr(tvAllPO.DataController.GetValue(iRecordID, tvAllPOJobID.Index));
    sWOID := VarToStr(tvAllPO.DataController.GetValue(iRecordID, tvAllPOWOID.Index));
    sProductLineID := VarToStr(tvAllPO.DataController.GetValue(iRecordID, tvAllPOProductLineID.Index));
  end
  else
  if grdPO.ActiveLevel = lvPDSPO then
  begin
    iRecordID := tvPDSPO.Controller.SelectedRecords[0].RecordIndex;
    sJobID := VarToStr(tvPDSPO.DataController.GetValue(iRecordID, tvPDSPOJobID.Index));
    sWOID := VarToStr(tvAllPO.DataController.GetValue(iRecordID, tvPDSPOWOID.Index));
    sProductLineID := VarToStr(tvPDSPO.DataController.GetValue(iRecordID, tvPDSPOProductLineID.Index));
  end
  else
  if grdPO.ActiveLevel = lvPCTPO then
  begin
    iRecordID := tvPCTPO.Controller.SelectedRecords[0].RecordIndex;
    sJobID := VarToStr(tvPCTPO.DataController.GetValue(iRecordID, tvPCTPOJobID.Index));
    sWOID := VarToStr(tvAllPO.DataController.GetValue(iRecordID, tvPCTPOWOID.Index));
    sProductLineID := VarToStr(tvPCTPO.DataController.GetValue(iRecordID, tvPCTPOProductLineID.Index));
  end
  else
  if grdPO.ActiveLevel = lvApp then
  begin
    iRecordID := tvApp.Controller.SelectedRecords[0].RecordIndex;
    sJobID := VarToStr(tvApp.DataController.GetValue(iRecordID, tvAppJobID.Index));
    sWOID := VarToStr(tvApp.DataController.GetValue(iRecordID, tvAppWOID.Index));
    sProductLineID := VarToStr(tvApp.DataController.GetValue(iRecordID, tvAppProductLineID.Index));
  end
  else
  if grdPO.ActiveLevel = lvSS then
  begin
    iRecordID := tvSS.Controller.SelectedRecords[0].RecordIndex;
    sJobID := VarToStr(tvSS.DataController.GetValue(iRecordID, tvSSJobID.Index));
    sWOID := VarToStr(tvSS.DataController.GetValue(iRecordID, tvSSWOID.Index));
    sProductLineID := VarToStr(tvSS.DataController.GetValue(iRecordID, tvSSProductLineID.Index));
  end
  else
  if grdPO.ActiveLevel = lvFL then
  begin
    iRecordID := tvFL.Controller.SelectedRecords[0].RecordIndex;
    sJobID := VarToStr(tvFL.DataController.GetValue(iRecordID, tvFLJobID.Index));
    sWOID := VarToStr(tvFL.DataController.GetValue(iRecordID, tvFLWOID.Index));
    sProductLineID := VarToStr(tvFL.DataController.GetValue(iRecordID, tvFLProductLineID.Index));
  end
  else
  if grdPO.ActiveLevel = lvDS then
  begin
    iRecordID := tvDS.Controller.SelectedRecords[0].RecordIndex;
    sJobID := VarToStr(tvDS.DataController.GetValue(iRecordID, tvDSJobID.Index));
    sWOID := VarToStr(tvAllPO.DataController.GetValue(iRecordID, tvDSWOID.Index));
    sProductLineID := VarToStr(tvDS.DataController.GetValue(iRecordID, tvDSProductLineID.Index));
  end
  else
  if grdPO.ActiveLevel = lvWC then
  begin
    iRecordID := tvWC.Controller.SelectedRecords[0].RecordIndex;
    sJobID := VarToStr(tvWC.DataController.GetValue(iRecordID, tvWCJobID.Index));
    sWOID := VarToStr(tvWC.DataController.GetValue(iRecordID, tvWCWOID.Index));
    sProductLineID := VarToStr(tvWC.DataController.GetValue(iRecordID, tvWCProductLineID.Index));
  end;

  frmProductWorkOrderDEF := TfrmProductWorkOrderDEF.Create(Self);
  try
    frmProductWorkOrderDEF.ProductID := StrToIntDef(sProductID,0);
    frmProductWorkOrderDEF.JobID := StrToIntDef(sJobID,0);
    frmProductWorkOrderDEF.UserID := gasBinder.UserID;
    frmProductWorkOrderDEF.ProductLineID := StrToIntDef(sProductLineID,0);
    frmProductWorkOrderDEF.Operations := True;
//    frmProductWorkOrderDEF.AccountManager := FAccountManager;
    frmProductWorkOrderDEF.WOID := StrToIntDef(sWOID,0);
    frmProductWorkOrderDEF.ShowModal;
  finally
    frmProductWorkOrderDEF.Release;
    btnRefresh.Click;
  end;
end;

procedure TfrmPurchaseOrders.SolidSurfacePLReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmSolidSurfacePLReport.exe');
end;

function TfrmPurchaseOrders.StartMonthOfQuarter(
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

procedure TfrmPurchaseOrders.btnNewPOClick(Sender: TObject);
var
  frmPurchaseOrderDEF: TfrmPurchaseOrderDEF;
//  frmProductPurchaseOrderDEF : TfrmProductPurchaseOrderDEF;
  iProductLineID: Integer;
  sProductLine: String;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  iProductLineID := 0;

  if grdPO.ActiveView = tvAllPO then iProductLineID := 1;
  if grdPO.ActiveView = tvPCTPO then iProductLineID := 1;
  if grdPO.ActiveView = tvApp then iProductLineID := 2;
  if grdPO.ActiveView = tvSS then iProductLineID := 3;
  if grdPO.ActiveView = tvFL then iProductLineID := 4;
  if grdPO.ActiveView = tvDS then iProductLineID := 5;
  if grdPO.ActiveView = tvWC then iProductLineID := 6;

  if grdPO.ActiveView = tvAllPO then sProductLine := 'Cabinets';
  if grdPO.ActiveView = tvPCTPO then sProductLine := 'Cabinets';
  if grdPO.ActiveView = tvApp then sProductLine := 'Appliance';
  if grdPO.ActiveView = tvSS then sProductLine := 'Solid Surface';
  if grdPO.ActiveView = tvFL then sProductLine := 'Flooring';
  if grdPO.ActiveView = tvDS then sProductLine := 'Design Services';
  if grdPO.ActiveView = tvWC then sProductLine := 'Window Covering';

  if iProductLineID < 2 then
  begin
    frmPurchaseOrderDEF := TfrmPurchaseOrderDEF.Create(Self);
    try
      frmPurchaseOrderDEF.UserID := gasBinder.UserID;
      frmPurchaseOrderDEF.ProductLine := sProductLine;
      frmPurchaseOrderDEF.ProductLineID := GetProductLineID(sProductLine);
      frmPurchaseOrderDEF.ShowModal;
    finally
      frmPurchaseOrderDEF.Release;
      btnRefresh.Click;
      Screen.Cursor := crDefault;
    end;
  end
  else
  begin
//    frmProductPurchaseOrderDEF := TfrmProductPurchaseOrderDEF.Create(Self);
//    try
//      frmProductPurchaseOrderDEF.JobID := 0;
//      frmProductPurchaseOrderDEF.UserID := gasBinder.UserID;
//      frmProductPurchaseOrderDEF.ProductLineID := iProductLineID;
//      frmProductPurchaseOrderDEF.PONum := 0;
//      frmProductPurchaseOrderDEF.PONumMain := 0;
//      frmProductPurchaseOrderDEF.Operations := False;
//      frmProductPurchaseOrderDEF.Accounting := True;
//      frmProductPurchaseOrderDEF.ShowModal;
//    finally
//      frmProductPurchaseOrderDEF.Release;
//      btnRefresh.Click;
//      Screen.Cursor := crDefault;
//    end;
  end;
end;

procedure TfrmPurchaseOrders.DesignServicePLReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmDesignPLReport.exe');
end;

procedure TfrmPurchaseOrders.edtPOSearchKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then
  begin
    if (Length(edtPOSearch.Text) > 0) then POSearch(edtPOSearch.Text);
    edtPOSearch.Clear;
  end;
end;

function TfrmPurchaseOrders.EndDateOfQuarter(ADate: TDateTime;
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

procedure TfrmPurchaseOrders.ExecuteApp(sAppName, sPath: String);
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

procedure TfrmPurchaseOrders.LaunchReports(const sFile: string);
begin
  Screen.Cursor := crHourGlass;

  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + gasBinder.UserID
     + ' AutoUpdate=True',
     ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

procedure TfrmPurchaseOrders.LoadPOData;
begin
  Screen.Cursor := crSQLWait;
  try
    qryAllPO.Close;
    qryAllPO.SQL.Text := StringReplace(qryAllPO.SQL.Text,'SELECT PO.*','SELECT TOP 5000 PO.*',[]);
    qryAllPO.Open;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPurchaseOrders.LoadAllPOData;
begin
  Screen.Cursor := crSQLWait;
  try
    qryAllPO.Close;
    qryAllPO.SQL.Text := StringReplace(qryAllPO.SQL.Text,'SELECT TOP 5000 PO.*','SELECT PO.*',[]);
    qryAllPO.Open;
  finally
    Screen.Cursor := crDefault;
  end;
end;

end.
