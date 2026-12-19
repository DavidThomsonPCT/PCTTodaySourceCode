unit ufrmSchedulingDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxTextEdit, cxCalendar, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, cxMaskEdit, cxDropDownEdit, cxDBEdit,
  cxContainer, cxLabel, StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  ToolWin, cxMemo, PCTPrint, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSCore, dxPScxCommon, cxHyperLinkEdit, cxCurrencyEdit,
  cxTimeEdit, cxCheckBox, ADODB, System.StrUtils,
  dxPSContainerLnk, cxLookAndFeelPainters, cxGroupBox, cxSpinEdit,
  cxLookAndFeels, cxNavigator, dxDateRanges, System.UITypes,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxScrollbarAnnotations,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, dxBarBuiltInMenu, cxPC,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, System.Actions, Vcl.ActnList,
  ShellAPI, cxDBLabel, dxUIAClasses, dxPSLbxLnk, dxCore, cxDateUtils, cxButtons,
  frxClass, frxDBSet, frCoreClasses;

type
  TfrmSchedulingDEF = class(TForm)
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    spUpdateProductionStages: TADOStoredProc;
    qryProductLineSummary: TADODataSet;
    dsProductLineSummary: TDataSource;
    srProductLines: TcxStyleRepository;
    styDesignService: TcxStyle;
    styCabinets: TcxStyle;
    stySolidSurface: TcxStyle;
    styTile: TcxStyle;
    styWood: TcxStyle;
    styCarpet: TcxStyle;
    styAppliances: TcxStyle;
    styWindow: TcxStyle;
    cxStyleRepository1: TcxStyleRepository;
    cxLookAndFeelController1: TcxLookAndFeelController;
    pnlJobInfo: TJvCaptionPanel;
    gbProductLines: TGroupBox;
    grdPLSummary: TcxGrid;
    tvPLSummary: TcxGridDBTableView;
    tvPLSummaryJobID: TcxGridDBColumn;
    tvPLSummaryProductLine: TcxGridDBColumn;
    tvPLSummarySortOrder: TcxGridDBColumn;
    tvPLSummaryStageDate: TcxGridDBColumn;
    tvPLSummaryStage: TcxGridDBColumn;
    tvPLSummaryScheduledDeliveryDate: TcxGridDBColumn;
    lvPLSummary: TcxGridLevel;
    qryJobContacts: TADODataSet;
    dsJobContacts: TDataSource;
    pmClearContacts: TPopupMenu;
    Clear1: TMenuItem;
    updJobRole: TADOCommand;
    qrySpecHome: TADODataSet;
    dsSpecHome: TDataSource;
    ActionList1: TActionList;
    datJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    acSave: TAction;
    acCancel: TAction;
    datFollowUps: TADODataSet;
    dsFollowUps: TDataSource;
    qryAllowEmployee: TADODataSet;
    qryProjectList: TADODataSet;
    dsProjectList: TDataSource;
    qryContractAmendments: TADODataSet;
    dsContractAmendments: TDataSource;
    qryContractAmended: TADODataSet;
    dsContractAmended: TDataSource;
    pnlContactsFollowUps: TPanel;
    pnlJobContacts: TJvCaptionPanel;
    grdJobContacts: TcxGrid;
    tvJobContacts: TcxGridDBTableView;
    tvJobContactsJobID: TcxGridDBColumn;
    tvJobContactsID: TcxGridDBColumn;
    tvJobContactsRoleType: TcxGridDBColumn;
    tvJobContactsFirst_Name: TcxGridDBColumn;
    tvJobContactsLast_Name: TcxGridDBColumn;
    tvJobContactsPhone: TcxGridDBColumn;
    tvJobContactsCell: TcxGridDBColumn;
    tvJobContactsEmail: TcxGridDBColumn;
    tvJobContactsName: TcxGridDBColumn;
    tvJobContactsTitle: TcxGridDBColumn;
    tvJobContactsSort: TcxGridDBColumn;
    lvJobContacts: TcxGridLevel;
    gbReleaseInfo: TGroupBox;
    edtpd_ConstructionReleaseDate: TcxDBDateEdit;
    gbPlanInfo: TGroupBox;
    cxLabel4: TcxLabel;
    edLotNum: TcxDBTextEdit;
    edElevation: TcxDBTextEdit;
    edtArchitecturalLayout: TcxDBTextEdit;
    gbJobInfo: TGroupBox;
    edJobnum: TcxDBTextEdit;
    lblPart: TcxLabel;
    edPart: TcxDBTextEdit;
    edContractor: TcxDBTextEdit;
    cbProjectID: TcxDBLookupComboBox;
    edJobName: TcxDBTextEdit;
    cbPCTPM: TcxDBLookupComboBox;
    cbpd_pctDES: TcxDBLookupComboBox;
    datProductionData: TADODataSet;
    dsProductionData: TDataSource;
    qryPCTDesigner: TADODataSet;
    dsPCTDesigner: TDataSource;
    gbSite: TGroupBox;
    cxLabel34: TcxLabel;
    edtStreetNum: TcxDBTextEdit;
    cxLabel35: TcxLabel;
    edtStreetName: TcxDBTextEdit;
    cxLabel36: TcxLabel;
    edtSuitePOBox: TcxDBTextEdit;
    cxLabel42: TcxLabel;
    edtJobLocation: TcxDBTextEdit;
    cxLabel43: TcxLabel;
    edtState: TcxDBTextEdit;
    edtZip: TcxDBTextEdit;
    cxLabel47: TcxLabel;
    qryCustomTeamLog: TADODataSet;
    dsCustomTeamLog: TDataSource;
    pcFollowUpsDates: TcxPageControl;
    tsFollowUps: TcxTabSheet;
    pnlBidFollowUp: TJvCaptionPanel;
    grdFollowUps: TcxGrid;
    tvFollowUps: TcxGridDBTableView;
    tvFollowUpsLogin_Date: TcxGridDBColumn;
    tvFollowUpsUser_Name: TcxGridDBColumn;
    tvFollowUpsContact: TcxGridDBColumn;
    tvFollowUpsComments: TcxGridDBColumn;
    tvFollowUpsFollowUp_Date: TcxGridDBColumn;
    lvFollowUps: TcxGridLevel;
    tsDates: TcxTabSheet;
    JvCaptionPanel2: TJvCaptionPanel;
    grdChangeLog: TcxGrid;
    tvChangeLog: TcxGridDBTableView;
    tvChangeLogID: TcxGridDBColumn;
    tvChangeLogJobID: TcxGridDBColumn;
    tvChangeLogLogInDate: TcxGridDBColumn;
    tvChangeLogLoggedInBy: TcxGridDBColumn;
    tvChangeLogDeliveryStatus: TcxGridDBColumn;
    tvChangeLogContact: TcxGridDBColumn;
    tvChangeLogServices: TcxGridDBColumn;
    tvChangeLogSiteReady: TcxGridDBColumn;
    tvChangeLogMfgStart: TcxGridDBColumn;
    tvChangeLogCommittedDelivery: TcxGridDBColumn;
    tvChangeLogPlannedInstall: TcxGridDBColumn;
    tvChangeLogComment: TcxGridDBColumn;
    tvChangeLogNextFollowUp: TcxGridDBColumn;
    tvChangeLogCommit7: TcxGridDBColumn;
    tvChangeLogSite7: TcxGridDBColumn;
    lvChangeLog: TcxGridLevel;
    Panel1: TPanel;
    cbSiteReadyCalc: TcxCheckBox;
    cbMfgStartCalc: TcxCheckBox;
    cbIgnoreSelectionHold: TcxDBCheckBox;
    datChangeLog: TADODataSet;
    dsChangeLog: TDataSource;
    cmdUpdDaysStartCommit: TADOCommand;
    cxLabel1: TcxLabel;
    cxLabel51: TcxLabel;
    cxLabel52: TcxLabel;
    cxLabel53: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel7: TcxLabel;
    cxLabel10: TcxLabel;
    cxLabel46: TcxLabel;
    cxLabel54: TcxLabel;
    cxLabel55: TcxLabel;
    cxLabel40: TcxLabel;
    cxLabel57: TcxLabel;
    qryLastChangeLog: TADODataSet;
    qryPCTOrderProcess: TADODataSet;
    dsPCTOrderProcess: TDataSource;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    PCTPrint1: TPCTPrint;
    ToolButton2: TToolButton;
    btnGoldenKey: TToolButton;
    ToolButton6: TToolButton;
    btnAdmin: TToolButton;
    btnJobFolderLink: TButton;
    ToolButton3: TToolButton;
    cxLabel44: TcxLabel;
    cxLabel2: TcxLabel;
    edRelease: TcxDBTextEdit;
    cxLabel58: TcxLabel;
    edBuildSequence: TcxDBTextEdit;
    cxLabel45: TcxLabel;
    edtPlanName: TcxDBTextEdit;
    cxLabel48: TcxLabel;
    edtUnitType: TcxDBTextEdit;
    edtGarageLocation: TcxDBTextEdit;
    btnLotPlan: TButton;
    Label1: TLabel;
    cbConstructionStatus: TcxDBComboBox;
    edtContractAmendmentNumber: TcxDBCurrencyEdit;
    cxLabel30: TcxLabel;
    cxLabel49: TcxLabel;
    edtBaseContractAmount: TcxDBCurrencyEdit;
    btnReleaseInfo: TButton;
    edtProjectPlanName: TcxDBTextEdit;
    qryPlanAmendment: TADODataSet;
    dsPlanAmendment: TDataSource;
    btnJobSiteInfo: TButton;
    qryPlanInfo: TADODataSet;
    dsPlanInfo: TDataSource;
    btnProjectFolderLink: TButton;
    qryProjectInfo: TADODataSet;
    dsProjectInfo: TDataSource;
    pnlSelectSchedule: TPanel;
    pnlJobDescription: TJvCaptionPanel;
    edtDescription: TcxDBMemo;
    pcSelectionScheduling: TcxPageControl;
    tsSelections: TcxTabSheet;
    tsScheduling: TcxTabSheet;
    ScrollBox1: TScrollBox;
    pnlSelections: TJvCaptionPanel;
    gbStage1: TcxGroupBox;
    cxLabel9: TcxLabel;
    cxLabel25: TcxLabel;
    edtpd_BuyerNotification: TcxDBDateEdit;
    cxLabel23: TcxLabel;
    edtpd_SelectionsNeeded: TcxDBDateEdit;
    cbpdMeetingRequiredBox: TcxDBCheckBox;
    gbStage2: TcxGroupBox;
    dbCustomerMeeting: TcxDBDateEdit;
    cxLabel11: TcxLabel;
    cxLabel14: TcxLabel;
    dbCustomerMeetingTime: TcxDBTimeEdit;
    cxLabel13: TcxLabel;
    dbProposalSent: TcxDBDateEdit;
    cxLabel16: TcxLabel;
    edCabQuote: TcxDBCurrencyEdit;
    gbStage4: TcxGroupBox;
    gbStage3: TcxGroupBox;
    cxLabel12: TcxLabel;
    dbSelectionsAuth: TcxDBDateEdit;
    cxLabel17: TcxLabel;
    cxLabel18: TcxLabel;
    edCabSold: TcxDBCurrencyEdit;
    edAppSold: TcxDBCurrencyEdit;
    cxLabel21: TcxLabel;
    dbCheckReceived: TcxDBDateEdit;
    gbNotes: TcxGroupBox;
    mComments: TcxDBMemo;
    dbSIApprovedField: TcxDBDateEdit;
    cxLabel20: TcxLabel;
    dbNotifyCM: TcxDBDateEdit;
    cxLabel32: TcxLabel;
    cxLabel64: TcxLabel;
    cbCADTool: TcxDBComboBox;
    edtBuildingNumber: TcxDBTextEdit;
    btnSilver: TToolButton;
    ToolButton5: TToolButton;
    tsBid: TcxTabSheet;
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel3: TJvCaptionPanel;
    Label45: TLabel;
    edtProdBidDate: TcxDBDateEdit;
    Label203: TLabel;
    edtProdCabBidBy: TcxDBTextEdit;
    Label46: TLabel;
    edtProdBidAmount: TcxDBCurrencyEdit;
    Label47: TLabel;
    edtProdBidLF: TcxDBCurrencyEdit;
    Label387: TLabel;
    edtProdBidPricePerLF: TcxCurrencyEdit;
    Label161: TLabel;
    edtQualifyStageCompleteDate: TcxDBDateEdit;
    Label162: TLabel;
    edtQualifyStageCompleteBy: TcxDBTextEdit;
    Label2: TLabel;
    edtBidSales_Amount: TcxDBCurrencyEdit;
    Label3: TLabel;
    edtBidApproved_Sales: TcxDBDateEdit;
    Label4: TLabel;
    edtLFSize: TcxDBCurrencyEdit;
    datProjectData: TADODataSet;
    dsProjectData: TDataSource;
    qryAllowSilver: TADODataSet;
    btnCloseOut: TButton;
    qryStakeHolders: TADODataSet;
    dsStakeHolders: TDataSource;
    btnLateChanges: TButton;
    btnLotPCO: TButton;
    btnMakeJobSelections: TButton;
    btnViewSelections: TButton;
    cxLabel74: TcxLabel;
    edtAccessibilityRequirements: TcxDBTextEdit;
    edtSalesReleaseDate: TcxDBDateEdit;
    cxLabel6: TcxLabel;
    dbDrawingsAuth: TcxDBDateEdit;
    cxLabel8: TcxLabel;
    dbDocsSentBuilder: TcxDBDateEdit;
    cxLabel15: TcxLabel;
    edtDrawingsRequested: TcxDBDateEdit;
    ckDrawingsRequestedNA: TcxDBCheckBox;
    cxLabel19: TcxLabel;
    edtDrawingsReturned: TcxDBDateEdit;
    ckDrawingsReturnedNA: TcxDBCheckBox;
    cxLabel26: TcxLabel;
    edtDrawingsSentForApproval: TcxDBDateEdit;
    Label5: TLabel;
    edtSalesProcessCompleteDate: TcxDBDateEdit;
    qryCustomerName: TADODataSet;
    cbCustomerName: TcxDBComboBox;
    cxLabel41: TcxLabel;
    lcSpecHomeID: TcxDBLookupComboBox;
    cxLabel50: TcxLabel;
    edtpd_ContractedDate: TcxDBDateEdit;
    cxLabel56: TcxLabel;
    cxLabel59: TcxLabel;
    edtpd_COE: TcxDBTextEdit;
    qrySiteIssuesCount: TADODataSet;
    cxLabel60: TcxLabel;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    edtpd_ConstructionCutOffDate: TcxDBDateEdit;
    tsSelectionsProcessing: TcxTabSheet;
    cxGroupBox1: TcxGroupBox;
    cxLabel75: TcxLabel;
    edtSelectionsComplete: TcxDBDateEdit;
    cxLabel76: TcxLabel;
    edtPOApproval: TcxDBDateEdit;
    cxLabel77: TcxLabel;
    edtPOAmount: TcxDBCurrencyEdit;
    cxLabel78: TcxLabel;
    mpdPOARComments: TcxDBMemo;
    gbStage5: TcxGroupBox;
    cxLabel65: TcxLabel;
    edtSelectionsReceived: TcxDBDateEdit;
    qryCanBuilderApprove: TADODataSet;
    cxLabel22: TcxLabel;
    cxLabel27: TcxLabel;
    edtSelectionsReceivedDate: TcxDBDateEdit;
    edtSelectionsReceivedBy: TcxDBTextEdit;
    tvFollowUpsFollowUpSource: TcxGridDBColumn;
    frxFieldMeasureBook: TfrxReport;
    frxDBFieldMeasureBook: TfrxDBDataset;
    qryFieldMeasureBook: TADODataSet;
    frxFieldMeasureBookGreen: TfrxReport;
    frxFieldMeasureBookRed: TfrxReport;
    cbBidMerchPM: TcxDBLookupComboBox;
    cxLabel62: TcxLabel;
    qryBidandMerch: TADODataSet;
    dsBidandMerch: TDataSource;
    btnMissingInfo: TcxButton;
    GroupBox1: TGroupBox;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    edtSPSelectionsReceived: TcxDBDateEdit;
    edtSPSelectionsReceivedDate: TcxDBDateEdit;
    edtSPSelectionsReceivedBy: TcxDBTextEdit;
    Panel2: TPanel;
    cxDBCheckBox1: TcxDBCheckBox;
    GroupBox2: TGroupBox;
    edtSPFinalizedSalesAmount: TcxDBCurrencyEdit;
    edtFinalizedSales: TcxDBDateEdit;
    edtTargetFinalizedAmount: TcxDBCurrencyEdit;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    cxLabel28: TcxLabel;
    edtProjectedReleaseDate: TcxDBDateEdit;
    Label12: TLabel;
    edtBidFinalizedSalesAmount: TcxDBCurrencyEdit;
    Label13: TLabel;
    edtBidFinalizedSales: TcxDBDateEdit;
    cmdCreatePOs: TADOCommand;
    qryHardwareSelectedCount: TADODataSet;
    cbSalesProbability: TcxDBComboBox;
    Label17: TLabel;
    Panel3: TPanel;
    Label21: TLabel;
    edtpdDrawingsAuth: TcxDBDateEdit;
    sbOrderProcessing: TScrollBox;
    pnlOrderProcessing: TJvCaptionPanel;
    Label19: TLabel;
    Label20: TLabel;
    Label18: TLabel;
    Label33: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    edtMasterContract: TcxDBTextEdit;
    edtAppliancePlumbingCounters: TcxDBTextEdit;
    edtMasterCabinetFile: TcxDBTextEdit;
    pnlSalesMeasure: TJvCaptionPanel;
    pnlScheduling: TJvCaptionPanel;
    gbFieldInfo: TGroupBox;
    dbContractComp: TcxDBDateEdit;
    dbSentMeasure: TcxDBDateEdit;
    dbFinalMeasure: TcxDBDateEdit;
    cxLabel24: TcxLabel;
    cxLabel37: TcxLabel;
    cxLabel38: TcxLabel;
    btnMeasureSheet: TcxButton;
    JvCaptionPanel4: TJvCaptionPanel;
    Label16: TLabel;
    btnCreatePOs: TcxButton;
    cxLabel29: TcxLabel;
    edtFinalSignOffDate: TcxDBDateEdit;
    edtFinalSignOffBy: TcxDBTextEdit;
    datJobFieldMeasure: TADODataSet;
    dsJobFieldMeasure: TDataSource;
    Label22: TLabel;
    ckReadyForMeasure: TcxDBCheckBox;
    Label23: TLabel;
    edtReadyForMeasureDate: TcxDBDateEdit;
    Label24: TLabel;
    edtReadyForMeasureBy: TcxDBTextEdit;
    Label25: TLabel;
    edtScheduledForMeasure: TcxDBDateEdit;
    Label26: TLabel;
    edtFirstMeasureCompleted: TcxDBDateEdit;
    Label27: TLabel;
    ckSecondMeasureNeeded: TcxDBCheckBox;
    Label28: TLabel;
    edtSecondScheduledMeasureDate: TcxDBDateEdit;
    Label29: TLabel;
    edtSecondMeasureCompletedDate: TcxDBDateEdit;
    Label30: TLabel;
    edtFinalFieldMeasure: TcxDBDateEdit;
    cxLabel5: TcxLabel;
    edtFinalMeasureReviewed: TcxDBDateEdit;
    btnSiteIssues: TcxButton;
    cxLabel39: TcxLabel;
    dbSiteIssuesSent: TcxDBDateEdit;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure dbProposalSentEnter(Sender: TObject);
    procedure dbCustomerMeetingEnter(Sender: TObject);
    procedure dbCustomerApprovalEnter(Sender: TObject);
    procedure dbDocsSentBuilderEnter(Sender: TObject);
    procedure edtpd_BuyerNotificationEnter(Sender: TObject);
    procedure dbSalesPacketPMEnter(Sender: TObject);
    procedure btnGoldenKeyClick(Sender: TObject);
    procedure cbRequiredPropertiesChange(Sender: TObject);
    procedure tvAllContactsTitleGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure tvFollowUpsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvFollowUpsEditKeyDown(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
      AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
    procedure tvFollowUpsColumnHeaderClick(
      Sender: TcxGridTableView; AColumn: TcxGridColumn);
    procedure tvFollowUpsCanFocusRecord(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      var AAllow: Boolean);
    procedure tvPLSummaryProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvJobContactsDblClick(Sender: TObject);
    procedure tvJobContactsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure Clear1Click(Sender: TObject);
    procedure cbpdpctPMPropertiesInitPopup(Sender: TObject);
    procedure cbpdpctPMPropertiesCloseUp(Sender: TObject);
    procedure lcSpecHomeIDEnter(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure datFollowUpsNewRecord(DataSet: TDataSet);
    procedure datFollowUpsBeforePost(DataSet: TDataSet);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datJobInfoBeforePost(DataSet: TDataSet);
    procedure datJobInfoAfterOpen(DataSet: TDataSet);
    procedure btnAdminClick(Sender: TObject);
    procedure cbProjectIDPropertiesChange(Sender: TObject);
    procedure datProductionDataNewRecord(DataSet: TDataSet);
    procedure tvChangeLogCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvChangeLogColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvChangeLogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvChangeLogEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure tvChangeLogKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure datChangeLogNewRecord(DataSet: TDataSet);
    procedure datChangeLogBeforePost(DataSet: TDataSet);
    procedure datChangeLogAfterPost(DataSet: TDataSet);
    procedure tvChangeLogSiteReadyPropertiesGetDayState(Sender: TObject;
      ADate: TDateTime; AState: TCustomDrawState; AFont: TFont;
      var ABackgroundColor: TColor);
    procedure tvChangeLogMfgStartPropertiesGetDayState(Sender: TObject;
      ADate: TDateTime; AState: TCustomDrawState; AFont: TFont;
      var ABackgroundColor: TColor);
    procedure tvChangeLogCommittedDeliveryPropertiesGetDayState(Sender: TObject;
      ADate: TDateTime; AState: TCustomDrawState; AFont: TFont;
      var ABackgroundColor: TColor);
    procedure tvChangeLogPlannedInstallPropertiesGetDayState(Sender: TObject;
      ADate: TDateTime; AState: TCustomDrawState; AFont: TFont;
      var ABackgroundColor: TColor);
    procedure tvChangeLogSiteReadyPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure tvChangeLogMfgStartPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure cbpd_pctDESPropertiesInitPopup(Sender: TObject);
    procedure cbpd_pctDESPropertiesCloseUp(Sender: TObject);
    procedure btnJobFolderLinkClick(Sender: TObject);
    procedure btnLotPlanClick(Sender: TObject);
    procedure btnReleaseInfoClick(Sender: TObject);
    procedure btnJobSiteInfoClick(Sender: TObject);
    procedure btnJobFolderLinkMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure btnProjectFolderLinkClick(Sender: TObject);
    procedure ScrollBox1MouseWheel(Sender: TObject; Shift: TShiftState;
      WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
    procedure edtProdBidDateEnter(Sender: TObject);
    procedure btnSilverClick(Sender: TObject);
    procedure btnCloseOutClick(Sender: TObject);
    procedure datProjectDataNewRecord(DataSet: TDataSet);
    procedure edtQualifyStageCompleteDatePropertiesCloseUp(Sender: TObject);
    procedure btnLateChangesClick(Sender: TObject);
    procedure btnLotPCOClick(Sender: TObject);
    procedure btnMakeJobSelectionsClick(Sender: TObject);
    procedure btnViewSelectionsClick(Sender: TObject);
    procedure tvFollowUpsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtFinalMeasureReviewedEnter(Sender: TObject);
    procedure edtClosingReportStatusEnter(Sender: TObject);
    procedure datProductionDataBeforePost(DataSet: TDataSet);
    procedure edtSelectionsReceivedPropertiesChange(Sender: TObject);
    procedure edtSPSelectionsReceivedPropertiesChange(Sender: TObject);
    procedure datProductionDataAfterOpen(DataSet: TDataSet);
    procedure btnMeasureSheetClick(Sender: TObject);
    procedure btnMissingInfoClick(Sender: TObject);
    procedure btnCreatePOsClick(Sender: TObject);
    procedure edtFinalSignOffDatePropertiesCloseUp(Sender: TObject);
    procedure ckReadyForMeasurePropertiesEditValueChanged(Sender: TObject);
    procedure datJobFieldMeasureNewRecord(DataSet: TDataSet);
  private
    FJobID: integer;
    FUserID: string;
    FShowDates, FSelection, FJobClosed: boolean;
    FCalling: String;
    FOnChangeAuditCount: TNotifyEvent;
    procedure UpdateJobRole(const aRole: String; const aJobID: Integer);
    procedure GetJobInfo(const aJobID: integer);
    procedure GetJobContacts(const aJobID: Integer);
    procedure GetFollowUps(const aJobID: integer);
    procedure GetAmended(const aJobID: integer);
    procedure GetChangeLog(const aJobID: integer);
    procedure GetProjectInfo(aProjectID: integer);
    procedure GetJobFieldMeasure(const aJobID: integer);
    function AllowSilver(const aUserID: String): boolean;
    procedure SaveData;
    function CalcBidPricePerLF(const aPrice, aLF: real): real;
    procedure GetSiteIssuesCount;
    function CanBuilderApprove(const aJobID:integer): boolean;
    procedure GetHardwareSelectedCount;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: string read FUserID write FUserID;
    property ShowDates: boolean read FShowDates write FShowDates;
    property Selection: boolean read FSelection write FSelection;
    property Calling: String read FCalling write FCalling;
    property OnChangeAuditCount: TNotifyEvent read FOnChangeAuditCount write FOnChangeAuditCount;
  end;

var
  frmSchedulingDEF: TfrmSchedulingDEF;

implementation

uses
  udmProdSchedule, ufrmPSJobContactDEF, ufrmSurveyForm, ufrmJobContactList,
  ufrmChangeLogSpecHome, ufrmSelectContractAmendment, ufrmPlanLotInfo,
  ufrmReleaseInfo, ufrmJobSiteInfo, ufrmJobFolderLinkDEF, ufrmCabinetBid,
  ufrmCloseOut, ufrmLateChanges, ufrmLotProcessingInformation,
  ufrmOptionsSelectorDEF, ufrmViewOptionsSelector, ufrmLotSelectionVersions,
  ufrmSelectionsProcessed, ufrmChangeLogCustomerMeeting, ufrmProductionSiteIssues,
  ufrmClosingReportStatus, ufrmMissingInformation, ufrmCabinetPOQtysByJob;

{$R *.dfm}

procedure TfrmSchedulingDEF.acCancelExecute(Sender: TObject);
begin
  Toolbar1.SetFocus;
  datJobInfo.Cancel;
  datFollowUps.Cancel;
  datProductionData.Cancel;
  datChangeLog.Cancel;
  datProjectData.Cancel;
  datJobFieldMeasure.Cancel;
  datJobFieldMeasure.Cancel;
end;

procedure TfrmSchedulingDEF.acSaveExecute(Sender: TObject);
begin
  Toolbar1.SetFocus;
  SaveData;
  spUpdateProductionStages.ExecProc;
  GetJobInfo(FJobID);
  GetAmended(FJobID);
  if Assigned(FOnChangeAuditCount) then FOnChangeAuditCount(Self);
end;

procedure TfrmSchedulingDEF.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    ((datJobInfo.Active) and (datJobInfo.State in dsEditModes)) or
     ((datFollowUps.Active) and (datFollowUps.State in dsEditModes)) or
      ((datChangeLog.Active) and (datChangeLog.State in dsEditModes)) or
       ((datProjectData.Active) and (datProjectData.State in dsEditModes)) or
        ((datProductionData.Active) and (datProductionData.State in dsEditModes)) or
         ((datJobFieldMeasure.Active) and (datJobFieldMeasure.State in dsEditModes));
  acCancel.Enabled := acSave.Enabled;
end;

function TfrmSchedulingDEF.AllowSilver(const aUserID: String): boolean;
begin
  Result := False;
  qryAllowSilver.Close;
  qryAllowSilver.Parameters.ParamByName('UserID').Value := aUserID;
  qryAllowSilver.Open;
  if qryAllowSilver.RecordCount = 1 then
  begin
    Result := qryAllowSilver.FieldByName('AllowLotSales').AsBoolean;
  end;
  qryAllowSilver.Close;
end;

procedure TfrmSchedulingDEF.btnAdminClick(Sender: TObject);
begin
  cbPCTPM.Enabled := btnAdmin.Down;
//  cbProjectID.Enabled := btnAdmin.Down;
  cbpdMeetingRequiredBox.Enabled := btnAdmin.Down;
  btnCloseOut.Enabled := btnAdmin.Down;
  edtSelectionsReceived.Enabled := btnAdmin.Down;
  edtTargetFinalizedAmount.Enabled := btnAdmin.Down;
//  edtSPSelectionsReceived.Enabled := btnAdmin.Down;
  edJobName.Enabled := btnAdmin.Down;
end;

procedure TfrmSchedulingDEF.btnCloseOutClick(Sender: TObject);
var
  frmCloseOut: TfrmCloseOut;
begin
  Screen.Cursor := crHourglass;
  SaveData;

  frmCloseOut := TfrmCloseOut.Create(Self);
  try
    frmCloseOut.JobID := FJobID;
    frmCloseOut.UserID := FUserID;
    frmCloseOut.IsAdmin := False; //IsSupervisor;
    frmCloseOut.Production := True;
    frmCloseOut.ShowModal;
  finally
    frmCloseOut.Release;
    GetJobInfo(FJobID);
    GetAmended(FJobID);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmSchedulingDEF.btnCreatePOsClick(Sender: TObject);
var
  frmCabinetPOQtysByJob: TfrmCabinetPOQtysByJob;
begin
  cmdCreatePOs.Parameters.ParamByName('JobID').Value := FJobID;
  cmdCreatePOs.Parameters.ParamByName('UserID').Value := FUserID;
  cmdCreatePOs.Execute;

  frmCabinetPOQtysByJob := TfrmCabinetPOQtysByJob.Create(Self);
  try
    frmCabinetPOQtysByJob.JobID := FJoBID;
    frmCabinetPOQtysByJob.UserID := FUserID;
    frmCabinetPOQtysByJob.ShowModal;
  finally
    frmCabinetPOQtysByJob.Release;
  end;
end;

procedure TfrmSchedulingDEF.btnSilverClick(Sender: TObject);
begin
  edtBidSales_Amount.Enabled := (datJobInfo.FieldByName('Approved_Sales').IsNull) and (btnSilver.Down);
  edtBidApproved_Sales.Enabled := (datJobInfo.FieldByName('Approved_Sales').IsNull) and (btnSilver.Down);
  edtLFSize.Enabled := btnSilver.Down;
  edtBidFinalizedSalesAmount.Enabled := (datJobInfo.FieldByName('Finalized_Sales').IsNull) and (btnSilver.Down);
  edtSPFinalizedSalesAmount.Enabled := (datJobInfo.FieldByName('Finalized_Sales').IsNull) and (btnSilver.Down);
end;

procedure TfrmSchedulingDEF.btnViewSelectionsClick(Sender: TObject);
var
  frmSelectionsProcessed : TfrmSelectionsProcessed;
begin
  Screen.Cursor := crSQLWait;
  frmSelectionsProcessed := TfrmSelectionsProcessed.Create(Self);
  try
    frmSelectionsProcessed.JobID := FJobID;
    frmSelectionsProcessed.UserID := FUserID;
    frmSelectionsProcessed.ShowModal;
  finally
    frmSelectionsProcessed.Release;
  end;
  Screen.Cursor := crDefault;
end;

function TfrmSchedulingDEF.CalcBidPricePerLF(const aPrice, aLF: real): real;
begin
  Result := 0;
  if (aLF = 0) or (aPrice = 0) then
  else
    Result := aPrice / aLF;
end;

function TfrmSchedulingDEF.CanBuilderApprove(const aJobID: integer): boolean;
begin
  Result := False;
  qryCanBuilderApprove.Close;
  qryCanBuilderApprove.Parameters.ParamByName('JobID').Value := aJobID;
  qryCanBuilderApprove.Open;
  if qryCanBuilderApprove.RecordCount = 0 then
    Result := True
  else
    Result := qryCanBuilderApprove.FieldByName('CanBuilderApprove').AsBoolean;

  qryCanBuilderApprove.Close;
end;

procedure TfrmSchedulingDEF.btnGoldenKeyClick(Sender: TObject);
begin
  //UNLOCK ALL FIELDS
  cbCustomerName.Enabled := True;
  edtpd_BuyerNotification.Enabled := True;
  edCabQuote.Enabled := True;
  dbProposalSent.Enabled := True;
  edCabSold.Enabled := True;
  edAppSold.Enabled := True;
  dbSelectionsAuth.Enabled := True;
  dbDrawingsAuth.Enabled := True;
  dbDocsSentBuilder.Enabled := True;
  dbSIApprovedField.Enabled := True;
end;

procedure TfrmSchedulingDEF.btnJobFolderLinkClick(Sender: TObject);
begin
  if Length(datJobInfo.FieldByName('JobFolderLink').AsString) = 0 then
    MessageDlg('No Job Folder Link', mtError, [mbOK],0)
  else
    ShellExecute(Handle, 'open', PChar(datJobInfo.FieldByName('JobFolderLink').AsString), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmSchedulingDEF.btnJobFolderLinkMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  frmJobFolderLinkDEF: TfrmJobFolderLinkDEF;
begin
  if Button = mbRight then
  begin
    frmJobFolderLinkDEF := TfrmJobFolderLinkDEF.Create(Self);
    try
      frmJobFolderLinkDEF.JobID := FJobID;
      frmJobFolderLinkDEF.ShowModal;
    finally
      frmJobFolderLinkDEF.Release;
      GetJobInfo(FJobID);
    end;
  end;
end;

procedure TfrmSchedulingDEF.btnJobSiteInfoClick(Sender: TObject);
var
  frmJobSiteInfo: TfrmJobSiteInfo;
begin
  frmJobSiteInfo := TfrmJobSiteInfo.Create(Self);
  try
    frmJobSiteInfo.JobID := FJobID;
    frmJobSiteInfo.UserID := FUserID;
    frmJobSiteInfo.ShowModal;
  finally
    frmJobSiteInfo.Release;
    GetJobInfo(FJobID);
  end;
end;

procedure TfrmSchedulingDEF.btnLateChangesClick(Sender: TObject);
var
  frmLateChanges: TfrmLateChanges;
begin
  inherited;

  Screen.Cursor := crSQLWait;
  frmLateChanges := TfrmLateChanges.Create(Self);
  try
    frmLateChanges.JobID := FJobID;
    frmLateChanges.UserID := FUserID;
    frmLateChanges.ShowModal;
  finally
    frmLateChanges.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmSchedulingDEF.btnLotPCOClick(Sender: TObject);
var
  frmLotProcessingInformation: TfrmLotProcessingInformation;
begin
  inherited;

  Screen.Cursor := crSQLWait;

  frmLotProcessingInformation := TfrmLotProcessingInformation.Create(Self);
  try
    frmLotProcessingInformation.JobID := FJobID;
    frmLotProcessingInformation.UserID := FUserID;
    frmLotProcessingInformation.ShowModal;
  finally
    frmLotProcessingInformation.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmSchedulingDEF.btnLotPlanClick(Sender: TObject);
var
  frmPlanLotInfo: TfrmPlanLotInfo;
begin
  frmPlanLotInfo := TfrmPlanLotInfo.Create(Self);
  try
    frmPlanLotInfo.JobID := FJobID;
    frmPlanLotInfo.UserID := FUserID;
    frmPlanLotInfo.ShowModal;
  finally
    frmPlanLotInfo.Release;
    GetJobInfo(FJobID);
  end;
end;

procedure TfrmSchedulingDEF.btnMakeJobSelectionsClick(Sender: TObject);
var
//  frmOptionsSelectorDEF : TfrmOptionsSelectorDEF;
  frmLotSelectionVersions: TfrmLotSelectionVersions;
begin
  Screen.Cursor := crSQLWait;

  frmLotSelectionVersions := TfrmLotSelectionVersions.Create(self);
  try
    frmLotSelectionVersions.JobID := FJobID;
    frmLotSelectionVersions.UserID := FUserID;
    frmLotSelectionVersions.ShowModal;
  finally
    frmLotSelectionVersions.Release;
  end;

//  frmOptionsSelectorDEF := TfrmOptionsSelectorDEF.Create(Self);
//  try
//    frmOptionsSelectorDEF.JobID := FJobID;
//    frmOptionsSelectorDEF.UserID := FUserID;
//    frmOptionsSelectorDEF.ShowModal;
//  finally
//    frmOptionsSelectorDEF.Release;
//  end;

  datProductionData.Close;
  datProductionData.Parameters.ParamByName('JobID').Value := FJobID;
  datProductionData.Open;
  Screen.Cursor := crDefault;
end;

procedure TfrmSchedulingDEF.btnMeasureSheetClick(Sender: TObject);
begin
  qryFieldMeasureBook.Close;
  qryFieldMeasureBook.Parameters.ParamByName('JobID').Value := FJobID;
  qryFieldMeasureBook.Open;

  if ContainsText(qryFieldMeasureBook.FieldByName('ArchitecturalLayout').AsString,'Standard') then
  begin
     if frxFieldMeasureBookGreen.PrepareReport then frxFieldMeasureBookGreen.ShowPreparedReport
  end
  else
  if ContainsText(qryFieldMeasureBook.FieldByName('ArchitecturalLayout').AsString,'Reverse') then
  begin
    if frxFieldMeasureBookRed.PrepareReport then frxFieldMeasureBookRed.ShowPreparedReport
  end
  else
    if frxFieldMeasureBook.PrepareReport then frxFieldMeasureBook.ShowPreparedReport;

  qryFieldMeasureBook.Close;
end;

procedure TfrmSchedulingDEF.btnMissingInfoClick(Sender: TObject);
var
  frmMissingInformation: TfrmMissingInformation;
begin
  Screen.Cursor := crSQLWait;
  frmMissingInformation := TfrmMissingInformation.Create(Self);
  try
    frmMissingInformation.JobID := FJobID;
    frmMissingInformation.UserID := FUserID;
    frmMissingInformation.ShowModal;
  finally
    frmMissingInformation.Release;
    datProductionData.Close;
    datProductionData.Parameters.ParamByName('JobID').Value := FJobID;
    datProductionData.Open;

    datJobInfo.Close;
    datJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
    datJobInfo.Open;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmSchedulingDEF.btnProjectFolderLinkClick(Sender: TObject);
begin
  if Length(qryProjectInfo.FieldByName('ProjectFolderLink').AsString) = 0 then
    MessageDlg('No Project Folder Link', mtError, [mbOK],0)
  else
    ShellExecute(Handle, 'open', PChar(qryProjectInfo.FieldByName('ProjectFolderLink').AsString), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmSchedulingDEF.btnReleaseInfoClick(Sender: TObject);
var
  frmReleaseInfo: TfrmReleaseInfo;
begin
  frmReleaseInfo := TfrmReleaseInfo.Create(Self);
  try
    frmReleaseInfo.JobID := FJobID;
    frmReleaseInfo.UserID := FUserID;
    frmReleaseInfo.ShowModal;
  finally
    frmReleaseInfo.Release;
    GetJobInfo(FJobID);
  GetJobContacts(FJobID);
  end;
end;

procedure TfrmSchedulingDEF.cbpdpctPMPropertiesCloseUp(Sender: TObject);
begin
  qryPCTOrderProcess.Filtered := False;
end;

procedure TfrmSchedulingDEF.cbpdpctPMPropertiesInitPopup(Sender: TObject);
begin
  qryPCTOrderProcess.Filtered := True;
end;

procedure TfrmSchedulingDEF.cbpd_pctDESPropertiesCloseUp(Sender: TObject);
begin
  qryPCTDesigner.Filtered := False;
end;

procedure TfrmSchedulingDEF.cbpd_pctDESPropertiesInitPopup(Sender: TObject);
begin
  qryPCTDesigner.Filtered := True;
end;

procedure TfrmSchedulingDEF.cbProjectIDPropertiesChange(Sender: TObject);
begin
  qryContractAmendments.Close;
  qryContractAmendments.Parameters.ParamByName('ProjectName').Value := cbProjectID.Text;
  qryContractAmendments.Open;
end;

procedure TfrmSchedulingDEF.cbRequiredPropertiesChange(Sender: TObject);
begin
//  if cbCheckNA.Checked then
//  begin
//    dbCheckReceived.Text := '1/1/1900';
//    dbCheckReceived.Enabled := False;
//  end
//  else
//  begin
//    dbCheckReceived.Clear;
//    dbCheckReceived.Enabled := True;
//  end;
end;

procedure TfrmSchedulingDEF.ckReadyForMeasurePropertiesEditValueChanged(
  Sender: TObject);
begin
  if not ckReadyForMeasure.Focused then Exit;
  if not (datJobFieldMeasure.State in dsEditModes) then datJobFieldMeasure.Edit;
  if VarSameValue(ckReadyForMeasure.EditValue, ckReadyForMeasure.Properties.ValueChecked) then
  begin
    datJobFieldMeasure.FieldByname('ReadyForMeasureDate').AsDateTime := Now;
    datJobFieldMeasure.FieldByname('ReadyForMeasureBy').AsString := FUserID;
  end
  else
  begin
    datJobFieldMeasure.FieldByname('ReadyForMeasureDate').Clear;
    datJobFieldMeasure.FieldByname('ReadyForMeasureBy').Clear;
  end;
end;

procedure TfrmSchedulingDEF.Clear1Click(Sender: TObject);
var
  iRecordID: Integer;
  sRole: String;
begin
  iRecordID := tvJobContacts.Controller.SelectedRecords[0].RecordIndex;
  sRole := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsRoleType.Index));
  UpdateJobRole(sRole, FJobID);
  GetJobContacts(FJobID);
end;

procedure TfrmSchedulingDEF.dbSalesPacketPMEnter(Sender: TObject);
begin
  if dbDocsSentBuilder.Text = '' then
  begin
    MessageDlg('Please enter Docs Sent to Builder date.', mtWarning, [mbOK], 0);
    gbStage4.SetFocus;
    exit;
  end;
end;

procedure TfrmSchedulingDEF.edtClosingReportStatusEnter(Sender: TObject);
var
  frmClosingReportStatus: TfrmClosingReportStatus;
begin
  Screen.Cursor := crSQLWait;
  frmClosingReportStatus := TfrmClosingReportStatus.Create(self);
  try
    frmClosingReportStatus.JobID := FJobID;
    frmClosingReportStatus.UserID := FUserID;
    frmClosingReportStatus.ShowModal;
  finally
    frmClosingReportStatus.Release;
    GetJobInfo(FJobID);
  end;
  Screen.Cursor := crDefault;
  gbJobInfo.SetFocus;
end;

procedure TfrmSchedulingDEF.edtFinalMeasureReviewedEnter(Sender: TObject);
var
  frmProductionSiteIssues : TfrmProductionSiteIssues;
begin
  if (datJobInfo.State in dsEditModes) or
      (datFollowUps.State in dsEditModes) or
       (datProductionData.State in dsEditModes) or
        (datProjectData.State in dsEditModes) or
         (datChangeLog.State in dsEditModes) or
          (datJobFieldMeasure.State in dsEditModes) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      SaveData;
    end
    else
    begin
      datJobInfo.Cancel;
      datFollowUps.Cancel;
      datProductionData.Cancel;
      datChangeLog.Cancel;
      datProjectData.Cancel;
      datJobFieldMeasure.Cancel;
    end;
  end;

  Screen.Cursor := crSQLWait;
  frmProductionSiteIssues := TfrmProductionSiteIssues.Create(Self);
  try
    frmProductionSiteIssues.JobID := FJobID;
    frmProductionSiteIssues.UserID := FUserID;
    frmProductionSiteIssues.ShowModal;
  finally
    frmProductionSiteIssues.Release;
  end;

  GetJobInfo(FJobID);
  GetSiteIssuesCount;
  Screen.Cursor := crDefault;
  gbFieldInfo.SetFocus;
end;

procedure TfrmSchedulingDEF.edtFinalSignOffDatePropertiesCloseUp(
  Sender: TObject);
begin
  if datProductionData.State in [dsEdit, dsInsert] then
  begin
    if Length(edtFinalSignOffDate.Text) = 0 then
    begin
      datProductionData.FieldByName('FinalSignOffBy').Clear;
      datProductionData.FieldByName('FinalSignOffDate').Clear;
    end
    else
      datProductionData.FieldByName('FinalSignOffBy').AsString := FUserID;
  end;
end;

procedure TfrmSchedulingDEF.edtProdBidDateEnter(Sender: TObject);
var
  frmCabinetBid: TfrmCabinetBid;
begin
  SaveData;

  if FJobClosed then
  begin
    MessageDlg('This Job is Closed.', mtInformation, [mbOK], 0);
    exit;
  end;

  frmCabinetBid := TfrmCabinetBid.Create(Self);
  try
    frmCabinetBid.JobID := FJobID;
    frmCabinetBid.UserID := FUserID;
    frmCabinetBid.ShowModal;
  finally
    frmCabinetBid.Release;

    GetJobInfo(FJobID);

    edtProdBidPricePerLF.Value := CalcBidPricePerLF(edtProdBidAmount.Value, edtProdBidLF.Value);
    edtQualifyStageCompleteDate.SetFocus;
  end;
end;

procedure TfrmSchedulingDEF.edtQualifyStageCompleteDatePropertiesCloseUp(
  Sender: TObject);
begin
  if datProjectData.State in [dsEdit, dsInsert] then
  begin
    if Length(edtQualifyStageCompleteDate.Text) = 0 then
    begin
      datProjectData.FieldByName('QualifyStageCompleteBy').Clear;
      datProjectData.FieldByName('QualifyStageCompleteDate').Clear;
    end
    else
      datProjectData.FieldByName('QualifyStageCompleteBy').AsString := FUserID;
  end;
end;

procedure TfrmSchedulingDEF.edtSelectionsReceivedPropertiesChange(
  Sender: TObject);
begin
  if datProductionData.State in [dsEdit, dsInsert] then
  begin
    if Length(VarToStr(edtSelectionsReceived.EditingValue)) <> 0 then
    begin
      edtSelectionsReceivedDate.Date := Now;
      edtSelectionsReceivedBy.Text := FUserID;
    end
    else
    begin
      edtSelectionsReceivedDate.Clear;
      edtSelectionsReceivedBy.Clear;
    end;
  end;
end;

procedure TfrmSchedulingDEF.edtSPSelectionsReceivedPropertiesChange(
  Sender: TObject);
begin
  if datProductionData.State in [dsEdit, dsInsert] then
  begin
    if Length(VarToStr(edtSPSelectionsReceived.EditingValue)) <> 0 then
    begin
      edtSPSelectionsReceivedDate.Date := Now;
      edtSPSelectionsReceivedBy.Text := FUserID;
    end
    else
    begin
      edtSPSelectionsReceivedDate.Clear;
      edtSPSelectionsReceivedBy.Clear;
    end;
  end;
end;

procedure TfrmSchedulingDEF.datChangeLogAfterPost(DataSet: TDataSet);
begin
  datJobInfo.Close;
  datJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
  datJobInfo.Open;

  datJobInfo.Edit;
  datJobInfo.FieldByName('Committed_Delivery_Date').AsDateTime := DataSet.FieldByName('CommittedDelivery').AsDateTime;
  datJobInfo.FieldByName('Site_Ready_Date').AsDateTime := DataSet.FieldByName('SiteReady').AsDateTime;
  datJobInfo.FieldByName('Mfg_Start').AsDateTime := DataSet.FieldByName('MfgStart').AsDateTime;
  datJobInfo.FieldByName('Planned_Install_Date').AsDateTime := DataSet.FieldByName('PlannedInstall').AsDateTime;
  datJobInfo.FieldByName('Services').AsString := DataSet.FieldByName('Services').AsString;
  datJobInfo.FieldByName('Committed_Delivery_Qualifier').Value := DataSet.FieldByName('DeliveryStatus').AsString;
  datJobInfo.Post;

  cmdUpdDaysStartCommit.Parameters.ParamByName('JobID').Value := FJobID;
  cmdUpdDaysStartCommit.Parameters.ParamByName('MfgStart').Value := datJobInfo.FieldByName('Mfg_Start').AsString;
  cmdUpdDaysStartCommit.Parameters.ParamByName('CommittedDeliveryDate').Value := datJobInfo.FieldByName('Committed_Delivery_Date').AsString;
  cmdUpdDaysStartCommit.Execute;
end;

procedure TfrmSchedulingDEF.datChangeLogBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('Comment').AsString) = 0 then
  begin
    MessageDlg('Please fill in the ''Comments'' field before posting a date change record.', mtError, [mbOK],0);
    Abort;
  end;

  if Length(DataSet.FieldByName('Contact').AsString) = 0 then
  begin
    MessageDlg('Please fill in the ''Contact'' field before posting a date change record.', mtError, [mbOK],0);
    Abort;
  end;

  if Length(DataSet.FieldByName('DeliveryStatus').AsString) = 0 then
  begin
    MessageDlg('Please fill in the ''Delivery Status'' field before posting a date change record.', mtError, [mbOK],0);
    Abort;
  end;

  if DataSet.FieldByName('SiteReady').IsNull then
  begin
    MessageDlg('Please fill in the ''Site Ready'' field before posting a date change record.', mtError, [mbOK],0);
    Abort;
  end;

  if DataSet.FieldByName('MfgStart').IsNull then
  begin
    MessageDlg('Please fill in the ''Mfg Start'' field before posting a date change record.', mtError, [mbOK],0);
    Abort;
  end;

  if DataSet.FieldByName('CommittedDelivery').IsNull then
  begin
    MessageDlg('Please fill in the ''Committed Delivery'' field before posting a date change record.', mtError, [mbOK],0);
    Abort;
  end;

  if DataSet.FieldByName('PlannedInstall').IsNull then
  begin
    MessageDlg('Please fill in the ''Planned Install'' field before posting a date change record.', mtError, [mbOK],0);
    Abort;
  end;
end;

procedure TfrmSchedulingDEF.datChangeLogNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LogInDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedInBy').AsString := FUserID;
  DataSet.FieldByName('JobID').AsInteger := FJobID;

  qryLastChangeLog.Close;
  qryLastChangeLog.Parameters.ParamByName('JobID').Value := FJobID;
  qryLastChangeLog.Open;
  if qryLastChangeLog.RecordCount = 1 then
  begin
    DataSet.FieldByName('Services').AsString := qryLastChangeLog.FieldByName('Services').AsString;
    if not(qryLastChangeLog.FieldByName('SiteReady').IsNull) then
      DataSet.FieldByName('SiteReady').AsDateTime := qryLastChangeLog.FieldByName('SiteReady').AsDateTime;
    if not(qryLastChangeLog.FieldByName('MfgStart').IsNull) then
      DataSet.FieldByName('MfgStart').AsDateTime := qryLastChangeLog.FieldByName('MfgStart').AsDateTime;
    if not(qryLastChangeLog.FieldByName('CommittedDelivery').IsNull) then
      DataSet.FieldByName('CommittedDelivery').AsDateTime := qryLastChangeLog.FieldByName('CommittedDelivery').AsDateTime;
    if not(qryLastChangeLog.FieldByName('PlannedInstall').IsNull) then
      DataSet.FieldByName('PlannedInstall').AsDateTime := qryLastChangeLog.FieldByName('PlannedInstall').AsDateTime;
  end;
  qryLastChangeLog.Close;

end;

procedure TfrmSchedulingDEF.datFollowUpsBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('Why').AsString) = 0 then
  begin
    MessageDlg('Please enter a Comment.', mtError, [mbOK],0);
    Abort;
  end;

  if DataSet.FieldByName('changeto').IsNull then
  begin
    MessageDlg('Please enter a Follow-Up date.', mtError, [mbOK],0);
    Abort;
  end;

  if Length(DataSet.FieldByName('Contact').AsString) = 0 then
  begin
    MessageDlg('Please enter a Contact.', mtError, [mbOK],0);
    Abort;
  end;
end;

procedure TfrmSchedulingDEF.datFollowUpsNewRecord(DataSet: TDataSet);
var
  sJobNumPart : String;
begin
  if edPart.Text <> '' then
      sJobNumPart := edJobNum.Text + '-' + edPart.Text
    else
      sJobNumPart:= edJobNum.Text;

  DataSet.FieldByName('Datelogged').AsDateTime := Now;
  DataSet.FieldByName('userlogged').AsString := FUserID;
  DataSet.FieldByName('Fielda').AsString := 'FollowUp';
  DataSet.FieldByName('JobID').AsString := sJobNumPart;
  DataSet.FieldByName('JobID_New').AsInteger  := FJobID;
  DataSet.FieldByName('JobID_New').AsInteger  := FJobID;

  if FCalling = 'Project' then DataSet.FieldByName('FollowUpSource').AsString := 'Sales and Merch.'
  else
  if FCalling = 'LotStatus' then DataSet.FieldByName('FollowUpSource').AsString := 'Selections Processing'
  else
  if FCalling = 'Finalize' then DataSet.FieldByName('FollowUpSource').AsString := 'Order Processing PM'
  else
  if FCalling = 'Delivery' then DataSet.FieldByName('FollowUpSource').AsString := 'Order Processing PM'
  else
  if FCalling = 'Selection' then DataSet.FieldByName('FollowUpSource').AsString := 'Cabinet Design'
  else
  if FCalling = 'PurchaseOrders' then DataSet.FieldByName('FollowUpSource').AsString := 'Selections Processing'
  else
    DataSet.FieldByName('FollowUpSource').AsString := 'Cab';

end;

procedure TfrmSchedulingDEF.datJobFieldMeasureNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmSchedulingDEF.datJobInfoAfterOpen(DataSet: TDataSet);
begin
  cbPCTPM.Enabled := DataSet.FieldByName('pd_pctPM').IsNull;
//  edtSPFinalized_Sales_Amount.Enabled := DataSet.FieldByName('Finalized_Sales').IsNull;
  FJobClosed := not(DataSet.FieldByName('BidResultDate').IsNull);
  edtProdBidPricePerLF.Value := CalcBidPricePerLF(edtProdBidAmount.Value, edtProdBidLF.Value);
  edtTargetFinalizedAmount.Enabled := DataSet.FieldByName('Target_Finalized_Amount').IsNull;
  cbProjectID.Enabled := DataSet.FieldByName('ProjectID').IsNull;

  edtBidFinalizedSalesAmount.Enabled := (DataSet.FieldByName('Finalized_Sales_Amount').IsNull);
  edtSPFinalizedSalesAmount.Enabled := (DataSet.FieldByName('Finalized_Sales_Amount').IsNull);

  cxLabel30.Visible := (DataSet.FieldByName('Part').AsString = 'A') or (Length(DataSet.FieldByName('Part').AsString) = 0);
  edtContractAmendmentNumber.Visible := cxLabel30.Visible;
  cxLabel49.Visible := cxLabel30.Visible;
  edtBaseContractAmount.Visible := cxLabel30.Visible;
end;

procedure TfrmSchedulingDEF.datJobInfoBeforePost(DataSet: TDataSet);
begin
  if (DataSet.FieldByName('Lot_Status').AsString = 'UnSold') and
      (Dataset.FieldByName('pd_BuyerNotification').AsString <> '')  then
    DataSet.FieldByName('Lot_Status').AsString := 'Sold';
end;

procedure TfrmSchedulingDEF.datProductionDataAfterOpen(DataSet: TDataSet);
begin
  edtSelectionsReceived.Enabled := DataSet.FieldByName('SelectionsReceived').IsNull;
  edtSPSelectionsReceived.Enabled := DataSet.FieldByName('SelectionsReceived').IsNull;
end;

procedure TfrmSchedulingDEF.datProductionDataBeforePost(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('SelectionsReceived').IsNull) and not(CanBuilderApprove(Dataset.FieldByName('JobID').AsInteger)) then
  begin
    MessageDlg('Error - Selector must be Builder Approved and Finalized before further processing', mtWarning, [mbOK], 0);
    Abort;
  end;

  if DataSet.FieldByName('FinalSignOffDate').IsNull then

end;

procedure TfrmSchedulingDEF.datProductionDataNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmSchedulingDEF.datProjectDataNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmSchedulingDEF.edtpd_BuyerNotificationEnter(Sender: TObject);
begin
  if cbCustomerName.Text = '' then
  begin
    MessageDlg('Please enter Customer Name.', mtWarning, [mbOK], 0);
    gbStage1.SetFocus;
    exit;
  end;
end;

procedure TfrmSchedulingDEF.dbCustomerApprovalEnter(Sender: TObject);
begin
  if dbProposalSent.Text = '' then
  begin
    MessageDlg('Please enter Proposal Sent Date.', mtWarning, [mbOK], 0);
    dbProposalSent.SetFocus;
    exit;
  end;
end;

procedure TfrmSchedulingDEF.dbDocsSentBuilderEnter(Sender: TObject);
begin
  if dbProposalSent.Text = '' then
  begin
    MessageDlg('Please enter Proposal Sent Date.', mtWarning, [mbOK], 0);
    gbStage3.SetFocus;
    exit;
  end;

  if ((edCabSold.Text = '') OR (edAppSold.Text = '')) then
  begin
    MessageDlg('Please complete entering Cabinet and Appliance Sold Amounts.', mtWarning, [mbOK], 0);
    edCabSold.SetFocus;
    exit;
  end;
end;

procedure TfrmSchedulingDEF.dbCustomerMeetingEnter(Sender: TObject);
var
  frmChangeLogCustomerMeeting: TfrmChangeLogCustomerMeeting;
begin
  if cbCustomerName.Text = '' then
  begin
    MessageDlg('Please enter Customer Name.', mtWarning, [mbOK], 0);
    cbCustomerName.SetFocus;
  end
  else
  begin

    Screen.Cursor := crSQLWait;
    btnPost.Click;
    frmChangeLogCustomerMeeting := TfrmChangeLogCustomerMeeting.Create(Self);
    try
      frmChangeLogCustomerMeeting.JobID := FJobID;
      frmChangeLogCustomerMeeting.UserID := FUserID;
      frmChangeLogCustomerMeeting.ShowModal;
    finally
      frmChangeLogCustomerMeeting.Release;
      GetJobInfo(FJobID);
    end;
    Screen.Cursor := crDefault;
    ToolBar1.SetFocus;
  end;
end;

procedure TfrmSchedulingDEF.dbProposalSentEnter(Sender: TObject);
begin
  if edtpd_BuyerNotification.Text = '' then
  begin
    MessageDlg('Please enter Buyer Notification Date.', mtWarning, [mbOK], 0);
    gbStage2.SetFocus;
    exit;
  end;

  if (edCabQuote.Text = '') then
  begin
    MessageDlg('Please enter Cabinet Upgrade Proposal Amount.', mtWarning, [mbOK], 0);
    edCabQuote.SetFocus;
    exit;
  end;

end;

procedure TfrmSchedulingDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datJobInfo.State in dsEditModes) or
      (datFollowUps.State in dsEditModes) or
       (datProductionData.State in dsEditModes) or
        (datProjectData.State in dsEditModes) or
         (datChangeLog.State in dsEditModes) or
          (datJobFieldMeasure.State in dsEditModes) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      SaveData;
    end;
  end;
