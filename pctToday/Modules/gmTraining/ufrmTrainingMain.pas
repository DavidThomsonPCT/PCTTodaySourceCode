unit ufrmTrainingMain;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  Data.DB, cxDBData, cxTextEdit, cxCalendar, cxMemo, cxDropDownEdit,
  cxCurrencyEdit, cxCheckBox, cxContainer, Vcl.ComCtrls, dxCore, cxDateUtils,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, Data.Win.ADODB, dxPSCore,
  dxPScxCommon, cxClasses, cxGridCustomPopupMenu, cxGridPopupMenu, Vcl.StdCtrls,
  Vcl.Buttons, cxMaskEdit, PCTExpandAll, PCTCollapseAll, PCTPageSetup,
  PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton, Vcl.ToolWin, cxPC,
  cxGridLevel, cxGridBandedTableView, cxGridDBBandedTableView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, JvSystemPopup, Midaslib, dxScrollbarAnnotations, dxBarBuiltInMenu,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, dxUIAClasses;

type
  TfrmTrainingMain = class(TPCTSecureForm)
    PCTSecureGridPopUp: TcxGridPopupMenu;
    dxComponentPrinter1: TdxComponentPrinter;
    grdTracking: TcxGrid;
    gvEmployee: TcxGridDBTableView;
    tvTracking: TcxGridLevel;
    gvEmployeeID: TcxGridDBColumn;
    gvEmployeeLegalFirstName: TcxGridDBColumn;
    gvEmployeeLegalLastName: TcxGridDBColumn;
    gvEmployeeContactName: TcxGridDBColumn;
    gvEmployeeMainDept: TcxGridDBColumn;
    gvEmployeeSubDept: TcxGridDBColumn;
    gvEmployeeHireDate: TcxGridDBColumn;
    gvEmployeeNextFollowUp: TcxGridDBColumn;
    dxComponentPrinter1Link2: TdxGridReportLink;
    cxTabControl1: TcxTabControl;
    gvMilling: TcxGridDBTableView;
    gvMillingID: TcxGridDBColumn;
    gvMillingGreenBrown_BookCutting: TcxGridDBColumn;
    gvMillingEdgeBanding: TcxGridDBColumn;
    gvMillingPointToPoint: TcxGridDBColumn;
    gvMillingDoweling: TcxGridDBColumn;
    gvMillingOther: TcxGridDBColumn;
    gvMillingTrainee: TcxGridDBColumn;
    gvMillingTrainingDate: TcxGridDBColumn;
    gvMillingBeamSaw_380: TcxGridDBColumn;
    gvEng: TcxGridDBTableView;
    gvEngID: TcxGridDBColumn;
    gvEngDoorOrders: TcxGridDBColumn;
    gvEngJobPrep: TcxGridDBColumn;
    gvEngJobEng: TcxGridDBColumn;
    gvEngJobCheck: TcxGridDBColumn;
    gvEngJobReview: TcxGridDBColumn;
    gvEngOther: TcxGridDBColumn;
    gvEngTrainee: TcxGridDBColumn;
    gvEngTrainingDate: TcxGridDBColumn;
    JvMainMenu1: TJvMainMenu;
    mitmReports: TMenuItem;
    menuEmployee: TMenuItem;
    gvEmployeeStatus: TcxGridDBColumn;
    gvEmployeeEvalDate: TcxGridDBColumn;
    gvEmployeeEvalType: TcxGridDBColumn;
    gvEmployeeTermDate: TcxGridDBColumn;
    gvEmployeeCommit_Notes: TcxGridDBColumn;
    gvEmployeeEvalStage: TcxGridDBColumn;
    EmployeeTraining1: TMenuItem;
    gvTraining: TcxGridDBBandedTableView;
    gvTrainingID: TcxGridDBBandedColumn;
    gvTrainingLegalLastName: TcxGridDBBandedColumn;
    gvTrainingContactName: TcxGridDBBandedColumn;
    gvTrainingMainDept: TcxGridDBBandedColumn;
    gvTrainingSubDept: TcxGridDBBandedColumn;
    gvTrainingJobTitle: TcxGridDBBandedColumn;
    gvTrainingYears_Company: TcxGridDBBandedColumn;
    gvTrainingAbsence: TcxGridDBBandedColumn;
    gvTrainingTardies: TcxGridDBBandedColumn;
    gvTrainingMonths_Dept: TcxGridDBBandedColumn;
    gvTrainingTraining_For_Dept: TcxGridDBBandedColumn;
    gvTrainingTotal_ActualHrs: TcxGridDBBandedColumn;
    gvTrainingTotal_InstrHrs: TcxGridDBBandedColumn;
    gvTrainingTraining_Task: TcxGridDBBandedColumn;
    gvTrainingTraining_Start: TcxGridDBBandedColumn;
    gvTrainingSkill_Level: TcxGridDBBandedColumn;
    gvTrainingSkill_Status: TcxGridDBBandedColumn;
    gvTrainingWage_Group: TcxGridDBBandedColumn;
    gvFaceFrame: TcxGridDBTableView;
    gvFaceFrameID: TcxGridDBColumn;
    gvFaceFrameFFAssembly: TcxGridDBColumn;
    gvFaceFrameShakerPanels: TcxGridDBColumn;
    gvFaceFrameBeadedOpenings: TcxGridDBColumn;
    gvFaceFrameRaisedPanels: TcxGridDBColumn;
    gvFaceFramePanelFrames: TcxGridDBColumn;
    gvFaceFrameFlutesCorbels: TcxGridDBColumn;
    gvFaceFrameOther: TcxGridDBColumn;
    gvFaceFrameTrainee: TcxGridDBColumn;
    gvFaceFrameTrainingDate: TcxGridDBColumn;
    gvEngProdJobEng: TcxGridDBColumn;
    gvEngCustomJobEng: TcxGridDBColumn;
    gvEngFramelessJobEng: TcxGridDBColumn;
    gvNailing: TcxGridDBTableView;
    gvNailingID: TcxGridDBColumn;
    gvNailingStacking: TcxGridDBColumn;
    gvNailingNailingCabinet: TcxGridDBColumn;
    gvNailingNailingOther: TcxGridDBColumn;
    gvNailingTrainee: TcxGridDBColumn;
    gvNailingTrainingDate: TcxGridDBColumn;
    gvLineSanding: TcxGridDBTableView;
    gvLineSandingID: TcxGridDBColumn;
    gvLineSandingSanding: TcxGridDBColumn;
    gvLineSandingPanelInstall: TcxGridDBColumn;
    gvLineSandingSandingQA: TcxGridDBColumn;
    gvLineSandingOther: TcxGridDBColumn;
    gvLineSandingTrainee: TcxGridDBColumn;
    gvLineSandingTrainingDate: TcxGridDBColumn;
    gvLineSandingTotalHours: TcxGridDBColumn;
    gvCDR: TcxGridDBTableView;
    gvCDRID: TcxGridDBColumn;
    gvCDRCustomItems: TcxGridDBColumn;
    gvCDRSandingCustomItems: TcxGridDBColumn;
    gvCDRTrainee: TcxGridDBColumn;
    gvCDRTrainingDate: TcxGridDBColumn;
    gvFinalAssembly: TcxGridDBTableView;
    gvFinalAssemblyID: TcxGridDBColumn;
    gvFinalAssemblyTrainee: TcxGridDBColumn;
    gvFinalAssemblyTrainingDate: TcxGridDBColumn;
    gvFinalAssemblyTotalHours: TcxGridDBColumn;
    gvFinalAssemblyDrawerBox: TcxGridDBColumn;
    gvFinalAssemblyDrawerFaceSlide: TcxGridDBColumn;
    gvFinalAssemblyDrawerInstall: TcxGridDBColumn;
    gvFinalAssemblyShelfDoorInstall: TcxGridDBColumn;
    gvFinalAssemblySpecialHardware: TcxGridDBColumn;
    gvFinalAssemblyFinalInspection: TcxGridDBColumn;
    gvFinalAssemblyEuroBox: TcxGridDBColumn;
    gvFinalAssemblyOther: TcxGridDBColumn;
    gvMolding: TcxGridDBTableView;
    gvMoldingID: TcxGridDBColumn;
    gvMoldingFeedGangRip: TcxGridDBColumn;
    gvMoldingTailingGangRip: TcxGridDBColumn;
    gvMoldingFeedMolding: TcxGridDBColumn;
    gvMoldingPullMolding: TcxGridDBColumn;
    gvMoldingTooling: TcxGridDBColumn;
    gvMoldingSetupMolder: TcxGridDBColumn;
    gvMoldingOther: TcxGridDBColumn;
    gvMoldingTrainee: TcxGridDBColumn;
    gvMoldingTrainingDate: TcxGridDBColumn;
    gvFinishing: TcxGridDBTableView;
    gvFinishingID: TcxGridDBColumn;
    gvFinishingCabinetMasking: TcxGridDBColumn;
    gvFinishingLoadingTowline: TcxGridDBColumn;
    gvFinishingSandingStainWiping: TcxGridDBColumn;
    gvFinishingUnloadingTowline: TcxGridDBColumn;
    gvFinishingCabinetCleaning: TcxGridDBColumn;
    gvFinishingDoorQA: TcxGridDBColumn;
    gvFinishingMoldingQA: TcxGridDBColumn;
    gvFinishingCabinetQA: TcxGridDBColumn;
    gvFinishingStainSpray: TcxGridDBColumn;
    gvFinishingSealerPrimerSpray: TcxGridDBColumn;
    gvFinishingClearTonerSpray: TcxGridDBColumn;
    gvFinishingPaintSpray: TcxGridDBColumn;
    gvFinishingGlazing: TcxGridDBColumn;
    gvFinishingFinishTouchup: TcxGridDBColumn;
    gvFinishingOther: TcxGridDBColumn;
    gvFinishingTrainee: TcxGridDBColumn;
    gvFinishingTrainingDate: TcxGridDBColumn;
    gvFinishingNonWorked: TcxGridDBColumn;
    gvFinishingSafety: TcxGridDBColumn;
    gvFinishingEmpDepartment: TcxGridDBColumn;
    gvFinishingComments: TcxGridDBColumn;
    gvFinishingOvertime: TcxGridDBColumn;
    gvEmployeeSort: TcxGridDBColumn;
    gvEmployeeGroup: TcxGridDBColumn;
    gvEmployeeEmployeeBadgeNum: TcxGridDBColumn;
    gvDoor: TcxGridDBTableView;
    gvDoorID: TcxGridDBColumn;
    gvDoorDoorReceiving: TcxGridDBColumn;
    gvDoorDoorBoring: TcxGridDBColumn;
    gvDoorDoorSanding: TcxGridDBColumn;
    gvDoorOther: TcxGridDBColumn;
    gvDoorTrainee: TcxGridDBColumn;
    gvDoorTrainingDate: TcxGridDBColumn;
    gvCDROther: TcxGridDBColumn;
    gvCDRNonWorked: TcxGridDBColumn;
    gvDoorNonWorked: TcxGridDBColumn;
    gvEngNonWorked: TcxGridDBColumn;
    gvFaceFrameNonWorked: TcxGridDBColumn;
    gvFinalAssemblyNonWorked: TcxGridDBColumn;
    gvLineSandingNonWorked: TcxGridDBColumn;
    gvMillingNonWorked: TcxGridDBColumn;
    gvMoldingNonWorked: TcxGridDBColumn;
    gvNailingNonWorked: TcxGridDBColumn;
    gvCDRSafety: TcxGridDBColumn;
    gvDoorSafety: TcxGridDBColumn;
    gvEngSafety: TcxGridDBColumn;
    gvFaceFrameSafety: TcxGridDBColumn;
    gvFinalAssemblySafety: TcxGridDBColumn;
    gvLineSandingSafety: TcxGridDBColumn;
    gvMillingSafety: TcxGridDBColumn;
    gvMoldingSafety: TcxGridDBColumn;
    gvNailingSafety: TcxGridDBColumn;
    gvStorage: TcxGridDBTableView;
    gvStorageID: TcxGridDBColumn;
    gvStorageLoadingTrucks: TcxGridDBColumn;
    gvStorageReceivingSupplies: TcxGridDBColumn;
    gvStorageStoringCabinets: TcxGridDBColumn;
    gvStorageOther: TcxGridDBColumn;
    gvStorageTrainee: TcxGridDBColumn;
    gvStorageTrainingDate: TcxGridDBColumn;
    gvStorageNonWorked: TcxGridDBColumn;
    gvStorageSafety: TcxGridDBColumn;
    SkillsMatrix1: TMenuItem;
    EmployeePerformance1: TMenuItem;
    gvNailingNailingFrameless: TcxGridDBColumn;
    SuggestionsReport1: TMenuItem;
    gvFinalAssemblyDovetailDrawer: TcxGridDBColumn;
    gvMillingEmpDepartment: TcxGridDBColumn;
    gvFaceFrameEmpDepartment: TcxGridDBColumn;
    gvFinalAssemblyEmpDepartment: TcxGridDBColumn;
    gvLineSandingEmpDepartment: TcxGridDBColumn;
    gvMoldingEmpDepartment: TcxGridDBColumn;
    gvNailingEmpDepartment: TcxGridDBColumn;
    gvStorageEmpDepartment: TcxGridDBColumn;
    gvCDREmpDepartment: TcxGridDBColumn;
    gvEngEmpDepartment: TcxGridDBColumn;
    gvCDRComments: TcxGridDBColumn;
    gvDoorComments: TcxGridDBColumn;
    gvEngComments: TcxGridDBColumn;
    gvFaceFrameComments: TcxGridDBColumn;
    gvFinalAssemblyComments: TcxGridDBColumn;
    gvLineSandingComments: TcxGridDBColumn;
    gvMillingComments: TcxGridDBColumn;
    gvMoldingComments: TcxGridDBColumn;
    gvNailingComments: TcxGridDBColumn;
    gvStorageComments: TcxGridDBColumn;
    gvWorkOrder: TcxGridDBTableView;
    gvWorkOrderID: TcxGridDBColumn;
    gvWorkOrderWorkOrderItems: TcxGridDBColumn;
    gvWorkOrderTrainee: TcxGridDBColumn;
    gvWorkOrderTrainingDate: TcxGridDBColumn;
    gvWorkOrderOther: TcxGridDBColumn;
    gvWorkOrderNonWorked: TcxGridDBColumn;
    gvWorkOrderSafety: TcxGridDBColumn;
    gvWorkOrderEmpDepartment: TcxGridDBColumn;
    gvWorkOrderComments: TcxGridDBColumn;
    gvWorkOrdercTotalHours: TcxGridDBColumn;
    EmployeeOvertime1: TMenuItem;
    gvCDROvertime: TcxGridDBColumn;
    gvDoorOvertime: TcxGridDBColumn;
    gvEngOvertime: TcxGridDBColumn;
    gvFaceFrameOvertime: TcxGridDBColumn;
    gvFinalAssemblyOvertime: TcxGridDBColumn;
    gvLineSandingOvertime: TcxGridDBColumn;
    gvMillingOvertime: TcxGridDBColumn;
    gvMoldingOvertime: TcxGridDBColumn;
    gvNailingOvertime: TcxGridDBColumn;
    gvStorageOvertime: TcxGridDBColumn;
    gvWorkOrderOvertime: TcxGridDBColumn;
    gvMillingDrawerDowelDado: TcxGridDBColumn;
    gvMillingStacking: TcxGridDBColumn;
    gvFaceFrameCutAndKit: TcxGridDBColumn;
    gvFinal: TcxGridDBBandedTableView;
    gvFinalDrawerBox: TcxGridDBBandedColumn;
    gvFinalDrawerFaceSlide: TcxGridDBBandedColumn;
    gvFinalDrawerInstall: TcxGridDBBandedColumn;
    gvFinalShelfDoorInstall: TcxGridDBBandedColumn;
    gvFinalSpecialHardware: TcxGridDBBandedColumn;
    gvFinalFinalInspection: TcxGridDBBandedColumn;
    gvFinalEuroBox: TcxGridDBBandedColumn;
    gvFinalOther: TcxGridDBBandedColumn;
    gvFinalTrainee: TcxGridDBBandedColumn;
    gvFinalEmpDepartment: TcxGridDBBandedColumn;
    gvFinalSafety: TcxGridDBBandedColumn;
    gvFinalComments: TcxGridDBBandedColumn;
    gvFinalOvertime: TcxGridDBBandedColumn;
    gvFinalID: TcxGridDBBandedColumn;
    gvFinalNonWorked: TcxGridDBBandedColumn;
    gvFinalTrainingDate: TcxGridDBBandedColumn;
    gvFinalClosetTask: TcxGridDBBandedColumn;
    gvFinalDrillDrawersHinge: TcxGridDBBandedColumn;
    gvFinalcTotalHours: TcxGridDBBandedColumn;
    gvCDRcTotalHours: TcxGridDBColumn;
    gvMillingcTotalHours: TcxGridDBColumn;
    gvDoorcTotalHours: TcxGridDBColumn;
    gvEngcTotalHours: TcxGridDBColumn;
    gvFaceFramecTotalHours: TcxGridDBColumn;
    gvLineSandingcTotalHours: TcxGridDBColumn;
    gvCDRLevel2: TcxGridDBColumn;
    gvCDRLevel3: TcxGridDBColumn;
    gvNailingCustomItemsNailing: TcxGridDBColumn;
    gvNailingcTotalHours: TcxGridDBColumn;
    gvMoldingcTotalHours: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    cxStyle3: TcxStyle;
    cxStyle4: TcxStyle;
    cxStyle5: TcxStyle;
    cxStyle6: TcxStyle;
    cxStyle7: TcxStyle;
    cxStyle8: TcxStyle;
    cxStyle9: TcxStyle;
    cxStyle10: TcxStyle;
    cxStyle11: TcxStyle;
    cxStyle12: TcxStyle;
    cxStyle13: TcxStyle;
    gvStoragecTotalHours: TcxGridDBColumn;
    gvAdmin: TcxGridDBTableView;
    gvAdminID: TcxGridDBColumn;
    gvAdminAdminAndSafety: TcxGridDBColumn;
    gvAdminTrainee: TcxGridDBColumn;
    gvAdminTrainingDate: TcxGridDBColumn;
    gvAdminOther: TcxGridDBColumn;
    gvAdminNonWorked: TcxGridDBColumn;
    gvAdminSafety: TcxGridDBColumn;
    gvAdminEmpDepartment: TcxGridDBColumn;
    gvAdminComments: TcxGridDBColumn;
    gvAdmincTotalHours: TcxGridDBColumn;
    gvFinishingcTotalHours: TcxGridDBColumn;
    gvFinishingGroup: TcxGridDBColumn;
    qryBlankRecords: TADODataSet;
    gvFinalPrepFLDoors: TcxGridDBBandedColumn;
    gvFaceFrameMiscTasks: TcxGridDBColumn;
    gvMillingBeamSawStockParts: TcxGridDBColumn;
    gvMillingEdgeBandStockParts: TcxGridDBColumn;
    gvAdminEmpID: TcxGridDBColumn;
    gvCDREmpID: TcxGridDBColumn;
    gvDoorEmpID: TcxGridDBColumn;
    gvEngEmpID: TcxGridDBColumn;
    gvFaceFrameEmpID: TcxGridDBColumn;
    gvFinalEmpID: TcxGridDBBandedColumn;
    gvFinishingEmpID: TcxGridDBColumn;
    gvMillingEmpID: TcxGridDBColumn;
    gvMoldingEmpID: TcxGridDBColumn;
    gvNailingEmpID: TcxGridDBColumn;
    gvStorageEmpID: TcxGridDBColumn;
    gvWorkOrderEmpID: TcxGridDBColumn;
    gvFinalAbsent: TcxGridDBBandedColumn;
    gvEngcTotalWorked: TcxGridDBColumn;
    gvMillingcTotalWorked: TcxGridDBColumn;
    gvFaceFramecTotalWorked: TcxGridDBColumn;
    gvNailingcTotalWorked: TcxGridDBColumn;
    gvDoorcTotalWorked: TcxGridDBColumn;
    gvCDRcTotalWorked: TcxGridDBColumn;
    gvFinishingcTotalWorked: TcxGridDBColumn;
    gvFinalcTotalWorked: TcxGridDBBandedColumn;
    gvMoldingcTotalWorked: TcxGridDBColumn;
    gvStoragecTotalWorked: TcxGridDBColumn;
    gvWorkOrdercTotalWorked: TcxGridDBColumn;
    gvAdmincTotalWorked: TcxGridDBColumn;
    gvNailingNailingIsland: TcxGridDBColumn;
    gvDoorEmpDepartment: TcxGridDBColumn;
    gvDelivery: TcxGridDBTableView;
    gvDeliveryID: TcxGridDBColumn;
    gvDeliveryLoadingTrucks: TcxGridDBColumn;
    gvDeliveryReceivingSupplies: TcxGridDBColumn;
    gvDeliveryStoringCabinets: TcxGridDBColumn;
    gvDeliveryOther: TcxGridDBColumn;
    gvDeliveryTrainee: TcxGridDBColumn;
    gvDeliveryTrainingDate: TcxGridDBColumn;
    gvDeliveryNonWorked: TcxGridDBColumn;
    gvDeliverySafety: TcxGridDBColumn;
    gvDeliveryEmpDepartment: TcxGridDBColumn;
    gvDeliveryComments: TcxGridDBColumn;
    gvDeliveryOvertime: TcxGridDBColumn;
    gvDeliverycTotalHours: TcxGridDBColumn;
    gvDeliveryEmpID: TcxGridDBColumn;
    gvDeliverycTotalWorked: TcxGridDBColumn;
    N1: TMenuItem;
    EmployeePTO1: TMenuItem;
    ShopStaffing1: TMenuItem;
    tvInstallers: TcxGridDBTableView;
    tvInstallersID: TcxGridDBColumn;
    tvInstallersLegalFirstName: TcxGridDBColumn;
    tvInstallersLegalLastName: TcxGridDBColumn;
    tvInstallersContactName: TcxGridDBColumn;
    tvInstallersMainDept: TcxGridDBColumn;
    tvInstallersSubDept: TcxGridDBColumn;
    tvInstallersPosition: TcxGridDBColumn;
    tvInstallersHireDate: TcxGridDBColumn;
    tvInstallersFullName: TcxGridDBColumn;
    tvInstallersEmployeeBadgeNum: TcxGridDBColumn;
    tvInstallersStatus: TcxGridDBColumn;
    pnlTop: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefreshGrid: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton4: TToolButton;
    btnReference: TToolButton;
    btnGoldenKey: TToolButton;
    btnAddEmp: TToolButton;
    gbDate: TGroupBox;
    Label1: TLabel;
    lbEmpTaskHours: TLabel;
    cbTrainingDate: TcxDateEdit;
    btnAddEmployee: TBitBtn;
    gbSwingShift: TGroupBox;
    btnMoon: TBitBtn;
    btnSun: TBitBtn;
    btnAll: TBitBtn;
    btnCrews: TToolButton;
    tvInstallersIsCrew: TcxGridDBColumn;
    ToolButton5: TToolButton;
    tvInstallersTermDate: TcxGridDBColumn;
    tvTrainingTime: TcxGridDBTableView;
    tvTrainingTimeID: TcxGridDBColumn;
    tvTrainingTimeEmployeeID: TcxGridDBColumn;
    tvTrainingTimeEmpDepartment: TcxGridDBColumn;
    tvTrainingTimeTaskID: TcxGridDBColumn;
    tvTrainingTimeTask: TcxGridDBColumn;
    tvTrainingTimeDepartment: TcxGridDBColumn;
    tvTrainingTimeTrainerID: TcxGridDBColumn;
    tvTrainingTimeHours: TcxGridDBColumn;
    tvTrainingTimeTrainingDate: TcxGridDBColumn;
    tvTrainingTimeTransferedBy: TcxGridDBColumn;
    tvTrainingTimeTrainerFeedback: TcxGridDBColumn;
    tvTrainingTimeEmployeeFeedback: TcxGridDBColumn;
    tvTrainingTimePosition: TcxGridDBColumn;
    tvTrainingTimeSubDept: TcxGridDBColumn;
    tvTrainingTimeTermDate: TcxGridDBColumn;
    tvTrainingTimeEmpID: TcxGridDBColumn;
    tvTrainingTimeFullName: TcxGridDBColumn;
    tvTrainingTimeTotalHours: TcxGridDBColumn;
    tvTrainingTimeTotalWorked: TcxGridDBColumn;
    tvTrainingTimecTotalHours: TcxGridDBColumn;
    tvTrainingTimecTotalWorked: TcxGridDBColumn;
    tvTrainingTimeTrainer: TcxGridDBColumn;
    Modules1: TMenuItem;
    rainingDeptsTasks1: TMenuItem;
    cxLookAndFeelController1: TcxLookAndFeelController;
    btnAddTrainingHours: TBitBtn;
    gvLineSandingEmpID: TcxGridDBColumn;
    pmTraining: TPopupMenu;
    Delete1: TMenuItem;
    delTrainingTime: TADOCommand;
    Button1: TButton;
    gvEmployeeJobTitle: TcxGridDBColumn;
    gvMillingGroup: TcxGridDBColumn;
    gvFinalAssemblyColumn1: TcxGridDBColumn;
    gvFinalGroup: TcxGridDBBandedColumn;
    gvStorageGroup: TcxGridDBColumn;
    gvEmployeePoints: TcxGridDBColumn;
    gvEmployeeMonthCallIns: TcxGridDBColumn;
    gvEmployeeQuarterCallIns: TcxGridDBColumn;
    gvEmployeeYearCallIns: TcxGridDBColumn;
    gvEmployeeMonthErrors: TcxGridDBColumn;
    gvEmployeeQuarterErrors: TcxGridDBColumn;
    gvEmployeeYearErrors: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure gvEmployeeDblClick(Sender: TObject);
    function VarNullToString(varValue: Variant): string;
    procedure cxTabControl1Change(Sender: TObject);
    procedure cbTrainingDatePropertiesEditValueChanged(Sender: TObject);
    procedure gvMillingEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvEngEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvEmployeeEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure menuEmployeeClick(Sender: TObject);
    procedure EmployeeTraining1Click(Sender: TObject);
    procedure gvEmployeeCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure gvTrainingMonths_DeptGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure btnGoldenKeyClick(Sender: TObject);
    procedure gvTrainingDblClick(Sender: TObject);
    procedure btnAddEmployeeClick(Sender: TObject);
    procedure gvEngFocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure gvMillingFocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure gvFaceFrameEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvFaceFrameFocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure gvLineSandingEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvLineSandingFocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure gvNailingEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvNailingFocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure gvCDREditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvCDRFocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure gvFinalAssemblyEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvFinalAssemblyFocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure gvMoldingEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvMoldingFocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure gvFinishingEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvFinishingFocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure gvEmployeeNextFollowUpGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvDoorEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvDoorFocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure btnAllClick(Sender: TObject);
    procedure btnSunClick(Sender: TObject);
    procedure btnMoonClick(Sender: TObject);
    procedure gvStorageEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvStorageFocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure SkillsMatrix1Click(Sender: TObject);
    procedure btnAddEmpClick(Sender: TObject);
    procedure btnReferenceClick(Sender: TObject);
    procedure EmployeePerformance1Click(Sender: TObject);
    procedure SuggestionsReport1Click(Sender: TObject);
    procedure gvWorkOrderEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvWorkOrderFocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure EmployeeOvertime1Click(Sender: TObject);
    procedure gvFinalFocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure gvFinalEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvFinalCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure gvEngcTotalHoursGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure dxComponentPrinter1Link2GetCellHeight(Sender: TdxGridReportLink;
      AView: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      ATableItem: TcxCustomGridTableItem; var AHeight: Integer);
    procedure dxComponentPrinter1Link2InitializeHeaderCell(
      Sender: TdxGridReportLink; AView: TcxGridTableView;
      AColumn: TcxGridColumn; AnItem: TdxReportCellString);
    procedure gvEngCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure gvCDRCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure gvDoorCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure gvFaceFrameCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure gvFinalCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure gvFinishingCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure gvMillingCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure gvMoldingCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure gvNailingCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure gvStorageCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure gvWorkOrderCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure gvAdminCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure gvAdminEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvAdminFocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure gvEngEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvAdminEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvCDREditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvDoorEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvFaceFrameEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvFinalEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvFinishingEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvMillingEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvMoldingEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvNailingEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvStorageEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvWorkOrderEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvDeliveryCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure gvDeliveryEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvDeliveryEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvDeliveryFocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure EmployeePTO1Click(Sender: TObject);
    procedure ShopStaffing1Click(Sender: TObject);
    procedure tvInstallersDblClick(Sender: TObject);
    procedure tvInstallersCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnCrewsClick(Sender: TObject);
    procedure gvMillingcTotalHoursStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvInstallersStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
    procedure gvFinalcTotalHoursStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvTrainingTimeEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure rainingDeptsTasks1Click(Sender: TObject);
    procedure tvTrainingTimecTotalHoursStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvTrainingTimeCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure btnAddTrainingHoursClick(Sender: TObject);
    procedure gvLineSandingTotalHoursStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvLineSandingCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure Delete1Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);

  private
    { Private declarations }
    fEmpTaskHours: real;
    function AddHrs(AText: string): string;
    function TotalHoursStyle(aView: TcxGridDBBandedTableView;
      aRecord: TcxCustomGridRecord): TcxStyle; overload;
    function TotalHoursStyle(aView: TcxGridDBTableView;
      aRecord: TcxCustomGridRecord): TcxStyle; overload;
    procedure GetEmployeeOtherDepts(const aEmployeeID: Integer);
    function PrintHeading(const aView:TcxGridDBTableView;
      const aHeading: string): String; overload;
    function PrintHeading(const aView:TcxGridDBBandedTableView;
      const aHeading: string): String; overload;
    procedure LaunchReports(const sFile: string);
  public
    { Public declarations }
    sEmployeeID, sExceptionsID, sDate, sCaller, sSubDept, sTitle: string;
    dTraining: TDateTime;
    bAllow, bGoldenKey, bWages: Boolean;
  end;

  TdxMyGridReportLink = class(TdxGridReportLink);

