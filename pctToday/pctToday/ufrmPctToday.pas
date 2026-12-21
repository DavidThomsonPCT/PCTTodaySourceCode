unit ufrmPctToday;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ComCtrls, JvExControls, JvComponent, JvGradient, StdCtrls,
  JvToolEdit, Mask, JvExMask, ExtCtrls, JvXPCore, JvXPButtons, jpeg,
  JvGroupHeader, JvExExtCtrls, JvCaptionPanel, JvXPBar, JvXPContainer,
  JvCreateProcess, JvDialogs, ImgList, Menus, ToolWin, ActnMan, ActnCtrls,
  ActnMenus, XPStyleActnCtrls, ActnList, JvBaseDlg, JvImageDlg, JvPicClip,
  JvBmpAnimator, JvExStdCtrls, JvCombobox, JvListComb, Buttons, shellapi,
  OleServer, JvComponentBase, JvSystemPopup, JvMenus, JvPluginManager,
  pctUserClass, uPCTSecureForm, cxControls, cxContainer, cxEdit, cxImage,
  JvExtComponent, OutlookXP, JvWinDialogs, dxSkinsCore, uGasBinder,
  JvOutlookBar, cxStyles, dxSkinscxPCPainter, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxDBData, cxGridChartView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxGridDBChartView, cxTextEdit, cxMemo, cxDBEdit,
  cxLabel, cxRichEdit, cxDBRichEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, JvButton, JvTransparentButton, DateUtils,
  cxCalendar, cxHyperLinkEdit, cxLookAndFeels, cxLookAndFeelPainters,
  cxNavigator, dxDateRanges, System.UITypes,  Midaslib, System.IOUtils,
  cxDataControllerConditionalFormattingRulesManagerDialog, System.ImageList,
  dxGDIPlusClasses, cxPC, cxCurrencyEdit, dxScrollbarAnnotations, cxSplitter,
  JvComputerInfoEx, Vcl.AppEvnts, dxBarBuiltInMenu, NB30, System.StrUtils,
  ActiveX, ComObj, VclTee.TeeGDIPlus, VCLTee.TeEngine, VCLTee.Series,
  VCLTee.TeeProcs, VCLTee.Chart, Planner, PlannerMonthView, DBPlannerMonthView,
  cxDBLabel, cxTimeEdit, VCLTee.DBChart, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.Types,
  FireDAC.Stan.Async, FireDAC.DApt, dxUIAClasses, JvLinkLabel,
  dxX509Certificate, dxPDFCore, dxPDFBase, dxPDFText, dxPDFRecognizedObject,
  dxPDFForm, dxPDFFormData, dxPDFDocument, dxPrintUtils, dxCustomPreview,
  dxPDFDocumentViewer, dxPDFViewer, cxButtons, PlannerCal, frxClass, frxDBSet,
  frCoreClasses, cxGeometry, cxVariants, dxCustomData, cxCustomCanvas,
  dxCoreGraphics, dxChartCore, dxChartData, dxChartLegend, dxChartSimpleDiagram,
  dxChartXYDiagram, dxChartXYSeriesLineView, dxChartXYSeriesAreaView,
  dxChartMarkers, dxChartXYSeriesBarView, dxChartDBData, dxCoreClasses,
  dxChartPalette, dxChartControl, cxCheckBox, PCTExpandAll, PCTCollapseAll,
  dxNavBarCollns, dxNavBarBase, dxNavBar;