end;

procedure TfrmSchedulingDEF.FormShow(Sender: TObject);
begin
  Toolbar1.SetFocus;
  ScrollBox1.VertScrollBar.Position := 0;

  btnGoldenKey.Enabled := dmProdSchedule.AllowProductionSched(FUserID);
  qryPCTOrderProcess.Close;
  qryPCTOrderProcess.Open;
  qryPCTDesigner.Close;
  qryPCTDesigner.Open;
  qryBidandMerch.Close;
  qryBidandMerch.Open;

  GetJobInfo(FJobID);
  GetJobFieldMeasure(FJobID);
  GetJobContacts(FJobID);
  GetFollowUps(FJobID);
  GetAmended(FJobID);
  GetChangeLog(FJobID);

  dxComponentPrinter1Link1.ReportTitle.Text := ': Contractor:' + edContractor.Text + '; Project: '+ cbProjectID.Text + '; Lot#: '+ edLotNum.Text  ;

  //Lock Down Panels
  if edtpd_BuyerNotification.Text <> '' then
  begin
    cbCustomerName.Enabled := False;
    edtpd_BuyerNotification.Enabled := False;
  end;

  if dbProposalSent.Text <> '' then
  begin
    edCabQuote.Enabled := False;
    dbProposalSent.Enabled := False;
  end;

  if dbDocsSentBuilder.Text <> '' then
  begin
    edCabSold.Enabled := False;
    edAppSold.Enabled := False;
    dbSelectionsAuth.Enabled := False;
    dbDrawingsAuth.Enabled := False;
    dbDocsSentBuilder.Enabled := False;
  end;

  qryProductLineSummary.Close;
  qryProductLineSummary.Parameters.ParamByName('JobID').Value := FJobID;
  qryProductLineSummary.Open;

  qryProjectList.Close;
  qryProjectList.Parameters.ParamByName('ContractorID').Value := datJobInfo.FieldByName('ContractorID').AsInteger;
  qryProjectList.Open;

  qrySpecHome.Close;
  qrySpecHome.Open;

  if FShowDates then
    pcFollowUpsDates.ActivePageIndex := 1
  else
    pcFollowUpsDates.ActivePageIndex := 0;

  if FSelection then
    pcSelectionScheduling.ActivePageIndex := 0
  else
  begin
    pcSelectionScheduling.ActivePageIndex := 1;
  end;

  if (ContainsText(FCalling,'Selection')) then
  begin
    pcSelectionScheduling.ActivePageIndex := 1;
  end
  else
  if (ContainsText(FCalling,'LotStatus')) or
       (ContainsText(FCalling,'PurchaseOrders')) then
  begin
    pcSelectionScheduling.ActivePageIndex := 2;
  end
  else
  if (ContainsText(FCalling,'Delivery')) then
  begin
    pcSelectionScheduling.ActivePageIndex := 3;
  end;

  btnSilver.Enabled := AllowSilver(FUserID);
  btnCloseOut.Enabled := Calling = 'Project';

  qryCustomerName.Close;
  qryCustomerName.Open;
  qryCustomerName.First;
  cbCustomerName.Properties.Items.Clear;
  while not qryCustomerName.eof do
  begin
    cbCustomerName.Properties.Items.Append(qryCustomerName.FieldByName('Name').AsString);
    qryCustomerName.Next;
  end;
  qryCustomerName.Close;

  GetSiteIssuesCount;

  tvFollowUps.DataController.Filter.BeginUpdate;
  try
    tvFollowUps.DataController.Filter.Root.Clear;
    if FCalling = 'Project' then tvFollowUps.DataController.Filter.Root.AddItem(tvFollowUpsFollowUpSource, foEqual, 'Sales and Merch.','Sales and Merch.');
    if FCalling = 'Selection' then tvFollowUps.DataController.Filter.Root.AddItem(tvFollowUpsFollowUpSource, foEqual, 'Cabinet Design','Cabinet Design');
    if FCalling = 'LotStatus' then tvFollowUps.DataController.Filter.Root.AddItem(tvFollowUpsFollowUpSource, foEqual, 'Selections Processing','Selections Processing');
    if FCalling = 'Finalize' then tvFollowUps.DataController.Filter.Root.AddItem(tvFollowUpsFollowUpSource, foEqual, 'Order Processing PM','Order Processing PM');
    if FCalling = 'Delivery' then tvFollowUps.DataController.Filter.Root.AddItem(tvFollowUpsFollowUpSource, foEqual, 'Order Processing PM','Order Processing PM');
    if FCalling = 'PurchaseOrders' then tvFollowUps.DataController.Filter.Root.AddItem(tvFollowUpsFollowUpSource, foEqual, 'Selections Processing','Selections Processing');
  finally
    tvFollowUps.DataController.Filter.Active := True;
    tvFollowUps.DataController.Filter.EndUpdate;
  end;

  GetHardwareSelectedCount;
