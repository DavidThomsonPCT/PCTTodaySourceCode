unit ufrmProdSchedule;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore,
  dxSkinscxPCPainter, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxCalendar, cxCurrencyEdit,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxControls, cxGridCustomView, cxGrid, cxPC, PCTExpandAll,
  PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid,
  PCTRefreshButton, ToolWin, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSCore, dxPScxCommon, uGridOperations, DateUtils, cxGridExportLink,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxDateUtils, cxVariants, ImgList,
  StdCtrls, cxContainer, cxMaskEdit, cxDropDownEdit, cxDBEdit,
  cxLookAndFeelPainters, cxButtons, cxMemo, ADODB, cxDBLookupComboBox,
  cxGridBandedTableView, cxGridDBBandedTableView, cxTimeEdit, cxCheckBox,
  cxHyperLinkEdit, JvExExtCtrls, JvExtComponent, JvPanel, cxDataUtils,
  cxLookAndFeels, cxNavigator, dxDateRanges, ShellAPI, IniFiles,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, System.ImageList, dxPScxDBEditorLnks, dxPSTextLnk,
  JvCreateProcess, StrUtils, uAssocExec, dxScrollbarAnnotations, cxImageComboBox,
  System.UITypes, System.Types, cxImageList, dxPSImgLnk, Vcl.AppEvnts,
  dxBarBuiltInMenu, dxPSPrVwAdv, dxPSPrVwRibbon, cxLookupEdit, cxDBLookupEdit,
  Vcl.Grids, Vcl.DBGrids, dxPSLbxLnk, dxUIAClasses, Vcl.Buttons,
  System.RegularExpressions;

type
  TfrmProdSchedule = class(TPCTSecureForm)
    cxTabControl1: TcxTabControl;
    grdProdSchedule: TcxGrid;
    lvProdSchedule: TcxGridLevel;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    cxGridPopupMenu1: TcxGridPopupMenu;
    SaveDialog1: TSaveDialog;
    tvSelectionsProcess: TcxGridDBTableView;
    tvFinalizePriority: TcxGridDBTableView;
    tvFinalizePriorityID: TcxGridDBColumn;
    tvFinalizePriorityJobNum: TcxGridDBColumn;
    tvFinalizePriorityPart: TcxGridDBColumn;
    tvFinalizePriorityContractor: TcxGridDBColumn;
    tvFinalizePriorityOwner: TcxGridDBColumn;
    tvFinalizePriorityCommitted_Delivery_Date: TcxGridDBColumn;
    tvFinalizePrioritySite_Ready_Date: TcxGridDBColumn;
    tvFinalizePrioritypd_Plan: TcxGridDBColumn;
    tvFinalizePrioritypd_CabinetSelections: TcxGridDBColumn;
    tvFinalizePrioritypd_Comments: TcxGridDBColumn;
    tvFinalizePriorityGreen_Folder_Completed: TcxGridDBColumn;
    tvFinalizePriorityFinalized_Sales: TcxGridDBColumn;
    tvFinalizePriorityFinalized_Sales_Amount: TcxGridDBColumn;
    tvFinalizePriorityLF_Size_Final: TcxGridDBColumn;
    tvFinalizePriorityPlanned_Install_Date: TcxGridDBColumn;
    tvFinalizePriorityMfg_Start: TcxGridDBColumn;
    tvFinalizePriorityLot_Num: TcxGridDBColumn;
    tvFinalizePrioritypd_DaysStartCommit: TcxGridDBColumn;
    tvFinalizePrioritypd_pctPM: TcxGridDBColumn;
    tvFinalizePrioritypd_BuildSequence: TcxGridDBColumn;
    tvFinalizePriorityFinal_Field_Measure: TcxGridDBColumn;
    tvFinalizePriorityScheduled_For_Measure: TcxGridDBColumn;
    tvFinalizePrioritypd_SelectionsStage: TcxGridDBColumn;
    tvFinalizePrioritypd_WeeksTillComm: TcxGridDBColumn;
    tvFinalizePrioritypd_PlannedFinalized: TcxGridDBColumn;
    tvFinalizePrioritypd_SelectorRev: TcxGridDBColumn;
    tvFinalizePrioritypd_PricingRev: TcxGridDBColumn;
    tvFinalizePrioritypd_DrawingsRev: TcxGridDBColumn;
    tvFinalizePrioritypd_BuyerNotification: TcxGridDBColumn;
    tvFinalizePrioritypd_POApproval: TcxGridDBColumn;
    tvFinalizePrioritypd_SelectionsAuth: TcxGridDBColumn;
    tvFinalizePrioritypd_SentPODocs: TcxGridDBColumn;
    tvFinalizePrioritypd_Release: TcxGridDBColumn;
    tvFinalizePrioritypd_PODueDate: TcxGridDBColumn;
    tvFinalizePriorityDaysBetween_GF_CDD: TcxGridDBColumn;
    tvFinalizePrioritySiteIssuesSentDate: TcxGridDBColumn;
    tvFinalizePriorityContract_Complete: TcxGridDBColumn;
    tvFinalizePrioritypd_pctDES: TcxGridDBColumn;
    tvFinalizePrioritypd_PreEng: TcxGridDBColumn;
    tvFinalizePrioritypd_JobContact: TcxGridDBColumn;
    tvFinalizePrioritypd_CustomerPricingComments: TcxGridDBColumn;
    tvFinalizePriorityServices: TcxGridDBColumn;
    tvFinalizePriorityElevation: TcxGridDBColumn;
    tvFinalizePriorityJobName: TcxGridDBColumn;
    tvFinalizePriorityStreet_Num: TcxGridDBColumn;
    tvFinalizePriorityStreetName: TcxGridDBColumn;
    tvFinalizePrioritySuitePOBox: TcxGridDBColumn;
    tvFinalizePriorityCity: TcxGridDBColumn;
    tvFinalizePriorityState: TcxGridDBColumn;
    tvFinalizePriorityZip: TcxGridDBColumn;
    tvFinalizePriorityJobFolderLink: TcxGridDBColumn;
    tvFinalizePriorityNextFollowUp: TcxGridDBColumn;
    tvFinalizePriorityLastComment: TcxGridDBColumn;
    tvFinalizePrioritySpecHome: TcxGridDBColumn;
    tvFinalizePriorityApplianceStage: TcxGridDBColumn;
    tvFinalizePriorityCounterTopStage: TcxGridDBColumn;
    tvFinalizePriorityTileStage: TcxGridDBColumn;
    tvFinalizePriorityWoodStage: TcxGridDBColumn;
    tvFinalizePriorityCarpetStage: TcxGridDBColumn;
    tvFinalizePriorityWindowStage: TcxGridDBColumn;
    tvFinalizePriorityApplianceLotStatus: TcxGridDBColumn;
    tvFinalizePriorityCounterTopLotStatus: TcxGridDBColumn;
    tvFinalizePriorityTileLotStatus: TcxGridDBColumn;
    tvFinalizePriorityWoodLotStatus: TcxGridDBColumn;
    tvFinalizePriorityCarpetLotStatus: TcxGridDBColumn;
    tvFinalizePriorityWindowLotStatus: TcxGridDBColumn;
    tvFinalizePriorityOpenTasks: TcxGridDBColumn;
    tvFinalizePriorityOpenTaskHours: TcxGridDBColumn;
    tvFinalizePriorityPlannedMfgStart: TcxGridDBColumn;
    tvFinalizePrioritySiteComDelvWks: TcxGridDBColumn;
    tvFinalizePrioritySiteReadyweeks: TcxGridDBColumn;
    tvFinalizePriorityContractorID: TcxGridDBColumn;
    tvFinalizePriorityRoleJobSuper: TcxGridDBColumn;
    tvFinalizePrioritypd_ConstructionReleaseBy: TcxGridDBColumn;
    tvFinalizePrioritypd_ConstructionReleaseDate: TcxGridDBColumn;
    tvFinalizePriorityCalcScheduledFieldMeasure: TcxGridDBColumn;
    tvFinalizePriorityWeekFromSelectionCutOff: TcxGridDBColumn;
    tvFinalizePriorityProjectName: TcxGridDBColumn;
    tvFinalizePrioritypd_Priority: TcxGridDBColumn;
    tvFinalizePriorityPMComments: TcxGridDBColumn;
    tvFinalizePriorityFieldMeasureRequired: TcxGridDBColumn;
    tvFinalizePriorityPMTaskHours: TcxGridDBColumn;
    tvFinalizePriorityTotalTaskHours: TcxGridDBColumn;
    tvFinalizePrioritySMTaskHours: TcxGridDBColumn;
    tvFinalizePriorityShipped: TcxGridDBColumn;
    tvFinalizePriorityContractAmendmentNumber: TcxGridDBColumn;
    tvFinalizePriorityBaseContractAmount: TcxGridDBColumn;
    tvFinalizePriorityHasStructuralOptions: TcxGridDBColumn;
    tvFinalizePriorityStructuralOptions: TcxGridDBColumn;
    tvFinalizePriorityLayout: TcxGridDBColumn;
    tvFinalizePriorityGarageLocation: TcxGridDBColumn;
    tvFinalizePriorityCabOptionsVersion: TcxGridDBColumn;
    tvFinalizePriorityAppSinkCTVersion: TcxGridDBColumn;
    tvFinalizePriorityStage: TcxGridDBColumn;
    tvFinalizePriorityProjectPlan: TcxGridDBColumn;
    tvFinalizePriorityUnitType: TcxGridDBColumn;
    tvFinalizePriorityBuildingNumber: TcxGridDBColumn;
    tvFinalizePriorityProjectPlanName: TcxGridDBColumn;
    tvFinalizePriorityCADTool: TcxGridDBColumn;
    tvFinalizePriorityDaysBetweenCalcScheduledFieldMeasure: TcxGridDBColumn;
    tvFinalizePriorityLogInDate: TcxGridDBColumn;
    tvFinalizePriorityPCONumberStatus: TcxGridDBColumn;
    tvFinalizePriorityMarketingName: TcxGridDBColumn;
    tvFinalizePriorityPCOCompleteDate: TcxGridDBColumn;
    tvFinalizePriorityLateChangeStatus: TcxGridDBColumn;
    tvFinalizePrioritySelectionsComplete: TcxGridDBColumn;
    tvFinalizePrioritySelectionsReceived: TcxGridDBColumn;
    tvFinalizePriorityFieldMeasureBooks: TcxGridDBColumn;
    tvFinalizePriorityApprovedDrawings: TcxGridDBColumn;
    tvFinalizePrioritySelector: TcxGridDBColumn;
    tvFinalizePriorityBillingSheet: TcxGridDBColumn;
    tvFinalizePriorityMasterCabinetFile: TcxGridDBColumn;
    tvFinalizePriorityMasterContract: TcxGridDBColumn;
    tvFinalizePriorityAppliancePlumbingCounters: TcxGridDBColumn;
    tvFinalizePriorityVersionOld: TcxGridDBColumn;
    tvFinalizePriorityApproved_Sales: TcxGridDBColumn;
    tvFinalizePrioritySales_Amount: TcxGridDBColumn;
    tvFinalizePriorityFinalVersionDate: TcxGridDBColumn;
    tvFinalizePriorityTotalContractAmount: TcxGridDBColumn;
    tvFinalizePriorityContractAddendumID: TcxGridDBColumn;
    tvFinalizePriorityLateChangeRequestDate: TcxGridDBColumn;
    tvFinalizePriorityLateChangeComments: TcxGridDBColumn;
    tvFinalizePriorityActionTakenDate: TcxGridDBColumn;
    tvFinalizePriorityActionTakenComments: TcxGridDBColumn;
    tvFinalizePriorityLateChangeCompleteDate: TcxGridDBColumn;
    tvFinalizePriorityLateChangeCompleteComments: TcxGridDBColumn;
    tvFinalizePriorityLateChangeCategory: TcxGridDBColumn;
    tvFinalizePriorityFinalVersionBy: TcxGridDBColumn;
    tvFinalizePriorityOCIPAmount: TcxGridDBColumn;
    tvFinalizePriorityUpgradeAmount: TcxGridDBColumn;
    tvFinalizePriorityTheRealSelectionStatus: TcxGridDBColumn;
    tvFinalizePriorityCabinetJobDescription: TcxGridDBColumn;
    tvFinalizePrioritypd_LinkToPDF: TcxGridDBColumn;
    tvFinalizePriorityManagedSelfManaged: TcxGridDBColumn;
    tvFinalizePriorityProjectID: TcxGridDBColumn;
    tvFinalizePriorityPlanOverallStatus: TcxGridDBColumn;
    tvFinalizePrioritySiteIssuesSentBy: TcxGridDBColumn;
    tvFinalizePriorityNoSiteIssuesDate: TcxGridDBColumn;
    tvFinalizePriorityNoSiteIssuesBy: TcxGridDBColumn;
    tvFinalizePrioritySiteConcernsApprovedDate: TcxGridDBColumn;
    tvFinalizePrioritySiteConcernsApprovedBy: TcxGridDBColumn;
    tvFinalizePrioritySiteConcernsComplete: TcxGridDBColumn;
    tvLotStatus: TcxGridDBTableView;
    tvLotStatusID: TcxGridDBColumn;
    tvLotStatusJobNum: TcxGridDBColumn;
    tvLotStatusPart: TcxGridDBColumn;
    tvLotStatusContractor: TcxGridDBColumn;
    tvLotStatusOwner: TcxGridDBColumn;
    tvLotStatusCommitted_Delivery_Date: TcxGridDBColumn;
    tvLotStatusSite_Ready_Date: TcxGridDBColumn;
    tvLotStatuspd_Plan: TcxGridDBColumn;
    tvLotStatuspd_CabinetSelections: TcxGridDBColumn;
    tvLotStatuspd_Comments: TcxGridDBColumn;
    tvLotStatusGreen_Folder_Completed: TcxGridDBColumn;
    tvLotStatusFinalized_Sales: TcxGridDBColumn;
    tvLotStatusLF_Size_Final: TcxGridDBColumn;
    tvLotStatusPlanned_Install_Date: TcxGridDBColumn;
    tvLotStatusMfg_Start: TcxGridDBColumn;
    tvLotStatusLotNum: TcxGridDBColumn;
    tvLotStatuspd_DaysStartCommit: TcxGridDBColumn;
    tvLotStatuspd_pctPM: TcxGridDBColumn;
    tvLotStatusFinal_Field_Measure: TcxGridDBColumn;
    tvLotStatusScheduled_For_Measure: TcxGridDBColumn;
    tvLotStatuspd_SelectionsStage: TcxGridDBColumn;
    tvLotStatuspd_WeeksTillComm: TcxGridDBColumn;
    tvLotStatuspd_PlannedFinalized: TcxGridDBColumn;
    tvLotStatuspd_SelectorRev: TcxGridDBColumn;
    tvLotStatuspd_PricingRev: TcxGridDBColumn;
    tvLotStatuspd_DrawingsRev: TcxGridDBColumn;
    tvLotStatuspd_BuyerNotification: TcxGridDBColumn;
    tvLotStatuspd_POApproval: TcxGridDBColumn;
    tvLotStatuspd_SelectionsAuth: TcxGridDBColumn;
    tvLotStatuspd_SentPODocs: TcxGridDBColumn;
    tvLotStatuspdRelease: TcxGridDBColumn;
    tvLotStatuspd_PODueDate: TcxGridDBColumn;
    tvLotStatusDaysBetween_GF_CDD: TcxGridDBColumn;
    tvLotStatusSite_Issues_Sent: TcxGridDBColumn;
    tvLotStatusContract_Complete: TcxGridDBColumn;
    tvLotStatuspd_pctDES: TcxGridDBColumn;
    tvLotStatuspd_PreEng: TcxGridDBColumn;
    tvLotStatuspd_JobContact: TcxGridDBColumn;
    tvLotStatuspd_CustomerPricingComments: TcxGridDBColumn;
    tvLotStatusServices: TcxGridDBColumn;
    tvLotStatusElevation: TcxGridDBColumn;
    tvLotStatusJobName: TcxGridDBColumn;
    tvLotStatusStreetNum: TcxGridDBColumn;
    tvLotStatusStreetName: TcxGridDBColumn;
    tvLotStatusSuitePOBox: TcxGridDBColumn;
    tvLotStatusCity: TcxGridDBColumn;
    tvLotStatusState: TcxGridDBColumn;
    tvLotStatusZip: TcxGridDBColumn;
    tvLotStatusJobFolderLink: TcxGridDBColumn;
    tvLotStatusNextFollowUp: TcxGridDBColumn;
    tvLotStatusLastComment: TcxGridDBColumn;
    tvLotStatusSpecHome: TcxGridDBColumn;
    tvLotStatusApplianceStage: TcxGridDBColumn;
    tvLotStatusCounterTopStage: TcxGridDBColumn;
    tvLotStatusTileStage: TcxGridDBColumn;
    tvLotStatusWoodStage: TcxGridDBColumn;
    tvLotStatusCarpetStage: TcxGridDBColumn;
    tvLotStatusWindowStage: TcxGridDBColumn;
    tvLotStatusApplianceLotStatus: TcxGridDBColumn;
    tvLotStatusCounterTopLotStatus: TcxGridDBColumn;
    tvLotStatusTileLotStatus: TcxGridDBColumn;
    tvLotStatusWoodLotStatus: TcxGridDBColumn;
    tvLotStatusCarpetLotStatus: TcxGridDBColumn;
    tvLotStatusWindowLotStatus: TcxGridDBColumn;
    tvLotStatusOpenTasks: TcxGridDBColumn;
    tvLotStatusOpenTaskHours: TcxGridDBColumn;
    tvLotStatusPlannedMfgStart: TcxGridDBColumn;
    tvLotStatusSiteComDelvWks: TcxGridDBColumn;
    tvLotStatusSiteReadyweeks: TcxGridDBColumn;
    tvLotStatusContractorID: TcxGridDBColumn;
    tvLotStatusRoleJobSuper: TcxGridDBColumn;
    tvLotStatuspd_ConstructionReleaseBy: TcxGridDBColumn;
    tvLotStatuspd_ConstructionReleaseDate: TcxGridDBColumn;
    tvLotStatusCalcScheduledFieldMeasure: TcxGridDBColumn;
    tvLotStatusWeekFromSelectionCutOff: TcxGridDBColumn;
    tvLotStatusProjectName: TcxGridDBColumn;
    tvLotStatuspd_Priority: TcxGridDBColumn;
    tvLotStatusPMComments: TcxGridDBColumn;
    tvLotStatusFieldMeasureRequired: TcxGridDBColumn;
    tvLotStatusPMTaskHours: TcxGridDBColumn;
    tvLotStatusTotalTaskHours: TcxGridDBColumn;
    tvLotStatusSMTaskHours: TcxGridDBColumn;
    tvLotStatusShipped: TcxGridDBColumn;
    JvMainMenu1: TJvMainMenu;
    Reports1: TMenuItem;
    FinalizedSalesReport1: TMenuItem;
    RetailSales1: TMenuItem;
    tvProjectLog: TcxGridDBTableView;
    tvProjectLogJobNum: TcxGridDBColumn;
    tvProjectLogPart: TcxGridDBColumn;
    tvProjectLogJobID: TcxGridDBColumn;
    tvProjectLogStage_1_Complete: TcxGridDBColumn;
    tvProjectLogStage_2_Complete: TcxGridDBColumn;
    tvProjectLogStage_3_Complete: TcxGridDBColumn;
    tvProjectLogStage_4_Complete: TcxGridDBColumn;
    tvProjectLogStage_5_Complete: TcxGridDBColumn;
    tvProjectLogStage_6_Complete: TcxGridDBColumn;
    tvProjectLogContractor: TcxGridDBColumn;
    tvProjectLogJob_Name: TcxGridDBColumn;
    tvProjectLogJob_Location: TcxGridDBColumn;
    tvProjectLognextfollowupdate: TcxGridDBColumn;
    tvProjectLogStage: TcxGridDBColumn;
    tvProjectLogNumber_Of_Units: TcxGridDBColumn;
    tvProjectLogNumOfPlans: TcxGridDBColumn;
    tvProjectLogModelHomeStart: TcxGridDBColumn;
    tvProjectLogHomeSqFtRange: TcxGridDBColumn;
    tvProjectLogSalesPriceRange: TcxGridDBColumn;
    tvProjectLogFollowUPComments: TcxGridDBColumn;
    tvProjectLogProposalComments: TcxGridDBColumn;
    tvProjectLogLinkToMeasure: TcxGridDBColumn;
    tvProjectLogProposalSalesInitial: TcxGridDBColumn;
    tvProjectLogbidsubmitted: TcxGridDBColumn;
    tvProjectLogbidamount: TcxGridDBColumn;
    tvProjectLogLFbid: TcxGridDBColumn;
    tvProjectLogBidPerLF: TcxGridDBColumn;
    tvProjectLogJobFolderLink: TcxGridDBColumn;
    tvProjectLogContractorID: TcxGridDBColumn;
    tvProjectLogAccountManager: TcxGridDBColumn;
    tvProjectLogOpenTasks: TcxGridDBColumn;
    tvProjectLogBidBy: TcxGridDBColumn;
    tvProjectLogSMTaskHours: TcxGridDBColumn;
    tvProjectLogGarageLocation: TcxGridDBColumn;
    tvProjectLogCabOptionsVersion: TcxGridDBColumn;
    tvProjectLogAppSinkCTVersion: TcxGridDBColumn;
    tvProjectLogCustomerProjectViability: TcxGridDBColumn;
    tvProjectLogLFAnalyticsTakeoffs: TcxGridDBColumn;
    tvProjectLogDesignSuggestions: TcxGridDBColumn;
    tvProjectLogMerchandisingOpportunities: TcxGridDBColumn;
    tvProjectLogQualifyStageCompleteDate: TcxGridDBColumn;
    tvProjectLogQualifyStageCompleteBy: TcxGridDBColumn;
    tvProjectLogReviseProposal: TcxGridDBColumn;
    tvProjectLogBaseHouseDrawings: TcxGridDBColumn;
    tvProjectLogPreliminaryOptionPricing: TcxGridDBColumn;
    tvProjectLogLetterOfIntent: TcxGridDBColumn;
    tvProjectLogBidStageCompleteDate: TcxGridDBColumn;
    tvProjectLogBidStageCompleteBy: TcxGridDBColumn;
    tvProjectLogApprovedBaseDrawings: TcxGridDBColumn;
    tvProjectLogSignContract: TcxGridDBColumn;
    tvProjectLogLoadLotsintoPCTToday: TcxGridDBColumn;
    tvProjectLogSpecifyOptionProgram: TcxGridDBColumn;
    tvProjectLogMerchandisingDrawings: TcxGridDBColumn;
    tvProjectLogSoldStageCompleteDate: TcxGridDBColumn;
    tvProjectLogSoldStageCompleteBy: TcxGridDBColumn;
    tvProjectLogLotsSpecificDrawings: TcxGridDBColumn;
    tvProjectLogModelFrameWalkArchitecturalUpdates: TcxGridDBColumn;
    tvProjectLogApprovedDrawings: TcxGridDBColumn;
    tvProjectLogApprovedPO: TcxGridDBColumn;
    tvProjectLogModelStageCompleteDate: TcxGridDBColumn;
    tvProjectLogModelStageCompleteBy: TcxGridDBColumn;
    tvProjectLogOptionProgramPricingNumbers: TcxGridDBColumn;
    tvProjectLogFinalDrawings: TcxGridDBColumn;
    tvProjectLogASCProgram: TcxGridDBColumn;
    tvProjectLogOptionProgramSelectors: TcxGridDBColumn;
    tvProjectLogCabFiles: TcxGridDBColumn;
    tvProjectLogHandoffMeetingtoBackEnd: TcxGridDBColumn;
    tvProjectLogFinalMercStageCompleteDate: TcxGridDBColumn;
    tvProjectLogFinalMercStageCompleteBy: TcxGridDBColumn;
    tvProjectLogLoadLotReleasesintoPCT: TcxGridDBColumn;
    tvProjectLogProjectFrameWalkArchitecturalUpdates: TcxGridDBColumn;
    tvProjectLogMerchandisingChanges: TcxGridDBColumn;
    tvProjectLogPhasePricingUpdates: TcxGridDBColumn;
    tvProjectLogDrawingRevisions: TcxGridDBColumn;
    tvProjectLogProjectStageCompleteDate: TcxGridDBColumn;
    tvProjectLogProjectStageCompleteBy: TcxGridDBColumn;
    GreenFolderComplete1: TMenuItem;
    InstallScorecardReport1: TMenuItem;
    MISCCharges1: TMenuItem;
    tvDeliveryStatus: TcxGridDBTableView;
    tvDeliveryStatusID: TcxGridDBColumn;
    tvDeliveryStatusJobNum: TcxGridDBColumn;
    tvDeliveryStatusPart: TcxGridDBColumn;
    tvDeliveryStatusContractor: TcxGridDBColumn;
    tvDeliveryStatusJob_Name: TcxGridDBColumn;
    tvDeliveryStatusOwner: TcxGridDBColumn;
    tvDeliveryStatusSales_Initial: TcxGridDBColumn;
    tvDeliveryStatusFinal_Field_Measure: TcxGridDBColumn;
    tvDeliveryStatusCommitted_Delivery_Date: TcxGridDBColumn;
    tvDeliveryStatusSite_Ready_Date: TcxGridDBColumn;
    tvDeliveryStatusShipped: TcxGridDBColumn;
    tvDeliveryStatuspd_Release: TcxGridDBColumn;
    tvDeliveryStatusRoleJobSuper: TcxGridDBColumn;
    tvDeliveryStatuspd_Plan: TcxGridDBColumn;
    tvDeliveryStatuspd_ApprovedSiteIssues: TcxGridDBColumn;
    tvDeliveryStatuspd_Comments: TcxGridDBColumn;
    tvDeliveryStatusJob_Location: TcxGridDBColumn;
    tvDeliveryStatusGreen_Folder_Completed: TcxGridDBColumn;
    tvDeliveryStatusFinalized_Sales: TcxGridDBColumn;
    tvDeliveryStatusFinalized_Sales_Amount: TcxGridDBColumn;
    tvDeliveryStatusLF_Size_Final: TcxGridDBColumn;
    tvDeliveryStatusPlanned_Install_Date: TcxGridDBColumn;
    tvDeliveryStatusMfg_Start: TcxGridDBColumn;
    tvDeliveryStatusScheduled_For_Measure: TcxGridDBColumn;
    tvDeliveryStatusLot_Num: TcxGridDBColumn;
    tvDeliveryStatuspd_DaysStartCommit: TcxGridDBColumn;
    tvDeliveryStatuspd_JobContact: TcxGridDBColumn;
    tvDeliveryStatuspd_pctPM: TcxGridDBColumn;
    tvDeliveryStatuspd_BuildSequence: TcxGridDBColumn;
    tvDeliveryStatuspd_SelectionsNeeded: TcxGridDBColumn;
    tvDeliveryStatuspd_ProposalSent: TcxGridDBColumn;
    tvDeliveryStatuspd_SelectionsStage: TcxGridDBColumn;
    tvDeliveryStatuspd_CustomerApproval: TcxGridDBColumn;
    tvDeliveryStatuspd_BuyerNotification: TcxGridDBColumn;
    tvDeliveryStatuspd_SelectionsAuth: TcxGridDBColumn;
    tvDeliveryStatuspd_DrawingsAuth: TcxGridDBColumn;
    tvDeliveryStatuspd_SelectorRev: TcxGridDBColumn;
    tvDeliveryStatuspd_PricingRev: TcxGridDBColumn;
    tvDeliveryStatuspd_DrawingsRev: TcxGridDBColumn;
    tvDeliveryStatusLinkToMeasure: TcxGridDBColumn;
    tvDeliveryStatusCommitted_Delivery_Qualifier: TcxGridDBColumn;
    tvDeliveryStatusPreSched_Notes: TcxGridDBColumn;
    tvDeliveryStatusRequest_New_CDD: TcxGridDBColumn;
    tvDeliveryStatusDaysBetween_CommitSite: TcxGridDBColumn;
    tvDeliveryStatusLot_Status: TcxGridDBColumn;
    tvDeliveryStatusCabinet_Delivery: TcxGridDBColumn;
    tvDeliveryStatuspd_POApproval: TcxGridDBColumn;
    tvDeliveryStatuspd_ApprovedSelSent: TcxGridDBColumn;
    tvDeliveryStatusRevisedCom_Delivery_Qualifier: TcxGridDBColumn;
    tvDeliveryStatusVersion: TcxGridDBColumn;
    tvDeliveryStatusBaseContractAmount: TcxGridDBColumn;
    tvDeliveryStatusHasStructuralOptions: TcxGridDBColumn;
    tvDeliveryStatusStructuralOptions: TcxGridDBColumn;
    tvDeliveryStatuspd_WeeksTillComm: TcxGridDBColumn;
    tvDeliveryStatusLastLoggedInBy: TcxGridDBColumn;
    tvDeliveryStatuspd_Scheduling_Comments: TcxGridDBColumn;
    tvDeliveryStatusServices: TcxGridDBColumn;
    tvDeliveryStatusElevation: TcxGridDBColumn;
    tvDeliveryStatusJobName: TcxGridDBColumn;
    tvDeliveryStatusStreet_Num: TcxGridDBColumn;
    tvDeliveryStatusStreetName: TcxGridDBColumn;
    tvDeliveryStatusSuitePOBox: TcxGridDBColumn;
    tvDeliveryStatusCity: TcxGridDBColumn;
    tvDeliveryStatusState: TcxGridDBColumn;
    tvDeliveryStatusZip: TcxGridDBColumn;
    tvDeliveryStatusJobFolderLink: TcxGridDBColumn;
    tvDeliveryStatusNextFollowUp: TcxGridDBColumn;
    tvDeliveryStatusApplianceStage: TcxGridDBColumn;
    tvDeliveryStatusCounterTopStage: TcxGridDBColumn;
    tvDeliveryStatusTileStage: TcxGridDBColumn;
    tvDeliveryStatusWoodStage: TcxGridDBColumn;
    tvDeliveryStatusCarpetStage: TcxGridDBColumn;
    tvDeliveryStatusWindowStage: TcxGridDBColumn;
    tvDeliveryStatusApplianceLotStatus: TcxGridDBColumn;
    tvDeliveryStatusCounterTopLotStatus: TcxGridDBColumn;
    tvDeliveryStatusTileLotStatus: TcxGridDBColumn;
    tvDeliveryStatusWoodLotStatus: TcxGridDBColumn;
    tvDeliveryStatusCarpetLotStatus: TcxGridDBColumn;
    tvDeliveryStatusWindowLotStatus: TcxGridDBColumn;
    tvDeliveryStatusLastComment: TcxGridDBColumn;
    tvDeliveryStatusApprovedSales: TcxGridDBColumn;
    tvDeliveryStatusContractorID: TcxGridDBColumn;
    tvDeliveryStatuspd_ConstructionReleaseBy: TcxGridDBColumn;
    tvDeliveryStatuspd_ConstructionReleaseDate: TcxGridDBColumn;
    tvDeliveryStatusFieldMeasureWeeks: TcxGridDBColumn;
    tvDeliveryStatusSelectionCutOffWeeks: TcxGridDBColumn;
    tvDeliveryStatusCalcScheduledFieldMeasure: TcxGridDBColumn;
    tvDeliveryStatusCalcScheduledSelectionCutOff: TcxGridDBColumn;
    tvDeliveryStatuspd_BuilderApproval: TcxGridDBColumn;
    tvDeliveryStatusProjectName: TcxGridDBColumn;
    tvDeliveryStatusWeekFromSelectionCutOff: TcxGridDBColumn;
    tvDeliveryStatuspd_ConstructionStatus: TcxGridDBColumn;
    tvDeliveryStatusLayout: TcxGridDBColumn;
    tvDeliveryStatusGarageLocation: TcxGridDBColumn;
    tvDeliveryStatusCabOptionsVersion: TcxGridDBColumn;
    tvDeliveryStatusAppSinkCTVersion: TcxGridDBColumn;
    tvDeliveryStatusTheRealSelectionStatus: TcxGridDBColumn;
    tvDeliveryStatusIgnoreSelectionHold: TcxGridDBColumn;
    tvDeliveryStatusDeliveryStage: TcxGridDBColumn;
    tvDeliveryStatusBuildingNumber: TcxGridDBColumn;
    tvDeliveryStatusWeeksFromPOCompleteCommittedDelivery: TcxGridDBColumn;
    tvDeliveryStatusWeeksFromGFCCommittedDelivery: TcxGridDBColumn;
    tvDeliveryStatusDaysBetweenSiteReadyCommitted: TcxGridDBColumn;
    tvDeliveryStatusPlanName: TcxGridDBColumn;
    tvDeliveryStatusUnitName: TcxGridDBColumn;
    tvDeliveryStatusStorageToCommit: TcxGridDBColumn;
    tvDeliveryStatusPlan: TcxGridDBColumn;
    tvDeliveryStatusWeeksFromCommitted: TcxGridDBColumn;
    tvDeliveryStatusWeeksFromSiteReady: TcxGridDBColumn;
    tvDeliveryStatusDaysBetweenCalcScheduledFieldMeasure: TcxGridDBColumn;
    tvDeliveryStatusLogInDate: TcxGridDBColumn;
    tvDeliveryStatusPCONumberStatus: TcxGridDBColumn;
    tvDeliveryStatusMarketingName: TcxGridDBColumn;
    tvDeliveryStatusPCOCompleteDate: TcxGridDBColumn;
    tvDeliveryStatusLateChangeStatus: TcxGridDBColumn;
    tvDeliveryStatusSelectionsComplete: TcxGridDBColumn;
    tvDeliveryStatusSelectionsReceived: TcxGridDBColumn;
    tvDeliveryStatusFieldMeasureBooks: TcxGridDBColumn;
    tvDeliveryStatusApprovedDrawings: TcxGridDBColumn;
    tvDeliveryStatusSelector: TcxGridDBColumn;
    tvDeliveryStatusBillingSheet: TcxGridDBColumn;
    tvDeliveryStatusMasterCabinetFile: TcxGridDBColumn;
    tvDeliveryStatusMasterContract: TcxGridDBColumn;
    tvDeliveryStatusAppliancePlumbingCounters: TcxGridDBColumn;
    tvDeliveryStatusDeliveryDayOfWeek: TcxGridDBColumn;
    tvDeliveryStatusVersionOld: TcxGridDBColumn;
    tvDeliveryStatusFinalVersionDate: TcxGridDBColumn;
    tvDeliveryStatusBuilderContractAmount: TcxGridDBColumn;
    tvDeliveryStatusContractAddendumID: TcxGridDBColumn;
    NameReferenceTable1: TMenuItem;
    ProjectContacts1: TMenuItem;
    tvPurchaseOrders: TcxGridDBTableView;
    tvPurchaseOrdersID: TcxGridDBColumn;
    tvPurchaseOrdersJobNum: TcxGridDBColumn;
    tvPurchaseOrdersPart: TcxGridDBColumn;
    tvPurchaseOrdersContractor: TcxGridDBColumn;
    tvPurchaseOrdersJob_Name: TcxGridDBColumn;
    tvPurchaseOrdersOwner: TcxGridDBColumn;
    tvPurchaseOrdersApproved_Sales: TcxGridDBColumn;
    tvPurchaseOrdersFinal_Field_Measure: TcxGridDBColumn;
    tvPurchaseOrdersCommitted_Delivery_Date: TcxGridDBColumn;
    tvPurchaseOrdersShipped: TcxGridDBColumn;
    tvPurchaseOrdersGreen_Folder_Completed: TcxGridDBColumn;
    tvPurchaseOrdersFinalized_Sales: TcxGridDBColumn;
    tvPurchaseOrdersFinalized_Sales_Amount: TcxGridDBColumn;
    tvPurchaseOrdersPlanned_Install_Date: TcxGridDBColumn;
    tvPurchaseOrdersMfg_Start: TcxGridDBColumn;
    tvPurchaseOrdersScheduled_For_Measure: TcxGridDBColumn;
    tvPurchaseOrdersLot_Num: TcxGridDBColumn;
    tvPurchaseOrderspd_pctPM: TcxGridDBColumn;
    tvPurchaseOrderspd_SelectionsNeeded: TcxGridDBColumn;
    tvPurchaseOrderspd_CustomerMeeting: TcxGridDBColumn;
    tvPurchaseOrderspd_ProposalSent: TcxGridDBColumn;
    tvPurchaseOrderspd_SelectionsStage: TcxGridDBColumn;
    tvPurchaseOrderspd_CustomerApproval: TcxGridDBColumn;
    tvPurchaseOrderspd_POApproval: TcxGridDBColumn;
    tvPurchaseOrderspd_BuyerNotification: TcxGridDBColumn;
    tvPurchaseOrderspd_SelectionsAuth: TcxGridDBColumn;
    tvPurchaseOrderspd_DrawingsAuth: TcxGridDBColumn;
    tvPurchaseOrderspd_ApprovedSelSent: TcxGridDBColumn;
    tvPurchaseOrderspd_SIApprovedSales: TcxGridDBColumn;
    tvPurchaseOrderspd_BuilderApproval: TcxGridDBColumn;
    tvPurchaseOrderspd_SIApprovedField: TcxGridDBColumn;
    tvPurchaseOrderspd_SalesPacketApproved: TcxGridDBColumn;
    tvPurchaseOrderspd_SentPODocs: TcxGridDBColumn;
    tvPurchaseOrderspd_PODueDate: TcxGridDBColumn;
    tvPurchaseOrdersSite_Issues_Sent: TcxGridDBColumn;
    tvPurchaseOrdersContract_Complete: TcxGridDBColumn;
    tvPurchaseOrderspd_POAmount: TcxGridDBColumn;
    tvPurchaseOrdersCommittedDeliveryWeek: TcxGridDBColumn;
    tvPurchaseOrderspd_PO_AR_Comments: TcxGridDBColumn;
    tvPurchaseOrderspd_NotifyCM: TcxGridDBColumn;
    tvPurchaseOrdersLinkToPDF: TcxGridDBColumn;
    tvPurchaseOrderspd_FieldManager: TcxGridDBColumn;
    tvPurchaseOrderspd_pctDES: TcxGridDBColumn;
    spUpdateLinkToPOPDF: TADOStoredProc;
    popProjectLogTT: TPopupMenu;
    ViewTaskTracking: TMenuItem;
    spUpdateProductionStages: TADOStoredProc;
    tvPurchaseOrdersTotal_Job_Finalized: TcxGridDBColumn;
    spProductionDaysBetween: TADOStoredProc;
    BidReport1: TMenuItem;
    JvCreateProcess1: TJvCreateProcess;
    tvPurchaseOrderspd_pctPA: TcxGridDBColumn;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    btnSep1: TToolButton;
    btnPrint: TPCTPrint;
    btnPrintPreView: TPCTPrintPreview;
    btnPrintSetUp: TPCTPageSetup;
    btnSep2: TToolButton;
    btnCollapse: TPCTCollapseAll;
    btnExpand: TPCTExpandAll;
    btnSep3: TToolButton;
    btnExport: TToolButton;
    tvPurchaseOrdersElevation: TcxGridDBColumn;
    tvPurchaseOrdersClosed_by_payment: TcxGridDBColumn;
    tvCustomers: TcxGridDBTableView;
    tvCustomersName: TcxGridDBColumn;
    tvCustomersOwner: TcxGridDBColumn;
    tvCustomersOffice_Location: TcxGridDBColumn;
    tvCustomersSales_Person: TcxGridDBColumn;
    tvCustomersNext_Follow_Up: TcxGridDBColumn;
    tvCustomersRanking: TcxGridDBColumn;
    tvCustomersLast_Years_Volume: TcxGridDBColumn;
    tvCustomersStatus: TcxGridDBColumn;
    tvCustomersDBColumn2014_Finalized_Sales: TcxGridDBColumn;
    tvCustomersLoggedInBy: TcxGridDBColumn;
    tvCustomersLogInDate: TcxGridDBColumn;
    tvCustomersLastChangedBy: TcxGridDBColumn;
    tvCustomersLastChangeDate: TcxGridDBColumn;
    tvCustomersNotesToAdmin: TcxGridDBColumn;
    tvCustomersLicenseNumber: TcxGridDBColumn;
    tvCustomersLead_Provider: TcxGridDBColumn;
    tvCustomersLead_Category: TcxGridDBColumn;
    tvCustomersLead_Source: TcxGridDBColumn;
    tvCustomersBilling_Terms: TcxGridDBColumn;
    tvCustomersStatusDetail: TcxGridDBColumn;
    tvCustomersID: TcxGridDBColumn;
    tvCustomersCustomer_Type: TcxGridDBColumn;
    tvCustomersJob_Site_Signs_Approved: TcxGridDBColumn;
    tvCustomersLast_12_Mo_Finalized_Sales: TcxGridDBColumn;
    tvCustomersLast_24_mo_Finalized_Sales: TcxGridDBColumn;
    tvCustomersActive_Bid_Amount: TcxGridDBColumn;
    tvCustomersActive_Sales_Amount: TcxGridDBColumn;
    tvCustomersLead_Type: TcxGridDBColumn;
    tvCustomersFirstFinalizedSalesDate: TcxGridDBColumn;
    tvCustomersTotalBidAmount: TcxGridDBColumn;
    tvCustomersTotalSalesAmount: TcxGridDBColumn;
    tvCustomersProject_Coord: TcxGridDBColumn;
    tvCustomersTotal_Finalized_Sales: TcxGridDBColumn;
    tvCustomersStatus_Note: TcxGridDBColumn;
    tvCustomersArea_Region: TcxGridDBColumn;
    tvCustomersStage_Last_Change_DT: TcxGridDBColumn;
    tvCustomersLastAssignedDate: TcxGridDBColumn;
    tvCustomersPriority: TcxGridDBColumn;
    tvCustomersPermit_Count: TcxGridDBColumn;
    tvCustomersPermit_Sum: TcxGridDBColumn;
    tvCustomersStreet_Number: TcxGridDBColumn;
    tvCustomersStreet_Name: TcxGridDBColumn;
    tvCustomersAddress2: TcxGridDBColumn;
    tvCustomersState: TcxGridDBColumn;
    tvCustomersZip: TcxGridDBColumn;
    tvCustomersPhone: TcxGridDBColumn;
    tvCustomersCurrent_Years_Volume: TcxGridDBColumn;
    tvCustomersDBColumn2013_Finalized_Sales: TcxGridDBColumn;
    tvCustomersDBColumn2012_Finalized_Sales: TcxGridDBColumn;
    tvCustomersDBColumn2011_Finalized_Sales: TcxGridDBColumn;
    tvCustomersDBColumn2010_Finalized_Sales: TcxGridDBColumn;
    tvCustomersDBColumn2009_Finalized_Sales: TcxGridDBColumn;
    tvCustomersDBColumn2008_Finalized_Sales: TcxGridDBColumn;
    tvCustomersDBColumn2007_Finalized_Sales: TcxGridDBColumn;
    tvCustomersDBColumn2006_Finalized_Sales: TcxGridDBColumn;
    tvCustomersDBColumn2005_Finalized_Sales: TcxGridDBColumn;
    tvCustomersDBColumn2004_Finalized_Sales: TcxGridDBColumn;
    tvCustomersRegion: TcxGridDBColumn;
    tvCustomersDBColumn2016_Finalized_Sales: TcxGridDBColumn;
    tvCustomersDBColumn2015_Finalized_Sales: TcxGridDBColumn;
    tvCustomersDBColumn2017_Finalized_Sales: TcxGridDBColumn;
    tvCustomersDBColumn2018_Finalized_Sales: TcxGridDBColumn;
    tvCustomersDBColumn2019_Finalized_Sales: TcxGridDBColumn;
    tvCustomersSales_Person_Last_Assigned: TcxGridDBColumn;
    tvCustomersBusinessProfile: TcxGridDBColumn;
    tvCustomersDBColumn2020_Finalized_Sales: TcxGridDBColumn;
    tvCustomersLast_Posted_Status: TcxGridDBColumn;
    tvCustomersLast_Posted_Stage: TcxGridDBColumn;
    tvCustomersLast_Edit_Date: TcxGridDBColumn;
    tvCustomersDBColumn2021_Finalized_Sales: TcxGridDBColumn;
    tvCustomersDBColumn2022_Finalized_Sales: TcxGridDBColumn;
    tvCustomersTotal_Lost_Bid: TcxGridDBColumn;
    tvCustomersLast_Status_Comment: TcxGridDBColumn;
    tvCustomersLast_Status_Date: TcxGridDBColumn;
    tvCustomersPrimary_Const_Type: TcxGridDBColumn;
    tvCustomersAreas: TcxGridDBColumn;
    tvCustomersProjectValues: TcxGridDBColumn;
    tvCustomersProjectsPerYear: TcxGridDBColumn;
    tvCustomersUsesDesigner: TcxGridDBColumn;
    tvCustomersCompanyFit: TcxGridDBColumn;
    tvCustomersBuyingProfile_Comments: TcxGridDBColumn;
    tvCustomersPrimaryContactID: TcxGridDBColumn;
    tvCustomersSubmit_Proposal_To: TcxGridDBColumn;
    tvCustomersPrevious_Cabinet_Suppliers: TcxGridDBColumn;
    tvCustomersYearsInBusiness: TcxGridDBColumn;
    tvCustomersShowroomVisit: TcxGridDBColumn;
    tvCustomersAvgCabCost: TcxGridDBColumn;
    tvCustomersUsesCabs: TcxGridDBColumn;
    tvCustomersUsesSelections: TcxGridDBColumn;
    tvCustomersUsesCounters: TcxGridDBColumn;
    tvCustomersUsesFlooring: TcxGridDBColumn;
    tvCustomersUsesAppliances: TcxGridDBColumn;
    tvCustomersUsesWindowCovers: TcxGridDBColumn;
    tvCustomersServiceComments: TcxGridDBColumn;
    tvCustomersPermitRanking1: TcxGridDBColumn;
    tvCustomersPermitRanking2: TcxGridDBColumn;
    tvCustomersPermitRanking3: TcxGridDBColumn;
    tvCustomersPermitRanking4: TcxGridDBColumn;
    tvCustomersPermitRankingTotal: TcxGridDBColumn;
    tvCustomersPDSTargetCustomer: TcxGridDBColumn;
    tvCustomersPrivateTourDate: TcxGridDBColumn;
    tvCustomersLastFollowupComment: TcxGridDBColumn;
    tvCustomersDBColumn2023_Finalized_Sales: TcxGridDBColumn;
    tvCustomersBusinessFolderLink: TcxGridDBColumn;
    tvCustomersDocsAvailable: TcxGridDBColumn;
    tvCustomersJobCount: TcxGridDBColumn;
    tvDesigners: TcxGridDBTableView;
    tvDesignersName: TcxGridDBColumn;
    tvDesignersOwner: TcxGridDBColumn;
    tvDesignersOffice_Location: TcxGridDBColumn;
    tvDesignersSales_Person: TcxGridDBColumn;
    tvDesignersNext_Follow_Up: TcxGridDBColumn;
    tvDesignersRanking: TcxGridDBColumn;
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
    qryCustomers: TADOQuery;
    dsCustomers: TDataSource;
    qryDesigners: TADOQuery;
    dsDesigners: TDataSource;
    qryArchitects: TADOQuery;
    dsArchitects: TDataSource;
    tvCustomersDBColumn2024_Finalized_Sales: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    qryProductionBidLog: TADODataSet;
    dsProductionBidLog: TDataSource;
    imgLstSortGlyphs: TcxImageList;
    pmPeriod: TPopupMenu;
    GroupThisColumnByDay1: TMenuItem;
    GroupThisColumnByWeek1: TMenuItem;
    GroupThisColumnByMonth1: TMenuItem;
    GroupByQuarter1: TMenuItem;
    GroupThisColumnByYear1: TMenuItem;
    qryContractorList: TADODataSet;
    qryProjectList: TADODataSet;
    dsContractorList: TDataSource;
    dsProjectList: TDataSource;
    tvCustomersOpenClosed: TcxGridDBColumn;
    datFinalizePriority: TADODataSet;
    dsFinalizePriority: TDataSource;
    qryDays: TADODataSet;
    datDeliveryStatus: TADODataSet;
    dsDeliveryStatus: TDataSource;
    popFinalTT: TPopupMenu;
    popCabTT: TPopupMenu;
    MenuItem4: TMenuItem;
    popSelectionTT: TPopupMenu;
    popPricingTT: TPopupMenu;
    MenuItem10: TMenuItem;
    popPOTT: TPopupMenu;
    MenuItem13: TMenuItem;
    N2: TMenuItem;
    ViewSalesIssues2: TMenuItem;
    dsPCTDesigner: TDataSource;
    BidFollowUp1: TMenuItem;
    Productlines1: TMenuItem;
    Include1: TMenuItem;
    Exclude1: TMenuItem;
    SalesReport1: TMenuItem;
    SalesOverviewReport1: TMenuItem;
    SalesActivityReport1: TMenuItem;
    ContractorFollowup1: TMenuItem;
    btnPostDelivery: TcxButton;
    gbDeliverySchedule: TGroupBox;
    Label5: TLabel;
    Label6: TLabel;
    btnResetDelivery: TcxButton;
    cbContractorDelivery: TcxLookupComboBox;
    cbProjectList: TcxLookupComboBox;
    gbMasterChangeLog: TGroupBox;
    Label7: TLabel;
    Label8: TLabel;
    edContact: TcxTextEdit;
    edComments: TcxTextEdit;
    pnlCopyButton: TPanel;
    btnCopySiteReadyDates: TButton;
    qryDoorOrderDate: TADODataSet;
    btnSep4: TToolButton;
    qryFieldManagersEntry: TADODataSet;
    dsFieldManagersEntry: TDataSource;
    qryFieldManagersList: TADODataSet;
    dsFieldManagersList: TDataSource;
    ProductionTaskTimeReport1: TMenuItem;
    qryGetExceptionCount: TADODataSet;
    ProductionTimeAuditReport1: TMenuItem;
    Projects1: TMenuItem;
    qryContractorContacts: TADODataSet;
    dsContractorContacts: TDataSource;
    qryAllContacts: TADODataSet;
    dsAllContacts: TDataSource;
    MasterChangeLogReport1: TMenuItem;
    Departments1: TMenuItem;
    asks1: TMenuItem;
    PMList1: TMenuItem;
    cmdFixDeliveryStatus: TADOCommand;
    ContractAmendments1: TMenuItem;
    N1: TMenuItem;
    qryConstructionStatus: TADODataSet;
    dsConstructionStatus: TDataSource;
    askTime1: TMenuItem;
    Modules1: TMenuItem;
    FieldMeasureRequired1: TMenuItem;
    datLotStatus: TADODataSet;
    dsLotStatus: TDataSource;
    askTime2: TMenuItem;
    tvMiscCharges: TcxGridDBTableView;
    qryMiscCharges: TADODataSet;
    dsMiscCharges: TDataSource;
    tvMiscChargesID: TcxGridDBColumn;
    tvMiscChargeswonum: TcxGridDBColumn;
    tvMiscChargeswoJobID: TcxGridDBColumn;
    tvMiscChargesJobNum: TcxGridDBColumn;
    tvMiscChargesPart: TcxGridDBColumn;
    tvMiscChargesContractorID: TcxGridDBColumn;
    tvMiscChargesContractor: TcxGridDBColumn;
    tvMiscChargesJob_Name: TcxGridDBColumn;
    tvMiscChargesJob_Location: TcxGridDBColumn;
    tvMiscChargesSales_Initial: TcxGridDBColumn;
    tvMiscChargeswologgedin: TcxGridDBColumn;
    tvMiscChargeswoFinalizedAmount: TcxGridDBColumn;
    tvMiscChargesMiscChargeBillMethod: TcxGridDBColumn;
    tvMiscChargeswoclass: TcxGridDBColumn;
    tvMiscChargesStage: TcxGridDBColumn;
    tvMiscChargeswoLinktoMiscCharges: TcxGridDBColumn;
    tvMiscChargeswoLinkToApproval: TcxGridDBColumn;
    tvMiscChargespd_LinkToBuilderPO: TcxGridDBColumn;
    tvMiscChargeswoInvoiceDate: TcxGridDBColumn;
    tvMiscChargeswoPaymentReceived: TcxGridDBColumn;
    tvMiscChargesFollowUpComments: TcxGridDBColumn;
    tvMiscChargesFollowUpDate: TcxGridDBColumn;
    qryFindWONum: TADODataSet;
    tvMiscChargesJobScoredLoggedDate: TcxGridDBColumn;
    SelectionHoldMoveDates1: TMenuItem;
    tvLotStatusLayout: TcxGridDBColumn;
    tvLotStatusGarageLocation: TcxGridDBColumn;
    tvLotStatusCabOptionsVersion: TcxGridDBColumn;
    tvLotStatusAppSinkCTVersion: TcxGridDBColumn;
    tvProjectLogpd_pctPM: TcxGridDBColumn;
    ProjectRevisionCategories1: TMenuItem;
    N3: TMenuItem;
    Clear1: TMenuItem;
    tvPurchaseOrdersProjectName: TcxGridDBColumn;
    qryPCTOrderProcess: TADODataSet;
    dsPCTOrderProcess: TDataSource;
    tvProjectLogBidMerchPM: TcxGridDBColumn;
    qryPCTDesigner: TADODataSet;
    tvLotStatusBuildingNumber: TcxGridDBColumn;
    tvPurchaseOrdersBuildingNumber: TcxGridDBColumn;
    tvLotStatusPlanName: TcxGridDBColumn;
    tvLotStatusUnitType: TcxGridDBColumn;
    tvLotStatusHasStructuralOptions: TcxGridDBColumn;
    tvLotStatusStructuralOptions: TcxGridDBColumn;
    PrintSchedules1: TMenuItem;
    tvMiscChargesMiscStage: TcxGridDBColumn;
    tvMiscChargesCustomerServiceStage: TcxGridDBColumn;
    tvMiscChargesLoggedInDate: TcxGridDBColumn;
    tvMiscChargeswoLinktoMiscChargesDate: TcxGridDBColumn;
    tvMiscChargeswoLinkToApprovalDate: TcxGridDBColumn;
    tvMiscChargespd_LinkToBuilderPODate: TcxGridDBColumn;
    tvMiscChargesStage_1_Complete_DT: TcxGridDBColumn;
    tvMiscChargeswoapptdate: TcxGridDBColumn;
    tvMiscChargeswoappt_completedate: TcxGridDBColumn;
    tvLotStatusProjectPlanName: TcxGridDBColumn;
    LotStatusReport1: TMenuItem;
    ProjectSetup1: TMenuItem;
    tvLotStatusVersion: TcxGridDBColumn;
    tvLotStatusBaseHouseAmount: TcxGridDBColumn;
    tvLotStatuspd_LinkToPDF: TcxGridDBColumn;
    tvLotStatusLFSIZE: TcxGridDBColumn;
    tvLotStatusSalesAmount: TcxGridDBColumn;
    tvLotStatusFinalizedSalesAmount: TcxGridDBColumn;
    tvLotStatuspdConstructionReleaseDate: TcxGridDBColumn;
    tvLotStatuspdBuildSequence: TcxGridDBColumn;
    tvLotStatuspdPricingRev: TcxGridDBColumn;
    pmLotStatus: TPopupMenu;
    MenuItem2: TMenuItem;
    MenuItem3: TMenuItem;
    ProductionLotsForecastReport1: TMenuItem;
    tvProjectLogArchitect: TcxGridDBColumn;
    tvProjectLogDesigner: TcxGridDBColumn;
    tvProjectLogOpenPCOs: TcxGridDBColumn;
    PCOs1: TMenuItem;
    tvProjectLogProjectID: TcxGridDBColumn;
    PCOCategories1: TMenuItem;
    tvLotStatusPCONumber: TcxGridDBColumn;
    PCOCategoryItemsTasks1: TMenuItem;
    LotPCO1: TMenuItem;
    LotPCO2: TMenuItem;
    popDelivery: TPopupMenu;
    LotPCO4: TMenuItem;
    tvLotStatusMarketingName: TcxGridDBColumn;
    tvProjectLogProjectName: TcxGridDBColumn;
    tvProjectLogMarketingName: TcxGridDBColumn;
    tvPurchaseOrdersMarketingName: TcxGridDBColumn;
    tvLotStatusSelectionsComplete: TcxGridDBColumn;
    tvLotStatusSelectionsReceived: TcxGridDBColumn;
    tvPurchaseOrdersSelectionsComplete: TcxGridDBColumn;
    tvPurchaseOrdersSelectionsReceived: TcxGridDBColumn;
    tvLotStatusLotStatus: TcxGridDBColumn;
    tvProjectLogloggedin: TcxGridDBColumn;
    tvProjectLogPCProjectType: TcxGridDBColumn;
    tvProjectLogDaysInStage: TcxGridDBColumn;
    tvLotStatusApprovedDrawings: TcxGridDBColumn;
    tvLotStatusSelector: TcxGridDBColumn;
    tvLotStatusBillingSheet: TcxGridDBColumn;
    tvLotStatusFieldMeasureBooks: TcxGridDBColumn;
    tvLotStatusMasterContract: TcxGridDBColumn;
    tvLotStatusAppliancePlumbingCounters: TcxGridDBColumn;
    tvLotStatusMasterCabinetFile: TcxGridDBColumn;
    tvLotStatusVersionOld: TcxGridDBColumn;
    tvLotStatuspd_POAmount: TcxGridDBColumn;
    tvLotStatusFinalizedSalesAmountGross: TcxGridDBColumn;
    tvPurchaseOrdersFinalVersionDate: TcxGridDBColumn;
    tvLotStatusFinalVersionDate: TcxGridDBColumn;
    tvLotStatusTotalContractAmount: TcxGridDBColumn;
    tvPurchaseOrdersTotalContractAmount: TcxGridDBColumn;
    tvLotStatusContractAddendumID: TcxGridDBColumn;
    ProductionSelectionsReport1: TMenuItem;
    WoodType1: TMenuItem;
    Finish1: TMenuItem;
    DoorStyles1: TMenuItem;
    WoodTypeFinishes1: TMenuItem;
    LateChangeInfo1: TMenuItem;
    ProductionOptionCategoryPriceReport1: TMenuItem;
    OptionsProgramLists1: TMenuItem;
    FinishesGroup1: TMenuItem;
    BuilderOptionPrograms1: TMenuItem;
    CompanyOptions1: TMenuItem;
    WoodTypeDoorStyles1: TMenuItem;
    HardwareSKUs1: TMenuItem;
    tvLotStatusLateChangeStatus: TcxGridDBColumn;
    pmExceptions: TPopupMenu;
    Refresh1: TMenuItem;
    LotStatus1: TMenuItem;
    SelectionsCompleteReport1: TMenuItem;
    qrySelections: TADODataSet;
    dsSelections: TDataSource;
    tvSelectionsProcessJobID: TcxGridDBColumn;
    tvSelectionsProcessJobNum: TcxGridDBColumn;
    tvSelectionsProcessPart: TcxGridDBColumn;
    tvSelectionsProcessShipped: TcxGridDBColumn;
    tvSelectionsProcessSelectionsStage: TcxGridDBColumn;
    tvSelectionsProcessProjectName: TcxGridDBColumn;
    tvSelectionsProcessOwner: TcxGridDBColumn;
    tvSelectionsProcessCustomerName: TcxGridDBColumn;
    tvSelectionsProcessPCTDesigner: TcxGridDBColumn;
    tvSelectionsProcessBuildingNumber: TcxGridDBColumn;
    tvSelectionsProcessLot_Num: TcxGridDBColumn;
    tvSelectionsProcessSpecHome: TcxGridDBColumn;
    tvSelectionsProcessPlan: TcxGridDBColumn;
    tvSelectionsProcessProjectPlanName: TcxGridDBColumn;
    tvSelectionsProcessArchitecturalLayout: TcxGridDBColumn;
    tvSelectionsProcessGarageLocation: TcxGridDBColumn;
    tvSelectionsProcessScheduledMeeting: TcxGridDBColumn;
    tvSelectionsProcessSelectionsStatus: TcxGridDBColumn;
    tvSelectionsProcessSiteReadyWeeks: TcxGridDBColumn;
    tvSelectionsProcessCommittedDeliveryWeek: TcxGridDBColumn;
    tvSelectionsProcessRevisionNumber: TcxGridDBColumn;
    tvSelectionsProcessRevisionStatus: TcxGridDBColumn;
    tvSelectionsProcessRevisionStatusDate: TcxGridDBColumn;
    tvSelectionsProcessCurrentAmount: TcxGridDBColumn;
    tvSelectionsProcessSelectionsStageDate: TcxGridDBColumn;
    tvSelectionsProcessNextFollowUp: TcxGridDBColumn;
    tvSelectionsProcessNextFollowUpComments: TcxGridDBColumn;
    ViewProposals1: TMenuItem;
    tvSelectionsProcesspd_CabinetUpgradeQuote: TcxGridDBColumn;
    tvSelectionsProcessStatus: TcxGridDBColumn;
    tvSelectionsProcessMeetingRequiredBox: TcxGridDBColumn;
    tvSelectionsProcessJob_Name: TcxGridDBColumn;
    tvSelectionsProcessContractor: TcxGridDBColumn;
    tvSelectionsProcessStreet_Num: TcxGridDBColumn;
    tvSelectionsProcessStreet_Name: TcxGridDBColumn;
    tvSelectionsProcessSuitePOBox: TcxGridDBColumn;
    tvSelectionsProcessJob_Location: TcxGridDBColumn;
    tvSelectionsProcessState: TcxGridDBColumn;
    tvSelectionsProcessZip: TcxGridDBColumn;
    tvSelectionsProcessMarketingName: TcxGridDBColumn;
    tvSelectionsProcessOrderProcessingPM: TcxGridDBColumn;
    tvSelectionsProcesspd_Release: TcxGridDBColumn;
    tvSelectionsProcessPCONumberStatus: TcxGridDBColumn;
    tvSelectionsProcessElevation: TcxGridDBColumn;
    tvSelectionsProcessUnitType: TcxGridDBColumn;
    tvSelectionsProcessBuildSequence: TcxGridDBColumn;
    tvSelectionsProcesspd_Specs: TcxGridDBColumn;
    tvSelectionsProcesspd_ConstructionReleaseDate: TcxGridDBColumn;
    tvSelectionsProcesspd_ConstructionReleaseBy: TcxGridDBColumn;
    tvSelectionsProcessFinalized_Sales: TcxGridDBColumn;
    tvSelectionsProcessSite_Ready_Date: TcxGridDBColumn;
    tvSelectionsProcessMfg_Start: TcxGridDBColumn;
    tvSelectionsProcessCommitted_Delivery_Date: TcxGridDBColumn;
    tvSelectionsProcesspd_BuyerNotification: TcxGridDBColumn;
    tvSelectionsProcesspd_CustomerMeeting: TcxGridDBColumn;
    tvSelectionsProcessCabinetUpgradeProposal: TcxGridDBColumn;
    tvSelectionsProcesspd_ProposalSent: TcxGridDBColumn;
    tvSelectionsProcessContractorSelectionsCutOff: TcxGridDBColumn;
    tvSelectionsProcessCabinetUpgradeSold: TcxGridDBColumn;
    tvSelectionsProcessBetweenMeetingSelections: TcxGridDBColumn;
    tvSelectionsProcessSelectionSigned: TcxGridDBColumn;
    tvSelectionsProcessBetweenSelectionsDrawings: TcxGridDBColumn;
    tvSelectionsProcessDrawingsSigned: TcxGridDBColumn;
    tvSelectionsProcessBetweenProposalDocs: TcxGridDBColumn;
    tvSelectionsProcessDocSentBuilder: TcxGridDBColumn;
    tvSelectionsProcessSalesPacketPM: TcxGridDBColumn;
    tvSelectionsProcessSalesPacketApproved: TcxGridDBColumn;
    tvSelectionsProcessSentPO: TcxGridDBColumn;
    tvSelectionsProcessSelectionsReceived: TcxGridDBColumn;
    tvSelectionsProcessSelectionsComplete: TcxGridDBColumn;
    tvSelectionsProcessAllSelectionsCompleteDate: TcxGridDBColumn;
    tvSelectionsProcessAllSelectionsCompleteBy: TcxGridDBColumn;
    tvSelectionsProcessPOPostedComplete: TcxGridDBColumn;
    tvSelectionsProcessNotes: TcxGridDBColumn;
    tvSelectionsProcessJobFolderLink: TcxGridDBColumn;
    tvSelectionsProcessLateChangeStatus: TcxGridDBColumn;
    tvSelectionsProcessloggedin: TcxGridDBColumn;
    tvSelectionsProcessSalesReleaseDate: TcxGridDBColumn;
    tvSelectionsProcesspd_CustomerApproval: TcxGridDBColumn;
    tvSelectionsProcesspd_SalesPacketApproved: TcxGridDBColumn;
    tvSelectionsProcesspd_POApproval: TcxGridDBColumn;
    tvSelectionsProcessLateChangeRequestDate: TcxGridDBColumn;
    tvSelectionsProcessLateChangeCompleteDate: TcxGridDBColumn;
    tvSelectionsProcessDaySinceSelectionsCutOff: TcxGridDBColumn;
    tvSelectionsProcessPlanID: TcxGridDBColumn;
    ViewOptionsProgram1: TMenuItem;
    qryHasPricing: TADODataSet;
    tvSelectionsProcessOptionsPricingID: TcxGridDBColumn;
    tvSelectionsProcessProjectID: TcxGridDBColumn;
    tvLotStatusManagedSelfManaged: TcxGridDBColumn;
    tvSelectionsProcessTotalContractAmount: TcxGridDBColumn;
    tvSelectionsProcessPOAmount: TcxGridDBColumn;
    tvSelectionsProcessFinalized_Sales_Amount_Gross: TcxGridDBColumn;
    tvSelectionsProcessVersionNumber: TcxGridDBColumn;
    OptionsProgram1: TMenuItem;
    tvSelectionsProcessGreenFolderCompleted: TcxGridDBColumn;
    tvSelectionsProcessFinalFieldMeasure: TcxGridDBColumn;
    tvSelectionsProcessPlanOverallStatus: TcxGridDBColumn;
    qryPCOStatus: TADODataSet;
    qryPCOs: TADODataSet;
    dsPCOs: TDataSource;
    tvLotStatusPlanOverallStatus: TcxGridDBColumn;
    tvDeliveryStatusPlanOverallStatus: TcxGridDBColumn;
    SelectionsStages1: TMenuItem;
    ClosingReportStatus1: TMenuItem;
    tvSelectionsProcessClosingReportStatus: TcxGridDBColumn;
    tvSelectionsProcessClosingReportNotes: TcxGridDBColumn;
    tvSelectionsProcessClosingReportDate: TcxGridDBColumn;
    SiteIssuesReport1: TMenuItem;
    ProductionCustomerName1: TMenuItem;
    tvSelectionsProcesspd_ContractedDate: TcxGridDBColumn;
    tvSelectionsProcesspd_COE: TcxGridDBColumn;
    tvSelectionsProcessCustomerCutOff: TcxGridDBColumn;
    tvSelectionsProcessDaysCustomerCutOff: TcxGridDBColumn;
    SIteConcerns1: TMenuItem;
    SiteConcernsSummaryReport1: TMenuItem;
    SalesIssuesSummaryReport1: TMenuItem;
    pmRooms: TPopupMenu;
    Rooms1: TMenuItem;
    ProjectProcessImprovement1: TMenuItem;
    tvLotStatusFinalized: TcxGridDBColumn;
    tvLotStatusSelectionsProcessingStage: TcxGridDBColumn;
    tvLotStatusSPLastComment: TcxGridDBColumn;
    tvLotStatusSPNextFollowUp: TcxGridDBColumn;
    tvSelectionsProcessDaysFromBuyerNotification: TcxGridDBColumn;
    tvProjectLogJobsAssignedCount: TcxGridDBColumn;
    tvProjectLogJobsNotShippedCount: TcxGridDBColumn;
    ArchitecturalandDesignerPlansReport1: TMenuItem;
    qryJobAuditCount: TADODataSet;
    qryUserIDtoPM: TADODataSet;
    gbGridView: TGroupBox;
    cbPCOView: TcxComboBox;
    cbLotStatus: TcxComboBox;
    cbSelectionsView: TcxComboBox;
    btnJobAdd: TcxButton;
    btnExceptions: TcxButton;
    btnJobAudits: TcxButton;
    btnTaskSchedule: TcxButton;
    btnSchedulingView: TcxButton;
    btnRequestforAction: TcxButton;
    btnTimeTracking: TcxButton;
    LateChangesReport1: TMenuItem;
    ProductionSalesIssueDetailReport1: TMenuItem;
    PCOChangelogReport1: TMenuItem;
    btnPCOs: TcxButton;
    btnUnAssignedErrors: TcxButton;
    qryUnassignedErrorsCount: TADODataSet;
    tvDeliveryStatusProjectedReleaseDate: TcxGridDBColumn;
    tvDeliveryStatusPCONumber: TcxGridDBColumn;
    tvFinalizePriorityPCONumber: TcxGridDBColumn;
    tvSelectionsProcessPCONumber: TcxGridDBColumn;
    qryProjectSetupStage: TADODataSet;
    dsProjectSetupStage: TDataSource;
    cbProjectSetupView: TcxComboBox;
    tvProjectViewStage: TcxGridDBTableView;
    qryProjectSetupProject: TADODataSet;
    dsProjectSetupProject: TDataSource;
    tvProjectViewProject: TcxGridDBTableView;
    tvProjectViewStageProjectID: TcxGridDBColumn;
    tvProjectViewStagePCOID: TcxGridDBColumn;
    tvProjectViewStageBuilderName: TcxGridDBColumn;
    tvProjectViewStageProjectName: TcxGridDBColumn;
    tvProjectViewStagePCONumber: TcxGridDBColumn;
    tvProjectViewStageCurrentPCO: TcxGridDBColumn;
    tvProjectViewStageLotsAssigned: TcxGridDBColumn;
    tvProjectViewStageLotsShipped: TcxGridDBColumn;
    tvProjectViewStageLotsActive: TcxGridDBColumn;
    tvProjectViewStagePCOComments: TcxGridDBColumn;
    tvProjectViewStageNextFollowUpDate: TcxGridDBColumn;
    tvProjectViewStageContractAddendumVersionStatus: TcxGridDBColumn;
    tvProjectViewStageOptionsPricingVersionStatus: TcxGridDBColumn;
    tvProjectViewStageApprovedDrawingsVersionStatus: TcxGridDBColumn;
    tvProjectViewStageMerchandisingDrawingsVersionStatus: TcxGridDBColumn;
    tvProjectViewStageAPCSpecificationsVersionStatus: TcxGridDBColumn;
    tvProjectViewStageBuyerOptionsVersionStatus: TcxGridDBColumn;
    tvProjectViewStageMasterCabinetFileVersionStatus: TcxGridDBColumn;
    tvProjectViewStageMasterContractVersionStatus: TcxGridDBColumn;
    tvProjectViewStageFieldMeasureBooksVersionStatus: TcxGridDBColumn;
    tvProjectViewStageStage: TcxGridDBColumn;
    stylesCateories: TcxStyleRepository;
    styApproved: TcxStyle;
    styRequested: TcxStyle;
    styComplete: TcxStyle;
    tvProjectViewProjectProjectID: TcxGridDBColumn;
    tvProjectViewProjectPCOID: TcxGridDBColumn;
    tvProjectViewProjectJobNum: TcxGridDBColumn;
    tvProjectViewProjectBuilderName: TcxGridDBColumn;
    tvProjectViewProjectProjectName: TcxGridDBColumn;
    tvProjectViewProjectPCONumber: TcxGridDBColumn;
    tvProjectViewProjectCurrentPCO: TcxGridDBColumn;
    tvProjectViewProjectLotsAssigned: TcxGridDBColumn;
    tvProjectViewProjectLotsShipped: TcxGridDBColumn;
    tvProjectViewProjectLotsActive: TcxGridDBColumn;
    tvProjectViewProjectPCOComments: TcxGridDBColumn;
    tvProjectViewProjectNextFollowUpDate: TcxGridDBColumn;
    tvProjectViewProjectContractAddendumVersionStatus: TcxGridDBColumn;
    tvProjectViewProjectOptionsPricingVersionStatus: TcxGridDBColumn;
    tvProjectViewProjectApprovedDrawingsVersionStatus: TcxGridDBColumn;
    tvProjectViewProjectMerchandisingDrawingsVersionStatus: TcxGridDBColumn;
    tvProjectViewProjectAPCSpecificationsVersionStatus: TcxGridDBColumn;
    tvProjectViewProjectBuyerOptionsVersionStatus: TcxGridDBColumn;
    tvProjectViewProjectMasterCabinetFileVersionStatus: TcxGridDBColumn;
    tvProjectViewProjectMasterContractVersionStatus: TcxGridDBColumn;
    tvProjectViewProjectFieldMeasureBooksVersionStatus: TcxGridDBColumn;
    tvProjectViewProjectStage: TcxGridDBColumn;
    ProductionProposalReport1: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    pmProjectSetupStage: TPopupMenu;
    pmProjectSetupProject: TPopupMenu;
    PCO2: TMenuItem;
    tvProjectLogProjectCompleteDate: TcxGridDBColumn;
    tvProjectLogApprovedSales: TcxGridDBColumn;
    tvProjectLogBidSentDate: TcxGridDBColumn;
    tvFinalizePriorityDaysInFinalizedStage: TcxGridDBColumn;
    tvDeliveryStatusDaysInDeliveryStage: TcxGridDBColumn;
    tvSelectionsProcessDaysInSelectionsStage: TcxGridDBColumn;
    tvLotStatusDaysInLotStatus: TcxGridDBColumn;
    tvProjectViewProjectProposalComments: TcxGridDBColumn;
    tvProjectViewStageProposalComments: TcxGridDBColumn;
    qryMasterCabinetFiles: TADODataSet;
    dsMasterCabinetFiles: TDataSource;
    tvMasterCabinetFiles: TcxGridDBTableView;
    tvMasterCabinetFilesID: TcxGridDBColumn;
    tvMasterCabinetFilesProjectName: TcxGridDBColumn;
    tvMasterCabinetFilesCurrentPCO: TcxGridDBColumn;
    tvMasterCabinetFilesNoOfPlans: TcxGridDBColumn;
    tvMasterCabinetFilesComments: TcxGridDBColumn;
    tvMasterCabinetFilesOverallStatus: TcxGridDBColumn;
    tvMasterCabinetFilesBaseDrawingsStatus: TcxGridDBColumn;
    tvMasterCabinetFilesMerchandisingDrawingsStatus: TcxGridDBColumn;
    tvMasterCabinetFilesReverseDrawingsStatus: TcxGridDBColumn;
    tvMasterCabinetFilesCompleteDate: TcxGridDBColumn;
    tvMasterCabinetFilesProjectID: TcxGridDBColumn;
    tvMasterCabinetFilesBuilderName: TcxGridDBColumn;
    tvMasterCabinetFilesVersionOverallStatus: TcxGridDBColumn;
    tvMasterCabinetFilesPCONumber: TcxGridDBColumn;
    tvMasterCabinetFilesDescription: TcxGridDBColumn;
    ProjectComments1: TMenuItem;
    tvProjectViewProjectJobID: TcxGridDBColumn;
    tvProjectViewStageJobID: TcxGridDBColumn;
    ProjectComments2: TMenuItem;
    tvMasterCabinetFilesLotsAssigned: TcxGridDBColumn;
    tvMasterCabinetFilesLotsShipped: TcxGridDBColumn;
    tvMasterCabinetFilesLotsActive: TcxGridDBColumn;
    tvMasterCabinetFilesPCOID: TcxGridDBColumn;
    ProjectTypes1: TMenuItem;
    UpgradesProgram1: TMenuItem;
    tvProjectLogCurrentBidAmount: TcxGridDBColumn;
    tvProjectLogCurrentBidLF: TcxGridDBColumn;
    tvProjectLogCurrentBidPricePerLF: TcxGridDBColumn;
    tvProjectLogOfferred: TcxGridDBColumn;
    tvProjectLogProjectType: TcxGridDBColumn;
    tvProjectLogEstimatedProjectValue: TcxGridDBColumn;
    tvProjectLogFoundationStartDate: TcxGridDBColumn;
    tvProjectLogUpgradesProgram: TcxGridDBColumn;
    ProjectDetails1: TMenuItem;
    LotProcessingInformation1: TMenuItem;
    tvMasterCabinetFilesCurrentVersion: TcxGridDBColumn;
    btnMasterFileEdits: TcxButton;
    ProductionCloseRatioReport1: TMenuItem;
    MasterCabinetFileEditReport1: TMenuItem;
    qryEditsCount: TADODataSet;
    MerchandizingOpportunities1: TMenuItem;
    BiddingReports1: TMenuItem;
    SalesReports1: TMenuItem;
    ProcessingReports1: TMenuItem;
    ProjectSetupReports1: TMenuItem;
    OutsideServicesReport1: TMenuItem;
    imetrackingReports1: TMenuItem;
    ProjectDesignStandardsReport1: TMenuItem;
    ProjectChangeOrderReport1: TMenuItem;
    BalanceLoadJobs1: TMenuItem;
    BuilderBillingProfiles1: TMenuItem;
    tvCompetitors: TcxGridDBTableView;
    qryCompetitors: TADODataSet;
    dsCompetitors: TDataSource;
    tvCompetitorsID: TcxGridDBColumn;
    tvCompetitorsCompanyName: TcxGridDBColumn;
    tvCompetitorsPlantLocations: TcxGridDBColumn;
    tvCompetitorsWebSiteURL: TcxGridDBColumn;
    tvCompetitorsYearlyRevenue: TcxGridDBColumn;
    tvCompetitorsNumberOfEmployees: TcxGridDBColumn;
    tvCompetitorsPlantSquareFootage: TcxGridDBColumn;
    tvCompetitorsMakeDistributeCabinets: TcxGridDBColumn;
    tvCompetitorsPriceComparison: TcxGridDBColumn;
    tvCompetitorsQualityComparison: TcxGridDBColumn;
    tvCompetitorsOtherBids: TcxGridDBColumn;
    tvProjectLogBidRevision: TcxGridDBColumn;
    tvProjectLogbidresultdate: TcxGridDBColumn;
    tvProjectLogClosed_By: TcxGridDBColumn;
    tvProjectLogClosedReason: TcxGridDBColumn;
    tvProjectLogAwardedTo: TcxGridDBColumn;
    ProposalChangeOrderStatus1: TMenuItem;
    tvMiscChargesProjectName: TcxGridDBColumn;
    tvMiscChargesDaysInStage: TcxGridDBColumn;
    tvMiscChargesOwner: TcxGridDBColumn;
    OptionTakeRateReport1: TMenuItem;
    BuilderMarginAmountReport1: TMenuItem;
    btnPOQtys: TcxButton;
    qryQtysNeeded: TADODataSet;
    tvProjectLogSalesProbability: TcxGridDBColumn;
    qryGetLateTaskCount: TADODataSet;
    tvSelectionsProcessCheckReceived: TcxGridDBColumn;
    tvMiscChargeswoCreatedBy: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxTabControl1Change(Sender: TObject);
    procedure gvProdDeliveryWIP_Mfg_Total_WIPGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure btnExportClick(Sender: TObject);
    procedure FilterData;
    procedure btnResetFilterClick(Sender: TObject);
    procedure cbContractor1PropertiesEditValueChanged(Sender: TObject);
    procedure cbOwner1PropertiesEditValueChanged(Sender: TObject);
    procedure btnResetDeliveryClick(Sender: TObject);
    procedure UpdateDates;
    procedure btnContactsClick(Sender: TObject);
    procedure GetVariables;
    procedure cbOwnerPropertiesCloseUp(Sender: TObject);
    procedure cbContractor1PropertiesCloseUp(Sender: TObject);
    procedure cbOwner1PropertiesCloseUp(Sender: TObject);
    procedure tvSelectionsProcessDblClick(Sender: TObject);
    procedure UpdateStages;
    procedure tvFinalizePriorityEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FinalizedSalesReport1Click(Sender: TObject);
    procedure RetailSales1Click(Sender: TObject);
    procedure GetNames;
    procedure tvProjectLogDblClick(Sender: TObject);
    procedure GreenFolderComplete1Click(Sender: TObject);
    procedure InstallScorecardReport1Click(Sender: TObject);
    procedure StartGridLoadTime;
    procedure EndGridLoadTime;
    procedure tvProjectLogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure MISCCharges1Click(Sender: TObject);
    procedure btnBuyerNotClick(Sender: TObject);
    procedure tvDeliveryStatusEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvDeliveryStatusEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure tvDeliveryStatusRequest_New_CDDGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvDeliveryStatusCabinet_DeliveryGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvDeliveryStatusCommitted_Delivery_DateGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure NameReferenceTable1Click(Sender: TObject);
    procedure ProjectContacts1Click(Sender: TObject);
    procedure tvPurchaseOrdersDblClick(Sender: TObject);
    procedure tvPurchaseOrdersEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPurchaseOrdersLinkToPDFGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure tvFinalizePrioritypd_PreEngPropertiesInitPopup(Sender: TObject);
    procedure btnUpdateDatesClick(Sender: TObject);
    procedure tvDeliveryStatusCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvDeliveryStatusInitEditValue(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var AValue: Variant);
    procedure ViewTaskTrackingClick(Sender: TObject);
    procedure btnReconcileClick(Sender: TObject);
    procedure btnCopySiteReadyDatesClick(Sender: TObject);
    procedure tvDeliveryStatusGetCellHeight(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      ACellViewInfo: TcxGridTableDataCellViewInfo; var AHeight: Integer);
    procedure btnPostDeliveryClick(Sender: TObject);
    procedure tvPurchaseOrdersLinkToPDFHeaderClick(Sender: TObject);
    procedure tvFinalizePriorityMfg_StartStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvFinalizePrioritySite_Ready_DateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvProjectLognextfollowupdateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvDeliveryStatusSite_Ready_DateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvDeliveryStatusRequest_New_CDDStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvPurchaseOrderspd_POApprovalStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvPurchaseOrderspd_NotifyCMStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure BidReport1Click(Sender: TObject);
    procedure GetLatestAppVersion(sSentAppName: String);
    procedure ExecuteApp(sAppName, sPath: String);
    procedure tvDeliveryStatusRequest_New_CDDPropertiesGetDayState(
      Sender: TObject; ADate: TDateTime; AState: TCustomDrawState; AFont: TFont;
      var ABackgroundColor: TColor);
    procedure tvDeliveryStatusRevisedCom_Delivery_QualifierStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvCustomersActive_Bid_AmountGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvCustomersNext_Follow_UpStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvDesignersCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvDesignersDblClick(Sender: TObject);
    procedure tvDesignersNext_Follow_UpStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvCustomersEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvCustomersCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvCustomersDblClick(Sender: TObject);
    procedure tvFinalizePriorityJobFolderLinkGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvFinalizePriorityMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure GroupThisColumnByDay1Click(Sender: TObject);
    procedure GroupThisColumnByWeek1Click(Sender: TObject);
    procedure GroupThisColumnByMonth1Click(Sender: TObject);
    procedure GroupByQuarter1Click(Sender: TObject);
    procedure GroupThisColumnByYear1Click(Sender: TObject);
    procedure btnResetGridClick(Sender: TObject);
    procedure tvCustomersCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure cbContractorDeliveryPropertiesCloseUp(Sender: TObject);
    procedure cbContractorDeliveryPropertiesEditValueChanged(Sender: TObject);
    procedure cbOwnerDeliveryPropertiesEditValueChanged(Sender: TObject);
    procedure tvCustomersPermitRanking1GetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvDeliveryStatusCommitted_Delivery_DateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvFinalizePrioritySite_Issues_SentStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure btnTimeTrackingClick(Sender: TObject);
    procedure MenuItem13Click(Sender: TObject);
    procedure ViewSalesIssues2Click(Sender: TObject);
    procedure tvSelectionsProcessMouseDown(Sender: TObject;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure tvPurchaseOrdersMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure tvSelectionsProcesspd_pctDESPropertiesInitPopup(Sender: TObject);
    procedure tvSelectionsProcesspd_pctDESPropertiesCloseUp(Sender: TObject);
    procedure btnJobAddClick(Sender: TObject);
    procedure BidFollowUp1Click(Sender: TObject);
    procedure Include1Click(Sender: TObject);
    procedure Exclude1Click(Sender: TObject);
    procedure SalesReport1Click(Sender: TObject);
    procedure SalesOverviewReport1Click(Sender: TObject);
    procedure SalesActivityReport1Click(Sender: TObject);
    procedure ContractorFollowup1Click(Sender: TObject);
    procedure ProductionTaskTimeReport1Click(Sender: TObject);
    procedure btnExceptionsClick(Sender: TObject);
    procedure ProductionTimeAuditReport1Click(Sender: TObject);
    procedure Projects1Click(Sender: TObject);
    procedure tvFinalizePriorityRoleJobSuperPropertiesCloseUp(Sender: TObject);
    procedure tvFinalizePriorityRoleJobSuperPropertiesInitPopup(
      Sender: TObject);
    procedure tvDeliveryStatusRoleJobSuperPropertiesCloseUp(Sender: TObject);
    procedure tvDeliveryStatusRoleJobSuperPropertiesInitPopup(Sender: TObject);
    procedure MasterChangeLogReport1Click(Sender: TObject);
    procedure cbContractorDeliveryPropertiesChange(Sender: TObject);
    procedure btnRefreshGridClick(Sender: TObject);
    procedure tvDeliveryStatusFinal_Field_MeasureStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvDeliveryStatusFinalized_SalesStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvDeliveryStatuspd_BuilderApprovalStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure Departments1Click(Sender: TObject);
    procedure asks1Click(Sender: TObject);
    procedure tvDeliveryStatusWeekFromSelectionCutOffGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvDeliveryStatuspd_POApprovalStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvDeliveryStatusWeekFromSelectionCutOffStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvDeliveryStatusWeekFromSelectionCutOffGetFilterValues(
      Sender: TcxCustomGridTableItem; AValueList: TcxDataFilterValueList);
    procedure PMList1Click(Sender: TObject);
    procedure ContractAmendments1Click(Sender: TObject);
    procedure askTime1Click(Sender: TObject);
    procedure FieldMeasureRequired1Click(Sender: TObject);
    procedure tvFinalizePriorityDblClick(Sender: TObject);
    procedure tvLotStatusEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvLotStatuspd_PreEngPropertiesInitPopup(Sender: TObject);
    procedure tvLotStatusMfg_StartStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvLotStatusSite_Ready_DateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvLotStatusJobFolderLinkGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvLotStatusSite_Issues_SentStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvLotStatusRoleJobSuperPropertiesCloseUp(Sender: TObject);
    procedure tvLotStatusRoleJobSuperPropertiesInitPopup(
      Sender: TObject);
    procedure tvLotStatusDblClick(Sender: TObject);
    procedure askTime2Click(Sender: TObject);
    procedure tvMiscChargesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvMiscChargesDblClick(Sender: TObject);
    procedure SelectionHoldMoveDates1Click(Sender: TObject);
    procedure tvDeliveryStatusSelectionStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvDeliveryStatusDaysBetweenSiteReadyCommittedStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvProjectLogMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure ProjectRevisionCategories1Click(Sender: TObject);
    procedure tvCustomersDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvCustomersCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure tvCustomersMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure Clear1Click(Sender: TObject);
    procedure tvProjectLogCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure tvLotStatusCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure tvFinalizePriorityCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure tvDeliveryStatusCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure tvSelectionsProcessCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure tvCustomerPricingCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure tvPurchaseOrdersCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure tvMiscChargesCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure tvLotStatuspd_pctPMPropertiesInitPopup(Sender: TObject);
    procedure tvLotStatuspd_pctPMPropertiesCloseUp(Sender: TObject);
    procedure tvLotStatusHasStructuralOptionsStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure PrintSchedules1Click(Sender: TObject);
    procedure tvMiscChargeswoLinktoMiscChargesGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure btnRequestforActionClick(Sender: TObject);
    procedure LotStatusReport1Click(Sender: TObject);
    procedure ProjectSetup1Click(Sender: TObject);
    procedure tvLotStatuspd_LinkToPDFGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure MenuItem2Click(Sender: TObject);
    procedure MenuItem3Click(Sender: TObject);
    procedure ProductionLotsForecastReport1Click(Sender: TObject);
    procedure PCOs1Click(Sender: TObject);
    procedure popProjectLogTTPopup(Sender: TObject);
    procedure PCOCategories1Click(Sender: TObject);
    procedure btnTaskScheduleClick(Sender: TObject);
    procedure PCOCategoryItemsTasks1Click(Sender: TObject);
    procedure LotPCO1Click(Sender: TObject);
    procedure LotPCO2Click(Sender: TObject);
    procedure LotPCO4Click(Sender: TObject);
    procedure tvDeliveryStatusMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure tvDeliveryStatusPCONumberStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvFinalizePriorityLateChangeStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure pmLotStatusPopup(Sender: TObject);
    procedure popFinalTTPopup(Sender: TObject);
    procedure popDeliveryPopup(Sender: TObject);
    procedure ProductionSelectionsReport1Click(Sender: TObject);
    procedure WoodType1Click(Sender: TObject);
    procedure Finish1Click(Sender: TObject);
    procedure DoorStyles1Click(Sender: TObject);
    procedure WoodTypeFinishes1Click(Sender: TObject);
    procedure LateChangeInfo1Click(Sender: TObject);
    procedure ProductionOptionCategoryPriceReport1Click(Sender: TObject);
    procedure FinishesGroup1Click(Sender: TObject);
    procedure BuilderOptionPrograms1Click(Sender: TObject);
    procedure CompanyOptions1Click(Sender: TObject);
    procedure WoodTypeDoorStyles1Click(Sender: TObject);
    procedure HardwareSKUs1Click(Sender: TObject);
    procedure Refresh1Click(Sender: TObject);
    procedure LotStatus1Click(Sender: TObject);
    procedure SelectionsCompleteReport1Click(Sender: TObject);
    procedure tvSelectionsProcessEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvSelectionsProcessNextFollowUpStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvSelectionsProcessRevisionStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure ViewProposals1Click(Sender: TObject);
    procedure tvSelectionsProcessSelectionsStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvFinalizePrioritySelectionStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvFinalizePrioritypd_LinkToPDFGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure btnSchedulingViewClick(Sender: TObject);
    procedure cbSelectionsViewPropertiesChange(Sender: TObject);
    procedure ViewOptionsProgram1Click(Sender: TObject);
    procedure popSelectionTTPopup(Sender: TObject);
    procedure OptionsProgram1Click(Sender: TObject);
    procedure tvSelectionsProcessPlanOverallStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvLotStatusPCONumberStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvSelectionsProcessPCONumberStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure SelectionsStages1Click(Sender: TObject);
    procedure ClosingReportStatus1Click(Sender: TObject);
    procedure SiteIssuesReport1Click(Sender: TObject);
    procedure ProductionCustomerName1Click(Sender: TObject);
    procedure SIteConcerns1Click(Sender: TObject);
    procedure SiteConcernsSummaryReport1Click(Sender: TObject);
    procedure SalesIssuesSummaryReport1Click(Sender: TObject);
    procedure Rooms1Click(Sender: TObject);
    procedure ProjectProcessImprovement1Click(Sender: TObject);
    procedure tvSelectionsProcessCustomerCutOffStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvLotStatusSPNextFollowUpStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure ArchitecturalandDesignerPlansReport1Click(Sender: TObject);
    procedure btnJobAuditsClick(Sender: TObject);
    procedure cbLotStatusPropertiesChange(Sender: TObject);
    procedure LateChangesReport1Click(Sender: TObject);
    procedure ProductionSalesIssueDetailReport1Click(Sender: TObject);
    procedure PCOChangelogReport1Click(Sender: TObject);
    procedure btnPCOsClick(Sender: TObject);
    procedure btnUnAssignedErrorsClick(Sender: TObject);
    procedure cbProjectSetupViewPropertiesChange(Sender: TObject);
    procedure tvProjectViewStageEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvProjectViewStageCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvProjectViewStageMasterContractVersionStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvProjectViewStageFieldMeasureBooksVersionStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvProjectViewProjectContractAddendumVersionStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvProjectViewProjectApprovedDrawingsVersionStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvProjectViewProjectMerchandisingDrawingsVersionStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvProjectViewProjectAPCSpecificationsVersionStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvProjectViewProjectBuyerOptionsVersionStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvProjectViewProjectMasterCabinetFileVersionStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvProjectViewProjectMasterContractVersionStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvProjectViewProjectFieldMeasureBooksVersionStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure ProductionProposalReport1Click(Sender: TObject);
    procedure tvProjectViewProjectOptionsPricingVersionStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvProjectViewStageContractAddendumVersionStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvProjectViewStageApprovedDrawingsVersionStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvProjectViewStageMerchandisingDrawingsVersionStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvProjectViewStageAPCSpecificationsVersionStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvProjectViewStageBuyerOptionsVersionStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvProjectViewStageMasterCabinetFileVersionStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvProjectViewStageOptionsPricingVersionStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure N5Click(Sender: TObject);
    procedure PCO2Click(Sender: TObject);
    procedure tvProjectViewStageDblClick(Sender: TObject);
    procedure tvProjectViewProjectDblClick(Sender: TObject);
    procedure tvSelectionsProcessContractorSelectionsCutOffStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvMasterCabinetFilesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvMasterCabinetFilesOverallStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvMasterCabinetFilesDblClick(Sender: TObject);
    procedure ProjectComments1Click(Sender: TObject);
    procedure ProjectComments2Click(Sender: TObject);
    procedure ProjectTypes1Click(Sender: TObject);
    procedure UpgradesProgram1Click(Sender: TObject);
    procedure ProjectDetails1Click(Sender: TObject);
    procedure LotProcessingInformation1Click(Sender: TObject);
    procedure btnMasterFileEditsClick(Sender: TObject);
    procedure ProductionCloseRatioReport1Click(Sender: TObject);
    procedure MasterCabinetFileEditReport1Click(Sender: TObject);
    procedure MerchandizingOpportunities1Click(Sender: TObject);
    procedure ProjectDesignStandardsReport1Click(Sender: TObject);
    procedure ProjectChangeOrderReport1Click(Sender: TObject);
    procedure BalanceLoadJobs1Click(Sender: TObject);
    procedure BuilderBillingProfiles1Click(Sender: TObject);
    procedure tvCompetitorsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvCompetitorsCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure ProposalChangeOrderStatus1Click(Sender: TObject);
    procedure OptionTakeRateReport1Click(Sender: TObject);
    procedure BuilderMarginAmountReport1Click(Sender: TObject);
    procedure btnPOQtysClick(Sender: TObject);
    procedure tvDeliveryStatuspd_WeeksTillCommGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvMiscChargesStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
  private
    { Private declarations }
    FWorkOrderPrinter: String;
    FBarCodePrinter: String;
    FSchedulingView: Boolean;
    procedure LaunchReports(const sFile: string);
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    function GetDateQuarterValue(ADate: TDateTime): String;
    function Days(const aDate: TDateTime): integer;
    procedure FinalIncludePL;
    procedure FinalExcludePL;
    procedure DeliveryIncludePL;
    procedure DeliveryExcludePL;
    procedure ShowLotStatusColumns;
    procedure SelectionsDefaultView;
    procedure SelectionsMeetingView;
    procedure SelectionsTrumarkView;
    function HasPricing(const aProjectID: integer): boolean;
    function GetStatusColor(const aDescription: String): integer;
    procedure GetJobAuditCount(const aUserID, aAuditType: String);
    procedure GetExceptionsCount;
    procedure GetUnassignedErrors;
    procedure ShowProjectSetup;
    function GetProjectJobID(const aProjectID: integer): integer;
    function ExtractFloatValue(const S: string; out Value: Double): Boolean;
    procedure GetEditsCount;
    procedure GetPOQtysNeededCount;
    procedure GetLateTaskCount;
  public
    { Public declarations }
    sJobID, sJobNum, sPart, sJobNumFull, sReady, sStart, sDelivery, sInstall : String;
    sSelComp, sPOComp, sSignedDraw, sSentFM, sFinalFM, sSelNeeded, sProject : String;
    sContractor, sServices : String;
    HitColumn: Integer;
    bDown : Boolean;
    sContractor0, sOwner0, sContractor1, sOwner1, sNeeded, sContractor2 : String;
    sOwner2, sJobSuper, sDelStat : String;
    sSignedDrawY, sSignedDrawO, sSignedDrawR, sPOCompY, sPOCompO : Integer;
    sPOCompR, sSelCompY, sSelCompO, sSelCompR : Integer;
    s10, s11, s12, s13, s14, s15, s16, s20, s21, s22, s23, s24, s25, s26, s30, s31, s32, s33, s34, s35, s36, s40, s41, s42, s43, s44, s45, s46,
    s50, s51, s52, s53, s54, s55, s56, s60, s61, s62, s63, s64, s65, s66, s10v, s11v, s12v, s13v, s14v, s15v, s16v, s20v, s21v, s22v, s23v, s24v, s25v, s26v,
    s30v, s31v, s32v, s33v, s34v, s35v, s36v, s40v, s41v, s42v, s43v, s44v, s45v, s46v, s50v, s51v, s52v, s53v, s54v, s55v, s56v, s60v, s61v, s62v, s63v, s64v, s65v, s66v : String;
    StartTime: TDateTime;
    TotalTime, iTabindex: integer;
    bAdmin, bDeliveryStatusDown : Boolean;
  end;

var
  frmProdSchedule: TfrmProdSchedule;
  LOCAL_APP_FOLDER:   String;
  SHARED_APP_FOLDER:  String;
  SHARED_ROOT_FOLDER: String;

const
  // grouping constants
  cGroupByWeek    = 1;
  cGroupByMonth   = 2;
  cGroupByQuarter = 3;
  cGroupByYear    = 4;

  {$region 'SQL Delivery and Finalize'}
  SQLDelvFinal =
		'SELECT PSV.* '+
		'	,(SELECT COUNT(*) FROM Calendar WHERE CalendarDays BETWEEN ISNULL(PSV.Green_Folder_Completed,GETDATE()) AND PSV.Committed_Delivery_Original) AS DaysBetweenGFCandOriCDD '+
		'	,CASE WHEN AJ.ApplianceStage IS NULL THEN ''No bid'' ELSE AJ.ApplianceStage END AS ApplianceStage '+
		'	,AJ.ApplianceLotStatus '+
		'	,CASE WHEN CTJ.CounterTopStage IS NULL THEN ''No bid'' ELSE CTJ.CounterTopStage END AS CounterTopStage '+
		'	,CTJ.CounterTopLotStatus '+
		'	,CASE WHEN TJ.TileStage IS NULL THEN ''No bid'' ELSE TJ.TileStage END AS TileStage '+
		'	,TJ.TileLotStatus '+
		'	,CASE WHEN WDJ.WoodStage IS NULL THEN ''No bid'' ELSE WDJ.WoodStage END AS WoodStage '+
		'	,WDJ.WoodLotStatus '+
		'	,CASE WHEN CJ.CarpetStage IS NULL THEN ''No bid'' ELSE CJ.CarpetStage END AS CarpetStage '+
		'	,CJ.CarpetLotStatus '+
		'	,CASE WHEN WJ.WindowStage IS NULL THEN ''No bid'' ELSE WJ.WindowStage END AS WindowStage '+
		'	,WJ.WindowLotStatus '+
		'	,TASK.PMTaskHours '+
		'	,TASK.SMTaskHours '+
		'	,TASK.TotalTaskHours '+
		'	,DATEDIFF(dd,PSV.Site_Ready_Date,PSV.Committed_Delivery_Date) AS DaysBetweenSiteReadyCommitted '+
		'	,(SELECT '+
		'	  CASE WHEN DATEDIFF(DAY, GETDATE(), PSV.Committed_Delivery_Date) >= 0 '+
		'	        THEN FLOOR(DATEDIFF(DAY, GETDATE(), PSV.Committed_Delivery_Date) / 7.0) '+
		'	  ELSE CEILING(DATEDIFF(DAY, GETDATE(), PSV.Committed_Delivery_Date) / 7.0) '+
		'	  END AS weeks '+
		'	  ) AS WeeksFromCommitted '+
		'	,(SELECT '+
		'	  CASE WHEN DATEDIFF(DAY, GETDATE(), PSV.Site_Ready_Date) >= 0 '+
		'	        THEN FLOOR(DATEDIFF(DAY, GETDATE(), PSV.Site_Ready_Date) / 7.0) '+
		'	  ELSE CEILING(DATEDIFF(DAY, GETDATE(), PSV.Site_Ready_Date) / 7.0) '+
		'	  END AS weeks '+
		'	  ) AS WeeksFromSiteReady '+
    ' ,CASE '+
    '    WHEN PD.ArchitecturalLayout = ''Standard'' THEN StandardGarageLocation '+
    '    WHEN PD.ArchitecturalLayout = ''Reverse'' THEN ReverseGarageLocation '+
    '  END AS GarageLocation '+
		'	,PD.UnitType '+
		'	,PD.CabOptionsVersion '+
		'	,PD.AppSinkCTVersion '+
		'	,PD.IgnoreSelectionHold '+
		'	,PD.BuildingNumber '+
		'	,PD.SelectionsReceived '+
		'	,PD.SelectionsComplete '+
		'	,V.FinalVersionDate '+
		'	,V.FinalVersionBy '+
		'	,PRD.* '+
		'	,CASE '+
		'		WHEN PSV.Shipped IS NOT NULL THEN ''6 - Shipped'' '+
		'		WHEN PSV.Finalized_Sales IS NOT NULL THEN ''5 - Manufacturing'' '+
		'		WHEN PSV.Green_Folder_Completed IS NOT NULL THEN ''4 - Green Folder Complete'' '+
		'		WHEN PSV.pd_POApproval IS NOT NULL AND PSV.Final_Field_Measure IS NOT NULL THEN ''3 - Order Processing'' '+
		'		WHEN PSV.pd_ConstructionReleaseDate IS NOT NULL THEN ''2 - Released'' '+
		'		WHEN PSV.pd_ConstructionReleaseDate IS NULL THEN ''1 - Unreleased'' '+
		'	 ELSE ''No Stage'' END AS Stage '+
    ' ,CASE WHEN PD.IgnoreSelectionHold = 1 '+
    '      AND PSV.pd_POApproval IS NULL THEN ''Ignore Selection Hold'' ELSE CASE WHEN PSV.pd_SelectionHold = ''Complete'' THEN PSV.pd_SelectionHold WHEN PSV.Shipped IS NULL '+
    '          AND PSV.pd_POApproval IS NULL '+
    '          AND PSV.Committed_Delivery_Date < DATEADD(ww, P.SelectionHoldWeeks, GETDATE()) '+
    '          AND PSV.PART = '''' THEN ''Selection Hold'' END '+
    '  END AS SelectionStatusNew '+
		'	,CASE  '+
    '		WHEN ISNULL(LCD.OrderProcessing,0) = 1 AND ISNULL(LCD.OrderProcessingComplete,0) = 0 THEN ''0 - Changes Needed'' '+
		'		WHEN PSV.Shipped IS NOT NULL THEN ''5 - Delivered'' '+
		'		WHEN PSV.Final_Field_Measure IS NOT NULL THEN ''4 - Scheduled for Delivery'' '+
		'		WHEN PSV.Final_Field_Measure IS NULL AND PSV.Committed_Delivery_Date <= (DATEADD(wk,PSV.FieldMeasureEndRange, GETDATE())) THEN ''3 - Scheduled for Measure'' '+
		'		WHEN PSV.pd_ConstructionReleaseDate IS NOT NULL THEN ''2 - Released'' '+
		'		WHEN PD.ProjectedReleaseDate IS NOT NULL AND PSV.pd_ConstructionReleaseDate IS NULL THEN ''1.1 - Projected Release'' '+
		'		WHEN PSV.pd_ConstructionReleaseDate IS NULL THEN ''1 - Unreleased'' '+
		'	ELSE ''No Stage'' END AS DeliveryStage '+
    '  ,CASE '+
    '    WHEN PSV.Shipped IS NOT NULL THEN DATEDIFF(dd, PSV.Shipped, GETDATE()) '+
    '    WHEN PSV.Final_Field_Measure IS NOT NULL THEN  DATEDIFF(dd,PSV.Final_Field_Measure , GETDATE()) '+
    '    WHEN PSV.Final_Field_Measure IS NULL AND PSV.Committed_Delivery_Date <= (DATEADD(wk,PSV.FieldMeasureEndRange, GETDATE())) THEN  DATEDIFF(dd, PSV.Committed_Delivery_Date, GETDATE()) '+
    '    WHEN PSV.pd_ConstructionReleaseDate IS NOT NULL THEN  DATEDIFF(dd, PSV.pd_ConstructionReleaseDate, GETDATE()) '+
    '    WHEN PD.ProjectedReleaseDate IS NOT NULL AND PSV.pd_ConstructionReleaseDate IS NULL THEN DATEDIFF(dd, PD.ProjectedReleaseDate, GETDATE()) '+
    '    WHEN PSV.pd_ConstructionReleaseDate IS NULL THEN DATEDIFF(dd, PSV.LogInDate, GETDATE()) '+
    '  END AS DaysInDeliveryStage '+
		'	,CASE  '+
		'		WHEN ISNULL(LCD.OrderProcessing,0) = 1 AND ISNULL(LCD.OrderProcessingComplete,0) = 0 THEN ''0 - Changes Needed'' '+
		'		WHEN PSV.Shipped IS NOT NULL THEN ''7 - Shipped'' '+
		'		WHEN PSV.Finalized_Sales IS NOT NULL THEN ''6 - Manufacturing'' '+
		'		WHEN PSV.Green_Folder_Completed IS NOT NULL THEN ''5 - Green Folder Complete'' '+
    '   WHEN PSV.Final_Field_Measure IS NOT NULL AND PD.SelectionsComplete IS NOT NULL THEN ''4 - Order Processing'' '+
		'		WHEN PSV.Final_Field_Measure IS NULL AND PD.SelectionsComplete IS NOT NULL THEN ''3 - Selections Complete'' '+
		'		WHEN PSV.pd_ConstructionReleaseDate IS NOT NULL THEN ''2 - Released'' '+
		'		WHEN PSV.pd_ConstructionReleaseDate IS NULL THEN ''1 - Unreleased'' '+
		'	ELSE ''No Stage'' END AS FinalizedStage '+
		'	,CASE '+
		'	  WHEN PSV.Shipped IS NOT NULL THEN DATEDIFF(dd, PSV.Shipped, GETDATE()) '+
		'	  WHEN PSV.Finalized_Sales IS NOT NULL THEN DATEDIFF(dd, PSV.Finalized_Sales, GETDATE()) '+
		'	  WHEN PSV.Green_Folder_Completed IS NOT NULL THEN DATEDIFF(dd, PD.SelectionsComplete, GETDATE()) '+
		'	  WHEN PSV.Final_Field_Measure IS NOT NULL AND PD.SelectionsComplete IS NOT NULL THEN DATEDIFF(dd, PD.SelectionsComplete, GETDATE()) '+
		'	  WHEN PSV.Final_Field_Measure IS NULL AND PD.SelectionsComplete IS NOT NULL THEN DATEDIFF(dd, PD.SelectionsComplete, GETDATE()) '+
		'	  WHEN PSV.pd_ConstructionReleaseDate IS NOT NULL THEN DATEDIFF(dd, PSV.pd_ConstructionReleaseDate, GETDATE()) '+
		'	 END AS DaysInFinalizedStage '+
		'	,PSV.pd_POApproval '+
		'	,(SELECT '+
		'	  CASE WHEN DATEDIFF(DAY, PSV.pd_POApproval, PSV.Committed_Delivery_Date) >= 0 '+
		'	        THEN FLOOR(DATEDIFF(DAY, PSV.pd_POApproval, PSV.Committed_Delivery_Date) / 7.0) '+
		'	  ELSE CEILING(DATEDIFF(DAY, PSV.pd_POApproval, PSV.Committed_Delivery_Date) / 7.0) '+
		'	  END AS weeks '+
		'	  ) AS WeeksFromPOCompleteCommittedDelivery '+
		'	,(SELECT '+
		'	  CASE WHEN DATEDIFF(DAY, PSV.Green_Folder_Completed, PSV.Committed_Delivery_Date) >= 0 '+
		'	        THEN FLOOR(DATEDIFF(DAY, PSV.Green_Folder_Completed, PSV.Committed_Delivery_Date) / 7.0) '+
		'	  ELSE CEILING(DATEDIFF(DAY, PSV.Green_Folder_Completed, PSV.Committed_Delivery_Date) / 7.0) '+
		'	  END AS weeks '+
		'	  ) AS WeeksFromGFCCommittedDelivery '+
		'	,PD.HasStructuralOptions '+
		'	,PD.StructuralOptions '+
		'	,PSV.pd_DaysStartCommit - 7 AS StorageToCommit '+
		'	,PP.[Plan] '+
		'	,PP.PlanName AS ProjectPlanName '+
		'	,CASE WHEN PSV.Scheduled_For_Measure < PSV.CalcScheduledFieldMeasure THEN  '+
		'	 (SELECT COUNT(ID) FROM Calendar WHERE OfficeWorkdays = ''workday'' AND CalendarDays BETWEEN PSV.Scheduled_For_Measure AND PSV.CalcScheduledFieldMeasure) * -1 '+
		'	 ELSE '+
		'	 (SELECT COUNT(ID) FROM Calendar WHERE OfficeWorkdays = ''workday'' AND CalendarDays BETWEEN PSV.CalcScheduledFieldMeasure AND PSV.Scheduled_For_Measure)  '+
		'	 END AS DaysBetweenCalcScheduledFieldMeasure '+
		'	,PD.PlanID '+
		'	,PCO.PCONumber '+
    ' ,CAST(PCO.PCONumber AS VARCHAR(10))+''-''+ISNULL(SD.Description,'''') AS PCONumberStatus '+
		'	,PCO.CompleteDate AS PCOCompleteDate '+
		'	,CASE  '+
		'		WHEN PD.LateChangeRequestDate IS NOT NULL AND PD.LateChangeCompleteDate IS NULL THEN ''Changes Needed'' '+
		'		WHEN PD.LateChangeCompleteDate IS NOT NULL THEN ''Complete'' '+
		'		ELSE NULL '+
		'	 END AS LateChangeStatus '+
		'	,SH.FieldMeasureBooks AS FieldMeasureBooksRevision '+
		'	,SH.ApprovedDrawings AS ApprovedDrawingsVersion '+
		'	,SH.Selector AS SelectorRevision '+
		'	,SH.BillingSheet AS BillingSheetRevision '+
		'	,SH.MasterCabinetFile AS MasterCabinetFileVersion '+
		'	,SH.MasterContract AS MasterContractRevision '+
		'	,SH.AppliancePlumbingCounters AS AppliancePlumbingCountersRevision '+
		'	,SH.ContractAddendum AS [Version] '+
		'	,SH.ContractAddendumID '+
		'	,DATENAME(weekday, PSV.Committed_Delivery_Date) AS DeliveryDayOfWeek '+
		'	,PD.ArchitecturalLayout '+
		'	,PPA.BaseHouseAmount '+
		'	,TUA.OCIPAmount '+
		'	,TUA.BuilderCost '+
		'	,TUA.BuilderContractAmount '+
		'	,PD.LateChangeRequestDate '+
		'	,PD.LateChangeRequestBy '+
		'	,PD.LateChangeComments '+
		'	,PD.LateChangeCompleteDate '+
		'	,PD.LateChangeCompleteBy '+
		'	,PD.LateChangeCompleteComments '+
		'	,PD.ActionTakenDate '+
		'	,PD.ActionTakenBy '+
		'	,PD.ActionTakenComments '+
		'	,LCC.Description AS LateChangeCategory '+
    ' ,CASE '+
    '    WHEN ISNULL(LCD.SelectionsProcessing,0) = 1 AND ISNULL(LCD.SelectionsProcessingComplete,0) = 0 THEN (SELECT Description FROM [dbo].[SelectionsStage] WHERE ID = 1) '+
    '    WHEN PSV.Shipped IS NOT NULL THEN (SELECT Description FROM [dbo].[SelectionsStage] WHERE ID = 12) '+
    '    WHEN PSV.Finalized_Sales IS NOT NULL THEN (SELECT Description FROM [dbo].[SelectionsStage] WHERE ID = 11) '+
    '    WHEN PSV.Green_Folder_Completed IS NOT NULL THEN (SELECT Description FROM [dbo].[SelectionsStage] WHERE ID = 10) '+
    '    WHEN PSV.Final_Field_Measure IS NOT NULL AND pd_POApproval IS NOT NULL THEN (SELECT Description FROM [dbo].[SelectionsStage] WHERE ID = 9) '+
    '    WHEN PSV.pd_POApproval IS NOT NULL THEN (SELECT Description FROM [dbo].[SelectionsStage] WHERE ID = 8) '+
    '    WHEN PD.SelectionsReceived IS NOT NULL THEN (SELECT Description FROM [dbo].[SelectionsStage] WHERE ID = 13) '+
    '    WHEN PSV.pd_CustomerApproval IS NOT NULL THEN (SELECT Description FROM [dbo].[SelectionsStage] WHERE ID = 7) '+
    '    WHEN PSV.pd_SelectionsAuth IS NOT NULL THEN (SELECT Description FROM [dbo].[SelectionsStage] WHERE ID = 6) '+
    '    WHEN PSV.pd_ProposalSent IS NOT NULL THEN (SELECT Description FROM [dbo].[SelectionsStage] WHERE ID = 5) '+
    '    WHEN PSV.pd_BuyerNotification IS NOT NULL THEN (SELECT Description FROM [dbo].[SelectionsStage] WHERE ID = 4) '+
    '    WHEN PSV.pd_ConstructionReleaseDate IS NOT NULL THEN (SELECT Description FROM [dbo].[SelectionsStage] WHERE ID = 3) '+
    '   ELSE (SELECT Description FROM [dbo].[SelectionsStage] WHERE ID = 2) '+
    '  END SelectionsStage '+
    '	,PPS.Description AS PlanOverallStatus '+
    '	,PD.NoSiteIssuesDate '+
    '	,PD.NoSiteIssuesBy '+
    '	,PD.SiteConcernsApprovedDate '+
    '	,PD.SiteConcernsApprovedBy '+
    '	,CASE WHEN PSV.Site_Issues_Sent IS NOT NULL THEN PSV.Site_Issues_Sent ELSE PD.NoSiteIssuesDate END AS SiteConcernsComplete '+
    '	,CASE '+
    '	  WHEN PSV.Finalized_Sales IS NOT NULL THEN Finalized_Sales_Amount '+
    '	  WHEN PSV.pd_POApproval IS NOT NULL THEN pd_POAmount '+
    '	  ELSE PSV.Target_Finalized_Amount '+
    '	 END AS Finalized '+
    '	,PD.ProjectedReleaseDate '+
    ' ,PSV.pd_Release '+
    ' ,PD.BuildingNumber '+
		'FROM Prod_Schedule_View PSV '+
		'	LEFT OUTER JOIN PCProductionData PD ON PD.JobID = PSV.ID '+
		'	LEFT OUTER JOIN PCProjectData PRD ON PRD.JobID = PSV.ID '+
		'	LEFT OUTER JOIN ProjectPlans PP ON PP.ID = PD.PlanID '+
		'	LEFT OUTER JOIN ProductProjects P ON P.ID = PSV.ProjectID '+
		'	LEFT OUTER JOIN PCOs PCO ON PCO.ID = PD.PCOID '+
		'	LEFT OUTER JOIN (SELECT P.ID, P.JobID, S.ApplianceStage, H.Description AS ApplianceLotStatus FROM Appliance_Jobs P INNER JOIN vApplianceStage S ON S.ID = P.ID LEFT OUTER JOIN SpecHome H ON H.ID = P.SpecHomeID) AJ ON AJ.JobID = PSV.ID '+
		'	LEFT OUTER JOIN (SELECT P.ID, P.JobID, S.CounterTopStage, H.Description AS CounterTopLotStatus  FROM CounterTop_Jobs P INNER JOIN vCounterTopStage S ON S.ID = P.ID LEFT OUTER JOIN SpecHome H ON H.ID = P.SpecHomeID) CTJ ON CTJ.JobID = PSV.ID '+
		'	LEFT OUTER JOIN (SELECT P.ID, P.JobID, S.TileStage, H.Description AS TileLotStatus  FROM Tile_Jobs P INNER JOIN vTileStage S ON S.ID = P.ID LEFT OUTER JOIN SpecHome H ON H.ID = P.SpecHomeID) TJ ON TJ.JobID = PSV.ID '+
		'	LEFT OUTER JOIN (SELECT P.ID, P.JobID, S.WoodStage, H.Description AS WoodLotStatus  FROM Wood_Jobs P INNER JOIN vWoodStage S ON S.ID = P.ID LEFT OUTER JOIN SpecHome H ON H.ID = P.SpecHomeID) WDJ ON WDJ.JobID = PSV.ID '+
		'	LEFT OUTER JOIN (SELECT P.ID, P.JobID, S.CarpetStage, H.Description AS CarpetLotStatus  FROM Carpet_Jobs P INNER JOIN vCarpetStage S ON S.ID = P.ID LEFT OUTER JOIN SpecHome H ON H.ID = P.SpecHomeID) CJ ON CJ.JobID = PSV.ID '+
		'	LEFT OUTER JOIN (SELECT P.ID, P.JobID, S.WindowStage, H.Description AS WindowLotStatus  FROM Window_Jobs P INNER JOIN vWindowStage S ON S.ID = P.ID LEFT OUTER JOIN SpecHome H ON H.ID = P.SpecHomeID) WJ ON WJ.JobID = PSV.ID '+
		'	LEFT OUTER JOIN '+
		'	(SELECT CASE WHEN TIM.JobID = 0 THEN TIM.ProjectID ELSE TIM.JobID END AS JobID '+
		'			,SUM(CASE WHEN TAS.DepartmentID = 1 THEN TIM.TimeOnTask END) AS PMTaskHours '+
		'			,SUM(CASE WHEN TAS.DepartmentID = 2 THEN TIM.TimeOnTask END) AS SMTaskHours '+
		'			,SUM(TIM.TimeOnTask) AS TotalTaskHours '+
		'		 FROM TimeTracking TIM '+
		'			INNER JOIN TimeTasks TAS ON TAS.ID = TIM.TaskID '+
		'		 GROUP BY CASE WHEN TIM.JobID = 0 THEN TIM.ProjectID ELSE JobID END) TASK ON CASE WHEN TASK.JobID = 0 THEN PSV.ProjectID ELSE TASK.JobID END = PSV.ID '+
		'	LEFT OUTER JOIN dbo.PCOProjectStakeHolders SH ON SH.ProjectID = PSV.ProjectID AND SH.PCOID = PD.PCOID  '+
		'	LEFT OUTER JOIN ProjectPlansContractAddendum PPA ON PPA.ProjectID = PSV.ProjectID AND PPA.PlanID = PD.PlanID AND PPA.ContractAddendumID = SH.ContractAddendumID '+
		'	LEFT OUTER JOIN LateChangeCategories LCC ON LCC.ID = PD.LateChangeCategoryID '+
		'	LEFT OUTER JOIN CompanyOptions.dbo.LotSelectionVersions V ON V.JobID = PSV.ID AND V.FinalVersionDate IS NOT NULL '+
    '	LEFT OUTER JOIN CompanyOptions.dbo.vTotals TUA ON TUA.JobID = PSV.ID AND TUA.VersionID = V.ID '+
    ' LEFT OUTER JOIN ProjectPlanOverallStatus OV ON OV.ProjectID = PSV.ProjectID AND OV.PCOID = PD.PCOID AND OV.PlanID = PD.PlanID '+
    ' LEFT OUTER JOIN PCOProjectStatus PPS ON PPS.ID = OV.PCOStatusID ' +
    '	LEFT OUTER JOIN mpcs.dbo.LateChangesByDepartment LCD ON LCD.JobID = PSV.ID '+
    '	LEFT OUTER JOIN ProjectPlanOverallStatus S ON S.ProjectID = PSV.ProjectID AND S.PCOID = PD.PCOID AND S.PlanID = PP.ID '+
    '	LEFT OUTER JOIN PCOProjectStatus SD ON SD.ID = S.PCOStatusID ';
   // 'WHERE NOT(PSV.Shipped IS NOT NULL AND P.CompleteDate IS NOT NULL) ';
  {$endregion}

  {$region 'SQL Delivery and Finalize with Product Lines'}
  SQLDelvFinalwithPL =
    'SELECT PSV.* '+
    '  ,(SELECT COUNT(*) FROM Calendar WHERE CalendarDays BETWEEN ISNULL(PSV.Green_Folder_Completed,GETDATE()) AND PSV.Committed_Delivery_Original) AS DaysBetweenGFCandOriCDD '+
    '  ,CASE WHEN AJ.ApplianceStage IS NULL THEN ''No bid'' ELSE AJ.ApplianceStage END AS ApplianceStage '+
    '  ,AJ.ApplianceLotStatus '+
    '  ,CASE WHEN CTJ.CounterTopStage IS NULL THEN ''No bid'' ELSE CTJ.CounterTopStage END AS CounterTopStage '+
    '  ,CTJ.CounterTopLotStatus '+
    '  ,CASE WHEN TJ.TileStage IS NULL THEN ''No bid'' ELSE TJ.TileStage END AS TileStage '+
    '  ,TJ.TileLotStatus '+
    '  ,CASE WHEN WDJ.WoodStage IS NULL THEN ''No bid'' ELSE WDJ.WoodStage END AS WoodStage '+
    '  ,WDJ.WoodLotStatus '+
    '  ,CASE WHEN CJ.CarpetStage IS NULL THEN ''No bid'' ELSE CJ.CarpetStage END AS CarpetStage '+
    '  ,CJ.CarpetLotStatus '+
    '  ,CASE WHEN WJ.WindowStage IS NULL THEN ''No bid'' ELSE WJ.WindowStage END AS WindowStage '+
    '  ,WJ.WindowLotStatus '+
    '  ,TASK.PMTaskHours '+
    '  ,TASK.SMTaskHours '+
    '  ,TASK.TotalTaskHours '+
    '	 ,DATEDIFF(dd,PSV.Site_Ready_Date,PSV.Committed_Delivery_Date) AS DaysBetweenSiteReadyCommitted '+
		'	,(SELECT '+
		'	  CASE WHEN DATEDIFF(DAY, GETDATE(), PSV.Committed_Delivery_Date) >= 0 '+
		'	        THEN FLOOR(DATEDIFF(DAY, GETDATE(), PSV.Committed_Delivery_Date) / 7.0) '+
		'	  ELSE CEILING(DATEDIFF(DAY, GETDATE(), PSV.Committed_Delivery_Date) / 7.0) '+
		'	  END AS weeks '+
		'	  ) AS WeeksFromCommitted '+
		'	,(SELECT '+
		'	  CASE WHEN DATEDIFF(DAY, GETDATE(), PSV.Site_Ready_Date) >= 0 '+
		'	        THEN FLOOR(DATEDIFF(DAY, GETDATE(), PSV.Site_Ready_Date) / 7.0) '+
		'	  ELSE CEILING(DATEDIFF(DAY, GETDATE(), PSV.Site_Ready_Date) / 7.0) '+
		'	  END AS weeks '+
		'	  ) AS WeeksFromSiteReady '+
    '  ,CASE '+
    '    WHEN PD.ArchitecturalLayout = ''Standard'' THEN StandardGarageLocation '+
    '    WHEN PD.ArchitecturalLayout = ''Reverse'' THEN ReverseGarageLocation '+
    '   END AS GarageLocation '+
    '	 ,PD.UnitType '+
    '	 ,PD.CabOptionsVersion '+
    '	 ,PD.AppSinkCTVersion '+
    '	 ,PD.IgnoreSelectionHold '+
    '	 ,PD.BuildingNumber '+
    '	 ,PD.SelectionsReceived '+
    '	 ,PD.SelectionsComplete '+
    '  ,CAST(CONVERT(VARCHAR(10),V.FinalVersionDate,120) AS DATETIME) AS FinalVersionDate '+
    '	 ,V.FinalVersionDate '+
	  '  ,V.FinalVersionBy '+
    '  ,PRD.* '+
    '  ,CASE '+
    '     WHEN PD.LateChangeRequestDate IS NOT NULL AND PD.LateChangeCompleteDate IS NULL THEN ''0 - Late Change'' '+
    '     WHEN PSV.Shipped IS NOT NULL THEN ''6 - Shipped'' '+
    '     WHEN PSV.Finalized_Sales IS NOT NULL THEN ''5 - Manufacturing'' '+
    '     WHEN PSV.Green_Folder_Completed IS NOT NULL THEN ''4 - Green Folder Complete'' '+
    '     WHEN PSV.pd_POApproval IS NOT NULL AND PSV.Final_Field_Measure IS NOT NULL THEN ''3 - Order Processing'' '+
    '     WHEN PSV.pd_ConstructionReleaseDate IS NOT NULL THEN ''2 - Released'' '+
    '     WHEN PSV.pd_ConstructionReleaseDate IS NULL THEN ''1 - Unreleased'' '+
    '   ELSE ''No Stage'' END AS Stage '+
    ' ,CASE WHEN PD.IgnoreSelectionHold = 1 '+
    '      AND PSV.pd_POApproval IS NULL THEN ''Ignore Selection Hold'' ELSE CASE WHEN PSV.pd_SelectionHold = ''Complete'' THEN PSV.pd_SelectionHold WHEN PSV.Shipped IS NULL '+
    '          AND PSV.pd_POApproval IS NULL '+
    '          AND PSV.Committed_Delivery_Date < DATEADD(ww, P.SelectionHoldWeeks, GETDATE()) '+
    '          AND PSV.PART = '''' THEN ''Selection Hold'' END '+
    '  END AS SelectionStatusNew '+
    '  ,CASE '+
    ' 	 WHEN ISNULL(LCD.OrderProcessing,0) = 1 AND ISNULL(LCD.OrderProcessingComplete,0) = 0 THEN ''0 - Changes Needed'' '+
    '    WHEN PSV.Shipped IS NOT NULL THEN ''5 - Delivered'' '+
    '    WHEN PSV.Final_Field_Measure IS NOT NULL THEN ''4 - Scheduled for Delviery'' '+
    '    WHEN PSV.Final_Field_Measure IS NULL AND PSV.Committed_Delivery_Date <= (DATEADD(wk,PSV.FieldMeasureEndRange, GETDATE())) THEN ''3 - Scheduled for Measure'' '+
    '    WHEN PSV.pd_ConstructionReleaseDate IS NOT NULL THEN ''2 - Released'' '+
		'		 WHEN PD.ProjectedReleaseDate IS NOT NULL AND PSV.pd_ConstructionReleaseDate IS NULL THEN ''1.1 - Projected Release'' '+
    '    WHEN PSV.pd_ConstructionReleaseDate IS NULL THEN ''1 - Unreleased'' '+
    '  ELSE ''No Stage'' END AS DeliveryStage '+
    '  ,CASE '+
    '    WHEN PSV.Shipped IS NOT NULL THEN DATEDIFF(dd, PSV.Shipped, GETDATE()) '+
    '    WHEN PSV.Final_Field_Measure IS NOT NULL THEN  DATEDIFF(dd,PSV.Final_Field_Measure , GETDATE()) '+
    '    WHEN PSV.Final_Field_Measure IS NULL AND PSV.Committed_Delivery_Date <= (DATEADD(wk,PSV.FieldMeasureEndRange, GETDATE())) THEN  DATEDIFF(dd, PSV.Committed_Delivery_Date, GETDATE()) '+
    '    WHEN PSV.pd_ConstructionReleaseDate IS NOT NULL THEN  DATEDIFF(dd, PSV.pd_ConstructionReleaseDate, GETDATE()) '+
    '    WHEN PD.ProjectedReleaseDate IS NOT NULL AND PSV.pd_ConstructionReleaseDate IS NULL THEN DATEDIFF(dd, PD.ProjectedReleaseDate, GETDATE()) '+
    '    WHEN PSV.pd_ConstructionReleaseDate IS NULL THEN DATEDIFF(dd, PSV.LogInDate, GETDATE()) '+
    '  END AS DaysInDeliveryStage '+
    '  ,CASE '+
    '    WHEN ISNULL(LCD.OrderProcessing,0) = 1 AND ISNULL(LCD.OrderProcessingComplete,0) = 0 THEN ''0 - Changes Needed'' '+
    '    WHEN PSV.Shipped IS NOT NULL THEN ''7 - Shipped'' '+
    '    WHEN PSV.Finalized_Sales IS NOT NULL THEN ''6 - Manufacturing'' '+
    '    WHEN PSV.Green_Folder_Completed IS NOT NULL THEN ''5 - Green Folder Complete'' '+
    '    WHEN PSV.Final_Field_Measure IS NOT NULL AND PD.SelectionsComplete IS NOT NULL THEN ''4 - Order Processing'' '+
    '    WHEN PSV.Final_Field_Measure IS NULL AND PD.SelectionsComplete IS NOT NULL THEN ''3 - Selections Complete'' '+
    '    WHEN PSV.pd_ConstructionReleaseDate IS NOT NULL THEN ''2 - Released'' '+
    '    WHEN PSV.pd_ConstructionReleaseDate IS NULL THEN ''1 - Unreleased'' '+
    '  ELSE ''No Stage'' END AS FinalizedStage '+
		'	,CASE '+
		'	  WHEN PSV.Shipped IS NOT NULL THEN DATEDIFF(dd, PSV.Shipped, GETDATE()) '+
		'	  WHEN PSV.Finalized_Sales IS NOT NULL THEN DATEDIFF(dd, PSV.Finalized_Sales, GETDATE()) '+
		'	  WHEN PSV.Green_Folder_Completed IS NOT NULL THEN DATEDIFF(dd, PD.SelectionsComplete, GETDATE()) '+
		'	  WHEN PSV.Final_Field_Measure IS NOT NULL AND PD.SelectionsComplete IS NOT NULL THEN DATEDIFF(dd, PD.SelectionsComplete, GETDATE()) '+
		'	  WHEN PSV.Final_Field_Measure IS NULL AND PD.SelectionsComplete IS NOT NULL THEN DATEDIFF(dd, PD.SelectionsComplete, GETDATE()) '+
		'	  WHEN PSV.pd_ConstructionReleaseDate IS NOT NULL THEN DATEDIFF(dd, PSV.pd_ConstructionReleaseDate, GETDATE()) '+
		'	 END AS DaysInFinalizedStage '+
    '  ,PSV.pd_POApproval '+

    '  ,(SELECT '+
    '    CASE WHEN DATEDIFF(DAY, PSV.pd_POApproval, PSV.Committed_Delivery_Date) >= 0 '+
    '          THEN FLOOR(DATEDIFF(DAY, PSV.pd_POApproval, PSV.Committed_Delivery_Date) / 7.0) '+
    '    ELSE CEILING(DATEDIFF(DAY, PSV.pd_POApproval, PSV.Committed_Delivery_Date) / 7.0) '+
    '    END AS weeks '+
    '    ) AS WeeksFromPOCompleteCommittedDelivery '+
    '	 ,(SELECT '+
    '	   CASE WHEN DATEDIFF(DAY, GETDATE(), PSV.Committed_Delivery_Date) >= 0 '+
    '	         THEN FLOOR(DATEDIFF(DAY, GETDATE(), PSV.Committed_Delivery_Date) / 7.0) '+
    '	   ELSE CEILING(DATEDIFF(DAY, GETDATE(), PSV.Committed_Delivery_Date) / 7.0) '+
    '	   END AS weeks '+
    '	   ) AS WeeksFromCommitted '+
    '	 ,(SELECT '+
    '	   CASE WHEN DATEDIFF(DAY, GETDATE(), PSV.Site_Ready_Date) >= 0 '+
    '	         THEN FLOOR(DATEDIFF(DAY, GETDATE(), PSV.Site_Ready_Date) / 7.0) '+
    '	   ELSE CEILING(DATEDIFF(DAY, GETDATE(), PSV.Site_Ready_Date) / 7.0) '+
    '	   END AS weeks '+
    '	   ) AS WeeksFromSiteReady '+
    '  ,PD.HasStructuralOptions '+
    '  ,PD.StructuralOptions '+
    '  ,PSV.pd_DaysStartCommit - 7 AS StorageToCommit '+
    '	 ,PP.[Plan] '+
    '	 ,PP.PlanName AS ProjectPlanName '+
    '	 ,CASE '+
    '		 WHEN PSV.Scheduled_For_Measure IS NULL OR PSV.CalcScheduledFieldMeasure IS NULL THEN NULL '+
    '    WHEN PSV.Scheduled_For_Measure < PSV.CalcScheduledFieldMeasure THEN '+
    '	 (SELECT COUNT(ID) FROM Calendar WHERE OfficeWorkdays = ''workday'' AND CalendarDays BETWEEN PSV.Scheduled_For_Measure AND PSV.CalcScheduledFieldMeasure) * -1 '+
    '	 ELSE '+
    '	 (SELECT COUNT(ID) FROM Calendar WHERE OfficeWorkdays = ''workday'' AND CalendarDays BETWEEN PSV.CalcScheduledFieldMeasure AND PSV.Scheduled_For_Measure) '+
    '	 END AS DaysBetweenCalcScheduledFieldMeasure '+
    '  ,PD.PlanID '+
    '  ,PCO.PCONumber '+
    '  ,CAST(PCO.PCONumber AS VARCHAR(10))+''-''+ISNULL(SD.Description,'''') AS PCONumberStatus '+
    '  ,PCO.CompleteDate AS PCOCompleteDate '+
    '  ,CASE '+
    '    WHEN PD.LateChangeRequestDate IS NOT NULL AND PD.LateChangeCompleteDate IS NULL THEN ''Late Change'' '+
    '    WHEN PD.LateChangeCompleteDate IS NOT NULL THEN ''Complete'' '+
    '    ELSE NULL '+
    '   END AS LateChangeStatus '+
    '	,SH.FieldMeasureBooks AS FieldMeasureBooksRevision '+
    '	,SH.ApprovedDrawings AS ApprovedDrawingsVersion '+
    '	,SH.Selector AS SelectorRevision '+
    '	,SH.BillingSheet AS BillingSheetRevision '+
    '	,SH.MasterCabinetFile AS MasterCabinetFileVersion '+
    '	,SH.MasterContract AS MasterContractRevision '+
    '	,SH.AppliancePlumbingCounters AS AppliancePlumbingCountersRevision '+
    ' ,SH.ContractAddendum AS [Version] '+
    '	,SH.ContractAddendumID '+
    ' ,SH.OptionsPricing AS OptionPricingRevision '+
    '	,SH.OptionsPricingID '+
    '	,DATENAME(weekday, PSV.Committed_Delivery_Date) AS DeliveryDayOfWeek '+
    '	,PD.ArchitecturalLayout '+
		'	,PPA.BaseHouseAmount '+
		'	,TUA.OCIPAmount '+
		'	,TUA.BuilderCost '+
		'	,TUA.BuilderContractAmount '+
    ' ,CASE '+
    '    WHEN ISNULL(LCD.SelectionsProcessing,0) = 1 AND ISNULL(LCD.SelectionsProcessingComplete,0) = 0 THEN (SELECT Description FROM [dbo].[SelectionsStage] WHERE ID = 1) '+
    '    WHEN PSV.Shipped IS NOT NULL THEN (SELECT Description FROM [dbo].[SelectionsStage] WHERE ID = 12) '+
    '    WHEN PSV.Finalized_Sales IS NOT NULL THEN (SELECT Description FROM [dbo].[SelectionsStage] WHERE ID = 11) '+
    '    WHEN PSV.Green_Folder_Completed IS NOT NULL THEN (SELECT Description FROM [dbo].[SelectionsStage] WHERE ID = 10) '+
    '    WHEN PSV.Final_Field_Measure IS NOT NULL AND pd_POApproval IS NOT NULL THEN (SELECT Description FROM [dbo].[SelectionsStage] WHERE ID = 9) '+
    '    WHEN PSV.pd_POApproval IS NOT NULL THEN (SELECT Description FROM [dbo].[SelectionsStage] WHERE ID = 8) '+
    '    WHEN PD.SelectionsReceived IS NOT NULL THEN (SELECT Description FROM [dbo].[SelectionsStage] WHERE ID = 13) '+
    '    WHEN PSV.pd_CustomerApproval IS NOT NULL THEN (SELECT Description FROM [dbo].[SelectionsStage] WHERE ID = 7) '+
    '    WHEN PSV.pd_SelectionsAuth IS NOT NULL THEN (SELECT Description FROM [dbo].[SelectionsStage] WHERE ID = 6) '+
    '    WHEN PSV.pd_ProposalSent IS NOT NULL THEN (SELECT Description FROM [dbo].[SelectionsStage] WHERE ID = 5) '+
    '    WHEN PSV.pd_BuyerNotification IS NOT NULL THEN (SELECT Description FROM [dbo].[SelectionsStage] WHERE ID = 4) '+
    '    WHEN PSV.pd_ConstructionReleaseDate IS NOT NULL THEN (SELECT Description FROM [dbo].[SelectionsStage] WHERE ID = 3) '+
    '   ELSE (SELECT Description FROM [dbo].[SelectionsStage] WHERE ID = 2) '+
    '  END SelectionsStage '+
    '	,PPS.Description AS PlanOverallStatus '+
    '	,PD.NoSiteIssuesDate '+
    '	,PD.NoSiteIssuesBy '+
    '	,PD.SiteConcernsApprovedDate '+
    '	,PD.SiteConcernsApprovedBy '+
    '	,CASE WHEN PSV.Site_Issues_Sent IS NOT NULL THEN PSV.Site_Issues_Sent ELSE PD.NoSiteIssuesDate END AS SiteConcernsComplete '+
    '	,CASE '+
    '	  WHEN PSV.Finalized_Sales IS NOT NULL THEN Finalized_Sales_Amount '+
    '	  WHEN PSV.pd_POApproval IS NOT NULL THEN pd_POAmount '+
    '	  ELSE PSV.Target_Finalized_Amount '+
    '	 END AS Finalized '+
    '	,PD.ProjectedReleaseDate '+
    ' ,PSV.pd_Release '+
    ' ,PD.BuildingNumber '+
    'FROM Prod_Schedule_View PSV '+
    '	LEFT OUTER JOIN PCProductionData PD ON PD.JobID = PSV.ID '+
    '	LEFT OUTER JOIN PCProjectData PRD ON PRD.JobID = PSV.ID '+
    ' LEFT OUTER JOIN ProjectPlans PP ON PP.ID = PD.PlanID '+
    '	LEFT OUTER JOIN ProductProjects P ON P.ID = PSV.ProjectID '+
    ' LEFT OUTER JOIN PCOs PCO ON PCO.ID = PD.PCOID '+
    ' LEFT OUTER JOIN (SELECT P.ID, P.JobID, S.ApplianceStage, H.Description AS ApplianceLotStatus FROM Appliance_Jobs P INNER JOIN vApplianceStage S ON S.ID = P.ID LEFT OUTER JOIN SpecHome H ON H.ID = P.SpecHomeID) AJ ON AJ.JobID = PSV.ID '+
    ' LEFT OUTER JOIN (SELECT P.ID, P.JobID, S.CounterTopStage, H.Description AS CounterTopLotStatus  FROM CounterTop_Jobs P INNER JOIN vCounterTopStage S ON S.ID = P.ID LEFT OUTER JOIN SpecHome H ON H.ID = P.SpecHomeID) CTJ ON CTJ.JobID = PSV.ID '+
    ' LEFT OUTER JOIN (SELECT P.ID, P.JobID, S.TileStage, H.Description AS TileLotStatus  FROM Tile_Jobs P INNER JOIN vTileStage S ON S.ID = P.ID LEFT OUTER JOIN SpecHome H ON H.ID = P.SpecHomeID) TJ ON TJ.JobID = PSV.ID '+
    ' LEFT OUTER JOIN (SELECT P.ID, P.JobID, S.WoodStage, H.Description AS WoodLotStatus  FROM Wood_Jobs P INNER JOIN vWoodStage S ON S.ID = P.ID LEFT OUTER JOIN SpecHome H ON H.ID = P.SpecHomeID) WDJ ON WDJ.JobID = PSV.ID '+
    ' LEFT OUTER JOIN (SELECT P.ID, P.JobID, S.CarpetStage, H.Description AS CarpetLotStatus  FROM Carpet_Jobs P INNER JOIN vCarpetStage S ON S.ID = P.ID LEFT OUTER JOIN SpecHome H ON H.ID = P.SpecHomeID) CJ ON CJ.JobID = PSV.ID '+
    ' LEFT OUTER JOIN (SELECT P.ID, P.JobID, S.WindowStage, H.Description AS WindowLotStatus  FROM Window_Jobs P INNER JOIN vWindowStage S ON S.ID = P.ID LEFT OUTER JOIN SpecHome H ON H.ID = P.SpecHomeID) WJ ON WJ.JobID = PSV.ID '+
    ' LEFT OUTER JOIN '+
    '   (SELECT CASE WHEN TIM.JobID = 0 THEN TIM.ProjectID ELSE TIM.JobID END AS JobID '+
    '		,SUM(CASE WHEN TAS.DepartmentID = 1 THEN TIM.TimeOnTask END) AS PMTaskHours '+
    '		,SUM(CASE WHEN TAS.DepartmentID = 2 THEN TIM.TimeOnTask END) AS SMTaskHours '+
    '     ,SUM(TIM.TimeOnTask) AS TotalTaskHours '+
    '	 FROM TimeTracking TIM '+
    '     INNER JOIN TimeTasks TAS ON TAS.ID = TIM.TaskID '+
    '	 GROUP BY CASE WHEN TIM.JobID = 0 THEN TIM.ProjectID ELSE JobID END) TASK ON CASE WHEN TASK.JobID = 0 THEN PSV.ProjectID ELSE TASK.JobID END = PSV.ID '+
    ' LEFT OUTER JOIN dbo.PCOProjectStakeHolders SH ON SH.ProjectID = PSV.ProjectID AND SH.PCOID = PD.PCOID '+
    ' LEFT OUTER JOIN ProjectPlansContractAddendum PPA ON PPA.ProjectID = PSV.ProjectID AND PPA.PlanID = PD.PlanID AND PPA.ContractAddendumID = SH.ContractAddendumID '+
	  ' LEFT OUTER JOIN CompanyOptions.dbo.LotSelectionVersions V ON V.JobID = PSV.ID AND V.FinalVersionDate IS NOT NULL '+
    '	LEFT OUTER JOIN CompanyOptions.dbo.vTotals TUA ON TUA.JobID = PSV.ID AND TUA.VersionID = V.ID '+
    ' LEFT OUTER JOIN ProjectPlanOverallStatus OV ON OV.ProjectID = PSV.ProjectID AND OV.PCOID = PD.PCOID AND OV.PlanID = PD.PlanID '+
    ' LEFT OUTER JOIN PCOProjectStatus PPS ON PPS.ID = OV.PCOStatusID '+
    '	LEFT OUTER JOIN mpcs.dbo.LateChangesByDepartment LCD ON LCD.JobID = PSV.ID '+
    '	LEFT OUTER JOIN ProjectPlanOverallStatus S ON S.ProjectID = PSV.ProjectID AND S.PCOID = PD.PCOID AND S.PlanID = PP.ID '+
    '	LEFT OUTER JOIN PCOProjectStatus SD ON SD.ID = S.PCOStatusID '+
    'WHERE NOT(PSV.Shipped IS NOT NULL AND P.CompleteDate IS NOT NULL) ';
  {$endregion}

implementation

uses
  udmProdSchedule, ufrmNRT, ufrmAssignContact, ufrmSelectionsForm,
  ufrmDateVariables, ufrmSelectionsSchedForm, pctUserClass,
  ufrmShippedReport, ufrmRetailPDReport, ufrmBidLogDEF,
  ufrmCustomerReport, ufrmGreenFolderComp, ufrmMISC, ufrmTaskList, uGasBinder,
  udmGasBinder, ufrmSalesIssuesForm, ufrmTaskScheduleInfo, ufrmReconcileTasks,
  ufrmBidReport, ufrmProgress, ufrmLeadsDataEntry, udmProductLines,
  ufrmSchedulingDEF, ufrmProjectDetails,
  ufrmTimeTracker, ufrmTimeExceptions, ufrmProjects, ufrmTimeDepartments,
  ufrmTimeTasks, ufrmPCTPMList, ufrmContractAmendments,
  ufrmJobTaskTime, ufrmFieldMeasureRequired, uGridComparisons, ufrmJobWOList,
  ufrmWorkOrderDEF, ufrmMoveSelectionHoldJobs, ufrmPrintingSchedules,
  ufrmRequestForAction, ufrmWOBillingDEF, ufrmProjectSetup, ufrmPCOs,
  ufrmProjectPCOs, ufrmPCOCategories, ufrmPCOTasks, ufrmLotProcessingInformation,
  ufrmOptionsChoices, ufrmLotSelectionVersions, ufrmFinishesGroup,
  ufrmOptionsSelections, ufrmWoodTypes, ufrmFinishes, ufrmLotStatusesDEF,
  ufrmDoorStyles, ufrmWoodFinishes, ufrmWoodFinishesDEF, ufrmLateChanges,
  ufrmBuilderProgram, ufrmCompanyOptions, ufrmWoodDoorStyles, ufrmHardwareSKUs,
  ufrmRetailPricing, ufrmPMOptionsProgram, ufrmChangeLogPCOStatus,
  ufrmCategoryPCOStatusDEF, ufrmPCOsDEF, ufrmSelectionsStage,
  ufrmClosingReportStatusDEF, ufrmProductionCustomerNameDEF, ufrmProductionSiteIssues,
  ufrmPlanRooms, ufrmProcessImprovementByProject, ufrmAddJob, ufrmJobAddOn,
  ufrmJobRepair, ufrmNewJobProjectDEF, ufrmNewJobThomasJamesDEF, ufrmNewJobMiscDEF,
  ufrmJobAudits, ufrmProdSchedulePCO, ufrmProductionUnassignedErrors, ufrmChangeLogProjectComments,
  ufrmMasterCabinetFileDEF, ufrmUpgradesProgram, ufrmProjectTypes, ufrmMerchandizingOpportunities,
  ufrmCompetitorDEF, ufrmRevisionChangeOrderStatusDEF, ufrmPOsNeedingQtys;

{$R *.dfm}

procedure TfrmProdSchedule.ArchitecturalandDesignerPlansReport1Click(
  Sender: TObject);
begin
  inherited;
  LaunchReports('gmArchitecturalDesignerPlanReport.exe');
end;

procedure TfrmProdSchedule.asks1Click(Sender: TObject);
var
  frmTimeTasks: TfrmTimeTasks;
begin
  inherited;
  frmTimeTasks := TfrmTimeTasks.Create(Self);
  try
    frmTimeTasks.UserID := gasBinder.UserID;
    frmTimeTasks.ShowModal;
  finally
    frmTimeTasks.Release;
  end;
end;

procedure TfrmProdSchedule.askTime1Click(Sender: TObject);
var
  iRecordID : integer;
  sJobID: String;
  frmJobTaskTime: TfrmJobTaskTime;
begin
  inherited;
  if tvFinalizePriority.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crSQLWait;
  iRecordID := tvFinalizePriority.Controller.SelectedRecords[0].RecordIndex;
  sJobID :=  VarToStr(tvFinalizePriority.DataController.GetValue(iRecordID, tvFinalizePriorityID.Index));
  sJobnum := VarToStr(tvFinalizePriority.DataController.GetValue(iRecordID, tvFinalizePriorityJobNum.Index));
  sPart := VarToStr(tvFinalizePriority.DataController.GetValue(iRecordID, tvFinalizePriorityPart.Index));

  frmJobTaskTime := TfrmJobTaskTime.Create(Application);
  try
    frmJobTaskTime.JobID := StrToIntDef(sJobID,0);
    frmJobTaskTime.ShowModal;
  finally
//      frmTaskScheduleInfo.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.askTime2Click(Sender: TObject);
var
  iRecordID : integer;
  sJobID: String;
  frmJobTaskTime: TfrmJobTaskTime;
begin
  inherited;
  if tvProjectLog.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crSQLWait;
  iRecordID := tvProjectLog.Controller.SelectedRecords[0].RecordIndex;
  sJobID :=  VarToStr(tvProjectLog.DataController.GetValue(iRecordID, tvProjectLogJobID.Index));
  sJobnum := VarToStr(tvProjectLog.DataController.GetValue(iRecordID, tvProjectLogJobNum.Index));
  sPart := VarToStr(tvProjectLog.DataController.GetValue(iRecordID, tvProjectLogPart.Index));

  frmJobTaskTime := TfrmJobTaskTime.Create(Application);
  try
    frmJobTaskTime.JobID := StrToIntDef(sJobID,0);
    frmJobTaskTime.ShowModal;
  finally
//      frmTaskScheduleInfo.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.BalanceLoadJobs1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmBalanceLoadJobs.exe');
end;

procedure TfrmProdSchedule.BidFollowUp1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmBidFollowUpReport.exe');
end;

procedure TfrmProdSchedule.BidReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmBidReport.exe');
end;

procedure TfrmProdSchedule.btnBuyerNotClick(Sender: TObject);
var
  frmTaskList: TfrmTaskList;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmTaskList := TfrmTaskList.Create(Self);
  try
    frmTaskList.ShowModal;
  finally
    frmTaskList.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.btnContactsClick(Sender: TObject);
var
  frmAssignContact: TfrmAssignContact;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmAssignContact := TfrmAssignContact.Create(Self);
  try
    frmAssignContact.ShowModal;
  finally
    frmAssignContact.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.btnCopySiteReadyDatesClick(Sender: TObject);
var
  sSql1, sProjectID : string;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  if (cbContractorDelivery.Text = '') or (cbProjectList.Text = '') or
      (cbContractorDelivery.Text = 'View All') OR (cbProjectList.Text = 'View All') then
  begin
    Screen.Cursor := crDefault;
    MessageDlg('Please select a Contractor and Project '+#13+#10+'        to specify dates to update', mtInformation, [mbOK], 0);
    Exit;
  end;

  btnCopySiteReadyDates.Enabled := False;
  sProjectID := VarToStr(cbProjectList.EditValue);
  with dmProdSchedule.ADOCommand1 do
  begin
    sSql1 :=
      'UPDATE PCJobData '+
      '  SET Request_New_CDD = Site_Ready_Date '+
      '     ,RevisedCom_Delivery_Qualifier = Committed_Delivery_Qualifier '+
      'FROM PCJobData JD '+
      'WHERE JD.Contractor LIKE '+QuotedStr(cbContractorDelivery.Text)+' AND '+
      '    JD.ProjectID LIKE '+QuotedStr(sProjectID)+' AND '+
      '    JD.Shipped IS NULL ';

    dmProdSchedule.ADOCommand1.CommandText := sSql1;
    dmProdSchedule.ADOCommand1.Execute;
    btnRefreshGrid.Click;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.btnSchedulingViewClick(Sender: TObject);
var
  I: Integer;
begin
  inherited;
  for I := 0 to tvDeliveryStatus.ColumnCount - 1 do
  begin
    tvDeliveryStatus.Columns[i].Visible := False;
  end;
  if FSchedulingView then
  begin
   // tvDeliveryStatusDeliveryStage.Visible := True;
    tvDeliveryStatusJobNum.Visible := True;
    tvDeliveryStatusPart.Visible := True;
    tvDeliveryStatusRoleJobSuper.Visible := True;
    tvDeliveryStatusContractor.Visible := True;
    tvDeliveryStatusProjectName.Visible := True;
    tvDeliveryStatusBuildingNumber.Visible := True;
    tvDeliveryStatusLot_Num.Visible := True;
    tvDeliveryStatuspd_BuildSequence.Visible := True;
    tvDeliveryStatuspd_Release.Visible := True;
    tvDeliveryStatusTheRealSelectionStatus.Visible := True;
    tvDeliveryStatusCommitted_Delivery_Qualifier.Visible := True;
    tvDeliveryStatusMfg_Start.Visible := True;
    tvDeliveryStatusStorageToCommit.Visible := True;
    tvDeliveryStatusSite_Ready_Date.Visible := True;
    tvDeliveryStatusCommitted_Delivery_Date.Visible := True;
    tvDeliveryStatuspd_Comments.Visible := True;
    tvDeliveryStatusRequest_New_CDD.Visible := True;
    FSchedulingView := False;
    btnSchedulingView.Caption := 'Full View';
  end
  else
  begin
    tvDeliveryStatusJobNum.Visible :=True;
    tvDeliveryStatusPart.Visible :=True;
    tvDeliveryStatusRoleJobSuper.Visible :=True;
    tvDeliveryStatuspd_pctPM.Visible :=True;
    tvDeliveryStatusContractor.Visible :=True;
    tvDeliveryStatusProjectName.Visible :=True;
    tvDeliveryStatusBuildingNumber.Visible :=True;
    tvDeliveryStatusLot_Num.Visible :=True;
    tvDeliveryStatuspd_BuildSequence.Visible :=True;
    tvDeliveryStatuspd_Release.Visible :=True;
    tvDeliveryStatuspd_ConstructionReleaseDate.Visible :=True;
    tvDeliveryStatusPlan.Visible :=True;
    tvDeliveryStatusLateChangeStatus.Visible :=True;
    tvDeliveryStatusCalcScheduledFieldMeasure.Visible :=True;
    tvDeliveryStatusFinal_Field_Measure.Visible :=True;
    tvDeliveryStatusTheRealSelectionStatus.Visible :=True;
    tvDeliveryStatuspd_ConstructionStatus.Visible :=True;
    tvDeliveryStatusCommitted_Delivery_Qualifier.Visible :=True;
    tvDeliveryStatusSite_Ready_Date.Visible :=True;
    tvDeliveryStatusStorageToCommit.Visible :=True;
    tvDeliveryStatusRequest_New_CDD.Visible :=True;
    tvDeliveryStatusCommitted_Delivery_Date.Visible :=True;
    tvDeliveryStatuspd_Comments.Visible :=True;
    FSchedulingView := True;
    btnSchedulingView.Caption := 'Delivery View';
  end;
end;

procedure TfrmProdSchedule.btnExportClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, grdProdSchedule, False, True, True, 'xls');
  end;
end;

procedure TfrmProdSchedule.btnJobAddClick(Sender: TObject);
var
  sJobToAdd: String;
  frmAddJob: TfrmAddJob;
  frmJobAddOn: TfrmJobAddOn;
  frmJobRepair: TfrmJobRepair;
  frmNewJobProjectDEF: TfrmNewJobProjectDEF;
  frmNewJobThomasJamesDEF: TfrmNewJobThomasJamesDEF;
  frmNewJobMiscDEF: TfrmNewJobMiscDEF;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmAddJob := TfrmAddJob.Create(Self);
  try
    frmAddJob.ShowModal;
    sJobToAdd := frmAddJob.JobToAdd;
  finally
    frmAddJob.Release;
  end;

  if Length(sJobToAdd) > 0 then
  begin
    if ContainsText(sJobToAdd,'Project') then
    begin
      frmNewJobProjectDEF := TfrmNewJobProjectDEF.Create(self);
      try
        frmNewJobProjectDEF.JobID := -1;
        frmNewJobProjectDEF.UserID := gasBinder.UserID;
        frmNewJobProjectDEF.CabSalesRep := 'PD';
        frmNewJobProjectDEF.IsAdmin := (((pctuser.GroupID = 1) and (pctuser.DeptID = 1)) or (pctuser.SecLvl = 111));
        frmNewJobProjectDEF.ShowModal;
      finally
        frmNewJobProjectDEF.Release;
      end;
    end
    else
    if ContainsText(sJobToAdd,'Thomas') then
    begin
      frmNewJobThomasJamesDEF := TfrmNewJobThomasJamesDEF.Create(self);
      try
        frmNewJobThomasJamesDEF.JobID := -1;
        frmNewJobThomasJamesDEF.UserID := gasBinder.UserID;
        frmNewJobThomasJamesDEF.CabSalesRep := 'PD';
        frmNewJobThomasJamesDEF.IsAdmin := (((pctuser.GroupID = 1) and (pctuser.DeptID = 1)) or (pctuser.SecLvl = 111));
        frmNewJobThomasJamesDEF.ShowModal;
      finally
        frmNewJobThomasJamesDEF.Release;
      end;
    end
    else
    if ContainsText(sJobToAdd,'Misc') then
    begin
      frmNewJobMiscDEF := TfrmNewJobMiscDEF.Create(self);
      try
        frmNewJobMiscDEF.JobID := -1;
        frmNewJobMiscDEF.UserID := gasBinder.UserID;
        frmNewJobMiscDEF.CabSalesRep := 'PD';
        frmNewJobMiscDEF.IsAdmin := (((pctuser.GroupID = 1) and (pctuser.DeptID = 1)) or (pctuser.SecLvl = 111));
        frmNewJobMiscDEF.ShowModal;
      finally
        frmNewJobMiscDEF.Release;
      end;
    end
    else
    if ContainsText(sJobToAdd,'Add-On') then
    begin
      frmJobAddOn := TfrmJobAddOn.Create(Self);
      Screen.Cursor := crHourGlass;
      try
        frmJobAddOn.UserID := gasBinder.UserID;
        frmJobAddOn.ShowModal;
      finally
//        FNewJobID := frmJobAddOn.NewJobID;
        frmJobAddOn.Release;
      end;
    end
    else
    if ContainsText(sJobToAdd,'R Job') then
    begin
      frmJobRepair := TfrmJobRepair.Create(Self);
      try
        frmJobRepair.UserID := gasBinder.UserID;
        frmJobRepair.ShowModal;
      finally
//        FNewJobID := frmJobRepair.NewJobID;
        frmJobRepair.Release;
      end;
    end;
  end;
  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.btnJobAuditsClick(Sender: TObject);
var
  sAuditType : String;
begin
  inherited;
//  if not(Assigned(frmJobAudits)) then frmJobAudits := TfrmJobAudits.Create(Application);
  sAuditType := 'Finalize Priority';
  if grdProdSchedule.ActiveView = tvLotStatus then sAuditType := 'Lot Status'
  else
  if grdProdSchedule.ActiveView = tvFinalizePriority then sAuditType := 'Finalize Priority'
  else
  if grdProdSchedule.ActiveView = tvSelectionsProcess then sAuditType := 'Selections Process'
  else
  if grdProdSchedule.ActiveView = tvDeliveryStatus then sAuditType := 'Delivery Status';

  frmJobAudits.AuditType := sAuditType;
  frmJobAudits.UserID := gasBinder.UserID;
  frmJobAudits.Show;
end;

procedure TfrmProdSchedule.btnMasterFileEditsClick(Sender: TObject);
begin
  inherited;
  LaunchReports('gmMasterCabinetFileEdits.exe');
end;

procedure TfrmProdSchedule.btnPCOsClick(Sender: TObject);
begin
  inherited;

  if not Assigned(frmProdSchedulePCO) then
    frmProdSchedulePCO := frmProdSchedulePCO.Create(Application); // Owner is Application for auto-free on close

  frmProdSchedulePCO.UserID := gasBinder.UserID;
  frmProdSchedulePCO.Show;
end;

procedure TfrmProdSchedule.btnPOQtysClick(Sender: TObject);
var
  frmPOsNeedingQtys: TfrmPOsNeedingQtys;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmPOsNeedingQtys := TfrmPOsNeedingQtys.Create(Self);
  try
    frmPOsNeedingQtys.UserID := gasBinder.UserID;
    frmPOsNeedingQtys.ShowModal;
  finally
    frmPOsNeedingQtys.Release;
    GetPOQtysNeededCount;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.btnPostDeliveryClick(Sender: TObject);
var
  sCalcSite, sCalcInst, sCalcMfg, sCalcDel, sSQL1, sEngStart, sDeliveryStatus  : String;
  sMfgStart, sDoorOrder, sConstructionStatus: String;
begin
  inherited;
  if ((cbProjectList.Text = '') OR (edComments.Text = '') OR  (edContact.Text = '')) then
  begin
    MessageDlg('Please complete all required fields.', mtWarning, [mbOK], 0);
    exit;
  end;

  Screen.Cursor := crSQLWait;

  //post if dataset is still in edit or insert mode.
  with tvDeliveryStatus.DataController.DataSet do
  begin
    if (State = dsinsert) or (State = dsedit) then Post;
  end;

  qryDoorOrderDate.Close;
  qryDoorOrderDate.Open;

  //FIND ALL JOB RECORDS IN PROJECT WITH NEW DELIVERY DATE AND STATUS = BEST GUESS
  with dmProdSchedule.qrySearch do
  begin
    Close;
    sql.Clear;
    sql.Add(
      'SELECT *, COALESCE(Request_New_CDD,Site_ready_Date) as NewSiteReady '+
      'FROM Prod_Schedule_View '+
      'WHERE  ISNULL(SelectionStatus,'''') <> ''Selection Hold'' AND '+
      '  (ProjectName = '+QuotedStr(cbProjectList.Text)+' AND '+
      '  (COALESCE(Request_New_CDD, ''1/1/1900'') <> ''1/1/1900'') AND '+
      '  (CASE '+
      '    WHEN COALESCE(RevisedCom_Delivery_Qualifier,'''') = '''' THEN ISNULL(Committed_Delivery_Qualifier,''Best Guess'') '+
      '    ELSE RevisedCom_Delivery_Qualifier '+
      '   END LIKE ''Best Guess'') '+
      '  OR '+
      '  (ProjectName = '+QuotedStr(cbProjectList.Text)+' AND '+
      '    RevisedCom_Delivery_Qualifier = ''Best Guess'' AND '+
      '    COALESCE(Committed_Delivery_Qualifier,'''') <> RevisedCom_Delivery_Qualifier)) ');
    Open;
    First;
    while not eof do
    begin
      sJobID := dmProdSchedule.qrySearch.FieldValues['ID'];
      sCalcSite := dmProdSchedule.qrySearch.FieldByName('NewSiteReady').AsString;
      sEngStart := VarToStr(dmProdSchedule.qrySearch.FieldValues['Eng_Start']);
      sServices := dmProdSchedule.qrySearch.FieldByName('Services').AsString;
      if Length(sServices) = 0 then sServices := 'Delivery/Install';

      sDeliveryStatus := 'Best Guess';
      sDoorOrder := FormatDateTime('YYYY/MM/DD',qryDoorOrderDate.FieldByName('CalcOrderDoors').AsDateTime);
      sMfgStart := FormatDateTime('YYYY/MM/DD',dmProdSchedule.qrySearch.FieldByName('Mfg_Start').AsDateTime);
      sConstructionStatus := dmProdSchedule.qrySearch.FieldByName('ConstructionStatusID').AsString;

      if  (sCalcSite <> '1/1/1900') then
      begin
       //GET PLANNED INSTALL DATE (SITE + 1)
        with dmProdSchedule.qrySearch2 do
        begin
          Close;
          sql.Clear;
          sql.Add(
            'SELECT TOP(1) CalendarDays ' +
            'FROM Calendar ' +
            'WHERE ((OfficeWorkDays like ''Workday'') AND (CalendarDays > '''+sCalcSite+''')) ');
          Open;
          sCalcInst := dmProdSchedule.qrySearch2.FieldValues['CalendarDays'];
        end;
      //GET MFG START (SITE - 7)
        with dmProdSchedule.qrySearch2 do
        begin
          Close;
          sql.Clear;
          sql.Add(
            'SELECT TOP(7) CalendarDays ' +
            'FROM Calendar ' +
            'WHERE ((OfficeWorkDays like ''Workday'') AND (CalendarDays < '''+sCalcSite+''')) ORDER BY CalendarDays DESC ');
          Open;
          Last;
          sCalcMfg := dmProdSchedule.qrySearch2.FieldByName('CalendarDays').AsString;
          if VarToStr(dmProdSchedule.qrySearch.FieldValues['Eng_Start']) = VarToStr(dmProdSchedule.qrySearch.FieldValues['Mfg_Start']) then sEngStart := sCalcMfg;
        end;
      end
      else
      begin
        sCalcInst := dmProdSchedule.qrySearch.FieldByName('Planned_Install_Date').AsString;
        sCalcMfg := dmProdSchedule.qrySearch.FieldByName('Mfg_Start').AsString;
        sCalcSite := dmProdSchedule.qrySearch.FieldByName('Committed_Delivery_Date').AsString;
      end;

      if (sDoorOrder > sMfgStart) and (sMfgStart <> '1900/01/01') and (sMfgStart <> '1899/12/30') then
      begin
        sCalcMfg := dmProdSchedule.qrySearch.FieldByName('Mfg_Start').AsString;
      end;

      //UPDATE CHANGE LOG
      with dmProdSchedule.ADOCommand1 do
      begin
        sSql1 :=
          ' INSERT into ChangeLog_Master ' +
          ' 	(JobID  ' +
          ' 	,LogInDate  ' +
          ' 	,LoggedInBy  ' +
          ' 	,DeliveryStatus  ' +
          ' 	,Services  ' +
          ' 	,Contact  ' +
          ' 	,Comment  ' +
          ' 	,SiteReady  ' +
          ' 	,MfgStart  ' +
          ' 	,CommittedDelivery  ' +
          ' 	,PlannedInstall '+
          ' 	,ConstructionStatusID) ';
        sSql1 := sSql1 + ' VALUES ('''+sJobID+''', '''+
                    DateTimeToStr(Now)+''', '''+
                    gasBinder.UserID+''', '''+
                    sDeliveryStatus+''', '''+
                    sServices+''', '''+
                    edContact.Text+''','''+
                    edComments.Text+''','''+
                    sCalcSite+''','''+
                    sCalcMfg+''', '''+
                    sCalcSite+''', '''+
                    sCalcInst+''', '''+
                    sConstructionStatus+''') ';
        dmProdSchedule.ADOCommand1.CommandText := sSql1;
        dmProdSchedule.ADOCommand1.Execute;
      end;

      if sEngStart <> '' then
      begin
        //UPDATE JOB
        with dmProdSchedule.ADOCommand1 do
        begin
          sSql1 :=
              'UPDATE PCJobData '+
              '  SET Committed_Delivery_Qualifier = '''+sDeliveryStatus+
              ''', Services = '''+sServices+
              ''', Site_Ready_Date = '''+sCalcSite+
              ''', Mfg_Start = '''+sCalcMfg+
              ''', Eng_Start = '''+sEngStart+
              ''', Committed_Delivery_Date = '''+sCalcSite+
              ''', Planned_Install_Date = '''+sCalcInst+
              ''', Request_New_CDD = '''', RevisedCom_Delivery_Qualifier = '''' '+
              ' WHERE ID = '''+sJobID+''' ';
          dmProdSchedule.ADOCommand1.CommandText := sSql1;
          dmProdSchedule.ADOCommand1.Execute;
        end
      end
      else
      begin
        with dmProdSchedule.ADOCommand1 do
        begin
          sSql1 :=
            'UPDATE PCJobData '+
            ' SET Committed_Delivery_Qualifier = '''+sDeliveryStatus+
                ''', Services = '''+sServices+
                ''', Site_Ready_Date = '''+sCalcSite+
                ''', Mfg_Start = '''+sCalcMfg+
                ''', Committed_Delivery_Date = '''+sCalcSite+
                ''', Planned_Install_Date = '''+sCalcInst+
                ''', Request_New_CDD = '''', RevisedCom_Delivery_Qualifier = '''' '+
            ' WHERE ID = '''+sJobID+''' ';
          dmProdSchedule.ADOCommand1.CommandText := sSql1;
          dmProdSchedule.ADOCommand1.Execute;
        end
      end;
      Next;
    end;
  end;

  //FIND ALL JOB RECORDS IN PROJECT WITH NEW DELIVERY DATE AND STATUS <> BEST GUESS
  with dmProdSchedule.qrySearch do
  begin
    Close;
    sql.Clear;
    sql.Add(
        'SELECT * '+
        ' ,CASE WHEN COALESCE(Request_New_CDD, ''1/1/1900'') = ''1/1/1900'' '+
        '       THEN Site_ready_Date '+
        '       ELSE Request_New_CDD '+
        '       END AS NewSiteReady, '+
        ' CASE WHEN COALESCE(RevisedCom_Delivery_Qualifier,'''') = '''' '+
        '      THEN Committed_Delivery_Qualifier '+
        '      ELSE RevisedCom_Delivery_Qualifier '+
        '      END AS CDQ '+
        ' FROM Prod_Schedule_View '+
        ' WHERE ISNULL(SelectionStatus,'''') <> ''Selection Hold'' '+
        '  AND (ProjectName = '+QuotedStr(cbProjectList.Text) +
        '   AND (COALESCE(Request_New_CDD, ''1/1/1900'') <> ''1/1/1900'') '+
        '   AND (ISNULL(CASE WHEN COALESCE(RevisedCom_Delivery_Qualifier,'''') = '''' '+
        '             THEN ISNULL(Committed_Delivery_Qualifier,''Best Guess'') '+
        '             ELSE RevisedCom_Delivery_Qualifier '+
        '             END,'''') NOT LIKE ''Best Guess'') '+
        '   OR (ProjectName = '+QuotedStr(cbProjectList.Text)+') '+
        '   AND (ISNULL(CASE WHEN COALESCE(RevisedCom_Delivery_Qualifier,'''') = '''' '+
        '             THEN ISNULL(Committed_Delivery_Qualifier,''Best Guess'') '+
        '             ELSE RevisedCom_Delivery_Qualifier '+
        '             END,'''') NOT LIKE ''Best Guess'') '+
        '   AND (RevisedCom_Delivery_Qualifier <> ''''))' );
    Open;
    First;
    while not eof do
    begin
      sJobID        := dmProdSchedule.qrySearch.FieldByName('ID').AsString;
      sCalcSite     := dmProdSchedule.qrySearch.FieldByName('NewSiteReady').AsString;
      sCalcMfg      := dmProdSchedule.qrySearch.FieldByName('Mfg_Start').AsString;
      sCalcInst     := dmProdSchedule.qrySearch.FieldByName('Planned_Install_Date').AsString;
      sCalcDel      := dmProdSchedule.qrySearch.FieldByName('Committed_Delivery_Date').AsString;
      sServices     := dmProdSchedule.qrySearch.FieldByName('Services').AsString;
      if Length(sServices) = 0 then sServices := 'Delivery/Install';
      sDeliveryStatus := dmProdSchedule.qrySearch.FieldByName('CDQ').AsString;
      //UPDATE CHANGE LOG
      with dmProdSchedule.ADOCommand1 do
      begin
        sSql1 :=
          'INSERT into ChangeLog_Master '+
            '(JobID '+
            ',LogInDate '+
            ',LoggedInBy '+
            ',DeliveryStatus '+
            ',Services '+
            ',Contact '+
            ',Comment '+
            ',SiteReady '+
            ',MfgStart '+
            ',CommittedDelivery '+
            ',PlannedInstall) ';
        sSql1 := sSql1 +
          ' VALUES ('''+
              sJobID+''', '''+
              DateTimeToStr(Now)+''', '''+
              gasBinder.UserID+''', '''+
              sDeliveryStatus+''', '''+
              sServices+''', '''+
              edContact.Text+''','''+
              edComments.Text+''','''+
              sCalcSite+''','''+
              sCalcMfg+''', '''+
              sCalcDel+''', '''+
              sCalcInst+''') ';
        dmProdSchedule.ADOCommand1.CommandText := sSql1;
        dmProdSchedule.ADOCommand1.Execute;
      end;
      //UPDATE JOB
      with dmProdSchedule.ADOCommand1 do
      begin
        sSql1 :=
          'UPDATE PCJobData '+
            ' SET Site_Ready_Date = '''+sCalcSite+
              ''', Committed_Delivery_Qualifier = '''+sDeliveryStatus+
              ''', Request_New_CDD = '''', RevisedCom_Delivery_Qualifier = '''' '+
          'WHERE ID = '''+sJobID+''' ';
        dmProdSchedule.ADOCommand1.CommandText := sSql1;
        dmProdSchedule.ADOCommand1.Execute;
      end;
      Next;
    end;
    btnCopySiteReadyDates.Enabled := True;
  end;

  with dmProdSchedule.qrySearch do
  begin
    Close;
    sql.Clear;
    sql.Add(
      'SELECT * '+
      '  ,CASE '+
      '    WHEN COALESCE(Request_New_CDD, ''1/1/1900'') = ''1/1/1900'' THEN Site_ready_Date ELSE Request_New_CDD '+
      '   END AS NewSiteReady '+
      '  ,CASE '+
      '    WHEN COALESCE(RevisedCom_Delivery_Qualifier,'''') = '''' THEN ISNULL(Committed_Delivery_Qualifier,''Best Guess'') '+
      '     ELSE RevisedCom_Delivery_Qualifier '+
      '   END AS CDQ '+
      'FROM Prod_Schedule_View '+
      'WHERE  ISNULL(SelectionStatus,'''') = ''Selection Hold'' AND '+
      '  (ProjectName = '+QuotedStr(cbProjectList.Text)+' AND '+
      '  (COALESCE(Request_New_CDD, ''1/1/1900'') <> ''1/1/1900'') AND '+
      '  (ISNULL(CASE '+
      '    WHEN COALESCE(RevisedCom_Delivery_Qualifier,'''') = '''' THEN ISNULL(Committed_Delivery_Qualifier,''Best Guess'') '+
      '    ELSE RevisedCom_Delivery_Qualifier '+
      '   END,'''') LIKE ''Best Guess'') '+
      '  OR '+
      '  (ProjectName = '+QuotedStr(cbProjectList.Text)+' AND '+
      '    RevisedCom_Delivery_Qualifier = ''Best Guess'' AND '+
      '    COALESCE(Committed_Delivery_Qualifier,'''') <> RevisedCom_Delivery_Qualifier)) ');
    Open;
    First;
    while not eof do
    begin
      sJobID        := dmProdSchedule.qrySearch.FieldByName('ID').AsString;
      sDeliveryStatus := dmProdSchedule.qrySearch.FieldByName('CDQ').AsString;
      sServices     := dmProdSchedule.qrySearch.FieldByName('Services').AsString;
      if Length(sServices) = 0 then sServices := 'Delivery/Install';
//      sCalcSite     := dmProdSchedule.qrySearch.FieldByName('Site_Ready_Date').AsString;
      sCalcSite     := dmProdSchedule.qrySearch.FieldByName('NewSiteReady').AsString;
      sCalcMfg      := dmProdSchedule.qrySearch.FieldByName('Mfg_Start').AsString;
      sCalcInst     := dmProdSchedule.qrySearch.FieldByName('Planned_Install_Date').AsString;
      sCalcDel      := dmProdSchedule.qrySearch.FieldByName('Committed_Delivery_Date').AsString;
      sConstructionStatus := dmProdSchedule.qrySearch.FieldByName('ConstructionStatusID').AsString;

      //UPDATE CHANGE LOG
      with dmProdSchedule.ADOCommand1 do
      begin
        sSql1 :=
          ' INSERT into ChangeLog_Master ' +
          ' 	(JobID  ' +
          ' 	,LogInDate  ' +
          ' 	,LoggedInBy  ' +
          ' 	,DeliveryStatus  ' +
          ' 	,Services  ' +
          ' 	,Contact  ' +
          ' 	,Comment  ' +
          ' 	,SiteReady  ' +
          ' 	,MfgStart  ' +
          ' 	,CommittedDelivery  ' +
          ' 	,PlannedInstall '+
          ' 	,ConstructionStatusID) ' +
          ' VALUES ('''+sJobID+''', '''+
                    DateTimeToStr(Now)+''', '''+
                    gasBinder.UserID+''', '''+
                    sDeliveryStatus+''', '''+
                    sServices+''', '''+
                    edContact.Text+''','''+
                    edComments.Text+''','''+
                    sCalcSite+''','''+
                    sCalcMfg+''', '''+
                    sCalcDel+''', '''+
                    sCalcInst+''', '''+
                    sConstructionStatus+''') ';
        dmProdSchedule.ADOCommand1.CommandText := sSql1;
        dmProdSchedule.ADOCommand1.Execute;
      end;

      with dmProdSchedule.ADOCommand1 do begin
        sSql1 :=
          'UPDATE PCJobData '+
            ' SET Request_New_CDD = '''', RevisedCom_Delivery_Qualifier = '''' '+
          'WHERE ID = '''+sJobID+''' ';
        dmProdSchedule.ADOCommand1.CommandText := sSql1;
        dmProdSchedule.ADOCommand1.Execute;
      end;

      Next;
    end;
  end;

  qryDoorOrderDate.Close;
  edComments.Text := '';
  edContact.Text := '';
  Screen.Cursor := crDefault;
  dmProdSchedule.qryProdDelivery.Close;
  dmProdSchedule.qryProdDelivery.Open;
  btnRefreshGrid.Click;
  btnExpand.Click;
end;

procedure TfrmProdSchedule.cbOwner1PropertiesCloseUp(Sender: TObject);
begin
  inherited;
  grdProdSchedule.SetFocus;
end;

procedure TfrmProdSchedule.cbOwner1PropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  FilterData;
end;

procedure TfrmProdSchedule.cbOwnerDeliveryPropertiesEditValueChanged(
  Sender: TObject);
var
  sSql1, sProjectID : string;
begin
  inherited;
  frmProdSchedule.Caption := 'Production Schedule';
  bAdmin := False;

  sProjectID := VarToStr(cbProjectList.EditValue);
  if not((Length(sProjectID) = 0) or (cbContractorDelivery.ItemIndex = 0))  then
  begin
    with dmProdSchedule.ADOCommand1 do
    begin
      sSql1 :=
        'UPDATE PCJobData SET Request_New_CDD = '''', RevisedCom_Delivery_Qualifier = '''' '+
        ' WHERE Sales_Initial = ''PD'' '+
        '   AND Contractor = '''+cbContractorDelivery.Text+''' '+
        '   AND ProjectID = '''+sProjectID+'''  ';
      dmProdSchedule.ADOCommand1.CommandText := sSql1;
      dmProdSchedule.ADOCommand1.Execute;
    end;
  end;
  FilterData;
end;

procedure TfrmProdSchedule.cbOwnerPropertiesCloseUp(Sender: TObject);
begin
  inherited;
  grdProdSchedule.SetFocus;
end;

procedure TfrmProdSchedule.cbProjectSetupViewPropertiesChange(Sender: TObject);
begin
  inherited;
  ShowProjectSetup;
end;

procedure TfrmProdSchedule.cbSelectionsViewPropertiesChange(Sender: TObject);
begin
  inherited;
  if TcxComboBox(Sender).ItemIndex = 0 then
    SelectionsDefaultView
  else
  if TcxComboBox(Sender).ItemIndex = 1 then
    SelectionsMeetingView
  else
  if TcxComboBox(Sender).ItemIndex = 2 then
    SelectionsTrumarkView;
end;

procedure TfrmProdSchedule.Clear1Click(Sender: TObject);
var
  CurrentView: TcxGridDBTableView;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdProdSchedule.ActiveLevel.GridView);
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
end;

procedure TfrmProdSchedule.ClosingReportStatus1Click(Sender: TObject);
var
  frmClosingReportStatusDEF: TfrmClosingReportStatusDEF;
begin
  inherited;
  frmClosingReportStatusDEF := TfrmClosingReportStatusDEF.Create(Self);
  try
    frmClosingReportStatusDEF.ShowModal;
  finally
    frmClosingReportStatusDEF.Release;
  end;
end;

procedure TfrmProdSchedule.CompanyOptions1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmCompanyOptions.exe');
end;

procedure TfrmProdSchedule.ContractAmendments1Click(Sender: TObject);
var
  frmContractAmendments: TfrmContractAmendments;
begin
  inherited;
  frmContractAmendments := TfrmContractAmendments.Create(self);
  try
    frmContractAmendments.UserID := gasBinder.UserID;
    frmContractAmendments.ShowModal;
  finally
    frmContractAmendments.Release;
  end;
end;

procedure TfrmProdSchedule.ContractorFollowup1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmCustomerFollowups.exe');
end;

procedure TfrmProdSchedule.btnResetDeliveryClick(Sender: TObject);
var
  row: integer;
begin
  inherited;
  Screen.Cursor := crSQLWait;

  with tvDeliveryStatus.DataController do
  begin
    for row := 0 to FilteredRecordCount - 1 do
    begin
      if datDeliveryStatus.Locate('ID',DisplayTexts[FilteredRecordIndex[row], 0],[]) then
      begin
        if not(datDeliveryStatus.FieldByName('Request_New_CDD').IsNull) then
        begin
          datDeliveryStatus.Edit;
          datDeliveryStatus.FieldByName('Request_New_CDD').Clear;
          datDeliveryStatus.Post;
        end;
      end;
    end;
  end;

  cbContractorDelivery.Clear;
  cbProjectList.ItemIndex := -1;
  frmProdSchedule.Caption := 'Production Schedule';
  bAdmin := False;

  if cxTabControl1.TabIndex = 7 then
  begin
    qryContractorList.Filter := '';
    qryContractorList.Filtered := False;
    cbContractorDelivery.ItemIndex := 0;

    cbProjectList.ItemIndex := 0;

    datDeliveryStatus.Close;
    datDeliveryStatus.Open;
  end;
  Screen.Cursor:= crDefault;
end;

procedure TfrmProdSchedule.cxTabControl1Change(Sender: TObject);
var
  fci : TcxFilterCriteriaItemList;
  StartTime: TDateTime;
begin
  inherited;
  StartTime := Now;
  Self.ShowStatusMsg('Loading Grid...');

  btnCopySiteReadyDates.Visible := False;
  btnJobAdd.Visible := False;
  btnPostDelivery.Visible := False;
  btnRequestforAction.Visible := False;
  btnSchedulingView.Visible := False;
  btnTaskSchedule.Visible := False;
  btnTimeTracking.Visible := False;
  btnPCOs.Visible := True;
  btnUnAssignedErrors.Visible := False;
  btnMasterFileEdits.Visible := False;
  btnPOQtys.Visible := False;

  btnJobAdd.Left := 1042;
  btnSchedulingView.Left := 1149;
  btnJobAudits.Left := 1265;
  btnTaskSchedule.Left := 1374;
  btnRequestforAction.Left := 1483;
  btnExceptions.Left := 1591;
  btnTimeTracking.Left := 1698;
  btnMasterFileEdits.Left := 1000;
  btnMasterFileEdits.Top := 7;
  btnPOQtys.Left := 850;

  gbGridView.Visible := False;
  cbLotStatus.Visible := False;
  cbPCOView.Visible := False;
  cbSelectionsView.Visible := False;
  cbProjectSetupView.Visible := False;

  gbMasterChangeLog.Visible := False;
  pnlCopyButton.Visible := False;
  gbDeliverySchedule.Visible := False;

  btnJobAudits.Visible := False;
  btnExceptions.Visible := False;
  GetExceptionsCount;

  Screen.Cursor := crSQLWait;

  {$region 'Tab 0 - Customers'}
  if cxTabControl1.TabIndex = 0 then
  begin
    iTabindex := 0;
    btnJobAdd.Visible := True;
    btnExceptions.Visible := True;
    btnTimeTracking.Visible := True;

    lvProdSchedule.GridView := tvCustomers;
    if not(qryCustomers.Active) then qryCustomers.Open;
    ExpandViewGroups(tvCustomers, 0);
  end
  else
  {$endregion}

  {$region 'Tab 1 - Competitors'}
  if cxTabControl1.TabIndex = 1 then
  begin
    iTabindex := 1;
    StartGridLoadTime;
    lvProdSchedule.GridView := tvCompetitors;

    if not(qryCompetitors.Active) then
    begin
      qryCompetitors.Close;
      qryCompetitors.Open;
    end;
    EndGridLoadTime;
  end
  else
  {$endregion}

  {$region 'Tab 2 - Project log'}
  if cxTabControl1.TabIndex = 2 then
  begin
    iTabindex := 2;
    StartGridLoadTime;
    lvProdSchedule.GridView := tvProjectLog;

    btnJobAdd.Visible := True;
    btnTaskSchedule.Visible := True;
    GetLateTaskCount;
    btnExceptions.Visible := True;
    btnTimeTracking.Visible := True;

    tvProjectLog.BeginUpdate;
    //GetNames;

    if not(qryProductionBidLog.Active) then qryProductionBidLog.Open;

    btnExpand.Click;
    tvProjectLog.EndUpdate;
    tvProjectLog.DataController.FocusedRowIndex := 0;
    EndGridLoadTime;
  end
  else
  {$endregion}

  {$region 'Tab 3 - Project Setup'}
  if cxTabControl1.TabIndex = 3 then
  begin
    iTabindex := 3;
    StartGridLoadTime;
    lvProdSchedule.GridView := tvProjectViewStage;

    btnJobAdd.Visible := True;
    btnExceptions.Visible := True;
    btnTimeTracking.Visible := True;

    gbGridView.Visible := True;
    cbProjectSetupView.Visible := True;

    tvProjectViewStage.BeginUpdate;
    if not(qryProjectSetupStage.Active) then qryProjectSetupStage.Open;
    btnExpand.Click;
    tvProjectViewStage.EndUpdate;
    tvProjectViewStage.DataController.FocusedRowIndex := 0;
    EndGridLoadTime;
  end
  else
  {$endregion}

  {$region 'Tab 4 - Lot Status'}
  if cxTabControl1.TabIndex = 4 then
  begin
    iTabindex := 4;
    StartGridLoadTime;

    ShowLotStatusColumns;

    gbGridView.Visible := True;
    cbLotStatus.Visible := True;
    btnJobAdd.Visible := True;
    btnExceptions.Visible := True;
    btnTimeTracking.Visible := True;

    GetJobAuditCount(gasBinder.UserID, 'Lot Status');
    btnJobAudits.Visible := True;

    lvProdSchedule.GridView:= tvLotStatus;
    btnResetGrid.Click;

    datLotStatus.Close;
    datLotStatus.Open;

    btnExpand.Click;

    tvLotStatus.DataController.FocusedRowIndex := 0;

    EndGridLoadTime;
//    cbContractorDelivery.Text := '';
//    cbProjectList.Text := '';
  end;
  {$endregion}

  {$region 'Tab 5 - Master Cabinet Files'}
  if cxTabControl1.TabIndex = 5 then
  begin
    iTabindex := 5;
    StartGridLoadTime;
    GetEditsCount;
    btnMasterFileEdits.Visible := True;
    btnRequestforAction.Visible := True;
    btnPCOs.Visible := True;

    lvProdSchedule.GridView:= tvmasterCabinetFiles;
    btnResetGrid.Click;

    qryMasterCabinetFiles.Close;
    qryMasterCabinetFiles.Open;

    btnExpand.Click;

    tvMasterCabinetFiles.DataController.FocusedRowIndex := 0;

    EndGridLoadTime;
//    cbContractorDelivery.Text := '';
//    cbProjectList.Text := '';
  end;
  {$endregion}

  {$region 'Tab 6 - FINALIZE PRIORITY'}
  if cxTabControl1.TabIndex = 6 then
  begin
    iTabindex := 6;
    StartGridLoadTime;
    lvProdSchedule.GridView:= tvFinalizePriority;

    GetJobAuditCount(gasBinder.UserID,'Finalize Priority');
    btnJobAdd.Visible := True;
    btnJobAudits.Visible := True;
    btnExceptions.Visible := True;
    btnTimeTracking.Visible := True;

    GetPOQtysNeededCount;
//    btnPOQtys.Visible := True;
    GetUnassignedErrors;
    btnUnAssignedErrors.Visible := True;

    datFinalizePriority.Close;
    datFinalizePriority.Open;

    btnExpand.Click;

    tvFinalizePriority.DataController.FocusedRowIndex := 0;

    EndGridLoadTime;
//    cbContractorDelivery.Text := '';
//    cbProjectList.Text := '';
  end
  else
  {$endregion}

  {$region 'Tab 7 - DELIVERY STATUS'}
  if cxTabControl1.TabIndex = 7 then
  begin
    iTabindex := 7;
    StartGridLoadTime;
    lvProdSchedule.GridView:= tvDeliveryStatus;

    tvDeliveryStatus.DataController.FocusedRowIndex := 0;      //prevents row cannot be located crash when tabbing

    //toggle visibility
    tvDeliveryStatusCabinet_Delivery.Visible := False;
    tvDeliveryStatusCommitted_Delivery_Date.Visible := True;

    btnJobAdd.Left := btnJobAudits.Left;
    btnSchedulingView.Left := btnRequestforAction.Left - 3;

    pnlCopyButton.Visible := True;
    gbMasterChangeLog.Visible := True;
    gbDeliverySchedule.Visible := True;

    btnPostDelivery.Visible := True;

    btnJobAdd.Visible := True;
    btnSchedulingView.Visible := True;
    btnExceptions.Visible := True;
    btnTimeTracking.Visible := True;
    btnCopySiteReadyDates.Visible := True;

    GetJobAuditCount(gasBinder.UserID,'Delivery Status');
    btnJobAudits.Visible := True;

    datDeliveryStatus.Close;
    datDeliveryStatus.Open;

//    cbContractorDelivery.Text := '';
//    cbProjectList.Text := '';
    tvDeliveryStatus.DataController.FocusedRowIndex := 0;
    EndGridLoadTime;
  end
  else
  {$endregion}

  {$region 'Tab 8 - SELECTIONS PROCESS'}
  if cxTabControl1.TabIndex = 8 then
  begin
    iTabindex := 8;
    dxComponentPrinter1Link1.ReportTitle.Text := 'Selections Process;' ;
    StartGridLoadTime;
    lvProdSchedule.GridView:= tvSelectionsProcess;

    gbGridView.Visible := True;
    cbSelectionsView.Visible := True;
    btnExceptions.Visible := True;
    btnTimeTracking.Visible := True;

    GetJobAuditCount(gasBinder.UserID, 'Selections Process');
    btnJobAudits.Visible := True;

    tvSelectionsProcess.BeginUpdate;

    qrySelections.Close;
    qrySelections.Open;

    btnExpand.Click;
    tvSelectionsProcess.EndUpdate;

    tvSelectionsProcess.DataController.FocusedRowIndex := 0;
    EndGridLoadTime;
  end
  else
  {$endregion}

  {$region 'Tab 9 - PURCHASE ORDERS'}
  if cxTabControl1.TabIndex = 9 then
  begin
    iTabindex := 9;
    StartGridLoadTime;
    lvProdSchedule.GridView := tvPurchaseOrders;

    btnJobAdd.Visible := True;
    btnExceptions.Visible := True;
    btnTimeTracking.Visible := True;

    dmProdSchedule.qryPA.Close;
    dmProdSchedule.qryPA.Open;

    spUpdateLinkToPOPDF.ExecProc;

    tvPurchaseOrders.BeginUpdate;
    with dmProdSchedule.qryPurchase do
    begin
      Close;
      sql.Clear;
      sql.Add(
        'SELECT PSV.* '+
        '  ,PD.BuildingNumber '+
        '  ,PD.SelectionsComplete '+
        '  ,PD.SelectionsReceived '+
        '  ,PD.AllSelectionsCompleteDate '+
        '  ,CASE WHEN PD.AllSelectionsCompleteDate IS NULL THEN NULL ELSE PPA.BaseHouseAmount + ISNULL((SELECT SUM(CAST(P.Price AS MONEY)) AS TotalOptionsPrice '+
        '    FROM LotOptions LO '+
        '    INNER JOIN OptionsCabinetPricing P ON P.ContractAddendumID = LO.ContractAddendumID AND P.PlanID = LO.PlanID AND LO.OptionID = P.OptionID '+
        '    WHERE LO.JobID = PSV.ID AND ISNUMERIC(P.Price) = 1),0) END AS TotalContractAmount '+
        'FROM Prod_Schedule_View PSV '+
        '  INNER JOIN ProductProjects PS ON PS.ID = PSV.ProjectID ' + //'AND PS.Status = ''Active''  '+
        '  LEFT OUTER JOIN ProductProjects P ON P.ID = PSV.ProjectID '+
        '  LEFT OUTER JOIN PCProductionData PD ON PD.JobID = PSV.ID '+
        '  LEFT OUTER JOIN dbo.PCOProjectStakeHolders SH ON SH.ProjectID = PSV.ProjectID AND SH.PCOID = PD.PCOID '+
        '  LEFT OUTER JOIN ProjectPlansContractAddendum PPA ON PPA.ProjectID = PSV.ProjectID AND PPA.PlanID = PD.PlanID AND PPA.Addendum = SH.ContractAddendum '+
        'WHERE NOT(PSV.Shipped IS NOT NULL AND P.CompleteDate IS NOT NULL) ');

      Open;
    end;
    with tvPurchaseOrders.DataController.Filter do
    begin
      Clear;
      fci := Root.AddItemList(fboOR);
//      Root.AddItem(tvPurchaseOrderspd_SalesPacketApproved, foNotEqual, NULL, 'Blank');
      fci.AddItem(tvPurchaseOrdersPart, foEqual, '', 'Blank');
      fci.AddItem(tvPurchaseOrdersPart, foEqual, 'A', 'A');
      fci.AddItem(tvPurchaseOrdersPart, foEqual, '1', '1');
      fci.AddItem(tvPurchaseOrdersPart, foEqual, '2', '2');
      fci.AddItem(tvPurchaseOrdersPart, foEqual, '3', '3');
      fci.AddItem(tvPurchaseOrdersPart, foEqual, '4', '4');
      fci.AddItem(tvPurchaseOrdersPart, foEqual, '5', '5');
      fci.AddItem(tvPurchaseOrdersPart, foEqual, '6', '6');
      fci.AddItem(tvPurchaseOrdersPart, foEqual, '7', '7');
      fci.AddItem(tvPurchaseOrdersPart, foEqual, '8', '8');
      fci.AddItem(tvPurchaseOrdersPart, foEqual, '9', '9');
      fci.AddItem(tvPurchaseOrdersPart, foEqual, '10', '10');
      Root.BoolOperatorKind := fboAND;
      Root.AddItem(tvPurchaseOrdersShipped, foEqual, NULL, 'Blank');
      Root.AddItem(tvPurchaseOrdersClosed_by_payment, foEqual, NULL, 'Blank');
      Active := True;
    end;
    btnExpand.Click;
    tvPurchaseOrders.EndUpdate;
    tvPurchaseOrders.DataController.FocusedRowIndex := 0;
    EndGridLoadTime;
  end
  else
  {$endregion}

  {$region 'Tab 10 - Misc Charge'}
  if cxTabControl1.TabIndex = 10 then
  begin
    iTabindex := 10;
    btnRequestforAction.Visible := True;
    dmProdSchedule.qryPA.Close;
    dmProdSchedule.qryPA.Open;

    lvProdSchedule.GridView := tvMiscCharges;
    qryMiscCharges.Close;
    qryMiscCharges.Open;
  end;
  {$endregion}

  Self.ShowStatusMsg('Grid loaded in '+ IntToStr(SecondsBetween(StartTime, Now)) + ' seconds');

  Screen.Cursor := crDefault;
end;

function TfrmProdSchedule.Days(const aDate: TDateTime): integer;
begin
  Result := 0;
  qryDays.Close;
  qryDays.Parameters.ParamByName('Date').Value := aDate;
  qryDays.Open;
  if qryDays.RecordCount = 1 then
    Result := qryDays.FieldByName('Days').AsInteger;
  qryDays.Close;
end;

procedure TfrmProdSchedule.DeliveryExcludePL;
begin
  tvDeliveryStatusApplianceStage.Visible := False;
  tvDeliveryStatusApplianceLotStatus.Visible := False;
  tvDeliveryStatusCounterTopStage.Visible := False;
  tvDeliveryStatusCounterTopLotStatus.Visible := False;
  tvDeliveryStatusTileStage.Visible := False;
  tvDeliveryStatusTileLotStatus.Visible := False;
  tvDeliveryStatusWoodStage.Visible := False;
  tvDeliveryStatusWoodLotStatus.Visible := False;
  tvDeliveryStatusCarpetStage.Visible := False;
  tvDeliveryStatusCarpetLotStatus.Visible := False;
  tvDeliveryStatusWindowStage.Visible := False;
  tvDeliveryStatusWindowLotStatus.Visible := False;

  tvDeliveryStatusApplianceStage.VisibleForCustomization := False;
  tvDeliveryStatusApplianceLotStatus.VisibleForCustomization := False;
  tvDeliveryStatusCounterTopStage.VisibleForCustomization := False;
  tvDeliveryStatusCounterTopLotStatus.VisibleForCustomization := False;
  tvDeliveryStatusTileStage.VisibleForCustomization := False;
  tvDeliveryStatusTileLotStatus.VisibleForCustomization := False;
  tvDeliveryStatusWoodStage.VisibleForCustomization := False;
  tvDeliveryStatusWoodLotStatus.VisibleForCustomization := False;
  tvDeliveryStatusCarpetStage.VisibleForCustomization := False;
  tvDeliveryStatusCarpetLotStatus.VisibleForCustomization := False;
  tvDeliveryStatusWindowStage.VisibleForCustomization := False;
  tvDeliveryStatusWindowLotStatus.VisibleForCustomization := False;

  datDeliveryStatus.Close;
  datDeliveryStatus.CommandText := SQLDelvFinal;
  datDeliveryStatus.Open;
//  cxTabControl1.OnChange(Self);
end;

procedure TfrmProdSchedule.DeliveryIncludePL;
begin
  tvDeliveryStatusApplianceStage.Visible := True;
  tvDeliveryStatusApplianceLotStatus.Visible := True;
  tvDeliveryStatusCounterTopStage.Visible := True;
  tvDeliveryStatusCounterTopLotStatus.Visible := True;
  tvDeliveryStatusTileStage.Visible := True;
  tvDeliveryStatusTileLotStatus.Visible := True;
  tvDeliveryStatusWoodStage.Visible := True;
  tvDeliveryStatusWoodLotStatus.Visible := True;
  tvDeliveryStatusCarpetStage.Visible := True;
  tvDeliveryStatusCarpetLotStatus.Visible := True;
  tvDeliveryStatusWindowStage.Visible := True;
  tvDeliveryStatusWindowLotStatus.Visible := True;

  tvDeliveryStatusApplianceStage.VisibleForCustomization := True;
  tvDeliveryStatusApplianceLotStatus.VisibleForCustomization := True;
  tvDeliveryStatusCounterTopStage.VisibleForCustomization := True;
  tvDeliveryStatusCounterTopLotStatus.VisibleForCustomization := True;
  tvDeliveryStatusTileStage.VisibleForCustomization := True;
  tvDeliveryStatusTileLotStatus.VisibleForCustomization := True;
  tvDeliveryStatusWoodStage.VisibleForCustomization := True;
  tvDeliveryStatusWoodLotStatus.VisibleForCustomization := True;
  tvDeliveryStatusCarpetStage.VisibleForCustomization := True;
  tvDeliveryStatusCarpetLotStatus.VisibleForCustomization := True;
  tvDeliveryStatusWindowStage.VisibleForCustomization := True;
  tvDeliveryStatusWindowLotStatus.VisibleForCustomization := True;

  datDeliveryStatus.Close;
  datDeliveryStatus.CommandText := SQLDelvFinalwithPL;
  datDeliveryStatus.Open;
//  cxTabControl1.OnChange(Self);
end;

procedure TfrmProdSchedule.Departments1Click(Sender: TObject);
var
  frmTimeDepartments: TfrmTimeDepartments;
begin
  inherited;
  frmTimeDepartments := TfrmTimeDepartments.Create(Self);
  try
    frmTimeDepartments.ShowModal;
  finally
    frmTimeDepartments.Release;
  end;
end;

procedure TfrmProdSchedule.DoorStyles1Click(Sender: TObject);
var
  frmDoorStyles: TfrmDoorStyles;
begin
  inherited;
  frmDoorStyles := TfrmDoorStyles.Create(Self);
  try
    frmDoorStyles.ShowModal;
  finally
    frmDoorStyles.Release;
  end;
end;

procedure TfrmProdSchedule.GetNames;
begin
  with dmProdSchedule.qrySearch do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Production_Reference ORDER BY Stage, Step ');
    Open;
    First;
    s10 := FieldValues['Name'];
    s10v:= FieldValues['Show'];
    Next;
    s11 := FieldValues['Name'];
    s11v:= FieldValues['Show'];
    Next;
    s12 := FieldValues['Name'];
    s12v:= FieldValues['Show'];
    Next;
    s13 := FieldValues['Name'];
    s13v:= FieldValues['Show'];
    Next;
    s14 := FieldValues['Name'];
    s14v:= FieldValues['Show'];
    Next;
    s15 := FieldValues['Name'];
    s15v:= FieldValues['Show'];
    Next;
    s16 := FieldValues['Name'];
    s16v:= FieldValues['Show']; // END STAGE 1
    Next;
    s20 := FieldValues['Name'];
    s20v:= FieldValues['Show'];
    Next;
    s21 := FieldValues['Name'];
    s21v:= FieldValues['Show'];
    Next;
    s22 := FieldValues['Name'];
    s22v:= FieldValues['Show'];
    Next;
    s23 := FieldValues['Name'];
    s23v:= FieldValues['Show'];
    Next;
    s24 := FieldValues['Name'];
    s24v:= FieldValues['Show'];
    Next;
    s25 := FieldValues['Name'];
    s25v:= FieldValues['Show'];
    Next;
    s26 := FieldValues['Name'];
    s26v:= FieldValues['Show'];  //END STAGE 2
    Next;
    s30 := FieldValues['Name'];
    s30v:= FieldValues['Show'];
    Next;
    s31 := FieldValues['Name'];
    s31v:= FieldValues['Show'];
    Next;
    s32 := FieldValues['Name'];
    s32v:= FieldValues['Show'];
    Next;
    s33 := FieldValues['Name'];
    s33v:= FieldValues['Show'];
    Next;
    s34 := FieldValues['Name'];
    s34v:= FieldValues['Show'];
    Next;
    s35 := FieldValues['Name'];
    s35v:= FieldValues['Show'];
    Next;
    s36 := FieldValues['Name'];
    s36v:= FieldValues['Show']; //END STAGE 3
    Next;
    s40 := FieldValues['Name'];
    s40v:= FieldValues['Show'];
    Next;
    s41 := FieldValues['Name'];
    s41v:= FieldValues['Show'];
    Next;
    s42 := FieldValues['Name'];
    s42v:= FieldValues['Show'];
    Next;
    s43 := FieldValues['Name'];
    s43v:= FieldValues['Show'];
    Next;
    s44 := FieldValues['Name'];
    s44v:= FieldValues['Show'];
    Next;
    s45 := FieldValues['Name'];
    s45v:= FieldValues['Show'];
    Next;
    s46 := FieldValues['Name'];
    s46v:= FieldValues['Show']; //END STAGE 4
    Next;
    s50 := FieldValues['Name'];
    s50v:= FieldValues['Show'];
    Next;
    s51 := FieldValues['Name'];
    s51v:= FieldValues['Show'];
    Next;
    s52 := FieldValues['Name'];
    s52v:= FieldValues['Show'];
    Next;
    s53 := FieldValues['Name'];
    s53v:= FieldValues['Show'];
    Next;
    s54 := FieldValues['Name'];
    s54v:= FieldValues['Show'];
    Next;
    s55 := FieldValues['Name'];
    s55v:= FieldValues['Show'];
    Next;
    s56 := FieldValues['Name'];
    s56v:= FieldValues['Show'];  //END STAGE 5
    Next;
    s60 := FieldValues['Name'];
    s60v:= FieldValues['Show'];
    Next;
    s61 := FieldValues['Name'];
    s61v:= FieldValues['Show'];
    Next;
    s62 := FieldValues['Name'];
    s62v:= FieldValues['Show'];
    Next;
    s63 := FieldValues['Name'];
    s63v:= FieldValues['Show'];
    Next;
    s64 := FieldValues['Name'];
    s64v:= FieldValues['Show'];
    Next;
    s65 := FieldValues['Name'];
    s65v:= FieldValues['Show'];
    Next;
    s66 := FieldValues['Name'];
    s66v:= FieldValues['Show']; //END STAGE 6
  end;

  //INSERT RECORD TO PRODUCTION PROCESS IF BLANK
  with dmProdSchedule.qrySearch do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Production_Process_View ORDER BY ID ');
    Open;
    while not eof do begin
    sJobID := FieldValues['ID'];
    with dmProdSchedule.qrySearch2 do begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Production_Process WHERE JobID = '''+sJobID+''' ');
      Open;
      if RecordCount < 1 then begin
      with dmProdSchedule.ADOCommand1 do begin
        CommandText := 'INSERT INTO Production_Process (JobID) VALUES ('''+sJobID+''') ';
        Execute;
        end;
      end;
      end;
    Next;
    end;
  end;
end;

function TfrmProdSchedule.GetProjectJobID(const aProjectID: integer): integer;
var
  DataSet: TADODataSet;
begin
  Result := 0;
  DataSet := TADODataSet.Create(Self);
  try
    DataSet.Connection := dmProdSchedule.dbMPCS;
    DataSet.CommandText :=
      'SELECT ID FROM PCJobData WHERE PCProjectTypeID = 1 AND ProjectID = '+ IntToStr(aProjectID);
    DataSet.Open;
    if Dataset.RecordCount > 0 then
      Result := DataSet.Fields[0].AsInteger;
  finally
    DataSet.Free;
  end;
end;

procedure TfrmProdSchedule.GetPOQtysNeededCount;
begin
  qryQtysNeeded.Close;
  qryQtysNeeded.Open;
  btnPOQtys.Caption := 'PO''s Needing Qtys ('+IntToStr(qryQtysNeeded.FieldByName('NeedQtys').AsInteger)+')';

  if qryQtysNeeded.RecordCount = 0 then
  begin
    btnPOQtys.Colors.Normal := clMoneyGreen;
  end
  else
  begin
    btnPOQtys.Colors.Normal := $008080FF;
  end;
  qryQtysNeeded.Close;
end;

function TfrmProdSchedule.GetStatusColor(const aDescription: String): integer;
begin
  Result := clDefault;
  if qryPCOStatus.Locate('Description',aDescription,[]) then
    Result := StrToInt(qryPCOStatus.FieldByName('HexColor').AsString);
end;

procedure TfrmProdSchedule.GetUnassignedErrors;
begin
  qryUnassignedErrorsCount.Close;
  qryUnassignedErrorsCount.Open;
  if qryUnassignedErrorsCount.RecordCount > 0 then
    btnUnAssignedErrors.Caption := 'Unassigned Errors ('+qryUnassignedErrorsCount.FieldByName('ErrorCount').AsString+')';

  if qryUnassignedErrorsCount.FieldByName('ErrorCount').AsInteger = 0 then
  begin
    btnUnAssignedErrors.Colors.Normal := clMoneyGreen;
  end
  else
  begin
    btnUnAssignedErrors.Colors.Normal := $008080FF;
  end;
  qryUnassignedErrorsCount.Close;
end;

procedure TfrmProdSchedule.UpdateStages;
begin
  inherited;
  spUpdateProductionStages.ExecProc;
end;

procedure TfrmProdSchedule.UpgradesProgram1Click(Sender: TObject);
var
  frmUpgradesProgram: TfrmUpgradesProgram;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmUpgradesProgram := TfrmUpgradesProgram.Create(Self);
  try
    frmUpgradesProgram.ShowModal;
  finally
    frmUpgradesProgram.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.cbContractor1PropertiesCloseUp(Sender: TObject);
begin
  inherited;
  grdProdSchedule.SetFocus;
end;

procedure TfrmProdSchedule.cbContractor1PropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  FilterData;
end;

procedure TfrmProdSchedule.cbContractorDeliveryPropertiesChange(
  Sender: TObject);
begin
  inherited;
  qryProjectList.Close;
  qryProjectList.Parameters.ParamByName('Contractor').Value := cbContractorDelivery.Text;
  qryProjectList.Open;

  if cbContractorDelivery.ItemIndex = 0 then cbProjectList.ItemIndex := 0;
end;

procedure TfrmProdSchedule.cbContractorDeliveryPropertiesCloseUp(
  Sender: TObject);
begin
  inherited;
  grdProdSchedule.SetFocus;
end;

procedure TfrmProdSchedule.cbContractorDeliveryPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  FilterData;
  frmProdSchedule.Caption := 'Production Schedule';
  bAdmin := False;
end;

procedure TfrmProdSchedule.cbLotStatusPropertiesChange(Sender: TObject);
begin
  inherited;
  ShowLotStatusColumns;
end;

procedure TfrmProdSchedule.FormCreate(Sender: TObject);
begin
  FormRev := '6.9l';
  inherited;
  TdxVisualRefinements.Reset;
  bDown := False;
  LOCAL_APP_FOLDER   := '.\modules\';
  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';
end;

procedure TfrmProdSchedule.FormShow(Sender: TObject);
var
  i: integer;
//  fci1, AItemList : TcxFilterCriteriaItemList;
  iniFile : TIniFile;
  iniFileName : String;
begin
  inherited;
  Screen.Cursor := crHourglass;

  pnlToolBar.Height := 41;

  btnJobAdd.Top := 7;
  btnSchedulingView.Top := 7;
  btnJobAudits.Top := 7;
  btnTaskSchedule.Top := 7;
  btnRequestforAction.Top := 7;
  btnExceptions.Top := 7;
  btnTimeTracking.Top := 7;
  btnPCOs.Top := 7;
  btnUnAssignedErrors.Top := 7;
  btnPOQtys.Top := 7;

  btnJobAdd.Left := 1042;
  btnSchedulingView.Left := 1149;
  btnJobAudits.Left := 1265;
  btnTaskSchedule.Left := 1374;
  btnRequestforAction.Left := 1483;
  btnExceptions.Left := 1591;
  btnTimeTracking.Left := 1698;
  btnPCOs.Left := 1806;
  btnUnAssignedErrors.Left := 1374;
  btnPOQtys.Left := 850;

  pnlToolBar.Visible := True;
  ToolBar1.Visible := True;

  btnRefreshGrid.Visible := True;
  btnResetGrid.Visible := True;
  btnSep1.Visible := True;
  btnPrint.Visible := True;
  btnPrintPreView.Visible := True;
  btnPrintSetUp.Visible := True;
  btnSep2.Visible := True;
  btnCollapse.Visible := True;
  btnExpand.Visible := True;
  btnSep3.Visible := True;
  btnExport.Visible := True;
  btnSep4.Visible := True;

  cbPCOView.Width := 190;
  cbLotStatus.Width := cbPCOView.Width;
  cbSelectionsView.Width := cbPCOView.Width;
  cbProjectSetupView.Width := cbPCOView.Width;

  cbLotStatus.Left := cbPCOView.Left;
  cbSelectionsView.Left := cbPCOView.Left;
  cbProjectSetupView.Left := cbPCOView.Left;

  cbProjectSetupView.Top := cbPCOView.Top;
  cbProjectSetupView.ItemIndex := 0;

  FSchedulingView := True;

  UpdateDates;
  GetVariables;

  qryAllContacts.Close;
  qryAllContacts.Open;

  dmProdSchedule.qryFieldManager.Open;
  dmProdSchedule.qryDeliveryStage.Open;
  dmProdSchedule.qryPM.Open;

  qryPCTOrderProcess.Close;
  qryPCTOrderProcess.Open;

  dmProdSchedule.qryPCTDes.Open;
  dmProdSchedule.qryPreEng.Open;

  qryFieldManagersList.Close;
  qryFieldManagersList.Open;

  qryConstructionStatus.Close;
  qryConstructionStatus.Open;

  qryPCTDesigner.Open;
  qryPCTDesigner.Open;

  bDeliveryStatusDown := False;
  dmProdSchedule.qryDelStatus.Open;

  dmProdSchedule.adodshighlightDates.Close;
  dmProdSchedule.adodshighlightDates.Open;

  qryPCOStatus.Close;
  qryPCOStatus.Open;

  qryUserIDtoPM.Close;
  qryUserIDtoPM.Open;

  for I := 0 to tvCustomers.ColumnCount - 1 do
  begin
    tvCustomers.Columns[I].Visible := False;
  end;

  tvCustomersName.Visible := True;
  tvCustomersSales_Person.Visible := True;
  tvCustomersNext_Follow_Up.Visible := True;
  tvCustomersPermitRankingTotal.Visible := True;
  tvCustomersPermitRanking1.Visible := True;
  tvCustomersPermitRanking2.Visible := True;
  tvCustomersPermitRanking3.Visible := True;
  tvCustomersPermitRanking4.Visible := True;
  tvCustomersPermitRankingTotal.Visible := True;
  tvCustomersActive_Bid_Amount.Visible := True;
  tvCustomersActive_Sales_Amount.Visible := True;
  tvCustomersLast_24_mo_Finalized_Sales.Visible := True;
  tvCustomersLastFollowupComment.Visible := True;
  tvCustomersBusinessFolderLink.Visible := True;
  tvCustomersDocsAvailable.Visible := True;
  tvCustomersUsesAppliances.Visible := True;

  with tvCustomers.DataController.Filter do
  begin
    Clear;
    tvCustomers.DataController.Filter.AddItem(Root,tvCustomersSales_Person, foEqual,'PD','PD');
    tvCustomers.DataController.Filter.AddItem(Root,tvCustomersStatus, foNotLike, '%Closed%', 'Closed');
    Active := True;
  end;

  with tvProjectLog.DataController.Filter do
  begin
    Clear;
    Root.BoolOperatorKind := fboAND;
//    Root.AddItem(tvProjectLogStage, foNotEqual, '7 - Active', '7 - Active');
    Root.AddItem(tvProjectLogStage, foNotEqual, '8 - Project Complete', '8 - Project Complete');
    Root.AddItem(tvProjectLogStage, foNotEqual, '9 - Lost', '9 - Lost');
    Active := True;
  end;

  with tvFinalizePriority.DataController.Filter do
  begin
    Clear;
    Root.BoolOperatorKind := fboAnd;
    Root.AddItem(tvFinalizePriorityStage, foNotEqual,'1 - Unreleased','1 - Unreleased');
    Root.AddItem(tvFinalizePriorityStage, foNotEqual,'6 - Manufacturing','6 - Manufacturing');
    Root.AddItem(tvFinalizePriorityStage, foNotEqual,'7 - Shipped','7 - Shipped');
    Active := True;
  end;

  with tvDeliveryStatus.DataController.Filter do
  begin
    Clear;
    Root.BoolOperatorKind := fboAND;
    Root.AddItem(tvDeliveryStatusDeliveryStage, foNotEqual, '1 - Unreleased', '1 - Unreleased');
    Root.AddItem(tvDeliveryStatusDeliveryStage, foNotEqual, '5 - Delivered', '5 - Delivered');
    Active := True;
  end;

  cbSelectionsView.ItemIndex := 0;

  qryContractorList.Close;
  qryContractorList.Open;
  cbContractorDelivery.Properties.Items.Add('View All');
  cbContractorDelivery.Properties.Items.BeginUpdate;
  while not qryContractorList.Eof do
  begin
    cbContractorDelivery.Properties.Items.Add(qryContractorList.FieldByName('Contractor').AsString);
    qryContractorList.Next;
  end;
  cbContractorDelivery.Properties.Items.EndUpdate;
  cbContractorDelivery.ItemIndex := 0;

  tvMiscCharges.DataController.Filter.BeginUpdate;
  try
    tvMiscCharges.DataController.Filter.Root.Clear;
    tvMiscCharges.DataController.Filter.Root.AddItem
          (tvMiscChargesMiscStage, foNotEqual,'8- Payment Received', '8- Payment Received');
    tvMiscCharges.DataController.Filter.Root.AddItem
          (tvMiscChargeswoClass, foNotEqual,'MISC-W', 'MISC-W');
  finally
    tvMiscCharges.DataController.Filter.Active := True;
    tvMiscCharges.DataController.Filter.EndUpdate;
  end;

  tvLotStatus.DataController.Filter.BeginUpdate;
  try
    tvLotStatus.DataController.Filter.Root.Clear;
    tvLotStatus.DataController.Filter.Root.AddItem(tvLotStatusShipped, foEqual,NULL, 'Not Shipped');
    tvLotStatus.DataController.Filter.Root.AddItem(tvLotStatuspd_POApproval, foEqual,NULL, 'Not PO Posted Complete');
    tvLotStatus.DataController.Filter.Root.AddItem(tvLotStatuspd_POApproval, foEqual,NULL, 'Not PO Posted Complete');
    tvLotStatus.DataController.Filter.Root.AddItem(tvLotStatusLateChangeStatus, foNotEqual, 'Changes Needed', 'Changes Needed');
    tvLotStatus.DataController.Filter.Root.AddItem(tvLotStatusSelectionsProcessingStage, foNotEqual, '1 - Unreleased', '1 - Unreleased');
  finally
    tvLotStatus.DataController.Filter.Active := True;
    tvLotStatus.DataController.Filter.EndUpdate;
  end;

  tvProjectViewStage.DataController.Filter.BeginUpdate;
  try
    tvProjectViewStage.DataController.Filter.Root.Clear;
    tvProjectViewStage.DataController.Filter.Root.AddItem(tvProjectViewStageCurrentPCO, foEqual, 'Yes', 'Yes');
  finally
    tvProjectViewStage.DataController.Filter.Active := True;
    tvProjectViewStage.DataController.Filter.EndUpdate;
  end;

  tvMasterCabinetFiles.DataController.Filter.BeginUpdate;
  try
    tvMasterCabinetFiles.DataController.Filter.Root.Clear;
    tvMasterCabinetFiles.DataController.Filter.Root.AddItem(tvMasterCabinetFilesCurrentPCO, foEqual,'Yes', 'Yes');
  finally
    tvMasterCabinetFiles.DataController.Filter.Active := True;
    tvMasterCabinetFiles.DataController.Filter.EndUpdate;
  end;

  cbProjectList.ItemIndex := 0;

  SaveGridtoRegistry(tvCustomers);
  SaveGridToRegistry(tvProjectLog);
  SaveGridToRegistry(tvProjectViewStage);
  SaveGridToRegistry(tvProjectViewProject);
  SaveGridToRegistry(tvLotStatus);
  SaveGridToRegistry(tvMasterCabinetFiles);
  SaveGridToRegistry(tvPurchaseOrders);
  SaveGridToRegistry(tvMiscCharges);

  datFinalizePriority.Close;
  datFinalizePriority.CommandText := SQLDelvFinal;

  datDeliveryStatus.Close;
  datDeliveryStatus.CommandText := SQLDelvFinal;

  GetExceptionsCount;

  iniFileName := ExtractFilePath(Application.ExeName) + ExtractFileName(Application.ExeName);
  iniFileName := ChangeFileExt(iniFileName, '.ini');
  if FileExists(iniFileName) then
  begin
    iniFile := TiniFile.Create(iniFileName);
    FWorkOrderPrinter := iniFile.ReadString('Printers','WorkOrder','Error');
    FBarCodePrinter := iniFile.ReadString('Printers','BarCode','Error');
    iniFile.Free;
  end;

//  cbLotStatus.ItemIndex := 3;
  cbLotStatus.ItemIndex := 1;

//  for i := 0 to tvLotStatus.ColumnCount - 1 do
//  begin
//    tvLotStatus.Columns[i].Visible := False;
//  end;
//
//  tvLotStatusLotStatus.GroupIndex := -1;
//  tvLotStatusSelectionsProcessingStage.GroupIndex := 0;
//
//  tvLotStatusJobNum.Visible := True;
//  tvLotStatusContractor.Visible := True;
//  tvLotStatusProjectName.Visible := True;
//  tvLotStatusLotNum.Visible := True;
//  tvLotStatusProjectPlanName.Visible := True;
//  tvLotStatuspdRelease.Visible := True;
//  tvLotStatusSpecHome.Visible := True;
//  tvLotStatuspd_WeeksTillComm.Visible := True;
//  tvLotStatusSPLastComment.Visible := True;
//  tvLotStatusPMComments.Visible := True;
//  tvLotStatusPCONumber.Visible := True;
//  tvLotStatusVersion.Visible := True;
//  tvLotStatusBaseHouseAmount.Visible := True;
//  tvLotStatusCommitted_Delivery_Date.Visible := True;
//  tvLotStatusSite_Ready_Date.Visible := True;
//  tvLotStatuspd_LinkToPDF.Visible := True;
//  tvLotStatusSPNextFollowUp.Visible := True;

  for I := 0 to tvDeliveryStatus.ColumnCount - 1 do
  begin
    tvDeliveryStatus.Columns[i].Visible := False;
  end;
  tvDeliveryStatusJobNum.Visible :=True;
  tvDeliveryStatusPart.Visible :=True;
  tvDeliveryStatusRoleJobSuper.Visible :=True;
  tvDeliveryStatuspd_pctPM.Visible :=True;
  tvDeliveryStatusContractor.Visible :=True;
  tvDeliveryStatusProjectName.Visible :=True;
  tvDeliveryStatusBuildingNumber.Visible :=True;
  tvDeliveryStatusLot_Num.Visible :=True;
  tvDeliveryStatuspd_BuildSequence.Visible :=True;
  tvDeliveryStatuspd_Release.Visible :=True;
  tvDeliveryStatuspd_ConstructionReleaseDate.Visible :=True;
  tvDeliveryStatusPlan.Visible :=True;
  tvDeliveryStatusLateChangeStatus.Visible :=True;
  tvDeliveryStatusCalcScheduledFieldMeasure.Visible :=True;
  tvDeliveryStatusFinal_Field_Measure.Visible :=True;
  tvDeliveryStatusTheRealSelectionStatus.Visible :=True;
  tvDeliveryStatuspd_ConstructionStatus.Visible :=True;
  tvDeliveryStatusCommitted_Delivery_Qualifier.Visible :=True;
  tvDeliveryStatusSite_Ready_Date.Visible :=True;
  tvDeliveryStatusStorageToCommit.Visible :=True;
  tvDeliveryStatusRequest_New_CDD.Visible :=True;
  tvDeliveryStatusCommitted_Delivery_Date.Visible :=True;
  tvDeliveryStatuspd_Comments.Visible :=True;
  FSchedulingView := True;
  btnSchedulingView.Caption := 'Delivery View';
  SaveGridToRegistry(tvDeliveryStatus);

  cbPCOView.ItemIndex := 0;

  if qryPCTDesigner.Locate('UserID',gasBinder.UserID,[]) then
  begin
    cxTabControl1.TabIndex := 8;
    cxTabControl1.OnChange(Self);
  end
  else
    cxTabControl1.TabIndex := 6;

  for i := 0 to tvFinalizePriority.ColumnCount - 1 do
  begin
    tvFinalizePriority.Columns[i].Visible := False;
    tvFinalizePriority.Columns[i].SortOrder := TcxDataSortOrder.soNone;
  end;

  tvFinalizePriorityJobNum.Visible := True;
  tvFinalizePriorityPart.Visible := True;
  tvFinalizePrioritypd_pctPM.Visible := True;
  tvFinalizePriorityPMTaskHours.Visible := True;
  tvFinalizePriorityProjectName.Visible := True;
  tvFinalizePriorityLot_Num.Visible := True;
  tvFinalizePriorityProjectPlan	.Visible := True;
  tvFinalizePrioritypd_Release.Visible := True;
  tvFinalizePriorityBuildingNumber.Visible := True;
  tvFinalizePriorityLayout.Visible := True;
  tvFinalizePriorityMasterCabinetFile.Visible := True;
  tvFinalizePriorityPCONumberStatus.Visible := True;
  tvFinalizePrioritypd_Priority.Visible := True;
  tvFinalizePriorityLateChangeStatus.Visible := True;
  tvFinalizePriorityCalcScheduledFieldMeasure.Visible := True;
  tvFinalizePriorityScheduled_For_Measure.Visible := True;
  tvFinalizePriorityFinal_Field_Measure.Visible := True;
  tvFinalizePrioritySiteConcernsComplete.Visible := True;
  tvFinalizePriorityContract_Complete.Visible := True;
  tvFinalizePriorityGreen_Folder_Completed.Visible := True;
  tvFinalizePriorityFinalized_Sales_Amount.Visible := True;
  tvFinalizePrioritySiteReadyweeks.Visible := True;
  tvFinalizePrioritypd_WeeksTillComm.Visible := True;
  tvFinalizePriorityTheRealSelectionStatus.Visible := True;
  tvFinalizePriorityPMComments.Visible := True;

  tvFinalizePrioritySite_Ready_Date.SortOrder := TcxDataSortOrder.soAscending;

  SaveGridToRegistry(tvFinalizePriority);

  iTabindex := cxTabControl1.TabIndex;
  Toolbar1.SetFocus;
end;

procedure TfrmProdSchedule.SalesActivityReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmProductionSalesActivityReport.exe');
end;

procedure TfrmProdSchedule.SalesIssuesSummaryReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmProductionSalesIssuesSummaryReport.exe');
end;

procedure TfrmProdSchedule.SalesOverviewReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmSalesOverview.exe');
end;

procedure TfrmProdSchedule.SalesReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmProductionSalesReport.exe');
end;

procedure TfrmProdSchedule.SelectionHoldMoveDates1Click(Sender: TObject);
var
  frmMoveSelectionHoldJobs: TfrmMoveSelectionHoldJobs;
begin
  inherited;
  frmMoveSelectionHoldJobs := TfrmMoveSelectionHoldJobs.Create(self);
  try
    frmMoveSelectionHoldJobs.ShowModal;
  finally
    frmMoveSelectionHoldJobs.Release;
  end;
end;

procedure TfrmProdSchedule.SelectionsCompleteReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmSelectionsCompleteAuditReport.exe');
end;

procedure TfrmProdSchedule.SelectionsDefaultView;
var
  i: integer;
  fci1, fci2: TcxFilterCriteriaItemList;
begin
  with tvSelectionsProcess.DataController.Filter do
  begin
    Clear;
    Root.BoolOperatorKind := fboAND;
    Root.AddItem(tvSelectionsProcessMeetingRequiredBox,foEqual,'True','Yes');
    fci1 := Root.AddItemList(fboOR);
    fci1.AddItem(tvSelectionsProcessPart, foEqual, 'A', 'A');
    fci1.AddItem(tvSelectionsProcessPart, foEqual, '' , 'Blank');
    fci2 := Root.AddItemList(fboOR);
    fci2.AddItem(tvSelectionsProcessSelectionsStage, foLike, '0%','0 - Late Changes');
    fci2.AddItem(tvSelectionsProcessSelectionsStage, foLike, '2%','Stage 2');
    Active := True;
  end;

  for i := 0 to tvSelectionsProcess.ColumnCount - 1 do
  begin
    tvSelectionsProcess.Columns[i].Visible := False;
  end;

  tvSelectionsProcessJobNum.Visible := True;
  tvSelectionsProcessProjectName.Visible := True;
  tvSelectionsProcessPCONumberStatus.Visible := True;
  tvSelectionsProcessPCTDesigner.Visible := True;
  tvSelectionsProcessBuildingNumber.Visible := True;
  tvSelectionsProcessLot_Num.Visible := True;
  tvSelectionsProcessSpecHome.Visible := True;
  tvSelectionsProcessPlan.Visible := True;
  tvSelectionsProcessArchitecturalLayout.Visible := True;
  tvSelectionsProcessCustomerCutOff.Visible := True;
  tvSelectionsProcessContractorSelectionsCutOff.Visible := True;
  tvSelectionsProcesspd_CustomerMeeting.Visible := True;
  tvSelectionsProcessSiteReadyWeeks.Visible := True;
  tvSelectionsProcessCommittedDeliveryWeek.Visible := True;
  tvSelectionsProcessDaysInSelectionsStage.Visible := True;
  tvSelectionsProcessRevisionStatus.Visible := True;
  tvSelectionsProcessCurrentAmount.Visible := True;
  tvSelectionsProcessCabinetUpgradeSold.Visible := True;
  tvSelectionsProcessNotes.Visible := True;
  tvSelectionsProcessNextFollowUpComments.Visible := True;
  tvSelectionsProcessNextFollowUp.Visible := True;
  tvSelectionsProcessSelectionsStatus.Visible := True;

  tvSelectionsProcessSelectionsStage.GroupIndex := 0;
  tvSelectionsProcessContractor.GroupIndex := -1;
  tvSelectionsProcessProjectName.GroupIndex := -1;
  tvSelectionsProcessSpecHome.SortOrder := TcxDataSortOrder.soAscending;
//  tvSelectionsProcessSite_Ready_Date.SortOrder := TcxDataSortOrder.soAscending;
  SaveGridToRegistry(tvSelectionsProcess);
end;

procedure TfrmProdSchedule.SelectionsMeetingView;
var
  i: integer;
  fci1, fci2: TcxFilterCriteriaItemList;
begin
  with tvSelectionsProcess.DataController.Filter do
  begin
    Clear;
    Root.BoolOperatorKind := fboAND;
    Root.AddItem(tvSelectionsProcessShipped, foEqual, NULL, 'Blank');
    Root.AddItem(tvSelectionsProcessMeetingRequiredBox,foEqual,'True','Yes');

    fci1 := Root.AddItemList(fboOR);
    fci1.AddItem(tvSelectionsProcessPart, foEqual, 'A', 'A');
    fci1.AddItem(tvSelectionsProcessPart, foEqual, '' , 'Blank');
    fci2 := Root.AddItemList(fboOR);
    fci2.AddItem(tvSelectionsProcessSelectionsStage, foLike, '2%','Stage 2');
    Active := True;
  end;

  for i := 0 to tvSelectionsProcess.ColumnCount - 1 do
  begin
    tvSelectionsProcess.Columns[i].Visible := False;
  end;

  tvSelectionsProcessSelectionsStage.GroupIndex := -1;
  tvSelectionsProcessContractor.GroupIndex := 0;
  tvSelectionsProcessProjectName.GroupIndex := 1;
  tvSelectionsProcessSite_Ready_Date.SortOrder := TcxDataSortOrder.soAscending;

  tvSelectionsProcessJobNum.Visible := True;
  tvSelectionsProcessProjectName.Visible := True;
  tvSelectionsProcessPCTDesigner.Visible := True;
  tvSelectionsProcessBuildingNumber.Visible := True;
  tvSelectionsProcessLot_Num.Visible := True;
  tvSelectionsProcessSpecHome.Visible := True;
  tvSelectionsProcessPlan.Visible := True;
  tvSelectionsProcessCustomerCutOff.Visible := True;
  tvSelectionsProcessContractorSelectionsCutOff.Visible := True;
  tvSelectionsProcesspd_CustomerMeeting.Visible := True;
  tvSelectionsProcessSelectionsStage.Visible := True;
  tvSelectionsProcessDaysInSelectionsStage.Visible := True;
  tvSelectionsProcessRevisionNumber.Visible := True;
  tvSelectionsProcessRevisionStatus.Visible := True;
  tvSelectionsProcessRevisionStatusDate.Visible := True;
  tvSelectionsProcessNotes.Visible := True;
  tvSelectionsProcessCommittedDeliveryWeek.Visible := True;
  tvSelectionsProcessSiteReadyWeeks.Visible := True;
  tvSelectionsProcessSelectionsStatus.Visible := True;
  tvSelectionsProcessDaysFromBuyerNotification.Visible := True;
  tvSelectionsProcesspd_Release.Visible := True;
end;

procedure TfrmProdSchedule.SelectionsStages1Click(Sender: TObject);
var
  frmSelectionsStage: TfrmSelectionsStage;
begin
  inherited;
  frmSelectionsStage := TfrmSelectionsStage.Create(self);
  try
    frmSelectionsStage.ShowModal;
  finally
    frmSelectionsStage.Release;
    if cxTabControl1.TabIndex = 7 then btnRefreshGrid.Click;
  end;
end;

procedure TfrmProdSchedule.SelectionsTrumarkView;
var
  i: integer;
begin
  tvSelectionsProcess.DataController.Filter.BeginUpdate;
  try
    tvSelectionsProcess.DataController.Filter.Root.Clear;
    tvSelectionsProcess.DataController.Filter.Root.AddItem
          (tvSelectionsProcessContractor, foEqual, 'Trumark Homes','Trumark');
  finally
    tvSelectionsProcess.DataController.Filter.Active := True;
    tvSelectionsProcess.DataController.Filter.EndUpdate;
  end;

  for i := 0 to tvSelectionsProcess.ColumnCount - 1 do
  begin
    tvSelectionsProcess.Columns[i].Visible := False;
  end;

  tvSelectionsProcessSelectionsStage.GroupIndex := -1;
  tvSelectionsProcessProjectName.GroupIndex := 0;
  tvSelectionsProcesspd_Release.GroupIndex := 1;
  tvSelectionsProcessSite_Ready_Date.SortOrder := TcxDataSortOrder.soAscending;

  tvSelectionsProcessJobNum.Visible := True;
  tvSelectionsProcessPart.Visible := True;
  tvSelectionsProcesspd_Release.Visible := True;
  tvSelectionsProcessBuildingNumber.Visible := True;
  tvSelectionsProcessLot_Num.Visible := True;
  tvSelectionsProcessPlan.Visible := True;
  tvSelectionsProcessCustomerName.Visible := True;
  tvSelectionsProcesspd_ContractedDate.Visible := True;
  tvSelectionsProcessCustomerCutOff.Visible := True;
  tvSelectionsProcessDaysCustomerCutOff.Visible := True;
  tvSelectionsProcessPOPostedComplete.Visible := True;
  tvSelectionsProcessContractorSelectionsCutOff.Visible := True;
  tvSelectionsProcessSite_Ready_Date.Visible := True;
  tvSelectionsProcessCommitted_Delivery_Date.Visible := True;
  tvSelectionsProcesspd_COE.Visible := True;
  tvSelectionsProcessSelectionsStatus.Visible := True;

  tvSelectionsProcessJobNum.Index := 0;
  tvSelectionsProcessPart.Index := 1;
  tvSelectionsProcesspd_Release.Index := 2;
  tvSelectionsProcessBuildingNumber.Index := 3;
  tvSelectionsProcessLot_Num.Index := 4;
  tvSelectionsProcessPlan.Index := 5;
  tvSelectionsProcessCustomerName.Index := 6;
  tvSelectionsProcesspd_ContractedDate.Index := 7;
  tvSelectionsProcessDaysCustomerCutOff.Index := 8;
  tvSelectionsProcessPOPostedComplete.Index := 9;
  tvSelectionsProcessCustomerCutOff.Index := 10;
  tvSelectionsProcessContractorSelectionsCutOff.Index := 11;
  tvSelectionsProcessSite_Ready_Date.Index := 12;
  tvSelectionsProcessCommitted_Delivery_Date.Index := 13;
  tvSelectionsProcesspd_COE.Index := 14;
  tvSelectionsProcessSelectionsStatus.Index := 15;

end;

procedure TfrmProdSchedule.ShowLotStatusColumns;
var
  i : integer;
  AItemList: TcxFilterCriteriaItemList;
begin
  for i := 0 to tvLotStatus.ColumnCount - 1 do
  begin
    tvLotStatus.Columns[i].Visible := False;
  end;

  if cbLotStatus.ItemIndex = 0 then
  begin
    tvLotStatusLotStatus.GroupIndex := 0;
    tvLotStatuspd_WeeksTillComm.GroupIndex := -1;

    tvLotStatusProjectName.Visible := True;
    tvLotStatusJobName.Visible := True;
    tvLotStatusJobNum.Visible := True;
    tvLotStatusBuildingNumber.Visible := True;
    tvLotStatusLotNum.Visible := True;
    tvLotStatusProjectPlanName.Visible := True;
    tvLotStatusElevation.Visible := True;
    tvLotStatusLayout.Visible := True;
    tvLotStatusGarageLocation.Visible := True;
    tvLotStatuspdRelease.Visible := True;
    tvLotStatuspdBuildSequence.Visible := True;
    tvLotStatusStreetNum.Visible := True;
    tvLotStatusStreetName.Visible := True;
    tvLotStatusLFSIZE.Visible := True;
    tvLotStatusSalesAmount.Visible := True;
    tvLotStatusFinalizedSalesAmount.Visible := True;
    tvLotStatusPCONumber.Visible := True;
    tvLotStatusApprovedDrawings.Visible := True;
    tvLotStatusSelector.Visible := True;
    tvLotStatusBillingSheet.Visible := True;

    with tvLotStatus.DataController.Filter do
    begin
      Clear;
      Root.BoolOperatorKind := fboAND;
      Root.AddItem(tvLotStatusLotStatus, foNotEqual, '1-Unreleased', '1-Unreleased');
      Root.AddItem(tvLotStatusLotStatus, foNotEqual, '6-Finalized', '6-Finalized');
      Active := True;
    end;
  end
  else
  {$region 'remove'}
//  if cbLotStatus.ItemIndex = 1 then
//  begin
//    tvLotStatusProjectName.Visible := True;
//    tvLotStatusJobName.Visible := True;
//    tvLotStatusJobNum.Visible := True;
//    tvLotStatusBuildingNumber.Visible := True;
//    tvLotStatusLotNum.Visible := True;
//    tvLotStatusProjectPlanName.Visible := True;
//    tvLotStatusElevation.Visible := True;
//    tvLotStatusLayout.Visible := True;
//    tvLotStatusGarageLocation.Visible := True;
//    tvLotStatuspdRelease.Visible := True;
//    tvLotStatuspdBuildSequence.Visible := True;
//    tvLotStatusStreetNum.Visible := True;
//    tvLotStatusStreetName.Visible := True;
//    tvLotStatusLFSIZE.Visible := True;
//    tvLotStatusSalesAmount.Visible := True;
//    tvLotStatusFinalizedSalesAmount.Visible := True;
//    tvLotStatuspdConstructionReleaseDate.Visible := True;
//    tvLotStatusVersion.Visible := True;
//    tvLotStatusCabOptionsVersion.Visible := True;
//    tvLotStatusAppSinkCTVersion.Visible := True;
//    tvLotStatusPCONumber.Visible := True;
//    tvLotStatusApprovedDrawings.Visible := True;
//    tvLotStatusSelector.Visible := True;
//    tvLotStatusBillingSheet.Visible := True;
//
//    with tvLotStatus.DataController.Filter do
//    begin
//      Clear;
//      Root.BoolOperatorKind := fboAND;
//      Root.AddItem(tvLotStatusLotStatus, foNotEqual, '1-Unreleased', '1-Unreleased');
//      Root.AddItem(tvLotStatusLotStatus, foNotEqual, '6-Finalized', '6-Finalized');
//      Active := True;
//    end;
//  end
//  else
//  if cbLotStatus.ItemIndex = 2 then
//  begin
//    tvLotStatusJobNum.Visible := True;
//    tvLotStatusProjectName.Visible := True;
//    tvLotStatusBuildingNumber.Visible := True;
//    tvLotStatusLotNum.Visible := True;
//    tvLotStatusProjectPlanName.Visible := True;
//    tvLotStatuspdRelease.Visible := True;
//    tvLotStatusBaseHouseAmount.Visible := True;
//    tvLotStatuspd_SelectionsStage.Visible := True;
//    tvLotStatuspd_SentPODocs.Visible := True;
//    tvLotStatuspd_PODueDate.Visible := True;
//    tvLotStatuspd_POApproval.Visible := True;
//    tvLotStatusGreen_Folder_Completed.Visible := True;
//    tvLotStatusFinalized_Sales.Visible := True;
//    tvLotStatusLFSIZE.Visible := True;
//    tvLotStatusSalesAmount.Visible := True;
//    tvLotStatusFinalizedSalesAmount.Visible := True;
//    tvLotStatusCommitted_Delivery_Date.Visible := True;
//    tvLotStatusSite_Ready_Date.Visible := True;
//    tvLotStatusLastComment.Visible := True;
//    tvLotStatusJobFolderLink.Visible := True;
//    tvLotStatuspd_LinkToPDF.Visible := True;
//    tvLotStatusPCONumber.Visible := True;
//    tvLotStatusApprovedDrawings.Visible := True;
//    tvLotStatusSelector.Visible := True;
//    tvLotStatusBillingSheet.Visible := True;
//
//    with tvLotStatus.DataController.Filter do
//    begin
//      Clear;
//      Root.BoolOperatorKind := fboAND;
//      Root.AddItem(tvLotStatusLotStatus, foNotEqual, '1-Unreleased', '1-Unreleased');
//      Root.AddItem(tvLotStatusLotStatus, foNotEqual, '6-Finalized', '6-Finalized');
//      Active := True;
//    end;
//  end
//  else
//  if cbLotStatus.ItemIndex = 3 then
//  begin
//    tvLotStatusLotStatus.GroupIndex := -1;
//    tvLotStatuspd_WeeksTillComm.GroupIndex := 0;
//    tvLotStatusJobNum.Visible := True;
//    tvLotStatusProjectName.Visible := True;
//    tvLotStatusBuildingNumber.Visible := True;
//    tvLotStatusLotNum.Visible := True;
//    tvLotStatusProjectPlanName.Visible := True;
//    tvLotStatuspdRelease.Visible := True;
//    tvLotStatusBaseHouseAmount.Visible := True;
//    tvLotStatuspd_SelectionsStage.Visible := True;
//    tvLotStatuspd_SentPODocs.Visible := True;
//    tvLotStatuspd_PODueDate.Visible := True;
//    tvLotStatuspd_POApproval.Visible := True;
//    tvLotStatusGreen_Folder_Completed.Visible := True;
//    tvLotStatusFinalized_Sales.Visible := True;
//    tvLotStatusLFSIZE.Visible := True;
//    tvLotStatusSalesAmount.Visible := True;
//    tvLotStatusFinalizedSalesAmount.Visible := True;
//    tvLotStatusCommitted_Delivery_Date.Visible := True;
//    tvLotStatusSite_Ready_Date.Visible := True;
//    tvLotStatusLastComment.Visible := True;
//    tvLotStatusJobFolderLink.Visible := True;
//    tvLotStatuspd_LinkToPDF.Visible := True;
//    tvLotStatusPCONumber.Visible := True;
//    tvLotStatusApprovedDrawings.Visible := True;
//    tvLotStatusSelector.Visible := True;
//    tvLotStatusBillingSheet.Visible := True;
//
//    tvLotStatus.DataController.Filter.BeginUpdate;
//    try
//      tvLotStatus.DataController.Filter.Root.Clear;
//      tvLotStatus.DataController.Filter.Root.AddItem(tvLotStatusShipped, foEqual,NULL, 'Not Shipped');
//      tvLotStatus.DataController.Filter.Root.AddItem(tvLotStatuspd_POApproval, foEqual,NULL, 'Not PO Posted Complete');
//    finally
//      tvLotStatus.DataController.Filter.Active := True;
//      tvLotStatus.DataController.Filter.EndUpdate;
//    end;
//  end
//  else
//  if cbLotStatus.ItemIndex = 4 then
  {$endregion}
  if cbLotStatus.ItemIndex = 1 then
  begin
    tvLotStatusLotStatus.GroupIndex := -1;
    tvLotStatusSelectionsProcessingStage.GroupIndex := 0;

    tvLotStatusJobNum.Visible := True;
    tvLotStatusContractor.Visible := True;
    tvLotStatusProjectName.Visible := True;
    tvLotStatusLotNum.Visible := True;
    tvLotStatusProjectPlanName.Visible := True;
    tvLotStatuspdRelease.Visible := True;
    tvLotStatusSpecHome.Visible := True;
    tvLotStatuspd_WeeksTillComm.Visible := True;
    tvLotStatusSPLastComment.Visible := True;
    tvLotStatusPMComments.Visible := True;
    tvLotStatusPCONumber.Visible := True;
    tvLotStatusVersion.Visible := True;
    tvLotStatusBaseHouseAmount.Visible := True;
    tvLotStatusCommitted_Delivery_Date.Visible := True;
    tvLotStatusSite_Ready_Date.Visible := True;
    tvLotStatuspd_LinkToPDF.Visible := True;
    tvLotStatusSPNextFollowUp.Visible := True;

    tvLotStatus.DataController.Filter.BeginUpdate;
    try
      tvLotStatus.DataController.Filter.Root.Clear;
      AItemList := tvLotStatus.DataController.Filter.Root.AddItemList(fboAnd);
      AItemList.AddItem(tvLotStatuspd_POApproval, foEqual, NULL, 'Not PO Posted Complete');
      AItemList.AddItem(tvLotStatusSelectionsProcessingStage, foNotEqual, '1 - Unreleased', '1 - Unreleased');
      AItemList := tvLotStatus.DataController.Filter.Root.AddItemList(fboOr);
      AItemList.AddItem(tvLotStatusPart, foEqual, 'A', 'A');
      AItemList.AddItem(tvLotStatusPart, foEqual, '' , 'Blank');
    finally
      tvLotStatus.DataController.Filter.Active := True;
      tvLotStatus.DataController.Filter.EndUpdate;
    end;
  end;
  tvLotStatus.DataController.Groups.FullExpand;
end;

procedure TfrmProdSchedule.ShowProjectSetup;
begin
  if cbProjectSetupView.ItemIndex = 0 then
  begin
    lvProdSchedule.GridView := tvProjectViewStage;
    if not(qryProjectSetupStage.Active) then qryProjectSetupStage.Open;
  end
  else
  if cbProjectSetupView.ItemIndex = 1 then
  begin
    lvProdSchedule.GridView := tvProjectViewProject;
    if not(qryProjectSetupProject.Active) then qryProjectSetupProject.Open;
  end
end;

procedure TfrmProdSchedule.SIteConcerns1Click(Sender: TObject);
var
  iRecordID : integer;
  sJobID: String;
  frmProductionSiteIssues: TfrmProductionSiteIssues;
begin
  inherited;
  if tvFinalizePriority.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crSQLWait;
  iRecordID := tvFinalizePriority.Controller.SelectedRecords[0].RecordIndex;
  sJobID :=  VarToStr(tvFinalizePriority.DataController.GetValue(iRecordID, tvFinalizePriorityID.Index));

  frmProductionSiteIssues := TfrmProductionSiteIssues.Create(Self);
  try
    frmProductionSiteIssues.JobID := StrToIntDef(sJobID,0);
    frmProductionSiteIssues.UserID := gasBinder.UserID;
    frmProductionSiteIssues.ShowModal;
  finally
    frmProductionSiteIssues.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.SiteConcernsSummaryReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmProductionSiteConcernsSummaryReport.exe');
end;

procedure TfrmProdSchedule.SiteIssuesReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmProductionSiteConcernsReport.exe');
end;

procedure TfrmProdSchedule.StartGridLoadTime;
begin
  inherited;
  StartTime       := Time;
  pctSecureStatusBar.Panels.Items[1].Text := 'Loading grid...';
  pctSecureStatusBar.Repaint;
  Screen.Cursor   := crSQLWait;
end;

procedure TfrmProdSchedule.EndGridLoadTime;
begin
  inherited;
  Screen.Cursor:= crDefault;
  TotalTime:= SecondsBetween(StartTime, Time);
  pctSecureStatusBar.Panels.Items[1].Text:= ('Grid loaded in '
     + IntToStr(TotalTime) + ' seconds');
  pctSecureStatusBar.Repaint;
end;

procedure TfrmProdSchedule.UpdateDates;
var
  sToday : String;
begin
  screen.Cursor := crHourglass;
  sToday := DateToStr(Now);
  //Calculate days between COMMITTED DELVERY AND GFC - CLEAR
  spProductionDaysBetween.ExecProc;
  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.GetVariables;
begin
  with dmProdSchedule.qryVar do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Date_Variables WHERE GridField like ''SelectionsComplete'' ');
    Open;
    sSelCompY := StrToInt(FieldValues['Yellow']);
    sSelCompO := StrToInt(FieldValues['Orange']);
    sSelCompR := StrToInt(FieldValues['Red']);
  end;
end;

procedure TfrmProdSchedule.FieldMeasureRequired1Click(Sender: TObject);
var
  frmFieldMeasureRequired: TfrmFieldMeasureRequired;
begin
  inherited;
  frmFieldMeasureRequired := TfrmFieldMeasureRequired.Create(Self);
  try
    frmFieldMeasureRequired.ShowModal;
  finally
    frmFieldMeasureRequired.Release;
  end;
end;

procedure TfrmProdSchedule.FilterData;
begin
  StartGridLoadTime;

  {$region 'Tab 7 Delivery Status'}
  if cxTabControl1.TabIndex = 7 then
  begin
    //CONTRACTOR
    datDeliveryStatus.Filter := '';
    if (cbProjectList.Text = 'View All') or (cbProjectList.Text = 'No Projects') then
    begin
      if cbContractorDelivery.Text = 'View All' then
        datDeliveryStatus.Filtered := False
      else
      begin
        datDeliveryStatus.Filter := ' Contractor = '+QuotedStr(cbContractorDelivery.Text);
        datDeliveryStatus.Filtered := True;
      end;

      dxComponentPrinter1Link1.ReportTitle.Text := 'Delivery Schedule for: ' + cbContractorDelivery.Text ;
    //CONTRACTOR AND OWNER
    end
    else
    begin
      if cbContractorDelivery.Text = 'View All' then
        datDeliveryStatus.Filter := ' ProjectName = '+QuotedStr('')
      else
      begin
        datDeliveryStatus.Filter :=
          ' Contractor = '+QuotedStr(cbContractorDelivery.Text)
           + ' AND ProjectName = '+QuotedStr(cbProjectList.Text);
        datDeliveryStatus.Filtered := True;
      end;
    end;
    dxComponentPrinter1Link1.ReportTitle.Text := 'Delivery Schedule for: ' + cbContractorDelivery.Text + ';    Project: '+ cbProjectList.Text  ;
  end
  else
  {$endregion}

  {$region 'Tab 8 - Cabinet Selections'}
  //CABINET SELECTIONS DATA
  if cxTabControl1.TabIndex = 8 then
  begin
    //CONTRACTOR
    if (cbProjectList.Text = 'View All') or (cbProjectList.Text = 'No Projects') then
    begin
      if cbContractorDelivery.Text = 'View All' then
        dmProdSchedule.qrySelections.Filtered := False
      else
      begin
        dmProdSchedule.qrySelections.Filter := ' Contractor = '+QuotedStr(cbContractorDelivery.Text);
        dmProdSchedule.qrySelections.Filtered := True;
      end;

      dxComponentPrinter1Link1.ReportTitle.Text := 'Cabinet Selections for: ' + cbContractorDelivery.Text ;
    //CONTRACTOR AND OWNER
    end
    else
    begin
      if cbContractorDelivery.Text = 'View All' then
        dmProdSchedule.qrySelections.Filter := ' ProjectName = '+QuotedStr(cbProjectList.Text)
      else
      begin
        dmProdSchedule.qrySelections.Filter :=
          ' Contractor = '+QuotedStr(cbContractorDelivery.Text)
             + ' AND ProjectName = '+QuotedStr(cbProjectList.Text);
        dmProdSchedule.qrySelections.Filtered := True;
      end;
    end;
    dxComponentPrinter1Link1.ReportTitle.Text := 'Cabinet Selections for: ' + cbContractorDelivery.Text + ';    Project: '+ cbProjectList.Text  ;
  end;
  {$endregion}

  btnExpand.Click;
  EndGridLoadTime;
end;

procedure TfrmProdSchedule.FinalExcludePL;
begin
  tvFinalizePriorityApplianceStage.Visible := False;
  tvFinalizePriorityApplianceLotStatus.Visible := False;
  tvFinalizePriorityCounterTopStage.Visible := False;
  tvFinalizePriorityCounterTopLotStatus.Visible := False;
  tvFinalizePriorityTileStage.Visible := False;
  tvFinalizePriorityTileLotStatus.Visible := False;
  tvFinalizePriorityWoodStage.Visible := False;
  tvFinalizePriorityWoodLotStatus.Visible := False;
  tvFinalizePriorityCarpetStage.Visible := False;
  tvFinalizePriorityCarpetLotStatus.Visible := False;
  tvFinalizePriorityWindowStage.Visible := False;
  tvFinalizePriorityWindowLotStatus.Visible := False;

  tvFinalizePriorityApplianceStage.VisibleForCustomization := False;
  tvFinalizePriorityApplianceLotStatus.VisibleForCustomization := False;
  tvFinalizePriorityCounterTopStage.VisibleForCustomization := False;
  tvFinalizePriorityCounterTopLotStatus.VisibleForCustomization := False;
  tvFinalizePriorityTileStage.VisibleForCustomization := False;
  tvFinalizePriorityTileLotStatus.VisibleForCustomization := False;
  tvFinalizePriorityWoodStage.VisibleForCustomization := False;
  tvFinalizePriorityWoodLotStatus.VisibleForCustomization := False;
  tvFinalizePriorityCarpetStage.VisibleForCustomization := False;
  tvFinalizePriorityCarpetLotStatus.VisibleForCustomization := False;
  tvFinalizePriorityWindowStage.VisibleForCustomization := False;
  tvFinalizePriorityWindowLotStatus.VisibleForCustomization := False;

  datFinalizePriority.Close;
  datFinalizePriority.CommandText := SQLDelvFinal;
  datFinalizePriority.Open;
//  cxTabControl1.OnChange(Self);
end;

procedure TfrmProdSchedule.FinalIncludePL;
begin
  tvFinalizePriorityApplianceStage.Visible := True;
  tvFinalizePriorityApplianceLotStatus.Visible := True;
  tvFinalizePriorityCounterTopStage.Visible := True;
  tvFinalizePriorityCounterTopLotStatus.Visible := True;
  tvFinalizePriorityTileStage.Visible := True;
  tvFinalizePriorityTileLotStatus.Visible := True;
  tvFinalizePriorityWoodStage.Visible := True;
  tvFinalizePriorityWoodLotStatus.Visible := True;
  tvFinalizePriorityCarpetStage.Visible := True;
  tvFinalizePriorityCarpetLotStatus.Visible := True;
  tvFinalizePriorityWindowStage.Visible := True;
  tvFinalizePriorityWindowLotStatus.Visible := True;

  tvFinalizePriorityApplianceStage.VisibleForCustomization := True;
  tvFinalizePriorityApplianceLotStatus.VisibleForCustomization := True;
  tvFinalizePriorityCounterTopStage.VisibleForCustomization := True;
  tvFinalizePriorityCounterTopLotStatus.VisibleForCustomization := True;
  tvFinalizePriorityTileStage.VisibleForCustomization := True;
  tvFinalizePriorityTileLotStatus.VisibleForCustomization := True;
  tvFinalizePriorityWoodStage.VisibleForCustomization := True;
  tvFinalizePriorityWoodLotStatus.VisibleForCustomization := True;
  tvFinalizePriorityCarpetStage.VisibleForCustomization := True;
  tvFinalizePriorityCarpetLotStatus.VisibleForCustomization := True;
  tvFinalizePriorityWindowStage.VisibleForCustomization := True;
  tvFinalizePriorityWindowLotStatus.VisibleForCustomization := True;

  datFinalizePriority.Close;
  datFinalizePriority.CommandText := SQLDelvFinalwithPL;
  datFinalizePriority.Open;
//  cxTabControl1.OnChange(Self);
end;

procedure TfrmProdSchedule.FinalizedSalesReport1Click(Sender: TObject);
begin
  inherited;
  screen.Cursor := crHourGlass;
  LaunchReports('gmFinalizedSales.exe');
  screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.Finish1Click(Sender: TObject);
var
  frmFinishes: TfrmFinishes;
begin
  inherited;
  frmFinishes := TfrmFinishes.Create(Self);
  try
    frmFinishes.ShowModal;
  finally
    frmFinishes.Release;
  end;
end;

procedure TfrmProdSchedule.FinishesGroup1Click(Sender: TObject);
var
  frmFinishesGroup: TfrmFinishesGroup;
begin
  inherited;
  frmFinishesGroup := TfrmFinishesGroup.Create(Self);
  try
    frmFinishesGroup.ShowModal;
  finally
    frmFinishesGroup.Release;
  end;
end;

procedure TfrmProdSchedule.tvCustomerPricingCustomDrawGroupCell(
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

procedure TfrmProdSchedule.tvDeliveryStatusCabinet_DeliveryGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
var
  sComDel: String;
begin
  inherited;
  sDelStat := VarToStr(ARecord.Values[tvDeliveryStatusCommitted_Delivery_Qualifier.Index]);
  sComDel  := VarToStr(ARecord.Values[tvDeliveryStatusCommitted_Delivery_Date.Index]);

  if ((sDelStat = 'Confirmed') or (sDelStat = 'Reschedule')) then AText := sComDel else AText := '';
end;

procedure TfrmProdSchedule.tvDeliveryStatusCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  iItemIndex, iRecordID, iJobID: Integer;
  frmProjectDetails: TfrmProjectDetails;
  frmSchedulingDEF: TfrmSchedulingDEF;
  StartTime: TDateTime;
  sProject, sStage: String;
begin
  inherited;
  //LAUNCH Selections Schedule Form
  if tvDeliveryStatus.Controller.SelectedRecordCount < 1 then exit;

  StartTime := Now;
  Self.ShowStatusMsg('Loading Grid...');

  iRecordID := tvDeliveryStatus.Controller.SelectedRecords[0].RecordIndex;
  sJobID    := VarToStr(tvDeliveryStatus.DataController.GetValue(iRecordID, tvDeliveryStatusID.Index));
  sProject  := VarToStr(tvDeliveryStatus.DataController.GetValue(iRecordID, tvDeliveryStatusOwner.Index));
  sStage    := VarToStr(tvDeliveryStatus.DataController.GetValue(iRecordID, tvDeliveryStatusDeliveryStage.Index));

  if AButton = mbLeft then
  begin
    iItemIndex:= ACellViewInfo.Item.Index;
    if (UpperCase(TcxGridDBTableView(Sender).Columns[iItemIndex].DataBinding.FieldName) = 'PD_SELECTIONSSTAGE') then
    begin
      Screen.Cursor := crSQLWait;
      try
        if frmSelectionsSchedForm = nil then Application.CreateForm(TfrmSelectionsSchedForm, frmSelectionsSchedForm);
        frmSelectionsSchedForm.sJobID   := self.sJobID;
        frmSelectionsSchedForm.sProject := self.sProject;
        frmSelectionsSchedForm.ShowModal;
      finally
        FreeAndNil(frmSelectionsSchedForm);
        //UpdateStages;
        qryAllContacts.Close;
        qryAllContacts.Open;
        btnRefreshGrid.Click;
        tvDeliveryStatus.DataController.DataSet.Locate('ID', sJobID,[]);
      end;
      Screen.Cursor := crDefault;
    end
    else
    if ContainsText(TcxGridDBTableView(Sender).Columns[iItemIndex].DataBinding.FieldName,'Stage') or
        ContainsText(TcxGridDBTableView(Sender).Columns[iItemIndex].DataBinding.FieldName,'LotStatus') then
    begin
      frmProjectDetails := TfrmProjectDetails.Create(Self);
      try
        frmProjectDetails.JobID := StrToIntDef(sJobID,0);
        frmProjectDetails.UserID := gasBinder.UserID;
        frmProjectDetails.Stage := sStage;
        frmProjectDetails.ShowModal;
      finally
        frmProjectDetails.Release;
      end;
    end
    else
    begin
    //LAUNCH DELIVERY STATUS FORM
      Screen.Cursor := crSQLWait;
      iRecordID := tvDeliveryStatus.Controller.SelectedRecords[0].RecordIndex;
      iJobID    := StrToIntDef(VarToStr(tvDeliveryStatus.DataController.GetValue(iRecordID, tvDeliveryStatusID.Index)),0);
      sProject  := VarToStr(tvDeliveryStatus.DataController.GetValue(iRecordID, tvDeliveryStatusProjectName.Index));
      frmSchedulingDEF := TfrmSchedulingDEF.Create(Self);
      try
        frmSchedulingDEF.JobID := iJobID;
        frmSchedulingDEF.UserID := gasBinder.UserID;
        frmSchedulingDEF.ShowDates := True;
        frmSchedulingDEF.Selection := False;
        frmSchedulingDEF.Calling := 'Delivery';
        frmSchedulingDEF.ShowModal;
      finally
        frmSchedulingDEF.Release;
        cmdFixDeliveryStatus.Execute;
        datDeliveryStatus.Close;
        datDeliveryStatus.Open;
      end;
      Self.ShowStatusMsg('Grid loaded in '+ IntToStr(SecondsBetween(StartTime, Now)) + ' seconds');
      Screen.Cursor := crDefault;
    end;
  end;
  GetJobAuditCount(gasBinder.UserID,'Delivery Status');
  btnExpand.Click;
  tvDeliveryStatus.DataController.Search.Locate(tvDeliveryStatusID.Index, sJobID);
end;

procedure TfrmProdSchedule.tvDeliveryStatusCommitted_Delivery_DateGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
var
  sComDel : String;
begin
  inherited;
  sDelStat := VarToStr(ARecord.Values[tvDeliveryStatusCommitted_Delivery_Qualifier.Index]);
  sComDel  := VarToStr(ARecord.Values[tvDeliveryStatusCommitted_Delivery_Date.Index]);
end;

procedure TfrmProdSchedule.tvDeliveryStatusCommitted_Delivery_DateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ARecord.Values[tvDeliveryStatusMfg_Start.Index] > ARecord.Values[AItem.Index] then AStyle := dmProdSchedule.styRed;
end;

procedure TfrmProdSchedule.tvDeliveryStatusCustomDrawGroupCell(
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

procedure TfrmProdSchedule.tvDeliveryStatusDaysBetweenSiteReadyCommittedStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  iDays: integer;
begin
  inherited;
  iDays := StrToIntDef(VarToStr(ARecord.Values[Aitem.Index]),0);
  if iDays < 0 then AStyle := dmProdSchedule.styRed;
end;

procedure TfrmProdSchedule.tvDeliveryStatusEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
//  if (((AItem = tvDeliveryStatuspd_pctPM) and (Length(VarToStr(tvDeliveryStatuspd_pctPM.EditValue)) = 0)) or
    if ((AItem = tvDeliveryStatusRoleJobSuper) or
         (AItem = tvDeliveryStatuspd_ApprovedSiteIssues) or
          (AItem = tvDeliveryStatuspd_BuildSequence) or
           (AItem = tvDeliveryStatuspd_Comments) or
            (AItem = tvDeliveryStatusLinkToMeasure) or
             (AItem = tvDeliveryStatuspd_PricingRev) or
              (AItem = tvDeliveryStatuspd_DrawingsRev) or
               (AItem = tvDeliveryStatusRequest_New_CDD) or
                (AItem = tvDeliveryStatusLastComment) or
                 (AItem = tvDeliveryStatusRevisedCom_Delivery_Qualifier) or
                  (AItem = tvDeliveryStatuspd_Scheduling_Comments) or
                   (AItem = tvDeliveryStatusJobFolderLink)) then
    AAllow := True
  else
    AAllow := False;

  if ((bAdmin) AND (AItem = tvDeliveryStatusRevisedCom_Delivery_Qualifier))  then AAllow := True;
end;

procedure TfrmProdSchedule.tvDeliveryStatusEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_DOWN) then
  begin
    key := VK_Return;
    tvDeliveryStatus.DataController.GoToNext;
    tvDeliveryStatus.DataController.DataSet.Edit;
  end;
  if (Key = VK_UP) then
  begin
    key := VK_Return;
    tvDeliveryStatus.DataController.GoToPrev;
    tvDeliveryStatus.DataController.DataSet.Edit;
  end;
end;

procedure TfrmProdSchedule.tvDeliveryStatusFinalized_SalesStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Column: TcxCustomGridTableItem;
  ScheduledSelection: String;
  FinalSales: String;
  dtToday, dtScheduledFieldMeasure: String;
begin
  inherited;
  FinalSales := VarToStr(ARecord.Values[Aitem.Index]);
  Column := (Sender as TcxGridDBTableView).GetColumnByFieldName('CalcScheduledSelectionCutOff');
  ScheduledSelection := VarToStr(ARecord.Values[Column.Index]);

  if Length(FinalSales) > 0 then exit;
  if Length(ScheduledSelection) = 0 then exit;

  dtToday := FormatDateTime('yyyymmdd',Now);
  dtScheduledFieldMeasure := FormatDateTime('yyyymmdd',StrToDate(ScheduledSelection));
  if dtScheduledFieldMeasure < dtToday then aStyle := dmProdSchedule.styRed;
end;

procedure TfrmProdSchedule.tvDeliveryStatusFinal_Field_MeasureStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Column: TcxCustomGridTableItem;
  ScheduledFieldMeasure: String;
  FinalFieldMeasure: String;
  dtToday, dtScheduledFieldMeasure: String;
begin
  inherited;
  FinalFieldMeasure := VarToStr(ARecord.Values[Aitem.Index]);
  Column := (Sender as TcxGridDBTableView).GetColumnByFieldName('CalcScheduledFieldMeasure');
  ScheduledFieldMeasure := VarToStr(ARecord.Values[Column.Index]);

  if Length(FinalFieldMeasure) > 0 then exit;
  if Length(ScheduledFieldMeasure) = 0 then exit;

  dtToday := FormatDateTime('yyyymmdd',Now);
  dtScheduledFieldMeasure := FormatDateTime('yyyymmdd',StrToDate(ScheduledFieldMeasure));
  if dtScheduledFieldMeasure < dtToday then aStyle := dmProdSchedule.styRed;
end;

procedure TfrmProdSchedule.tvDeliveryStatusGetCellHeight(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem;
  ACellViewInfo: TcxGridTableDataCellViewInfo; var AHeight: Integer);
begin
  inherited;
  if AHeight < 33 then AHeight := 33;
end;

procedure TfrmProdSchedule.tvDeliveryStatusInitEditValue(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var AValue: Variant);
var
  dt : TDate;
begin
  inherited;
  if (AValue = '1/1/1900') and (Sender.Controller.FocusedRecord.Values[tvDeliveryStatusSite_Ready_Date.Index] <> NULL) then
  begin
    dt := Sender.Controller.FocusedRecord.Values[tvDeliveryStatusSite_Ready_Date.Index];
    AValue := dt;
    Sender.DataController.SetEditValue(AItem.Index, dt, evsValue);
  end;
end;

procedure TfrmProdSchedule.tvDeliveryStatusMouseDown(Sender: TObject;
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
      popDelivery.Popup(APoint.X,Apoint.Y)
    end;
  end;
end;

procedure TfrmProdSchedule.tvDeliveryStatusPCONumberStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  cellValue: String;
  Column: TcxCustomGridTableItem;
  Completed: String;
begin
  inherited;
  cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if Length(cellValue) = 0 then exit;

  Column := (Sender as TcxGridDBTableView).GetColumnByFieldName('PlanOverallStatus');
  Completed := VarToStr(ARecord.Values[Column.Index]);

  if ContainsText(Completed,'Approved') then
    AStyle := dmProdSchedule.styGreen
  else
    AStyle := dmProdSchedule.styRed;
end;

procedure TfrmProdSchedule.tvDeliveryStatuspd_BuilderApprovalStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Column: TcxCustomGridTableItem;
  ScheduledSelection: String;
  FinalSales: String;
  dtToday, dtScheduledFieldMeasure: String;
begin
  inherited;
  FinalSales := VarToStr(ARecord.Values[Aitem.Index]);
  Column := (Sender as TcxGridDBTableView).GetColumnByFieldName('CalcScheduledSelectionCutOff');
  ScheduledSelection := VarToStr(ARecord.Values[Column.Index]);

  if Length(FinalSales) > 0 then exit;
  if Length(ScheduledSelection) = 0 then exit;

  dtToday := FormatDateTime('yyyymmdd',Now);
  dtScheduledFieldMeasure := FormatDateTime('yyyymmdd',StrToDate(ScheduledSelection));
  if dtScheduledFieldMeasure < dtToday then aStyle := dmProdSchedule.styRed;
end;

procedure TfrmProdSchedule.tvDeliveryStatuspd_POApprovalStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Column: TcxCustomGridTableItem;
  ScheduledSelection: String;
  POPosted: String;
  dtToday, dtScheduledFieldMeasure: String;
begin
  inherited;
  POPosted := VarToStr(ARecord.Values[Aitem.Index]);
  Column := (Sender as TcxGridDBTableView).GetColumnByFieldName('CalcScheduledSelectionCutOff');
  ScheduledSelection := VarToStr(ARecord.Values[Column.Index]);

  if Length(POPosted) > 0 then exit;
  if Length(ScheduledSelection) = 0 then exit;

  dtToday := FormatDateTime('yyyymmdd',Now);
  dtScheduledFieldMeasure := FormatDateTime('yyyymmdd',StrToDate(ScheduledSelection));
  if dtScheduledFieldMeasure < dtToday then aStyle := dmProdSchedule.styRed;
end;

procedure TfrmProdSchedule.tvDeliveryStatuspd_WeeksTillCommGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if Length(AText) > 0 then
    AText := AText+' wks';
end;

procedure TfrmProdSchedule.tvDeliveryStatusRequest_New_CDDGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText = '1/1/1900' then AText := '';
end;

procedure TfrmProdSchedule.tvDeliveryStatusRequest_New_CDDPropertiesGetDayState(
  Sender: TObject; ADate: TDateTime; AState: TCustomDrawState; AFont: TFont;
  var ABackgroundColor: TColor);
begin
  inherited;
  dmProdSchedule.adodshighlightDates.DisableControls;
  if dmProdSchedule.adodshighlightDates.Locate('CalendarDays',ADate,[]) then
  begin
    if dmProdSchedule.adodshighlightDates.FieldByName('ColorThis').AsString = 'Red' then
     ABackgroundColor := clRed;
    if dmProdSchedule.adodshighlightDates.FieldByName('ColorThis').AsString = 'Yellow' then
     ABackgroundColor := clYellow;
    if dmProdSchedule.adodshighlightDates.FieldByName('ColorThis').AsString = 'Purple' then
     ABackgroundColor := clLime;
  end;
  dmProdSchedule.adodshighlightDates.EnableControls;
end;

procedure TfrmProdSchedule.tvDeliveryStatusRequest_New_CDDStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sNew, sCurr : String;
begin
  inherited;
  sNew  := VarToStr(ARecord.Values[tvDeliveryStatusRequest_New_CDD.Index]);
  sCurr := VarToStr(ARecord.Values[tvDeliveryStatusSite_Ready_Date.Index]);

  if sNew = '' then begin
    Exit;
  end
  else
  if (sNew <> sCurr) AND (sNew <> '1/1/1900') then AStyle := dmProdSchedule.cxPurple;
end;

procedure TfrmProdSchedule.tvDeliveryStatusRevisedCom_Delivery_QualifierStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sNew, sCurr : String;
begin
  inherited;
  sNew  := VarToStr(ARecord.Values[tvDeliveryStatusRevisedCom_Delivery_Qualifier.Index]);
  sCurr := VarToStr(ARecord.Values[tvDeliveryStatusCommitted_Delivery_Qualifier.Index]);

  if sNew = '' then begin
    Exit;
  end
  else
  if (sNew <> sCurr) then AStyle := dmProdSchedule.cxPurple;
end;

procedure TfrmProdSchedule.tvDeliveryStatusRoleJobSuperPropertiesCloseUp(
  Sender: TObject);
begin
  inherited;
  qryAllContacts.Close;
  qryAllContacts.Open;
  TcxLookupComboBox(Sender).Properties.ListSource := dsAllContacts;
end;

procedure TfrmProdSchedule.tvDeliveryStatusRoleJobSuperPropertiesInitPopup(
  Sender: TObject);
var
  sContractorID : String;
  iRecordID : Integer;
begin
  inherited;
  if tvDeliveryStatus.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvDeliveryStatus.Controller.SelectedRecords[0].RecordIndex;
  sContractorID := VarToStr(tvDeliveryStatus.DataController.GetValue(iRecordID, tvDeliveryStatusContractorID.Index));

  qryContractorContacts.Close;
  qryContractorContacts.Parameters.ParamByName('ContractorID').Value := sContractorID;
  qryContractorContacts.Open;
  TcxLookupComboBox(Sender).Properties.ListSource := dsContractorContacts;
end;

procedure TfrmProdSchedule.tvDeliveryStatusSelectionStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Hold: String;
begin
  inherited;
  Hold := VarToStr(ARecord.Values[Aitem.Index]);
  if (ContainsText(Hold, 'Hold')) then aStyle := dmProdSchedule.styRed;
  if (ContainsText(Hold, 'Complete')) then aStyle := dmProdSchedule.styGreen;
  if (ContainsText(Hold, 'Ignore')) then aStyle := dmProdSchedule.cxYellow;
end;

procedure TfrmProdSchedule.tvDeliveryStatusSite_Ready_DateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sComm, sSite : String;
  dComm, dSite: TDateTime;
begin
  inherited;
  sComm     := VarToStr(ARecord.Values[tvDeliveryStatusCommitted_Delivery_Date.Index]);
  sSite     := VarToStr(ARecord.Values[tvDeliveryStatusSite_Ready_Date.Index]);
  if ((sComm <> '') AND (sSite <> '')) then
  begin
    dComm  := StrToDate(sComm);
    dSite  := StrToDate(sSite);
    if dSite > dComm then AStyle := dmProdSchedule.styRed;
  end;
end;

procedure TfrmProdSchedule.tvDeliveryStatusWeekFromSelectionCutOffGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText = '999' then
    AText := 'Completed';
end;

procedure TfrmProdSchedule.tvDeliveryStatusWeekFromSelectionCutOffGetFilterValues(
  Sender: TcxCustomGridTableItem; AValueList: TcxDataFilterValueList);
var
  iRecord: integer;
begin
  inherited;
  iRecord := AValueList.FindItemByValue(999);
  if iRecord <> -1 then
  begin
    AValueList.Delete(iRecord);
    AValueList.Add(fviValue,'999','Completed',True);
  end;
end;

procedure TfrmProdSchedule.tvDeliveryStatusWeekFromSelectionCutOffStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Weeks: String;
begin
  inherited;
  Weeks := VarToStr(ARecord.Values[Aitem.Index]);
  if ContainsText(Weeks,'999') then
    AStyle := dmProdSchedule.styGreen
  else
  begin
    if (ContainsText(Weeks,'-')) or (Weeks = '0') then
      AStyle := dmProdSchedule.styRed
    else
    if (Weeks = '1') then
      AStyle := dmProdSchedule.cxOrange
    else
    if (Weeks = '2') or (Weeks = '3') then
      AStyle := dmProdSchedule.cxYellow;
  end;
end;

procedure TfrmProdSchedule.tvFinalizePriorityCustomDrawGroupCell(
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

procedure TfrmProdSchedule.tvFinalizePriorityDblClick(Sender: TObject);
var
  iRecordID, iJobID: Integer;
  frmSchedulingDEF : TfrmSchedulingDEF;
begin
  inherited;
  if tvFinalizePriority.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvFinalizePriority.Controller.SelectedRecords[0].RecordIndex;

  iJobID    := StrToIntDef(VarToStr(tvFinalizePriority.DataController.GetValue(iRecordID, tvFinalizePriorityID.Index)),0);
  sProject  := VarToStr(tvFinalizePriority.DataController.GetValue(iRecordID, tvFinalizePriorityProjectName.Index));

  Screen.Cursor := crSQLWait;
  frmSchedulingDEF := TfrmSchedulingDEF.Create(Self);
  try
    frmSchedulingDEF.JobID := iJobID;
    frmSchedulingDEF.UserID := gasBinder.UserID;
    frmSchedulingDEF.ShowDates := False;
    frmSchedulingDEF.Selection := False;
    frmSchedulingDEF.Calling := 'Finalize';
    frmSchedulingDEF.ShowModal;
  finally
    frmSchedulingDEF.Release;
    UpdateDates;                                                                    // Commented out 2/6/2017
    //UpdateStages;
    btnRefreshGrid.Click;
  end;
  GetJobAuditCount(gasBinder.UserID,'Finalize Priority');
  tvFinalizePriority.DataController.DataSet.Locate('ID', INtToStr(iJobID),[]);
  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.tvFinalizePriorityEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
//      ((AItem = tvFinalizePrioritypd_pctPM) and (Length(VarToStr(tvFinalizePrioritypd_pctPM.EditValue)) = 0)) or
  if (AItem = tvFinalizePrioritypd_BuildSequence) or
      (AItem = tvFinalizePrioritypd_PlannedFinalized) or
       (AItem = tvFinalizePriorityRoleJobSuper) or
        (AItem = tvFinalizePrioritypd_PreEng) or
         (AItem = tvFinalizePrioritypd_Comments) or
          (AItem = tvFinalizePrioritypd_Release) or
           (AItem = tvFinalizePriorityJobFolderLink) or
            (AItem = tvFinalizePriorityPlannedMfgStart) or
             (AItem = tvFinalizePrioritypd_Priority) or
              (AItem = tvFinalizePriorityPMComments) or
               (AItem = tvFinalizePrioritypd_LinkToPDF) then
    AAllow := True
  else
    AAllow := False;
end;

procedure TfrmProdSchedule.tvFinalizePriorityJobFolderLinkGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
var
  iRecordID: integer;
  sJobNum, sFolder: String;
begin
  inherited;
  iRecordID := ARecord.RecordIndex;
  sFolder := VarToStr(tvFinalizePriority.DataController.GetValue(iRecordID, tvFinalizePriorityJobFolderLink.Index));

  if Length(sFolder) > 0 then
  begin
  	sJobNum := VarToStr(tvFinalizePriority.DataController.GetValue(iRecordID, tvFinalizePriorityJobNum.Index));
  	AText := sJobNum;
  end;
end;

procedure TfrmProdSchedule.tvFinalizePriorityLateChangeStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  cellValue: String;
begin
  inherited;
  cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if Length(cellValue) = 0 then exit;
  if not(ContainsText(cellValue,'Complete')) then aStyle := dmProdSchedule.styRed;
end;

procedure TfrmProdSchedule.tvFinalizePriorityMfg_StartStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sComm, sStart : String;
  dComm, dStart: TDateTime;
begin
  inherited;
  sComm := VarToStr(ARecord.Values[tvFinalizePriorityCommitted_Delivery_Date.Index]);
  sStart:= VarToStr(ARecord.Values[tvFinalizePriorityMfg_Start.Index]);

  if ((sComm <> '') AND (sStart <> '')) then
  begin
    dComm := StrToDate(sComm);
    dStart:= StrToDate(sStart);
    if DaysBetween(dComm, dStart) < 7 then AStyle := dmProdSchedule.cxRed;
  end;
end;

procedure TfrmProdSchedule.tvFinalizePriorityMouseDown(Sender: TObject;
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
      popFinalTT.Popup(APoint.X,Apoint.Y)
    end;
  end;
end;

procedure TfrmProdSchedule.tvFinalizePrioritypd_LinkToPDFGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if Length(AText) > 0  then AText := ExtractFileName(AText);
end;

procedure TfrmProdSchedule.tvFinalizePrioritypd_PreEngPropertiesInitPopup(
  Sender: TObject);
begin
  inherited;
  with dmProdSchedule.qryPreEng do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT DISTINCT FirstName ');
    Sql.Add('FROM Users ');
    Sql.Add('WHERE pd_PreEng = ''True'' ');
    Sql.Add('ORDER BY FirstName ');
    Open;
  end;
end;

procedure TfrmProdSchedule.tvFinalizePriorityRoleJobSuperPropertiesCloseUp(
  Sender: TObject);
begin
  inherited;
  TcxLookupComboBox(Sender).Properties.ListSource := dsAllContacts;
end;

procedure TfrmProdSchedule.tvFinalizePriorityRoleJobSuperPropertiesInitPopup(
  Sender: TObject);
var
  sContractorID : String;
  iRecordID : Integer;
begin
  inherited;
  if tvFinalizePriority.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvFinalizePriority.Controller.SelectedRecords[0].RecordIndex;
  sContractorID := VarToStr(tvFinalizePriority.DataController.GetValue(iRecordID, tvFinalizePriorityContractorID.Index));

  qryContractorContacts.Close;
  qryContractorContacts.Parameters.ParamByName('ContractorID').Value := sContractorID;
  qryContractorContacts.Open;

  TcxLookupComboBox(Sender).Properties.ListSource := dsContractorContacts;
end;

procedure TfrmProdSchedule.tvFinalizePrioritySelectionStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Hold: String;
begin
  inherited;
  Hold := VarToStr(ARecord.Values[Aitem.Index]);
  if (ContainsText(Hold, 'Hold')) then aStyle := dmProdSchedule.styRed;
  if (ContainsText(Hold, 'Complete')) then aStyle := dmProdSchedule.styGreen;
  if (ContainsText(Hold, 'Ignore')) then aStyle := dmProdSchedule.cxYellow;
end;

procedure TfrmProdSchedule.tvFinalizePrioritySite_Issues_SentStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  MeasureColumn: TcxCustomGridTableItem;
begin
  inherited;
  if Length(VarToStr(ARecord.Values[Aitem.Index])) > 0 then exit;

  MeasureColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('Final_Field_Measure');
  if (MeasureColumn <> nil) and (Length(VarToStr(ARecord.Values[MeasureColumn.Index])) <> 0) then
  begin
    if Days(ARecord.Values[MeasureColumn.Index]) >= 2 then aStyle := dmProdSchedule.styRed;
  end;
end;

procedure TfrmProdSchedule.tvFinalizePrioritySite_Ready_DateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sComm, sSite : String;
  dComm, dSite : TDateTime;
begin
  inherited;
  sComm     := VarToStr(ARecord.Values[tvFinalizePriorityCommitted_Delivery_Date.Index]);
  sSite     := VarToStr(ARecord.Values[tvFinalizePrioritySite_Ready_Date.Index]);

  if ((sComm <> '') AND (sSite <> '')) then
  begin
    dComm  := StrToDate(sComm);
    dSite  := StrToDate(sSite);
    if dSite > dComm then AStyle := dmProdSchedule.styRed;
  end;
end;

procedure TfrmProdSchedule.ViewOptionsProgram1Click(Sender: TObject);
var
  frmRetailPricing :TfrmRetailPricing;
  iRecordID: Integer;
  sOptionsPricingID, sProjectID, sPlanID: String;
begin
  inherited;

  if tvSelectionsProcess.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvSelectionsProcess.Controller.SelectedRecords[0].RecordIndex;
  sProjectID := VarToStr(tvSelectionsProcess.DataController.GetValue(iRecordID, tvSelectionsProcessProjectID.Index));
  sPlanID := VarToStr(tvSelectionsProcess.DataController.GetValue(iRecordID, tvSelectionsProcessPlanID.Index));
  sOptionsPricingID := VarToStr(tvSelectionsProcess.DataController.GetValue(iRecordID, tvSelectionsProcessOptionsPricingID.Index));

  if HasPricing(StrToIntDef(sProjectID,0)) then
  begin
    frmRetailPricing := TfrmRetailPricing.Create(Self);
    try
      frmRetailPricing.ProjectID := StrToIntDef(sProjectID,0);
      frmRetailPricing.PlanID := StrToIntDef(sPlanID,0);
      frmRetailPricing.ProjectOptionsPricingProgramID := StrToIntDef(sOptionsPricingID,0);
      frmRetailPricing.ShowModal;
    finally
      frmRetailPricing.Release;
//      RefreshData;
    end;
  end
  else
  begin
    MessageDlg('This Project has no Options.', mtError, [mbOK], 0);
  end;
end;

procedure TfrmProdSchedule.ViewProposals1Click(Sender: TObject);
var
  frmLotSelectionVersions: TfrmLotSelectionVersions;
  iRecordID: integer;
  sJobID: String;
begin
  inherited;
  if tvSelectionsProcess.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crSQLWait;
  iRecordID := tvSelectionsProcess.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvSelectionsProcess.DataController.GetValue(iRecordID, tvSelectionsProcessJobID.Index));
  frmLotSelectionVersions := TfrmLotSelectionVersions.Create(self);
  try
    frmLotSelectionVersions.JobID := StrToIntDef(sJobID,0);
    frmLotSelectionVersions.UserID := gasBinder.UserID;
    frmLotSelectionVersions.ShowModal;
  finally
    frmLotSelectionVersions.Release;
  end;
end;

procedure TfrmProdSchedule.ViewSalesIssues2Click(Sender: TObject);
var
  iRecordID : integer;
  frmSalesIssuesForm : TfrmSalesIssuesForm;
begin
  inherited;
  if tvFinalizePriority.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crSQLWait;

  iRecordID := tvFinalizePriority.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvFinalizePriority.DataController.GetValue(iRecordID, tvFinalizePriorityID.Index));

  frmSalesIssuesForm := TfrmSalesIssuesForm.Create(Self);
  try
    frmSalesIssuesForm.JobID := StrToIntDef(self.sJobID,-1);
    frmSalesIssuesForm.ShowModal;
  finally
    frmSalesIssuesForm.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.ViewTaskTrackingClick(Sender: TObject);
var
  iRecordID : integer;
  sJobID: String;
begin
  inherited;
  if tvProjectLog.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crSQLWait;
  iRecordID := tvProjectLog.Controller.SelectedRecords[0].RecordIndex;
  sJobID :=  VarToStr(tvProjectLog.DataController.GetValue(iRecordID, tvProjectLogJobID.Index));
  sJobnum := VarToStr(tvProjectLog.DataController.GetValue(iRecordID, tvProjectLogJobNum.Index));
  sPart := VarToStr(tvProjectLog.DataController.GetValue(iRecordID, tvProjectLogPart.Index));
  if frmTaskScheduleInfo = nil then frmTaskScheduleInfo := TfrmTaskScheduleInfo.Create(Application);
  try
    frmTaskScheduleInfo.JobID := StrToIntDef(sJobID,0);
    frmTaskScheduleInfo.UserID := gasBinder.UserID;
    frmTaskScheduleInfo.Show;
  finally
//      frmTaskScheduleInfo.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.WoodType1Click(Sender: TObject);
var
  frmWoodTypes: TfrmWoodTypes;
begin
  inherited;
  frmWoodTypes := TfrmWoodTypes.Create(Self);
  try
    frmWoodTypes.ShowModal;
  finally
    frmWoodTypes.Release;
  end;
end;

procedure TfrmProdSchedule.WoodTypeDoorStyles1Click(Sender: TObject);
var
  frmWoodDoorStyles: TfrmWoodDoorStyles;
begin
  inherited;
  frmWoodDoorStyles := TfrmWoodDoorStyles.Create(Self);
  try
    frmWoodDoorStyles.ShowModal;
  finally
    frmWoodDoorStyles.Release;
  end;
end;

procedure TfrmProdSchedule.WoodTypeFinishes1Click(Sender: TObject);
var
  frmWoodFinishes: TfrmWoodFinishes;
begin
  inherited;
  frmWoodFinishes := TfrmWoodFinishes.Create(Self);
  try
    frmWoodFinishes.ShowModal;
  finally
    frmWoodFinishes.Release;
  end;
end;

procedure TfrmProdSchedule.gvProdDeliveryWIP_Mfg_Total_WIPGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText = NULL) OR (AText = '') then AText := '0';

  if (AText <> NULL) OR (AText <> '') then
    AText := AText + '%';
end;

procedure TfrmProdSchedule.HardwareSKUs1Click(Sender: TObject);
var
  frmHardwareSKUs: TfrmHardwareSKUs;
begin
  inherited;
  frmHardwareSKUs := TfrmHardwareSKUs.Create(Self);
  try
    frmHardwareSKUs.ShowModal;
  finally
    frmHardwareSKUs.Release;
  end;
end;

function TfrmProdSchedule.HasPricing(const aProjectID: integer): boolean;
begin
  Result :=  False;
  qryHasPricing.Close;
  qryHasPricing.Parameters.ParamByName('ProjectID').Value := aProjectID;
  qryHasPricing.Open();
  if qryHasPricing.RecordCount = 1 then
  begin
    Result := qryHasPricing.FieldByName('OptionsCount').AsInteger > 0;
  end;
  qryHasPricing.Close;
end;

procedure TfrmProdSchedule.tvProjectLogCustomDrawGroupCell(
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

procedure TfrmProdSchedule.tvProjectLogDblClick(Sender: TObject);
var
  iRecordID: Integer;
  frmProjectDetails: TfrmProjectDetails;
  frmSchedulingDEF: TfrmSchedulingDEF;
  sPCProjectType, sStage: String;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  if tvProjectLog.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvProjectLog.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvProjectLog.DataController.GetValue(iRecordID, tvProjectLogJobID.Index));
  sPCProjectType := VarToStr(tvProjectLog.DataController.GetValue(iRecordID, tvProjectLogPCProjectType.Index));
  sStage := VarToStr(tvProjectLog.DataController.GetValue(iRecordID, tvProjectLogStage.Index));

  if sPCProjectType = 'Production Job' then
  begin
    frmSchedulingDEF := TfrmSchedulingDEF.Create(Self);
    try
      frmSchedulingDEF.JobID := StrToIntDef(sJobID,0);
      frmSchedulingDEF.UserID := gasBinder.UserID;
      frmSchedulingDEF.ShowDates := False;
      frmSchedulingDEF.Selection := True;
      frmSchedulingDEF.Calling := 'Project';
      frmSchedulingDEF.ShowModal;
    finally
      frmSchedulingDEF.Free;
      //UpdateStages;
      btnRefreshGrid.Click;
    end;
  end
  else
  begin
    frmProjectDetails := TfrmProjectDetails.Create(Self);
    try
      frmProjectDetails.JobID := StrToIntDef(sJobID,0);
      frmProjectDetails.UserID := gasBinder.UserID;
      frmProjectDetails.Stage := sStage;
      frmProjectDetails.ShowModal;
    finally
      frmProjectDetails.Free;
      btnRefreshGrid.Click;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.tvProjectLogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
//  if ((AItem = tvProjectLogLinkToMeasure) or
//       (AItem = tvProjectLogjobFolderLink) or
//        (AItem = tvProjectLogProposalComments)) then
//    AAllow := True

  if ((AItem = tvProjectLogLinkToMeasure) or
       (AItem = tvProjectLogjobFolderLink)) then
    AAllow := True
  else
    AAllow:= False;
end;

procedure TfrmProdSchedule.tvProjectLogMouseDown(Sender: TObject;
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
      popProjectLogTT.Popup(APoint.X,Apoint.Y)
    end;
  end;
end;

procedure TfrmProdSchedule.tvProjectLognextfollowupdateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  FollowUpDate: String;
  dtFollowUpDate: TDateTime;
begin
  inherited;

  if not VarIsNull(ARecord.Values[AItem.Index]) then
  begin
    FollowUpDate := ARecord.Values[AItem.Index];
    dtFollowUpDate := StrToDateTime(FollowUpDate);

    if dtFollowUpDate < Date then AStyle :=  dmProdSchedule.styRed;
  end;
end;

procedure TfrmProdSchedule.tvProjectViewProjectAPCSpecificationsVersionStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  var cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if ContainsText(cellValue, 'Requ') then aStyle := styRequested
  else
  if ContainsText(cellValue, 'Appr') then aStyle := styApproved
  else
  if ContainsText(cellValue, 'Comp') then aStyle := styComplete
end;

procedure TfrmProdSchedule.tvProjectViewProjectApprovedDrawingsVersionStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  var cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if ContainsText(cellValue, 'Requ') then aStyle := styRequested
  else
  if ContainsText(cellValue, 'Appr') then aStyle := styApproved
  else
  if ContainsText(cellValue, 'Comp') then aStyle := styComplete
end;

procedure TfrmProdSchedule.tvProjectViewProjectBuyerOptionsVersionStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  var cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if ContainsText(cellValue, 'Requ') then aStyle := styRequested
  else
  if ContainsText(cellValue, 'Appr') then aStyle := styApproved
  else
  if ContainsText(cellValue, 'Comp') then aStyle := styComplete
end;

procedure TfrmProdSchedule.tvProjectViewProjectContractAddendumVersionStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  var cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if ContainsText(cellValue, 'Requ') then aStyle := styRequested
  else
  if ContainsText(cellValue, 'Appr') then aStyle := styApproved
  else
  if ContainsText(cellValue, 'Comp') then aStyle := styComplete
end;

procedure TfrmProdSchedule.tvProjectViewProjectDblClick(Sender: TObject);
var
  iRecordID: Integer;
  frmProjectDetails: TfrmProjectDetails;
  sProjectID, sStage, sPCOID: String;
begin
  inherited;
  if tvProjectViewProject.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvProjectViewProject.Controller.SelectedRecords[0].RecordIndex;
  sStage := VarToStr(tvProjectViewProject.DataController.GetValue(iRecordID, tvProjectViewProjectStage.Index));
  sPCOID := VarToStr(tvProjectViewProject.DataController.GetValue(iRecordID, tvProjectViewProjectPCOID.Index));
  sProjectID := VarToStr(tvProjectViewProject.DataController.GetValue(iRecordID, tvProjectViewProjectProjectID.Index));

  frmProjectDetails := TfrmProjectDetails.Create(Self);
  try
    frmProjectDetails.JobID := GetProjectJobID(StrTointDef(sProjectID,0));
    frmProjectDetails.UserID := gasBinder.UserID;
    frmProjectDetails.Stage := sStage;
    frmProjectDetails.PCOID := StrToIntDef(sPCOID,0);
    frmProjectDetails.CallingTab := 'ProjectSetup';
    frmProjectDetails.ShowModal;
  finally
    frmProjectDetails.Release;
    btnRefreshGrid.Click;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.tvProjectViewProjectFieldMeasureBooksVersionStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  var cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if ContainsText(cellValue, 'Requ') then aStyle := styRequested
  else
  if ContainsText(cellValue, 'Appr') then aStyle := styApproved
  else
  if ContainsText(cellValue, 'Comp') then aStyle := styComplete
end;

procedure TfrmProdSchedule.tvProjectViewProjectMasterCabinetFileVersionStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  var cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if ContainsText(cellValue, 'Requ') then aStyle := styRequested
  else
  if ContainsText(cellValue, 'Appr') then aStyle := styApproved
  else
  if ContainsText(cellValue, 'Comp') then aStyle := styComplete
end;

procedure TfrmProdSchedule.tvProjectViewProjectMasterContractVersionStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  var cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if ContainsText(cellValue, 'Requ') then aStyle := styRequested
  else
  if ContainsText(cellValue, 'Appr') then aStyle := styApproved
  else
  if ContainsText(cellValue, 'Comp') then aStyle := styComplete
end;

procedure TfrmProdSchedule.tvProjectViewProjectMerchandisingDrawingsVersionStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  var cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if ContainsText(cellValue, 'Requ') then aStyle := styRequested
  else
  if ContainsText(cellValue, 'Appr') then aStyle := styApproved
  else
  if ContainsText(cellValue, 'Comp') then aStyle := styComplete
end;

procedure TfrmProdSchedule.tvProjectViewProjectOptionsPricingVersionStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  var cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if ContainsText(cellValue, 'Requ') then aStyle := styRequested
  else
  if ContainsText(cellValue, 'Appr') then aStyle := styApproved
  else
  if ContainsText(cellValue, 'Comp') then aStyle := styComplete
end;

procedure TfrmProdSchedule.tvProjectViewStageAPCSpecificationsVersionStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  var cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if ContainsText(cellValue, 'Requ') then aStyle := styRequested
  else
  if ContainsText(cellValue, 'Appr') then aStyle := styApproved
  else
  if ContainsText(cellValue, 'Comp') then aStyle := styComplete
end;

procedure TfrmProdSchedule.tvProjectViewStageApprovedDrawingsVersionStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  var cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if ContainsText(cellValue, 'Requ') then aStyle := styRequested
  else
  if ContainsText(cellValue, 'Appr') then aStyle := styApproved
  else
  if ContainsText(cellValue, 'Comp') then aStyle := styComplete
end;

procedure TfrmProdSchedule.tvProjectViewStageBuyerOptionsVersionStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  var cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if ContainsText(cellValue, 'Requ') then aStyle := styRequested
  else
  if ContainsText(cellValue, 'Appr') then aStyle := styApproved
  else
  if ContainsText(cellValue, 'Comp') then aStyle := styComplete
end;

procedure TfrmProdSchedule.tvProjectViewStageContractAddendumVersionStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  var cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if ContainsText(cellValue, 'Requ') then aStyle := styRequested
  else
  if ContainsText(cellValue, 'Appr') then aStyle := styApproved
  else
  if ContainsText(cellValue, 'Comp') then aStyle := styComplete
end;

procedure TfrmProdSchedule.tvProjectViewStageCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmProdSchedule.tvProjectViewStageDblClick(Sender: TObject);
var
//  iRecordID: Integer;
//  frmProjectDetails: TfrmProjectDetails;
//  sProjectID, sStage, sPCOID: String;
  frmPCOsDEF: TfrmPCOsDEF;
  iRecordID : integer;
  sProjectID, sPCOID: String;
begin
  inherited;
  if tvProjectViewStage.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crSQLWait;
  iRecordID := tvProjectViewStage.Controller.SelectedRecords[0].RecordIndex;
  sProjectID :=  VarToStr(tvProjectViewStage.DataController.GetValue(iRecordID, tvProjectViewStageProjectID.Index));
  sPCOID :=  VarToStr(tvProjectViewStage.DataController.GetValue(iRecordID, tvProjectViewStagePCOID.Index));
  frmPCOsDEF := TfrmPCOsDEF.Create(self);
  try
    frmPCOsDEF.ProjectID := StrToIntDef(sProjectID, 0);
    frmPCOsDEF.PCOID := StrToIntDef(sPCOID, 0);
    frmPCOsDEF.UserID := gasBinder.UserID;
    frmPCOsDEF.ShowModal;
  finally
    frmPCOsDEF.Release;
    btnRefreshGrid.Click;
  end;

//  if tvProjectViewStage.Controller.SelectedRecordCount < 1 then exit;
//
//  Screen.Cursor := crSQLWait;
//  iRecordID := tvProjectViewStage.Controller.SelectedRecords[0].RecordIndex;
//  sStage := VarToStr(tvProjectViewStage.DataController.GetValue(iRecordID, tvProjectViewStageStage.Index));
//  sPCOID := VarToStr(tvProjectViewStage.DataController.GetValue(iRecordID, tvProjectViewStagePCOID.Index));
//  sProjectID := VarToStr(tvProjectViewStage.DataController.GetValue(iRecordID, tvProjectViewStageProjectID.Index));
//
//  frmProjectDetails := TfrmProjectDetails.Create(Self);
//  try
//    frmProjectDetails.JobID := GetProjectJobID(StrTointDef(sProjectID,0));
//    frmProjectDetails.UserID := gasBinder.UserID;
//    frmProjectDetails.Stage := sStage;
//    frmProjectDetails.PCOID := StrToIntDef(sPCOID,0);
//    frmProjectDetails.CallingTab := 'ProjectSetup';
//    frmProjectDetails.ShowModal;
//  finally
//    frmProjectDetails.Release;
//    btnRefreshGrid.Click;
//  end;

  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.tvProjectViewStageEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmProdSchedule.tvProjectViewStageFieldMeasureBooksVersionStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  var cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if ContainsText(cellValue, 'Requ') then aStyle := styRequested
  else
  if ContainsText(cellValue, 'Appr') then aStyle := styApproved
  else
  if ContainsText(cellValue, 'Comp') then aStyle := styComplete
end;

procedure TfrmProdSchedule.tvProjectViewStageMasterCabinetFileVersionStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  var cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if ContainsText(cellValue, 'Requ') then aStyle := styRequested
  else
  if ContainsText(cellValue, 'Appr') then aStyle := styApproved
  else
  if ContainsText(cellValue, 'Comp') then aStyle := styComplete
end;

procedure TfrmProdSchedule.tvProjectViewStageMasterContractVersionStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  var cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if ContainsText(cellValue, 'Requ') then aStyle := styRequested
  else
  if ContainsText(cellValue, 'Appr') then aStyle := styApproved
  else
  if ContainsText(cellValue, 'Comp') then aStyle := styComplete
end;

procedure TfrmProdSchedule.tvProjectViewStageMerchandisingDrawingsVersionStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  var cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if ContainsText(cellValue, 'Requ') then aStyle := styRequested
  else
  if ContainsText(cellValue, 'Appr') then aStyle := styApproved
  else
  if ContainsText(cellValue, 'Comp') then aStyle := styComplete
end;

procedure TfrmProdSchedule.tvProjectViewStageOptionsPricingVersionStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  var cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if ContainsText(cellValue, 'Requ') then aStyle := styRequested
  else
  if ContainsText(cellValue, 'Appr') then aStyle := styApproved
  else
  if ContainsText(cellValue, 'Comp') then aStyle := styComplete
end;

procedure TfrmProdSchedule.tvCustomersActive_Bid_AmountGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  if AText = '$0' then AText := '';
end;

procedure TfrmProdSchedule.tvCustomersCellClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
  sFolderName : String;
begin
  inherited;
  if ACellViewInfo.Item.Name <> 'tvCustomersBusinessFolderLink' then exit;

  iRecordID := tvCustomers.Controller.SelectedRecords[0].RecordIndex;
  sFolderName := VarToStr(tvCustomers.DataController.GetValue(iRecordID, tvCustomersBusinessFolderLink.Index));
  if (Length(sFolderName) > 0) and (DirectoryExists(sFolderName)) then
  begin
    ShellExecute(Application.Handle, 'open', 'explorer.exe',
        PChar('/open,"' + sFolderName+'"'), nil, SW_NORMAL);
  end;end;

procedure TfrmProdSchedule.tvCustomersCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProdSchedule.tvCustomersCustomDrawGroupCell(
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

procedure TfrmProdSchedule.tvCustomersDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
  if (TcxGridDBTableView(grdProdSchedule.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdProdSchedule.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByWeek) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdProdSchedule.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end
  //group by month
  else
  if (TcxGridDBTableView(grdProdSchedule.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdProdSchedule.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByMonth) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdProdSchedule.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
  begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else
  if (TcxGridDBTableView(grdProdSchedule.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdProdSchedule.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdProdSchedule.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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
  if (TcxGridDBTableView(grdProdSchedule.ActiveLevel.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdProdSchedule.ActiveLevel.GridView).Items[AItemIndex].Tag = cGroupByYear) and
       (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
        (TcxGridDBTableView(grdProdSchedule.ActiveLevel.GridView).Columns[AItemIndex].GroupIndex >= 0) then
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

procedure TfrmProdSchedule.tvCustomersDblClick(Sender: TObject);
var
  RecordID, iContractorID: Integer;
  sContractor : string;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
  SelectedContractor: String;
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
      if tvCustomers.Controller.SelectedRecordCount < 1 then exit;

      RecordID:= tvCustomers.Controller.SelectedRecords[0].RecordIndex;
      SelectedContractor:= VarToStr(tvCustomers.DataController.GetValue(RecordID, tvCustomersName.Index));
      iContractorID := StrToIntDef(VarToStr(tvCustomers.DataController.GetValue(RecordID, tvCustomersID.Index)),0);
      sContractor := VarToStr(tvCustomers.DataController.GetValue(RecordID, tvCustomersName.Index));
      try
        if frmLeadsDataEntry = nil then
          Application.CreateForm(TfrmLeadsDataEntry, frmLeadsDataEntry);

        frmLeadsDataEntry.SelectedContractor := SelectedContractor;
        frmLeadsDataEntry.iContractorID := iContractorID;
        frmLeadsDataEntry.sContractor := sContractor;
        frmLeadsDataEntry.ProductLine := 'Cabinets';
        frmLeadsDataEntry.AsBusiness := 'Contractor';
        frmLeadsDataEntry.ShowModal;
      finally
        FreeAndNil(frmLeadsDataEntry);
      end;
    end;
  end;

  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.tvCustomersEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvCustomersBusinessFolderLink then AAllow := True;
end;

procedure TfrmProdSchedule.tvCustomersMouseDown(Sender: TObject;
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
      pmLotStatus.Popup(APoint.X,Apoint.Y)
    end;
  end;
end;

procedure TfrmProdSchedule.tvCustomersNext_Follow_UpStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ARecord.Values[AItem.Index] < Date then AStyle := dmProdSchedule.styRed;
  if ARecord.Values[AItem.Index] = Date then AStyle := dmProdSchedule.styGreen;
end;

procedure TfrmProdSchedule.tvCustomersPermitRanking1GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText = '0' then AText := '';
end;

procedure TfrmProdSchedule.tvDesignersCellClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
  sFolderName : String;
begin
  inherited;
  if ACellViewInfo.Item.Name <> 'tvDesignersBusinessFolderLink' then exit;

  iRecordID := tvDesigners.Controller.SelectedRecords[0].RecordIndex;
  sFolderName := VarToStr(tvDesigners.DataController.GetValue(iRecordID, tvDesignersBusinessFolderLink.Index));
  if (Length(sFolderName) > 0) and (DirectoryExists(sFolderName)) then
  begin
    ShellExecute(Application.Handle, 'open', 'explorer.exe',
        PChar('/open,"' + sFolderName+'"'), nil, SW_NORMAL);
  end;
end;

procedure TfrmProdSchedule.tvDesignersDblClick(Sender: TObject);
var
  RecordID, iContractorID: Integer;
  sContractor, SelectedContractor : string;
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
      SelectedContractor := VarToStr(tvDesigners.DataController.GetValue(RecordID, tvDesignersName.Index));
      iContractorID := StrToIntDef(VarToStr(tvDesigners.DataController.GetValue(RecordID, tvDesignersID.Index)),0);
      sContractor := VarToStr(tvDesigners.DataController.GetValue(RecordID, tvDesignersName.Index));
      try
        if frmLeadsDataEntry = nil then
          Application.CreateForm(TfrmLeadsDataEntry, frmLeadsDataEntry);

        frmLeadsDataEntry.SelectedContractor := SelectedContractor;
        frmLeadsDataEntry.iContractorID := iContractorID;
        frmLeadsDataEntry.sContractor := sContractor;
        frmLeadsDataEntry.ProductLine := 'Cabinets';
        frmLeadsDataEntry.AsBusiness := 'Designer';
        frmLeadsDataEntry.ShowModal;
      finally
        FreeAndNil(frmLeadsDataEntry);
      end;
    end;
  end;

  btnRefreshGrid.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.tvDesignersNext_Follow_UpStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ARecord.Values[AItem.Index] < Date then AStyle := dmProdSchedule.styRed;
  if ARecord.Values[AItem.Index] = Date then AStyle := dmProdSchedule.styGreen;
end;

procedure TfrmProdSchedule.tvPurchaseOrdersCustomDrawGroupCell(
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

procedure TfrmProdSchedule.tvPurchaseOrdersDblClick(Sender: TObject);
var
  iRecordID, iJobID: Integer;
  frmSchedulingDEF : TfrmSchedulingDEF;
begin
  inherited;
  if tvPurchaseOrders.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvPurchaseOrders.Controller.SelectedRecords[0].RecordIndex;

  iJobID    := StrToIntDef(VarToStr(tvPurchaseOrders.DataController.GetValue(iRecordID, tvPurchaseOrdersID.Index)),0);
  sProject  := VarToStr(tvPurchaseOrders.DataController.GetValue(iRecordID, tvPurchaseOrdersProjectName.Index));

  Screen.Cursor := crSQLWait;
  frmSchedulingDEF := TfrmSchedulingDEF.Create(Self);
  try
    frmSchedulingDEF.JobID := iJobID;
    frmSchedulingDEF.UserID := gasBinder.UserID;
    frmSchedulingDEF.ShowDates := False;
    frmSchedulingDEF.Selection := True;
    frmSchedulingDEF.Calling  := 'PurchaseOrders';
    frmSchedulingDEF.ShowModal;
  finally
    frmSchedulingDEF.Release;
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmProdSchedule.tvPurchaseOrdersEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if (AItem = tvPurchaseOrdersLinkToPDF) OR (AItem = tvPurchaseOrderspd_pctPA) then AAllow := True else AAllow := False;
end;

procedure TfrmProdSchedule.tvPurchaseOrdersLinkToPDFGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  AText := ExtractFileName(AText);
end;

procedure TfrmProdSchedule.tvPurchaseOrdersLinkToPDFHeaderClick(Sender: TObject);
begin
  inherited;
  spUpdateLinkToPOPDF.ExecProc;
  MessageBox(0, 'PO Links have been updated!', 'Confirmation', MB_ICONWARNING or MB_OK);
end;

procedure TfrmProdSchedule.tvPurchaseOrdersMouseDown(Sender: TObject;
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
      popPOTT.Popup(APoint.X,Apoint.Y)
    end;
  end;
end;

procedure TfrmProdSchedule.tvPurchaseOrderspd_NotifyCMStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sDue, sNotify : String;
begin
  inherited;
  sDue      := VarToStr(ARecord.Values[tvPurchaseOrdersCommittedDeliveryWeek.Index]);
  sNotify   := VarToStr(ARecord.Values[tvPurchaseOrderspd_NotifyCM.Index]);

  if ((sNotify = '') AND (sDue = IntToStr(00))) then AStyle := dmProdSchedule.cxGreen;
end;

procedure TfrmProdSchedule.tvPurchaseOrderspd_POApprovalStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sToday, sDue, sPosted : String;
begin
  inherited;
  sToday    := DateTimeToStr(Now);
  sDue      := VarToStr(ARecord.Values[tvPurchaseOrderspd_PODueDate.Index]);
  sPosted   := VarToStr(ARecord.Values[tvPurchaseOrderspd_POApproval.Index]);

  if ((sPosted = '') AND (sDue <> '')) then
  begin
    if StrToDateTime(sDue) < StrToDateTime(sToday) then AStyle := dmProdSchedule.cxRed;
  end;
end;

procedure TfrmProdSchedule.tvCompetitorsCellClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  sCompetitorID: String;
  iRecord : integer;
  frmCompetitorDEF: TfrmCompetitorDEF;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  iRecord:= tvCompetitors.Controller.SelectedRecords[0].RecordIndex;
  sCompetitorID:= tvCompetitors.DataController.GetValue(iRecord, tvCompetitorsID.Index);

  frmCompetitorDEF := TfrmCompetitorDEF.Create(Self);
  try
    frmCompetitorDEF.CompetitorID := StrToIntDef(sCompetitorID,0);
    frmCompetitorDEF.ShowModal;
  finally
    frmCompetitorDEF.Release;
    qryCompetitors.Close;
    qryCompetitors.Open;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.tvCompetitorsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if AItem = tvCompetitorsWebSiteURL then
    AAllow := True
  else
    AAllow := False;
end;

procedure TfrmProdSchedule.tvSelectionsProcessContractorSelectionsCutOffStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  stageCol: TcxCustomGridTableItem;
  sCutOff: String;
  dtToday, dtTodayplus7 : String;
  fStage, fCutOff: Double;
begin
  inherited;
  sCutOff := VarToStr(ARecord.Values[Aitem.Index]);

  if Length(sCutOff) = 0 then exit;

  stageCol := (Sender as TcxGridDBTableView).GetColumnByFieldName('SelectionsStage');
  fCutOff := 2.5;
  if ExtractFloatValue(VarToStr(ARecord.Values[stageCol.Index]), fStage) then
  begin
   if fStage >= fCutOff  then exit;
  end;

  dtToday := FormatDateTime('yyyymmdd',Now);
  dtTodayplus7 := FormatDateTime('yyyymmdd',Now + 7);
  sCutOff := FormatDateTime('yyyymmdd',StrToDate(sCutOff));

  if sCutOff <= dtToday then aStyle := dmProdSchedule.styRed
  else
  if (sCutOff > dtToday) and (sCutOff <= dtTodayplus7) then aStyle := dmProdSchedule.stySubmitted;
end;

procedure TfrmProdSchedule.tvSelectionsProcessCustomDrawGroupCell(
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

procedure TfrmProdSchedule.tvSelectionsProcessCustomerCutOffStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  stageCol: TcxCustomGridTableItem;
  sCutOff: String;
  dtToday, dtTodayplus7 : String;
  fStage, fCutOff: Double;
begin
  inherited;
  sCutOff := VarToStr(ARecord.Values[Aitem.Index]);

  if Length(sCutOff) = 0 then exit;
  fCutOff := 2.4;
  stageCol := (Sender as TcxGridDBTableView).GetColumnByFieldName('SelectionsStage');
  if ExtractFloatValue(VarToStr(ARecord.Values[stageCol.Index]), fStage) then
  begin
   if fStage >= fCutOff then exit;
  end;

  dtToday := FormatDateTime('yyyymmdd',Now);
  dtTodayplus7 := FormatDateTime('yyyymmdd',Now + 7);
  sCutOff := FormatDateTime('yyyymmdd',StrToDate(sCutOff));

  if sCutOff <= dtToday then aStyle := dmProdSchedule.styRed
  else
  if (sCutOff > dtToday) and (sCutOff <= dtTodayplus7) then aStyle := dmProdSchedule.stySubmitted;
end;

procedure TfrmProdSchedule.tvSelectionsProcessDblClick(Sender: TObject);
var
  iRecordID, iJobID : Integer;
  frmSchedulingDEF : TfrmSchedulingDEF;
begin
  inherited;
  if tvSelectionsProcess.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crSQLWait;

  iRecordID := tvSelectionsProcess.Controller.SelectedRecords[0].RecordIndex;
  iJobID    := StrToIntDef(VarToStr(tvSelectionsProcess.DataController.GetValue(iRecordID, tvSelectionsProcessJobID.Index)),0);

  frmSchedulingDEF := TfrmSchedulingDEF.Create(Self);
  try
    frmSchedulingDEF.JobID := iJobID;
    frmSchedulingDEF.UserID := gasbinder.UserID;
    frmSchedulingDEF.ShowDates := False;
    frmSchedulingDEF.Selection := True;
    frmSchedulingDEF.Calling := 'Selection';
    frmSchedulingDEF.ShowModal;
  finally
    frmSchedulingDEF.Release;
    //UpdateStages;
    btnRefreshGrid.Click;
    tvSelectionsProcess.DataController.DataSet.Locate('JobID', iJobID,[]);
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.tvSelectionsProcessEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if ((AItem = tvSelectionsProcessNotes) or
      (AItem = tvSelectionsProcessJobFolderLink)) then
    AAllow := True
  else
    AAllow := False;
end;

procedure TfrmProdSchedule.tvSelectionsProcessMouseDown(Sender: TObject;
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
      popSelectionTT.Popup(APoint.X,Apoint.Y)
    end;
  end;
end;

procedure TfrmProdSchedule.tvSelectionsProcessNextFollowUpStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ARecord.Values[AItem.Index] < Date then AStyle := dmProdSchedule.styRed;
  if ARecord.Values[AItem.Index] = Date then AStyle := dmProdSchedule.styGreen;
end;

procedure TfrmProdSchedule.tvSelectionsProcessPCONumberStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  cellValue: String;
  Column: TcxCustomGridTableItem;
  Completed: String;
begin
  inherited;
  cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if Length(cellValue) = 0 then exit;

  Column := (Sender as TcxGridDBTableView).GetColumnByFieldName('PlanOverallStatus');
  Completed := VarToStr(ARecord.Values[Column.Index]);

  if ContainsText(Completed,'Approved') then
    AStyle := dmProdSchedule.styGreen
  else
     AStyle := dmProdSchedule.styRed;
end;

procedure TfrmProdSchedule.tvSelectionsProcesspd_pctDESPropertiesCloseUp(
  Sender: TObject);
begin
  inherited;
  qryPCTDesigner.Filtered := False;
end;

procedure TfrmProdSchedule.tvSelectionsProcesspd_pctDESPropertiesInitPopup(
  Sender: TObject);
begin
  inherited;
  qryPCTDesigner.Filtered := True;
end;

procedure TfrmProdSchedule.tvSelectionsProcessPlanOverallStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  dmProdSchedule.styPCOStatus.Color := GetStatusColor(VarToStr(ARecord.Values[Aitem.Index]));
  AStyle := dmProdSchedule.styPCOStatus;
end;

procedure TfrmProdSchedule.tvSelectionsProcessRevisionStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Active') then AStyle := dmProdSchedule.styActive;
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Submitted') then AStyle := dmProdSchedule.stySubmitted;
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Customer Approved') then AStyle := dmProdSchedule.styCustomerApproved;
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Builder Approved') then AStyle := dmProdSchedule.styBuilderApproved;
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Cancelled') then AStyle := dmProdSchedule.styCancelled;
end;

procedure TfrmProdSchedule.tvSelectionsProcessSelectionsStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Hold: String;
begin
  inherited;
  Hold := VarToStr(ARecord.Values[Aitem.Index]);
  if (ContainsText(Hold, 'Hold')) then aStyle := dmProdSchedule.styRed;
  if (ContainsText(Hold, 'Complete')) then aStyle := dmProdSchedule.styGreen;
  if (ContainsText(Hold, 'Ignore')) then aStyle := dmProdSchedule.cxYellow;
end;

procedure TfrmProdSchedule.Include1Click(Sender: TObject);
begin
  inherited;
  FinalIncludePL;
  DeliveryIncludePL;
  Include1.Checked := True;
  Exclude1.Checked := False;
end;

procedure TfrmProdSchedule.InstallScorecardReport1Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourglass;
  if frmShippedReport = nil then Application.CreateForm(TfrmShippedReport, frmShippedReport);
  frmShippedReport.sCaller := 'INSTALLSCORECARD';
  frmShippedReport.Show;
  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.MasterCabinetFileEditReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmMasterCabinetFileEditReport.exe');
end;

procedure TfrmProdSchedule.MasterChangeLogReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmCommittedDeliveryChangeLog.exe');
end;

procedure TfrmProdSchedule.MenuItem13Click(Sender: TObject);
var
  iRecordID : integer;
  sJobID: String;
begin
  inherited;
  if tvPurchaseOrders.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crSQLWait;
  iRecordID := tvPurchaseOrders.Controller.SelectedRecords[0].RecordIndex;
  sJobID :=  VarToStr(tvPurchaseOrders.DataController.GetValue(iRecordID, tvPurchaseOrdersID.Index));
  sJobnum := VarToStr(tvPurchaseOrders.DataController.GetValue(iRecordID, tvPurchaseOrdersJobNum.Index));
  sPart := VarToStr(tvPurchaseOrders.DataController.GetValue(iRecordID, tvPurchaseOrdersPart.Index));

  if frmTaskScheduleInfo = nil then frmTaskScheduleInfo := TfrmTaskScheduleInfo.Create(Application);
  try
    frmTaskScheduleInfo.JobID := StrToIntDef(sJobID,0);
    frmTaskScheduleInfo.UserID := gasBinder.UserID;
    frmTaskScheduleInfo.Show;
  finally
//      frmTaskScheduleInfo.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.MenuItem2Click(Sender: TObject);
var
  iRecordID : integer;
  sJobID: String;
begin
  inherited;
  if tvLotStatus.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crSQLWait;
  iRecordID := tvLotStatus.Controller.SelectedRecords[0].RecordIndex;
  sJobID :=  VarToStr(tvLotStatus.DataController.GetValue(iRecordID, tvLotStatusID.Index));
  sJobnum := VarToStr(tvLotStatus.DataController.GetValue(iRecordID, tvLotStatusJobNum.Index));
  sPart := VarToStr(tvLotStatus.DataController.GetValue(iRecordID, tvLotStatusPart.Index));
  if frmTaskScheduleInfo = nil then frmTaskScheduleInfo := TfrmTaskScheduleInfo.Create(Application);
  try
    frmTaskScheduleInfo.JobID := StrToIntDef(sJobID,0);
    frmTaskScheduleInfo.UserID := gasBinder.UserID;
    frmTaskScheduleInfo.Show;
  finally
//      frmTaskScheduleInfo.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.MenuItem3Click(Sender: TObject);
var
  iRecordID : integer;
  sJobID: String;
  frmJobTaskTime: TfrmJobTaskTime;
begin
  inherited;
  if tvLotStatus.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crSQLWait;
  iRecordID := tvLotStatus.Controller.SelectedRecords[0].RecordIndex;
  sJobID :=  VarToStr(tvLotStatus.DataController.GetValue(iRecordID, tvLotStatusID.Index));
  sJobnum := VarToStr(tvLotStatus.DataController.GetValue(iRecordID, tvLotStatusJobNum.Index));
  sPart := VarToStr(tvLotStatus.DataController.GetValue(iRecordID, tvLotStatusPart.Index));

  frmJobTaskTime := TfrmJobTaskTime.Create(Application);
  try
    frmJobTaskTime.JobID := StrToIntDef(sJobID,0);
    frmJobTaskTime.ShowModal;
  finally
//      frmTaskScheduleInfo.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.MerchandizingOpportunities1Click(Sender: TObject);
var
  frmMerchandizingOpportunities: TfrmMerchandizingOpportunities;
begin
  inherited;
  frmMerchandizingOpportunities := TfrmMerchandizingOpportunities.Create(Self);
  try
    frmMerchandizingOpportunities.ShowModal;
  finally
    frmMerchandizingOpportunities.Release;
  end;
end;

procedure TfrmProdSchedule.MISCCharges1Click(Sender: TObject);
var
  frmMISC: TfrmMISC;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmMISC := TfrmMISC.Create(Self);
  try
    frmMISC.ShowModal;
  finally
    frmMisc.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.N5Click(Sender: TObject);
var
  frmChangeLogProjectComments: TfrmChangeLogProjectComments;
  FUpdated : Boolean;
begin
  inherited;
  FUpdated := False;
  if tvProjectLog.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crSQLWait;
  var iRecordID := tvProjectLog.Controller.SelectedRecords[0].RecordIndex;
  var sJobID :=  VarToStr(tvProjectLog.DataController.GetValue(iRecordID, tvProjectLogJobID.Index));

  frmChangeLogProjectComments := TfrmChangeLogProjectComments.Create(Self);
  try
    frmChangeLogProjectComments.JobID := StrTointDef(sJobID,0);
    frmChangeLogProjectComments.UserID := gasBinder.UserID;
    frmChangeLogProjectComments.ShowModal;
    FUpdated := frmChangeLogProjectComments.Updated;
  finally
    frmChangeLogProjectComments.Free;
    if FUpdated then btnRefreshGrid.Click;
    tvProjectLog.DataController.Search.Locate(tvProjectLogJobID.Index, sJobID);
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.NameReferenceTable1Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
    if frmNRT = nil then
      Application.CreateForm(TfrmNRT, frmNRT);

    with frmNRT do begin
      frmNRT.ShowModal;
      end;
    finally
    FreeAndNil(frmNRT);
    GetNames;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.OptionsProgram1Click(Sender: TObject);
var
  frmPMOptionsProgram: TfrmPMOptionsProgram;
  iRecordID : integer;
  sProjectID: String;
begin
  inherited;
  if tvFinalizePriority.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crSQLWait;
  iRecordID := tvFinalizePriority.Controller.SelectedRecords[0].RecordIndex;
  sProjectID :=  VarToStr(tvFinalizePriority.DataController.GetValue(iRecordID, tvFinalizePriorityProjectID.Index));

  frmPMOptionsProgram := TfrmPMOptionsProgram.Create(Self);
  try
    frmPMOptionsProgram.ProjectID := StrToIntDef(sProjectID,0);
    frmPMOptionsProgram.ShowModal;
  finally
    frmPMOptionsProgram.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.OptionTakeRateReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmOptionTakeRateReport.exe');
end;

procedure TfrmProdSchedule.PCO2Click(Sender: TObject);
var
  frmPCOsDEF: TfrmPCOsDEF;
  iRecordID : integer;
  sProjectID, sPCOID: String;
begin
  inherited;
  if tvProjectViewProject.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crSQLWait;
  iRecordID := tvProjectViewProject.Controller.SelectedRecords[0].RecordIndex;
  sProjectID :=  VarToStr(tvProjectViewProject.DataController.GetValue(iRecordID, tvProjectViewProjectProjectID.Index));
  sPCOID :=  VarToStr(tvProjectViewProject.DataController.GetValue(iRecordID, tvProjectViewProjectPCOID.Index));
  frmPCOsDEF := TfrmPCOsDEF.Create(self);
  try
    frmPCOsDEF.ProjectID := StrToIntDef(sProjectID, 0);
    frmPCOsDEF.PCOID := StrToIntDef(sPCOID, 0);
    frmPCOsDEF.UserID := gasBinder.UserID;
    frmPCOsDEF.ShowModal;
  finally
    frmPCOsDEF.Release;
    if cbProjectSetupView.ItemIndex = 0 then
    begin
      qryProjectSetupStage.Close;
      qryProjectSetupStage.Open;
      qryProjectSetupProject.Close;
    end
    else
    begin
      qryProjectSetupProject.Close;
      qryProjectSetupProject.Open;
      qryProjectSetupStage.Close;
    end;
  end;
end;

procedure TfrmProdSchedule.PCOCategories1Click(Sender: TObject);
var
  frmPCOCategories: TfrmPCOCategories;
begin
  inherited;
  frmPCOCategories := TfrmPCOCategories.Create(self);
  try
    frmPCOCategories.ShowModal;
  finally
    frmPCOCategories.Release;
  end;
end;

procedure TfrmProdSchedule.PCOCategoryItemsTasks1Click(Sender: TObject);
var
  frmPCOTasks: TfrmPCOTasks;
begin
  inherited;
  frmPCOTasks := TfrmPCOTasks.Create(self);
  try
    frmPCOTasks.ShowModal;
  finally
    frmPCOTasks.Release;
  end;
end;

procedure TfrmProdSchedule.PCOChangelogReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmPCOChangelogReport.exe');
end;

procedure TfrmProdSchedule.PCOs1Click(Sender: TObject);
var
  frmProjectPCOs : TfrmProjectPCOs;
  iRecordID : integer;
  sProjectID: String;
begin
  inherited;
  if tvProjectLog.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crSQLWait;
  iRecordID := tvProjectLog.Controller.SelectedRecords[0].RecordIndex;
  sProjectID :=  VarToStr(tvProjectLog.DataController.GetValue(iRecordID, tvProjectLogProjectID.Index));

  frmProjectPCOs := TfrmProjectPCOs.Create(self);
  try
    frmProjectPCOs.ProjectID := StrTointDef(sProjectID,0);
    frmProjectPCOs.UserID := gasBinder.UserID;
    frmProjectPCOs.ShowModal;
  finally
    frmProjectPCOs.Release;
    btnRefreshGrid.Click;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.PMList1Click(Sender: TObject);
var
  frmPCTPMList: TfrmPCTPMList;
begin
  inherited;
  frmPCTPMList := TfrmPCTPMList.Create(Self);
  try
    frmPCTPMList.ShowModal;
  finally
    frmPCTPMList.Release;
    dmProdSchedule.qryPCTPM.Close;
    dmProdSchedule.qryPCTPM.Open;
  end;
end;

procedure TfrmProdSchedule.pmLotStatusPopup(Sender: TObject);
var
  iRecordID : integer;
  sDate: String;
begin
  inherited;
  if tvLotStatus.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvLotStatus.Controller.SelectedRecords[0].RecordIndex;
  sDate := VarToStr(tvLotStatus.DataController.GetValue(iRecordID, tvLotStatusFinalVersionDate.Index));
//  ViewSelections1.Enabled := Length(sDate) > 0;
end;

procedure TfrmProdSchedule.popDeliveryPopup(Sender: TObject);
var
  iRecordID : integer;
  sDate: String;
begin
  inherited;
  if tvDeliveryStatus.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvDeliveryStatus.Controller.SelectedRecords[0].RecordIndex;
  sDate := VarToStr(tvDeliveryStatus.DataController.GetValue(iRecordID, tvDeliveryStatusFinalVersionDate.Index));
end;

procedure TfrmProdSchedule.popFinalTTPopup(Sender: TObject);
var
  iRecordID : integer;
  sDate: String;
  sProjectID: String;
begin
  inherited;
  if tvFinalizePriority.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvFinalizePriority.Controller.SelectedRecords[0].RecordIndex;
  sDate := VarToStr(tvFinalizePriority.DataController.GetValue(iRecordID, tvFinalizePriorityFinalVersionDate.Index));
  sProjectID := VarToStr(tvFinalizePriority.DataController.GetValue(iRecordID, tvFinalizePriorityProjectID.Index));

  OptionsProgram1.Enabled := StrToIntDef(sProjectID,0) > 0;
end;

procedure TfrmProdSchedule.popProjectLogTTPopup(Sender: TObject);
var
  iRecordID : integer;
  sProjectID: String;
begin
  inherited;
  if tvProjectLog.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvProjectLog.Controller.SelectedRecords[0].RecordIndex;
  sProjectID := VarToStr(tvProjectLog.DataController.GetValue(iRecordID, tvProjectLogProjectID.Index));
  PCOs1.Enabled := Length(sProjectID) > 0;
end;

procedure TfrmProdSchedule.popSelectionTTPopup(Sender: TObject);
var
  iRecordID: Integer;
  sOptionsPricingID: String;
begin
  inherited;

  if tvSelectionsProcess.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvSelectionsProcess.Controller.SelectedRecords[0].RecordIndex;
  sOptionsPricingID := VarToStr(tvSelectionsProcess.DataController.GetValue(iRecordID, tvSelectionsProcessOptionsPricingID.Index));

  ViewOptionsProgram1.Enabled := StrToIntDef(sOptionsPricingID,0) > 0;
end;

procedure TfrmProdSchedule.PrintSchedules1Click(Sender: TObject);
var
  frmPrintingSchedules: TfrmPrintingSchedules;
begin
  inherited;
  if (MessageDlg('Are you sure?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    Screen.Cursor := crHourGlass;
    frmPrintingSchedules := TfrmPrintingSchedules.Create(Self);
    try
//      frmPrintingSchedules.PDFPath := cPrintSchedulePath;
      frmPrintingSchedules.PDFPath := gasBinder.DeliverySchedule;
//      frmPrintingSchedules.ShowModal;
      frmPrintingSchedules.Show;
      frmPrintingSchedules.Hide;
    finally
      frmPrintingSchedules.Release;
    end;
    Screen.Cursor := crDefault;
    MessageDlg('PDF''s Created.', mtConfirmation, [mbOK], 0);
    ShellExecute(Application.Handle, 'open', 'explorer.exe',
        PChar('/open,"' + gasBinder.DeliverySchedule+'"'), nil, SW_NORMAL);  end;
end;

procedure TfrmProdSchedule.ProjectChangeOrderReport1Click(Sender: TObject);
begin
  inherited;
    LaunchReports('gmProjectChangeOrderReport.exe');
end;

procedure TfrmProdSchedule.ProductionCloseRatioReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmProductionCloseRatioReport.exe');
end;

procedure TfrmProdSchedule.ProductionCustomerName1Click(Sender: TObject);
var
  frmProductionCustomerNameDEF: TfrmProductionCustomerNameDEF;
begin
  inherited;
  frmProductionCustomerNameDEF := TfrmProductionCustomerNameDEF.Create(Self);
  try
    frmProductionCustomerNameDEF.ShowModal;
  finally
    frmProductionCustomerNameDEF.Release;
  end;
end;

procedure TfrmProdSchedule.ProductionLotsForecastReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmProductionDeliveryForecastReport.exe');
end;

procedure TfrmProdSchedule.ProductionOptionCategoryPriceReport1Click(
  Sender: TObject);
begin
  inherited;
  LaunchReports('gmProductionOptionCategoryPriceReport.exe');
end;

procedure TfrmProdSchedule.ProductionProposalReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmProductionProposalReport.exe');
end;

procedure TfrmProdSchedule.ProductionSalesIssueDetailReport1Click(
  Sender: TObject);
begin
  inherited;
  LaunchReports('gmProductionSalesIssuesDetailReport.exe');
end;

procedure TfrmProdSchedule.ProductionSelectionsReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmProductionSelectionsReport.exe');
end;

procedure TfrmProdSchedule.ProductionTaskTimeReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmProductionTaskTimeReport.exe');
end;

procedure TfrmProdSchedule.ProductionTimeAuditReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmProductionTimeAuditReport.exe');
end;

procedure TfrmProdSchedule.ProjectComments1Click(Sender: TObject);
var
  frmChangeLogProjectComments: TfrmChangeLogProjectComments;
  FUpdated : Boolean;
begin
  inherited;
  FUpdated := False;
  if tvProjectViewStage.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crSQLWait;
  var iRecordID := tvProjectViewStage.Controller.SelectedRecords[0].RecordIndex;
  var sJobID :=  VarToStr(tvProjectViewStage.DataController.GetValue(iRecordID, tvProjectViewStageJobID.Index));

  frmChangeLogProjectComments := TfrmChangeLogProjectComments.Create(Self);
  try
    frmChangeLogProjectComments.JobID := StrTointDef(sJobID,0);
    frmChangeLogProjectComments.UserID := gasBinder.UserID;
    frmChangeLogProjectComments.ShowModal;
    FUpdated := frmChangeLogProjectComments.Updated;
  finally
    frmChangeLogProjectComments.Free;
    if FUpdated then btnRefreshGrid.Click;
    tvProjectViewStage.DataController.Search.Locate(tvProjectViewStageJobID.Index, sJobID);
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.ProjectComments2Click(Sender: TObject);
var
  frmChangeLogProjectComments: TfrmChangeLogProjectComments;
  FUpdated : Boolean;
begin
  inherited;
  FUpdated := False;
  if tvProjectViewProject.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crSQLWait;
  var iRecordID := tvProjectViewProject.Controller.SelectedRecords[0].RecordIndex;
  var sJobID :=  VarToStr(tvProjectViewProject.DataController.GetValue(iRecordID, tvProjectViewProjectJobID.Index));

  frmChangeLogProjectComments := TfrmChangeLogProjectComments.Create(Self);
  try
    frmChangeLogProjectComments.JobID := StrTointDef(sJobID,0);
    frmChangeLogProjectComments.UserID := gasBinder.UserID;
    frmChangeLogProjectComments.ShowModal;
    FUpdated := frmChangeLogProjectComments.Updated;
  finally
    frmChangeLogProjectComments.Free;
    if FUpdated then btnRefreshGrid.Click;
    tvProjectViewProject.DataController.Search.Locate(tvProjectViewProjectJobID.Index, sJobID);
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.ProjectContacts1Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
    if frmAssignContact = nil then
      Application.CreateForm(TfrmAssignContact, frmAssignContact);

    frmAssignContact.ShowModal;
  finally
    FreeAndNil(frmAssignContact);
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.ProjectDesignStandardsReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmProjectDesignStandardsReport.exe');
end;

procedure TfrmProdSchedule.ProjectDetails1Click(Sender: TObject);
var
  iRecordID: Integer;
  frmProjectDetails: TfrmProjectDetails;
  sProjectID, sStage, sPCOID: String;
begin
  inherited;
  if tvProjectViewStage.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvProjectViewStage.Controller.SelectedRecords[0].RecordIndex;
  sStage := VarToStr(tvProjectViewStage.DataController.GetValue(iRecordID, tvProjectViewStageStage.Index));
  sPCOID := VarToStr(tvProjectViewStage.DataController.GetValue(iRecordID, tvProjectViewStagePCOID.Index));
  sProjectID := VarToStr(tvProjectViewStage.DataController.GetValue(iRecordID, tvProjectViewStageProjectID.Index));

  frmProjectDetails := TfrmProjectDetails.Create(Self);
  try
    frmProjectDetails.JobID := GetProjectJobID(StrTointDef(sProjectID,0));
    frmProjectDetails.UserID := gasBinder.UserID;
    frmProjectDetails.Stage := sStage;
    frmProjectDetails.PCOID := StrToIntDef(sPCOID,0);
    frmProjectDetails.CallingTab := 'ProjectSetup';
    frmProjectDetails.ShowModal;
  finally
    frmProjectDetails.Release;
    btnRefreshGrid.Click;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.ProjectProcessImprovement1Click(Sender: TObject);
var
  frmProcessImprovementByProject: TfrmProcessImprovementByProject;
  iRecordID : integer;
  sProjectID: String;
begin
  inherited;
  if tvFinalizePriority.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvFinalizePriority.Controller.SelectedRecords[0].RecordIndex;
  sProjectID :=  VarToStr(tvFinalizePriority.DataController.GetValue(iRecordID, tvFinalizePriorityProjectID.Index));

  frmProcessImprovementByProject := TfrmProcessImprovementByProject.Create(Application);
  try
    frmProcessImprovementByProject.ProjectID := StrTointDef(sProjectID,-1);
    frmProcessImprovementByProject.Show;
  finally
//    frmProcessImprovementByProject.Release;
  end;
end;

procedure TfrmProdSchedule.ProjectRevisionCategories1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmProjectRevisionCategories.exe');
end;

procedure TfrmProdSchedule.Projects1Click(Sender: TObject);
var
  frmProjects: TfrmProjects;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmProjects := TfrmProjects.Create(Self);
  try
    frmProjects.UserID := gasBinder.UserID;
    frmProjects.ShowModal;
  finally
    frmProjects.Release;
  end;

  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.ProjectSetup1Click(Sender: TObject);
var
  frmProjectSetup: TfrmProjectSetup;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmProjectSetup := TfrmProjectSetup.Create(Self);
  try
    frmProjectSetup.UserID := gasBinder.UserID;
    frmProjectSetup.ShowModal;
  finally
    frmProjectSetup.Release;
  end;

  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.ProjectTypes1Click(Sender: TObject);
var
  frmProjectTypes: TfrmProjectTypes;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmProjectTypes := TfrmProjectTypes.Create(Self);
  try
    frmProjectTypes.ShowModal;
  finally
    frmProjectTypes.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.ProposalChangeOrderStatus1Click(Sender: TObject);
var
  frmRevisionChangeOrderStatusDEF: TfrmRevisionChangeOrderStatusDEF;
begin
  inherited;
  frmRevisionChangeOrderStatusDEF := TfrmRevisionChangeOrderStatusDEF.Create(self);
  try
    frmRevisionChangeOrderStatusDEF.ShowModal;
  finally
    frmRevisionChangeOrderStatusDEF.Release;
  end;
end;

procedure TfrmProdSchedule.Refresh1Click(Sender: TObject);
begin
  inherited;
  GetExceptionsCount;
end;

procedure TfrmProdSchedule.RetailSales1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmProductionRetailSalesReport.exe');
end;

procedure TfrmProdSchedule.Rooms1Click(Sender: TObject);
begin
  inherited;
end;

// return starting month of quarter
function TfrmProdSchedule.StartMonthOfQuarter(const ADate: TDateTime): Integer;
var
  iMonth: Integer;
begin
  Result := -1;
  iMonth := dxGetDateElement(ADate, demonth);
  if (iMonth >= 1) and (iMonth <= 3 ) then
    Result := 1
  else if (iMonth >= 4) and (iMonth <= 6) then
    Result := 4
  else if (iMonth >= 7) and (iMonth <= 9) then
    Result := 7
  else if (iMonth >= 10) and (iMonth <= 12) then
    Result := 10
//  Result := dxGetDateElement(ADate, deMonth) div 4 * 3 + 1;
end;


procedure TfrmProdSchedule.btnReconcileClick(Sender: TObject);
begin
  inherited;
  try
    if frmReconcileTasks = nil then
      Application.CreateForm(TfrmReconcileTasks, frmReconcileTasks);

    with frmReconcileTasks do
    begin
      frmReconcileTasks.ShowModal;
      btnRefreshGrid.Click;
    end;
  finally
    FreeAndNil(frmReconcileTasks);
  end;
end;

procedure TfrmProdSchedule.btnRefreshGridClick(Sender: TObject);
begin
  inherited;
  btnCopySiteReadyDates.Enabled := True;
end;

procedure TfrmProdSchedule.btnRequestforActionClick(Sender: TObject);
var
  frmRequestForAction: TfrmRequestForAction;
begin
  inherited;
  frmRequestForAction := TfrmRequestForAction.Create(Self);
  try
    frmRequestForAction.WOID:= -1;
    frmRequestForAction.UserID:= gasBinder.UserID;
    frmRequestForAction.ShowModal;
  finally
    frmRequestForAction.Release;
  end;
end;

procedure TfrmProdSchedule.btnResetFilterClick(Sender: TObject);
begin
  inherited;
  cbContractorDelivery.Clear;
  cbProjectList.Clear;
  with dmProdSchedule.qryProdDelivery do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Prod_Schedule_View ');
    Open;
  end;
end;

procedure TfrmProdSchedule.btnResetGridClick(Sender: TObject);
var
  i : integer;
begin
  inherited;
  if (cxtabcontrol1.Tabindex = 0) or (cxtabcontrol1.Tabindex = 3) then
  begin
    for I := 0 to (grdProdSchedule.ActiveView as TcxGridDBTableView).ColumnCount - 1 do
    begin
      if (grdProdSchedule.ActiveView as TcxGridDBTableView).Columns[i].HeaderGlyph <> Nil then
      begin
        (grdProdSchedule.ActiveView as TcxGridDBTableView).Columns[i].HeaderGlyph := Nil;
        (grdProdSchedule.ActiveView as TcxGridDBTableView).Columns[i].tag := 0;
      end;
      Next;
    end;
  end;

  //  btnResetDelivery.Click;
  btnCopySiteReadyDates.Enabled := True;
  for I := 0 to tvDeliveryStatus.ColumnCount - 1 do
  begin
    tvDeliveryStatus.Columns[i].Visible := False;
  end;

  tvDeliveryStatusJobNum.Visible :=True;
  tvDeliveryStatusPart.Visible :=True;
  tvDeliveryStatusRoleJobSuper.Visible :=True;
  tvDeliveryStatuspd_pctPM.Visible :=True;
  tvDeliveryStatusContractor.Visible :=True;
  tvDeliveryStatusProjectName.Visible :=True;
  tvDeliveryStatusBuildingNumber.Visible :=True;
  tvDeliveryStatusLot_Num.Visible :=True;
  tvDeliveryStatuspd_BuildSequence.Visible :=True;
  tvDeliveryStatuspd_Release.Visible :=True;
  tvDeliveryStatuspd_ConstructionReleaseDate.Visible :=True;
  tvDeliveryStatusPlan.Visible :=True;
  tvDeliveryStatusLateChangeStatus.Visible :=True;
  tvDeliveryStatusCalcScheduledFieldMeasure.Visible :=True;
  tvDeliveryStatusFinal_Field_Measure.Visible :=True;
  tvDeliveryStatusTheRealSelectionStatus.Visible :=True;
  tvDeliveryStatuspd_ConstructionStatus.Visible :=True;
  tvDeliveryStatusCommitted_Delivery_Qualifier.Visible :=True;
  tvDeliveryStatusSite_Ready_Date.Visible :=True;
  tvDeliveryStatusStorageToCommit.Visible :=True;
  tvDeliveryStatusRequest_New_CDD.Visible :=True;
  tvDeliveryStatusCommitted_Delivery_Date.Visible :=True;
  tvDeliveryStatuspd_Comments.Visible :=True;
  FSchedulingView := True;
  btnSchedulingView.Caption := 'Delivery View';
  if (cxtabcontrol1.Tabindex = 7) then cbSelectionsView.ItemIndex := 0;

  grdProdSchedule.ActiveView.DataController.Groups.FullExpand;

  if cxTabControl1.TabIndex = 10 then cbPCOView.ItemIndex := 0;
end;

procedure TfrmProdSchedule.btnTaskScheduleClick(Sender: TObject);
begin
  inherited;
  LaunchReports('gmTaskSchedule.exe');
  GetLateTaskCount;
end;

procedure TfrmProdSchedule.btnTimeTrackingClick(Sender: TObject);
var
  frmTimeTracker: TfrmTimeTracker;
begin
  inherited;
  frmTimeTracker := TfrmTimeTracker.Create(Application);
  try
    frmTimeTracker.UserID := GasBinder.UserID;
    frmTimeTracker.Show;
  finally
//    frmTimeTracker.Release;
  end;
  GetExceptionsCount;
end;

procedure TfrmProdSchedule.btnUnAssignedErrorsClick(Sender: TObject);
var
  frmProductionUnassignedErrors: TfrmProductionUnassignedErrors;
begin
  inherited;
  frmProductionUnassignedErrors := TfrmProductionUnassignedErrors.Create(Self);
  try
    frmProductionUnassignedErrors.ShowModal;
  finally
    frmProductionUnassignedErrors.Release;
  end;
end;

procedure TfrmProdSchedule.btnUpdateDatesClick(Sender: TObject);
begin
  inherited;
  btnRefreshGrid.Click;

  MessageBox(0, 'Updated Successfully!', 'Confirmation', MB_ICONWARNING or MB_OK);
end;

procedure TfrmProdSchedule.BuilderBillingProfiles1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmBuilderBillingProfiles.exe');
end;

procedure TfrmProdSchedule.BuilderMarginAmountReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmBuilderMarginAmountsReport.exe');
end;

procedure TfrmProdSchedule.BuilderOptionPrograms1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmBuilderProgram.exe');
end;

procedure TfrmProdSchedule.btnExceptionsClick(Sender: TObject);
var
  frmTimeExceptions: TfrmTimeExceptions;
begin
  inherited;
  frmTimeExceptions := TfrmTimeExceptions.Create(Self);
  try
    frmTimeExceptions.UserID := gasBinder.UserID;
    frmTimeExceptions.ShowModal;
  finally
    frmTimeExceptions.Release;
  end;
  GetExceptionsCount;
end;

function TfrmProdSchedule.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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

// return the quarter a date is in
function TfrmProdSchedule.GetDateQuarterValue(ADate: TDateTime): String;
var
  sqtr, sYr: string;
  i, iQtr: integer;
begin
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

procedure TfrmProdSchedule.GetJobAuditCount(const aUserID, aAuditType: String);
begin
  inherited;
//  if not(Assigned(frmJobAudits)) then frmJobAudits := TfrmJobAudits.Create(Application);
  qryJobAuditCount.Close;
  qryJobAuditCount.Parameters.ParamByName('UserID').Value := gasBinder.UserID;
  qryJobAuditCount.Parameters.ParamByName('AuditType').Value := aAuditType;
  qryJobAuditCount.Open;
  if qryJobAuditCount.RecordCount > 0 then
    btnJobAudits.Caption := 'Action Needed ('+qryJobAuditCount.FieldByName('AuditCount').AsString+')';

  if qryJobAuditCount.FieldByName('AuditCount').AsInteger = 0 then
  begin
    btnJobAudits.Colors.Normal := clMoneyGreen;
  end
  else
  begin
    btnJobAudits.Colors.Normal := $008080FF;
  end;
  qryJobAuditCount.Close;
end;

procedure TfrmProdSchedule.GreenFolderComplete1Click(Sender: TObject);
begin
  inherited;
  screen.Cursor := crHourGlass;
  try
    if frmGreenFolderComp = nil then
      Application.CreateForm(TfrmGreenFolderComp, frmGreenFolderComp);
    with frmGreenFolderComp do begin
      frmGreenFolderComp.sCaller := 'Production';
      frmGreenFolderComp.Show;
      end;
    finally
  end;
  screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.GroupByQuarter1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdProdSchedule.ActiveLevel.GridView);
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

procedure TfrmProdSchedule.GroupThisColumnByDay1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdProdSchedule.ActiveLevel.GridView);
  I := CurrentView.Columns[HitColumn].GroupIndex;
  CurrentView.Columns[HitColumn].GroupIndex := -1;
  CurrentView.Items[HitColumn].Tag := 0;
  CurrentView.Columns[HitColumn].HeaderGlyph := nil;
  ABmp := TBitMap.Create;
  imgLstSortGlyphs.GetBitMap(0,ABmp);
  CurrentView.Columns[HitColumn].HeaderGlyph.Assign(ABmp);
  CurrentView.Columns[HitColumn].GroupIndex := I;
  CurrentView.ViewData.Collapse(true);
  FreeAndNil(Abmp)
end;

procedure TfrmProdSchedule.GroupThisColumnByMonth1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdProdSchedule.ActiveLevel.GridView);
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

procedure TfrmProdSchedule.GroupThisColumnByWeek1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdProdSchedule.ActiveLevel.GridView);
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

procedure TfrmProdSchedule.GroupThisColumnByYear1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(grdProdSchedule.ActiveLevel.GridView);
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

procedure TfrmProdSchedule.LateChangeInfo1Click(Sender: TObject);
var
  iRecordID : integer;
  sJobID: String;
  frmLateChanges: TfrmLateChanges;
begin
  inherited;
  if tvFinalizePriority.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crSQLWait;
  iRecordID := tvFinalizePriority.Controller.SelectedRecords[0].RecordIndex;
  sJobID :=  VarToStr(tvFinalizePriority.DataController.GetValue(iRecordID, tvFinalizePriorityID.Index));

  frmLateChanges := TfrmLateChanges.Create(Self);
  try
    frmLateChanges.JobID := StrToIntDef(sJobID,0);
    frmLateChanges.UserID := gasBinder.UserID;
    frmLateChanges.ShowModal;
  finally
    frmLateChanges.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.LateChangesReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmLateChangesReport.exe');
end;

procedure TfrmProdSchedule.LaunchReports(const sFile: string);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True',
     ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.LotPCO1Click(Sender: TObject);
var
  iRecordID : integer;
  sJobID: String;
  frmLotProcessingInformation: TfrmLotProcessingInformation;
begin
  inherited;
  if tvLotStatus.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crSQLWait;
  iRecordID := tvLotStatus.Controller.SelectedRecords[0].RecordIndex;
  sJobID :=  VarToStr(tvLotStatus.DataController.GetValue(iRecordID, tvLotStatusID.Index));

  frmLotProcessingInformation := TfrmLotProcessingInformation.Create(Self);
  try
    frmLotProcessingInformation.JobID := StrToIntDef(sJobID,0);
    frmLotProcessingInformation.UserID := gasBinder.UserID;
    frmLotProcessingInformation.ShowModal;
  finally
    frmLotProcessingInformation.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.LotPCO2Click(Sender: TObject);
var
  iRecordID : integer;
  sJobID: String;
  frmLotProcessingInformation: TfrmLotProcessingInformation;
begin
  inherited;
  if tvFinalizePriority.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crSQLWait;
  iRecordID := tvFinalizePriority.Controller.SelectedRecords[0].RecordIndex;
  sJobID :=  VarToStr(tvFinalizePriority.DataController.GetValue(iRecordID, tvFinalizePriorityID.Index));

  frmLotProcessingInformation := TfrmLotProcessingInformation.Create(Self);
  try
    frmLotProcessingInformation.JobID := StrToIntDef(sJobID,0);
    frmLotProcessingInformation.UserID := gasBinder.UserID;
    frmLotProcessingInformation.ShowModal;
  finally
    frmLotProcessingInformation.Release;
    btnRefreshGrid.Click;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.LotPCO4Click(Sender: TObject);
var
  iRecordID : integer;
  sJobID: String;
  frmLotProcessingInformation: TfrmLotProcessingInformation;
begin
  inherited;
  if tvDeliveryStatus.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crSQLWait;
  iRecordID := tvDeliveryStatus.Controller.SelectedRecords[0].RecordIndex;
  sJobID :=  VarToStr(tvDeliveryStatus.DataController.GetValue(iRecordID, tvDeliveryStatusID.Index));

  frmLotProcessingInformation := TfrmLotProcessingInformation.Create(Self);
  try
    frmLotProcessingInformation.JobID := StrToIntDef(sJobID,0);
    frmLotProcessingInformation.UserID := gasBinder.UserID;
    frmLotProcessingInformation.ShowModal;
  finally
    frmLotProcessingInformation.Release;
    btnRefreshGrid.Click;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.LotProcessingInformation1Click(Sender: TObject);
var
  iRecordID : integer;
  sJobID: String;
  frmLotProcessingInformation: TfrmLotProcessingInformation;
begin
  inherited;
  if tvFinalizePriority.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crSQLWait;
  iRecordID := tvFinalizePriority.Controller.SelectedRecords[0].RecordIndex;
  sJobID :=  VarToStr(tvFinalizePriority.DataController.GetValue(iRecordID, tvFinalizePriorityID.Index));

  frmLotProcessingInformation := TfrmLotProcessingInformation.Create(Self);
  try
    frmLotProcessingInformation.JobID := StrToIntDef(sJobID,0);
    frmLotProcessingInformation.UserID := gasBinder.UserID;
    frmLotProcessingInformation.ShowModal;
  finally
    frmLotProcessingInformation.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.LotStatus1Click(Sender: TObject);
var
  frmLotStatusesDEF: TfrmLotStatusesDEF;
begin
  inherited;
  frmLotStatusesDEF := TfrmLotStatusesDEF.Create(Self);
  try
    frmLotStatusesDEF.UserID := gasBinder.UserID;
    frmLotStatusesDEF.ShowModal;
  finally
    frmLotStatusesDEF.Release;
  end;
end;

procedure TfrmProdSchedule.LotStatusReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmLotStatusReport.exe');
end;

procedure TfrmProdSchedule.GetEditsCount;
begin
  qryEditsCount.Close;
  qryEditsCount.Open;
  if qryEditsCount.RecordCount > 0 then
    btnMasterFileEdits.Caption := 'Master File Edits ('+qryEditsCount.FieldByName('EditsCount').AsString+')';

  if qryEditsCount.FieldByName('EditsCount').AsInteger = 0 then
  begin
    btnMasterFileEdits.Colors.Normal := clMoneyGreen;
  end
  else
  begin
    btnMasterFileEdits.Colors.Normal := $008080FF;
  end;
  qryEditsCount.Close;

end;

procedure TfrmProdSchedule.GetExceptionsCount;
begin
  qryGetExceptionCount.Close;
  qryGetExceptionCount.Open;
  btnExceptions.Caption := 'Exceptions ('+IntToStr(qryGetExceptionCount.RecordCount)+')';

  if qryGetExceptionCount.RecordCount = 0 then
  begin
    btnExceptions.Colors.Normal := clMoneyGreen;
  end
  else
  begin
    btnExceptions.Colors.Normal := $008080FF;
  end;
  qryGetExceptionCount.Close;
end;

procedure TfrmProdSchedule.Exclude1Click(Sender: TObject);
begin
  inherited;
  FinalExcludePL;
  DeliveryExcludePL;
  Include1.Checked := False;
  Exclude1.Checked := True;
end;

procedure TfrmProdSchedule.ExecuteApp(sAppName, sPath: String);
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

function TfrmProdSchedule.ExtractFloatValue(const S: string;
  out Value: Double): Boolean;
var
  Match: TMatch;
begin
  // Regex pattern: optional minus sign, digits, optional decimal part
  Match := TRegEx.Match(S, '[-+]?\d+(\.\d+)?');
  Result := Match.Success and TryStrToFloat(Match.Value, Value);
end;

procedure TfrmProdSchedule.GetLatestAppVersion(sSentAppName: String);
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

  sAppParams:= 'AppParams="' + RightStr(sSentAppName, Length(sSentAppName) - Pos('.exe', sSentAppName) - 4) + '"';  //get parameter for app being called
  sAppName:= LeftStr(sSentAppName, Pos('.exe', sSentAppName) + 3);  //strip off parameters
  sWorkingDirectory:=  GetCurrentDir; //ExtractFileDir(sAppName);
  sWorkingDirectory := 'C:\pcttoday\modules';
  if pos('.\', sWorkingDirectory) = 1 then begin
    sWorkingDirectory:= RightStr(sWorkingDirectory, Length(sWorkingDirectory) - 2);
    sWorkingDirectory:= ExtractFilePath(Application.ExeName) + sWorkingDirectory;
  end;

  sAppName:= ExtractFileName(sAppName);                                          //strip off any blanks
  sDBServer:= 'dbServer=' + dmgasBinder.sServer;
  AppLog.Msg := '    Searching for Active App: ' + sAppName;
  with dmGASBinder.qrySearch do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM gasApps WHERE AppID = ''' + sAppName + ''' AND Active = 1');
    Open;
    if not Eof then begin
      sAppVer:= FieldByName('CurrentVersion').AsString;
      AppLog.Msg := '    APP Version FOUND';
    end else begin
      MessageDlg('Cannot find a current version of ' + sAppName + '. Please notify IT',
                 mtError, [mbOK], 0);
      AppLog.Msg := '      Could not find an active version of ' + sAppName;
      AppLog.Msg := '    Exit GetLatestAppVersion: [' + sSentAppName + ']';
      exit;
    end;
  end;    // with

  sCommandLine := SHARED_APP_FOLDER + 'gasGUM.EXE AppID=' + sAppName + //debug
                    ' AppVer=' + sAppVer + ' AppDir=' + sWorkingDirectory +
                    ' AutoUpdate=True ' + sDBServer + ' ' + sAppParams;
  AppLog.Msg := 'CommandLine = ' + sCommandLine;
  Applog.Msg := 'Current Directory = ' + GetCurrentDir;
  Applog.Msg := '    Working Directory = ' + sWorkingDirectory;
  Applog.Msg := 'Calling gasGUM: ' + sCommandline;

  with JvCreateProcess1 do begin
    CommandLine:= sCommandLine;
    CurrentDirectory:= '';
    bWaitForTerminate:= WaitForTerminate;  //save last wait state
    WaitForTerminate:= True;
    Run;
    while state = psWaiting do begin
      Sleep(100);
      Application.ProcessMessages;
    end;    // while
    WaitForTerminate:= bWaitForTerminate;  //restore previous wait state.
  end;    // with

  AppLog.Msg := '    Exit GetLatestAppVersion: [' + sSentAppName + ']';
end;

procedure TfrmProdSchedule.GetLateTaskCount;
begin
  qryGetLateTaskCount.Close;
  qryGetLateTaskCount.Open;
  btnTaskSchedule.Caption := 'Task Schedule ('+IntToStr(qryGetLateTaskCount.FieldByName('LateTasks').AsInteger)+')';

  if qryGetLateTaskCount.FieldByName('LateTasks').AsInteger = 0 then
  begin
    btnTaskSchedule.Colors.Normal := clMoneyGreen;
  end
  else
  begin
    btnTaskSchedule.Colors.Normal := $008080FF;
  end;
  qryGetLateTaskCount.Close;
end;

procedure TfrmProdSchedule.tvLotStatusCustomDrawGroupCell(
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

procedure TfrmProdSchedule.tvLotStatusDblClick(Sender: TObject);
var
  iRecordID, iJobID : Integer;
  frmSchedulingDEF : TfrmSchedulingDEF;
begin
  inherited;
  if tvLotStatus.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crSQLWait;

  iRecordID := tvLotStatus.Controller.SelectedRecords[0].RecordIndex;
  iJobID    := StrToIntDef(VarToStr(tvLotStatus.DataController.GetValue(iRecordID, tvLotStatusID.Index)),0);

  frmSchedulingDEF := TfrmSchedulingDEF.Create(Self);
  try
    frmSchedulingDEF.JobID := iJobID;
    frmSchedulingDEF.UserID := gasbinder.UserID;
    frmSchedulingDEF.ShowDates := False;
    frmSchedulingDEF.Selection := True;
    frmSchedulingDEF.Calling := 'LotStatus';
    frmSchedulingDEF.ShowModal;
  finally
    frmSchedulingDEF.Release;
    //UpdateStages;
    btnRefreshGrid.Click;
    GetJobAuditCount(gasBinder.UserID,'Lot Status');

    with tvLotStatus.DataController.DataSet do
    begin
      Locate('ID', iJobID,[]);
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProdSchedule.tvLotStatusEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if (AItem = tvLotStatuspdBuildSequence) or
//      ((AItem = tvLotStatuspd_pctPM) and (Length(VarToStr(tvLotStatuspd_pctPM.EditValue)) = 0)) or
       (AItem = tvLotStatuspd_PlannedFinalized) or
        (AItem = tvLotStatusRoleJobSuper) or
         (AItem = tvLotStatuspd_PreEng) or
          (AItem = tvLotStatuspd_Comments) or
           (AItem = tvLotStatuspdRelease) or
            (AItem = tvLotStatusJobFolderLink) or
             (AItem = tvLotStatusPlannedMfgStart) or
              (AItem = tvLotStatuspd_Priority) or
               (AItem = tvLotStatusPMComments) or
                (AItem = tvLotStatuspd_LinkToPDF) then
    AAllow := True
  else
    AAllow := False;

//  if Length(VarToStr(tvLotStatuspd_pctPM.EditValue)) > 0 then AAllow := False;
end;

procedure TfrmProdSchedule.tvLotStatusHasStructuralOptionsStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sOptions: String;
begin
  inherited;
  sOptions := VarToStr((ARecord.Values[Aitem.Index]));
  if (ContainsText(sOptions, 'True')) then aStyle := dmProdSchedule.styGreen;
  if (ContainsText(sOptions, 'False')) then aStyle := dmProdSchedule.styRed;
end;

procedure TfrmProdSchedule.tvLotStatusJobFolderLinkGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
var
  iRecordID: integer;
  sJobNum, sFolder: String;
begin
  inherited;
  iRecordID := ARecord.RecordIndex;
  sFolder := VarToStr(tvLotStatus.DataController.GetValue(iRecordID, tvLotStatusJobFolderLink.Index));

  if Length(sFolder) > 0 then
  begin
  	sJobNum := VarToStr(tvLotStatus.DataController.GetValue(iRecordID, tvLotStatusJobNum.Index));
  	AText := sJobNum;
  end;
end;

procedure TfrmProdSchedule.tvLotStatusMfg_StartStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sComm, sStart : String;
  dComm, dStart: TDateTime;
begin
  inherited;
  sComm := VarToStr(ARecord.Values[tvLotStatusCommitted_Delivery_Date.Index]);
  sStart:= VarToStr(ARecord.Values[tvLotStatusMfg_Start.Index]);

  if ((sComm <> '') AND (sStart <> '')) then
  begin
    dComm := StrToDate(sComm);
    dStart:= StrToDate(sStart);
    if DaysBetween(dComm, dStart) < 7 then AStyle := dmProdSchedule.cxRed;
  end;
end;

procedure TfrmProdSchedule.tvLotStatusPCONumberStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  cellValue: String;
  Column: TcxCustomGridTableItem;
  Completed: String;
begin
  inherited;
  cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if Length(cellValue) = 0 then exit;

  Column := (Sender as TcxGridDBTableView).GetColumnByFieldName('PlanOverallStatus');
  Completed := VarToStr(ARecord.Values[Column.Index]);

  if ContainsText(Completed,'Approved') then
    AStyle := dmProdSchedule.styGreen
  else
     AStyle := dmProdSchedule.styRed;
end;

procedure TfrmProdSchedule.tvLotStatuspd_LinkToPDFGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  AText := ExtractFileName(AText);
end;

procedure TfrmProdSchedule.tvLotStatuspd_pctPMPropertiesCloseUp(
  Sender: TObject);
begin
  inherited;
//  qryPCTOrderProcess.Filtered := False;
end;

procedure TfrmProdSchedule.tvLotStatuspd_pctPMPropertiesInitPopup(
  Sender: TObject);
begin
  inherited;
//  qryPCTOrderProcess.Filtered := True
end;

procedure TfrmProdSchedule.tvLotStatuspd_PreEngPropertiesInitPopup(
  Sender: TObject);
begin
  inherited;
  with dmProdSchedule.qryPreEng do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT DISTINCT FirstName ');
    Sql.Add('FROM Users ');
    Sql.Add('WHERE pd_PreEng = ''True'' ');
    Sql.Add('ORDER BY FirstName ');
    Open;
  end;
end;

procedure TfrmProdSchedule.tvLotStatusRoleJobSuperPropertiesCloseUp(
  Sender: TObject);
begin
  inherited;
  TcxLookupComboBox(Sender).Properties.ListSource := dsAllContacts;
end;

procedure TfrmProdSchedule.tvLotStatusRoleJobSuperPropertiesInitPopup(
  Sender: TObject);
var
  sContractorID : String;
  iRecordID : Integer;
begin
  inherited;
  if tvLotStatus.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvLotStatus.Controller.SelectedRecords[0].RecordIndex;
  sContractorID := VarToStr(tvLotStatus.DataController.GetValue(iRecordID, tvLotStatusContractorID.Index));

  qryContractorContacts.Close;
  qryContractorContacts.Parameters.ParamByName('ContractorID').Value := sContractorID;
  qryContractorContacts.Open;

  TcxLookupComboBox(Sender).Properties.ListSource := dsContractorContacts;
end;

procedure TfrmProdSchedule.tvLotStatusSite_Issues_SentStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  MeasureColumn: TcxCustomGridTableItem;
begin
  inherited;
  if Length(VarToStr(ARecord.Values[Aitem.Index])) > 0 then exit;

  MeasureColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('Final_Field_Measure');
  if (MeasureColumn <> nil) and (Length(VarToStr(ARecord.Values[MeasureColumn.Index])) <> 0) then
  begin
    if Days(ARecord.Values[MeasureColumn.Index]) >= 2 then aStyle := dmProdSchedule.styRed;
  end;
end;

procedure TfrmProdSchedule.tvLotStatusSite_Ready_DateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sComm, sSite : String;
  dComm, dSite : TDateTime;
begin
  inherited;
  sComm     := VarToStr(ARecord.Values[tvLotStatusCommitted_Delivery_Date.Index]);
  sSite     := VarToStr(ARecord.Values[tvLotStatusSite_Ready_Date.Index]);

  if ((sComm <> '') AND (sSite <> '')) then
  begin
    dComm  := StrToDate(sComm);
    dSite  := StrToDate(sSite);
    if dSite > dComm then AStyle := dmProdSchedule.styRed;
  end;
end;

procedure TfrmProdSchedule.tvLotStatusSPNextFollowUpStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
//  Column: TcxCustomGridTableItem;
  FollowUpDate: String;
  dtToday, dtFollowUpDate: String;
begin
  inherited;
  FollowUpDate := VarToStr(ARecord.Values[Aitem.Index]);

  if Length(FollowUpDate) = 0 then exit;

  dtToday := FormatDateTime('yyyymmdd',Now);
  dtFollowUpDate := FormatDateTime('yyyymmdd',StrToDate(FollowUpDate));
  if dtFollowUpDate < dtToday then aStyle := dmProdSchedule.styRed;
end;

procedure TfrmProdSchedule.tvMasterCabinetFilesDblClick(Sender: TObject);
var
  frmMasterCabinetFileDEF: TfrmMasterCabinetFileDEF;
  iRecordID: Integer;
  sMasterCabinetFileID, sProjectID: String;
begin
  inherited;
  if tvMasterCabinetFiles.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvMasterCabinetFiles.Controller.SelectedRecords[0].RecordIndex;
  sMasterCabinetFileID := VarToStr(tvMasterCabinetFiles.DataController.GetValue(iRecordID, tvMasterCabinetFilesID.Index));
  sProjectID := VarToStr(tvMasterCabinetFiles.DataController.GetValue(iRecordID, tvMasterCabinetFilesProjectID.Index));

  frmMasterCabinetFileDEF := TfrmMasterCabinetFileDEF.Create(self);
  try
    frmMasterCabinetFileDEF.MasterCabinetFileID := StrToIntDef(sMasterCabinetFileID,0);
    frmMasterCabinetFileDEF.UserID := gasBinder.UserID;
    frmMasterCabinetFileDEF.ProjectID := StrToIntDef(sProjectID,0);
    frmMasterCabinetFileDEF.ShowModal;
  finally
    frmMasterCabinetFileDEF.Release;

    qryMasterCabinetFiles.Close;
    qryMasterCabinetFiles.Open;
  end;
end;

procedure TfrmProdSchedule.tvMasterCabinetFilesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow:= False;
end;

procedure TfrmProdSchedule.tvMasterCabinetFilesOverallStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  var cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if ContainsText(cellValue, 'Requ') then aStyle := styRequested
  else
  if ContainsText(cellValue, 'Appr') then aStyle := styApproved
  else
  if ContainsText(cellValue, 'Comp') then aStyle := styComplete
end;

procedure TfrmProdSchedule.tvMiscChargesCustomDrawGroupCell(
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

procedure TfrmProdSchedule.tvMiscChargesDblClick(Sender: TObject);
var
  iRecordID : Integer;
//  frmWorkOrderDEF: TfrmWorkOrderDEF;
  frmWOBillingDEF: TfrmWOBillingDEF;
  sWONum, sWOID, sJobID: String;
begin
  Screen.Cursor:= crSQLWait;
  if tvMiscCharges.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvMiscCharges.Controller.SelectedRecords[0].RecordIndex;
  sWONum := VarToStr(tvMiscCharges.DataController.GetValue(iRecordID, tvMiscChargeswonum.Index));
  sWOID := VarToStr(tvMiscCharges.DataController.GetValue(iRecordID, tvMiscChargesID.Index));
  sJobID := VarToStr(tvMiscCharges.DataController.GetValue(iRecordID, tvMiscChargeswoJobID.Index));
  frmWOBillingDEF := TfrmWOBillingDEF.Create(Self);
  try
    frmWOBillingDEF.WONum := StrToIntDef(sWONum,0);
    frmWOBillingDEF.UserID := gasBinder.UserID;
    frmWOBillingDEF.FromProdSchedule := True;
    frmWOBillingDEF.FromCustomSales := False;
    frmWOBillingDEF.ShowModal;
  finally
    frmWOBillingDEF.Release;
    btnRefreshGrid.Click;
    Screen.Cursor:= crDefault;
  end;

//  frmWorkOrderDEF := TfrmWorkOrderDEF.Create(Self);
//  try
//    frmWorkOrderDEF.WOID := StrToIntDef(sWOID,0);
//    frmWorkOrderDEF.JobID := StrToIntDef(sJobID,0);
//    frmWorkOrderDEF.WorkOrderPrinter := Self.FWorkOrderPrinter;
//    frmWorkOrderDEF.BarCodePrinter := Self.FBarCodePrinter;
//    frmWorkOrderDEF.UserID := gasBinder.UserID;
//    frmWOrkOrderDEF.FromProdSchedule := False;
//    frmWOrkOrderDEF.FromCustomSales := True;
//    frmWorkOrderDEf.ShowModal;
//  finally
//    frmWorkOrderDEF.Release;
//    btnRefreshGrid.Click;
//    Screen.Cursor:= crDefault;
//  end;
end;

procedure TfrmProdSchedule.tvMiscChargesEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if (AItem = tvMiscChargeswoLinktoMiscCharges) or
      (AItem = tvMiscChargeswoLinkToApproval) or
       (AItem = tvMiscChargespd_LinkToBuilderPO) then
    AAllow := True;
end;

procedure TfrmProdSchedule.tvMiscChargesStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ADColumn, BPOColumn: TcxCustomGridTableItem;
  sDate, sBPO: String;
begin
  inherited;
  ADColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('woapptdate');
  BPOColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('pd_LinkToBuilderPO');

  if (ADColumn <> nil) then
    sDate := VarToStr(ARecord.Values[ADColumn.Index]);

  if (BPOColumn <> nil) then
    sBPO := VarToStr(ARecord.Values[BPOColumn.Index]);

  if (Length(sDate) > 0) and (Length(sBPO) = 0) then
    AStyle := dmProdSchedule.styRed;
end;

procedure TfrmProdSchedule.tvMiscChargeswoLinktoMiscChargesGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  AText := ExtractFilename(AText);
end;

end.