var
  frmTrainingMain: TfrmTrainingMain;

implementation

uses
  udmTrainingMain, ufrmTrainingDEF, uGasBinder, udmEmployeeFollowUpLog,
  ufrmEmployeeFollowUpLog, uGridOperations, ufrmEmployeePerformance2,
  udmEmployeeTraining, ufrmEmployeeTraining, ufrmTrainingAddEmployee,
  ufrmTrainingReference, ufrmSuggestionsReport, ufrmEmployeeOvertime,
  ufrmOtherDepartments, ufrmEmployeePTO, ufrmShopStaffing, ufrmInstallCrew,
  uExecuteApp, ufrmEmployeeTrainingTime, ufrmGroupPerformance;

{$R *.dfm}

procedure TfrmTrainingMain.btnAllClick(Sender: TObject);
begin
  inherited;
  with gvFinishing.DataController.Filter do
  begin
    Clear;
    Active := True;
  end;

  with gvMilling.DataController.Filter do
  begin
    Clear;
    Active := True;
  end;

  with gvFinal.DataController.Filter do
  begin
    Clear;
    Active := True;
  end;

  with gvStorage.DataController.Filter do
  begin
    Clear;
    Active := True;
  end;
end;

function TfrmTrainingMain.AddHrs(AText: string): string;
begin
  Result := '';
  if AText <> '' then
    Result := Format('%2.2f',[StrToFloatDef(AText,0)]) + ' Hrs'