end;

procedure TfrmSchedulingDEF.GetAmended(const aJobID: integer);
begin
  qryContractAmended.Close;
  qryContractAmended.Parameters.ParamByName('JobID').Value := aJobID;
  qryContractAmended.Open;
end;

procedure TfrmSchedulingDEF.GetChangeLog(const aJobID: integer);
begin
  datChangeLog.Close;
  datChangeLog.Parameters.ParamByName('JobID').Value := aJobID;
  datChangeLog.Open;
end;

procedure TfrmSchedulingDEF.GetFollowUps(const aJobID: integer);
begin
  datFollowUps.Close;
  datFollowUps.Parameters.ParamByName('JobID').Value := aJobID;
  datFollowUps.Open;
end;

procedure TfrmSchedulingDEF.GetHardwareSelectedCount;
begin
  btnCreatePOs.Enabled := False;

  qryHardwareSelectedCount.Close;
  qryHardwareSelectedCount.Parameters.ParamByName('JobID').Value := FJobID;
  qryHardwareSelectedCount.Open;
  if (qryHardwareSelectedCount.RecordCount = 1) and
     (qryHardwareSelectedCount.FieldByName('HardwareOptions').AsInteger > 0) then
  begin
    btnCreatePOs.Caption :=  'PO Items (Has HW)';
    btnCreatePOs.Enabled := True;
  end
  else
  begin
    btnCreatePOs.Caption :=  'PO Items (No HW)';
  end;

  qryHardwareSelectedCount.Close;
