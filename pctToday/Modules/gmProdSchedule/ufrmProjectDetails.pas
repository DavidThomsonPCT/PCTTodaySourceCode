unit ufrmProjectDetails;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxTextEdit, cxHyperLinkEdit, cxCalendar, cxMemo,
  cxDBLookupComboBox, System.Actions, Vcl.ActnList, Vcl.ComCtrls, Vcl.ToolWin,
  Data.Win.ADODB, Vcl.ExtCtrls, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, Vcl.Menus, cxContainer,
  cxDBEdit, cxLookupEdit, cxDBLookupEdit, cxDropDownEdit, cxCurrencyEdit,
  cxMaskEdit, Vcl.StdCtrls, cxCheckBox, cxLabel, cxDBLabel, cxImageComboBox,
  System.UITypes, System.TypInfo, System.Rtti, System.StrUtils, cxButtons,
  dxmdaset, Datasnap.DBClient, Datasnap.Provider, ShellAPI, cxTimeEdit, cxPC,
  dxCore, cxDateUtils, System.Math, System.DateUtils,
  dxBarBuiltInMenu, dxSpellCheckerCore, dxSpellChecker, cxGridBandedTableView,
  cxGridDBBandedTableView, dxUIAClasses;

type
  TControlProc = reference to procedure(const AControl: TControl);