end;

procedure TfrmTrainingMain.btnAddEmpClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
    if frmTrainingDEF = nil then
      Application.CreateForm(TfrmTrainingDEF, frmTrainingDEF);

    with frmTrainingDEF do
    begin
      sEmployeeID := '0';
      bGoldenKey := Self.bGoldenKey;
      sCaller := 'Employee';
      ShowModal;
    end;
  finally
    FreeAndNil(frmTrainingDEF);
    dmTrainingMain.qryTraining.Close;
    dmTrainingMain.qryTraining.Open;
    with gvEmployee.DataController.DataSet do
    begin
      Locate('ID', StrToIntDef(sEmployeeID, 0), []);
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmTrainingMain.btnAddEmployeeClick(Sender: TObject);
begin
  inherited;

  Screen.Cursor := crSQLWait;
  try
    if frmTrainingAddEmployee = nil then
      Application.CreateForm(TfrmTrainingAddEmployee, frmTrainingAddEmployee);

    with frmTrainingAddEmployee do
    begin
      sDate := cbTrainingDate.Text;
      sCaller := self.sCaller;
      sUserID := gasBinder.UserID;
      ShowModal;
    end;
  finally
    FreeAndNil(frmTrainingAddEmployee);
    btnRefreshGrid.Click;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmTrainingMain.btnGoldenKeyClick(Sender: TObject);
begin
  inherited;
  bWages := True;
  btnGoldenKey.Down := True;
  frmTrainingMain.Caption := 'Employee Management - Admin Mode';
end;

procedure TfrmTrainingMain.btnMoonClick(Sender: TObject);
begin
  inherited;
  with gvFinishing.DataController.Filter do
  begin
    Clear;
    Root.BoolOperatorKind := fboOR;
    Root.AddItem(gvFinishingGroup, foLike, 'C', 'C');
    Active := True;
  end;

  with gvMilling.DataController.Filter do
  begin
    Clear;
    Root.BoolOperatorKind := fboOR;
    Root.AddItem(gvMillingGroup, foLike, 'C', 'C');
    Active := True;
  end;

  with gvFinal.DataController.Filter do
  begin
    Clear;
    Root.BoolOperatorKind := fboOR;
    Root.AddItem(gvFinalGroup, foLike, 'C', 'C');
    Active := True;
  end;

  with gvStorage.DataController.Filter do
  begin
    Clear;
    Root.BoolOperatorKind := fboOR;
    Root.AddItem(gvStorageGroup, foLike, 'C', 'C');
    Active := True;
  end;
end;

procedure TfrmTrainingMain.btnReferenceClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
    if frmTrainingReference = nil then
      Application.CreateForm(TfrmTrainingReference, frmTrainingReference);

    with frmTrainingReference do
    begin
      frmTrainingReference.ShowModal;
    end;
  finally
    FreeAndNil(frmTrainingReference);
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmTrainingMain.btnSunClick(Sender: TObject);
begin
  inherited;
  with gvFinishing.DataController.Filter do
  begin
    Clear;
    Root.BoolOperatorKind := fboOR;
    Root.AddItem(gvFinishingGroup, foLike, 'A', 'A');
    Root.AddItem(gvFinishingGroup, foLike, 'B', 'B');
    Active := True;
  end;

  with gvMilling.DataController.Filter do
  begin
    Clear;
    Root.BoolOperatorKind := fboOR;
    Root.AddItem(gvMillingGroup, foLike, 'A', 'A');
    Root.AddItem(gvMillingGroup, foLike, 'B', 'B');
    Active := True;
  end;

  with gvFinal.DataController.Filter do
  begin
    Clear;
    Root.BoolOperatorKind := fboOR;
    Root.AddItem(gvFinalGroup, foLike, 'A', 'A');
    Root.AddItem(gvFinalGroup, foLike, 'B', 'B');
    Active := True;
  end;

  with gvStorage.DataController.Filter do
  begin
    Clear;
    Root.BoolOperatorKind := fboOR;
    Root.AddItem(gvStorageGroup, foLike, 'A', 'A');
    Root.AddItem(gvStorageGroup, foLike, 'B', 'B');
    Active := True;
  end;
end;

procedure TfrmTrainingMain.Button1Click(Sender: TObject);
var
  frmGroupPerformance: TfrmGroupPerformance;
begin
  inherited;
  frmGroupPerformance := TfrmGroupPerformance.Create(self);
  try
    frmGroupPerformance.UserID := gasBinder.UserID;
    frmGroupPerformance.ShowModal;
  finally
    frmGroupPerformance.Release;
  end;
end;

procedure TfrmTrainingMain.btnAddTrainingHoursClick(Sender: TObject);
var
  frmEmployeeTrainingTime: TfrmEmployeeTrainingTime;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  frmEmployeeTrainingTime := TfrmEmployeeTrainingTime.Create(Self);
  try
    frmEmployeeTrainingTime.ID := 0;
    frmEmployeeTrainingTime.ShowModal;
  finally
    frmEmployeeTrainingTime.Release;
  end;
  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmTrainingMain.cbTrainingDatePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  if cbTrainingDate.EditValue > Now then
  begin
    MessageDlg('Future dates are not allowed.', mtWarning, [mbOK], 0);
    cbTrainingDate.Date := Date;
    cbTrainingDate.SetFocus;
    exit;
  end;
  fEmpTaskHours := dmTrainingMain.GetEmpTaskHours(FormatDateTime('yyyy-mm-dd',
    cbTrainingDate.Date));
  lbEmpTaskHours.Caption := 'Hours: ' + FloatToStr(fEmpTaskHours);
  cxTabControl1Change(self);
end;

procedure TfrmTrainingMain.cxTabControl1Change(Sender: TObject);
var
  sID, sTrainee, sql1: string;
begin
  inherited;
  Toolbar1.SetFocus;

  dmTrainingMain.PostOpen;

  if bAllow <> True then
    grdTracking.Enabled := False
  else
    grdTracking.Enabled := True;

//  gbSwingShift.Visible := False;
//  gbSwingShift.Enabled := False;

  btnMoon.Enabled := False;
  btnSun.Enabled := False;
  btnAll.Enabled := False;
  btnAddTrainingHours.Enabled := False;

  Screen.Cursor := crHourglass;

  dxComponentPrinter1Link2.PrinterPage.ScaleFactor := 100;
  dxComponentPrinter1Link2.PrinterPage.DMPaper := DMPAPER_LEGAL;

  btnCrews.Visible := False;

  {$region 'TabIndex 0 - Employee'}
  if cxTabControl1.TabIndex = 0 then
  begin
    tvTracking.GridView := gvEmployee;