end;

procedure TfrmSchedulingDEF.GetJobContacts(const aJobID: Integer);
begin
  qryJobContacts.Close;
  qryJobContacts.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobContacts.Open;
end;

procedure TfrmSchedulingDEF.GetJobFieldMeasure(const aJobID: integer);
begin
  datJobFieldMeasure.Close;
  datJobFieldMeasure.Parameters.ParamByName('JobID').Value := aJobID;
  datJobFieldMeasure.Open;
end;

procedure TfrmSchedulingDEF.GetJobInfo(const aJobID: integer);
begin
  datJobInfo.Close;
  datJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
  datJobInfo.Open;

  datProductionData.Close;
  datProductionData.Parameters.ParamByName('JobID').Value := aJobID;
  datProductionData.Open;

  datProjectData.Close;
  datProjectData.Parameters.ParamByName('JobID').Value := aJobID;
  datProjectData.OPen;

  qryCustomTeamLog.Close;
  qryCustomTeamLog.Parameters.ParamByName('JobID').Value := aJobID;
  qryCustomTeamLog.Open;

  qryStakeHolders.Close;
  qryStakeHolders.Parameters.ParamByName('ProjectID').Value := datJobInfo.FieldByname('ProjectID').AsInteger;
  qryStakeHolders.Parameters.ParamByName('PCOID').Value := datProductionData.FieldByName('PCOID').AsInteger;
  qryStakeHolders.Open;

  qryPlanAmendment.Close;
  qryPlanAmendment.Parameters.ParamByName('ProjectID').Value := datJobInfo.FieldByName('ProjectID').AsInteger;
  qryPlanAmendment.Parameters.ParamByName('PlanID').Value := datProductionData.FieldByName('PlanID').AsInteger;
  qryPlanAmendment.Parameters.ParamByName('ContractAddendumID').Value := qryStakeHolders.FieldByName('ContractAddendumID').AsInteger;
  qryPlanAmendment.Open;

  qryPlanInfo.Close;
  qryPlanInfo.Parameters.ParamByName('PlanID').Value := datProductionData.FieldByName('PlanID').AsInteger;
  qryPlanInfo.Open;

  GetProjectInfo(datJobInfo.FieldByName('ProjectID').AsInteger);