type
  TfrmProjectDetails = class(TForm)
    qryJobContacts: TADODataSet;
    dsJobContacts: TDataSource;
    pmClearContacts: TPopupMenu;
    Clear1: TMenuItem;
    updJobRole: TADOCommand;
    dsFollowUp: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsBusiness: TDataSource;
    qryBusiness: TADODataSet;
    datJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    datFollowUp: TADODataSet;
    datCabinet: TADODataSet;
    dsCabinet: TDataSource;
    qryProductLineRole: TADODataSet;
    splContactsProductLines: TSplitter;
    qryJobStatus: TADODataSet;
    dsJobStatus: TDataSource;
    qryMethodOfContactJobs: TADODataSet;
    dsMethodOfContactJobs: TDataSource;
    qryContractorInfo: TADODataSet;
    qryRecipients: TADODataSet;
    qryContactInfo: TADODataSet;
    datOPSFollowUps: TADODataSet;
    dsOPSFollowUps: TDataSource;
    qrySpecHome: TADODataSet;
    dsSpecHome: TDataSource;
    qryPaidAmount: TADODataSet;
    qryProjectList: TADODataSet;
    dsProjectList: TDataSource;
    datProductionProcess: TADODataSet;
    dsProductionProcess: TDataSource;
    datProjectData: TADODataSet;
    dsProjectData: TDataSource;
    qryBidandMerch: TADODataSet;
    dsBidandMerch: TDataSource;
    updCustomTeamLog: TADOCommand;
    cxStyleRepository1: TcxStyleRepository;
    styAdmin: TcxStyle;
    qryAllowSilver: TADODataSet;
    qryArchitects: TADODataSet;
    dsArchitects: TDataSource;
    qryDesigners: TADODataSet;
    dsDesigners: TDataSource;
    datProductProject: TADODataSet;
    dsProductProject: TDataSource;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    btnAdmin: TToolButton;
    ToolButton9: TToolButton;
    btnSilver: TToolButton;
    ToolButton5: TToolButton;
    btnContractor: TToolButton;
    ToolButton6: TToolButton;
    btnArcitect: TToolButton;
    ToolButton8: TToolButton;
    btnDesigner: TToolButton;
    ToolButton7: TToolButton;
    pnlLeft: TPanel;
    pnlJobInfoProduction: TJvCaptionPanel;
    Label385: TLabel;
    Label386: TLabel;
    cxLabel3: TcxLabel;
    edJobnum: TcxDBTextEdit;
    cxLabel4: TcxLabel;
    edPart: TcxDBTextEdit;
    cxLabel11: TcxLabel;
    edtContractor: TcxDBTextEdit;
    cxLabel12: TcxLabel;
    edJobName: TcxDBTextEdit;
    cxLabel13: TcxLabel;
    edJobLocation: TcxDBTextEdit;
    cxLabel40: TcxLabel;
    cbProjectID: TcxDBLookupComboBox;
    cxLabel15: TcxLabel;
    edNumUnits: TcxDBTextEdit;
    cxLabel16: TcxLabel;
    edNumPlans: TcxDBTextEdit;
    cxLabel17: TcxLabel;
    edNumModels: TcxDBTextEdit;
    cxLabel18: TcxLabel;
    cxLabel19: TcxLabel;
    cxLabel20: TcxLabel;
    dbModelHome: TcxDBDateEdit;
    cxLabel21: TcxLabel;
    cbProdSalesInitial: TcxDBComboBox;
    cxLabel30: TcxLabel;
    cbBidMerchPM: TcxDBLookupComboBox;
    cbArchitectID: TcxDBLookupComboBox;
    cbDesignerID: TcxDBLookupComboBox;
    cxLabel1: TcxLabel;
    edtMarketingName: TcxDBTextEdit;
    pnlContactsFollowUps: TPanel;
    pnlContacts: TJvCaptionPanel;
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
    pnlFollowUp: TJvCaptionPanel;
    pcFollowUps: TcxPageControl;
    tsSales: TcxTabSheet;
    grdFollowUps: TcxGrid;
    tvFollowUps: TcxGridDBTableView;
    tvFollowUpsAppID: TcxGridDBColumn;
    tvFollowUpsdatelogged: TcxGridDBColumn;
    tvFollowUpsuserlogged: TcxGridDBColumn;
    tvFollowUpsTeamCombo: TcxGridDBColumn;
    tvFollowUpsTeamText: TcxGridDBColumn;
    tvFollowUpscontact: TcxGridDBColumn;
    tvFollowUpswhy: TcxGridDBColumn;
    tvFollowUpsactiontaken: TcxGridDBColumn;
    tvFollowUpschangeto: TcxGridDBColumn;
    tvFollowUpsProductType: TcxGridDBColumn;
    lvFollowUps: TcxGridLevel;
    tsOperations: TcxTabSheet;
    grdOPSFollowUp: TcxGrid;
    tvOPSFollowUp: TcxGridDBTableView;
    tvOPSFollowUpID: TcxGridDBColumn;
    tvOPSFollowUpLoggedInDate: TcxGridDBColumn;
    tvOPSFollowUpLoggedInBy: TcxGridDBColumn;
    tvOPSFollowUpProductLineID: TcxGridDBColumn;
    tvOPSFollowUpFollowUpSource: TcxGridDBColumn;
    tvOPSFollowUpType: TcxGridDBColumn;
    tvOPSFollowUpContact: TcxGridDBColumn;
    tvOPSFollowUpFollowUpNotes: TcxGridDBColumn;
    tvOPSFollowUpActionTaken: TcxGridDBColumn;
    tvOPSFollowUpNextFollowUp: TcxGridDBColumn;
    lvOPSFollowUp: TcxGridLevel;
    cxLabel2: TcxLabel;
    cxLabel5: TcxLabel;
    qryArchitectDesignerPlans: TADODataSet;
    dsArchitectDesignerPlans: TDataSource;
    edtArchitecturalDoc: TcxDBTextEdit;
    edtDesignerDoc: TcxDBTextEdit;
    cxLabel6: TcxLabel;
    edtProjectAbbr: TcxDBTextEdit;
    qryProjectBidRevision: TADODataSet;
    dsProjectBidRevision: TDataSource;
    Label26: TLabel;
    qryBidRevisionCount: TADODataSet;
    cxLabel7: TcxLabel;
    edtBuilderInitials: TcxDBTextEdit;
    cxLabel8: TcxLabel;
    edtChangeOrderFileName: TcxDBTextEdit;
    qryChangeOrders: TADODataSet;
    dsChangeOrders: TDataSource;
    cxLabel9: TcxLabel;
    edtProposalFileName: TcxDBTextEdit;
    qryPCProjectData: TADODataSet;
    datPCOs: TADODataSet;
    dsPCOs: TDataSource;
    datProductionData: TADODataSet;
    dsProductionData: TDataSource;
    qryFrontBackEnd: TADODataSet;
    dsFrontBackEnd: TDataSource;
    qryPCOStatus: TADODataSet;
    styPCOStatus: TcxStyle;
    pnl1CabinetPRD: TJvCaptionPanel;
    pnlCabJobDescriptionPRD: TJvCaptionPanel;
    edtCabDescriptionPRD: TcxDBMemo;
    cxPageControl1: TcxPageControl;
    tsOldStages: TcxTabSheet;
    tsNewStages: TcxTabSheet;
    sbProcess: TScrollBox;
    pnlCabinetQualifyingPRD: TJvCaptionPanel;
    Label45: TLabel;
    Label203: TLabel;
    Label46: TLabel;
    Label47: TLabel;
    Label387: TLabel;
    Label71: TLabel;
    Label72: TLabel;
    Label73: TLabel;
    Label152: TLabel;
    Label161: TLabel;
    Label162: TLabel;
    btnProductBidsPRD: TButton;
    edtProdBidDate: TcxDBDateEdit;
    edtProdCabBidBy: TcxDBTextEdit;
    edtProdBidAmount: TcxDBCurrencyEdit;
    edtProdBidLF: TcxDBCurrencyEdit;
    edtProdBidPricePerLF: TcxCurrencyEdit;
    edtMerchandisingOpportunities: TcxDBDateEdit;
    edtDesignSuggestions: TcxDBDateEdit;
    edtLFAnalyticsTakeoffs: TcxDBDateEdit;
    edtCustomerProjectViability: TcxDBDateEdit;
    edtQualifyStageCompleteDate: TcxDBDateEdit;
    edtQualifyStageCompleteBy: TcxDBTextEdit;
    pnlCabBidPRD: TJvCaptionPanel;
    Label389: TLabel;
    Label390: TLabel;
    Label391: TLabel;
    Label392: TLabel;
    Label393: TLabel;
    Label6: TLabel;
    Label20: TLabel;
    Label23: TLabel;
    Label29: TLabel;
    edtApprovedDrawings: TcxDBDateEdit;
    edtPreliminaryOptionPricing: TcxDBDateEdit;
    edtLetterOfIntent: TcxDBDateEdit;
    edtBidStageCompleteDate: TcxDBDateEdit;
    edtBidStageCompleteBy: TcxDBTextEdit;
    edtBidRevision: TcxDBCurrencyEdit;
    edtBidAmount: TcxDBCurrencyEdit;
    edtBidDate: TcxDBDateEdit;
    mComments: TcxDBMemo;
    btnBidHistory: TcxButton;
    pnlCabSoldPRD: TJvCaptionPanel;
    Label394: TLabel;
    Label395: TLabel;
    Label396: TLabel;
    Label399: TLabel;
    Label400: TLabel;
    edtApprovedBaseDrawings: TcxDBDateEdit;
    edtSignContract: TcxDBDateEdit;
    edtintoPCTToday: TcxDBDateEdit;
    edtSoldStageCompleteBy: TcxDBTextEdit;
    edtSoldStageCompleteDate: TcxDBDateEdit;
    pnlPCOInfoPRD: TJvCaptionPanel;
    Label30: TLabel;
    Label31: TLabel;
    mPCODescription: TcxDBMemo;
    cbProjectPCOs: TcxLookupComboBox;
    pnlFrontEndPRD: TJvCaptionPanel;
    Label32: TLabel;
    Label33: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    Label39: TLabel;
    Label40: TLabel;
    Label41: TLabel;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    cxDBCurrencyEdit2: TcxDBCurrencyEdit;
    cxDBCurrencyEdit3: TcxDBCurrencyEdit;
    cxDBCurrencyEdit4: TcxDBCurrencyEdit;
    cxDBCurrencyEdit5: TcxDBCurrencyEdit;
    cxDBCurrencyEdit6: TcxDBCurrencyEdit;
    cxDBTextEdit1: TcxDBTextEdit;
    cxDBTextEdit2: TcxDBTextEdit;
    cxDBTextEdit3: TcxDBTextEdit;
    cxDBTextEdit4: TcxDBTextEdit;
    cxDBTextEdit5: TcxDBTextEdit;
    cxDBTextEdit6: TcxDBTextEdit;
    edtPCOAssignedDate: TcxDBDateEdit;
    pnlBackEndPRD: TJvCaptionPanel;
    Label43: TLabel;
    Label44: TLabel;
    Label49: TLabel;
    Label50: TLabel;
    Label51: TLabel;
    Label52: TLabel;
    cxDBCurrencyEdit7: TcxDBCurrencyEdit;
    cxDBCurrencyEdit8: TcxDBCurrencyEdit;
    cxDBCurrencyEdit9: TcxDBCurrencyEdit;
    cxDBTextEdit7: TcxDBTextEdit;
    cxDBTextEdit8: TcxDBTextEdit;
    cxDBTextEdit9: TcxDBTextEdit;
    pnlPCOCompletePRD: TJvCaptionPanel;
    Label42: TLabel;
    edtPCOCompleteDate: TcxDBDateEdit;
    pnlProjectClosedPRD: TJvCaptionPanel;
    Label53: TLabel;
    edtProjectCompleteDate: TcxDBDateEdit;
    pnlCabModelsPRD: TJvCaptionPanel;
    Label3: TLabel;
    Label5: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    edtLotsSpecificDrawings: TcxDBDateEdit;
    edtModelFrameWalkArchitecturalUpdates: TcxDBDateEdit;
    edtApprovedPO: TcxDBDateEdit;
    edtModelStageCompleteDate: TcxDBDateEdit;
    edtModelStageCompleteBy: TcxDBTextEdit;
    pnlCabFinalPRD: TJvCaptionPanel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label19: TLabel;
    edtOptionProgramPricingNumbers: TcxDBDateEdit;
    edtFinalDrawings: TcxDBDateEdit;
    edtASCProgram: TcxDBDateEdit;
    edtOptionProgramSelectors: TcxDBDateEdit;
    edtCabFiles: TcxDBDateEdit;
    edtHandoffMeetingtoBackEnd: TcxDBDateEdit;
    edtFinalMercStageCompleteBy: TcxDBTextEdit;
    edtFinalMercStageCompleteDate: TcxDBDateEdit;
    pnlCabProjectPRD: TJvCaptionPanel;
    Label21: TLabel;
    Label22: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    Label48: TLabel;
    Label7: TLabel;
    Label18: TLabel;
    edtLoadLotReleasesintoPCT: TcxDBDateEdit;
    edtProjectFrameWalkArchitecturalUpdates: TcxDBDateEdit;
    edtMerchandisingChanges: TcxDBDateEdit;
    edtPhasePricingUpdates: TcxDBDateEdit;
    edtDrawingRevisions: TcxDBDateEdit;
    edtProjectStageCompleteDate: TcxDBDateEdit;
    edtProjectStageCompleteBy: TcxDBTextEdit;
    edtCompleteDate: TcxDBDateEdit;
    edtCompleteBy: TcxDBTextEdit;
    pnlNewLead: TJvCaptionPanel;
    pnlNewBid: TJvCaptionPanel;
    pnlNewQualifying: TJvCaptionPanel;
    pnlLetter: TJvCaptionPanel;
    pnlActive: TJvCaptionPanel;
    pnlComplete: TJvCaptionPanel;
    cxLabel10: TcxLabel;
    cxLabel14: TcxLabel;
    cxLabel22: TcxLabel;
    cxLabel23: TcxLabel;
    edtLeadLoginBy: TcxDBTextEdit;
    edtLeadLoginDate: TcxDBDateEdit;
    edtLeadCompleteDate: TcxDBDateEdit;
    edtLeadCompleteBy: TcxDBTextEdit;
    Label1: TLabel;
    edtNewBidStageCompleteDate: TcxDBDateEdit;
    Label2: TLabel;
    edtNewBidStageCompleteBy: TcxDBTextEdit;
    Label4: TLabel;
    edtNewQualifyStageCompleteDate: TcxDBDateEdit;
    Label54: TLabel;
    edtNewQualifyStageCompleteBy: TcxDBTextEdit;
    Label55: TLabel;
    edtNewSoldStageCompleteDate: TcxDBDateEdit;
    Label56: TLabel;
    edtNewSoldStageCompleteBy: TcxDBTextEdit;
    Label57: TLabel;
    edtNewCompleteDate: TcxDBDateEdit;
    Label58: TLabel;
    edtNewCompleteBy: TcxDBTextEdit;
    Label59: TLabel;
    edtNewProjectCompleteDate: TcxDBDateEdit;
    Label60: TLabel;
    edtNewProjectStageCompleteBy: TcxDBTextEdit;
    pnlProductLinesSummary: TPanel;
    qryProductLineSummary: TADODataSet;
    dsProductLineSummary: TDataSource;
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
    srProductLines: TcxStyleRepository;
    styDesignService: TcxStyle;
    styCabinets: TcxStyle;
    stySolidSurface: TcxStyle;
    styTile: TcxStyle;
    styWood: TcxStyle;
    styCarpet: TcxStyle;
    styAppliances: TcxStyle;
    styWindow: TcxStyle;
    pnlBidRequest: TJvCaptionPanel;
    Label61: TLabel;
    Label62: TLabel;
    edtBidRequestCompleteDate: TcxDBDateEdit;
    edtBidRequestCompleteBy: TcxDBTextEdit;
    tvPLSummaryOffered: TcxGridDBColumn;
    pnlProjectSetup: TJvCaptionPanel;
    Label63: TLabel;
    Label64: TLabel;
    edtProjectSetupCompleteDate: TcxDBDateEdit;
    edtProjectSetupCompleteBy: TcxDBTextEdit;
    btnDesignStandards: TcxButton;
    btnCloseOut: TcxButton;
    btnJobFolderLink: TcxButton;
    btnProjectSetup: TcxButton;
    btnProjectSchedule: TcxButton;
    btnProjectPCOs: TcxButton;
    btnConstructionDocs: TcxButton;
    btnProjectContacts: TcxButton;
    btnOverview: TcxButton;
    qryDecision: TADODataSet;
    edtAverageHomeSqFt: TcxDBCurrencyEdit;
    edtSalesPriceRangeFrom: TcxDBCurrencyEdit;
    Label65: TLabel;
    cbSalesProbability: TcxDBComboBox;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datFollowUpBeforePost(DataSet: TDataSet);
    procedure datFollowUpNewRecord(DataSet: TDataSet);
    procedure datFollowUpAfterPost(DataSet: TDataSet);
    procedure Clear1Click(Sender: TObject);
    procedure tvJobContactsDblClick(Sender: TObject);
    procedure tvJobContactsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvFollowUpsCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvFollowUpsColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvFollowUpsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvFollowUpsEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure datCabinetNewRecord(DataSet: TDataSet);
    procedure btnCloseOutClick(Sender: TObject);
    procedure btnContractorClick(Sender: TObject);
    procedure btnArcitectClick(Sender: TObject);
    procedure btnDesignerClick(Sender: TObject);
    procedure btnAdminClick(Sender: TObject);
    procedure sbCabinetPRDMouseWheel(Sender: TObject; Shift: TShiftState;
      WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
    procedure tvFollowUpsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datJobInfoAfterOpen(DataSet: TDataSet);
    procedure datJobInfoBeforePost(DataSet: TDataSet);
    procedure btnJobFolderLinkClick(Sender: TObject);
    procedure edtProdBidDateEnter(Sender: TObject);
    procedure tvMeetingsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvFollowUpsTeamTextStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure datCabinetAfterOpen(DataSet: TDataSet);
    procedure tvTWCSubProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure btvTLSummaryEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure datOPSFollowUpsBeforePost(DataSet: TDataSet);
    procedure datOPSFollowUpsNewRecord(DataSet: TDataSet);
    procedure tvOPSFollowUpCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvOPSFollowUpEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvOPSFollowUpProductLineIDStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure btnProductBidsPRDClick(Sender: TObject);
    procedure datProjectDataNewRecord(DataSet: TDataSet);
    procedure edtQualifyStageCompleteDatePropertiesCloseUp(Sender: TObject);
    procedure edtBidStageCompleteDatePropertiesCloseUp(Sender: TObject);
    procedure edtSoldStageCompleteDatePropertiesCloseUp(Sender: TObject);
    procedure edtModelStageCompleteDatePropertiesCloseUp(Sender: TObject);
    procedure edtFinalStageCompleteDatePropertiesCloseUp(Sender: TObject);
    procedure edtProjectStageCompleteDatePropertiesCloseUp(Sender: TObject);
    procedure sbCabinetMouseWheel(Sender: TObject; Shift: TShiftState;
      WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
    procedure tvRevisionsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure cbBidMerchPMPropertiesInitPopup(Sender: TObject);
    procedure cbBidMerchPMPropertiesCloseUp(Sender: TObject);
    procedure btnJobFolderLinkMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure btnProjectSetupClick(Sender: TObject);
    procedure btnProjectScheduleClick(Sender: TObject);
    procedure btnProjectPCOsClick(Sender: TObject);
    procedure btnConstructionDocsClick(Sender: TObject);
    procedure btnConstructionDocsMouseDown(Sender: TObject;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure btnProjectContactsClick(Sender: TObject);
    procedure edtCompletedDatePropertiesCloseUp(Sender: TObject);
    procedure edtArchitecturalDocClick(Sender: TObject);
    procedure btnBidHistoryClick(Sender: TObject);
    procedure edtChangeOrderFileNameClick(Sender: TObject);
    procedure edtProposalFileNameClick(Sender: TObject);
    procedure cxDBTextEdit1PropertiesChange(Sender: TObject);
    procedure cxDBCurrencyEdit1Click(Sender: TObject);
    procedure cbProjectPCOsPropertiesChange(Sender: TObject);
    procedure sbProcessMouseWheel(Sender: TObject; Shift: TShiftState;
      WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
    procedure edtLeadCompleteDatePropertiesCloseUp(Sender: TObject);
    procedure edtNewBidStageCompleteDatePropertiesCloseUp(Sender: TObject);
    procedure edtNewQualifyStageCompleteDatePropertiesCloseUp(Sender: TObject);
    procedure edtNewSoldStageCompleteDatePropertiesCloseUp(Sender: TObject);
    procedure edtNewCompleteDatePropertiesCloseUp(Sender: TObject);
    procedure tvPLSummaryProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure edtBidRequestCompleteDatePropertiesCloseUp(Sender: TObject);
    procedure btnOverviewClick(Sender: TObject);
    procedure datProductionProcessNewRecord(DataSet: TDataSet);
    procedure edtProjectSetupCompleteDatePropertiesCloseUp(Sender: TObject);
    procedure btnDesignStandardsClick(Sender: TObject);
  private
    { Private declarations }
    FJobID, FContractorID, FProductLineID, FProjectID, FPCOID: Integer;
    FUserID, FProductLine: String;
    HasCabinets: Boolean;
    IsSales, IsSupervisor, IsAdmin, IsProject: Boolean;
    FJobClosed: boolean;
    FStage: String;
    FCallingTab: string;
    procedure SetProductLineRole(const aUserID: String);
    function JobNumPart(const aJobNum, aPart: String): String;
    procedure CancelData;
    procedure GetLookupData;
    procedure GetJobInfo(const aJobID: Integer);
    procedure GetJobContacts(const aJobID: Integer);
    procedure GetSalesFollowUps(const aJobID: Integer);
    procedure GetOperationsFollowUps(const aJobID: Integer);
    procedure GetCabinet(const aJobID: Integer);
    procedure GetProductionProcess(const aJobID: integer);
    procedure GetProductProject(const aProjectID: integer);
    procedure GetProductionData(const aJobID: integer);
    function HasStyleDisabledProp(AControl: TcxControl): Boolean;
    procedure SaveData;
    procedure SetStyleDisabed;
    procedure UpdateJobRole(const aRole: String; const aJobID: Integer);
    procedure GetAllData;
    procedure FilterOPSFollowUps(const aProductLineID: integer; aProductLine: string);
    function CalcBidPricePerLF(const aPrice, aLF: real): real;
    function AllowSilver(const aUserID: String): boolean;
    function GetStatusColor(const aDescription: String): integer;
    procedure GetDecision;
  public
    { Public declarations }
    property JobID: Integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
    property Stage: String read FStage write FStage;
    property PCOID: integer read FPCOID write FPCOID;
    property CallingTab: string read FCallingTab write FCallingTab;
  end;

var
  frmProjectDetails: TfrmProjectDetails;

implementation

{$R *.dfm}

uses udmProjectDetails, ufrmJobContactList, ufrmCloseOut, ufrmLeadsDataEntry,
  ufrmProductLineBids, ufrmCabinetBid, ugasBinder, ufrmProjectRevisionTracking,
  ufrmJobFolderLinkDEF, ufrmProjectPlansAmendments, ufrmProjectScheduleDEF,
  ufrmProjectPCOs, ufrmConstructionDocsLinkDEF, ufrmProjectAssignRole,
  ufrmArchitecturalDesignerPlanHistory, ufrmProjectBidHistory, ufrmChangeOrderHistory,
  ufrmPCOsDEF, ufrmProjectOverview, ufrmProjectDesignStandards;

procedure TfrmProjectDetails.acCancelExecute(Sender: TObject);
begin
  CancelData;
  tvFollowUps.OptionsView.DataRowHeight := 0;
end;

procedure TfrmProjectDetails.acSaveExecute(Sender: TObject);
begin
  SaveData;
  tvFollowUps.OptionsView.DataRowHeight := 0;
end;

procedure TfrmProjectDetails.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    ((datJobInfo.Active) and (datJobInfo.State in dsEditModes)) or
    ((datProjectData.Active) and (datProjectData.State in dsEditModes)) or
    ((datFollowUp.Active) and (datFollowUp.State in dsEditModes)) or
    ((datOPSFollowUps.Active) and (datOPSFollowUps.State in dsEditModes)) or
    ((datCabinet.Active) and (datCabinet.State in dsEditModes)) or
    ((datProductionProcess.Active) and (datProductionProcess.State in dsEditModes)) or
    ((datProductProject.Active) and (datProductProject.State in dsEditModes)) or
    ((datPCOs.Active) and (datPCOs.State in dsEditModes)) or
    ((datProductionData.Active) and (datProductionData.State in dsEditModes));

  acCancel.Enabled := acSave.Enabled;
end;

function TfrmProjectDetails.AllowSilver(const aUserID: String): boolean;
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

procedure TfrmProjectDetails.btnArcitectClick(Sender: TObject);
begin
  Screen.Cursor := crHourglass;

  if datJobInfo.FieldByName('ArchitectID').AsInteger = 0 then
  begin
    MessageDlg('No Architect assigned to this Job.', mtInformation, [mbOK], 0);
  end
  else
  begin
    try
      if frmLeadsDataEntry = nil then
        Application.CreateForm(TfrmLeadsDataEntry, frmLeadsDataEntry);

      with frmLeadsDataEntry do
      begin
        frmLeadsDataEntry.sSentContractor := cbArchitectID.Text;
        frmLeadsDataEntry.iContractorID := datJobInfo.FieldByName('ArchitectID').AsInteger;
        frmLeadsDataEntry.sCaller := 'BIDLOG';
        frmLeadsDataEntry.AsBusiness := 'Architect';
        frmLeadsDataEntry.ProductLine := FProductLine;
        frmLeadsDataEntry.ShowModal;
      end;
    finally
      FreeAndNil(frmLeadsDataEntry);
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProjectDetails.btnBidHistoryClick(Sender: TObject);
var
  frmProjectBidHistory: TfrmProjectBidHistory;
begin
  frmProjectBidHistory := TfrmProjectBidHistory.Create(self);
  try
    frmProjectBidHistory.JobID := FJobID;
    frmProjectBidHistory.UserID := FUserID;
    frmProjectBidHistory.IsSupervisor := IsSupervisor;
    frmProjectBidHistory.ShowModal;
  finally
    frmProjectBidHistory.Release;

    qryProjectBidRevision.Close;
    qryProjectBidRevision.Parameters.ParamByName('JobID').Value := FJobID;
    qryProjectBidRevision.Open;

    datJobInfo.Close;
    datJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
    datJobInfo.Open;

    qryBidRevisionCount.Close;
    qryBidRevisionCount.Parameters.ParamByName('JobID').Value := FJobID;
    qryBidRevisionCount.Open;
    btnBidHistory.Caption := 'Bid History ('+qryBidRevisionCount.FieldByName('BidRevisionCount').AsString+')';
    qryBidRevisionCount.Close;
  end;
end;

procedure TfrmProjectDetails.btnCloseOutClick(Sender: TObject);
var
  frmCloseOut: TfrmCloseOut;
begin
  Screen.Cursor := crHourglass;

  if (datJobInfo.State in dsEditModes) or
    (datProjectData.State in dsEditModes) or
    (datFollowUp.State in dsEditModes) or
    (datOPSFollowUps.State in dsEditModes) or
    (datCabinet.State in dsEditModes) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes)
    then
      SaveData
    else
      CancelData;
  end;

  frmCloseOut := TfrmCloseOut.Create(Self);
  try
    frmCloseOut.JobID := FJobID;
    frmCloseOut.UserID := FUserID;
    frmCloseOut.IsAdmin := IsSupervisor;
    frmCloseOut.Production := True;
    frmCloseOut.ShowDecision := True;
    frmCloseOut.ShowModal;
  finally
    frmCloseOut.Release;
    GetAllData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProjectDetails.btnConstructionDocsClick(Sender: TObject);
begin
  if Length(qryPCProjectData.FieldByName('ConstructionDocs').AsString) > 0 then
    ShellExecute(Handle, 'open', PChar(qryPCProjectData.FieldByName('ConstructionDocs').AsString), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmProjectDetails.btnConstructionDocsMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  frmConstructionDocsLinkDEF: TfrmConstructionDocsLinkDEF;
begin
  if Button = mbRight then
  begin
    frmConstructionDocsLinkDEF := TfrmConstructionDocsLinkDEF.Create(Self);
    try
      frmConstructionDocsLinkDEF.JobID := FJobID;
      frmConstructionDocsLinkDEF.ShowModal;
    finally
      frmConstructionDocsLinkDEF.Release;
      GetJobInfo(FJobID);
    end;
  end;
end;

procedure TfrmProjectDetails.btnContractorClick(Sender: TObject);
begin
  Screen.Cursor := crHourglass;
  if datJobInfo.FieldByName('ContractorID').AsInteger = 0 then
  begin
    MessageDlg('No Contractor assigned to this Job.', mtInformation, [mbOK], 0);
  end
  else
  begin
    try
      if frmLeadsDataEntry = nil then
        Application.CreateForm(TfrmLeadsDataEntry, frmLeadsDataEntry);

      with frmLeadsDataEntry do
      begin
        frmLeadsDataEntry.SelectedContractor := edtContractor.Text;
        frmLeadsDataEntry.iContractorID := datJobInfo.FieldByName('ContractorID').AsInteger;
        frmLeadsDataEntry.sContractor := edtContractor.Text;
        frmLeadsDataEntry.ProductLine := 'Cabinets';
        frmLeadsDataEntry.AsBusiness := 'Contractor';
        frmLeadsDataEntry.ShowModal;
      end;
    finally
      FreeAndNil(frmLeadsDataEntry);
      datJobInfo.Close;
      datJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
      datJobInfo.Open;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProjectDetails.btnDesignerClick(Sender: TObject);
begin
  Screen.Cursor := crHourglass;

  if datJobInfo.FieldByName('DesignerID').AsInteger = 0 then
  begin
    MessageDlg('No Designer assigned to this Job.', mtInformation, [mbOK], 0);
  end
  else
  begin
    try
      if frmLeadsDataEntry = nil then
        Application.CreateForm(TfrmLeadsDataEntry, frmLeadsDataEntry);

      with frmLeadsDataEntry do
      begin
        frmLeadsDataEntry.sSentContractor := cbDesignerID.Text;
        frmLeadsDataEntry.iContractorID := datJobInfo.FieldByName('DesignerID').AsInteger;
        frmLeadsDataEntry.sCaller := 'BIDLOG';
        frmLeadsDataEntry.AsBusiness := 'Designer';
        frmLeadsDataEntry.ProductLine := FProductLine;
        frmLeadsDataEntry.ShowModal;
      end;
    finally
      FreeAndNil(frmLeadsDataEntry);
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProjectDetails.btnDesignStandardsClick(Sender: TObject);
var
  frmProjectDesignStandards: TfrmProjectDesignStandards;
begin
  frmProjectDesignStandards := TfrmProjectDesignStandards.Create(Self);
  try
    frmProjectDesignStandards.ProjectID := FProjectID;
    frmProjectDesignStandards.UserID := FUserID;
    frmProjectDesignStandards.ShowModal;
  finally
    frmProjectDesignStandards.Release;
  end;
end;

procedure TfrmProjectDetails.btvTLSummaryEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmProjectDetails.btnProjectScheduleClick(Sender: TObject);
var
  frmProjectScheduleDEF : TfrmProjectScheduleDEF;
begin
  inherited;
  frmProjectScheduleDEF := TfrmProjectScheduleDEF.Create(self);
  try
    frmProjectScheduleDEF.ProjectID := FProjectID;
    frmProjectScheduleDEF.UserID := FUserID;
    frmProjectScheduleDEF.ShowModal;
  finally
    frmProjectScheduleDEF.Release;
  end;
end;

procedure TfrmProjectDetails.btnJobFolderLinkClick(Sender: TObject);
begin
  ShellExecute(Handle, 'open', PChar(datJobInfo.FieldByName('JobFolderLink').AsString), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmProjectDetails.btnJobFolderLinkMouseDown(Sender: TObject;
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

procedure TfrmProjectDetails.btnOverviewClick(Sender: TObject);
var
  frmProjectOverview: TfrmProjectOverview;
begin
  SaveData;
  frmProjectOverview := TfrmProjectOverview.Create(Self);
  try
    frmProjectOverview.JobID := FJobID;
    frmProjectOverview.ShowModal;
  finally
    frmProjectOverview.Release;
    GetJobInfo(FJobID);
    GetProductionProcess(FJoBID);
  end;
end;

procedure TfrmProjectDetails.btnProductBidsPRDClick(Sender: TObject);
var
  frmProductLineBids: TfrmProductLineBids;
begin
  SaveData;
  Screen.Cursor := crSQLWait;
  frmProductLineBids := TfrmProductLineBids.Create(Self);
  try
    frmProductLineBids.JobID := FJobID;
    frmProductLineBids.UserID := FUserID;
    frmProductLineBids.ShowModal;
  finally
    frmProductLineBids.Release;
    GetAllData;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProjectDetails.btnProjectContactsClick(Sender: TObject);
var
  frmProjectAssignRole: TfrmProjectAssignRole;
begin
  frmProjectAssignRole := TfrmProjectAssignRole.Create(Self);
  try
    frmProjectAssignRole.JobID := FJobID;
    frmProjectAssignRole.UserID := FUserID;
    frmProjectAssignRole.IsProject := IsProject;
    frmProjectAssignRole.ShowModal;
  finally
    frmProjectAssignRole.Release;
    GetAllData;
  end;
end;

procedure TfrmProjectDetails.btnProjectPCOsClick(Sender: TObject);
var
  frmProjectPCOs : TfrmProjectPCOs;
begin
  inherited;
  frmProjectPCOs := TfrmProjectPCOs.Create(self);
  try
    frmProjectPCOs.ProjectID := FProjectID;
    frmProjectPCOs.UserID := gasBinder.UserID;
    frmProjectPCOs.ShowModal;
  finally
    frmProjectPCOs.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProjectDetails.btnProjectSetupClick(Sender: TObject);
var
  frmProjectPlansAmendments: TfrmProjectPlansAmendments;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmProjectPlansAmendments := TfrmProjectPlansAmendments.Create(Self);
  try
    frmProjectPlansAmendments.ProjectID := FProjectID;
    frmProjectPlansAmendments.UserID := FUserID;
    frmProjectPlansAmendments.ShowModal;
  finally
    frmProjectPlansAmendments.Release;
  end;

  Screen.Cursor := crDefault;
end;

procedure TfrmProjectDetails.btnAdminClick(Sender: TObject);
begin
  IsAdmin := btnAdmin.Down;
  if (btnSilver.Enabled) and (btnAdmin.Down) then
  begin
    edJobName.Enabled := True;
  end;
end;

function TfrmProjectDetails.CalcBidPricePerLF(const aPrice, aLF: real): real;
begin
  Result := 0;
  if (aLF = 0) or (aPrice = 0) then
  else
    Result := aPrice / aLF;
end;

procedure TfrmProjectDetails.CancelData;
begin
  if (datJobInfo.State in dsEditModes) then datJobInfo.Cancel;
  if (datProjectData.State in dsEditModes) then datProjectData.Cancel;
  if (datFollowUp.State in dsEditModes) then datFollowUp.Cancel;
  if (datOPSFollowUps.State in dsEditModes) then datOPSFollowUps.Cancel;
  if (datCabinet.State in dsEditModes) then datCabinet.Cancel;
  if (datProductionProcess.State in dsEditModes) then datProductionProcess.Cancel;
  if (datProductProject.State in dsEditModes) then datProductProject.Cancel;

  ToolBar1.SetFocus;
end;

procedure TfrmProjectDetails.cbBidMerchPMPropertiesCloseUp(Sender: TObject);
begin
  qryBidandMerch.Filtered := False;
end;

procedure TfrmProjectDetails.cbBidMerchPMPropertiesInitPopup(Sender: TObject);
begin
  qryBidandMerch.Filtered := True;
end;

procedure TfrmProjectDetails.cbProjectPCOsPropertiesChange(Sender: TObject);
begin
  FPCOID := StrToIntDef(VarToStr(TcxLookupComboBox(Sender).EditValue),0);
  edtPCOAssignedDate.Enabled := FPCOID <> 0;

  qryFrontBackEnd.Close;
  qryFrontBackEnd.Parameters.ParamByName('ProjectID').Value := FProjectID;
  qryFrontBackEnd.Parameters.ParamByName('PCOID').Value := FPCOID;
  qryFrontBackEnd.Open;
end;

procedure TfrmProjectDetails.Clear1Click(Sender: TObject);
var
  iRecordID: Integer;
  sRole: String;
begin
  iRecordID := tvJobContacts.Controller.SelectedRecords[0].RecordIndex;
  sRole := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsRoleType.Index));
  UpdateJobRole(sRole, FJobID);
  GetJobContacts(FJobID);
end;

procedure TfrmProjectDetails.cxDBCurrencyEdit1Click(Sender: TObject);
var
  frmPCOsDEF: TfrmPCOsDEF;
begin
  if FPCOID = 0  then exit;
  frmPCOsDEF := TfrmPCOsDEF.Create(Self);
  try
    frmPCOsDEF.PCOID := FPCOID;
    frmPCOsDEF.ProjectID := FProjectID;
    frmPCOsDEF.UserID := FUserID;
    frmPCOsDEF.ShowModal;
  finally
    frmPCOsDEF.Release;
    datPCOs.Close;
    datPCOs.Parameters.ParamByName('ProjectID').Value := FProjectID;
    datPCOs.Open;
  end;
end;

procedure TfrmProjectDetails.cxDBTextEdit1PropertiesChange(Sender: TObject);
begin
  styPCOStatus.Color := GetStatusColor(TcxDBTextEdit(Sender).Text);
  TcxDBTextEdit(Sender).Style.Color := styPCOStatus.Color;
end;

procedure TfrmProjectDetails.datCabinetAfterOpen(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('BidSubmitted').IsNull) then edtProdBidDate.Style.Color := clBtnFace;
  if not(DataSet.FieldByName('BidBy').IsNull) then edtProdCabBidBy.Style.Color := clBtnFace;
  if not(DataSet.FieldByName('bidamount').IsNull) then edtProdBidAmount.Style.Color := clBtnFace;
  if not(DataSet.FieldByName('LFbid').IsNull) then edtProdBidLF.Style.Color := clBtnFace;
end;

procedure TfrmProjectDetails.datCabinetNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmProjectDetails.datFollowUpAfterPost(DataSet: TDataSet);
begin
  updCustomTeamLog.Parameters.ParamByName('JobID').Value := DataSet.FieldByName('JobID_New').AsInteger;
  updCustomTeamLog.Parameters.ParamByName('Date').Value := DataSet.FieldByName('changeto').AsDateTime;
  updCustomTeamLog.Execute;
end;

procedure TfrmProjectDetails.datFollowUpBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('FollowUpSource').AsString) = 0 then
  begin
    MessageDlg('Please select a Team.', mtWarning, [mbOK], 0);
    abort;
  end;

  if Length(DataSet.FieldByName('Contact').AsString) = 0 then
  begin
    MessageDlg
      ('Please fill in the ''Contact'' field before posting a new follow-up record.',
      mtError, [mbOK], 0);
    abort;
  end;

  if Length(DataSet.FieldByName('Why').AsString) = 0 then
  begin
    MessageDlg
      ('Please fill in the ''Why'' field before posting a new follow-up record.',
      mtError, [mbOK], 0);
    abort;
  end;

  if DataSet.FieldByName('changeto').IsNull then
  begin
    MessageDlg
      ('Please fill in the ''Follow-up Date'' field before posting a new follow-up record.',
      mtError, [mbOK], 0);
    abort;
  end;

  if DataSet.FieldByName('ActionTaken').IsNull then
  begin
    MessageDlg
      ('Please fill in the ''Contact Method'' field before posting a new follow-up record.',
      mtError, [mbOK], 0);
    abort;
  end;
end;

procedure TfrmProjectDetails.datFollowUpNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('datelogged').AsDateTime := Now;
  DataSet.FieldByName('userlogged').AsString := FUserID;
  DataSet.FieldByName('FollowUpSource').AsString := 'Cab';

  DataSet.FieldByName('JobID_New').AsInteger := FJobID;
  DataSet.FieldByName('JobID').AsString :=
    JobNumPart(datJobInfo.FieldByName('JobNum').AsString,datJobInfo.FieldByName('Part').AsString);
  DataSet.FieldByName('fielda').Value := 'FollowUp';
  DataSet.FieldByName('ProductType').Value := 'General Bid';
end;

procedure TfrmProjectDetails.datJobInfoAfterOpen(DataSet: TDataSet);
begin
//  btnJobFolderLink.Enabled := Length(DataSet.FieldByName('JobFolderLink').AsString) > 0;
  FJobClosed := not(DataSet.FieldByName('BidResultDate').IsNull);
  IsProject := DataSet.FieldByName('PCProjectTypeID').AsInteger = 1;
  if IsProject then
    btnProjectContacts.Caption := 'Project Contacts'
  else
    btnProjectContacts.Caption := 'Job Contacts';


  qryPCProjectData.Close;
  qryPCProjectData.Parameters.ParamByName('JobID').Value := FJobID;
  qryPCProjectData.Open;

  btnConstructionDocs.Caption := 'Construction Docs';
  if Length(qryPCProjectData.FieldByName('ConstructionDocs').AsString) = 0 then
  begin
    btnConstructionDocs.Caption := 'No Construction Docs';
  end;

  btnProjectSetup.Enabled := not(DataSet.FieldByName('ProjectID').IsNull);
  cbProjectID.Enabled := DataSet.FieldByName('ProjectID').IsNull;
end;

procedure TfrmProjectDetails.datJobInfoBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('Contractor').AsString := edtContractor.Text;

  if (DataSet.FieldByName('Sales_Amount').IsNull) and not(DataSet.FieldByName('Approved_Sales').IsNull) then
  begin
    MessageDlg('Missing Sales Amount.', mtError, [mbOK], 0);
    Abort;
  end;

  if not(DataSet.FieldByName('Sales_Amount').IsNull) and (DataSet.FieldByName('ProjectID').IsNull) then
  begin
    MessageDlg('Missing Project Name.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmProjectDetails.datOPSFollowUpsBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('FollowUpNotes').AsString) = 0 then
  begin
    MessageDlg('Please enter a Follow Up Notes.', mtError, [mbOK], 0);
    Abort;
  end;

  if DataSet.FieldByName('FollowUpDate').IsNull then
  begin
    MessageDlg('Please enter a Follow Up Date.', mtError, [mbOK], 0);
    Abort;
  end;

  if DataSet.FieldByName('FollowUpDate').AsDateTime < Date then
  begin
    MessageDlg('Follow Up Date cannot be in the Past.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmProjectDetails.datOPSFollowUpsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProductLineID').AsInteger := 1;
  DataSet.FieldByName('LoggedInDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedInBy').AsString := FUserID;
  DataSet.FieldByName('FollowUpSource').AsString := 'OPS';
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmProjectDetails.datProductionProcessNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmProjectDetails.datProjectDataNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmProjectDetails.edtProdBidDateEnter(Sender: TObject);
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
    GetAllData;
    edtProdBidPricePerLF.Value := CalcBidPricePerLF(edtProdBidAmount.Value, edtProdBidLF.Value);
    edtQualifyStageCompleteDate.SetFocus;
  end;
end;

procedure TfrmProjectDetails.edtArchitecturalDocClick(Sender: TObject);
var
  frmArchitecturalDesignerPlanHistory: TfrmArchitecturalDesignerPlanHistory;
begin
  if Length(datProjectData.FieldByName('ProjectAbbr').AsString) = 0 then
  begin
    MessageDlg('Please Enter Project Initials', mtError, [mbOK], 0);
    Exit;
  end;

  frmArchitecturalDesignerPlanHistory := TfrmArchitecturalDesignerPlanHistory.Create(Self);
  try
    frmArchitecturalDesignerPlanHistory.JobID := FJobID;
    frmArchitecturalDesignerPlanHistory.UserID := FUserID;
    frmArchitecturalDesignerPlanHistory.ShowModal;
  finally
    frmArchitecturalDesignerPlanHistory.Release;
    qryArchitectDesignerPlans.Close;
    qryArchitectDesignerPlans.Parameters.ParamByName('JobID').Value := FJobID;
    qryArchitectDesignerPlans.Open;
  end;
  ToolBar1.SetFocus;
end;

procedure TfrmProjectDetails.edtBidRequestCompleteDatePropertiesCloseUp(
  Sender: TObject);
begin
  if TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(TcxDBDateEdit(Sender).Text) = 0 then
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('BidRequestCompleteBy').Clear
    else
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('BidRequestCompleteBy').AsString := FUserID;
  end;
end;

procedure TfrmProjectDetails.edtBidStageCompleteDatePropertiesCloseUp(
  Sender: TObject);
begin
  if TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(TcxDBDateEdit(Sender).Text) = 0 then
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('BidStageCompleteBy').Clear
    else
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('BidStageCompleteBy').AsString := FUserID;
  end;
end;

procedure TfrmProjectDetails.edtChangeOrderFileNameClick(Sender: TObject);
var
  frmChangeOrderHistory: TfrmChangeOrderHistory;
begin
  if FProjectID = 0 then
  begin
    MessageDlg('No Project Assigned.', mtError, [mbOK], 0);
    Exit;
  end;

  if Length(datProjectData.FieldByName('ProjectAbbr').AsString) = 0 then
  begin
    MessageDlg('Please Enter Project Initials', mtError, [mbOK], 0);
    Exit;
  end;

  frmChangeOrderHistory := TfrmChangeOrderHistory.Create(Self);
  try
    frmChangeOrderHistory.JobID := FJobID;
    frmChangeOrderHistory.UserID := FUserID;
    frmChangeOrderHistory.ShowModal;
  finally
    frmChangeOrderHistory.Release;

    qryChangeOrders.Close;
    qryChangeOrders.Parameters.ParamByName('JobID').Value := FJobID;
    qryChangeOrders.Open;
  end;
  ToolBar1.SetFocus;
end;

procedure TfrmProjectDetails.edtCompletedDatePropertiesCloseUp(Sender: TObject);
begin
  if TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(TcxDBDateEdit(Sender).Text) = 0 then
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('CompleteBy').Clear
    else
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('CompleteBy').AsString := FUserID;
  end;
end;

procedure TfrmProjectDetails.edtFinalStageCompleteDatePropertiesCloseUp(
  Sender: TObject);
begin
  if TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(TcxDBDateEdit(Sender).Text) = 0 then
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('FinalMercStageCompleteBy').Clear
    else
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('FinalMercStageCompleteBy').AsString := FUserID;
  end;
end;

procedure TfrmProjectDetails.edtLeadCompleteDatePropertiesCloseUp(
  Sender: TObject);
begin
  if TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(TcxDBDateEdit(Sender).Text) = 0 then
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('LeadCompleteBy').Clear
    else
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('LeadCompleteBy').AsString := FUserID;
  end;
end;

procedure TfrmProjectDetails.edtModelStageCompleteDatePropertiesCloseUp(
  Sender: TObject);
begin
  if TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(TcxDBDateEdit(Sender).Text) = 0 then
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('ModelStageCompleteBy').Clear
    else
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('ModelStageCompleteBy').AsString := FUserID;
  end;
end;

procedure TfrmProjectDetails.edtNewBidStageCompleteDatePropertiesCloseUp(
  Sender: TObject);
begin
  if TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(TcxDBDateEdit(Sender).Text) = 0 then
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('BidStageCompleteBy').Clear
    else
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('BidStageCompleteBy').AsString := FUserID;
  end;
end;

procedure TfrmProjectDetails.edtNewCompleteDatePropertiesCloseUp(
  Sender: TObject);
begin
  if TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(TcxDBDateEdit(Sender).Text) = 0 then
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('CompleteBy').Clear
    else
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('CompleteBy').AsString := FUserID;
  end;
end;

procedure TfrmProjectDetails.edtNewQualifyStageCompleteDatePropertiesCloseUp(
  Sender: TObject);
begin
  if TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(TcxDBDateEdit(Sender).Text) = 0 then
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('QualifyStageCompleteBy').Clear
    else
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('QualifyStageCompleteBy').AsString := FUserID;
  end;
end;

procedure TfrmProjectDetails.edtNewSoldStageCompleteDatePropertiesCloseUp(
  Sender: TObject);
begin
  if TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(TcxDBDateEdit(Sender).Text) = 0 then
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('SoldStageCompleteBy').Clear
    else
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('SoldStageCompleteBy').AsString := FUserID;
  end;
end;

procedure TfrmProjectDetails.edtProjectSetupCompleteDatePropertiesCloseUp(
  Sender: TObject);
begin
  if TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(TcxDBDateEdit(Sender).Text) = 0 then
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('ProjectSetupCompleteBy').Clear
    else
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('ProjectSetupCompleteBy').AsString := FUserID;
  end;
end;

procedure TfrmProjectDetails.edtProjectStageCompleteDatePropertiesCloseUp(
  Sender: TObject);
begin
  if TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(TcxDBDateEdit(Sender).Text) = 0 then
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('ProjectStageCompleteBy').Clear
    else
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('ProjectStageCompleteBy').AsString := FUserID;
  end;
end;

procedure TfrmProjectDetails.edtProposalFileNameClick(Sender: TObject);
var
  frmProjectBidHistory: TfrmProjectBidHistory;
begin
  if FProjectID = 0 then
  begin
    MessageDlg('No Project Assigned.', mtError, [mbOK], 0);
    Exit;
  end;

  frmProjectBidHistory := TfrmProjectBidHistory.Create(self);
  try
    frmProjectBidHistory.JobID := FJobID;
    frmProjectBidHistory.UserID := FUserID;
    frmProjectBidHistory.ProjectID := FProjectID;
    frmProjectBidHistory.IsSupervisor := IsSupervisor;
    frmProjectBidHistory.ShowModal;
  finally
    frmProjectBidHistory.Release;

    qryProjectBidRevision.Close;
    qryProjectBidRevision.Parameters.ParamByName('JobID').Value := FJobID;
    qryProjectBidRevision.Open;
  end;
  ToolBar1.SetFocus;
end;

procedure TfrmProjectDetails.edtQualifyStageCompleteDatePropertiesCloseUp(
  Sender: TObject);
begin
  if TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(TcxDBDateEdit(Sender).Text) = 0 then
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('QualifyStageCompleteBy').Clear
    else
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('QualifyStageCompleteBy').AsString := FUserID;
  end;
end;

procedure TfrmProjectDetails.edtSoldStageCompleteDatePropertiesCloseUp(
  Sender: TObject);
begin
  if TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.State in [dsEdit, dsInsert] then
  begin
    if Length(TcxDBDateEdit(Sender).Text) = 0 then
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('SoldStageCompleteBy').Clear
    else
      TcxDBDateEdit(Sender).DataBinding.DataSource.DataSet.FieldByName('SoldStageCompleteBy').AsString := FUserID;
  end;
end;

procedure TfrmProjectDetails.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datJobInfo.State in dsEditModes) or
      (datProjectData.State in dsEditModes) or
       (datFollowUp.State in dsEditModes) or
        (datOPSFollowUps.State in dsEditModes) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes)
    then
      SaveData
    else
      CancelData;
  end;
end;

procedure TfrmProjectDetails.FormShow(Sender: TObject);
begin
  IsProject := False;
  Screen.Cursor := crSQLWait;
  SetProductLineRole(FUserID);

  sbProcess.VertScrollBar.Position := 0;
  sbProcess.HorzScrollBar.Position := 0;

  pnlCabinetQualifyingPRD.Height := 300;
  pnlCabBidPRD.Height := 375;
  pnlCabSoldPRD.Height := 130;
  pnlPCOInfoPRD.Height := 150;
  pnlFrontEndPRD.Height := 235;
  pnlBackEndPRD.Height := 120;
  pnlPCOCompletePRD.Height := 55;
  pnlProjectClosedPRD.Height := 55;
  pnlCabModelsPRD.Visible := true;
  pnlCabFinalPRD.Visible := true;
  pnlCabProjectPRD.Visible := true;
  pnlCabModelsPRD.Height := 130;
  pnlCabFinalPRD.Height := 210;
  pnlCabProjectPRD.Height := 210;

  IsAdmin := False;

  pnl1CabinetPRD.Visible := True;

  tvFollowUps.DataController.Filter.Root.Clear;

//  pnlAllProducts.Width := 425;

  pcFollowUps.ActivePageIndex := 0;

  FProductLine := 'Cabinets';
  FProductLineID := 1;

  FilterOPSFollowUps(FProductLineID, FProductLine);

  SetStyleDisabed;
  GetLookupData;
  GetAllData;

  ToolBar1.SetFocus;

  tvFollowUpsTeamCombo.Visible :=
    (FUserID = 'JakeS') or (FUserID = 'MichellG') or (FUserID = 'Paul');

  tvFollowUpsTeamText.Visible :=
    not((FUserID = 'JakeS') or (FUserID = 'MichellG') or (FUserID = 'Paul'));

  btnSilver.Enabled := AllowSilver(FUserID);
  Screen.Cursor := crDefault;

  if FCallingTab = 'ProjectSetup' then sbProcess.VertScrollBar.Position := 805;
end;

procedure TfrmProjectDetails.GetCabinet(const aJobID: Integer);
begin
  datCabinet.Close;
  datCabinet.Parameters.ParamByName('JobID').Value := aJobID;
  datCabinet.Open;

  HasCabinets := datCabinet.RecordCount = 1;
  edtProdBidPricePerLF.Value := CalcBidPricePerLF(datCabinet.FieldByName('BidAmount').AsFloat,datJobInfo.FieldByName('LFbid').AsFloat);
end;

procedure TfrmProjectDetails.GetDecision;
begin
  btnCloseOut.Caption := 'Decision';
  qryDecision.Close;
  qryDecision.Parameters.ParamByName('JobID').Value := FJobID;
  qryDecision.Open;
  if qryDecision.RecordCount = 1 then
  begin
    if Length(qryDecision.FieldByName('Decision').AsString) <> 0 then
      btnCloseOut.Caption := 'Decision ('+qryDecision.FieldByName('Decision').AsString+')'
  end;
  qryDecision.Close;
end;

procedure TfrmProjectDetails.GetAllData;
begin
  GetJobInfo(FJobID);
  GetJobContacts(FJobID);
  GetSalesFollowUps(FJobID);
  GetOperationsFollowUps(FJobID);
  GetCabinet(FJobID);
  GetProductionProcess(FJobID);
  GetProductProject(FProjectID);
  GetProductionData(FJobID);
  GetDecision;
end;

procedure TfrmProjectDetails.GetSalesFollowUps(const aJobID: Integer);
begin
  datFollowUp.Close;
  datFollowUp.Parameters.ParamByName('JobID').Value := aJobID;
  datFollowUp.Open;
end;

function TfrmProjectDetails.GetStatusColor(const aDescription: String): integer;
begin
  Result := clBtnFace;
  if qryPCOStatus.Locate('Description',aDescription,[]) then
    Result := StrToInt(qryPCOStatus.FieldByName('HexColor').AsString);
end;

procedure TfrmProjectDetails.GetJobContacts(const aJobID: Integer);
begin
  qryJobContacts.Close;
  qryJobContacts.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobContacts.Open;
end;

procedure TfrmProjectDetails.GetJobInfo(const aJobID: Integer);
begin
  datJobInfo.Close;
  datJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
  datJobInfo.Open;
  FContractorID := datJobInfo.FieldByName('ContractorID').AsInteger;
  FProjectID := datJobInfo.FieldByName('ProjectID').AsInteger;

  datProjectData.Close;
  datProjectData.Parameters.ParamByName('JobID').Value := aJobID;
  datProjectData.Open;

  qryProjectList.Close;
  qryProjectList.Parameters.ParamByName('ContractorID').Value := FContractorID;
  qryProjectList.Open;

  qryArchitectDesignerPlans.Close;
  qryArchitectDesignerPlans.Parameters.ParamByName('JobID').Value := aJobID;
  qryArchitectDesignerPlans.Open;

  datPCOs.Close;
  datPCOs.Parameters.ParamByName('ProjectID').Value := FProjectID;
  datPCOs.Open;
  if datPCOs.Locate('ID',FPCOID,[]) then
    cbProjectPCOs.ItemIndex := datPCOs.FieldByName('idx').AsInteger
  else
    cbProjectPCOs.ItemIndex := -1;

  qryChangeOrders.Close;
  qryChangeOrders.Parameters.ParamByName('JobID').Value := aJobID;
  qryChangeOrders.Open;

  qryProjectBidRevision.Close;
  qryProjectBidRevision.Parameters.ParamByName('JobID').Value := aJobID;
  qryProjectBidRevision.Open;

  qryBidRevisionCount.Close;
  qryBidRevisionCount.Parameters.ParamByName('JobID').Value := aJobID;
  qryBidRevisionCount.Open;
  btnBidHistory.Caption := 'Bid History ('+qryBidRevisionCount.FieldByName('BidRevisionCount').AsString+')';
  qryBidRevisionCount.Close;

  qryProductLineSummary.Close;
  qryProductLineSummary.Parameters.ParamByName('JobID').Value := aJobID;
  qryProductLineSummary.Open;
end;

procedure TfrmProjectDetails.GetLookupData;
begin
  qryBusiness.Close;
  qryBusiness.Open;

  qryMethodOfContactJobs.Close;
  qryMethodOfContactJobs.Open;

  qryJobStatus.Close;
  qryJobStatus.Open;

  qrySpecHome.Close;
  qrySpecHome.Open;

  qryBidandMerch.Close;
  qryBidandMerch.Open;

  qryArchitects.Close;
  qryArchitects.Open;

  qryDesigners.Close;
  qryDesigners.Open;

  qryPCOStatus.Close;
  qryPCOStatus.Open;
end;

procedure TfrmProjectDetails.GetOperationsFollowUps(const aJobID: Integer);
begin
  datOPSFollowUps.Close;
  datOPSFollowUps.Parameters.ParamByName('JobID').Value := aJobID;
  datOPSFollowUps.Open;
end;

procedure TfrmProjectDetails.GetProductionData(const aJobID: integer);
begin
  datProductionData.Close;
  datProductionData.Parameters.ParamByName('JobID').Value := aJobID;
  datProductionData.Open;
end;

procedure TfrmProjectDetails.GetProductionProcess(const aJobID: integer);
begin
  datProductionProcess.Close;
  datProductionProcess.Parameters.ParamByName('JobID').Value := aJobID;
  datProductionProcess.Open;
  if datProductionProcess.RecordCount = 0 then datProductionProcess.Insert
end;

procedure TfrmProjectDetails.GetProductProject(const aProjectID: integer);
begin
  datProductProject.Close;
  datProductProject.Parameters.ParamByName('ProjectID').Value := aProjectID;
  datProductProject.Open;
end;

function TfrmProjectDetails.HasStyleDisabledProp(AControl: TcxControl): Boolean;
var
  Ctx: TRttiContext;
  Prop: TRttiProperty;
begin
  Prop := Ctx.GetType(AControl.ClassType).GetProperty('StyleDisabled');
  Result := (Prop <> nil) and (Prop.Visibility in [mvPublic, mvPublished]);
end;

function TfrmProjectDetails.JobNumPart(const aJobNum, aPart: String): String;
begin
  Result := '';
  if Length(aPart) > 0 then
    Result := aJobNum + '-' + aPart
  else
    Result := aJobNum;
end;

procedure TfrmProjectDetails.SaveData;
begin
  if (datJobInfo.State in dsEditModes) then datJobInfo.Post;
  if (datProjectData.State in dsEditModes) then datProjectData.Post;
  if (datFollowUp.State in dsEditModes) then datFollowUp.Post;
  if (datOPSFollowUps.State in dsEditModes) then datOPSFollowUps.Post;
  if (datCabinet.State in dsEditModes) then datCabinet.Post;
  if (datProductionProcess.State in dsEditModes) then datProductionProcess.Post;
  if (datProductProject.State in dsEditModes) then datProductProject.Post;
  if (datPCOs.State in dsEditModes) then datPCOs.Post;
  if (datProductionData.State in dsEditModes) then datProductionData.Post;

  GetAllData;
end;

procedure TfrmProjectDetails.sbCabinetMouseWheel(Sender: TObject;
  Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint;
  var Handled: Boolean);
begin
  with (Sender AS TScrollBox).VertScrollBar do
  begin
    Position := ScrollPos - (WheelDelta div 5);
  end; // with
  Handled := True;
end;

procedure TfrmProjectDetails.sbCabinetPRDMouseWheel(Sender: TObject;
  Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint;
  var Handled: Boolean);
begin
  with (Sender AS TScrollBox).VertScrollBar do
  begin
    Position := ScrollPos - (WheelDelta div 5);
  end; // with
  Handled := True;
end;

procedure TfrmProjectDetails.sbProcessMouseWheel(Sender: TObject;
  Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint;
  var Handled: Boolean);
var
  I: Integer;
begin
  Handled := PtInRect(TScrollBox(Sender).ClientRect, TScrollBox(Sender).ScreenToClient(MousePos));
  if Handled then
    for I := 1 to Mouse.WheelScrollLines do
    try
      if WheelDelta > 0 then
        TScrollBox(Sender).Perform(WM_VSCROLL, SB_LINEUP, 0)
      else
        TScrollBox(Sender).Perform(WM_VSCROLL, SB_LINEDOWN, 0);
    finally
      TScrollBox(Sender).Perform(WM_VSCROLL, SB_ENDSCROLL, 0);
    end;
end;

procedure TfrmProjectDetails.SetProductLineRole(const aUserID: String);
begin
  IsSales := True;
  IsSupervisor := True;

  IsSales := False;
  IsSupervisor := False;

  qryProductLineRole.Close;
  qryProductLineRole.Parameters.ParamByName('UserID').Value := aUserID;
  qryProductLineRole.Open;
  if qryProductLineRole.RecordCount = 1 then
  begin
    IsSupervisor := qryProductLineRole.FieldByName('ProductLineRole').AsString = 'IsSupervisor';
    IsSales := qryProductLineRole.FieldByName('ProductLineRole').AsString = 'IsSales';
  end;
  qryProductLineRole.Close;
  btnAdmin.Enabled := IsSupervisor;
end;

procedure TfrmProjectDetails.SetStyleDisabed;
var
  I: Integer;
  Ctrl: TcxControl;
begin
  for I := 0 to ComponentCount - 1 do
  begin
    if (components[I] is TcxControl) then
    begin
      Ctrl := (components[I] as TcxControl);
      if HasStyleDisabledProp(Ctrl) then
      begin
        (Ctrl as TcxCustomEdit).StyleDisabled.Color := clbtnFace;
        (Ctrl as TcxCustomEdit).StyleDisabled.TextColor := clWindowText;
      end;
    end;
  end;
end;

procedure TfrmProjectDetails.tvFollowUpsCanFocusRecord
  (Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (FUserID = 'JakeS') or (FUserID = 'MichellG') or (FUserID = 'Paul') then
  begin
    AAllow := True;
  end
  else
  begin
    if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
        (ARecord.RecordIndex <> -1) then
      AAllow := False;
  end;
end;

procedure TfrmProjectDetails.tvFollowUpsColumnHeaderClick
  (Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then abort;
end;

procedure TfrmProjectDetails.tvFollowUpsCustomDrawColumnHeader
  (Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProjectDetails.tvFollowUpsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  if ((tvFollowUps.Controller.FocusedRowIndex = -1) and
       (AItem <> tvFollowUpsdatelogged) and
        (AItem <> tvFollowUpsuserlogged)) then
    AAllow := True
  else
    AAllow := False;

  if (tvFollowUps.Controller.SelectedRecordCount = 0) and
      (AItem = tvFollowUpswhy) then
  begin
    tvFollowUps.OptionsView.DataRowHeight := 75;
  end;
end;

procedure TfrmProjectDetails.tvFollowUpsEditKeyDown
  (Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_DOWN) or (Key = VK_UP) then abort;
end;

procedure TfrmProjectDetails.tvFollowUpsTeamTextStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Team: String;
begin
  Team := VarToStr((ARecord.Values[Aitem.Index]));
  if (ContainsText(Team, 'PDS')) or
      (ContainsText(Team, 'ERR')) or
       (ContainsText(Team, 'PCT')) then
    exit
  else
  if (ContainsText(Team, 'Admin')) then aStyle := styAdmin
  else
  if (ContainsText(Team, 'AM')) then aStyle := gasBinder.styAccountManager
  else
  if (ContainsText(Team, 'App')) then aStyle := gasBinder.styAppliance
  else
  if (ContainsText(Team, 'Cab')) then aStyle := gasBinder.styCabinets
  else
  if (ContainsText(Team, 'DS')) then aStyle := gasBinder.styDesign
  else
  if (ContainsText(Team, 'SS')) then aStyle := gasBinder.stySolidSurface
  else
  if (ContainsText(Team, 'FL')) then aStyle := gasBinder.styFlooring
  else
  if (ContainsText(Team, 'TL')) then aStyle := gasBinder.styTile
  else
  if (ContainsText(Team, 'WD')) then aStyle := gasBinder.styWood
  else
  if (ContainsText(Team, 'CP')) then aStyle := gasBinder.styCarpet
  else
  if (ContainsText(Team, 'WC')) then aStyle := gasBinder.styWindow;
end;

procedure TfrmProjectDetails.tvJobContactsDblClick(Sender: TObject);
var
  iRecordID: Integer;
  sRole, sContactID: String;
  frmJobContactList: TfrmJobContactList;
  SelectedContactID: Integer;
begin
  inherited;
  Screen.Cursor := crHourglass;
  iRecordID := tvJobContacts.Controller.SelectedRecords[0].RecordIndex;
  sRole := VarToStr(tvJobContacts.DataController.GetValue(iRecordID,
    tvJobContactsRoleType.Index));
  sContactID := VarToStr(tvJobContacts.DataController.GetValue(iRecordID,
    tvJobContactsID.Index));

  frmJobContactList := TfrmJobContactList.Create(Self);
  try
    frmJobContactList.JobID := FJobID;
    frmJobContactList.Role := sRole;
    frmJobContactList.UserID := UserID;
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

procedure TfrmProjectDetails.tvJobContactsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvJobContactsEmail then AAllow := True;
end;

procedure TfrmProjectDetails.tvMeetingsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmProjectDetails.tvOPSFollowUpCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
      (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmProjectDetails.tvOPSFollowUpEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  if ((tvOPSFollowUp.Controller.FocusedRowIndex = -1) and
       (AItem <> tvOPSFollowUpLoggedInBy) and
        (AItem <> tvOPSFollowUpLoggedInDate) and
         (AItem <> tvOPSFollowUpProductLineID)) then
    AAllow := True
  else
    AAllow := False;
end;

procedure TfrmProjectDetails.tvOPSFollowUpProductLineIDStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := VarToStr(ARecord.Values[AItem.Index]);
  if (ContainsText(ProductLine, '9')) then AStyle := gasBinder.styDesign;
  if (ContainsText(ProductLine, '1')) then AStyle := gasBinder.styCabinets;
  if (ContainsText(ProductLine, '3')) then AStyle := gasBinder.stySolidSurface;
  if (ContainsText(ProductLine, '4')) then AStyle := gasBinder.styFlooring;
  if (ContainsText(ProductLine, '5')) then AStyle := gasBinder.styTile;
  if (ContainsText(ProductLine, '6')) then AStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, '7')) then AStyle := gasBinder.styCarpet;
  if (ContainsText(ProductLine, '2')) then AStyle := gasBinder.styAppliance;
  if (ContainsText(ProductLine, '8')) then AStyle := gasBinder.styWindow;
end;

procedure TfrmProjectDetails.tvPLSummaryProductLineStylesGetContentStyle(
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

procedure TfrmProjectDetails.tvRevisionsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmProjectDetails.tvTWCSubProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  ProductLine := (ARecord.Values[AItem.Index]);
  if (ContainsText(ProductLine, 'Tile')) then AStyle := gasBinder.styTile;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then AStyle := gasBinder.styCarpet;
end;

procedure TfrmProjectDetails.UpdateJobRole(const aRole: String;
  const aJobID: Integer);
var
  SQL: String;
begin
  SQL := 'UPDATE PCJobData SET Role_' + StringReplace(aRole, ' ', '_',
    [rfReplaceAll]) + ' = NULL WHERE ID = ' + IntToStr(aJobID);

  updJobRole.CommandText := SQL;
  updJobRole.Execute;
end;

procedure TfrmProjectDetails.FilterOPSFollowUps(const aProductLineID: integer;
  aProductLine: string);
begin
  if FProductLineID = 0 then exit;

  tvOPSFollowUp.DataController.Filter.BeginUpdate;
  try
    tvOPSFollowUp.DataController.Filter.Root.Clear;
    tvOPSFollowUp.DataController.Filter.Root.AddItem
      (tvOPSFollowUpProductLineID, foEqual, IntToStr(aProductLineID), aProductLine);
  finally
    tvOPSFollowUp.DataController.Filter.Active := True;
    tvOPSFollowUp.DataController.Filter.EndUpdate;
  end;
end;

end.