//    gbDate.Visible := False;
//    btnGoldenKey.Visible := True;
//    btnAddEmp.Visible := True;

    gvEmployeeSubDept.Visible := False;
    gvEmployeeEvalDate.Visible := False;
    gvEmployeeEvalType.Visible := False;

    gbDate.Enabled := False;
    btnGoldenKey.Enabled := bGoldenKey;
    btnAddEmp.Enabled := True;

    gvEmployeeSubDept.GroupIndex := 0;
    gvEmployeeEvalStage.GroupIndex := -1;
    with dmTrainingMain.qryTraining do
    begin
      Close;
      sql.Clear;
      sql.Add(
        'DECLARE @MONTHSTART DATETIME '+
        'DECLARE @MONTHEND DATETIME '+
        'DECLARE @QUARTERSTART DATETIME '+
        'DECLARE @QUARTEREND DATETIME '+
        'DECLARE @YEARSTART DATETIME '+
        'DECLARE @YEAREND DATETIME '+
        ' '+
        'SET @MONTHSTART =  DATEADD(DAY, 1, EOMONTH(GETDATE(), 0 - 1)) '+
        'SET @MONTHEND = EOMONTH(GETDATE()) '+
        'SET @QUARTERSTART = DATEFROMPARTS(YEAR(GETDATE()), ((DATEPART(QUARTER, GETDATE()) - 1) * 3) + 1, 1) '+
        'SET @QUARTEREND = EOMONTH(DATEADD(MONTH, ((DATEDIFF(QUARTER, 0, GETDATE()) + 1) * 3) - 1, 0)) '+
        'SET @YEARSTART = DATEFROMPARTS(YEAR(GETDATE()), 1, 1) '+
        'SET @YEAREND = DATEADD(yy, DATEDIFF(yy, 0, GETDATE()) + 1, -1) '+
        ' '+
        'SELECT T.* '+
        '  ,E.JobTitle '+
        '  ,E.Points '+
        '  ,(SELECT COUNT(ID) FROM Employee_PTO WHERE EmployeeID = T.ID AND ISNULL(CallIn,0) = 1 AND PTODate BETWEEN @MONTHSTART AND @MONTHEND) AS MonthCallIns '+
        '  ,(SELECT COUNT(ID) FROM Employee_PTO WHERE EmployeeID = T.ID AND ISNULL(CallIn,0) = 1 AND PTODate BETWEEN @QUARTERSTART AND @QUARTEREND) AS QuarterCallIns '+
        '  ,(SELECT COUNT(ID) FROM Employee_PTO WHERE EmployeeID = T.ID AND ISNULL(CallIn,0) = 1 AND PTODate BETWEEN @YEARSTART AND @YEAREND) AS YearCallIns '+
        '  ,(SELECT COUNT(ID) * 100 FROM ShopErrors WHERE EmployeeName = T.FullName AND CancelledDate IS NULL AND SubmittedDate BETWEEN @MONTHSTART AND @MONTHEND) AS MonthErrors '+
        '  ,(SELECT COUNT(ID) * 100 FROM ShopErrors WHERE EmployeeName = T.FullName AND CancelledDate IS NULL AND SubmittedDate BETWEEN @QUARTERSTART AND @QUARTEREND) AS QuarterErrors '+
        '  ,(SELECT COUNT(ID) * 100 FROM ShopErrors WHERE EmployeeName = T.FullName AND CancelledDate IS NULL AND SubmittedDate BETWEEN @YEARSTART AND @YEAREND) AS YearErrors '+
        'FROM Training_Employees T '+
        '  LEFT OUTER JOIN HR.dbo.vEmployeeList E ON E.BadgeNumber = T.BadgeNumber '+
        'WHERE MainDept = ''Manufacturing'' AND T.BadgeNumber <> -1 '+
        'ORDER BY MainDept, SubDept, [Group], Sort ');
      Open;
    end;
    with gvEmployee.DataController.Filter do
    begin
      Clear;
      Root.BoolOperatorKind := fboAND;
      Root.AddItem(gvEmployeeTermDate, foEqual, NULL, 'Blank');
      Active := True;
    end;
    SaveGridToRegistry(gvEmployee);
  end;
  {$endregion}

  {$region 'TabIndex 1 - Evaluation'}
  if cxTabControl1.TabIndex = 1 then
  begin
    tvTracking.GridView := gvEmployee;
//    gbDate.Visible := False;
//    btnAddEmp.Visible := False;
//    btnGoldenKey.Visible := False;

    gbDate.Enabled := False;
    btnAddEmp.Enabled := False;
    btnGoldenKey.Enabled := bGoldenKey;

    gvEmployeeSubDept.GroupIndex := -1;
    gvEmployeeEvalStage.GroupIndex := 0;
    gvEmployeeEvalDate.Visible := True;
    gvEmployeeEvalType.Visible := True;
    with dmTrainingMain.qryTraining do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Training_Employees WHERE TermDate is NULL ORDER BY EvalDate DESC  ');
      Open;
    end;
    with gvEmployee.DataController.Filter do
    begin
      Clear;
      Root.BoolOperatorKind := fboAND;
      Root.AddItem(gvEmployeeEvalType, foNotEqual, 'NULL', 'NULL');
      Active := True;
    end;
    SaveGridToRegistry(gvEmployee);
  end;
  {$endregion}

  {$region 'TabIndex 2 - Training'}
  if cxTabControl1.TabIndex = 2 then
  begin
    tvTracking.GridView := gvTraining;
//    gbDate.Visible := False;
//    btnAddEmp.Visible := False;
//    btnGoldenKey.Visible := False;
    gbDate.Enabled := False;
    btnAddEmp.Enabled := False;
    btnGoldenKey.Enabled := bGoldenKey;
    gvTrainingSubDept.GroupIndex := 0;
    with dmTrainingMain.qryTraining2 do
    begin
      Close;
      sql.Clear;
      sql.Add(
        'SELECT T.* '+
        '  ,E.JobTitle '+
        'FROM Training_Employees T '+
        '  LEFT OUTER JOIN HR.dbo.vEmployeeList E ON E.BadgeNumber = T.BadgeNumber AND E.BadgeNumber <> -1 '+
        'WHERE T.TermDate is NULL '+
        'ORDER BY T.SubDept, T.ContactName, T.LegalLastName');
//      sql.Add('SELECT * FROM Training_Employees WHERE TermDate is NULL ORDER BY SubDept, ContactName, LegalLastName  ');
      Open;
    end;

    SaveGridToRegistry(gvTraining);
  end;
  {$endregion}

  {$region 'TabIndex 3 - Engineering'}
  if cxTabControl1.TabIndex = 3 then
  begin
    sCaller := 'Engineering';
    tvTracking.GridView := gvEng;
    dxComponentPrinter1Link2.ReportTitle.Text := PrintHeading(gvEng,sCaller);