end;

procedure TfrmSchedulingDEF.GetProjectInfo(aProjectID: integer);
begin
  qryProjectInfo.Close;
  qryProjectInfo.Parameters.ParamByName('ProjectID').Value := aProjectID;
  qryProjectInfo.Open;

  btnProjectFolderLink.Enabled := Length(qryProjectInfo.FieldByName('ProjectFolderLink').AsString) <> 0;
end;

procedure TfrmSchedulingDEF.GetSiteIssuesCount;
begin
  qrySiteIssuesCount.Close;
  qrySiteIssuesCount.Parameters.ParamByName('JobID').Value := FJobID;
  qrySiteIssuesCount.Open;
  if qrySiteIssuesCount.RecordCount = 0 then
    btnSiteIssues.Caption := 'Site Concerns (0)'
  else
    btnSiteIssues.Caption := 'Site Concerns ('+qrySiteIssuesCount.FieldByName('SiteIssuesCount').AsString+')';

  qrySiteIssuesCount.Close;
end;

procedure TfrmSchedulingDEF.tvAllContactsTitleGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  if AText = 'Homeowner' then AText := '* Homeowner';
end;

procedure TfrmSchedulingDEF.tvChangeLogCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmSchedulingDEF.tvChangeLogColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmSchedulingDEF.tvChangeLogCommittedDeliveryPropertiesGetDayState(
  Sender: TObject; ADate: TDateTime; AState: TCustomDrawState; AFont: TFont;
  var ABackgroundColor: TColor);