type
  TfrmPctToday = class(TPCTSecureForm)
    NavBarImages: TImageList;
    ImageList1: TImageList;
    JvOpenDialog: TJvOpenDialog;
    JvCreateProcess: TJvCreateProcess;
    cxStyleRepository1: TcxStyleRepository;
    styComplete: TcxStyle;
    styOutstanding: TcxStyle;
    styInfo: TcxStyle;
    popRichEdits: TPopupMenu;
    mitmFormatText: TMenuItem;
    FontDialog1: TFontDialog;
    styNotReady: TcxStyle;
    cxStyle1: TcxStyle;
    cxSales: TcxStyle;
    cxMfg: TcxStyle;
    cxOS: TcxStyle;
    dsHelpdesk: TDataSource;
    styBold: TcxStyle;
    styOdd: TcxStyle;
    pmHelpdesk: TPopupMenu;
    dsUserMove: TDataSource;
    dsMobile: TDataSource;
    dsMTO: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    ITTimer: TTimer;
    cInfo: TJvComputerInfoEx;
    tmOutsideServices: TTimer;
    StopAllgmProcesses1: TMenuItem;
    dsAcctManager: TDataSource;
    dsOPDashboard: TDataSource;
    dsOperationPlanner: TDataSource;
    styBrentwood: TcxStyle;
    styPleasanton: TcxStyle;
    memLogs: TFDMemTable;
    memLogsLogName: TStringField;
    memLogsDateLastModified: TDateTimeField;
    updModulesLogFileAudit: TFDCommand;
    qryAcctManager: TFDQuery;
    qryMobile: TFDQuery;
    qryIsExecutive: TFDQuery;
    qryMaterialReceiving: TFDQuery;
    qryMaterialDelivery: TFDQuery;
    qryInstallStart: TFDQuery;
    qryInstallComplete: TFDQuery;
    qryProductSalesReps: TFDQuery;
    qryOPDashboard: TFDQuery;
    qryUserMove: TFDQuery;
    qryUserDepts: TFDQuery;
    qryHelpdesk: TFDQuery;
    qryMTO: TFDQuery;
    qrySaveConnection: TFDQuery;
    updInfoFormPCTToday: TFDCommand;
    datAnnouncements: TFDQuery;
    dsAnnouncements: TDataSource;
    qryProductionPeople: TFDQuery;
    qryProjectTasks: TFDQuery;
    dsProjectTasks: TDataSource;
    qryTimeExceptions: TFDQuery;
    dsTimeExceptions: TDataSource;
    qryProductionTaskSummary: TFDQuery;
    dsProductionTaskSummary: TDataSource;
    qryOrderProcess: TFDQuery;
    dsOrderProcess: TDataSource;
    qryProductionSalesSummary: TFDQuery;
    dsProductionSalesSummary: TDataSource;
    qryGetSalesInitial: TFDQuery;
    qryEvents: TFDQuery;
    qryHasNewHires: TFDQuery;
    qryIsManager: TFDQuery;
    qryPDSPhoneList: TFDQuery;
    frxPhoneLists: TfrxReport;
    frxDBPDSPhoneList: TfrxDBDataset;
    qryBrentWoodPhoneList: TFDQuery;
    frxDBBrentWoodPhoneList: TfrxDBDataset;
    qryPCTPhoneList: TFDQuery;
    frxPCTPhoneList: TfrxDBDataset;
    qryCompanyAnnouncements: TFDQuery;
    dsCompanyAnnouncements: TDataSource;
    qryFollowUpsPie: TFDQuery;
    dsFollowUpsPie: TDataSource;
    qryFollowUpTypesBar: TFDQuery;
    dsFollowUpTypesBar: TDataSource;
    qryPerformance: TFDQuery;
    qryAllowCustomSalesManagement: TFDQuery;
    qryPerformanceBySalesRep: TFDQuery;
    qryKPIs: TFDQuery;
    qryPerformanceLastYear: TFDQuery;
    qryAllowELT: TFDQuery;
    qryWeeks: TFDQuery;
    qryELTProductionSales: TFDQuery;
    dsELTProductionSales: TDataSource;
    pmELTProductionSales: TPopupMenu;
    EditNotes1: TMenuItem;
    qryELTCustomSales: TFDQuery;
    dsELTCustomSales: TDataSource;
    pmELTCustomSales: TPopupMenu;
    EditNotes2: TMenuItem;
    qryELTAccounting: TFDQuery;
    dsELTAccounting: TDataSource;
    pmELTAccounting: TPopupMenu;
    EditNotes3: TMenuItem;
    qryELTMFG: TFDQuery;
    dsELTMFG: TDataSource;
    pmELTMFG: TPopupMenu;
    EditNotes4: TMenuItem;
    qryELTIT: TFDQuery;
    dsELTIT: TDataSource;
    pmELTIT: TPopupMenu;
    EditNotes5: TMenuItem;
    qryELTOperations: TFDQuery;
    dsELTOperations: TDataSource;
    pmELTOperations: TPopupMenu;
    EditNotes6: TMenuItem;
    qryELTHR: TFDQuery;
    dsELTHR: TDataSource;
    pmELTHR: TPopupMenu;
    EditNotes7: TMenuItem;
    qryELTOutsideServices: TFDQuery;
    dsELTOutsideServices: TDataSource;
    pmELTOS: TPopupMenu;
    EditNotes8: TMenuItem;
    qrySiteConcerns: TFDQuery;
    dsSiteConcerns: TDataSource;
    qryErrors: TFDQuery;
    dsErrors: TDataSource;
    qryLegendColors: TFDQuery;
    qryPCOs: TFDQuery;
    dsPCOs: TDataSource;
    qryPSM: TFDQuery;
    dsPSM: TDataSource;
    qryPSMFollowUps: TFDQuery;
    dsPSMFollowUps: TDataSource;
    qryJobAudit: TFDQuery;
    dsJobAudit: TDataSource;
    qryAllowPSM: TFDQuery;
    qryTagURIT: TFDQuery;
    dsTagURIT: TDataSource;
    Expand1: TMenuItem;
    CollapseAll1: TMenuItem;
    pmTagURIT: TPopupMenu;
    MenuItem3: TMenuItem;
    MenuItem4: TMenuItem;
    N1: TMenuItem;
    RefreshData1: TMenuItem;
    N2: TMenuItem;
    RefreshData2: TMenuItem;
    pmMoves: TPopupMenu;
    RefreshData3: TMenuItem;
    pmMobile: TPopupMenu;
    MenuItem1: TMenuItem;
    pmMTO: TPopupMenu;
    MenuItem2: TMenuItem;
    pnlMain: TPanel;
    cxPageControl1: TcxPageControl;
    tsDashBoardIT: TcxTabSheet;
    pnlDashboardIT: TJvCaptionPanel;
    Splitter3: TSplitter;
    pnlLeft: TPanel;
    pnlHelpdesk: TJvCaptionPanel;
    grdHelpdesk: TcxGrid;
    tvHelpdesk: TcxGridDBTableView;
    tvHelpdeskID: TcxGridDBColumn;
    tvHelpdeskProject: TcxGridDBColumn;
    tvHelpdeskRequestedBy: TcxGridDBColumn;
    tvHelpdeskRequestedDate: TcxGridDBColumn;
    tvHelpdeskDescription: TcxGridDBColumn;
    tvHelpdeskIssueType: TcxGridDBColumn;
    tvHelpdeskRating: TcxGridDBColumn;
    tvHelpdeskAssignedTo: TcxGridDBColumn;
    tvHelpdeskAssignedDate: TcxGridDBColumn;
    tvHelpdeskDaysSinceRequest: TcxGridDBColumn;
    tvHelpdeskStage: TcxGridDBColumn;
    lvHelpdesk: TcxGridLevel;
    pnlProgramming: TJvCaptionPanel;
    grdProgram: TcxGrid;
    tvProgram: TcxGridDBTableView;
    tvProgramIT: TcxGridDBColumn;
    tvProgramID: TcxGridDBColumn;
    tvProgramStatus: TcxGridDBColumn;
    tvProgramProjectName: TcxGridDBColumn;
    tvProgramChange: TcxGridDBColumn;
    tvProgramDepartment: TcxGridDBColumn;
    tvProgramUserID: TcxGridDBColumn;
    tvProgramTagIn: TcxGridDBColumn;
    tvProgramTagOut: TcxGridDBColumn;
    tvProgramNotes: TcxGridDBColumn;
    tvProgramDocumentLink: TcxGridDBColumn;
    tvProgramPriorityID: TcxGridDBColumn;
    tvProgramPriority: TcxGridDBColumn;
    tvProgramKillBy: TcxGridDBColumn;
    tvProgramKillDate: TcxGridDBColumn;
    tvProgramTotalHoursWorked: TcxGridDBColumn;
    lvProgram: TcxGridLevel;
    pnlRight: TPanel;
    pnlMoves: TJvCaptionPanel;
    grdMoves: TcxGrid;
    tvMoves: TcxGridDBTableView;
    tvMovesID: TcxGridDBColumn;
    tvMovesRequestType: TcxGridDBColumn;
    tvMovesRequestedDT: TcxGridDBColumn;
    tvMovesTarget_DT: TcxGridDBColumn;
    tvMovesName: TcxGridDBColumn;
    tvMovesAssignedTo: TcxGridDBColumn;
    tvMovesSupervisor: TcxGridDBColumn;
    tvMovesDepartment: TcxGridDBColumn;
    tvMovesRequestedBy: TcxGridDBColumn;
    tvMovesTitle: TcxGridDBColumn;
    tvMovesMoveTo: TcxGridDBColumn;
    tvMovesMoveFrom: TcxGridDBColumn;
    tvMovesMoveDate: TcxGridDBColumn;
    tvMovesStage: TcxGridDBColumn;
    lvMoves: TcxGridLevel;
    pnlMobileRequest: TJvCaptionPanel;
    grdMobile: TcxGrid;
    tvMobile: TcxGridDBTableView;
    tvMobileID: TcxGridDBColumn;
    tvMobileReqDT: TcxGridDBColumn;
    tvMobileRequestedBy: TcxGridDBColumn;
    tvMobileRequest: TcxGridDBColumn;
    tvMobileDept: TcxGridDBColumn;
    tvMobileAdd_Device: TcxGridDBColumn;
    tvMobileClosedDT: TcxGridDBColumn;
    tvMobileReqStage: TcxGridDBColumn;
    lvMobile: TcxGridLevel;
    pnlITMTO: TJvCaptionPanel;
    grdMTO: TcxGrid;
    tvMTO: TcxGridDBTableView;
    tvMTOID: TcxGridDBColumn;
    tvMTOMTO_LoggedInBy: TcxGridDBColumn;
    tvMTOMTO_LoggedInDate: TcxGridDBColumn;
    tvMTOMTO_Stage: TcxGridDBColumn;
    tvMTOMTO_Checked_By: TcxGridDBColumn;
    tvMTOMTO_Checked_Date: TcxGridDBColumn;
    tvMTOMTO_Ordered_Date: TcxGridDBColumn;
    tvMTOMTO_Received_Date: TcxGridDBColumn;
    tvMTOMTO_Cancelled_Date: TcxGridDBColumn;
    tvMTOMTO_Notes: TcxGridDBColumn;
    lvMTO: TcxGridLevel;
    tsDashBoardDefault: TcxTabSheet;
    pnlPCTTodayHome: TJvCaptionPanel;
    Image1: TImage;
    btnHelpdeskRequest: TBitBtn;
    btnNewHiresDEF: TBitBtn;
    tsDashBoardCustomSales: TcxTabSheet;
    pnlDashboardSalesRep: TJvCaptionPanel;
    JvBtn_SaveEditedAnn: TJvTransparentButton;
    JvBtn_RestoreAnn: TJvTransparentButton;
    grdBidFollowups: TcxGrid;
    tvBidFollowups: TcxGridDBChartView;
    cxGridDBChartSeries1: TcxGridDBChartSeries;
    lvBidFollowups: TcxGridLevel;
    grdSalesFollowups: TcxGrid;
    lvSalesFollowups: TcxGridDBChartView;
    lvSalesFollowupsSeries1: TcxGridDBChartSeries;
    tvSalesFollowups: TcxGridLevel;
    lblDashboardSalesAnnouncements: TcxLabel;
    memDashboardSales: TcxDBRichEdit;
    btnCSRefreshData: TBitBtn;
    cxLabel1: TcxLabel;
    btnNewJob: TBitBtn;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    btnRequestDoorSample: TBitBtn;
    btnRequestForAction: TBitBtn;
    btnJobTimeline: TBitBtn;
    btnAddOn: TBitBtn;
    cxLabel3: TcxLabel;
    cxLabel2: TcxLabel;
    btnCSHelpdeskRequest: TBitBtn;
    cbSalesRepLookup: TcxComboBox;
    cxGrid2: TcxGrid;
    gvWorkorder: TcxGridDBTableView;
    gvWorkorderID: TcxGridDBColumn;
    gvWorkorderjobnum: TcxGridDBColumn;
    gvWorkorderpart: TcxGridDBColumn;
    gvWorkorderwonum: TcxGridDBColumn;
    gvWorkorderContractor: TcxGridDBColumn;
    gvWorkorderJob_Name: TcxGridDBColumn;
    gvWorkorderRequest_Turned_In: TcxGridDBColumn;
    gvWorkorderwocomments: TcxGridDBColumn;
    gvWorkorderwoapptdate: TcxGridDBColumn;
    gvWorkorderwoNextFollowupDate: TcxGridDBColumn;
    gvWorkorderwoLinktoPDF: TcxGridDBColumn;
    gvWorkorderwoLinktoRFA: TcxGridDBColumn;
    gvWorkorderStage: TcxGridDBColumn;
    gvWorkorderSort: TcxGridDBColumn;
    gvWorkorderwoClass: TcxGridDBColumn;
    cxGridLevel3: TcxGridLevel;
    gvSalesIssues: TcxGrid;
    gvSalesIssuesDBTableView1: TcxGridDBTableView;
    gvSalesIssuesDBTableView1ctJobID: TcxGridDBColumn;
    gvSalesIssuesDBTableView1JobNum: TcxGridDBColumn;
    gvSalesIssuesDBTableView1Part: TcxGridDBColumn;
    gvSalesIssuesDBTableView1Contractor: TcxGridDBColumn;
    gvSalesIssuesDBTableView1Job_Name: TcxGridDBColumn;
    gvSalesIssuesDBTableView1Total_SalesIssues: TcxGridDBColumn;
    gvSalesIssuesDBTableView1Pending_SalesIssues: TcxGridDBColumn;
    gvSalesIssuesDBTableView1SalesEngReview: TcxGridDBColumn;
    gvSalesIssuesLevel2: TcxGridLevel;
    grdAudit: TcxGrid;
    tvAudit: TcxGridDBTableView;
    tvAuditID: TcxGridDBColumn;
    tvAuditJobNum: TcxGridDBColumn;
    tvAuditPart: TcxGridDBColumn;
    tvAuditJob_Name: TcxGridDBColumn;
    tvAuditJob_Location: TcxGridDBColumn;
    tvAuditContractor: TcxGridDBColumn;
    tvAuditSales_Initial: TcxGridDBColumn;
    tvAuditJobFolderLink: TcxGridDBColumn;
    tvAuditStage: TcxGridDBColumn;
    tvAuditProductLine: TcxGridDBColumn;
    tvAuditDescription: TcxGridDBColumn;
    tvAuditSalesRep: TcxGridDBColumn;
    tvAuditScoredDate: TcxGridDBColumn;
    lvAudit: TcxGridLevel;
    cxGrid1: TcxGrid;
    gvCustomApps: TcxGridDBTableView;
    gvCustomAppsStage: TcxGridDBColumn;
    gvCustomAppsCAID: TcxGridDBColumn;
    gvCustomAppsJobNum: TcxGridDBColumn;
    gvCustomAppsPart: TcxGridDBColumn;
    gvCustomAppsJob_Name: TcxGridDBColumn;
    gvCustomAppsMainCatName: TcxGridDBColumn;
    gvCustomAppsSubCatName: TcxGridDBColumn;
    gvCustomAppsComments: TcxGridDBColumn;
    gvCustomAppsStatusBy: TcxGridDBColumn;
    gvCustomAppsStatusDate: TcxGridDBColumn;
    gvCustomAppsReturnedToSales: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    cxGrid4: TcxGrid;
    gvScorecard: TcxGridDBTableView;
    gvScorecardID: TcxGridDBColumn;
    gvScorecardJobID: TcxGridDBColumn;
    gvScorecardJobNum: TcxGridDBColumn;
    gvScorecardPart: TcxGridDBColumn;
    gvScorecardContractor: TcxGridDBColumn;
    gvScorecardJob_Name: TcxGridDBColumn;
    gvScorecardJob_Location: TcxGridDBColumn;
    gvScorecardPlanned_Install_Date: TcxGridDBColumn;
    gvScorecardMissing_Items: TcxGridDBColumn;
    gvScorecardCommitted_CabInstall: TcxGridDBColumn;
    gvScorecardPunch_Inst_CommitDate: TcxGridDBColumn;
    gvScorecardMissing_Comments: TcxGridDBColumn;
    gvScorecardCabInstall_Missing_Items: TcxGridDBColumn;
    gvScorecardCabInstall_Missing_Comments: TcxGridDBColumn;
    gvScorecardInstallScorecardDate: TcxGridDBColumn;
    gvScorecardCabInstall_Complete: TcxGridDBColumn;
    gvScorecardPunch_Inst_MissingReasons: TcxGridDBColumn;
    cxGridLevel4: TcxGridLevel;
    lblCurrentDeliveryDate: TcxLabel;
    edCurrentDeliveryDate: TcxDBDateEdit;
    btnRequestCustomFinish: TBitBtn;
    cxGrid6: TcxGrid;
    gvCustomFinishes: TcxGridDBTableView;
    gvCustomFinishesJobnum: TcxGridDBColumn;
    gvCustomFinishespart: TcxGridDBColumn;
    gvCustomFinishesJob_name: TcxGridDBColumn;
    gvCustomFinishesSubmittedDate: TcxGridDBColumn;
    gvCustomFinishesColor_Description: TcxGridDBColumn;
    gvCustomFinishesFinalized_Date: TcxGridDBColumn;
    gvCustomFinishesStage: TcxGridDBColumn;
    gvCustomFinishesPCT_CC_Num: TcxGridDBColumn;
    cxGrid6Level2: TcxGridLevel;
    cxLabel7: TcxLabel;
    btnNewHiresCS: TBitBtn;
    pnlPerformancebySalesRep: TJvCaptionPanel;
    Panel4: TPanel;
    cxLabel25: TcxLabel;
    cxLabel26: TcxLabel;
    pnlBidGoalAmountSalesRep: TPanel;
    pnlBidActualAmountSalesRep: TPanel;
    Panel7: TPanel;
    pnlSalesGoalAmountSalesRep: TPanel;
    pnlSalesActualAmountSalesRep: TPanel;
    Panel10: TPanel;
    pnlGFCAmountSalesRep: TPanel;
    Panel13: TPanel;
    pnlFinalizedGoalAmountSalesRep: TPanel;
    pnlFinalizedActualAmountSalesRep: TPanel;
    cxLabel24: TcxLabel;
    cbPerformanceBySalesRep: TcxComboBox;
    Panel5: TPanel;
    pnlBidGoalSalesRep: TPanel;
    pnlSalesGoalSalesRep: TPanel;
    pnlFinalizedGoalSalesRep: TPanel;
    btnKPI1: TBitBtn;
    tsDashBoardOutsideServices: TcxTabSheet;
    pnlDashboardOutsideServices: TJvCaptionPanel;
    btnRFA: TBitBtn;
    cxLabel6: TcxLabel;
    cxGrid5: TcxGrid;
    gvRFA: TcxGridDBTableView;
    gvRFAID: TcxGridDBColumn;
    gvRFAjobnum: TcxGridDBColumn;
    gvRFApart: TcxGridDBColumn;
    gvRFAwonum: TcxGridDBColumn;
    gvRFAContractor: TcxGridDBColumn;
    gvRFAJob_Name: TcxGridDBColumn;
    gvRFASales_Initial: TcxGridDBColumn;
    gvRFAwoRegion: TcxGridDBColumn;
    gvRFAwologgedin: TcxGridDBColumn;
    gvRFAwocomments: TcxGridDBColumn;
    gvRFAwoNextFollowupDate: TcxGridDBColumn;
    gvRFAwoLinktoRFA: TcxGridDBColumn;
    gvRFAwoLinktoPDF: TcxGridDBColumn;
    gvRFAStage: TcxGridDBColumn;
    gvRFASort: TcxGridDBColumn;
    gvRFAwoLastFollowDate: TcxGridDBColumn;
    gvRFAwoLastFollowBy: TcxGridDBColumn;
    gvRFADept: TcxGridDBColumn;
    cxGridLevel6: TcxGridLevel;
    btnRefresh: TBitBtn;
    btnOSHelpdeskRequest: TBitBtn;
    btnNewHiresOS: TBitBtn;
    tsDashBoardAccountManagers: TcxTabSheet;
    pnlAccountManager: TJvCaptionPanel;
    pnlAMTop: TPanel;
    Label8: TLabel;
    btnAMAddNewLead: TButton;
    btnAMNewBusiness: TButton;
    btnAMHelpdeskRequest: TBitBtn;
    btnAMRefresh: TBitBtn;
    cbAcctManager: TcxComboBox;
    btnNewHiresAM: TBitBtn;
    tsOperation: TcxTabSheet;
    pnlOperations: TJvCaptionPanel;
    pnlOPTop: TPanel;
    Label9: TLabel;
    cbOPUser: TcxComboBox;
    BitBtn2: TBitBtn;
    btnOPHelpdeskRequest: TButton;
    btnNewHiresOP: TBitBtn;
    JvCaptionPanel1: TJvCaptionPanel;
    lblOPFinalized: TcxDBLabel;
    JvCaptionPanel2: TJvCaptionPanel;
    lblPOOrderComplete: TcxDBLabel;
    JvCaptionPanel3: TJvCaptionPanel;
    lblMaterialReceived: TcxDBLabel;
    JvCaptionPanel4: TJvCaptionPanel;
    lblInstallStart: TcxDBLabel;
    JvCaptionPanel5: TJvCaptionPanel;
    lblOpenWO: TcxDBLabel;
    JvCaptionPanel6: TJvCaptionPanel;
    lblOpenMR: TcxDBLabel;
    cxLabel8: TcxLabel;
    cxLabel9: TcxLabel;
    JvCaptionPanel7: TJvCaptionPanel;
    lblLatePOOrders: TcxDBLabel;
    JvCaptionPanel8: TJvCaptionPanel;
    lblLateStart: TcxDBLabel;
    JvCaptionPanel9: TJvCaptionPanel;
    lblLateComplete: TcxDBLabel;
    tcOperationPlanner: TcxTabControl;
    pmvOperations: TDBPlannerMonthView;
    JvCaptionPanel13: TJvCaptionPanel;
    cxGrid3: TcxGrid;
    cxGridDBChartView1: TcxGridDBChartView;
    cxGridDBChartSeries2: TcxGridDBChartSeries;
    cxGridLevel1: TcxGridLevel;
    cxLabel14: TcxLabel;
    cxDBRichEdit1: TcxDBRichEdit;
    tsProductSales: TcxTabSheet;
    Panel2: TPanel;
    Label10: TLabel;
    cbProductSalesReps: TcxComboBox;
    btnProductSales: TBitBtn;
    Button1: TButton;
    btnNewHiresPD: TBitBtn;
    btnRFAPS: TBitBtn;
    pnlPies: TPanel;
    grdPSQualFollowUps: TcxGrid;
    cvPSQualFollowUps: TcxGridDBChartView;
    cxGridDBChartSeries3: TcxGridDBChartSeries;
    lvPSQualFollowUps: TcxGridLevel;
    grdPSBidFollowUps: TcxGrid;
    cvPSBidFollowUps: TcxGridDBChartView;
    cxGridDBChartSeries4: TcxGridDBChartSeries;
    lvPSBidFollowUps: TcxGridLevel;
    cxLabel15: TcxLabel;
    mProductSales: TcxDBRichEdit;
    grdPSSalesFollowUps: TcxGrid;
    cvPSSalesFollowUps: TcxGridDBChartView;
    cxGridDBChartSeries5: TcxGridDBChartSeries;
    lvPSSalesFollowUps: TcxGridLevel;
    grdBidsDue: TcxGrid;
    tvBidsDue: TcxGridDBTableView;
    tvBidsDueUniqueKey: TcxGridDBColumn;
    tvBidsDueJobID: TcxGridDBColumn;
    tvBidsDueProductLineID: TcxGridDBColumn;
    tvBidsDueContractorID: TcxGridDBColumn;
    tvBidsDueProductLine: TcxGridDBColumn;
    tvBidsDueJobNum: TcxGridDBColumn;
    tvBidsDuePart: TcxGridDBColumn;
    tvBidsDueContractor: TcxGridDBColumn;
    tvBidsDueJob_Name: TcxGridDBColumn;
    tvBidsDueJob_Location: TcxGridDBColumn;
    tvBidsDueCabSalesRep: TcxGridDBColumn;
    tvBidsDueProductSalesRep: TcxGridDBColumn;
    tvBidsDueBidDue_Date: TcxGridDBColumn;
    tvBidsDueCabinetJobStage: TcxGridDBColumn;
    tvBidsDueProductStage: TcxGridDBColumn;
    lvBidsDue: TcxGridLevel;
    cxLabel10: TcxLabel;
    cxLabel11: TcxLabel;
    grdIssues: TcxGrid;
    tvIssues: TcxGridDBTableView;
    tvIssuesUniqueKey: TcxGridDBColumn;
    tvIssuesJobID: TcxGridDBColumn;
    tvIssuesContractorID: TcxGridDBColumn;
    tvIssuesProductID: TcxGridDBColumn;
    tvIssuesProductLineID: TcxGridDBColumn;
    tvIssuesProductLine: TcxGridDBColumn;
    tvIssuesJobNum: TcxGridDBColumn;
    tvIssuesPart: TcxGridDBColumn;
    tvIssuesContractor: TcxGridDBColumn;
    tvIssuesJob_Name: TcxGridDBColumn;
    tvIssuesJob_Location: TcxGridDBColumn;
    tvIssuesCabSalesRep: TcxGridDBColumn;
    tvIssuesCabinetJobStage: TcxGridDBColumn;
    tvIssuesProductSalesRep: TcxGridDBColumn;
    tvIssuesProductStage: TcxGridDBColumn;
    tvIssuesTotalIssues: TcxGridDBColumn;
    tvIssuesPendingIssues: TcxGridDBColumn;
    lvIssues: TcxGridLevel;
    grdShowroom: TcxGrid;
    tvShowroom: TcxGridDBTableView;
    tvShowroomKeyField: TcxGridDBColumn;
    tvShowroomShowroomMeetingID: TcxGridDBColumn;
    tvShowroomShowroomTourID: TcxGridDBColumn;
    tvShowroomContractorID: TcxGridDBColumn;
    tvShowroomDesignerID: TcxGridDBColumn;
    tvShowroomArchitectID: TcxGridDBColumn;
    tvShowroomJobID: TcxGridDBColumn;
    tvShowroomAppointment_Start: TcxGridDBColumn;
    tvShowroomAppointment_Time: TcxGridDBColumn;
    tvShowroomDayOfWeek: TcxGridDBColumn;
    tvShowroomJobNum: TcxGridDBColumn;
    tvShowroomPart: TcxGridDBColumn;
    tvShowroomContractorName: TcxGridDBColumn;
    tvShowroomMeeting_Type: TcxGridDBColumn;
    tvShowroomJob_Name: TcxGridDBColumn;
    tvShowroomLocation: TcxGridDBColumn;
    tvShowroomArchitect: TcxGridDBColumn;
    tvShowroomDesigner: TcxGridDBColumn;
    tvShowroomJob_location: TcxGridDBColumn;
    tvShowroomScheduledBy: TcxGridDBColumn;
    tvShowroomMeetingorTour: TcxGridDBColumn;
    lvShowroom: TcxGridLevel;
    cxLabel12: TcxLabel;
    cxLabel13: TcxLabel;
    grdFinal: TcxGrid;
    tvFinal: TcxGridDBTableView;
    tvFinalJobID: TcxGridDBColumn;
    tvFinalContractorID: TcxGridDBColumn;
    tvFinalJobNum: TcxGridDBColumn;
    tvFinalPart: TcxGridDBColumn;
    tvFinalContractor: TcxGridDBColumn;
    tvFinalJob_Name: TcxGridDBColumn;
    tvFinalJob_Location: TcxGridDBColumn;
    tvFinalGreen_Folder_Completed: TcxGridDBColumn;
    lvFinal: TcxGridLevel;
    Panel3: TPanel;
    grdWeek: TcxGrid;
    ctvWeek: TcxGridDBChartView;
    ctvWeekDataGroup1: TcxGridDBChartDataGroup;
    ctvWeekSeries1: TcxGridDBChartSeries;
    lvWeek: TcxGridLevel;
    grdMonth: TcxGrid;
    ctvMonth: TcxGridDBChartView;
    ctvMonthDataGroup1: TcxGridDBChartDataGroup;
    ctvMonthSeries1: TcxGridDBChartSeries;
    lvMonth: TcxGridLevel;
    grdAudit2: TcxGrid;
    tvAudit2: TcxGridDBTableView;
    tvAudit2ID: TcxGridDBColumn;
    tvAudit2JobNum: TcxGridDBColumn;
    tvAudit2Part: TcxGridDBColumn;
    tvAudit2JobName: TcxGridDBColumn;
    tvAudit2JobLocation: TcxGridDBColumn;
    tvAudit2Contractor: TcxGridDBColumn;
    tvAudit2SalesInitial: TcxGridDBColumn;
    tvAudit2JobFolderLink: TcxGridDBColumn;
    tvAudit2Stage: TcxGridDBColumn;
    tvAudit2ProductLine: TcxGridDBColumn;
    tvAudit2Description: TcxGridDBColumn;
    tvAudit2SalesRep: TcxGridDBColumn;
    tvAudit2ScoredDate: TcxGridDBColumn;
    lvAudit2: TcxGridLevel;
    cxLabel16: TcxLabel;
    tsProductionSales: TcxTabSheet;
    JvCaptionPanel20: TJvCaptionPanel;
    Label11: TLabel;
    cbProductionPeople: TcxComboBox;
    pnlProjectTasks: TJvCaptionPanel;
    grdProjectTasks: TcxGrid;
    tvProjectTasks: TcxGridDBTableView;
    tvProjectTasksID: TcxGridDBColumn;
    tvProjectTasksJobNum: TcxGridDBColumn;
    tvProjectTasksPart: TcxGridDBColumn;
    tvProjectTasksContractor: TcxGridDBColumn;
    tvProjectTasksJob_Name: TcxGridDBColumn;
    tvProjectTasksTaskName: TcxGridDBColumn;
    tvProjectTasksNeeded_Date: TcxGridDBColumn;
    tvProjectTasksAssigned_Eng: TcxGridDBColumn;
    lvProjectTasks: TcxGridLevel;
    pnlTimeTracking: TJvCaptionPanel;
    grdTimeExceptions: TcxGrid;
    tvTimeExceptions: TcxGridDBTableView;
    tvTimeExceptionsID: TcxGridDBColumn;
    tvTimeExceptionsUserID: TcxGridDBColumn;
    tvTimeExceptionsDateOfTask: TcxGridDBColumn;
    tvTimeExceptionsScheduledHours: TcxGridDBColumn;
    tvTimeExceptionsTotalTimeOnTask: TcxGridDBColumn;
    tvTimeExceptionsTheDifference: TcxGridDBColumn;
    tvTimeExceptionsReason: TcxGridDBColumn;
    lvTimeExceptions: TcxGridLevel;
    JvCaptionPanel10: TJvCaptionPanel;
    cxDBLabel1: TcxDBLabel;
    JvCaptionPanel11: TJvCaptionPanel;
    cxDBLabel2: TcxDBLabel;
    JvCaptionPanel12: TJvCaptionPanel;
    JvCaptionPanel14: TJvCaptionPanel;
    edtShippedAmount: TcxDBCurrencyEdit;
    JvCaptionPanel15: TJvCaptionPanel;
    edtFinalizedAmount: TcxDBCurrencyEdit;
    JvCaptionPanel16: TJvCaptionPanel;
    edtGreenFolderAmount: TcxDBCurrencyEdit;
    JvCaptionPanel17: TJvCaptionPanel;
    edtSalesAmount: TcxDBCurrencyEdit;
    JvCaptionPanel18: TJvCaptionPanel;
    edtBidAmount: TcxDBCurrencyEdit;
    pnlOrdersToProcess: TJvCaptionPanel;
    grdOrderProcess: TcxGrid;
    tvOrderProcess: TcxGridDBTableView;
    tvOrderProcessJobID: TcxGridDBColumn;
    tvOrderProcessJobNum: TcxGridDBColumn;
    tvOrderProcessPart: TcxGridDBColumn;
    tvOrderProcesspd_pctPM: TcxGridDBColumn;
    tvOrderProcessProjectName: TcxGridDBColumn;
    tvOrderProcessLot_Num: TcxGridDBColumn;
    tvOrderProcessScheduled_For_Measure: TcxGridDBColumn;
    tvOrderProcesspd_POApproval: TcxGridDBColumn;
    tvOrderProcessFinalized_Sales_Amount: TcxGridDBColumn;
    tvOrderProcessFinalizedStage: TcxGridDBColumn;
    tvOrderProcessUserID: TcxGridDBColumn;
    lvOrderProcess: TcxGridLevel;
    btnPSRetry: TBitBtn;
    btnNewHiresPRS: TBitBtn;
    pnlSiteConcernsToSend: TJvCaptionPanel;
    grdSiteConcerns: TcxGrid;
    tvSiteConcerns: TcxGridDBTableView;
    tvSiteConcernsJobID: TcxGridDBColumn;
    tvSiteConcernsProjectName: TcxGridDBColumn;
    tvSiteConcernsJobNum: TcxGridDBColumn;
    tvSiteConcernsPart: TcxGridDBColumn;
    tvSiteConcernsJob_Name: TcxGridDBColumn;
    tvSiteConcernsFinal_Field_Measure: TcxGridDBColumn;
    tvSiteConcernspd_pctPM: TcxGridDBColumn;
    lvSiteConcerns: TcxGridLevel;
    pnlErrors: TJvCaptionPanel;
    grdErrors: TcxGrid;
    tvErrors: TcxGridDBTableView;
    tvErrorsErrorStage: TcxGridDBColumn;
    tvErrorsJobID: TcxGridDBColumn;
    tvErrorsJobNum: TcxGridDBColumn;
    tvErrorsPart: TcxGridDBColumn;
    tvErrorsErrorID: TcxGridDBColumn;
    tvErrorsWONum: TcxGridDBColumn;
    tvErrorsProjectName: TcxGridDBColumn;
    tvErrorsDescription: TcxGridDBColumn;
    tvErrorsErrorComments: TcxGridDBColumn;
    lvErrors: TcxGridLevel;
    JvCaptionPanel34: TJvCaptionPanel;
    grdPCOs: TcxGrid;
    tvPCOs: TcxGridDBTableView;
    tvPCOsID: TcxGridDBColumn;
    tvPCOsProjectName: TcxGridDBColumn;
    tvPCOsJobNum: TcxGridDBColumn;
    tvPCOsPart: TcxGridDBColumn;
    tvPCOsLot_Num: TcxGridDBColumn;
    tvPCOsSalesReleaseDate: TcxGridDBColumn;
    tvPCOspd_Release: TcxGridDBColumn;
    tvPCOspd_BuildSequence: TcxGridDBColumn;
    lvPCOs: TcxGridLevel;
    tsDashBoardCompany: TcxTabSheet;
    JvCaptionPanel19: TJvCaptionPanel;
    Image2: TImage;
    BitBtn1: TBitBtn;
    btnCompanyForms: TcxButton;
    btnSeatingChart: TcxButton;
    btnPhoneList: TcxButton;
    pcYear: TPlannerCalendarGroup;
    GroupBox1: TGroupBox;
    lbHolidays: TcxLabel;
    lbPayDay: TcxLabel;
    lbCompanyShutdown: TcxLabel;
    lbMFGShutdown: TcxLabel;
    btnNewHiresCI: TBitBtn;
    cxLabel21: TcxLabel;
    Panel6: TPanel;
    edtCompanyAnnouncements: TcxDBRichEdit;
    btnRequestForActionCI: TBitBtn;
    tsCustomSalesManagement: TcxTabSheet;
    JvCaptionPanel21: TJvCaptionPanel;
    JvCaptionPanel22: TJvCaptionPanel;
    dxChartControl1: TdxChartControl;
    dxChartControl1SimpleDiagram1: TdxChartSimpleDiagram;
    dxChartControl1SimpleSeries1: TdxChartSimpleSeries;
    JvCaptionPanel23: TJvCaptionPanel;
    cxLabel22: TcxLabel;
    cbFollowUpType: TcxComboBox;
    dxChartControl2: TdxChartControl;
    dxChartControl2XYDiagram1: TdxChartXYDiagram;
    dxChartControl2XYSeries1: TdxChartXYSeries;
    btnNewHiresCSM: TBitBtn;
    BitBtn4: TBitBtn;
    JvCaptionPanel24: TJvCaptionPanel;
    pnlPerformanceBid: TPanel;
    pnlBidAmount: TPanel;
    pnlBidLF: TPanel;
    pnlPerformanceSales: TPanel;
    pnlSalesAmount: TPanel;
    pnlSalesLF: TPanel;
    pnlPerformanceGFC: TPanel;
    pnlGFCAmount: TPanel;
    pnlGFCLF: TPanel;
    pnlPerformanceFinalized: TPanel;
    pnlFinalizedAmount: TPanel;
    pnlFinalizedLF: TPanel;
    cxLabel23: TcxLabel;
    cbPerformance: TcxComboBox;
    btnLastYear: TcxButton;
    pnlPerfomanceLastYear: TJvCaptionPanel;
    Panel8: TPanel;
    pnlBidAmountLY: TPanel;
    pnlBidLFLY: TPanel;
    Panel11: TPanel;
    pnlSalesAmountLY: TPanel;
    pnlSalesLFLY: TPanel;
    Panel15: TPanel;
    pnlGFCAmountLY: TPanel;
    pnlGFCLFLY: TPanel;
    Panel18: TPanel;
    pnlFinalizedAmountLY: TPanel;
    pnlFinalizedLFLY: TPanel;
    btnKPI2: TBitBtn;
    tsELT: TcxTabSheet;
    pnlELT2: TPanel;
    JvCaptionPanel28: TJvCaptionPanel;
    cxLabel37: TcxLabel;
    Panel24: TPanel;
    edtELTProductivity: TcxDBCurrencyEdit;
    cxLabel38: TcxLabel;
    Panel25: TPanel;
    edtELTPreviousProductivity: TcxDBCurrencyEdit;
    cxLabel39: TcxLabel;
    Panel26: TPanel;
    edtPreviousAverageLateHours: TcxDBCurrencyEdit;
    cxLabel40: TcxLabel;
    Panel27: TPanel;
    edtELTPreviousStorage: TcxDBCurrencyEdit;
    cxLabel41: TcxLabel;
    Panel28: TPanel;
    edtELTCurrentStorage: TcxDBCurrencyEdit;
    mELTMFGNotes: TcxDBRichEdit;
    cxLabel74: TcxLabel;
    Panel59: TPanel;
    edtCurrentAverageLateHours: TcxDBCurrencyEdit;
    JvCaptionPanel29: TJvCaptionPanel;
    cxLabel47: TcxLabel;
    Panel34: TPanel;
    edtELTQuarterProductivity: TcxDBCurrencyEdit;
    cxLabel48: TcxLabel;
    Panel35: TPanel;
    edtELTMonthProductivity: TcxDBCurrencyEdit;
    cxLabel49: TcxLabel;
    edtELTPastWeek: TcxDBCurrencyEdit;
    edtELTCurrentWeek: TcxDBCurrencyEdit;
    edtELTWeek2: TcxDBCurrencyEdit;
    edtELTWeek3: TcxDBCurrencyEdit;
    edtELTWeek4: TcxDBCurrencyEdit;
    edtELTWeek5: TcxDBCurrencyEdit;
    mELTOSNotes: TcxDBRichEdit;
    Panel41: TPanel;
    edtELTYearlyProductivity: TcxDBCurrencyEdit;
    cxLabel17: TcxLabel;
    cxDBLabel15: TcxDBLabel;
    cxDBLabel16: TcxDBLabel;
    cxDBLabel17: TcxDBLabel;
    cxDBLabel18: TcxDBLabel;
    cxDBLabel19: TcxDBLabel;
    cxDBLabel20: TcxDBLabel;
    JvCaptionPanel30: TJvCaptionPanel;
    cxLabel42: TcxLabel;
    Panel29: TPanel;
    edtELTPulledCount: TcxDBCurrencyEdit;
    cxLabel43: TcxLabel;
    Panel30: TPanel;
    edtELTAverageCloseTime: TcxDBCurrencyEdit;
    cxLabel44: TcxLabel;
    Panel31: TPanel;
    edtELTClosedCount: TcxDBCurrencyEdit;
    cxLabel45: TcxLabel;
    Panel32: TPanel;
    edtELTMaxCloseTime: TcxDBCurrencyEdit;
    mELTITNotes: TcxDBRichEdit;
    pnlELT1: TPanel;
    JvCaptionPanel25: TJvCaptionPanel;
    cxLabel29: TcxLabel;
    mELTCustomSalesNotes: TcxDBRichEdit;
    Panel9: TPanel;
    edtELTSalesAmount: TcxDBCurrencyEdit;
    Panel12: TPanel;
    edtELTSalesThisYear: TcxDBCurrencyEdit;
    Panel14: TPanel;
    edtELTSalesLastYear: TcxDBCurrencyEdit;
    cxLabel30: TcxLabel;
    Panel16: TPanel;
    cxLabel31: TcxLabel;
    Panel17: TPanel;
    cxLabel32: TcxLabel;
    cxLabel56: TcxLabel;
    Panel36: TPanel;
    cxLabel57: TcxLabel;
    Panel37: TPanel;
    cxLabel58: TcxLabel;
    Panel38: TPanel;
    edtELTFinalizedThisYear: TcxDBCurrencyEdit;
    Panel39: TPanel;
    edtELTFinalizedLastYear: TcxDBCurrencyEdit;
    cxLabel59: TcxLabel;
    Panel40: TPanel;
    edtELTFinalizedAmount: TcxDBCurrencyEdit;
    JvCaptionPanel26: TJvCaptionPanel;
    cxLabel28: TcxLabel;
    Panel19: TPanel;
    edtELTFinalizedSales: TcxDBCurrencyEdit;
    mELTProductionSalesNotes: TcxDBRichEdit;
    JvCaptionPanel27: TJvCaptionPanel;
    cxLabel33: TcxLabel;
    Panel20: TPanel;
    cxLabel34: TcxLabel;
    Panel21: TPanel;
    cxLabel35: TcxLabel;
    Panel22: TPanel;
    edtELTTotal: TcxDBCurrencyEdit;
    Panel23: TPanel;
    edtELTCollected: TcxDBCurrencyEdit;
    cxLabel36: TcxLabel;
    Panel33: TPanel;
    edtELTPayableAmount: TcxDBCurrencyEdit;
    mELTAccountingNotes: TcxDBRichEdit;
    pnlELT3: TPanel;
    JvCaptionPanel31: TJvCaptionPanel;
    mELTOperationsNotes: TcxDBRichEdit;
    JvCaptionPanel32: TJvCaptionPanel;
    JvCaptionPanel33: TJvCaptionPanel;
    cxLabel46: TcxLabel;
    Panel42: TPanel;
    edtELTEmployCount: TcxDBCurrencyEdit;
    mELTHRNotes: TcxDBRichEdit;
    pnlELT: TPanel;
    cxLabel27: TcxLabel;
    cbWeeks: TcxComboBox;
    tsProductionSalesManagement: TcxTabSheet;
    JvCaptionPanel35: TJvCaptionPanel;
    JvCaptionPanel36: TJvCaptionPanel;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    JvCaptionPanel37: TJvCaptionPanel;
    cxDBCurrencyEdit2: TcxDBCurrencyEdit;
    JvCaptionPanel38: TJvCaptionPanel;
    cxDBCurrencyEdit3: TcxDBCurrencyEdit;
    JvCaptionPanel39: TJvCaptionPanel;
    cxDBCurrencyEdit4: TcxDBCurrencyEdit;
    JvCaptionPanel40: TJvCaptionPanel;
    cxDBCurrencyEdit5: TcxDBCurrencyEdit;
    Panel43: TPanel;
    cxLabel18: TcxLabel;
    cxDBLabel3: TcxDBLabel;
    Panel44: TPanel;
    cxLabel19: TcxLabel;
    cxDBLabel4: TcxDBLabel;
    Panel45: TPanel;
    cxLabel20: TcxLabel;
    cxDBLabel5: TcxDBLabel;
    Panel46: TPanel;
    cxLabel60: TcxLabel;
    cxLabel61: TcxLabel;
    Panel47: TPanel;
    cxDBLabel6: TcxDBLabel;
    Panel48: TPanel;
    cxLabel62: TcxLabel;
    cxLabel63: TcxLabel;
    Panel49: TPanel;
    cxDBLabel7: TcxDBLabel;
    cxLabel64: TcxLabel;
    Panel50: TPanel;
    cxDBLabel8: TcxDBLabel;
    Panel51: TPanel;
    cxLabel65: TcxLabel;
    cxLabel66: TcxLabel;
    Panel52: TPanel;
    cxDBLabel9: TcxDBLabel;
    cxLabel67: TcxLabel;
    Panel53: TPanel;
    cxDBLabel10: TcxDBLabel;
    cxLabel68: TcxLabel;
    Panel54: TPanel;
    cxDBLabel11: TcxDBLabel;
    Panel55: TPanel;
    cxLabel69: TcxLabel;
    cxDBLabel12: TcxDBLabel;
    Panel56: TPanel;
    cxLabel70: TcxLabel;
    cxDBLabel13: TcxDBLabel;
    Panel57: TPanel;
    cxLabel71: TcxLabel;
    cxDBLabel14: TcxDBLabel;
    JvCaptionPanel41: TJvCaptionPanel;
    dxChartControl3: TdxChartControl;
    dxChartSimpleDiagram1: TdxChartSimpleDiagram;
    dxChartSimpleSeries1: TdxChartSimpleSeries;
    btnNewHiresPDM: TBitBtn;
    btnHelpdeskRequestPDm: TBitBtn;
    btnPSMRetry: TBitBtn;
    JvCaptionPanel42: TJvCaptionPanel;
    grdJobAudit: TcxGrid;
    tvJobAudit: TcxGridDBTableView;
    tvJobAuditJobID: TcxGridDBColumn;
    tvJobAuditJobNum: TcxGridDBColumn;
    tvJobAuditPart: TcxGridDBColumn;
    tvJobAuditBuilder: TcxGridDBColumn;
    tvJobAuditProjectName: TcxGridDBColumn;
    tvJobAuditFinalizedStage: TcxGridDBColumn;
    tvJobAuditMissing: TcxGridDBColumn;
    lvJobAudit: TcxGridLevel;
    ToolBar1: TToolBar;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    Panel58: TPanel;
    cxLabel72: TcxLabel;
    Panel60: TPanel;
    cxLabel73: TcxLabel;
    pmNavBar: TPopupMenu;
    ExpandAll1: TMenuItem;
    CollapseAll2: TMenuItem;
    pcNavBars: TcxPageControl;
    tsNewNavBar: TcxTabSheet;
    pnlSearchNavBar: TPanel;
    edtFindApp: TEdit;
    btnFindApp: TcxButton;
    dxNavBar1: TdxNavBar;
    nbgMarketing: TdxNavBarGroup;
    nbgSales: TdxNavBarGroup;
    nbgPDS: TdxNavBarGroup;
    nbgManufacturing: TdxNavBarGroup;
    nbgCompany: TdxNavBarGroup;
    nbgAccounting: TdxNavBarGroup;
    nbgReports: TdxNavBarGroup;
    nbgIT: TdxNavBarGroup;
    nbgAdmin: TdxNavBarGroup;
    nbgHR: TdxNavBarGroup;
    nbgOutsideServices: TdxNavBarGroup;
    nbgArchive: TdxNavBarGroup;
    nbMarketingManager: TdxNavBarItem;
    nbPermitLeads: TdxNavBarItem;
    nbCustomerSurveys: TdxNavBarItem;
    nbContactManager: TdxNavBarItem;
    nbImportPermits: TdxNavBarItem;
    nbLeads: TdxNavBarItem;
    nbProdSchedule: TdxNavBarItem;
    nbManagedSelector: TdxNavBarItem;
    nbCustomApplications: TdxNavBarItem;
    nbTaskTracking: TdxNavBarItem;
    nbSalesEngineering: TdxNavBarItem;
    nbOptionsPricing: TdxNavBarItem;
    nbProductCatalog: TdxNavBarItem;
    nbSalesIssues: TdxNavBarItem;
    nbProductLineSalesIssues: TdxNavBarItem;
    nbDeliverySchedule: TdxNavBarItem;
    nbSalesOpenTasks: TdxNavBarItem;
    nbCustomFinishesMaterials: TdxNavBarItem;
    nbSampleDoors: TdxNavBarItem;
    nbFrontDesk: TdxNavBarItem;
    nbHardwareProducts: TdxNavBarItem;
    nbAccountManager: TdxNavBarItem;
    nbApplianceInventory: TdxNavBarItem;
    nbApplianceProductCatalog: TdxNavBarItem;
    nbApplianceTracking: TdxNavBarItem;
    nbCarpetProducts: TdxNavBarItem;
    nbCounterFlooringTracking: TdxNavBarItem;
    nbCustomer: TdxNavBarItem;
    nbDesignServicesTracking: TdxNavBarItem;
    nbOperations: TdxNavBarItem;
    nbShowroomAppointments: TdxNavBarItem;
    nbSolidSurfaceProducts: TdxNavBarItem;
    nbShowroomLocations: TdxNavBarItem;
    nbTileProducts: TdxNavBarItem;
    nbVendors: TdxNavBarItem;
    nbWindowCoveringTracking: TdxNavBarItem;
    nbWoodProducts: TdxNavBarItem;
    nbManufacturingSchedule: TdxNavBarItem;
    nbMaintenance: TdxNavBarItem;
    nbMTOInventory: TdxNavBarItem;
    nbEmployeeSuggestions: TdxNavBarItem;
    nbShopErrors: TdxNavBarItem;
    nbProcessImprovement: TdxNavBarItem;
    nbUploadJobDocs: TdxNavBarItem;
    nbDocumentViewer: TdxNavBarItem;
    nbJobSearch: TdxNavBarItem;
    nbDocumentManager: TdxNavBarItem;
    nbWorkflows: TdxNavBarItem;
    nbSeatingChart: TdxNavBarItem;
    nbDiscApp: TdxNavBarItem;
    nbAccounting: TdxNavBarItem;
    nbACMaterialsToOrder: TdxNavBarItem;
    nbPrecisionMerchandizingInventory: TdxNavBarItem;
    nbPurchaseOrders: TdxNavBarItem;
    nbSalesTaxUploader: TdxNavBarItem;
    nbWorkInProcess: TdxNavBarItem;
    nbADSubscriptions: TdxNavBarItem;
    nbReportHub: TdxNavBarItem;
    nbExecutiveReportHub: TdxNavBarItem;
    nbHelpdesk: TdxNavBarItem;
    nbITAssets: TdxNavBarItem;
    nbITTasks: TdxNavBarItem;
    nbCityEditor: TdxNavBarItem;
    nbCalendar: TdxNavBarItem;
    nbProductLineAudit: TdxNavBarItem;
    nbPickFromLists: TdxNavBarItem;
    nbProductionJobDataEntry: TdxNavBarItem;
    nbCabinetContractChanges: TdxNavBarItem;
    nbFinalizedCabinetJobs: TdxNavBarItem;
    nbEmployees: TdxNavBarItem;
    nbCompanyEvents: TdxNavBarItem;
    nbPDSProcessImprovement: TdxNavBarItem;
    nbEdgeBandingItems: TdxNavBarItem;
    nbEmployeeTaskTracking: TdxNavBarItem;
    nbMfgMTO: TdxNavBarItem;
    nbMfgWorkInProcess: TdxNavBarItem;
    nbCustomerServices: TdxNavBarItem;
    nbOSDeliverySchedule: TdxNavBarItem;
    nbInstallSchedule: TdxNavBarItem;
    nbInstallersSchedule: TdxNavBarItem;
    nbScorecard: TdxNavBarItem;
    nbOSEmployees: TdxNavBarItem;
    nbInstallTaskTracking: TdxNavBarItem;
    nbTimeCards: TdxNavBarItem;
    nbExportOpenWOItems: TdxNavBarItem;
    nbImportScannedWOItems: TdxNavBarItem;
    nbImportExportOpenWOItems: TdxNavBarItem;
    nbPreWalk: TdxNavBarItem;
    nbMasterWorkorderGrid: TdxNavBarItem;
    nbCSTechnicianCalendar: TdxNavBarItem;
    nbManagerEmployees: TdxNavBarItem;
    nbCOMaterialsToOrder: TdxNavBarItem;
    nbBuilderBillingProfiles: TdxNavBarItem;
    nbCabinetPOs: TdxNavBarItem;
    nbCustomMaterialRequest: TdxNavBarItem;
    nbProducts: TdxNavBarItem;
    nbCounterFloorProductCatalog: TdxNavBarItem;
    nbJobDataEntry: TdxNavBarItem;
    nbOldPanel: TdxNavBarItem;
    nbCaldoorProfiles: TdxNavBarItem;
    nbPurchasingItems: TdxNavBarItem;
    tsOldNavBar: TcxTabSheet;
    jvXPBarContainer: TJvXPContainer;
    xpBarArchive: TJvXPBar;
    xpBarSales: TJvXPBar;
    xpBarTools: TJvXPBar;
    xpBarAccounting: TJvXPBar;
    xpBarMfg: TJvXPBar;
    xpBarOutsideServices: TJvXPBar;
    xpBarReports: TJvXPBar;
    xpBarCompany: TJvXPBar;
    xpBarAdmin: TJvXPBar;
    xpBarIT: TJvXPBar;
    xpBarMarketing: TJvXPBar;
    xpBarPDS: TJvXPBar;
    xpBarHR: TJvXPBar;
    ndTools: TdxNavBarGroup;
    nbChangePassword: TdxNavBarItem;
    procedure FormCreate(Sender: TObject);
    procedure ExecuteApp(sAppName, sPath: String);
    procedure barMyAppsItemsClick(Sender: TObject);
    procedure barMyToolsItemsClick(Sender: TObject);
    procedure hdrCompanyMemosMouseMove(Sender: TObject; Shift: TShiftState;
      X, Y: Integer);
    procedure hdrCompanyMemosClick(Sender: TObject);
    procedure mitmAboutClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure xpBarITToolsDocumentManagement(Sender: TObject);
    procedure xpBarJobsEngrProcessScheduleClick(Sender: TObject);
    procedure barMyToolsMyPreferencesClick(Sender: TObject);
    procedure xpBarToolsSupportCentralClick(Sender: TObject);
    procedure btnNextClick(Sender: TObject);
    procedure xpBarSalesItems5Click(Sender: TObject);
    procedure cbSalesRepLookupPropertiesCloseUp(Sender: TObject);
    procedure lvSalesFollowupsDiagramPieCustomDrawValue(
      Sender: TcxGridChartDiagram; ACanvas: TcxCanvas;
      AViewInfo: TcxGridChartDiagramValueViewInfo; var ADone: Boolean);
    procedure FormShow(Sender: TObject);
    procedure lvSalesFollowupsDiagramPieCustomDrawLegendItem(
      Sender: TcxGridChartDiagram; ACanvas: TcxCanvas;
      AViewInfo: TcxGridChartLegendItemViewInfo; var ADone: Boolean);
    procedure lvSalesFollowupsSeries1ValueClick(Sender: TcxGridChartView;
      ASeries: TcxGridChartSeries; AValueIndex: Integer; var AHandled: Boolean);
    procedure cxGridDBChartSeries1ValueClick(Sender: TcxGridChartView;
      ASeries: TcxGridChartSeries; AValueIndex: Integer; var AHandled: Boolean);
    procedure memDashboardSalesEditing(Sender: TObject; var CanEdit: Boolean);
    procedure mitmFormatTextClick(Sender: TObject);
    procedure JvBtn_SaveEditedAnnClick(Sender: TObject);
    procedure JvBtn_RestoreAnnClick(Sender: TObject);
    procedure memDashboardSalesKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure xpBarSalesItems4Click(Sender: TObject);
    procedure xpBarOutsideServicesItems3Click(Sender: TObject);
    procedure xpBarSalesItems6Click(Sender: TObject);
    procedure gvSalesIssuesDBTableView1DblClick(Sender: TObject);
    procedure gvSalesIssuesDBTableView1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvSalesIssuesDBTableView1ColumnHeaderClick(
      Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure gvSalesIssuesDBTableView1CustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure gvSalesIssuesDBTableView1EditKeyDown(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
      AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
    procedure gvSalesIssuesDBTableView1StylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure btnNewJobClick(Sender: TObject);
    procedure btnCSRefreshDataClick(Sender: TObject);
    procedure gvCustomAppsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvCustomAppsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvCustomAppsStatusReasonPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure gvWorkorderKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvWorkorderEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvWorkorderwoLinktoPDFGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure btnRequestDoorSampleClick(Sender: TObject);
    procedure btnRequestForActionClick(Sender: TObject);
    procedure gvDoorSamplesInt_DoorOrderedGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvWorkorderDblClick(Sender: TObject);
    procedure btnJobTimelineClick(Sender: TObject);
    procedure xpBarOutsideServicesItems5Click(Sender: TObject);
    procedure btnAddOnClick(Sender: TObject);
    procedure gvCustomAppsStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
    procedure gvScorecardKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvAuditEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvRFADblClick(Sender: TObject);
    procedure gvRFAKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvRFAEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvRFAStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
    procedure xpBarMarketingItems4Click(Sender: TObject);
    procedure edCurrentDeliveryDatePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure xpBarITItems0Click(Sender: TObject);
    procedure xpBarITItems1Click(Sender: TObject);
    procedure cxPageControl1Click(Sender: TObject);
    procedure xpBarAdminItems2Click(Sender: TObject);
    procedure xpBarMarketingItems0Click(Sender: TObject);
    procedure xpBarMarketingItems1Click(Sender: TObject);
    procedure xpBarMarketingItems2Click(Sender: TObject);
    procedure xpBarMarketingItems3Click(Sender: TObject);
    procedure xpBarSalesItems0Click(Sender: TObject);
    procedure xpBarSalesItems1Click(Sender: TObject);
    procedure xpBarSalesItems2Click(Sender: TObject);
    procedure xpBarSalesItems3Click(Sender: TObject);
    procedure xpBarSalesItems7Click(Sender: TObject);
    procedure xpBarOutsideServicesItems0Click(Sender: TObject);
    procedure xpBarOutsideServicesItems1Click(Sender: TObject);
    procedure xpBarOutsideServicesItems2Click(Sender: TObject);
    procedure xpBarAdminItems0Click(Sender: TObject);
    procedure xpBarReportsItems0Click(Sender: TObject);
    procedure btnRequestCustomFinishClick(Sender: TObject);
    procedure xpBarOutsideServicesItems6Click(Sender: TObject);
    procedure xpBarOutsideServicesItems4Click(Sender: TObject);
    procedure xpBarSalesItems11Click(Sender: TObject);
    procedure tvHelpdeskStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
    procedure tvMTOEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvMTODblClick(Sender: TObject);
    procedure ITTimerTimer(Sender: TObject);
    procedure xpBarAdminItems3Click(Sender: TObject);
    procedure tvAuditJobFolderLinkGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure xpBarAdminItems4Click(Sender: TObject);
    procedure gvCustomFinishesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvHelpdeskDblClick(Sender: TObject);
    procedure xpBarHRItems0Click(Sender: TObject);
    procedure xpBarOutsideServicesItems7Click(Sender: TObject);
    procedure xpBarOutsideServicesItems8Click(Sender: TObject);
    procedure xpBarITItems2Click(Sender: TObject);
    procedure tmOutsideServicesTimer(Sender: TObject);
    procedure StopAllgmProcesses1Click(Sender: TObject);
    procedure tvNewHireTargetDateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure btnAMAddNewLeadClick(Sender: TObject);
    procedure btnAMNewBusinessClick(Sender: TObject);
    procedure btnHelpdeskRequestClick(Sender: TObject);
    procedure xpBarReportsItems1Click(Sender: TObject);
    procedure tcOperationPlannerChange(Sender: TObject);
    procedure xpBarAdminItems5Click(Sender: TObject);
    procedure xpBarPDSItems7Click(Sender: TObject);
    procedure xpBarSalesItems10Click(Sender: TObject);
    procedure xpBarSalesItems8Click(Sender: TObject);
    procedure xpBarSalesItems12Click(Sender: TObject);
    procedure xpBarSalesItems9Click(Sender: TObject);
    procedure cbProductSalesRepsPropertiesChange(Sender: TObject);
    procedure tvBidsDueCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvBidsDueEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvBidsDueProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvBidsDueBidDue_DateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvShowroomLocationStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure btnProductSalesClick(Sender: TObject);
    procedure ctvWeekDiagramColumnCustomDrawValue(Sender: TcxGridChartDiagram;
      ACanvas: TcxCanvas; AViewInfo: TcxGridChartDiagramValueViewInfo;
      var ADone: Boolean);
    procedure ctvWeekDiagramColumnCustomDrawLegendItem(
      Sender: TcxGridChartDiagram; ACanvas: TcxCanvas;
      AViewInfo: TcxGridChartLegendItemViewInfo; var ADone: Boolean);
    procedure tvAudit2Editing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure xpBarPDSItems0Click(Sender: TObject);
    procedure xpBarPDSItems1Click(Sender: TObject);
    procedure xpBarPDSItems2Click(Sender: TObject);
    procedure xpBarPDSItems3Click(Sender: TObject);
    procedure tvAudit2JobFolderLinkGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure xpBarOutsideServicesItems9Click(Sender: TObject);
    procedure xpBarAdminItems6Click(Sender: TObject);
    procedure xpBarToolsItems3Click(Sender: TObject);
    procedure xpBarOutsideServicesItems10Click(Sender: TObject);
    procedure xpBarOutsideServicesItems11Click(Sender: TObject);
    procedure xpBarArchiveItems0Click(Sender: TObject);
    procedure xpBarArchiveItems1Click(Sender: TObject);
    procedure xpBarArchiveItems2Click(Sender: TObject);
    procedure xpBarHRItems1Click(Sender: TObject);
    procedure xpBarPDSItems4Click(Sender: TObject);
    procedure xpBarPDSItems5Click(Sender: TObject);
    procedure xpBarPDSItems6Click(Sender: TObject);
    procedure xpBarPDSItems8Click(Sender: TObject);
    procedure xpBarPDSItems9Click(Sender: TObject);
    procedure xpBarPDSItems10Click(Sender: TObject);
    procedure xpBarPDSItems11Click(Sender: TObject);
    procedure xpBarPDSItems12Click(Sender: TObject);
    procedure xpBarPDSItems13Click(Sender: TObject);
    procedure xpBarPDSItems14Click(Sender: TObject);
    procedure xpBarOutsideServicesItems12Click(Sender: TObject);
    procedure xpBarPDSItems15Click(Sender: TObject);
    procedure cbProductionPeoplePropertiesChange(Sender: TObject);
    procedure btnPSRetryClick(Sender: TObject);
    procedure tvProjectTasksDblClick(Sender: TObject);
    procedure tvTimeExceptionsDblClick(Sender: TObject);
    procedure xpBarSalesItems13Click(Sender: TObject);
    procedure xpBarPDSItems16Click(Sender: TObject);
    procedure xpBarSalesItems14Click(Sender: TObject);
    procedure xpBarAdminItems7Click(Sender: TObject);
    procedure xpBarArchiveItems3Click(Sender: TObject);
    procedure HTMLabel1Click(Sender: TObject);
    procedure btnCompanyFormsClick(Sender: TObject);
    procedure btnSeatingChartClick(Sender: TObject);
    procedure btnPhoneListClick(Sender: TObject);
    procedure btnNewHiresDEFClick(Sender: TObject);
    procedure xpBarSalesItems15Click(Sender: TObject);
    procedure cbFollowUpTypePropertiesChange(Sender: TObject);
    procedure cbPerformancePropertiesChange(Sender: TObject);
    procedure pnlPerformanceBidClick(Sender: TObject);
    procedure pnlPerformanceSalesClick(Sender: TObject);
    procedure pnlPerformanceGFCClick(Sender: TObject);
    procedure pnlPerformanceFinalizedClick(Sender: TObject);
    procedure dxChartControl1DblClick(Sender: TObject);
    procedure cbPerformanceBySalesRepPropertiesChange(Sender: TObject);
    procedure btnLastYearClick(Sender: TObject);
    procedure cbWeeksPropertiesChange(Sender: TObject);
    procedure EditNotes1Click(Sender: TObject);
    procedure EditNotes2Click(Sender: TObject);
    procedure EditNotes3Click(Sender: TObject);
    procedure EditNotes4Click(Sender: TObject);
    procedure EditNotes5Click(Sender: TObject);
    procedure EditNotes6Click(Sender: TObject);
    procedure EditNotes7Click(Sender: TObject);
    procedure EditNotes8Click(Sender: TObject);
    procedure Panel42Click(Sender: TObject);
    procedure Panel43Click(Sender: TObject);
    procedure Panel44Click(Sender: TObject);
    procedure cxDBLabel6Click(Sender: TObject);
    procedure cxDBLabel8Click(Sender: TObject);
    procedure cxDBLabel7Click(Sender: TObject);
    procedure cxDBLabel9Click(Sender: TObject);
    procedure cxDBLabel10Click(Sender: TObject);
    procedure cxDBLabel11Click(Sender: TObject);
    procedure Panel56Click(Sender: TObject);
    procedure Panel55Click(Sender: TObject);
    procedure Panel54Click(Sender: TObject);
    procedure dxChartControl3Click(Sender: TObject);
    procedure tvJobAuditCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvJobAuditEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnPSMRetryClick(Sender: TObject);
    procedure Expand1Click(Sender: TObject);
    procedure CollapseAll1Click(Sender: TObject);
    procedure MenuItem3Click(Sender: TObject);
    procedure MenuItem4Click(Sender: TObject);
    procedure RefreshData1Click(Sender: TObject);
    procedure RefreshData2Click(Sender: TObject);
    procedure RefreshData3Click(Sender: TObject);
    procedure MenuItem1Click(Sender: TObject);
    procedure MenuItem2Click(Sender: TObject);
    procedure xpBarSalesItems16Click(Sender: TObject);
    procedure xpBarOutsideServicesItems13Click(Sender: TObject);
    procedure btnRequestForActionCIClick(Sender: TObject);
    procedure xpBarCompanyItems0Click(Sender: TObject);
    procedure xpBarCompanyItems1Click(Sender: TObject);
    procedure xpBarCompanyItems2Click(Sender: TObject);
    procedure xpBarCompanyItems3Click(Sender: TObject);
    procedure xpBarCompanyItems4Click(Sender: TObject);
    procedure xpBarCompanyItems5Click(Sender: TObject);
    procedure xpBarCompanyItems6Click(Sender: TObject);
    procedure xpBarCompanyItems7Click(Sender: TObject);
    procedure xpBarCompanyItems8Click(Sender: TObject);
    procedure xpBarMfgItems0Click(Sender: TObject);
    procedure xpBarMfgItems1Click(Sender: TObject);
    procedure xpBarMfgItems4Click(Sender: TObject);
    procedure xpBarMfgItems5Click(Sender: TObject);
    procedure xpBarMfgItems6Click(Sender: TObject);
    procedure xpBarMfgItems7Click(Sender: TObject);
    procedure xpBarMfgItems3Click(Sender: TObject);
    procedure xpBarMfgItems2Click(Sender: TObject);
    procedure xpBarAccountingItems8Click(Sender: TObject);
    procedure xpBarMfgItems8Click(Sender: TObject);
    procedure btnKPI1Click(Sender: TObject);
    procedure btnKPI2Click(Sender: TObject);
    procedure xpBarCompanyItems9Click(Sender: TObject);
    procedure xpBarAccountingItems9Click(Sender: TObject);
    procedure edtFindAppKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure dxNavBar1LinkClick(Sender: TObject; ALink: TdxNavBarItemLink);
    procedure ExpandAll1Click(Sender: TObject);
    procedure CollapseAll2Click(Sender: TObject);
    procedure xpBarAccountingItems0Click(Sender: TObject);
    procedure xpBarAccountingItems1Click(Sender: TObject);
    procedure xpBarAccountingItems2Click(Sender: TObject);
    procedure xpBarAccountingItems3Click(Sender: TObject);
    procedure xpBarAccountingItems4Click(Sender: TObject);
    procedure xpBarAccountingItems5Click(Sender: TObject);
    procedure xpBarAccountingItems6Click(Sender: TObject);
    procedure xpBarAccountingItems7Click(Sender: TObject);
    procedure xpBarAdminItems1Click(Sender: TObject);
    procedure xpBarITItems3Click(Sender: TObject);
    procedure btnFindAppClick(Sender: TObject);
    procedure xpBarMfgItems9Click(Sender: TObject);
    procedure xpBarAccountingItems10Click(Sender: TObject);
    procedure xpBarToolsItems0Click(Sender: TObject);
    procedure nbChangePasswordClick(Sender: TObject);
  private
    { Private declarations }
    FYear, FWeekNumber: integer;
    procedure GELTatestAppVersion(sSentAppName: String);
    procedure ITDashBoard;
    procedure SalesDashBoard;
    procedure OutsideServicesDashBoard;
    procedure DefaultDashBoard;
    procedure AccountManagerDashBoard;
    procedure OperationsDashBoard;
    procedure ProductSalesDashBoard;
    procedure ProductionDashBoard;
    procedure CompanyDashBoard;
    procedure PSMDashBoard;
    procedure UpdateOperationsPlanner;
    procedure RefreshITData;
    procedure UpdateComputerInfo(const aUserID: string);
    procedure GotDictionary;
    function GetMACAddress: TStringList;
    function GETGPU: String;
    function IsExecutive(const aUserID: String): boolean;
    procedure LoadProductSalesReps;
    procedure GetProductSalesData(const aSalesRep: String);
    function GetSalesInitial(const aUserID: String): String;
    procedure LoadUserDashboards;
    procedure SetCurrentYear;
    procedure GetEvents;
    procedure HasNewHire(const aUserID:String);
    procedure CustomSalesManagementDashBoard;
    function AllowCustomSalesManagement(const aUserID:String): boolean;
    procedure GetSalesRepPerformance;
    function AllowELT(const aUserID:String): boolean;
    procedure GetELTProductionSales(const aYear,aWeekNumber: integer);
    procedure GetELTCustomSales(const aYear,aWeekNumber: integer);
    procedure GetELTAccounting(const aYear,aWeekNumber: integer);
    procedure GetELTMFG(const aYear,aWeekNumber: integer);
    procedure GetELTIT(const aYear,aWeekNumber: integer);
    procedure GetELTOperations(const aYear,aWeekNumber: integer);
    procedure GetELTHR(const aYear,aWeekNumber: integer);
    procedure GetELTOutsideServices(const aYear,aWeekNumber: integer);
    procedure EditELTNotes(const aYear, aWeekNumber, aELTID: integer);
    procedure GetLegendColors;
    function AllowPSM(const aUSerID:String): boolean;
    procedure SelectNavBarItemByCaption(ANavBar: TdxNavBar; const SearchText: string);
    procedure CollapseNavBar;
    procedure ExpandNavBar;
    function GetLayoutRadioButtonTag(Sender: TObject): Integer;
  public
    { Public declarations }
    sSelectedDashboardUser: String;
    sAction, sWOID, sWoNum, sJobNum, sPart : String;
    function VarNullToString(varValue: Variant):String;
    procedure ListLogFiles(const aFolder: String);
    procedure ExtractLogInfo(const aFilename: String);
  end;

var
  frmPctToday: TfrmPctToday;
  iIconIndex: Integer;
  LOCAL_APP_FOLDER:   String;
  SHARED_APP_FOLDER:  String;
  SHARED_ROOT_FOLDER: String;

implementation

uses
  uAppLog, udmPctToday, ufrmProgress, ufrmAbout, udmGASBinder, ufrmSplashScreen,
  ufrmLogin, uAssocExec, ufrmRequestForAction, ufrmPCTTodayWOform, ufrmJobTimeline,
  udmSalesDashBoard, ufrmSalesIssuesForm, ufrmDoorSampleForm, ufrmJobNumRequest,
  ufrmPolicyChangeLog, ufrmJobSelect, ufrmPossibleJobDups, ufrmBusinessSearch,
  ufrmJobSearch, ufrmTimeTracker, ufrmHelpDeskDEF, ufrmJobAddOn, ufrmNewEmployeeRequest,
  ufrmLateJobFollowUps, ufrmEditELTInfo, ufrmCurrentMonthRework, ufrmCurrentSalesBacklog,
  ufrmLateChangeJobs, ufrmMasterFileSetup, ufrmSelectorsToFinalize, ufrmPOsToCollect,
  ufrmFieldMeasureToReview, ufrmOrdersToProcess, ufrmJobswithOpenSalesIssues,
  ufrmConstructionHoldJobs, ufrmIgnoreSelectionHold, ufrmSelectionHold, ufrmLateJobFollowUpsPSM,
  ufrmCustomColorRequest, ufrmCustomFinishRequest, uAppRegistry;

{$R *.dfm}

type
  tStatusRE = record
    CanEdit : boolean;
    Edited  : boolean;
  end;
//
var
  StatusRE : tStatusRE;

procedure TfrmPctToday.FormCreate(Sender: TObject);
begin
  Self.FormRev := '6.4k';
  inherited;
  TdxVisualRefinements.Reset;
  // set app server var
  LOCAL_APP_FOLDER   := '.\modules\';
  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';

  sSelectedDashboardUser := dmPctToday.GetUsersSalesInitials; // default sales_initials

//  btnRequests.Visible := dmPctToday.IsProduction(gasBinder.UserID);
  btnRequestForAction.Visible := True;

//  cxPageControl1.ActivePage := tsDashBoardDefault;
  GetLegendColors;
  cxPageControl1.ActivePage := tsDashBoardCompany;

  // get data for user combobox
  cbSalesRepLookup.Properties.Items.Clear;
  dmSalesDashBoard.qrySalesReps.sql.clear;
  dmSalesDashBoard.qrySalesReps.sql.Add('SELECT SalesRep from SalesReps where Active=1 Order By SalesRep');
  dmSalesDashBoard.qrySalesReps.Open;
  while not dmSalesDashBoard.qrySalesReps.eof do
  begin
    cbSalesRepLookup.Properties.Items.Add(dmSalesDashBoard.qrySalesReps.FieldValues['SalesRep']);
    dmSalesDashBoard.qrySalesReps.Next;
  end;
  dmSalesDashBoard.qrySalesReps.Close;

  cbSalesRepLookup.ItemIndex := cbSalesRepLookup.Properties.Items.IndexOf(sSelectedDashboardUser);

  GotDictionary;
end;

procedure ResetREStatus ( NowEdited : boolean );
begin
  if StatusRE.CanEdit then
  begin
    StatusRE.Edited := NowEdited;
    frmPCTToday.JvBtn_SaveEditedAnn.Visible := StatusRE.Edited;
    frmPCTToday.JvBtn_RestoreAnn.Visible := StatusRE.Edited;
  end;
end;

procedure RefreshAnnouncement;  { refill the Announcement RE from the database }
begin
  frmPctToday.memDashboardSales.DataBinding.DataSource.DataSet.Close;
  frmPctToday.memDashboardSales.DataBinding.DataSource.DataSet.Open;
  frmPctToday.memDashboardSales.DataBinding.DataSource.DataSet.Refresh;
  frmPctToday.memDashboardSales.DataBinding.DataSource.DataSet.Edit;
  ResetREStatus(false);
end;

procedure UpdateAnnouncement;   { save the edited Announcement to the database }
begin
  frmPctToday.memDashboardSales.DataBinding.DataSource.DataSet.Post;
  frmPctToday.memDashboardSales.DataBinding.DataSource.DataSet.Edit;
  ResetREStatus(false);
  frmPctToday.edCurrentDeliveryDate.Visible := True;
  frmPctToday.lblCurrentDeliveryDate.Visible := True;
end;

procedure TfrmPctToday.FormShow(Sender: TObject);
var
  iItemNo: Integer;
  S : string;
begin
  inherited;

  UpdateComputerInfo(pctUser.UserID);

  if ContainsText('DavidT,Mitchell,MichaelT,Paul,JakeS,TravisN,HelenE',pctUser.UserID) then cxPageControl1.HideTabs := False;

  pcNavBars.HideTabs := True;
  pcNavBars.ActivePageIndex := 1;
  pcNavBars.ActivePage := tsOldNavBar;

  tsDashBoardIT.TabVisible := False;
  tsDashBoardDefault.TabVisible := False;
  tsDashBoardCustomSales.TabVisible := False;
  tsDashBoardOutsideServices.TabVisible := False;
  tsDashBoardAccountManagers.TabVisible := False;
  tsOperation.TabVisible := False;
  tsProductSales.TabVisible := False;
  tsProductionSales.TabVisible := False;
  tsDashBoardCompany.TabVisible := False;
  tsCustomSalesManagement.TabVisible := False;
  tsELT.TabVisible := False;
  tsProductionSalesManagement.TabVisible := False;

  xpBarAccounting.Visible := dmPctToday.ShowAccounting;
  xpBarAdmin.Visible := dmPctToday.ShowAdmin;
  xpBarPDS.Visible := dmPctToday.ShowPDS;
  xpBarIT.Visible := dmPctToday.ShowIT;
  xpBarHR.Visible := dmPctToday.ShowHR;
  xpBarArchive.Visible := dmPctToday.ShowArchive;

  nbgAccounting.Visible := dmPctToday.ShowAccounting;
  nbgAdmin.Visible := dmPctToday.ShowAdmin;
  nbgPDS.Visible := dmPctToday.ShowPDS;
  nbgIT.Visible := dmPctToday.ShowIT;
  nbgHR.Visible := dmPctToday.ShowHR;
  nbgArchive.Visible := dmPctToday.ShowArchive;

  xpBarReports.Items[1].Visible := IsExecutive(pctUser.UserID);
  nbExecutiveReportHub.Visible := IsExecutive(pctUser.UserID);

  LoadUserDashboards;

  HasNewHire(gasBinder.UserID);

  if (gasBinder.UserID = 'JakeC') or
      (gasBinder.UserID = 'AMcNeil') or
       (gasBinder.UserID = 'JakeS') then
  begin
    memDashboardSales.Properties.ReadOnly := False;
    memDashboardSales.Enabled := True;
    JvBtn_SaveEditedAnn.Enabled := True;
    JvBtn_SaveEditedAnn.Visible := True;
    JvBtn_RestoreAnn.Enabled := True;
    JvBtn_RestoreAnn.Visible := True;
  end;


  if (gasBinder.UserID = 'DavidT') then
  //  // load IT's tools
//  if pctUser.DeptID = 5 then
  begin

    iItemNo := xpBarTools.Items.Count;  // tools items begin with 0-change pswrd, 1-MyPreferences, 2-SupportCentral
    with xpbarTools do
    begin
      Caption := 'IT ' + Caption;
      // Gasbinder ADMIN
      Items.Add;
      Items[iItemNo].Caption := 'gasBinder Admin';
      Items[iItemNo].Name := SHARED_APP_FOLDER + '\gasBinderAdmin.exe';
      Items[iItemNo].Hint := 'gasBinder Admin Application';
      Items[iItemNo].OnClick := barMyToolsItemsClick;
      Items[iItemNo].ImageIndex := 0;
      Items[iItemNo].Enabled:= True;  //not ready for prime time yet
      ShowHint := True;
      Inc(iItemNo);

      // Gasbinder Remote Control 4
      Items.Add;
      Items[iItemNo].Caption := 'gasBinder Remote Control';
      Items[iItemNo].Name := SHARED_APP_FOLDER + '\gasBinderRC.exe';
      Items[iItemNo].Hint := 'gasBinder Remote Control Application';
      Items[iItemNo].OnClick := barMyToolsItemsClick;
      Items[iItemNo].ImageIndex := 48;
      Items[iItemNo].Enabled:= True;  //not ready for prime time yet
      ShowHint := True;
      Inc(iItemNo);

      // Global Update Manager Application
      Items.Add;
      Items[iItemNo].Caption := 'Global Update Manager Admin';
      Items[iItemNo].Name := SHARED_APP_FOLDER + '\gasGUMAdmin.exe';
      Items[iItemNo].Hint := 'gasBinder Global Update Manager';
      Items[iItemNo].OnClick := barMyToolsItemsClick;
      Items[iItemNo].ImageIndex :=103;
      Items[iItemNo].Enabled := True;
      ShowHint := True;
      Inc(iItemNo);

      // Document Management Application
      Items.Add;
      Items[iItemNo].Caption := 'Document Management';
      Items[iItemNo].Name := LOCAL_APP_FOLDER + 'gmDocManagement.exe';
      Items[iItemNo].Hint := 'PCT Document Management Console';
      Items[iItemNo].OnClick := xpBarITToolsDocumentManagement;
      Items[iItemNo].ImageIndex :=59;
      Items[iItemNo].Enabled := True;
      ShowHint := True;
      Inc(iItemNo);
    end;
  end;

  if (gasbinder.UserID = 'JakeC') or (gasbinder.UserID = 'AMcNeil') or (gasbinder.UserID = 'Mitchell') then
  begin
    edCurrentDeliveryDate.Visible := True;
    lblCurrentDeliveryDate.Visible := True;
  end
  else
  begin
    edCurrentDeliveryDate.Visible := False;
    lblCurrentDeliveryDate.Visible := False;
  end;

  // load Home Page

  tsProductionSalesManagement.TabVisible := AllowPSM(gasbinder.UserID);

  SetCurrentYear;
  GetEvents;

  dxNavBar1.OptionsView.HamburgerMenu.NavigationPaneMode :=
    TdxNavBarHamburgerMenuNavigationPaneMode(GetLayoutRadioButtonTag(Sender));
  CollapseNavBar;
end;

//-----------------------------------------------------------------------------
// Load dept/user's dashboards
//-----------------------------------------------------------------------------
procedure TfrmPctToday.LoadUserDashboards;
begin
//  Applog.Msg := '  Enter LoadUserDashboards';
  // if user is in sales department and sales associate group
  // then load sales dashboard.

//  tsDashBoardCompany.TabVisible := True;



  {$region 'IT Dashboard'}
  if ContainsText('DavidT,Mitchell,DonH,Norm,JakeS,KyleT,MichaelB',pctUser.UserID) then
  begin
//    Applog.Msg := '    Loading IT Dashboard';
    cxPageControl1.ActivePage := tsDashBoardIT;
    tsDashBoardIT.TabVisible := True;
    tsDashBoardCustomSales.TabVisible := True;
    tsDashBoardOutsideServices.TabVisible := True;
    tsDashBoardAccountManagers.TabVisible := True;
    tsProductSales.TabVisible := True;
    tsProductionSales.TabVisible := True;
    tsDashBoardDefault.TabVisible := True;
    tsDashBoardCompany.TabVisible := True;

    tvProgram.DataController.Filter.BeginUpdate;
    try
      tvProgram.DataController.Filter.Root.Clear;
      tvProgram.DataController.Filter.Root.AddItem(tvProgramStatus, foNotEqual, 'Released','Released');
      tvProgram.DataController.Filter.Root.AddItem(tvProgramStatus, foNotEqual, 'Killed','Killed');
    finally
      tvProgram.DataController.Filter.Active := True;
      tvProgram.DataController.Filter.EndUpdate;
    end;


    ITDashBoard;
  end
  else
  {$endregion}

  {$region 'Custom/Product/Company UserID = HelenE'}
  if (pctUser.UserID = 'HelenE') then
  begin
//    Applog.Msg := '    Loading Sales Dashboard';
    tsDashBoardCustomSales.TabVisible := True;
    SalesDashBoard;

//    Applog.Msg := '    Loading Product Sales Dashboard';
    tsProductSales.TabVisible := True;
    ProductSalesDashBoard;

    tsDashBoardCompany.TabVisible := True;
    CompanyDashBoard;

    cxPageControl1.ActivePage := tsProductSales;
  end
  else
  {$endregion}

  {$region 'Sales Dashboard DeptID = 1'}
  if ((pctUser.DeptID = 1) and not(pctUser.IsAccountManager) and not(pctUser.IsProductSales) and not(pctUser.IsProductionSales)) then
  begin
//    Applog.Msg := '    Loading Sales Dashboard';
    cxPageControl1.ActivePage := tsDashBoardCustomSales;
    tsDashBoardCustomSales.TabVisible := True;
    SalesDashBoard;
  end
  else
  {$endregion}

  {$region 'Outside Services Dashboard Dept = 3'}
  if (pctUser.DeptID = 3) then
  begin
//    Applog.Msg := '    Loading Outside Services Dashboard';
    cxPageControl1.ActivePage := tsDashBoardOutsideServices;
    tsDashBoardOutsideServices.TabVisible := True;
    OutsideServicesDashBoard;
  end
  else
  {$endregion}

  {$region 'Account Manager Dashboard'}
  if (pctUser.DeptID = 1) and (pctUser.IsAccountManager) then
  begin
//    Applog.Msg := '    Loading Account Manager Dashboard';
    cxPageControl1.ActivePage := tsDashBoardAccountManagers;
    tsDashBoardAccountManagers.TabVisible := True;
    AccountManagerDashBoard;
  end
  else
  {$endregion}

  {$region 'Product Sales Dashboard'}
  if (pctUser.IsProductSales) then
  begin
//    Applog.Msg := '    Loading Product Sales Dashboard';
    cxPageControl1.ActivePage := tsProductSales;
    tsProductSales.TabVisible := True;
    ProductSalesDashBoard;
  end
  else
  {$endregion}

  {$region 'Production Sales Dashboard'}
  if (pctUser.IsProductionSales) then
  begin
//    Applog.Msg := '    Loading Production Sales Dashboard';
    cxPageControl1.ActivePage := tsProductionSales;
    tsProductionSales.TabVisible := True;
    sSelectedDashboardUser := 'PD';
    ProductionDashBoard;
  end
  else
  {$endregion}

  {$region 'Default pctToday Dashboard'}
  begin
    cxPageControl1.ActivePage := tsDashBoardCompany;
    tsDashBoardCompany.TabVisible := True;
  end;
  {$endregion}

  {$region 'Company Dashboard'}
  begin
//    Applog.Msg := '    Loading Company Dashboard';
    tsDashBoardCompany.TabVisible := True;
    CompanyDashBoard;
  end;
  {$endregion}

  {$region 'Custom Sales Management Dashboard'}
  if (AllowCustomSalesManagement(gasBinder.UserID)) then
  begin
//    Applog.Msg := '    Loading Custom Sales Management Dashboard';
    tsCustomSalesManagement.TabVisible := True;
  end;
  {$endregion}

  {$region 'ELT Dashboard'}
  if (AllowELT(gasBinder.UserID)) then
  begin
//    Applog.Msg := '    Loading Custom Sales Management Dashboard';
    tsELT.TabVisible := True;
  end;
  {$endregion}


  Application.ProcessMessages;
end;
// end procedure LoadUserDashboards

procedure TfrmPctToday.btnJobTimelineClick(Sender: TObject);
var
  frmJobTimeline: TfrmJobTimeline;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmJobTimeline := TfrmJobTimeline.Create(Self);
  try
    frmJobTimeline.SalesRep := self.sSelectedDashboardUser;
    frmJobTimeline.ShowModal;
  finally
    frmJobTimeline.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.btnLastYearClick(Sender: TObject);
begin
  inherited;

  qryPerformanceLastYear.Close;
  qryPerformanceLastYear.ParamByName('DateRange').AsString := cbPerformance.Text;
  qryPerformanceLastYear.Open();
  qryPerformanceLastYear.First;
  if qryPerformanceLastYear.RecordCount > 0 then
  begin
    if qryPerformanceLastYear.FieldByName('Performance').AsString = 'Bid' then
    begin
      pnlBidAmountLY.Caption := qryPerformanceLastYear.FieldByName('Amount').AsString;
      pnlBidLFLY.Caption := qryPerformanceLastYear.FieldByName('LF').AsString;
    end;
    qryPerformanceLastYear.Next;
    if qryPerformanceLastYear.Eof then exit;
    if qryPerformanceLastYear.FieldByName('Performance').AsString = 'Sales' then
    begin
      pnlSalesAmountLY.Caption := qryPerformanceLastYear.FieldByName('Amount').AsString;
      pnlSalesLFLY.Caption := qryPerformanceLastYear.FieldByName('LF').AsString;
    end;
    qryPerformanceLastYear.Next;
    if qryPerformanceLastYear.Eof then exit;
    if qryPerformanceLastYear.FieldByName('Performance').AsString = 'GFC' then
    begin
      pnlGFCAmountLY.Caption := qryPerformanceLastYear.FieldByName('Amount').AsString;
      pnlGFCLFLY.Caption := qryPerformanceLastYear.FieldByName('LF').AsString;
    end;
    qryPerformanceLastYear.Next;
    if qryPerformanceLastYear.Eof then exit;
    if qryPerformanceLastYear.FieldByName('Performance').AsString = 'Finalized' then
    begin
      pnlFinalizedAmountLY.Caption := qryPerformanceLastYear.FieldByName('Amount').AsString;
      pnlFinalizedLFLY.Caption := qryPerformanceLastYear.FieldByName('LF').AsString;
    end;
    qryPerformanceLastYear.Close;
  end;

  if btnLastYear.Tag = 0 then
  begin
    pnlPerfomanceLastYear.Visible := True;
    if btnLastYear.Tag = 0 then
    begin
      btnLastYear.Caption := '<< Last Year';
      btnLastYear.Tag := 1;
    end;
  end
  else
  if btnLastYear.Tag = 1 then
  begin
    pnlPerfomanceLastYear.Visible := False;
    if btnLastYear.Tag = 1 then
    begin
      btnLastYear.Caption := 'Last Year >>';
      btnLastYear.Tag := 0;
    end;
  end
end;

// load appts
procedure TfrmPctToday.btnHelpdeskRequestClick(Sender: TObject);
begin
  inherited;
  screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmHelpDeskRequest.exe'  + ' Key=pctToday'
       + ' SecLvl='+ IntToStr(pctUser.SecLvl)
       + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

// get jprevious icon image
procedure TfrmPctToday.btnPhoneListClick(Sender: TObject);
begin
  inherited;
  qryPCTPhoneList.Close;
  qryPCTPhoneList.Open;

  qryPDSPhoneList.Close;
  qryPDSPhoneList.Open;

  qryBrentWoodPhoneList.Close;
  qryBrentWoodPhoneList.Open();

  if frxPhoneLists.PrepareReport then frxPhoneLists.ShowPreparedReport;

  qryPDSPhoneList.Close;
  qryBrentWoodPhoneList.Close;
end;

procedure TfrmPctToday.btnProductSalesClick(Sender: TObject);
begin
  inherited;
  GetProductSalesData(cbProductSalesReps.Text)
end;

procedure TfrmPctToday.btnPSRetryClick(Sender: TObject);
begin
  inherited;
  ProductionDashBoard;
end;

// get next icon image
procedure TfrmPctToday.btnNextClick(Sender: TObject);
begin
  inherited;
end;

// salesrep dashboard rep lookup combo box
procedure TfrmPctToday.cbFollowUpTypePropertiesChange(Sender: TObject);
begin
  inherited;
  qryFollowUpTypesBar.Close;
  qryFollowUpTypesBar.ParamByName('DateRange').AsString := cbFollowUpType.Text;
  qryFollowUpTypesBar.Open();
end;

procedure TfrmPctToday.cbPerformanceBySalesRepPropertiesChange(Sender: TObject);
begin
  inherited;
  GetSalesRepPerformance;
end;

procedure TfrmPctToday.cbPerformancePropertiesChange(Sender: TObject);
begin
  inherited;
  qryPerformance.Close;
  qryPerformance.ParamByName('DateRange').AsString := cbPerformance.Text;
  qryPerformance.Open();
  qryPerformance.First;
  if qryPerformance.RecordCount > 0 then
  begin
    if qryPerformance.FieldByName('Performance').AsString = 'Bid' then
    begin
      pnlBidAmount.Caption := qryPerformance.FieldByName('Amount').AsString;
      pnlBidLF.Caption := qryPerformance.FieldByName('LF').AsString;
    end;
    qryPerformance.Next;
    if qryPerformance.Eof then exit;
    if qryPerformance.FieldByName('Performance').AsString = 'Sales' then
    begin
      pnlSalesAmount.Caption := qryPerformance.FieldByName('Amount').AsString;
      pnlSalesLF.Caption := qryPerformance.FieldByName('LF').AsString;
    end;
    qryPerformance.Next;
    if qryPerformance.Eof then exit;
    if qryPerformance.FieldByName('Performance').AsString = 'GFC' then
    begin
      pnlGFCAmount.Caption := qryPerformance.FieldByName('Amount').AsString;
      pnlGFCLF.Caption := qryPerformance.FieldByName('LF').AsString;
    end;
    qryPerformance.Next;
    if qryPerformance.Eof then exit;
    if qryPerformance.FieldByName('Performance').AsString = 'Finalized' then
    begin
      pnlFinalizedAmount.Caption := qryPerformance.FieldByName('Amount').AsString;
      pnlFinalizedLF.Caption := qryPerformance.FieldByName('LF').AsString;
    end;
    qryPerformance.Close;
  end;

  if pnlPerfomanceLastYear.Visible then
  begin
    qryPerformanceLastYear.Close;
    qryPerformanceLastYear.ParamByName('DateRange').AsString := cbPerformance.Text;
    qryPerformanceLastYear.Open();
    qryPerformanceLastYear.First;
    if qryPerformanceLastYear.RecordCount > 0 then
    begin
      if qryPerformanceLastYear.FieldByName('Performance').AsString = 'Bid' then
      begin
        pnlBidAmountLY.Caption := qryPerformanceLastYear.FieldByName('Amount').AsString;
        pnlBidLFLY.Caption := qryPerformanceLastYear.FieldByName('LF').AsString;
      end;
      qryPerformanceLastYear.Next;
      if qryPerformanceLastYear.Eof then exit;
      if qryPerformanceLastYear.FieldByName('Performance').AsString = 'Sales' then
      begin
        pnlSalesAmountLY.Caption := qryPerformanceLastYear.FieldByName('Amount').AsString;
        pnlSalesLFLY.Caption := qryPerformanceLastYear.FieldByName('LF').AsString;
      end;
      qryPerformanceLastYear.Next;
      if qryPerformanceLastYear.Eof then exit;
      if qryPerformanceLastYear.FieldByName('Performance').AsString = 'GFC' then
      begin
        pnlGFCAmountLY.Caption := qryPerformanceLastYear.FieldByName('Amount').AsString;
        pnlGFCLFLY.Caption := qryPerformanceLastYear.FieldByName('LF').AsString;
      end;
      qryPerformanceLastYear.Next;
      if qryPerformanceLastYear.Eof then exit;
      if qryPerformanceLastYear.FieldByName('Performance').AsString = 'Finalized' then
      begin
        pnlFinalizedAmountLY.Caption := qryPerformanceLastYear.FieldByName('Amount').AsString;
        pnlFinalizedLFLY.Caption := qryPerformanceLastYear.FieldByName('LF').AsString;
      end;
      qryPerformanceLastYear.Close;
    end;
  end;
end;

procedure TfrmPctToday.cbProductionPeoplePropertiesChange(Sender: TObject);
begin
  inherited;
  sSelectedDashboardUser := GetSalesInitial(cbProductionPeople.Text);
  qryProjectTasks.Close;
  qryProjectTasks.ParamByName('UserID').AsString := cbProductionPeople.Text;
  qryProjectTasks.Open();

  qryTimeExceptions.Close;
  qryTimeExceptions.ParamByName('UserID').AsString := cbProductionPeople.Text;
  qryTimeExceptions.Open();

  qryProductionTaskSummary.Close;
  qryProductionTaskSummary.ParamByName('UserID').AsString := cbProductionPeople.Text;
  qryProductionTaskSummary.Open();

  qryOrderProcess.Close;
  qryOrderProcess.ParamByName('UserID').AsString := cbProductionPeople.Text;
  qryOrderProcess.Open();

  qrySiteConcerns.Close;
  qrySiteConcerns.Open();

  qryErrors.Close;
  qryErrors.ParamByName('UserID').AsString := cbProductionPeople.Text;
  qryErrors.Open();
end;

procedure TfrmPctToday.cbProductSalesRepsPropertiesChange(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  GetProductSalesData(cbProductSalesReps.Text);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.cbSalesRepLookupPropertiesCloseUp(Sender: TObject);
begin
  inherited;
  sSelectedDashboardUser := cbSalesRepLookup.Text;
  SalesDashBoard;
end;

procedure TfrmPctToday.cbWeeksPropertiesChange(Sender: TObject);
var
  iStart, iEnd: integer;
  sWeek, sYear: string;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  iStart := Pos('#',cbWeeks.Text);
  iEnd := Pos(':',cbWeeks.Text);
  sWeek := Trim(Copy(cbWeeks.Text, iStart+1, iEnd - iStart - 1));
  FWeekNumber := StrToIntDef(sWeek,1);
  sYear := ReverseString(Copy(ReverseString(cbWeeks.Text),1,4));
  FYear := StrToIntDef(sYear,2025);

  GetELTProductionSales(FYear, FWeekNumber);
  GetELTCustomSales(FYear, FWeekNumber);
  GetELTAccounting(FYear, FWeekNumber);
  GetELTMFG(FYear, FWeekNumber);
  GetELTIT(FYear, FWeekNumber);
  GetELTOperations(FYear, FWeekNumber);
  GetELTHR(FYear, FWeekNumber);
  GetELTOutsideServices(FYear, FWeekNumber);
  Screen.Cursor := crDefault;
end;

// handle UI on checkbox value change
procedure TfrmPctToday.CollapseAll1Click(Sender: TObject);
begin
  inherited;
  tvHelpdesk.DataController.Groups.FullCollapse;
end;

procedure TfrmPctToday.CollapseAll2Click(Sender: TObject);
begin
  inherited;
  CollapseNavBar;
end;

procedure TfrmPctToday.CollapseNavBar;
begin
  dxNavBar1.OptionsBehavior.Common.AllowExpandAnimation := False;
  for var I := 0 to dxNavBar1.Groups.Count - 1 do
  begin
    dxNavBar1.Groups[i].Expanded := False;
  end;
  dxNavBar1.OptionsBehavior.Common.AllowExpandAnimation := True;
  dxNavBar1.ActiveGroup.Index := 0;
end;

procedure TfrmPctToday.CompanyDashBoard;
begin
end;

procedure TfrmPctToday.ctvWeekDiagramColumnCustomDrawLegendItem(
  Sender: TcxGridChartDiagram; ACanvas: TcxCanvas;
  AViewInfo: TcxGridChartLegendItemViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Index = 1 then
    AViewInfo.LegendKeyParams.Color := clRed
  else
    AViewInfo.LegendKeyParams.Color := clGreen;
end;

procedure TfrmPctToday.ctvWeekDiagramColumnCustomDrawValue(
  Sender: TcxGridChartDiagram; ACanvas: TcxCanvas;
  AViewInfo: TcxGridChartDiagramValueViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.ValueIndex = 1 then
    ACanvas.Brush.Color := clRed
  else
    ACanvas.Brush.Color := clGreen;

end;

procedure TfrmPctToday.CustomSalesManagementDashBoard;
begin
  qryFollowUpsPie.Close;
  qryFollowUpsPie.Open();

  qryFollowUpTypesBar.Close;
  qryFollowUpTypesBar.ParamByName('DateRange').AsString := 'Week';
  qryFollowUpTypesBar.Open();

  qryPerformance.Close;
  qryPerformance.ParamByName('DateRange').AsString := 'Week';
  qryPerformance.Open();
  qryPerformance.First;
  if qryPerformance.RecordCount > 0 then
  begin
    if qryPerformance.FieldByName('Performance').AsString = 'Bid' then
    begin
      pnlBidAmount.Caption := qryPerformance.FieldByName('Amount').AsString;
      pnlBidLF.Caption := qryPerformance.FieldByName('LF').AsString;
    end;
    qryPerformance.Next;
    if qryPerformance.Eof then exit;
    if qryPerformance.FieldByName('Performance').AsString = 'Sales' then
    begin
      pnlSalesAmount.Caption := qryPerformance.FieldByName('Amount').AsString;
      pnlSalesLF.Caption := qryPerformance.FieldByName('LF').AsString;
    end;
    qryPerformance.Next;
    if qryPerformance.Eof then exit;
    if qryPerformance.FieldByName('Performance').AsString = 'GFC' then
    begin
      pnlGFCAmount.Caption := qryPerformance.FieldByName('Amount').AsString;
      pnlGFCLF.Caption := qryPerformance.FieldByName('LF').AsString;
    end;
    qryPerformance.Next;
    if qryPerformance.Eof then exit;
    if qryPerformance.FieldByName('Performance').AsString = 'Finalized' then
    begin
      pnlFinalizedAmount.Caption := qryPerformance.FieldByName('Amount').AsString;
      pnlFinalizedLF.Caption := qryPerformance.FieldByName('LF').AsString;
    end;
    qryPerformance.Close;
  end;
end;

// force pie chart slices to green=completed, red=overdue
procedure TfrmPctToday.lvSalesFollowupsDiagramPieCustomDrawLegendItem(
  Sender: TcxGridChartDiagram; ACanvas: TcxCanvas;
  AViewInfo: TcxGridChartLegendItemViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Index = 1 then
    AViewInfo.LegendKeyParams.Color := clRed
  else
    AViewInfo.LegendKeyParams.Color := clGreen;
end;

procedure TfrmPctToday.lvSalesFollowupsDiagramPieCustomDrawValue(
  Sender: TcxGridChartDiagram; ACanvas: TcxCanvas;
  AViewInfo: TcxGridChartDiagramValueViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.ValueIndex = 1 then
    ACanvas.Brush.Color := clRed
  else
    ACanvas.Brush.Color := clGreen;
end;

procedure TfrmPctToday.lvSalesFollowupsSeries1ValueClick(
  Sender: TcxGridChartView; ASeries: TcxGridChartSeries; AValueIndex: Integer;
  var AHandled: Boolean);
begin
  inherited;
  // show gmLeads app filtered for incomplete contractor followups
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmLeads.exe'  +
             ' Key=pctToday' +
             ' User=' + gasBinder.UserID +
             ' Filter=FOLLOWUPS',  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.btnFindAppClick(Sender: TObject);
begin
  inherited;
  if Length(edtFindApp.Text) > 0 then
  begin
    SelectNavBarItemByCaption(dxNavBar1, edtFindApp.Text);
  end;
end;

procedure TfrmPctToday.cxDBLabel10Click(Sender: TObject);
var
  frmOrdersToProcess: TfrmOrdersToProcess;
begin
  inherited;
  frmOrdersToProcess := TfrmOrdersToProcess.Create(Self);
  try
    frmOrdersToProcess.ShowModal;
  finally
    frmOrdersToProcess.Release;
  end;
end;

procedure TfrmPctToday.cxDBLabel11Click(Sender: TObject);
var
  frmJobswithOpenSalesIssues: TfrmJobswithOpenSalesIssues;
begin
  inherited;
  frmJobswithOpenSalesIssues := TfrmJobswithOpenSalesIssues.Create(Self);
  try
    frmJobswithOpenSalesIssues.ShowModal;
  finally
    frmJobswithOpenSalesIssues.Release;
  end;
end;

procedure TfrmPctToday.cxDBLabel6Click(Sender: TObject);
var
  frmMasterFileSetup: TfrmMasterFileSetup;
begin
  inherited;
  frmMasterFileSetup := TfrmMasterFileSetup.Create(Self);
  try
    frmMasterFileSetup.ShowModal;
  finally
    frmMasterFileSetup.Release;
  end;
end;

procedure TfrmPctToday.cxDBLabel7Click(Sender: TObject);
var
  frmPOsToCollect: TfrmPOsToCollect;
begin
  inherited;
  frmPOsToCollect := TfrmPOsToCollect.Create(Self);
  try
    frmPOsToCollect.ShowModal;
  finally
    frmPOsToCollect.Release;
  end;
end;

procedure TfrmPctToday.cxDBLabel8Click(Sender: TObject);
var
  frmSelectorsToFinalize: TfrmSelectorsToFinalize;
begin
  inherited;
  frmSelectorsToFinalize := TfrmSelectorsToFinalize.Create(Self);
  try
    frmSelectorsToFinalize.ShowModal;
  finally
    frmSelectorsToFinalize.Release;
  end;
end;

procedure TfrmPctToday.cxDBLabel9Click(Sender: TObject);
var
  frmFieldMeasureToReview: TfrmFieldMeasureToReview;
begin
  inherited;
  frmFieldMeasureToReview := TfrmFieldMeasureToReview.Create(Self);
  try
    frmFieldMeasureToReview.ShowModal;
  finally
    frmFieldMeasureToReview.Release;
  end;
end;

procedure TfrmPctToday.cxGridDBChartSeries1ValueClick(Sender: TcxGridChartView;
  ASeries: TcxGridChartSeries; AValueIndex: Integer; var AHandled: Boolean);
var
  sAdminMode : String;
begin
  inherited;
  // show bidlog app filtered for incomplete active bid followups
  Screen.Cursor := crHourGlass;
  if (gasBinder.UserID = 'Paul')
    or (gasBinder.UserID = 'DavidT')
      or (gasBinder.UserID = 'Mitchell') then sAdminMode:= 'AdminMode';

  if Length(gasBinder.UserID) > 0 then
  begin
    ExecuteApp('.\modules\gmLeads.exe'+' Key=pctToday'
         + ' SecLvl='+IntToStr(pctUser.SecLvl)
         + ' User='+gasBinder.UserID
         + ' AutoUpdate=True '
         + sAdminMode
         + ' PAGE=BidLog',  LOCAL_APP_FOLDER);     { PAGE: show BidLog tab, etc. }
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.cxPageControl1Click(Sender: TObject);
begin
  inherited;

  {$region 'IT - Tab 0'}
  if cxPageControl1.ActivePageIndex = 0 then
  begin
    ITDashBoard;
  end
  else
  {$endregion}

  {$region 'Default - Tab 1'}
  if cxPageControl1.ActivePageIndex = 1 then
  begin
    DefaultDashBoard;
  end
  else
  {$endregion}

  {$region 'Sales - Tab 2'}
  if cxPageControl1.ActivePageIndex = 2 then
  begin
    SalesDashBoard;
  end
  else
  {$endregion}

  {$region 'Outside Services - Tab 3'}
  if cxPageControl1.ActivePageIndex = 3 then
  begin
    OutsideServicesDashBoard;
  end
  else
  {$endregion}

  {$region 'Account Manager - Tab 4'}
  if cxPageControl1.ActivePageIndex = 4 then
  begin
    AccountManagerDashBoard;
  end
  else
  {$endregion}

  {$region 'Operations - Tab 5'}
  if cxPageControl1.ActivePageIndex = 5 then
  begin
    OperationsDashBoard;
  end
  else
  {$endregion}

  {$region 'Product Sales Rep - Tab 6'}
  if cxPageControl1.ActivePageIndex = 6 then
  begin
    ProductSalesDashBoard;
  end
  else
  {$endregion}

  {$region 'Production Sales - Tab 7'}
  if cxPageControl1.ActivePageIndex = 7 then
  begin
    ProductionDashBoard;
  end;
  {$endregion}

  {$region 'Company Info - Tab 8'}
  if cxPageControl1.ActivePageIndex = 8 then
  begin
     // CompanyInfoDashBoard;
//     GetLegendColors;
  end
  else
  {$endregion}

  {$region 'Custom Sales Management - Tab 9'}
  if cxPageControl1.ActivePageIndex = 9 then
  begin
    CustomSalesManagementDashBoard;
  end
  else
  {$endregion}

  {$region 'Exceutive Team - Tab 10'}
  if cxPageControl1.ActivePageIndex = 10 then
  begin
    if cbWeeks.Properties.Items.Count = 0 then
    begin
      qryWeeks.Close;
      qryWeeks.Open();
      while not qryWeeks.eof do
      begin
        cbWeeks.Properties.Items.Append(qryWeeks.FieldByName('WeekNumberText').AsString);
        qryWeeks.Next;
      end;
      qryWeeks.Close;
    end;

    pnlELT1.Height := 324;
    pnlELT2.Height := 324;
    pnlELT3.Height := 324;

    cbWeeks.ItemIndex := 0;
  end;
  {$endregion}

  {$region 'Production Sales Management - Tab 11'}
  if cxPageControl1.ActivePageIndex = 11 then
  begin
    PSMDashBoard;
  end;
  {$endregion}

end;

procedure TfrmPctToday.DefaultDashBoard;
begin

end;

procedure TfrmPctToday.dxChartControl1DblClick(Sender: TObject);
var
  frmLateJobFollowUps : TfrmLateJobFollowUps;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmLateJobFollowUps := TfrmLateJobFollowUps.Create(Self);
  try
    frmLateJobFollowUps.ShowModal;
  finally
    frmLateJobFollowUps.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPctToday.dxChartControl3Click(Sender: TObject);
var
  frmLateJobFollowUpsPSM : TfrmLateJobFollowUpsPSM;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmLateJobFollowUpsPSM := TfrmLateJobFollowUpsPSM.Create(Self);
  try
    frmLateJobFollowUpsPSM.ShowModal;
  finally
    frmLateJobFollowUpsPSM.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPctToday.dxNavBar1LinkClick(Sender: TObject;
  ALink: TdxNavBarItemLink);
var
  frmPolicyChangeLog: TfrmPolicyChangeLog;
begin
  inherited;
  Screen.Cursor := crSqlWait;

  if ALink.Item.Name = 'nbDocumentManager' then
  begin
    frmPolicyChangeLog := TfrmPolicyChangeLog.Create(Self);
    try
      frmPolicyChangeLog.ShowModal;
    finally
      frmPolicyChangeLog.Release;
    end;
  end
  else
  if ALink.Item.Name = 'nbOldPanel' then
  begin
    pcNavBars.ActivePageIndex := 1;
  end
  else
  begin
    Screen.Cursor := crHourGlass;
    ExecuteApp('.\modules\'+GetAppPath(ALink.Item.Name)+''  + ' Key=pctToday'
      + ' User=' + pctUser.UserID
       + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
    end;
  Screen.Cursor := crDefault;
end;

//-----------------------------------------------------------------------------
// load MyApps NavBox
//-----------------------------------------------------------------------------
procedure TfrmPctToday.ListLogFiles(const aFolder: String);
var
  LList: TStringDynArray;
  I: Integer;
  LSearchOption: TSearchOption;
begin
  LSearchOption := TSearchOption.soAllDirectories;
  if TDirectory.Exists(aFolder) then
    begin
    LList := TDirectory.GetFiles(aFolder, '*.log', LSearchOption);
    for I := 0 to Length(LList) - 1 do
    begin
      ExtractLogInfo(LList[I]);
      Application.ProcessMessages;
    end;
  end;
end;

procedure TfrmPctToday.LoadProductSalesReps;
begin
  cbProductSalesReps.Properties.Items.Clear;
  qryProductSalesReps.Close;
  qryProductSalesReps.Open;
  while not qryProductSalesReps.eof do
  begin
    cbProductSalesReps.Properties.Items.Append(qryProductSalesReps.FieldByName('SalesRep').AsString);
    qryProductSalesReps.Next;
  end;
  qryProductSalesReps.Close;

  if Length(sSelectedDashboardUser) > 0 then
  begin
    cbProductSalesReps.ItemIndex := cbProductSalesReps.Properties.Items.IndexOf(sSelectedDashboardUser);
  end;
end;

procedure TfrmPctToday.AccountManagerDashBoard;
begin
  cbAcctManager.Properties.Items.Clear;
  qryAcctManager.Close;
  qryAcctManager.Open;
  while not qryAcctManager.eof do
  begin
    cbAcctManager.Properties.Items.Append(qryAcctManager.FieldByName('UserID').AsString);
    qryAcctManager.Next;
  end;
  qryAcctManager.Close;

  if ContainsText('DavidT, Mitchell, MichaelT, Paul, JakeS',pctUser.UserID) then
  begin
    cbAcctManager.Enabled := True;
  end
  else
  begin
    cbAcctManager.Enabled := False;
    cbAcctManager.ItemIndex := cbAcctManager.Properties.Items.IndexOf(pctUser.UserID);
  end;
end;

function TfrmPctToday.AllowCustomSalesManagement(
  const aUserID: String): boolean;
begin
  Result := False;
  qryAllowCustomSalesManagement.Close;
  qryAllowCustomSalesManagement.ParamByName('UserID').AsString := aUserID;
  qryAllowCustomSalesManagement.Open();
  if qryAllowCustomSalesManagement.RecordCount = 1 then
    Result := qryAllowCustomSalesManagement.FieldByName('AllowCustomSalesManagement').AsBoolean;
  qryAllowCustomSalesManagement.Close;
end;

function TfrmPctToday.AllowELT(const aUserID: String): boolean;
begin
  Result := False;
  qryAllowELT.Close;
  qryAllowELT.ParamByName('UserID').AsString := aUserID;
  qryAllowELT.Open();
  if qryAllowELT.RecordCount = 1 then
    Result := qryAllowELT.FieldByName('AllowELT').AsBoolean;
  qryAllowELT.Close;
end;

function TfrmPctToday.AllowPSM(const aUSerID: String): boolean;
begin
  Result := False;
  qryAllowPSM.Close;
  qryAllowPSM.ParamByName('UserID').AsString := aUserID;
  qryAllowPSM.Open();
  if qryAllowPSM.RecordCount = 1 then
    Result := qryAllowPSM.FieldByName('AllowPSM').AsBoolean;
  qryAllowPSM.Close;
end;

procedure TfrmPctToday.barMyAppsItemsClick(Sender: TObject);
begin
  inherited;

end;

//-----------------------------------------------------------------------------
// execute a mytools menu item
//-----------------------------------------------------------------------------
procedure TfrmPctToday.barMyToolsItemsClick(Sender: TObject);
var
  sApp: String;
begin
  inherited;

  // if closed then exit
  if xpbarTools.Collapsed then exit;
  if Sender.ClassName = 'TJvXPBar' then exit;
  if Sender = nil then exit;

  // process a MyApp baritem click here
  try
    if Sender.ClassName = 'TJvXPBarItem' then
      with Sender as TJvXPBarItem do
        sApp := (Sender as TJvXPBarItem).Name;
  except
  end;

  // empty if user clicked open/close glyph
  if sApp = '' then exit;

  ExecuteApp(sApp, '');
end;

// my preferences
procedure TfrmPctToday.barMyToolsMyPreferencesClick(Sender: TObject);
begin
  inherited;
  // my preferences form
  MessageBox(0, 'This interface coming soon!', 'gasBinder Notice', MB_ICONINFORMATION or MB_OK);
end;

procedure TfrmPctToday.btnPSMRetryClick(Sender: TObject);
begin
  inherited;
  PSMDashBoard;
end;

//-----------------------------------------------------------------------------
//  Manage the pnlHome button clicks for maximize and restore
//-----------------------------------------------------------------------------
procedure TfrmPctToday.RefreshData1Click(Sender: TObject);
begin
  inherited;
  qryHelpdesk.Close;
  qryHelpdesk.Open();
  tvHelpdesk.DataController.Groups.FullExpand;
end;

procedure TfrmPctToday.RefreshData2Click(Sender: TObject);
begin
  inherited;
  qryTagURIT.Close;
  qryTagURIT.Open();
  tvProgram.DataController.Groups.FullExpand;
end;

procedure TfrmPctToday.RefreshData3Click(Sender: TObject);
begin
  inherited;
  qryUserMove.Close;
  qryUserMove.Open();
end;

procedure TfrmPctToday.RefreshITData;
begin
  Screen.Cursor := crSQLWait;
  qryHelpdesk.Close;
  qryHelpdesk.Open;
  qryUserMove.Close;
  qryUserMove.Open;
  qryTagURIT.Close;
  qryTagURIT.Open;
  qryMobile.Close;
  qryMobile.Open;
  qryMTO.Close;
  qryMTO.Open;
  HasNewHire(gasBinder.UserID);
  pctSecureStatusBar.Panels[1].Text := 'Last IT Grid Refresh at ' + FormatDateTime('H:MM AM/PM', Time) + ' ';
  qryCompanyAnnouncements.Close;
  qryCompanyAnnouncements.Open();
  tvHelpdesk.DataController.Groups.FullExpand;
  tvProgram.DataController.Groups.FullExpand;
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.SalesDashBoard;
var
  sUserSecLvl, sToday: String;
begin
  Screen.Cursor := crSQLWait;
  lvSalesFollowups.DataController.Datasource := nil;
  tvBidFollowups.DataController.Datasource := nil;
  sToday := DateTimeToStr(Today);

  btnNewJob.Parent := tsDashBoardCustomSales;
  btnAddOn.Parent := tsDashBoardCustomSales;

  btnRequestCustomFinish.Parent := tsDashBoardCustomSales;
  btnRequestDoorSample.Parent := tsDashBoardCustomSales;
  btnRequestForAction.Parent := tsDashBoardCustomSales;
  btnJobTimeline.Parent := tsDashBoardCustomSales;

  btnCSRefreshData.Parent := tsDashBoardCustomSales;
  btnCSHelpdeskRequest.Parent := tsDashBoardCustomSales;

  with dmSalesDashboard do
  begin
    qryBidSeries.Close;
    qryBidSeries.ParamByName('SalesRep').Value := sSelectedDashboardUser;
    qryBidSeries.Open;
    lvSalesFollowups.DataController.Datasource := dmSalesDashBoard.dsSalesSeries;

    qrySalesSeries.Close;
    qrySalesSeries.ParamByName('SalesRep').Value := sSelectedDashboardUser;
    qrySalesSeries.Open;
    tvBidFollowups.DataController.DataSource := dmSalesDashBoard.dsBidSeries;

    //get data for sales issues grid
    qrySalesIssues.sql.Clear;
    qrySalesIssues.sql.Add(
      'SELECT ctJobID '+
      '  ,Jobnum '+
      '  ,Part '+
      '  ,Job_Name '+
      '  ,Contractor '+
      '  ,Total_SalesIssues '+
      '  ,Pending_SalesIssues '+
      '  ,SalesEngReview '+
      'FROM DataEntryView '+
      'WHERE (Green_Folder_Completed IS NOT NULL) '+
      '  AND (Lost_Sales_Date IS NULL) '+
      '  AND (bidresultdate IS NULL) '+
      '  AND (Qualifying_Close_Date IS NULL) '+
      '  AND (Finalized_Sales IS NULL) '+
      '  AND (Sales_Initial = '''+sSelectedDashboardUser+''') '+
      '  AND (Sales_Issues_Completed IS NULL) '+
      '  AND (Total_SalesIssues > 0) ');
    qrySalesIssues.Open;

    //get data for custom apps grid
    qryCustomApps.sql.Clear;
    qryCustomApps.sql.Add(
      'SELECT '+
      '	 CAV.* '+
      'FROM CustomAppsView CAV ' );
    qryCustomApps.sql.Add('WHERE (StatusReason IS NULL) AND (Sales_Initial = '''+sSelectedDashboardUser+''')  ');
    qryCustomApps.Open;



    gvCustomFinishes.DataController.Filter.BeginUpdate;
    try
      gvCustomFinishes.DataController.Filter.Root.Clear;
      gvCustomFinishes.DataController.Filter.Root.AddItem(gvCustomFinishesStage, foNotEqual, '5 Complete','5 Complete');
      gvCustomFinishes.DataController.Filter.Root.AddItem(gvCustomFinishesStage, foNotEqual, '6 Cancelled','6 Cancelled');
    finally
      gvCustomFinishes.DataController.Filter.Active := True;
      gvCustomFinishes.DataController.Filter.EndUpdate;
    end;

    with dmSalesDashBoard.qryCustomFinish do
    begin
      Close;
      Sql.Clear;
      Sql.Add(
          'SELECT '+
          '  FJV.Jobnum '+
          '  ,FJV.part '+
          '  ,FJV.Color_Description '+
          '  ,FJV.Job_name '+
          '  ,FJV.Finalized_Date '+
          '  ,FJV.PCT_CC_Num '+
          '  ,FJV.Submitted_Date '+
          '  ,CASE '+
          '   WHEN FJV.Cancelled_Finish IS NOT NULL OR FJV.Cancelled_Approval IS NOT NULL THEN ''6 Cancelled'' '+
          '   WHEN FJV.Cust_Sample_Approved IS NOT NULL THEN ''5 Complete'' '+
          '   WHEN FJV.Cust_Sample_Sent IS NOT NULL THEN ''4 Customer Approval'' '+
          '   WHEN CAST(SD.Committed_Delivery_Date AS DATE) < CAST(GETDATE() AS DATE) OR CAST(FJV.PaintCommittedDeliveryDate AS DATE) < CAST(GETDATE() AS DATE) THEN ''3 Samples Complete'' '+
          '   WHEN FJV.finishcategory = ''Paint'' AND FJV.PaintCommittedDeliveryDate IS NOT NULL THEN ''2 Sample Ordered'' '+
          '   WHEN FJV.DoorQty IS NOT NULL THEN ''2 Sample Ordered'' '+
          '  ELSE ''1 Request'' '+
          '  END AS Stage '+
          'FROM CC_Finishes_Job_View FJV '+
          '  LEFT OUTER JOIN PCJobData SD ON SD.ID = FJV.SampleJobID '+
          'WHERE (FJV.Finalized_Date IS NULL '+
          '  AND FJV.Cancelled_Approval IS NULL '+
          '  AND FJV.Cancelled_Finish IS NULL ' +
          '  AND FJV.Sales_Initial = '+QuotedStr(sSelectedDashboardUser)+')');
      Open;
    end;

    //get data for workorder grid
    qryWorkorder.Close;
    qryWorkorder.ParamByName('SalesInitial').AsString := sSelectedDashboardUser;
    qryWorkorder.Open();

    qryAudit.Close;
    qryAudit.ParamByName('SalesRep').Value := sSelectedDashboardUser;
    qryAudit.Open;

    //get data for scorecard grid
    qryInstall.sql.Clear;
    qryInstall.sql.Add('SELECT * FROM InstView ');
    qryInstall.sql.Add('WHERE CabInstall_Complete like ''No'' AND InstallScorecardDate IS NULL AND (Sales_Initial = '''+sSelectedDashboardUser+''') ORDER BY Punch_Inst_CommitDate  ');
    qryInstall.Open;
  end;

  gvSalesIssuesDBTableView1.DataController.DataSource := dmSalesDashboard.dsSalesIssues;
  gvCustomApps.DataController.DataSource := dmSalesDashboard.dsCustomApps;
  gvWorkorder.DataController.DataSource := dmSalesDashboard.dsWorkorder;
  gvRFA.DataController.DataSource := dmSalesDashboard.dsRFAos;
  gvScorecard.DataController.DataSource := dmSalesDashboard.dsInstall;
  pnlDashboardSalesRep.Visible := True;
  pnlDashboardSalesRep.Locked  := True;
  btnCSRefreshData.Visible := True;
  // show manager user select.
  sUserSecLvl := IntToStr(pctUser.SecLvl);
  cbSalesRepLookup.Visible := True;

  btnAddOn.Visible := cbSalesRepLookup.Text = 'PD';

  GetSalesRepPerformance;

  RefreshAnnouncement;
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.SelectNavBarItemByCaption(ANavBar: TdxNavBar;
  const SearchText: string);
var
  G, L: Integer;
  Group: TdxNavBarGroup;
  Link: TdxNavBarItemLink;
begin
  if not Assigned(ANavBar) then
    Exit;

  // Loop through all groups
  for G := 0 to ANavBar.Groups.Count - 1 do
  begin
    Group := ANavBar.Groups.Items[G]; //

    // Loop through all links in the group
    for L := 0 to Group.LinkCount - 1 do
    begin
      Link := Group.Links[L];

      // Case-insensitive search in the linked item's caption
      if ContainsText(Link.Item.Caption, SearchText) then
      begin
        // Activate and expand the group
        ANavBar.ActiveGroup := Group;
        Group.Expanded := True;

        // Select the link so it becomes highlighted
        ANavBar.ActiveGroupIndex := G;
        ANavBar.Groups[G].SelectedLinkIndex := L;

        ANavBar.MakeLinkVisible(Link);

        Exit; // Stop after first match
      end;
    end;
  end;
end;

procedure TfrmPctToday.SetCurrentYear;
begin
  pcYear.StartYear := YearOf(Now);
  pcYear.StartMonth := 1;
end;

procedure TfrmPctToday.StopAllgmProcesses1Click(Sender: TObject);
var
  sCMD : String;
begin
  inherited;
  sCMD := 'powershell Stop-Process -Name "gm*" ';
  JvCreateProcess.CommandLine := sCMD;
  JvCreateProcess.WaitForTerminate := False;
  JvCreateProcess.Run;
  sCMD := 'powershell Stop-Process -Name "gasGum*" ';
  JvCreateProcess.CommandLine := sCMD;
  JvCreateProcess.WaitForTerminate := False;
  JvCreateProcess.Run;
end;

procedure TfrmPctToday.tvHelpdeskDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID: String;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
  frmHelpDeskDEF : TfrmHelpDeskDEF;
begin
  inherited;
  if tvHelpdesk.Controller.SelectedRecordCount < 1 then exit;

  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);

  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      Screen.Cursor := crHourGlass;
      iRecordID := tvHelpdesk.Controller.SelectedRecords[0].RecordIndex;
      sID := VarToStr(tvHelpdesk.DataController.GetValue(iRecordID, tvHelpdeskID.Index));

      frmHelpDeskDEF := TfrmHelpDeskDEF.Create(Self);
      try
        frmHelpDeskDEF.HelpdeskID := StrToIntDef(sID,0);
        frmHelpDeskDEF.UserID := gasBinder.UserID;
        frmHelpDeskDEF.ShowModal;
      finally
        frmHelpDeskDEF.Release;
      end;
      Screen.Cursor := crDefault;
    end;
  end;
end;

procedure TfrmPctToday.tvHelpdeskStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  UhOhColumn: TcxCustomGridTableItem;
begin
  inherited;
  UhOhColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('AssignedTo');

  if (UhOhColumn <> nil) and
     (Length(VarToStr(ARecord.Values[UhOhColumn.Index])) = 0) then
    aStyle := styOutstanding;
end;

procedure TfrmPctToday.tvJobAuditCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmPctToday.tvJobAuditEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmPctToday.tvMTODblClick(Sender: TObject);
var
  iRecordID : integer;
  sMTO: String;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
begin
  inherited;
  if tvMTO.Controller.SelectedRecordCount < 1 then exit;

  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);

  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvMTO.Controller.SelectedRecords[0].RecordIndex;
      sMTO := VarToStr(tvMTO.DataController.GetValue(iRecordID, tvMTOID.Index));

      Screen.Cursor := crHourGlass;
      ExecuteApp('.\modules\gmMTO.exe'  +
                 ' Key=pctToday' +
                 ' User=' + gasBinder.UserID +
                 ' MTO:'+sMTO,  LOCAL_APP_FOLDER);
      Screen.Cursor := crDefault;
    end;
  end;
end;

procedure TfrmPctToday.tvMTOEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmPctToday.tvNewHireTargetDateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  TargetDate: TcxCustomGridTableItem;
  sDate: String;
  dtDate: TDateTime;
  iDays: Double;
begin
  inherited;
  TargetDate := (Sender as TcxGridDBTableView).GetColumnByFieldName('Target_DT');

  sDate := VarToStr(ARecord.Values[TargetDate.Index]);
  if (sDate = '12:00:00 AM') or (Length(sDate) = 0) then exit;
  dtDate := StrToDate(sDate);

  iDays := dtDate - Date;
  if iDays <= 0 then
    AStyle := styOutstanding
  else if iDays <= 3 then
    AStyle := styNotReady
  else if iDays > 3 then
    AStyle := styComplete
end;

procedure TfrmPctToday.tvProjectTasksDblClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmTaskSchedule.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.tvShowroomLocationStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  cellValue: String;
begin
  inherited;
   cellValue := VarToStr(ARecord.Values[Aitem.Index]);

  if (ContainsText(cellValue, 'Brentwood')) then aStyle := styBrentwood
  else
    if (ContainsText(cellValue, 'Pleasanton')) then aStyle := styPleasanton;
end;

procedure TfrmPctToday.tvTimeExceptionsDblClick(Sender: TObject);
var
  frmTimeTracker: TfrmTimeTracker;
begin
  inherited;
  if tvTimeExceptions.Controller.SelectedRecordCount < 1 then exit;

  frmTimeTracker := TfrmTimeTracker.Create(Application);
  try
    frmTimeTracker.UserID := GasBinder.UserID;
    frmTimeTracker.ShowModal;
  finally
    frmTimeTracker.Release;
  end;
end;

procedure TfrmPctToday.UpdateComputerInfo(const aUserID: string);
var
  I: Integer;
  sMAC: String;
begin
  updInfoFormPCTToday.ParamByName('Computer').Value := cInfo.Identification.LocalComputerName;
  updInfoFormPCTToday.ParamByName('UserID').Value := cInfo.Identification.LocalUserName;
  updInfoFormPCTToday.ParamByName('CPU').Value := cInfo.CPU.Name;
  updInfoFormPCTToday.ParamByName('OS').Value := cInfo.OS.ProductName;
  updInfoFormPCTToday.ParamByName('DomainName').Value := cInfo.Identification.DomainName;
  updInfoFormPCTToday.ParamByName('Memory').Value := FormatFloat('#,##0',(cInfo.Memory.TotalPhysicalMemory / 1000000));
  updInfoFormPCTToday.ParamByName('IPAddress').Value := cinfo.Identification.IPAddress;
  for I := 0 to GetMACAddress.Count - 1 do
  begin
    sMac := sMac+' '+GetMACAddress.Strings[i];
  end;
  updInfoFormPCTToday.ParamByName('MACAddress').Value := sMac;
  updInfoFormPCTToday.ParamByName('GPU').Value := GetGPU;
  updInfoFormPCTToday.ParamByName('PCTUser').Value := gasbinder.UserID;
  updInfoFormPCTToday.Execute;
end;

procedure TfrmPctToday.UpdateOperationsPlanner;
begin
  case tcOperationPlanner.Properties.TabIndex of
    0: begin
        if not(qryMaterialReceiving.Active) then qryMaterialReceiving.Open;
        dsOperationPlanner.DataSet := qryMaterialReceiving;
    end;
    1: begin
        if not(qryMaterialDelivery.Active) then qryMaterialDelivery.Open;
        dsOperationPlanner.DataSet := qryMaterialDelivery;
    end;
    2: begin
        if not(qryInstallStart.Active) then qryInstallStart.Open;
        dsOperationPlanner.DataSet := qryInstallStart;
    end;
    3: begin
        if not(qryInstallComplete.Active) then qryInstallComplete.Open;
        dsOperationPlanner.DataSet := qryInstallComplete;
    end;
  end;

end;

//-----------------------------------------------------------------------------
procedure TfrmPctToday.hdrCompanyMemosMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  (Sender as TJvGroupHeader).Font.Color := clPurple;
end;

procedure TfrmPctToday.HTMLabel1Click(Sender: TObject);
begin
  inherited;

end;

//-----------------------------------------------------------------------------
// add a new application to the myappsmenu
//-----------------------------------------------------------------------------
procedure TfrmPctToday.OperationsDashBoard;
begin
  qryOPDashboard.Close;
  qryOPDashboard.Open;

  if qryOPDashboard.FieldByName('LatePOOrders').AsInteger <> 0 then
    lblLatePOOrders.Style.Font.Color := clRed
  else
    lblLatePOOrders.Style.Font.Color := clGreen;

  if qryOPDashboard.FieldByName('LateStart').AsInteger <> 0 then
    lblLateStart.Style.Font.Color := clRed
  else
    lblLateStart.Style.Font.Color := clGreen;

  if qryOPDashboard.FieldByName('LateComplete').AsInteger <> 0 then
    lblLateComplete.Style.Font.Color := clRed
  else
    lblLateComplete.Style.Font.Color := clGreen;

  UpdateOperationsPlanner;
end;

procedure TfrmPctToday.OutsideServicesDashBoard;
begin
  with dmSalesDashboard do
  begin
    //get data for REQUESTS FOR ACTION
    qryRFAos.sql.Clear;
    qryRFAos.sql.Add('SELECT * FROM Workorder_View ');
    qryRFAos.sql.Add('WHERE Stage = ''1 - Customer Requests'' AND Request_Turned_In IS NOT NULL AND ISNULL(Cust_Request_Billable,'''') <> ''Yes'' ');
    qryRFAos.Open;
  end;
  gvRFA.DataController.DataSource := dmSalesDashboard.dsRFAos;
  btnRefresh.Visible := True;
end;

procedure TfrmPctToday.Panel42Click(Sender: TObject);
var
  frmCurrentMonthRework: TfrmCurrentMonthRework;
begin
  inherited;
  frmCurrentMonthRework := TfrmCurrentMonthRework.Create(Self);
  try
    frmCurrentMonthRework.ShowModal;
  finally
    frmCurrentMonthRework.Release;
  end;
end;

procedure TfrmPctToday.Panel43Click(Sender: TObject);
var
  frmCurrentSalesBacklog: TfrmCurrentSalesBacklog;
begin
  inherited;
  frmCurrentSalesBacklog := TfrmCurrentSalesBacklog.Create(Self);
  try
    frmCurrentSalesBacklog.ShowModal;
  finally
    frmCurrentSalesBacklog.Release;
  end;
end;

procedure TfrmPctToday.Panel44Click(Sender: TObject);
var
  frmLateChangeJobs: TfrmLateChangeJobs;
begin
  inherited;
  frmLateChangeJobs :=TfrmLateChangeJobs.Create(Self);
  try
    frmLateChangeJobs.ShowModal;
  finally
    frmLateChangeJobs.Release;
  end;
end;

procedure TfrmPctToday.Panel54Click(Sender: TObject);
var
  frmSelectionHold: TfrmSelectionHold;
begin
  inherited;
  frmSelectionHold := TfrmSelectionHold.Create(self);
  try
    frmSelectionHold.ShowModal;
  finally
    frmSelectionHold.Release;
  end;
end;

procedure TfrmPctToday.Panel55Click(Sender: TObject);
var
  frmIgnoreSelectionHold: TfrmIgnoreSelectionHold;
begin
  inherited;
  frmIgnoreSelectionHold := TfrmIgnoreSelectionHold.Create(Self);
  try
    frmIgnoreSelectionHold.ShowModal;
  finally
    frmIgnoreSelectionHold.Release;
  end;
end;

procedure TfrmPctToday.Panel56Click(Sender: TObject);
var
  frmConstructionHoldJobs: TfrmConstructionHoldJobs;
begin
  inherited;
  frmConstructionHoldJobs := TfrmConstructionHoldJobs.Create(Self);
  try
    frmConstructionHoldJobs.ShowModal;
  finally
    frmConstructionHoldJobs.Release;
  end;
end;

procedure TfrmPctToday.pnlPerformanceGFCClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmGFCReport.exe'  + ' Key=pctToday'
       + ' User=' + pctUser.UserID
       ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.pnlPerformanceBidClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmBidReport.exe'  + ' Key=pctToday'
       + ' User=' + pctUser.UserID
       ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.pnlPerformanceFinalizedClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmFinalizedSales.exe'  + ' Key=pctToday'
       + ' User=' + pctUser.UserID
       ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.pnlPerformanceSalesClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmSalesReport.exe'  + ' Key=pctToday'
       + ' User=' + pctUser.UserID
       ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

//-----------------------------------------------------------------------------
// show todos
//-----------------------------------------------------------------------------
function TfrmPctToday.IsExecutive(const aUserID: String): boolean;
begin
  Result := False;
  qryIsExecutive.Close;
  qryIsExecutive.ParamByName('UserID').Value := aUserID;
  qryIsExecutive.Open;
  if qryIsExecutive.RecordCount = 1 then
  begin
    Result := qryIsExecutive.FieldByName('IsExecutive').AsBoolean = True;
  end;
  qryIsExecutive.Close;
end;

procedure TfrmPctToday.ITDashBoard;
begin
  RefreshITData;
end;

procedure TfrmPctToday.ITTimerTimer(Sender: TObject);
begin
  inherited;
  RefreshITData;
end;

procedure TfrmPctToday.JvBtn_RestoreAnnClick(Sender: TObject);
begin
  inherited;
  RefreshAnnouncement;
end;

procedure TfrmPctToday.JvBtn_SaveEditedAnnClick(Sender: TObject);
begin
  inherited;
  UpdateAnnouncement;
end;


//-----------------------------------------------------------------------------
// show memos
//-----------------------------------------------------------------------------
procedure TfrmPctToday.hdrCompanyMemosClick(Sender: TObject);
begin
  inherited;
  MessageDlg('Display Outlook Company Memo''s', mtInformation, [mbOK], 0);
end;

//-----------------------------------------------------------------------------
// on applicaton name exit when adding new application
//-----------------------------------------------------------------------------
procedure TfrmPctToday.edCurrentDeliveryDatePropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  ResetREStatus(true);
end;

//-----------------------------------------------------------------------------
// add new program.  If table is open then we are in edit
// mode.  To add new app. just close table and save info
//-----------------------------------------------------------------------------
procedure TfrmPctToday.btnKPI1Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmSalesKPI.exe'  + ' Key=pctToday'
       + ' SecLvl='+ IntToStr(pctUser.SecLvl)
       + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.btnKPI2Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmSalesKPI.exe'  + ' Key=pctToday'
       + ' SecLvl='+ IntToStr(pctUser.SecLvl)
       + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.btnSeatingChartClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmSeatingChart.exe'  + ' Key=pctToday'
       + ' User=' + pctUser.UserID
       ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.btnAMAddNewLeadClick(Sender: TObject);
var
  frmJobSearch : TfrmJobSearch;
begin
  inherited;
  frmJobSearch := TfrmJobSearch.Create(self);
  try
    frmJobSearch.UserID := gasBinder.UserID;
    frmJobSearch.ShowModal;
  finally
    frmJobSearch.Release;
  end;
end;

//-----------------------------------------------------------------------------
// cancel the application edit process
//-----------------------------------------------------------------------------
procedure TfrmPctToday.btnCompanyFormsClick(Sender: TObject);
begin
  inherited;
  ShellExecute(Handle,'open', PChar('\\PCT-FS1\PCT Public Share\FORMS - Company Forms'), nil, nil, SW_SHOWNORMAL);
end;

//-----------------------------------------------------------------------------
// respond to application properties menu item click
//-----------------------------------------------------------------------------
procedure TfrmPctToday.mitmFormatTextClick(Sender: TObject);
var
  WasChanged : boolean;
begin
  inherited;
  with TcxDBRichEdit(popRichEdits.PopupComponent).SelAttributes do
  begin
    FontDialog1.Font.Name := Name;
    FontDialog1.Font.Color:= Color;
    FontDialog1.Font.Charset:= Charset;
    FontDialog1.Font.Size:= Size;
    FontDialog1.Font.Pitch:= Pitch;
    FontDialog1.Font.Style:= Style;
    if FontDialog1.Execute(self.Handle) then
    begin
      WasChanged := (FontDialog1.Font.Name <> Name)
                    or (FontDialog1.Font.Color <> Color)
                    or (FontDialog1.Font.Charset <> Charset)
                    or (FontDialog1.Font.Size <> Size)
                    or (FontDialog1.Font.Pitch <> Pitch)
                    or (FontDialog1.Font.Style <> Style);
      if WasChanged then
      begin
        Name := FontDialog1.Font.Name;
        Color:= FontDialog1.Font.Color;
        Charset:= FontDialog1.Font.Charset;
        Size:= FontDialog1.Font.Size;
        Pitch:= FontDialog1.Font.Pitch;
        Style:= FontDialog1.Font.Style;
        ResetREStatus(true);
      end;
    end;
  end;
end;

procedure TfrmPctToday.nbChangePasswordClick(Sender: TObject);
begin
  inherited;
  frmLogin := TfrmLogin.Create(Application);
  with frmLogin do
  begin
    PasswordChange := True;
    ShowModal;
  end;    // with
  FreeAndNil(frmLogin)
end;

procedure TfrmPctToday.ProductionDashBoard;
begin
  btnNewJob.Parent := tsProductionSales;
  btnAddOn.Parent := tsProductionSales;
//  btnNewJob.Visible := True;
  btnAddOn.Visible := True;

  btnRequestCustomFinish.Parent := tsProductionSales;
  btnRequestDoorSample.Parent := tsProductionSales;
  btnRequestForAction.Parent := tsProductionSales;
  btnJobTimeline.Parent := tsProductionSales;
  btnCSHelpdeskRequest.Parent := tsProductionSales;
  btnPSRetry.Top := btnCSHelpdeskRequest.Top;
  btnPSRetry.Height := btnCSHelpdeskRequest.Height;

  qryProductionPeople.Close;
  qryProductionPeople.Open();
  cbProductionPeople.Properties.Items.Clear;
  while not qryProductionPeople.eof do
  begin
    cbProductionPeople.Properties.Items.Append(qryProductionPeople.FieldByName('UserID').AsString);
    qryProductionPeople.Next;
  end;
  qryProductionPeople.Close;

  cbProductionPeople.ItemIndex := cbProductionPeople.Properties.Items.IndexOf(pctUser.UserID);

  qryProductionSalesSummary.Close;
  qryProductionSalesSummary.Open();

  qryPCOs.Close;
  qryPCOs.Open();
end;

procedure TfrmPctToday.ProductSalesDashBoard;
begin
  LoadProductSalesReps;
  RefreshAnnouncement;
end;

procedure TfrmPctToday.PSMDashBoard;
begin
  qryPSM.Close;
  qryPSM.Open();

  qryPSMFollowUps.Close;
  qryPSMFollowUps.Open();

  qryJobAudit.Close;
  qryJobAudit.Open();

  qryProductionSalesSummary.Close;
  qryProductionSalesSummary.Open();
end;

procedure TfrmPctToday.btnCSRefreshDataClick(Sender: TObject);
begin
  inherited;
  SalesDashBoard;
end;

procedure TfrmPctToday.btnRequestForActionCIClick(Sender: TObject);
var
  frmRequestForAction: TfrmRequestForAction;
  rfaUserID: String;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  If Length(self.sSelectedDashboardUser) = 0 then
    rfaUserID := gasBinder.UserID
  else
    rfaUserID := sSelectedDashboardUser;

  frmRequestForAction := TfrmRequestForAction.Create(self);
  try
    frmRequestForAction.WOID := -1;
    frmRequestForAction.UserID := rfaUserID;
    frmRequestForAction.ShowModal;
  finally
    frmRequestForAction.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.btnRequestForActionClick(Sender: TObject);
var
  frmRequestForAction: TfrmRequestForAction;
  rfaUserID: String;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  If Length(self.sSelectedDashboardUser) = 0 then
    rfaUserID := gasBinder.UserID
  else
    rfaUserID := sSelectedDashboardUser;

  frmRequestForAction := TfrmRequestForAction.Create(self);
  try
    frmRequestForAction.WOID := -1;
    frmRequestForAction.UserID := rfaUserID;
    frmRequestForAction.ShowModal;
  finally
    frmRequestForAction.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.btnRequestDoorSampleClick(Sender: TObject);
var
  frmDoorSampleForm: TfrmDoorSampleForm;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmDoorSampleForm :=  TfrmDoorSampleForm.Create(self);
  try
    frmDoorSampleForm.ShowModal;
  finally
    frmDoorSampleForm.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPctToday.btnAMNewBusinessClick(Sender: TObject);
var
  frmBusinessSearch: TfrmBusinessSearch;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmBusinessSearch := TfrmBusinessSearch.Create(Self);
  try
    frmBusinessSearch.UserID := gasBinder.UserID;
    frmBusinessSearch.ShowModal;
    frmBusinessSearch.Show;
  finally
    frmBusinessSearch.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.btnNewHiresDEFClick(Sender: TObject);
var
  frmNewEmployeeRequest: TfrmNewEmployeeRequest;
begin
  inherited;
  frmNewEmployeeRequest := TfrmNewEmployeeRequest.Create(self);
  try
    frmNewEmployeeRequest.UserID := gasBinder.UserID;
    frmNewEmployeeRequest.Showmodal;
  finally
    frmNewEmployeeRequest.Release;
    HasNewHire(gasBinder.UserID);
  end;
end;

procedure TfrmPctToday.btnNewJobClick(Sender: TObject);
var
  frmPossibleDups: TfrmPossibleDups;
begin
  inherited;
  if sSelectedDashboardUser = '' then
  begin
    MessageDlg('             Unable to locate your Sales Initials. ' +#13+#10
                + 'Please login with a Sales Rep account and try again.',
                mtInformation, [mbOK],0);
    exit;
  end;

  Screen.Cursor := crHourGlass;
  if sSelectedDashboardUser = 'PD' then
  begin
    with frmJobNumRequest do
    begin
      frmJobNumRequest.sSelectedDashboardUser := self.sSelectedDashboardUser;
      frmJobNumRequest.bNewJob := True;
      frmJobNumRequest.bIsAddOn := False;
      frmJobNumRequest.ShowModal;
    end;
  end
  else
  begin
    frmPossibleDups := TfrmPossibleDups.Create(self);
    try
      frmPossibleDups.DashboardUser := self.sSelectedDashboardUser;
      frmPossibleDups.UserID := gasBinder.UserID;
      frmPossibleDups.ShowModal;
    finally
      frmPossibleDups.Release;
    end;
  end;

  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.btnAddOnClick(Sender: TObject);
var
  frmJobAddOn: TfrmJobAddOn;
  FNewJobID: integer;
begin
  inherited;
  if sSelectedDashboardUser = '' then
  begin
    MessageDlg('             Unable to locate your Sales Initials. ' +#13+#10
                + 'Please login with a Sales Rep account and try again.',
                mtInformation, [mbOK],0);
    exit;
  end;

  Screen.Cursor := crHourGlass;
  frmJobAddOn := TfrmJobAddOn.Create(Self);
  try
    frmJobAddOn.UserID := gasBinder.UserID;
    frmJobAddOn.ShowModal;
  finally
    FNewJobID := frmJobAddOn.NewJobID;
    frmJobAddOn.Release;
  end;
end;

procedure TfrmPctToday.btnRequestCustomFinishClick(Sender: TObject);
var
  frmCustomFinishRequest: TfrmCustomFinishRequest;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmCustomColorRequest := TfrmCustomColorRequest.Create(Self);
  try
    frmCustomColorRequest.UserID := gasBinder.UserID;
    frmCustomColorRequest.ShowModal;
  finally
    frmCustomColorRequest.Release;
  end;
  Screen.Cursor := crDefault;
  if cxPageControl1.ActivePageIndex = 2 then btnCSRefreshData.Click;
end;

procedure TfrmPctToday.xpBarOutsideServicesItems0Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmCustomerService.exe'  + ' Key=pctToday'
       + ' SecLvl='+ IntToStr(pctUser.SecLvl)
       + ' User=' + pctUser.UserID
       + ' AutoUpdate=True'
       + ' PAGE=WORKORDER',  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarOutsideServicesItems12Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmMasterWorkOrderGrid.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'   ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarOutsideServicesItems6Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmInstallTaskTracking.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarOutsideServicesItems13Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmCSTechnicianCalendar.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'   ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarOutsideServicesItems3Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmInstallersSchedule.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'   ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarOutsideServicesItems1Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmDeliverySchedule.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarOutsideServicesItems2Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmInstallSchedule.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarOutsideServicesItems4Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmScorecard.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'   ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarOutsideServicesItems5Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmOutsideServices.exe'  + ' Key=pctToday'
       + ' SecLvl='+ IntToStr(pctUser.SecLvl)
       + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarOutsideServicesItems7Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmTimeCards.exe'  + ' Key=pctToday'
       + ' SecLvl='+ IntToStr(pctUser.SecLvl)
       + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarOutsideServicesItems8Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmExportOpenWO.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarOutsideServicesItems9Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmImportScanned.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarOutsideServicesItems10Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmProcessWOScanned.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'   ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarOutsideServicesItems11Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmPreWalks.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'   ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarPDSItems0Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmAccountManager.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'   ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarPDSItems11Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmSSProducts.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'   ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarPDSItems12Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmShowroomLocations.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'   ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarPDSItems14Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmVendor.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'   ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarPDSItems15Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmWindowCoveringTracking.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'   ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarPDSItems13Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmTLProducts.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'   ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarPDSItems16Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmWDProducts.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'   ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarPDSItems4Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmCPProducts.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'   ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarPDSItems1Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmApplianceInventory.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'   ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarPDSItems2Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmApplianceCatalog.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'   ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarPDSItems3Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmApplianceTracking.exe'  + ' Key=pctToday'
       + ' SecLvl='+ IntToStr(pctUser.SecLvl)
       + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarPDSItems5Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmFloorTracking.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'   ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarPDSItems6Click(Sender: TObject);
begin
  inherited;
  ExecuteApp('.\modules\gmPDSCustomers.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'   ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarPDSItems7Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmDesignServiceTracking.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'   ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarPDSItems8Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmOperations.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'   ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarPDSItems9Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmProductProcessImprovement.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'   ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarPDSItems10Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmShowroomMeeting.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'   ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarReportsItems0Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmReports.exe'  + ' Key=pctToday'
       + ' User=' + pctUser.UserID
       + ' AutoUpdate=True',  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarReportsItems1Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmExecReports.exe'  + ' Key=pctToday'
       + ' User=' + pctUser.UserID
       + ' Executive=True'
       + ' AutoUpdate=True',  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarSalesItems0Click(Sender: TObject);
var
  sAdminMode: String;
begin
  inherited;
  sAdminMode:= '';
  if (gasBinder.UserID = 'Paul') or (gasBinder.UserID = 'DavidT') or (gasBinder.UserID = 'Dennis') then
    sAdminMode:= 'AdminMode';
  screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmLeads.exe'  + ' Key=pctToday'
       + ' SecLvl='+ IntToStr(pctUser.SecLvl)
       + ' User=' + pctUser.UserID
       + ' AutoUpdate=True '
       + sAdminMode ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarSalesItems10Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmProductGFCIssues.exe'  + ' Key=pctToday'
       + ' SecLvl='+ IntToStr(pctUser.SecLvl)
       + ' User=' + pctUser.UserID
       + ' AutoUpdate=True '       ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarSalesItems11Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmDeliveryForecast.exe'  + ' Key=pctToday'
       + ' SecLvl='+ IntToStr(pctUser.SecLvl)
       + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarSalesItems12Click(Sender: TObject);
begin
  inherited;
  ExecuteApp('.\modules\gmSalesOpenTasks.exe'  + ' Key=pctToday'
       + ' SecLvl='+ IntToStr(pctUser.SecLvl)
       + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarSalesItems13Click(Sender: TObject);
begin
  inherited;
  ExecuteApp('.\modules\gmCustomFinishes.exe'  + ' Key=pctToday'
       + ' SecLvl='+ IntToStr(pctUser.SecLvl)
       + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarSalesItems14Click(Sender: TObject);
begin
  inherited;
  ExecuteApp('.\modules\gmSampleDoors.exe'  + ' Key=pctToday'
       + ' SecLvl='+ IntToStr(pctUser.SecLvl)
       + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarSalesItems15Click(Sender: TObject);
begin
  inherited;
  ExecuteApp('.\modules\gmFrontDesk.exe'  + ' Key=pctToday'
       + ' SecLvl='+ IntToStr(pctUser.SecLvl)
       + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;

end;

procedure TfrmPctToday.xpBarSalesItems16Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmHardwareProducts.exe'  + ' Key=pctToday'
       + ' SecLvl='+ IntToStr(pctUser.SecLvl)
       + ' User=' + pctUser.UserID
       + ' AutoUpdate=True '     ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarSalesItems1Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmProdSchedule.exe'  + ' Key=pctToday'
       + ' SecLvl='+ IntToStr(pctUser.SecLvl)
       + ' User=' + pctUser.UserID
       + ' AutoUpdate=True '     ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarSalesItems2Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmManagedSelector.exe'  + ' Key=pctToday'
       + ' SecLvl='+ IntToStr(pctUser.SecLvl)
       + ' User=' + pctUser.UserID
       + ' AutoUpdate=True '    ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarSalesItems3Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmCustomApps.exe'  + ' Key=pctToday'
       + ' SecLvl='+ IntToStr(pctUser.SecLvl)
       + ' User=' + pctUser.UserID
       + ' AutoUpdate=True '     ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarSalesItems4Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmDesEngSched.exe'  + ' Key=pctToday'
       + ' SecLvl='+ IntToStr(pctUser.SecLvl)
       + ' User=' + pctUser.UserID
       + ' AutoUpdate=True' ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarSalesItems5Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmSalesEngineering.exe'  + ' Key=pctToday'
       + ' SecLvl='+ IntToStr(pctUser.SecLvl)
       + ' User=' + pctUser.UserID
       + ' AutoUpdate=True'      ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarSalesItems6Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmOptionsPricing.exe'  + ' Key=pctToday'
       + ' SecLvl='+ IntToStr(pctUser.SecLvl)
       + ' User=' + pctUser.UserID
       + ' AutoUpdate=True '  ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarSalesItems7Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmProductCatalog.exe'  + ' Key=pctToday'
       + ' SecLvl='+ IntToStr(pctUser.SecLvl)
       + ' User=' + pctUser.UserID
       + ' AutoUpdate=True '  ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarSalesItems8Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmSalesIssues.exe'  + ' Key=pctToday'
       + ' SecLvl='+ IntToStr(pctUser.SecLvl)
       + ' User=' + pctUser.UserID
       + ' AutoUpdate=True '  ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarSalesItems9Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmProductMeasureIssues.exe'  + ' Key=pctToday'
       + ' SecLvl='+ IntToStr(pctUser.SecLvl)
       + ' User=' + pctUser.UserID
       + ' AutoUpdate=True '  ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarITItems0Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  try
    ExecuteApp('.\modules\gmHelpDesk.exe'  + ' Key=pctToday'
         + ' SecLvl='+ IntToStr(pctUser.SecLvl)
         + ' User=' + pctUser.UserID
         + ' AutoUpdate=True'      ,  LOCAL_APP_FOLDER);
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPctToday.xpBarITItems1Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  try
    ExecuteApp('.\modules\gmITAssetsV2.exe'  + ' Key=pctToday'
         + ' SecLvl='+ IntToStr(pctUser.SecLvl)
         + ' User=' + pctUser.UserID
         + ' AutoUpdate=True'    ,  LOCAL_APP_FOLDER);
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPctToday.xpBarITItems2Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  try
    ExecuteApp('.\modules\gmtagURIT.exe'  + ' Key=pctToday'
         + ' SecLvl='+ IntToStr(pctUser.SecLvl)
         + ' User=' + pctUser.UserID
         + ' AutoUpdate=True'    ,  LOCAL_APP_FOLDER);
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPctToday.xpBarITItems3Click(Sender: TObject);
begin
  inherited;
  pcNavBars.ActivePageIndex := 0;
end;

procedure TfrmPctToday.xpBarITToolsDocumentManagement(Sender: TObject);
begin
  inherited;
  ShowStatusMsg('Now executing ' + TJvXPBarItem(Sender).Caption);
  screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmDocManagement.exe'  + ' Key=pctToday'
       + ' SecLvl='+ IntToStr(pctUser.SecLvl)
       + ' User=' + pctUser.UserID
       + ' AutoUpdate=True'
       + ' dbServer=' + dmgasBinder.sServer, LOCAL_APP_FOLDER);
//       + ' dbServer=' + dmPctToday.sServer, LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
  ShowStatusMsg('');
end;

procedure TfrmPctToday.edtFindAppKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (Length(TEdit(Sender).Text) > 0) then
  begin
    SelectNavBarItemByCaption(dxNavBar1, TEdit(Sender).Text);
  end;
end;

procedure TfrmPctToday.EditELTNotes(const aYear, aWeekNumber, aELTID: integer);
var
  frmEditELTInfo: TfrmEditELTInfo;
begin
  frmEditELTInfo :=  TfrmEditELTInfo.Create(self);
  try
    frmEditELTInfo.Year := aYear;
    frmEditELTInfo.WeekNumber := aWeekNumber;
    frmEditELTInfo.ELTID := aELTID;
    frmEditELTInfo.UserID := gasBinder.UserID;
    frmEditELTInfo.ShowModal;
  finally
    frmEditELTInfo.Release;
  end;
end;

procedure TfrmPctToday.EditNotes1Click(Sender: TObject);
begin
  inherited;
  EditELTNotes(FYear, FWeekNumber, 8);
  GetELTProductionSales(FYear,FWeekNumber);
end;

procedure TfrmPctToday.EditNotes2Click(Sender: TObject);
begin
  inherited;
  EditELTNotes(FYear, FWeekNumber, 2);
  GetELTCustomSales(FYear,FWeekNumber);
end;

procedure TfrmPctToday.EditNotes3Click(Sender: TObject);
begin
  inherited;
  EditELTNotes(FYear, FWeekNumber, 1);
  GetELTAccounting(FYear,FWeekNumber);
end;

procedure TfrmPctToday.EditNotes4Click(Sender: TObject);
begin
  inherited;
  EditELTNotes(FYear, FWeekNumber, 6);
  GetELTMFG(FYear,FWeekNumber);
end;

procedure TfrmPctToday.EditNotes5Click(Sender: TObject);
begin
  inherited;
  EditELTNotes(FYear, FWeekNumber, 5);
  GetELTIT(FYear,FWeekNumber);
end;

procedure TfrmPctToday.EditNotes6Click(Sender: TObject);
begin
  inherited;
  EditELTNotes(FYear, FWeekNumber, 3);
  GetELTOperations(FYear,FWeekNumber);
end;

procedure TfrmPctToday.EditNotes7Click(Sender: TObject);
begin
  inherited;
  EditELTNotes(FYear, FWeekNumber, 4);
  GetELTHR(FYear,FWeekNumber);
end;

procedure TfrmPctToday.EditNotes8Click(Sender: TObject);
begin
  inherited;
  EditELTNotes(FYear, FWeekNumber, 7);
  GetELTOutSideServices(FYear,FWeekNumber);
end;

procedure TfrmPctToday.ExecuteApp(sAppName, sPath: String);
var
  sPswrd, sColSec, sCommandLine, sAppName1: String;
  AssExc: TAssocExec;
  sAppType: String;
begin
  try
    with frmProgress do
    begin
      frmProgress := TfrmProgress.Create(application);
      frmProgress.Update;
      frmProgress.lblCaption.Caption := 'Executing... ';// + ExtractFilePath(sAppName);
      frmProgress.lblStatement.Caption := '';
      frmProgress.ProgressBar.Visible := false;
      frmProgress.btnCancel.Visible := False;
      frmProgress.Show;
    end;    // with
    Application.ProcessMessages;

    if Pos('.exe',sAppName) > 0 then sAppName1:= LeftStr(sAppName, Pos('.exe', sAppName) + 3);

    if pos('.\', sAppName1) = 1 then
    begin
      sAppName1:= RightStr(sAppName1, Length(sAppName1) - 2);
      sAppName1:= ExtractFilePath(Application.ExeName) + sAppName1;
    end;

    if Length(sPath) > 0 then
    begin
      frmProgress.lblStatement.Caption := '  this is a pctToday Module';
      sAppType := 'MOD';
    end
    else
    begin
      frmProgress.lblStatement.Caption := '  this is an external application...';
      sAppType := 'EXE';
    end;
    frmProgress.Update;

    frmProgress.lblStatement.Caption := 'Logging into ' + ExtractFileName(sAppName1);
    frmProgress.Update;
    with dmGasBinder.tblUsers do
    begin
      Locate('UserID',gasBinder.UserID, [loCaseInsensitive]);
      sPswrd  := FieldByName('Password').AsString;
      sColSec := FieldByName('AllowedCols').AsString;
    end;    // with
    frmProgress.Update;
    Application.ProcessMessages;

    // path is not blank, it's a module get it from the app's table
    if sAppType = 'MOD' then
    begin
      if Pos('\',sAppName1) < 1 then sAppName1 := sPath + sAppName1;

      if (not FileExists(sAppName1)) then
      begin
        frmProgress.lblCaption.Caption:= 'Update Required';
        frmProgress.lblStatement.Caption:= 'Getting latest version of ' + ExtractFileName(sAppName1);
        frmProgress.Show;
        GELTatestAppVersion(sAppName); //calls gasGUM, which will execute the app.
//        AppLog.Msg := '  Update required for ' + ExtractFileName(sAppName1);
        exit;
      end;

      frmProgress.Update;
      Application.ProcessMessages;
      sAppName1 := ExtractFileName(sAppName1);

      with jvCreateProcess do
      begin
        // is this a Legacy MPCS module?
        if Copy(sAppName, Pos('.', sAppName)+1, Length(sAppName)) = 'mdb' then
            sCommandLine := '''\program Files\Microsoft office\Office10\MSACCESS.EXE\'' ' + sPath + sAppName
        else
            sCommandLine := sAppName;

        // execute the app
        frmProgress.Update;
        Application.ProcessMessages;
//        AppLog.Msg := '  Executing: ['+ sCommandLine + ']';
        jvCreateProcess.Commandline  := sCommandLine;
        jvCreateProcess.CurrentDirectory := sPath;
        WaitForTerminate := False;
        jvCreateProcess.Run;
        Application.ProcessMessages;
        frmProgress.Update;
      end; // with createprocess
    end // if sPath = ''
    // path was not specified... run external application
    else
    begin
      sCommandLine := sAppName;       // retrieve commandline
      //DEPT APPS: retrieve path to application
      sPath := '';
      with dmPctToday.qrySearch do
      begin
        Close;
        Sql.Clear;
        Sql.Add('Select * from pctToday.dbo.DeptApps where DeptID='+IntToStr(pctUser.DeptID)+' And AppID='''+sAppName+'''');
        Open;
        if RecordCount = 1 then sPath := FieldByName('Path').AsString;
        Sql.Clear;
        Close;
      end;

      if (sPath = '') or (sPath = NULL) then
        sPath := ExtractFilePath(sAppName);

      // if file is not executable, check for windows registered application
      sPswrd := UpperCase(ExtractFileExt(sAppName));
      if sPswrd <> '.EXE' then
      begin
        AssExc := TAssocExec.Create(nil);
        if sCommandLine = '' then
          sCommandLine := sAppName;
        AssExc.FileName := sPath + sCommandLine;
        AssExc.Execute;
        FreeAndNil(AssExc);
        Exit;
      end
      // execute application
      else
      begin
        with jvCreateProcess do
        begin
          Application.ProcessMessages;
          frmProgress.Update;
          if sCommandLine = '' then
            sCommandLine := sAppName;
          if UpperCase(sPath) <> UpperCase(ExtractFilePath(sCommandLine))  then
            jvCreateProcess.CommandLine      := sPath + '\' + sCommandLine
          else
            jvCreateProcess.CommandLine := sCommandLine;
          jvCreateProcess.CurrentDirectory := sPath;
          jvCreateProcess.WaitForTerminate := False;
          jvCreateProcess.Run;
          Application.ProcessMessages;
          frmProgress.Update;
        end;
      end;
    end;
    Application.ProcessMessages;
    frmProgress.Update;
  finally
    frmProgress.Close;
    FreeAndNil(frmProgress);
  end;  // try/except
end;

procedure TfrmPctToday.Expand1Click(Sender: TObject);
begin
  inherited;
  tvHelpdesk.DataController.Groups.FullExpand;
end;

procedure TfrmPctToday.ExpandAll1Click(Sender: TObject);
begin
  inherited;
  ExpandNavBar;
end;

procedure TfrmPctToday.ExpandNavBar;
begin
  dxNavBar1.OptionsBehavior.Common.AllowExpandAnimation := False;
  for var I := 0 to dxNavBar1.Groups.Count - 1 do
  begin
    dxNavBar1.Groups[i].Expanded := True;
  end;
  dxNavBar1.OptionsBehavior.Common.AllowExpandAnimation := True;
  dxNavBar1.MakeGroupVisible(dxNavBar1.Groups[0]);
end;

procedure TfrmPctToday.ExtractLogInfo(const aFilename: String);
var
  LH: THandle;
  LFDate: Integer;
  sModDate: String;
  dtModDate: TDateTime;
begin
  { Open a file. }
  LH := FileOpen(aFilename, fmOpenRead);
  { Get the date from the file. }
  LFDate := FileGetDate(LH);
  dtModDate := FileDateToDateTime(LFDate);
  sModDate:= DateTimeToStr(dtModDate);
  { Close the file. }
  FileClose(LH);
  memLogs.Insert;
  memLogs.FieldByName('LogName').AsString := ExtractFileName(aFileName);
  memLogs.FieldByName('DateLastModified').AsDateTime := dtModDate;
  memLogs.Post;
end;

procedure TfrmPctToday.memDashboardSalesEditing(Sender: TObject;
  var CanEdit: Boolean);
begin
  inherited;
{  CanEdit := False;{***}
end;

procedure TfrmPctToday.memDashboardSalesKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  ResetREStatus(true);
end;

procedure TfrmPctToday.MenuItem1Click(Sender: TObject);
begin
  inherited;
  qryMobile.Close;
  qryMobile.Open();
end;

procedure TfrmPctToday.MenuItem2Click(Sender: TObject);
begin
  inherited;
  qryMTO.Close;
  qryMTO.Open();
end;

procedure TfrmPctToday.MenuItem3Click(Sender: TObject);
begin
  inherited;
  tvProgram.DataController.Groups.FullExpand;
end;

procedure TfrmPctToday.MenuItem4Click(Sender: TObject);
begin
  inherited;
  tvProgram.DataController.Groups.FullCollapse;
end;

procedure TfrmPctToday.mitmAboutClick(Sender: TObject);
begin
  inherited;
end;

// shutdown the application
procedure TfrmPctToday.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  jvXPBarContainer.Enabled := False;  // disable menu controls
  pnlPCTTodayHome.Enabled  := False;  // disable today controls
  gasBinder.SecurityShutdown;
//  action := caFree;
end;


procedure TfrmPctToday.xpBarAccountingItems0Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmAccounting.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarAccountingItems10Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmPurchasingItems.exe'  + ' Key=pctToday'
       + ' SecLvl='+ IntToStr(pctUser.SecLvl)
       + ' User=' + pctUser.UserID
       + ' AutoUpdate=True'  ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarAccountingItems1Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmMTO.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarAccountingItems2Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmPurchasing.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarAccountingItems3Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmPrecisionMerchandise.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarAccountingItems4Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmPurchaseOrders.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarAccountingItems5Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmTaxUploader.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarAccountingItems6Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmSubscriptions.exe'  + ' Key=pctToday'
       + ' SecLvl='+ IntToStr(pctUser.SecLvl)
       + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarAccountingItems7Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmWIP.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarAccountingItems8Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmBuilderBillingProfiles.exe'  + ' Key=pctToday'
       + ' SecLvl='+ IntToStr(pctUser.SecLvl)
       + ' User=' + pctUser.UserID
       + ' AutoUpdate=True'  ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarAccountingItems9Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmCabinetPurchaseOrders.exe'  + ' Key=pctToday'
       + ' SecLvl='+ IntToStr(pctUser.SecLvl)
       + ' User=' + pctUser.UserID
       + ' AutoUpdate=True'  ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarAdminItems0Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmCityEditor.exe'  + ' Key=pctToday'
       + ' SecLvl='+ IntToStr(pctUser.SecLvl)
       + ' User=' + pctUser.UserID
       + ' AutoUpdate=True'  ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarAdminItems1Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmCalendar.exe'  + ' Key=pctToday'
       + ' SecLvl='+ IntToStr(pctUser.SecLvl)
       + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarAdminItems2Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmProductLineAudit.exe'  + ' Key=pctToday'
       + ' SecLvl='+ IntToStr(pctUser.SecLvl)
       + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarAdminItems3Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmPickfromLists.exe'  + ' Key=pctToday'
       + ' SecLvl='+ IntToStr(pctUser.SecLvl)
       + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarAdminItems4Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmProductionJobsDataEntry.exe'  + ' Key=pctToday'
       + ' SecLvl='+ IntToStr(pctUser.SecLvl)
       + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarAdminItems5Click(Sender: TObject);
begin
  inherited;
  ExecuteApp('.\modules\gmSubscriptions.exe'  + ' Key=pctToday'
       + ' SecLvl='+ IntToStr(pctUser.SecLvl)
       + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarAdminItems6Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmCabinetContractChanges.exe'  + ' Key=pctToday'
       + ' SecLvl='+ IntToStr(pctUser.SecLvl)
       + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarAdminItems7Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmFinalizeCabinetJobs.exe'  + ' Key=pctToday'
       + ' SecLvl='+ IntToStr(pctUser.SecLvl)
       + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarArchiveItems0Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmCustomMaterialRequest.exe'  + ' Key=pctToday'
       + ' SecLvl='+ IntToStr(pctUser.SecLvl)
       + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarArchiveItems1Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmProducts.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'   ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarArchiveItems2Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmMeasureSquareProducts.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'   ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarArchiveItems3Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmJobDataEntry.exe'  + ' Key=pctToday'
       + ' User=' + pctUser.UserID    ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarCompanyItems0Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmEmployeesDisc.exe'  + ' Key=pctToday'
    + ' SecLvl='+ IntToStr(pctUser.SecLvl)
    + ' User=' + pctUser.UserID
    + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarCompanyItems1Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSqlWait;
  if frmPolicyChangeLog = nil then
    frmPolicyChangeLog := TfrmPolicyChangeLog.Create(Self);

  with frmPolicyChangeLog do
  begin
    ShowModal;
  end;

  FreeandNil(frmPolicyChangeLog);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarCompanyItems2Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmDocumentViewer.exe'  + ' Key=pctToday'
       + ' User=' + pctUser.UserID ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarCompanyItems3Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmJobSearch.exe'  + ' Key=pctToday'
       + ' User=' + pctUser.UserID     ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarCompanyItems4Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmMTO.exe'  + ' Key=pctToday'
       + ' User=' + pctUser.UserID   ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarCompanyItems5Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmErrorReporting.exe'  + ' Key=pctToday'
       + ' User=' + pctUser.UserID   ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarCompanyItems6Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmSeatingChart.exe'  + ' Key=pctToday'
       + ' User=' + pctUser.UserID     ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarCompanyItems7Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmDocUpload.exe'  + ' Key=pctToday'
       + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarCompanyItems8Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmWorkFlows.exe'  + ' Key=pctToday'
    + ' SecLvl='+ IntToStr(pctUser.SecLvl)
    + ' User=' + pctUser.UserID
    + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarCompanyItems9Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmManagerEmployees.exe'  + ' Key=pctToday'
    + ' SecLvl='+ IntToStr(pctUser.SecLvl)
    + ' User=' + pctUser.UserID
    + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarHRItems0Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmEmployees.exe'  + ' Key=pctToday'
    + ' SecLvl='+ IntToStr(pctUser.SecLvl)
    + ' User=' + pctUser.UserID
    + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarHRItems1Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmCompanyEventDates.exe'  + ' Key=pctToday'
       + ' SecLvl='+ IntToStr(pctUser.SecLvl)
       + ' User=' + pctUser.UserID
       + ' AutoUpdate=True'
       + ' dbServer=' + dmgasBinder.sServer, LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarJobsEngrProcessScheduleClick(Sender: TObject);
begin
  inherited;
  screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmEngineeringLog.exe'  + ' Key=pctToday'
    + ' SecLvl='+ IntToStr(pctUser.SecLvl)
    + ' User=' + pctUser.UserID
    + ' AutoUpdate=True'
    + ' dbServer=' + dmgasBinder.sServer, LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarMarketingItems0Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmMarketing.exe'  + ' Key=pctToday'
    + ' SecLvl='+ IntToStr(pctUser.SecLvl)
    + ' User=' + pctUser.UserID
    + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarMarketingItems1Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmPermitLeads.exe'  + ' Key=pctToday'
       + ' SecLvl='+ IntToStr(pctUser.SecLvl)
       + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarMarketingItems2Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmCustomerSurveys.exe'  + ' Key=pctToday'
       + ' SecLvl='+ IntToStr(pctUser.SecLvl)
       + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarMarketingItems3Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmContactMgr.exe'  + ' Key=pctToday'
       + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarMarketingItems4Click(Sender: TObject);
begin
  inherited;
  screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmImportCleanPermits.exe'  + ' Key=pctToday'
       + ' SecLvl='+ IntToStr(pctUser.SecLvl)
       + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarMfgItems6Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmTraining.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'   ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarMfgItems4Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmSuggest.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'     ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarMfgItems1Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmMaintenance.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'   ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarMfgItems0Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmMfgQuantities.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'   ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarMfgItems7Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmMTO.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'   ,  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarMfgItems2Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmMTOItemsToGet.exe'  + ' Key=pctToday'
       + ' User=' + pctUser.UserID
       + ' AutoUpdate=True',  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarMfgItems5Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmShopErrors.exe'  + ' Key=pctToday'
       + ' User=' + pctUser.UserID
       + ' AutoUpdate=True',  LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarMfgItems8Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmWIP.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarMfgItems9Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmCalDoorProfiles.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarMfgItems3Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmEdgeBandingItemsToGet.exe'  + ' Key=pctToday'
     + ' SecLvl='+ IntToStr(pctUser.SecLvl)
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.xpBarToolsItems0Click(Sender: TObject);
begin
  inherited;
  frmLogin := TfrmLogin.Create(Application);
  with frmLogin do
  begin
    PasswordChange := True;
    ShowModal;
  end;    // with
  FreeAndNil(frmLogin)
end;

procedure TfrmPctToday.xpBarToolsItems3Click(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;
  ExecuteApp('.\modules\gmFlowChart.exe'  + ' Key=pctToday'
    + ' SecLvl='+ IntToStr(pctUser.SecLvl)
    + ' User=' + pctUser.UserID
    + ' AutoUpdate=True'  , LOCAL_APP_FOLDER);
  Screen.Cursor := crDefault;
end;

// call support central application
procedure TfrmPctToday.xpBarToolsSupportCentralClick(Sender: TObject);
begin
  inherited;
  // call support central application
  MessageBox(0, 'This interface is coming soon!', 'gasBinder Notice', MB_ICONINFORMATION or MB_OK);
end;


procedure TfrmPctToday.GetELTAccounting(const aYear, aWeekNumber: integer);
begin
  qryELTAccounting.Close;
  qryELTAccounting.ParamByName('Year').AsInteger := aYear;
  qryELTAccounting.ParamByName('WeekNumber').AsInteger := aWeekNumber;
  qryELTAccounting.Open();
end;

procedure TfrmPctToday.GetELTCustomSales(const aYear, aWeekNumber: integer);
begin
  qryELTCustomSales.Close;
  qryELTCustomSales.ParamByName('Year').AsInteger := aYear;
  qryELTCustomSales.ParamByName('WeekNumber').AsInteger := aWeekNumber;
  qryELTCustomSales.Open();
end;

procedure TfrmPctToday.GetELTHR(const aYear, aWeekNumber: integer);
begin
  qryELTHR.Close;
  qryELTHR.ParamByName('Year').AsInteger := aYear;
  qryELTHR.ParamByName('WeekNumber').AsInteger := aWeekNumber;
  qryELTHR.Open();
end;

procedure TfrmPctToday.GetELTIT(const aYear, aWeekNumber: integer);
begin
  qryELTIT.Close;
  qryELTIT.ParamByName('Year').AsInteger := aYear;
  qryELTIT.ParamByName('WeekNumber').AsInteger := aWeekNumber;
  qryELTIT.Open();
end;

procedure TfrmPctToday.GetELTMFG(const aYear, aWeekNumber: integer);
begin
  qryELTMFG.Close;
  qryELTMFG.ParamByName('Year').AsInteger := aYear;
  qryELTMFG.ParamByName('WeekNumber').AsInteger := aWeekNumber;
  qryELTMFG.Open();
end;

procedure TfrmPctToday.GetELTOperations(const aYear, aWeekNumber: integer);
begin
  qryELTOperations.Close;
  qryELTOperations.ParamByName('Year').AsInteger := aYear;
  qryELTOperations.ParamByName('WeekNumber').AsInteger := aWeekNumber;
  qryELTOperations.Open();
end;

procedure TfrmPctToday.GetELTOutsideServices(const aYear, aWeekNumber: integer);
begin
  qryELTOutsideServices.Close;
  qryELTOutsideServices.ParamByName('Year').AsInteger := aYear;
  qryELTOutsideServices.ParamByName('WeekNumber').AsInteger := aWeekNumber;
  qryELTOutsideServices.Open();
end;

procedure TfrmPctToday.GetELTProductionSales(const aYear, aWeekNumber: integer);
begin
  qryELTProductionSales.Close;
  qryELTProductionSales.ParamByName('Year').AsInteger := aYear;
  qryELTProductionSales.ParamByName('WeekNumber').AsInteger := aWeekNumber;
  qryELTProductionSales.Open();
end;

procedure TfrmPctToday.GetEvents;
var
  styColor : TcxStyle;
begin
  Screen.Cursor := crHourGlass;
  styColor := TcxStyle.Create(Self);
  qryCompanyAnnouncements.Close;
  qryCompanyAnnouncements.Open();
  try
    pcYear.Events.Clear;

    qryEvents.Close;
    qryEvents.Open();
    while not qryEvents.eof do
    begin
      with pcYear.Events.Add do
      begin
        Date := qryEvents.FieldByName('CalendarDays').AsDateTime;
        Hint := qryEvents.FieldByName('Description').AsString;
        styColor.Color := qryEvents.FieldByName('ColorHex').AsInteger;
        Color := styColor.Color;
      end;

      qryEvents.Next;
    end;

  finally
    Screen.Cursor := crDefault
  end;
end;

function TfrmPctToday.GETGPU: String;
const
  WbemUser = '';
  WbemPassword = '';
  WbemComputer = 'localhost';
  wbemFlagForwardOnly = $00000020;
var
  FSWbemLocator: OLEVariant;
  FWMIService: OLEVariant;
  FWbemObjectSet: OLEVariant;
  FWbemObject: OLEVariant;
  oEnum: IEnumvariant;
  iValue: LongWord;
begin
  try
    FSWbemLocator := CreateOleObject('WbemScripting.SWbemLocator');
    FWMIService := FSWbemLocator.ConnectServer(WbemComputer, 'root\CIMV2',
      WbemUser, WbemPassword);
    FWbemObjectSet := FWMIService.ExecQuery
      ('SELECT Name,PNPDeviceID  FROM Win32_VideoController', 'WQL',
      wbemFlagForwardOnly);
    oEnum := IUnknown(FWbemObjectSet._NewEnum) as IEnumvariant;
    while oEnum.Next(1, FWbemObject, iValue) = 0 do
    begin
      result := String(FWbemObject.Name);
      FWbemObject := Unassigned;
    end;
  except
  end;
end;

procedure TfrmPctToday.GELTatestAppVersion(sSentAppName: String);
var
  sAppName,
  sAppParams,
  sWorkingDirectory,
  sAppVer,
  sDBServer,
  sCommandLine: String;
  bWaitForTerminate: Boolean;
begin
  sAppParams:= 'AppParams="' + RightStr(sSentAppName, Length(sSentAppName) - Pos('.exe', sSentAppName) - 4) + '"';  //get parameter for app being called
  sAppName:= LeftStr(sSentAppName, Pos('.exe', sSentAppName) + 3);  //strip off parameters
  sWorkingDirectory:= ExtractFileDir(sAppName);
  if pos('.\', sWorkingDirectory) = 1 then begin
    sWorkingDirectory:= RightStr(sWorkingDirectory, Length(sWorkingDirectory) - 2);
    sWorkingDirectory:= '"'+ExtractFilePath(Application.ExeName) + sWorkingDirectory+'"';
  end;
  sAppName:= ExtractFileName(sAppName);                                          //strip off any blanks
  sDBServer:= 'dbServer=' + dmPctToday.sServer;
  with dmGASBinder.qrySearch do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM gasApps WHERE AppID = ''' + sAppName + ''' AND Active = 1');
    Open;
    if not Eof then
    begin
      sAppVer:= FieldByName('CurrentVersion').AsString;
    end
    else
    begin
      MessageDlg('Cannot find a current version of ' + sAppName + '. Please notify IT',
                 mtError, [mbOK], 0);
      exit;
    end;
  end;    // with

  sCommandLine := SHARED_APP_FOLDER + 'gasGUM.EXE AppID=' + sAppName + //debug
                    ' AppVer=' + sAppVer + ' AppDir=' + sWorkingDirectory +
                    ' AutoUpdate=True ' + sDBServer + ' ' + sAppParams;

  if ContainsText(GetEnvironmentVariable('userdomain'),'PCTINTERNAL') then
  else
    sCommandLine := StringReplace(sCommandLine,'PCT-FS1','Perseus.pds.local',[]);

  with JvCreateProcess do
  begin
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
end;

function TfrmPctToday.GetLayoutRadioButtonTag(Sender: TObject): Integer;
begin
  Result := 2;
end;

procedure TfrmPctToday.GetLegendColors;
begin
  lbHolidays.Style.Color := clWhite;
  lbPayDay.Style.Color := clWhite;
  lbCompanyShutdown.Style.Color := clWhite;
  lbMFGShutdown.Style.Color := clWhite;

  qryLegendColors.Close;
  qryLegendColors.Open();

  if qryLegendColors.Locate('Description','Holidays',[]) then
  begin
    lbHolidays.Style.Color := qryLegendColors.FieldByName('ColorHex').AsInteger;
  end;

  if qryLegendColors.Locate('Description','PayDay',[]) then
  begin
    lbPayDay.Style.Color := qryLegendColors.FieldByName('ColorHex').AsInteger;
  end;

  if qryLegendColors.Locate('Description','CompanyShutdown',[]) then
  begin
    lbCompanyShutdown.Style.Color := qryLegendColors.FieldByName('ColorHex').AsInteger;
  end;

  if qryLegendColors.Locate('Description','MFGShutdown',[]) then
  begin
    lbMFGShutdown.Style.Color := qryLegendColors.FieldByName('ColorHex').AsInteger;
  end;
  qryLegendColors.Close;
end;

function TfrmPctToday.GetMACAddress: TStringList;
var
  NCB: PNCB;
  Adapter: PAdapterStatus;
  RetCode: Ansichar;
  I: integer;
  Lenum: PlanaEnum;
  _SystemID: string;
begin
  Result := TStringList.create();
  _SystemID := '';
  Getmem(NCB, SizeOf(TNCB));
  Fillchar(NCB^, SizeOf(TNCB), 0);

  Getmem(Lenum, SizeOf(TLanaEnum));
  Fillchar(Lenum^, SizeOf(TLanaEnum), 0);

  Getmem(Adapter, SizeOf(TAdapterStatus));
  Fillchar(Adapter^, SizeOf(TAdapterStatus), 0);

  Lenum.Length    := chr(0);
  NCB.ncb_command := chr(NCBENUM);
  NCB.ncb_buffer  := Pointer(Lenum);
  NCB.ncb_length  := SizeOf(Lenum);
  RetCode         := Netbios(NCB);
  try
    i := 0;
    repeat
      Fillchar(NCB^, SizeOf(TNCB), 0);
      Ncb.ncb_command  := chr(NCBRESET);
      Ncb.ncb_lana_num := lenum.lana[I];
      RetCode          := Netbios(Ncb);

      Fillchar(NCB^, SizeOf(TNCB), 0);
      Ncb.ncb_command  := chr(NCBASTAT);
      Ncb.ncb_lana_num := lenum.lana[I];
      // Must be 16
      Ncb.ncb_callname := '*               ';

      Ncb.ncb_buffer := Pointer(Adapter);

      Ncb.ncb_length := SizeOf(TAdapterStatus);
      RetCode        := Netbios(Ncb);
      //---- calc _systemId from mac-address[2-5] XOR mac-address[1]...
      if (RetCode = chr(0)) or (RetCode = chr(6)) then
      begin
        _SystemId := IntToHex(Ord(Adapter.adapter_address[0]), 2) + '-' +
          IntToHex(Ord(Adapter.adapter_address[1]), 2) + '-' +
          IntToHex(Ord(Adapter.adapter_address[2]), 2) + '-' +
          IntToHex(Ord(Adapter.adapter_address[3]), 2) + '-' +
          IntToHex(Ord(Adapter.adapter_address[4]), 2) + '-' +
          IntToHex(Ord(Adapter.adapter_address[5]), 2);

        if (_SystemID <> '00-00-00-00-00-00') and (Result.IndexOf(_SystemID)=-1) then
         Result.add(_SystemId);
      end;
      Inc(i);
    until (I >= Ord(Lenum.Length));
  finally
   FreeMem(NCB);
   FreeMem(Adapter);
   FreeMem(Lenum);
  end;
end;

procedure TfrmPctToday.GetProductSalesData(const aSalesRep: String);
begin
  dmSalesDashBoard.qryPSQualSeries.Close;
  dmSalesDashBoard.qryPSBidSeries.Close;
  dmSalesDashBoard.qryPSSalesSeries.Close;
  dmSalesDashBoard.qryBidsDue.Close;
  dmSalesDashBoard.qryIssues.Close;
  dmSalesDashBoard.qryShowRoom.Close;
  dmSalesDashBoard.qryFinal.Close;
  dmSalesDashBoard.qryWeek.Close;
  dmSalesDashBoard.qryMonth.Close;
  dmSalesDashBoard.qryAudit.Close;

  dmSalesDashBoard.qryPSQualSeries.ParamByName('SalesRep').Value := aSalesRep;
  dmSalesDashBoard.qryPSBidSeries.ParamByName('SalesRep').Value := aSalesRep;
  dmSalesDashBoard.qryPSSalesSeries.ParamByName('SalesRep').Value := aSalesRep;
  dmSalesDashBoard.qryBidsDue.ParamByName('SalesRep').Value := aSalesRep;
  dmSalesDashBoard.qryIssues.ParamByName('SalesRep').Value := aSalesRep;
  dmSalesDashBoard.qryShowRoom.ParamByName('SalesRep').Value := aSalesRep;
  dmSalesDashBoard.qryFinal.ParamByName('SalesRep').Value := aSalesRep;
  dmSalesDashBoard.qryWeek.ParamByName('SalesRep').Value := aSalesRep;
  dmSalesDashBoard.qryMonth.ParamByName('SalesRep').Value := aSalesRep;
  dmSalesDashBoard.qryAudit.ParamByName('SalesRep').Value := aSalesRep;

  dmSalesDashBoard.qryPSQualSeries.Open;
  dmSalesDashBoard.qryPSBidSeries.Open;
  dmSalesDashBoard.qryPSSalesSeries.Open;
  dmSalesDashBoard.qryBidsDue.Open;
  dmSalesDashBoard.qryIssues.Open;
  dmSalesDashBoard.qryShowRoom.Open;
  dmSalesDashBoard.qryFinal.Open;
  dmSalesDashBoard.qryWeek.Open;
  dmSalesDashBoard.qryMonth.Open;
  dmSalesDashBoard.qryAudit.Open;
end;

function TfrmPctToday.GetSalesInitial(const aUserID: String): String;
begin
  Result := '';
  qryGetSalesInitial.Close;
  qryGetSalesInitial.ParamByName('UserID').AsString := aUserID;
  qryGetSalesInitial.Open;
  if qryGetSalesInitial.RecordCount = 1 then
  begin
    Result := qryGetSalesInitial.FieldByName('SalesRep').AsString;
  end;
  qryGetSalesInitial.Close;
end;

procedure TfrmPctToday.GetSalesRepPerformance;
var
  fPerc: real;
begin
  inherited;
  pnlBidGoalSalesRep.Caption := '';
  pnlSalesGoalSalesRep.Caption := '';
  pnlFinalizedGoalSalesRep.Caption := '';

  pnlBidGoalAmountSalesRep.Caption := '';
  pnlSalesGoalAmountSalesRep.Caption := '';
  pnlGFCAmountSalesRep.Caption := '';
  pnlFinalizedGoalAmountSalesRep.Caption := '';

  pnlBidActualAmountSalesRep.Caption := '';
  pnlSalesActualAmountSalesRep.Caption := '';
  pnlFinalizedActualAmountSalesRep.Caption := '';

  if cbPerformanceBySalesRep.Text <> 'Month' then
  else
  begin
    qryKPIs.Close;
    qryKPIs.ParamByName('SalesRep').AsString := cbSalesRepLookup.Text;
    qryKPIs.Open();
  end;

  qryPerformanceBySalesRep.Close;
  qryPerformanceBySalesRep.ParamByName('DateRange').AsString := cbPerformanceBySalesRep.Text;
  qryPerformanceBySalesRep.ParamByName('SalesRep').AsString := cbSalesRepLookup.Text;
  qryPerformanceBySalesRep.Open();
  qryPerformanceBySalesRep.First;
  if qryPerformanceBySalesRep.RecordCount > 0 then
  begin
    if qryPerformanceBySalesRep.FieldByName('Performance').AsString = 'Bid' then
    begin
      pnlBidActualAmountSalesRep.Caption := qryPerformanceBySalesRep.FieldByName('FormatAmount').AsString;

      if qryKPIs.Active then
      begin
        if cbPerformanceBySalesRep.Text = 'Week' then
          if qryKPIs.FieldByName('WeekBid').AsInteger = 0 then pnlBidGoalSalesRep.Caption := ''
          else
          begin
            fPerc :=
              (qryPerformanceBySalesRep.FieldByName('Amount').AsInteger / qryKPIs.FieldByName('WeekBid').AsInteger) * 100;
            pnlBidGoalAmountSalesRep.Caption := FormatFloat('$#,##0', qryKPIs.FieldByName('WeekBid').AsInteger);
          end;

        if cbPerformanceBySalesRep.Text = 'Month' then
          if qryKPIs.FieldByName('MonthBid').AsInteger = 0 then pnlBidGoalSalesRep.Caption := ''
          else
          begin
            fPerc :=
              (qryPerformanceBySalesRep.FieldByName('Amount').AsInteger / qryKPIs.FieldByName('MonthBid').AsInteger) * 100;
            pnlBidGoalAmountSalesRep.Caption := FormatFloat('$#,##0', qryKPIs.FieldByName('MonthBid').AsInteger);
          end;

        if cbPerformanceBySalesRep.Text = 'Quarter' then
          if qryKPIs.FieldByName('QuarterBid').AsInteger = 0 then pnlBidGoalSalesRep.Caption := ''
          else
          begin
            fPerc :=
              (qryPerformanceBySalesRep.FieldByName('Amount').AsInteger / qryKPIs.FieldByName('QuarterBid').AsInteger) * 100;
            pnlBidGoalAmountSalesRep.Caption := FormatFloat('$#,##0', qryKPIs.FieldByName('QuarterBid').AsInteger);
          end;

        if cbPerformanceBySalesRep.Text = 'Year' then
          if qryKPIs.FieldByName('YearBid').AsInteger = 0 then pnlBidGoalSalesRep.Caption := ''
          else
          begin
            fPerc :=
              (qryPerformanceBySalesRep.FieldByName('Amount').AsInteger / qryKPIs.FieldByName('YearBid').AsInteger) * 100;
            pnlBidGoalAmountSalesRep.Caption := FormatFloat('$#,##0', qryKPIs.FieldByName('YearBid').AsInteger);
          end;

        pnlBidGoalSalesRep.Caption := FormatFloat('#,##0', fPerc) + '%';
      end;
    end;
    qryPerformanceBySalesRep.Next;
    if qryPerformanceBySalesRep.Eof then exit;

    if qryPerformanceBySalesRep.FieldByName('Performance').AsString = 'Sales' then
    begin
      pnlSalesActualAmountSalesRep.Caption := qryPerformanceBySalesRep.FieldByName('FormatAmount').AsString;

      if qryKPIs.Active then
      begin
        if cbPerformanceBySalesRep.Text = 'Week' then
          if qryKPIs.FieldByName('WeekSales').AsInteger = 0 then pnlSalesGoalSalesRep.Caption := ''
          else
          begin
            fPerc :=
              (qryPerformanceBySalesRep.FieldByName('Amount').AsInteger / qryKPIs.FieldByName('WeekSales').AsInteger) * 100;
            pnlSalesGoalAmountSalesRep.Caption := FormatFloat('$#,##0', qryKPIs.FieldByName('WeekSales').AsInteger);
          end;


        if cbPerformanceBySalesRep.Text = 'Month' then
          if qryKPIs.FieldByName('MonthSales').AsInteger = 0 then pnlSalesGoalSalesRep.Caption := ''
          else
          begin
            fPerc :=
              (qryPerformanceBySalesRep.FieldByName('Amount').AsInteger / qryKPIs.FieldByName('MonthSales').AsInteger) * 100;
            pnlSalesGoalAmountSalesRep.Caption := FormatFloat('$#,##0', qryKPIs.FieldByName('MonthSales').AsInteger);
          end;

        if cbPerformanceBySalesRep.Text = 'Quarter' then
          if qryKPIs.FieldByName('QuarterSold').AsInteger = 0 then pnlSalesGoalSalesRep.Caption := ''
          else
          begin
            fPerc :=
              (qryPerformanceBySalesRep.FieldByName('Amount').AsInteger / qryKPIs.FieldByName('QuarterSold').AsInteger) * 100;
            pnlSalesGoalAmountSalesRep.Caption := FormatFloat('$#,##0', qryKPIs.FieldByName('QuarterSold').AsInteger);
          end;

        if cbPerformanceBySalesRep.Text = 'Year' then
          if qryKPIs.FieldByName('YearSold').AsInteger = 0 then pnlSalesGoalSalesRep.Caption := ''
          else
          begin
            fPerc :=
              (qryPerformanceBySalesRep.FieldByName('Amount').AsInteger / qryKPIs.FieldByName('YearSold').AsInteger) * 100;
            pnlSalesGoalAmountSalesRep.Caption := FormatFloat('$#,##0', qryKPIs.FieldByName('YearSold').AsInteger);
          end;

        pnlSalesGoalSalesRep.Caption := FormatFloat('#,##0', fPerc) + '%';
      end;
    end;
    qryPerformanceBySalesRep.Next;
    if qryPerformanceBySalesRep.Eof then exit;
    if qryPerformanceBySalesRep.FieldByName('Performance').AsString = 'GFC' then
    begin
      pnlGFCAmountSalesRep.Caption := qryPerformanceBySalesRep.FieldByName('FormatAmount').AsString;
    end;
    qryPerformanceBySalesRep.Next;
    if qryPerformanceBySalesRep.Eof then exit;

    if qryPerformanceBySalesRep.FieldByName('Performance').AsString = 'Finalized' then
    begin
      pnlFinalizedActualAmountSalesRep.Caption := qryPerformanceBySalesRep.FieldByName('FormatAmount').AsString;

      if qryKPIs.Active then
      begin
        if cbPerformanceBySalesRep.Text = 'Week' then
          if qryKPIs.FieldByName('WeekFinalized').AsInteger = 0 then pnlFinalizedGoalSalesRep.Caption := ''
          else
          begin
            fPerc :=
              (qryPerformanceBySalesRep.FieldByName('Amount').AsInteger / qryKPIs.FieldByName('WeekFinalized').AsInteger) * 100;
            pnlFinalizedGoalAmountSalesRep.Caption := FormatFloat('$#,##0', qryKPIs.FieldByName('WeekFinalized').AsInteger);
          end;

        if cbPerformanceBySalesRep.Text = 'Month' then
          if qryKPIs.FieldByName('MonthFinalized').AsInteger = 0 then pnlFinalizedGoalSalesRep.Caption := ''
          else
          begin
            fPerc :=
              (qryPerformanceBySalesRep.FieldByName('Amount').AsInteger / qryKPIs.FieldByName('MonthFinalized').AsInteger) * 100;
            pnlFinalizedGoalAmountSalesRep.Caption := FormatFloat('$#,##0', qryKPIs.FieldByName('MonthFinalized').AsInteger);
          end;

        if cbPerformanceBySalesRep.Text = 'Quarter' then
          if qryKPIs.FieldByName('QuarterFinalized').AsInteger = 0 then pnlFinalizedGoalSalesRep.Caption := ''
          else
          begin
            fPerc :=
              (qryPerformanceBySalesRep.FieldByName('Amount').AsInteger / qryKPIs.FieldByName('QuarterFinalized').AsInteger) * 100;
            pnlFinalizedGoalAmountSalesRep.Caption := FormatFloat('$#,##0', qryKPIs.FieldByName('QuarterFinalized').AsInteger);
          end;

        if cbPerformanceBySalesRep.Text = 'Year' then
          if qryKPIs.FieldByName('YearFinalized').AsInteger = 0 then pnlFinalizedGoalSalesRep.Caption := ''
          else
          begin
            fPerc :=
              (qryPerformanceBySalesRep.FieldByName('Amount').AsInteger / qryKPIs.FieldByName('YearFinalized').AsInteger) * 100;
            pnlFinalizedGoalAmountSalesRep.Caption := FormatFloat('$#,##0', qryKPIs.FieldByName('YearFinalized').AsInteger);
          end;
        pnlFinalizedGoalSalesRep.Caption := FormatFloat('#,##0', fPerc) + '%';
      end;

    end;
    qryPerformanceBySalesRep.Close;
  end;
end;

procedure TfrmPctToday.GotDictionary;
var
  localPath: String;
begin
  localPath := ExtractFilePath(Application.ExeName);
  if not(TDirectory.Exists(localPath+'Dictionary')) then
  begin
    if TDirectory.Exists(SHARED_APP_FOLDER+'pctToday\Dictionary\') then
    begin
      TDirectory.Copy(SHARED_APP_FOLDER+'pctToday\Dictionary\',localPath+'Dictionary');
    end
    else
  end
  else
end;

procedure TfrmPctToday.gvCustomAppsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmPctToday.gvCustomAppsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if gvCustomApps.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmPctToday.gvCustomAppsStatusReasonPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
begin
  inherited;
  gvCustomApps.DataController.DataSet.FieldValues['StatusReason'] := DisplayValue;
  gvCustomApps.DataController.DataSet.FieldValues['StatusBy'] := gasBinder.UserID;
  gvCustomApps.DataController.DataSet.FieldValues['StatusDate'] := Now;
  gvCustomApps.DataController.DataSet.Post;
  gvCustomApps.DataController.DataSet.Close;
  gvCustomApps.DataController.DataSet.Open;
end;

procedure TfrmPctToday.gvCustomAppsStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (ARecord.Values[gvCustomAppsStage.Index] = '2 - Pending Sales') then AStyle := styNotReady;
end;

procedure TfrmPctToday.gvCustomFinishesEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmPctToday.gvDoorSamplesInt_DoorOrderedGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
var
  sDate : String;
  DateVal : TDateTime;
begin
  inherited;
  if AText <> '' then begin
    DateVal := StrToDateTime(AText);
    sDate   := IntToStr(YearOf(DateVal));
    if Length(sDate) = 4 then
    begin
      sDate[1] := #0;//sDate[3];
      sDate[2] := #0;//sDate[4];
      sDate := Trim(sDate);
    end;
    AText:= IntToStr(MonthOf(DateVal)) + '/' + IntToStr(DayOf(DateVal)) + '/' + sDate;
  end;
end;

procedure TfrmPctToday.tcOperationPlannerChange(Sender: TObject);
begin
  inherited;
  UpdateOperationsPlanner;
end;

procedure TfrmPctToday.tmOutsideServicesTimer(Sender: TObject);
begin
  inherited;
  if tmOutsideServices.Enabled then
    ShowStatusMsg('Get Pre-Walk Enabled'+DateTimeToStr(Now));
end;

procedure TfrmPctToday.tvAudit2Editing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvAudit2JobFolderLink then AAllow := True;
end;

procedure TfrmPctToday.tvAudit2JobFolderLinkGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
var
  iRecordID: integer;
  sJobNum, sFolder: String;
begin
  inherited;
  iRecordID := ARecord.RecordIndex;
  sFolder := VarToStr(tvAudit2.DataController.GetValue(iRecordID, tvAudit2JobFolderLink.Index));

  if Length(sFolder) > 0 then
  begin
  	sJobNum := VarToStr(tvAudit2.DataController.GetValue(iRecordID, tvAudit2JobNum.Index));
  	AText := sJobNum;
  end;
end;

procedure TfrmPctToday.tvAuditEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvAuditJobFolderLink then AAllow := True;
end;

procedure TfrmPctToday.tvAuditJobFolderLinkGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
var
  iRecordID: integer;
  sJobNum, sFolder: String;
begin
  inherited;
  iRecordID := ARecord.RecordIndex;
  sFolder := VarToStr(tvAudit.DataController.GetValue(iRecordID, tvAuditJobFolderLink.Index));

  if Length(sFolder) > 0 then
  begin
  	sJobNum := VarToStr(tvAudit.DataController.GetValue(iRecordID, tvAuditJobNum.Index));
  	AText := sJobNum;
  end;
end;

procedure TfrmPctToday.tvBidsDueBidDue_DateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sDate: String;
  dtDate: TDateTime;
  iDays: Double;
begin
  inherited;
  sDate := VarToStr(ARecord.Values[Aitem.Index]);
  dtDate := StrToDate(sDate);

  iDays := dtDate - Date;
  if iDays <= 0 then
    AStyle := styOutstanding
  else if iDays = 0 then
    AStyle := styComplete
end;

procedure TfrmPctToday.tvBidsDueCustomDrawColumnHeader(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmPctToday.tvBidsDueEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmPctToday.tvBidsDueProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := VarToStr((ARecord.Values[AItem.Index]));
  if (ContainsText(ProductLine, 'Cabinet')) then AStyle := gasBinder.styCabinets;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := gasBinder.styAppliance;
  if (ContainsText(ProductLine, 'Solid Surface')) then AStyle := gasBinder.stySolidSurface;
  if (ContainsText(ProductLine, 'Floor')) then AStyle := gasBinder.styFlooring;
  if (ContainsText(ProductLine, 'Tile')) then AStyle := gasBinder.styTile;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then AStyle := gasBinder.styCarpet;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := gasBinder.styWindow;
  if (ContainsText(ProductLine, 'Design Service')) then AStyle := gasBinder.styDesign;
end;

procedure TfrmPctToday.gvRFADblClick(Sender: TObject);
var
  iRecordID : Integer;
  frmRequestForAction: TfrmRequestForAction;
  sWOID, rfaUserID: String;
begin
  inherited;
  Screen.Cursor := crSQLWait;

  //does it have a wonum assigned by CS rep?
  iRecordID   := gvRFA.Controller.SelectedRecords[0].RecordIndex;
  sWonum      := VarToStr(gvRFA.DataController.GetValue(iRecordID, gvRFAwonum.Index));
  sWOID       := gvRFA.DataController.GetValue(iRecordID, gvRFAID.Index);

  If Length(self.sSelectedDashboardUser) = 0 then
    rfaUserID := gasBinder.UserID
  else
    rfaUserID := sSelectedDashboardUser;

  frmRequestForAction := TfrmRequestForAction.Create(Self);
  try
    frmRequestForAction.WOID := StrTointDef(sWOID,-1);
    frmRequestForAction.UserID := sSelectedDashboardUser;
    frmRequestForAction.ShowModal;
  finally
    frmRequestForAction.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmPctToday.gvRFAEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = gvRFAwoLinktoRFA then AAllow := True;
  if AItem = gvRFAwoLinktoPDF then AAllow := True;
end;

procedure TfrmPctToday.gvRFAKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if gvRFA.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmPctToday.gvRFAStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (ARecord.Values[gvRFADept.Index] = 'Sales') then AStyle := cxSales;
  if (ARecord.Values[gvRFADept.Index] = 'Manufacturing') then AStyle := cxMfg;
  if (ARecord.Values[gvRFADept.Index] = 'Outside Services') then AStyle := cxOS;
end;

procedure TfrmPctToday.gvSalesIssuesDBTableView1ColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmPctToday.gvSalesIssuesDBTableView1CustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmPctToday.gvSalesIssuesDBTableView1DblClick(Sender: TObject);
var
  iRecordID : Integer;
begin
  inherited;
  try
    iRecordID   := gvSalesIssuesDBTableView1.Controller.SelectedRecords[0].RecordIndex;
    if frmSalesIssuesForm = nil then
      Application.CreateForm(TfrmSalesIssuesForm, frmSalesIssuesForm);

    with frmSalesIssuesForm do
      frmSalesIssuesForm.JobID := gvSalesIssuesDBTableView1.DataController.GetValue(iRecordID, gvSalesIssuesDBTableView1ctJobID.Index);
      frmSalesIssuesForm.Show;
  finally
    btnCSRefreshData.Click;
  end;
end;

procedure TfrmPctToday.gvSalesIssuesDBTableView1EditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmPctToday.gvSalesIssuesDBTableView1KeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if gvSalesIssuesDBTableView1.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmPctToday.gvSalesIssuesDBTableView1StylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if (ARecord.Values[gvSalesIssuesDBTableView1SalesEngReview.Index] = NULL)
  then AStyle := styNotReady;
end;

procedure TfrmPctToday.gvScorecardKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if gvScorecard.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmPctToday.gvWorkorderDblClick(Sender: TObject);
var
  iRecordID : Integer;
  sWOID: String;
  frmPCTTodayWOform : TfrmPCTTodayWOform;
  frmRequestForAction: TfrmRequestForAction;
begin
  inherited;
  Screen.Cursor := crHourglass;
  if gvWorkorder.Controller.SelectedRecordCount < 1 then exit;

  //does it have a wonum assigned by CS rep?
  iRecordID   := gvWorkorder.Controller.SelectedRecords[0].RecordIndex;
  sWonum      := VarNullToString(gvWorkorder.DataController.GetValue(iRecordID, gvWorkorderSort.Index));

  if sWoNum = '1' then
  begin
    try
      frmRequestForAction := TfrmRequestForAction.Create(self);
      iRecordID   := gvWorkorder.Controller.SelectedRecords[0].RecordIndex;
      sWOID       := gvWorkorder.DataController.GetValue(iRecordID, gvWorkorderID.Index);

      frmRequestForAction.WOID := StrToIntDef(sWOID,-1);
      frmRequestForAction.UserID := gasBinder.UserID;
      frmRequestForAction.ShowModal;
    finally
      frmRequestForAction.Release;
    end;

  end
  else
  begin
    iRecordID   := gvWorkorder.Controller.SelectedRecords[0].RecordIndex;
    sWOID       := VarToStr(gvWorkorder.DataController.GetValue(iRecordID, gvWorkorderID.Index));
    sWonum      := VarToStr(gvWorkorder.DataController.GetValue(iRecordID, gvWorkorderwonum.Index));
    frmPCTTodayWOform := TfrmPCTTodayWOform.Create(Self);
    try
      frmPCTTodayWOform.WOID := sWOID;
      frmPCTTodayWOform.WONum := sWONum;
      frmPCTTodayWOform.ShowModal;
    finally
      frmPCTTodayWOform.Release;
    end;
  end;

  Screen.Cursor := crDefault;
end;

function TfrmPctToday.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmPctToday.gvWorkorderEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = gvWorkorderwoLinktoPDF then AAllow := True;
  if AItem = gvWorkorderwoLinktoRFA then AAllow := True;
end;

procedure TfrmPctToday.gvWorkorderKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if gvWorkorder.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmPctToday.gvWorkorderwoLinktoPDFGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  AText := ExtractFilename(AText);
end;

procedure TfrmPctToday.HasNewHire(const aUserID: String);
begin
  btnNewHiresDEF.Visible := False;
  btnNewHiresDEF.Font.Style := [];
  btnNewHiresDEF.Font.Color := clWindowText;

  btnNewHiresCS.Visible := False;
  btnNewHiresCS.Font.Style := [];
  btnNewHiresCS.Font.Color := clWindowText;

  btnNewHiresOS.Visible := False;
  btnNewHiresOS.Font.Style := [];
  btnNewHiresOS.Font.Color := clWindowText;

  btnNewHiresAM.Visible := False;
  btnNewHiresAM.Font.Style := [];
  btnNewHiresAM.Font.Color := clWindowText;

  btnNewHiresOP.Visible := False;
  btnNewHiresOP.Font.Style := [];
  btnNewHiresOP.Font.Color := clWindowText;

  btnNewHiresPD.Visible := False;
  btnNewHiresPD.Font.Style := [];
  btnNewHiresPD.Font.Color := clWindowText;

  btnNewHiresPRS.Visible := False;
  btnNewHiresPRS.Font.Style := [];
  btnNewHiresPRS.Font.Color := clWindowText;

  btnNewHiresCI.Visible := False;
  btnNewHiresCI.Font.Style := [];
  btnNewHiresCI.Font.Color := clWindowText;

  qryHasNewHires.Close;
  qryHasNewHires.ParamByName('UserID').AsString := aUserID;
  qryHasNewHires.Open();

  qryIsManager.Close;
  qryIsManager.ParamByName('UserID').AsString := aUserID;
  qryIsManager.Open();

  if qryIsManager.RecordCount = 1 then
  begin
    btnNewHiresDEF.Visible := True;
    btnNewHiresCS.Visible := True;
    btnNewHiresOS.Visible := True;
    btnNewHiresAM.Visible := True;
    btnNewHiresOP.Visible := True;
    btnNewHiresPD.Visible := True;
    btnNewHiresPRS.Visible := True;
    btnNewHiresCI.Visible := True;
    if qryHasNewHires.FieldByName('hasNewHire').AsBoolean then
    begin
      btnNewHiresDEF.Font.Style := [fsBold];
      btnNewHiresDEF.Font.Color := clRed;
      btnNewHiresCS.Font.Style := [fsBold];
      btnNewHiresCS.Font.Color := clRed;
      btnNewHiresOS.Font.Style := [fsBold];
      btnNewHiresOS.Font.Color := clRed;
      btnNewHiresAM.Font.Style := [fsBold];
      btnNewHiresAM.Font.Color := clRed;
      btnNewHiresOP.Font.Style := [fsBold];
      btnNewHiresOP.Font.Color := clRed;
      btnNewHiresPD.Font.Style := [fsBold];
      btnNewHiresPD.Font.Color := clRed;
      btnNewHiresPRS.Font.Style := [fsBold];
      btnNewHiresPRS.Font.Color := clRed;
      btnNewHiresCI.Font.Style := [fsBold];
      btnNewHiresCI.Font.Color := clRed;
    end;
  end;
  qryIsManager.Close;
  qryHasNewHires.Close;
end;

end.
