unit ufrmMfgQuantities;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore,
  dxSkinscxPCPainter, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxPC, PCTExpandAll, PCTCollapseAll, PCTPageSetup, PCTPrintPreview,
  PCTPrint, ToolWin, cxTextEdit, cxCalendar, cxCurrencyEdit, PCTRefreshButton,
  PCTResetGrid, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, cxCalc, cxGridBandedTableView,
  cxGridDBBandedTableView, DateUtils, cxContainer, cxVariants, cxLabel, cxMemo,
  JvCreateProcess, StrUtils, ImgList, Grids, cxDateUtils, Buttons,
  cxHyperLinkEdit, cxMaskEdit, cxDropDownEdit, StdCtrls, cxCheckBox,
  cxLookAndFeelPainters, cxButtons, ADODB, cxLookAndFeels, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, System.ImageList,
  cxImageList, dxPScxDBEditorLnks, dxPSTextLnk, dxScrollbarAnnotations,
  cxImageComboBox, dxScreenTip, dxCustomHint, cxHint, System.Types,
  Vcl.AppEvnts, System.UITypes, dxBarBuiltInMenu, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxSpellCheckerCore, dxSpellChecker, frxClass, frxDBSet, dxmdaset, dxUIAClasses,
  dxPSLbxLnk, ShellAPI, dxPScxEditorLnks;

type
  TfrmMfgQuantities = class(TPCTSecureForm)
    gvMfgQuantities: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    gvMfgQuantitiesJobID: TcxGridDBColumn;
    gvMfgQuantitiesJobNum: TcxGridDBColumn;
    gvMfgQuantitiesPart: TcxGridDBColumn;
    gvMfgQuantitiesCustom_LF: TcxGridDBColumn;
    gvMfgQuantitiesProduction_LF: TcxGridDBColumn;
    gvMfgQuantitiesTotal_LF: TcxGridDBColumn;
    gvMfgQuantitiesRaisedPanels: TcxGridDBColumn;
    gvMfgQuantitiesSheetCount: TcxGridDBColumn;
    gvMfgQuantitiesPullOutShelves: TcxGridDBColumn;
    gvMfgQuantitiesDrawerBoxes: TcxGridDBColumn;
    gvMfgQuantitiesFaceFrames: TcxGridDBColumn;
    gvMfgQuantitiesBeadedOpenings: TcxGridDBColumn;
    gvMfgQuantitiesFluting: TcxGridDBColumn;
    gvMfgQuantitiesQuarterPanels: TcxGridDBColumn;
    gvMfgQuantitiesShakerPanel: TcxGridDBColumn;
    gvMfgQuantitiesAppliedPanels: TcxGridDBColumn;
    gvMfgQuantitiesCorbels: TcxGridDBColumn;
    gvMfgQuantitiesDoors: TcxGridDBColumn;
    gvMfgQuantitiesDrawerFaces: TcxGridDBColumn;
    gvMfgQuantitiesShelves: TcxGridDBColumn;
    gvMfgQuantitiesSales_Class: TcxGridDBColumn;
    gvMfgQuantitiesContractor: TcxGridDBColumn;
    gvMfgQuantitiesJob_Name: TcxGridDBColumn;
    gvMfgQuantitiesBuyer: TcxGridDBColumn;
    gvMfgQuantitiesOwner: TcxGridDBColumn;
    gvMfgQuantitiesJob_Location: TcxGridDBColumn;
    gvMfgQuantitiesFinalized_Sales: TcxGridDBColumn;
    gvMfgQuantitiesFinalized_Sales_Amount: TcxGridDBColumn;
    gvMfgQuantitiesCommitted_Delivery_Date: TcxGridDBColumn;
    gvMfgQuantitiesSite_Ready_Date: TcxGridDBColumn;
    gvMfgQuantitiesDadoDrawerBoxes: TcxGridDBColumn;
    gvMfgQuantitiesDovetailDrawers: TcxGridDBColumn;
    gvMfgQuantitiesNonDovetailDrawers: TcxGridDBColumn;
    gvMfgQuantitiesDoorAndDrawerFaces: TcxGridDBColumn;
    gvMfgQuantitiesLoggedInDate: TcxGridDBColumn;
    gvMfgQuantitiesLoggedInBy: TcxGridDBColumn;
    gvMfgQuantitiesMfg_Start: TcxGridDBColumn;
    gvMfgQuantitiesOrders: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    cxGridPopupMenu1: TcxGridPopupMenu;
    gvMfgQuantitiesLastUpdatedDate: TcxGridDBColumn;
    gvMfgQuantitiesLastUpdatedBy: TcxGridDBColumn;
    dxComponentPrinter1Link1: TdxGridReportLink;
    gvFaceFrame: TcxGridDBBandedTableView;
    gvFaceFrameID: TcxGridDBBandedColumn;
    gvFaceFrameJobID: TcxGridDBBandedColumn;
    gvFaceFrameJobNum: TcxGridDBBandedColumn;
    gvFaceFramePart: TcxGridDBBandedColumn;
    gvFaceFrameContractor: TcxGridDBBandedColumn;
    gvFaceFrameJob_Name: TcxGridDBBandedColumn;
    gvFaceFrameOrders: TcxGridDBBandedColumn;
    gvFaceFrameMfg_Stage: TcxGridDBBandedColumn;
    gvFaceFrameMfg_Start: TcxGridDBBandedColumn;
    gvFaceFrameFF_Cutting_TotalQty: TcxGridDBBandedColumn;
    gvFaceFrameFF_Cutting_Remaining: TcxGridDBBandedColumn;
    gvFaceFrameFF_Cutting_Completed: TcxGridDBBandedColumn;
    gvFaceFrameFF_Cutting_PercentComplete: TcxGridDBBandedColumn;
    gvFaceFrameFF_Kitting_TotalQty: TcxGridDBBandedColumn;
    gvFaceFrameFF_Kitting_Remaining: TcxGridDBBandedColumn;
    gvFaceFrameFF_Kitting_Completed: TcxGridDBBandedColumn;
    gvFaceFrameFF_Kitting_PercentComplete: TcxGridDBBandedColumn;
    gvFaceFrameFF_Assembly_TotalQty: TcxGridDBBandedColumn;
    gvFaceFrameFF_Assembly_Remaining: TcxGridDBBandedColumn;
    gvFaceFrameFF_Assembly_Completed: TcxGridDBBandedColumn;
    gvFaceFrameFF_Assembly_PercentComplete: TcxGridDBBandedColumn;
    gvFaceFrameFF_BeadedOpenings_TotalQty: TcxGridDBBandedColumn;
    gvFaceFrameFF_BeadedOpenings_Remaining: TcxGridDBBandedColumn;
    gvFaceFrameFF_BeadedOpenings_PercentComplete: TcxGridDBBandedColumn;
    gvFaceFrameFF_ShakerPanels_TotalQty: TcxGridDBBandedColumn;
    gvFaceFrameFF_ShakerPanels_Remaining: TcxGridDBBandedColumn;
    gvFaceFrameFF_ShakerPanels_Completed: TcxGridDBBandedColumn;
    gvFaceFrameFF_ShakerPanels_PercentComplete: TcxGridDBBandedColumn;
    gvFaceFrameFF_Total_PercentComplete: TcxGridDBBandedColumn;
    gvNailing: TcxGridDBBandedTableView;
    gvNailingJobNum: TcxGridDBBandedColumn;
    gvNailingPart: TcxGridDBBandedColumn;
    gvNailingJobID: TcxGridDBBandedColumn;
    gvNailingContractor: TcxGridDBBandedColumn;
    gvNailingJob_Name: TcxGridDBBandedColumn;
    gvNailingOrders: TcxGridDBBandedColumn;
    gvNailingMfg_Start: TcxGridDBBandedColumn;
    gvNailingMfg_Stage: TcxGridDBBandedColumn;
    gvNailingNail_Stacking_TotalQty: TcxGridDBBandedColumn;
    gvNailingNail_Stacking_Remaining: TcxGridDBBandedColumn;
    gvNailingNail_Stacking_Completed: TcxGridDBBandedColumn;
    gvNailingNail_Stacking_PercentComplete: TcxGridDBBandedColumn;
    gvNailingNail_CustomNail_TotalQty: TcxGridDBBandedColumn;
    gvNailingNail_CustomNail_Remaining: TcxGridDBBandedColumn;
    gvNailingNail_CustomNail_Completed: TcxGridDBBandedColumn;
    gvNailingNail_CustomNail_PercentComplete: TcxGridDBBandedColumn;
    gvNailingNail_ProductNail_TotalQty: TcxGridDBBandedColumn;
    gvNailingNail_ProductNail_Remaining: TcxGridDBBandedColumn;
    gvNailingNail_ProductNail_Completed: TcxGridDBBandedColumn;
    gvNailingNail_ProductNail_PercentComplete: TcxGridDBBandedColumn;
    gvNailingNail_Sanding_TotalQty: TcxGridDBBandedColumn;
    gvNailingNail_Sanding_Remaining: TcxGridDBBandedColumn;
    gvNailingNail_Sanding_Completed: TcxGridDBBandedColumn;
    gvNailingNail_Sanding_PercentComplete: TcxGridDBBandedColumn;
    gvNailingNail_PanelEnds_TotalQty: TcxGridDBBandedColumn;
    gvNailingNail_PanelEnds_Remaining: TcxGridDBBandedColumn;
    gvNailingNail_PanelEnds_Completed: TcxGridDBBandedColumn;
    gvNailingNail_PanelEnds_PercentComplete: TcxGridDBBandedColumn;
    gvNailingNail_Total_PercentComplete: TcxGridDBBandedColumn;
    gvCDR: TcxGridDBBandedTableView;
    gvCDRJobNum: TcxGridDBBandedColumn;
    gvCDRPart: TcxGridDBBandedColumn;
    gvCDRContractor: TcxGridDBBandedColumn;
    gvCDRJob_Name: TcxGridDBBandedColumn;
    gvCDROrders: TcxGridDBBandedColumn;
    gvCDRMfg_Start: TcxGridDBBandedColumn;
    gvCDRJobID: TcxGridDBBandedColumn;
    gvCDRCDR_DoorReceive_TotalQty: TcxGridDBBandedColumn;
    gvCDRCDR_DoorReceive_Remaining: TcxGridDBBandedColumn;
    gvCDRCDR_DoorReceive_Completed: TcxGridDBBandedColumn;
    gvCDRCDR_DoorReceive_PercentComplete: TcxGridDBBandedColumn;
    gvCDRCDR_DoorBoring_TotalQty: TcxGridDBBandedColumn;
    gvCDRCDR_DoorBoring_Remaining: TcxGridDBBandedColumn;
    gvCDRCDR_DoorBoring_Completed: TcxGridDBBandedColumn;
    gvCDRCDR_DoorBoring_PercentComplete: TcxGridDBBandedColumn;
    gvCDRCDR_DoorSanding_TotalQty: TcxGridDBBandedColumn;
    gvCDRCDR_DoorSanding_Remaining: TcxGridDBBandedColumn;
    gvCDRCDR_DoorSanding_Completed: TcxGridDBBandedColumn;
    gvCDRCDR_DoorSanding_PercentComplete: TcxGridDBBandedColumn;
    gvCDRCDR_Total_PercentComplete: TcxGridDBBandedColumn;
    gvFaceFrameJobSchedule: TcxGridDBBandedColumn;
    gvNailingJobSchedule: TcxGridDBBandedColumn;
    gvCDRJobSchedule: TcxGridDBBandedColumn;
    gvFinalAssembly: TcxGridDBBandedTableView;
    gvFinalAssemblyJobNum: TcxGridDBBandedColumn;
    gvFinalAssemblyPart: TcxGridDBBandedColumn;
    gvFinalAssemblyContractor: TcxGridDBBandedColumn;
    gvFinalAssemblyJob_Name: TcxGridDBBandedColumn;
    gvFinalAssemblyOrders: TcxGridDBBandedColumn;
    gvFinalAssemblyMfg_Start: TcxGridDBBandedColumn;
    gvFinalAssemblyJobID: TcxGridDBBandedColumn;
    gvFinalAssemblyFinal_DrawerBox_TotalQty: TcxGridDBBandedColumn;
    gvFinalAssemblyFinal_DrawerBox_Remaining: TcxGridDBBandedColumn;
    gvFinalAssemblyFinal_DrawerBox_Completed: TcxGridDBBandedColumn;
    gvFinalAssemblyFinal_DrawerBox_PercentComplete: TcxGridDBBandedColumn;
    gvFinalAssemblyFinal_DrawerFaceSlide_TotalQty: TcxGridDBBandedColumn;
    gvFinalAssemblyFinal_DrawerFaceSlide_Remaining: TcxGridDBBandedColumn;
    gvFinalAssemblyFinal_DrawerFaceSlide_Completed: TcxGridDBBandedColumn;
    gvFinalAssemblyFinal_DrawerFaceSlide_PercentComplete: TcxGridDBBandedColumn;
    gvFinalAssemblyFinal_DrawerInstall_TotalQty: TcxGridDBBandedColumn;
    gvFinalAssemblyFinal_DrawerInstall_Remaining: TcxGridDBBandedColumn;
    gvFinalAssemblyFinal_DrawerInstall_Completed: TcxGridDBBandedColumn;
    gvFinalAssemblyFinal_DrawerInstall_PercentComplete: TcxGridDBBandedColumn;
    gvFinalAssemblyJobSchedule: TcxGridDBBandedColumn;
    gvFinalAssemblyFinal_Total_PercentComplete: TcxGridDBBandedColumn;
    gvFinishingQuantities: TcxGridDBTableView;
    gvFinishingQuantitiesJobNum: TcxGridDBColumn;
    gvFinishingQuantitiesPart: TcxGridDBColumn;
    gvFinishingQuantitiesContractor: TcxGridDBColumn;
    gvFinishingQuantitiesJob_Name: TcxGridDBColumn;
    gvFinishingQuantitiesMfg_Start: TcxGridDBColumn;
    gvFinishingQuantitiesJobID: TcxGridDBColumn;
    gvFinishingQuantitiesOrders: TcxGridDBColumn;
    gvFinishingQuantitiesWood: TcxGridDBColumn;
    gvFinishingQuantitiesFinish_Type: TcxGridDBColumn;
    gvFinishingQuantitiesFinish_Color: TcxGridDBColumn;
    gvFinishingQuantitiesID: TcxGridDBColumn;
    gvCDRHoursPerJob: TcxGridDBBandedColumn;
    gvFaceFrameHoursPerJob: TcxGridDBBandedColumn;
    gvFinalAssemblyHoursPerJob: TcxGridDBBandedColumn;
    gvNailingHoursPerJob: TcxGridDBBandedColumn;
    gvMfgQuantitiesPercent_Complete_of_Job: TcxGridDBColumn;
    gvFinishingQuantitiesPercent_Complete_of_Job: TcxGridDBColumn;
    gvCDRCDR_Comments: TcxGridDBBandedColumn;
    gvFaceFrameFF_Comments: TcxGridDBBandedColumn;
    gvFinalAssemblyFinal_Comments: TcxGridDBBandedColumn;
    gvNailingNail_Comments: TcxGridDBBandedColumn;
    gvMolding: TcxGridDBBandedTableView;
    gvMoldingJobNum: TcxGridDBBandedColumn;
    gvMoldingPart: TcxGridDBBandedColumn;
    gvMoldingContractor: TcxGridDBBandedColumn;
    gvMoldingJob_Name: TcxGridDBBandedColumn;
    gvMoldingOrders: TcxGridDBBandedColumn;
    gvMoldingMfg_Start: TcxGridDBBandedColumn;
    gvMoldingJobID: TcxGridDBBandedColumn;
    gvMoldingMold_Comments: TcxGridDBBandedColumn;
    gvFinalAssemblyFinal_SpecialHardware_TotalQty: TcxGridDBBandedColumn;
    gvFinalAssemblyFinal_SpecialHardware_Remaining: TcxGridDBBandedColumn;
    gvFinalAssemblyFinal_SpecialHardware_Completed: TcxGridDBBandedColumn;
    gvFinalAssemblyFinal_SpecialHardware_PercentComplete: TcxGridDBBandedColumn;
    JvMainMenu1: TJvMainMenu;
    mitmReports: TMenuItem;
    ManufacturingQuantitiesHistoryReport1: TMenuItem;
    JvCreateProcess: TJvCreateProcess;
    gvMainSchedule: TcxGridDBTableView;
    gvMainScheduleJobNum: TcxGridDBColumn;
    gvMainSchedulePart: TcxGridDBColumn;
    gvMainScheduleContractor: TcxGridDBColumn;
    gvMainScheduleJob_Name: TcxGridDBColumn;
    gvMainScheduleMfg_Start: TcxGridDBColumn;
    gvMainScheduleOrders: TcxGridDBColumn;
    gvMainScheduleJobSchedule: TcxGridDBColumn;
    gvMainScheduleCDR_DoorSanding_PercentComplete: TcxGridDBColumn;
    gvMainScheduleMil_Total_PercentComplete: TcxGridDBColumn;
    gvMainScheduleFF_Total_PercentComplete: TcxGridDBColumn;
    gvMainSchedulePercent_Complete_of_Job: TcxGridDBColumn;
    gvMainScheduleWood_Type_Final: TcxGridDBColumn;
    gvMainScheduleFinish_Type: TcxGridDBColumn;
    gvMainScheduleMasterSchedule_Comment: TcxGridDBColumn;
    gvMainScheduleHoursPerJob: TcxGridDBColumn;
    gvMoldingHoursPerJob: TcxGridDBBandedColumn;
    gvMoldingJobSchedule: TcxGridDBBandedColumn;
    gvMfgEngineering: TcxGridDBBandedTableView;
    gvMfgEngineeringJobNum: TcxGridDBBandedColumn;
    gvMfgEngineeringPart: TcxGridDBBandedColumn;
    gvMfgEngineeringJob_Name: TcxGridDBBandedColumn;
    gvMfgEngineeringOrders: TcxGridDBBandedColumn;
    gvMfgEngineeringHoursPerJob: TcxGridDBBandedColumn;
    gvMfgEngineeringJobSchedule: TcxGridDBBandedColumn;
    gvMfgEngineeringMfg_Start: TcxGridDBBandedColumn;
    gvMfgEngineeringDoorOrder_TotalQty: TcxGridDBBandedColumn;
    gvMfgEngineeringDoorOrder_Remaining: TcxGridDBBandedColumn;
    gvMfgEngineeringDoorOrder_Completed: TcxGridDBBandedColumn;
    gvMfgEngineeringDoorOrder_PercentComplete: TcxGridDBBandedColumn;
    gvMfgEngineeringDoorOrder_Hours_Total: TcxGridDBBandedColumn;
    gvMfgEngineeringJobPrep_TotalQty: TcxGridDBBandedColumn;
    gvMfgEngineeringJobPrep_Remaining: TcxGridDBBandedColumn;
    gvMfgEngineeringJobPrep_Completed: TcxGridDBBandedColumn;
    gvMfgEngineeringJobPrep_PercentComplete: TcxGridDBBandedColumn;
    gvMfgEngineeringJobPrep_Hours_Total: TcxGridDBBandedColumn;
    gvMfgEngineeringJobEng_TotalQty: TcxGridDBBandedColumn;
    gvMfgEngineeringJobEng_Remaining: TcxGridDBBandedColumn;
    gvMfgEngineeringJobEng_Completed: TcxGridDBBandedColumn;
    gvMfgEngineeringJobEng_PercentComplete: TcxGridDBBandedColumn;
    gvMfgEngineeringJobEng_Hours_Total: TcxGridDBBandedColumn;
    gvMfgEngineeringCheckOptimization_TotalQty: TcxGridDBBandedColumn;
    gvMfgEngineeringCheckOptimization_Remaining: TcxGridDBBandedColumn;
    gvMfgEngineeringCheckOptimization_Completed: TcxGridDBBandedColumn;
    gvMfgEngineeringCheckOptimization_PercentComplete: TcxGridDBBandedColumn;
    gvMfgEngineeringCheckOptimization_Hours_Total: TcxGridDBBandedColumn;
    gvMfgEngineeringJobReview_TotalQty: TcxGridDBBandedColumn;
    gvMfgEngineeringJobReview_Remaining: TcxGridDBBandedColumn;
    gvMfgEngineeringJobReview_Completed: TcxGridDBBandedColumn;
    gvMfgEngineeringJobReview_PercentComplete: TcxGridDBBandedColumn;
    gvMfgEngineeringJobReview_Hours_Total: TcxGridDBBandedColumn;
    gvMfgEngineeringTotal_PercentComplete: TcxGridDBBandedColumn;
    gvMfgEngineeringDoors_Needed: TcxGridDBBandedColumn;
    gvMfgEngineeringDoors_Due: TcxGridDBBandedColumn;
    gvMfgEngineeringDoor_Vendor: TcxGridDBBandedColumn;
    gvMfgEngineeringComments: TcxGridDBBandedColumn;
    gvLoadJobs: TcxGridDBTableView;
    gvLoadJobsJobNum: TcxGridDBColumn;
    gvLoadJobsPart: TcxGridDBColumn;
    gvLoadJobsContractor: TcxGridDBColumn;
    gvLoadJobsJob_Name: TcxGridDBColumn;
    gvLoadJobsFF_Total_Hours: TcxGridDBColumn;
    gvLoadJobsMil_Total_Hours: TcxGridDBColumn;
    gvLoadJobsNail_Total_Hours: TcxGridDBColumn;
    gvLoadJobsCDR_Total_Hours: TcxGridDBColumn;
    gvLoadJobsFinal_Total_Hours: TcxGridDBColumn;
    gvLoadJobsMfg_Total_Hours: TcxGridDBColumn;
    gvLoadJobsMfg_Start: TcxGridDBColumn;
    gvLoadJobsOrders: TcxGridDBColumn;
    gvLoadJobsJobID: TcxGridDBColumn;
    gvLoadJobsID: TcxGridDBColumn;
    gvLoadJobsFinalized_Sales_Amount: TcxGridDBColumn;
    gvLoadJobsLF_Size_Final: TcxGridDBColumn;
    gvLoadJobsMfg_Total_HoursRemaining: TcxGridDBColumn;
    gvLoadJobsMfg_Total_PercentComplete: TcxGridDBColumn;
    gvLoadJobsPercent_Complete_of_Job: TcxGridDBColumn;
    gvLoadJobsHoursPerJob: TcxGridDBColumn;
    gvLoadJobsJobSchedule: TcxGridDBColumn;
    gvLoadJobsFinish_Total_Hours: TcxGridDBColumn;
    gvLoadJobsFinish_Type: TcxGridDBColumn;
    gvLoadJobsDoors_Due: TcxGridDBColumn;
    gvLoadJobsCommitted_Delivery_Date: TcxGridDBColumn;
    gvLoadJobsWood_Type_Final: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxStyleRepository2: TcxStyleRepository;
    cxStyle2: TcxStyle;
    gvFinalAssemblyFinal_FinalInspection_TotalQty: TcxGridDBBandedColumn;
    gvFinalAssemblyFinal_FinalInspection_Remaining: TcxGridDBBandedColumn;
    gvFinalAssemblyFinal_FinalInspection_Completed: TcxGridDBBandedColumn;
    gvFinalAssemblyFinal_FinalInspection_PercentComplete: TcxGridDBBandedColumn;
    gvMainScheduleMfgEng_PercentComplete: TcxGridDBColumn;
    gvMainScheduleDDPM_Finish_PercentComplete: TcxGridDBColumn;
    gvMainScheduleNail_Total_PercentComplete: TcxGridDBColumn;
    gvMainScheduleCDR_CustomItems_PercentComplete2: TcxGridDBColumn;
    gvMainScheduleFinish_Cabinets_QA_PercentComplete: TcxGridDBColumn;
    gvMainScheduleFinal_FinalInspection_PercentComplete: TcxGridDBColumn;
    gvMainScheduleCDR_DoorSanding_TotalQty: TcxGridDBColumn;
    gvMainScheduleCDR_CustomItems_TotalQty2: TcxGridDBColumn;
    gvMainScheduleLF_Size_Final: TcxGridDBColumn;
    popColorCell: TPopupMenu;
    ColorCellRed: TMenuItem;
    ColorCellYellow: TMenuItem;
    gvCDRDoors_Needed: TcxGridDBBandedColumn;
    gvCDRDoors_Due: TcxGridDBBandedColumn;
    gvCDRDoor_Vendor: TcxGridDBBandedColumn;
    gvMainScheduleCDR_DoorReceive_PercentComplete: TcxGridDBColumn;
    imgLstSortGlyphsold: TImageList;
    popChangeSortingFormat: TPopupMenu;
    GroupThisColumnByWeek1: TMenuItem;
    GroupThisColumnByMonth1: TMenuItem;
    GroupThisColumnByYear1: TMenuItem;
    GroupThisColumnByDay1: TMenuItem;
    gvFinishNEW: TcxGridDBBandedTableView;
    gvFinishNEWJobNum: TcxGridDBBandedColumn;
    gvFinishNEWPart: TcxGridDBBandedColumn;
    gvFinishNEWContractor: TcxGridDBBandedColumn;
    gvFinishNEWJob_Name: TcxGridDBBandedColumn;
    gvFinishNEWMfg_Start: TcxGridDBBandedColumn;
    gvFinishNEWJobID: TcxGridDBBandedColumn;
    gvFinishNEWOrders: TcxGridDBBandedColumn;
    gvFinishNEWWood: TcxGridDBBandedColumn;
    gvFinishNEWFinish_Type: TcxGridDBBandedColumn;
    gvFinishNEWFinish_Color: TcxGridDBBandedColumn;
    gvFinishNEWID: TcxGridDBBandedColumn;
    gvFinishNEWJobSchedule: TcxGridDBBandedColumn;
    gvFinishNEWHoursPerJob: TcxGridDBBandedColumn;
    gvFinishNEWDDP_TotalQty: TcxGridDBBandedColumn;
    gvFinishNEWDDP_PercentComplete: TcxGridDBBandedColumn;
    gvFinishNEWDDP_Hours_Total: TcxGridDBBandedColumn;
    gvFinishNEWDDP_Completed: TcxGridDBBandedColumn;
    gvFinishNEWDDP_Remaining: TcxGridDBBandedColumn;
    gvFinishNEWDDP_Cleaning_TotalQty: TcxGridDBBandedColumn;
    gvFinishNEWDDP_Cleaning_Remaining: TcxGridDBBandedColumn;
    gvFinishNEWDDP_Cleaning_Completed: TcxGridDBBandedColumn;
    gvFinishNEWDDP_Cleaning_PercentComplete: TcxGridDBBandedColumn;
    gvFinishNEWDDP_Cleaning_Hours_Total: TcxGridDBBandedColumn;
    gvFinishNEWCabinets_Masking_TotalQty: TcxGridDBBandedColumn;
    gvFinishNEWCabinets_Masking_Remaining: TcxGridDBBandedColumn;
    gvFinishNEWCabinets_Masking_Completed: TcxGridDBBandedColumn;
    gvFinishNEWCabinets_Masking_PercentComplete: TcxGridDBBandedColumn;
    gvFinishNEWCabinets_Masking_Hours_Total: TcxGridDBBandedColumn;
    gvFinishNEWMoldings_Cleaning_TotalQty: TcxGridDBBandedColumn;
    gvFinishNEWMoldings_Cleaning_Remaining: TcxGridDBBandedColumn;
    gvFinishNEWMoldings_Cleaning_Completed: TcxGridDBBandedColumn;
    gvFinishNEWMoldings_Cleaning_PercentComplete: TcxGridDBBandedColumn;
    gvFinishNEWMoldings_Cleaning_Hours_Total: TcxGridDBBandedColumn;
    gvFinishNEWMoldings_Hours_Total: TcxGridDBBandedColumn;
    gvFinishNEWDDP_Glazing_TotalQty: TcxGridDBBandedColumn;
    gvFinishNEWDDP_Glazing_Remaining: TcxGridDBBandedColumn;
    gvFinishNEWDDP_Glazing_Completed: TcxGridDBBandedColumn;
    gvFinishNEWDDP_Glazing_PercentComplete: TcxGridDBBandedColumn;
    gvFinishNEWDDP_Glazing_Hours_Total: TcxGridDBBandedColumn;
    gvFinishNEWMoldings_Glazing_TotalQty: TcxGridDBBandedColumn;
    gvFinishNEWMoldings_Glazing_Remaining: TcxGridDBBandedColumn;
    gvFinishNEWMoldings_Glazing_Completed: TcxGridDBBandedColumn;
    gvFinishNEWMoldings_Glazing_PercentComplete: TcxGridDBBandedColumn;
    gvFinishNEWMoldings_Glazing_Hours_Total: TcxGridDBBandedColumn;
    gvFinishNEWCabinets_Towline_TotalQty: TcxGridDBBandedColumn;
    gvFinishNEWCabinets_Towline_Remaining: TcxGridDBBandedColumn;
    gvFinishNEWCabinets_Towline_Completed: TcxGridDBBandedColumn;
    gvFinishNEWCabinets_Towline_PercentComplete: TcxGridDBBandedColumn;
    gvFinishNEWCabinets_Towline_Hours_Total: TcxGridDBBandedColumn;
    gvFinishNEWCabinets_QA_TotalQty: TcxGridDBBandedColumn;
    gvFinishNEWCabinets_QA_Remaining: TcxGridDBBandedColumn;
    gvFinishNEWCabinets_QA_Completed: TcxGridDBBandedColumn;
    gvFinishNEWCabinets_QA_PercentComplete: TcxGridDBBandedColumn;
    gvFinishNEWCabinets_QA_Hours_Total: TcxGridDBBandedColumn;
    gvFinishNEWCabinets_Glazing_TotalQty: TcxGridDBBandedColumn;
    gvFinishNEWCabinets_Glazing_Remaining: TcxGridDBBandedColumn;
    gvFinishNEWCabinets_Glazing_Completed: TcxGridDBBandedColumn;
    gvFinishNEWCabinets_Glazing_PercentComplete: TcxGridDBBandedColumn;
    gvFinishNEWCabinets_Glazing_Hours_Total: TcxGridDBBandedColumn;
    gvFinishNEWMoldings_TotalQty: TcxGridDBBandedColumn;
    gvFinishNEWMoldings_Remaining: TcxGridDBBandedColumn;
    gvFinishNEWMoldings_Completed: TcxGridDBBandedColumn;
    gvFinishNEWMoldings_PercentComplete: TcxGridDBBandedColumn;
    gvFinishNEWComments: TcxGridDBBandedColumn;
    gvFinishNEWFinish_Total_PercentComplete: TcxGridDBBandedColumn;
    gvMainScheduleClosed_by_Mfg: TcxGridDBColumn;
    gvMainScheduleID: TcxGridDBColumn;
    gvFinishNEWCabinets_TotalQty: TcxGridDBBandedColumn;
    gvMfgEngineeringWood_Type_Final: TcxGridDBBandedColumn;
    gvMfgEngineeringFinish_Type: TcxGridDBBandedColumn;
    cxStyle3: TcxStyle;
    gvFaceFrameFinish_Type: TcxGridDBBandedColumn;
    gvFaceFrameWood_Type_Final: TcxGridDBBandedColumn;
    gvNailingWood_Type_Final: TcxGridDBBandedColumn;
    gvNailingFinish_Type: TcxGridDBBandedColumn;
    gvCDRWood_Type_Final: TcxGridDBBandedColumn;
    gvCDRFinish_Type: TcxGridDBBandedColumn;
    gvFinalAssemblyWood_Type_Final: TcxGridDBBandedColumn;
    gvFinalAssemblyFinish_Type: TcxGridDBBandedColumn;
    gvLoadJobsSite_Ready_Date: TcxGridDBColumn;
    gvFinishNEWCabinets_Masking_Hours_Remaining: TcxGridDBBandedColumn;
    gvFinishNEWDDP_Hours_Remaining: TcxGridDBBandedColumn;
    gvFinishNEWMoldings_Hours_Remaining: TcxGridDBBandedColumn;
    gvFinishNEWCabinets_Towline_Hours_Remaining: TcxGridDBBandedColumn;
    gvFinishNEWDDP_Glazing_Hours_Remaining: TcxGridDBBandedColumn;
    gvFinishNEWMoldings_Glazing_Hours_Remaining: TcxGridDBBandedColumn;
    gvFinishNEWCabinets_Glazing_Hours_Remaining: TcxGridDBBandedColumn;
    gvFinishNEWDDP_Cleaning_Hours_Remaining: TcxGridDBBandedColumn;
    gvFinishNEWMoldings_Cleaning_Hours_Remaining: TcxGridDBBandedColumn;
    gvFinishNEWCabinets_QA_Hours_Remaining: TcxGridDBBandedColumn;
    gvLoadJobsFinishing_Total_Baseline_Total: TcxGridDBColumn;
    gvFinishingQuantitiesCabinets_Masking_TotalQty: TcxGridDBColumn;
    gvFinishingQuantitiesDDP_TotalQty: TcxGridDBColumn;
    gvFinishingQuantitiesMoldings_TotalQty: TcxGridDBColumn;
    gvFinishingQuantitiesCabinets_Towline_TotalQty: TcxGridDBColumn;
    gvFinishingQuantitiesDDP_Glazing_TotalQty: TcxGridDBColumn;
    gvFinishingQuantitiesMoldings_Glazing_TotalQty: TcxGridDBColumn;
    gvFinishingQuantitiesCabinets_Glazing_TotalQty: TcxGridDBColumn;
    gvFinishingQuantitiesDDP_Cleaning_TotalQty: TcxGridDBColumn;
    gvFinishingQuantitiesMoldings_Cleaning_TotalQty: TcxGridDBColumn;
    gvFinishingQuantitiesCabinets_QA_TotalQty: TcxGridDBColumn;
    gvFinishingQuantitiesComments: TcxGridDBColumn;
    gvFinishingQuantitiesComments_Towline: TcxGridDBColumn;
    gvFinishingQuantitiesComments_QA: TcxGridDBColumn;
    gvLoadJobsFinalized_Sales: TcxGridDBColumn;
    gvFinalAssemblyFinal_SpecialHardware_Hours_Remaining: TcxGridDBBandedColumn;
    gvLoadJobsMfg_Days: TcxGridDBColumn;
    gvLoadJobsMfg_Complete: TcxGridDBColumn;
    gvMfgEngineeringJobID: TcxGridDBBandedColumn;
    gvLoadJobsWeekDays: TcxGridDBColumn;
    gvLoadJobsPlanned_Install_Date: TcxGridDBColumn;
    gvLoadJobsComments: TcxGridDBColumn;
    ClearHighlights1: TMenuItem;
    gvMainScheduleFinalized_Sales: TcxGridDBColumn;
    gvMainScheduleFinalized_Sales_Amount: TcxGridDBColumn;
    gvLoadJobsMfg_Total_Hours_FirstHalf: TcxGridDBColumn;
    gvCDRWeekDays: TcxGridDBBandedColumn;
    gvFaceFrameWeekDays: TcxGridDBBandedColumn;
    gvFinalAssemblyWeekDays: TcxGridDBBandedColumn;
    gvFinishNEWWeekDays: TcxGridDBBandedColumn;
    gvMfgEngineeringWeekDays: TcxGridDBBandedColumn;
    gvNailingWeekDays: TcxGridDBBandedColumn;
    gvMainScheduleWeekDays: TcxGridDBColumn;
    gvMfgQuantitiesWeekDays: TcxGridDBColumn;
    gvMfgQuantitiesNum_of_Cabs: TcxGridDBColumn;
    gvLoadJobsNum_of_Cabs: TcxGridDBColumn;
    gvMainScheduleNum_of_Cabs: TcxGridDBColumn;
    gvFaceFrameNum_of_Cabs: TcxGridDBBandedColumn;
    gvNailingNum_of_Cabs: TcxGridDBBandedColumn;
    gvCDRNum_of_Cabs: TcxGridDBBandedColumn;
    gvFinalAssemblyNum_of_Cabs: TcxGridDBBandedColumn;
    gvFinishingQuantitiesNum_of_Cabs: TcxGridDBColumn;
    gvFinishNEWNum_of_Cabs: TcxGridDBBandedColumn;
    gvFinishingQuantitiesWeekDays: TcxGridDBColumn;
    gvNailingNail_NailingComplete_TotalQty: TcxGridDBBandedColumn;
    gvNailingNail_NailingComplete_Remaining: TcxGridDBBandedColumn;
    gvNailingNail_NailingComplete_Completed: TcxGridDBBandedColumn;
    gvNailingNail_NailingComplete_PercentComplete: TcxGridDBBandedColumn;
    gvFinishMaterials: TcxGridDBBandedTableView;
    gvFinishMaterialsID: TcxGridDBBandedColumn;
    gvFinishMaterialsJobID: TcxGridDBBandedColumn;
    gvFinishMaterialsJobNum: TcxGridDBBandedColumn;
    gvFinishMaterialsPart: TcxGridDBBandedColumn;
    gvFinishMaterialsJob_Name: TcxGridDBBandedColumn;
    gvFinishMaterialsMfg_Start: TcxGridDBBandedColumn;
    gvFinishMaterialsOrders: TcxGridDBBandedColumn;
    gvFinishMaterialsWood: TcxGridDBBandedColumn;
    gvFinishMaterialsFinish_Color: TcxGridDBBandedColumn;
    gvFinishMaterialsNum_of_Cabs: TcxGridDBBandedColumn;
    gvFinishMaterialsMaterial_Ordered_Date: TcxGridDBBandedColumn;
    gvFinishMaterialsMaterial_Received_Date: TcxGridDBBandedColumn;
    gvFinishMaterialsMaterial_Qty: TcxGridDBBandedColumn;
    gvFinishMaterialsMaterial_Comments: TcxGridDBBandedColumn;
    gvFinishMaterialsMaterial_Scheduled_Date: TcxGridDBBandedColumn;
    gvFinishMaterialsJobSchedule: TcxGridDBBandedColumn;
    gvFinishMaterialsHoursPerJob: TcxGridDBBandedColumn;
    gvFinalAssemblyFinal_Hours_Total: TcxGridDBBandedColumn;
    gvFinishMaterialsDoors_Needed: TcxGridDBBandedColumn;
    gvFinishMaterialsClosed_by_Mfg: TcxGridDBBandedColumn;
    gvMoldingTask_ID: TcxGridDBBandedColumn;
    gvMoldingWood_Type: TcxGridDBBandedColumn;
    gvMoldingFinish_Type: TcxGridDBBandedColumn;
    gvMoldingFinish_Color: TcxGridDBBandedColumn;
    gvMoldingTotalQty: TcxGridDBBandedColumn;
    gvMoldingCompletedQty: TcxGridDBBandedColumn;
    gvMoldingRemainingQty: TcxGridDBBandedColumn;
    gvMoldingPercentComplete: TcxGridDBBandedColumn;
    gvMoldingMolding_PercentComplete: TcxGridDBBandedColumn;
    gvMoldingWeekDays: TcxGridDBBandedColumn;
    OrangeHighlights: TMenuItem;
    ManufacturingCheckSum: TMenuItem;
    cxStyle4: TcxStyle;
    gvFinishMaterialsWeekDays: TcxGridDBBandedColumn;
    IncompleteDelivery1: TMenuItem;
    gvLoadJobsMfgEng_Baseline_Hours_Total: TcxGridDBColumn;
    gvLoadJobsOrdersEdit: TcxGridDBColumn;
    gvMainScheduleConstruction_Type: TcxGridDBColumn;
    cxStyle5: TcxStyle;
    gvLoadJobsConstruction_Type: TcxGridDBColumn;
    gvLoadJobsMfg_Cost_Amount_Total: TcxGridDBColumn;
    gvCDRConstruction_Type: TcxGridDBBandedColumn;
    gvLoadJobsSales_Initial: TcxGridDBColumn;
    gvLoadJobsCabinetMargin: TcxGridDBColumn;
    gvLoadJobsJobMargin: TcxGridDBColumn;
    GroupByQuarter1: TMenuItem;
    gvLoadJobsRevenuePerShopHour: TcxGridDBColumn;
    gvLoadJobsTotalCost: TcxGridDBColumn;
    gvLoadJobsCabinetCost: TcxGridDBColumn;
    gvLoadJobsComputerCost: TcxGridDBColumn;
    gvCustom: TcxGridDBBandedTableView;
    gvCustomJobID: TcxGridDBBandedColumn;
    gvCustomJobNum: TcxGridDBBandedColumn;
    gvCustomPart: TcxGridDBBandedColumn;
    gvCustomContractor: TcxGridDBBandedColumn;
    gvCustomJob_Name: TcxGridDBBandedColumn;
    gvCustomHoursPerJob: TcxGridDBBandedColumn;
    gvCustomJobSchedule: TcxGridDBBandedColumn;
    gvCustomOrders: TcxGridDBBandedColumn;
    gvCustomMfg_Start: TcxGridDBBandedColumn;
    gvCustomCDR_CustomItems_Hours_Total: TcxGridDBBandedColumn;
    gvCustomCDR_CustomItems_Hours_Complete: TcxGridDBBandedColumn;
    gvCustomCDR_CustomItems_Hours_Remaining: TcxGridDBBandedColumn;
    gvCustomWood_Type_Final: TcxGridDBBandedColumn;
    gvCustomFinish_Type: TcxGridDBBandedColumn;
    gvCustomNum_of_Cabs: TcxGridDBBandedColumn;
    gvCustomDoors_Due: TcxGridDBBandedColumn;
    gvCustomDoors_Needed: TcxGridDBBandedColumn;
    gvCustomDoor_Vendor: TcxGridDBBandedColumn;
    gvCustomCDR_CustomItems_PercentComplete: TcxGridDBBandedColumn;
    gvCustomWeekDays: TcxGridDBBandedColumn;
    gvCustomConstruction_Type: TcxGridDBBandedColumn;
    gvCustomCDR_Comments: TcxGridDBBandedColumn;
    gvLoadJobsField_Custom_BaselineTotal: TcxGridDBColumn;
    gvMfgQuantitiesConstruction_Type: TcxGridDBColumn;
    gvMainScheduleCommitted_Delivery_Date: TcxGridDBColumn;
    gvMfgEngineeringCommitted_Delivery_Date: TcxGridDBBandedColumn;
    gvFaceFrameCommitted_Delivery_Date: TcxGridDBBandedColumn;
    gvNailingCommitted_Delivery_Date: TcxGridDBBandedColumn;
    gvCDRCommitted_Delivery_Date: TcxGridDBBandedColumn;
    gvCustomCommitted_Delivery_Date: TcxGridDBBandedColumn;
    gvFinishNEWCommitted_Delivery_Date: TcxGridDBBandedColumn;
    gvFinalAssemblyCommitted_Delivery_Date: TcxGridDBBandedColumn;
    gvMoldingCommitted_Delivery_Date: TcxGridDBBandedColumn;
    gvLoadJobsRevenuePerFinalLF: TcxGridDBColumn;
    gvMfgEngineeringDoors_Received: TcxGridDBBandedColumn;
    gvMfgEngineeringConstruction_Type: TcxGridDBBandedColumn;
    gvLoadJobsOwner: TcxGridDBColumn;
    gvMfgEngineeringOrderDoors: TcxGridDBBandedColumn;
    gvFaceFrameConstruction_Type: TcxGridDBBandedColumn;
    gvFinalAssemblyConstruction_Type: TcxGridDBBandedColumn;
    gvFinishNEWConstruction_Type: TcxGridDBBandedColumn;
    gvMoldingConstruction_Type: TcxGridDBBandedColumn;
    gvNailingConstruction_Type: TcxGridDBBandedColumn;
    gvFinalAssemblyFinal_CabinetBoxAssy_TotalQty: TcxGridDBBandedColumn;
    gvFinalAssemblyFinal_CabinetBoxAssy_CompletedQty: TcxGridDBBandedColumn;
    gvFinalAssemblyFinal_CabinetBoxAssy_RemainingQty: TcxGridDBBandedColumn;
    gvFinalAssemblyFinal_CabinetBoxAssy_PercentComplete: TcxGridDBBandedColumn;
    gvLoadJobspd_DaysStartCommit: TcxGridDBColumn;
    gvCDRCDR_DovetailReceive_TotalQty: TcxGridDBBandedColumn;
    gvCDRCDR_DovetailReceive_CompletedQty: TcxGridDBBandedColumn;
    gvCDRCDR_DovetailReceive_RemainingQty: TcxGridDBBandedColumn;
    gvCDRCDR_DovetailReceive_PercentComplete: TcxGridDBBandedColumn;
    gvCDRDrawers_Due: TcxGridDBBandedColumn;
    gvMfgEngineeringDrawers_Needed: TcxGridDBBandedColumn;
    gvMfgEngineeringDrawers_Due: TcxGridDBBandedColumn;
    gvMfgEngineeringDrawers_Vendor: TcxGridDBBandedColumn;
    gvMfgEngineeringDrawers_Received: TcxGridDBBandedColumn;
    gvLoadJobsDrawers_Due: TcxGridDBColumn;
    gvLoadJobsShipped: TcxGridDBColumn;
    gvMainScheduleFinal_CabinetBoxAssy_PercentComplete: TcxGridDBColumn;
    gvFaceFrameFF_AssemblePanels_CompletedQty: TcxGridDBBandedColumn;
    gvFaceFrameFF_AssemblePanels_RemainingQty: TcxGridDBBandedColumn;
    gvFaceFrameFF_AssemblePanels_PercentComplete: TcxGridDBBandedColumn;
    gvFaceFrameFF_AssemblePanels_TotalQty: TcxGridDBBandedColumn;
    gvFaceFrameMiscTasksTotalQty: TcxGridDBBandedColumn;
    gvFaceFrameMiscTasksTotalTaskHours: TcxGridDBBandedColumn;
    gvFaceFrameMiscTasksCompletedTaskHours: TcxGridDBBandedColumn;
    gvFaceFrameMiscTasksPercentComplete: TcxGridDBBandedColumn;
    gvFaceFrameFF_Misc_RemainingQty: TcxGridDBBandedColumn;
    gvFaceFrameFF_BeadedOpenings_Hours_Total: TcxGridDBBandedColumn;
    Modules1: TMenuItem;
    DoorOrders1: TMenuItem;
    raining1: TMenuItem;
    gvLoadJobsCommitted_Delivery_Qualifier: TcxGridDBColumn;
    Manufacturing1: TMenuItem;
    raining2: TMenuItem;
    askHoursReport1: TMenuItem;
    EmployeeFollowup1: TMenuItem;
    DoorOrdersReport1: TMenuItem;
    gvMainScheduleShipped: TcxGridDBColumn;
    ShippedReport1: TMenuItem;
    OutsideServices1: TMenuItem;
    CompletionScorecard1: TMenuItem;
    ProcessImprovement: TMenuItem;
    SkillsMatrix1: TMenuItem;
    gvWorkorders: TcxGridDBTableView;
    gvWorkordersID: TcxGridDBColumn;
    gvWorkordersJobID: TcxGridDBColumn;
    gvWorkordersJobNum: TcxGridDBColumn;
    gvWorkordersPart: TcxGridDBColumn;
    gvWorkordersJob_Name: TcxGridDBColumn;
    gvWorkordersWood_Type_Final: TcxGridDBColumn;
    gvWorkordersFinish_Type: TcxGridDBColumn;
    gvWorkordersConstruction_Type: TcxGridDBColumn;
    gvWorkorderswonum: TcxGridDBColumn;
    gvWorkordersCommitted_CabInstall: TcxGridDBColumn;
    gvWorkordersInstallScorecardDate: TcxGridDBColumn;
    gvWorkordersCabInstall_Complete: TcxGridDBColumn;
    gvWorkordersMissingReasons: TcxGridDBColumn;
    gvWorkordersCommitDate: TcxGridDBColumn;
    gvWorkordersComplete: TcxGridDBColumn;
    gvWorkordersCompleteDate: TcxGridDBColumn;
    gvWorkordersLoggedInBy: TcxGridDBColumn;
    gvWorkordersLoggedInDate: TcxGridDBColumn;
    gvWorkordersType: TcxGridDBColumn;
    gvWorkordersClass: TcxGridDBColumn;
    gvWorkorderswoReceived: TcxGridDBColumn;
    InstallScorecard1: TMenuItem;
    gvWorkorderswobinnum: TcxGridDBColumn;
    gvWorkorderswoEngineered: TcxGridDBColumn;
    gvWorkorderswoManufactured: TcxGridDBColumn;
    gvWorkorderswoFinished: TcxGridDBColumn;
    gvWorkorderswoPartsComment: TcxGridDBColumn;
    SpeedButton1: TSpeedButton;
    WorkorderScorecard1: TMenuItem;
    MaintenanceRequests1: TMenuItem;
    gvMfgQuantitiesSheetCount2: TcxGridDBColumn;
    gvMainScheduleSales_Initial: TcxGridDBColumn;
    gvNailingNAIL_CustomItems_Hours_Total: TcxGridDBBandedColumn;
    gvNailingNAIL_CustomItems_Hours_Complete: TcxGridDBBandedColumn;
    gvNailingNAIL_CustomItems_Hours_Remaining: TcxGridDBBandedColumn;
    gvNailingNAIL_CustomItems_PercentComplete: TcxGridDBBandedColumn;
    gvMfgEngineeringENG_GrayEng_TotalQty: TcxGridDBBandedColumn;
    gvMfgEngineeringENG_GrayEng_CompletedQty: TcxGridDBBandedColumn;
    gvMfgEngineeringENG_GrayEng_RemainingQty: TcxGridDBBandedColumn;
    gvMfgEngineeringENG_GrayEng_Hours_Total: TcxGridDBBandedColumn;
    gvMfgEngineeringEng_GrayEng_PercentComplete: TcxGridDBBandedColumn;
    gvMfgEngineeringENG_BBGEng_TotalQty: TcxGridDBBandedColumn;
    gvMfgEngineeringENG_BBGEng_CompletedQty: TcxGridDBBandedColumn;
    gvMfgEngineeringENG_BBGEng_RemainingQty: TcxGridDBBandedColumn;
    gvMfgEngineeringENG_BBGEng_Hours_Total: TcxGridDBBandedColumn;
    gvMfgEngineeringEng_BBGEng_PercentComplete: TcxGridDBBandedColumn;
    gvMfgEngineeringENG_RedEng_TotalQty: TcxGridDBBandedColumn;
    gvMfgEngineeringENG_RedEng_CompletedQty: TcxGridDBBandedColumn;
    gvMfgEngineeringENG_RedEng_RemainingQty: TcxGridDBBandedColumn;
    gvMfgEngineeringENG_RedEng_Hours_Total: TcxGridDBBandedColumn;
    gvMfgEngineeringEng_RedEng_PercentComplete: TcxGridDBBandedColumn;
    gvLoadJobsGreen_Folder_Completed: TcxGridDBColumn;
    gvLoadJobsShopHourPerLF: TcxGridDBColumn;
    gvWorkorderswoLinkToPDF: TcxGridDBColumn;
    gvWorkordersGreenFolderLink: TcxGridDBColumn;
    gvMfgEngineeringEng_Start: TcxGridDBBandedColumn;
    gvLoadJobsEng_Start: TcxGridDBColumn;
    gvLoadJobsDaysBetween_CommitSite: TcxGridDBColumn;
    gvFinishMaterialsConstruction_Type: TcxGridDBBandedColumn;
    EmployeePerformance2: TMenuItem;
    SuggestionsReport: TMenuItem;
    SaveDialog1: TSaveDialog;
    gvMainScheduleDaysBetween_MfgStart_Today: TcxGridDBColumn;
    gvMfgEngineeringFinalized_Sales: TcxGridDBBandedColumn;
    gvMfgEngineeringGreen_Folder_Completed: TcxGridDBBandedColumn;
    gvMainScheduleLink: TcxGridDBColumn;
    gvLoadJobsSite_Inspect_Date: TcxGridDBColumn;
    gvLoadJobsSite_Inspect_Notes: TcxGridDBColumn;
    gvLoadJobsInspection_Results: TcxGridDBColumn;
    gvCDRMasterSchedule_Comment: TcxGridDBBandedColumn;
    gvCustomMasterSchedule_Comment: TcxGridDBBandedColumn;
    gvFaceFrameMasterSchedule_Comment: TcxGridDBBandedColumn;
    gvFinalAssemblyMasterSchedule_Comment: TcxGridDBBandedColumn;
    gvNailingMasterSchedule_Comment: TcxGridDBBandedColumn;
    gvMoldingMasterSchedule_Comment: TcxGridDBBandedColumn;
    gvFinishNEWMasterSchedule_Comment: TcxGridDBBandedColumn;
    gvLoadJobspd_SelectionsStage: TcxGridDBColumn;
    cxStyle6: TcxStyle;
    gvMainScheduleSite_Ready_Date: TcxGridDBColumn;
    gvMainScheduleDoors_Due: TcxGridDBColumn;
    gvMainScheduleMoldings_Finish_Percent_Complete: TcxGridDBColumn;
    gvMainScheduleDoors_Finish_Percent_Complete: TcxGridDBColumn;
    gvWorkordersHighlight_PL: TcxGridDBColumn;
    gvWorkordersPunch_Del_CompleteDate: TcxGridDBColumn;
    gvWorkordersPunch_Inst_CompleteDate: TcxGridDBColumn;
    gvFinishingQuantitiesConstruction_Type: TcxGridDBColumn;
    gvMainScheduleHours_Moldings: TcxGridDBColumn;
    gvMainScheduleHours_Milling: TcxGridDBColumn;
    gvMainScheduleHours_FaceFrame: TcxGridDBColumn;
    gvMainScheduleHours_Nailing: TcxGridDBColumn;
    gvMainScheduleHours_EuroBox: TcxGridDBColumn;
    gvMainScheduleHours_CI: TcxGridDBColumn;
    gvMainScheduleHours_Doors: TcxGridDBColumn;
    gvMainScheduleHours_Eng: TcxGridDBColumn;
    gvMainScheduleHours_DoorFinish: TcxGridDBColumn;
    gvMainScheduleHours_CabFinish: TcxGridDBColumn;
    gvMainScheduleHours_Final: TcxGridDBColumn;
    gvWorkordersCommitted_Delivery_Date: TcxGridDBColumn;
    gvFinalAssemblyFinal_DovetailReceive_TotalQty: TcxGridDBBandedColumn;
    gvFinalAssemblyFinal_DovetailReceive_CompletedQty: TcxGridDBBandedColumn;
    gvFinalAssemblyFinal_DovetailReceive_RemainingQty: TcxGridDBBandedColumn;
    gvFinalAssemblyFinal_DovetailReceive_PercentComplete: TcxGridDBBandedColumn;
    gvMillingNew: TcxGridDBBandedTableView;
    cxStyle7: TcxStyle;
    cxStyle8: TcxStyle;
    cxStyle9: TcxStyle;
    cxStyle10: TcxStyle;
    gvMillingNewJobID: TcxGridDBBandedColumn;
    gvMillingNewJobNum: TcxGridDBBandedColumn;
    gvMillingNewPart: TcxGridDBBandedColumn;
    gvMillingNewContractor: TcxGridDBBandedColumn;
    gvMillingNewJob_Name: TcxGridDBBandedColumn;
    gvMillingNewHoursPerJob: TcxGridDBBandedColumn;
    gvMillingNewJobSchedule: TcxGridDBBandedColumn;
    gvMillingNewMfg_Start: TcxGridDBBandedColumn;
    gvMillingNewOrders: TcxGridDBBandedColumn;
    gvMillingNewPlanned_Shipped_Date: TcxGridDBBandedColumn;
    gvMillingNewWood_Type_Final: TcxGridDBBandedColumn;
    gvMillingNewFinish_Type: TcxGridDBBandedColumn;
    gvMillingNewConstruction_Type: TcxGridDBBandedColumn;
    gvMillingNewBeamSaw_Yellow_TotalQty: TcxGridDBBandedColumn;
    gvMillingNewBeamSaw_Yellow_CompletedQty: TcxGridDBBandedColumn;
    gvMillingNewBeamSaw_Yellow_RemainingQty: TcxGridDBBandedColumn;
    gvMillingNewBeamSaw_Yellow_PercentComplete: TcxGridDBBandedColumn;
    gvMillingNewBeamSaw_Yellow_Hours_Total: TcxGridDBBandedColumn;
    gvMillingNewBeamSaw_Yellow_Hours_Remaining: TcxGridDBBandedColumn;
    gvMillingNewBeamSaw_Grey_TotalQty2: TcxGridDBBandedColumn;
    gvMillingNewBeamSaw_Grey_CompletedQty2: TcxGridDBBandedColumn;
    gvMillingNewBeamSaw_Grey_RemainingQty2: TcxGridDBBandedColumn;
    gvMillingNewBeamSaw_Grey_PercentComplete2: TcxGridDBBandedColumn;
    gvMillingNewBeamSaw_Grey_Hours_Total2: TcxGridDBBandedColumn;
    gvMillingNewBeamSaw_Grey_Hours_Remaining2: TcxGridDBBandedColumn;
    gvMillingNewBeamsaw_Shelves_TotalQty: TcxGridDBBandedColumn;
    gvMillingNewBeamsaw_Shelves_CompletedQty: TcxGridDBBandedColumn;
    gvMillingNewBeamsaw_Shelves_RemainingQty: TcxGridDBBandedColumn;
    gvMillingNewBeamsaw_Shelves_PercentComplete: TcxGridDBBandedColumn;
    gvMillingNewBeamsaw_Shelves_Hours_Total: TcxGridDBBandedColumn;
    gvMillingNewBeamsaw_Shelves_Hours_Remaining: TcxGridDBBandedColumn;
    gvMillingNewEdgeband_Yellow_TotalQty: TcxGridDBBandedColumn;
    gvMillingNewEdgeband_Yellow_CompletedQty: TcxGridDBBandedColumn;
    gvMillingNewEdgeband_Yellow_RemainingQty: TcxGridDBBandedColumn;
    gvMillingNewEdgeband_Yellow_PercentComplete: TcxGridDBBandedColumn;
    gvMillingNewEdgeband_Yellow_Hours_Total: TcxGridDBBandedColumn;
    gvMillingNewEdgeband_Yellow_Hours_Remaining: TcxGridDBBandedColumn;
    gvMillingNewEdgeband_Grey_TotalQty: TcxGridDBBandedColumn;
    gvMillingNewEdgeband_Grey_CompletedQty: TcxGridDBBandedColumn;
    gvMillingNewEdgeband_Grey_RemainingQty: TcxGridDBBandedColumn;
    gvMillingNewEdgeband_Grey_PercentComplete: TcxGridDBBandedColumn;
    gvMillingNewEdgeband_Grey_Hours_Total: TcxGridDBBandedColumn;
    gvMillingNewEdgeband_Grey_Hours_Remaining: TcxGridDBBandedColumn;
    gvMillingNewEdgeband_Shelves_TotalQty: TcxGridDBBandedColumn;
    gvMillingNewEdgeband_Shelves_CompletedQty: TcxGridDBBandedColumn;
    gvMillingNewEdgeband_Shelves_RemainingQty: TcxGridDBBandedColumn;
    gvMillingNewEdgeband_Shelves_PercentComplete: TcxGridDBBandedColumn;
    gvMillingNewEdgeband_Shelves_Hours_Total: TcxGridDBBandedColumn;
    gvMillingNewEdgeband_Shelves_Hours_Remaining: TcxGridDBBandedColumn;
    gvMillingNewPoint_Yellow_TotalQty: TcxGridDBBandedColumn;
    gvMillingNewPoint_Yellow_CompletedQty: TcxGridDBBandedColumn;
    gvMillingNewPoint_Yellow_RemainingQty: TcxGridDBBandedColumn;
    gvMillingNewPoint_Yellow_PercentComplete: TcxGridDBBandedColumn;
    gvMillingNewPoint_Yellow_Hours_Total: TcxGridDBBandedColumn;
    gvMillingNewPoint_Yellow_Hours_Remaining: TcxGridDBBandedColumn;
    gvMillingNewPoint_Grey_TotalQty: TcxGridDBBandedColumn;
    gvMillingNewPoint_Grey_CompletedQty: TcxGridDBBandedColumn;
    gvMillingNewPoint_Grey_RemainingQty: TcxGridDBBandedColumn;
    gvMillingNewPoint_Grey_PercentComplete: TcxGridDBBandedColumn;
    gvMillingNewPoint_Grey_Hours_Total: TcxGridDBBandedColumn;
    gvMillingNewPoint_Grey_Hours_Remaining: TcxGridDBBandedColumn;
    gvMillingNewPoint_Fluting_TotalQty: TcxGridDBBandedColumn;
    gvMillingNewPoint_Fluting_CompletedQty: TcxGridDBBandedColumn;
    gvMillingNewPoint_Fluting_RemainingQty: TcxGridDBBandedColumn;
    gvMillingNewPoint_Fluting_PercentComplete: TcxGridDBBandedColumn;
    gvMillingNewPoint_Fluting_Hours_Total: TcxGridDBBandedColumn;
    gvMillingNewPoint_Fluting_Hours_Remaining: TcxGridDBBandedColumn;
    gvMillingNewCutoff_Brown_TotalQty: TcxGridDBBandedColumn;
    gvMillingNewCutoff_Brown_CompletedQty: TcxGridDBBandedColumn;
    gvMillingNewCutoff_Brown_RemainingQty: TcxGridDBBandedColumn;
    gvMillingNewCutoff_Brown_PercentComplete: TcxGridDBBandedColumn;
    gvMillingNewCutoff_Brown_Hours_Total: TcxGridDBBandedColumn;
    gvMillingNewCutoff_Brown_Hours_Remaining: TcxGridDBBandedColumn;
    gvMillingNewCutoff_Grey_TotalQty: TcxGridDBBandedColumn;
    gvMillingNewCutoff_Grey_CompletedQty: TcxGridDBBandedColumn;
    gvMillingNewCutoff_Grey_RemainingQty: TcxGridDBBandedColumn;
    gvMillingNewCutoff_Grey_PercentComplete: TcxGridDBBandedColumn;
    gvMillingNewCutoff_Grey_Hours_Total: TcxGridDBBandedColumn;
    gvMillingNewCutoff_Grey_Hours_Remaining: TcxGridDBBandedColumn;
    gvMillingNewCutoff_Green_TotalQty: TcxGridDBBandedColumn;
    gvMillingNewCutoff_Green_CompletedQty: TcxGridDBBandedColumn;
    gvMillingNewCutoff_Green_RemainingQty: TcxGridDBBandedColumn;
    gvMillingNewCutoff_Green_PercentComplete: TcxGridDBBandedColumn;
    gvMillingNewCutoff_Green_Hours_Total: TcxGridDBBandedColumn;
    gvMillingNewCutoff_Green_Hours_Remaining: TcxGridDBBandedColumn;
    gvMillingNewCutoff_TK_TotalQty: TcxGridDBBandedColumn;
    gvMillingNewCutoff_TK_CompletedQty: TcxGridDBBandedColumn;
    gvMillingNewCutoff_TK_RemainingQty: TcxGridDBBandedColumn;
    gvMillingNewCutoff_TK_PercentComplete: TcxGridDBBandedColumn;
    gvMillingNewCutoff_TK_Hours_Total: TcxGridDBBandedColumn;
    gvMillingNewCutoff_TK_Hours_Remaining: TcxGridDBBandedColumn;
    gvMillingNewDowelDado_Yellow_TotalQty: TcxGridDBBandedColumn;
    gvMillingNewDowelDado_Yellow_CompletedQty: TcxGridDBBandedColumn;
    gvMillingNewDowelDado_Yellow_RemainingQty: TcxGridDBBandedColumn;
    gvMillingNewDowelDado_Yellow_PercentComplete: TcxGridDBBandedColumn;
    gvMillingNewDowelDado_Yellow_Hours_Total: TcxGridDBBandedColumn;
    gvMillingNewDowelDado_Yellow_Hours_Remaining: TcxGridDBBandedColumn;
    gvMillingNewDowelDado_Grey_TotalQty: TcxGridDBBandedColumn;
    gvMillingNewDowelDado_Grey_CompletedQty: TcxGridDBBandedColumn;
    gvMillingNewDowelDado_Grey_RemainingQty: TcxGridDBBandedColumn;
    gvMillingNewDowelDado_Grey_PercentComplete: TcxGridDBBandedColumn;
    gvMillingNewDowelDado_Grey_Hours_Total: TcxGridDBBandedColumn;
    gvMillingNewDowelDado_Grey_Hours_Remaining: TcxGridDBBandedColumn;
    gvMillingNewMisc_Stacking_TotalQty: TcxGridDBBandedColumn;
    gvMillingNewMisc_Stacking_CompletedQty: TcxGridDBBandedColumn;
    gvMillingNewMisc_Stacking_RemainingQty: TcxGridDBBandedColumn;
    gvMillingNewMisc_Stacking_PercentComplete: TcxGridDBBandedColumn;
    gvMillingNewMisc_Stacking_Hours_Total: TcxGridDBBandedColumn;
    gvMillingNewMisc_Stacking_Hours_Remaining: TcxGridDBBandedColumn;
    gvMillingNewWeekdays: TcxGridDBBandedColumn;
    gvMillingNewMilling_Hours_Remaining: TcxGridDBBandedColumn;
    gvMillingNewCommittedDeliveryDate: TcxGridDBBandedColumn;
    gvMillingNewPercentComplete: TcxGridDBBandedColumn;
    gvFinishingQuantitiesSales_Initial: TcxGridDBColumn;
    gvFinishingQuantitiesbidtype: TcxGridDBColumn;
    gvMillingNewNum_of_cabs_yellow: TcxGridDBBandedColumn;
    gvMillingNewNum_of_cabs_grey: TcxGridDBBandedColumn;
    gvMfgQuantitiesTK_Platforms: TcxGridDBColumn;
    gvMfgQuantitiesNum_of_cabs_grey: TcxGridDBColumn;
    gvMfgQuantitiesNum_of_cabs_yellow: TcxGridDBColumn;
    gvMfgQuantitiesSheetCountShelves: TcxGridDBColumn;
    gvMfgQuantitiesEdgeband_Grey: TcxGridDBColumn;
    gvNailingNum_of_cabs_grey: TcxGridDBBandedColumn;
    gvNailingNum_of_cabs_yellow: TcxGridDBBandedColumn;
    gvMfgQuantitiesDoors_InHouse: TcxGridDBColumn;
    gvMfgQuantitiesDrawerFaces_InHouse: TcxGridDBColumn;
    gvMfgQuantitiesDoorAndDrawerFaces_InHouse: TcxGridDBColumn;
    gvMfgQuantitiesDoorDrawerSlabBPNFFB: TcxGridDBColumn;
    gvMfgQuantitiesDoorDrawerSlabBPNFFBCorbels: TcxGridDBColumn;
    gvMfgQuantitiesEdgeband_yellow: TcxGridDBColumn;
    gvMfgQuantitiesBrentwoodPanels: TcxGridDBColumn;
    gvMfgQuantitiesAMPanels: TcxGridDBColumn;
    gvMfgQuantitiesPanelAppliedMolding: TcxGridDBColumn;
    gvMfgQuantitiesAppliedSlabs: TcxGridDBColumn;
    gvMfgQuantitiesBPN_FFB: TcxGridDBColumn;
    gvMillingNewMasterSchedule_Comment: TcxGridDBBandedColumn;
    askReferenceTable1: TMenuItem;
    CalendarModule1: TMenuItem;
    gvWorkloadReport2: TcxGridDBTableView;
    gvWorkloadReport2ManufID: TcxGridDBColumn;
    gvWorkloadReport2Task_ID: TcxGridDBColumn;
    gvWorkloadReport2TotalQty: TcxGridDBColumn;
    gvWorkloadReport2CompletedQty: TcxGridDBColumn;
    gvWorkloadReport2RemainingQty: TcxGridDBColumn;
    gvWorkloadReport2JobSchedule_Adj: TcxGridDBColumn;
    gvWorkloadReport2WorkCell: TcxGridDBColumn;
    gvWorkloadReport2Task_Group: TcxGridDBColumn;
    gvWorkloadReport2Task_Type: TcxGridDBColumn;
    gvWorkloadReport2JobSchedule: TcxGridDBColumn;
    gvWorkloadReport2StartRange: TcxGridDBColumn;
    gvWorkloadReport2PercentComplete: TcxGridDBColumn;
    gvWorkloadReport2Committed_Delivery_Date: TcxGridDBColumn;
    gvWorkloadReport2Sort_Dept: TcxGridDBColumn;
    gvWorkloadReport2Task_Time_MinsPerUnit: TcxGridDBColumn;
    gvWorkloadReport2Task_Time_UnitsPerHour: TcxGridDBColumn;
    gvWorkloadReport2Baseline_UnitsPerHour: TcxGridDBColumn;
    gvWorkloadReport2JobID: TcxGridDBColumn;
    gvWorkloadReport2JobNum: TcxGridDBColumn;
    gvWorkloadReport2Part: TcxGridDBColumn;
    gvWorkloadReport2Sales_Class: TcxGridDBColumn;
    gvWorkloadReport2Mfg_Start: TcxGridDBColumn;
    gvWorkloadReport2Construction_Type: TcxGridDBColumn;
    gvWorkloadReport2Wood_Type_Final: TcxGridDBColumn;
    gvWorkloadReport2Schedule: TcxGridDBColumn;
    gvWorkloadReport2OldValue: TcxGridDBColumn;
    gvWorkloadReport2WorkHours: TcxGridDBColumn;
    gvWorkloadReport2Bodies: TcxGridDBColumn;
    gvWorkloadReport2Orders: TcxGridDBColumn;
    gvWorkloadReport2Finish_Type: TcxGridDBColumn;
    gvWorkloadReport2WeekDays: TcxGridDBColumn;
    gvWorkloadReport2TaskTime: TcxGridDBColumn;
    gvWorkloadReport2Baseline: TcxGridDBColumn;
    gvMasterSchedule: TcxGridDBTableView;
    gvMasterScheduleID: TcxGridDBColumn;
    gvMasterScheduleJobNum: TcxGridDBColumn;
    gvMasterSchedulePart: TcxGridDBColumn;
    gvMasterScheduleJob_Name: TcxGridDBColumn;
    gvMasterScheduleMfg_Start_Days: TcxGridDBColumn;
    gvMasterScheduleOrders: TcxGridDBColumn;
    gvMasterScheduleJobSchedule: TcxGridDBColumn;
    gvMasterSchedulePercent_Complete_of_Job: TcxGridDBColumn;
    gvMasterScheduleWood_Type_Final: TcxGridDBColumn;
    gvMasterScheduleFinish_Type: TcxGridDBColumn;
    gvMasterScheduleMasterSchedule_Comment: TcxGridDBColumn;
    gvMasterScheduleHoursPerJob: TcxGridDBColumn;
    gvMasterScheduleLF_Size_Final: TcxGridDBColumn;
    gvMasterScheduleClosed_by_Mfg: TcxGridDBColumn;
    gvMasterScheduleFinalized_Sales: TcxGridDBColumn;
    gvMasterScheduleFinalized_Sales_Amount: TcxGridDBColumn;
    gvMasterScheduleCommitted_Delivery_Date: TcxGridDBColumn;
    gvMasterScheduleShipped: TcxGridDBColumn;
    gvMasterScheduleConstruction_Type: TcxGridDBColumn;
    gvMasterScheduleSales_Initial: TcxGridDBColumn;
    gvMasterScheduleLinkToRedBook: TcxGridDBColumn;
    gvMasterScheduleSite_Ready_Date: TcxGridDBColumn;
    gvMasterScheduleDoors_Due: TcxGridDBColumn;
    gvMasterScheduleWeekDays: TcxGridDBColumn;
    gvMasterScheduleEng_Total_PercentComplete: TcxGridDBColumn;
    gvMasterScheduleFFA_Total_PercentComplete: TcxGridDBColumn;
    gvMasterScheduleMIY_Total_PercentComplete: TcxGridDBColumn;
    gvMasterScheduleMOL_Total_PercentComplete: TcxGridDBColumn;
    gvMasterScheduleCUS_Total_PercentComplete: TcxGridDBColumn;
    gvMasterScheduleDRS_Total_PercentComplete: TcxGridDBColumn;
    gvMasterScheduleNAL_Total_PercentComplete: TcxGridDBColumn;
    gvMasterScheduleDRF_Total_PercentComplete: TcxGridDBColumn;
    gvMasterScheduleMLF_Total_PercentComplete: TcxGridDBColumn;
    gvMasterScheduleCBF_Total_PercentComplete: TcxGridDBColumn;
    gvMasterScheduleMIG_Total_PercentComplete: TcxGridDBColumn;
    gvMasterScheduleFAS_Total_PercentComplete: TcxGridDBColumn;
    MasterScheduleCaptions1: TMenuItem;
    gvMasterScheduleNum_of_Cabs: TcxGridDBColumn;
    gvMasterScheduleENG_HighLight: TcxGridDBColumn;
    gvMasterScheduleFFA_HighLight: TcxGridDBColumn;
    gvMasterScheduleMIY_HighLight: TcxGridDBColumn;
    gvMasterScheduleMOL_HighLight: TcxGridDBColumn;
    gvMasterScheduleCUS_HighLight: TcxGridDBColumn;
    gvMasterScheduleDRS_HighLight: TcxGridDBColumn;
    gvMasterScheduleNAL_HighLight: TcxGridDBColumn;
    gvMasterScheduleDRF_HighLight: TcxGridDBColumn;
    gvMasterScheduleMLF_HighLight: TcxGridDBColumn;
    gvMasterScheduleCBF_HighLight: TcxGridDBColumn;
    gvMasterScheduleMIG_HighLight: TcxGridDBColumn;
    gvMasterScheduleFAS_HighLight: TcxGridDBColumn;
    spUpdateLinkToRedBook: TADOStoredProc;
    spUpdateDaysBetweenStart: TADOStoredProc;
    gvMasterScheduleMfg_Start: TcxGridDBColumn;
    gvMfgQuantitiesAMPanelsApplied: TcxGridDBColumn;
    gvMfgQuantitiesNumOfLoosePanels: TcxGridDBColumn;
    gvFinishingQuantitiesFrameless_AppliedSlabs: TcxGridDBColumn;
    gvFinishingQuantitiesFrameless_LoosePanels: TcxGridDBColumn;
    gvFinishingQuantitiesAddCart: TcxGridDBColumn;
    gvFinishingQuantitiesNum_Of_Cabs_Yellow: TcxGridDBColumn;
    gvMfgQuantitiesWallFillers: TcxGridDBColumn;
    qryDepartments: TADODataSet;
    gvShopWorkLoad: TcxGridDBTableView;
    gvShopWorkLoadManufID: TcxGridDBColumn;
    gvShopWorkLoadWorkCell: TcxGridDBColumn;
    gvShopWorkLoadJobID: TcxGridDBColumn;
    gvShopWorkLoadTask_ID: TcxGridDBColumn;
    gvShopWorkLoadTotalQty: TcxGridDBColumn;
    gvShopWorkLoadCompletedQty: TcxGridDBColumn;
    gvShopWorkLoadPercentComplete: TcxGridDBColumn;
    gvShopWorkLoadJobNum: TcxGridDBColumn;
    gvShopWorkLoadPart: TcxGridDBColumn;
    gvShopWorkLoadSales_Class: TcxGridDBColumn;
    gvShopWorkLoadMfg_Start: TcxGridDBColumn;
    gvShopWorkLoadSchedule: TcxGridDBColumn;
    gvShopWorkLoadSort_Dept: TcxGridDBColumn;
    gvShopWorkLoadTask_Time_MinsPerUnit: TcxGridDBColumn;
    gvShopWorkLoadTask_Time_UnitsPerHour: TcxGridDBColumn;
    gvShopWorkLoadBaseline_UnitsPerHour: TcxGridDBColumn;
    gvShopWorkLoadTask_Type: TcxGridDBColumn;
    gvShopWorkLoadSort_Task: TcxGridDBColumn;
    gvShopWorkLoadWorkGroup: TcxGridDBColumn;
    gvShopWorkLoadOrders: TcxGridDBColumn;
    gvShopWorkLoadConstruction_Type: TcxGridDBColumn;
    gvShopWorkLoadWood_Type_Final: TcxGridDBColumn;
    gvShopWorkLoadFinish_Type: TcxGridDBColumn;
    gvShopWorkLoadWeekDays: TcxGridDBColumn;
    gvShopWorkLoadCommitted_Delivery_Date: TcxGridDBColumn;
    gvShopWorkLoadStartRange2: TcxGridDBColumn;
    gvShopWorkLoadEndRange: TcxGridDBColumn;
    gvShopWorkLoadOldValue: TcxGridDBColumn;
    gvShopWorkLoadBodies: TcxGridDBColumn;
    gvShopWorkLoadCumulativeTask: TcxGridDBColumn;
    gvShopWorkLoadAdj_Task: TcxGridDBColumn;
    gvShopWorkLoadDeptCumulativeTask: TcxGridDBColumn;
    gvShopWorkLoadCumulativeTaskExclEng: TcxGridDBColumn;
    gvShopWorkLoadDepartment: TcxGridDBColumn;
    gvShopWorkLoadTask_Group: TcxGridDBColumn;
    gvShopWorkLoadRemainingQty: TcxGridDBColumn;
    gvShopWorkLoadTask_Hours_Remaining: TcxGridDBColumn;
    gvShopWorkLoadBaselineHrs_Remaining: TcxGridDBColumn;
    gvShopWorkLoadJobSchedule: TcxGridDBColumn;
    gvShopWorkLoadStartRange: TcxGridDBColumn;
    gvShopWorkLoadJobSchedule_Adj: TcxGridDBColumn;
    gvMfgQuantitiesTotalLF_Frameless: TcxGridDBColumn;
    gvLoadJobsField_Storage_BaselineTotal: TcxGridDBColumn;
    gvLoadJobsField_Molding_BaselineTotal: TcxGridDBColumn;
    gvLoadJobsClosed_by_Mfg: TcxGridDBColumn;
    gvLoadJobsLongLeadMaterial: TcxGridDBColumn;
    gvLoadJobsLongLeadComments: TcxGridDBColumn;
    gvMasterSchedulelongleadMaterial: TcxGridDBColumn;
    gvMasterScheduleLongLeadComments: TcxGridDBColumn;
    ManufacturingLateTaskReport1: TMenuItem;
    ManufacturingPartsQtyReport1: TMenuItem;
    gvMfgQuantitiesOldJobEntryForm: TcxGridDBColumn;
    gvLoadJobsOldJobEntryForm: TcxGridDBColumn;
    gvShopWorkLoadActualCumulativeTask: TcxGridDBColumn;
    gvShopWorkLoadActualDeptCumulativeTask: TcxGridDBColumn;
    gvShopWorkLoadActualCumulativeTaskExclEng: TcxGridDBColumn;
    gvShopWorkLoadActualBaseline: TcxGridDBColumn;
    gvShopWorkLoadProductivityPercent: TcxGridDBColumn;
    gvShopWorkLoadActualBodies: TcxGridDBColumn;
    qryTaskDepartment: TADODataSet;
    gvWorkloadReport2ActualBodies: TcxGridDBColumn;
    gvLoadJobsFinalPost: TcxGridDBColumn;
    pnlTop: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton4: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton5: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnTaskRanges: TToolButton;
    btnExport: TToolButton;
    ToolButton7: TToolButton;
    lblSchedule: TcxLabel;
    lblDate: TcxLabel;
    cxLabel1: TcxLabel;
    lblHours: TcxLabel;
    ToolButton6: TToolButton;
    btnViewTomorrowSchedule: TToolButton;
    ToolButton3: TToolButton;
    btnToggleDataSets: TToolButton;
    ToolButton10: TToolButton;
    cxLabel2: TcxLabel;
    lblCheckReport: TcxLabel;
    ToolButton8: TToolButton;
    btnTaskSchedule: TcxButton;
    btnJobQtyDataEntry: TToolButton;
    ToolButton9: TToolButton;
    btnCalcShopHours: TToolButton;
    btnProductivityTable: TToolButton;
    cxTabControl1: TcxTabControl;
    lbDeptProductivity: TcxLabel;
    gvLoadJobsManufHoursStage: TcxGridDBColumn;
    ManufacturingTasksQtyReport1: TMenuItem;
    ManufacturingPartsQtyReportEstimates1: TMenuItem;
    ManufacturingTasksQtyReportEstimates1: TMenuItem;
    gvLoadJobsEst_Mfg_BaselineTotal: TcxGridDBColumn;
    N1: TMenuItem;
    PartsReference1: TMenuItem;
    BridgeReference1: TMenuItem;
    FinishesReference1: TMenuItem;
    ToolButton11: TToolButton;
    gvLoadJobsMfgShopHours: TcxGridDBColumn;
    gvLoadJobsField_Sanding_BaselineTotal: TcxGridDBColumn;
    spUpdateDaysBetweenClosed: TADOStoredProc;
    N2: TMenuItem;
    N3: TMenuItem;
    gvLoadJobsMTO: TcxGridDBColumn;
    gvMasterScheduleMTO: TcxGridDBColumn;
    gvLoadJobsLastExpectedDate: TcxGridDBColumn;
    gvMfgEngineeringLongLeadMaterial: TcxGridDBBandedColumn;
    EmployeeCalendar1: TMenuItem;
    ShopStaffing1: TMenuItem;
    EmployeePTO1: TMenuItem;
    tvFinalAssembly: TcxGridDBTableView;
    tvFinalAssemblyManufID: TcxGridDBColumn;
    tvFinalAssemblyTask_ID: TcxGridDBColumn;
    tvFinalAssemblyTotalQty: TcxGridDBColumn;
    tvFinalAssemblyCompletedQty: TcxGridDBColumn;
    tvFinalAssemblyRemainingQty: TcxGridDBColumn;
    tvFinalAssemblyJobSchedule_Adj: TcxGridDBColumn;
    tvFinalAssemblyWorkCell: TcxGridDBColumn;
    tvFinalAssemblyTask_Group: TcxGridDBColumn;
    tvFinalAssemblyTask_Type: TcxGridDBColumn;
    tvFinalAssemblyJobSchedule: TcxGridDBColumn;
    tvFinalAssemblyStartRange: TcxGridDBColumn;
    tvFinalAssemblyPercentComplete: TcxGridDBColumn;
    tvFinalAssemblyCommitted_Delivery_Date: TcxGridDBColumn;
    tvFinalAssemblySort_Dept: TcxGridDBColumn;
    tvFinalAssemblyTask_Time_MinsPerUnit: TcxGridDBColumn;
    tvFinalAssemblyTask_Time_UnitsPerHour: TcxGridDBColumn;
    tvFinalAssemblyBaseline_UnitsPerHour: TcxGridDBColumn;
    tvFinalAssemblyJobID: TcxGridDBColumn;
    tvFinalAssemblyJobNum: TcxGridDBColumn;
    tvFinalAssemblyPart: TcxGridDBColumn;
    tvFinalAssemblySales_Class: TcxGridDBColumn;
    tvFinalAssemblyMfg_Start: TcxGridDBColumn;
    tvFinalAssemblyConstruction_Type: TcxGridDBColumn;
    tvFinalAssemblyWood_Type_Final: TcxGridDBColumn;
    tvFinalAssemblySchedule: TcxGridDBColumn;
    tvFinalAssemblyOldValue: TcxGridDBColumn;
    tvFinalAssemblyWorkHours: TcxGridDBColumn;
    tvFinalAssemblyBodies: TcxGridDBColumn;
    tvFinalAssemblyOrders: TcxGridDBColumn;
    tvFinalAssemblyFinish_Type: TcxGridDBColumn;
    tvFinalAssemblyWeekDays: TcxGridDBColumn;
    tvFinalAssemblyTaskTime: TcxGridDBColumn;
    tvFinalAssemblyBaseline: TcxGridDBColumn;
    tvFinalAssemblyActualBodies: TcxGridDBColumn;
    tvFinalAssemblyGroup_Comments: TcxGridDBColumn;
    tvFinalAssemblyJobComments: TcxGridDBColumn;
    tvFinalAssemblyMasterSchedule_Comment: TcxGridDBColumn;
    gvMfgEngineeringMTO: TcxGridDBBandedColumn;
    gvMfgEngineeringLastExpectedDate: TcxGridDBBandedColumn;
    gvLoadJobsDoorVendor: TcxGridDBColumn;
    PopupMenu1: TPopupMenu;
    PopUpMasterSchd: TPopupMenu;
    ViewOpenItems: TMenuItem;
    WorkCalendarReport: TMenuItem;
    gvLoadJobsServices: TcxGridDBColumn;
    gvLoadJobsCalc_HoursPerJob: TcxGridDBColumn;
    spUpdateShopHours: TADOStoredProc;
    gvCustomFinishes: TcxGridDBTableView;
    gvCustomFinishesCC_ID: TcxGridDBColumn;
    gvCustomFinishesPCT_CC_Num: TcxGridDBColumn;
    gvCustomFinishesSheen: TcxGridDBColumn;
    gvCustomFinishesColor_Description: TcxGridDBColumn;
    gvCustomFinishesSubmitted: TcxGridDBColumn;
    gvCustomFinishesSubmitted_By: TcxGridDBColumn;
    gvCustomFinishesApproved_Date: TcxGridDBColumn;
    gvCustomFinishesApproved_By: TcxGridDBColumn;
    gvCustomFinishesConstructionStyle: TcxGridDBColumn;
    gvCustomFinishesDoorStyle: TcxGridDBColumn;
    gvCustomFinishesGlazeType: TcxGridDBColumn;
    gvCustomFinishesGlazeColor: TcxGridDBColumn;
    gvCustomFinishesFinishCategory: TcxGridDBColumn;
    gvCustomFinishesCancelled_Finish: TcxGridDBColumn;
    gvCustomFinishesCancelled_Approval: TcxGridDBColumn;
    gvCustomFinishesJobNum: TcxGridDBColumn;
    gvCustomFinishesPart: TcxGridDBColumn;
    gvCustomFinishesSales_Initial: TcxGridDBColumn;
    gvCustomFinishesFormulaStage: TcxGridDBColumn;
    gvCustomFinishesDescription: TcxGridDBColumn;
    imgLstSortGlyphs: TcxImageList;
    gvCustomFinishesMfg_Start: TcxGridDBColumn;
    gvCustomFinishesSprayOut_Date: TcxGridDBColumn;
    gvCustomFinishesSprayOut_Approved: TcxGridDBColumn;
    gvCustomFinishesSampleType: TcxGridDBColumn;
    gvLoadJobsJobSiteClosed: TcxGridDBColumn;
    styClosed: TcxStyle;
    styOpen: TcxStyle;
    gvMasterScheduleJobSiteClosed: TcxGridDBColumn;
    gvCustomFinishesFormula_Link: TcxGridDBColumn;
    gvWorkordersMasterSchedule_Comment: TcxGridDBColumn;
    cxHintStyleController1: TcxHintStyleController;
    pnlOrderDate: TPanel;
    Label1: TLabel;
    lbDoorOrderDate: TLabel;
    qryDoorOrderDate: TADODataSet;
    pnlCommittedDeliveryDate: TPanel;
    Label2: TLabel;
    lbTodaysCommittedDeliveryDate: TLabel;
    gvLoadJobsEarliestMfgStart: TcxGridDBColumn;
    qryTodaysCommittedDeliveryDate: TADODataSet;
    gvLoadJobsMfgStartvsDoorDel: TcxGridDBColumn;
    gvLoadJobsLeadWeeks: TcxGridDBColumn;
    gvLoadJobsLeadTimeRank: TcxGridDBColumn;
    dxSpellChecker1: TdxSpellChecker;
    gvLoadJobsJobOnHold: TcxGridDBColumn;
    qryMTOReport: TADODataSet;
    dsMTOReport: TDataSource;
    GetMTOItems1: TMenuItem;
    gvLoadJobsMfgProcessed: TcxGridDBColumn;
    gvMfgEngineeringMfgProcessed: TcxGridDBBandedColumn;
    N4: TMenuItem;
    YellowList1: TMenuItem;
    GreyList1: TMenuItem;
    gvLoadJobsMillingRatio: TcxGridDBColumn;
    gvLoadJobsFaceFrameRatio: TcxGridDBColumn;
    gvLoadJobsNailingRatio: TcxGridDBColumn;
    gvLoadJobsSandingRatio: TcxGridDBColumn;
    gvLoadJobsDoorsRatio: TcxGridDBColumn;
    gvLoadJobsCustomRatio: TcxGridDBColumn;
    gvLoadJobsFinishingRatio: TcxGridDBColumn;
    gvLoadJobsFinalRatio: TcxGridDBColumn;
    gvLoadJobsStorageRatio: TcxGridDBColumn;
    gvLoadJobsCADTool: TcxGridDBColumn;
    qryMfgRatios: TADODataSet;
    mMfgRatios: TdxMemData;
    mMfgRatiosDepartment: TStringField;
    mMfgRatiosLower: TIntegerField;
    mMfgRatiosUpper: TIntegerField;
    N5: TMenuItem;
    MfgRatio1: TMenuItem;
    DepartmentBaselineVariance1: TMenuItem;
    cxLookAndFeelController1: TcxLookAndFeelController;
    mMfgRatiosLowerExtreme: TIntegerField;
    mMfgRatiosUpperExtreme: TIntegerField;
    mMfgRatiosIgnoreHoursBelow: TIntegerField;
    qryWorkLoad3: TADODataSet;
    dsWorkLoad3: TDataSource;
    WorkloadCompleteReport1: TMenuItem;
    gvLoadJobspd_POApproval: TcxGridDBColumn;
    gvLoadJobsWeeksFromPOCompleteCommittedDelivery: TcxGridDBColumn;
    gvLoadJobsWeeksFromGFCCommittedDelivery: TcxGridDBColumn;
    gvLoadJobsStorageToCommitt: TcxGridDBColumn;
    btnBalance: TButton;
    AddWorkOrderJobs1: TMenuItem;
    btnWOandSamples: TButton;
    btnJobsOnly: TButton;
    btnWOSchedule: TButton;
    gvLoadJobsOrderMaterialPerc: TcxGridDBColumn;
    gvMasterScheduleCADTool: TcxGridDBColumn;
    MFGProductivityGraph1: TMenuItem;
    gvMfgEngineeringLinkToRedBook: TcxGridDBBandedColumn;
    gvMfgEngineeringLinkToGrayBook: TcxGridDBBandedColumn;
    btnRevenue: TButton;
    qryRevenue: TADODataSet;
    gvMfgEngineeringMaterialTotalQty: TcxGridDBBandedColumn;
    gvMfgEngineeringMaterialComplete: TcxGridDBBandedColumn;
    spUpdateLinkToGrayBook: TADOStoredProc;
    gvLoadJobsCalcSelectionStatus: TcxGridDBColumn;
    gvMfgEngineeringCADTool: TcxGridDBBandedColumn;
    ManufacturingAverageLateTaskReport1: TMenuItem;
    gvLoadJobsLotStatus: TcxGridDBColumn;
    gvLoadJobsMfgStartOrderDoors: TcxGridDBColumn;
    gvLoadJobsLot_Num: TcxGridDBColumn;
    gvLoadJobsProjectName: TcxGridDBColumn;
    gvLoadJobsPlan: TcxGridDBColumn;
    gvLoadJobsArchitecturalLayout: TcxGridDBColumn;
    MFGLoadedvsCompletedTaskHours1: TMenuItem;
    gvLoadJobsFinalized: TcxGridDBColumn;
    EstimateHelper1: TMenuItem;
    gvLoadJobsCalcMFGShopHours: TcxGridDBColumn;
    AddMockUpJobs1: TMenuItem;
    gvLoadJobsCalcMFGandShopHours: TcxGridDBColumn;
    MFGLoadedLFvsShippedLF1: TMenuItem;
    CabinetStorageReport1: TMenuItem;
    gvMfgEngineeringLateChangeStatus: TcxGridDBBandedColumn;
    gvWorkordersWOLoggedInBy: TcxGridDBColumn;
    gvWorkordersWOLoggedInDate: TcxGridDBColumn;
    gvWorkordersSourceView: TcxGridDBColumn;
    BalanceLoadJobsReport1: TMenuItem;
    gvWorkorderswoapptdate: TcxGridDBColumn;
    ManufacturingCalendarReport1: TMenuItem;
    gvWorkordersMissingProcess: TcxGridDBColumn;
    gvWorkordersMissingDept: TcxGridDBColumn;
    cbWorkorders: TcxComboBox;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
//    procedure LoadGridData;
    procedure cxTabControl1Change(Sender: TObject);
    procedure gvMfgQuantitiesDblClick(Sender: TObject);
    procedure gvMfgQuantitiesCustom_LFGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvMfgQuantitiesRaisedPanelsGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvMfgQuantitiesTotalCustomerHrsGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvFaceFrameOldFF_Cutting_PercentCompleteGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvFaceFrameFF_Cutting_PercentCompleteGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvFaceFrameFF_Cutting_RemainingGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvFaceFrameFF_Assembly_RemainingGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvFaceFrameCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure gvSchedulingMfg_Total_PercentCompleteGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure Format2DigitYear(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure gvSchedulingDblClick(Sender: TObject);
    procedure gvFaceFrameFF_Kitting_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvFaceFrameFF_Assembly_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvFaceFrameFF_BeadedOpenings_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvFaceFrameFF_ShakerPanels_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvFaceFrameFF_Cutting_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure GetTaskRanges;
    procedure GetTaskRanges2;
    procedure gvNailingNail_Stacking_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvNailingNail_CustomNail_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvNailingNail_ProductNail_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvNailingNail_Sanding_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvNailingNail_PanelEnds_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvCDRCDR_DoorReceive_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvCDRCDR_DoorBoring_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvCDRCDR_DoorSanding_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvFinalAssemblyFinal_DrawerBox_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvFinalAssemblyFinal_DrawerFaceSlide_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvFinalAssemblyFinal_DrawerInstall_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure btnTaskRangesClick(Sender: TObject);
    procedure gvFinishingQuantitiesDblClick(Sender: TObject);
    procedure btnCalendarClick(Sender: TObject);
    procedure FindWorkHours;
    procedure btnViewTomorrowScheduleClick(Sender: TObject);
    procedure gvMoldingEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvMoldingMold_Pulled_PercentCompletePropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvFinalAssemblyFinal_SpecialHardware_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure ManufacturingQuantitiesHistoryReport1Click(Sender: TObject);
    procedure gvMainScheduleCDR_DoorBoring_PercentCompleteGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvMainScheduleCDR_DoorBoring_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMainScheduleCDR_DoorSanding_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMainScheduleMold_Pulled_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMainScheduleMil_Total_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMainScheduleFF_Total_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMainScheduleNail_Stacking_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMainScheduleNail_Sanding_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMainScheduleFinal_Total_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMainScheduleEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvMainScheduleMfg_StartGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvMainScheduleCDR_DoorReceive_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMainScheduleFinish_DDP_Towline_PercentCompleteGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvMainScheduleFinish_DDP_Towline_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMainScheduleFinish_DDP_Cleaning_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMainScheduleNail_TotalNail_PercentCompleteGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvMainScheduleNail_TotalNail_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvCDRCDR_CustomItems_PercentComplete2GetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure ProductivityMeasuresReport1Click(Sender: TObject);
    procedure dxComponentPrinter1StartGenerateReport(Sender: TObject;
      AReportLink: TBasedxReportLink);
    procedure dxComponentPrinter1EndGenerateReport(Sender: TObject;
      AReportLink: TBasedxReportLink);
    procedure gvMfgEngineeringDoorOrder_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMfgEngineeringJobPrep_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMfgEngineeringJobEng_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMfgEngineeringCheckOptimization_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMfgEngineeringJobReview_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMfgEngineeringCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure gvFinalAssemblyFinal_FinalInspection_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMainScheduleCDR_DoorSanding_PercentCompleteGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvMainScheduleCDR_CustomItems_PercentComplete2GetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvMainScheduleCDR_CustomItems_PercentComplete2StylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMainScheduleFinish_Cabinets_QA_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMainScheduleMfgEng_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvLoadJobsDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure gvLoadJobsCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure GroupThisColumnByDay1Click(Sender: TObject);
    procedure GroupThisColumnByWeek1Click(Sender: TObject);
    procedure GroupThisColumnByMonth1Click(Sender: TObject);
    procedure GroupThisColumnByYear1Click(Sender: TObject);
    procedure gvLoadJobsMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure gvFinishNEWCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure gvFinishNEWDDP_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvFinishNEWMoldings_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvFinishNEWDDP_Glazing_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvFinishNEWDDP_Cleaning_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvFinishNEWCabinets_Masking_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvFinishNEWCabinets_Towline_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvFinishNEWCabinets_Glazing_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvFinishNEWCabinets_QA_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvFinishNEWMoldings_Glazing_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvFinishNEWMoldings_Cleaning_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMainScheduleMaster_Total_WIPGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure btnUpdateJobScheduleClick(Sender: TObject);
    procedure gvLoadJobsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvMfgEngineeringDblClick(Sender: TObject);
    procedure ColorCellRedClick(Sender: TObject);
    procedure ColorCellYellowClick(Sender: TObject);
    procedure ClearHighlights1Click(Sender: TObject);
    procedure gvFaceFramePlanned_Shipped_DateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvNailingPlanned_Shipped_DateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvFinishNEWPlanned_Shipped_DateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvCDRPlanned_Shipped_DateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvFinalAssemblyPlanned_Shipped_DateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure popColorCellPopup(Sender: TObject);
    procedure gvCDROrdersStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvFaceFrameOrdersStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvFinalAssemblyOrdersStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvFinishNEWOrdersStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvLoadJobsOrdersStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMfgEngineeringOrdersStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvNailingOrdersStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMainScheduleOrdersStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMfgQuantitiesOrdersStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvFinishingQuantitiesOrdersStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure ToolButton8Click(Sender: TObject);
    procedure gvNailingNail_NailingComplete_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvFinishMaterialsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvMoldingTotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMoldingOrdersStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMoldingPlanned_Shipped_DateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
//    procedure gvFinishDrawersBands1HeaderClick(Sender: TObject);
    procedure OrangeHighlightsClick(Sender: TObject);
    procedure StartGridLoadTime;
    procedure EndGridLoadTime;
    procedure gvMainSchedulePercent_Complete_of_JobPropertiesValidate(
      Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure ManufacturingCheckSumClick(Sender: TObject);
    procedure gvFinishMaterialsOrdersStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure CheckSumDateFlag;
    procedure IncompleteDelivery1Click(Sender: TObject);
    procedure CheckSumReport;
    procedure gvLoadJobsOrdersEditGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvLoadJobsOrdersEditPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvLoadJobsOrdersEditStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    function GetDateQuarterValue(ADate: TDateTime): String;
    function StartMonthOfQuarter(const ADate: TDateTime): Integer;
    function StartDateOfQuarter(ADate: TDateTime): TDateTime;
    function EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
    procedure GroupByQuarter1Click(Sender: TObject);
    procedure gvLoadJobsDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure gvCustomCDR_CustomItems_Hours_TotalGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvCustomCDR_CustomItems_Hours_TotalStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMainScheduleCommitted_Delivery_DateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMfgEngineeringCommitted_Delivery_DateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMillingCommitted_Delivery_DateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvCustomCommitted_Delivery_DateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvLoadJobsMfg_StartStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvFinalAssemblyFinal_CabinetBoxAssy_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMainScheduleConstruction_TypeStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvCDRCDR_DovetailReceive_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvLoadJobsDoors_DueStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvLoadJobsDrawers_DueStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure GetDaysBetween;
    procedure gvLoadJobsCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure gvCDRConstruction_TypeStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvCustomConstruction_TypeStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvFaceFrameConstruction_TypeStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvFinalAssemblyConstruction_TypeStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvFinishNEWConstruction_TypeStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvLoadJobsConstruction_TypeStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMfgEngineeringConstruction_TypeStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMoldingConstruction_TypeStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvNailingConstruction_TypeStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMainScheduleNail_Total_PercentCompleteGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvFaceFrameFF_AssemblePanels_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvFaceFrameFF_AssemblePanels_PercentCompleteStylesGetContentSty(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure GetFormTaskRanges;
    procedure gvFaceFrameMiscTasksPercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvFaceFrameMiscTasksTotalTaskHoursGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure DoorOrders1Click(Sender: TObject);
    procedure raining1Click(Sender: TObject);
    procedure EmployeeActualHours1Click(Sender: TObject);
    procedure EmployeeFollowup1Click(Sender: TObject);
    procedure askHoursReport1Click(Sender: TObject);
    procedure gvMainScheduleDblClick(Sender: TObject);
    procedure ShippedReport1Click(Sender: TObject);
    procedure CompletionScorecard1Click(Sender: TObject);
    procedure ProcessImprovementClick(Sender: TObject);
    procedure SkillsMatrix1Click(Sender: TObject);
    procedure gvWorkordersEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvWorkordersCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure InstallScorecard1Click(Sender: TObject);
    procedure gvWorkorderswoReceivedStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvWorkorderswoEngineeredStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvWorkorderswoManufacturedStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvWorkorderswoFinishedStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvWorkordersCompleteDateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvWorkorderswoManufacturedHeaderClick(Sender: TObject);
    procedure gvWorkorderswoFinishedHeaderClick(Sender: TObject);
    procedure gvWorkordersDblClick(Sender: TObject);
    procedure gvWorkordersCompleteDateHeaderClick(Sender: TObject);
    procedure btnToggleDataSetsClick(Sender: TObject);
    procedure WorkorderScorecard1Click(Sender: TObject);
    procedure MaintenanceRequests1Click(Sender: TObject);
    procedure btnJobQtyDataEntryClick(Sender: TObject);
    procedure gvMainScheduleFinal_CabinetBoxAssy_PercentCompleteGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvNailingNAIL_CustomItems_Hours_TotalGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvNailingNAIL_CustomItems_Hours_TotalStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMainScheduleDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure gvMfgQuantitiesConstruction_TypeStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMfgEngineeringENG_BBGEng_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMfgEngineeringENG_RedEng_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvWorkorderswoLinkToPDFGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvMfgEngineeringWood_Type_FinalStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure EmployeePerformance2Click(Sender: TObject);
    procedure SuggestionsReportClick(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure cbTaskDatePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvLoadJobsSite_Ready_DateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvWorkordersHighlight_PLStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMainScheduleDoors_Finish_Percent_CompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMainScheduleMoldings_Finish_Percent_CompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMainScheduleFinal_CabinetBoxAssy_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMainScheduleMoldings_Finish_Percent_CompleteGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvMainScheduleMil_Total_PercentCompleteGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvMainScheduleMfgEng_PercentCompleteGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvMainScheduleDoors_Finish_Percent_CompleteGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvMainScheduleFF_Total_PercentCompleteGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvMainScheduleFinish_Cabinets_QA_PercentCompleteGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvMainScheduleFinal_FinalInspection_PercentCompleteGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvFinalAssemblyFinal_DovetailReceive_TotalQtyStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  procedure GetDeptRanges;
    procedure gvMillingNewBeamSaw_Yellow_Hours_RemainingGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvMillingNewBeamSaw_Yellow_PercentCompleteGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvMillingNewOrdersStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMillingNewConstruction_TypeStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMillingNewConstruction_TypeGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvMillingNewBeamSaw_Yellow_Hours_RemainingStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMillingNewBeamSaw_Grey_Hours_Remaining2StylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMillingNewBeamsaw_Shelves_Hours_RemainingStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMillingNewEdgeband_Yellow_Hours_RemainingStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMillingNewEdgeband_Grey_Hours_RemainingStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMillingNewEdgeband_Shelves_Hours_RemainingStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMillingNewPoint_Yellow_Hours_RemainingStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMillingNewPoint_Grey_Hours_RemainingStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMillingNewPoint_Fluting_Hours_RemainingStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMillingNewDowelDado_Yellow_Hours_RemainingStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMillingNewDowelDado_Grey_Hours_RemainingStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMillingNewCutoff_Brown_Hours_RemainingStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMillingNewCutoff_Grey_Hours_RemainingStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMillingNewCutoff_Green_Hours_RemainingStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMillingNewCutoff_TK_Hours_RemainingStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMillingNewMisc_Stacking_Hours_RemainingStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvNailingNail_ProductNail_TotalQtyGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvFinishingQuantitiesMouseDown(Sender: TObject;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure gvFinishingQuantitiesCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure gvMillingNewCommittedDeliveryDateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure askReferenceTable1Click(Sender: TObject);
    procedure CalendarModule1Click(Sender: TObject);
    procedure gvWorkloadReport2DataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure gvWorkloadReport2OrdersStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvWorkloadReport2CustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnTaskScheduleClick(Sender: TObject);
    procedure btnStep1Click(Sender: TObject);
    procedure ExpandViewGroups(AView: TcxGridTableView; ALevel: Integer);
    procedure gvWorkloadReport2PercentCompleteGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure PCTResetGrid1Click(Sender: TObject);
    procedure gvMasterScheduleEng_Total_PercentCompleteGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvMasterScheduleOrdersStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMasterScheduleConstruction_TypeStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMasterScheduleCommitted_Delivery_DateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure MasterScheduleCaptions1Click(Sender: TObject);
    procedure gvMasterScheduleDblClick(Sender: TObject);
    procedure gvMasterScheduleCommitted_Delivery_DateGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvMasterScheduleEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure gvMasterScheduleEng_Total_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMasterScheduleFFA_Total_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMasterScheduleMIY_Total_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMasterScheduleMOL_Total_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMasterScheduleCUS_Total_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMasterScheduleDRS_Total_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMasterScheduleNAL_Total_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMasterScheduleDRF_Total_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMasterScheduleMLF_Total_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMasterScheduleCBF_Total_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMasterScheduleMIG_Total_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMasterScheduleFAS_Total_PercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMasterScheduleCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure gvMasterScheduleCustomDrawGroupCell(
      Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
    procedure gvMasterScheduleMfg_StartGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvShopWorkLoadPercentCompleteGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvShopWorkLoadColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvShopWorkLoadCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure gvShopWorkLoadEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvShopWorkLoadDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure gvShopWorkLoadOrdersStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvShopWorkLoadPercentCompletePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure gvLoadJobsWood_Type_FinalStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMasterScheduleWood_Type_FinalStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure ManufacturingLateTaskReport1Click(Sender: TObject);
    procedure ManufacturingPartsQtyReport1Click(Sender: TObject);
    procedure btnCalcShopHoursClick(Sender: TObject);
    procedure SaveGridCaptions;
    procedure gvShopWorkLoadProductivityPercentGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure btnProductivityTableClick(Sender: TObject);
    procedure ManufacturingTasksQtyReport1Click(Sender: TObject);
    procedure ManufacturingPartsQtyReportEstimates1Click(Sender: TObject);
    procedure ManufacturingTasksQtyReportEstimates1Click(Sender: TObject);
    procedure PartsReference1Click(Sender: TObject);
    procedure BridgeReference1Click(Sender: TObject);
    procedure FinishesReference1Click(Sender: TObject);
    procedure gvLoadJobsMTOStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
    procedure gvMasterScheduleMTOStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMasterScheduleCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure EmployeePTO1Click(Sender: TObject);
    procedure ShopStaffing1Click(Sender: TObject);
    procedure tvFinalAssemblyDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure tvFinalAssemblyCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvFinalAssemblyOrdersStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvFinalAssemblyPercentCompleteGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvFinalAssemblyCommitted_Delivery_DateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMfgEngineeringMTOStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvMfgEngineeringCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure ViewOpenItemsClick(Sender: TObject);
    procedure WorkCalendarReportClick(Sender: TObject);
    procedure gvCustomFinishesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvCustomFinishesDblClick(Sender: TObject);
    procedure gvLoadJobsJobSiteClosedStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvLoadJobsMfgStartvsDoorDelStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure PCTRefreshButton1Click(Sender: TObject);
    procedure gvWorkorderswobinnumStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure GetMTOItems1Click(Sender: TObject);
    procedure gvMfgEngineeringMfgProcessedStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvLoadJobsMfgProcessedStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure YellowList1Click(Sender: TObject);
    procedure GreyList1Click(Sender: TObject);
    procedure gvLoadJobsMillingRatioStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure MfgRatio1Click(Sender: TObject);
    procedure DepartmentBaselineVariance1Click(Sender: TObject);
    procedure gvLoadJobsMillingRatioStylesGetFooterStyleEx(
      Sender: TcxGridTableView; ARow: TcxCustomGridRow; AColumn: TcxGridColumn;
      AFooterGroupLevel: Integer; var AStyle: TcxStyle);
    procedure gvLoadJobsFaceFrameRatioStylesGetFooterStyleEx(
      Sender: TcxGridTableView; ARow: TcxCustomGridRow; AColumn: TcxGridColumn;
      AFooterGroupLevel: Integer; var AStyle: TcxStyle);
    procedure gvLoadJobsNailingRatioStylesGetFooterStyleEx(
      Sender: TcxGridTableView; ARow: TcxCustomGridRow; AColumn: TcxGridColumn;
      AFooterGroupLevel: Integer; var AStyle: TcxStyle);
    procedure gvLoadJobsSandingRatioStylesGetFooterStyleEx(
      Sender: TcxGridTableView; ARow: TcxCustomGridRow; AColumn: TcxGridColumn;
      AFooterGroupLevel: Integer; var AStyle: TcxStyle);
    procedure gvLoadJobsDoorsRatioStylesGetFooterStyleEx(
      Sender: TcxGridTableView; ARow: TcxCustomGridRow; AColumn: TcxGridColumn;
      AFooterGroupLevel: Integer; var AStyle: TcxStyle);
    procedure gvLoadJobsCustomRatioStylesGetFooterStyleEx(
      Sender: TcxGridTableView; ARow: TcxCustomGridRow; AColumn: TcxGridColumn;
      AFooterGroupLevel: Integer; var AStyle: TcxStyle);
    procedure gvLoadJobsFinishingRatioStylesGetFooterStyleEx(
      Sender: TcxGridTableView; ARow: TcxCustomGridRow; AColumn: TcxGridColumn;
      AFooterGroupLevel: Integer; var AStyle: TcxStyle);
    procedure gvLoadJobsFinalRatioStylesGetFooterStyleEx(
      Sender: TcxGridTableView; ARow: TcxCustomGridRow; AColumn: TcxGridColumn;
      AFooterGroupLevel: Integer; var AStyle: TcxStyle);
    procedure gvLoadJobsStorageRatioStylesGetFooterStyleEx(
      Sender: TcxGridTableView; ARow: TcxCustomGridRow; AColumn: TcxGridColumn;
      AFooterGroupLevel: Integer; var AStyle: TcxStyle);
    procedure gvLoadJobsMillingRatioStylesGetGroupSummaryStyle(
      Sender: TcxGridTableView; ARow: TcxGridGroupRow; AColumn: TcxGridColumn;
      ASummaryItem: TcxDataSummaryItem; var AStyle: TcxStyle);
    procedure gvLoadJobsFaceFrameRatioStylesGetGroupSummaryStyle(
      Sender: TcxGridTableView; ARow: TcxGridGroupRow; AColumn: TcxGridColumn;
      ASummaryItem: TcxDataSummaryItem; var AStyle: TcxStyle);
    procedure gvLoadJobsNailingRatioStylesGetGroupSummaryStyle(
      Sender: TcxGridTableView; ARow: TcxGridGroupRow; AColumn: TcxGridColumn;
      ASummaryItem: TcxDataSummaryItem; var AStyle: TcxStyle);
    procedure gvLoadJobsSandingRatioStylesGetGroupSummaryStyle(
      Sender: TcxGridTableView; ARow: TcxGridGroupRow; AColumn: TcxGridColumn;
      ASummaryItem: TcxDataSummaryItem; var AStyle: TcxStyle);
    procedure gvLoadJobsDoorsRatioStylesGetGroupSummaryStyle(
      Sender: TcxGridTableView; ARow: TcxGridGroupRow; AColumn: TcxGridColumn;
      ASummaryItem: TcxDataSummaryItem; var AStyle: TcxStyle);
    procedure gvLoadJobsCustomRatioStylesGetGroupSummaryStyle(
      Sender: TcxGridTableView; ARow: TcxGridGroupRow; AColumn: TcxGridColumn;
      ASummaryItem: TcxDataSummaryItem; var AStyle: TcxStyle);
    procedure gvLoadJobsFinishingRatioStylesGetGroupSummaryStyle(
      Sender: TcxGridTableView; ARow: TcxGridGroupRow; AColumn: TcxGridColumn;
      ASummaryItem: TcxDataSummaryItem; var AStyle: TcxStyle);
    procedure gvLoadJobsFinalRatioStylesGetGroupSummaryStyle(
      Sender: TcxGridTableView; ARow: TcxGridGroupRow; AColumn: TcxGridColumn;
      ASummaryItem: TcxDataSummaryItem; var AStyle: TcxStyle);
    procedure gvLoadJobsStorageRatioStylesGetGroupSummaryStyle(
      Sender: TcxGridTableView; ARow: TcxGridGroupRow; AColumn: TcxGridColumn;
      ASummaryItem: TcxDataSummaryItem; var AStyle: TcxStyle);
    procedure WorkloadCompleteReport1Click(Sender: TObject);
    procedure btnBalanceClick(Sender: TObject);
    procedure AddWorkOrderJobs1Click(Sender: TObject);
    procedure btnWOandSamplesClick(Sender: TObject);
    procedure btnJobsOnlyClick(Sender: TObject);
    procedure btnWOScheduleClick(Sender: TObject);
    procedure MFGProductivityGraph1Click(Sender: TObject);
    procedure btnRevenueClick(Sender: TObject);
    procedure ManufacturingAverageLateTaskReport1Click(Sender: TObject);
    procedure MFGLoadedvsCompletedTaskHours1Click(Sender: TObject);
    procedure EstimateHelper1Click(Sender: TObject);
    procedure AddMockUpJobs1Click(Sender: TObject);
    procedure MFGLoadedLFvsShippedLF1Click(Sender: TObject);
    procedure CabinetStorageReport1Click(Sender: TObject);
    procedure BalanceLoadJobsReport1Click(Sender: TObject);
    procedure gvWorkloadReport2Committed_Delivery_DateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure ManufacturingCalendarReport1Click(Sender: TObject);
    procedure cbWorkordersPropertiesChange(Sender: TObject);

  private
    { Private declarations }
    HitColumn: Integer;
    StartTime: TDateTime;
    TotalTime: Integer;
    sLoadJobID, sLoadConst, sStage: string;
    bIsLoadOldForm: boolean;
    TopRow, FocusedRow : integer;
    View : TcxGridTableView;
    DataController: TCxGridDataController;
    function GetCaption(const aCaption: integer): String;
    function ShortDateFormat(aDate: String): String;
    procedure UpdateMasterScheduleHeadings(const aView: TcxGridDBTableView);
    procedure LaunchJobQtyDataEntryForm(const aJobID, aConst: String);
    procedure LaunchPartQtyDataEntryForm(const aJobID: String);
    function GetTaskDepartment(const aID: integer; var aPercent: string): String;
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
    procedure LaunchReports(const sFile: string); overload;
    procedure LaunchReports(const sFile, sExtra: string); overload;
    procedure GetDoorOrderDate;
    procedure GetTodaysCommittedDelvDate;
    procedure LoadMfgRatios;
    procedure GetRevenue;
  public
    { Public declarations }
      bTomorrow, bWOTomorrow : Boolean;
      sJobID, sColumn, sDepartment, sTask, sStart, sEnd, sToday, sTomorrow, sLate, sHours, sTomHours, sDept, sCabinetMaskStart, sCabinetMaskEnd, sCabinetMaskLate, sDDPGlazingStart, sDDPGlazingEnd, sDDPGlazingLate, sMoldingsGlazingStart, sMoldingsGlazingEnd ,sMoldingsGlazingLate : String;
      sCuttingStart, sCuttingEnd, sCuttingLate, sKittingStart, sKittingEnd, sKittingLate, sAssemblyStart, sAssemblyEnd, sAssemblyLate, sBeadedOpeningsStart, sBeadedOpeningsEnd, sBeadedOpeningsLate, sCustomItemsStart, sCustomItemsEnd, sCustomItemsLate,
      sShapeSandStart, sShapeSandEnd, sShapeSandLate, sCutGlueStart, sCutGlueEnd, sCutGlueLate, sShakerPanelsStart, sShakerPanelsEnd, sShakerPanelsLate, sFlutesStart, sFlutesEnd, sFlutesLate, sCorbelsStart, sCorbelsEnd, sCorbelsLate, sCustomStart, sCustomEnd, sCustomLate : String;
      sSheetGoodsStart, sSheetGoodsEnd, sSheetGoodsLate, sNailersStart, sNailersEnd, sNailersLate, sDrawerCuttingStart, sDrawerCuttingEnd, sDrawerCuttingLate, sDrawerDadoStart, sDrawerDadoEnd, sDrawerDadoLate, sEdgeBandingStart, sEdgeBandingEnd, sEdgeBandingLate : String;
      sStackingStart, sStackingEnd, sStackingLate, sCustomNailingStart, sCustomNailingEnd, sCustomNailingLate, sProductionNailingStart, sProductionNailingEnd, sProductionNailingLate, sSandingStart, sSandingEnd, sSandingLate, sPanelEndsStart, sPanelEndsEnd, sPanelEndsLate : String;
      sDoorReceivingStart, sDoorReceivingEnd, sDoorReceivingLate, sDoorBoringStart, sDoorBoringEnd, sDoorBoringLate, sDoorSandingStart, sDoorSandingEnd, sDoorSandingLate, sCutGluePanelsStart, sCutGluePanelsEnd, sCutGluePanelsLate, sAssembleDetailStart, sAssembleDetailEnd, sAssembleDetailLate : String;
      sDrawerBoxStart, sDrawerBoxEnd, sDrawerBoxLate, sDrawerFaceStart, sDrawerFaceEnd, sDrawerFaceLate, sDrawerInstallStart, sDrawerInstallEnd, sDrawerInstallLate, sPullOutInstallStart, sPullOutInstallEnd, sPullOutInstallLate, sSpiceRacksStart, sSpiceRacksEnd, sSpiceRacksLate,
      sDoorInstallStart, sDoorInstallEnd, sDoorInstallLate, sSpecialHardwareStart, sSpecialHardwareEnd, sSpecialHardwareLate, sKnobsDrillingStart, sKnobsDrillingEnd, sKnobsDrillingLate, sLazyInstallStart, sLazyInstallEnd, sLazyInstallLate, sTrashInstallStart, sTrashInstallEnd, sTrashInstallLate, sTiltoutsStart, sTiltoutsEnd, sTiltoutsLate : String;
      sCabinetsLFStart, sCabinetsLFEnd, sCabinetsLFLate, sGlazedLFStart, sGlazedLFEnd, sGlazedLFLate, sFinishDoorsStart, sFinishDoorsEnd, sFinishDoorsLate, sFinishFacesStart, sFinishFacesEnd, sFinishFacesLate, sFinishShelvesStart, sFinishShelvesEnd, sFinishShelvesLate, sSmallTopsStart, sSmallTopsEnd, sSmallTopsLate,
      sLargeTopsStart, sLargeTopsEnd, sLargeTopsLate, sFinishMoldingsStart, sFinishMoldingsEnd, sFinishMoldingsLate, sGatheredStart, sGatheredEnd, sGatheredLate, sDDPTowlineStart, sDDPTowlineEnd, sDDPTowlineLate, sDDPCleanStart, sDDPCleanEnd, sDDPCleanLate : String;
      sCabinetTowlineStart, sCabinetTowlineEnd, sCabinetTowlineLate, sCabinetGlazingStart, sCabinetGlazingEnd, sCabinetGlazingLate, sCabinetQAStart, sCabinetQAEnd, sCabinetQALate, sFinalInspectionStart, sFinalInspectionEnd, sFinalInspectionLate : String;
      sDoorOrderStart, sDoorOrderEnd, sDoorOrderLate, sJobPrepStart, sJobPrepEnd, sJobPrepLate, sRedEngStart, sRedEngEnd, sRedEngLate, sBBGEngStart, sBBGEngEnd, sBBGEngLate, sGrayEngStart, sGrayEngEnd, sGrayEngLate, sCheckOptimizationStart, sCheckOptimizationEnd, sCheckOptimizationLate, sJobReviewStart, sJobReviewEnd, sJobReviewLate : string;
      sPulloutShelvesStart, sPulloutShelvesEnd, sPulloutShelvesLate, sFinishMoldingsGlazingStart, sFinishMoldingsGlazingEnd, sFinishMoldingsGlazingLate, sFinishMoldingsQAStart, sFinishMoldingsQAEnd, sFinishMoldingsQALate : string;
      sFinishSender, sNailCompleteStart, sNailCompleteEnd, sNailCompleteLate, sCheckReport, sFramelessMillingStart, sFramelessMillingEnd, sFramelessMillingLate, sOrderDoors, sOrderDoorsTom, sDoorsToday, sDoorsTom,
      sEuroBoxStart, sEuroBoxEnd, sEuroBoxLate, sJobNum, sPart, sJobNumFull, sMoldingsStart, sMoldingsLate, sMoldingsEnd, sTodayDoors, sTomDoors, sContractor, sJob, sGridKey,
      sDoveReceivingStart, sDoveReceivingEnd, sDoveReceivingLate, sJobPrepToday, sJobEngToday, sJobEngTom, sGrayEngToday, sBBGEngToday, sRedEngToday, sJobCheckToday, sJobReviewToday, sJobPrepTom, sGrayEngTom, sBBGEngTom, sRedEngTom, sJobCheckTom, sJobReviewTom,
      swoFinishToday, swoMfgToday, swoEngToday, swoFinishTom, swoMfgTom, swoEngTom, swoCompleteToday, swoCompleteTom, sWoNum, swoViewToday, swoViewTom, sTaskDate, sType, sWOToday, sWOTomorrow, sBSToday, sBSTomorrow : string;
      iDays, iDays2, iJobPrep : Integer;
      sWorkHours, sTomWorkHours, sServices: String;
      sReady, sDelivery, sInstall, sAllow, sRequestID, sEquipID, sGrid, sAccess, sDeptStart, sLaborID, sWorkcell, sConst, sHoursEnd, sTomHoursEnd, sThreeDaysOut, sMfgEnd, sMfgEnd2, sMfgEnd3 : String;
      sThreeDays, sTodayHrs, sTomHrs, sTaskID, sTaskCode, sDeliveryStatus : String;
      bLoadAllRecords : boolean;
      vJobCount : Variant;
      YearBeginning, YearEnding: TDateTime;
      function VarNullToString(varValue: Variant):String;
      function VarNullToZero(varValue: Variant):String;
      procedure GetTodaysHours;
      procedure GetTomsHours;
  end;

const
  // grouping constants
  cGroupByWeek    = 1;
  cGroupByMonth   = 2;
  cGroupByQuarter = 4;
  cGroupByYear    = 3;

var
  frmMfgQuantities: TfrmMfgQuantities;
  bMfgQuantities, bFinishQuantities, bLoadJobs, bEngineering, bMilling, bFaceFrame, bNailing, bDoors, bCustom, bFinishMain,
  bFinishMaterials, bFinalAssembly, bMolding, bWorkorders, bNewDeptSched, bNewMasterSched, bToggleSQLDown : boolean;

  LOCAL_APP_FOLDER:   String;
  SHARED_APP_FOLDER:  String;
  SHARED_ROOT_FOLDER: String;

implementation

uses
  udmMfgQuantities, uGridOperations, ufrmMfgQuantitiesForm, ufrmLaborRates,
  udmDoorOrderReport, ufrmTaskRanges, pctUserClass, uGasBinder, ufrmCalendar,
  ufrmMfgChangeLogQuantities, ufrmShippedReport, udmShippedReport, ufrmProgress,
  udmGASBinder, ufrmEditTaskQty, uGridComparisons, ufrmWoMfg, ufrmEmployeePerformance2,
  ufrmManufQuantitiesForm, ufrmLoadJobsForm, ufrmScoreForm, ufrmSuggestionsReport,
  ufrmFaceFrameFormNEW, udmManufQuantities, ufrmAbout, ufrmGreyList,
  ufrmCheckSumReport, ufrmDateRange, ufrmDoorOrderReport, udmCalendar,
  udmMfgChangeLogQuantities, udmEmployeeTraining, ufrmEmployeeTraining,
  ufrmCompanyErrors, cxGridExportLink, ufrmDoorOrderingFinish, ufrmTrainingMain,
  ufrmJobComplete, ufrmEmployeeTrainingSkill, ufrmMTOGetItems,
  ufrmManufRef, ufrmMaintForm, udmMaintenance, ufrmMaintRequestHistory, ufrmMaintenance,
  ufrmMfgScorecard, ufrmRequestReport, ufrmFinishRef, ufrmJobSearch, ufrmWorkorderScorecard,
  ufrmWorkload, ufrmWorkload2, ufrmManufMasterSchedule, ufrmYellowList,
  ufrmPartsQtyDataEntry, ufrmTaskDepartment, ufrmPartsTasksBridge, ufrmParts,
  ufrmMTODetails, ufrmEmployeePTO, ufrmShopStaffing, ufrmEmployeeFollowUpLog, ufrmOpenTasks,
  ufrmWorkCalendarReport, uAssocExec, uExecuteApp, ufrmCustomFinishProcess,
  ufrmWorkload3, ufrmMfgRatios, ufrmManufacturingForecast, ufrmWorkOrderJobs,
  ufrmMfgLoadChecker, ufrmEstimateHelper, ufrmMockUpJobs, ufrmLateChanges;

{$R *.dfm}


procedure TfrmMfgQuantities.GroupThisColumnByWeek1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(cxGrid1Level1.GridView);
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

procedure TfrmMfgQuantities.GroupThisColumnByMonth1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(cxGrid1Level1.GridView);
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

procedure TfrmMfgQuantities.GroupThisColumnByYear1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(cxGrid1Level1.GridView);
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

procedure TfrmMfgQuantities.GreyList1Click(Sender: TObject);
var
  frmGreyList: TfrmGreyList;
begin
  inherited;
  frmGreyList := TfrmGreyList.Create(Self);
  try
    frmGreyList.ShowModal;
  finally
    frmGreyList.Release;
  end;
end;

procedure TfrmMfgQuantities.GroupByQuarter1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(cxGrid1Level1.GridView);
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

procedure TfrmMfgQuantities.GroupThisColumnByDay1Click(Sender: TObject);
var
  I: Integer;
  CurrentView: TcxGridDBTableView;
  ABmp: TBitMap;
begin
  inherited;
  CurrentView:= TcxGridDBTableView(cxGrid1Level1.GridView);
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

function TfrmMfgQuantities.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

function TfrmMfgQuantities.VarNullToZero(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := '0'
  else
    Result := varValue;
end;

procedure TfrmMfgQuantities.ViewOpenItemsClick(Sender: TObject);
var iRecordID : Integer;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  try
    if frmOpenTasks = nil then
    begin
      Application.CreateForm(TfrmOpenTasks, frmOpenTasks);
      iRecordID := gvMasterSchedule.Controller.SelectedRecords[0].RecordIndex;
      frmOpenTasks.sJobID    := gvMasterSchedule.DataController.GetValue(iRecordID, gvMasterScheduleID.Index);
      frmOpenTasks.Showmodal;
    end
  finally
       FreeAndNil(frmOpenTasks);
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmMfgQuantities.WorkCalendarReportClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
  if frmWorkCalendarReport = nil then Application.CreateForm(TfrmWorkCalendarReport, frmWorkCalendarReport);
    with frmWorkCalendarReport do begin
      frmWorkCalendarReport.Show;
      end;
    finally
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmMfgQuantities.WorkloadCompleteReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmMfgWorkloadCompleteReport.exe');
end;

procedure TfrmMfgQuantities.WorkorderScorecard1Click(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmMfgScorecard, frmMfgScorecard);
  frmMfgScorecard.Show;
end;

procedure TfrmMfgQuantities.YellowList1Click(Sender: TObject);
var
  frmYellowList: TfrmYellowList;
begin
  inherited;
  frmYellowList := TfrmYellowList.Create(Self);
  try
    frmYellowList.ShowModal;
  finally
    frmYellowList.Release;
  end;
end;

procedure TfrmMfgQuantities.CheckSumReport;
begin
  with dmManufQuantities.qrySearch do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add(' FROM CheckSUM_Manuf_View ');
    Open;
    sCheckReport := VarNullToZero(dmManufQuantities.qrySearch.RecordCount);
  end;

  //Update Check Sum Results (Complete with Remaining Qty)
  with dmManufQuantities.qrySearch do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * FROM Manuf_Task_Quantities WHERE ((RemainingQty <> 0) AND (PercentComplete = 1) AND (OldValue IS NULL)) OR (RemainingQty < 0) and OLDValue IS NULL ');
    Open;
    sCheckReport := FloatToStr(StrToFloat(sCheckReport) + StrToFloat(VarNullToZero(dmManufQuantities.qrySearch.RecordCount)));
  end;

  with dmManufQuantities.qrySearch do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT JobID, JobNum, Part, Mfg_Start, Manuf_Reference_Labor.Department, Task_Group, Manuf_Task_Quantities.Wood_Type, ');
    Sql.Add('Manuf_Task_Quantities.Finish_Type, Finish_Color, TotalQty, RemainingQty, CompletedQty, PercentComplete ');
    Sql.Add('FROM Manuf_Task_Quantities INNER JOIN pcjobdata on JobID=ID INNER JOIN Manuf_Reference_Labor ON Task_ID=LaborID  ');
    Sql.Add('WHERE PercentComplete < 0 OR PercentComplete > 1 ');
    Open;
    sCheckReport := FloatToStr(StrToFloat(sCheckReport) + StrToFloat(VarNullToZero(dmManufQuantities.qrySearch.RecordCount)));
  end;

  //DOOR RECEIVED VS DOOR TOTAL
  with dmManufQuantities.qrySearch do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * FROM Mfg_Finishing_Quantities WHERE ((DoorReceiving_TotalQty < DoorReceiving_Completed) AND (DoorReceiving_PercentComplete = 1))');
    Open;
    sCheckReport := FloatToStr(StrToFloat(sCheckReport) + StrToFloat(VarNullToZero(dmManufQuantities.qrySearch.RecordCount)));
  end;
    lblCheckReport.Caption := sCheckReport;
end;

procedure TfrmMfgQuantities.AddMockUpJobs1Click(Sender: TObject);
var
  frmMockUpJobs : TfrmMockUpJobs;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmMockUpJobs := TfrmMockUpJobs.Create(Self);
  try
    frmMockUpJobs.UserID := gasBinder.UserID;
    frmMockUpJobs.ShowModal;
  finally
    frmMockUpJobs.Release;
  end;
  PCTRefreshButton1.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmMfgQuantities.AddWorkOrderJobs1Click(Sender: TObject);
var
  frmWorkOrderJobs : TfrmWorkOrderJobs;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmWorkOrderJobs := TfrmWorkOrderJobs.Create(Self);
  try
    frmWorkOrderJobs.UserID := gasBinder.UserID;
    frmWorkOrderJobs.ShowModal;
  finally
    frmWorkOrderJobs.Release;
  end;
  PCTRefreshButton1.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmMfgQuantities.askHoursReport1Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  try
    if frmEmployeeTraining = nil then
    begin
      Application.CreateForm(TfrmEmployeeTraining, frmEmployeeTraining);
      frmEmployeeTraining.Show;
    end
  finally
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmMfgQuantities.askReferenceTable1Click(Sender: TObject);
begin
  inherited;

  if pctuser.Seclvl <> 111 then exit;

  Screen.Cursor := crSQLWait;
  try
    if frmLaborRates = nil then
    begin
      Application.CreateForm(TfrmLaborRates, frmLaborRates);
      frmLaborRates.ShowModal;
    end;
  finally
    FreeAndNil(frmLaborRates);
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmMfgQuantities.BalanceLoadJobsReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmBalanceLoadJobs.exe');
end;

procedure TfrmMfgQuantities.BridgeReference1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmPartsTasksBridge.exe');
end;

procedure TfrmMfgQuantities.btnCalendarClick(Sender: TObject);
begin
  inherited;
  Screen.cursor := crSQLWait;
  try
  if frmCalendar = nil then
   Application.CreateForm(TdmCalendar, dmCalendar);
   Application.CreateForm(TfrmCalendar, frmCalendar);
   frmCalendar.ShowModal;
  finally
    FreeAndNil(frmCalendar);
  end;
  Screen.cursor := crDefault;
end;

procedure TfrmMfgQuantities.btnExportClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, cxGrid1, False, True, True, 'xls');
  end;
end;

procedure TfrmMfgQuantities.btnProductivityTableClick(Sender: TObject);
var
  frmTaskDepartment: TfrmTaskDepartment;
begin
  inherited;
  frmTaskDepartment := TfrmTaskDepartment.Create(Self);
  try
    frmTaskDepartment.ShowModal;
  finally
    frmTaskDepartment.Release;
  end;
end;

procedure TfrmMfgQuantities.btnRevenueClick(Sender: TObject);
//var
//  frmMfgLoadChecker: TfrmMfgLoadChecker;
begin
  inherited;
    if frmMfgLoadChecker = nil then frmMfgLoadChecker := TfrmMfgLoadChecker.Create(Application);
//  try
    frmMfgLoadChecker.LatestSiteReadyDate := qryRevenue.FieldByName('CalcSiteReadyDate').AsDateTime;
    frmMfgLoadChecker.MfgStartDate := qryRevenue.FieldByName('StartDate').AsDateTime;
    frmMfgLoadChecker.Show;
//  finally
//    frmMfgLoadChecker.Release;
//  end;
end;

procedure TfrmMfgQuantities.btnToggleDataSetsClick(Sender: TObject);
begin
  inherited;
  if bLoadAllRecords = False then
    bLoadAllRecords := True
  else
    bLoadAllRecords := False;

  btnToggleDataSets.Down := bLoadAllRecords;
  cxTabControl1Change(Self);
end;

procedure TfrmMfgQuantities.btnBalanceClick(Sender: TObject);
begin
  inherited;
  if frmManufacturingForecast = nil then frmManufacturingForecast := TfrmManufacturingForecast.Create(Application);
  frmManufacturingForecast.Show;
end;

procedure TfrmMfgQuantities.btnCalcShopHoursClick(Sender: TObject);
var
  iRecordID : integer;
  sMfgStart : String;
begin
  inherited;

  if gvLoadJobs.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := gvLoadJobs.Controller.SelectedRecords[0].RecordIndex;
  sMfgStart := gvLoadJobs.DataController.GetValue(iRecordID, gvLoadJobsMfg_Start.Index);

//  sMessage := 'Do you want to re-calculate shop hours for '''+sMfgStart+'''? ';

if (MessageDlg('Do you want to re-calculate shop hours for '''+sMfgStart+'''?', mtWarning, [mbOK, mbCancel], 0) in [mrOk]) then


//  if (MessageDlg('Do you want to re-calculate shop hours for '''+sMfgStart+'''?', mtWarning, [mbOK, mbCancel], 0) = [mrOk]) then
  begin
    spUpdateShopHours.Close;
    spUpdateShopHours.Parameters.ParamByName('@MfgStart').Value := sMfgStart;
    spUpdateShopHours.ExecProc;
    PCTRefreshButton1.Click;
    ShowMessage('Update Completed');
  end
  else abort;

end;

procedure TfrmMfgQuantities.SaveGridCaptions;
var
  I : integer;
begin
  inherited;

  //save column caption names in alternate caption to be called back in btnToggleSQL
  for I := 0 to TcxGridDBTableView(cxGrid1Level1.GridView).columncount - 1 do begin
      TcxGridDBTableView(cxGrid1Level1.GridView).Columns[I].AlternateCaption :=  TcxGridDBTableView(cxGrid1Level1.GridView).Columns[I].Caption;
    end;
end;

procedure TfrmMfgQuantities.btnTaskRangesClick(Sender: TObject);
begin
  inherited;
  Screen.cursor := crSQLWait;
  try
  if frmWorkload = nil then
   Application.CreateForm(TfrmWorkload, frmWorkload);
   frmWorkload.Show;
  finally
//    FreeAndNil(frmWorkload);
  end;
  Screen.cursor := crDefault;
end;

procedure TfrmMfgQuantities.btnUpdateJobScheduleClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;

  if cxTabControl1.TabIndex = 2 then
  begin
    spUpdateDaysBetweenStart.ExecProc;

    PCTRefreshButton1.Click;
    PCTExpandAll1.Click;
  end;

  Screen.Cursor := crDefault;
end;

procedure TfrmMfgQuantities.btnViewTomorrowScheduleClick(Sender: TObject);
begin
  inherited;
  if not bTomorrow then
  begin
      btnViewTomorrowSchedule.Down := True;
      bTomorrow := True;
      lblSchedule.Caption := 'Tomorrow''s Schedule: ';
      lblDate.Caption := sTomorrow;
      lblHours.Caption:= sTomWorkHours;
  end
  else
  begin
      btnViewTomorrowSchedule.Down := False;
      bTomorrow := False;
      lblSchedule.Caption := 'Today''s Schedule: ';
      lblDate.Caption := sToday;
      lblHours.Caption:= sWorkHours;
  end;
  cxTabControl1Change(Self);
end;

procedure TfrmMfgQuantities.btnWOandSamplesClick(Sender: TObject);
var
  AItemList1, AItemList2: TcxFilterCriteriaItemList;
begin
  inherited;
  if btnWOandSamples.Caption = 'WO Only' then
  begin
    with gvMasterSchedule.DataController.Filter do
    begin
      Clear;
      if bLoadAllRecords = False then
      begin
        Root.Clear;
        AItemList1 := Root.AddItemList(fboAND);
        AItemList1.AddItem(gvMasterScheduleClosed_by_Mfg,foEqual, NULL, 'NULL');
        AItemList2 := AItemList1.AddItemList(fboOR);
        AItemList2.AddItem(gvMasterScheduleConstruction_Type,foEqual,'WorkOrder','Work Order');
        Active := True;
      end;
    end;
    gvMasterSchedule.DataController.Groups.FullExpand;
    btnWOandSamples.Caption := 'All Jobs';
  end
  else
  begin
    gvMasterSchedule.DataController.Filter.Root.Clear;
    btnWOandSamples.Caption := 'WO Only';
    PCTResetGrid1.Click;
  end;
end;

procedure TfrmMfgQuantities.btnWOScheduleClick(Sender: TObject);
var
  frmWorkload3 : TfrmWorkload3;
begin
  inherited;
  Screen.cursor := crSQLWait;
  frmWorkload3 := TfrmWorkload3.Create(Self);
  try
    frmWorkload3.sDept := 'WorkOrder';
    frmWorkLoad3.bTomorrow := Self.bTomorrow;
    frmWorkload3.Show;
  finally
  end;
  Screen.cursor := crDefault;
end;

procedure TfrmMfgQuantities.CabinetStorageReport1Click(Sender: TObject);
begin
  inherited;
  inherited;
  LaunchReports('gmCabinetStorageReport.exe');
end;

procedure TfrmMfgQuantities.CalendarModule1Click(Sender: TObject);
begin
  inherited;
  Screen.cursor := crSQLWait;
  Application.ProcessMessages;
  try
    if frmCalendar = nil then
      Application.CreateForm(TfrmCalendar, frmCalendar);

    frmCalendar.ShowModal;
  finally
//    FreeAndNil(frmCalendar);

    spUpdateDaysBetweenStart.ExecProc;
    GetDoorOrderdate;
    GetRevenue;
    GetTodaysCommittedDelvDate;
  end;
  Screen.cursor := crDefault;
end;

procedure TfrmMfgQuantities.cbTaskDatePropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  sTaskDate := DisplayValue;
end;

procedure TfrmMfgQuantities.cbWorkordersPropertiesChange(Sender: TObject);
var
  fci : TcxFilterCriteriaItemList;
begin
  inherited;
  if cbWorkorders.ItemIndex = 0 then
  begin
    gvWorkordersMissingDept.Visible := False;
    gvWorkordersMissingProcess.Visible := False;
    with gvWorkorders.DataController.Filter do
    begin
      Clear;
      fci := Root.AddItemList(fboOR);
      fci.AddItem(gvWorkordersCompleteDate, foLike, '', 'Blank');
      fci.AddItem(gvWorkordersHighlight_PL, foLike, True, 'True');
      Active := True;
    end;
  end
  else
  begin
    gvWorkordersMissingDept.Visible := True;
    gvWorkordersMissingProcess.Visible := True;
    with gvWorkorders.DataController.Filter do
    begin
      Clear;
      fci := Root.AddItemList(fboAND);
      fci.AddItem(gvWorkordersMissingDept, foEqual, NULL, 'Blank');
      fci.AddItem(gvWorkordersMissingProcess, foEqual, NULL, 'Blank');
      fci.AddItem(gvWorkordersComplete, foEqual, 'No', 'No');
      Active := True;
    end;
  end;
  gvWorkorders.DataController.Groups.FullExpand;
  gvWorkorders.Controller.FocusedRowIndex := 0;
end;

procedure TfrmMfgQuantities.ClearHighlights1Click(Sender: TObject);
var
  iRecordID : Integer;
  sql1 : String;
begin
  inherited;

  iRecordID  := gvMainSchedule.Controller.SelectedRecords[0].RecordIndex;
  sJobID     := gvMainSchedule.DataController.GetValue(iRecordID, gvMainScheduleID.Index);

  //UPDATE Job Record to post to Mfg_PlannedShipFlag_Red
  sql1 := 'UPDATE PCJobData SET Mfg_PlannedShipFlag_Yellow = NULL, MFg_PlannedShipFlag_Red = NULL, MFg_PlannedShipFlag_Orange = NULL, Mfg_PlannedShipFlag_Gray = NULL WHERE ID = '''+sJobID+''' ';
  dmMfgQuantities.ADOCommand1.CommandText := sql1;
  dmMfgQuantities.ADOCommand1.Execute;

  with gvMainSchedule.DataController.DataSet do begin
      Close;
      Open;
  end;
  PCTExpandAll1.Click;
end;

procedure TfrmMfgQuantities.ColorCellRedClick(Sender: TObject);
var iRecordID : Integer; sql1 : String;
begin
  inherited;

  iRecordID  := gvMainSchedule.Controller.SelectedRecords[0].RecordIndex;
  sJobID     := gvMainSchedule.DataController.GetValue(iRecordID, gvMainScheduleID.Index);

  //UPDATE Job Record to post to Mfg_PlannedShipFlag_Red
  sql1 := 'UPDATE PCJobData SET Mfg_PlannedShipFlag_Red = 1, Mfg_PlannedShipFlag_Yellow = 0, Mfg_PlannedShipFlag_Orange = 0, Mfg_PlannedShipFlag_Gray = NULL WHERE ID = '''+sJobID+''' ';
  dmMfgQuantities.ADOCommand1.CommandText := sql1;
  dmMfgQuantities.ADOCommand1.Execute;

  with gvMainSchedule.DataController.DataSet do begin
      Close;
      Open;
  end;
  PCTExpandAll1.Click;
end;

procedure TfrmMfgQuantities.ColorCellYellowClick(Sender: TObject);
var iRecordID : Integer; sql1 : String;
begin
  inherited;

  iRecordID  := gvMainSchedule.Controller.SelectedRecords[0].RecordIndex;
  sJobID     := gvMainSchedule.DataController.GetValue(iRecordID, gvMainScheduleID.Index);

  //UPDATE Job Record to post to Mfg_PlannedShipFlag_Red
  sql1 := 'UPDATE PCJobData SET Mfg_PlannedShipFlag_Yellow = 1, Mfg_PlannedShipFlag_Red = 0, Mfg_PlannedShipFlag_Orange = 0, Mfg_PlannedShipFlag_Gray = NULL WHERE ID = '''+sJobID+''' ';
  dmMfgQuantities.ADOCommand1.CommandText := sql1;
  dmMfgQuantities.ADOCommand1.Execute;

  with gvMainSchedule.DataController.DataSet do begin
      Close;
      Open;
  end;
  PCTExpandAll1.Click;
end;

procedure TfrmMfgQuantities.CompletionScorecard1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmShippedReport.exe','SCORECARD');
//  Screen.Cursor := crSQLWait;
//  try
//    if frmShippedReport = nil then
//      Application.CreateForm(TfrmShippedReport, frmShippedReport);
//    with frmShippedReport do
//    begin
//      frmShippedReport.sCaller := 'SCORECARD';
//      frmShippedReport.Show;
//    end;
//  finally
//  end;
//  Screen.Cursor := crDefault;
end;

procedure TfrmMfgQuantities.FindWorkHours;
begin
    //Todays work hours
    with dmMfgQuantities.qrySearch do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT TOP(1)StartRange, EndRange, OrderDoors, MfgWorkHours FROM Calendar WHERE OfficeWorkDays like ''Workday'' AND CalendarDays >= '''+sToday+''' ');
      Open;
      sHours      := VarNullToString(FieldValues['StartRange']);
      sHoursEnd   := VarNullToString(FieldValues['EndRange']);
      sTodayDoors := VarNullToString(FieldValues['OrderDoors']);
      sWorkHours  := VarNullToString(FieldValues['MfgWorkHours']);
    end;

    lblHours.Caption := sWorkHours;
    lblDate.Caption := sToday;
    //Tomorrows work hours
    with dmMfgQuantities.qrySearch do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT TOP(1)StartRange, EndRange, OrderDoors, MfgWorkHours FROM Calendar WHERE OfficeWorkDays like ''Workday'' AND CalendarDays >= '''+sTomorrow+''' ');
      Open;
      sTomHours       := VarNullToString(FieldValues['StartRange']);
      sTomHoursEnd    := VarNullToString(FieldValues['EndRange']);
      sTomDoors       := VarNullToString(FieldValues['OrderDoors']);
      sTomWorkHours   := VarNullToString(FieldValues['MfgWorkHours']);
    end;

    lblSchedule.Caption := 'Today''s Schedule:';
end;

procedure TfrmMfgQuantities.FinishesReference1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmFinishes.exe');
//  Screen.Cursor := crSQLWait;
//  try
//  if frmFinishes = nil then
//    Application.CreateForm(TfrmFinishes, frmFinishes);
//    frmFinishes.ShowModal;
//  finally
//    FreeAndNil(frmFinishes);
//  end;
//  Screen.Cursor := crDefault;
end;

procedure TfrmMfgQuantities.btnStep1Click(Sender: TObject);
begin
  inherited;
  MessageDlg('In Development.'+#13+#10+'Come back soon.', mtWarning, [mbOK], 0);
end;

procedure TfrmMfgQuantities.btnTaskScheduleClick(Sender: TObject);
var
  frmWorkload3 : TfrmWorkload3;
begin
  inherited;
  Screen.cursor := crSQLWait;
  frmWorkload3 := TfrmWorkload3.Create(Self);
  try
    frmWorkload3.sDept := self.sDept;
    frmWorkLoad3.bTomorrow := Self.bTomorrow;
    frmWorkload3.Show;
  finally
  end;
  Screen.cursor := crDefault;
end;

procedure TfrmMfgQuantities.cxTabControl1Change(Sender: TObject);
var
  fci, fci2, scheduleFilter: TcxFilterCriteriaItemList;
  sNum, sTwoDays, sSQL, sSql1, sID, sTotal, sDept1, sFilePath : String;
  sMfgCap, sMfgCap2, sMfgCap3: String;
  I : Integer;
  FTaskDepartmentID : integer;
  FTaskDepartmentPercent : String;
begin
  inherited;

  btnCalcShopHours.Enabled := False;

  Screen.Cursor := crSQLWait;
  lbDeptProductivity.Visible := False;
  Application.ProcessMessages;

  StartGridLoadTime;
  if cxTabControl1.TabIndex = 2 then
  //  cxGrid1.PopupMenu := popChangeSortingFormat
  else
    cxGrid1.PopupMenu := nil;

  dxComponentPrinter1Link1.PrinterPage.Orientation := poLandscape;
  sToday := DateToStr(Now);

  btnJobQtyDataEntry.Visible := (cxTabControl1.TabIndex = 2) or (cxTabControl1.TabIndex = 17);

  FTaskDepartmentID := -1;

  btnRevenue.Visible := cxTabControl1.TabIndex = 2;
  pnlOrderDate.Visible := cxTabControl1.TabIndex = 2;
  pnlCommittedDeliveryDate.Visible := cxTabControl1.TabIndex = 2;

  btnWOandSamples.Visible := False;
  btnJobsOnly.Visible := False;

  cbWorkorders.Visible := False;
  cbWorkorders.Left := 1331;
  gvWorkordersMissingDept.Visible := False;
  gvWorkordersMissingProcess.Visible := False;

  try

    //MFG QUANTITIES
    {$region ' TabIndex 0'}
    if cxTabControl1.TabIndex = 0 then
    begin
//      btnTaskSchedule.Enabled := False;
//      cxGrid1Level1.GridView := gvMfgQuantities;
//      btnToggleDataSets.Enabled := True;
//      pctprint1.dxPrinter.CurrentLink := dxComponentPrinter1Link1;
//      gvMfgQuantities.BeginUpdate;
//      with dmMfgQuantities.qryMfgQuantities do
//      begin  //MAIN QUERY
//        Close;
//        Sql.Clear;
//        Sql.Add('SELECT * ');
//        Sql.Add('FROM Manuf_Job_Quantities_View ');
//        if bLoadAllRecords = False then
//          Sql.Add('WHERE (Mfg_Start >= '''+sToday+''') OR ((Total_LF IS NULL) AND (Shipped IS NULL)) ');
//        Sql.Add('ORDER BY Mfg_Start, Orders ');
//        Open;
//      end;
//      gvMfgQuantities.EndUpdate;
//      gvMfgQuantitiesConstruction_Type.Visible := True;
//      PCTExpandAll1.Click;
//      if bMfgQuantities = False then
//      begin
//        bMfgQuantities := True;
//        SaveGridToRegistry(gvMfgQuantities);
//      end;
    end;
    {$endregion}

    //FINISH QUANTITIES
    {$region 'TabIndex 1'}
    if cxTabControl1.TabIndex = 1 then
    begin
//      btnTaskSchedule.Enabled := False;
//      btnToggleDataSets.Enabled := True;
//      cxGrid1Level1.GridView := gvFinishingQuantities;
//      pctprint1.dxPrinter.CurrentLink := dxComponentPrinter1Link1;
//      gvFinishingQuantities.BeginUpdate;
//      with dmMfgQuantities.qryFinishingQuantities do
//      begin
//        Close;
//        Sql.Clear;
//        Sql.Add('SELECT * FROM MfgFinishQuantitiesView ');
//        if bLoadAllRecords = False then Sql.Add('WHERE Mfg_Start >= '''+sToday+''' ');
//         Sql.Add('ORDER BY Mfg_Start, Orders ');
//         Open;
//      end;
//      gvFinishingQuantities.EndUpdate;
//      PCTExpandAll1.Click;
//      if bFinishQuantities = False then
//      begin
//        bFinishQuantities := True;
//      end;
//      FTaskDepartmentID := 6;
    end;
    {$endregion}

    //LOAD JOBS
    {$region 'TabIndex 2'}
    if cxTabControl1.TabIndex = 2 then
    begin
      btnCalcShopHours.Enabled := True;
      cxGrid1Level1.GridView := gvLoadJobs;
      btnTaskSchedule.Enabled := False;
      btnToggleDataSets.Enabled := True;

      sDepartment := 'Load Jobs';
      dxComponentPrinter1Link1.ReportTitle.Text := sDepartment + ' : ' + sToday;
      pctprint1.dxPrinter.CurrentLink := dxComponentPrinter1Link1;


      gvLoadJobsCommitted_Delivery_Date.Visible := True;
      gvLoadJobsFinishing_Total_Baseline_Total.Visible := False;
      gvLoadJobsSite_Ready_Date.Visible := True;

      gvLoadJobsMfg_Total_Hours.Visible := True;
      gvLoadJobsMfgEng_Baseline_Hours_Total.Visible := True;
      gvLoadJobsMil_Total_Hours.Visible := True;
      gvLoadJobsFF_Total_Hours.Visible := True;
      gvLoadJobsNail_Total_Hours.Visible := True;
      gvLoadJobsCDR_Total_Hours.Visible := True;
      gvLoadJobsField_Custom_BaselineTotal.Visible := True;
      gvLoadJobsFinal_Total_Hours.Visible := True;
      gvLoadJobsFinishing_Total_Baseline_Total.Visible := True;
      gvLoadJobsConstruction_Type.Visible := True;
      gvLoadJobsJobSchedule.Visible := True;
      gvLoadJobsGreen_Folder_Completed.Visible := False;
      gvLoadJobsClosed_by_Mfg.Visible := False;

      gvLoadJobsOwner.Visible := False;
      gvLoadJobsContractor.Visible := True;
      gvLoadJobsJobSiteClosed.Visible := False;

    gvLoadJobs.BeginUpdate;
    //OLD QUERY
    with dmMfgQuantities.qryScheduling do
    begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT * FROM vManufSchedulingView ');
      if bLoadAllRecords = False then  //load all records when true
      Sql.Add('WHERE (Mfg_Start >= ''1/1/2019'') ');
      Open;
    end;

    with gvLoadJobs.DataController.Filter do
    begin
      Clear;
      if bLoadAllRecords = False then
      begin
        fci := Root.AddItemList(fboAND);
        fci.AddItem(gvLoadJobsMfg_Start, foGreaterEqual, sToday, ''+sToday+'');
        fci.AddItem(gvLoadJobsCalcSelectionStatus, foNotEqual, 'Selection Hold', 'Selection Hold');
      end;
        Active := True;
    end;
    gvLoadJobs.EndUpdate;

    PCTExpandAll1.Click;
    if bLoadJobs = False then
    begin
      bLoadJobs := True;
      SaveGridToRegistry(gvLoadJobs);
    end;
  end;
    {$endregion}

    //MASTER SCHEDULE
    {$region 'TabIndex 3'}
    if cxTabControl1.TabIndex = 3 then
    begin
     btnTaskSchedule.Enabled := False;
     btnToggleDataSets.Enabled := True;
     sDept := 'Master Schedule';
     cxGrid1Level1.GridView := gvMainSchedule;
     gvMainScheduleDDPM_Finish_PercentComplete.Visible := False;

     pctprint1.dxPrinter.CurrentLink := dxComponentPrinter1Link1;

    spUpdateDaysBetweenStart.ExecProc;

    with dmMfgQuantities.qryMainScheduling do
    begin
       Close;
       Sql.Clear;
//       Sql.Add('SELECT * FROM ManufMainSchedulingView WHERE Mfg_Start >= ''1/1/2017'' ORDER BY Mfg_Start, Orders');
       Sql.Add('SELECT ID, JobNum, Part, Contractor, Job_Name, Mfg_Start, Orders, JobSchedule, Committed_Delivery_Date, Percent_Complete_of_Job, Wood_Type_Final, ' +
               'Finish_Type, MasterSchedule_Comment, HoursPerJob, DDPM_Finish_PercentComplete, Doors_Finish_Percent_Complete, Moldings_Finish_Percent_Complete, CDR_CustomItems_PercentComplete2, LF_Size_Final, Sales_Initial, ' +
               'Mfg_PlannedShipFlag_Red, Mfg_PlannedShipFlag_Yellow, Closed_by_Mfg, CDR_CustomItems_TotalQty2, Finalized_Sales, Finalized_Sales_Amount, ' +
               'WeekDays, Finish_DDP_Cleaning_Hours_Complete, Finish_DDP_Cleaning_Hours_Total, Finish_Moldings_Cleaning_Hours_Complete, Site_Ready_Date, ' +
               'Finish_Moldings_Cleaning_Hours_Total, Finish_Cabinets_QA_PercentComplete, Mfg_PlannedShipFlag_Orange, Mfg_PlannedShipFlag_Gray,' +
               'Final_FinalInspection_PercentComplete, Construction_Type, Num_of_Cabs, FF_Total_PercentComplete, Nail_Total_PercentComplete, Doors_Due,' +
               'Mil_Total_PercentComplete, MfgEng_PercentComplete, MfgEng_PercentComplete2, CDR_DoorSanding_PercentComplete, CDR_DoorBoring_PercentComplete,' +
               'CDR_DoorReceive_PercentComplete, CDR_DoorReceive_TotalQty, CDR_DoorReceive_Remaining, CDR_DoorBoring_TotalQty, ' +
               'CDR_DoorBoring_Remaining, CDR_DoorSanding_TotalQty, CDR_DoorSanding_Remaining, Final_CabinetBoxAssy_PercentComplete, Shipped, DaysBetween_MfgStart_Today, LinkToRedBook, ' +
               'Hours_Moldings, Hours_Eng, Hours_Nailing, Hours_Milling, Hours_FaceFrame, Hours_EuroBox, Hours_CI, Hours_Doors, Hours_DoorFinish, Hours_CabFinish, Hours_Final FROM MfgMainSchedulingView_NEW  ');
       Open;
    end;


     with gvMainSchedule.DataController.Filter do begin
       Clear;
       fci := Root.AddItemList(fboAND);
       fci.AddItem(gvMainScheduleClosed_by_Mfg, foEqual, Null, 'NULL');
       Active := True; 
     end;
          
      PCTExpandAll1.Click;
//     end;
     
      if bTomorrow then dxComponentPrinter1Link1.ReportTitle.Text := sDept + ' - ' + 'Tomorrow''s Schedule: ' + sTomorrow
      else dxComponentPrinter1Link1.ReportTitle.Text := sDept + ' - ' + 'Today''s Schedule: ' + sToday;

    end;

    {$endregion}

    //ENGINEERING
    {$region 'TabIndex 4'}
    if cxTabControl1.TabIndex = 4 then
    begin
      cxGrid1Level1.GridView := gvMfgEngineering;
      GetDaysBetween;
      sDept := 'Engineering';
      btnToggleDataSets.Enabled := True;
      sToday:= DateToStr(Now);
      btnTaskSchedule.Enabled := True;
      pctprint1.dxPrinter.CurrentLink := dxComponentPrinter1Link1;
      GetDeptRanges;
      gvMfgEngineering.BeginUpdate;
      with dmMfgQuantities.qryMfgEng do
      begin
        Close;
        Sql.Clear;
        Sql.Add('SELECT * FROM Manuf_Schedule_Eng_Better  ');
        if bLoadAllRecords = False then    //load all records when true
        Sql.Add
           ('WHERE ((Mfg_Start >= '''+sToday+''') OR ((COALESCE(Eng_Total_PercentComplete2,'''') <> ''1'') AND (Construction_Type <> ''Samples'')) AND Mfg_Start >= ''11/1/20'') ');
        Sql.Add('ORDER BY Mfg_Start, Orders ');
        Open;
      end;
      gvMfgEngineering.EndUpdate;


      with gvMfgEngineering.DataController.Filter do
      begin
        Root.Clear;
        if bLoadAllRecords = False then
        begin
          fci := Root.AddItemList(fboAND);
          fci.AddItem(gvMfgEngineeringJobNum, foNotLike, 'WO%', 'WO%');
          fci := Root.AddItemList(fboOR);
          fci.AddItem(gvMfgEngineeringJobSchedule,foGreaterEqual, sDeptStart, 'Department Start Range');
          fci.AddItem(gvMfgEngineeringJobReview_PercentComplete, foNotEqual, '1', '100%');
          fci.AddItem(gvMfgEngineeringLateChangeStatus, foEqual, 'Changes Needed', 'Changes Needed');
        end;
        Active := True;
      end;


      if bTomorrow then dxComponentPrinter1Link1.ReportTitle.Text := sDept + ' - ' + 'Tomorrow''s Schedule: ' + sTomorrow
      else dxComponentPrinter1Link1.ReportTitle.Text := sDept + ' - ' + 'Today''s Schedule: ' + sToday;

      PCTExpandAll1.Click;
       if bEngineering = False then begin
         bEngineering := True;
         SaveGridToRegistry(gvMfgEngineering);
       end;
      FTaskDepartmentID := 3;
    end;
    {$endregion}

    //NEW MILLING
    {$region 'TabIndex 5'}
    if cxTabControl1.TabIndex = 5 then begin
     sDept := 'Milling';
     btnTaskSchedule.Enabled := True;
     btnToggleDataSets.Down := False;
     btnToggleDataSets.Enabled := False;
     bLoadAllRecords := False;
     cxGrid1Level1.GridView := gvMillingNew;
     pctprint1.dxPrinter.CurrentLink := dxComponentPrinter1Link1;
     GetDeptRanges;
     gvMillingNew.BeginUpdate;
     with dmMfgQuantities.qryMilling do begin
       Close;
       Sql.Clear;
       Sql.Add('SELECT * FROM Manuf_Schedule_Milling_2 ');
       Sql.Add('WHERE Mfg_Start >= ''1/1/2016'' ');
       Sql.Add(' ORDER BY Mfg_Start, Orders ');
       Open;
     end;
     if bLoadAllRecords = False then begin
     with gvMillingNew.DataController.Filter do begin
       Root.Clear;
       fci := Root.AddItemList(fboOR);
       fci.AddItem(gvMillingNewJobSchedule,foGreaterEqual, ''+sDeptStart+'', ''+sDeptStart+'');
       fci.AddItem(gvMillingNewMilling_Hours_Remaining, foGreater, '0', '0');
       Active := True;
     end;
     end;
       gvMillingNew.EndUpdate;

      if bTomorrow then dxComponentPrinter1Link1.ReportTitle.Text := sDept + ' - ' + 'Tomorrow''s Schedule: ' + sTomorrow
      else dxComponentPrinter1Link1.ReportTitle.Text := sDept + ' - ' + 'Today''s Schedule: ' + sToday;

      PCTExpandAll1.Click;
       if bMilling = False then begin
         bMilling := True;
//         SaveGridToRegistry(gvMillingNew);
       end;
      FTaskDepartmentID := 8;
    end;
    {$endregion}

    //FACEFRAME
    {$region 'TabIndex 6'}
    if cxTabControl1.TabIndex = 6 then
    begin
      sDept := 'Face Frame';
      cxGrid1Level1.GridView      := gvWorkloadReport2;

//    dxComponentPrinter1Link3.ReportTitle.Text := sDept + ' : ' + sToday;
//    pctprint1.dxPrinter.CurrentLink := dxComponentPrinter1Link3;

      dxComponentPrinter1Link1.ReportTitle.Text := sDept + ' : ' + sToday;
      pctprint1.dxPrinter.CurrentLink := dxComponentPrinter1Link1;
      btnTaskSchedule.Enabled := True;
      btnToggleDataSets.Down := False;
      btnToggleDataSets.Enabled := False;
      bLoadAllRecords := False;

      qryWorkLoad3.Close;
      qryWorkLoad3.Parameters.ParamByName('Department').Value := sDept;
      qryWorkLoad3.Open;
//      with dmMfgQuantities.qryWorkload3 do
//      begin
//        Close;
//        sql.Clear;
//        sql.Add('SELECT * FROM Mfg_Workload WHERE Department like '''+sDept+''' ORDER BY JobSchedule_Adj');
//        Open;
//      end;

      with gvWorkloadReport2.DataController.Filter do
      begin
        Clear;
        fci := Root.AddItemList(fboOR);
        fci.AddItem(gvWorkloadReport2Schedule, foLike, '%Today', 'Today' );
        fci.AddItem(gvWorkloadReport2Schedule, foLike, '%Tomorrow', 'Tomorrow' );
        Active := True;
      end;
      ExpandViewGroups(gvWorkloadReport2,0);
      if bNewDeptSched = False then
      begin
        bNewDeptSched := True;
      end;
      FTaskDepartmentID := 4;
    end;
    {$endregion}

    //NAILING
    {$region 'TabIndex 7'}
    if cxTabControl1.TabIndex = 7 then begin
    sDept := 'Nailing';
    cxGrid1Level1.GridView      := gvWorkloadReport2;

//    dxComponentPrinter1Link3.ReportTitle.Text := sDept + ' : ' + sToday;

    dxComponentPrinter1Link1.ReportTitle.Text := sDept + ' : ' + sToday;
    pctprint1.dxPrinter.CurrentLink := dxComponentPrinter1Link1;
//    pctprint1.dxPrinter.CurrentLink := dxComponentPrinter1Link3;
    btnTaskSchedule.Enabled := True;
    btnToggleDataSets.Down := False;
    btnToggleDataSets.Enabled := False;
    bLoadAllRecords := False;

    qryWorkLoad3.Close;
    qryWorkLoad3.Parameters.ParamByName('Department').Value := sDept;
    qryWorkLoad3.Open;

//    with dmMfgQuantities.qryWorkload3 do begin
//      Close;
//      sql.Clear;
//      sql.Add('SELECT * FROM Mfg_Workload WHERE Department like '''+sDept+''' ORDER BY JobSchedule_Adj');
//      Open;
//    end;

    with gvWorkloadReport2.DataController.Filter do begin
    Clear;
    fci := Root.AddItemList(fboOR);
    fci.AddItem(gvWorkloadReport2Schedule, foLike, '%Today', 'Today' );
    fci.AddItem(gvWorkloadReport2Schedule, foLike, '%Tomorrow', 'Tomorrow' );
    Active := True;
    end;
    ExpandViewGroups(gvWorkloadReport2,0);
       if bNewDeptSched = False then begin
         bNewDeptSched := True;
       end;
      FTaskDepartmentID := 10;
    end;

    {$endregion}

    //SANDING
    {$region 'TabIndex 8'}
    if cxTabControl1.TabIndex = 8 then begin
    sDept := 'Sanding';
    cxGrid1Level1.GridView      := gvWorkloadReport2;


//    dxComponentPrinter1Link3.ReportTitle.Text := sDept + ' : ' + sToday;

    dxComponentPrinter1Link1.ReportTitle.Text := sDept + ' : ' + sToday;
    pctprint1.dxPrinter.CurrentLink := dxComponentPrinter1Link1;
//    pctprint1.dxPrinter.CurrentLink := dxComponentPrinter1Link3;
    btnTaskSchedule.Enabled := True;
    btnToggleDataSets.Down := False;
    btnToggleDataSets.Enabled := False;
    bLoadAllRecords := False;

    qryWorkLoad3.Close;
    qryWorkLoad3.Parameters.ParamByName('Department').Value := sDept;
    qryWorkLoad3.Open;

//    with dmMfgQuantities.qryWorkload3 do begin
//      Close;
//      sql.Clear;
//      sql.Add('SELECT * FROM Mfg_Workload WHERE Department like '''+sDept+''' ORDER BY JobSchedule_Adj');
//      Open;
//    end;

    with gvWorkloadReport2.DataController.Filter do begin
    Clear;
    fci := Root.AddItemList(fboOR);
    fci.AddItem(gvWorkloadReport2Schedule, foLike, '%Today', 'Today' );
    fci.AddItem(gvWorkloadReport2Schedule, foLike, '%Tomorrow', 'Tomorrow' );
    Active := True;
    end;
    ExpandViewGroups(gvWorkloadReport2,0);
       if bNewDeptSched = False then begin
         bNewDeptSched := True;
       end;
      FTaskDepartmentID := 13;
    end;
    {$endregion}

    //DOOR DEPT
    {$region 'TabIndex 9'}
    if cxTabControl1.TabIndex = 9 then begin
    sDept := 'Door';
    cxGrid1Level1.GridView      := gvWorkloadReport2;

    dxComponentPrinter1Link1.ReportTitle.Text := sDept + ' : ' + sToday;
    pctprint1.dxPrinter.CurrentLink := dxComponentPrinter1Link1;
    btnTaskSchedule.Enabled := True;
    btnToggleDataSets.Down := False;
    btnToggleDataSets.Enabled := False;
    bLoadAllRecords := False;

    qryWorkLoad3.Close;
    qryWorkLoad3.Parameters.ParamByName('Department').Value := sDept;
    qryWorkLoad3.Open;

//    with dmMfgQuantities.qryWorkload3 do begin
//      Close;
//      sql.Clear;
//      sql.Add('SELECT * FROM Mfg_Workload WHERE Department like '''+sDept+''' ORDER BY JobSchedule_Adj');
//      Open;
//    end;

    with gvWorkloadReport2.DataController.Filter do begin
    Clear;
    fci := Root.AddItemList(fboOR);
    fci.AddItem(gvWorkloadReport2Schedule, foLike, '%Today', 'Today' );
    fci.AddItem(gvWorkloadReport2Schedule, foLike, '%Tomorrow', 'Tomorrow' );
    Active := True;
    end;
    ExpandViewGroups(gvWorkloadReport2,0);
       if bNewDeptSched = False then begin
         bNewDeptSched := True;
       end;
      FTaskDepartmentID := 2;
    end;
    {$endregion}

    //CUSTOM ITEMS
    {$region 'TabIndex 10'}
    if cxTabControl1.TabIndex = 10 then begin
    sDept := 'Custom';
    cxGrid1Level1.GridView      := gvWorkloadReport2;
//    dxComponentPrinter1Link3.ReportTitle.Text := sDept + ' : ' + sToday;

    dxComponentPrinter1Link1.ReportTitle.Text := sDept + ' : ' + sToday;
    pctprint1.dxPrinter.CurrentLink := dxComponentPrinter1Link1;
//    pctprint1.dxPrinter.CurrentLink := dxComponentPrinter1Link3;
    btnTaskSchedule.Enabled := True;
    btnToggleDataSets.Down := False;
    btnToggleDataSets.Enabled := False;
    bLoadAllRecords := False;

    qryWorkLoad3.Close;
    qryWorkLoad3.Parameters.ParamByName('Department').Value := sDept;
    qryWorkLoad3.Open;

//    with dmMfgQuantities.qryWorkload3 do
//    begin
//      Close;
//      sql.Clear;
//      sql.Add('SELECT * FROM Mfg_Workload WHERE Department like '''+sDept+''' ORDER BY JobSchedule_Adj');
//      Open;
//    end;

    with gvWorkloadReport2.DataController.Filter do begin
    Clear;
    fci := Root.AddItemList(fboOR);
    fci.AddItem(gvWorkloadReport2Schedule, foLike, '%Today', 'Today' );
    fci.AddItem(gvWorkloadReport2Schedule, foLike, '%Tomorrow', 'Tomorrow' );
    Active := True;
    end;
    ExpandViewGroups(gvWorkloadReport2,0);
       if bNewDeptSched = False then begin
         bNewDeptSched := True;
       end;
      FTaskDepartmentID := 1;
    end;
    {$endregion}

    //FINISHING - MAIN
    {$region 'TabIndex 11'}

    if cxTabControl1.TabIndex = 11 then
    begin
      sDept := 'Finishing';
      cxGrid1Level1.GridView := gvWorkloadReport2;
      dxComponentPrinter1Link1.ReportTitle.Text := sDept + ' : ' + sToday;
      pctprint1.dxPrinter.CurrentLink := dxComponentPrinter1Link1;
      btnTaskSchedule.Enabled := True;
      btnToggleDataSets.Down := False;
      btnToggleDataSets.Enabled := False;
      bLoadAllRecords := False;

      qryWorkLoad3.Close;
      qryWorkLoad3.Parameters.ParamByName('Department').Value := sDept;
      qryWorkLoad3.Open;

//      with dmMfgQuantities.qryWorkload3 do
//      begin
//        Close;
//        sql.Clear;
//        sql.Add('SELECT * FROM Mfg_Workload WHERE Department like '''+sDept+''' ORDER BY JobSchedule_Adj');
//        Open;
//      end;

      with gvWorkloadReport2.DataController.Filter do
      begin
        Clear;
        fci := Root.AddItemList(fboOR);
        fci.AddItem(gvWorkloadReport2Schedule, foLike, '%Today', 'Today' );
        fci.AddItem(gvWorkloadReport2Schedule, foLike, '%Tomorrow', 'Tomorrow' );
        Active := True;
      end;
      ExpandViewGroups(gvWorkloadReport2,0);
      if bNewDeptSched = False then
       begin
         bNewDeptSched := True;
       end;
      FTaskDepartmentID := 6;
    end;

    {$endregion}

    //FINISHING - MATERIALS
    {$region 'TabIndex 12'}
  if cxTabControl1.TabIndex = 12 then begin
     sDept := 'Finishing';
     btnTaskSchedule.Enabled := False;
     btnToggleDataSets.Down := False;
     btnToggleDataSets.Enabled := False;
     bLoadAllRecords := False;
     cxGrid1Level1.GridView      := gvFinishMaterials;

//     dxComponentPrinter1Link1.ReportTitle.Text := sDept + ' : ' + sToday;
     pctprint1.dxPrinter.CurrentLink := dxComponentPrinter1Link1;

     with dmMfgQuantities.qryFinishMaterials do begin
       Close;
       Sql.Clear;
     //Calculated fields for DDPM Towline & DDP QA: TotalQty, Remaining, PercentComplete
     //***Note*** DDPM_Glazing_Percent must be calculated as an average to avoid divide by zero error
       Sql.Add('SELECT * ');
       Sql.Add('FROM MfgQuantities_MaterialsView WHERE Mfg_Start >= ''1/1/2015'' ORDER BY Mfg_Start, Orders, Finish_Color ');
       Open;
       end;

     with gvFinishMaterials.DataController.Filter do begin
          BeginUpdate;
          Clear;
          fci := Root.AddItemList(fboAND);
          fci.AddItem(gvFinishMaterialsClosed_by_Mfg, foEqual, Null, 'Blanks');
          Active := True;
          EndUpdate;
          end;
      if bTomorrow then dxComponentPrinter1Link1.ReportTitle.Text := sDept + ' - ' + 'Tomorrow''s Schedule: ' + sTomorrow
      else dxComponentPrinter1Link1.ReportTitle.Text := sDept + ' - ' + 'Today''s Schedule: ' + sToday;

      sFinishSender := 'Finish Materials';
      PCTExpandAll1.Click;
       if bFinishMaterials = False then begin
         bFinishMaterials := True;
//         SaveGridToRegistry(gvFinishMaterials);
       end;
      FTaskDepartmentID := 6;
    end;
    {$endregion}

    //FINAL ASSEMBLY
    {$region 'TabIndex 13'}
  if cxTabControl1.TabIndex = 13 then
  begin
    sDept := 'Final Assembly';
    cxGrid1Level1.GridView      := tvFinalAssembly;

    dxComponentPrinter1Link1.ReportTitle.Text := sDept + ' : ' + sToday;
    pctprint1.dxPrinter.CurrentLink := dxComponentPrinter1Link1;

//   dxComponentPrinter1Link3.ReportTitle.Text := sDept + ' : ' + sToday;
//    pctprint1.dxPrinter.CurrentLink := dxComponentPrinter1Link3;
    btnTaskSchedule.Enabled := True;
    btnToggleDataSets.Down := False;
    btnToggleDataSets.Enabled := False;
    bLoadAllRecords := False;

//    qryWorkLoad3.Close;
//    qryWorkLoad3.Parameters.ParamByName('Department').Value := sDept;
//    qryWorkLoad3.Open;

    with dmMfgQuantities.qryWorkload3 do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Mfg_Workload WHERE Department like '''+sDept+''' ORDER BY JobSchedule_Adj');
      Open;
    end;

    with tvFinalAssembly.DataController.Filter do
    begin
      Clear;
      fci := Root.AddItemList(fboOR);
      fci.AddItem(tvFinalAssemblySchedule, foLike, '%Today', 'Today' );
      fci.AddItem(tvFinalAssemblySchedule, foLike, '%Tomorrow', 'Tomorrow' );
      Active := True;
    end;
    ExpandViewGroups(tvFinalAssembly,0);
    if bNewDeptSched = False then
    begin
      bNewDeptSched := True;
    end;
      FTaskDepartmentID := 5;
    end;
    //PCTCollapseAll1.Click;
    {$endregion}

    //MOLDING
    {$region 'Tabindex 14'}
    if cxTabControl1.TabIndex = 14 then begin
     sDept := 'Molding';
     btnTaskSchedule.Enabled := True;
     btnToggleDataSets.Down := False;
     btnToggleDataSets.Enabled := False;
     bLoadAllRecords := False;
     cxGrid1Level1.GridView      := gvMolding;

     pctprint1.dxPrinter.CurrentLink := dxComponentPrinter1Link1;
     dxComponentPrinter1Link1.ReportTitle.Text := 'Molding Schedule';

     GetDeptRanges;
     with dmMfgQuantities.qryMolding do begin
       Close;
       Sql.Clear;
       Sql.Add('SELECT * FROM Manuf_Schedule_Moldings WHERE Mfg_Start >= ''1/1/2015'' ORDER BY Mfg_Start, Orders ');
       Open;
       end;
       with gvMolding.DataController.Filter do begin
          BeginUpdate;
          Clear;
          fci := Root.AddItemList(fboOR);
          fci.AddItem(gvMoldingJobSchedule,foGreaterEqual, ''+sDeptStart+'', ''+sDeptStart+'');
          fci.AddItem(gvMoldingMolding_PercentComplete, foLess, '1', '100%');
          Active := True;
          EndUpdate;
          end;
      if bTomorrow then dxComponentPrinter1Link1.ReportTitle.Text := sDept + ' - ' + 'Tomorrow''s Schedule: ' + sTomorrow
      else dxComponentPrinter1Link1.ReportTitle.Text := sDept + ' - ' + 'Today''s Schedule: ' + sToday;
      PCTExpandAll1.Click;
       if bMolding = False then begin
         bMolding := True;
//         SaveGridToRegistry(gvMolding);
       end;
      FTaskDepartmentID := 9;
    end;
    {$endregion}

    //MFG Workorder Schedule
    {$region 'TabIndex 15'}
  if cxTabControl1.TabIndex = 15 then
  begin
    btnToggleDataSets.Down := False;
    btnToggleDataSets.Enabled := False;
    bLoadAllRecords := False;
    cbWorkorders.Visible := True;
    cxGrid1Level1.GridView      := gvWorkorders;
    dxComponentPrinter1Link1.ReportTitle.Text := 'Mfg Workorder Schedule';

    sToday := DateToStr(Now);
    //WORKORDER TODAY
    with dmMfgQuantities.qrySearch do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT TOP(1)CalendarDays FROM Calendar WHERE WorkorderDays like ''Workday'' AND CalendarDays >= '''+sToday+''' ');
      Open;
      sWOToday := FieldValues['CalendarDays'];
    end;
    //WORKORDER TOMORROW
    with dmMfgQuantities.qrySearch do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT TOP(2)CalendarDays FROM Calendar WHERE WorkorderDays like ''Workday'' AND CalendarDays >= '''+sToday+''' ');
      Open;
      dmMfgQuantities.dsSearch.DataSet.Last;
      sWOTomorrow := FieldValues['CalendarDays'];
    end;
    bWOTomorrow := False;

    //FIND DATES for Workorder Schedule highlights
    //get TODAYS date from calendar  WORKORDER HIGHLIGHTS
    with dmMfgQuantities.qrySearch do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT TOP(5) CalendarDays FROM Calendar WHERE ((WorkorderDays like ''Workday'') AND (CalendarDays >= '''+sToday+''')) ');
      Open;
      dmMfgQuantities.dsSearch.DataSet.First;
      swoCompleteToday := FieldValues['CalendarDays'];
      dmMfgQuantities.dsSearch.DataSet.Next;
      swoFinishToday := FieldValues['CalendarDays'];
      dmMfgQuantities.dsSearch.DataSet.Next;
      swoMfgToday := FieldValues['CalendarDays'];
      dmMfgQuantities.dsSearch.DataSet.Next;
      swoEngToday := FieldValues['CalendarDays'];
    end;
    //get TOMORROWS date from calendar
    with dmMfgQuantities.qrySearch do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT TOP(5) CalendarDays FROM Calendar WHERE ((WorkorderDays like ''Workday'') AND (CalendarDays >= '''+sTomorrow+''')) ');
      Open;
      dmMfgQuantities.dsSearch.DataSet.First;
      swoCompleteTom := FieldValues['CalendarDays'];
      dmMfgQuantities.dsSearch.DataSet.Next;
      swoFinishTom := FieldValues['CalendarDays'];
      dmMfgQuantities.dsSearch.DataSet.Next;
      swoMfgTom := FieldValues['CalendarDays'];
      dmMfgQuantities.dsSearch.DataSet.Next;
      swoEngTom := FieldValues['CalendarDays'];
    end;

    with dmMfgQuantities.qryWorkorders do
    begin
      Close;
      Sql.Clear;
//      Sql.Add('SELECT * ');
//      Sql.Add('FROM Punchlist_View ');
      Sql.Add('SELECT PLV.* ');
      Sql.Add('  ,WO.woapptdate ');
      Sql.Add('FROM Punchlist_View PLV ');
      Sql.Add('  LEFT OUTER JOIN (SELECT woNum, woapptdate FROM workorder) WO ON WO.wonum = PLV.wonum ');
      Sql.Add('WHERE CommitDate >= ''01/01/2026'' ');
      Open;
    end;

    if cbWorkorders.ItemIndex = 0 then
    begin
      gvWorkordersMissingDept.Visible := False;
      gvWorkordersMissingProcess.Visible := False;
      with gvWorkorders.DataController.Filter do
      begin
        Clear;
        fci := Root.AddItemList(fboOR);
        fci.AddItem(gvWorkordersCompleteDate, foLike, '', 'Blank');
        fci.AddItem(gvWorkordersHighlight_PL, foLike, True, 'True');
        Active := True;
      end;
    end
    else
    begin
      gvWorkordersMissingDept.Visible := True;
      gvWorkordersMissingProcess.Visible := True;
      with gvWorkorders.DataController.Filter do
      begin
        Clear;
        fci := Root.AddItemList(fboAND);
        fci.AddItem(gvWorkordersMissingDept, foEqual, NULL, 'Blank');
        fci.AddItem(gvWorkordersMissingProcess, foEqual, NULL, 'Blank');
        fci.AddItem(gvWorkordersComplete, foEqual, 'No', 'No');
        Active := True;
      end;
    end;

    PCTExpandAll1.Click;

    if bWorkorders = False then
    begin
      bWorkorders := True;
    end;
  end;
    {$endregion}

    //NEW WORKLOAD
    {$region 'TabIndex  16'}
    if cxTabControl1.TabIndex = 16 then
    begin
      sDept := 'Milling';
      cxGrid1Level1.GridView := gvWorkloadReport2;
      dxComponentPrinter1Link1.ReportTitle.Text := sDept + ' : ' + sToday;
      pctprint1.dxPrinter.CurrentLink := dxComponentPrinter1Link1;
      btnTaskSchedule.Enabled := True;
      btnToggleDataSets.Down := False;
      btnToggleDataSets.Enabled := False;
      bLoadAllRecords := False;

      //FIND MFG WORKDAYS OUT FROM TODAY
      with dmCalendar.qrySearch do
      begin
        Close;
        sql.Clear;
        sql.Add('SELECT TOP(4)CalendarDays, MfgWorkHours FROM Calendar WHERE OfficeWorkDays like ''Workday'' AND CalendarDays >= '''+DateToStr(Now)+''' ');
        Open;
        dmCalendar.dsSearch.DataSet.Last;
        sThreeDays  := FieldValues['CalendarDays'];
        dmCalendar.dsSearch.DataSet.Prior;
        sTwoDays := FieldValues['CalendarDays'];
        dmCalendar.dsSearch.DataSet.Prior;
        sTomorrow := FieldValues['CalendarDays'];
        sTomHrs   := FieldValues['MfgWorkHours'];
        dmCalendar.dsSearch.DataSet.Prior;
        sTodayHrs := FieldValues['MfgWorkHours'];
      end;

      //FIND DAILY MFG END RANGE
      with dmCalendar.qrySearch do
      begin
        Close;
        sql.Clear;
        sql.Add('SELECT MfgEndRange FROM Calendar WHERE OfficeWorkDays like ''Workday'' AND CalendarDays >= '''+DateToStr(Now)+''' ');
        Open;
        First;
        sMfgEnd := FieldValues['MfgEndRange'];
        Next;
        sMfgEnd2:= FieldValues['MfgEndRange'];
      end;

      qryWorkLoad3.Close;
      qryWorkLoad3.Parameters.ParamByName('Department').Value := sDept;
      qryWorkLoad3.Open;

      with gvWorkloadReport2.DataController.Filter do
      begin
        Clear;
        fci := Root.AddItemList(fboOR);
        fci.AddItem(gvWorkloadReport2Schedule, foLike, '%Today', 'Today' );
        fci.AddItem(gvWorkloadReport2Schedule, foLike, '%Tomorrow', 'Tomorrow' );
        Active := True;
      end;

      ExpandViewGroups(gvWorkloadReport2,0);

      if bNewDeptSched = False then
      begin
        bNewDeptSched := True;
      end;
      FTaskDepartmentID := 8;
    end;

   SaveGridToRegistry(gvWorkorders);
   {$endregion}

    //NEW MASTER SCHEDULE
    {$region 'TabIndex 17'}
  if cxTabControl1.TabIndex = 17 then
  begin
    gvMasterScheduleJobSiteClosed.Visible := False;
    btnTaskSchedule.Enabled := False;
    sDept := 'Master Schedule';
    cxGrid1Level1.GridView := gvMasterSchedule;
    btnToggleDataSets.Enabled := True;

    pctprint1.dxPrinter.CurrentLink := dxComponentPrinter1Link1;
//    pctprint1.dxPrinter.CurrentLink := dxComponentPrinter1Link2;

    try
      spUpdateLinkToRedBook.ExecProc;    //update PDF links to redbook
    except on E: Exception do
      //Do Nothing
    end;

    spUpdateDaysBetweenStart.ExecProc;   //Update days between site ready and committed delivery. Also update days between mfg start and committed delivery

    btnWOandSamples.Visible := True;
    btnJobsOnly.Visible := True;

    with dmMfgQuantities.qryMasterSchedule do
    begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT * FROM Manuf_Master_Schedule_View ');
      if bLoadAllRecords = False then
      Sql.Add('WHERE Mfg_Start >= ''1/1/17'' ');
      Open;
    end;

    UpdateMasterScheduleHeadings(gvMasterSchedule);

    with gvMasterSchedule.DataController.Filter do
    begin
      Clear;
      if bLoadAllRecords = False then begin
      Root.Clear;
      fci := Root.AddItemList(fboOR);
      fci.AddItem(gvMasterScheduleClosed_by_Mfg,foEqual, NULL, 'NULL');
      fci2 := fci.AddItemList(fboAND);
      fci2.AddItem(gvMasterScheduleCommitted_Delivery_Date, foGreater, ''+sToday+'', sToday);
      fci2.AddItem(gvMasterScheduleCommitted_Delivery_Date, foLessEqual, ''+sTomorrow+'', sTomorrow);
      fci2.AddItem(gvMasterScheduleJobNum, foNotLike, '999', '999');
      Active := True;
      end;
    end;

    PCTExpandAll1.Click;

    if bTomorrow then
      dxComponentPrinter1Link1.ReportTitle.Text := sDept + ' - ' + 'Tomorrow''s Schedule: ' + sTomorrow
    else
      dxComponentPrinter1Link1.ReportTitle.Text := sDept + ' - ' + 'Today''s Schedule: ' + sToday;

//       PCTExpandAll1.Click;
       if bNewMasterSched = False then begin
         bNewMasterSched := True;
        SaveGridToRegistry(gvMasterSchedule);
       end;
    end;
    {$endregion}

    // Shop Work Load
    {$region 'TabIndex 18'}
  if cxTabControl1.TabIndex = 18 then
  begin
    cxGrid1Level1.GridView := gvShopWorkLoad;
    pctprint1.dxPrinter.CurrentLink := dxComponentPrinter1Link1;
//    pctprint1.dxPrinter.CurrentLink := dxComponentPrinter1Link2;

    with dmMfgQuantities.qrySearch do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT TOP(4)CalendarDays FROM Calendar WHERE OfficeWorkDays like ''Workday'' AND CalendarDays >= '''+DateToStr(Now)+''' ');
      Open;
      dmMfgQuantities.dsSearch.DataSet.Last;
      sThreeDays  := FieldValues['CalendarDays'];
      dmMfgQuantities.dsSearch.DataSet.Prior;
      sTwoDays := FieldValues['CalendarDays'];
      dmMfgQuantities.dsSearch.DataSet.Prior;
      sTomorrow := FieldValues['CalendarDays'];
      dmMfgQuantities.dsSearch.DataSet.Prior;
      sToday := FieldValues['CalendarDays'];
    end;

    //FIND DAILY MFG WORK HOURS
    with dmMfgQuantities.qrySearch do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT MfgWorkHours FROM Calendar WHERE OfficeWorkDays like ''Workday'' AND CalendarDays >= '''+DateToStr(Now)+''' ');
      Open;
      First;
      sMfgCap := FieldValues['MfgWorkHours'];
      Next;
      sMfgCap2:= FieldValues['MfgWorkHours'];
      sMfgCap3:= FloatToStr(StrToFloat(sMfgCap) + StrToFloat(sMfgCap2));
    end;

    //PULL DATA
    with dmMfgQuantities.qryWorkload do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Mfg_Workload ORDER BY CumulativeTask DESC');
      Open;
    end;

    with gvShopWorkLoad.DataController.Filter do
    begin
      Clear;
      Root.BoolOperatorKind := fboAND;

      scheduleFilter := Root.AddItemList(fboOR);
      scheduleFilter.AddItem(gvShopWorkLoadSchedule, foLike, '%Today', 'Today');
      scheduleFilter.AddItem(gvShopWorkLoadSchedule, foLike, '%Tomorrow', 'Tomorrow');
      scheduleFilter.AddItem(gvShopWorkLoadSchedule, foLike, '%Two Days Out', 'Two Days Out');
      Active := True;
    end;

    dxComponentPrinter1Link1.ReportTitle.Text := 'Shop Work Load : ' + DateToStr(Now);
    ExpandViewGroups(gvShopWorkLoad,0);
    SaveGridToRegistry(gvShopWorkLoad);

  end;
    {$endregion}

    // Storage
    {$region 'TabIndex 19'}

  if cxTabControl1.TabIndex = 19 then begin
    sDept := 'Storage';
    cxGrid1Level1.GridView      := gvWorkloadReport2;
//    dxComponentPrinter1Link3.ReportTitle.Text := sDept + ' : ' + sToday;
    dxComponentPrinter1Link1.ReportTitle.Text := sDept + ' : ' + sToday;
    pctprint1.dxPrinter.CurrentLink := dxComponentPrinter1Link1;
//    pctprint1.dxPrinter.CurrentLink := dxComponentPrinter1Link3;
    btnTaskSchedule.Enabled := True;
    btnToggleDataSets.Down := False;
    btnToggleDataSets.Enabled := False;
    bLoadAllRecords := False;

    qryWorkLoad3.Close;
    qryWorkLoad3.Parameters.ParamByName('Department').Value := sDept;
    qryWorkLoad3.Open;

//    with dmMfgQuantities.qryWorkload3 do begin
//      Close;
//      sql.Clear;
//      sql.Add('SELECT * FROM Mfg_Workload WHERE Department like '''+sDept+''' ORDER BY JobSchedule_Adj');
//      Open;
//    end;

    with gvWorkloadReport2.DataController.Filter do begin
    Clear;
    fci := Root.AddItemList(fboOR);
    fci.AddItem(gvWorkloadReport2Schedule, foLike, '%Today', 'Today' );
    fci.AddItem(gvWorkloadReport2Schedule, foLike, '%Tomorrow', 'Tomorrow' );
    Active := True;
    end;
    ExpandViewGroups(gvWorkloadReport2,0);
       if bNewDeptSched = False then begin
         bNewDeptSched := True;
       end;
    FTaskDepartmentID := 11;
  end;
  {$endregion}

    //Custom Finshes
    {$region 'TabIndex 20'}
    if cxTabControl1.TabIndex = 20 then
    begin
      cxGrid1Level1.GridView := gvCustomFinishes;
      with dmManufQuantities.qryCustomFinishes do
      begin
        Close;
        Sql.Clear;
        Sql.Add('SELECT * FROM CC_Formulation_Process_View ');
        Open;
      end;

      with gvCustomFinishes.DataController.Filter do
      begin
        Clear;
        fci := Root.AddItemList(fboAND);
        fci.AddItem(gvCustomFinishesSprayOut_Approved, foLike, '', 'Blank' );
        fci.AddItem(gvCustomFinishesCancelled_Finish, foLike, '', 'Blank' );
        fci.AddItem(gvCustomFinishesCancelled_Approval, foLike, '', 'Blank' );
        Active := True;
      end;
    end;
    {$endregion}
  except
    Sleep(1000);
    cxTabControl1Change(Self);           //rerun tab control if failed the first time
  end;

  if FTaskDepartmentID <> -1 then
  begin
    lbDeptProductivity.Caption :=
      ' '+GetTaskDepartment(FTaskDepartmentID,FTaskDepartmentPercent)+
        ' Productivity: '+
        FTaskDepartmentPercent + '%';
//    lbDeptProductivity.Visible := True;
  end;
  EndGridLoadTime;
  Screen.Cursor := crDefault;
end;

procedure TfrmMfgQuantities.ExpandViewGroups(AView: TcxGridTableView; ALevel: Integer);
var
I: Integer;
begin
  AView.BeginUpdate;
  try
    AView.DataController.Groups.FullExpand;
    for I := AView.DataController.RowCount - 1 downto 0 do
      if AView.DataController.GetRowInfo(I).Level > ALevel then
        AView.DataController.Groups.ChangeExpanding(I, False, True);
  finally
    AView.EndUpdate;
  end;
end;

procedure TfrmMfgQuantities.DepartmentBaselineVariance1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmDepartmentBaselineVarianceReport.exe');
end;

procedure TfrmMfgQuantities.DoorOrders1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmDoorOrderReport.exe');
end;

procedure TfrmMfgQuantities.dxComponentPrinter1EndGenerateReport(
  Sender: TObject; AReportLink: TBasedxReportLink);
begin
  inherited;
  if cxTabControl1.TabIndex = 7 then gvNailing.OptionsView.DataRowHeight := 0;
end;

procedure TfrmMfgQuantities.dxComponentPrinter1StartGenerateReport(
  Sender: TObject; AReportLink: TBasedxReportLink);
begin
  inherited;
  if cxTabControl1.TabIndex = 7 then gvNailing.OptionsView.DataRowHeight := 35;
end;

procedure TfrmMfgQuantities.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  Action := caFree;
end;

procedure TfrmMfgQuantities.FormCreate(Sender: TObject);
 begin
  FormRev := '6.2u';
  inherited;
  TdxVisualRefinements.Reset;
  LOCAL_APP_FOLDER   := '.\modules\';
  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';

  WindowState := wsMaximized;
  bTomorrow := False;
  LoadMfgRatios;
end;

procedure TfrmMfgQuantities.FormShow(Sender: TObject);
var
  bAllowPTO, bAllowSchedule : boolean;
begin
  inherited;
  dxComponentPrinter1Link1.PrinterPage.GrayShading := False;
  // Hide old Master Schedule
  cxTabControl1.Tabs[0].Visible := False;
  cxTabControl1.Tabs[1].Visible := False;
  cxTabControl1.Tabs[3].Visible := False;
  cxTabControl1.Tabs[18].Visible := False;
  cxTabControl1.Tabs[5].Visible := False;
  cxTabControl1.Tabs[16].Caption := 'Milling';

  SaveGridToRegistry(gvLoadJobs);

  StartGridLoadTime;
  Screen.Cursor := crSQLWait;
  //RestoreGridColumnSettings;
  bLoadAllRecords := False;
  //SET TODAY
  sToday := DateToStr(Now);
  //set grid first run variables
  bMfgQuantities := False;
  bFinishQuantities := False;
  bLoadJobs := False;
  bEngineering := False;
  bMilling := False;
  bFaceFrame := False;
  bNailing := False;
  bDoors := False;
  bCustom := False;
  bFinishMain := False;
  bFinishMaterials := False;
  bFinalAssembly := False;
  bMolding := False;
  bWorkorders := False;
  bNewDeptSched := False;
  bNewMasterSched := False;
  cbWorkorders.Visible := False;

  with dmMfgQuantities.qrySearch do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT TOP(1)CalendarDays FROM Calendar WHERE OfficeWorkDays like ''Workday'' AND CalendarDays >= '''+sToday+''' ');
    Open;
    sToday := FieldValues['CalendarDays'];
  end;

  //SET TOMORROW
  with dmMfgQuantities.qrySearch do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT TOP(2)CalendarDays FROM Calendar WHERE OfficeWorkDays like ''Workday'' AND CalendarDays >= '''+sToday+''' ');
    Open;
    dmMfgQuantities.dsSearch.DataSet.Last;
    sTomorrow := FieldValues['CalendarDays'];
  end;

  //IS TOMORROW A CLOSURE DAY
  with dmMfgQuantities.qrySearch do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT TOP(2)CalendarDays, OfficeWorkdays FROM Calendar WHERE CalendarDays >= '''+sToday+''' ');
    Open;
    dmMfgQuantities.dsSearch.DataSet.Last;
    sType := FieldValues['OfficeWorkdays'];
  end;

  bTomorrow := False;

  {$Region 'Days Between Closed Replaced by Stored Procedure'}
  //Calculate days between Mfg Start & Closed By Mfg
  //  sSql1 := ' UPDATE PCJobData SET DaysBetween_StartClosed = (SELECT (COUNT(ID) - 1) AS DaysBetween_StartClosed From Calendar WHERE (OfficeWorkdays = ''Workday'')';
  //  sSql1 := sSql1 + ' AND (CalendarDays BETWEEN PCJobData.Mfg_Start AND PCJobData.Closed_By_Mfg ))';
  //  sSql1 := sSql1 + ' WHERE Mfg_Start >= ''1/1/2011'' ' ;
  //  dmMfgQuantities.ADOCommand1.CommandText:= sSql1;
  //  dmMfgQuantities.ADOCommand1.Execute;
  //
  //  //Calculate days between Closed by Mfg and Shipped
  //  sSql1 := ' UPDATE PCJobData SET DaysBetween_ClosedShipped = (SELECT (COUNT(ID) - 1) AS DaysBetween_ClosedShipped From Calendar WHERE (OfficeWorkdays = ''Workday'')';
  //  sSql1 := sSql1 + ' AND (CalendarDays BETWEEN PCJobData.Closed_By_Mfg AND PCJobData.Shipped ))';
  //  sSql1 := sSql1 + ' WHERE Mfg_Start >= ''1/1/2011'' ' ;
  //  dmMfgQuantities.ADOCommand1.CommandText:= sSql1;
  //  dmMfgQuantities.ADOCommand1.Execute;
  //  //Calculate days between Closed by Mfg and Shipped - NEGATIVE
  //  sSql1 := ' UPDATE PCJobData SET DaysBetween_ClosedShipped = -(SELECT (COUNT(ID) - 1) AS DaysBetween_ClosedShipped From Calendar WHERE (OfficeWorkdays = ''Workday'')';
  //  sSql1 := sSql1 + ' AND (CalendarDays BETWEEN PCJobData.Shipped AND PCJobData.Closed_By_Mfg ))';
  //  sSql1 := sSql1 + ' WHERE Mfg_Start >= ''1/1/2011'' AND DaysBetween_ClosedShipped < 0 ' ;
  //  dmMfgQuantities.ADOCommand1.CommandText:= sSql1;
  //  dmMfgQuantities.ADOCommand1.Execute;
  {$endregion}

  spUpdateDaysBetweenClosed.ExecProc;

//  cxTabControl1Change(Self);

//  UpdateDeliverySchedule;
  FindWorkHours;
  CheckSumReport;
  GetDaysBetween;
//  UpdateMasterSchedule;

  //ADMIN
  with dmMfgQuantities.qrySearchGB do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Users WHERE UserID = '''+gasBinder.UserID+''' ');
    Open;
    sAllow := VarNullToString(FieldValues['AllowMfgForm']);
    bAllowPTO := FieldByName('AllowPTO').AsBoolean;
    bAllowSchedule := FieldByName('AllowSchedule').AsBoolean;
  end;

  EmployeeCalendar1.Visible := bAllowSchedule or bAllowPTO;

  ShopStaffing1.Enabled := bAllowSchedule;
  EmployeePTO1.Enabled := bAllowPTO;

  EndGridLoadTime;

  GetDoorOrderDate();
  GetRevenue;
  GetTodaysCommittedDelvDate();
  cxTabControl1.TabIndex := 2;
  Screen.Cursor := crDefault;

  SaveGridToRegistry(gvWorkorders);
end;

procedure TfrmMfgQuantities.GetDaysBetween;
var
  sJobPrep : String;
begin
  inherited;
       //find Start Dates for Load Jobs: Doors/Drawers Due
  with dmMfgQuantities.qrySearch do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Manuf_Reference_Labor WHERE Department like ''Load Jobs'' ORDER BY LaborID ');
    Open;
    First;
    iDays    := FieldValues['StartRange'];
    Next;
    iDays2   := FieldValues['StartRange'];
  end;

     // find Job Prep variable
     with dmMfgQuantities.qrySearch do
     begin
       Close;
       sql.Clear;
       sql.Add('SELECT * FROM Manuf_Reference_Labor WHERE Task_Group like ''Job Prep'' ');
       Open;
       iJobPrep       := FieldValues['StartRange'];
//       iJobPrep       := iJobPrep + 3;
       sJobPrep       := IntToStr(iJobPrep);
       //get TODAYS date from calendar
          with dmMfgQuantities.qrySearch do begin
          Close;
          sql.Clear;
          sql.Add('SELECT TOP('+sJobPrep+')CalendarDays FROM Calendar WHERE OfficeWorkDays like ''Workday'' AND CalendarDays >= '''+sToday+''' ');
          Open;
          dmMfgQuantities.dsSearch.DataSet.Last;
          sJobPrepToday := FieldValues['CalendarDays'];
          dmMfgQuantities.dsSearch.DataSet.Prior;
          sJobEngToday := FieldValues['CalendarDays'];
          dmMfgQuantities.dsSearch.DataSet.Prior;
          sJobCheckToday := FieldValues['CalendarDays'];
          dmMfgQuantities.dsSearch.DataSet.Prior;
          sJobReviewToday := FieldValues['CalendarDays'];
          end;
           //get TOMORROWS date from calendar
          with dmMfgQuantities.qrySearch do begin
          Close;
          sql.Clear;
          sql.Add('SELECT TOP('+sJobPrep+')CalendarDays FROM Calendar WHERE OfficeWorkDays like ''Workday'' AND CalendarDays >= '''+sTomorrow+''' ');
          Open;
          dmMfgQuantities.dsSearch.DataSet.Last;
          sJobPrepTom := FieldValues['CalendarDays'];
          dmMfgQuantities.dsSearch.DataSet.Prior;
          sJobEngTom := FieldValues['CalendarDays'];
          dmMfgQuantities.dsSearch.DataSet.Prior;
          sJobCheckTom := FieldValues['CalendarDays'];
          dmMfgQuantities.dsSearch.DataSet.Prior;
          sJobReviewTom := FieldValues['CalendarDays'];
          end;
     end;

  //SET DOORS ORDER TODAY
  sDoorsToday := DateToStr(Now);
  with dmMfgQuantities.qrySearch do begin
    Close;
    sql.Clear;
    sql.Add('SELECT TOP(1)CalendarDays FROM Calendar WHERE ((OfficeWorkDays like ''Workday'') OR (OfficeWorkDays like ''Closure'')) AND CalendarDays >= '''+sDoorsToday+''' ');
    Open;
    sDoorsToday := FieldValues['CalendarDays'];
    end;
  //SET TOMORROW
  with dmMfgQuantities.qrySearch do begin
    Close;
    sql.Clear;
    sql.Add('SELECT TOP(2)CalendarDays FROM Calendar WHERE ((OfficeWorkDays like ''Workday'') OR (OfficeWorkDays like ''Closure'')) AND CalendarDays >= '''+sDoorsToday+''' ');
    Open;
    dmMfgQuantities.dsSearch.DataSet.Last;
    sDoorsTom := FieldValues['CalendarDays'];
    end;

  //FIND Doors Variable for Doors Ordered Highlights
  with dmMfgQuantities.qrySearch do begin
    Close;
    sql.Clear;
    sql.Add('SELECT TOP 1 OrderDoors FROM Calendar WHERE CalendarDays >= '''+sDoorsToday+''' ');
    Open;
    sOrderDoors := VarNullToString(FieldValues['OrderDoors']);
  end;
  with dmMfgQuantities.qrySearch do begin
    Close;
    sql.Clear;
    sql.Add('SELECT TOP 1 OrderDoors FROM Calendar WHERE CalendarDays >= '''+sDoorsTom+''' ');
    Open;
    sOrderDoorsTom := VarNullToString(FieldValues['OrderDoors']);
  end;

  //FIND Doors Variable for Doors Ordered Highlights
  with dmMfgQuantities.qrySearch do begin
    Close;
    sql.Clear;
    sql.Add('SELECT OrderDoors FROM Calendar WHERE CalendarDays = '''+sDoorsToday+''' ');
    Open;
    sOrderDoors := VarNullToString(FieldValues['OrderDoors']);
  end;
  with dmMfgQuantities.qrySearch do begin
    Close;
    sql.Clear;
    sql.Add('SELECT OrderDoors FROM Calendar WHERE CalendarDays = '''+sDoorsTom+''' ');
    Open;
    sOrderDoorsTom := VarNullToString(FieldValues['OrderDoors']); 
  end;

end;


procedure TfrmMfgQuantities.UpdateMasterScheduleHeadings(const aView: TcxGridDBTableView);
var
  I: integer;
  iCaption : integer;
begin
  for I := 0 to aView.ColumnCount - 1 do
  begin
    if Pos('CAPTION',UpperCase(aView.Columns[I].Caption)) > 0 then
    begin
      iCaption := StrToIntDef(StringReplace(aView.Columns[I].Caption,'Caption','',[rfIgnoreCase]),0);
      if iCaption > 0 then
      begin
        aView.Columns[I].Caption := GetCaption(iCaption);
      end;
    end;
  end;
end;

procedure TfrmMfgQuantities.GetTaskRanges2;
begin
  with dmMfgQuantities.qryTaskRanges do
  begin
     Close;
     sql.Clear;
     sql.Add('SELECT * FROM Manuf_Reference_Labor WHERE LaborID = '''+sLaborID+''' ');
     Open;
     sStart  := VarNullToString(FieldValues['StartRange']);
     sEnd    := '0'; // VarNullToString(FieldValues['EndRange']);
     sLate   := '0'; // VarNullToString(FieldValues['LateRange']);
  end;
end;

procedure TfrmMfgQuantities.GetTodaysCommittedDelvDate;
begin
  lbTodaysCommittedDeliveryDate.Caption := '';
  qryTodaysCommittedDeliveryDate.Close;
  qryTodaysCommittedDeliveryDate.Open;
  lbTodaysCommittedDeliveryDate.Caption :=
    FormatDateTime('MM/DD/YY',qryTodaysCommittedDeliveryDate.FieldByName('TodaysCommittedDeliveryDate').AsDateTime);
  qryTodaysCommittedDeliveryDate.Close;
end;

procedure TfrmMfgQuantities.GetTodaysHours;
begin
  //Todays work hours
  with dmMfgQuantities.qrySearch do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT TOP(1)StartRange, EndRange FROM Calendar WHERE OfficeWorkDays like ''Workday'' AND CalendarDays >= '''+sToday+''' ');
    Open;
    sStart := VarNullToString(FieldValues['StartRange']);
    sEnd   := VarNullToString(FieldValues['EndRange']);
  end;
end;

procedure TfrmMfgQuantities.GetTomsHours;
begin
    //Tomorrows work hours
    with dmMfgQuantities.qrySearch do begin
    Close;
    sql.Clear;
    sql.Add('SELECT TOP(1)StartRange, EndRange  FROM Calendar WHERE OfficeWorkDays like ''Workday'' AND CalendarDays >= '''+sTomorrow+''' ');
    Open;
    sStart  := VarNullToString(FieldValues['StartRange']);
    sEnd    := VarNullToString(FieldValues['EndRange']);
    end;
end;

function TfrmMfgQuantities.GetTaskDepartment(const aID: integer;
  var aPercent: string): String;
begin
  Result := '';
  qryTaskDepartment.Close;
  qryTaskDepartment.Parameters.ParamByName('ID').Value := aID;
  qryTaskDepartment.Open;
  if qryTaskDepartment.RecordCount = 1 then
  begin
    Result := qryTaskDepartment.FieldByName('TaskDepartment').AsString;
    aPercent := qryTaskDepartment.FieldByName('ProductivityPercent').AsString;
  end;
end;

procedure TfrmMfgQuantities.GetTaskRanges;
begin
  with dmMfgQuantities.qryTaskRanges do begin
     Close;
     sql.Clear;
     sql.Add('SELECT * FROM Manuf_Reference_Labor WHERE Department like '''+sDepartment+''' AND Task_Group like '''+sTask+''' ');
     Open;
     sStart  := FieldValues['StartRange'];
     sEnd    := '0'; //  VarNullToString(FieldValues['EndRange']);
     sLate   := '0'; // VarNullToString(FieldValues['LateRange']);
  end;
end;

procedure TfrmMfgQuantities.GetFormTaskRanges;
begin
  with dmMfgQuantities.qryTaskRanges do begin
     Close;
     sql.Clear;
     sql.Add('SELECT * FROM Manuf_Reference_Labor WHERE Department like '''+sDepartment+''' AND Task_Type like '''+sTask+''' ');
     Open;
     sStart  := FieldValues['StartRange'];
     sEnd    := '0'; //  VarNullToString(FieldValues['EndRange']);
     sLate   := '0'; //  VarNullToString(FieldValues['LateRange']);
  end;
end;

procedure TfrmMfgQuantities.GetMTOItems1Click(Sender: TObject);
var
  frmMTOGetItems: TfrmMTOGetItems;
begin
  inherited;
  frmMTOGetItems := TfrmMTOGetItems.Create(Self);
  try
    frmMTOGetItems.ShowModal;
  finally
    frmMTOGetItems.Release;
  end;
end;

procedure TfrmMfgQuantities.GetRevenue;
begin
  qryRevenue.Close;
  qryRevenue.Open;
  if qryRevenue.RecordCount = 1 then
  begin
    btnRevenue.Caption :=
      'MFG '+
        FormatDateTime('mm/dd',qryRevenue.FieldByName('StartDate').AsDateTime)+'-'+
         FormatDateTime('mm/dd', qryRevenue.FieldByName('EndDate').AsDateTime)+' Revenue '+
          Format('$%.0n', [qryRevenue.FieldByName('FinalizedSalesAmount').AsCurrency]);
  end;
end;

procedure TfrmMfgQuantities.GetDeptRanges;
begin
  with dmMfgQuantities.qrySearch do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Manuf_Reference_Labor WHERE Department like ''Master Schedule'' AND Task_Code like  '''+sDept+'''  ');
    Open;
    sDeptStart   := VarNullToString(FieldValues['StartRange']);
    sLate        := '0'; //  VarNullToString(FieldValues['LateRange']);
  end;
end;

procedure TfrmMfgQuantities.GetDoorOrderDate;
begin
  qryDoorOrderDate.Close;
  qryDoorOrderDate.Open;
  if qryDoorOrderDate.FieldByName('CalcOrderDoors').IsNull then
  begin
    Label1.Caption := 'Next Door Order Date';
    FormatDateTime('MM/DD/YY',qryDoorOrderDate.FieldByName('CalcOrderDoors').AsDateTime);
  end
  else
  begin
    Label1.Caption := 'Todays Door Order Date';
    lbDoorOrderDate.Caption :=
    FormatDateTime('MM/DD/YY',qryDoorOrderDate.FieldByName('CalcOrderDoors').AsDateTime);
  end;
  qryDoorOrderDate.Close;
end;

procedure TfrmMfgQuantities.gvCDRCDR_CustomItems_PercentComplete2GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

procedure TfrmMfgQuantities.gvCDRCDR_DoorBoring_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment  := 'Door';
  sTask        := 'Door Boring';
  sLaborID     := '22';
  GetTaskRanges2;
  sDoorBoringStart:= sStart;
  sDoorBoringEnd  := sEnd;
  sDoorBoringLate := sLate;

//    today or tomorrow?
  if bTomorrow then begin
    sDoorBoringStart := FloatToStr((StrToFloat(sDoorBoringStart)) + (StrToFloat(sHours)));
    sDoorBoringEnd := FloatToStr((StrToFloat(sDoorBoringEnd)) + (StrToFloat(sTomHours)));
    sDoorBoringLate := FloatToStr((StrToFloat(sDoorBoringLate)) + (StrToFloat(sTomHours)));
  end;

  GetTodaysHours;
  if bTomorrow then GetTomsHours;

//  CURRENT
  if ((ARecord.Values[gvCDRJobSchedule.Index] >= sDoorBoringStart) AND (ARecord.Values[gvCDRJobSchedule.Index] < sDoorBoringEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvCDRJobSchedule.Index] < sDoorBoringStart) AND (ARecord.Values[gvCDRJobSchedule.Index] >= sDoorBoringLate)
     AND (ARecord.Values[gvCDRCDR_DoorBoring_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
//  RED
  if ((ARecord.Values[gvCDRJobSchedule.Index] < sDoorBoringLate) AND (ARecord.Values[gvCDRCDR_DoorBoring_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvCDRCDR_DoorReceive_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment  := 'Door';
  sTask        := 'Door Receiving';
  sLaborID     := '21';
  GetTaskRanges2;
  sDoorReceivingStart:= sStart;
  sDoorReceivingEnd  := sEnd;
  sDoorReceivingLate := sLate;

    //today or tomorrow?
  if bTomorrow then begin
    sDoorReceivingStart := FloatToStr((StrToFloat(sDoorReceivingStart)) + (StrToFloat(sHours)));
    sDoorReceivingEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sDoorReceivingLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;

  //CURRENT
  if ((ARecord.Values[gvCDRJobSchedule.Index] >= sDoorReceivingStart) AND (ARecord.Values[gvCDRJobSchedule.Index] < sDoorReceivingEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvCDRJobSchedule.Index] < sDoorReceivingStart) AND (ARecord.Values[gvCDRJobSchedule.Index] >= sDoorReceivingLate)
     AND (ARecord.Values[gvCDRCDR_DoorReceive_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvCDRJobSchedule.Index] < sDoorReceivingStart) AND (ARecord.Values[gvCDRCDR_DoorReceive_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvCDRCDR_DoorSanding_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment  := 'Door';
  sTask        := 'Door Sanding';
  sLaborID     := '23';
  GetTaskRanges2;
  sDoorSandingStart:= sStart;
  sDoorSandingEnd  := sEnd;
  sDoorSandingLate := sLate;

    //today or tomorrow?
  if bTomorrow then begin
    sDoorSandingStart := FloatToStr((StrToFloat(sDoorSandingStart)) + (StrToFloat(sHours)));
    sDoorSandingEnd := FloatToStr((StrToFloat(sDoorSandingEnd)) + (StrToFloat(sTomHours)));
    sDoorSandingLate := FloatToStr((StrToFloat(sDoorSandingLate)) + (StrToFloat(sTomHours)));
  end;
//
//  GetTodaysHours;
//  if bTomorrow then GetTomsHours;
  
  //CURRENT
  if ((ARecord.Values[gvCDRJobSchedule.Index] >= sDoorSandingStart) AND (ARecord.Values[gvCDRJobSchedule.Index] < sDoorSandingEnd)) then AStyle := dmMfgQuantities.cxStyle2;
//  //YELLOW
  if ((ARecord.Values[gvCDRJobSchedule.Index] < sDoorSandingStart) AND (ARecord.Values[gvCDRJobSchedule.Index] >= sDoorSandingLate)
     AND (ARecord.Values[gvCDRCDR_DoorSanding_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvCDRJobSchedule.Index] < sDoorSandingLate) AND (ARecord.Values[gvCDRCDR_DoorSanding_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvCDRCDR_DovetailReceive_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment  := 'Custom & Door Receiving';
  sTask        := 'Dovetail Drawer Receiving';
  GetTaskRanges;
  sDoveReceivingStart:= sStart;
  sDoveReceivingEnd  := sEnd;
  sDoveReceivingLate := sLate;

    //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;

//  GetTodaysHours;
//  if bTomorrow then GetTomsHours;

  //CURRENT
  if ((ARecord.Values[gvCDRJobSchedule.Index] >= sStart) AND (ARecord.Values[gvCDRJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
//  //YELLOW
  if ((ARecord.Values[gvCDRJobSchedule.Index] < sStart) AND (ARecord.Values[gvCDRJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvCDRCDR_DovetailReceive_RemainingQty.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvCDRJobSchedule.Index] < sLate) AND (ARecord.Values[gvCDRCDR_DovetailReceive_RemainingQty.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvCDRConstruction_TypeStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var sConstructionType : String;
begin
  inherited;
  sConstructionType := VarNullToString(ARecord.Values[gvCDRConstruction_Type.Index]);
  if AnsiContainsText(sConstructionType, 'frameless') then AStyle := dmMfgQuantities.cxStyle3;  //yellow
  if AnsiContainsText(sConstructionType, 'samples') then AStyle := dmMfgQuantities.cxStyle12;  //red
end;

procedure TfrmMfgQuantities.gvCDROrdersStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (ARecord.Values[gvCDRWeekDays.Index]) = 'Monday' then  AStyle := dmMfgQuantities.styMonday;
  if (ARecord.Values[gvCDRWeekDays.Index]) = 'Tuesday' then  AStyle := dmMfgQuantities.styTuesday;
  if (ARecord.Values[gvCDRWeekDays.Index]) = 'Wednesday' then  AStyle := dmMfgQuantities.styWednesday;
  if (ARecord.Values[gvCDRWeekDays.Index]) = 'Thursday' then  AStyle := dmMfgQuantities.styThursday;
  if (ARecord.Values[gvCDRWeekDays.Index]) = 'Friday' then  AStyle := dmMfgQuantities.styFriday;
  if (ARecord.Values[gvCDRWeekDays.Index]) = 'Saturday' then  AStyle := dmMfgQuantities.stySaturday;

end;

procedure TfrmMfgQuantities.gvCDRPlanned_Shipped_DateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var sOne, sTwo, sThree, sFour, sFive, sSix : String; sGray, sRed, sOrange, sYellow, sBlue : String;
begin
  inherited;

  sToday := DateToStr(Now);

  with dmMfgQuantities.qrySearch do begin
    Close;
    sql.Clear;
    sql.Add('SELECT TOP(5) CalendarDays FROM CALENDAR WHERE ((CalendarDays >= '''+sToday+''') AND (OfficeWorkdays = ''Workday'')) ');
    Open;
    First;
    sOne   := DateToStr(FieldValues['CalendarDays']);
    Next;
    sTwo   := DateToStr(FieldValues['CalendarDays']);
    Next;
    sThree := DateToStr(FieldValues['CalendarDays']);
    Next;
    sFour  := DateToStr(FieldValues['CalendarDays']);
    Next;
    sFive  := DateToStr(FieldValues['CalendarDays']);
    Next;
    sSix   := DateToStr(FieldValues['CalendarDays']);
  end;

  //add 1 day if tomorrow?
  if bTomorrow then begin
    sGray   := sTwo;
    sRed    := sThree;
    sOrange := sFour;
    sYellow := sFive;
    sBlue   := sSix;
  end
  else begin
    sGray   := sOne;
    sRed    := sTwo;
    sOrange := sThree;
    sYellow := sFour;
    sBlue   := sFive;
  end;

  if (ARecord.Values[gvCDRCommitted_Delivery_Date.Index] <= sBlue) AND (ARecord.Values[gvCDRCommitted_Delivery_Date.Index] >= sYellow) then AStyle := dmMfgQuantities.cxStyle14; //blue
  if (ARecord.Values[gvCDRCommitted_Delivery_Date.Index] <= sYellow)  then AStyle := dmMfgQuantities.cxStyle3; //yellow
  if (ARecord.Values[gvCDRCommitted_Delivery_Date.Index] <= sOrange) then AStyle := dmMfgQuantities.cxStyle10;  //orange
  if (ARecord.Values[gvCDRCommitted_Delivery_Date.Index] <= sRed) then AStyle := dmMfgQuantities.cxStyle1; //red
  if (ARecord.Values[gvCDRCommitted_Delivery_Date.Index] <= sGray) then AStyle := dmMfgQuantities.cxStyle11;  //gray
end;

procedure TfrmMfgQuantities.gvCustomCDR_CustomItems_Hours_TotalGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText <> '' then AText := AText + {+#13+#10+} ' Hrs';
end;

procedure TfrmMfgQuantities.gvCustomCDR_CustomItems_Hours_TotalStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment  := 'Custom';
  sTask        := 'Custom Items';
  sLaborID     := '26';
  GetTaskRanges2;
  sCustomItemsStart:= sStart;
  sCustomItemsEnd  := sEnd;
  sCustomItemsLate := sLate;

    //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;
//  GetTodaysHours;
//  if bTomorrow then GetTomsHours;

  //CURRENT
  if ((ARecord.Values[gvCustomJobSchedule.Index] >= sStart) AND (ARecord.Values[gvCustomJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvCustomJobSchedule.Index] < sStart) AND (ARecord.Values[gvCustomJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvCustomCDR_CustomItems_Hours_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvCustomJobSchedule.Index] < sLate) AND (ARecord.Values[gvCustomCDR_CustomItems_Hours_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvCustomCommitted_Delivery_DateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var sOne, sTwo, sThree, sFour, sFive, sSix : String; sGray, sRed, sOrange, sYellow, sBlue : String;
begin
  inherited;

  sToday := DateToStr(Now);

  with dmMfgQuantities.qrySearch do begin
    Close;
    sql.Clear;
    sql.Add('SELECT TOP(5) CalendarDays FROM CALENDAR WHERE ((CalendarDays >= '''+sToday+''') AND (OfficeWorkdays = ''Workday'')) ');
    Open;
    First;
    sOne   := DateToStr(FieldValues['CalendarDays']);
    Next;
    sTwo   := DateToStr(FieldValues['CalendarDays']);
    Next;
    sThree := DateToStr(FieldValues['CalendarDays']);
    Next;
    sFour  := DateToStr(FieldValues['CalendarDays']);
    Next;
    sFive  := DateToStr(FieldValues['CalendarDays']);
    Next;
    sSix   := DateToStr(FieldValues['CalendarDays']);
  end;

  //add 1 day if tomorrow?
  if bTomorrow then begin
    sGray   := sTwo;
    sRed    := sThree;
    sOrange := sFour;
    sYellow := sFive;
    sBlue   := sSix;
  end
  else begin
    sGray   := sOne;
    sRed    := sTwo;
    sOrange := sThree;
    sYellow := sFour;
    sBlue   := sFive;
  end;

  if (ARecord.Values[gvCustomCommitted_Delivery_Date.Index] <= sBlue) AND (ARecord.Values[gvCustomCommitted_Delivery_Date.Index] >= sYellow) then AStyle := dmMfgQuantities.cxStyle14;
  if (ARecord.Values[gvCustomCommitted_Delivery_Date.Index] <= sYellow) then AStyle := dmMfgQuantities.cxStyle3; //yellow
  if (ARecord.Values[gvCustomCommitted_Delivery_Date.Index] <= sOrange) then AStyle := dmMfgQuantities.cxStyle10;  //orange
  if (ARecord.Values[gvCustomCommitted_Delivery_Date.Index] <= sRed) then AStyle := dmMfgQuantities.cxStyle1; //red
  if (ARecord.Values[gvCustomCommitted_Delivery_Date.Index] <= sGray) then AStyle := dmMfgQuantities.cxStyle11;  //gray
end;

procedure TfrmMfgQuantities.gvCustomConstruction_TypeStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var sConstructionType : String;
begin
  inherited;
  sConstructionType := VarNullToString(ARecord.Values[gvCustomConstruction_Type.Index]);
  if AnsiContainsText(sConstructionType, 'frameless') then AStyle := dmMfgQuantities.cxStyle3;  //yellow
  if AnsiContainsText(sConstructionType, 'samples') then AStyle := dmMfgQuantities.cxStyle12;  //red
end;

procedure TfrmMfgQuantities.gvCustomFinishesDblClick(Sender: TObject);
var iRecordID, iFinishID : integer;
begin
  inherited;
  Screen.Cursor := crSQLWait;

  try
    if frmCustomFinishProcess = nil then
      Application.CreateForm(TfrmCustomFinishProcess, frmCustomFinishProcess);

      iRecordID := gvCustomFinishes.Controller.SelectedRecords[0].RecordIndex;
      iFinishID    := gvCustomFinishes.DataController.GetValue(iRecordID, gvCustomFinishesCC_ID.Index);

      with frmCustomFinishProcess do
      begin
        frmCustomFinishProcess.sCCID  := IntToStr(iFinishID);
        frmCustomFinishProcess.ShowModal;
      end;

  finally
    FreeAndNil(frmCustomFinishProcess);
  end;


  PCTRefreshButton1.Click;
  PCTExpandAll1.Click;
  Screen.Cursor := crDefault;

//    dmMfgQuantities.qryMainScheduling.Close;
//    dmMfgQuantities.qryMainScheduling.Open;
//    gvMainSchedule.DataController.DataSet.Locate('JobID', sJobID,[]);
//    PCTExpandAll1.Click;

end;

procedure TfrmMfgQuantities.gvCustomFinishesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if AItem = gvCustomFinishesFormula_Link then AAllow := True else AAllow := False;

end;

procedure TfrmMfgQuantities.gvFaceFrameConstruction_TypeStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var sConstructionType : String;
begin
  inherited;
  sConstructionType := VarNullToString(ARecord.Values[gvFaceFrameConstruction_Type.Index]);
  if AnsiContainsText(sConstructionType, 'frameless') then AStyle := dmMfgQuantities.cxStyle3;  //yellow
  if AnsiContainsText(sConstructionType, 'samples') then AStyle := dmMfgQuantities.cxStyle12;  //red
end;

procedure TfrmMfgQuantities.gvFaceFrameCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmMfgQuantities.gvFaceFrameFF_AssemblePanels_PercentCompleteStylesGetContentSty(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment  := 'Face Frame';
  sTask        := 'Assemble & Detail Panels';
  GetFormTaskRanges;
  sCutGlueStart := sStart;
  sCutGlueEnd := sEnd;
  sCutGlueLate := sLate;

    //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;

  //CURRENT
  if ((ARecord.Values[gvFaceFrameJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFaceFrameJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
//  //YELLOW
  if ((ARecord.Values[gvFaceFrameJobSchedule.Index] < sStart) AND (ARecord.Values[gvFaceFrameJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvFaceFrameFF_AssemblePanels_RemainingQty.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvFaceFrameJobSchedule.Index] < sLate) AND (ARecord.Values[gvFaceFrameFF_AssemblePanels_RemainingQty.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvFaceFrameFF_AssemblePanels_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment   := 'Face Frame';
  sLaborID      := '25';
  GetTaskRanges2;
  sCutGlueStart := sStart;
  sCutGlueEnd := sEnd;
  sCutGlueLate := sLate;

    //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;

  //CURRENT
  if ((ARecord.Values[gvFaceFrameJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFaceFrameJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //RED
  if ((ARecord.Values[gvFaceFrameJobSchedule.Index] < sLate) AND (ARecord.Values[gvFaceFrameFF_AssemblePanels_RemainingQty.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvFaceFrameFF_Assembly_RemainingGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText <> '' then AText := AText + {+#13+#10+} ' Pcs';
end;

procedure TfrmMfgQuantities.gvFaceFrameFF_Assembly_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment  := 'Face Frame';
  sTask        := 'Assembly';
  sLaborID      := '8';
  GetTaskRanges2;
  sAssemblyStart := sStart;
  sAssemblyEnd := sEnd;
  sAssemblyLate := sLate;

    //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;
//  GetTodaysHours;
//  if bTomorrow then GetTomsHours;

  //CURRENT
  if ((ARecord.Values[gvFaceFrameJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFaceFrameJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
//  //YELLOW
  if ((ARecord.Values[gvFaceFrameJobSchedule.Index] < sStart) AND (ARecord.Values[gvFaceFrameJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvFaceFrameFF_Assembly_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvFaceFrameJobSchedule.Index] < sLate) AND (ARecord.Values[gvFaceFrameFF_Assembly_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvFaceFrameFF_BeadedOpenings_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment  := 'Face Frame';
  sTask        := 'Beaded Openings';
  sLaborID      := '9';
  GetTaskRanges2;
  sBeadedOpeningsStart := sStart;
  sBeadedOpeningsEnd := sEnd;
  sBeadedOpeningsLate := sLate;

    //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;

//  GetTodaysHours;
//  if bTomorrow then GetTomsHours;

  //CURRENT
  if ((ARecord.Values[gvFaceFrameJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFaceFrameJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
//  //YELLOW
  if ((ARecord.Values[gvFaceFrameJobSchedule.Index] < sStart) AND (ARecord.Values[gvFaceFrameJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvFaceFrameFF_BeadedOpenings_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvFaceFrameJobSchedule.Index] < sLate) AND (ARecord.Values[gvFaceFrameFF_BeadedOpenings_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvFaceFrameFF_Cutting_PercentCompleteGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
  if AText = '0%' then AText := '';
end;

procedure TfrmMfgQuantities.gvFaceFrameFF_Cutting_RemainingGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText <> '' then AText := AText + {+#13+#10+} ' Lf';
end;

procedure TfrmMfgQuantities.gvFaceFrameFF_Cutting_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment  := 'Face Frame';
  sTask        := 'Cutting';
  sLaborID     := '6';
  GetTaskRanges2;
  sCuttingStart:= sStart;
  sCuttingEnd  := sEnd;
  sCuttingLate := sLate;

  //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;
//
//  GetTodaysHours;
//  if bTomorrow then GetTomsHours;

    //CURRENT
  if ((ARecord.Values[gvFaceFrameJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFaceFrameJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
//  //YELLOW
  if ((ARecord.Values[gvFaceFrameJobSchedule.Index] < sStart) AND (ARecord.Values[gvFaceFrameJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvFaceFrameFF_Cutting_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvFaceFrameJobSchedule.Index] < sLate) AND (ARecord.Values[gvFaceFrameFF_Cutting_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvFaceFrameFF_Kitting_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment  := 'Face Frame';
  sTask        := 'Kitting';
  sLaborID      := '7';
  GetTaskRanges2;
  sKittingStart := sStart;
  sKittingEnd := sEnd;
  sKittingLate := sLate;

    //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;
//  GetTodaysHours;
//  if bTomorrow then GetTomsHours;
  //CURRENT
  if ((ARecord.Values[gvFaceFrameJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFaceFrameJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
//  //YELLOW
  if ((ARecord.Values[gvFaceFrameJobSchedule.Index] < sStart) AND (ARecord.Values[gvFaceFrameJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvFaceFrameFF_Kitting_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvFaceFrameJobSchedule.Index] < sLate) AND (ARecord.Values[gvFaceFrameFF_Kitting_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvFaceFrameFF_ShakerPanels_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment  := 'Face Frame';
  sTask        := 'Shaker Panels';
  sLaborID      := '12';
  GetTaskRanges2;
  sShakerPanelsStart := sStart;
  sShakerPanelsEnd := sEnd;
  sShakerPanelsLate := sLate;

    //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;
//  GetTodaysHours;
//  if bTomorrow then GetTomsHours;
  //CURRENT
  if ((ARecord.Values[gvFaceFrameJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFaceFrameJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW//
  if ((ARecord.Values[gvFaceFrameJobSchedule.Index] < sStart) AND (ARecord.Values[gvFaceFrameJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvFaceFrameFF_ShakerPanels_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvFaceFrameJobSchedule.Index] < sLate) AND (ARecord.Values[gvFaceFrameFF_ShakerPanels_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvFaceFrameMiscTasksPercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment  := 'Face Frame';
//  sTask        := 'Flutes';
  sLaborID      := '13';
  GetTaskRanges2;
  sFlutesStart := sStart;
  sFlutesEnd := sEnd;
  sFlutesLate := sLate;

    //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;

  //CURRENT
  if ((ARecord.Values[gvFaceFrameJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFaceFrameJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvFaceFrameJobSchedule.Index] < sStart) AND (ARecord.Values[gvFaceFrameJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvFaceFrameFF_Misc_RemainingQty.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvFaceFrameJobSchedule.Index] < sLate) AND (ARecord.Values[gvFaceFrameFF_Misc_RemainingQty.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvFaceFrameMiscTasksTotalTaskHoursGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText <> '' then AText := AText + {+#13+#10+} ' Hrs';
  if AText = '' then AText := '0.0 Hrs';
end;

procedure TfrmMfgQuantities.gvFaceFrameOldFF_Cutting_PercentCompleteGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

procedure TfrmMfgQuantities.gvFaceFrameOrdersStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
// Color order field by the day of the week
  if (ARecord.Values[gvFaceFrameWeekDays.Index]) = 'Monday' then  AStyle := dmMfgQuantities.styMonday;
  if (ARecord.Values[gvFaceFrameWeekDays.Index]) = 'Tuesday' then  AStyle := dmMfgQuantities.styTuesday;
  if (ARecord.Values[gvFaceFrameWeekDays.Index]) = 'Wednesday' then  AStyle := dmMfgQuantities.styWednesday;
  if (ARecord.Values[gvFaceFrameWeekDays.Index]) = 'Thursday' then  AStyle := dmMfgQuantities.styThursday;
  if (ARecord.Values[gvFaceFrameWeekDays.Index]) = 'Friday' then  AStyle := dmMfgQuantities.styFriday;
  if (ARecord.Values[gvFaceFrameWeekDays.Index]) = 'Saturday' then  AStyle := dmMfgQuantities.stySaturday;
end;

procedure TfrmMfgQuantities.gvFaceFramePlanned_Shipped_DateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var sOne, sTwo, sThree, sFour, sFive, sSix : String; sGray, sRed, sOrange, sYellow, sBlue : String;
begin
  inherited;

  sToday := DateToStr(Now);

  with dmMfgQuantities.qrySearch do begin
    Close;
    sql.Clear;
    sql.Add('SELECT TOP(5) CalendarDays FROM CALENDAR WHERE ((CalendarDays >= '''+sToday+''') AND (OfficeWorkdays = ''Workday'')) ');
    Open;
    First;
    sOne   := DateToStr(FieldValues['CalendarDays']);
    Next;
    sTwo   := DateToStr(FieldValues['CalendarDays']);
    Next;
    sThree := DateToStr(FieldValues['CalendarDays']);
    Next;
    sFour  := DateToStr(FieldValues['CalendarDays']);
    Next;
    sFive  := DateToStr(FieldValues['CalendarDays']);
    Next;
    sSix   := DateToStr(FieldValues['CalendarDays']);
  end;

  //add 1 day if tomorrow?
  if bTomorrow then begin
    sGray   := sTwo;
    sRed    := sThree;
    sOrange := sFour;
    sYellow := sFive;
    sBlue   := sSix;
  end
  else begin
    sGray   := sOne;
    sRed    := sTwo;
    sOrange := sThree;
    sYellow := sFour;
    sBlue   := sFive;
  end;

  if (ARecord.Values[gvFaceFrameCommitted_Delivery_Date.Index] <= sBlue) AND (ARecord.Values[gvFaceFrameCommitted_Delivery_Date.Index] >= sYellow) then AStyle := dmMfgQuantities.cxStyle14;
  if (ARecord.Values[gvFaceFrameCommitted_Delivery_Date.Index] <= sYellow)then AStyle := dmMfgQuantities.cxStyle3; //yellow
  if (ARecord.Values[gvFaceFrameCommitted_Delivery_Date.Index] <= sOrange) then AStyle := dmMfgQuantities.cxStyle10;  //orange
  if (ARecord.Values[gvFaceFrameCommitted_Delivery_Date.Index] <= sRed) then AStyle := dmMfgQuantities.cxStyle1; //red
  if (ARecord.Values[gvFaceFrameCommitted_Delivery_Date.Index] <= sGray) then AStyle := dmMfgQuantities.cxStyle11;  //gray
end;

procedure TfrmMfgQuantities.gvFinalAssemblyConstruction_TypeStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var sConstructionType : String;
begin
  inherited;
  sConstructionType := VarNullToString(ARecord.Values[gvFinalAssemblyConstruction_Type.Index]);
  if AnsiContainsText(sConstructionType, 'frameless') then AStyle := dmMfgQuantities.cxStyle3;  //yellow
  if AnsiContainsText(sConstructionType, 'samples') then AStyle := dmMfgQuantities.cxStyle12;  //red
end;

procedure TfrmMfgQuantities.gvFinalAssemblyFinal_CabinetBoxAssy_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment  := 'Final Assembly';
  sLaborID     := '233';
  GetTaskRanges2;
  sEuroBoxStart := sStart;
  sEuroBoxEnd   := sEnd;
  sEuroBoxLate  := sLate;

      //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;

  //CURRENT
  if ((ARecord.Values[gvFinalAssemblyJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFinalAssemblyJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //RED
  if ((ARecord.Values[gvFinalAssemblyJobSchedule.Index] < sStart) AND (ARecord.Values[gvFinalAssemblyFinal_CabinetBoxAssy_RemainingQty.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;

end;

procedure TfrmMfgQuantities.gvFinalAssemblyFinal_DovetailReceive_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment  := 'Final Assembly';
  sTask        := 'Dovetail Drawer Receiving';
  sLaborID     := '302';
  GetTaskRanges2;
  sDoveReceivingStart:= sStart;
  sDoveReceivingEnd  := sEnd;
  sDoveReceivingLate := sLate;

    //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;
//  GetTodaysHours;
//  if bTomorrow then GetTomsHours;
  //CURRENT
  if ((ARecord.Values[gvFinalAssemblyJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFinalAssemblyJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFinalAssemblyJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvFinalAssemblyJobSchedule.Index] < sStart) AND (ARecord.Values[gvFinalAssemblyJobSchedule.Index] < sEnd) AND (ARecord.Values[gvFinalAssemblyFinal_DovetailReceive_RemainingQty.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvFinalAssemblyJobSchedule.Index] < sStart) AND (ARecord.Values[gvFinalAssemblyJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvFinalAssemblyFinal_DovetailReceive_RemainingQty.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvFinalAssemblyJobSchedule.Index] < sLate) AND (ARecord.Values[gvFinalAssemblyFinal_DovetailReceive_RemainingQty.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvFinalAssemblyFinal_DrawerBox_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment  := 'Final Assembly';
  sTask        := 'Drawer Box Assembly';
  sLaborID     := '60';
  GetTaskRanges2;
  sDrawerBoxStart:= sStart;
  sDrawerBoxEnd  := sEnd;
  sDrawerBoxLate := sLate;

      //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;
//  GetTodaysHours;
//  if bTomorrow then GetTomsHours;
  //CURRENT
  if ((ARecord.Values[gvFinalAssemblyJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFinalAssemblyJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
//  //YELLOW
  if ((ARecord.Values[gvFinalAssemblyJobSchedule.Index] < sStart) AND (ARecord.Values[gvFinalAssemblyJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvFinalAssemblyFinal_DrawerBox_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvFinalAssemblyJobSchedule.Index] < sLate) AND (ARecord.Values[gvFinalAssemblyFinal_DrawerBox_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvFinalAssemblyFinal_DrawerFaceSlide_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment  := 'Final Assembly';
  sTask        := 'Drawer Face & Slide Assembly';
  sLaborID     := '61';
  GetTaskRanges2;
  sDrawerFaceStart:= sStart;
  sDrawerFaceEnd  := sEnd;
  sDrawerFaceLate := sLate;

      //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;
//  GetTodaysHours;
//  if bTomorrow then GetTomsHours;
  //CURRENT
  if ((ARecord.Values[gvFinalAssemblyJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFinalAssemblyJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvFinalAssemblyJobSchedule.Index] < sStart) AND (ARecord.Values[gvFinalAssemblyJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvFinalAssemblyFinal_DrawerFaceSlide_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvFinalAssemblyJobSchedule.Index] < sLate) AND (ARecord.Values[gvFinalAssemblyFinal_DrawerFaceSlide_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvFinalAssemblyFinal_DrawerInstall_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment  := 'Final Assembly';
  sTask        := 'Drawer Install';
  sLaborID     := '62';
  GetTaskRanges2;
  sDrawerInstallStart:= sStart;
  sDrawerInstallEnd  := sEnd;
  sDrawerInstallLate := sLate;

      //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;
//  GetTodaysHours;
//  if bTomorrow then GetTomsHours;
  //CURRENT
  if ((ARecord.Values[gvFinalAssemblyJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFinalAssemblyJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  ////YELLOW
  if ((ARecord.Values[gvFinalAssemblyJobSchedule.Index] < sStart) AND (ARecord.Values[gvFinalAssemblyJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvFinalAssemblyFinal_DrawerInstall_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvFinalAssemblyJobSchedule.Index] < sLate) AND (ARecord.Values[gvFinalAssemblyFinal_DrawerInstall_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvFinalAssemblyFinal_FinalInspection_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment  := 'Final Assembly';
  sTask        := 'Final Inspection';
  sLaborID     := '64';
  GetTaskRanges2;
  sFinalInspectionStart:= sStart;
  sFinalInspectionEnd  := sEnd;
  sFinalInspectionLate := sLate;

  //today or tomorrow?
  if bTomorrow then begin
    sStart     := FloatToStr((StrToFloat(frmMfgQuantities.sFinalInspectionStart)) + (StrToFloat(sHours)));
    sEnd       := FloatToStr((StrToFloat(frmMfgQuantities.sFinalInspectionEnd)) + (StrToFloat(sTomHours)));
    sLate      := FloatToStr((StrToFloat(frmMfgQuantities.sFinalInspectionLate)) + (StrToFloat(sTomHours)));
  end;
//  GetTodaysHours;
//  if bTomorrow then GetTomsHours;
  //CURRENT
  if ((ARecord.Values[gvFinalAssemblyJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFinalAssemblyJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvFinalAssemblyJobSchedule.Index] < sStart) AND (ARecord.Values[gvFinalAssemblyJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvFinalAssemblyFinal_FinalInspection_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvFinalAssemblyJobSchedule.Index] < sLate) AND (ARecord.Values[gvFinalAssemblyFinal_FinalInspection_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvFinalAssemblyFinal_SpecialHardware_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment  := 'Final Assembly';
  sTask        := 'Special Hardware';
  sLaborID     := '65';
  GetTaskRanges2;
  sSpecialHardwareStart:= sStart;
  sSpecialHardwareEnd  := sEnd;
  sSpecialHardwareLate := sLate;

      //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;
//  GetTodaysHours;
//  if bTomorrow then GetTomsHours;
  //CURRENT
  if ((ARecord.Values[gvFinalAssemblyJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFinalAssemblyJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvFinalAssemblyJobSchedule.Index] < sStart) AND (ARecord.Values[gvFinalAssemblyJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvFinalAssemblyFinal_SpecialHardware_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvFinalAssemblyJobSchedule.Index] < sLate) AND (ARecord.Values[gvFinalAssemblyFinal_SpecialHardware_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvFinalAssemblyOrdersStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  //Color order field by the day of the week
  if (ARecord.Values[gvFinalAssemblyWeekDays.Index]) = 'Monday' then  AStyle := dmMfgQuantities.styMonday;
  if (ARecord.Values[gvFinalAssemblyWeekDays.Index]) = 'Tuesday' then  AStyle := dmMfgQuantities.styTuesday;
  if (ARecord.Values[gvFinalAssemblyWeekDays.Index]) = 'Wednesday' then  AStyle := dmMfgQuantities.styWednesday;
  if (ARecord.Values[gvFinalAssemblyWeekDays.Index]) = 'Thursday' then  AStyle := dmMfgQuantities.styThursday;
  if (ARecord.Values[gvFinalAssemblyWeekDays.Index]) = 'Friday' then  AStyle := dmMfgQuantities.styFriday;
  if (ARecord.Values[gvFinalAssemblyWeekDays.Index]) = 'Saturday' then  AStyle := dmMfgQuantities.stySaturday;
end;

procedure TfrmMfgQuantities.gvFinalAssemblyPlanned_Shipped_DateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var sOne, sTwo, sThree, sFour, sFive, sSix : String; sGray, sRed, sOrange, sYellow, sBlue : String;
begin
  inherited;

  sToday := DateToStr(Now);

  with dmMfgQuantities.qrySearch do begin
    Close;
    sql.Clear;
    sql.Add('SELECT TOP(5) CalendarDays FROM CALENDAR WHERE ((CalendarDays >= '''+sToday+''') AND (OfficeWorkdays = ''Workday'')) ');
    Open;
    First;
    sOne   := DateToStr(FieldValues['CalendarDays']);
    Next;
    sTwo   := DateToStr(FieldValues['CalendarDays']);
    Next;
    sThree := DateToStr(FieldValues['CalendarDays']);
    Next;
    sFour  := DateToStr(FieldValues['CalendarDays']);
    Next;
    sFive  := DateToStr(FieldValues['CalendarDays']);
    Next;
    sSix   := DateToStr(FieldValues['CalendarDays']);
  end;

  //add 1 day if tomorrow?
  if bTomorrow then begin
    sGray   := sTwo;
    sRed    := sThree;
    sOrange := sFour;
    sYellow := sFive;
    sBlue   := sSix;
  end
  else begin
    sGray   := sOne;
    sRed    := sTwo;
    sOrange := sThree;
    sYellow := sFour;
    sBlue   := sFive;
  end;

  if (ARecord.Values[gvFinalAssemblyCommitted_Delivery_Date.Index] <= sBlue) AND (ARecord.Values[gvFinalAssemblyCommitted_Delivery_Date.Index] >= sYellow) then AStyle := dmMfgQuantities.cxStyle14;
  if (ARecord.Values[gvFinalAssemblyCommitted_Delivery_Date.Index] <= sYellow)  then AStyle := dmMfgQuantities.cxStyle3; //yellow
  if (ARecord.Values[gvFinalAssemblyCommitted_Delivery_Date.Index] <= sOrange) then AStyle := dmMfgQuantities.cxStyle10;  //orange
  if (ARecord.Values[gvFinalAssemblyCommitted_Delivery_Date.Index] <= sRed) then AStyle := dmMfgQuantities.cxStyle1; //red
  if (ARecord.Values[gvFinalAssemblyCommitted_Delivery_Date.Index] <= sGray) then AStyle := dmMfgQuantities.cxStyle11;  //gray
end;

procedure TfrmMfgQuantities.gvFinishingQuantitiesCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(cxGrid1Level1.GridView).ItemCount - 1 do begin   // Iterate
    // by week tag = 1
      if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cGroupByWeek) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end //else
//        AViewInfo.Text := 'Week ending: (BLANK) ';
    end
    // by month tag = 2
    else if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cGroupByMonth) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then  begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end //else
//        AViewInfo.Text := 'Month ending: (BLANK) ';
    end
    // by quarter Tag=4
    else if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cGroupByQuarter) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
//      else
//        AViewInfo.Text := 'Qtr: (BLANK) ';
    end
    // by year Tag=3
    else if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cGroupByYear) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
//      else
//        AViewInfo.Text := 'Year: (BLANK) ';
    end;
  end;    // for
//  CustomCompareCustomDrawGroupCell(Sender, ACanvas, AViewInfo, ADone);
end;

procedure TfrmMfgQuantities.gvFinishingQuantitiesDblClick(Sender: TObject);
var iRecordID : Integer;
begin
  inherited;
  if gvFinishingQuantities.Controller.SelectedRecordCount < 1 then
    exit;
  Screen.Cursor := crSQLWait;
  try
    if frmMfgQuantitiesForm = nil then
      Application.CreateForm(TfrmMfgQuantitiesForm, frmMfgQuantitiesForm);

    iRecordID  := gvFinishingQuantities.Controller.SelectedRecords[0].RecordIndex;
    sJobID     := gvFinishingQuantities.DataController.GetValue(iRecordID, gvFinishingQuantitiesID.Index);

    with frmMfgQuantitiesForm do begin
      frmMfgQuantitiesForm.sJobID   := self.sJobID;
      frmMfgQuantitiesForm.ShowModal;
      end;
    finally
    FreeAndNil(frmMfgQuantitiesForm);
    cxTabControl1Change(self);
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmMfgQuantities.gvFinishingQuantitiesMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  s: Integer;
begin
  inherited;

  if (Button = mbRight) And (ssCtrl in Shift) then begin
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
        popChangeSortingFormat.Popup(APoint.X,Apoint.Y)
      end;
    end
  end;
end;

procedure TfrmMfgQuantities.gvFinishingQuantitiesOrdersStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  //Color order field by the day of the week
  if (ARecord.Values[gvFinishingQuantitiesWeekDays.Index]) = 'Monday' then  AStyle := dmMfgQuantities.styMonday;
  if (ARecord.Values[gvFinishingQuantitiesWeekDays.Index]) = 'Tuesday' then  AStyle := dmMfgQuantities.styTuesday;
  if (ARecord.Values[gvFinishingQuantitiesWeekDays.Index]) = 'Wednesday' then  AStyle := dmMfgQuantities.styWednesday;
  if (ARecord.Values[gvFinishingQuantitiesWeekDays.Index]) = 'Thursday' then  AStyle := dmMfgQuantities.styThursday;
  if (ARecord.Values[gvFinishingQuantitiesWeekDays.Index]) = 'Friday' then  AStyle := dmMfgQuantities.styFriday;
end;

procedure TfrmMfgQuantities.gvFinishMaterialsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
   if ((AItem = gvFinishMaterialsMaterial_Ordered_Date) OR (AItem = gvFinishMaterialsMaterial_Qty) OR( AItem =  gvFinishMaterialsMaterial_Scheduled_Date)
   OR (AItem = gvFinishMaterialsMaterial_Received_Date) OR (AItem = gvFinishMaterialsMaterial_Comments)) then AAllow := True else AAllow := False;
end;

procedure TfrmMfgQuantities.gvFinishMaterialsOrdersStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  //Color order field by the day of the week
  if (ARecord.Values[gvFinishMaterialsWeekDays.Index]) = 'Monday' then  AStyle := dmMfgQuantities.styMonday;
  if (ARecord.Values[gvFinishMaterialsWeekDays.Index]) = 'Tuesday' then  AStyle := dmMfgQuantities.styTuesday;
  if (ARecord.Values[gvFinishMaterialsWeekDays.Index]) = 'Wednesday' then  AStyle := dmMfgQuantities.styWednesday;
  if (ARecord.Values[gvFinishMaterialsWeekDays.Index]) = 'Thursday' then  AStyle := dmMfgQuantities.styThursday;
  if (ARecord.Values[gvFinishMaterialsWeekDays.Index]) = 'Friday' then  AStyle := dmMfgQuantities.styFriday;
  if (ARecord.Values[gvFinishMaterialsWeekDays.Index]) = 'Saturday' then  AStyle := dmMfgQuantities.stySaturday;
end;

procedure TfrmMfgQuantities.gvFinishNEWCabinets_Glazing_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment  := 'Finishing';
  sTask        := 'Cabinets Glazing';
  sLaborID     := '127';
  GetTaskRanges2;
  sCabinetGlazingStart:= sStart;
  sCabinetGlazingEnd  := sEnd;
  sCabinetGlazingLate := sLate;

      //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;
//  GetTodaysHours;
//  if bTomorrow then GetTomsHours;
  //CURRENT
  if ((ARecord.Values[gvFinishNEWJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFinishNEWJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvFinishNEWJobSchedule.Index] < sStart) AND (ARecord.Values[gvFinishNEWJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvFinishNewCabinets_Glazing_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvFinishNEWJobSchedule.Index] < sLate) AND (ARecord.Values[gvFinishNewCabinets_Glazing_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvFinishNEWCabinets_Masking_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment  := 'Finishing';
  sTask        := 'Cabinets Masking';
  sLaborID     := '85';
  GetTaskRanges2;
  sCabinetMaskStart:= sStart;
  sCabinetMaskEnd  := sEnd;
  sCabinetMaskLate := sLate;

      //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;
//  GetTodaysHours;
//  if bTomorrow then GetTomsHours;
  //CURRENT
  if ((ARecord.Values[gvFinishNEWJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFinishNEWJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW//
  if ((ARecord.Values[gvFinishNEWJobSchedule.Index] < sStart) AND (ARecord.Values[gvFinishNEWJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvFinishNEWCabinets_Masking_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvFinishNEWJobSchedule.Index] < sLate) AND (ARecord.Values[gvFinishNEWCabinets_Masking_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvFinishNEWCabinets_QA_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment  := 'Finishing';
  sTask        := 'Cabinets QA';
  sLaborID     := '180';
  GetTaskRanges2;
  sCabinetQAStart:= sStart;
  sCabinetQAEnd  := sEnd;
  sCabinetQALate := sLate;

      //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;
//  GetTodaysHours;
//  if bTomorrow then GetTomsHours;
  //CURRENT
  if ((ARecord.Values[gvFinishNEWJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFinishNEWJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
//  YELLOW
  if ((ARecord.Values[gvFinishNEWJobSchedule.Index] < sStart) AND (ARecord.Values[gvFinishNEWJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvFinishNEWCabinets_QA_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvFinishNEWJobSchedule.Index] < sLate) AND (ARecord.Values[gvFinishNEWCabinets_QA_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvFinishNEWCabinets_Towline_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment  := 'Finishing';
  sTask        := 'Cabinets Towline';
  sLaborID     := '103';
  GetTaskRanges2;
  sCabinetTowlineStart:= sStart;
  sCabinetTowlineEnd  := sEnd;
  sCabinetTowlineLate := sLate;

      //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;
//  GetTodaysHours;
//  if bTomorrow then GetTomsHours;
  //CURRENT
  if ((ARecord.Values[gvFinishNEWJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFinishNEWJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  ////YELLOW
  if ((ARecord.Values[gvFinishNEWJobSchedule.Index] < sStart) AND (ARecord.Values[gvFinishNEWJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvFinishNEWCabinets_Towline_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvFinishNEWJobSchedule.Index] < sLate) AND (ARecord.Values[gvFinishNEWCabinets_Towline_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvFinishNEWConstruction_TypeStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var sConstructionType : String;
begin
  inherited;
  sConstructionType := VarNullToString(ARecord.Values[gvFinishNEWConstruction_Type.Index]);
  if AnsiContainsText(sConstructionType, 'frameless') then AStyle := dmMfgQuantities.cxStyle3;  //yellow
  if AnsiContainsText(sConstructionType, 'samples') then AStyle := dmMfgQuantities.cxStyle12;  //red
end;

procedure TfrmMfgQuantities.gvFinishNEWCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmMfgQuantities.gvFinishNEWDDP_Cleaning_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment  := 'Finishing';
  sTask        := 'DDP QA';
  sLaborID     := '166';
  GetTaskRanges2;

      //Task Ranges for DDP
  sDDPCleanStart:= sStart;
  sDDPCleanEnd  := sEnd;
  sDDPCleanLate := sLate;

      //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;

//  GetTodaysHours;
//  if bTomorrow then GetTomsHours;
  //CURRENT
  if ((ARecord.Values[gvFinishNEWJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFinishNEWJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvFinishNEWJobSchedule.Index] < sStart) AND (ARecord.Values[gvFinishNEWJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvFinishNEWDDP_Cleaning_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvFinishNEWJobSchedule.Index] < sLate) AND (ARecord.Values[gvFinishNEWDDP_Cleaning_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvFinishNEWDDP_Glazing_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment  := 'Finishing';
  sTask        := 'DDP Glazing';
  sLaborID     := '111';
  GetTaskRanges2;

      //Task Ranges for DDP
  sDDPGlazingStart:= sStart;
  sDDPGlazingEnd  := sEnd;
  sDDPGlazingLate := sLate;
  //Task Ranges for Molding
  sMoldingsGlazingStart := sStart;
  sMoldingsGlazingEnd   := sEnd;
  sMoldingsGlazingLate  := sLate;

      //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;

//  GetTodaysHours;
//  if bTomorrow then GetTomsHours;

  //CURRENT
  if ((ARecord.Values[gvFinishNEWJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFinishNEWJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvFinishNEWJobSchedule.Index] < sStart) AND (ARecord.Values[gvFinishNEWJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvFinishNewDDP_Glazing_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvFinishNEWJobSchedule.Index] < sLate) AND (ARecord.Values[gvFinishNewDDP_Glazing_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvFinishNEWDDP_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
   sDepartment  := 'Finishing';
  sTask        := 'DDP Towline';
  sLaborID     := '87';
  GetTaskRanges2;

      //Task Ranges for DDP
  sDDPTowlineStart:= sStart;
  sDDPTowlineEnd  := sEnd;
  sDDPTowlineLate := sLate;

      //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;
//  GetTodaysHours;
//  if bTomorrow then GetTomsHours;


  //CURRENT
  if ((ARecord.Values[gvFinishNEWJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFinishNEWJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvFinishNEWJobSchedule.Index] < sStart) AND (ARecord.Values[gvFinishNEWJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvFinishNEWDDP_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvFinishNEWJobSchedule.Index] < sLate) AND (ARecord.Values[gvFinishNEWDDP_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvFinishNEWMoldings_Cleaning_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment  := 'Finishing';
  sTask        := 'Moldings QA';
  sLaborID     := '173';
  GetTaskRanges2;

    //Task Ranges for Molding
  sFinishMoldingsQAStart := sStart;
  sFinishMoldingsQAEnd   := sEnd;
  sFinishMoldingsQALate  := sLate;

      //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;
//  GetTodaysHours;
//  if bTomorrow then GetTomsHours;

  //CURRENT
  if ((ARecord.Values[gvFinishNEWJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFinishNEWJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
//  //YELLOW
  if ((ARecord.Values[gvFinishNEWJobSchedule.Index] < sStart) AND (ARecord.Values[gvFinishNEWJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvFinishNEWMoldings_Cleaning_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvFinishNEWJobSchedule.Index] < sLate) AND (ARecord.Values[gvFinishNEWMoldings_Cleaning_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvFinishNEWMoldings_Glazing_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment  := 'Finishing';
  sTask        := 'Moldings Glazing';
  sLaborID     := '119';
  GetTaskRanges2;

    //Task Ranges for Molding
  sFinishMoldingsGlazingStart := sStart;
  sFinishMoldingsGlazingEnd   := sEnd;
  sFinishMoldingsGlazingLate  := sLate;

      //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;
//
//  GetTodaysHours;
//  if bTomorrow then GetTomsHours;
  //CURRENT
  if ((ARecord.Values[gvFinishNEWJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFinishNEWJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
//  //YELLOW
  if ((ARecord.Values[gvFinishNEWJobSchedule.Index] < sStart) AND (ARecord.Values[gvFinishNEWJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvFinishNEWMoldings_Glazing_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvFinishNEWJobSchedule.Index] < sLate) AND (ARecord.Values[gvFinishNEWMoldings_Glazing_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvFinishNEWMoldings_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment  := 'Finishing';
  sTask        := 'Moldings Towline';
  sLaborID     := '95';
  GetTaskRanges2;


    //Task Ranges for Molding
  sFinishMoldingsStart := sStart;
  sFinishMoldingsEnd   := sEnd;
  sFinishMoldingsLate  := sLate;

      //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;
//
//  GetTodaysHours;
//  if bTomorrow then GetTomsHours;
  //CURRENT
  if ((ARecord.Values[gvFinishNEWJobSchedule.Index] >= sStart) AND (ARecord.Values[gvFinishNEWJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvFinishNEWJobSchedule.Index] < sStart) AND (ARecord.Values[gvFinishNEWJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvFinishNEWMoldings_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvFinishNEWJobSchedule.Index] < sLate) AND (ARecord.Values[gvFinishNEWMoldings_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvFinishNEWOrdersStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  //Color order field by the day of the week
  if (ARecord.Values[gvFinishNEWWeekDays.Index]) = 'Monday' then  AStyle := dmMfgQuantities.styMonday;
  if (ARecord.Values[gvFinishNEWWeekDays.Index]) = 'Tuesday' then  AStyle := dmMfgQuantities.styTuesday;
  if (ARecord.Values[gvFinishNEWWeekDays.Index]) = 'Wednesday' then  AStyle := dmMfgQuantities.styWednesday;
  if (ARecord.Values[gvFinishNEWWeekDays.Index]) = 'Thursday' then  AStyle := dmMfgQuantities.styThursday;
  if (ARecord.Values[gvFinishNEWWeekDays.Index]) = 'Friday' then  AStyle := dmMfgQuantities.styFriday;
  if (ARecord.Values[gvFinishNEWWeekDays.Index]) = 'Saturday' then  AStyle := dmMfgQuantities.stySaturday;
end;

procedure TfrmMfgQuantities.gvFinishNEWPlanned_Shipped_DateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var sOne, sTwo, sThree, sFour, sFive, sSix : String; sGray, sRed, sOrange, sYellow, sBlue : String;
begin
  inherited;

  sToday := DateToStr(Now);

  with dmMfgQuantities.qrySearch do begin
    Close;
    sql.Clear;
    sql.Add('SELECT TOP(5) CalendarDays FROM CALENDAR WHERE ((CalendarDays >= '''+sToday+''') AND (OfficeWorkdays = ''Workday'')) ');
    Open;
    First;
    sOne   := DateToStr(FieldValues['CalendarDays']);
    Next;
    sTwo   := DateToStr(FieldValues['CalendarDays']);
    Next;
    sThree := DateToStr(FieldValues['CalendarDays']);
    Next;
    sFour  := DateToStr(FieldValues['CalendarDays']);
    Next;
    sFive  := DateToStr(FieldValues['CalendarDays']);
    Next;
    sSix   := DateToStr(FieldValues['CalendarDays']);
  end;

  //add 1 day if tomorrow?
  if bTomorrow then begin
    sGray   := sTwo;
    sRed    := sThree;
    sOrange := sFour;
    sYellow := sFive;
    sBlue   := sSix;
  end
  else begin
    sGray   := sOne;
    sRed    := sTwo;
    sOrange := sThree;
    sYellow := sFour;
    sBlue   := sFive;
  end;

  if (ARecord.Values[gvFinishNEWCommitted_Delivery_Date.Index] <= sBlue) AND (ARecord.Values[gvFinishNEWCommitted_Delivery_Date.Index] >= sYellow) then AStyle := dmMfgQuantities.cxStyle14;
  if (ARecord.Values[gvFinishNEWCommitted_Delivery_Date.Index] <= sYellow)  then AStyle := dmMfgQuantities.cxStyle3; //yellow
  if (ARecord.Values[gvFinishNEWCommitted_Delivery_Date.Index] <= sOrange) then AStyle := dmMfgQuantities.cxStyle10;  //orange
  if (ARecord.Values[gvFinishNEWCommitted_Delivery_Date.Index] <= sRed) then AStyle := dmMfgQuantities.cxStyle1; //red
  if (ARecord.Values[gvFinishNEWCommitted_Delivery_Date.Index] <= sGray) then AStyle := dmMfgQuantities.cxStyle11;  //gray
end;

procedure TfrmMfgQuantities.gvLoadJobsCellClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
begin
  inherited;

  if gvLoadJobs.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := gvLoadJobs.Controller.SelectedRecords[0].RecordIndex;

  APoint := GetMouseCursorPos;
  APoint := Sender.Site.ScreenToClient((APoint));
  AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);

  if AHitTest is TcxGridRecordHitTest then
  begin
    AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;
    if not(VarIsNull(gvLoadJobs.DataController.GetValue(iRecordID, gvLoadJobsMTO.Index))) then
    begin
      if AColumn.DataBinding.FieldName = 'MTO' then   (***  if AColumn.Caption = 'Check/Ref' then ***)
      begin
        with TfrmMTODetailForm.Create(Self) do
        begin
          try
            JobID := gvLoadJobs.DataController.GetValue(iRecordID, gvLoadJobsJobID.Index);
            ShowModal;
          finally
            Free;
          end;
        end;
      end;
    end;
  end;

  sLoadConst      := VarNullToString(gvLoadJobs.DataController.GetValue(iRecordID, gvLoadJobsConstruction_Type.Index));
  sLoadJobID      := gvLoadJobs.DataController.GetValue(iRecordID, gvLoadJobsJobID.Index);
  bIsLoadOldForm  := gvLoadJobs.DataController.GetValue(iRecordID, gvLoadJobsOldJobEntryForm.Index);
  sStage          := VarNullToString(gvLoadJobs.DataController.GetValue(iRecordID, gvLoadJobsManufHoursStage.Index));

  if sLoadConst = '' then btnJobQtyDataEntry.Enabled := False else btnJobQtyDataEntry.Enabled := True;
end;

procedure TfrmMfgQuantities.gvLoadJobsConstruction_TypeStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var sConstructionType : String;
begin
  inherited;
  sConstructionType := VarNullToString(ARecord.Values[gvLoadJobsConstruction_Type.Index]);
  if AnsiContainsText(sConstructionType, 'frameless') then AStyle := dmMfgQuantities.cxStyle3;  //yellow
  if AnsiContainsText(sConstructionType, 'samples') then AStyle := dmMfgQuantities.cxStyle12;  //red
end;

procedure TfrmMfgQuantities.gvLoadJobsCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  I: Integer;
  AYear, AMonth, ADay: Word;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(cxGrid1Level1.GridView).ItemCount - 1 do
  begin   // Iterate
    // by week tag = 1
      if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cGroupByWeek) then
      begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end //else
    end
    // by month tag = 2
    else
    if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cGroupByMonth) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        AViewInfo.Text := 'Month ending: ' + DateToStr(EndOfTheMonth(TDateTime(AViewInfo.GridRecord.Values[I])));
      end //else
    end
    // by quarter Tag=4
    else
    if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cGroupByQuarter) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
        AViewInfo.Text := 'Qtr: ' + GetDateQuarterValue(TDateTime(AViewInfo.GridRecord.Values[I]))
    end
    // by year Tag=3
    else
    if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[I].Tag = cGroupByYear) then
    begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then
      begin
        DecodeDate(TDateTime(AViewInfo.GridRecord.Values[I]), AYear, AMonth, ADay);
        AViewInfo.Text := 'Year: ' + IntToStr(AYear) + ' ';
      end
    end;
  end;    // for
//  AValue := TcxGridGroupRow(AViewInfo.GridRecord).Value;
end;

procedure TfrmMfgQuantities.gvLoadJobsCustomRatioStylesGetFooterStyleEx(
  Sender: TcxGridTableView; ARow: TcxCustomGridRow; AColumn: TcxGridColumn;
  AFooterGroupLevel: Integer; var AStyle: TcxStyle);
var
  scellValue, lookupDept: String;
  fCellValue: real;
  cellValue: integer;
begin
  inherited;
  if ARow = nil then exit;

  scellValue := VarToStr(Sender.DataController.Summary.GroupSummaryDisplayValues[ARow.Index, AFooterGroupLevel,33]);
  if Length(sCellValue) = 0 then exit;

  fcellValue := StrToFloat(sCellValue);
  cellValue := Round(fCellValue);
  LookupDept := 'Custom';

  if mMfgRatios.Locate('Department',LookupDept,[]) then
  begin
    if (cellValue < mMfgRatios.FieldByName('LowerExtreme').AsInteger) then AStyle := dmMfgQuantities.styLowerExtreme
    else
    if (cellValue >= mMfgRatios.FieldByName('LowerExtreme').AsInteger) and
      (cellValue < mMfgRatios.FieldByName('Lower').AsInteger) then AStyle := dmMfgQuantities.styLower
    else
    if cellValue > mMfgRatios.FieldByName('UpperExtreme').AsInteger then AStyle := dmMfgQuantities.styUpperExtreme
    else
    if (cellValue <= mMfgRatios.FieldByName('UpperExtreme').AsInteger) and
        (cellValue > mMfgRatios.FieldByName('Upper').AsInteger) then AStyle := dmMfgQuantities.styUpper;
  end;
end;

procedure TfrmMfgQuantities.gvLoadJobsCustomRatioStylesGetGroupSummaryStyle(
  Sender: TcxGridTableView; ARow: TcxGridGroupRow; AColumn: TcxGridColumn;
  ASummaryItem: TcxDataSummaryItem; var AStyle: TcxStyle);
var
  scellValue, lookupDept: String;
  fCellValue: real;
  cellValue: integer;
begin
  inherited;
  if ARow = nil then exit;

  scellValue := VarToStr(Sender.DataController.Summary.GroupSummaryDisplayValues[ARow.Index, ARow.Level,33]);
  if Length(sCellValue) = 0 then exit;

  fcellValue := StrToFloat(sCellValue);
  cellValue := Round(fCellValue);
  LookupDept := 'Custom';

  if mMfgRatios.Locate('Department',LookupDept,[]) then
  begin
    if (cellValue < mMfgRatios.FieldByName('LowerExtreme').AsInteger) then AStyle := dmMfgQuantities.styLowerExtreme
    else
    if (cellValue >= mMfgRatios.FieldByName('LowerExtreme').AsInteger) and
      (cellValue < mMfgRatios.FieldByName('Lower').AsInteger) then AStyle := dmMfgQuantities.styLower
    else
    if cellValue > mMfgRatios.FieldByName('UpperExtreme').AsInteger then AStyle := dmMfgQuantities.styUpperExtreme
    else
    if (cellValue <= mMfgRatios.FieldByName('UpperExtreme').AsInteger) and
        (cellValue > mMfgRatios.FieldByName('Upper').AsInteger) then AStyle := dmMfgQuantities.styUpper;
  end;
end;

procedure TfrmMfgQuantities.gvLoadJobsDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
  if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Tag = cGroupByWeek)and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end 
  //group by month
  else if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Tag = cGroupByMonth) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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
  else if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Tag = cGroupByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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


procedure TfrmMfgQuantities.gvLoadJobsDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
  // calc footer summaries
  procedure CalcFooterSummary;
  var
    V1, V2, V3, V4, V5, V6, V7, V8, AResult, BResult: Variant;
    ColFinalized, ColTotalHours, ColRevenue, colRevenueFinal, colFinalLF,
    ColCabCost, ColCompCost, ColFactor, ColJobMargin, ColTotalCost,
    ColMillHrs, ColFaceHrs, ColNailHrs, ColSandHrs, ColDoorHrs,
    ColCustomHrs, ColFinishHrs, ColFinalHrs, ColStorageHrs, colMfgTotalHrs,
    ColMillRatio, ColFaceRatio, ColNailRatio, ColSandRatio, ColDoorRatio,
    ColCustomRatio, ColFinishRatio, ColFinalRatio, ColStorageRatio: TcxGridColumn;
    ASummary: TcxDataSummary;
  begin

    // year to date view
    if cxGrid1Level1.GridView = gvLoadJobs then
    begin
      ColFinalized    := gvLoadJobsFinalized_Sales_Amount;
      ColTotalHours   := gvLoadJobsMfg_Total_Hours;
      ColRevenue      := gvLoadJobsRevenuePerShopHour;
      colCabCost      := gvLoadJobsCabinetCost;
      colCompCost     := gvLoadJobsComputerCost;
      colFactor       := gvLoadJobsCabinetMargin;
      ColJobMargin    := gvLoadJobsJobMargin;
      colTotalCost    := gvLoadJobsTotalCost;
      colRevenueFinal := gvLoadJobsRevenuePerFinalLF;
      colFinalLF      := gvLoadJobsLF_Size_Final;
      colMfgTotalHrs := gvLoadJobsMfgShopHours;
      ColMillRatio := gvLoadJobsMillingRatio;
      ColFaceRatio := gvLoadJobsFaceFrameRatio;
      ColNailRatio := gvLoadJobsNailingRatio;
      ColSandRatio := gvLoadJobsSandingRatio;
      ColDoorRatio := gvLoadJobsDoorsRatio;
      ColCustomRatio := gvLoadJobsCustomRatio;
      ColFinishRatio := gvLoadJobsFinishingRatio;
      ColFinalRatio := gvLoadJobsFinalRatio;
      ColStorageRatio := gvLoadJobsStorageRatio;
      ColMillHrs := gvLoadJobsMil_Total_Hours;
      ColFaceHrs := gvLoadJobsFF_Total_Hours;
      ColNailHrs := gvLoadJobsNail_Total_Hours;
      ColSandHrs := gvLoadJobsField_Sanding_BaselineTotal;
      ColDoorHrs := gvLoadJobsCDR_Total_Hours;
      ColCustomHrs := gvLoadJobsField_Custom_BaselineTotal;
      ColFinishHrs := gvLoadJobsFinishing_Total_Baseline_Total;
      ColFinalHrs := gvLoadJobsFinal_Total_Hours;
      ColStorageHrs := gvLoadJobsField_Storage_BaselineTotal;
    end;

    ASummary := cxGrid1Level1.GridView.DataController.Summary;

    //Revenue Per Final LF
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColFinalized)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colFinalLF)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then
        AResult :=   Round((V1 / V2) * 100)/100;  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colRevenueFinal)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colRevenueFinal)] := strToFloat('0.0');

    //Revenue Per Hours
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColFinalized)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColTotalHours)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then
        AResult :=   Round((V1 / V2) * 100)/100;  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColRevenue)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColRevenue)] := strToFloat('0.0');

    //Cabinet Margin
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colCabCost)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colCompCost)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V1)) then
    begin
      AResult := 0;
      if (V2 > 0) then
        AResult :=   Round((V1 / V2) * 100)/100;  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFactor)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFactor)] := strToFloat('0.0');

    //Job Margin
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColFinalized)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colTotalCost)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then begin
      BResult := 0;
      if (V2 > 0) then
        BResult :=   Round((V1 / V2) * 100)/100;  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColJobMargin)] := strToFloat(BResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColJobMargin)] := strToFloat('0.0');

    //Milling
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColMillHrs)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColMfgTotalHrs)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then
        AResult :=   Round((V1 / V2) * 100);  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColMillRatio)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColMillRatio)] := strToFloat('0');

    //Face Frame
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColFaceHrs)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColMfgTotalHrs)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then
        AResult :=   Round((V1 / V2) * 100);  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFaceRatio)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFaceRatio)] := strToFloat('0');

    //Nailing
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColNailHrs)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColMfgTotalHrs)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then
        AResult :=   Round((V1 / V2) * 100);  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColNailRatio)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColNailRatio)] := strToFloat('0');

    //Sanding
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColSandHrs)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColMfgTotalHrs)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then
        AResult :=   Round((V1 / V2) * 100);  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColSandRatio)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColSandRatio)] := strToFloat('0');

    //Doors
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColDoorHrs)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColMfgTotalHrs)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then
        AResult :=   Round((V1 / V2) * 100);  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColDoorRatio)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColDoorRatio)] := strToFloat('0');

    //Custom
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColCustomHrs)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColMfgTotalHrs)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then
        AResult :=   Round((V1 / V2) * 100);  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColCustomRatio)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColCustomRatio)] := strToFloat('0');

    //Finishing
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColFinishHrs)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColMfgTotalHrs)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then
        AResult :=   Round((V1 / V2) * 100);  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFinishRatio)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFinishRatio)] := strToFloat('0');


    //Final
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColFinalHrs)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColMfgTotalHrs)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then
        AResult :=   Round((V1 / V2) * 100);  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFinalRatio)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColFinalRatio)] := strToFloat('0');

    //Storage
    V1  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColStorageHrs)];
    V2  := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(ColMfgTotalHrs)];
    if (NOT VarIsNull(V1)) AND (NOT VarIsNull(V2)) then
    begin
      AResult := 0;
      if (V2 > 0) then
        AResult :=   Round((V1 / V2) * 100);  // V1 / V2;
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColStorageRatio)] := strToFloat(AResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(ColStorageRatio)] := strToFloat('0');

  end;

  // calc group summaries
  procedure CalcGropSummaries;

    // get group
    function Groups: TcxDataControllerGroups;
    begin
      if cxGrid1Level1.GridView = gvLoadJobs then
        Result := gvLoadJobs.DataController.Groups
    end;

    // calc an individual group
    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V1, V2, AResult, BResult: Variant;
      ASummaryItems: TcxDataSummaryItems;
      ColFinalized, ColTotalHours, ColRevenue, colRevenueFinal, colFinalLF,
      ColCabCost, ColCompCost, ColFactor, ColJobMargin, ColTotalCost,
      ColMillRatio, ColFaceRatio, ColNailRatio, ColSandRatio, ColDoorRatio,
      ColCustomRatio, ColFinishRatio, ColFinalRatio, ColStorageRatio, colMfgTotalRatio,
      ColMillHrs, ColFaceHrs, ColNailHrs, ColSandHrs, ColDoorHrs,
      ColCustomHrs, ColFinishHrs, ColFinalHrs, ColStorageHrs, colMfgTotalHrs : TcxGridColumn;
    begin
      // year to date view
      if cxGrid1Level1.GridView = gvLoadJobs then
      begin
        ColFinalized    := gvLoadJobsFinalized_Sales_Amount;
        ColTotalHours   := gvLoadJobsMfg_Total_Hours;
        ColRevenue      := gvLoadJobsRevenuePerShopHour;
        colCabCost      := gvLoadJobsCabinetCost;
        colCompCost     := gvLoadJobsComputerCost;
        colFactor       := gvLoadJobsCabinetMargin;
        ColJobMargin    := gvLoadJobsJobMargin;
        colTotalCost    := gvLoadJobsTotalCost;
        colFinalLF      := gvLoadJobsLF_Size_Final;
        colRevenueFinal := gvLoadJobsRevenuePerFinalLF;
        colMfgTotalHrs := gvLoadJobsMfgShopHours;
        ColMillRatio := gvLoadJobsMillingRatio;
        ColFaceRatio := gvLoadJobsFaceFrameRatio;
        ColNailRatio := gvLoadJobsNailingRatio;
        ColSandRatio := gvLoadJobsSandingRatio;
        ColDoorRatio := gvLoadJobsDoorsRatio;
        ColCustomRatio := gvLoadJobsCustomRatio;
        ColFinishRatio := gvLoadJobsFinishingRatio;
        ColFinalRatio := gvLoadJobsFinalRatio;
        ColStorageRatio := gvLoadJobsStorageRatio;
        ColMillHrs := gvLoadJobsMil_Total_Hours;
        ColFaceHrs := gvLoadJobsFF_Total_Hours;
        ColNailHrs := gvLoadJobsNail_Total_Hours;
        ColSandHrs := gvLoadJobsField_Sanding_BaselineTotal;
        ColDoorHrs := gvLoadJobsCDR_Total_Hours;
        ColCustomHrs := gvLoadJobsField_Custom_BaselineTotal;
        ColFinishHrs := gvLoadJobsFinishing_Total_Baseline_Total;
        ColFinalHrs := gvLoadJobsFinal_Total_Hours;
        ColStorageHrs := gvLoadJobsField_Storage_BaselineTotal;
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];

      //Revenue Per Final LF
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColFinalized)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colFinalLF)];
      AResult := 0;
      if (V2 > 0) then
        AResult := (Round((V1 / V2) * 100))/100;
      ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colRevenueFinal)] := AResult;

      //Revenue Per Hour
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColFinalized)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColTotalHours)];
      AResult := 0;
      if (V2 > 0) then
        AResult := (Round((V1 / V2) * 100))/100;
      ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColRevenue)] := AResult;

      //Cabinet Margin
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colCabCost)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(colCompCost)];
      AResult := 0;
      if (V2 > 0) then
        AResult := (Round((V1 / V2) * 100))/100;
      ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColFactor)] := AResult;

      //Job Margin
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColFinalized)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColTotalCost)];
      BResult := 0;
      if (V2 > 0) then
        BResult := (Round((V1 / V2) * 100))/100;
      ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColJobMargin)] := BResult;

      //Milling
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColMillHrs)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColMfgTotalHrs)];
      BResult := 0;
      if (V2 > 0) then
        BResult := (Round((V1 / V2) * 100));
      ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColMillRatio)] := BResult;

      //Face Frame
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColFaceHrs)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColMfgTotalHrs)];
      BResult := 0;
      if (V2 > 0) then
        BResult := (Round((V1 / V2) * 100));
      ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColFaceRatio)] := BResult;

      //Nailing
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColNailHrs)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColMfgTotalHrs)];
      BResult := 0;
      if (V2 > 0) then
        BResult := (Round((V1 / V2) * 100));
      ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColNailRatio)] := BResult;

      //Sanding
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColSandHrs)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColMfgTotalHrs)];
      BResult := 0;
      if (V2 > 0) then
        BResult := (Round((V1 / V2) * 100));
      ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColSandRatio)] := BResult;

      //Doors
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColDoorHrs)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColMfgTotalHrs)];
      BResult := 0;
      if (V2 > 0) then
        BResult := (Round((V1 / V2) * 100));
      ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColDoorRatio)] := BResult;

      //Custom
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColCustomHrs)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColMfgTotalHrs)];
      BResult := 0;
      if (V2 > 0) then
        BResult := (Round((V1 / V2) * 100));
      ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColCustomRatio)] := BResult;

      //Finish
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColFinishHrs)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColMfgTotalHrs)];
      BResult := 0;
      if (V2 > 0) then
        BResult := (Round((V1 / V2) * 100));
      ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColFinishRatio)] := BResult;

      //Final
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColFinalHrs)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColMfgTotalHrs)];
      BResult := 0;
      if (V2 > 0) then
        BResult := (Round((V1 / V2) * 100));
      ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColFinalRatio)] := BResult;

      //Storage
      V1 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColStorageHrs)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColMfgTotalHrs)];
      BResult := 0;
      if (V2 > 0) then
        BResult := (Round((V1 / V2) * 100));
      ASender.GroupSummaryValues[ADataGroupIndex,ASummaryItems.IndexOfItemLink(ColStorageRatio)] := BResult;
    end;

    // calc all groups
    procedure CalcGroupSummariesByDataGroupIndex(ADataGroupIndex: Integer);
    var
      I: Integer;
    begin
      if Groups.Level[ADataGroupIndex] >= Groups.GroupingItemCount - 1 then
        Exit;
      for I := 0 to Groups.ChildCount[ADataGroupIndex] - 1 do begin
        CalcGroupSummary(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
        CalcGroupSummariesByDataGroupIndex(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
      end;
    end;

  begin
    CalcGroupSummariesByDataGroupIndex(-1);
  end;

// perform the summary calculations.
begin
  CalcFooterSummary;
  CalcGropSummaries;
end;

procedure TfrmMfgQuantities.gvLoadJobsDoorsRatioStylesGetFooterStyleEx(
  Sender: TcxGridTableView; ARow: TcxCustomGridRow; AColumn: TcxGridColumn;
  AFooterGroupLevel: Integer; var AStyle: TcxStyle);
var
  scellValue, lookupDept: String;
  fCellValue: real;
  cellValue: integer;
begin
  inherited;
  if ARow = nil then exit;

  scellValue := VarToStr(Sender.DataController.Summary.GroupSummaryDisplayValues[ARow.Index, AFooterGroupLevel,32]);
  if Length(sCellValue) = 0 then exit;

  fcellValue := StrToFloat(sCellValue);
  cellValue := Round(fCellValue);
  LookupDept := 'Doors';

  if mMfgRatios.Locate('Department',LookupDept,[]) then
  begin
    if (cellValue < mMfgRatios.FieldByName('LowerExtreme').AsInteger) then AStyle := dmMfgQuantities.styLowerExtreme
    else
    if (cellValue >= mMfgRatios.FieldByName('LowerExtreme').AsInteger) and
      (cellValue < mMfgRatios.FieldByName('Lower').AsInteger) then AStyle := dmMfgQuantities.styLower
    else
    if cellValue > mMfgRatios.FieldByName('UpperExtreme').AsInteger then AStyle := dmMfgQuantities.styUpperExtreme
    else
    if (cellValue <= mMfgRatios.FieldByName('UpperExtreme').AsInteger) and
        (cellValue > mMfgRatios.FieldByName('Upper').AsInteger) then AStyle := dmMfgQuantities.styUpper;
  end;
end;

procedure TfrmMfgQuantities.gvLoadJobsDoorsRatioStylesGetGroupSummaryStyle(
  Sender: TcxGridTableView; ARow: TcxGridGroupRow; AColumn: TcxGridColumn;
  ASummaryItem: TcxDataSummaryItem; var AStyle: TcxStyle);
var
  scellValue, lookupDept: String;
  fCellValue: real;
  cellValue: integer;
begin
  inherited;
  if ARow = nil then exit;

  scellValue := VarToStr(Sender.DataController.Summary.GroupSummaryDisplayValues[ARow.Index, ARow.Level,32]);
  if Length(sCellValue) = 0 then exit;

  fcellValue := StrToFloat(sCellValue);
  cellValue := Round(fCellValue);
  LookupDept := 'Doors';

  if mMfgRatios.Locate('Department',LookupDept,[]) then
  begin
    if (cellValue < mMfgRatios.FieldByName('LowerExtreme').AsInteger) then AStyle := dmMfgQuantities.styLowerExtreme
    else
    if (cellValue >= mMfgRatios.FieldByName('LowerExtreme').AsInteger) and
      (cellValue < mMfgRatios.FieldByName('Lower').AsInteger) then AStyle := dmMfgQuantities.styLower
    else
    if cellValue > mMfgRatios.FieldByName('UpperExtreme').AsInteger then AStyle := dmMfgQuantities.styUpperExtreme
    else
    if (cellValue <= mMfgRatios.FieldByName('UpperExtreme').AsInteger) and
        (cellValue > mMfgRatios.FieldByName('Upper').AsInteger) then AStyle := dmMfgQuantities.styUpper;
  end;
end;

procedure TfrmMfgQuantities.gvLoadJobsDoors_DueStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  UhOhColumn: TcxCustomGridTableItem;
  cellValue: String;
  iDays: integer;
begin
  inherited;
  UhOhColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('MfgStartvsDoorDel');
  if (UhOhColumn <> nil) then
  begin
    cellValue := (VarToStr(ARecord.Values[UhOhColumn.Index]));
    iDays := StrToIntDef(cellValue,0);
    if iDays > 0 then AStyle := dmMfgQuantities.cxStyle2
    else
    if iDays = -1 then AStyle := dmMfgQuantities.cxStyle3
    else
    if iDays = -2 then AStyle := dmMfgQuantities.cxStyle10
    else
    if iDays <= -3 then AStyle := dmMfgQuantities.cxStyle23;
  end;
end;

procedure TfrmMfgQuantities.gvLoadJobsDrawers_DueStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sStart, sDrawers : String;
  dStart, dDrawers : TDateTime;
begin
  inherited;

  sJobID  := VarNullToString(ARecord.Values[gvLoadJobsJobID.Index]);
  sDrawers  := VarNullToString(ARecord.Values[gvLoadJobsDrawers_Due.Index]);
  sStart  := VarNullToString(ARecord.Values[gvLoadJobsMfg_Start.Index]);

  if ((sDrawers <> '') AND (sStart <> '')) then
  begin
    dDrawers  := StrToDate(sDrawers);
    dStart  := StrToDate(sStart);
    if DaysBetween(dDrawers, dStart) < iDays2 then AStyle := dmMfgQuantities.cxStyle1;
  end;
end;

// return the quarter a date is in
function TfrmMfgQuantities.GetCaption(const aCaption: integer): String;
var
  DataSet: TADODataSet;
begin
  Result := '';
  DataSet := TADODataSet.Create(Self);
  try
    DataSet.Name := 'MasterColumns';
    DataSet.Connection := dmManufQuantities.dbMPCS;
    DataSet.CommandText := 'SELECT Caption FROM Manuf_Master_Schedule_Columns_View WHERE [Column] = '+IntToStr(aCaption);
    DataSet.Open;
    if DataSet.RecordCount = 1 then
    begin
      Result := DataSet.Fields[0].AsString;
    end;
  finally
    DataSet.Free;
  end;
end;

function TfrmMfgQuantities.GetDateQuarterValue(ADate: TDateTime): String;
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

// return starting month of quarter
function TfrmMfgQuantities.StartMonthOfQuarter(const ADate: TDateTime): Integer;
var
  iMonth: Integer;
begin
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

procedure TfrmMfgQuantities.SuggestionsReportClick(Sender: TObject);
begin
  inherited;
    //ADMIN
  with dmMfgQuantities.qrySearchGB do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Users WHERE UserID = '''+gasBinder.UserID+''' ');
    Open;
    sAllow := VarNullToString(FieldValues['AllowEmployee']);
    if sAllow <> 'True' then begin
      MessageDlg('You do not have the privileges to view this report. '+#13+#10+'Please speak with IT if you have any questions.', mtError, [mbOK], 0);
      Exit;
    end else begin
      screen.Cursor := crHourGlass;
       try
       if frmSuggestionsReport = nil then begin
        Application.CreateForm(TfrmSuggestionsReport, frmSuggestionsReport);
        frmSuggestionsReport.Show;
        end
       finally
//       FreeAndNil(frmSuggestionsReport);
     end;
     screen.Cursor := crDefault;
     end;
  end;

end;

procedure TfrmMfgQuantities.ShippedReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmShippedReport.exe','DELIVERY');
end;

procedure TfrmMfgQuantities.ShopStaffing1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmShopStaffing.exe');
end;

function TfrmMfgQuantities.ShortDateFormat(aDate: String): String;
var
  ValidDateTest: TDateTime;
  TempDate: String;
  StartIndex: integer;
begin
  Result := '';
  StartIndex := Pos(':',aDate);
  if StartIndex = 0 then
  begin
    try
     ValidDateTest := StrToDate(aDate);
     Result := FormatDateTime('mm/dd/yy', ValidDateTest);
    except on E: Exception do
      Result := '';
    end;
  end
  else
  begin
    TempDate := Trim(Copy(aDate,StartIndex+1,Length(aDate)));
    try
      ValidDateTest := StrToDate(TempDate);
      Result := FormatDateTime('mm/dd/yy', ValidDateTest);
    except on E: Exception do
      Result := '';
    end;
  end;
end;

procedure TfrmMfgQuantities.SkillsMatrix1Click(Sender: TObject);
begin
  inherited;
  screen.Cursor := crHourGlass;
  try
    if frmEmployeeTrainingSkill = nil then
    begin
      Application.CreateForm(TfrmEmployeeTrainingSkill, frmEmployeeTrainingSkill);
      frmEmployeeTrainingSkill.Show;
    end
  finally
  //       FreeAndNil(frmEmployeeTrainingSkill);
  end;
  screen.Cursor := crDefault;
end;

function TfrmMfgQuantities.StartDateOfQuarter(ADate: TDateTime): TDateTime;
begin
  Result := EncodeDate(dxGetDateElement(ADate, deYear),
              StartMonthOfQuarter(Adate), 1);
end;

// return a dates ending quarter date
procedure TfrmMfgQuantities.EmployeeActualHours1Click(Sender: TObject);
begin
  inherited;
       screen.Cursor := crHourGlass;
       Application.CreateForm(TfrmEmployeeTraining, frmEmployeeTraining);
       frmEmployeeTraining.ShowModal;
       screen.Cursor := crDefault;
end;

procedure TfrmMfgQuantities.EmployeeFollowup1Click(Sender: TObject);
begin
  inherited;
  //ADMIN
  with dmMfgQuantities.qrySearchGB do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Users WHERE UserID = '''+gasBinder.UserID+''' ');
    Open;
    sAllow := VarNullToString(FieldValues['AllowEmployee']);
    if sAllow <> 'True' then
    begin
      MessageDlg('You do not have the privileges to view this report. '+#13+#10+'Please speak with IT if you have any questions.', mtError, [mbOK], 0);
      Exit;
    end
    else
    begin
      LaunchReports('gmEmployeeFollowupLog.exe');
    end;
  end;
end;

procedure TfrmMfgQuantities.EmployeePerformance2Click(Sender: TObject);
begin
  inherited;
  //ADMIN
  with dmMfgQuantities.qrySearchGB do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Users WHERE UserID = '''+gasBinder.UserID+''' ');
    Open;
    sAllow := VarNullToString(FieldValues['AllowEmployee']);
    if sAllow <> 'True' then begin
      MessageDlg('You do not have the privileges to view this report. '+#13+#10+'Please speak with IT if you have any questions.', mtError, [mbOK], 0);
      Exit;
    end else begin
      screen.Cursor := crHourGlass;
       try
       if frmEmployeePerformance2 = nil then begin
        Application.CreateForm(TfrmEmployeePerformance2, frmEmployeePerformance2);
        frmEmployeePerformance2.Show;
        end
       finally
//       FreeAndNil(frmEmployeePerformance2);
     end;
     screen.Cursor := crDefault;
     end;
  end;
end;

procedure TfrmMfgQuantities.EmployeePTO1Click(Sender: TObject);
//var
//  frmEmployeePTO: TfrmEmployeePTO;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
    frmEmployeePTO := TfrmEmployeePTO.Create(Self);
    frmEmployeePTO.MainDept := 'Manufacturing';
    frmEmployeePTO.Show;
  finally
//    frmEmployeePTO.Release;
    Screen.Cursor := crDefault;
  end;
end;

function TfrmMfgQuantities.EndDateOfQuarter(ADate: TDateTime; AIgnoreTime: Boolean): TDateTime;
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

procedure TfrmMfgQuantities.gvLoadJobsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if (AItem = gvLoadJobsOrdersEdit) then
    AAllow := True
  else
    AAllow := False;
end;

procedure TfrmMfgQuantities.gvLoadJobsFaceFrameRatioStylesGetFooterStyleEx(
  Sender: TcxGridTableView; ARow: TcxCustomGridRow; AColumn: TcxGridColumn;
  AFooterGroupLevel: Integer; var AStyle: TcxStyle);
var
  scellValue, lookupDept: String;
  fCellValue: real;
  cellValue: integer;
begin
  inherited;
  if ARow = nil then exit;

  scellValue := VarToStr(Sender.DataController.Summary.GroupSummaryDisplayValues[ARow.Index, AFooterGroupLevel,29]);
  if Length(sCellValue) = 0 then exit;

  fcellValue := StrToFloat(sCellValue);
  cellValue := Round(fCellValue);
  LookupDept := 'FaceFrame';

  if mMfgRatios.Locate('Department',LookupDept,[]) then
  begin
    if (cellValue < mMfgRatios.FieldByName('LowerExtreme').AsInteger) then AStyle := dmMfgQuantities.styLowerExtreme
    else
    if (cellValue >= mMfgRatios.FieldByName('LowerExtreme').AsInteger) and
      (cellValue < mMfgRatios.FieldByName('Lower').AsInteger) then AStyle := dmMfgQuantities.styLower
    else
    if cellValue > mMfgRatios.FieldByName('UpperExtreme').AsInteger then AStyle := dmMfgQuantities.styUpperExtreme
    else
    if (cellValue <= mMfgRatios.FieldByName('UpperExtreme').AsInteger) and
        (cellValue > mMfgRatios.FieldByName('Upper').AsInteger) then AStyle := dmMfgQuantities.styUpper;
  end;
end;

procedure TfrmMfgQuantities.gvLoadJobsFaceFrameRatioStylesGetGroupSummaryStyle(
  Sender: TcxGridTableView; ARow: TcxGridGroupRow; AColumn: TcxGridColumn;
  ASummaryItem: TcxDataSummaryItem; var AStyle: TcxStyle);
var
  scellValue, lookupDept: String;
  fCellValue: real;
  cellValue: integer;
begin
  inherited;
  if ARow = nil then exit;

  scellValue := VarToStr(Sender.DataController.Summary.GroupSummaryDisplayValues[ARow.Index, ARow.Level,29]);
  if Length(sCellValue) = 0 then exit;

  fcellValue := StrToFloat(sCellValue);
  cellValue := Round(fCellValue);
  LookupDept := 'FaceFrame';

  if mMfgRatios.Locate('Department',LookupDept,[]) then
  begin
    if (cellValue < mMfgRatios.FieldByName('LowerExtreme').AsInteger) then AStyle := dmMfgQuantities.styLowerExtreme
    else
    if (cellValue >= mMfgRatios.FieldByName('LowerExtreme').AsInteger) and
      (cellValue < mMfgRatios.FieldByName('Lower').AsInteger) then AStyle := dmMfgQuantities.styLower
    else
    if cellValue > mMfgRatios.FieldByName('UpperExtreme').AsInteger then AStyle := dmMfgQuantities.styUpperExtreme
    else
    if (cellValue <= mMfgRatios.FieldByName('UpperExtreme').AsInteger) and
        (cellValue > mMfgRatios.FieldByName('Upper').AsInteger) then AStyle := dmMfgQuantities.styUpper;
  end;
end;

procedure TfrmMfgQuantities.gvLoadJobsFinalRatioStylesGetFooterStyleEx(
  Sender: TcxGridTableView; ARow: TcxCustomGridRow; AColumn: TcxGridColumn;
  AFooterGroupLevel: Integer; var AStyle: TcxStyle);
var
  scellValue, lookupDept: String;
  fCellValue: real;
  cellValue: integer;
begin
  inherited;
  if ARow = nil then exit;

  scellValue := VarToStr(Sender.DataController.Summary.GroupSummaryDisplayValues[ARow.Index, AFooterGroupLevel,35]);
  if Length(sCellValue) = 0 then exit;

  fcellValue := StrToFloat(sCellValue);
  cellValue := Round(fCellValue);
  LookupDept := 'Final';

  if mMfgRatios.Locate('Department',LookupDept,[]) then
  begin
    if (cellValue < mMfgRatios.FieldByName('LowerExtreme').AsInteger) then AStyle := dmMfgQuantities.styLowerExtreme
    else
    if (cellValue >= mMfgRatios.FieldByName('LowerExtreme').AsInteger) and
      (cellValue < mMfgRatios.FieldByName('Lower').AsInteger) then AStyle := dmMfgQuantities.styLower
    else
    if cellValue > mMfgRatios.FieldByName('UpperExtreme').AsInteger then AStyle := dmMfgQuantities.styUpperExtreme
    else
    if (cellValue <= mMfgRatios.FieldByName('UpperExtreme').AsInteger) and
        (cellValue > mMfgRatios.FieldByName('Upper').AsInteger) then AStyle := dmMfgQuantities.styUpper;
  end;
end;

procedure TfrmMfgQuantities.gvLoadJobsFinalRatioStylesGetGroupSummaryStyle(
  Sender: TcxGridTableView; ARow: TcxGridGroupRow; AColumn: TcxGridColumn;
  ASummaryItem: TcxDataSummaryItem; var AStyle: TcxStyle);
var
  scellValue, lookupDept: String;
  fCellValue: real;
  cellValue: integer;
begin
  inherited;
  if ARow = nil then exit;

  scellValue := VarToStr(Sender.DataController.Summary.GroupSummaryDisplayValues[ARow.Index, ARow.Level,35]);
  if Length(sCellValue) = 0 then exit;

  fcellValue := StrToFloat(sCellValue);
  cellValue := Round(fCellValue);
  LookupDept := 'Final';

  if mMfgRatios.Locate('Department',LookupDept,[]) then
  begin
    if (cellValue < mMfgRatios.FieldByName('LowerExtreme').AsInteger) then AStyle := dmMfgQuantities.styLowerExtreme
    else
    if (cellValue >= mMfgRatios.FieldByName('LowerExtreme').AsInteger) and
      (cellValue < mMfgRatios.FieldByName('Lower').AsInteger) then AStyle := dmMfgQuantities.styLower
    else
    if cellValue > mMfgRatios.FieldByName('UpperExtreme').AsInteger then AStyle := dmMfgQuantities.styUpperExtreme
    else
    if (cellValue <= mMfgRatios.FieldByName('UpperExtreme').AsInteger) and
        (cellValue > mMfgRatios.FieldByName('Upper').AsInteger) then AStyle := dmMfgQuantities.styUpper;
  end;
end;

procedure TfrmMfgQuantities.gvLoadJobsFinishingRatioStylesGetFooterStyleEx(
  Sender: TcxGridTableView; ARow: TcxCustomGridRow; AColumn: TcxGridColumn;
  AFooterGroupLevel: Integer; var AStyle: TcxStyle);
var
  scellValue, lookupDept: String;
  fCellValue: real;
  cellValue: integer;
begin
  inherited;
  if ARow = nil then exit;

  scellValue := VarToStr(Sender.DataController.Summary.GroupSummaryDisplayValues[ARow.Index, AFooterGroupLevel,34]);
  if Length(sCellValue) = 0 then exit;

  fcellValue := StrToFloat(sCellValue);
  cellValue := Round(fCellValue);
  LookupDept := 'Finishing';

  if mMfgRatios.Locate('Department',LookupDept,[]) then
  begin
    if (cellValue < mMfgRatios.FieldByName('LowerExtreme').AsInteger) then AStyle := dmMfgQuantities.styLowerExtreme
    else
    if (cellValue >= mMfgRatios.FieldByName('LowerExtreme').AsInteger) and
      (cellValue < mMfgRatios.FieldByName('Lower').AsInteger) then AStyle := dmMfgQuantities.styLower
    else
    if cellValue > mMfgRatios.FieldByName('UpperExtreme').AsInteger then AStyle := dmMfgQuantities.styUpperExtreme
    else
    if (cellValue <= mMfgRatios.FieldByName('UpperExtreme').AsInteger) and
        (cellValue > mMfgRatios.FieldByName('Upper').AsInteger) then AStyle := dmMfgQuantities.styUpper;
  end;
end;

procedure TfrmMfgQuantities.gvLoadJobsFinishingRatioStylesGetGroupSummaryStyle(
  Sender: TcxGridTableView; ARow: TcxGridGroupRow; AColumn: TcxGridColumn;
  ASummaryItem: TcxDataSummaryItem; var AStyle: TcxStyle);
var
  scellValue, lookupDept: String;
  fCellValue: real;
  cellValue: integer;
begin
  inherited;
  if ARow = nil then exit;

  scellValue := VarToStr(Sender.DataController.Summary.GroupSummaryDisplayValues[ARow.Index, ARow.Level,34]);
  if Length(sCellValue) = 0 then exit;

  fcellValue := StrToFloat(sCellValue);
  cellValue := Round(fCellValue);
  LookupDept := 'Finishing';

  if mMfgRatios.Locate('Department',LookupDept,[]) then
  begin
    if (cellValue < mMfgRatios.FieldByName('LowerExtreme').AsInteger) then AStyle := dmMfgQuantities.styLowerExtreme
    else
    if (cellValue >= mMfgRatios.FieldByName('LowerExtreme').AsInteger) and
      (cellValue < mMfgRatios.FieldByName('Lower').AsInteger) then AStyle := dmMfgQuantities.styLower
    else
    if cellValue > mMfgRatios.FieldByName('UpperExtreme').AsInteger then AStyle := dmMfgQuantities.styUpperExtreme
    else
    if (cellValue <= mMfgRatios.FieldByName('UpperExtreme').AsInteger) and
        (cellValue > mMfgRatios.FieldByName('Upper').AsInteger) then AStyle := dmMfgQuantities.styUpper;
  end;
end;

procedure TfrmMfgQuantities.gvLoadJobsJobSiteClosedStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (UpperCase(VarToStr(ARecord.Values[AItem.Index])) = 'TRUE') then aStyle := styClosed;
  if (UpperCase(VarToStr(ARecord.Values[AItem.Index])) = 'FALSE') then aStyle := styOpen;
end;

procedure TfrmMfgQuantities.gvLoadJobsMfgProcessedStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'True') then aStyle := dmMfgQuantities.cxStyle2
  else aStyle := dmMfgQuantities.cxStyle1
end;

procedure TfrmMfgQuantities.gvLoadJobsMfgStartvsDoorDelStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  cellValue: String;
  iDays: integer;
begin
  inherited;
  cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  iDays := StrToIntDef(cellValue,0);

  if iDays > 0 then AStyle := dmMfgQuantities.cxStyle2
  else
  if iDays = -1 then AStyle := dmMfgQuantities.cxStyle3
  else
  if iDays = -2 then AStyle := dmMfgQuantities.cxStyle10
  else
  if iDays <= -3 then AStyle := dmMfgQuantities.cxStyle23;
end;

procedure TfrmMfgQuantities.gvLoadJobsMfg_StartStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sComm, sStart: String;
  dComm, dStart, dResult : TDateTime;
begin
  inherited;

  sJobID:= VarNullToString(ARecord.Values[gvLoadJobsJobID.Index]);
  sComm := VarNullToString(ARecord.Values[gvLoadJobsCommitted_Delivery_Date.Index]);
  sStart:= VarNullToString(ARecord.Values[gvLoadJobsMfg_Start.Index]);
  if ((sComm <> '') AND (sStart <> '')) then
  begin
    dComm := StrToDate(sComm);
    dStart:= StrToDate(sStart);
    dResult := dComm - dStart;
    if dResult < 7 then AStyle := dmMfgQuantities.cxStyle12;
  end;
end;

procedure TfrmMfgQuantities.gvLoadJobsMillingRatioStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  scellValue, lookupDept, sHours: String;
  fCellValue, fHours: real;
  cellValue, hours: integer;
  HoursColumn: TcxCustomGridTableItem;
begin
  inherited;
  scellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if Length(sCellValue) = 0 then exit;
  fcellValue := StrToFloat(sCellValue);
  cellValue := Round(fCellValue);

  if ContainsText(AItem.Caption,'Mill') then
  begin
    LookupDept := 'Milling';
    HoursColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('Field_Mil_BaselineTotal');
  end;
  if ContainsText(AItem.Caption,'Face') then
  begin
    LookupDept := 'FaceFrame';
    HoursColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('Field_FF_BaselineTotal');
  end;
  if ContainsText(AItem.Caption,'Nail') then
  begin
    LookupDept := 'Nailing';
    HoursColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('Field_Nail_BaselineTotal');
  end;
  if ContainsText(AItem.Caption,'Sand') then
  begin
    LookupDept := 'Sanding';
    HoursColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('Field_Sanding_BaselineTotal');
  end;
  if ContainsText(AItem.Caption,'Doors') then
  begin
    LookupDept := 'Doors';
    HoursColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('Field_CDR_BaselineTotal');
  end;
  if ContainsText(AItem.Caption,'Custom') then
  begin
    LookupDept := 'Custom';
    HoursColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('Field_Custom_BaselineTotal');
  end;
  if ContainsText(AItem.Caption,'Finish') then
  begin
    LookupDept := 'Finishing';
    HoursColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('Field_Finish_BaselineTotal');
  end;
  if ContainsText(AItem.Caption,'Final') then
  begin
    LookupDept := 'Final';
    HoursColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('Field_Final_BaselineTotal');
  end;
  if ContainsText(AItem.Caption,'Storage') then
  begin
    LookupDept := 'Storage';
    HoursColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('Field_Storage_BaselineTotal');
  end;

  sHours := VarToStr(ARecord.Values[HoursColumn.Index]);
  if Length(sHours) = 0 then sHours := '0';
    fHours := StrToFloat(sHours);
  Hours := Round(fHours);

  if mMfgRatios.Locate('Department',LookupDept,[]) then
  begin
    if hours < mMfgRatios.FieldByName('IgnoreHoursBelow').AsInteger then exit;

    if (cellValue < mMfgRatios.FieldByName('LowerExtreme').AsInteger) then AStyle := dmMfgQuantities.styLowerExtreme
    else
    if (cellValue >= mMfgRatios.FieldByName('LowerExtreme').AsInteger) and
      (cellValue < mMfgRatios.FieldByName('Lower').AsInteger) then AStyle := dmMfgQuantities.styLower
    else
    if cellValue > mMfgRatios.FieldByName('UpperExtreme').AsInteger then AStyle := dmMfgQuantities.styUpperExtreme
    else
    if (cellValue <= mMfgRatios.FieldByName('UpperExtreme').AsInteger) and
        (cellValue > mMfgRatios.FieldByName('Upper').AsInteger) then AStyle := dmMfgQuantities.styUpper;
  end;
end;

procedure TfrmMfgQuantities.gvLoadJobsMillingRatioStylesGetFooterStyleEx(
  Sender: TcxGridTableView; ARow: TcxCustomGridRow; AColumn: TcxGridColumn;
  AFooterGroupLevel: Integer; var AStyle: TcxStyle);
var
  scellValue, lookupDept: String;
  fCellValue: real;
  cellValue: integer;
begin
  inherited;
  if ARow = nil then exit;

  scellValue := VarToStr(Sender.DataController.Summary.GroupSummaryDisplayValues[ARow.Index, AFooterGroupLevel,28]);
  sHours := VarToStr(Sender.DataController.Summary.GroupSummaryDisplayValues[ARow.Index, AFooterGroupLevel,2]);

  fcellValue := StrToFloat(sCellValue);
  cellValue := Round(fCellValue);
  LookupDept := 'Milling';

  if mMfgRatios.Locate('Department',LookupDept,[]) then
  begin
    if (cellValue < mMfgRatios.FieldByName('LowerExtreme').AsInteger) then AStyle := dmMfgQuantities.styLowerExtreme
    else
    if (cellValue >= mMfgRatios.FieldByName('LowerExtreme').AsInteger) and
      (cellValue < mMfgRatios.FieldByName('Lower').AsInteger) then AStyle := dmMfgQuantities.styLower
    else
    if cellValue > mMfgRatios.FieldByName('UpperExtreme').AsInteger then AStyle := dmMfgQuantities.styUpperExtreme
    else
    if (cellValue <= mMfgRatios.FieldByName('UpperExtreme').AsInteger) and
        (cellValue > mMfgRatios.FieldByName('Upper').AsInteger) then AStyle := dmMfgQuantities.styUpper;
  end;
end;

procedure TfrmMfgQuantities.gvLoadJobsMillingRatioStylesGetGroupSummaryStyle(
  Sender: TcxGridTableView; ARow: TcxGridGroupRow; AColumn: TcxGridColumn;
  ASummaryItem: TcxDataSummaryItem; var AStyle: TcxStyle);
var
  scellValue, lookupDept: String;
  fCellValue: real;
  cellValue: integer;
begin
  inherited;
//  if ARow = nil then exit;

  scellValue := VarToStr(Sender.DataController.Summary.GroupSummaryDisplayValues[ARow.Index, ARow.Level,28]);
  if Length(sCellValue) = 0 then exit;

  fcellValue := StrToFloat(sCellValue);
  cellValue := Round(fCellValue);
  LookupDept := 'Milling';

  if mMfgRatios.Locate('Department',LookupDept,[]) then
  begin
    if (cellValue < mMfgRatios.FieldByName('LowerExtreme').AsInteger) then AStyle := dmMfgQuantities.styLowerExtreme
    else
    if (cellValue >= mMfgRatios.FieldByName('LowerExtreme').AsInteger) and
      (cellValue < mMfgRatios.FieldByName('Lower').AsInteger) then AStyle := dmMfgQuantities.styLower
    else
    if cellValue > mMfgRatios.FieldByName('UpperExtreme').AsInteger then AStyle := dmMfgQuantities.styUpperExtreme
    else
    if (cellValue <= mMfgRatios.FieldByName('UpperExtreme').AsInteger) and
        (cellValue > mMfgRatios.FieldByName('Upper').AsInteger) then AStyle := dmMfgQuantities.styUpper;
  end;
end;

procedure TfrmMfgQuantities.gvLoadJobsMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  s: Integer;
begin
  inherited;

  if (Button = mbRight) then
  begin   //And (ssCtrl in Shift)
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
        popChangeSortingFormat.Popup(APoint.X,Apoint.Y)
      end;
    end
  end;
end;

procedure TfrmMfgQuantities.gvLoadJobsMTOStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  MTOColumn: TcxCustomGridTableItem;
begin
  inherited;
  MTOColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('MTO');

  if (MTOColumn <> nil) then
  begin
    if (UpperCase(VarToStr(ARecord.Values[MTOColumn.Index])) = 'COMPLETE')    then aStyle := dmMfgQuantities.cxStyle2;
    if (UpperCase(VarToStr(ARecord.Values[MTOColumn.Index])) = 'PARTIAL')     then aStyle := dmMfgQuantities.cxStyle3;
    if (UpperCase(VarToStr(ARecord.Values[MTOColumn.Index])) = 'NO RECEIPTS') then aStyle := dmMfgQuantities.cxStyle1;
  end;
end;

procedure TfrmMfgQuantities.gvLoadJobsNailingRatioStylesGetFooterStyleEx(
  Sender: TcxGridTableView; ARow: TcxCustomGridRow; AColumn: TcxGridColumn;
  AFooterGroupLevel: Integer; var AStyle: TcxStyle);
var
  scellValue, lookupDept: String;
  fCellValue: real;
  cellValue: integer;
begin
  inherited;
  if ARow = nil then exit;

  scellValue := VarToStr(Sender.DataController.Summary.GroupSummaryDisplayValues[ARow.Index, AFooterGroupLevel,30]);
  if Length(sCellValue) = 0 then exit;

  fcellValue := StrToFloat(sCellValue);
  cellValue := Round(fCellValue);
  LookupDept := 'Nailing';

  if mMfgRatios.Locate('Department',LookupDept,[]) then
  begin
    if (cellValue < mMfgRatios.FieldByName('LowerExtreme').AsInteger) then AStyle := dmMfgQuantities.styLowerExtreme
    else
    if (cellValue >= mMfgRatios.FieldByName('LowerExtreme').AsInteger) and
      (cellValue < mMfgRatios.FieldByName('Lower').AsInteger) then AStyle := dmMfgQuantities.styLower
    else
    if cellValue > mMfgRatios.FieldByName('UpperExtreme').AsInteger then AStyle := dmMfgQuantities.styUpperExtreme
    else
    if (cellValue <= mMfgRatios.FieldByName('UpperExtreme').AsInteger) and
        (cellValue > mMfgRatios.FieldByName('Upper').AsInteger) then AStyle := dmMfgQuantities.styUpper;
  end;
end;

procedure TfrmMfgQuantities.gvLoadJobsNailingRatioStylesGetGroupSummaryStyle(
  Sender: TcxGridTableView; ARow: TcxGridGroupRow; AColumn: TcxGridColumn;
  ASummaryItem: TcxDataSummaryItem; var AStyle: TcxStyle);
var
  scellValue, lookupDept: String;
  fCellValue: real;
  cellValue: integer;
begin
  inherited;
  if ARow = nil then exit;

  scellValue := VarToStr(Sender.DataController.Summary.GroupSummaryDisplayValues[ARow.Index, ARow.Level,30]);
  if Length(sCellValue) = 0 then exit;

  fcellValue := StrToFloat(sCellValue);
  cellValue := Round(fCellValue);
  LookupDept := 'Nailing';

  if mMfgRatios.Locate('Department',LookupDept,[]) then
  begin
    if (cellValue < mMfgRatios.FieldByName('LowerExtreme').AsInteger) then AStyle := dmMfgQuantities.styLowerExtreme
    else
    if (cellValue >= mMfgRatios.FieldByName('LowerExtreme').AsInteger) and
      (cellValue < mMfgRatios.FieldByName('Lower').AsInteger) then AStyle := dmMfgQuantities.styLower
    else
    if cellValue > mMfgRatios.FieldByName('UpperExtreme').AsInteger then AStyle := dmMfgQuantities.styUpperExtreme
    else
    if (cellValue <= mMfgRatios.FieldByName('UpperExtreme').AsInteger) and
        (cellValue > mMfgRatios.FieldByName('Upper').AsInteger) then AStyle := dmMfgQuantities.styUpper;
  end;
end;

procedure TfrmMfgQuantities.gvLoadJobsOrdersEditGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if  AText = '' then AText := VarToStr(ARecord.Values[gvLoadJobsOrders.Index]);
end;

procedure TfrmMfgQuantities.gvLoadJobsOrdersEditPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var
  sSql, sJobIDOrders : string;
begin
  inherited;
  sJobIDOrders := gvLoadJobs.DataController.GetValue(gvLoadJobs.Controller.SelectedRecords[0].RecordIndex, gvLoadJobsJobID.Index);

  sSql := sSql + 'UPDATE pcjobdata SET Orders = '+QuotedStr(VarToStr(DisplayValue))+' WHERE ID = '''+sJobIDOrders+''' ';
  dmManufQuantities.ADOCommand1.CommandText := sSql;
  dmManufQuantities.ADOCommand1.Execute;

  gvLoadJobs.DataController.DataSet.Close;
  gvLoadJobs.DataController.DataSet.Open;
  PCTExpandAll1.Click;
  gvLoadJobs.DataController.Search.Locate(gvLoadJobsJobID.Index, sJobIDOrders);
end;

procedure TfrmMfgQuantities.gvLoadJobsOrdersEditStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  //Color order field by the day of the week
  if (ARecord.Values[gvLoadJobsWeekDays.Index]) = 'Monday' then  AStyle := dmMfgQuantities.styMonday;
  if (ARecord.Values[gvLoadJobsWeekDays.Index]) = 'Tuesday' then  AStyle := dmMfgQuantities.styTuesday;
  if (ARecord.Values[gvLoadJobsWeekDays.Index]) = 'Wednesday' then  AStyle := dmMfgQuantities.styWednesday;
  if (ARecord.Values[gvLoadJobsWeekDays.Index]) = 'Thursday' then  AStyle := dmMfgQuantities.styThursday;
  if (ARecord.Values[gvLoadJobsWeekDays.Index]) = 'Friday' then  AStyle := dmMfgQuantities.styFriday;
  if (ARecord.Values[gvLoadJobsWeekDays.Index]) = 'Saturday' then  AStyle := dmMfgQuantities.stySaturday;
end;

procedure TfrmMfgQuantities.gvLoadJobsOrdersStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  //Color order field by the day of the week
  if (ARecord.Values[gvLoadJobsWeekDays.Index]) = 'Monday' then  AStyle := dmMfgQuantities.styMonday;
  if (ARecord.Values[gvLoadJobsWeekDays.Index]) = 'Tuesday' then  AStyle := dmMfgQuantities.styTuesday;
  if (ARecord.Values[gvLoadJobsWeekDays.Index]) = 'Wednesday' then  AStyle := dmMfgQuantities.styWednesday;
  if (ARecord.Values[gvLoadJobsWeekDays.Index]) = 'Thursday' then  AStyle := dmMfgQuantities.styThursday;
  if (ARecord.Values[gvLoadJobsWeekDays.Index]) = 'Friday' then  AStyle := dmMfgQuantities.styFriday;
  if (ARecord.Values[gvLoadJobsWeekDays.Index]) = 'Saturday' then  AStyle := dmMfgQuantities.stySaturday;
end;

procedure TfrmMfgQuantities.gvLoadJobsSandingRatioStylesGetFooterStyleEx(
  Sender: TcxGridTableView; ARow: TcxCustomGridRow; AColumn: TcxGridColumn;
  AFooterGroupLevel: Integer; var AStyle: TcxStyle);
var
  scellValue, lookupDept: String;
  fCellValue: real;
  cellValue: integer;
begin
  inherited;
  if ARow = nil then exit;

  scellValue := VarToStr(Sender.DataController.Summary.GroupSummaryDisplayValues[ARow.Index, AFooterGroupLevel,31]);
  if Length(sCellValue) = 0 then exit;

  fcellValue := StrToFloat(sCellValue);
  cellValue := Round(fCellValue);
  LookupDept := 'Sanding';

  if mMfgRatios.Locate('Department',LookupDept,[]) then
  begin
    if (cellValue < mMfgRatios.FieldByName('LowerExtreme').AsInteger) then AStyle := dmMfgQuantities.styLowerExtreme
    else
    if (cellValue >= mMfgRatios.FieldByName('LowerExtreme').AsInteger) and
      (cellValue < mMfgRatios.FieldByName('Lower').AsInteger) then AStyle := dmMfgQuantities.styLower
    else
    if cellValue > mMfgRatios.FieldByName('UpperExtreme').AsInteger then AStyle := dmMfgQuantities.styUpperExtreme
    else
    if (cellValue <= mMfgRatios.FieldByName('UpperExtreme').AsInteger) and
        (cellValue > mMfgRatios.FieldByName('Upper').AsInteger) then AStyle := dmMfgQuantities.styUpper;
  end;
end;

procedure TfrmMfgQuantities.gvLoadJobsSandingRatioStylesGetGroupSummaryStyle(
  Sender: TcxGridTableView; ARow: TcxGridGroupRow; AColumn: TcxGridColumn;
  ASummaryItem: TcxDataSummaryItem; var AStyle: TcxStyle);
var
  scellValue, lookupDept: String;
  fCellValue: real;
  cellValue: integer;
begin
  inherited;
  if ARow = nil then exit;

  scellValue := VarToStr(Sender.DataController.Summary.GroupSummaryDisplayValues[ARow.Index, ARow.Level,31]);
  if Length(sCellValue) = 0 then exit;

  fcellValue := StrToFloat(sCellValue);
  cellValue := Round(fCellValue);
  LookupDept := 'Sanding';

  if mMfgRatios.Locate('Department',LookupDept,[]) then
  begin
    if (cellValue < mMfgRatios.FieldByName('LowerExtreme').AsInteger) then AStyle := dmMfgQuantities.styLowerExtreme
    else
    if (cellValue >= mMfgRatios.FieldByName('LowerExtreme').AsInteger) and
      (cellValue < mMfgRatios.FieldByName('Lower').AsInteger) then AStyle := dmMfgQuantities.styLower
    else
    if cellValue > mMfgRatios.FieldByName('UpperExtreme').AsInteger then AStyle := dmMfgQuantities.styUpperExtreme
    else
    if (cellValue <= mMfgRatios.FieldByName('UpperExtreme').AsInteger) and
        (cellValue > mMfgRatios.FieldByName('Upper').AsInteger) then AStyle := dmMfgQuantities.styUpper;
  end;
end;

procedure TfrmMfgQuantities.gvLoadJobsSite_Ready_DateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sReadyDT, sComDD : String;
  dReadyDT, dComDD : TDateTime;
begin
  inherited;

  sJobID   := VarNullToString(ARecord.Values[gvLoadJobsJobID.Index]);
  sReadyDT := VarNullToString(ARecord.Values[gvLoadJobsSite_Ready_Date.Index]);
  sComDD   := VarNullToString(ARecord.Values[gvLoadJobsCommitted_Delivery_Date.Index]);

  if ((sReadyDT <> '') AND (sComDD <> '')) then
  begin
    dReadyDT := StrToDate(sReadyDT);
    dComDD   := StrToDate(sComDD);
    if dReadyDT > dComDD then AStyle := dmMfgQuantities.cxStyle1;
  end;
end;

procedure TfrmMfgQuantities.gvLoadJobsStorageRatioStylesGetFooterStyleEx(
  Sender: TcxGridTableView; ARow: TcxCustomGridRow; AColumn: TcxGridColumn;
  AFooterGroupLevel: Integer; var AStyle: TcxStyle);
var
  scellValue, lookupDept: String;
  fCellValue: real;
  cellValue: integer;
begin
  inherited;
  if ARow = nil then exit;

  scellValue := VarToStr(Sender.DataController.Summary.GroupSummaryDisplayValues[ARow.Index, AFooterGroupLevel,36]);
  if Length(sCellValue) = 0 then exit;

  fcellValue := StrToFloat(sCellValue);
  cellValue := Round(fCellValue);
  LookupDept := 'Storage';

  if mMfgRatios.Locate('Department',LookupDept,[]) then
  begin
    if (cellValue < mMfgRatios.FieldByName('LowerExtreme').AsInteger) then AStyle := dmMfgQuantities.styLowerExtreme
    else
    if (cellValue >= mMfgRatios.FieldByName('LowerExtreme').AsInteger) and
      (cellValue < mMfgRatios.FieldByName('Lower').AsInteger) then AStyle := dmMfgQuantities.styLower
    else
    if cellValue > mMfgRatios.FieldByName('UpperExtreme').AsInteger then AStyle := dmMfgQuantities.styUpperExtreme
    else
    if (cellValue <= mMfgRatios.FieldByName('UpperExtreme').AsInteger) and
        (cellValue > mMfgRatios.FieldByName('Upper').AsInteger) then AStyle := dmMfgQuantities.styUpper;
  end;
end;

procedure TfrmMfgQuantities.gvLoadJobsStorageRatioStylesGetGroupSummaryStyle(
  Sender: TcxGridTableView; ARow: TcxGridGroupRow; AColumn: TcxGridColumn;
  ASummaryItem: TcxDataSummaryItem; var AStyle: TcxStyle);
var
  scellValue, lookupDept: String;
  fCellValue: real;
  cellValue: integer;
begin
  inherited;
  if ARow = nil then exit;

  scellValue := VarToStr(Sender.DataController.Summary.GroupSummaryDisplayValues[ARow.Index, ARow.Level,36]);
  if Length(sCellValue) = 0 then exit;

  fcellValue := StrToFloat(sCellValue);
  cellValue := Round(fCellValue);
  LookupDept := 'Storage';

  if mMfgRatios.Locate('Department',LookupDept,[]) then
  begin
    if (cellValue < mMfgRatios.FieldByName('LowerExtreme').AsInteger) then AStyle := dmMfgQuantities.styLowerExtreme
    else
    if (cellValue >= mMfgRatios.FieldByName('LowerExtreme').AsInteger) and
      (cellValue < mMfgRatios.FieldByName('Lower').AsInteger) then AStyle := dmMfgQuantities.styLower
    else
    if cellValue > mMfgRatios.FieldByName('UpperExtreme').AsInteger then AStyle := dmMfgQuantities.styUpperExtreme
    else
    if (cellValue <= mMfgRatios.FieldByName('UpperExtreme').AsInteger) and
        (cellValue > mMfgRatios.FieldByName('Upper').AsInteger) then AStyle := dmMfgQuantities.styUpper;
  end;
end;

procedure TfrmMfgQuantities.gvLoadJobsWood_Type_FinalStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (ARecord.Values[gvLoadJobsLongLeadMaterial.Index] = True) then AStyle := dmMfgQuantities.cxStyle13;
end;

procedure TfrmMfgQuantities.gvMainScheduleCDR_CustomItems_PercentComplete2GetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;

  if (ARecord.Values[gvMainScheduleHours_CI.Index] <= 0) then AText := 'NA' ;
end;

procedure TfrmMfgQuantities.gvMainScheduleCDR_CustomItems_PercentComplete2StylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (ARecord.Values[gvMainScheduleHours_CI.Index] <= 0) then exit;

  sDepartment  := 'Master Schedule';
  sTask        := 'Custom Dept Complete';
  GetTaskRanges;
  sFinalInspectionStart:= sStart;
  sFinalInspectionEnd  := sEnd;
  sFinalInspectionLate := sLate;

      //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;
//  GetTodaysHours;
//  if bTomorrow then GetTomsHours;
  //CURRENT
  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] >= sStart) AND (ARecord.Values[gvMainScheduleJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] < sStart) AND (ARecord.Values[gvMainScheduleJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvMainScheduleCDR_CustomItems_PercentComplete2.Index] <> 1) AND (ARecord.Values[gvMainScheduleCDR_CustomItems_TotalQty2.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] < sLate) AND (ARecord.Values[gvMainScheduleCDR_CustomItems_PercentComplete2.Index] <> 1) AND (ARecord.Values[gvMainScheduleCDR_CustomItems_TotalQty2.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvMainScheduleCDR_DoorBoring_PercentCompleteGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;

  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;


end;

procedure TfrmMfgQuantities.gvMainScheduleCDR_DoorBoring_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment  := 'CDR';
  sTask        := 'Door Boring';
end;

procedure TfrmMfgQuantities.gvMainScheduleCDR_DoorReceive_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment  := 'CDR';
  sTask        := 'Door Receiving';
end;

procedure TfrmMfgQuantities.gvMainScheduleCDR_DoorSanding_PercentCompleteGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
   if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;


  if (ARecord.Values[gvMainScheduleHours_Doors.Index] <= 0) then AText := 'NA' ;
end;

procedure TfrmMfgQuantities.gvMainScheduleCDR_DoorSanding_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (ARecord.Values[gvMainScheduleHours_Doors.Index] <= 0) then exit;

  sDepartment  := 'Master Schedule';
  sTask        := 'Door Dept Complete';
  GetTaskRanges;

    //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;
  //CURRENT
  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] >= sStart) AND (ARecord.Values[gvMainScheduleJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
//  //YELLOW
  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] < sStart) AND (ARecord.Values[gvMainScheduleJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvMainScheduleCDR_DoorSanding_PercentComplete.Index] <> 1) AND (ARecord.Values[gvMainScheduleCDR_DoorSanding_TotalQty.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] < sLate) AND (ARecord.Values[gvMainScheduleCDR_DoorSanding_PercentComplete.Index] <> 1) AND (ARecord.Values[gvMainScheduleCDR_DoorSanding_TotalQty.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvMainScheduleCommitted_Delivery_DateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sOne, sTwo, sThree, sFour, sFive, sSix : String;
  sGray, sRed, sOrange, sYellow, sBlue : String;
begin
  inherited;

  sToday := DateToStr(Now);

  with dmMfgQuantities.qrySearch do begin
    Close;
    sql.Clear;
    sql.Add('SELECT TOP(5) CalendarDays FROM CALENDAR WHERE ((CalendarDays >= '''+sToday+''') AND (OfficeWorkdays = ''Workday'')) ');
    Open;
    First;
    sOne   := DateToStr(FieldValues['CalendarDays']);
    Next;
    sTwo   := DateToStr(FieldValues['CalendarDays']);
    Next;
    sThree := DateToStr(FieldValues['CalendarDays']);
    Next;
    sFour  := DateToStr(FieldValues['CalendarDays']);
    Next;
    sFive  := DateToStr(FieldValues['CalendarDays']);
    Next;
    sSix    := DateToStr(FieldValues['CalendarDays']);
  end;


  //add 1 day if tomorrow?
  if bTomorrow then begin
    sGray   := sTwo;
    sRed    := sThree;
    sOrange := sFour;
    sYellow := sFive;
    sBlue   := sSix;
  end
  else begin
    sGray   := sOne;
    sRed    := sTwo;
    sOrange := sThree;
    sYellow := sFour;
    sBlue   := sFive;
  end;
  if (ARecord.Values[gvMainScheduleCommitted_Delivery_Date.Index] <= sBlue) AND (ARecord.Values[gvMainScheduleCommitted_Delivery_Date.Index] >= sYellow) then AStyle := dmMfgQuantities.cxStyle14; //blue
  if (ARecord.Values[gvMainScheduleCommitted_Delivery_Date.Index] <= sYellow)   then AStyle := dmMfgQuantities.cxStyle3; //yellow   AND (ARecord.Values[gvMainScheduleCommitted_Delivery_Date.Index] >= sOrange)
  if (ARecord.Values[gvMainScheduleCommitted_Delivery_Date.Index] <= sOrange) then AStyle := dmMfgQuantities.cxStyle10;  //orange
  if (ARecord.Values[gvMainScheduleCommitted_Delivery_Date.Index] <= sRed) then AStyle := dmMfgQuantities.cxStyle1; //red
  if (ARecord.Values[gvMainScheduleCommitted_Delivery_Date.Index] <= sGray) then AStyle := dmMfgQuantities.cxStyle11;  //gray
end;

procedure TfrmMfgQuantities.gvMainScheduleConstruction_TypeStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var sConstructionType : String;
begin
  inherited;
  sConstructionType := VarNullToString(ARecord.Values[gvMainScheduleConstruction_Type.Index]);
  if AnsiContainsText(sConstructionType, 'frameless') then AStyle := dmMfgQuantities.cxStyle3;  //yellow
  if AnsiContainsText(sConstructionType, 'samples') then AStyle := dmMfgQuantities.cxStyle12;  //red
end;

procedure TfrmMfgQuantities.gvMainScheduleDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
var
  colJobNum : TcxGridColumn;
begin
  inherited;
  colJobNum   := gvMainScheduleJobNum;
  ASender     := cxGrid1Level1.GridView.DataController.Summary;
  vJobCount   := ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colJobNum)];
end;

procedure TfrmMfgQuantities.gvMainScheduleDblClick(Sender: TObject);
var
  iRecordID : Integer;
  frmWorkorderScorecard : TfrmWorkorderScorecard;
begin
  inherited;

  Screen.Cursor := crSQLWait;
  frmWorkorderScorecard := TfrmWorkorderScorecard.Create(Self);
  try
    iRecordID := gvMainSchedule.Controller.SelectedRecords[0].RecordIndex;
    sJobID    := gvMainSchedule.DataController.GetValue(iRecordID, gvMainScheduleID.Index);

    frmWorkorderScorecard.JobID := StrToIntDef(self.sJobID,-1);
    frmWorkorderScorecard.Tab := '';
    frmWorkorderScorecard.UserID := gasBinder.UserID;
    frmWorkorderScorecard.ShowModal;
  finally
    frmWorkorderScorecard.Release;
    dmMfgQuantities.qryMainScheduling.Close;
    dmMfgQuantities.qryMainScheduling.Open;
    gvMainSchedule.DataController.DataSet.Locate('JobID', sJobID,[]);
    PCTExpandAll1.Click;
  end;

  Screen.Cursor := crDefault;
end;

procedure TfrmMfgQuantities.gvMainScheduleDoors_Finish_Percent_CompleteGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;


  if (ARecord.Values[gvMainScheduleHours_DoorFinish.Index] <= 0) then AText := 'NA' ;
end;

procedure TfrmMfgQuantities.gvMainScheduleDoors_Finish_Percent_CompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (ARecord.Values[gvMainScheduleHours_DoorFinish.Index] <= 0) then exit;

  sDepartment  := 'Master Schedule';
  sTask        := 'Door Finish Complete';
  GetTaskRanges;


    //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;
//  GetTodaysHours;
//  if bTomorrow then GetTomsHours;
  //CURRENT
  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] >= sStart) AND (ARecord.Values[gvMainScheduleJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
//  //YELLOW
  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] < sStart) AND (ARecord.Values[gvMainScheduleJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvMainScheduleDoors_Finish_Percent_Complete.Index] <> 1)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] < sLate) AND (ARecord.Values[gvMainScheduleDoors_Finish_Percent_Complete.Index] <> 1)) then AStyle := dmMfgQuantities.cxStyle1;

end;

procedure TfrmMfgQuantities.gvMainScheduleEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if ((AItem = gvMainScheduleMasterSchedule_Comment) OR (AItem = gvMainScheduleLink)) then AAllow := True;
end;

procedure TfrmMfgQuantities.gvMainScheduleFF_Total_PercentCompleteGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;


  if (ARecord.Values[gvMainScheduleHours_FaceFrame.Index] <= 0) then AText := 'NA' ;
  if (AText = '') AND (ARecord.Values[gvMainScheduleHours_FaceFrame.Index] > 0) then AText := '0%';
end;

procedure TfrmMfgQuantities.gvMainScheduleFF_Total_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;

  if (ARecord.Values[gvMainScheduleHours_FaceFrame.Index] <= 0) then exit;

  sDepartment  := 'Master Schedule';
  sTask        := 'Face Frame Dept Complete';
  GetTaskRanges;

    //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;
//  GetTodaysHours;
//  if bTomorrow then GetTomsHours;
  //CURRENT
  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] >= sStart) AND (ARecord.Values[gvMainScheduleJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] < sStart) AND (ARecord.Values[gvMainScheduleJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvMainScheduleFF_Total_PercentComplete.Index] <> 1)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] < sLate) AND (ARecord.Values[gvMainScheduleFF_Total_PercentComplete.Index] <> 1)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvMainScheduleFinal_CabinetBoxAssy_PercentCompleteGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
  if AText = '0%' then AText := '';



  if (ARecord.Values[gvMainScheduleHours_EuroBox.Index] <= 0) then AText := 'NA' ;
  if (AText = '') AND (ARecord.Values[gvMainScheduleHours_EuroBox.Index] > 0) then AText := '0%';
end;

procedure TfrmMfgQuantities.gvMainScheduleFinal_CabinetBoxAssy_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var sConstructionType : String;
begin
  inherited;

  if (ARecord.Values[gvMainScheduleHours_EuroBox.Index] <= 0) then exit;

  sConstructionType := VarNullToString(ARecord.Values[gvMainScheduleConstruction_Type.Index]);

  sDepartment  := 'Master Schedule';
  sTask        := 'Euro Box Assembly';
  GetTaskRanges;
  sSandingStart:= sStart;
  sSandingEnd  := sEnd;
  sSandingLate := sLate;
  
      //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;
//  GetTodaysHours;
//  if bTomorrow then GetTomsHours;
  //CURRENT
  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] >= sStart) AND (ARecord.Values[gvMainScheduleJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] < sStart) AND (ARecord.Values[gvMainScheduleJobSchedule.Index] >= sLate)
      AND not AnsiContainsText(sConstructionType, 'frameless') AND (ARecord.Values[gvMainScheduleNail_Total_PercentComplete.Index] <> 1)) then AStyle := dmMfgQuantities.cxStyle3;
  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] < sStart) AND (ARecord.Values[gvMainScheduleJobSchedule.Index] >= sLate)
      AND (ARecord.Values[gvMainScheduleFinal_CabinetBoxAssy_PercentComplete.Index] <> 1)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
//  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] < sLate) AND (ARecord.Values[gvMainScheduleNail_Total_PercentComplete.Index] <> 1)) then AStyle := dmMfgQuantities.cxStyle1;
  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] < sLate) AND (ARecord.Values[gvMainScheduleFinal_CabinetBoxAssy_PercentComplete.Index] <> 1)) then AStyle := dmMfgQuantities.cxStyle1;
//  if (ARecord.Values[gvMainScheduleNail_Total_PercentComplete.Index] = 1) then AStyle := dmMfgQuantities.styOddRow;
end;

procedure TfrmMfgQuantities.gvMainScheduleFinal_FinalInspection_PercentCompleteGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;


  if (ARecord.Values[gvMainScheduleHours_Final.Index] <= 0) then AText := 'NA' ;
end;

procedure TfrmMfgQuantities.gvMainScheduleFinal_Total_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (ARecord.Values[gvMainScheduleHours_Final.Index] <= 0) then exit;
  sDepartment  := 'Master Schedule';
  sTask        := 'Final Assembly Dept Complete';
  GetTaskRanges;


      //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;
//  GetTodaysHours;
//  if bTomorrow then GetTomsHours;
  //CURRENT
  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] >= sStart) AND (ARecord.Values[gvMainScheduleJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] < sStart) AND (ARecord.Values[gvMainScheduleJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvMainScheduleFinal_FinalInspection_PercentComplete.Index] <> 1)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] < sLate) AND (ARecord.Values[gvMainScheduleFinal_FinalInspection_PercentComplete.Index] <> 1)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvMainScheduleFinish_Cabinets_QA_PercentCompleteGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;


  if (ARecord.Values[gvMainScheduleHours_CabFinish.Index] <= 0) then AText := 'NA' ;
end;

procedure TfrmMfgQuantities.gvMainScheduleFinish_Cabinets_QA_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var sConstructionType : String;
begin
  inherited;


  if (ARecord.Values[gvMainScheduleHours_CabFinish.Index] <= 0) then  exit;
  sConstructionType := VarNullToString(ARecord.Values[gvMainScheduleConstruction_Type.Index]);

  sDepartment  := 'Master Schedule';
  sTask        := 'Cabinet Finish Complete';
  GetTaskRanges;
//
//
    //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;
  
  //CURRENT
  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] >= sStart) AND (ARecord.Values[gvMainScheduleJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] < sStart) AND (ARecord.Values[gvMainScheduleJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvMainScheduleFinish_Cabinets_QA_PercentComplete.Index] <> 1)) then AStyle := dmMfgQuantities.cxStyle3;
  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] < sStart) AND (ARecord.Values[gvMainScheduleJobSchedule.Index] >= sLate)
     AND AnsiContainsText(sConstructionType, 'frameless') AND (ARecord.Values[gvMainScheduleFinish_Cabinets_QA_PercentComplete.Index] <> 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] < sLate) AND (ARecord.Values[gvMainScheduleFinish_Cabinets_QA_PercentComplete.Index] <> 1)) then AStyle := dmMfgQuantities.cxStyle1;
//  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] < sLate) AND AnsiContainsText(sConstructionType, 'frameless') AND (ARecord.Values[gvMainScheduleFinish_Cabinets_QA_PercentComplete.Index] <> 0)) then AStyle := dmMfgQuantities.cxStyle1;
//AND not AnsiContainsText(sConstructionType, 'frameless') //AND not AnsiContainsText(sConstructionType, 'frameless')
end;


procedure TfrmMfgQuantities.gvMainScheduleFinish_DDP_Cleaning_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment  := 'Master Schedule';
  sTask        := 'Door Finish Complete';
  //CURRENT
  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] >= sStart) AND (ARecord.Values[gvMainScheduleJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //RED
  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] < sStart) AND (ARecord.Values[gvMainScheduleDDPM_Finish_PercentComplete.Index] <> 1)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvMainScheduleFinish_DDP_Towline_PercentCompleteGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

procedure TfrmMfgQuantities.gvMainScheduleFinish_DDP_Towline_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment  := 'Finishing';
  sTask        := 'DDP - Towline';

end;

procedure TfrmMfgQuantities.gvMainScheduleMaster_Total_WIPGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then
    AText := AText + '%';
end;

procedure TfrmMfgQuantities.gvMainScheduleMfgEng_PercentCompleteGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;

  if (ARecord.Values[gvMainScheduleHours_Eng.Index] <= 0) then AText := 'NA' ;
end;

procedure TfrmMfgQuantities.gvMainScheduleMfgEng_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (ARecord.Values[gvMainScheduleHours_Eng.Index] <= 0) then exit;

  sDepartment  := 'Master Schedule';
  sTask        := 'Engineering Dept Complete';
  GetTaskRanges;

    //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;
  //CURRENT
  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] >= sStart) AND (ARecord.Values[gvMainScheduleJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] < sStart) AND (ARecord.Values[gvMainScheduleMfgEng_PercentComplete.Index] <> 1) AND (ARecord.Values[gvMainScheduleLF_Size_Final.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;  sDepartment  := 'CDR';
end;

procedure TfrmMfgQuantities.gvMainScheduleMfg_StartGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
var
  DateVal: TDateTime;
  sDate: String;
begin
  inherited;
  if Pos(':',AText) > 0 then
  begin
    AText := Copy(AText, Pos(':',AText)+1, Length(AText));
    Trim(AText);
  end;

  if AText <> '' then
  begin
    DateVal := StrToDateTime(AText);
    sDate   := IntToStr(YearOf(DateVal));
    if Length(sDate) = 4 then
    begin
      sDate[1] := #0;//sDate[3];
      sDate[2] := #0;//sDate[4];
      sDate[3] := #0;
      sDate[4] := #0;
      sDate := Trim(sDate);
    end;
    AText:= IntToStr(MonthOf(DateVal)) + '/' + IntToStr(DayOf(DateVal)) {+ '/' + sDate};
  end;
end;

procedure TfrmMfgQuantities.gvMainScheduleMil_Total_PercentCompleteGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;

  if (ARecord.Values[gvMainScheduleHours_Milling.Index] <= 0) then AText := 'NA' ;
  if (AText = '') AND (ARecord.Values[gvMainScheduleHours_Milling.Index] > 0) then AText := '0%';
end;

procedure TfrmMfgQuantities.gvMainScheduleMil_Total_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (ARecord.Values[gvMainScheduleHours_Milling.Index] <= 0) then exit;

  sDepartment  := 'Master Schedule';
  sTask        := 'Milling Dept Complete';
  GetTaskRanges;

      //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;
//  GetTodaysHours;
//  if bTomorrow then GetTomsHours;
  //CURRENT
  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] >= sStart) AND (ARecord.Values[gvMainScheduleJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] < sStart) AND (ARecord.Values[gvMainScheduleJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvMainScheduleMil_Total_PercentComplete.Index] <> 1)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] < sLate) AND (ARecord.Values[gvMainScheduleMil_Total_PercentComplete.Index] <> 1)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvMainScheduleMoldings_Finish_Percent_CompleteGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;

  if (ARecord.Values[gvMainScheduleHours_Moldings.Index] <= 0) then AText := 'NA' ;
end;

procedure TfrmMfgQuantities.gvMainScheduleMoldings_Finish_Percent_CompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (ARecord.Values[gvMainScheduleHours_Moldings.Index] <= 0) then exit;

  sDepartment  := 'Master Schedule';
  sTask        := 'Door Finish Complete';
  GetTaskRanges;

  //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;
//  GetTodaysHours;
//  if bTomorrow then GetTomsHours;
  //CURRENT
  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] >= sStart) AND (ARecord.Values[gvMainScheduleJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] < sStart) AND (ARecord.Values[gvMainScheduleJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvMainScheduleMoldings_Finish_Percent_Complete.Index] <> 1)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] < sLate) AND (ARecord.Values[gvMainScheduleMoldings_Finish_Percent_Complete.Index] <> 1)) then AStyle := dmMfgQuantities.cxStyle1;

end;

procedure TfrmMfgQuantities.gvMainScheduleMold_Pulled_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment  := 'Molding';
  sTask        := 'Gathered';
//  GetTaskRanges;
//  sGatheredStart:= sStart;
//  sGatheredEnd  := sEnd;
//  sGatheredLate := sLate;
//
//    //today or tomorrow?
//  if bTomorrow then begin
//    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
//    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
//    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
//  end;

//  //CURRENT
//  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] >= sStart) AND (ARecord.Values[gvMainScheduleJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
//  //YELLOW
//  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] < sStart) AND (ARecord.Values[gvMainScheduleJobSchedule.Index] >= sLate)
//     AND (ARecord.Values[gvMainScheduleMold_Pulled_PercentComplete.Index] < 1)) then AStyle := dmMfgQuantities.cxStyle3;
//  //RED
//  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] < sLate) AND (ARecord.Values[gvMainScheduleMold_Pulled_PercentComplete.Index] < 1)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvMainScheduleNail_Sanding_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var sConstructionType : String;
begin
  inherited;


  if (ARecord.Values[gvMainScheduleHours_Nailing.Index] <= 0) then exit;

  sConstructionType := VarNullToString(ARecord.Values[gvMainScheduleConstruction_Type.Index]);

  sDepartment  := 'Master Schedule';
  sTask        := 'Nailing Dept Complete';
  GetTaskRanges;
  sSandingStart:= sStart;
  sSandingEnd  := sEnd;
  sSandingLate := sLate;

      //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;

  //CURRENT
  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] >= sStart) AND (ARecord.Values[gvMainScheduleJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] < sStart) AND (ARecord.Values[gvMainScheduleJobSchedule.Index] >= sLate)
       AND (ARecord.Values[gvMainScheduleNail_Total_PercentComplete.Index] <> 1)) then AStyle := dmMfgQuantities.cxStyle3;
  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] < sStart) AND (ARecord.Values[gvMainScheduleJobSchedule.Index] >= sLate)
      AND (ARecord.Values[gvMainScheduleFinal_CabinetBoxAssy_PercentComplete.Index] <> 1)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] < sLate) AND (ARecord.Values[gvMainScheduleNail_Total_PercentComplete.Index] <> 1)) then AStyle := dmMfgQuantities.cxStyle1;
//  if ((ARecord.Values[gvMainScheduleJobSchedule.Index] < sLate) AND AnsiContainsText(sConstructionType, 'frameless') AND (ARecord.Values[gvMainScheduleFinal_CabinetBoxAssy_PercentComplete.Index] <> 1)) then AStyle := dmMfgQuantities.cxStyle1;
//  if (ARecord.Values[gvMainScheduleNail_Total_PercentComplete.Index] = 1) then AStyle := dmMfgQuantities.styOddRow;

end;

procedure TfrmMfgQuantities.gvMainScheduleNail_Stacking_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment  := 'Nailing';
  sTask        := 'Stacking';
end;

procedure TfrmMfgQuantities.gvMainScheduleNail_TotalNail_PercentCompleteGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

procedure TfrmMfgQuantities.gvMainScheduleNail_TotalNail_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment  := 'Nailing';
  sTask        := 'Custom Nailing';

end;

procedure TfrmMfgQuantities.gvMainScheduleNail_Total_PercentCompleteGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;

  if (AText <> NULL) AND (AText <> '') then
  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;

  if (ARecord.Values[gvMainScheduleHours_Nailing.Index] <= 0) then AText := 'NA' ;
  if (AText = '') AND (ARecord.Values[gvMainScheduleHours_Nailing.Index] > 0) then AText := '0%';
end;

procedure TfrmMfgQuantities.gvMainScheduleOrdersStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  //Color order field by the day of the week
  if (ARecord.Values[gvMainScheduleWeekDays.Index]) = 'Monday' then  AStyle := dmMfgQuantities.styMonday;
  if (ARecord.Values[gvMainScheduleWeekDays.Index]) = 'Tuesday' then  AStyle := dmMfgQuantities.styTuesday;
  if (ARecord.Values[gvMainScheduleWeekDays.Index]) = 'Wednesday' then  AStyle := dmMfgQuantities.styWednesday;
  if (ARecord.Values[gvMainScheduleWeekDays.Index]) = 'Thursday' then  AStyle := dmMfgQuantities.styThursday;
  if (ARecord.Values[gvMainScheduleWeekDays.Index]) = 'Friday' then  AStyle := dmMfgQuantities.styFriday;
  if (ARecord.Values[gvMainScheduleWeekDays.Index]) = 'Saturday' then  AStyle := dmMfgQuantities.stySaturday;
end;

procedure TfrmMfgQuantities.gvMainSchedulePercent_Complete_of_JobPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var sOldValue : string;
begin
  inherited;
  sOldValue := VarNullToZero(gvMainSchedule.DataController.DataSet.FieldValues['Percent_Complete_of_Job']);
  //prevent NULL
  if DisplayValue = '' then begin
    DisplayValue := sOldValue;
    Exit;
    Toolbar1.Setfocus;
  end;

  //prevent percentages larger than 100% being entered
  if (DisplayValue > 1) then begin
    DisplayValue := '';
    Exit;
    Toolbar1.Setfocus;
  end;
end;

procedure TfrmMfgQuantities.gvMasterScheduleCBF_Total_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  HighLight: TcxCustomGridTableItem;
begin
  HighLight := (Sender as TcxGridDBTableView).GetColumnByFieldName('CBF_HighLight');

  if (HighLight <> nil) then
  begin
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'RED') then aStyle := dmMfgQuantities.cxStyle1;
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'GREEN') then aStyle := dmMfgQuantities.cxStyle2;
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'YELLOW') then aStyle := dmMfgQuantities.cxStyle3;
  end;
end;

procedure TfrmMfgQuantities.gvMasterScheduleCellClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
begin
  inherited;

  if gvMasterSchedule.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := gvMasterSchedule.Controller.SelectedRecords[0].RecordIndex;
  sLoadJobID := gvMasterSchedule.DataController.GetValue(iRecordID, gvMasterScheduleID.Index);
  sLoadConst := VarNullToString(gvMasterSchedule.DataController.GetValue(iRecordID, gvMasterScheduleConstruction_Type.Index));

  APoint := GetMouseCursorPos;
  APoint := Sender.Site.ScreenToClient((APoint));
  AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);

  if AHitTest is TcxGridRecordHitTest then
  begin
    AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;
    if not(VarIsNull(gvMasterSchedule.DataController.GetValue(iRecordID, gvMasterScheduleMTO.Index))) then
    begin
      if AColumn.DataBinding.FieldName = 'MTO' then   (***  if AColumn.Caption = 'Check/Ref' then ***)
      begin
        with TfrmMTODetailForm.Create(Self) do
        begin
          try
            JobID := gvMasterSchedule.DataController.GetValue(iRecordID, gvMasterScheduleID.Index);
            ShowModal;
          finally
            Free;
          end;
        end;
      end;
    end;
  end;
end;

procedure TfrmMfgQuantities.gvMasterScheduleCommitted_Delivery_DateGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText <> '' then AText:= ShortDateFormat(AText);
end;

procedure TfrmMfgQuantities.gvMasterScheduleCommitted_Delivery_DateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sOne, sTwo, sThree, sFour, sFive, sSix : String;
  sGray, sRed, sOrange, sYellow, sBlue : String;
begin
  inherited;

  sToday := DateToStr(Now);

  with dmMfgQuantities.qrySearch do begin
    Close;
    sql.Clear;
    sql.Add('SELECT TOP(5) CalendarDays FROM CALENDAR WHERE ((CalendarDays >= '''+sToday+''') AND (OfficeWorkdays = ''Workday'')) ');
    Open;
    First;
    sOne   := DateToStr(FieldValues['CalendarDays']);
    Next;
    sTwo   := DateToStr(FieldValues['CalendarDays']);
    Next;
    sThree := DateToStr(FieldValues['CalendarDays']);
    Next;
    sFour  := DateToStr(FieldValues['CalendarDays']);
    Next;
    sFive  := DateToStr(FieldValues['CalendarDays']);
    Next;
    sSix    := DateToStr(FieldValues['CalendarDays']);
  end;


  //add 1 day if tomorrow?
  if bTomorrow then begin
    sGray   := sTwo;
    sRed    := sThree;
    sOrange := sFour;
    sYellow := sFive;
    sBlue   := sSix;
  end
  else begin
    sGray   := sOne;
    sRed    := sTwo;
    sOrange := sThree;
    sYellow := sFour;
    sBlue   := sFive;
  end;
  if (ARecord.Values[gvMasterScheduleCommitted_Delivery_Date.Index] <= sBlue) AND (ARecord.Values[gvMasterScheduleCommitted_Delivery_Date.Index] >= sYellow) then AStyle := dmMfgQuantities.cxStyle14; //blue
  if (ARecord.Values[gvMasterScheduleCommitted_Delivery_Date.Index] <= sYellow)   then AStyle := dmMfgQuantities.cxStyle3; //yellow   AND (ARecord.Values[gvMainScheduleCommitted_Delivery_Date.Index] >= sOrange)
  if (ARecord.Values[gvMasterScheduleCommitted_Delivery_Date.Index] <= sOrange) then AStyle := dmMfgQuantities.cxStyle10;  //orange
  if (ARecord.Values[gvMasterScheduleCommitted_Delivery_Date.Index] <= sRed) then AStyle := dmMfgQuantities.cxStyle1; //red
  if (ARecord.Values[gvMasterScheduleCommitted_Delivery_Date.Index] <= sGray) then AStyle := dmMfgQuantities.cxStyle11;  //gray
end;

procedure TfrmMfgQuantities.gvMasterScheduleConstruction_TypeStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var sConstructionType : String;
begin
  inherited;
  sConstructionType := VarNullToString(ARecord.Values[gvMasterScheduleConstruction_Type.Index]);
  if AnsiContainsText(sConstructionType, 'frameless') then AStyle := dmMfgQuantities.cxStyle3;  //yellow
  if AnsiContainsText(sConstructionType, 'samples') then AStyle := dmMfgQuantities.cxStyle12;  //red
end;

procedure TfrmMfgQuantities.gvMasterScheduleCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmMfgQuantities.gvMasterScheduleCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var
  vDate, dDate, sText: string;
  tmpDate: TDateTime;
begin
  inherited;
  if Pos('-',Copy(AViewInfo.Text,1,28)) > 0 then
  begin
    if (TcxGridGroupRow(AViewInfo.GridRecord).Level = 0) then
    begin
      vDate := Copy(AViewInfo.Text,18,10);
      sText := Copy(AViewInfo.Text,28,Length(AViewInfo.Text)-1);
      tmpDate := StrToDate(Copy(vDate,6,2)+'/'+Copy(vDate,9,2)+'/'+Copy(vDate,1,4));
      dDate := FormatDateTime('mm/dd/yyyy',tmpDate);
      AViewInfo.Text := Copy(AViewInfo.Text,1,17) + dDate + sText;
    end;
  end;
end;

procedure TfrmMfgQuantities.gvMasterScheduleCUS_Total_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  HighLight: TcxCustomGridTableItem;
begin
  HighLight := (Sender as TcxGridDBTableView).GetColumnByFieldName('CUS_HighLight');

  if (HighLight <> nil) then
  begin
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'RED') then aStyle := dmMfgQuantities.cxStyle1;
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'GREEN') then aStyle := dmMfgQuantities.cxStyle2;
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'YELLOW') then aStyle := dmMfgQuantities.cxStyle3;
  end;
end;

procedure TfrmMfgQuantities.gvMasterScheduleDblClick(Sender: TObject);
var
  iRecordID: integer;
  frmWorkorderScorecard : TfrmWorkorderScorecard;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmWorkorderScorecard := TfrmWorkorderScorecard.Create(Self);
  try
    iRecordID := gvMasterSchedule.Controller.SelectedRecords[0].RecordIndex;
    sJobID    := gvMasterSchedule.DataController.GetValue(iRecordID, gvMasterScheduleID.Index);

    frmWorkorderScorecard.JobID := StrToIntDef(self.sJobID,-1);
    frmWorkorderScorecard.Tab := '';
    frmWorkorderScorecard.UserID := gasBinder.UserID;
    frmWorkorderScorecard.ShowModal;
  finally
    frmWorkorderScorecard.Release;
    dmMfgQuantities.qryMainScheduling.Close;
    dmMfgQuantities.qryMainScheduling.Open;
    gvMasterSchedule.DataController.DataSet.Locate('ID', sJobID,[]);
    PCTExpandAll1.Click;
  end;

  Screen.Cursor := crDefault;
end;

procedure TfrmMfgQuantities.gvMasterScheduleDRF_Total_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  HighLight: TcxCustomGridTableItem;
begin
  HighLight := (Sender as TcxGridDBTableView).GetColumnByFieldName('DRF_HighLight');

  if (HighLight <> nil) then
  begin
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'RED') then aStyle := dmMfgQuantities.cxStyle1;
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'GREEN') then aStyle := dmMfgQuantities.cxStyle2;
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'YELLOW') then aStyle := dmMfgQuantities.cxStyle3;
  end;
end;

procedure TfrmMfgQuantities.gvMasterScheduleDRS_Total_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  HighLight: TcxCustomGridTableItem;
begin
  HighLight := (Sender as TcxGridDBTableView).GetColumnByFieldName('DRS_HighLight');

  if (HighLight <> nil) then
  begin
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'RED') then aStyle := dmMfgQuantities.cxStyle1;
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'GREEN') then aStyle := dmMfgQuantities.cxStyle2;
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'YELLOW') then aStyle := dmMfgQuantities.cxStyle3;
  end;
end;

procedure TfrmMfgQuantities.gvMasterScheduleEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if ((AItem = gvMasterScheduleMasterSchedule_Comment)
    OR (AItem = gvMasterScheduleLinkToRedBook)) then AAllow := True;
end;

procedure TfrmMfgQuantities.gvMasterScheduleEng_Total_PercentCompleteGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;

  if Atext = '' then AText := 'NA'
end;

procedure TfrmMfgQuantities.gvMasterScheduleEng_Total_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  HighLight: TcxCustomGridTableItem;
begin
  HighLight := (Sender as TcxGridDBTableView).GetColumnByFieldName('ENG_HighLight');

  if (HighLight <> nil) then
  begin
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'RED') then aStyle := dmMfgQuantities.cxStyle1;
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'GREEN') then aStyle := dmMfgQuantities.cxStyle2;
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'YELLOW') then aStyle := dmMfgQuantities.cxStyle3;
  end;
end;

procedure TfrmMfgQuantities.gvMasterScheduleFAS_Total_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  HighLight: TcxCustomGridTableItem;
begin
  HighLight := (Sender as TcxGridDBTableView).GetColumnByFieldName('FAS_HighLight');

  if (HighLight <> nil) then
  begin
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'RED') then aStyle := dmMfgQuantities.cxStyle1;
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'GREEN') then aStyle := dmMfgQuantities.cxStyle2;
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'YELLOW') then aStyle := dmMfgQuantities.cxStyle3;
  end;
end;

procedure TfrmMfgQuantities.gvMasterScheduleFFA_Total_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  HighLight: TcxCustomGridTableItem;
begin
  HighLight := (Sender as TcxGridDBTableView).GetColumnByFieldName('FFA_HighLight');

  if (HighLight <> nil) then
  begin
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'RED') then aStyle := dmMfgQuantities.cxStyle1;
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'GREEN') then aStyle := dmMfgQuantities.cxStyle2;
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'YELLOW') then aStyle := dmMfgQuantities.cxStyle3;
  end;
end;

procedure TfrmMfgQuantities.gvMasterScheduleMfg_StartGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText <> '' then AText:= ShortDateFormat(AText);
end;

procedure TfrmMfgQuantities.gvMasterScheduleMIG_Total_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  HighLight: TcxCustomGridTableItem;
begin
  HighLight := (Sender as TcxGridDBTableView).GetColumnByFieldName('MIG_HighLight');

  if (HighLight <> nil) then
  begin
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'RED') then aStyle := dmMfgQuantities.cxStyle1;
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'GREEN') then aStyle := dmMfgQuantities.cxStyle2;
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'YELLOW') then aStyle := dmMfgQuantities.cxStyle3;
  end;
end;

procedure TfrmMfgQuantities.gvMasterScheduleMIY_Total_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  HighLight: TcxCustomGridTableItem;
begin
  HighLight := (Sender as TcxGridDBTableView).GetColumnByFieldName('MIY_HighLight');

  if (HighLight <> nil) then
  begin
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'RED') then aStyle := dmMfgQuantities.cxStyle1;
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'GREEN') then aStyle := dmMfgQuantities.cxStyle2;
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'YELLOW') then aStyle := dmMfgQuantities.cxStyle3;
  end;
end;

procedure TfrmMfgQuantities.gvMasterScheduleMLF_Total_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  HighLight: TcxCustomGridTableItem;
begin
  HighLight := (Sender as TcxGridDBTableView).GetColumnByFieldName('MLF_HighLight');

  if (HighLight <> nil) then
  begin
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'RED') then aStyle := dmMfgQuantities.cxStyle1;
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'GREEN') then aStyle := dmMfgQuantities.cxStyle2;
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'YELLOW') then aStyle := dmMfgQuantities.cxStyle3;
  end;
end;

procedure TfrmMfgQuantities.gvMasterScheduleMOL_Total_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  HighLight: TcxCustomGridTableItem;
begin
  HighLight := (Sender as TcxGridDBTableView).GetColumnByFieldName('MOL_HighLight');

  if (HighLight <> nil) then
  begin
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'RED') then aStyle := dmMfgQuantities.cxStyle1;
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'GREEN') then aStyle := dmMfgQuantities.cxStyle2;
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'YELLOW') then aStyle := dmMfgQuantities.cxStyle3;
  end;
end;

procedure TfrmMfgQuantities.gvMasterScheduleMTOStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  MTOColumn: TcxCustomGridTableItem;
begin
  inherited;
  MTOColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('MTO');

  if (MTOColumn <> nil) then
  begin
    if (UpperCase(VarToStr(ARecord.Values[MTOColumn.Index])) = 'COMPLETE')    then aStyle := dmMfgQuantities.cxStyle2;
    if (UpperCase(VarToStr(ARecord.Values[MTOColumn.Index])) = 'PARTIAL')     then aStyle := dmMfgQuantities.cxStyle3;
    if (UpperCase(VarToStr(ARecord.Values[MTOColumn.Index])) = 'NO RECEIPTS') then aStyle := dmMfgQuantities.cxStyle1;
  end;
end;

procedure TfrmMfgQuantities.gvMasterScheduleNAL_Total_PercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  HighLight: TcxCustomGridTableItem;
begin
  HighLight := (Sender as TcxGridDBTableView).GetColumnByFieldName('NAL_HighLight');

  if (HighLight <> nil) then
  begin
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'RED') then aStyle := dmMfgQuantities.cxStyle1;
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'GREEN') then aStyle := dmMfgQuantities.cxStyle2;
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'YELLOW') then aStyle := dmMfgQuantities.cxStyle3;
  end;
end;

procedure TfrmMfgQuantities.gvMasterScheduleOrdersStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  //Color order field by the day of the week
  if (ARecord.Values[gvMasterScheduleWeekDays.Index]) = 'Monday' then  AStyle := dmMfgQuantities.styMonday;
  if (ARecord.Values[gvMasterScheduleWeekDays.Index]) = 'Tuesday' then  AStyle := dmMfgQuantities.styTuesday;
  if (ARecord.Values[gvMasterScheduleWeekDays.Index]) = 'Wednesday' then  AStyle := dmMfgQuantities.styWednesday;
  if (ARecord.Values[gvMasterScheduleWeekDays.Index]) = 'Thursday' then  AStyle := dmMfgQuantities.styThursday;
  if (ARecord.Values[gvMasterScheduleWeekDays.Index]) = 'Friday' then  AStyle := dmMfgQuantities.styFriday;
  if (ARecord.Values[gvMasterScheduleWeekDays.Index]) = 'Saturday' then  AStyle := dmMfgQuantities.stySaturday;
end;

procedure TfrmMfgQuantities.gvMasterScheduleWood_Type_FinalStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (ARecord.Values[gvMasterSchedulelongleadMaterial.Index] = True) then AStyle := dmMfgQuantities.cxStyle13;
end;

procedure TfrmMfgQuantities.gvMfgEngineeringCellClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
  APoint: TPoint;
  AColumn: TcxGridDBBandedColumn;
  AHitTest: TcxCustomGridHitTest;
  sRedBook, sGrayBook: string;
  frmLateChanges: TfrmLateChanges;
begin
  inherited;
  if gvMfgEngineering.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := gvMfgEngineering.Controller.SelectedRecords[0].RecordIndex;

  APoint := GetMouseCursorPos;
  APoint := Sender.Site.ScreenToClient((APoint));
  AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);

  if AHitTest is TcxGridRecordHitTest then
  begin
    AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBBandedColumn;

    if (AColumn.DataBinding.FieldName = 'MTO') and
        (not(VarIsNull(gvMfgEngineering.DataController.GetValue(iRecordID, gvMfgEngineeringMTO.Index)))) then
    begin
      with TfrmMTODetailForm.Create(Self) do
      begin
        try
          JobID := gvMfgEngineering.DataController.GetValue(iRecordID, gvMfgEngineeringJobID.Index);
          ShowModal;
        finally
          Free;
        end;
      end;
    end
    else
    if AColumn.DataBinding.FieldName = 'LinkToRedBook' then
    begin
      sRedBook := VarToStr(gvMfgEngineering.DataController.GetValue(iRecordID, gvMfgEngineeringLinkToRedBook.Index));
      if Length(sRedBook) > 0  then
        ShellExecute(Handle,'open', PChar(sRedBook), nil, nil, SW_SHOWNORMAL);
    end
    else
    if AColumn.DataBinding.FieldName = 'LinkToGrayBook' then
    begin
      sGrayBook := VarToStr(gvMfgEngineering.DataController.GetValue(iRecordID, gvMfgEngineeringLinkToGrayBook.Index));
      if Length(sGrayBook) > 0 then
        ShellExecute(Handle,'open', PChar(sGrayBook), nil, nil, SW_SHOWNORMAL);
    end
    else
    if AColumn.DataBinding.FieldName = 'LateChangeStatus' then
    begin
      frmLateChanges := TfrmLateChanges.Create(Self);
      try
        frmLateChanges.JobID := StrToIntDef(VarToStr(gvMfgEngineering.DataController.GetValue(iRecordID, gvMfgEngineeringJobID.Index)),0);
        frmLateChanges.UserID := gasBinder.UserID;
        frmLateChanges.ShowModal;
      finally
        frmLateChanges.Release;
      end;
    end;
  end;
end;

procedure TfrmMfgQuantities.gvMfgEngineeringCheckOptimization_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;

    //today or tomorrow?
  if bTomorrow then sJobCheckToday := sJobCheckTom;

  sStart  := (ARecord.Values[gvMfgEngineeringEng_Start.Index]);

  //CURRENT
  if (sJobCheckToday = sStart) then AStyle := dmMfgQuantities.cxStyle2;
  //RED
  if (((StrToDate(sJobCheckToday)) > (StrToDate(sStart))) AND (ARecord.Values[gvMfgEngineeringCheckOptimization_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvMfgEngineeringCommitted_Delivery_DateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sOne, sTwo, sThree, sFour, sFive, sSix : String;
  sGray, sRed, sOrange, sYellow, sBlue : String;
begin
  inherited;

  sToday := DateToStr(Now);

  with dmMfgQuantities.qrySearch do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT TOP(5) CalendarDays FROM CALENDAR WHERE ((CalendarDays >= '''+sToday+''') AND (OfficeWorkdays = ''Workday'')) ');
    Open;
    First;
    sOne   := DateToStr(FieldValues['CalendarDays']);
    Next;
    sTwo   := DateToStr(FieldValues['CalendarDays']);
    Next;
    sThree := DateToStr(FieldValues['CalendarDays']);
    Next;
    sFour  := DateToStr(FieldValues['CalendarDays']);
    Next;
    sFive  := DateToStr(FieldValues['CalendarDays']);
    Next;
    sSix   := DateToStr(FieldValues['CalendarDays']);
  end;

  //add 1 day if tomorrow?
  if bTomorrow then
  begin
    sGray   := sTwo;
    sRed    := sThree;
    sOrange := sFour;
    sYellow := sFive;
    sBlue   := sSix;
  end
  else
  begin
    sGray   := sOne;
    sRed    := sTwo;
    sOrange := sThree;
    sYellow := sFour;
    sBlue   := sFive;
  end;

  if (ARecord.Values[gvMfgEngineeringCommitted_Delivery_Date.Index] <= sBlue) AND (ARecord.Values[gvMfgEngineeringCommitted_Delivery_Date.Index] >= sYellow) then AStyle := dmMfgQuantities.cxStyle14;
  if (ARecord.Values[gvMfgEngineeringCommitted_Delivery_Date.Index] <= sYellow) then AStyle := dmMfgQuantities.cxStyle3; //yellow
  if (ARecord.Values[gvMfgEngineeringCommitted_Delivery_Date.Index] <= sOrange) then AStyle := dmMfgQuantities.cxStyle10;  //orange
  if (ARecord.Values[gvMfgEngineeringCommitted_Delivery_Date.Index] <= sRed) then AStyle := dmMfgQuantities.cxStyle1; //red
  if (ARecord.Values[gvMfgEngineeringCommitted_Delivery_Date.Index] <= sGray) then AStyle := dmMfgQuantities.cxStyle11;  //gray
end;

procedure TfrmMfgQuantities.gvMfgEngineeringConstruction_TypeStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var sConstructionType : String;
begin
  inherited;
  sConstructionType := VarNullToString(ARecord.Values[gvMfgEngineeringConstruction_Type.Index]);
  if AnsiContainsText(sConstructionType, 'frameless') then AStyle := dmMfgQuantities.cxStyle3;  //yellow
  if AnsiContainsText(sConstructionType, 'samples') then AStyle := dmMfgQuantities.cxStyle12;  //red
end;

procedure TfrmMfgQuantities.gvMfgEngineeringCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmMfgQuantities.gvMfgEngineeringDblClick(Sender: TObject);
var
  iRecordID : integer;
begin
  inherited;

  if gvMfgEngineering.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crSQLWait;
  try
    if frmDoorOrderingFinish = nil then
      Application.CreateForm(TfrmDoorOrderingFinish, frmDoorOrderingFinish);

    iRecordID  := gvMfgEngineering.Controller.SelectedRecords[0].RecordIndex;
    sJobID     := gvMfgEngineering.DataController.GetValue(iRecordID, gvMfgEngineeringJobID.Index);

    with frmDoorOrderingFinish do
    begin
      frmDoorOrderingFinish.sJobID := self.sJobID;
      frmDoorOrderingFinish.ShowModal;
      end;
    finally
    FreeAndNil(frmDoorOrderingFinish);
    PCTExpandAll1.Click;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmMfgQuantities.gvMfgEngineeringDoorOrder_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;

  if ((VarToStr(ARecord.Values[gvMfgEngineeringDoor_Vendor.Index]) = 'NA') and
      (VarToStr(ARecord.Values[gvMfgEngineeringDrawers_Vendor.Index]) = 'NA')) then exit
  else
  begin
   //today or tomorrow?
    if bTomorrow then sOrderDoors := sOrderDoorsTom;

    //  CURRENT
    if (VarToStr(ARecord.Values[gvMfgEngineeringMfg_Start.Index]) = sOrderDoors) then
      AStyle := dmMfgQuantities.cxStyle2;
    //RED
    if (VarToStr(ARecord.Values[gvMfgEngineeringMfg_Start.Index]) < sOrderDoors) and
      (ARecord.Values[gvMfgEngineeringDoorOrder_Remaining.Index] > 0) then AStyle := dmMfgQuantities.cxStyle1;
  end;
end;

procedure TfrmMfgQuantities.gvMfgEngineeringENG_BBGEng_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;

  //today or tomorrow?
  if bTomorrow then sJobEngToday := sJobEngTom;

  sStart  := (ARecord.Values[gvMfgEngineeringEng_Start.Index]);

  //CURRENT
  if (sJobEngToday = sStart) then AStyle := dmMfgQuantities.cxStyle2;
  //RED
  if (((StrToDate(sJobEngToday)) > (StrToDate(sStart))) AND (ARecord.Values[gvMfgEngineeringENG_BBGEng_RemainingQty.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvMfgEngineeringENG_RedEng_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  //today or tomorrow?
  if bTomorrow then sJobEngToday := sJobEngTom;

  sStart  := (ARecord.Values[gvMfgEngineeringEng_Start.Index]);

  //CURRENT
  if (sJobEngToday = sStart) then AStyle := dmMfgQuantities.cxStyle2;
  //RED
  if (((StrToDate(sJobEngToday)) > (StrToDate(sStart))) AND (ARecord.Values[gvMfgEngineeringENG_RedEng_RemainingQty.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;


procedure TfrmMfgQuantities.gvMfgEngineeringJobEng_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;

  //today or tomorrow?
  if bTomorrow then sJobEngToday := sJobEngTom;

  sStart  := (ARecord.Values[gvMfgEngineeringEng_Start.Index]);

  //CURRENT
  if (sJobEngToday = sStart) then AStyle := dmMfgQuantities.cxStyle2;
  //RED
  if (((StrToDate(sJobEngToday)) > (StrToDate(sStart))) AND (ARecord.Values[gvMfgEngineeringENG_GrayEng_RemainingQty.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvMfgEngineeringJobPrep_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  //today or tomorrow?
  if bTomorrow then sJob := sJobPrepTom else sJob := sJobPrepToday;

  sStart  := VarToStr((ARecord.Values[gvMfgEngineeringEng_Start.Index]));

  //CURRENT
  if (sJob = sStart) then AStyle := dmMfgQuantities.cxStyle2;
  //RED
  if (((StrToDate(sJob)) > ((StrToDate(sStart)))) AND
      (ARecord.Values[gvMfgEngineeringJobPrep_Remaining.Index] > 0)) then
    AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvMfgEngineeringJobReview_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;

    //today or tomorrow?
  if bTomorrow then sJobReviewToday := sJobReviewTom;

  sStart  := (ARecord.Values[gvMfgEngineeringEng_Start.Index]);

  //CURRENT
  if (sJobReviewToday = sStart) then AStyle := dmMfgQuantities.cxStyle2;
  //RED
  if (((StrToDate(sJobReviewToday)) > StrToDate(sStart)) AND (ARecord.Values[gvMfgEngineeringJobReview_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvMfgEngineeringMfgProcessedStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'True') then aStyle := dmMfgQuantities.cxStyle2
  else aStyle := dmMfgQuantities.cxStyle1
end;

procedure TfrmMfgQuantities.gvMfgEngineeringMTOStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  MTOColumn: TcxCustomGridTableItem;
begin
  inherited;
  MTOColumn := (Sender as TcxGridDBBandedTableView).GetColumnByFieldName('MTO');

  if (MTOColumn <> nil) then
  begin
    if (UpperCase(VarToStr(ARecord.Values[MTOColumn.Index])) = 'COMPLETE')    then aStyle := dmMfgQuantities.cxStyle2;
    if (UpperCase(VarToStr(ARecord.Values[MTOColumn.Index])) = 'PARTIAL')     then aStyle := dmMfgQuantities.cxStyle3;
    if (UpperCase(VarToStr(ARecord.Values[MTOColumn.Index])) = 'NO RECEIPTS') then aStyle := dmMfgQuantities.cxStyle1;
  end;
end;

procedure TfrmMfgQuantities.gvMfgEngineeringOrdersStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  //Color order field by the day of the week
  if (ARecord.Values[gvMfgEngineeringWeekDays.Index]) = 'Monday' then  AStyle := dmMfgQuantities.styMonday;
  if (ARecord.Values[gvMfgEngineeringWeekDays.Index]) = 'Tuesday' then  AStyle := dmMfgQuantities.styTuesday;
  if (ARecord.Values[gvMfgEngineeringWeekDays.Index]) = 'Wednesday' then  AStyle := dmMfgQuantities.styWednesday;
  if (ARecord.Values[gvMfgEngineeringWeekDays.Index]) = 'Thursday' then  AStyle := dmMfgQuantities.styThursday;
  if (ARecord.Values[gvMfgEngineeringWeekDays.Index]) = 'Friday' then  AStyle := dmMfgQuantities.styFriday;
  if (ARecord.Values[gvMfgEngineeringWeekDays.Index]) = 'Saturday' then  AStyle := dmMfgQuantities.stySaturday;
end;

procedure TfrmMfgQuantities.gvMfgEngineeringWood_Type_FinalStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  //PURPLE
 if (ARecord.Values[gvMfgEngineeringLongLeadMaterial.Index] = True) then AStyle := dmMfgQuantities.cxStyle13;
end;

procedure TfrmMfgQuantities.gvMfgQuantitiesConstruction_TypeStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var sConstructionType : String;
begin
  inherited;
  sConstructionType := frmMfgQuantities.VarNullToString(ARecord.Values[gvMfgQuantitiesConstruction_Type.Index]);
  if AnsiContainsText(sConstructionType, 'frameless') then AStyle := dmMfgQuantities.cxStyle3;  //yellow
  if AnsiContainsText(sConstructionType, 'samples') then AStyle := dmMfgQuantities.cxStyle12;  //red
end;

procedure TfrmMfgQuantities.gvMfgQuantitiesCustom_LFGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText <> '' then AText := AText + {+#13+#10+} ' Lf';
end;

procedure TfrmMfgQuantities.gvMfgQuantitiesDblClick(Sender: TObject);
var
  iRecordID : Integer;
  isOldForm : boolean;
begin
  inherited;

  if gvMfgQuantities.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crSQLWait;

  iRecordID  := gvMfgQuantities.Controller.SelectedRecords[0].RecordIndex;
  sJobID     := gvMfgQuantities.DataController.GetValue(iRecordID, gvMfgQuantitiesJobID.Index);
  sConst     := gvMfgQuantities.DataController.GetValue(iRecordID, gvMfgQuantitiesConstruction_Type.Index);
  isOldForm  := gvMfgQuantities.DataController.GetValue(iRecordID, gvMfgQuantitiesOldJobEntryForm.Index);

  if isOldForm then
    LaunchJobQtyDataEntryForm(sJobID, sConst)
  else
    LaunchPartQtyDataEntryForm(sJobID);

  with gvMfgQuantities.DataController.DataSet do
  begin
      Locate('ID', sJobID,[]);
  end;

  Screen.Cursor := crDefault;
end;

procedure TfrmMfgQuantities.gvMfgQuantitiesOrdersStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
 //Color order field by the day of the week
  if (ARecord.Values[gvMfgQuantitiesWeekDays.Index]) = 'Monday' then  AStyle := dmMfgQuantities.styMonday;
  if (ARecord.Values[gvMfgQuantitiesWeekDays.Index]) = 'Tuesday' then  AStyle := dmMfgQuantities.styTuesday;
  if (ARecord.Values[gvMfgQuantitiesWeekDays.Index]) = 'Wednesday' then  AStyle := dmMfgQuantities.styWednesday;
  if (ARecord.Values[gvMfgQuantitiesWeekDays.Index]) = 'Thursday' then  AStyle := dmMfgQuantities.styThursday;
  if (ARecord.Values[gvMfgQuantitiesWeekDays.Index]) = 'Friday' then  AStyle := dmMfgQuantities.styFriday;
  if (ARecord.Values[gvMfgQuantitiesWeekDays.Index]) = 'Saturday' then  AStyle := dmMfgQuantities.stySaturday;
end;

procedure TfrmMfgQuantities.gvMfgQuantitiesRaisedPanelsGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText <> '' then AText := AText + {+#13+#10+} ' Pcs';
end;

procedure TfrmMfgQuantities.gvMfgQuantitiesTotalCustomerHrsGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText <> '' then AText := AText + {+#13+#10+} ' Hrs';
end;

procedure TfrmMfgQuantities.gvMillingCommitted_Delivery_DateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var sOne, sTwo, sThree, sFour, sFive, sSix : String; sGray, sRed, sOrange, sYellow, sBlue : String;
begin
  inherited;

  sToday := DateToStr(Now);

  with dmMfgQuantities.qrySearch do begin
    Close;
    sql.Clear;
    sql.Add('SELECT TOP(5) CalendarDays FROM CALENDAR WHERE ((CalendarDays >= '''+sToday+''') AND (OfficeWorkdays = ''Workday'')) ');
    Open;
    First;
    sOne   := DateToStr(FieldValues['CalendarDays']);
    Next;
    sTwo   := DateToStr(FieldValues['CalendarDays']);
    Next;
    sThree := DateToStr(FieldValues['CalendarDays']);
    Next;
    sFour  := DateToStr(FieldValues['CalendarDays']);
    Next;
    sFive  := DateToStr(FieldValues['CalendarDays']);
    Next;
    sSix   := DateToStr(Fieldvalues['CalendarDays']);
  end;


  //add 1 day if tomorrow?
  if bTomorrow then begin
    sGray   := sTwo;
    sRed    := sThree;
    sOrange := sFour;
    sYellow := sFive;
    sBlue   := sSix;
  end
  else begin
    sGray   := sOne;
    sRed    := sTwo;
    sOrange := sThree;
    sYellow := sFour;
    sBlue   := sFive;
  end;

end;

procedure TfrmMfgQuantities.gvMillingNewBeamSaw_Grey_Hours_Remaining2StylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment := 'Milling';
  sLaborID    := '263';
  GetTaskRanges2;
//  GetTodaysHours;
//  if bTomorrow then GetTomsHours;


  //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;

  //CURRENT
  if ((ARecord.Values[gvMillingNewJobSchedule.Index] >= sStart) AND (ARecord.Values[gvMillingNewJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvMillingNewJobSchedule.Index] < sStart) AND (ARecord.Values[gvMillingNewJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvMillingNewBeamSaw_Grey_Hours_Remaining2.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvMillingNewJobSchedule.Index] < sLate) AND (ARecord.Values[gvMillingNewBeamSaw_Grey_Hours_Remaining2.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvMillingNewBeamsaw_Shelves_Hours_RemainingStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;

  //today or tomorrow?
  if bTomorrow then
  begin
    sToday := sTomorrow;
  end;

  sBSToday    := DateToStr(StrToDate(sToday) + 1);
  sBSTomorrow := DateToStr(StrToDate(sTomorrow) + 1);

//  GREEN
  if ((ARecord.Values[gvMillingNewCommittedDeliveryDate.Index] <= sBSTomorrow ) and
       (ARecord.Values[gvMillingNewBeamsaw_Shelves_Hours_Remaining.Index] > 0)) then
    AStyle := dmMfgQuantities.cxStyle2;
//  RED
  if ((ARecord.Values[gvMillingNewCommittedDeliveryDate.Index] <= sBSToday) and
       (ARecord.Values[gvMillingNewBeamsaw_Shelves_Hours_Remaining.Index] > 0)) then
    AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvMillingNewBeamSaw_Yellow_Hours_RemainingGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;

  if AText <> '' then AText := AText + {+#13+#10+} ' Mins';
  if AText = '' then AText := '-';
end;

procedure TfrmMfgQuantities.gvMillingNewBeamSaw_Yellow_Hours_RemainingStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment := 'Milling';
  sLaborID    := '1';
  GetTaskRanges2;

  //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;
  
  //CURRENT
  if ((ARecord.Values[gvMillingNewJobSchedule.Index] >= sStart) AND (ARecord.Values[gvMillingNewJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvMillingNewJobSchedule.Index] < sStart) AND (ARecord.Values[gvMillingNewJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvMillingNewBeamSaw_Yellow_Hours_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvMillingNewJobSchedule.Index] < sLate) AND (ARecord.Values[gvMillingNewBeamSaw_Yellow_Hours_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvMillingNewBeamSaw_Yellow_PercentCompleteGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;

  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
  if AText = '' then AText := '-';
end;

procedure TfrmMfgQuantities.gvMillingNewCommittedDeliveryDateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var sOne, sTwo, sThree, sFour, sFive, sSix : String; sGray, sRed, sOrange, sYellow, sBlue : String;
begin
  inherited;

  sToday := DateToStr(Now);

  with dmMfgQuantities.qrySearch do begin
    Close;
    sql.Clear;
    sql.Add('SELECT TOP(5) CalendarDays FROM CALENDAR WHERE ((CalendarDays >= '''+sToday+''') AND (OfficeWorkdays = ''Workday'')) ');
    Open;
    First;
    sOne   := DateToStr(FieldValues['CalendarDays']);
    Next;
    sTwo   := DateToStr(FieldValues['CalendarDays']);
    Next;
    sThree := DateToStr(FieldValues['CalendarDays']);
    Next;
    sFour  := DateToStr(FieldValues['CalendarDays']);
    Next;
    sFive  := DateToStr(FieldValues['CalendarDays']);
    Next;
    sSix   := DateToStr(FieldValues['CalendarDays']);
  end;

  //add 1 day if tomorrow?
  if bTomorrow then begin
    sGray   := sTwo;
    sRed    := sThree;
    sOrange := sFour;
    sYellow := sFive;
    sBlue   := sSix;
  end
  else begin
    sGray   := sOne;
    sRed    := sTwo;
    sOrange := sThree;
    sYellow := sFour;
    sBlue   := sFive;
  end;

  if (ARecord.Values[gvMillingNewCommittedDeliveryDate.Index] <= sBlue) AND (ARecord.Values[gvMillingNewCommittedDeliveryDate.Index] >= sYellow) then AStyle := dmMfgQuantities.cxStyle14;
  if (ARecord.Values[gvMillingNewCommittedDeliveryDate.Index] <= sYellow) then AStyle := dmMfgQuantities.cxStyle3; //yellow
  if (ARecord.Values[gvMillingNewCommittedDeliveryDate.Index] <= sOrange) then AStyle := dmMfgQuantities.cxStyle10;  //orange
  if (ARecord.Values[gvMillingNewCommittedDeliveryDate.Index] <= sRed) then AStyle := dmMfgQuantities.cxStyle1; //red
  if (ARecord.Values[gvMillingNewCommittedDeliveryDate.Index] <= sGray) then AStyle := dmMfgQuantities.cxStyle11;  //gray
end;

procedure TfrmMfgQuantities.gvMillingNewConstruction_TypeGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
//  if AText <> '' then AText := '';
end;

procedure TfrmMfgQuantities.gvMillingNewConstruction_TypeStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var sConstructionType : String;
begin
  inherited;
  sConstructionType := VarNullToString(ARecord.Values[gvMillingNewConstruction_Type.Index]);
  if AnsiContainsText(sConstructionType, 'frameless') then AStyle := dmMfgQuantities.cxStyle3;  //yellow
  if AnsiContainsText(sConstructionType, 'samples') then AStyle := dmMfgQuantities.cxStyle12;  //red
end;

procedure TfrmMfgQuantities.gvMillingNewCutoff_Brown_Hours_RemainingStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment := 'Milling';
  sLaborID    := '2';
  GetTaskRanges2;

  //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;

  //CURRENT
  if ((ARecord.Values[gvMillingNewJobSchedule.Index] >= sStart) AND (ARecord.Values[gvMillingNewJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvMillingNewJobSchedule.Index] < sStart) AND (ARecord.Values[gvMillingNewJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvMillingNewCutoff_Brown_Hours_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvMillingNewJobSchedule.Index] < sLate) AND (ARecord.Values[gvMillingNewCutoff_Brown_Hours_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvMillingNewCutoff_Green_Hours_RemainingStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment := 'Milling';
  sLaborID    := '3';
  GetTaskRanges2;

  //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;

  //CURRENT
  if ((ARecord.Values[gvMillingNewJobSchedule.Index] >= sStart) AND (ARecord.Values[gvMillingNewJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvMillingNewJobSchedule.Index] < sStart) AND (ARecord.Values[gvMillingNewJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvMillingNewCutoff_Green_Hours_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvMillingNewJobSchedule.Index] < sLate) AND (ARecord.Values[gvMillingNewCutoff_Green_Hours_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvMillingNewCutoff_Grey_Hours_RemainingStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment := 'Milling';
  sLaborID    := '309';
  GetTaskRanges2;

  //CURRENT
  if ((ARecord.Values[gvMillingNewJobSchedule.Index] >= sStart) AND (ARecord.Values[gvMillingNewJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
//  //YELLOW
  if ((ARecord.Values[gvMillingNewJobSchedule.Index] < sStart) AND (ARecord.Values[gvMillingNewJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvMillingNewCutoff_Grey_Hours_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvMillingNewJobSchedule.Index] < sLate) AND (ARecord.Values[gvMillingNewCutoff_Grey_Hours_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvMillingNewCutoff_TK_Hours_RemainingStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  //today or tomorrow?
  if bTomorrow then
  begin
    sToday := sTomorrow;
  end;

//  GREEN
  if ((ARecord.Values[gvMillingNewCommittedDeliveryDate.Index] <= (sTomorrow)) AND
       (ARecord.Values[gvMillingNewCutoff_TK_Hours_Remaining.Index] > 0)) then
    AStyle := dmMfgQuantities.cxStyle2;
//  RED
  if (ARecord.Values[gvMillingNewCommittedDeliveryDate.Index] <= sToday) AND
      (ARecord.Values[gvMillingNewCutoff_TK_Hours_Remaining.Index] > 0)  then
    AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvMillingNewDowelDado_Grey_Hours_RemainingStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment := 'Milling';
  sLaborID    := '231';
  GetTaskRanges2;

  //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;

  //CURRENT
  if ((ARecord.Values[gvMillingNewJobSchedule.Index] >= sStart) AND (ARecord.Values[gvMillingNewJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvMillingNewJobSchedule.Index] < sStart) AND (ARecord.Values[gvMillingNewJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvMillingNewDowelDado_Grey_Hours_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvMillingNewJobSchedule.Index] < sLate) AND (ARecord.Values[gvMillingNewDowelDado_Grey_Hours_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvMillingNewDowelDado_Yellow_Hours_RemainingStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment := 'Milling';
  sLaborID    := '310';
  GetTaskRanges2;

  //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;

  //CURRENT
  if ((ARecord.Values[gvMillingNewJobSchedule.Index] >= sStart) AND (ARecord.Values[gvMillingNewJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
//  //YELLOW
  if ((ARecord.Values[gvMillingNewJobSchedule.Index] < sStart) AND (ARecord.Values[gvMillingNewJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvMillingNewDowelDado_Yellow_Hours_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvMillingNewJobSchedule.Index] < sLate) AND (ARecord.Values[gvMillingNewDowelDado_Yellow_Hours_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvMillingNewEdgeband_Grey_Hours_RemainingStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment := 'Milling';
  sLaborID    := '232';
  GetTaskRanges2;

  //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;

  //CURRENT
  if ((ARecord.Values[gvMillingNewJobSchedule.Index] >= sStart) AND (ARecord.Values[gvMillingNewJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvMillingNewJobSchedule.Index] < sStart) AND (ARecord.Values[gvMillingNewJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvMillingNewEdgeband_Grey_Hours_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvMillingNewJobSchedule.Index] < sLate) AND (ARecord.Values[gvMillingNewEdgeband_Grey_Hours_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvMillingNewEdgeband_Shelves_Hours_RemainingStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var sConstructionType : String;
begin
  inherited;

  sConstructionType := VarNullToString(ARecord.Values[gvMillingNewConstruction_Type.Index]);

  if AnsiContainsText(sConstructionType, 'frameless') then begin

  //today or tomorrow?
  if bTomorrow then begin
    sToday := sTomorrow;
  end;

//  GREEN
  if ((ARecord.Values[gvMillingNewCommittedDeliveryDate.Index] <= (sTomorrow)) AND (ARecord.Values[gvMillingNewEdgeband_Shelves_Hours_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle2;
//  RED
  if (ARecord.Values[gvMillingNewCommittedDeliveryDate.Index] <= sToday) AND (ARecord.Values[gvMillingNewEdgeband_Shelves_Hours_Remaining.Index] > 0)  then AStyle := dmMfgQuantities.cxStyle1;

  end

  else begin

  sDepartment := 'Milling';
  sLaborID    := '5';
  GetTaskRanges2;

  //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;

  //CURRENT
  if ((ARecord.Values[gvMillingNewJobSchedule.Index] >= sStart) AND (ARecord.Values[gvMillingNewJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
//  //YELLOW
  if ((ARecord.Values[gvMillingNewJobSchedule.Index] < sStart) AND (ARecord.Values[gvMillingNewJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvMillingNewEdgeband_Shelves_Hours_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvMillingNewJobSchedule.Index] < sLate) AND (ARecord.Values[gvMillingNewEdgeband_Shelves_Hours_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;

  end;

end;

procedure TfrmMfgQuantities.gvMillingNewEdgeband_Yellow_Hours_RemainingStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment := 'Milling';
  sLaborID    := '306';
  GetTaskRanges2;

  //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;

  //CURRENT
  if ((ARecord.Values[gvMillingNewJobSchedule.Index] >= sStart) AND (ARecord.Values[gvMillingNewJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvMillingNewJobSchedule.Index] < sStart) AND (ARecord.Values[gvMillingNewJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvMillingNewEdgeband_Yellow_Hours_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvMillingNewJobSchedule.Index] < sLate) AND (ARecord.Values[gvMillingNewEdgeband_Yellow_Hours_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvMillingNewMisc_Stacking_Hours_RemainingStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment := 'Milling';
  sLaborID    := '297';
  GetTaskRanges2;

  //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;

  //CURRENT
  if ((ARecord.Values[gvMillingNewJobSchedule.Index] >= sStart) AND (ARecord.Values[gvMillingNewJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
//  //YELLOW
  if ((ARecord.Values[gvMillingNewJobSchedule.Index] < sStart) AND (ARecord.Values[gvMillingNewJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvMillingNewMisc_Stacking_Hours_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvMillingNewJobSchedule.Index] < sLate) AND (ARecord.Values[gvMillingNewMisc_Stacking_Hours_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvMillingNewOrdersStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  //Color order field by the day of the week
  if (ARecord.Values[gvMillingNewWeekDays.Index]) = 'Monday' then  AStyle := dmMfgQuantities.styMonday;
  if (ARecord.Values[gvMillingNewWeekDays.Index]) = 'Tuesday' then  AStyle := dmMfgQuantities.styTuesday;
  if (ARecord.Values[gvMillingNewWeekDays.Index]) = 'Wednesday' then  AStyle := dmMfgQuantities.styWednesday;
  if (ARecord.Values[gvMillingNewWeekDays.Index]) = 'Thursday' then  AStyle := dmMfgQuantities.styThursday;
  if (ARecord.Values[gvMillingNewWeekDays.Index]) = 'Friday' then  AStyle := dmMfgQuantities.styFriday;
  if (ARecord.Values[gvMillingNewWeekDays.Index]) = 'Saturday' then  AStyle := dmMfgQuantities.stySaturday;
end;

procedure TfrmMfgQuantities.gvMillingNewPoint_Fluting_Hours_RemainingStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment := 'Milling';
  sLaborID    := '308';
  GetTaskRanges2;

  //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;

  //CURRENT
  if ((ARecord.Values[gvMillingNewJobSchedule.Index] >= sStart) AND (ARecord.Values[gvMillingNewJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
//  //YELLOW
  if ((ARecord.Values[gvMillingNewJobSchedule.Index] < sStart) AND (ARecord.Values[gvMillingNewJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvMillingNewPoint_Fluting_Hours_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvMillingNewJobSchedule.Index] < sLate) AND (ARecord.Values[gvMillingNewPoint_Fluting_Hours_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvMillingNewPoint_Grey_Hours_RemainingStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment := 'Milling';
  sLaborID    := '230';
  GetTaskRanges2;

  //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;

  //CURRENT
  if ((ARecord.Values[gvMillingNewJobSchedule.Index] >= sStart) AND (ARecord.Values[gvMillingNewJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvMillingNewJobSchedule.Index] < sStart) AND (ARecord.Values[gvMillingNewJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvMillingNewPoint_Grey_Hours_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvMillingNewJobSchedule.Index] < sLate) AND (ARecord.Values[gvMillingNewPoint_Grey_Hours_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvMillingNewPoint_Yellow_Hours_RemainingStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment := 'Milling';
  sLaborID    := '307';
  GetTaskRanges2;

  //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;

  //CURRENT
  if ((ARecord.Values[gvMillingNewJobSchedule.Index] >= sStart) AND (ARecord.Values[gvMillingNewJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
//  //YELLOW
  if ((ARecord.Values[gvMillingNewJobSchedule.Index] < sStart) AND (ARecord.Values[gvMillingNewJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvMillingNewPoint_Yellow_Hours_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvMillingNewJobSchedule.Index] < sLate) AND (ARecord.Values[gvMillingNewPoint_Yellow_Hours_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvMoldingConstruction_TypeStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var sConstructionType : String;
begin
  inherited;
  sConstructionType := VarNullToString(ARecord.Values[gvMoldingConstruction_Type.Index]);
  if AnsiContainsText(sConstructionType, 'frameless') then AStyle := dmMfgQuantities.cxStyle3;  //yellow
  if AnsiContainsText(sConstructionType, 'samples') then AStyle := dmMfgQuantities.cxStyle12;  //red
end;

procedure TfrmMfgQuantities.gvMoldingEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
    if (AItem <> gvMoldingPercentComplete) and (AItem <> gvMoldingMold_Comments) then AAllow := False;
end;

procedure TfrmMfgQuantities.gvMoldingMold_Pulled_PercentCompletePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
    if DisplayValue > 1 then DisplayValue := dmMfgQuantities.qryMolding.FieldValues['Mold_Pulled_PercentComplete'];
end;

procedure TfrmMfgQuantities.gvMoldingOrdersStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  //Color order field by the day of the week
  if (ARecord.Values[gvMoldingWeekDays.Index]) = 'Monday' then  AStyle := dmManufQuantities.styMonday;
  if (ARecord.Values[gvMoldingWeekDays.Index]) = 'Tuesday' then  AStyle := dmManufQuantities.styTuesday;
  if (ARecord.Values[gvMoldingWeekDays.Index]) = 'Wednesday' then  AStyle := dmManufQuantities.styWednesday;
  if (ARecord.Values[gvMoldingWeekDays.Index]) = 'Thursday' then  AStyle := dmManufQuantities.styThursday;
  if (ARecord.Values[gvMoldingWeekDays.Index]) = 'Friday' then  AStyle := dmManufQuantities.styFriday;
  if (ARecord.Values[gvMoldingWeekDays.Index]) = 'Saturday' then  AStyle := dmManufQuantities.stySaturday;
end;

procedure TfrmMfgQuantities.gvMoldingPlanned_Shipped_DateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var sOne, sTwo, sThree, sFour, sFive, sSix : String; sGray, sRed, sOrange, sYellow, sBlue : String;
begin
  inherited;

  sToday := DateToStr(Now);

  with dmMfgQuantities.qrySearch do begin
    Close;
    sql.Clear;
    sql.Add('SELECT TOP(5) CalendarDays FROM CALENDAR WHERE ((CalendarDays >= '''+sToday+''') AND (OfficeWorkdays = ''Workday'')) ');
    Open;
    First;
    sOne   := DateToStr(FieldValues['CalendarDays']);
    Next;
    sTwo   := DateToStr(FieldValues['CalendarDays']);
    Next;
    sThree := DateToStr(FieldValues['CalendarDays']);
    Next;
    sFour  := DateToStr(FieldValues['CalendarDays']);
    Next;
    sFive  := DateToStr(FieldValues['CalendarDays']);
    Next;
    sSix   := DateToStr(FieldValues['CalendarDays']);
  end;

  //add 1 day if tomorrow?
  if bTomorrow then begin
    sGray   := sTwo;
    sRed    := sThree;
    sOrange := sFour;
    sYellow := sFive;
    sBlue   := sSix;
  end
  else begin
    sGray   := sOne;
    sRed    := sTwo;
    sOrange := sThree;
    sYellow := sFour;
    sBlue   := sFive;
  end;

  if (ARecord.Values[gvMoldingCommitted_Delivery_Date.Index] <= sBlue) AND (ARecord.Values[gvMoldingCommitted_Delivery_Date.Index] >= sYellow) then AStyle := dmMfgQuantities.cxStyle14;
  if (ARecord.Values[gvMoldingCommitted_Delivery_Date.Index] <= sYellow) then AStyle := dmMfgQuantities.cxStyle3; //yellow
  if (ARecord.Values[gvMoldingCommitted_Delivery_Date.Index] <= sOrange) then AStyle := dmMfgQuantities.cxStyle10;  //orange
  if (ARecord.Values[gvMoldingCommitted_Delivery_Date.Index] <= sRed) then AStyle := dmMfgQuantities.cxStyle1; //red
  if (ARecord.Values[gvMoldingCommitted_Delivery_Date.Index] <= sGray) then AStyle := dmMfgQuantities.cxStyle11;  //gray
end;

procedure TfrmMfgQuantities.gvMoldingTotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
      //today or tomorrow?
  sDepartment  := 'Molding';
  sTask        := 'Moldings Pulled';
  sLaborID     := '163';
  GetTaskRanges2;

  sMoldingsStart := sStart;
  sMoldingsEnd   := sEnd;
  sMoldingsLate  := sLate;

  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;
  //CURRENT
  if ((ARecord.Values[gvMoldingJobSchedule.Index] >= sStart) AND (ARecord.Values[gvMoldingJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvMoldingJobSchedule.Index] < sStart) AND (ARecord.Values[gvMoldingJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvMoldingRemainingQty.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvMoldingJobSchedule.Index] < sLate) AND (ARecord.Values[gvMoldingRemainingQty.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvNailingConstruction_TypeStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var sConstructionType : String;
begin
  inherited;
  sConstructionType := VarNullToString(ARecord.Values[gvNailingConstruction_Type.Index]);
  if AnsiContainsText(sConstructionType, 'frameless') then AStyle := dmMfgQuantities.cxStyle3;  //yellow
  if AnsiContainsText(sConstructionType, 'samples') then AStyle := dmMfgQuantities.cxStyle12;  //red
end;

procedure TfrmMfgQuantities.gvNailingNAIL_CustomItems_Hours_TotalGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText <> '' then AText := AText + {+#13+#10+} ' Hrs';
end;

procedure TfrmMfgQuantities.gvNailingNAIL_CustomItems_Hours_TotalStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment  := 'Nailing';
  sTask        := 'Custom Items - Nailing';
  sLaborID     := '264';
  GetTaskRanges2;
  sCustomItemsStart:= sStart;
  sCustomItemsEnd  := sEnd;
  sCustomItemsLate := sLate;

    //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;
//  GetTodaysHours;
//  if bTomorrow then GetTomsHours;
  //CURRENT
  if ((ARecord.Values[gvNailingJobSchedule.Index] >= sStart) AND (ARecord.Values[gvNailingJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvNailingJobSchedule.Index] < sStart) AND (ARecord.Values[gvNailingJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvNailingNAIL_CustomItems_Hours_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvNailingJobSchedule.Index] < sLate) AND (ARecord.Values[gvNailingNAIL_CustomItems_Hours_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvNailingNail_CustomNail_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment  := 'Nailing';
  sTask        := 'Custom Nailing';
  sLaborID     := '17';
  GetTaskRanges2;
  sCustomNailingStart:= sStart;
  sCustomNailingEnd  := sEnd;
  sCustomNailingLate := sLate;

      //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;
  //CURRENT
  if ((ARecord.Values[gvNailingJobSchedule.Index] >= sStart) AND (ARecord.Values[gvNailingJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvNailingJobSchedule.Index] < sStart) AND (ARecord.Values[gvNailingJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvNailingNail_CustomNail_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvNailingJobSchedule.Index] < sLate) AND (ARecord.Values[gvNailingNail_CustomNail_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvNailingNail_NailingComplete_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment  := 'Nailing';
  sTask        := 'Nailing Complete';
  sLaborID     := '162';
  GetTaskRanges2;
  sNailCompleteStart:= sStart;
  sNailCompleteEnd  := sEnd;
  sNailCompleteLate := sLate;

      //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;
  //CURRENT
  if ((ARecord.Values[gvNailingJobSchedule.Index] >= sStart) AND (ARecord.Values[gvNailingJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvNailingJobSchedule.Index] < sStart) AND (ARecord.Values[gvNailingJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvNailingNail_NailingComplete_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvNailingJobSchedule.Index] < sLate) AND (ARecord.Values[gvNailingNail_NailingComplete_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvNailingNail_PanelEnds_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment  := 'Nailing';
  sTask        := 'Panel Ends';
  sLaborID     := '20';
  GetTaskRanges2;
  sPanelEndsStart:= sStart;
  sPanelEndsEnd  := sEnd;
  sPanelEndsLate := sLate;

      //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;
  //CURRENT
  if ((ARecord.Values[gvNailingJobSchedule.Index] >= sStart) AND (ARecord.Values[gvNailingJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvNailingJobSchedule.Index] < sStart) AND (ARecord.Values[gvNailingJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvNailingNail_PanelEnds_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvNailingJobSchedule.Index] < sLate) AND (ARecord.Values[gvNailingNail_PanelEnds_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvNailingNail_ProductNail_TotalQtyGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
var sConstructionType : String;  
begin
  inherited;
  sConstructionType := VarNullToString(ARecord.Values[gvNailingConstruction_Type.Index]);
  if (not(AnsiContainsText(sConstructionType, 'Frameless'))  AND (AText <> ''))  then AText := AText + {+#13+#10+} ' Lf';
  if ((AnsiContainsText(sConstructionType, 'Frameless'))  AND (AText <> ''))  then AText := AText + {+#13+#10+} ' Boxes';
end;

procedure TfrmMfgQuantities.gvNailingNail_ProductNail_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment  := 'Nailing';
  sTask        := 'Product Nailing';
  sLaborID     := '18';
  GetTaskRanges2;
  sProductionNailingStart:= sStart;
  sProductionNailingEnd  := sEnd;
  sProductionNailingLate := sLate;

      //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;
  //CURRENT
  if ((ARecord.Values[gvNailingJobSchedule.Index] >= sStart) AND (ARecord.Values[gvNailingJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvNailingJobSchedule.Index] < sStart) AND (ARecord.Values[gvNailingJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvNailingNail_ProductNail_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvNailingJobSchedule.Index] < sLate) AND (ARecord.Values[gvNailingNail_ProductNail_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvNailingNail_Sanding_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment  := 'Nailing';
  sTask        := 'Sanding';
  sLaborID     := '19';
  GetTaskRanges2;
  sSandingStart:= sStart;
  sSandingEnd  := sEnd;
  sSandingLate := sLate;

      //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;
  //CURRENT
  if ((ARecord.Values[gvNailingJobSchedule.Index] >= sStart) AND (ARecord.Values[gvNailingJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvNailingJobSchedule.Index] < sStart) AND (ARecord.Values[gvNailingJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvNailingNail_Sanding_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvNailingJobSchedule.Index] < sLate) AND (ARecord.Values[gvNailingNail_Sanding_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvNailingNail_Stacking_TotalQtyStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  sDepartment  := 'Nailing';
  sTask        := 'Stacking';
  sLaborID     := '16';
  GetTaskRanges2;
  sStackingStart:= sStart;
  sStackingEnd  := sEnd;
  sStackingLate := sLate;

      //today or tomorrow?
  if bTomorrow then begin
    sStart := FloatToStr((StrToFloat(sStart)) + (StrToFloat(sHours)));
    sEnd := FloatToStr((StrToFloat(sEnd)) + (StrToFloat(sTomHours)));
    sLate := FloatToStr((StrToFloat(sLate)) + (StrToFloat(sTomHours)));
  end;
  //CURRENT
  if ((ARecord.Values[gvNailingJobSchedule.Index] >= sStart) AND (ARecord.Values[gvNailingJobSchedule.Index] < sEnd)) then AStyle := dmMfgQuantities.cxStyle2;
  //YELLOW
  if ((ARecord.Values[gvNailingJobSchedule.Index] < sStart) AND (ARecord.Values[gvNailingJobSchedule.Index] >= sLate)
     AND (ARecord.Values[gvNailingNail_Stacking_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle3;
  //RED
  if ((ARecord.Values[gvNailingJobSchedule.Index] < sLate) AND (ARecord.Values[gvNailingNail_Stacking_Remaining.Index] > 0)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvNailingOrdersStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
   //Color order field by the day of the week
  if (ARecord.Values[gvNailingWeekDays.Index]) = 'Monday' then  AStyle := dmMfgQuantities.styMonday;
  if (ARecord.Values[gvNailingWeekDays.Index]) = 'Tuesday' then  AStyle := dmMfgQuantities.styTuesday;
  if (ARecord.Values[gvNailingWeekDays.Index]) = 'Wednesday' then  AStyle := dmMfgQuantities.styWednesday;
  if (ARecord.Values[gvNailingWeekDays.Index]) = 'Thursday' then  AStyle := dmMfgQuantities.styThursday;
  if (ARecord.Values[gvNailingWeekDays.Index]) = 'Friday' then  AStyle := dmMfgQuantities.styFriday;
  if (ARecord.Values[gvNailingWeekDays.Index]) = 'Saturday' then  AStyle := dmMfgQuantities.stySaturday;
end;

procedure TfrmMfgQuantities.gvNailingPlanned_Shipped_DateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var sOne, sTwo, sThree, sFour, sFive, sSix : String; sGray, sRed, sOrange, sYellow, sBlue : String;
begin
  inherited;

  sToday := DateToStr(Now);

  with dmMfgQuantities.qrySearch do begin
    Close;
    sql.Clear;
    sql.Add('SELECT TOP(5) CalendarDays FROM CALENDAR WHERE ((CalendarDays >= '''+sToday+''') AND (OfficeWorkdays = ''Workday'')) ');
    Open;
    First;
    sOne   := DateToStr(FieldValues['CalendarDays']);
    Next;
    sTwo   := DateToStr(FieldValues['CalendarDays']);
    Next;
    sThree := DateToStr(FieldValues['CalendarDays']);
    Next;
    sFour  := DateToStr(FieldValues['CalendarDays']);
    Next;
    sFive  := DateToStr(FieldValues['CalendarDays']);
    Next;
    sSix   := DateToStr(FieldValues['CalendarDays']);
  end;


  //add 1 day if tomorrow?
  if bTomorrow then begin
    sGray   := sTwo;
    sRed    := sThree;
    sOrange := sFour;
    sYellow := sFive;
    sBlue   := sSix;
  end
  else begin
    sGray   := sOne;
    sRed    := sTwo;
    sOrange := sThree;
    sYellow := sFour;
    sBlue   := sFive;
  end;

  if (ARecord.Values[gvNailingCommitted_Delivery_Date.Index] <= sBlue) AND (ARecord.Values[gvNailingCommitted_Delivery_Date.Index] >= sYellow) then AStyle := dmMfgQuantities.cxStyle14;
  if (ARecord.Values[gvNailingCommitted_Delivery_Date.Index] <= sYellow) then AStyle := dmMfgQuantities.cxStyle3; //yellow
  if (ARecord.Values[gvNailingCommitted_Delivery_Date.Index] <= sOrange) then AStyle := dmMfgQuantities.cxStyle10;  //orange
  if (ARecord.Values[gvNailingCommitted_Delivery_Date.Index] <= sRed) then AStyle := dmMfgQuantities.cxStyle1; //red
  if (ARecord.Values[gvNailingCommitted_Delivery_Date.Index] <= sGray) then AStyle := dmMfgQuantities.cxStyle11;  //gray
end;

procedure TfrmMfgQuantities.gvSchedulingDblClick(Sender: TObject);
var
  iRecordID : Integer;
  FBookMark : TBookmark;
  sThisJobID, sSaveJobID, sNextJobID: string;
begin
  inherited;
  if gvLoadJobs.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crSQLWait;
  try
    FBookMark := TcxGridDBTableView(cxGrid1.ActiveView).DataController.DataSet.BookMark;
    if frmLoadJobsForm = nil then
      Application.CreateForm(TfrmLoadJobsForm, frmLoadJobsForm);

    iRecordID   := gvLoadJobs.Controller.SelectedRecords[0].RecordIndex;
    sThisJobID  := gvLoadJobs.DataController.GetValue(iRecordID, gvLoadJobsJobID.Index);
    sContractor := gvLoadJobs.DataController.GetValue(iRecordID, gvLoadJobsContractor.Index);
    sReady      := VarNullToString(gvLoadJobs.DataController.GetValue(iRecordID, gvLoadJobsSite_Ready_Date.Index));
    sStart      := VarNullToString(gvLoadJobs.DataController.GetValue(iRecordID, gvLoadJobsMfg_Start.Index));
    sDelivery   := VarNullToString(gvLoadJobs.DataController.GetValue(iRecordID, gvLoadJobsCommitted_Delivery_Date.Index));
    sInstall    := VarNullToString(gvLoadJobs.DataController.GetValue(iRecordID, gvLoadJobsPlanned_Install_Date.Index));
    sServices   := VarNullToString(gvLoadJobs.DataController.GetValue(iRecordID, gvLoadJobsServices.Index));
    sDeliveryStatus := VarNullToString(gvLoadJobs.DataController.GetValue(iRecordID, gvLoadJobsCommitted_Delivery_Qualifier.Index));

    sSaveJobID := sThisJobID;
    gvLoadJobs.Controller.GoToNext(False);
    if gvLoadJobs.Controller.SelectedRecordCount > 0 then
    begin
      iRecordID := gvLoadJobs.Controller.SelectedRecords[0].RecordIndex;
      sNextJobID := varToStr(gvLoadJobs.DataController.GetValue(iRecordID, gvLoadJobsJobID.Index));
    end;
    gvLoadJobs.Controller.GoToPrev(False);

    frmLoadJobsForm.sJobID := sThisJobID;
    frmLoadJobsForm.sContractor := sContractor;
    frmLoadJobsForm.sReady := sReady;
    frmLoadJobsForm.sStart := sStart;
    frmLoadJobsForm.sDelivery := sDelivery;
    frmLoadJobsForm.sInstall := sInstall;
    frmLoadJobsForm.sServices := sServices;
    frmLoadJobsForm.sDeliveryStatus := sDeliveryStatus;
    frmLoadJobsForm.sStage := sStage;
    frmLoadJobsForm.ShowModal;
  finally
    FreeAndNil(frmLoadJobsForm);
    try
      dmMfgQuantities.qryScheduling.Close;
      dmMfgQuantities.qryScheduling.Open;
    except
      sleep(2000);
      dmMfgQuantities.qryScheduling.Close;
      dmMfgQuantities.qryScheduling.Open;
    end;
    PCTExpandAll1.Click;
  end;
  gvLoadJobs.DataController.Search.Locate(gvLoadJobsJobID.Index, sSaveJobID);

//  gvLoadJobs.DataController.GotoFirst;
  if not(gvLoadJobs.DataController.Search.Locate(gvLoadJobsJobID.Index, sSaveJobID)) and (Length(sNextJobID) > 0) then
    gvLoadJobs.DataController.Search.Locate(gvLoadJobsJobID.Index, sNextJobID);
  Screen.Cursor := crDefault;
end;

procedure TfrmMfgQuantities.gvSchedulingMfg_Total_PercentCompleteGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then
  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

procedure TfrmMfgQuantities.gvShopWorkLoadColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmMfgQuantities.gvShopWorkLoadCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmMfgQuantities.gvShopWorkLoadDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
begin
  inherited;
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

procedure TfrmMfgQuantities.gvShopWorkLoadEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmMfgQuantities.gvShopWorkLoadOrdersStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (ARecord.Values[gvShopWorkLoadWeekDays.Index]) = 'Monday' then  AStyle := dmMfgQuantities.styMonday;
  if (ARecord.Values[gvShopWorkLoadWeekDays.Index]) = 'Tuesday' then  AStyle := dmMfgQuantities.styTuesday;
  if (ARecord.Values[gvShopWorkLoadWeekDays.Index]) = 'Wednesday' then  AStyle := dmMfgQuantities.styWednesday;
  if (ARecord.Values[gvShopWorkLoadWeekDays.Index]) = 'Thursday' then  AStyle := dmMfgQuantities.styThursday;
  if (ARecord.Values[gvShopWorkLoadWeekDays.Index]) = 'Friday' then  AStyle := dmMfgQuantities.styFriday;
  if (ARecord.Values[gvShopWorkLoadWeekDays.Index]) = 'Saturday' then  AStyle := dmMfgQuantities.stySaturday;
end;

procedure TfrmMfgQuantities.gvShopWorkLoadPercentCompleteGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

procedure TfrmMfgQuantities.gvShopWorkLoadPercentCompletePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var
  sJobID, sTaskID, sOldValue, sDepartment, sWorkstation, sTaskType : String;
  sManufID, sNewValue, sBaseline, sCompletedQty : String;
  sSQL: String;
begin
  inherited;
  sJobID      := gvShopWorkLoad.DataController.GetValue(gvShopWorkLoad.Controller.SelectedRecords[0].RecordIndex, gvShopWorkLoadJobID.Index);
  sTaskID     := gvShopWorkLoad.DataController.GetValue(gvShopWorkLoad.Controller.SelectedRecords[0].RecordIndex, gvShopWorkLoadTask_ID.Index);
  sOldValue   := VarNullToZero(gvShopWorkLoad.DataController.DataSet.FieldValues['PercentComplete']);
  sDepartment := gvShopWorkLoad.DataController.GetValue(gvShopWorkLoad.Controller.SelectedRecords[0].RecordIndex, gvShopWorkLoadDepartment.Index);
  sWorkstation:= gvShopWorkLoad.DataController.GetValue(gvShopWorkLoad.Controller.SelectedRecords[0].RecordIndex, gvShopWorkLoadTask_Group.Index);
  sTaskType   := VarNullToString(gvShopWorkLoad.DataController.GetValue(gvShopWorkLoad.Controller.SelectedRecords[0].RecordIndex, gvShopWorkLoadTask_Type.Index));
  sManufID    := gvShopWorkLoad.DataController.GetValue(gvShopWorkLoad.Controller.SelectedRecords[0].RecordIndex, gvShopWorkLoadManufID.Index);

  //prevent NULL
  if DisplayValue = '' then
  begin
    DisplayValue := sOldValue;
    Exit;
    Toolbar1.Setfocus;
  end;

  //prevent percentages larger than 100% being entered
  if (DisplayValue > 1) then
  begin
    DisplayValue := sOldValue;
    Exit;
    Toolbar1.Setfocus;
  end;

  sCompletedQty := DisplayValue * gvShopWorkLoad.DataController.DataSet.FieldValues['TotalQty'];

  //Get baseline
  with dmMfgQuantities.qrySearch do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT Baseline_UnitsPerHour FROM Manuf_Reference_Labor WHERE LaborID LIKE '''+sTaskID+''' ');
    Open;
    sBaseline := VarNullToZero(FieldValues['Baseline_UnitsPerHour']);
  end;

  sNewValue := DisplayValue;

  //Post changes to ChangeLog
  sSql := 'INSERT INTO ChangeLog_MfgQuantities (JobID,LaborID,ManufID, Department,Task, Description,  OldValue,NewValue,LoggedInBy,LoggedInDate,TaskCompleteDate,ProdBaseline)';
  sSql := sSql + ' VALUES('''+sJobID+''', '''+sTaskID+''', '''+sManufID+''', '''+sDepartment+''','''+sWorkstation+''', '''+sTaskType+''', '''+sCompletedQty+''', '''+DisplayValue+''', '''+gasBinder.UserID+''', '''+DateTimeToStr(Now)+''', '''+DateTimeToStr(Now)+''','''+sBaseline+''') ';
  dmMfgQuantities.ADOCommand1.CommandText := sSql;
  dmMfgQuantities.ADOCommand1.Execute;

  //UPDATE TASK QTY TABLE
  sSql := 'UPDATE Manuf_Task_Quantities SET CompletedQty = '''+sCompletedQty+''', PercentComplete = '''+DisplayValue+''' WHERE ManufID = '''+sManufID+''' ';
  dmMfgQuantities.ADOCommand1.CommandText := sSql;
  dmMfgQuantities.ADOCommand1.Execute;
end;

procedure TfrmMfgQuantities.gvShopWorkLoadProductivityPercentGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText <> '' then AText := AText + ' %';

end;

procedure TfrmMfgQuantities.gvWorkloadReport2Committed_Delivery_DateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sOne, sTwo, sThree, sFour, sFive, sSix : String;
  sGray, sRed, sOrange, sYellow, sBlue : String;
begin
  inherited;

  sToday := DateToStr(Now);

  with dmMfgQuantities.qrySearch do begin
    Close;
    sql.Clear;
    sql.Add('SELECT TOP(5) CalendarDays FROM CALENDAR WHERE ((CalendarDays >= '''+sToday+''') AND (OfficeWorkdays = ''Workday'')) ');
    Open;
    First;
    sOne   := DateToStr(FieldValues['CalendarDays']);
    Next;
    sTwo   := DateToStr(FieldValues['CalendarDays']);
    Next;
    sThree := DateToStr(FieldValues['CalendarDays']);
    Next;
    sFour  := DateToStr(FieldValues['CalendarDays']);
    Next;
    sFive  := DateToStr(FieldValues['CalendarDays']);
    Next;
    sSix    := DateToStr(FieldValues['CalendarDays']);
  end;


  //add 1 day if tomorrow?
  if bTomorrow then begin
    sGray   := sTwo;
    sRed    := sThree;
    sOrange := sFour;
    sYellow := sFive;
    sBlue   := sSix;
  end
  else begin
    sGray   := sOne;
    sRed    := sTwo;
    sOrange := sThree;
    sYellow := sFour;
    sBlue   := sFive;
  end;
  if (ARecord.Values[gvWorkloadReport2Committed_Delivery_Date.Index] <= sBlue) AND (ARecord.Values[gvWorkloadReport2Committed_Delivery_Date.Index] >= sYellow) then AStyle := dmMfgQuantities.cxStyle14; //blue
  if (ARecord.Values[gvWorkloadReport2Committed_Delivery_Date.Index] <= sYellow)   then AStyle := dmMfgQuantities.cxStyle3; //yellow   AND (ARecord.Values[gvMainScheduleCommitted_Delivery_Date.Index] >= sOrange)
  if (ARecord.Values[gvWorkloadReport2Committed_Delivery_Date.Index] <= sOrange) then AStyle := dmMfgQuantities.cxStyle10;  //orange
  if (ARecord.Values[gvWorkloadReport2Committed_Delivery_Date.Index] <= sRed) then AStyle := dmMfgQuantities.cxStyle1; //red
  if (ARecord.Values[gvWorkloadReport2Committed_Delivery_Date.Index] <= sGray) then AStyle := dmMfgQuantities.cxStyle11;  //gray

end;

procedure TfrmMfgQuantities.gvWorkloadReport2CustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmMfgQuantities.gvWorkloadReport2DataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
begin
  inherited;
  // default compare
  if VarType(V1) = varNull then
  begin
    if VarType(V2) = varNull then
      Compare := 1
    else
      Compare := 0
  end
  else
    if VarType(V2) = varNull then
      Compare := -1
    else
      Compare := VarCompare(V1, V2);
end;

procedure TfrmMfgQuantities.gvWorkloadReport2OrdersStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
   //Color order field by the day of the week
  if (ARecord.Values[gvWorkloadReport2WeekDays.Index]) = 'Monday' then  AStyle := dmMfgQuantities.styMonday;
  if (ARecord.Values[gvWorkloadReport2WeekDays.Index]) = 'Tuesday' then  AStyle := dmMfgQuantities.styTuesday;
  if (ARecord.Values[gvWorkloadReport2WeekDays.Index]) = 'Wednesday' then  AStyle := dmMfgQuantities.styWednesday;
  if (ARecord.Values[gvWorkloadReport2WeekDays.Index]) = 'Thursday' then  AStyle := dmMfgQuantities.styThursday;
  if (ARecord.Values[gvWorkloadReport2WeekDays.Index]) = 'Friday' then  AStyle := dmMfgQuantities.styFriday;
  if (ARecord.Values[gvWorkloadReport2WeekDays.Index]) = 'Saturday' then  AStyle := dmMfgQuantities.stySaturday;
end;

procedure TfrmMfgQuantities.gvWorkloadReport2PercentCompleteGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then
  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
  if AText = '0%' then AText := '';
end;

procedure TfrmMfgQuantities.gvWorkordersCompleteDateHeaderClick(
  Sender: TObject);
var
  frmWoMfg: TfrmWoMfg;
begin
  inherited;
  cxHintStyleController1.HideHint;
  Screen.Cursor := crHourglass;

  frmWoMfg := TfrmWoMfg.Create(Self);
  try
    frmWoMfg.ShowModal;
  finally
    frmWoMfg.Release;
  end;
  PCTRefreshButton1.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmMfgQuantities.gvWorkordersCompleteDateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  //today or tomorrow?
  if bTomorrow then swoCompleteToday := swoCompleteTom;
  //CURRENT
  if (ARecord.Values[gvWorkordersCommitDate.Index] = swoCompleteToday) then AStyle := dmMfgQuantities.cxStyle2;
  //RED
  if ((ARecord.Values[gvWorkordersCommitDate.Index] < swoCompleteToday) AND (ARecord.Values[gvWorkordersCompleteDate.Index] = NULL)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvWorkordersCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmMfgQuantities.gvWorkordersDblClick(Sender: TObject);
var
  frmWorkorderScorecard : TfrmWorkorderScorecard;
begin
  inherited;
  Screen.Cursor := crSQLWait;

  sJobID := TcxGridDBTableView(cxGrid1level1.GridView).DataController.dataset.FieldValues['JobID'];
  sType  := VarNullToString(TcxGridDBTableView(cxGrid1level1.GridView).DataController.dataset.FieldValues['Type']);

  frmWorkorderScorecard := TfrmWorkorderScorecard.Create(Self);
  try
    frmWorkorderScorecard.JobID := StrToIntDef(self.sJobID,-1);
    frmWorkorderScorecard.Tab := 'WO';
    frmWorkorderScorecard.UserID := gasBinder.UserID;
    frmWorkorderScorecard.ShowModal;
  finally
    FreeandNil(frmWorkorderScorecard);
    PCTRefreshButton1.Click;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmMfgQuantities.gvWorkordersEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if ((AItem = gvWorkorderswoLinkToPDF) OR (AItem = gvWorkordersGreenFolderLink)) then AAllow := True;
  
end;

procedure TfrmMfgQuantities.gvWorkordersHighlight_PLStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;

  // Red
  if (ARecord.Values[gvWorkordersHighlight_PL.Index] = True) then AStyle := dmMfgQuantities.cxStyle1;

end;

procedure TfrmMfgQuantities.gvWorkorderswobinnumStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sText: String;
begin
  inherited;
  sText := VarToStr(ARecord.Values[Aitem.Index]);
  if ContainsText(sText,'Completed') then AStyle := dmMfgQuantities.cxStyle2
  else
  if ContainsText(sText,'Partial') then AStyle := dmMfgQuantities.cxStyle3;
end;

procedure TfrmMfgQuantities.gvWorkorderswoEngineeredStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (ARecord.Values[gvWorkordersCommitDate.Index] = swoEngToday) then AStyle := dmMfgQuantities.cxStyle2;
  if ((ARecord.Values[gvWorkordersCommitDate.Index] < swoEngToday) AND (ARecord.Values[gvWorkorderswoEngineered.Index] = NULL)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvWorkorderswoFinishedHeaderClick(Sender: TObject);
var
  frmWoMfg : TfrmWoMfg;
  sDept: String;
begin
  inherited;
  sDept := '';
  cxHintStyleController1.HideHint;
  Screen.Cursor := crHourglass;
  if TcxGridDBColumn(Sender).DataBinding.FieldName = 'woFinished' then sDept := 'Finishing';

  frmWoMfg := TfrmWoMfg.Create(Self);
  try
    frmWoMfg.Department := 'Finishing';
    frmWoMfg.ShowModal;
  finally
    frmWoMfg.Release;
  end;

  PCTRefreshButton1.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmMfgQuantities.gvWorkorderswoFinishedStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  //CURRENT
  if (ARecord.Values[gvWorkordersCommitDate.Index] = swoFinishToday) then AStyle := dmMfgQuantities.cxStyle2;
  //RED
  if ((ARecord.Values[gvWorkordersCommitDate.Index] < swoFinishToday) AND (ARecord.Values[gvWorkorderswoFinished.Index] = NULL)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvWorkorderswoLinkToPDFGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  AText := ExtractFileName(AText);
end;

procedure TfrmMfgQuantities.gvWorkorderswoManufacturedHeaderClick(
  Sender: TObject);
var
  frmWoMfg: TfrmWoMfg;
begin
  inherited;
  cxHintStyleController1.HideHint;
  Screen.Cursor := crHourglass;

  frmWoMfg := TfrmWoMfg.Create(Self);
  try
    frmWoMfg.ShowModal;
  finally
    frmWoMfg.Release;
  end;
  PCTRefreshButton1.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmMfgQuantities.gvWorkorderswoManufacturedStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  //CURRENT
  if (ARecord.Values[gvWorkordersCommitDate.Index] = swoMfgToday) then AStyle := dmMfgQuantities.cxStyle2;
  //RED
  if ((ARecord.Values[gvWorkordersCommitDate.Index] < swoMfgToday) AND (ARecord.Values[gvWorkorderswoManufactured.Index] = NULL)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.gvWorkorderswoReceivedStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
//  CURRENT
  if (ARecord.Values[gvWorkordersCommitDate.Index] = swoEngToday) then AStyle := dmMfgQuantities.cxStyle2;
//  RED
  if ((ARecord.Values[gvWorkordersCommitDate.Index] < swoEngToday) AND (ARecord.Values[gvWorkorderswoReceived.Index] = NULL)) then AStyle := dmMfgQuantities.cxStyle1;
end;

procedure TfrmMfgQuantities.IncompleteDelivery1Click(Sender: TObject);
var iRecordID : Integer; sql1, sNow : String;
begin
  inherited;

  iRecordID  := gvMainSchedule.Controller.SelectedRecords[0].RecordIndex;
  sJobID     := gvMainSchedule.DataController.GetValue(iRecordID, gvMainScheduleID.Index);
  sNow       := DateToStr(Now);

  //UPDATE Job Record to post to Mfg_PlannedShipFlag_Red
  sql1 := 'UPDATE PCJobData SET Mfg_PlannedShipFlag_Gray = '''+sNow+''', Mfg_PlannedShipFlag_Yellow = NULL, MFg_PlannedShipFlag_Red = NULL, MFg_PlannedShipFlag_Orange = NULL WHERE ID = '''+sJobID+''' ';
  dmMfgQuantities.ADOCommand1.CommandText := sql1;
  dmMfgQuantities.ADOCommand1.Execute;

  with gvMainSchedule.DataController.DataSet do begin
      Close;
      Open;
  end;
  PCTExpandAll1.Click;
end;

procedure TfrmMfgQuantities.InstallScorecard1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmShippedReport.exe','INSTALLSCORECARD');
//  Screen.Cursor := crSQLWait;
//  try
//    if frmShippedReport = nil then
////      Application.CreateForm(TdmDoorOrderReport, dmDoorOrderReport);
//      Application.CreateForm(TfrmShippedReport, frmShippedReport);
//    with frmShippedReport do begin
//      frmShippedReport.sCaller := 'INSTALLSCORECARD';
//      frmShippedReport.Show;
//      end;
//    finally
//  end;
//  Screen.Cursor := crDefault;
end;

procedure TfrmMfgQuantities.LaunchJobQtyDataEntryForm(const aJobID, aConst: String);
var
  frmMfgQuantitiesForm: TfrmMfgQuantitiesForm;
begin
  Screen.Cursor := crSQLWait;
  frmMfgQuantitiesForm := TfrmMfgQuantitiesForm.Create(Self);
  try
    frmMfgQuantitiesForm.sJobID   := aJobID;
    frmMfgQuantitiesForm.sConst   := aConst;
    frmMfgQuantitiesForm.ShowModal;
  finally
    frmMfgQuantitiesForm.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmMfgQuantities.LaunchPartQtyDataEntryForm(const aJobID: String);
var
  frmPartsQtyDataEntry: TfrmPartsQtyDataEntry;
begin
  Screen.Cursor := crSQLWait;
  View := cxGrid1.FocusedView as TcxGridTableView;
  DataController := View.DataController;
  TopRow := View.Controller.TopRowIndex;
  FocusedRow := DataController.FocusedRowIndex;

  try
//  frmPartsQtyDataEntry := TfrmPartsQtyDataEntry.Create(Self);
    if frmPartsQtyDataEntry = nil then frmPartsQtyDataEntry := TfrmPartsQtyDataEntry.Create(Self);
    AppLog.msg := 'Parts Qty Created';

    with frmPartsQtyDataEntry do
    begin
      frmPartsQtyDataEntry.JobID   := StrToInt(aJobID);
      frmPartsQtyDataEntry.Stage   := sStage;
      frmPartsQtyDataEntry.ShowModal;
    end;
  finally
//      FreeAndNil(frmPartsQtyDataEntry);
    frmPartsQtyDataEntry.Release;
    AppLog.msg := 'Parts Qty Released';
    gvLoadJobs.DataController.DataSet.Locate('JobID', StrToInt(aJobID),[]);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmMfgQuantities.LaunchReports(const sFile, sExtra: string);
begin
  Screen.Cursor := crHourGlass;
  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True '
     + sExtra,
     ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

procedure TfrmMfgQuantities.LoadMfgRatios;
begin
  qryMfgRatios.Close;
  qryMfgRatios.Open;
  mMfgRatios.Close;
  mMfgRatios.Open;

  while not qryMfgRatios.eof do
  begin
    mMfgRatios.Insert;
    mMfgRatios.FieldByName('Department').AsString := qryMfgRatios.FieldByName('Department').AsString;
    mMfgRatios.FieldByName('Lower').AsInteger := qryMfgRatios.FieldByName('Lower').AsInteger;
    mMfgRatios.FieldByName('Upper').AsInteger := qryMfgRatios.FieldByName('Upper').AsInteger;
    mMfgRatios.FieldByName('LowerExtreme').AsInteger := qryMfgRatios.FieldByName('LowerExtreme').AsInteger;
    mMfgRatios.FieldByName('UpperExtreme').AsInteger := qryMfgRatios.FieldByName('UpperExtreme').AsInteger;
    mMfgRatios.FieldByName('IgnoreHoursBelow').AsInteger := qryMfgRatios.FieldByName('IgnoreHoursBelow').AsInteger;
    mMfgRatios.Post;
    qryMfgRatios.Next;
  end;
  qryMfgRatios.Close;
end;

procedure TfrmMfgQuantities.LaunchReports(const sFile: string);
begin
  Screen.Cursor := crHourGlass;
  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True',
     ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

procedure TfrmMfgQuantities.MaintenanceRequests1Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
    if frmRequestReport = nil then
      Application.CreateForm(TfrmRequestReport, frmRequestReport);
    with frmRequestReport do begin
      frmRequestReport.Show;
      end;
    finally
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmMfgQuantities.ManufacturingAverageLateTaskReport1Click(
  Sender: TObject);
begin
  inherited;
  LaunchReports('gmMFGAverageLateTasksReport.exe');
end;

procedure TfrmMfgQuantities.ManufacturingCalendarReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmManufacturingCalendarReport.exe');
end;

procedure TfrmMfgQuantities.ManufacturingCheckSumClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
    if frmCheckSumReport = nil then
      Application.CreateForm(TfrmCheckSumReport, frmCheckSumReport);
    with frmCheckSumReport do begin
      frmCheckSumReport.Show;
      end;
    finally
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmMfgQuantities.ManufacturingLateTaskReport1Click(
  Sender: TObject);
begin
  LaunchReports('gmMfgLateTaskReport.exe');
end;

procedure TfrmMfgQuantities.ManufacturingPartsQtyReport1Click(
  Sender: TObject);
begin
  inherited;
  LaunchReports('gmManufPartsQtyReport.exe', 'Actual');
end;

procedure TfrmMfgQuantities.ManufacturingPartsQtyReportEstimates1Click(
  Sender: TObject);
begin
  inherited;
  LaunchReports('gmManufPartsQtyReport.exe', 'Estimate');
end;

procedure TfrmMfgQuantities.ManufacturingQuantitiesHistoryReport1Click(
  Sender: TObject);
begin
  inherited;
  LaunchReports('gmMfgChangeLogQuantities.exe');
end;

procedure TfrmMfgQuantities.ManufacturingTasksQtyReport1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmManufTasksQtyReport.exe', 'Actual');
end;

procedure TfrmMfgQuantities.ManufacturingTasksQtyReportEstimates1Click(
  Sender: TObject);
begin
  inherited;
  LaunchReports('gmManufTasksQtyReport.exe', 'Estimate');
end;

procedure TfrmMfgQuantities.MasterScheduleCaptions1Click(Sender: TObject);
begin
  inherited;
  if pctuser.Seclvl <> 111 then exit;

  Screen.Cursor := crSQLWait;
  try
  if frmManufMasterSchedule = nil then
    Application.CreateForm(TfrmManufMasterSchedule, frmManufMasterSchedule);
    frmManufMasterSchedule.ShowModal;
  finally
    FreeAndNil(frmManufMasterSchedule);
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmMfgQuantities.MFGLoadedLFvsShippedLF1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmLoadLFvsShippedLFReport.exe');
end;

procedure TfrmMfgQuantities.MFGLoadedvsCompletedTaskHours1Click(
  Sender: TObject);
begin
  inherited;
  LaunchReports('gmMFGLoadedvsCompletedTaskHoursReport.exe');
end;

procedure TfrmMfgQuantities.MFGProductivityGraph1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmMFGProductivityGraph.exe');
end;

procedure TfrmMfgQuantities.MfgRatio1Click(Sender: TObject);
var
  frmMfgRatios: TfrmMfgRatios;
begin
  inherited;
  frmMfgRatios := TfrmMfgRatios.Create(Self);
  try
    frmMfgRatios.ShowModal;
  finally
    frmMfgRatios.Release;
    LoadMfgRatios;
  end;
end;

procedure TfrmMfgQuantities.Notification(AComponent: TComponent;
  Operation: TOperation);
begin
  inherited;
  if (AComponent = frmPartsQtyDataEntry) and (Operation = opRemove) then
  begin
    Screen.Cursor := crSQLWait;
    try
      //frmPartsQtyDataEntry := nil;
      dmMfgQuantities.qryScheduling.Close;
      dmMfgQuantities.qryScheduling.Open;
      PCTExpandAll1.Click;
      DataController.FocusedRowIndex := FocusedRow;
      View.Controller.TopRowIndex := TopRow;

    finally
      Screen.Cursor := crDefault;
    end;
  end;
end;

procedure TfrmMfgQuantities.OrangeHighlightsClick(Sender: TObject);
var iRecordID : Integer; sql1 : String;
begin
  inherited;
  iRecordID  := gvMainSchedule.Controller.SelectedRecords[0].RecordIndex;
  sJobID     := gvMainSchedule.DataController.GetValue(iRecordID, gvMainScheduleID.Index);

  //UPDATE Job Record to post to Mfg_PlannedShipFlag_Red
  sql1 := 'UPDATE PCJobData SET Mfg_PlannedShipFlag_Orange = 1, Mfg_PlannedShipFlag_Yellow = 0, Mfg_PlannedShipFlag_Red = 0, Mfg_PlannedShipFlag_Gray = NULL WHERE ID = '''+sJobID+''' ';
  dmMfgQuantities.ADOCommand1.CommandText := sql1;
  dmMfgQuantities.ADOCommand1.Execute;

  with gvMainSchedule.DataController.DataSet do begin
      Close;
      Open;
  end;
  PCTExpandAll1.Click;
end;

procedure TfrmMfgQuantities.PartsReference1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmParts.exe');
//  try
//    if frmParts = nil then
//      Application.CreateForm(TfrmParts, frmParts);
//    with frmParts do
//    begin
//      frmParts.ShowModal;
//  end;
//  finally
//    FreeAndNil(frmParts);
//  end;
end;

procedure TfrmMfgQuantities.PCTRefreshButton1Click(Sender: TObject);
begin
  inherited;
  GetDoorOrderDate;
  GetRevenue;
  GetTodaysCommittedDelvDate;
  spUpdateLinkToRedBook.ExecProc;
  spUpdateLinkToGrayBook.ExecProc;
end;

procedure TfrmMfgQuantities.PCTResetGrid1Click(Sender: TObject);
begin
  inherited;
  PCTExpandAll1.Click;
  if cxGrid1.ActiveView = gvWorkorders then cbWorkorders.ItemIndex := 0;
end;

procedure TfrmMfgQuantities.popColorCellPopup(Sender: TObject);
var
  AItem: TcxCustomGridTableItem;
begin
  inherited;
  if AItem <> gvMainScheduleCommitted_Delivery_Date then exit;
end;

procedure TfrmMfgQuantities.ProcessImprovementClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
    if frmCompanyErrors = nil then
//      Application.CreateForm(TdmDoorOrderReport, dmDoorOrderReport);
      Application.CreateForm(TfrmCompanyErrors, frmCompanyErrors);
    with frmCompanyErrors do begin
      frmCompanyErrors.Show;
      end;
    finally
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmMfgQuantities.ProductivityMeasuresReport1Click(Sender: TObject);
var
  sFile: String;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  sFile := 'gmMfgProdReport.exe';
  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'
     + ' dbServer=' + dmMfgQuantities.sServer,
     ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

procedure TfrmMfgQuantities.raining1Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
    if frmTrainingMain = nil then
      Application.CreateForm(TfrmTrainingMain, frmTrainingMain);
    with frmTrainingMain do begin
      frmTrainingMain.Show;
      end;
    finally
//    FreeAndNil(frmTrainingMain);
  end;
  Screen.Cursor := crDefault;
end;

//procedure TfrmMfgQuantities.RestoreGridColumnSettings;
//var
//  i: Integer;
//begin
//  for i := 0 to ComponentCount - 1 do
//  begin
//    if (components[i] is TcxGridDBTableView) then
//    begin
//      ShowMessage((Components[i] as TcxGridDBTableView).Name);
//      LoadGridFromRegistry((Components[i] as TcxGridDBTableView));
//    end
//    else
//      if (components[i] is TcxGridDBBandedTableView) then
//      begin
//        ShowMessage((Components[i] as TcxGridDBBandedTableView).Name);
//        LoadGridFromRegistry((Components[i] as TcxGridDBBandedTableView));
//      end;
//  end;
//end;

procedure TfrmMfgQuantities.btnJobQtyDataEntryClick(Sender: TObject);
//var
//  iRecordID : Integer;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
    if (Length(sLoadJobID) > 0) and (Length(sLoadConst) > 0)  then
    begin
      if not bIsLoadOldForm then
      begin
        LaunchPartQtyDataEntryForm(sLoadJobID);
      end;
    end;
  finally
    try
      AppLog.msg := 'First refresh begin';
      PCTRefreshButton1.Click;
      AppLog.msg := 'First refresh end';
    except
      try
        Sleep(1000);
        PCTRefreshButton1.Click;
      except
        Sleep(2000);
        PCTRefreshButton1.Click;
      end;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmMfgQuantities.btnJobsOnlyClick(Sender: TObject);
var
  AItemList1: TcxFilterCriteriaItemList;
begin
  inherited;
  with gvMasterSchedule.DataController.Filter do
  begin
    Clear;
    Root.Clear;
    AItemList1 := Root.AddItemList(fboAND);
    AItemList1.AddItem(gvMasterScheduleClosed_by_Mfg,foEqual, NULL, 'NULL');
    AItemList1.AddItem(gvMasterScheduleConstruction_Type,foNotEqual,'WorkOrder','Work Order');
    Active := True;
  end;
  gvMasterSchedule.DataController.Groups.FullExpand;
end;

procedure TfrmMfgQuantities.ToolButton8Click(Sender: TObject);
var iRecordID : Integer;
begin
  inherited;
  if gvMfgQuantities.Controller.SelectedRecordCount < 1 then
    exit;
  Screen.Cursor := crSQLWait;
  try
    if frmManufQuantitiesForm = nil then
      Application.CreateForm(TfrmManufQuantitiesForm, frmManufQuantitiesForm);

    iRecordID  := gvMfgQuantities.Controller.SelectedRecords[0].RecordIndex;
    sJobID     := gvMfgQuantities.DataController.GetValue(iRecordID, gvMfgQuantitiesJobID.Index);

    with frmManufQuantitiesForm do begin
      frmManufQuantitiesForm.sJobID   := self.sJobID;
      frmManufQuantitiesForm.ShowModal;
      end;
    finally
    FreeAndNil(frmManufQuantitiesForm);

    //PCTRefreshButton1.Click;
    PCTExpandAll1.Click;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmMfgQuantities.tvFinalAssemblyCommitted_Delivery_DateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sOne, sTwo, sThree, sFour, sFive, sSix : String;
  sGray, sRed, sOrange, sYellow, sBlue : String;
begin
  inherited;

  sToday := DateToStr(Now);

  with dmMfgQuantities.qrySearch do begin
    Close;
    sql.Clear;
    sql.Add('SELECT TOP(5) CalendarDays FROM CALENDAR WHERE ((CalendarDays >= '''+sToday+''') AND (OfficeWorkdays = ''Workday'')) ');
    Open;
    First;
    sOne   := DateToStr(FieldValues['CalendarDays']);
    Next;
    sTwo   := DateToStr(FieldValues['CalendarDays']);
    Next;
    sThree := DateToStr(FieldValues['CalendarDays']);
    Next;
    sFour  := DateToStr(FieldValues['CalendarDays']);
    Next;
    sFive  := DateToStr(FieldValues['CalendarDays']);
    Next;
    sSix    := DateToStr(FieldValues['CalendarDays']);
  end;

  //add 1 day if tomorrow?
  if bTomorrow then
  begin
    sGray   := sTwo;
    sRed    := sThree;
    sOrange := sFour;
    sYellow := sFive;
    sBlue   := sSix;
  end
  else
  begin
    sGray   := sOne;
    sRed    := sTwo;
    sOrange := sThree;
    sYellow := sFour;
    sBlue   := sFive;
  end;
  if (ARecord.Values[tvFinalAssemblyCommitted_Delivery_Date.Index] <= sBlue)
    and (ARecord.Values[tvFinalAssemblyCommitted_Delivery_Date.Index] >= sYellow) then AStyle := dmMfgQuantities.cxStyle14; //blue
  if (ARecord.Values[tvFinalAssemblyCommitted_Delivery_Date.Index] <= sYellow) then AStyle := dmMfgQuantities.cxStyle3; //yellow
  if (ARecord.Values[tvFinalAssemblyCommitted_Delivery_Date.Index] <= sOrange) then AStyle := dmMfgQuantities.cxStyle10;  //orange
  if (ARecord.Values[tvFinalAssemblyCommitted_Delivery_Date.Index] <= sRed)    then AStyle := dmMfgQuantities.cxStyle1; //red
  if (ARecord.Values[tvFinalAssemblyCommitted_Delivery_Date.Index] <= sGray)   then AStyle := dmMfgQuantities.cxStyle11;  //gray
end;

procedure TfrmMfgQuantities.tvFinalAssemblyCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmMfgQuantities.tvFinalAssemblyDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AYear2, AMonth1, AMonth2, ADay: Word;
  T,V: TDateTime;
begin
  inherited;
    //group by week
  if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Tag = cGroupByWeek)and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear2, AMonth2, ADay);
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)), EndOfTheWeek(TDateTime(V2)));
  end 
  //group by month
  else if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Tag = cGroupByMonth) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
    DecodeDate(V1, AYear, AMonth1, ADay);
    DecodeDate(V2, AYear, AMonth2, ADay);
    Compare:= VarCompare(EndOfTheMonth(V1), EndOfTheMonth(V2));
  end
  // group records by quarter
  else if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Tag = cGroupByQuarter) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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
  else if (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Items[AItemIndex].Tag = cGroupByYear) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(cxGrid1Level1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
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

procedure TfrmMfgQuantities.tvFinalAssemblyOrdersStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (ARecord.Values[tvFinalAssemblyWeekDays.Index]) = 'Monday' then    AStyle := dmMfgQuantities.styMonday;
  if (ARecord.Values[tvFinalAssemblyWeekDays.Index]) = 'Tuesday' then   AStyle := dmMfgQuantities.styTuesday;
  if (ARecord.Values[tvFinalAssemblyWeekDays.Index]) = 'Wednesday' then AStyle := dmMfgQuantities.styWednesday;
  if (ARecord.Values[tvFinalAssemblyWeekDays.Index]) = 'Thursday' then  AStyle := dmMfgQuantities.styThursday;
  if (ARecord.Values[tvFinalAssemblyWeekDays.Index]) = 'Friday' then    AStyle := dmMfgQuantities.styFriday;
  if (ARecord.Values[tvFinalAssemblyWeekDays.Index]) = 'Saturday' then  AStyle := dmMfgQuantities.stySaturday;
end;

procedure TfrmMfgQuantities.tvFinalAssemblyPercentCompleteGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
  if AText = '0%' then AText := '';
end;

procedure TfrmMfgQuantities.Format2DigitYear(Sender: TcxCustomGridTableItem;
  ARecord: TcxCustomGridRecord; var AText: string);
begin
  inherited;
  if AText <> '' then AText:= ShortDateFormat(AText);
end;

procedure TfrmMfgQuantities.StartGridLoadTime;
begin
  inherited;
  Toolbar1.SetFocus;
  StartTime       := Now;
  pctSecureStatusBar.Panels.Items[1].Text := 'Loading grid...';
  pctSecureStatusBar.Repaint;
  Screen.Cursor   := crSQLWait;

end;

procedure TfrmMfgQuantities.EndGridLoadTime;
begin
  inherited;

  Screen.Cursor:= crDefault;
  TotalTime:= SecondsBetween(StartTime, Now)+1;
  pctSecureStatusBar.Panels.Items[1].Text:= ('Grid loaded in '
     + IntToStr(TotalTime) + ' seconds');
  pctSecureStatusBar.Repaint;

end;

procedure TfrmMfgQuantities.EstimateHelper1Click(Sender: TObject);
var
  frmEstimateHelper : TfrmEstimateHelper;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmEstimateHelper := TfrmEstimateHelper.Create(Self);
  try
    frmEstimateHelper.ShowModal;
  finally
    frmEstimateHelper.Release;
  end;
  PCTRefreshButton1.Click;
  Screen.Cursor := crDefault;
end;

procedure TfrmMfgQuantities.CheckSumDateFlag;
var sJobID, sDepartment, sTask, sSql, sNow : string;
begin
    inherited;
    sNow  := DateToStr(Now);
    with dmManufQuantities.qrySearch do begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT * FROM CheckSUM_Manuf ');
      Open;
      First;

      while not eof do begin
        sJobID := FieldValues['JobID'];
        sDepartment := FieldValues['Department'];
        sTask := FieldValues['Task'];

        sSql := 'UPDATE Manuf_Checksum_UpdateView SET CheckSUM_Flagged_Date = '''+sNow+''' WHERE JobID = '''+sJobID+'''  ';            //AND Department = '''+sDepartment+'''
        sSql := sSql + 'AND Task_Group LIKE '''+sTask+''' AND CheckSUM_Flagged_Date IS NULL ';
        dmManufQuantities.ADOCommand1.CommandText := sSql;
        dmManufQuantities.ADOCommand1.Execute;
        Next;
      end;

    end;
        sSql := 'UPDATE Manuf_Task_Quantities SET CheckSUM_Flagged_Date = NULL WHERE ManufID NOT IN(SELECT ManufID FROM Manuf_CheckSUM_CurrentRecords)';
        dmManufQuantities.ADOCommand1.CommandText := sSql;
        dmManufQuantities.ADOCommand1.Execute;
end;

end.