begin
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

procedure TfrmSchedulingDEF.tvChangeLogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  tvChangeLog.OptionsView.DataRowHeight := 0;
  if (tvChangeLog.Controller.SelectedRecordCount <> 0) then AAllow:= False;
  if (tvChangeLog.Controller.SelectedRecordCount = 0) and (AItem = tvChangeLogComment) then
    tvChangeLog.OptionsView.DataRowHeight := 75;
end;

procedure TfrmSchedulingDEF.tvChangeLogEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmSchedulingDEF.tvChangeLogKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if tvChangeLog.Controller.FocusedRowIndex = -1 then
  begin
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
  end;
end;

procedure TfrmSchedulingDEF.tvChangeLogMfgStartPropertiesGetDayState(
  Sender: TObject; ADate: TDateTime; AState: TCustomDrawState; AFont: TFont;
  var ABackgroundColor: TColor);
begin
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

procedure TfrmSchedulingDEF.tvChangeLogMfgStartPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var
  SevenDaysAgo, sNewMfgStart: TDateTime;
  sNewStart, sCalcCommit, sCalcInst: String;
begin
  sNewStart := DisplayValue;

  if DisplayValue <> '' then
  begin
    SevenDaysAgo := Date - 7;
    sNewMfgStart := StrToDate(DisplayValue);
    if (sNewMfgStart <= SevenDaysAgo) then
    begin
      MessageDlg('Mfg Start Date cannot be over 6 days old.', mtError, [mbOK], 0);
      Exit;
    end;
  end;

  //CALCULATE DATES?
  if cbMfgStartCalc.Checked then
  begin

    //GET Committed Delivery (Mfg_Start + 7)
    with dmProdSchedule.qrySearch do
    begin
      Close;
      sql.Clear;
      sql.Add(
        'SELECT MAX(C.CalendarDays) AS CalendarDays '+
        'FROM '+
        '(SELECT TOP 7 CalendarDays '+
        ' FROM Calendar '+
        ' WHERE OfficeWorkdays = ''Workday'' '+
        '  AND CalendarDays > '+QuotedStr(sNewStart)+') C ');
      Open;
      Last;
      sCalcCommit := FieldValues['CalendarDays'];
    end;

	  //Calc install ate (Committed + 1)
	  with dmProdSchedule.qrySearch do
    begin
      Close;
      sql.Clear;
      sql.Add(
        'SELECT TOP(1) CalendarDays '+
        'FROM Calendar '+
        'WHERE ((OfficeWorkDays like ''Workday'') '+
        '  AND (CalendarDays > '''+sCalcCommit+''')) ');
      Open;
      sCalcInst := FieldValues['CalendarDays'];
    end;

    tvChangeLog.DataController.DataSet.FieldValues['CommittedDelivery'] := sCalcCommit; //DELIVERY
    tvChangeLog.DataController.DataSet.FieldValues['PlannedInstall'] := sCalcInst; //INSTALL
    tvChangeLog.DataController.DataSet.FieldValues['MfgStart'] := DisplayValue;
  end;
end;

procedure TfrmSchedulingDEF.tvChangeLogPlannedInstallPropertiesGetDayState(
  Sender: TObject; ADate: TDateTime; AState: TCustomDrawState; AFont: TFont;
  var ABackgroundColor: TColor);
begin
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

procedure TfrmSchedulingDEF.tvChangeLogSiteReadyPropertiesGetDayState(
  Sender: TObject; ADate: TDateTime; AState: TCustomDrawState; AFont: TFont;
  var ABackgroundColor: TColor);
begin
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

procedure TfrmSchedulingDEF.tvChangeLogSiteReadyPropertiesValidate(
  Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var
  sSiteReady, sCommitted, sPlanned, sMfgStart:String;
begin
  sSiteReady := DisplayValue;

  //CALCULATE DATES?
  if cbSiteReadyCalc.Checked then
  begin

    // Get Committed = Ready
    with dmProdSchedule.qrySearch do
    begin
      Close;
      sql.Clear;
      sql.Add(
        'SELECT TOP(1) CalendarDays '+
        'FROM Calendar '+
        'WHERE ((OfficeWorkDays like ''Workday'') AND (CalendarDays >= '''+sSiteReady+''')) ');
      Open;
      sCommitted := FieldValues['CalendarDays'];
    end;

    //GET PLANNED INSTALL DATE (SITE + 1)
    with dmProdSchedule.qrySearch do
    begin
      Close;
      sql.Clear;
      sql.Add(
        'SELECT TOP(1) CalendarDays '+
        'FROM Calendar '+
        'WHERE ((OfficeWorkDays like ''Workday'') AND (CalendarDays > '''+sCommitted+''')) ');
      Open;
      sPlanned := FieldValues['CalendarDays'];
    end;

    //GET MFG START (SITE - 7)
    with dmProdSchedule.qrySearch do
    begin
      Close;
      sql.Clear;
      sql.Add(
        'SELECT TOP(7) CalendarDays '+
        'FROM Calendar '+
        'WHERE ((OfficeWorkDays like ''Workday'') AND (CalendarDays < '''+sSiteReady+''')) '+
        'ORDER BY CalendarDays DESC ');
      Open;
      Last;
      sMfgStart := FieldValues['CalendarDays'];
    end;

    tvChangeLog.DataController.DataSet.FieldValues['SiteReady'] := DisplayValue;  //SITE
    tvChangeLog.DataController.DataSet.FieldValues['CommittedDelivery'] := sCommitted; //DELIVERY
    tvChangeLog.DataController.DataSet.FieldValues['PlannedInstall'] := sPlanned; //INSTALL
    tvChangeLog.DataController.DataSet.FieldValues['MfgStart'] := sMfgStart; //MFG
  end;
end;

procedure TfrmSchedulingDEF.tvFollowUpsCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmSchedulingDEF.tvFollowUpsColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmSchedulingDEF.tvFollowUpsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  tvFollowUps.OptionsView.DataRowHeight := 0;
  if Sender.Controller.SelectedRecordCount <> 0 then AAllow:= False;
  if (tvFollowUps.Controller.SelectedRecordCount = 0) and (AItem = tvFollowUpsComments) then
    tvFollowUps.OptionsView.DataRowHeight := 75;
end;

procedure TfrmSchedulingDEF.tvFollowUpsEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmSchedulingDEF.tvFollowUpsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if tvChangeLog.Controller.FocusedRowIndex = -1 then
  begin
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
  end;
end;

procedure TfrmSchedulingDEF.lcSpecHomeIDEnter(Sender: TObject);
var
  frmChangeLogSpecHome: TfrmChangeLogSpecHome;
begin
  Screen.Cursor := crSQLWait;
  btnPost.Click;
  frmChangeLogSpecHome := TfrmChangeLogSpecHome.Create(Self);
  try
    frmChangeLogSpecHome.JobID := FJobID;
    frmChangeLogSpecHome.UserID := FUserID;
    frmChangeLogSpechome.ProductLineID := 1;
    frmChangeLogSpecHome.ShowModal;
  finally
    frmChangeLogSpecHome.Release;
    GetJobInfo(FJobID);
  end;
  Screen.Cursor := crDefault;
  ToolBar1.SetFocus;
end;

procedure TfrmSchedulingDEF.SaveData;
begin
  if datJobInfo.State in dsEditModes then datJobInfo.Post;
  if datFollowUps.State in dsEditModes then datFollowUps.Post;
  if datProductionData.State in dsEditModes then datProductionData.Post;
  if datProjectData.State in dsEditModes then datProjectData.Post;
  if datChangeLog.State in dsEditModes then datChangeLog.Post;
  if datJobFieldMeasure.State in dsEditModes then datJobFieldMeasure.Post;
end;

procedure TfrmSchedulingDEF.ScrollBox1MouseWheel(Sender: TObject;
  Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint;
  var Handled: Boolean);
var
  I: Integer;
begin
  Handled := PtInRect(ScrollBox1.ClientRect, ScrollBox1.ScreenToClient(MousePos));
  if Handled then
    for I := 1 to Mouse.WheelScrollLines do
    try
      if WheelDelta > 0 then
        ScrollBox1.Perform(WM_VSCROLL, SB_LINEUP, 0)
      else
        ScrollBox1.Perform(WM_VSCROLL, SB_LINEDOWN, 0);
    finally
      ScrollBox1.Perform(WM_VSCROLL, SB_ENDSCROLL, 0);
    end;
end;

procedure TfrmSchedulingDEF.tvJobContactsDblClick(Sender: TObject);
var
  iRecordID: Integer;
  sRole, sContactID: String;
  frmJobContactList: TfrmJobContactList;
  SelectedContactID: Integer;
begin
  Screen.Cursor := crHourglass;
  iRecordID := tvJobContacts.Controller.SelectedRecords[0].RecordIndex;
  sRole := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsRoleType.Index));
  sContactID := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsID.Index));

  frmJobContactList := TfrmJobContactList.Create(Self);
  try
    frmJobContactList.JobID := FJobID;
    frmJobContactList.Role := sRole;
    frmJobContactList.UserID := FUserID;
    frmJobContactList.SelectedContactID := StrToIntDef(sContactID, 0);
    frmJobContactList.ShowModal;
  finally
    frmJobContactList.Release;
    Screen.Cursor := crDefault;
    if SelectedContactID <> -1 then
    begin
      GetJobContacts(FJobID);
    end;
  end;
end;

procedure TfrmSchedulingDEF.tvJobContactsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvJobContactsEmail then AAllow := True;
end;

procedure TfrmSchedulingDEF.tvPLSummaryProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  ProductLine := (ARecord.Values[Aitem.Index]);
  if (ContainsText(ProductLine, 'Design Service')) then aStyle := styDesignService;
  if (ContainsText(ProductLine, 'Cabinet')) then aStyle := styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then aStyle := stySolidSurface;
  if (ContainsText(ProductLine, 'Tile')) then aStyle := styTile;
  if (ContainsText(ProductLine, 'Wood')) then aStyle := styWood;
  if (ContainsText(ProductLine, 'Carpet')) then aStyle := styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then aStyle := styAppliances;
  if (ContainsText(ProductLine, 'Window Covering')) then aStyle := styWindow;
end;

procedure TfrmSchedulingDEF.UpdateJobRole(const aRole: String;
  const aJobID: Integer);
var
  SQL: String;
begin
  SQL := 'UPDATE PCJobData SET Role_' + StringReplace(aRole, ' ', '_',
    [rfReplaceAll]) + ' = NULL WHERE ID = ' + IntToStr(aJobID);

  updJobRole.CommandText := SQL;
  updJobRole.Execute;
end;

end.


