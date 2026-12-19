unit ufrmInstallSchedule;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, PCTExpandAll,
  PCTCollapseAll, ImgList, PCTPageSetup, PCTPrintPreview, PCTPrint,
  PCTResetGrid, PCTRefreshButton, ToolWin, DB, ADODB, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, cxDBData, cxGridLevel, cxClasses, cxControls, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  cxPropertiesStore, cxTextEdit, cxCalendar, strUtils, dateutils, cxVariants,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPScxCommon,
  cxCurrencyEdit, cxPC, cxMemo, cxGridCustomPopupMenu, cxGridPopupMenu,
  StdCtrls, Buttons, cxContainer, cxMaskEdit, cxDropDownEdit,
  cxDBLookupComboBox, cxCheckBox, cxHyperLinkEdit, cxLookAndFeels,
  cxLookAndFeelPainters, dxCore, cxDateUtils, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, System.ImageList, dxPScxDBEditorLnks, dxPSTextLnk,
  dxScrollbarAnnotations, cxImageComboBox, uExecuteApp, System.UITypes,
  dxBarBuiltInMenu, dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts,
  dxPScxExtDBEditorLnks, JvCreateProcess, dxUIAClasses;

type
  TfrmInstallSchedule = class(TPCTSecureForm)
    qryGrid: TADOQuery;
    dsGrid: TDataSource;
    dxComponentPrinter1: TdxComponentPrinter;
    dsReinstate: TDataSource;
    qryReinstate: TADOQuery;
    qryInstall: TADOQuery;
    dsInstall: TDataSource;
    SaveDialog1: TSaveDialog;
    dsMasterHistory: TDataSource;
    qryMasterHistory: TADOQuery;
    ADOCommand1: TADOCommand;
    cxTabControl1: TcxTabControl;
    JvMainMenu1: TJvMainMenu;
    mitmReports: TMenuItem;
    DoorOrders1: TMenuItem;
    CompletionScorecard1: TMenuItem;
    cxGridPopupMenu1: TcxGridPopupMenu;
    dsSearch: TDataSource;
    qrySearch: TADOQuery;
    dsHours: TDataSource;
    qryHours: TADOQuery;
    dsEmployee: TDataSource;
    qryEmployee: TADOQuery;
    dsJobSearch: TDataSource;
    qryJobSearch: TADOQuery;
    dsWOscorecard: TDataSource;
    qryWOscorecard: TADOQuery;
    dsCS: TDataSource;
    qryCS: TADOQuery;
    qryCSHours: TADOQuery;
    dsCSHours: TDataSource;
    dsWonum: TDataSource;
    qryWoNum: TADOQuery;
    dsAddEmp: TDataSource;
    qryAddEmp: TADOQuery;
    dsSearch2: TDataSource;
    qrySearch2: TADOQuery;
    dsCrews: TDataSource;
    qryCrews: TADOQuery;
    InstallTaskHours1: TMenuItem;
    InstallTaskHoursbyJob1: TMenuItem;
    dsTaskHours: TDataSource;
    qryTaskHours: TADOQuery;
    dsInstallQuantities: TDataSource;
    qryInstallQuantities: TADOQuery;
    dsSub: TDataSource;
    qrySub: TADOQuery;
    dsEstimate: TDataSource;
    qryEstimate: TADOQuery;
    EstimatedInstallHours1: TMenuItem;
    dsServices: TDataSource;
    qryServices: TADOQuery;
    dsTimelineRep: TDataSource;
    qryTimelineRep: TADOQuery;
    JobServicesTimelineReport1: TMenuItem;
    dsSMI: TDataSource;
    qrySMI: TADOQuery;
    dsPass: TDataSource;
    qryPass: TADOQuery;
    dsPartsList: TDataSource;
    qryPartsList: TADOQuery;
    dsWoodType: TDataSource;
    qryWoodType: TADOQuery;
    dsFinishType: TDataSource;
    qryFinishType: TADOQuery;
    dsFinishColor: TDataSource;
    qryFinishColor: TADOQuery;
    dsCategory: TDataSource;
    qryCategory: TADOQuery;
    dsSearch3: TDataSource;
    qrySearch3: TADOQuery;
    dsAllowCrew: TDataSource;
    qryAllowCrew: TADOQuery;
    dsSearch4: TDataSource;
    qrySearch4: TADOQuery;
    dsSearchGB: TDataSource;
    qrySearchGB: TADOQuery;
    PunchlistScorecard1: TMenuItem;
    dsUnionInstall: TDataSource;
    qryUnionInstall: TADOQuery;
    dsSearchWo: TDataSource;
    qrySearchWo: TADOQuery;
    dsSearchID: TDataSource;
    qrySearchID: TADOQuery;
    qryWorkorders1: TADOQuery;
    dsWorkorders1: TDataSource;
    dsSearch1: TDataSource;
    qrySearch1: TADOQuery;
    InstallersCalendar1: TMenuItem;
    InstallersPTO1: TMenuItem;
    qryCompletedBy: TADODataSet;
    cxLookAndFeelController1: TcxLookAndFeelController;
    grdSchedule: TcxGrid;
    gvInstall: TcxGridDBTableView;
    gvInstallID: TcxGridDBColumn;
    gvInstallJobID: TcxGridDBColumn;
    gvInstalljobnum: TcxGridDBColumn;
    gvInstallpart: TcxGridDBColumn;
    gvInstallwonum: TcxGridDBColumn;
    gvInstallSales_Class: TcxGridDBColumn;
    gvInstallcontractor: TcxGridDBColumn;
    gvInstalljob_name: TcxGridDBColumn;
    gvInstallOwner: TcxGridDBColumn;
    gvInstallSuitePOBox: TcxGridDBColumn;
    gvInstallpd_Plan: TcxGridDBColumn;
    gvInstallStreet_Num: TcxGridDBColumn;
    gvInstallStreet_Name: TcxGridDBColumn;
    gvInstalljob_location: TcxGridDBColumn;
    gvInstallMiles_From_Shop: TcxGridDBColumn;
    gvInstallMfg_Start: TcxGridDBColumn;
    gvInstallWood_Type_Final: TcxGridDBColumn;
    gvInstallFinish_type: TcxGridDBColumn;
    gvInstallPreWalk_Complete: TcxGridDBColumn;
    gvInstallCommitted_Delivery_Date: TcxGridDBColumn;
    gvInstallplanned_install_date: TcxGridDBColumn;
    gvInstallOrig_InstallCrew: TcxGridDBColumn;
    gvInstallInstallCrew: TcxGridDBColumn;
    gvInstallCommitted_CabInstall: TcxGridDBColumn;
    gvInstalllf_size_final: TcxGridDBColumn;
    gvInstallEnvironment: TcxGridDBColumn;
    gvInstallConstruction_Type: TcxGridDBColumn;
    gvInstallInstallComments: TcxGridDBColumn;
    gvInstallSpecial_Instructions: TcxGridDBColumn;
    gvInstallProjectSuper: TcxGridDBColumn;
    gvInstallOfficePhone: TcxGridDBColumn;
    gvInstallCellPhone: TcxGridDBColumn;
    gvInstallRegion: TcxGridDBColumn;
    gvInstallsales_Initial: TcxGridDBColumn;
    gvInstallDelivery_Complete: TcxGridDBColumn;
    gvInstallClosed_by_Delivery: TcxGridDBColumn;
    gvInstallCabInstall_Complete: TcxGridDBColumn;
    gvInstallInstallScorecardDate: TcxGridDBColumn;
    gvInstallCabInstall_Missing_Items: TcxGridDBColumn;
    gvInstallCabInstall_Missing_Comments: TcxGridDBColumn;
    gvInstallCabPL_Missing_Comments: TcxGridDBColumn;
    gvInstallPunch_Mfg_Complete: TcxGridDBColumn;
    gvInstallPunch_Mfg_CompleteDate: TcxGridDBColumn;
    gvInstallPunch_Del_Complete: TcxGridDBColumn;
    gvInstallPunch_Del_CompleteDate: TcxGridDBColumn;
    gvInstallPunch_Del_MissingItems: TcxGridDBColumn;
    gvInstallPunch_Del_MissingComments: TcxGridDBColumn;
    gvInstallMasterSchedule_Comment: TcxGridDBColumn;
    gvInstallTrim_Hours: TcxGridDBColumn;
    gvInstallScribe_Hours: TcxGridDBColumn;
    gvInstallWoodTop_Hours: TcxGridDBColumn;
    gvInstallMisc_Hours: TcxGridDBColumn;
    gvInstallInstall2_Hours: TcxGridDBColumn;
    gvInstallSite_Ready_Date: TcxGridDBColumn;
    gvInstallCommitted_Delivery_Qualifier: TcxGridDBColumn;
    gvInstallplanned_install_Date_byWeek: TcxGridDBColumn;
    gvInstallcommitted_Install_byWeek: TcxGridDBColumn;
    gvInstallInstalled: TcxGridDBColumn;
    gvInstallFinalized_Sales: TcxGridDBColumn;
    gvInstallFinalized_Sales_Amount: TcxGridDBColumn;
    gvInstalldelivery_comments: TcxGridDBColumn;
    gvInstallJobSiteComments: TcxGridDBColumn;
    gvInstallDriver: TcxGridDBColumn;
    gvInstallShipped: TcxGridDBColumn;
    gvInstallPercent_Complete_of_Job: TcxGridDBColumn;
    gvInstallShipped_Complete: TcxGridDBColumn;
    gvInstallClosed_by_Mfg: TcxGridDBColumn;
    gvInstallMissing_Items: TcxGridDBColumn;
    gvInstallMissing_Comments: TcxGridDBColumn;
    gvInstallMissing_LoggedInBy: TcxGridDBColumn;
    gvInstallMissing_LoggedInDate: TcxGridDBColumn;
    gvInstallPercent_Complete_Delivery: TcxGridDBColumn;
    gvInstallDelivery_Missing_LoggedInBy: TcxGridDBColumn;
    gvInstallDelivery_Missing_LoggedInDate: TcxGridDBColumn;
    gvInstallPercent_Complete_CabInstall: TcxGridDBColumn;
    gvInstallCabInstall_Missing_Reasons: TcxGridDBColumn;
    gvInstallPunchMfg_SalesCheck: TcxGridDBColumn;
    gvInstallMissing_SubDept: TcxGridDBColumn;
    gvInstallPunchMfg_OSCheck: TcxGridDBColumn;
    gvInstallMissing_SubDept_OS: TcxGridDBColumn;
    gvInstallPunchMfg_MfgCheck: TcxGridDBColumn;
    gvInstallMissing_SubDept_Mfg: TcxGridDBColumn;
    gvInstallCabInstall_Missing_LoggedInBy: TcxGridDBColumn;
    gvInstallCabInstall_Missing_LoggedInDate: TcxGridDBColumn;
    gvInstallTotalInstallHours: TcxGridDBColumn;
    gvInstallPunch_Del_CommitDate: TcxGridDBColumn;
    gvInstallPunch_Del_MissingReasons: TcxGridDBColumn;
    gvInstallPunch_Del_LoggedInBy: TcxGridDBColumn;
    gvInstallPunch_Del_LoggedInDate: TcxGridDBColumn;
    gvInstallPunch_Inst_CommitDate: TcxGridDBColumn;
    gvInstallPunch_Inst_Complete: TcxGridDBColumn;
    gvInstallPunch_Inst_CompleteDate: TcxGridDBColumn;
    gvInstallPunch_Inst_MissingItems: TcxGridDBColumn;
    gvInstallPunch_Inst_MissingComments: TcxGridDBColumn;
    gvInstallPunch_Inst_MissingReasons: TcxGridDBColumn;
    gvInstallPunch_Inst_LoggedInBy: TcxGridDBColumn;
    gvInstallPunch_Inst_LoggedInDate: TcxGridDBColumn;
    gvInstallLinkToScore: TcxGridDBColumn;
    gvInstallCompleted: TcxGridDBColumn;
    gvInstallWO_Delivery_Complete: TcxGridDBColumn;
    gvInstallpd_DaysStartCommit: TcxGridDBColumn;
    gvInstallGreen_Folder_Completed: TcxGridDBColumn;
    gvHours: TcxGridDBTableView;
    gvHoursID: TcxGridDBColumn;
    gvHoursEmployeeName: TcxGridDBColumn;
    gvHoursTrainingDate: TcxGridDBColumn;
    gvHoursTotalHours: TcxGridDBColumn;
    gvHoursJobNum: TcxGridDBColumn;
    gvHoursPart: TcxGridDBColumn;
    gvHoursInstall: TcxGridDBColumn;
    gvHoursPunchList: TcxGridDBColumn;
    gvHoursPreWalk: TcxGridDBColumn;
    gvHoursTravel: TcxGridDBColumn;
    gvHoursTouchUpDetail: TcxGridDBColumn;
    gvHoursOther: TcxGridDBColumn;
    gvHoursSafety: TcxGridDBColumn;
    gvHoursTraining: TcxGridDBColumn;
    gvHoursAbsent: TcxGridDBColumn;
    gvHoursComments: TcxGridDBColumn;
    gvWOscorecard: TcxGridDBTableView;
    gvWOscorecardID: TcxGridDBColumn;
    gvWOscorecardJobID: TcxGridDBColumn;
    gvWOscorecardJobNum: TcxGridDBColumn;
    gvWOscorecardPart: TcxGridDBColumn;
    gvWOscorecardType: TcxGridDBColumn;
    gvWOscorecardwonum: TcxGridDBColumn;
    gvWOscorecardJob_Name: TcxGridDBColumn;
    gvWOscorecardWood_Type_Final: TcxGridDBColumn;
    gvWOscorecardFinish_Type: TcxGridDBColumn;
    gvWOscorecardConstruction_Type: TcxGridDBColumn;
    gvWOscorecardInstallCrew: TcxGridDBColumn;
    gvWOscorecardCommitted_CabInstall: TcxGridDBColumn;
    gvWOscorecardInstallScorecardDate: TcxGridDBColumn;
    gvWOscorecardCabInstall_Complete: TcxGridDBColumn;
    gvWOscorecardCabInstall_Missing_Items: TcxGridDBColumn;
    gvWOscorecardCabInstall_Missing_Details: TcxGridDBColumn;
    gvWOscorecardMissingReasons: TcxGridDBColumn;
    gvWOscorecard_Commitdate: TcxGridDBColumn;
    gvWOscorecard_Complete: TcxGridDBColumn;
    gvWOscorecard_CompleteDate: TcxGridDBColumn;
    gvWOscorecard_LoggedInBy: TcxGridDBColumn;
    gvWOscorecard_LoggedInDate: TcxGridDBColumn;
    gvCSHours: TcxGridDBTableView;
    gvCSHoursID: TcxGridDBColumn;
    gvCSHoursEmployeeName: TcxGridDBColumn;
    gvCSHoursTrainingDate: TcxGridDBColumn;
    gvCSHoursTotalHours: TcxGridDBColumn;
    gvCSHoursWoNum: TcxGridDBColumn;
    gvCSHoursTouchUp: TcxGridDBColumn;
    gvCSHoursWorkorder: TcxGridDBColumn;
    gvCSHoursInstall: TcxGridDBColumn;
    gvCSHoursShopVisit: TcxGridDBColumn;
    gvCSHoursTravel: TcxGridDBColumn;
    gvCSHoursOther: TcxGridDBColumn;
    gvCSHoursSafety: TcxGridDBColumn;
    gvCSHoursAbsent: TcxGridDBColumn;
    gvCSHoursComments: TcxGridDBColumn;
    gvInstallQuantities: TcxGridDBTableView;
    gvInstallQuantitiesID: TcxGridDBColumn;
    gvInstallQuantitiesJobID: TcxGridDBColumn;
    gvInstallQuantitiesJobNum: TcxGridDBColumn;
    gvInstallQuantitiesPart: TcxGridDBColumn;
    gvInstallQuantitiesContractor: TcxGridDBColumn;
    gvInstallQuantitiesJob_Name: TcxGridDBColumn;
    gvInstallQuantitiesStreet_Num: TcxGridDBColumn;
    gvInstallQuantitiesStreet_Name: TcxGridDBColumn;
    gvInstallQuantitiesJob_Location: TcxGridDBColumn;
    gvInstallQuantitiesPreWalk_Complete: TcxGridDBColumn;
    gvInstallQuantitiesFinish_Type: TcxGridDBColumn;
    gvInstallQuantitiesCommitted_Delivery_Date: TcxGridDBColumn;
    gvInstallQuantitiesPlanned_Install_Date: TcxGridDBColumn;
    gvInstallQuantitiesInstallCrew: TcxGridDBColumn;
    gvInstallQuantitiesCommitted_CabInstall: TcxGridDBColumn;
    gvInstallQuantitiesMfg_Start: TcxGridDBColumn;
    gvInstallQuantitiesTotal_Install_Hours: TcxGridDBColumn;
    gvInstallQuantitiesTotalInstallHours: TcxGridDBColumn;
    gvInstallQuantitiesShipped: TcxGridDBColumn;
    gvInstallQuantitiesEnvironment: TcxGridDBColumn;
    gvInstallQuantitiesConstruction_Type: TcxGridDBColumn;
    gvInstallQuantitiesInstallComments: TcxGridDBColumn;
    gvInstallQuantitiesSpecialty_Instructions: TcxGridDBColumn;
    gvInstallQuantitiesProjectSuper: TcxGridDBColumn;
    gvInstallQuantitiesSales_Initial: TcxGridDBColumn;
    gvInstallQuantitiesEng_Dept_Percent: TcxGridDBColumn;
    gvInstallQuantitiesFinal_Dept_Percent: TcxGridDBColumn;
    gvInstallQuantitiesMasterSchedule_Comment: TcxGridDBColumn;
    tvTimeline: TcxGridDBTableView;
    tvTimelineID: TcxGridDBColumn;
    tvTimelineJobID: TcxGridDBColumn;
    tvTimelineJobNum: TcxGridDBColumn;
    tvTimelinePart: TcxGridDBColumn;
    tvTimelineSales_Class: TcxGridDBColumn;
    tvTimelineContractor: TcxGridDBColumn;
    tvTimelineJob_Name: TcxGridDBColumn;
    tvTimelinepd_Plan: TcxGridDBColumn;
    tvTimelineStreet_Num: TcxGridDBColumn;
    tvTimelineStreet_Name: TcxGridDBColumn;
    tvTimelineOwner: TcxGridDBColumn;
    tvTimelineJob_Location: TcxGridDBColumn;
    tvTimelinePass: TcxGridDBColumn;
    tvTimelineSales_Initial: TcxGridDBColumn;
    tvTimelineLF_Size_Final: TcxGridDBColumn;
    tvTimelineConstruction_Type: TcxGridDBColumn;
    tvTimelineSite_Measure_ReqDT: TcxGridDBColumn;
    tvTimelineSite_Measure_ReqBy: TcxGridDBColumn;
    tvTimelineFinal_Field_Measure: TcxGridDBColumn;
    tvTimelineSite_Measure_CompDT: TcxGridDBColumn;
    tvTimelineFinal_Field_Measure_By: TcxGridDBColumn;
    tvTimelineTarget_Site_Inspect: TcxGridDBColumn;
    tvTimelineSite_Inspect_Date: TcxGridDBColumn;
    tvTimelineSite_Inspect_By: TcxGridDBColumn;
    tvTimelineInspection_Results: TcxGridDBColumn;
    tvTimelineSite_Inspect_Notes: TcxGridDBColumn;
    tvTimelineStop: TcxGridDBColumn;
    tvTimelinesvc_PlanWalkThru_AlternateDate: TcxGridDBColumn;
    tvTimelinesvc_PlanWalkThruComp: TcxGridDBColumn;
    tvTimelinesvc_CompletedBy: TcxGridDBColumn;
    tvTimelineCommitted_Delivery_Date: TcxGridDBColumn;
    tvTimelineByWeek: TcxGridDBColumn;
    tvTimelineEmail: TcxGridDBColumn;
    tvTimelineProjectSuper: TcxGridDBColumn;
    tvTimelineOfficePhone: TcxGridDBColumn;
    tvTimelineCellPhone: TcxGridDBColumn;
    tvTimelineInstallCrew: TcxGridDBColumn;
    tvTimelinesvc_PlanWalkThru: TcxGridDBColumn;
    tvTimelineCommitted_CabInstall: TcxGridDBColumn;
    tvTimelineCabInstall_Complete: TcxGridDBColumn;
    tvTimelineInstallScorecardDate: TcxGridDBColumn;
    tvTimelineMasterSchedule_Comment: TcxGridDBColumn;
    tvTimelinePunchList: TcxGridDBColumn;
    tvTimelinePunchCompleteDate: TcxGridDBColumn;
    tvTimelinesvc_ReturnTrip: TcxGridDBColumn;
    tvTimelinesvc_ReturnTripComp: TcxGridDBColumn;
    tvTimelinesvc_TouchUp: TcxGridDBColumn;
    tvTimelinesvc_TouchUpComp: TcxGridDBColumn;
    tvTimelinesvc_PostTouchUp: TcxGridDBColumn;
    tvTimelinesvc_PostTouchUpComp: TcxGridDBColumn;
    tvTimelinesvc_Stage: TcxGridDBColumn;
    tvTimelineShipped: TcxGridDBColumn;
    tvTimelinePercent_Complete_CabInstall: TcxGridDBColumn;
    tvTimelineForeman: TcxGridDBColumn;
    tvTimelineFront_Super: TcxGridDBColumn;
    tvTimelineFront_Phone: TcxGridDBColumn;
    tvTimelineMfg_Start: TcxGridDBColumn;
    tvTimelineSite_Ready_Date: TcxGridDBColumn;
    tvTimelinePlanned_Install_Date: TcxGridDBColumn;
    tvTimelineLinkToMeasure: TcxGridDBColumn;
    tvTimelineTimeline_Service_Notes: TcxGridDBColumn;
    tvTimelineTimeline_Service_Notes1: TcxGridDBColumn;
    tvTimelineCommittedDeliveryQualifier: TcxGridDBColumn;
    tvTimelineFinalTouchUp: TcxGridDBColumn;
    tvTimelineKnobsPulls: TcxGridDBColumn;
    tvTimelineReturnTrip: TcxGridDBColumn;
    tvTimelineAppliancePanelMeasure: TcxGridDBColumn;
    tvTimelineAppliancePanelInstall: TcxGridDBColumn;
    tvTimelineInstallFinishedFloor: TcxGridDBColumn;
    tvTimelineTrashPickUpRequest: TcxGridDBColumn;
    tvTimelineFarmSink: TcxGridDBColumn;
    tvTimelineGreenFolderCompleted: TcxGridDBColumn;
    tvTimelineFinalizedSales: TcxGridDBColumn;
    tvTimelineTotalInstallHours: TcxGridDBColumn;
    tvTimelinesvc_PostWalkThruComp: TcxGridDBColumn;
    tvTimelinesvc_PostWalkThru_AlternateDate: TcxGridDBColumn;
    tvTimelinesvc_PostWalkThru: TcxGridDBColumn;
    gvInstallActualInstallHours: TcxGridDBColumn;
    tvTimelineTotalEstTime: TcxGridDBColumn;
    tvTimelinesvc_ScheduledTouchUpPostWalk: TcxGridDBColumn;
    tvTimelinesvc_TouchUpPostWalkComplete: TcxGridDBColumn;
    tvTimelineServiceStage: TcxGridDBColumn;
    tvTimelineLot_Num: TcxGridDBColumn;
    tvTimelineProjectName: TcxGridDBColumn;
    tvTimelineCalcScheduledPreWalk: TcxGridDBColumn;
    tvTimelineDaysInServiceStage: TcxGridDBColumn;
    gvInstallSC: TcxGridDBTableView;
    gvInstallSCID: TcxGridDBColumn;
    gvInstallSCJobNum: TcxGridDBColumn;
    gvInstallSCPart: TcxGridDBColumn;
    gvInstallSCSales_Class: TcxGridDBColumn;
    gvInstallSCJob_Name: TcxGridDBColumn;
    gvInstallSCSales_Initial: TcxGridDBColumn;
    gvInstallSCStreet_Num: TcxGridDBColumn;
    gvInstallSCStreet_Name: TcxGridDBColumn;
    gvInstallSCJob_Location: TcxGridDBColumn;
    gvInstallSCInstallCrew: TcxGridDBColumn;
    gvInstallSCRegion: TcxGridDBColumn;
    gvInstallSCDelivery_Comments: TcxGridDBColumn;
    gvInstallSCMasterSchedule_Comment: TcxGridDBColumn;
    gvInstallSCtr_Driver: TcxGridDBColumn;
    gvInstallSCProjectSuper: TcxGridDBColumn;
    gvInstallSCOfficePhone: TcxGridDBColumn;
    gvInstallSCCellPhone: TcxGridDBColumn;
    gvInstallSCCommitted_Delivery_Date: TcxGridDBColumn;
    gvInstallSCSite_Ready_Date: TcxGridDBColumn;
    gvInstallSCMfg_Start: TcxGridDBColumn;
    gvInstallSCPlanned_Install_Date: TcxGridDBColumn;
    gvInstallSCCommitted_CabInstall: TcxGridDBColumn;
    gvInstallSCShipped: TcxGridDBColumn;
    lvSchedule: TcxGridLevel;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton4: TToolButton;
    btnReinstate: TToolButton;
    btnExport: TToolButton;
    ToolButton7: TToolButton;
    btnToggleDataSets: TToolButton;
    tbsSeparator1: TToolButton;
    gbDate: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    cbTrainingDate: TcxDateEdit;
    cbCrew: TcxComboBox;
    btnAddEmployee: TBitBtn;
    btnAdd: TBitBtn;
    btnCrews: TBitBtn;
    gbUpdate: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    cbTask: TcxComboBox;
    BitBtn2: TBitBtn;
    cbOwner: TcxComboBox;
    edDays: TcxTextEdit;
    btnJobClosures: TButton;
    gvInstallJobSiteClosed: TcxGridDBColumn;
    dxComponentPrinter1Link1: TdxGridReportLink;
    gbPlannedInstallDays: TGroupBox;
    Label6: TLabel;
    edtPlannedInstallDays: TcxCurrencyEdit;
    gvInstallClosureLoggedInDate: TcxGridDBColumn;
    gvInstallClosureLoggedInBy: TcxGridDBColumn;
    gvInstallClosureComments: TcxGridDBColumn;
    gvInstallClosurePriority: TcxGridDBColumn;
    Modules1: TMenuItem;
    InstallSupervisorAreas1: TMenuItem;
    JvCreateProcess: TJvCreateProcess;
    spUpdateServiceDates: TADOStoredProc;
    gvInstallTotalEstTime: TcxGridDBColumn;
    btnViewDates: TButton;
    tvTimelineMarketingName: TcxGridDBColumn;
    gvInstallMarketingName: TcxGridDBColumn;
    tvTimelineCADTool: TcxGridDBColumn;
    gvInstallCADTool: TcxGridDBColumn;
    procedure gvInstallCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure gvInstallEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvInstallDataControllerCompare(ADataController
      : TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure btnReinstateClick(Sender: TObject);
    procedure btnExportClick(Sender: TObject);
    procedure qryMasterHistoryAfterInsert(DataSet: TDataSet);
    procedure cxTabControl1Change(Sender: TObject);
    procedure DoorOrders1Click(Sender: TObject);
    procedure CompletionScorecard1Click(Sender: TObject);
    procedure PCTResetGrid1Click(Sender: TObject);
    procedure gvHoursTotalHoursGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure gvHoursEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvHoursEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvHoursFocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure cbTrainingDatePropertiesEditValueChanged(Sender: TObject);
    procedure btnAddEmployeeClick(Sender: TObject);
    procedure gvHoursCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure gvCSHoursEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvCSHoursEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvCSHoursFocusedItemChanged(Sender: TcxCustomGridTableView;
      APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
    procedure gvCSHoursWoNumPropertiesPopup(Sender: TObject);
    procedure cbTrainingDateEnter(Sender: TObject);
    procedure LoadData;
    procedure LoadCrew;
    procedure btnAddClick(Sender: TObject);
    procedure cbCrewEnter(Sender: TObject);
    procedure InstallTaskHours1Click(Sender: TObject);
    procedure gvInstallRegionGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure EstimatedInstallHours1Click(Sender: TObject);
    procedure InstallTaskHoursbyJob1Click(Sender: TObject);
    procedure tvTimelineCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvTimelineEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure UpdateStages;
    procedure tvTimelineCommitted_CabInstallStylesGetContentStyle
      (Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvTimelinesvc_PlanWalkThruStylesGetContentStyle
      (Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvTimelinesvc_ReturnTripStylesGetContentStyle
      (Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvTimelinesvc_TouchUpStylesGetContentStyle
      (Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvTimelinesvc_PostTouchUpStylesGetContentStyle
      (Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvTimelinePunchListStylesGetContentStyle
      (Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvTimelinePunchListGetDisplayText
      (Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure cbOwnerEnter(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure JobServicesTimelineReport1Click(Sender: TObject);
    procedure tvTimelineSite_Inspect_DatePropertiesValidate
      (Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure tvTimelineSite_Measure_CompDTPropertiesValidate
      (Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure gvInstallCabInstall_Missing_LoggedInDateStylesGetContentStyle
      (Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvInstallCabInstall_CompleteStylesGetContentStyle
      (Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure gvInstallPunch_Inst_CompleteStylesGetContentStyle
      (Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure qryPartsListAfterInsert(DataSet: TDataSet);
    procedure PunchlistScorecard1Click(Sender: TObject);
    procedure gvInstallSCCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure gvInstallSCEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvInstallSCDblClick(Sender: TObject);
    procedure gvInstallLinkToScoreGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure gvInstallwonumGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure tvTimelinesvc_PlanWalkThru_AlternateDateStylesGetContentStyle
      (Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure btnCrewsClick(Sender: TObject);
    procedure InstallersPTO1Click(Sender: TObject);
    procedure btnToggleDataSetsClick(Sender: TObject);
    procedure btnJobClosuresClick(Sender: TObject);
    procedure edtPlannedInstallDaysKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvInstallJobSiteClosedStylesGetContentStyle
      (Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvTimelineDblClick(Sender: TObject);
    procedure gvInstallCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure InstallSupervisorAreas1Click(Sender: TObject);
    procedure tvTimelinesvc_PostWalkThru_AlternateDateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvTimelinesvc_PlanWalkThru_AlternateDateGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvTimelinesvc_PostWalkThru_AlternateDateGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure btnViewDatesClick(Sender: TObject);
  private
    { Private declarations }
    FClosureJobID: String;
    FDatesView: boolean;
    procedure FillCompletedByComboBox;
    procedure ExecuteApp(sAppName, sPath: String);
    procedure LaunchReports(const sFile: string);
  public
    { Public declarations }
    sJobNum, sCaller, sPart, sClass, sJobNumFull, sTrainee, sSQL,
      sWoNum: String;
    sStreetNum, sStreetName, sCity, sID, sJobID, sMfgPunchList,
      sDelPunchList: String;
    sInstPunchList, sCallType: String;
    bLoadAllRecords: Boolean;
  end;

var
  frmInstallSchedule: TfrmInstallSchedule;

implementation

uses
  udmGasBinder, ugasbinder, ufrmReinstateDataEntry,
  ufrmAbout, ufrmInstallAddEmployee, uVersioning, uGridOperations,
  cxGridExportLink, ufrmShippedReport, pctUserClass,
  ufrmInstallHours, ufrmJobInstallHours, ufrmEstimateHours, ufrmTimelineReport,
  ufrmInstallSchedWo, ufrmInstallCrew, ufrmEmployeePTO, udmInstallSchedule,
  ufrmTotalInstallHours, ufrmProgress,  ufrmInstallScheduleDEF,
  ufrmInstallSchedDataEntry;

{$R *.dfm}

procedure TfrmInstallSchedule.FormCreate(Sender: TObject);
begin
  FormRev := '3.9x';
  inherited;
  TdxVisualRefinements.Reset;
  WindowState := wsMaximized;
end;

procedure TfrmInstallSchedule.FormShow(Sender: TObject);
var
  bAllowPTO, bAllowSchedule: Boolean;
begin
  inherited;
  // ADMIN
  FDatesView := True;
  with qrySearchGB do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Users WHERE UserID = ''' + gasBinder.UserID + ''' ');
    Open;
    bAllowPTO := FieldByName('AllowPTO').AsBoolean;
    bAllowSchedule := FieldByName('AllowSchedule').AsBoolean;
    Close;
  end;

  InstallersCalendar1.Visible := bAllowSchedule or bAllowPTO;
  InstallersPTO1.Enabled := bAllowPTO;

  FillCompletedByComboBox;

  SaveGridToRegistry(gvInstall);
  SaveGridToRegistry(gvInstallQuantities);
  SaveGridToRegistry(gvCSHours);
  SaveGridToRegistry(gvHours);
  SaveGridToRegistry(gvWOscorecard);
  SaveGridToRegistry(tvTimeline);
  cxTabControl1Change(self);
end;

procedure TfrmInstallSchedule.UpdateStages;
begin
  spUpdateServiceDates.ExecProc;

  {$region 'Old SQL'}
//  ADOCommand1.CommandText :=
//    'UPDATE PCJobData SET ' +
//    '  svc_PlanWalkThru = NULL, ' + '  svc_KnobsPulls = NULL, ' +
//    '  svc_PostTouchUp = NULL, ' + '  svc_ReturnTrip = NULL, ' +
//    '  svc_TouchUp = NULL ' + 'WHERE Committed_Delivery_Date >= ''10/1/17'' ' +
//    '	OR Committed_CabInstall >= ''10/1/17'' ' + '' +
//
//    'UPDATE PCJobData ' + // -3 Business Days
//    '  SET svc_PlanWalkThru =  ' +
//    '  (SELECT MIN(C.CalendarDays) AS CalendarDays ' +
//    '   FROM (SELECT TOP (ABS(3)) CalendarDays ' + '       FROM Calendar ' +
//    '       WHERE WorkorderDays = ''Workday'' ' +
//    '        AND CONVERT(VARCHAR(10),CalendarDays,120) < CONVERT(VARCHAR(10),Committed_Delivery_Date,120) '
//    + '       ORDER BY CalendarDays DESC) C)' +
//    'WHERE svc_PlanWalkThru IS NULL ' +
//    '	AND Committed_Delivery_Date >= ''10/1/17'' ' +
//    '	AND Sales_Initial <> ''PD'' ' + ' ' +
//
//    'UPDATE PCJobData SET svc_KnobsPulls = Committed_CabInstall + 21 ' +
//    'WHERE svc_KnobsPulls IS NULL ' + '	AND Sales_Class NOT LIKE ''Add'' ' +
//    '	AND Sales_Initial LIKE ''PD'' ' +
//    '	AND Committed_CabInstall >= ''10/1/17'' ' + ' ' +
//
//    'UPDATE PCJobData SET svc_ReturnTrip = Committed_CabInstall + 28 ' +
//    'FROM PCJobData JD ' + '	INNER JOIN JobServices JS ON JS.JobID = JD.ID ' +
//    'WHERE svc_ReturnTrip IS NULL ' + '	AND ReturnTrip = 1 ' +
//    '	AND Sales_Class NOT LIKE ''Add'' ' +
//    '	AND Committed_CabInstall >= ''10/1/17'' ' + ' ' +
//
//    'UPDATE PCJobData SET svc_TouchUp = Committed_CabInstall + 35 ' +
//    'FROM PCJobData JD ' + '	INNER JOIN JobServices JS ON JS.JobID = JD.ID ' +
//    'WHERE svc_TouchUp IS NULL ' + '	AND FinalTouchUp = 1 ' +
//    '	AND Sales_Class NOT LIKE ''Add'' ' +
//    '	AND Committed_CabInstall >= ''10/1/17'' ' + ' ' +
//
//    'UPDATE PCJobData SET svc_PostTouchUp = svc_TouchUp + 7 ' +
//    'WHERE svc_PostTouchUp IS NULL ' + '	AND svc_TouchUp IS NOT NULL ' +
//    '	AND Committed_CabInstall >= ''10/1/17''  ';
//  ADOCommand1.Execute;
  {$endregion}
end;

procedure TfrmInstallSchedule.gvCSHoursEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if ((AItem = gvCSHoursTotalHours) OR (AItem = gvCSHoursWoNum)) then
    AAllow := False
  else
    AAllow := True;
end;

procedure TfrmInstallSchedule.gvCSHoursEditKeyDown
  (Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_DOWN) then
  begin
    Key := VK_Return;
    gvCSHours.DataController.GoToNext;
  end;

  if (Key = VK_UP) then
  begin
    Key := VK_Return;
    gvCSHours.DataController.GoToPrev;
  end;

  if (Key = VK_RIGHT) then
  begin
    Key := VK_TAB;
  end;

end;

procedure TfrmInstallSchedule.gvCSHoursFocusedItemChanged
  (Sender: TcxCustomGridTableView;
  APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  if qryCSHours.Active then
    qryCSHours.Edit;
end;

procedure TfrmInstallSchedule.gvCSHoursWoNumPropertiesPopup(Sender: TObject);
var
  sEmp, sWoNum: String;
begin
  inherited;
  // populate WO # combo box
  TcxComboBoxProperties(gvCSHoursWoNum.Properties).Items.Clear;
  sEmp := gvCSHoursEmployeeName.DataBinding.Field.Text;
  with frmInstallSchedule.qryJobSearch do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT ID, wonum FROM workorder WHERE woapptdate = ''' +
      cbTrainingDate.Text + ''' AND woby = ''' + sEmp + ''' ORDER BY ID');
    Open;
    First;
    while not Eof do
    begin
      sWoNum := VarToStr(FieldValues['wonum']);
      TcxComboBoxProperties(gvCSHoursWoNum.Properties).Items.Add(sWoNum);
      Next;
    end; // while
  end;
end;

procedure TfrmInstallSchedule.gvHoursCustomDrawColumnHeader
  (Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmInstallSchedule.gvHoursEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if (AItem = gvHoursTotalHours) then
    AAllow := False
  else
    AAllow := True;
end;

procedure TfrmInstallSchedule.gvHoursEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RIGHT) then
    Key := VK_TAB;
end;

procedure TfrmInstallSchedule.gvHoursFocusedItemChanged
  (Sender: TcxCustomGridTableView;
  APrevFocusedItem, AFocusedItem: TcxCustomGridTableItem);
begin
  inherited;
  if qryHours.Active then
    qryHours.Edit;
end;

procedure TfrmInstallSchedule.gvHoursTotalHoursGetDisplayText
  (Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText <> '' then
    AText := AText + { +#13+#10+ } ' Hrs';
end;

procedure TfrmInstallSchedule.gvInstallCabInstall_CompleteStylesGetContentStyle
  (Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sPlanned, sScored, sDelivered: String;
begin
  inherited;
  sPlanned := VarToStr(ARecord.Values[gvInstallCommitted_CabInstall.Index]);
  sScored := VarToStr(ARecord.Values[gvInstallCabInstall_Missing_LoggedInDate.Index]);
  sDelivered := VarToStr(ARecord.Values[gvInstallClosed_by_Delivery.Index]);

  if (sScored = '') AND (sDelivered <> '') AND (sPlanned < DateToStr(Now)) then
    AStyle := dmInstallSchedule.cxRed;
end;

procedure TfrmInstallSchedule.
  gvInstallCabInstall_Missing_LoggedInDateStylesGetContentStyle
  (Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sPlanned, sScored: String;
  dPlanned, dScored: TDateTime;
begin
  inherited;
  sPlanned := VarToStr(ARecord.Values[gvInstallCommitted_CabInstall.Index]);
  sScored := VarToStr(ARecord.Values[gvInstallCabInstall_Missing_LoggedInDate.Index]);

  if (sScored <> '') then
  begin
    dPlanned := StrToDate(sPlanned);
    dScored := StrToDate(sScored);
    if DaysBetween(dPlanned, dScored) > 2 then
      AStyle := dmInstallSchedule.cxRed;
  end;
end;

procedure TfrmInstallSchedule.gvInstallCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
//  sJobNumTemp, sPartTemp, sJobIDTemp, sClassTemp, sDeliveryTemp, sInstallTemp, sSiteReadyTemp, sMfgStartTemp: String;
  sJobID: String;
begin
  inherited;
  if gvInstall.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := gvInstall.Controller.SelectedRecords[0].RecordIndex;
  try
    Screen.Cursor := crSQLWait;
    APoint := GetMouseCursorPos;
    APoint := Sender.Site.ScreenToClient((APoint));
    AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);

    if AHitTest is TcxGridRecordHitTest then
    begin
      AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;
      if AColumn.DataBinding.FieldName = 'TotalInstallHours' then
      begin
        frmTotalInstallHours := TfrmTotalInstallHours.Create(Self);
        try
          frmTotalInstallHours.JobID :=
            StrToIntDef(VarToStr(TcxGridDBTableView(Sender).DataController.GetValue(iRecordID, gvInstallJobID.Index)),0);
          frmTotalInstallHours.ShowModal;
        finally
          frmTotalInstallHours.Release;
        end;
      end
      else
      begin
        // Check Sales Class & Assign Call Type (For Install Sched D.E.F. data)
        sClass := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.DataSet.FieldValues['Sales_Class']);
        if sClass = 'RE' then sCallType := 'Reinstate'
        else
        if sClass = 'Shop' then sCallType := 'Workorder'
        else
        if sClass = 'Delivery' then sCallType := 'Workorder'
        else
        if sClass = 'Install' then sCallType := 'Workorder'
        else
        if sClass = 'Punchlist' then sCallType := 'Workorder'
        else
          sCallType := 'Original';

        if ((cxTabControl1.TabIndex = 1) OR (cxTabControl1.TabIndex = 2)) then
        begin
          if ((sClass = 'RE') OR (sClass = 'RT')) then
          begin
            Screen.Cursor := crDefault;
            exit;
          end;

          if sCallType = 'Workorder' then
          begin
            if not Assigned(frmInstallSchedWo) then frmInstallSchedWo := TfrmInstallSchedWo.Create(self);

            with frmInstallSchedWo do
            begin
              sJobNum := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.DataSet.FieldValues['Jobnum']);
              sPart := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.DataSet.FieldValues['Part']);
              sWoID := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.DataSet.FieldValues['ID']);
              sJobID := TcxGridDBTableView(lvSchedule.GridView).DataController.DataSet.FieldValues['JobID'];
              sClass := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.DataSet.FieldValues['Sales_Class']);
              ShowModal;
            end;
            FreeandNil(frmInstallSchedWo);
            PCTRefreshButton1.Click;
          end;

          if sCallType = 'Original' then
          begin

            sJobID := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.DataSet.FieldValues['JobID']);

            frmInstallScheduleDEF := TfrmInstallScheduleDEF.Create(Self);
            try
              frmInstallScheduleDEF.JobID := StrTointDef(sJobID,0);
              frmInstallScheduleDEF.UserID := gasBinder.UserID;
              frmInstallScheduleDEF.ShowModal;
            finally
              frmInstallScheduleDEF.Release;
              PCTRefreshButton1.Click;
            end;
            Screen.Cursor := crDefault;
          end;
        end;
      end;
    end;
  finally
    PCTRefreshButton1.Click;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmInstallSchedule.gvInstallCustomDrawColumnHeader
  (Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmInstallSchedule.gvInstallEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if (AItem = gvInstallLinkToScore) then
    AAllow := True
  else
    AAllow := False;
end;

procedure TfrmInstallSchedule.gvInstallJobSiteClosedStylesGetContentStyle
  (Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (UpperCase(VarToStr(ARecord.Values[AItem.Index])) = 'TRUE') then
    AStyle := dmInstallSchedule.styClosed;
  if (UpperCase(VarToStr(ARecord.Values[AItem.Index])) = 'FALSE') then
    AStyle := dmInstallSchedule.styOpen;
end;

procedure TfrmInstallSchedule.gvInstallLinkToScoreGetDisplayText
  (Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  AText := ExtractFileName(AText);
end;

procedure TfrmInstallSchedule.gvInstallPunch_Inst_CompleteStylesGetContentStyle
  (Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sPlanned, sScored: String;
begin
  inherited;
  sPlanned := VarToStr(ARecord.Values[gvInstallPunch_Inst_CommitDate.Index]);
  sScored := VarToStr(ARecord.Values[gvInstallPunch_Inst_Complete.Index]);

  if (sScored = '') and (sPlanned < DateToStr(Now)) then
    AStyle := dmInstallSchedule.cxRed;
end;

procedure TfrmInstallSchedule.gvInstallRegionGetDisplayText
  (Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (ARecord.Values[gvInstallsales_Initial.Index] = 'RS') then
    AText := '1';
  if (ARecord.Values[gvInstallsales_Initial.Index] = 'SG') then
    AText := '1';
  if (ARecord.Values[gvInstallsales_Initial.Index] = 'TD') then
    AText := '1';
  if (ARecord.Values[gvInstallsales_Initial.Index] = 'NS') then
    AText := '2';
  if (ARecord.Values[gvInstallsales_Initial.Index] = 'SY') then
    AText := '1';
  if (ARecord.Values[gvInstallsales_Initial.Index] = 'TS') then
    AText := '2';
  if (ARecord.Values[gvInstallsales_Initial.Index] = 'EB') then
    AText := '2';
  if (ARecord.Values[gvInstallsales_Initial.Index] = 'AS') then
    AText := '2';
  if (ARecord.Values[gvInstallsales_Initial.Index] = 'PD') AND
    (ARecord.Values[gvInstallcontractor.Index] = 'Toll Brothers') then
    AText := '1';
  if (ARecord.Values[gvInstallsales_Initial.Index] = 'PD') AND
    (ARecord.Values[gvInstallcontractor.Index] = 'DR Horton') then
    AText := '1';
  if (ARecord.Values[gvInstallsales_Initial.Index] = 'PD') AND
    (ARecord.Values[gvInstallcontractor.Index] = 'Summerhill Homes') then
    AText := '1';
  if (ARecord.Values[gvInstallsales_Initial.Index] = 'PD') AND
    (ARecord.Values[gvInstallcontractor.Index] = 'Shea Homes') then
    AText := '2';
  if (ARecord.Values[gvInstallsales_Initial.Index] = 'PD') AND
    (ARecord.Values[gvInstallcontractor.Index] = 'Davidon') then
    AText := '2';
  if (ARecord.Values[gvInstallsales_Initial.Index] = 'PD') AND
    (ARecord.Values[gvInstallcontractor.Index] = 'Brooks Street') then
    AText := '2';
end;

procedure TfrmInstallSchedule.gvInstallSCCustomDrawColumnHeader
  (Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmInstallSchedule.gvInstallSCDblClick(Sender: TObject);
begin
  inherited;

  if not Assigned(frmInstallSchedDataEntry) then
    frmInstallSchedDataEntry := TfrmInstallSchedDataEntry.Create(self);

  with frmInstallSchedDataEntry do
  begin
    sUnionID := TcxGridDBTableView(lvSchedule.GridView).DataController.DataSet.FieldValues['ID'];
    sJobNum := TcxGridDBTableView(lvSchedule.GridView).DataController.DataSet.FieldValues['Jobnum'];
    sPart := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.DataSet.FieldValues['Part']);
    sClass := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.DataSet.FieldValues['Sales_Class']);
    sDelivery := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.DataSet.FieldValues['Committed_Delivery_Date']);
    sInstall := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.DataSet.FieldValues['planned_install_date']);
    sSiteReady := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.DataSet.FieldValues['Site_Ready_Date']);
    sMfgStart := VarToStr(TcxGridDBTableView(lvSchedule.GridView).DataController.DataSet.FieldValues['Mfg_Start']);
    sCaller := 'Services Timeline';

    if ((sClass = 'RE') OR (sClass = 'RT')) then exit;
    ShowModal;
  end;
  FreeandNil(frmInstallSchedDataEntry);
  PCTRefreshButton1.Click;
end;

procedure TfrmInstallSchedule.gvInstallSCEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;

  AAllow := False;
end;

procedure TfrmInstallSchedule.gvInstallwonumGetDisplayText
  (Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText = '0' then
    AText := '';
end;

procedure TfrmInstallSchedule.
  tvTimelineCommitted_CabInstallStylesGetContentStyle
  (Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sToday, sDate, sPunch: String;
begin
  inherited;

  sToday := DateToStr(Now);
  sPunch := VarToStr(ARecord.Values[tvTimelineCabInstall_Complete.Index]);
  sDate := VarToStr(ARecord.Values[tvTimelineCommitted_CabInstall.Index]);

  if (sDate <> '') and (StrToDate(sDate) <= (Now)) and (sPunch = '') then
    AStyle := dmInstallSchedule.cxRed;
end;

procedure TfrmInstallSchedule.tvTimelineCustomDrawColumnHeader
  (Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmInstallSchedule.tvTimelineDblClick(Sender: TObject);
var
  iRecordID : Integer;
  frmInstallScheduleDEF: TfrmInstallScheduleDEF;
  sJobID: String;
begin
  inherited;
  if tvTimeline.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crSQLWait;
  iRecordID := tvTimeline.Controller.SelectedRecords[0].RecordIndex;
  sJobID := TcxGridDBTableView(lvSchedule.GridView).DataController.DataSet.FieldValues['JobID'];

  frmInstallScheduleDEF := TfrmInstallScheduleDEF.Create(Self);
  try
    frmInstallScheduleDEF.JobID := StrTointDef(sJobiD,0);
    frmInstallScheduleDEF.UserID := gasBinder.UserID;
    frmInstallScheduleDEF.ShowModal;
  finally
    frmInstallScheduleDEF.Release;
    PCTRefreshButton1.Click;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmInstallSchedule.tvTimelineEditing
  (Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if ((AItem = tvTimelinesvc_PlanWalkThruComp) or
       (AItem = tvTimelinesvc_ReturnTrip) or
        (AItem = tvTimelinesvc_ReturnTripComp) or
         (AItem = tvTimelinesvc_PlanWalkThru_AlternateDate) or
          (AItem = tvTimelinesvc_TouchUp) or
           (AItem = tvTimelinesvc_TouchUpComp) or
            (AItem = tvTimelinesvc_PostTouchUp) or
             (AItem = tvTimelinesvc_PostTouchUpComp) or
              (AItem = tvTimelineStop) or
               (AItem = tvTimelineTimeline_Service_Notes) or
                (AItem = tvTimelinesvc_CompletedBy) or
                 (AItem = tvTimelinesvc_PostWalkThru_AlternateDate) or
                  (AItem = tvTimelineTotalInstallHours) or
                   (AItem = tvTimelinesvc_ScheduledTouchUpPostWalk) or
                    (AItem = tvTimelinesvc_TouchUpPostWalkComplete) or
                     (AItem = tvTimelinesvc_PostWalkThruComp)) then
    AAllow := True
  else
    AAllow := False;
end;

procedure TfrmInstallSchedule.tvTimelinePunchListGetDisplayText
  (Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
var
  sPunch: String;
  DateVal: TDateTime;
  sDate: String;
begin
  inherited;

  sPunch := VarToStr(ARecord.Values[tvTimelineCabInstall_Complete.Index]);
  if sPunch = 'Yes' then AText := '';

  if Pos(':', AText) > 0 then
  begin
    AText := Copy(AText, Pos(':', AText) + 1, Length(AText));
    Trim(AText);
  end;

  if AText <> '' then
  begin
    DateVal := StrToDateTime(AText);
    sDate := IntToStr(YearOf(DateVal));
    if Length(sDate) = 4 then
    begin
      sDate[1] := #0; // sDate[3];
      sDate[2] := #0; // sDate[4];
      sDate := Trim(sDate);
    end;
    AText :=
      IntToStr(MonthOf(DateVal)) + '/' + IntToStr(DayOf(DateVal)) + '/' + sDate;
  end;
end;

procedure TfrmInstallSchedule.tvTimelinePunchListStylesGetContentStyle
  (Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sTom, sDate, sPunch, sComp: String;
begin
  inherited;
  sTom := DateToStr(Now + 1);
  sDate := VarToStr(ARecord.Values[tvTimelinePunchList.Index]);
  sPunch := VarToStr(ARecord.Values[tvTimelineCabInstall_Complete.Index]);
  sComp := VarToStr(ARecord.Values[tvTimelinePunchCompleteDate.Index]);

  if ((sDate <= sTom) AND (sDate <> '') AND (sPunch <> 'Yes') AND (sComp = ''))
  then
    AStyle := dmInstallSchedule.cxRed;
end;

procedure TfrmInstallSchedule.
  tvTimelineSite_Inspect_DatePropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  tvTimeline.DataController.DataSet.FieldValues['Site_Inspect_Date'] :=
    DisplayValue;
  with frmInstallSchedule.qryServices do
  begin
    FieldValues['Site_Inspect_By'] := gasBinder.UserID;
  end;
end;

procedure TfrmInstallSchedule.
  tvTimelineSite_Measure_CompDTPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  tvTimeline.DataController.DataSet.FieldValues['Site_Measure_CompDT']
    := DisplayValue;
  with frmInstallSchedule.qryServices do
  begin
    FieldValues['Site_Measure_CompBy'] := gasBinder.UserID;
  end;
end;

procedure TfrmInstallSchedule.
  tvTimelinesvc_PlanWalkThruStylesGetContentStyle
  (Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sToday, sDate, sComp, sWeek: String;
begin
  inherited;
  // highlights records green when date between today and one week out
  // highlights records red when date is less than today and no completion date entered
  sToday := DateToStr(Now);
  sWeek := DateToStr(IncDay(Now, +7));
  sDate := VarToStr(ARecord.Values[tvTimelinesvc_PlanWalkThru.Index]);
  sComp := VarToStr(ARecord.Values[tvTimelinesvc_PlanWalkThruComp.Index]);

  if (((sDate >= sToday)) and (sDate <= sWeek)) then
    AStyle := dmInstallSchedule.cxGreen;

  if (((sDate <> '') and (sDate < sToday)) and (sComp = '')) then
    AStyle := dmInstallSchedule.cxRed;
end;

procedure TfrmInstallSchedule.tvTimelinesvc_PlanWalkThru_AlternateDateGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText = '') then
    AText := ARecord.DisplayTexts[tvTimelinesvc_PlanWalkThru.Index];
end;

procedure TfrmInstallSchedule.
  tvTimelinesvc_PlanWalkThru_AlternateDateStylesGetContentStyle
  (Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sToday, sDate, sComp, sWeek: String;
begin
  inherited;
  sToday := DateToStr(Now);
  sWeek := DateToStr(IncDay(Now, +7));
  sDate := VarToStr(ARecord.Values[tvTimelinesvc_PlanWalkThru.Index]);
  sComp := VarToStr(ARecord.Values[tvTimelinesvc_PlanWalkThruComp.Index]);

  // bold text if date has been modified from calculated planned walk thru date
  if VarIsNull(ARecord.Values[tvTimelinesvc_PlanWalkThru_AlternateDate.Index]) = False then
  begin
    if (((sDate >= sToday)) and (sDate <= sWeek)) then
      AStyle := dmInstallSchedule.cxBoldGreen
    else
      AStyle := dmInstallSchedule.cxBold;

    if (((sDate <> '') AND (sDate < sToday)) and (sComp = '')) then
      AStyle := dmInstallSchedule.cxBoldRed
    else
      AStyle := dmInstallSchedule.cxBold;
  end
  else
  begin
    // highlights records green when date between today and one week out
    // highlights records red when date is less than today and no completion date entered
    if (((sDate >= sToday)) and (sDate <= sWeek)) then
      AStyle := dmInstallSchedule.cxGreen;
    if (((sDate <> '') AND (sDate < sToday)) and (sComp = '')) then
      AStyle := dmInstallSchedule.cxRed;
  end;

end;

procedure TfrmInstallSchedule.
  tvTimelinesvc_PostTouchUpStylesGetContentStyle
  (Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sToday, sDate, sComp: String;
begin
  inherited;
  sToday := DateToStr(Now);
  sDate := VarToStr(ARecord.Values[tvTimelinesvc_PostTouchUp.Index]);
  sComp := VarToStr(ARecord.Values[tvTimelinesvc_PostTouchUpComp.Index]);

  if ((sDate >= (DateToStr(Now))) AND (sDate <= (DateToStr(Now + 7)))) then
    AStyle := dmInstallSchedule.cxGreen;
  if (sDate <> '') AND (sComp = '') AND (StrToDate(sDate) < StrToDate(sToday))
  then
    AStyle := dmInstallSchedule.cxRed;
end;

procedure TfrmInstallSchedule.tvTimelinesvc_PostWalkThru_AlternateDateGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText = '') then
    AText := ARecord.DisplayTexts[tvTimelinesvc_PostWalkThru.Index];
end;

procedure TfrmInstallSchedule.tvTimelinesvc_PostWalkThru_AlternateDateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sToday, sDate, sComp, sWeek: String;
begin
  inherited;
  sToday := DateToStr(Now);
  sWeek := DateToStr(IncDay(Now, +7));
  sDate := VarToStr(ARecord.Values[tvTimelinesvc_PostWalkThru.Index]);
  sComp := VarToStr(ARecord.Values[tvTimelinesvc_PostWalkThruComp.Index]);

  // bold text if date has been modified from calculated planned walk thru date
  if VarIsNull(ARecord.Values[tvTimelinesvc_PostWalkThru_AlternateDate.Index]) = False then
  begin
    if (((sDate >= sToday)) and (sDate <= sWeek)) then
      AStyle := dmInstallSchedule.cxBoldGreen
    else
      AStyle := dmInstallSchedule.cxBold;

    if (((sDate <> '') AND (sDate < sToday)) and (sComp = '')) then
      AStyle := dmInstallSchedule.cxBoldRed
    else
      AStyle := dmInstallSchedule.cxBold;
  end
  else
  begin
    // highlights records green when date between today and one week out
    // highlights records red when date is less than today and no completion date entered
    if (((sDate >= sToday)) and (sDate <= sWeek)) then
      AStyle := dmInstallSchedule.cxGreen;
    if (((sDate <> '') AND (sDate < sToday)) and (sComp = '')) then
      AStyle := dmInstallSchedule.cxRed;
  end;
end;

procedure TfrmInstallSchedule.
  tvTimelinesvc_ReturnTripStylesGetContentStyle
  (Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sToday, sDate, sComp: String;
begin
  inherited;
  sToday := DateToStr(Now);
  sDate := VarToStr(ARecord.Values[tvTimelinesvc_ReturnTrip.Index]);
  sComp := VarToStr(ARecord.Values[tvTimelinesvc_ReturnTripComp.Index]);

  if ((sDate >= (DateToStr(Now))) AND (sDate <= (DateToStr(Now + 7)))) then
    AStyle := dmInstallSchedule.cxGreen;
  if (sDate <> '') AND (sComp = '') AND (StrToDate(sDate) < StrToDate(sToday))
  then
    AStyle := dmInstallSchedule.cxRed;
end;

procedure TfrmInstallSchedule.tvTimelinesvc_TouchUpStylesGetContentStyle
  (Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sToday, sDate, sComp, sYesterday: String;
begin
  inherited;
  sToday := DateToStr(Now);
  sYesterday := DateToStr(Now - 1);
  sDate := VarToStr(ARecord.Values[tvTimelinesvc_TouchUp.Index]);
  sComp := VarToStr(ARecord.Values[tvTimelinesvc_TouchUpComp.Index]);

  if ((sDate >= (DateToStr(Now))) AND (sDate <= (DateToStr(Now + 7)))) then
    AStyle := dmInstallSchedule.cxGreen;
  if (sDate <> '') AND (sComp = '') AND (StrToDate(sDate) < StrToDate(sToday))
  then
    AStyle := dmInstallSchedule.cxRed;
end;

procedure TfrmInstallSchedule.InstallTaskHours1Click(Sender: TObject);
begin
  inherited;
  if frmInstallHours = nil then
    Application.CreateForm(TfrmInstallHours, frmInstallHours);

  frmInstallHours.Show;
end;

procedure TfrmInstallSchedule.InstallTaskHoursbyJob1Click(Sender: TObject);
begin
  inherited;
  if frmJobInstallHours = nil then
    Application.CreateForm(TfrmJobInstallHours, frmJobInstallHours);
  frmJobInstallHours.Show;
end;

procedure TfrmInstallSchedule.JobServicesTimelineReport1Click(Sender: TObject);
begin
  inherited;
  if frmTimelineReport = nil then
    Application.CreateForm(TfrmTimelineReport, frmTimelineReport);
  // frmShippedReport.sCaller := 'DELIVERY';
  frmTimelineReport.Show;
end;

procedure TfrmInstallSchedule.PCTResetGrid1Click(Sender: TObject);
begin
  inherited;
  cxTabControl1Change(self);
end;

procedure TfrmInstallSchedule.PunchlistScorecard1Click(Sender: TObject);
begin
  inherited;
  if frmShippedReport = nil then
    Application.CreateForm(TfrmShippedReport, frmShippedReport);
  frmShippedReport.sCaller := 'INSTALLPUNCH';
  frmShippedReport.Show;
end;

procedure TfrmInstallSchedule.qryMasterHistoryAfterInsert(DataSet: TDataSet);
begin
  inherited;
  frmInstallSchedDataEntry.btnPost.Enabled := True;
  frmInstallSchedDataEntry.btnCancel.Enabled := True;
end;

procedure TfrmInstallSchedule.qryPartsListAfterInsert(DataSet: TDataSet);
begin
  inherited;

  if frmInstallSchedDataEntry.edCommCabInst.Text <> '' then
  begin

    with frmInstallSchedule.qrySearch do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT TOP 7 CalendarDays FROM Calendar WHERE ((OfficeWorkDays like ''Workday'') OR (OfficeWorkdays like ''Closure'')) AND CalendarDays >= '''
        + frmInstallSchedDataEntry.edCommCabInst.Text + ''' ');
      Open;
      First;
      Next;
      Next;
      Next;
      sMfgPunchList := VarToStr(FieldValues['CalendarDays']);
      Next;
      sDelPunchList := VarToStr(FieldValues['CalendarDays']);
      Next;
      sInstPunchList := VarToStr(FieldValues['CalendarDays']);
    end;
  end;

  with DataSet do
  begin
    FieldValues['JobID'] := frmInstallSchedDataEntry.sJobID;
    FieldValues['JobNum'] := frmInstallSchedDataEntry.edJobNum.Text;
    FieldValues['Part'] := frmInstallSchedDataEntry.edPart.Text;
    FieldValues['Type'] := 'Punch List';
    FieldValues['LoggedInDate'] := DateToStr(Now);
    FieldValues['LoggedInBy'] := gasBinder.UserID;
  end;

  if frmInstallSchedDataEntry.edCommCabInst.Text <> '' then
  begin
    with DataSet do
    begin
      FieldValues['MfgPLCom'] := sMfgPunchList;
      FieldValues['DelPLCom'] := sDelPunchList;
      FieldValues['InstallPLCom'] := sInstPunchList;
    end;
  end;

end;

procedure TfrmInstallSchedule.btnToggleDataSetsClick(Sender: TObject);
begin
  inherited;
  cxTabControl1Change(self);
end;

procedure TfrmInstallSchedule.btnViewDatesClick(Sender: TObject);
begin
  inherited;
  if FDatesView then
  begin
    tvTimelineProjectSuper.Visible := False;
    tvTimelineOfficePhone.Visible := False;
    tvTimelineCellPhone.Visible := False;
    tvTimelinePlanned_Install_Date.Visible := False;
    tvTimelineInstallCrew.Visible := False;
    tvTimelinesvc_CompletedBy.Visible := False;
    tvTimelineDaysInServiceStage.Visible := False;

    tvTimelinesvc_PlanWalkThruComp.Visible := True;
    tvTimelinesvc_PostWalkThru_AlternateDate.Visible := True;
    tvTimelinesvc_PostWalkThruComp.Visible := True;
    tvTimelineCommitted_CabInstall.Visible := True;
    tvTimelineInstallScorecardDate.Visible := True;
    tvTimelinePunchList.Visible := True;
    tvTimelinePunchCompleteDate.Visible := True;
    tvTimelinesvc_ReturnTrip.Visible := True;
    tvTimelinesvc_ReturnTripComp.Visible := True;
    tvTimelinesvc_TouchUp.Visible := True;
    tvTimelinesvc_TouchUpComp.Visible := True;
    tvTimelinesvc_ScheduledTouchUpPostWalk.Visible := True;
    tvTimelinesvc_TouchUpPostWalkComplete.Visible := True;
    FDatesView := False;
    btnViewDates.Caption := 'Info View';
  end
  else
  begin
    tvTimelineProjectSuper.Visible := True;
    tvTimelineOfficePhone.Visible := True;
    tvTimelineCellPhone.Visible := True;
    tvTimelinePlanned_Install_Date.Visible := True;
    tvTimelineInstallCrew.Visible := True;
    tvTimelinesvc_CompletedBy.Visible := True;
    tvTimelineDaysInServiceStage.Visible := True;

    tvTimelinesvc_PlanWalkThruComp.Visible := False;
    tvTimelinesvc_PostWalkThru_AlternateDate.Visible := False;
    tvTimelinesvc_PostWalkThruComp.Visible := False;
    tvTimelineCommitted_CabInstall.Visible := False;
    tvTimelineInstallScorecardDate.Visible := False;
    tvTimelinePunchList.Visible := False;
    tvTimelinePunchCompleteDate.Visible := False;
    tvTimelinesvc_ReturnTrip.Visible := False;
    tvTimelinesvc_ReturnTripComp.Visible := False;
    tvTimelinesvc_TouchUp.Visible := False;
    tvTimelinesvc_TouchUpComp.Visible := False;
    tvTimelinesvc_ScheduledTouchUpPostWalk.Visible := False;
    tvTimelinesvc_TouchUpPostWalkComplete.Visible := False;
    FDatesView := True;
    btnViewDates.Caption := 'Dates View';
  end;
end;

procedure TfrmInstallSchedule.BitBtn2Click(Sender: TObject);
begin
  inherited;
  cbOwner.Clear;
  cbTask.Clear;
  edDays.Clear;
  PCTRefreshButton1.Click;
end;

procedure TfrmInstallSchedule.btnAddClick(Sender: TObject);
begin
  inherited;
  LoadData;

  if cxTabControl1.TabIndex = 6 then
  begin // INSTALL HOURS------------------
    with frmInstallSchedule.qryHours do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Install_Hours_View WHERE TrainingDate = ''' +
        cbTrainingDate.Text + ''' AND JobNum <> '''' ORDER BY ID ');
      Open;
    end;
    SaveGridToRegistry(gvHours);
    cbCrew.Clear;
  end;

  if cxTabControl1.TabIndex = 7 then
  begin // CS HOURS------------------
    with frmInstallSchedule.qryCSHours do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Install_CS_Hours_View WHERE TrainingDate = ''' +
        cbTrainingDate.Text + ''' ORDER BY ID ');
      Open;
    end;
    SaveGridToRegistry(gvCSHours);
    cbCrew.Clear;
  end;
end;

procedure TfrmInstallSchedule.btnAddEmployeeClick(Sender: TObject);
begin
  inherited;

  Screen.Cursor := crSQLWait;
  try
    if frmAddEmployee = nil then
      Application.CreateForm(TfrmAddEmployee, frmAddEmployee);

    with frmAddEmployee do
    begin
      sDate := cbTrainingDate.Text;
      sCaller := IntToStr(cxTabControl1.TabIndex);
      ShowModal;
    end;
  finally
    FreeandNil(frmAddEmployee);
    PCTRefreshButton1.Click;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmInstallSchedule.btnCrewsClick(Sender: TObject);
var
  frmInstallCrews: TfrmInstallCrews;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
    frmInstallCrews := TfrmInstallCrews.Create(self);
    frmInstallCrews.ShowModal;
  finally
    frmInstallCrews.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmInstallSchedule.btnExportClick(Sender: TObject);
begin
  inherited;
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute then
      ExportGridToExcel(SaveDialog1.FileName, grdSchedule, False, True,
        True, 'xls');
  end;
end;

procedure TfrmInstallSchedule.btnJobClosuresClick(Sender: TObject);
begin
  inherited;
  if Length(FClosureJobID) = 0 then
    MessageDlg('Please select a record on the Grid', mtError, [mbOK], 0)
  else
  begin
    Screen.Cursor := crHourglass;
    ExecuteApp('C:\pctToday\modules\gmJobSiteClosures.exe' + ' Key=pctToday' +
      ' User=' + gasBinder.UserID + ' JobID=' + FClosureJobID,
      'C:\pctToday\modules\');
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmInstallSchedule.btnReinstateClick(Sender: TObject);
begin
  inherited;
  if not Assigned(frmReinstateDataEntry) then
    frmReinstateDataEntry := TfrmReinstateDataEntry.Create(self);
  with frmReinstateDataEntry do
  begin
    sID := TcxGridDBTableView(lvSchedule.GridView)
      .DataController.DataSet.FieldValues['ID'];
    sJobNum := TcxGridDBTableView(lvSchedule.GridView)
      .DataController.DataSet.FieldValues['Jobnum'];
    sPart := TcxGridDBTableView(lvSchedule.GridView)
      .DataController.DataSet.FieldValues['Part'];
    sJobID := TcxGridDBTableView(lvSchedule.GridView)
      .DataController.DataSet.FieldValues['JobID'];
    sClass := TcxGridDBTableView(lvSchedule.GridView)
      .DataController.DataSet.FieldValues['Sales_Class'];
    sStreetNum := TcxGridDBTableView(lvSchedule.GridView)
      .DataController.DataSet.FieldValues['Street_Num'];
    sStreetName := TcxGridDBTableView(lvSchedule.GridView)
      .DataController.DataSet.FieldValues['Street_Name'];
    sCity := TcxGridDBTableView(lvSchedule.GridView)
      .DataController.DataSet.FieldValues['job_location'];
    ShowModal;
  end;
  FreeandNil(frmReinstateDataEntry);
  PCTRefreshButton1.Click;
end;

procedure TfrmInstallSchedule.cbCrewEnter(Sender: TObject);
begin
  inherited;
  cbCrew.Properties.Items.Clear;
  LoadCrew;
end;

procedure TfrmInstallSchedule.cbOwnerEnter(Sender: TObject);
begin
  inherited;
  if cbOwner.Properties.Items.Count = 0 then
  begin
    cbOwner.Properties.Items.Clear;
    with frmInstallSchedule.qrySearch do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT DISTINCT(Owner) FROM PCJobData ORDER BY Owner');
      Open;
      First;
      while not Eof do
      begin
        cbOwner.Properties.Items.Add(Fields[0].AsString);
        Next;
      end; // while
      Close;
    end;
  end;
end;

procedure TfrmInstallSchedule.cbTrainingDateEnter(Sender: TObject);
begin
  inherited;
  cbCrew.Clear;
end;

procedure TfrmInstallSchedule.cbTrainingDatePropertiesEditValueChanged
  (Sender: TObject);
begin
  inherited;
  if cbTrainingDate.EditValue > Now then
  begin
    MessageDlg('Future dates are not allowed.', mtWarning, [mbOK], 0);
    cbTrainingDate.Clear;
    cbTrainingDate.SetFocus;
    exit;
  end;
  cbCrew.SetFocus;

  if cxTabControl1.TabIndex = 6 then
  begin // INSTALL HOURS------------------
    with frmInstallSchedule.qryHours do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Install_Hours WHERE TrainingDate = ''' +
        cbTrainingDate.Text + ''' AND jobnum <> '''' ORDER BY ID ');
      Open;
    end;
    SaveGridToRegistry(gvHours);
    cbCrew.Clear;
  end;

  if cxTabControl1.TabIndex = 7 then
  begin // CS TECH HOURS------------------
    with frmInstallSchedule.qryCSHours do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Install_CS_Hours_View WHERE TrainingDate = ''' +
        cbTrainingDate.Text + ''' ORDER BY ID ');
      Open;
    end;
    SaveGridToRegistry(gvCSHours);
    cbCrew.Clear;
  end;
end;

procedure TfrmInstallSchedule.CompletionScorecard1Click(Sender: TObject);
begin
  inherited;
  if frmShippedReport = nil then
    Application.CreateForm(TfrmShippedReport, frmShippedReport);
  frmShippedReport.sCaller := 'INSTALLSCORECARD';
  frmShippedReport.Show;
end;

procedure TfrmInstallSchedule.LaunchReports(const sFile: string);
begin
  Screen.Cursor := crHourGlass;

  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + gasBinder.UserID
     + ' AutoUpdate=True',
     ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

procedure TfrmInstallSchedule.LoadCrew;
begin
  inherited;
  if cxTabControl1.TabIndex = 6 then
  begin // LOAD INSTALL CREW------------------
    // LOAD CREW LIST FOR ORIGINAL JOBS
    with frmInstallSchedule.qrySearch do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT DISTINCT(Crew) FROM Install_Employees ORDER BY Crew');
      Open;
      First;
      while not Eof do
      begin
        cbCrew.Properties.Items.Add(Fields[0].AsString);
        Next;
      end; // while
      Close;
    end;
  end; // --------------------------------------

  if cxTabControl1.TabIndex = 7 then
  begin // LOAD CS TECH CREW------------------
    // LOAD CREW LIST
    with frmInstallSchedule.qrySearch do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT DISTINCT(woby) FROM workorder WHERE woapptdate = ''' +
        cbTrainingDate.Text + ''' AND woCancel IS NULL ORDER BY woby');
      Open;
      First;
      while not Eof do
      begin
        cbCrew.Properties.Items.Add(Fields[0].AsString);
        Next;
      end; // while
      Close;
    end;
  end; // --------------------------------------
end;

procedure TfrmInstallSchedule.LoadData;
begin
  inherited;
  if cxTabControl1.TabIndex = 6 then
  begin // INSTALL HOURS------------------
    // ORIGINAL JOBS
    with frmInstallSchedule.qryJobSearch do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT ID, JobNum, Part FROM PCJobData WHERE (Planned_Install_Date = '''
        + cbTrainingDate.Text + ''') AND (InstallCrew = ''' + cbCrew.Text +
        ''') AND (Sales_Class not like ''CC'') ORDER BY ID');
      Open;
      First;
      while not qryJobSearch.Eof do
      begin
        sJobNum := VarToStr(FieldValues['JobNum']);
        sPart := VarToStr(FieldValues['Part']);
        if sPart <> '' then
          sJobNumFull := sJobNum + '-' + sPart
        else
          sJobNumFull := sJobNum;
        sTrainee := cbCrew.Text;
        // Load other crew members?
        with frmInstallSchedule.qrySearch do
        begin
          Close;
          sql.Clear;
          sql.Add('SELECT Crew FROM Install_Employees WHERE  Crew = ''' +
            sTrainee + ''' ');
          Open;
          if qrySearch.RecordCount > 0 then
          begin
            // FIND CREW EMPLOYEES
            with frmInstallSchedule.qrySearch2 do
            begin
              Close;
              sql.Clear;
              sql.Add('SELECT EmployeeName FROM Install_Employees WHERE Crew = '''
                + sTrainee + ''' ORDER BY Sort');
              Open;
              First;
              while not qrySearch2.Eof do
              begin
                sTrainee := FieldValues['EmployeeName'];
                sSQL := 'INSERT into Install_Hours (EmployeeName, TrainingDate, JobNum, Part) VALUES ('''
                  + sTrainee + ''',''' + cbTrainingDate.Text + ''', ''' +
                  sJobNum + ''', ''' + sPart + ''') ';
                frmInstallSchedule.ADOCommand1.CommandText := sSQL;
                frmInstallSchedule.ADOCommand1.Execute;
                qrySearch2.Next;
              end;
              qryJobSearch.Next;
            end;
          end
          else
          begin
            sSQL := 'INSERT into Install_Hours (EmployeeName, TrainingDate, JobNum, Part) VALUES ('''
              + sTrainee + ''',''' + cbTrainingDate.Text + ''', ''' + sJobNum +
              ''', ''' + sPart + ''') ';
            frmInstallSchedule.ADOCommand1.CommandText := sSQL;
            frmInstallSchedule.ADOCommand1.Execute;
            qryJobSearch.Next;
          end;
        end; // EOF
      end; // SEARCH
    end;

    // REINSTATES
    with frmInstallSchedule.qryJobSearch do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT ID, JobNum, Part FROM REINSTATES WHERE Sales_Class <> ''RT'' AND Planned_Install_Date = '''
        + cbTrainingDate.Text + ''' AND InstallCrew = ''' + cbCrew.Text +
        ''' AND Sales_Class not like ''CC'' ORDER BY ID');
      Open;
      First;
      while not Eof do
      begin
        sJobNum := VarToStr(FieldValues['JobNum']);
        sPart := VarToStr(FieldValues['Part']);
        if sPart <> '' then
          sJobNumFull := sJobNum + '-' + sPart
        else
          sJobNumFull := sJobNum;
        sTrainee := cbCrew.Text;
        // Load other crew members?
        with frmInstallSchedule.qrySearch do
        begin
          Close;
          sql.Clear;
          sql.Add('SELECT Crew FROM Install_Employees WHERE  Crew = ''' +
            sTrainee + '''  ');
          Open;
          if qrySearch.RecordCount > 0 then
          begin
            // FIND CREW EMPLOYEES
            with frmInstallSchedule.qrySearch2 do
            begin
              Close;
              sql.Clear;
              sql.Add('SELECT EmployeeName FROM Install_Employees WHERE Crew = '''
                + sTrainee + ''' ORDER BY Sort ');
              Open;
              First;
              while not qrySearch2.Eof do
              begin
                sTrainee := FieldValues['EmployeeName'];
                sSQL := 'INSERT into Install_Hours (EmployeeName, TrainingDate, JobNum, Part) VALUES ('''
                  + sTrainee + ''',''' + cbTrainingDate.Text + ''', ''' +
                  sJobNum + ''', ''' + sPart + ''') ';
                frmInstallSchedule.ADOCommand1.CommandText := sSQL;
                frmInstallSchedule.ADOCommand1.Execute;
                qrySearch2.Next;
              end;
              qryJobSearch.Next;
            end;
          end
          else
          begin
            sSQL := 'INSERT into Install_Hours (EmployeeName, TrainingDate, JobNum, Part) VALUES ('''
              + sTrainee + ''',''' + cbTrainingDate.Text + ''', ''' + sJobNum +
              ''', ''' + sPart + ''') ';
            frmInstallSchedule.ADOCommand1.CommandText := sSQL;
            frmInstallSchedule.ADOCommand1.Execute;
            qryJobSearch.Next;
          end; // EOF
        end; // SEARCH
      end;
    end;

    // DETAIL PACKAGE PUNCH LIST
    with frmInstallSchedule.qryJobSearch do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT ID, JobNum, Part FROM Reinstates_View WHERE Planned_Install_Date = '''
        + cbTrainingDate.Text + ''' AND InstallCrew = ''' + cbCrew.Text +
        ''' AND Sales_Class not like ''CC'' ORDER BY ID');
      Open;
      First;
      while not Eof do
      begin
        sJobNum := VarToStr(FieldValues['JobNum']);
        sPart := VarToStr(FieldValues['Part']);
        if sPart <> '' then
          sJobNumFull := sJobNum + '-' + sPart
        else
          sJobNumFull := sJobNum;
        sTrainee := cbCrew.Text;
        // Load other crew members?
        with frmInstallSchedule.qrySearch do
        begin
          Close;
          sql.Clear;
          sql.Add('SELECT Crew FROM Install_Employees WHERE  Crew = ''' +
            sTrainee + ''' ');
          Open;
          if qrySearch.RecordCount > 0 then
          begin
            // FIND CREW EMPLOYEES
            with frmInstallSchedule.qrySearch2 do
            begin
              Close;
              sql.Clear;
              sql.Add('SELECT EmployeeName FROM Install_Employees WHERE Crew = '''
                + sTrainee + ''' ORDER BY Sort ');
              Open;
              First;
              while not qrySearch2.Eof do
              begin
                sTrainee := FieldValues['EmployeeName'];
                sSQL := 'INSERT into Install_Hours (EmployeeName, TrainingDate, JobNum, Part) VALUES ('''
                  + sTrainee + ''',''' + cbTrainingDate.Text + ''', ''' +
                  sJobNum + ''', ''' + sPart + ''') ';
                frmInstallSchedule.ADOCommand1.CommandText := sSQL;
                frmInstallSchedule.ADOCommand1.Execute;
                qrySearch2.Next;
              end;
              qryJobSearch.Next;
            end;
          end
          else
          begin
            sSQL := 'INSERT into Install_Hours (EmployeeName, TrainingDate, JobNum, Part) VALUES ('''
              + sTrainee + ''',''' + cbTrainingDate.Text + ''', ''' + sJobNum +
              ''', ''' + sPart + ''') ';
            frmInstallSchedule.ADOCommand1.CommandText := sSQL;
            frmInstallSchedule.ADOCommand1.Execute;
            qryJobSearch.Next;
          end; // EOF
        end; // SEARCH
      end; // RECORDCOUNT
    end;
  end; // INSTALL HOURS ------------------------------------------------------

  if cxTabControl1.TabIndex = 7 then
  begin // CS TECH HOURS------------------
    // GET WORKORDER #s
    with frmInstallSchedule.qryCSHours do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Install_CS_Hours_View WHERE TrainingDate = ''' +
        cbTrainingDate.Text + ''' AND EmployeeName = ''' + cbCrew.Text +
        ''' ORDER BY ID ');
      Open;
      if RecordCount < 1 then
      begin
        with frmInstallSchedule.qryJobSearch do
        begin
          Close;
          sql.Clear;
          sql.Add('SELECT wonum FROM workorder WHERE woapptdate <= ''' +
            cbTrainingDate.Text +
            ''' AND woappt_completedate is null AND woby = ''' + cbCrew.Text +
            ''' AND woCancel IS NULL ORDER BY wonum');
          Open;
          First;
          while not Eof do
          begin
            sWoNum := VarToStr(FieldValues['wonum']);
            sTrainee := cbCrew.Text;
            sSQL :=
              'INSERT into Install_CS_Hours (EmployeeName, TrainingDate, WoNum) VALUES ('''
                + sTrainee + ''',''' + cbTrainingDate.Text + ''', ''' +
              sWoNum + ''') ';
            frmInstallSchedule.ADOCommand1.CommandText := sSQL;
            frmInstallSchedule.ADOCommand1.Execute;
            Next;
          end; // EOF
        end; // SEARCH
      end; // RECORDCOUNT
      qryCSHours.Close;
      qryCSHours.Open;
    end;
    SaveGridToRegistry(gvCSHours);
  end; // CS TECH HOURS----------------------------------------------------
end;

procedure TfrmInstallSchedule.cxTabControl1Change(Sender: TObject);
var
  fci : TcxFilterCriteriaItemList;
  fci1 : TcxFilterCriteriaItemList;
  sToday, sSQL : String;
begin
  inherited;
  gbUpdate.Visible := False;

  btnJobClosures.Enabled := cxTabControl1.TabIndex = 1;

  gbPlannedInstallDays.Visible := False;
  btnViewDates.Visible := False;

  {$REGION 'Servcice Timeline Tab 0'}
  if cxTabControl1.TabIndex = 0 then
  begin
    gbPlannedInstallDays.Visible := True;
    btnViewDates.Visible := True;
    btnViewDates.Left := 680;
//    tvTimelineStop.Visible := True;
    Screen.Cursor := crHourglass;
    gbDate.Visible := False;
    lvSchedule.GridView := tvTimeline;
//    tvTimelineByWeek.GroupIndex := 0;
//    tvTimelinePlanned_Install_Date.GroupIndex := 1;
//    tvTimelineTarget_Site_Inspect.GroupIndex := -1;
    dxComponentPrinter1Link1.ReportTitle.Text := 'Services Timeline';
    btnToggleDataSets.Enabled := True;
    UpdateStages;
    sToday := FormatDateTime('mm/dd/yyyy',Date);

    with qryServices do
    begin
      Close;
      sql.Clear;
      sql.Add(
        'SELECT IV.* '+
        '  ,(SELECT (SUM(T.TaskQty * M.TimePerTask) / 60.0) '+
        '    FROM InstallJobRooms R '+
        '    INNER JOIN InstallJobTasks T ON T.JobRoomID = R.ID '+
        '    LEFT OUTER JOIN InstallTaskTimes M ON M.TaskID = T.TaskID '+
        '    WHERE R.JobID = IV.JobID) AS TotalEstTime '+
        '  ,P.MarketingName '+
        'FROM InstView IV ' +
        ' LEFT OUTER JOIN ProductProjects P ON P.ID = IV.ProjectID '  );
//      sql.Add('SELECT * ');
//      sql.Add('FROM InstView ');
      if btnToggleDataSets.Down then
      begin
      end
      else
      begin
        sql.Add('WHERE JobNum <> ''999'' AND planned_install_date >= '' ' +
          DateTimeToStr(Date - 364)+''' ');
        sql.Add(' AND planned_install_date <= ''' +
          DateTimeToStr(Date + Round(edtPlannedInstallDays.Value))+''' ');
//        sql.Add(' AND svc_PlanWalkThruComp IS NULL ');
      end;
      Open;
    end;

    // query, add filters, show grid.

    with tvTimeline.DataController.Filter do
    begin
      BeginUpdate;
      try
        Active := False;
        Root.Clear;
        fci1 := Root.AddItemList(fboAND);
        fci1.AddItem(tvTimelineInstallCrew, foNotEqual, 'CS', 'CS');
        fci1.AddItem(tvTimelinesvc_PostTouchUpComp, foLike, '', 'Blank');
//        fci1.AddItem(tvTimelinePlanned_Install_Date, foGreaterEqual, sToday, 'Today');
        fci1 := Root.AddItemList(fboOR);
        fci1.AddItem(tvTimelinePart,foEqual,'','Blank');
        fci1.AddItem(tvTimelinePart,foEqual,'A','A');
      finally
        Active := True;
        EndUpdate;
      end;
    end;

//    with tvTimeline.DataController.Filter do
//    begin
//      Root.Clear;
//      Root.BoolOperatorKind := fboAND;
//      Root.AddItem(tvTimelineInstallCrew, foNotEqual, 'CS', 'CS');
//      Root.AddItem(tvTimelinesvc_PostTouchUpComp, foLike, '', 'Blank');
//      Root.AddItem(tvTimelinePlanned_Install_Date, foGreaterEqual, sToday, 'Today');
//
//      Root.AddItem(tvTimelinePart,foEqual,'','Blank');
//      Root.AddItem(tvTimelinePart,foEqual,'A','A');
//      Active := True;
//    end;

    Screen.Cursor := crDefault;
  end;
  {$ENDREGION}

  {$REGION 'Install Schedule Tab 1'}
  if cxTabControl1.TabIndex = 1 then
  begin
    Screen.Cursor := crHourglass;
    gbDate.Visible := False;
    lvSchedule.GridView := gvInstall;
    btnToggleDataSets.Enabled := True;
    dxComponentPrinter1Link1.ReportTitle.Text := 'Install Schedule';

    with qryGrid do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT InstView.ID,jobnum, part, wonum, sales_class, contractor, job_name, Owner, job_location, finalized_sales_amount, suitepobox, street_num, street_name, Site_Ready_Date, CabPL_Missing_Comments, ');
      sql.Add('planned_install_date, planned_install_date AS Planned_Install_Date_ByWeek, Committed_Delivery_Date, Installed, InstallCrew, lf_size_final, Driver, InstView.comments, delivery_comments, pd_DaysStartCommit, Green_Folder_Completed, ');
      sql.Add('InstallComments, ProjectSuper, OfficePhone, CellPhone, sales_Initial, Region, Finish_type, Shipped, StreetAdress, jobsitecomments, InstView.JobID, Construction_Type, Miles_From_Shop, Committed_Delivery_Qualifier, ');
      sql.Add('Mfg_Start, Committed_CabInstall, Percent_Complete_of_Job, Shipped_Complete, Missing_Items, Missing_Comments, Closed_by_Mfg, Missing_LoggedInBy, Missing_LoggedInDate, MasterSchedule_Comment, ');
      sql.Add('Percent_Complete_Delivery, Delivery_Complete, Closed_by_Delivery, Delivery_Missing_LoggedInBy, Delivery_Missing_LoggedInDate, Const_Hours, Total_Services_Hours, TUD_Hours, CabMfg_Missing_Comments, ');
      sql.Add('Percent_Complete_CabInstall, CabInstall_Complete, InstallScorecardDate, CabInstall_Missing_Items, CabInstall_Missing_Comments, CabInstall_Missing_LoggedInBy, CabInstall_Missing_LoggedInDate, ');
      sql.Add('Missing_MainDept, Missing_SubDept, Missing_Category, Missing_RootCause, Missing_Counter, PreWalk_Complete, Environment, TotalInstallHours, Trim_Hours, Trim_Hours, WoodTop_Hours, Misc_Hours, Install2_Hours, Specialty_Instructions, pd_Plan, ');
      sql.Add('ClosureLoggedInDate,ClosureLoggedInBy,JobSiteClosed,ClosureComments,ClosurePriority,ActualInstallHours, CADTool ');
      sql.Add(',(SELECT (SUM(T.TaskQty * M.TimePerTask) / 60.0) ');
      sql.Add('  FROM InstallJobRooms R ');
      sql.Add('  INNER JOIN InstallJobTasks T ON T.JobRoomID = R.ID ');
      sql.Add('  LEFT OUTER JOIN InstallTaskTimes M ON M.TaskID = T.TaskID ');
      sql.Add('  WHERE R.JobID = InstView.JobID) AS TotalEstTime ');
      sql.Add(' ,P.MarketingName ');
      sql.Add('FROM InstView ');
      sql.Add('LEFT OUTER JOIN ( ');
      sql.Add('	SELECT ID ');
      sql.Add('		,JobID ');
      sql.Add('		,LoggedInDate AS ClosureLoggedInDate ');
      sql.Add('		,LoggedInBy AS ClosureLoggedInBy ');
      sql.Add('		,JobSiteClosed ');
      sql.Add('		,Comments AS ClosureComments ');
      sql.Add('		,Priority AS ClosurePriority ');
      sql.Add('	FROM dbo.ChangeLog_JobSiteClosures AS MI ');
      sql.Add('	WHERE ( ');
      sql.Add('			ID = ( ');
      sql.Add('				SELECT MAX(ID) AS MaxID ');
      sql.Add('				FROM dbo.ChangeLog_JobSiteClosures AS M ');
      sql.Add('				WHERE (JobID = MI.JobID) ');
      sql.Add('				) ');
      sql.Add('			) ');
      sql.Add('	) AS ChangeLog_JobSiteClosures ON ChangeLog_JobSiteClosures.JobID = InstView.JobID ');
      sql.Add('LEFT OUTER JOIN ProductProjects P ON P.ID = InstView.ProjectID ');

      if not(btnToggleDataSets.Down) then
        sql.Add('WHERE JobNum <> ''999'' AND planned_install_date >= ''' + DateTimeToStr(Date - 60) + '''');
      // REINSTATES
      sql.Add(' UNION ALL ');
      sql.Add('SELECT Reinstates.ID,jobnum, part, wonum, sales_class, contractor, job_name, Owner, job_location, finalized_sales_amount, suitepobox, street_num, street_name, Site_Ready_Date, CabPL_Missing_Comments, ');
      sql.Add('planned_install_date, planned_install_date AS Planned_Install_Date_ByWeek, Committed_Delivery_Date, Installed, InstallCrew, lf_size_final, Driver, Reinstates.comments, delivery_comments, pd_DaysStartCommit, Green_Folder_Completed, ');
      sql.Add('InstallComments, ProjectSuper, OfficePhone, CellPhone, sales_Initial, Region, Finish_type, Shipped, StreetAdress, jobsitecomments, Reinstates.JobID, Construction_Type, Miles_From_Shop, Committed_Delivery_Qualifier,  ');
      sql.Add('Mfg_Start, Committed_CabInstall, Percent_Complete_of_Job, Shipped_Complete, Missing_Items, Missing_Comments, Closed_by_Mfg, Missing_LoggedInBy, Missing_LoggedInDate, MasterSchedule_Comment, ');
      sql.Add('Percent_Complete_Delivery, Delivery_Complete, Closed_by_Delivery, Delivery_Missing_LoggedInBy, Delivery_Missing_LoggedInDate, Const_Hours, Total_Services_Hours, TUD_Hours, CabMfg_Missing_Comments, ');
      sql.Add('Percent_Complete_CabInstall, CabInstall_Complete, InstallScorecardDate, CabInstall_Missing_Items, CabInstall_Missing_Comments, CabInstall_Missing_LoggedInBy, CabInstall_Missing_LoggedInDate, ');
      sql.Add('Missing_MainDept, Missing_SubDept, Missing_Category, Missing_RootCause, Missing_Counter, PreWalk_Complete, Environment, Total_Install_Hours, Trim_Hours, Trim_Hours, WoodTop_Hours, Misc_Hours, Install2_Hours, Specialty_Instructions, '''' as pd_Plan, ');
      sql.Add('ClosureLoggedInDate,ClosureLoggedInBy,JobSiteClosed,ClosureComments,ClosurePriority, NULL AS ActualInstallHours, NULL AS CADTool ');
      sql.Add(',(SELECT (SUM(T.TaskQty * M.TimePerTask) / 60.0) ');
      sql.Add('  FROM InstallJobRooms R ');
      sql.Add('  INNER JOIN InstallJobTasks T ON T.JobRoomID = R.ID ');
      sql.Add('  LEFT OUTER JOIN InstallTaskTimes M ON M.TaskID = T.TaskID ');
      sql.Add('  WHERE R.JobID = Reinstates.JobID) AS TotalEstTime ');
      sql.Add(' ,NULL AS MarketingName ');
      sql.Add('FROM Reinstates ');
      sql.Add('LEFT OUTER JOIN ( ');
      sql.Add('	SELECT ID ');
      sql.Add('		,JobID ');
      sql.Add('		,LoggedInDate AS ClosureLoggedInDate ');
      sql.Add('		,LoggedInBy AS ClosureLoggedInBy ');
      sql.Add('		,JobSiteClosed ');
      sql.Add('		,Comments AS ClosureComments ');
      sql.Add('		,Priority AS ClosurePriority ');
      sql.Add('	FROM dbo.ChangeLog_JobSiteClosures AS MI ');
      sql.Add('	WHERE ( ');
      sql.Add('			ID = ( ');
      sql.Add('				SELECT MAX(ID) AS MaxID ');
      sql.Add('				FROM dbo.ChangeLog_JobSiteClosures AS M ');
      sql.Add('				WHERE (JobID = MI.JobID) ');
      sql.Add('				) ');
      sql.Add('			) ');
      sql.Add('	) AS ChangeLog_JobSiteClosures ON ChangeLog_JobSiteClosures.JobID = Reinstates.JobID ');
      if not(btnToggleDataSets.Down) then
      begin
        sql.Add('WHERE JobNum <> ''999'' AND Sales_Class <> ''RT'' AND ');
        sql.Add(' planned_install_date >= ''' + DateTimeToStr(Date - 60) + '''');
      end;
      // RETURN TRIP RECORDS
      sql.Add(' UNION ALL ');
      sql.Add('SELECT Reinstates_View.ID,jobnum, part, wonum, sales_class, contractor, job_name, Owner, job_location, finalized_sales_amount, suitepobox, street_num, street_name, Site_Ready_Date, CabPL_Missing_Comments, ');
      sql.Add('planned_install_date, planned_install_date AS Planned_Install_Date_ByWeek, Committed_Delivery_Date, Installed, InstallCrew, lf_size_final, Driver, Reinstates_View.comments, delivery_comments, pd_DaysStartCommit, Green_Folder_Completed, ');
      sql.Add('InstallComments, ProjectSuper, OfficePhone, CellPhone, sales_Initial, Region, Finish_type, Shipped, StreetAdress, jobsitecomments, Reinstates_View.JobID, Construction_Type, Miles_From_Shop, Committed_Delivery_Qualifier,  ');
      sql.Add('Mfg_Start, Committed_CabInstall, Percent_Complete_of_Job, Shipped_Complete, Missing_Items, Missing_Comments, Closed_by_Mfg, Missing_LoggedInBy, Missing_LoggedInDate, MasterSchedule_Comment, ');
      sql.Add('Percent_Complete_Delivery, Delivery_Complete, Closed_by_Delivery, Delivery_Missing_LoggedInBy, Delivery_Missing_LoggedInDate, Const_Hours, Total_Services_Hours, TUD_Hours, CabMfg_Missing_Comments, ');
      sql.Add('Percent_Complete_CabInstall, CabInstall_Complete, InstallScorecardDate, CabInstall_Missing_Items, CabInstall_Missing_Comments, CabInstall_Missing_LoggedInBy, CabInstall_Missing_LoggedInDate, ');
      sql.Add('Missing_MainDept, Missing_SubDept, Missing_Category, Missing_RootCause, Missing_Counter, PreWalk_Complete, Environment, Total_Install_Hours, Trim_Hours, Trim_Hours, WoodTop_Hours, Misc_Hours, Install2_Hours, Specialty_Instructions, pd_Plan, ');
      sql.Add('ClosureLoggedInDate,ClosureLoggedInBy,JobSiteClosed,ClosureComments,ClosurePriority, NULL AS ActualInstallHours, NULL AS CADTool  ');
      sql.Add(',(SELECT (SUM(T.TaskQty * M.TimePerTask) / 60.0) ');
      sql.Add('  FROM InstallJobRooms R ');
      sql.Add('  INNER JOIN InstallJobTasks T ON T.JobRoomID = R.ID ');
      sql.Add('  LEFT OUTER JOIN InstallTaskTimes M ON M.TaskID = T.TaskID ');
      sql.Add('  WHERE R.JobID = Reinstates_View.JobID) AS TotalEstTime ');
      sql.Add(' ,NULL AS MarketingName ');
      sql.Add('FROM Reinstates_View ');
      sql.Add('LEFT OUTER JOIN ( ');
      sql.Add('	SELECT ID ');
      sql.Add('		,JobID ');
      sql.Add('		,LoggedInDate AS ClosureLoggedInDate ');
      sql.Add('		,LoggedInBy AS ClosureLoggedInBy ');
      sql.Add('		,JobSiteClosed ');
      sql.Add('		,Comments AS ClosureComments ');
      sql.Add('		,Priority AS ClosurePriority ');
      sql.Add('	FROM dbo.ChangeLog_JobSiteClosures AS MI ');
      sql.Add('	WHERE ( ');
      sql.Add('			ID = ( ');
      sql.Add('				SELECT MAX(ID) AS MaxID ');
      sql.Add('				FROM dbo.ChangeLog_JobSiteClosures AS M ');
      sql.Add('				WHERE (JobID = MI.JobID) ');
      sql.Add('				) ');
      sql.Add('			) ');
      sql.Add('	) AS ChangeLog_JobSiteClosures ON ChangeLog_JobSiteClosures.JobID = Reinstates_View.JobID ');
      if not(btnToggleDataSets.Down) then
        sql.Add('WHERE JobNum <> ''999'' AND planned_install_date >= ''' + DateTimeToStr(Date - 60) + '''');
      Open;
    end;
    gvInstallcommitted_Install_byWeek.GroupIndex := -1;
    gvInstallplanned_install_Date_byWeek.GroupIndex := 0;
    gvInstallplanned_install_date.GroupIndex := 1;
    gvInstallCommitted_CabInstall.GroupIndex := -1;
    gvInstallPunch_Del_CommitDate.GroupIndex := -1;
    gvInstallPunch_Inst_CommitDate.GroupIndex := -1;

    // query, add filters, show grid.
    with gvInstall.DataController.Filter do
    begin
      Root.Clear;
      Root.BoolOperatorKind := fboAND;
      Root.AddItem(gvInstallInstallCrew, foNotEqual, 'CS', 'CS');
      Active := True;
    end;

    Screen.Cursor := crDefault;
  end;
  {$ENDREGION}

  {$REGION 'Install workorders Tab 2'}
  if cxTabControl1.TabIndex = 2 then
  begin
    Screen.Cursor := crHourglass;
    gbDate.Visible := False;
    // gbUpdate.Visible := False;
    lvSchedule.GridView := gvInstall;
    dxComponentPrinter1Link1.ReportTitle.Text := 'Install Workorders';

    gvInstallwonum.Visible := False;
    gvInstallMfg_Start.Visible := False;
    gvInstallShipped_Complete.Visible := False;
    gvInstallMissing_Items.Visible := False;
    gvInstallMissing_Comments.Visible := False;
    gvInstallClosed_by_Mfg.Visible := False;
    gvInstallClosed_by_Delivery.Visible := False;
    gvInstallDelivery_Complete.Visible := False;
    gvInstallPercent_Complete_Delivery.Visible := False;
    gvInstallcontractor.Visible := True;
    gvInstalljob_location.Visible := True;
    gvInstallRegion.Visible := False;
    gvInstallplanned_install_Date_byWeek.Visible := False;
    gvInstallFinalized_Sales_Amount.Visible := False;
    gvInstallCommitted_Delivery_Date.Visible := False;
    gvInstallFinish_type.Visible := False;
    gvInstallWO_Delivery_Complete.Visible := True;
    gvInstallplanned_install_date.Visible := False;
    gvInstallPunch_Mfg_Complete.Visible := False;
    gvInstallPunch_Del_MissingReasons.Visible := False;
    gvInstallPunch_Inst_MissingReasons.Visible := False;
    gvInstallPreWalk_Complete.Visible := False;
    gvInstalllf_size_final.Visible := False;
    gvInstallTotalInstallHours.Visible := False;
    gvInstallEnvironment.Visible := False;
    gvInstallConstruction_Type.Visible := False;
    gvInstallOrig_InstallCrew.Visible := True;
    gvInstallSpecial_Instructions.Visible := False;
    gvInstallProjectSuper.Visible := True;
    gvInstallOfficePhone.Visible := True;
    gvInstallCellPhone.Visible := True;
    gvInstallSales_Class.Visible := True;
    gvInstallStreet_Num.Visible := True;
    gvInstallStreet_Name.Visible := True;
    gvInstallDelivery_Missing_LoggedInBy.Visible := False;
    gvInstallDelivery_Missing_LoggedInDate.Visible := False;
    gvInstallMissing_LoggedInBy.Visible := False;
    gvInstallMissing_LoggedInDate.Visible := False;
    gvInstallCommitted_CabInstall.Visible := False;
    gvInstallInstallScorecardDate.Visible := False;
    gvInstallCabInstall_Complete.Visible := False;
    gvInstallPercent_Complete_CabInstall.Visible := False;
    gvInstallsales_Initial.Visible := True;
    gvInstallInstallComments.Visible := True;
    gvInstallCompleted.Visible := True;
    gvInstallCabInstall_Missing_Items.Visible := False;
    gvInstallCabInstall_Missing_LoggedInBy.Visible := False;
    gvInstallCabInstall_Missing_LoggedInDate.Visible := False;
    gvInstallPercent_Complete_of_Job.Visible := False;
    gvInstallWood_Type_Final.Visible := False;
    // PUNCH LIST ITEMS
    gvInstallPunch_Mfg_Complete.Visible := False;
    gvInstallPunch_Mfg_CompleteDate.Visible := False;
    gvInstallPunch_Del_CommitDate.Visible := False;
    gvInstallPunch_Del_Complete.Visible := False;
    gvInstallPunch_Del_CompleteDate.Visible := False;
    gvInstallPunch_Del_MissingItems.Visible := False;
    gvInstallPunch_Del_MissingComments.Visible := False;
    gvInstallPunch_Del_LoggedInBy.Visible := False;
    gvInstallPunch_Del_LoggedInDate.Visible := False;
    gvInstallPunch_Inst_CommitDate.Visible := False;
    gvInstallPunch_Inst_Complete.Visible := False;
    gvInstallPunch_Inst_CompleteDate.Visible := False;
    gvInstallPunch_Inst_MissingItems.Visible := False;
    gvInstallPunch_Inst_MissingComments.Visible := False;
    gvInstallPunch_Inst_LoggedInBy.Visible := False;
    gvInstallPunch_Inst_LoggedInDate.Visible := False;
    gvInstallCabInstall_Missing_Comments.Visible := False;
    gvInstallMissing_SubDept.Visible := False;
    gvInstallMissing_SubDept_OS.Visible := False;
    gvInstallMissing_SubDept_Mfg.Visible := False;
    gvInstallPunchMfg_SalesCheck.Visible := False;
    gvInstallPunchMfg_MfgCheck.Visible := False;
    gvInstallPunchMfg_OSCheck.Visible := False;
    gvInstallMasterSchedule_Comment.Visible := False;
    gvInstallLinkToScore.Visible := False;
    btnToggleDataSets.Enabled := False;

    with qryGrid do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT ID,jobnum, part, wonum, sales_class, contractor, job_name, Owner, job_location, finalized_sales_amount, suitepobox, street_num, street_name, Site_Ready_Date, CabPL_Missing_Comments, ');
      sql.Add('planned_install_date, planned_install_date AS Planned_Install_Date_ByWeek, Committed_Delivery_Date, Installed, InstallCrew, lf_size_final, Driver, comments, delivery_comments, WO_Delivery_Complete, ');
      sql.Add('InstallComments, ProjectSuper, OfficePhone, CellPhone, sales_Initial, Region, Finish_type, Shipped, StreetAdress, jobsitecomments, JobID, Construction_Type, Miles_From_Shop, Committed_Delivery_Qualifier,  ');
      sql.Add('Mfg_Start, Committed_CabInstall, Percent_Complete_of_Job, Shipped_Complete, Missing_Items, Missing_Comments, Closed_by_Mfg, Missing_LoggedInBy, Missing_LoggedInDate, MasterSchedule_Comment, Orig_InstallCrew, ');
      sql.Add('Percent_Complete_Delivery, Delivery_Complete, Closed_by_Delivery, Delivery_Missing_LoggedInBy, Delivery_Missing_LoggedInDate, Const_Hours, Total_Services_Hours, TUD_Hours, CabMfg_Missing_Comments, ');
      sql.Add('Percent_Complete_CabInstall, CabInstall_Complete, InstallScorecardDate, CabInstall_Missing_Items, CabInstall_Missing_Comments, CabInstall_Missing_LoggedInBy, CabInstall_Missing_LoggedInDate, Completed, ');
      sql.Add('Missing_MainDept, Missing_SubDept, Missing_Category, Missing_RootCause, Missing_Counter, PreWalk_Complete, Environment, Total_Install_Hours, Trim_Hours, Trim_Hours, WoodTop_Hours, Misc_Hours, ');
      sql.Add('Install2_Hours, Specialty_Instructions, pd_Plan,CADTool ');
      sql.Add('FROM Workorders_Inst_View ');
      Open;
    end;
    gvInstallcommitted_Install_byWeek.GroupIndex := -1;
    gvInstallplanned_install_Date_byWeek.GroupIndex := -1;
    gvInstallplanned_install_date.GroupIndex := 0;
    gvInstallCommitted_CabInstall.GroupIndex := -1;
    gvInstallPunch_Del_CommitDate.GroupIndex := -1;
    gvInstallPunch_Inst_CommitDate.GroupIndex := -1;

    // query, add filters, show grid.
    with gvInstall.DataController.Filter do
    begin
      Root.Clear;
      Root.BoolOperatorKind := fboAND;
      Root.AddItem(gvInstallInstallCrew, foNotEqual, 'CS', 'CS');
      Active := True;
    end;

    Screen.Cursor := crDefault;
  end;
  {$ENDREGION}

  {$REGION 'Manufacturing Punchlist Tab 3'}
  if cxTabControl1.TabIndex = 3 then
  begin
    Screen.Cursor := crHourglass;
    gbDate.Visible := False;
    // gbUpdate.Visible := False;
    btnToggleDataSets.Enabled := False;
    lvSchedule.GridView := gvWOscorecard;
    dxComponentPrinter1Link1.ReportTitle.Text := 'Mfg Workorder Schedule';
    with qryWOscorecard do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Punchlist_View  ');
      Open;
    end;

    // query, add filters, show grid.
    with gvWOscorecard.DataController.Filter do
    begin
      Clear;
      Root.BoolOperatorKind := fboAND;
      fci := Root.AddItemList(fboOR);
      fci.AddItem(gvWOscorecard_Complete, foLike, 'No', 'No');
      fci.AddItem(gvWOscorecard_Complete, foLike, '', 'Blank');
      Active := True;
    end;
    Screen.Cursor := crDefault;
  end;
  {$ENDREGION}

  {$REGION 'Install Task Hour Tab 4'}
  if cxTabControl1.TabIndex = 4 then
  begin
    Screen.Cursor := crHourglass;
    lvSchedule.GridView := gvHours;
    gbDate.Visible := True;
    // gbUpdate.Visible := False;
    btnToggleDataSets.Enabled := False;
    cbTrainingDate.Clear;
    cbCrew.Clear;
    qryHours.Close;

    Screen.Cursor := crDefault;
  end;
  {$ENDREGION}

  {$REGION 'CS Task Hours Tab 5'}
  if cxTabControl1.TabIndex = 5 then
  begin
    Screen.Cursor := crHourglass;
    lvSchedule.GridView := gvCSHours;
    gbDate.Visible := True;
    // gbUpdate.Visible := False;
    btnToggleDataSets.Enabled := False;
    cbTrainingDate.Clear;
    cbCrew.Clear;
    qryCSHours.Close;

    Screen.Cursor := crDefault;
  end;
  {$ENDREGION}

  {$REGION 'Install Quantities Tab 6'}
  if cxTabControl1.TabIndex = 6 then
  begin
    Screen.Cursor := crHourglass;
    gbDate.Visible := False;
    // gbUpdate.Visible := False;
    btnToggleDataSets.Enabled := False;
    lvSchedule.GridView := gvInstallQuantities;
    dxComponentPrinter1Link1.ReportTitle.Text := 'Install Quantities';
    // Visible True & False Go Here
    with qryInstallQuantities do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM InstView ');
      sql.Add('WHERE planned_install_date >= ''' +
        DateTimeToStr(Date - 60) + '''');
      Open;
    end;

    gvInstallQuantitiesCommitted_Delivery_Date.GroupIndex := -1;
    gvInstallQuantitiesCommitted_Delivery_Date.GroupIndex := 0;
    gvInstallplanned_install_date.GroupIndex := 1;
    gvInstallCommitted_CabInstall.GroupIndex := -1;
    gvInstallPunch_Del_CommitDate.GroupIndex := -1;
    gvInstallPunch_Inst_CommitDate.GroupIndex := -1;

    // query, add filters, show grid.
    with gvInstallQuantities.DataController.Filter do
    begin
      Root.Clear;
      Root.BoolOperatorKind := fboAND;
      Root.AddItem(gvInstallQuantitiesEng_Dept_Percent, foEqual, '1', '100%');
      Root.AddItem(gvInstallQuantitiesTotal_Install_Hours, foLike, '', 'Blank');
      Root.AddItem(gvInstallQuantitiesShipped, foLike, '', 'null');
      Root.AddItem(gvInstallQuantitiesJob_Location, foNotEqual, 'Will Call',
        'Will Call');
      Active := True;
    end;
    Screen.Cursor := crDefault;
  end;
  {$ENDREGION}

  {$REGION 'Site Inspection Schedule Tab 7'}
  if cxTabControl1.TabIndex = 7 then
  begin
    Screen.Cursor := crHourglass;
    lvSchedule.GridView := tvTimeline;
    dxComponentPrinter1Link1.ReportTitle.Text :=
      'Site Measure and Inspections Schedule';
    tvTimelineTarget_Site_Inspect.GroupIndex := 0;
    tvTimelineByWeek.GroupIndex := -1;
    tvTimelinePlanned_Install_Date.GroupIndex := -1;
    tvTimelineInstallCrew.Visible := False;
    tvTimelineFinal_Field_Measure.Visible := False;
    tvTimelineSite_Measure_CompDT.Visible := False;
    tvTimelineFinal_Field_Measure_By.Visible := False;
    tvTimelineSite_Inspect_By.Visible := False;
    tvTimelineSite_Inspect_Date.Visible := True;
    tvTimelineStop.Visible := True;
    tvTimelinePass.Visible := True;
    tvTimelineInspection_Results.Visible := False;
    tvTimelineSite_Inspect_Notes.Visible := False;
    tvTimelinesvc_PlanWalkThru.Visible := False;
    tvTimelinesvc_PlanWalkThruComp.Visible := False;
    tvTimelineCommitted_CabInstall.Visible := False;
    tvTimelineCommitted_Delivery_Date.Visible := True;
    tvTimelineCabInstall_Complete.Visible := False;
    tvTimelinePunchList.Visible := False;
    tvTimelinePunchCompleteDate.Visible := False;
    tvTimelinesvc_ReturnTrip.Visible := False;
    tvTimelinesvc_ReturnTripComp.Visible := False;
    tvTimelinesvc_TouchUp.Visible := False;
    tvTimelinesvc_TouchUpComp.Visible := False;
    tvTimelinesvc_PostTouchUp.Visible := False;
    tvTimelinesvc_PostTouchUpComp.Visible := False;
    tvTimelinePlanned_Install_Date.Visible := False;
    tvTimelineForeman.Visible := False;
    tvTimelineFront_Super.Visible := True;
    tvTimelineFront_Phone.Visible := True;
    tvTimelineShipped.Visible := False;
    tvTimelineProjectSuper.Visible := True;
    tvTimelineOfficePhone.Visible := True;
    tvTimelineCellPhone.Visible := True;
    tvTimelineSales_Class.Visible := False;
    tvTimelineTarget_Site_Inspect.Visible := False;
    tvTimelineMasterSchedule_Comment.Visible := True;
    btnToggleDataSets.Enabled := False;

    sCaller := 'SMI';

    // UPDATE Target Site Inspection
    sSQL := ' UPDATE PCJobData SET Target_Site_Inspect = (SELECT TOP (1) CalendarDays FROM Calendar WHERE (CalendarDays IN ';
    sSQL := sSQL +
      '(SELECT TOP (8) CalendarDays FROM Calendar AS Calendar_1 WHERE (CalendarDays < PCJobData.Committed_Delivery_Date) AND (OfficeWorkdays = ''Workday'') ';
    sSQL := sSQL +
      'ORDER BY CalendarDays DESC)) ORDER BY CalendarDays) WHERE (PCJobData.Planned_Install_Date >= ''1/1/16'') ';
    frmInstallSchedule.ADOCommand1.CommandText := sSQL;
    frmInstallSchedule.ADOCommand1.Execute;

    with qryServices do
    begin
      Close;
      sql.Clear;
      sql.Add(
        'SELECT IV.* '+
        '  ,(SELECT (SUM(T.TaskQty * M.TimePerTask) / 60.0) '+
        '    FROM InstallJobRooms R '+
        '    INNER JOIN InstallJobTasks T ON T.JobRoomID = R.ID '+
        '    LEFT OUTER JOIN InstallTaskTimes M ON M.TaskID = T.TaskID '+
        '    WHERE R.JobID = IV.JobID) AS TotalEstTime '+
        'FROM InstView IV ');

//      sql.Add('SELECT * ');
//      sql.Add('FROM InstView ');
      sql.Add('WHERE JobNum <> ''999'' AND Committed_Delivery_Date > ''' + sToday +
        ''' AND Shipped IS NULL AND job_location <> ''Will Call'' AND (sales_class = ''Add'' OR sales_class = ''Cont'') ');
      sql.Add('AND ((Part <> ''B'') AND (Part <> ''C'') AND (Part <> ''D'') AND (Part <> ''1'') AND (Part <> ''2'') AND (Part <> ''3'') AND (Part <> ''4'') AND (Part <> ''5'')) ');
      sql.Add('AND ((Part <> ''6'') AND (Part <> ''7'') AND (Part <> ''8'') AND (Part <> ''9'')) ');
      Open;
    end;

    // query, add filters, show grid.
    with tvTimeline.DataController.Filter do
    begin
      Root.Clear;
      Root.BoolOperatorKind := fboAND;
      // Root.AddItem(tvTimelineSite_Inspect_Date, foLike, '', 'null');
      Root.AddItem(tvTimelineInspection_Results, foNotLike,
        'Pass', 'Pass');
      Active := True;
    end;
    Screen.Cursor := crDefault;
  end;
  {$ENDREGION}

end;

procedure TfrmInstallSchedule.DoorOrders1Click(Sender: TObject);
begin
  inherited;
  if frmShippedReport = nil then
    Application.CreateForm(TfrmShippedReport, frmShippedReport);
  frmShippedReport.sCaller := 'DELIVERY';
  frmShippedReport.Show;
end;

procedure TfrmInstallSchedule.edtPlannedInstallDaysKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if Key = VK_Return then cxTabControl1Change(self);
end;

procedure TfrmInstallSchedule.InstallersPTO1Click(Sender: TObject);
var
  frmEmployeePTO: TfrmEmployeePTO;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
    frmEmployeePTO := TfrmEmployeePTO.Create(self);
    frmEmployeePTO.MainDept := 'Outside Services';
    frmEmployeePTO.ShowModal;
  finally
    frmEmployeePTO.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmInstallSchedule.InstallSupervisorAreas1Click(Sender: TObject);
begin
  inherited;
  LaunchReports('gmInstallSupervisorAreas.exe');
end;

procedure TfrmInstallSchedule.EstimatedInstallHours1Click(Sender: TObject);
var
  frmEstimateHours: TfrmEstimateHours;
begin
  inherited;
  Screen.Cursor := crHourglass;
  frmEstimateHours := TfrmEstimateHours.Create(Self);
  try
    frmEstimateHours.ShowModal;
  finally
    frmEstimateHours.Release;
  end;
  FreeandNil(frmEstimateHours);
  Screen.Cursor := crDefault;
end;

procedure TfrmInstallSchedule.ExecuteApp(sAppName, sPath: String);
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

procedure TfrmInstallSchedule.FillCompletedByComboBox;
begin
  TcxComboBoxProperties(tvTimelinesvc_CompletedBy.Properties)
    .Items.Clear;
  qryCompletedBy.Close;
  qryCompletedBy.Open;
  while not qryCompletedBy.Eof do
  begin
    TcxComboBoxProperties(tvTimelinesvc_CompletedBy.Properties)
      .Items.Add(qryCompletedBy.FieldByName('svc_CompletedBy').AsString);
    qryCompletedBy.Next;
  end;
  qryCompletedBy.Close;
end;

procedure TfrmInstallSchedule.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  Action := caFree;
end;

procedure TfrmInstallSchedule.gvInstallDataControllerCompare(ADataController
  : TcxCustomDataController; ARecordIndex1, ARecordIndex2, AItemIndex: Integer;
  const V1, V2: Variant; var Compare: Integer);
begin
  inherited;
  // group by week
  if (TcxGridDBTableView(lvSchedule.GridView).Items[AItemIndex]
    .Properties is TcxDateEditProperties) and
    (TcxGridDBTableView(lvSchedule.GridView).Items[AItemIndex].Tag = 1) and
    (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
    (TcxGridDBTableView(lvSchedule.GridView).Columns[AItemIndex].GroupIndex >= 0)
  then
  begin
    Compare := VarCompare(EndOfTheWeek(TDateTime(V1)),
      EndOfTheWeek(TDateTime(V2)));
  end
  // default compare
  else if VarType(V1) = varNull then
  begin
    if VarType(V2) = varNull then
      Compare := 0
    else
      Compare := 1
  end
  else if VarType(V2) = varNull then
    Compare := -1
  else
    Compare := VarCompare(V1, V2);
end;

end.