//    gbDate.Visible := True;
//    btnAddEmp.Visible := False;
//    btnGoldenKey.Visible := False;
    gbDate.Enabled := True;
    btnAddEmp.Enabled := False;
    btnGoldenKey.Enabled := bGoldenKey;
    with dmTrainingMain.qryEng do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Training_Eng_View WHERE TrainingDate = ' +QuotedStr(cbTrainingDate.Text));
      Open;
      if RecordCount < 1 then
      begin
        with dmTrainingMain.qrySearch do
        begin
          Close;
          sql.Clear;
          sql.Add('SELECT FullName, Sort, ID FROM Training_Employees WHERE SubDept like ''%Engineering'' AND TermDate IS NULL  ORDER BY Sort');
          Open;
          First;
          while not eof do
          begin
            sTrainee  := FieldValues['FullName'];
            sID       := FieldValues['ID'];
            sql1 := 'INSERT into Training_Eng (Trainee, TrainingDate, EmpDepartment, EmployeeID, UserID) VALUES ('''
              + sTrainee + ''',''' + cbTrainingDate.Text +
              ''', ''01 - Engineering'','+sID+','+QuotedStr(gasBinder.UserID) +') ';
            dmTrainingMain.ADOCommand1.CommandText := sql1;
            dmTrainingMain.ADOCommand1.Execute;
            Next;
          end;
        end;
      end;
      btnRefreshgrid.Click;
    end;
    SaveGridToRegistry(gvEng);
  end;
  {$endregion}

  {$region 'TabIndex 4 - Milling'}
  if cxTabControl1.TabIndex = 4 then
  begin
    sCaller := 'Milling';
    tvTracking.GridView := gvMilling;
    dxComponentPrinter1Link2.ReportTitle.Text := PrintHeading(gvMilling,sCaller);
//    gbDate.Visible := True;
//    btnAddEmp.Visible := False;
//    btnGoldenKey.Visible := False;

    btnAll.Enabled  := True;
    btnSun.Enabled  := True;
    btnMoon.Enabled := True;

    gbDate.Enabled := True;
    btnAddEmp.Enabled := False;
    btnGoldenKey.Enabled := bGoldenKey;
    with dmTrainingMain.qryMilling do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Training_Milling_View WHERE TrainingDate = ' + QuotedStr(cbTrainingDate.Text));
      Open;
      if RecordCount < 1 then
      begin
        with dmTrainingMain.qrySearch do
        begin
          Close;
          sql.Clear;
          sql.Add('SELECT FullName, Sort, ID FROM Training_Employees WHERE SubDept like ''%Milling'' AND TermDate IS NULL ORDER BY Sort');
          Open;
          First;
          while not eof do
          begin
            sTrainee := FieldValues['FullName'];
            sID       := FieldValues['ID'];
            sql1 := 'INSERT into Training_Milling (Trainee, TrainingDate, EmpDepartment, EmployeeID, UserID) VALUES ('''
              + sTrainee + ''',''' + cbTrainingDate.Text +
              ''', ''02 - Milling'','+sID+','+QuotedStr(gasBinder.UserID) +') ';
            dmTrainingMain.ADOCommand1.CommandText := sql1;
            dmTrainingMain.ADOCommand1.Execute;
            Next;
          end;
        end;
      end;
      btnRefreshGrid.Click;
    end;
    SaveGridToRegistry(gvMilling);
  end;
  {$endregion}

  {$region 'TabIndex 5 - Face Frame'}
  if cxTabControl1.TabIndex = 5 then
  begin
    sCaller := 'Face Frame';
    tvTracking.GridView := gvFaceFrame;
    dxComponentPrinter1Link2.ReportTitle.Text := PrintHeading(gvFaceFrame,sCaller);
    dxComponentPrinter1Link2.PrinterPage.DMPaper := DMPAPER_LETTER;
//    gbDate.Visible := True;
//    btnAddEmp.Visible := False;
//    btnGoldenKey.Visible := False;
    gbDate.Enabled := True;
    btnAddEmp.Enabled := False;
    btnGoldenKey.Enabled := bGoldenKey;
    with dmTrainingMain.qryFaceFrame do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Training_FaceFrame_View WHERE TrainingDate = ' + QuotedStr(cbTrainingDate.Text));
      Open;
      if RecordCount < 1 then
      begin
        with dmTrainingMain.qrySearch do
        begin
          Close;
          sql.Clear;
          sql.Add('SELECT FullName, Sort, ID FROM Training_Employees WHERE SubDept like ''%Face Frame'' AND TermDate IS NULL ORDER BY Sort');
          Open;
          First;
          while not eof do
          begin
            sTrainee := FieldValues['FullName'];
            sID       := FieldValues['ID'];
            sql1 := 'INSERT into Training_FaceFrame (Trainee, TrainingDate, EmpDepartment, EmployeeID, UserID) VALUES ('''
              + sTrainee + ''',''' + cbTrainingDate.Text +
              ''', ''03 - Face Frame'','+sID+','+QuotedStr(gasBinder.UserID) +') ';
            dmTrainingMain.ADOCommand1.CommandText := sql1;
            dmTrainingMain.ADOCommand1.Execute;
            Next;
          end;
        end;
      end;
      btnRefreshGrid.Click;
    end;
    SaveGridToRegistry(gvFaceFrame);
  end;
  {$endregion}

  {$region 'TabIndex 6 - Line Sanding'}
  if cxTabControl1.TabIndex = 6 then
  begin
    sCaller := 'Line Sanding';
    tvTracking.GridView := gvLineSanding;
    dxComponentPrinter1Link2.ReportTitle.Text := PrintHeading(gvLineSanding,sCaller);
//    gbDate.Visible := True;
//    btnAddEmp.Visible := False;
//    btnGoldenKey.Visible := False;
    gbDate.Enabled := True;
    btnAddEmp.Enabled := False;
    btnGoldenKey.Enabled := bGoldenKey;
    with dmTrainingMain.qryLineSanding do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Training_LineSanding_View WHERE TrainingDate = ' + QuotedStr(cbTrainingDate.Text));
      Open;
      if RecordCount < 1 then
      begin
        with dmTrainingMain.qrySearch do
        begin
          Close;
          sql.Clear;
          sql.Add('SELECT FullName, Sort, ID FROM Training_Employees WHERE SubDept like ''%Line Sanding'' AND TermDate IS NULL ORDER BY Sort');
          Open;
          First;
          while not eof do
          begin
            sTrainee := FieldValues['FullName'];
            sID       := FieldValues['ID'];
            sql1 := 'INSERT into Training_LineSanding (Trainee, TrainingDate,  EmpDepartment, EmployeeID, UserID) VALUES ('''
              + sTrainee + ''',''' + cbTrainingDate.Text +
              ''',  ''05 - Line Sanding'','+sID+','+QuotedStr(gasBinder.UserID) +') ';
            dmTrainingMain.ADOCommand1.CommandText := sql1;
            dmTrainingMain.ADOCommand1.Execute;
            Next;
          end;
        end;
      end;
      btnRefreshGrid.Click;
    end;
    SaveGridToRegistry(gvLineSanding);
  end;
  {$endregion}

  {$region 'TabIndex 7 - Nailing'}
  if cxTabControl1.TabIndex = 7 then
  begin
    sCaller := 'Nailing';
    tvTracking.GridView := gvNailing;
    dxComponentPrinter1Link2.ReportTitle.Text := PrintHeading(gvNailing,sCaller);
//    gbDate.Visible := True;
//    btnAddEmp.Visible := False;
//    btnGoldenKey.Visible := False;
    gbDate.Enabled := True;
    btnAddEmp.Enabled := False;
    btnGoldenKey.Enabled := bGoldenKey;
    with dmTrainingMain.qryNailing do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Training_Nailing_View WHERE TrainingDate = ' + QuotedStr(cbTrainingDate.Text));
      Open;
      if RecordCount < 1 then
      begin
        with dmTrainingMain.qrySearch do
        begin
          Close;
          sql.Clear;
          sql.Add('SELECT FullName, Sort, ID FROM Training_Employees WHERE SubDept like ''%Nailing'' AND TermDate IS NULL ORDER BY Sort');
          Open;
          First;
          while not eof do
          begin
            sTrainee := FieldValues['FullName'];
            sID       := FieldValues['ID'];
            sql1 := 'INSERT into Training_Nailing (Trainee, TrainingDate,  EmpDepartment, EmployeeID, UserID) VALUES ('''
              + sTrainee + ''',''' + cbTrainingDate.Text +
              ''',  ''05 - Nailing'','+sID+','+QuotedStr(gasBinder.UserID) +') ';
            dmTrainingMain.ADOCommand1.CommandText := sql1;
            dmTrainingMain.ADOCommand1.Execute;
            Next;
          end;
        end;
      end;
      btnRefreshGrid.Click;
    end;
    SaveGridToRegistry(gvNailing);
  end;
  {$endregion}

  {$region 'TabIndex 8 - Door'}
  if cxTabControl1.TabIndex = 8 then
  begin
    sCaller := 'Door';
    tvTracking.GridView := gvDoor;
    dxComponentPrinter1Link2.PrinterPage.DMPaper := DMPAPER_LETTER;
    dxComponentPrinter1Link2.ReportTitle.Text := PrintHeading(gvDoor,sCaller);
//    gbDate.Visible := True;
//    btnAddEmp.Visible := False;
//    btnGoldenKey.Visible := False;
    gbDate.Enabled := True;
    btnAddEmp.Enabled := False;
    btnGoldenKey.Enabled := bGoldenKey;
    with dmTrainingMain.qryDoor do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Training_Door_View WHERE TrainingDate = ' + QuotedStr(cbTrainingDate.Text));
      Open;
      if RecordCount < 1 then
      begin
        with dmTrainingMain.qrySearch do
        begin
          Close;
          sql.Clear;
          sql.Add('SELECT FullName, Sort, ID FROM Training_Employees WHERE (SubDept like ''%Door'') AND TermDate IS NULL ORDER BY Sort');
          Open;
          First;
          while not eof do
          begin
            sTrainee := FieldValues['FullName'];
            sID       := FieldValues['ID'];
            sql1 := 'INSERT into Training_Door (Trainee, TrainingDate,  EmpDepartment, EmployeeID, UserID) VALUES ('''
              + sTrainee + ''',''' + cbTrainingDate.Text + ''',  ''04 - Door'','+sID+','+QuotedStr(gasBinder.UserID) +') ';
            dmTrainingMain.ADOCommand1.CommandText := sql1;
            dmTrainingMain.ADOCommand1.Execute;
            Next;
          end;
        end;
      end;
      btnRefreshGrid.Click;
    end;
    SaveGridToRegistry(gvDoor);
  end;
  {$endregion}

  {$region 'TabIndex 9 - Custom'}
  if cxTabControl1.TabIndex = 9 then
  begin
    sCaller := 'Custom';
    tvTracking.GridView := gvCDR;
    dxComponentPrinter1Link2.PrinterPage.DMPaper := DMPAPER_LETTER;
    dxComponentPrinter1Link2.ReportTitle.Text := PrintHeading(gvCDR,sCaller);
//    gbDate.Visible := True;
//    btnAddEmp.Visible := False;
//    btnGoldenKey.Visible := False;
    gbDate.Enabled := True;
    btnAddEmp.Enabled := False;
    btnGoldenKey.Enabled := bGoldenKey;
    with dmTrainingMain.qryCDR do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Training_CDR_View WHERE TrainingDate = ' + QuotedStr(cbTrainingDate.Text));
      Open;
      if RecordCount < 1 then
      begin
        with dmTrainingMain.qrySearch do
        begin
          Close;
          sql.Clear;
          sql.Add('SELECT FullName, Sort, ID FROM Training_Employees WHERE (SubDept like ''%Custom'') AND TermDate IS NULL ORDER BY Sort');
          Open;
          First;
          while not eof do
          begin
            sTrainee := FieldValues['FullName'];
            sID       := FieldValues['ID'];
            sql1 := 'INSERT into Training_CDR (Trainee, TrainingDate,  EmpDepartment, EmployeeID, UserID) VALUES ('''
              + sTrainee + ''',''' + cbTrainingDate.Text +
              ''',  ''06 - Custom'','+sID+','+QuotedStr(gasBinder.UserID) +') ';
            dmTrainingMain.ADOCommand1.CommandText := sql1;
            dmTrainingMain.ADOCommand1.Execute;
            Next;
          end;
        end;
      end;
      btnRefreshGrid.Click;
    end;
    SaveGridToRegistry(gvCDR);
  end;
  {$endregion}

  {$region 'TabIndex 10 - Finishing'}
  if cxTabControl1.TabIndex = 10 then
  begin
    sCaller := 'Finishing';
    tvTracking.GridView := gvFinishing;
    dxComponentPrinter1Link2.ReportTitle.Text := PrintHeading(gvFinishing,sCaller);
//    gbDate.Visible := True;
//    gbSwingShift.Visible := True;
//    btnAddEmp.Visible := False;
//    btnGoldenKey.Visible := False;
    gbDate.Enabled := True;

//    gbSwingShift.Enabled := True;
    btnAll.Enabled  := True;
    btnSun.Enabled  := True;
    btnMoon.Enabled := True;

    btnAddEmp.Enabled := False;
    btnGoldenKey.Enabled := bGoldenKey;
    dxComponentPrinter1Link2.PrinterPage.ScaleFactor := 90;
    with dmTrainingMain.qryFinishing do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Training_Finishing_View WHERE TrainingDate = ' + QuotedStr(cbTrainingDate.Text));
      Open;
      if RecordCount < 1 then
      begin
        with dmTrainingMain.qrySearch do
        begin
          Close;
          sql.Clear;
          sql.Add('SELECT FullName, [Group], Sort, ID FROM Training_Employees WHERE SubDept like ''%Finish%'' AND TermDate IS NULL ORDER BY [Group], Sort');
          Open;
          First;
          while not eof do
          begin
            sTrainee := FieldValues['FullName'];
            sID       := FieldValues['ID'];
            sql1 := 'INSERT into Training_Finishing (Trainee, TrainingDate,  EmpDepartment, EmployeeID, UserID) VALUES ('''
              + sTrainee + ''',''' + cbTrainingDate.Text +
              ''',  ''07 - Finishing'','+sID+','+QuotedStr(gasBinder.UserID) +') ';
            dmTrainingMain.ADOCommand1.CommandText := sql1;
            dmTrainingMain.ADOCommand1.Execute;
            Next;
          end;
        end;
      end;
      btnRefreshGrid.Click;
    end;
    SaveGridToRegistry(gvFinishing);
  end;
  {$endregion}

  {$region 'TabIndex 11 - Final Assembley'}
  if cxTabControl1.TabIndex = 11 then
  begin
    //    tvTracking.GridView := gvFinalAssembly;
    sCaller := 'Final Assembly';
    tvTracking.GridView := gvFinal;
    dxComponentPrinter1Link2.ReportTitle.Text := PrintHeading(gvFinal,sCaller);
//    gbDate.Visible := True;
//    btnAddEmp.Visible := False;
//    btnGoldenKey.Visible := False;

    btnAll.Enabled  := True;
    btnSun.Enabled  := True;
    btnMoon.Enabled := True;

    gbDate.Enabled := True;
    btnAddEmp.Enabled := False;
    btnGoldenKey.Enabled := bGoldenKey;
    with dmTrainingMain.qryFinalAssembly do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Training_FinalAssembly_View WHERE TrainingDate = ' + QuotedStr(cbTrainingDate.Text));
      Open;
      if RecordCount < 1 then
      begin
        with dmTrainingMain.qrySearch do
        begin
          Close;
          sql.Clear;
          sql.Add('SELECT FullName, Sort, ID FROM Training_Employees WHERE SubDept like ''%Final Assembly'' AND TermDate IS NULL ORDER BY Sort');
          Open;
          First;
          while not eof do
          begin
            sTrainee := FieldValues['FullName'];
            sID       := FieldValues['ID'];
            sql1 := 'INSERT into Training_FinalAssembly (Trainee, TrainingDate,  EmpDepartment, EmployeeID, UserID) VALUES ('''
              + sTrainee + ''',''' + cbTrainingDate.Text +
              ''',  ''08 - Final Assembly'','+sID+','+QuotedStr(gasBinder.UserID) +') ';
            dmTrainingMain.ADOCommand1.CommandText := sql1;
            dmTrainingMain.ADOCommand1.Execute;
            Next;
          end;
        end;
      end;
      btnRefreshGrid.Click;
    end;
    SaveGridToRegistry(gvFinalAssembly);
  end;
  {$endregion}

  {$region 'TabIndex 12 - Molding'}
  if cxTabControl1.TabIndex = 12 then
  begin
    sCaller := 'Molding';
    tvTracking.GridView := gvMolding;
    dxComponentPrinter1Link2.ReportTitle.Text := PrintHeading(gvMolding,sCaller);
//    gbDate.Visible := True;
//    btnAddEmp.Visible := False;
//    btnGoldenKey.Visible := False;
    gbDate.Enabled := True;
    btnAddEmp.Enabled := False;
    btnGoldenKey.Enabled := bGoldenKey;
    with dmTrainingMain.qryMolding do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Training_Molding_View WHERE TrainingDate = ' + QuotedStr(cbTrainingDate.Text));
      Open;
      if RecordCount < 1 then
      begin
        with dmTrainingMain.qrySearch do
        begin
          Close;
          sql.Clear;
          sql.Add('SELECT FullName, Sort, ID FROM Training_Employees WHERE SubDept like ''%Moulding%'' AND TermDate IS NULL ORDER BY Sort');
          Open;
          First;
          while not eof do
          begin
            sTrainee := FieldValues['FullName'];
            sID       := FieldValues['ID'];
            sql1 := 'INSERT into Training_Molding (Trainee, TrainingDate,  EmpDepartment, EmployeeID, UserID) VALUES ('''
              + sTrainee + ''',''' + cbTrainingDate.Text +
              ''',  ''09 - Moulding & Maintenance'','+sID+','+QuotedStr(gasBinder.UserID) +') ';
            dmTrainingMain.ADOCommand1.CommandText := sql1;
            dmTrainingMain.ADOCommand1.Execute;
            Next;
          end;
        end;
      end;
      btnRefreshGrid.Click;
    end;
    SaveGridToRegistry(gvMolding);
  end;
  {$endregion}

  {$region 'TabIndex 13 - Storage'}
  if cxTabControl1.TabIndex = 13 then
  begin
    sCaller := 'Storage';
    tvTracking.GridView := gvStorage;
    dxComponentPrinter1Link2.PrinterPage.DMPaper := DMPAPER_LETTER;
    dxComponentPrinter1Link2.ReportTitle.Text := PrintHeading(gvStorage,sCaller);
//    gbDate.Visible := True;
//    btnAddEmp.Visible := False;
//    btnGoldenKey.Visible := False;

    btnAll.Enabled  := True;
    btnSun.Enabled  := True;
    btnMoon.Enabled := True;

    gbDate.Enabled := True;
    btnAddEmp.Enabled := False;
    btnGoldenKey.Enabled := bGoldenKey;
    with dmTrainingMain.qryStorage do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Training_Storage_View WHERE TrainingDate = ' + QuotedStr(cbTrainingDate.Text));
      Open;
      if RecordCount < 1 then
      begin
        with dmTrainingMain.qrySearch do
        begin
          Close;
          sql.Clear;
          sql.Add('SELECT FullName, Sort, ID FROM Training_Employees WHERE SubDept like ''%Storage'' AND TermDate IS NULL ORDER BY Sort');
          Open;
          First;
          while not eof do
          begin
            sTrainee := FieldValues['FullName'];
            sID       := FieldValues['ID'];
            sql1 := 'INSERT into Training_Storage (Trainee, TrainingDate,  EmpDepartment, EmployeeID, UserID) VALUES ('''
              + sTrainee + ''',''' + cbTrainingDate.Text +
              ''',  ''10 - Storage'','+sID+','+QuotedStr(gasBinder.UserID) +') ';
            dmTrainingMain.ADOCommand1.CommandText := sql1;
            dmTrainingMain.ADOCommand1.Execute;
            Next;
          end;
        end;
      end;
      btnRefreshGrid.Click;
    end;
    SaveGridToRegistry(gvStorage);
  end;
  {$endregion}

  {$region 'TabIndex 14 - Work Order'}
  if cxTabControl1.TabIndex = 14 then
  begin
    sCaller := 'Work Order';
    dxComponentPrinter1Link2.PrinterPage.DMPaper := DMPAPER_LETTER;
    tvTracking.GridView := gvWorkOrder;
    dxComponentPrinter1Link2.ReportTitle.Text := PrintHeading(gvWorkOrder,sCaller);
//    gbDate.Visible := True;
//    btnAddEmp.Visible := False;
//    btnGoldenKey.Visible := False;
    gbDate.Enabled := True;
    btnAddEmp.Enabled := False;
    btnGoldenKey.Enabled := bGoldenKey;
    with dmTrainingMain.qryWorkOrder do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Training_WorkOrder_View WHERE TrainingDate = ' + QuotedStr(cbTrainingDate.Text));
      Open;
      if RecordCount < 1 then
      begin
        with dmTrainingMain.qrySearch do
        begin
          Close;
          sql.Clear;
          sql.Add('SELECT FullName, Sort, ID FROM Training_Employees WHERE (SubDept like ''%Work Order'') AND TermDate IS NULL ORDER BY Sort');
          Open;
          First;
          while not eof do
          begin
            sTrainee := FieldValues['FullName'];
            sID       := FieldValues['ID'];
            sql1 := 'INSERT into Training_WorkOrder (Trainee, TrainingDate,  EmpDepartment, EmployeeID, UserID) VALUES ('''
              + sTrainee + ''',''' + cbTrainingDate.Text +
              ''',  ''12 - Work Order'','+sID+','+QuotedStr(gasBinder.UserID) +') ';
            dmTrainingMain.ADOCommand1.CommandText := sql1;
            dmTrainingMain.ADOCommand1.Execute;
            Next;
          end;
        end;
      end;
      btnRefreshGrid.Click;
    end;
    SaveGridToRegistry(gvWorkOrder);
  end;
  {$endregion}

  {$region 'TabIndex 15 - Delivery'}
  if cxTabControl1.TabIndex = 15 then
  begin
    sCaller := 'Delivery';
    tvTracking.GridView := gvDelivery;
    dxComponentPrinter1Link2.PrinterPage.DMPaper := DMPAPER_LETTER;
    dxComponentPrinter1Link2.ReportTitle.Text := PrintHeading(gvDelivery,sCaller);
//    gbDate.Visible := True;
//    btnAddEmp.Visible := False;
//    btnGoldenKey.Visible := False;
    gbDate.Enabled := True;
    btnAddEmp.Enabled := False;
    btnGoldenKey.Enabled := bGoldenKey;
    with dmTrainingMain.qryDelivery do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Training_Delivery_View WHERE TrainingDate = ' + QuotedStr(cbTrainingDate.Text));
      Open;
      if RecordCount < 1 then
      begin
        with dmTrainingMain.qrySearch do
        begin
          Close;
          sql.Clear;
          sql.Add('SELECT FullName, Sort, ID FROM Training_Employees WHERE SubDept like ''%Delivery'' AND TermDate IS NULL ORDER BY Sort');
          Open;
          First;
          while not eof do
          begin
            sTrainee := FieldValues['FullName'];
            sID       := FieldValues['ID'];
            sql1 := 'INSERT into Training_Delivery (Trainee, TrainingDate,  EmpDepartment, EmployeeID, UserID) VALUES ('''
              + sTrainee + ''',''' + cbTrainingDate.Text +
              ''',  ''13 - Delivery'','+sID+','+QuotedStr(gasBinder.UserID) +') ';
            dmTrainingMain.ADOCommand1.CommandText := sql1;
            dmTrainingMain.ADOCommand1.Execute;
            Next;
          end;
        end;
      end;
      btnRefreshGrid.Click;
    end;
    SaveGridToRegistry(gvDelivery);
  end;
  {$endregion}

  {$region 'TabIndex 16 - Admin'}
  if cxTabControl1.TabIndex = 16 then
  begin
    sCaller := 'Admin';
    dxComponentPrinter1Link2.PrinterPage.DMPaper := DMPAPER_LETTER;
    tvTracking.GridView := gvAdmin;
    dxComponentPrinter1Link2.ReportTitle.Text := PrintHeading(gvAdmin,sCaller);
//    gbDate.Visible := True;
//    btnAddEmp.Visible := False;
//    btnGoldenKey.Visible := False;
    gbDate.Enabled := True;
    btnAddEmp.Enabled := False;
    btnGoldenKey.Enabled := bGoldenKey;
    with dmTrainingMain.qryAdmin do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Training_Admin_View WHERE TrainingDate = ' + QuotedStr(cbTrainingDate.Text));
      Open;
      if RecordCount < 1 then
      begin
        with dmTrainingMain.qrySearch do
        begin
          Close;
          sql.Clear;
          sql.Add('SELECT FullName, Sort, ID FROM Training_Employees WHERE (SubDept like ''%Admin'') AND TermDate IS NULL ORDER BY Sort');
          Open;
          First;
          while not eof do
          begin
            sTrainee := FieldValues['FullName'];
            sID       := FieldValues['ID'];
            sql1 := 'INSERT into Training_Admin (Trainee, TrainingDate,  EmpDepartment, EmployeeID, UserID) VALUES ('''
              + sTrainee + ''',''' + cbTrainingDate.Text +
              ''',  ''14 - Admin'','+sID+','+QuotedStr(gasBinder.UserID) +') ';
            dmTrainingMain.ADOCommand1.CommandText := sql1;
            dmTrainingMain.ADOCommand1.Execute;
            Next;
          end;
        end;
      end;
      btnRefreshGrid.Click;
    end;
    SaveGridToRegistry(gvAdmin);
  end;
  {$endregion}

  {$region 'TabIndex 17 - Installers'}
  if cxTabControl1.TabIndex = 17 then
  begin
    tvTracking.GridView := tvInstallers;
//    btnCrews.Visible := True;
//    gbDate.Visible := False;
//    btnAddEmp.Visible := False;
//    btnGoldenKey.Visible := False;

    with tvInstallers.DataController.Filter do
    begin
      Root.Clear;
      Root.BoolOperatorKind := fboAnd;
      Root.AddItem(tvInstallersTermDate, foEqual, NULL, 'Active');
      Active := True;
    end;

    btnCrews.Enabled := True;
    gbDate.Enabled := False;
    btnAddEmp.Enabled := False;
    btnGoldenKey.Enabled := bGoldenKey;
    dmTrainingMain.qryInstallers.Close;
    dmTrainingMain.qryInstallers.Open;
    SaveGridToRegistry(gvTraining);
  end;
  {$endregion}

  {$region 'TabIndex 18 - Training'}
  if cxTabControl1.TabIndex = 18 then
  begin
    btnAddTrainingHours.Enabled := True;
    sCaller := 'Training';
    tvTracking.GridView := tvTrainingTime;
    dxComponentPrinter1Link2.ReportTitle.Text := PrintHeading(tvTrainingTime,sCaller);
    gbDate.Enabled := True;
    btnAddEmp.Enabled := False;
    btnGoldenKey.Enabled := bGoldenKey;
    with dmTrainingMain.qryTrainingTime do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Training_Time_View WHERE TrainingDate = ' +QuotedStr(cbTrainingDate.Text));
      Open;
      btnRefreshGrid.Click;
    end;
    SaveGridToRegistry(tvTrainingTime);
  end;
  {$endregion}

  Screen.Cursor := crDefault;
end;

procedure TfrmTrainingMain.Delete1Click(Sender: TObject);
var
  iRecordID, iID : integer;
begin
  inherited;
  if tvTrainingTime.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crHourGlass;
  iRecordID := tvTrainingTime.Controller.SelectedRecords[0].RecordIndex;
  iID := StrTointDef(VarToStr(tvTrainingTime.DataController.GetValue(iRecordID, tvTrainingTimeID.Index)),0);
  if (MessageDlg('Are you sure you want to Delete this record?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    delTrainingTime.Parameters.ParamByName('ID').Value := iID;
    delTrainingTime.Execute;
    btnRefreshGrid.Click;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmTrainingMain.dxComponentPrinter1Link2GetCellHeight(
  Sender: TdxGridReportLink; AView: TcxCustomGridTableView;
  ARecord: TcxCustomGridRecord; ATableItem: TcxCustomGridTableItem;
  var AHeight: Integer);
begin
  inherited;
  AHeight := AHeight + 10;
end;

procedure TfrmTrainingMain.dxComponentPrinter1Link2InitializeHeaderCell(
  Sender: TdxGridReportLink; AView: TcxGridTableView; AColumn: TcxGridColumn;
  AnItem: TdxReportCellString);
var
  AFont : TFont;
begin
  inherited;
  if AView.Name = 'gvFinishing' then
  begin
    AFont := TFont.Create;
    AFont.Name := 'Times New Roman';
    AFont.Size := 9;
    AnItem.FontIndex :=
      TdxMyGridReportLink(Sender).FontPool.Add(AFont);
      FreeAndNil(AFont);
  end;
end;

procedure TfrmTrainingMain.EmployeeOvertime1Click(Sender: TObject);
begin
  inherited;
  screen.Cursor := crHourGlass;
  try
    if frmEmployeeOvertime = nil then
    begin
      Application.CreateForm(TfrmEmployeeOvertime, frmEmployeeOvertime);
      frmEmployeeOvertime.sTitle := self.sTitle;
      frmEmployeeOvertime.Show;
    end
  finally
    //       FreeAndNil(frmEmployeeTraining);
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmTrainingMain.EmployeePerformance1Click(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmEmployeePerformance2, frmEmployeePerformance2);
  frmEmployeePerformance2.ShowModal;
  FreeAndNil(frmEmployeePerformance2);
end;

procedure TfrmTrainingMain.EmployeePTO1Click(Sender: TObject);
var
  frmEmployeePTO: TfrmEmployeePTO;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
    frmEmployeePTO := TfrmEmployeePTO.Create(Self);
    if cxTabControl1.TabIndex = 17 then
      frmEmployeePTO.MainDept := 'Outside Services'
    else
      frmEmployeePTO.MainDept := 'Manufacturing';

    frmEmployeePTO.Show;
  finally
//    frmEmployeePTO.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmTrainingMain.EmployeeTraining1Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  if frmEmployeeTraining = nil then Application.CreateForm(TfrmEmployeeTraining, frmEmployeeTraining);
  frmEmployeeTraining.sTitle := self.sTitle;
  frmEmployeeTraining.Show;
  Screen.Cursor := crDefault;
end;

procedure TfrmTrainingMain.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  dmTrainingMain.PostOpen;
end;

procedure TfrmTrainingMain.FormCreate(Sender: TObject);
begin
  FormRev:= '1.8e';
  inherited;
  TdxVisualRefinements.Reset;
  bAllow := False;
  bGoldenKey := False;
  bWages := False;
end;

procedure TfrmTrainingMain.FormShow(Sender: TObject);
var
  sAllow, sGoldenKey: string;
  bAllowPTO, bAllowSchedule : boolean;

begin
  inherited;

//  cxTabControl1.Tabs[6].Visible := False;

  if Pos('DEV', UpperCase(dmTrainingMain.dbMPCS.ConnectionString)) > 0 then
    pctSecureStatusBar.color := clRed;

  SaveGridToRegistry(gvEmployee);
  Toolbar1.SetFocus;
  cbTrainingDate.Text := DateToStr(Now);
  bAllow := False;

  //ADMIN
  with dmTrainingMain.qrySearchGB do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Users WHERE UserID = ''' + gasBinder.UserID + ''' ');
    Open;
    sAllow := VarNullToString(FieldValues['AllowEmployee']);
    sGoldenKey := VarNullToString(FieldValues['AllowWages']);
    sTitle := VarNullToString(FieldValues['Emp_Title']);

    if sAllow = 'True' then bAllow := True;
    if sGoldenKey = 'True' then bGoldenKey := True;

    bAllowPTO := FieldByName('AllowPTO').AsBoolean;
    bAllowSchedule := FieldByName('AllowSchedule').AsBoolean;
  end;

  ShopStaffing1.Enabled := bAllowSchedule;
  EmployeePTO1.Enabled := bAllowPTO;

  dmTrainingMain.UpdateEvalStage;
  cxTabControl1Change(self);
end;

procedure TfrmTrainingMain.GetEmployeeOtherDepts(const aEmployeeID: Integer);
begin
	try
		Application.CreateForm(TfrmOtherDeparmentsForm, frmOtherDeparmentsForm);
    frmOtherDeparmentsForm.EmployeeID := aEmployeeID;
    frmOtherDeparmentsForm.WorkDate := DateToStr(cbTrainingDate.Date);
		frmOtherDeparmentsForm.ShowModal;
  finally
		frmOtherDeparmentsForm.Free;
  end;
end;

procedure TfrmTrainingMain.gvEngCellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
begin
  inherited;
  if (TcxGridDBColumn(AcellViewInfo.Item).DataBinding.FieldName = 'Trainee') then
  begin
    GetEmployeeOtherDepts(StrToInt(VarToStr(ACellViewInfo.GridRecord.Values[gvEngEmpID.Index])));
  end;
end;

procedure TfrmTrainingMain.gvEngcTotalHoursGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText <> '' then
    AText := AddHrs(AText);
end;

procedure TfrmTrainingMain.gvEngEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if ((gvEng.Controller.FocusedRowIndex > -1) and (AItem = gvEngTrainee)
      or (AItem = gvEngcTotalHours) or (AItem = gvEngcTotalWorked)) then
    AAllow := False
  else
    AAllow := True;
end;

procedure TfrmTrainingMain.gvEngEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RIGHT then Key := VK_TAB;
end;

procedure TfrmTrainingMain.gvEngFocusedItemChanged(
  Sender: TcxCustomGridTableView; APrevFocusedItem,
  AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  dmTrainingMain.qryEng.Edit;
end;

procedure TfrmTrainingMain.gvFaceFrameCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  inherited;
  if (TcxGridDBColumn(AcellViewInfo.Item).DataBinding.FieldName = 'Trainee') then
  begin
    GetEmployeeOtherDepts(StrToInt(VarToStr(ACellViewInfo.GridRecord.Values[gvFaceFrameEmpID.Index])));
  end;
end;

procedure TfrmTrainingMain.gvFaceFrameEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if (gvFaceFrame.Controller.FocusedRowIndex > -1) and ((AItem = gvFaceFrameTrainee)
      or (AItem = gvFaceFrameEmpID) or (AItem = gvFaceFramecTotalHours) or (AItem = gvFaceFramecTotalWorked)) then
    AAllow := False
  else
    AAllow := True;
end;

procedure TfrmTrainingMain.gvFaceFrameEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Key = VK_RIGHT then Key := VK_TAB;
end;

procedure TfrmTrainingMain.gvFaceFrameFocusedItemChanged(
  Sender: TcxCustomGridTableView; APrevFocusedItem,
  AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  dmTrainingMain.qryFaceFrame.Edit;
end;

procedure TfrmTrainingMain.gvFinalAssemblyEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if AItem = gvFinalAssemblyTotalHours then
    AAllow := False
  else
    AAllow := True;
  if ((gvFinalAssembly.Controller.FocusedRowIndex > -1) and (AItem =
    gvFinalAssemblyTrainee)) then
    AAllow := False;
end;

procedure TfrmTrainingMain.gvFinalAssemblyFocusedItemChanged(
  Sender: TcxCustomGridTableView; APrevFocusedItem,
  AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  dmTrainingMain.qryFinalAssembly.Edit;
end;

procedure TfrmTrainingMain.gvFinalCellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
begin
  inherited;
  if (TcxGridDBColumn(AcellViewInfo.Item).DataBinding.FieldName = 'Trainee') then
  begin
    GetEmployeeOtherDepts(StrToInt(VarToStr(ACellViewInfo.GridRecord.Values[gvFinalEmpID.Index])));
  end;
end;

procedure TfrmTrainingMain.gvFinalcTotalHoursStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  cTotalHours: TcxCustomGridTableItem;
  sTotalHours: string;
  fTotalHours: real;
begin
  inherited;
  cTotalHours := (Sender as TcxGridDBBandedTableView).GetColumnByFieldName('cTotalHours');
  if (cTotalHours <> nil) then
  begin
    sTotalHours := VarToStr(aRecord.Values[cTotalHours.Index]);
    fTotalHours := StrToFloatDef(VarToStr(sTotalHours), 0);

    if (fTotalHours <> 0) then
    begin
      if fTotalHours > fEmpTaskHours then AStyle := dmTrainingMain.cxHoursOver
      else
      if fTotalHours < fEmpTaskHours then AStyle := dmTrainingMain.cxHoursUnder
      else
      if fTotalHours = fEmpTaskHours then AStyle := dmTrainingMain.cxHoursGood;
    end;
  end;
end;

procedure TfrmTrainingMain.gvFinalCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmTrainingMain.gvFinalEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if (gvFinal.Controller.FocusedRowIndex > -1) and ((AItem = gvFinalTrainee)
      or (AItem = gvFinalEmpID) or (AItem = gvFinalcTotalHours) or (AItem = gvFinalcTotalWorked)) then
    AAllow := False
  else
    AAllow := True;
end;

procedure TfrmTrainingMain.gvFinalEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RIGHT then Key := VK_TAB;
end;

procedure TfrmTrainingMain.gvFinalFocusedItemChanged(
  Sender: TcxCustomGridTableView; APrevFocusedItem,
  AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  dmTrainingMain.qryFinalAssembly.Edit;
end;

procedure TfrmTrainingMain.gvFinishingCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  inherited;
  if (TcxGridDBColumn(AcellViewInfo.Item).DataBinding.FieldName = 'Trainee') then
  begin
    GetEmployeeOtherDepts(StrToInt(VarToStr(ACellViewInfo.GridRecord.Values[gvFinishingEmpID.Index])));
  end;
end;

procedure TfrmTrainingMain.gvFinishingEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if (gvFinishing.Controller.FocusedRowIndex > -1) and ((AItem = gvFinishingTrainee)
      or (AItem = gvFinishingEmpID) or (AItem = gvFinishingcTotalHours) or (AItem = gvFinishingcTotalWorked)) then
    AAllow := False
  else
    AAllow := True;
end;

procedure TfrmTrainingMain.gvFinishingEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Key = VK_RIGHT then Key := VK_TAB;
end;

procedure TfrmTrainingMain.gvFinishingFocusedItemChanged(
  Sender: TcxCustomGridTableView; APrevFocusedItem,
  AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  dmTrainingMain.qryFinishing.Edit;
end;

procedure TfrmTrainingMain.gvLineSandingCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  inherited;
  if (TcxGridDBColumn(AcellViewInfo.Item).DataBinding.FieldName = 'Trainee') then
  begin
    GetEmployeeOtherDepts(StrToInt(VarToStr(ACellViewInfo.GridRecord.Values[gvLineSandingEmpID.Index])));
  end;
end;

procedure TfrmTrainingMain.gvLineSandingEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if ((gvLineSanding.Controller.FocusedRowIndex > -1) and (AItem = gvLineSandingTrainee)
    or (AItem = gvLineSandingTotalHours)) then
    AAllow := False
  else
    AAllow := True;
end;

procedure TfrmTrainingMain.gvLineSandingFocusedItemChanged(
  Sender: TcxCustomGridTableView; APrevFocusedItem,
  AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  dmTrainingMain.qryLineSanding.Edit;
end;

procedure TfrmTrainingMain.gvLineSandingTotalHoursStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  AStyle := TotalHoursStyle((Sender as TcxGridDBTableView), ARecord);
end;

procedure TfrmTrainingMain.gvMillingCellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
begin
  inherited;
  if (TcxGridDBColumn(AcellViewInfo.Item).DataBinding.FieldName = 'Trainee') then
  begin
    GetEmployeeOtherDepts(StrToInt(VarToStr(ACellViewInfo.GridRecord.Values[gvMillingEmpID.Index])));
  end;
end;


procedure TfrmTrainingMain.gvMillingcTotalHoursStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  AStyle := TotalHoursStyle((Sender as TcxGridDBTableView), ARecord);
end;

procedure TfrmTrainingMain.gvMillingEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if (gvMilling.Controller.FocusedRowIndex > -1) and ((AItem = gvMillingTrainee)
      or (AItem = gvMillingEmpID) or (AItem = gvMillingcTotalHours) or (AItem = gvMillingcTotalWorked)) then
    AAllow := False
  else
    AAllow := True;
end;

procedure TfrmTrainingMain.gvMillingEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RIGHT then Key := VK_TAB;
end;

procedure TfrmTrainingMain.gvMillingFocusedItemChanged(
  Sender: TcxCustomGridTableView; APrevFocusedItem,
  AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  dmTrainingMain.qryMilling.Edit;
end;

procedure TfrmTrainingMain.gvMoldingCellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
begin
  inherited;
  if (TcxGridDBColumn(AcellViewInfo.Item).DataBinding.FieldName = 'Trainee') then
  begin
    GetEmployeeOtherDepts(StrToInt(VarToStr(ACellViewInfo.GridRecord.Values[gvMoldingEmpID.Index])));
  end;
end;

procedure TfrmTrainingMain.gvMoldingEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if (gvMolding.Controller.FocusedRowIndex > -1) and ((AItem = gvMoldingTrainee)
    or (AItem = gvMoldingEmpID) or (AItem = gvMoldingcTotalHours) or (AItem = gvMoldingcTotalWorked)) then
    AAllow := False
  else
    AAllow := True;
end;

procedure TfrmTrainingMain.gvMoldingEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RIGHT then Key := VK_TAB;
end;

procedure TfrmTrainingMain.gvMoldingFocusedItemChanged(
  Sender: TcxCustomGridTableView; APrevFocusedItem,
  AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  dmTrainingMain.qryMolding.Edit;
end;

procedure TfrmTrainingMain.gvNailingCellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
begin
  inherited;
  if (TcxGridDBColumn(AcellViewInfo.Item).DataBinding.FieldName = 'Trainee') then
  begin
    GetEmployeeOtherDepts(StrToInt(VarToStr(ACellViewInfo.GridRecord.Values[gvNailingEmpID.Index])));
  end;
end;

procedure TfrmTrainingMain.gvNailingEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if (gvNailing.Controller.FocusedRowIndex > -1) and ((AItem = gvNailingTrainee)
      or (AItem = gvNailingEmpID) or (AItem = gvNailingcTotalHours) or (AItem = gvNailingcTotalWorked)) then
    AAllow := False
  else
    AAllow := True;
end;

procedure TfrmTrainingMain.gvNailingEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RIGHT then Key := VK_TAB;
end;

procedure TfrmTrainingMain.gvNailingFocusedItemChanged(
  Sender: TcxCustomGridTableView; APrevFocusedItem,
  AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  dmTrainingMain.qryNailing.Edit;
end;

procedure TfrmTrainingMain.gvStorageCellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
begin
  inherited;
  if (TcxGridDBColumn(AcellViewInfo.Item).DataBinding.FieldName = 'Trainee') then
  begin
    GetEmployeeOtherDepts(StrToInt(VarToStr(ACellViewInfo.GridRecord.Values[gvStorageEmpID.Index])));
  end;
end;

procedure TfrmTrainingMain.gvStorageEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if (gvStorage.Controller.FocusedRowIndex > -1) and ((AItem = gvStorageTrainee)
      or (AItem = gvStorageEmpID) or (AItem = gvStoragecTotalHours) or (AItem = gvStoragecTotalWorked)) then
    AAllow := False
  else
    AAllow := True;
end;

procedure TfrmTrainingMain.gvStorageEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RIGHT then Key := VK_TAB;
end;

procedure TfrmTrainingMain.gvStorageFocusedItemChanged(
  Sender: TcxCustomGridTableView; APrevFocusedItem,
  AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  dmTrainingMain.qryStorage.Edit;
end;

procedure TfrmTrainingMain.gvTrainingDblClick(Sender: TObject);
var
  iRecordID: Integer;
begin
  inherited;

  Screen.Cursor := crSQLWait;
  try
    if frmTrainingDEF = nil then
      Application.CreateForm(TfrmTrainingDEF, frmTrainingDEF);

    iRecordID := gvTraining.Controller.SelectedRecords[0].RecordIndex;
    sEmployeeID := gvTraining.DataController.GetValue(iRecordID, gvTrainingID.Index);

    with frmTrainingDEF do
    begin
      sCaller := 'Employee';
      bGoldenKey := Self.bGoldenKey;
      sEmployeeID := self.sEmployeeID;
      ShowModal;
    end;
  finally
    FreeAndNil(frmTrainingDEF);
    dmTrainingMain.qryTraining2.Close;
    dmTrainingMain.qryTraining2.Open;
    with gvTraining.DataController.DataSet do
    begin
      Locate('ID', sEmployeeID, []);
    end;
  end;

  Screen.Cursor := crDefault;
end;

procedure TfrmTrainingMain.gvTrainingMonths_DeptGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText <> '' then
    AText := AddHrs(AText);
end;

procedure TfrmTrainingMain.gvWorkOrderCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  inherited;
  if (TcxGridDBColumn(AcellViewInfo.Item).DataBinding.FieldName = 'Trainee') then
  begin
    GetEmployeeOtherDepts(StrToInt(VarToStr(ACellViewInfo.GridRecord.Values[gvWorkOrderEmpID.Index])));
  end;
end;

procedure TfrmTrainingMain.gvWorkOrderEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if (gvWorkOrder.Controller.FocusedRowIndex > -1) and ((AItem = gvWorkOrderTrainee)
      or (AItem = gvWorkOrderEmpID) or (AItem = gvWorkOrdercTotalHours) or (AItem = gvWorkOrdercTotalWorked)) then
    AAllow := False
  else
    AAllow := True;
end;

procedure TfrmTrainingMain.gvWorkOrderEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Key = VK_RIGHT then Key := VK_TAB;
end;

procedure TfrmTrainingMain.gvWorkOrderFocusedItemChanged(
  Sender: TcxCustomGridTableView; APrevFocusedItem,
  AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  dmTrainingMain.qryWorkOrder.Edit;
end;

procedure TfrmTrainingMain.LaunchReports(const sFile: string);
begin
  Screen.Cursor := crHourGlass;

  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + gasBinder.UserID
     + ' AutoUpdate=True',
     ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

procedure TfrmTrainingMain.tvInstallersCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmTrainingMain.tvInstallersDblClick(Sender: TObject);
var
  iRecordID: Integer;
  frmTrainingDEF : TfrmTrainingDEF;
begin
  inherited;

  Screen.Cursor := crSQLWait;
  try
    frmTrainingDEF := TfrmTrainingDEF.Create(self);

    iRecordID := tvInstallers.Controller.SelectedRecords[0].RecordIndex;
    sEmployeeID := tvInstallers.DataController.GetValue(iRecordID, tvInstallersID.Index);

    frmTrainingDEF.sEmployeeID := self.sEmployeeID;
    frmTrainingDEF.sTitle := self.sTitle;
    frmTrainingDEF.sCaller := 'Employee';
    frmTrainingDEF.ShowModal;
  finally
    frmTrainingDEF.Release;
    dmTrainingMain.qryInstallers.Close;
    dmTrainingMain.qryInstallers.Open;

    with tvInstallers.DataController.DataSet do
    begin
      Locate('ID', sEmployeeID, []);
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmTrainingMain.tvInstallersStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  isCrew: TcxCustomGridTableItem;
begin
  inherited;
  isCrew := (Sender as TcxGridDBTableView).GetColumnByFieldName('IsCrew');

  if (isCrew <> nil) and
     (Length(VarToStr(ARecord.Values[isCrew.Index])) <> 0) then
    aStyle := dmTrainingMain.styCrew;
end;

procedure TfrmTrainingMain.tvTrainingTimeCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : integer;
  frmEmployeeTrainingTime: TfrmEmployeeTrainingTime;
  sID : String;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  if (TcxGridDBColumn(AcellViewInfo.Item).DataBinding.FieldName = 'FullName') then
  begin
    GetEmployeeOtherDepts(StrToInt(VarToStr(ACellViewInfo.GridRecord.Values[tvTrainingTimeEmployeeID.Index])));
  end
  else
  begin
    iRecordID := tvTrainingTime.Controller.SelectedRecords[0].RecordIndex;
    sID := VarToStr(tvTrainingTime.DataController.GetValue(iRecordID, tvTrainingTimeID.Index));

    frmEmployeeTrainingTime := TfrmEmployeeTrainingTime.Create(Self);
    try
      frmEmployeeTrainingTime.ID := StrToIntDef(sID, 0);
      frmEmployeeTrainingTime.ShowModal;
    finally
      frmEmployeeTrainingTime.Release;
    end;
    btnRefreshGrid.Click;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmTrainingMain.tvTrainingTimecTotalHoursStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  AStyle := TotalHoursStyle((Sender as TcxGridDBTableView), ARecord);
end;

procedure TfrmTrainingMain.tvTrainingTimeEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmTrainingMain.gvAdminCellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
begin
  inherited;
  if (TcxGridDBColumn(AcellViewInfo.Item).DataBinding.FieldName = 'Trainee') then
  begin
    GetEmployeeOtherDepts(StrToInt(VarToStr(ACellViewInfo.GridRecord.Values[gvAdminEmpID.Index])));
  end;
end;

procedure TfrmTrainingMain.gvAdminEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if (gvAdmin.Controller.FocusedRowIndex > -1) and ((AItem = gvAdminTrainee)
      or (AItem = gvAdminEmpID) or (AItem = gvAdmincTotalHours) or (AItem = gvAdmincTotalWorked)) then
    AAllow := False
  else
    AAllow := True;
end;

procedure TfrmTrainingMain.gvAdminEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RIGHT then Key := VK_TAB;
end;

procedure TfrmTrainingMain.gvAdminFocusedItemChanged(
  Sender: TcxCustomGridTableView; APrevFocusedItem,
  AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  dmTrainingMain.qryAdmin.Edit;
end;

procedure TfrmTrainingMain.gvCDRCellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
begin
  inherited;
  if (TcxGridDBColumn(AcellViewInfo.Item).DataBinding.FieldName = 'Trainee') then
  begin
    GetEmployeeOtherDepts(StrToInt(VarToStr(ACellViewInfo.GridRecord.Values[gvCDREmpID.Index])));
  end;
end;

procedure TfrmTrainingMain.gvCDREditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if (gvCDR.Controller.FocusedRowIndex > -1) and ((AItem = gvCDRTrainee)
      or (AItem = gvCDREmpID) or (AItem = gvCDRcTotalHours) or (AItem = gvCDRcTotalWorked)) then
    AAllow := False
  else
    AAllow := True;
end;

procedure TfrmTrainingMain.gvCDREditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RIGHT then Key := VK_TAB;
end;

procedure TfrmTrainingMain.gvCDRFocusedItemChanged(
  Sender: TcxCustomGridTableView; APrevFocusedItem,
  AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  dmTrainingMain.qryCDR.Edit;
end;

procedure TfrmTrainingMain.gvDeliveryCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
begin
  inherited;
  if (TcxGridDBColumn(AcellViewInfo.Item).DataBinding.FieldName = 'Trainee') then
  begin
    GetEmployeeOtherDepts(StrToInt(VarToStr(ACellViewInfo.GridRecord.Values[gvDeliveryEmpID.Index])));
  end;
end;

procedure TfrmTrainingMain.gvDeliveryEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if (gvDelivery.Controller.FocusedRowIndex > -1) and ((AItem = gvDeliveryTrainee)
      or (AItem = gvDeliveryEmpID) or (AItem = gvDeliverycTotalHours) or (AItem = gvDeliverycTotalWorked)) then
    AAllow := False
  else
    AAllow := True;
end;

procedure TfrmTrainingMain.gvDeliveryEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RIGHT then Key := VK_TAB;
end;

procedure TfrmTrainingMain.gvDeliveryFocusedItemChanged(
  Sender: TcxCustomGridTableView; APrevFocusedItem,
  AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  dmTrainingMain.qryDelivery.Edit;
end;

procedure TfrmTrainingMain.gvDoorCellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
begin
  inherited;
  if (TcxGridDBColumn(AcellViewInfo.Item).DataBinding.FieldName = 'Trainee') then
  begin
    GetEmployeeOtherDepts(StrToInt(VarToStr(ACellViewInfo.GridRecord.Values[gvDoorEmpID.Index])));
  end;
end;

procedure TfrmTrainingMain.gvDoorEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if (gvDoor.Controller.FocusedRowIndex > -1) and ((AItem = gvDoorTrainee)
      or (AItem = gvDoorEmpID) or (AItem = gvDoorcTotalHours) or (AItem = gvDoorcTotalWorked)) then
    AAllow := False
  else
    AAllow := True;
end;

procedure TfrmTrainingMain.gvDoorEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RIGHT then Key := VK_TAB;
end;

procedure TfrmTrainingMain.gvDoorFocusedItemChanged(
  Sender: TcxCustomGridTableView; APrevFocusedItem,
  AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  dmTrainingMain.qryDoor.Edit;
end;

procedure TfrmTrainingMain.gvEmployeeCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmTrainingMain.gvEmployeeDblClick(Sender: TObject);
var
  iRecordID: Integer;
begin
  inherited;
  //  if sTitle = 'SUP' then

  Screen.Cursor := crSQLWait;
  try
    if frmTrainingDEF = nil then
      Application.CreateForm(TfrmTrainingDEF, frmTrainingDEF);

    iRecordID := gvEmployee.Controller.SelectedRecords[0].RecordIndex;
    sEmployeeID := gvEmployee.DataController.GetValue(iRecordID,
      gvEmployeeID.Index);

    with frmTrainingDEF do
    begin
      sEmployeeID := self.sEmployeeID;
      sTitle := self.sTitle;
      bGoldenKey := Self.bGoldenKey;
      sCaller := 'Employee';
      ShowModal;
    end;
  finally
    FreeAndNil(frmTrainingDEF);
    dmTrainingMain.qryTraining.Close;
    dmTrainingMain.qryTraining.Open;
    //    PCTExpandAll1.Click;
    //    btnRefreshGrid.Click;
    with gvEmployee.DataController.DataSet do
    begin
      Locate('ID', sEmployeeID, []);
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmTrainingMain.gvEmployeeEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if ((gvEmployee.Controller.FocusedRowIndex = -1) and ((AItem = gvEmployeeLegalLastName)
      or (AItem = gvEmployeeContactName))) then
    AAllow := True
  else
    AAllow := False;
  if ((AItem = gvEmployeeSort) or (AItem = gvEmployeeGroup)) then
    AAllow := True;

end;

procedure TfrmTrainingMain.gvEmployeeNextFollowUpGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText = '1/1/1900' then
    AText := '';

end;

function TfrmTrainingMain.VarNullToString(varValue: Variant): string;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmTrainingMain.menuEmployeeClick(Sender: TObject);
begin
  inherited;
  screen.Cursor := crHourGlass;
  try
    if frmEmployeeFollowupLog = nil then
    begin
      Application.CreateForm(TfrmEmployeeFollowupLog, frmEmployeeFollowupLog);
      frmEmployeeFollowupLog.ShowModal;
    end
  finally
    FreeAndNil(frmEmployeeFollowupLog);
  end;
  screen.Cursor := crDefault;
end;

function TfrmTrainingMain.PrintHeading(const aView: TcxGridDBTableView;
  const aHeading: string): String;
var
  I, TotalWidth: integer;
  sHeading: string;
  sSpaces: string;
  sDate: String;
begin
  sHeading := sCaller + ' Task Tracking';
  TotalWidth := 0;
  for I := 0 to aView.ColumnCount - 1 do
  begin
    if aView.Columns[I].Visible then
    begin
      TotalWidth := TotalWidth + aView.Columns[I].Width;
    end;
  end;

  TotalWidth := TotalWidth - (19 + Length(sCaller));
  repeat
    sSpaces := sSpaces + ' ';
    TotalWidth := TotalWidth - 10;
  until (Totalwidth < 0);

  sDate := DateToStr(Date);
  Result := '  '+sCaller + ' Task Tracking' + sSpaces + 'Date: '+sDate;  //___/___/____';
end;

function TfrmTrainingMain.PrintHeading(
  const aView: TcxGridDBBandedTableView; const aHeading: string): String;
var
  I, TotalWidth: integer;
  sHeading: string;
  sSpaces: string;
begin
  sHeading := sCaller + ' Task Tracking';
  TotalWidth := 0;
  for I := 0 to aView.ColumnCount - 1 do
  begin
    if aView.Columns[I].Visible then
    begin
      TotalWidth := TotalWidth + aView.Columns[I].Width;
    end;
  end;

  TotalWidth := TotalWidth - (19 + Length(sCaller));
  repeat
    sSpaces := sSpaces + ' ';
    TotalWidth := TotalWidth - 8;
  until (Totalwidth < 0);

  sDate := DateToStr(Date);
  Result := '  '+sCaller + ' Task Tracking' + sSpaces + 'Date: '+sDate;  //___/___/____';
//  Result := '  '+sCaller + ' Task Tracking' + sSpaces + 'Date: ___/___/____';
end;

procedure TfrmTrainingMain.rainingDeptsTasks1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmTrainingDeptsTasks.exe');
end;

procedure TfrmTrainingMain.ShopStaffing1Click(Sender: TObject);
var
  frmShopStaffing: TfrmShopStaffing;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
    frmShopStaffing := TfrmShopStaffing.Create(Self);
    frmShopStaffing.ShowModal;
  finally
    frmShopStaffing.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmTrainingMain.SkillsMatrix1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmEmployeeTrainingSkill.exe');
end;

procedure TfrmTrainingMain.SuggestionsReport1Click(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmSuggestionsReport, frmSuggestionsReport);
  frmSuggestionsReport.ShowModal;
  FreeAndNil(frmSuggestionsReport);
end;

function TfrmTrainingMain.TotalHoursStyle(aView: TcxGridDBBandedTableView;
  aRecord: TcxCustomGridRecord): TcxStyle;
var
  cTotalHours: TcxCustomGridTableItem;
  sTotalHours: string;
  fTotalHours: real;
begin
  cTotalHours := aView.GetColumnByFieldName('cTotalHours');
  if (cTotalHours <> nil) then
  begin
    sTotalHours := VarToStr(aRecord.Values[cTotalHours.Index]);
    fTotalHours := StrToFloatDef(VarToStr(sTotalHours), 0);

    if (fTotalHours <> 0) then
    begin
    if fTotalHours > fEmpTaskHours then Result := dmTrainingMain.cxHoursOver
    else
    if fTotalHours < fEmpTaskHours then Result := dmTrainingMain.cxHoursUnder
    else
    if (fTotalHours <> 0) and (fTotalHours = fEmpTaskHours) then Result := dmTrainingMain.cxHoursGood;
    end;
  end;
end;

procedure TfrmTrainingMain.btnCrewsClick(Sender: TObject);
var
  frmInstallCrews : TfrmInstallCrews;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
    frmInstallCrews := TfrmInstallCrews.Create(Self);
    frmInstallCrews.ShowModal;
  finally
    frmInstallCrews.Release;
    dmTrainingMain.qryInstallers.Close;
    dmTrainingMain.qryInstallers.Open;
    Screen.Cursor := crDefault;
  end;
end;

function TfrmTrainingMain.TotalHoursStyle(aView: TcxGridDBTableView;
  aRecord: TcxCustomGridRecord): TcxStyle;
var
  cTotalHours: TcxCustomGridTableItem;
  sTotalHours: string;
  fTotalHours: real;
begin
  cTotalHours := aView.GetColumnByFieldName('cTotalHours');
  if (cTotalHours <> nil) then
  begin
    sTotalHours := VarToStr(aRecord.Values[cTotalHours.Index]);
    fTotalHours := StrToFloatDef(VarToStr(sTotalHours), 0);

    if (fTotalHours <> 0) then
    begin
      if fTotalHours > fEmpTaskHours then Result := dmTrainingMain.cxHoursOver
      else
      if fTotalHours < fEmpTaskHours then Result := dmTrainingMain.cxHoursUnder
      else
      if fTotalHours = fEmpTaskHours then Result := dmTrainingMain.cxHoursGood;
    end;
  end;
end;

end.
