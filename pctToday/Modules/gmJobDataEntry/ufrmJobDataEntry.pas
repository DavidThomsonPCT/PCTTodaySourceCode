unit ufrmJobDataEntry;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, ToolWin, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPSContainerLnk, cxContainer,
  cxEdit, cxLookAndFeelPainters, dxSkinsCore,
  cxGraphics, JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxMemo, cxDBEdit,
  cxDropDownEdit, cxMaskEdit, cxCalendar, cxTextEdit, cxLabel, cxControls,
  cxGroupBox, cxCurrencyEdit, DateUtils, StdCtrls, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox,  ShellAPI, db, idGlobal, System.UITypes,
  ufrmAppException, JvCreateProcess, cxStyles, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxDBData, cxHyperLinkEdit, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, cxCheckBox, ADODB, cxLookAndFeels, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxScrollbarAnnotations, ClipBrd, Datasnap.DBClient, Datasnap.Provider,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, cxDBLabel, JvLabel, JvDBControls,
  dxUIAClasses;

type
  TfrmJobDataEntry = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    Separator3: TToolButton;
    btnClearForm: TToolButton;
    Separator4: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    btnAdminMode: TToolButton;
    Separator6: TToolButton;
    btnAddOn: TToolButton;
    btnSplitJob: TToolButton;
    btnLostJob: TToolButton;
    popupJobNumber: TJvPopupMenu;
    BobScheid1: TMenuItem;
    ConnieDroogas1: TMenuItem;
    EdCook1: TMenuItem;
    MikeDelambert1: TMenuItem;
    PaulTaylor1: TMenuItem;
    Production1: TMenuItem;
    SeanYoung1: TMenuItem;
    SteveGalligan1: TMenuItem;
    TammyDunson1: TMenuItem;
    TimSerrano1: TMenuItem;
    pnlLostJobBack: TPanel;
    pnlLostJobs: TJvCaptionPanel;
    gbLostJobComments: TcxGroupBox;
    pnlJobBack: TPanel;
    pnlBasicJobInfo: TJvCaptionPanel;
    lblLeadType: TLabel;
    lblJobNum: TcxLabel;
    lblPart: TcxLabel;
    lblContractor: TcxLabel;
    lblJobName: TcxLabel;
    lblProjectType: TcxLabel;
    cbProjectType: TcxDBComboBox;
    edJobName: TcxDBTextEdit;
    cbContractor: TcxDBComboBox;
    cbPartNumber: TcxComboBox;
    edJobNum: TcxMaskEdit;
    lblStreetAddress: TcxLabel;
    lblJobLocation: TcxLabel;
    lblLead_Provider: TcxLabel;
    lblLead_Category: TcxLabel;
    lblLead_Source: TcxLabel;
    edLead_Provider: TcxDBTextEdit;
    cbJobLocation: TcxDBComboBox;
    edStreetNum: TcxDBTextEdit;
    lblNumberOfUnits: TcxLabel;
    edNumberOfUnits: TcxDBMaskEdit;
    lblSalesInitial: TcxLabel;
    lblCustomerExpectedDelivery: TcxLabel;
    edFollowUpDate: TcxDBDateEdit;
    lblFollowUpDate: TcxLabel;
    lblLogInDate: TcxLabel;
    edLogInDate: TcxDBDateEdit;
    cbLeadType: TcxDBLookupComboBox;
    cbLeadCategory: TcxDBLookupComboBox;
    cbLeadSource: TcxDBComboBox;
    btnContractChange: TToolButton;
    btnEditMode: TToolButton;
    btnGodMode: TToolButton;
    cxLabel4: TcxLabel;
    edStreetName: TcxDBTextEdit;
    cxLabel5: TcxLabel;
    edSuitePOBox: TcxDBTextEdit;
    btnMargin: TToolButton;
    edSalesInitial: TcxDBComboBox;
    JvCreateProcess: TJvCreateProcess;
    memLostJobComments: TcxDBMemo;
    cxLabel1: TcxLabel;
    cxLabel8: TcxLabel;
    edLostDate: TcxDBDateEdit;
    btnServices: TToolButton;
    btnNotifySalesRep: TToolButton;
    ToolButton2: TToolButton;
    btnLinkRecord: TToolButton;
    edCustExpected: TcxDBDateEdit;
    edZip: TcxDBTextEdit;
    cxLabel3: TcxLabel;
    btnErrorReport: TToolButton;
    ToolButton4: TToolButton;
    sbEditPanels: TScrollBox;
    pnlNewBid: TJvCaptionPanel;
    lblBidAmount: TcxLabel;
    edBidAmount: TcxDBCurrencyEdit;
    cbBidLogType: TcxDBComboBox;
    lblBidType: TcxLabel;
    lblBidFootage: TcxLabel;
    edBidFootage: TcxDBMaskEdit;
    lblBidDate: TcxLabel;
    edBidDate: TcxDBDateEdit;
    cbContrJobStatus: TcxDBComboBox;
    lblContrJobStatus: TcxLabel;
    cxLabel7: TcxLabel;
    edLostBidDate: TcxDBDateEdit;
    pnlNewSales: TJvCaptionPanel;
    lblBuyer: TcxLabel;
    lblOwner: TcxLabel;
    lblWoodType: TcxLabel;
    edWoodType: TcxDBTextEdit;
    edOwner: TcxDBTextEdit;
    edBuyer: TcxDBTextEdit;
    lblSalesAmount: TcxLabel;
    lblInstall: TcxLabel;
    cbInstall: TcxDBComboBox;
    edSoldAmount: TcxDBCurrencyEdit;
    lblSalesFootage: TcxLabel;
    lblSalesDate: TcxLabel;
    edSalesDate: TcxDBDateEdit;
    edSoldFootage: TcxDBMaskEdit;
    cxLabel11: TcxLabel;
    edDesignAgrDate: TcxDBDateEdit;
    cxLabel14: TcxLabel;
    edDesignAgrAmount: TcxDBCurrencyEdit;
    cxLabel9: TcxLabel;
    edCustomerExpected: TcxDBDateEdit;
    cxLabel6: TcxLabel;
    cbDepartment: TcxDBComboBox;
    lblCompSalesDate: TcxLabel;
    edCompSalesDate: TcxDBDateEdit;
    pnlSalesEng: TJvCaptionPanel;
    edImplementSalesIssues: TcxDBDateEdit;
    lblImplementSalesIssues: TcxLabel;
    cxLabel17: TcxLabel;
    edSalesEngReview: TcxDBDateEdit;
    cxLabel18: TcxLabel;
    edSalesEngComp: TcxDBDateEdit;
    lblSalesFieldMeasure: TcxLabel;
    edSalesFieldMeasure: TcxDBDateEdit;
    lblScheduledForMeasure: TcxLabel;
    edScheduledForMeasure: TcxDBDateEdit;
    lblFinalFieldMeasure: TcxLabel;
    edFinalFieldMeasure: TcxDBDateEdit;
    pnlMfg: TJvCaptionPanel;
    lblOrder: TcxLabel;
    edOrder: TcxDBTextEdit;
    edPercentOfJobComplete: TcxDBMaskEdit;
    lblPercentOfJobComplete: TcxLabel;
    edMfgComplete: TcxDBDateEdit;
    cxLabel16: TcxLabel;
    lblDoorSupplier: TcxLabel;
    edDoorSupplier: TcxDBTextEdit;
    lblDoorOrderDate: TcxLabel;
    edDoorOrderDate: TcxDBDateEdit;
    lblConfirmedDoorsDue: TcxLabel;
    edConfirmedDoorsDue: TcxDBDateEdit;
    pnlShipping: TJvCaptionPanel;
    lblDateShipped: TcxLabel;
    edDateShipped: TcxDBDateEdit;
    memShippingComments: TcxDBMemo;
    lblComments: TcxLabel;
    pnlAccounting: TJvCaptionPanel;
    Label6: TLabel;
    Label7: TLabel;
    lblPreLienSent: TLabel;
    lblPreBillSent: TLabel;
    lblInCollections: TLabel;
    lblDeposit: TcxLabel;
    edDepositReceived: TcxDBDateEdit;
    lblFinalInvoiceDate: TcxLabel;
    edFinalInvoice: TcxDBDateEdit;
    edClosedByPayment: TcxDBDateEdit;
    lblClosedByPaymentDate: TcxLabel;
    edDesignDepositReceived: TcxDBDateEdit;
    edDepositInvoiced: TcxDBDateEdit;
    edPreLienSent: TcxDBDateEdit;
    edPreBillSent: TcxDBDateEdit;
    edInCollections: TcxDBDateEdit;
    pnlFinalizedSales: TJvCaptionPanel;
    lblFinalizedDate: TcxLabel;
    edFinalizedDate: TcxDBDateEdit;
    edFinalizedAmount: TcxDBCurrencyEdit;
    lblFinalizedAmount: TcxLabel;
    lblCommittedDelivery: TcxLabel;
    edCommittedDelivery: TcxDBDateEdit;
    edSiteReadyDate: TcxDBDateEdit;
    lblSiteReadyDate2: TcxLabel;
    lblComments2: TcxLabel;
    memFinalizedSalesComments: TcxDBMemo;
    edFinalSalesDeposit: TcxDBDateEdit;
    edWoodTypeFinal: TcxDBTextEdit;
    lblWoodTypeFinal: TcxLabel;
    lblFinalizedFootage: TcxLabel;
    edFinalizedFootage: TcxDBMaskEdit;
    lblFinishType: TcxLabel;
    edFinishType: TcxDBTextEdit;
    edPlannedInstall: TcxDBDateEdit;
    lblPlannedInstall: TcxLabel;
    edMfgStartDate: TcxDBDateEdit;
    cxLabel12: TcxLabel;
    dbJobPrepDate: TcxDBDateEdit;
    cxLabel13: TcxLabel;
    cxLabel2: TcxLabel;
    edConstructionType: TcxDBComboBox;
    cxLabel10: TcxLabel;
    edMfgHoursPerJob: TcxDBTextEdit;
    edQualifier: TcxDBComboBox;
    cxLabel15: TcxLabel;
    edCloseDate: TcxDBDateEdit;
    cxLabel19: TcxLabel;
    btnRepair: TToolButton;
    ToolButton3: TToolButton;
    lblLot: TcxLabel;
    edLot_Num: TcxDBTextEdit;
    lblServices: TcxLabel;
    edServices: TcxDBTextEdit;
    lcbProjectType: TcxDBLookupComboBox;
    spSendSQLEmail: TADOStoredProc;
    dsHighlightDates: TDataSource;
    adodshighlightDates: TADODataSet;
    Label4: TLabel;
    edJobFolderLink: TcxDBHyperLinkEdit;
    btnCSJob: TToolButton;
    spUpdateJobStage: TADOStoredProc;
    pnlContacts: TJvCaptionPanel;
    lblEmail: TLabel;
    qryJobContacts: TADODataSet;
    dsJobContacts: TDataSource;
    pmClearContacts: TPopupMenu;
    Clear1: TMenuItem;
    updJobRole: TADOCommand;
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
    edtCopyToClipBoard: TEdit;
    cxLabel20: TcxLabel;
    edAppDiscountAmount: TcxDBCurrencyEdit;
    cxLabel22: TcxLabel;
    cxLabel23: TcxLabel;
    edClosedByPaymentDate: TcxDBDateEdit;
    edClosedByPaymentUser: TcxDBTextEdit;
    edTotalDepositAmount: TcxDBCurrencyEdit;
    cxLabel24: TcxLabel;
    GroupBox1: TGroupBox;
    cbFinalTouchUp: TcxDBCheckBox;
    cbKnobsPulls: TcxDBCheckBox;
    cbReturnTrip: TcxDBCheckBox;
    cbAppliancePanelMeasure: TcxDBCheckBox;
    cbAppliancePanelInstall: TcxDBCheckBox;
    cbInstallFinishedFloor: TcxDBCheckBox;
    cbTrashPickUp: TcxDBCheckBox;
    cbFarmhouse: TcxDBCheckBox;
    cbWORegion: TcxDBComboBox;
    Label1: TLabel;
    grdPartsQty: TcxGrid;
    tvPartsQty: TcxGridDBTableView;
    tvPartsQtyPartsQtyID: TcxGridDBColumn;
    tvPartsQtyJobID: TcxGridDBColumn;
    tvPartsQtyPartID: TcxGridDBColumn;
    tvPartsQtyTotalPartQty: TcxGridDBColumn;
    tvPartsQtyComments: TcxGridDBColumn;
    tvTasks: TcxGridDBTableView;
    tvTasksJobID: TcxGridDBColumn;
    tvTasksPartID: TcxGridDBColumn;
    tvTasksLaborID: TcxGridDBColumn;
    tvTasksDepartment: TcxGridDBColumn;
    tvTasksWorkCell: TcxGridDBColumn;
    tvTasksTask_Group: TcxGridDBColumn;
    tvTasksTask_Type: TcxGridDBColumn;
    tvTasksTotalTaskQty: TcxGridDBColumn;
    tvTasksCompletedTaskQty: TcxGridDBColumn;
    tvTasksRemainingTaskQty: TcxGridDBColumn;
    tvTasksPercentComplete: TcxGridDBColumn;
    tvTasksTotalBaselineHours: TcxGridDBColumn;
    tvTasksPart: TcxGridDBColumn;
    tvTasksPartType: TcxGridDBColumn;
    tvTasksSort_Dept: TcxGridDBColumn;
    tvTasksWorkStation: TcxGridDBColumn;
    lvPartsQty: TcxGridLevel;
    lvTasks: TcxGridLevel;
    Label2: TLabel;
    cbHasPreOrderMaterials: TcxDBCheckBox;
    btnPostMfg: TButton;
    btnEmail: TButton;
    datPartsQty: TADODataSet;
    datPartsQtyPartsQtyID: TAutoIncField;
    datPartsQtyJobID: TIntegerField;
    datPartsQtyPartID: TIntegerField;
    datPartsQtyTotalPartQty: TFloatField;
    datPartsQtyComments: TMemoField;
    datPartsQtyPartTypeID: TIntegerField;
    dspPartsQty: TDataSetProvider;
    cdsPartsQty: TClientDataSet;
    dsPartsQty: TDataSource;
    dsTasksQty: TDataSource;
    cdsTasksQty: TClientDataSet;
    dspTasksQty: TDataSetProvider;
    datTasksQty: TADODataSet;
    qryEngineeringParts: TADODataSet;
    qryPartsTasks: TADODataSet;
    dsEngineeringParts: TDataSource;
    dsPartsTasks: TDataSource;
    cmdUpdatePCJobData: TADOCommand;
    qryTasksQty: TADODataSet;
    dsqryTasksQty: TDataSource;
    cmdCreateManufJobQuantities: TADOCommand;
    cmdCreateMTO: TADOCommand;
    qryContractor: TADODataSet;
    cbCADTool: TcxDBComboBox;
    cxLabel25: TcxLabel;
    qryProjects: TADODataSet;
    cxLabel26: TcxLabel;
    cbProjectID: TcxDBLookupComboBox;
    dsProjects: TDataSource;
    btnSelectProducts: TButton;
    updContractorID: TADOCommand;
    updSetNoBid: TADOCommand;
    lbNewPart: TcxTextEdit;
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnAdminModeClick(Sender: TObject);
    procedure edJobNumKeyPress(Sender: TObject; var Key: Char);
    procedure edJobNumExit(Sender: TObject);
    procedure cbPartNumberKeyPress(Sender: TObject; var Key: Char);
    procedure cbPartNumberExit(Sender: TObject);
    procedure mitmAboutClick(Sender: TObject);
    procedure cbPartNumberClick(Sender: TObject);
    procedure SalesRepClick(Sender: TObject);
    procedure GetNextJobNumber(sSalesPerson: String);
    procedure FormMouseWheel(Sender: TObject; Shift: TShiftState;
              WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
    procedure btnLostJobClick(Sender: TObject);
    procedure cbPartNumberEnter(Sender: TObject);
    procedure btnContractChangeClick(Sender: TObject);
    procedure btnAddOnClick(Sender: TObject);
    procedure btnSplitJobClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnClearFormClick(Sender: TObject);
    procedure OnEnterPanel(Sender: TObject);
    procedure cbLeadCategoryEnter(Sender: TObject);
    procedure cbLeadSourceEnter(Sender: TObject);
    procedure EditValueChanged(Sender: TObject);
    procedure OnExitEditObject(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure edLogInDateEditing(Sender: TObject; var CanEdit: Boolean);
    procedure cbPartNumberPropertiesCloseUp(Sender: TObject);
    procedure btnEditModeClick(Sender: TObject);
    procedure edFollowUpDatePropertiesInitPopup(Sender: TObject);
    procedure edJobNumEnter(Sender: TObject);
    procedure cbContractorKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnGodModeClick(Sender: TObject);
    procedure edBidDateExit(Sender: TObject);
    procedure edSalesDateExit(Sender: TObject);
    procedure edFinalizedDateExit(Sender: TObject);
    procedure edCommittedDeliveryClick(Sender: TObject);
    procedure edSiteReadyDateEditing(Sender: TObject; var CanEdit: Boolean);
    procedure btnMarginClick(Sender: TObject);
    procedure GetLatestAppVersion(sSentAppName: String);
    procedure ExecuteApp(sAppName, sPath: String);
    procedure edCompSalesDateEnter(Sender: TObject);
    procedure edSalesDateEnter(Sender: TObject);
    procedure edFinalizedDateEnter(Sender: TObject);
    procedure edBidDateEnter(Sender: TObject);
    procedure btnServicesClick(Sender: TObject);
    procedure cbPartNumberKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edJobNumKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnNotifySalesRepClick(Sender: TObject);
    procedure btnLinkRecordClick(Sender: TObject);
    procedure btnErrorReportClick(Sender: TObject);
    procedure edMfgStartDateEditing(Sender: TObject; var CanEdit: Boolean);
    procedure edPlannedInstallEditing(Sender: TObject; var CanEdit: Boolean);
    procedure edFinalizedDatePropertiesEditValueChanged(Sender: TObject);
    procedure edDateShippedPropertiesEditValueChanged(Sender: TObject);
    procedure btnRepairClick(Sender: TObject);
    procedure cbContractorPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure edConstructionTypePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure btnEngineeringClick(Sender: TObject);
    procedure edCustExpectedPropertiesGetDayState(Sender: TObject;
      ADate: TDateTime; AState: TCustomDrawState; AFont: TFont;
      var ABackgroundColor: TColor);
    procedure btnCSJobClick(Sender: TObject);
    procedure tvJobContactsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvJobContactsDblClick(Sender: TObject);
    procedure Clear1Click(Sender: TObject);
    procedure cdsPartsQtyNewRecord(DataSet: TDataSet);
    procedure cdsTasksQtyNewRecord(DataSet: TDataSet);
    procedure tvPartsQtyColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvPartsQtyEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPartsQtyEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure tvPartsQtyKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbHasPreOrderMaterialsClick(Sender: TObject);
    procedure btnEmailClick(Sender: TObject);
    procedure btnPostMfgClick(Sender: TObject);
    procedure LoadServices;
    procedure cbFinalTouchUpPropertiesEditValueChanged(Sender: TObject);
    procedure cbKnobsPullsPropertiesEditValueChanged(Sender: TObject);
    procedure cbReturnTripPropertiesEditValueChanged(Sender: TObject);
    procedure cbAppliancePanelMeasurePropertiesEditValueChanged(
      Sender: TObject);
    procedure cbAppliancePanelInstallPropertiesEditValueChanged(
      Sender: TObject);
    procedure cbInstallFinishedFloorPropertiesEditValueChanged(Sender: TObject);
    procedure cbTrashPickUpPropertiesEditValueChanged(Sender: TObject);
    procedure cbFarmhousePropertiesEditValueChanged(Sender: TObject);
    procedure edCustExpectedEnter(Sender: TObject);
    procedure edCustomerExpectedEnter(Sender: TObject);
    procedure cbCADToolPropertiesEditValueChanged(Sender: TObject);
    procedure cbContractorPropertiesChange(Sender: TObject);
    procedure edSalesInitialPropertiesChange(Sender: TObject);
    procedure btnSelectProductsClick(Sender: TObject);
  private
    { Private declarations }
    iLogRunLevel: Integer;
    bLostPanelVisible: Boolean;
    bAdminMode, bEditMode, bGodMode: Boolean;
    bIsNewRecord: Boolean;
    bAutoGenerateJobNumber: Boolean;
    ListOfExemptComponents: TStringList;
    iFormLeft: Integer;
    sOldConstructionType, sNewConstructionType: String;
    HasTasks: boolean;
    procedure SelectLostJobStage;
    procedure LoadPartNumbers;
    function  GetNextPartNumber: String;
    procedure ClearForm;
    procedure LoadJobData(sJobnum, sPart: String);
    procedure TurnAuthenticatedButtonsOn;
    procedure TurnAuthenticatedButtonsOff;
    procedure HideVisiblePanels;
    procedure ShowVisiblePanels;
    procedure LockForm;
    procedure UnLockForm;
    procedure UnLockPanel(pnl2Unlock: TjvCaptionPanel);
    procedure LockPanel(pnl2Lock: TjvCaptionPanel);
    function  PanelIsStarted(SentBox: TjvCaptionPanel): Boolean;
    function  PanelIsFinished(SentBox: TjvCaptionPanel): Boolean;
    function  StartedPanelsAreCompleted: Boolean;
    function  ItemCanBeBlank(Name: String): Boolean;
    procedure BringFocusToActivePanel(SentBox: TjvCaptionPanel);
    procedure TurnOnTabStops(SentBox: TjvCaptionPanel);
    procedure TurnOffTabStops;
    function VarNullToInt(varValue: Variant):Integer;
    procedure UpdateRecords;
    procedure UpdateJobRole(const aRole: String; const aJobID: integer);
    procedure EngineeringTasks;
    procedure GetJobContacts(const aJobID: integer);
    procedure GetPartsQty(const aJobID: integer);
    procedure GetTasksQty(const aJobID: integer);
    procedure GetLookupData();
    procedure GetLongLeadData(var aLongLeadMaterial, aLongLeadComments: String);
    procedure UpdateTasks;
    procedure SendEngineeringEmail();
    function GetNextWONumber(): Integer;
  public
    { Public declarations }
    sJobType: String;   // 'NEWJOB' 'NEWBID' or 'NEWPDBID'
    sTempJobNum, sJobNum, sJobNumFull, sPart, sJobOwner : String;   // can be set by caller for view/edit
    bIsContractChange: Boolean;  // True if user clicks contract change btn
    bIsAddOn         : Boolean;  // True if user clicks addon btn
    bIsSplitJob      : Boolean;  // True if user clicks split job
    dtNewSiteReady, dtOldSiteReady, dtOldCommitted, dtNewCommmitted, dtOldCutDate, dtNewCutDate,
    dtOldFollowUpDate, dtNewFollowUpDate : Tdatetime;
    sJobID, sAction, sCostID, sDate, sJob_ID, sSplitJob, sContractor, sCaller, sBuyer, sOwner, sDesigner, sJobSuper, sContactType, sOldCustDate, sNewCustDate, sCOD,
    sReady, sStart, sDelivery, sInstall, sSender, sInitial, sJDEdit, sJDAdmin, sJDGod, sContractorID : String;
    bFinalTouchUp, bReturnTrip, bAppliancePanelMeasure, bAppliancePanelInstall, bKnobsPulls : Boolean;
    iJobPrep, FAccountManagerID : integer;
    sNextWoNum : string;
    procedure SendSQLEmail(sRecipients: String; slBody, slAttachments: TStringList;
      sSubject: String);
    function VarNullToString(varValue: Variant):String;
  end;

var
  frmJobDataEntry: TfrmJobDataEntry;
  LOCAL_APP_FOLDER:   String;
  SHARED_APP_FOLDER:  String;
  SHARED_ROOT_FOLDER: String;

const
  // Component Lockdown types
  ldNormal              =  0; // component is normal, no special cases
  ldControl             =  1; // is a control panel
  ldEnabledNoTabStop    = -1; // always enabled, no tabstop unless in active panel
  ldEnabledWithTabStop  = -2; // always enabled, always tabstopped
  ldNotChecked          = -3; // locks normal, not checked when group is started checked

  // debug logging run levels
  dbrNormal    = 0;  // normal logging lines (enter/exit and custom)
  dbrIterative = 1; // normal logging and includes iterative detail.

implementation

uses
  udmJobDataEntry, ugasBinder, ufrmAbout, uVersioning,  ufrmFollowUpChangeLog,
  ufrmMasterChangeLog, ufrmJobCosting, uAssocExec, pctUserClass, ufrmProgress,
  strUtils, udmGasBinder, ufrmServices, ufrmLinkJobLead, ufrmErrorsList,
  ufrmEngineeringTasks, udmJobContacts, ufrmJobContactList,
  ufrmCabExpectedDelvDate, ufrmSelectProductLineBids;

{$R *.dfm}
const
  REVIEW_PARTID = 5;
  REVIEW_LABORID = 443;

procedure TfrmJobDataEntry.FormCreate(Sender: TObject);
var
  i: Integer;
  MenuItem: TMenuItem;
begin
  AppLog.Msg := 'ENTER FormCreate';
  FormRev := '2.3k';
  inherited;

  // set app server var
  LOCAL_APP_FOLDER   := '.\modules\';
  SHARED_APP_FOLDER  := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\';
  SHARED_ROOT_FOLDER := '\\' + gasBinder.sAppServerName + '\pcti$\';

  iLogRunLevel := dbrNormal;
  bLostPanelVisible := False;
  bAdminMode        := False;
  bGodMode          := False;
  bEditMode         := False;
  bIsContractChange := False;
  bIsAddOn          := False;
  bIsSplitJob       := False;
  sJobType          := 'NewBid';   // default behaviour
  AppLog.Msg        := '  bLostPanelVisible=FALSE';
  AppLog.Msg        := '  AdminMode=FALSE';
  AppLog.Msg        := '  sJobType=NewBid';

  // load the list of exempt components
  AppLog.Msg := '  Loading Exempt Component List';
  ListOfExemptComponents:= TStringList.Create;
  ListOfExemptComponents.Clear;
  ListOfExemptComponents.Add('cbPartNumber');
  ListOfExemptComponents.Add('edOfficePhone');
  ListOfExemptComponents.Add('edCellPhone');
  ListOfExemptComponents.Add('memShippingComments');
  ListOfExemptComponents.Add('memFinalizedSalesComments');
  ListOfExemptComponents.Add('edPlannedInstall');
  ListOfExemptComponents.Add('edFinalSalesDeposit');

  // load salesreps popup list
  AppLog.Msg := '  Loading SalesRep Menu for Jobnumbers';
  popupJobNumber.Items.Clear;
  with dmJobDataEntry.qrySearch do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM SalesReps WHERE Active = ''True'' AND LastJob <> -1 ORDER BY Name');
    Open;
    while not Eof do
    begin
      MenuItem := TMenuItem.Create(popupJobNumber);
      MenuItem.Caption := FieldByName('Name').AsString;
      MenuItem.OnClick := SalesRepClick;
      popupJobNumber.Items.Add(MenuItem);
      Next;
    end;
    Close;
  end;

  // if a jobnumber is present then set to view only.
  sJobnum := dmJobDataEntry.GetAppParamValue('Jobnum');  // retrieve incoming
  sPart   := dmJobDataEntry.GetAppParamValue('Part');
  if sJobnum <> '' then
  begin
    edJobnum.Text     := sJobnum;
    cbPartNumber.Text := sPart;
    with dmJobDataEntry do
    begin
      dsPCJobData.AutoEdit     := False;
      dsCustomTeamLog.AutoEdit := False;
    end;
  end;
  btnPost.Enabled := False;
  btnCancel.Enabled := False;
  iFormLeft   := Self.Left;
  AppLog.Msg  := 'EXIT FormCreate';
end; // end form create *******************************************************

procedure TfrmJobDataEntry.FormShow(Sender: TObject);
var
  bAllow : boolean;
begin
  AppLog.Msg := 'ENTER FormShow';
  inherited;
  Self.OnResize := nil;  // detach the resize function

  updContractorID.Execute;

  sbEditPanels.VertScrollBar.Position := 0;
  sbEditPanels.HorzScrollBar.Position := 0;

  // open data resources
  dmJobDataEntry.qryProjectType.Open;

  with dmJobDataEntry.qryDataEntry do
  begin
    // populate contractor list
    Close;
    SQL.Clear;
    SQL.Add('SELECT DISTINCT Name FROM Contractor ');
    Open;
    while not Eof do begin
      cbContractor.Properties.Items.Add(Trim(FieldByName('Name').AsString));
      Next;
    end;    // while
    Close;
  end;

  with dmJobDataEntry.qryDataEntry do
  begin
    // populate sales rep list
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM SalesReps WHERE Active = ''True'' AND LastJob <> -1 ORDER BY Name');
    Open;
    while not Eof do begin
      edSalesInitial.Properties.Items.Add(Trim(FieldByName('SalesRep').AsString));
      Next;
    end;    // while
    Close;
  end;

  with dmJobDataEntry.qryDataEntry do
  begin
    // populate department list
    Close;
    SQL.Clear;
    SQL.Add('SELECT Department from Department');
    Open;
    while not Eof do
    begin
      cbDepartment.Properties.Items.Add(Trim(FieldByName('Department').AsString));
      Next;
    end;    // while
    Close;
  end;

  with dmJobDataEntry.qryDataEntry do
  begin
    // populate cities list
    SQL.Clear;
    SQL.Add('SELECT DISTINCT City FROM Cities');
    Open;
    while not Eof do
    begin
      if (Trim(FieldByName('City').AsString) <> '') then
        cbJobLocation.Properties.Items.Add(Trim(FieldByName('City').AsString));
      Next;
    end;    // while
    Close;
  end;

  with dmJobDataEntry.qryDataEntry do
  begin
    // populate bid types
    SQL.Clear;
    SQL.Add('SELECT DISTINCT Type FROM BidTypes');
    Open;
    cbBidLogType.Properties.Items.Clear;
    while not Eof do
    begin
      cbBidLogType.Properties.Items.Add(FieldByName('Type').AsString);
      Next;
    end;
  end;

  //New Golden Key Method Edit Mode
  with dmJobDataEntry.qryJDEdit do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM Users ');
    Sql.Add('WHERE UserID = '''+gasBinder.UserID+''' ');
    Open;
    sJDEdit := VarNullToString(FieldValues['JDE_Edit']);
    if sJDEdit = 'True' then bEditMode := True;
  end;

  if bEditMode then btnEditMode.Visible := True else btnEditMode.Visible := False;
  if bEditMode then btnEditMode.Enabled := True else btnEditMode.Enabled := False;

  //New Golden Key Method Admin Mode
  with dmJobDataEntry.qryJDEdit do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM Users ');
    Sql.Add('WHERE UserID = '''+gasBinder.UserID+''' ');
    Open;
    sJDAdmin := VarNullToString(FieldValues['JDE_Admin']);
    if sJDAdmin = 'True' then bAdminMode := True;
  end;

  if bAdminMode then btnAdminMode.Visible := True else btnAdminMode.Visible := False;
  if bAdminMode then btnAdminMode.Enabled := True else btnAdminMode.Enabled := False;

  //New Golden Key Method God Mode
  with dmJobDataEntry.qryJDGod do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM Users ');
    Sql.Add('WHERE UserID = '''+gasBinder.UserID+''' ');
    Open;
    sJDGod := VarNullToString(FieldValues['JDE_God']);
    if sJDGod = 'True' then bGodMode := True;
  end;

  if bGodMode then btnGodMode.Visible := True else btnGodMode.Visible := False;
  if bGodMode then btnGodMode.Enabled := True else btnGodMode.Enabled := False;

  // open leadtypes,categories, sources
  with dmJobDataEntry do
  begin
    qryLeadTypes.sql.Clear;
    qryLeadTypes.sql.Add('SELECT * from lead_types');
    qryLeadTypes.Open;
    qryLeadCategories.sql.Clear;
    qryLeadCategories.sql.Add('SELECT * from lead_Categories');
    qryLeadCategories.Open;
    qryLeadSources.sql.Clear;
    qryLeadSources.sql.Add('SELECT * from lead_Sources');
    qryLeadSources.Open;
    qryJobPrep.Open;
  end;

  if sJobnum <> '' then
  begin //we have a jobnumber passed
    edJobNum.Text     := sJobnum;
    cbPartNumber.Text := sPart;
    edJobNumExit(self);
  end
  // otherwise, load form and wait for users input.
  else begin
    HideVisiblePanels;
    btnClearForm.Click;
  end;    // with

  // manage the GUI
  TurnAuthenticatedButtonsOff;
  LockForm;
  Self.OnResize := nil;
  Self.OnResize := FormResize;

  sOldCustDate := VarNullToString(edCustExpected.Text);

  if edDateShipped.Text <> '' then
  begin
    btnEditMode.Enabled   := False;
    btnAdminMode.Enabled  := False;
  end;

  btnNotifySalesRep.Enabled := False;
  adodshighlightDates.Close;
  adodshighlightDates.Open;

  edQualifier.Enabled := False;

  lbNewPart.Left := cbPartNumber.Left;
  lbNewPart.Enabled := False;
  lbNewPart.Visible := False;
end;

procedure TfrmJobDataEntry.HideVisiblePanels;
var
  i: integer;
begin
  Self.OnReSize := nil;  // turn off refresh;
  Self.OnResize := FormReSize;
  Application.ProcessMessages;
end;

procedure TfrmJobDataEntry.ShowVisiblePanels;
var
  i: integer;
begin
  Self.OnReSize := nil;  // turn off refresh;
  Self.OnResize := FormReSize;

  Application.ProcessMessages;

  sbEditPanels.VertScrollBar.Position := 0;
  sbEditPanels.HorzScrollBar.Position := 0;
end;

procedure TfrmJobDataEntry.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  ListOfExemptComponents.Free;
  Action := caHide;

  if btnPost.Enabled then
  begin
   if MessageDlg('You have new data that has not been posted to the database.'
               + #10 + #13 + 'Do you want to post this data now?',
                mtConfirmation, [mbYes, mbNo], 0) = mrYes then
     btnPost.Click
   else
     btnCancel.Click;
  end;
end;

procedure TfrmJobDataEntry.edJobNumEnter(Sender: TObject);
begin
  inherited;

  if btnPost.Enabled then
  begin
     if MessageDlg('You have new data that has not been posted to the database.'
                 + #10 + #13 + 'Do you want to post this data now?',
                  mtConfirmation, [mbYes, mbNo], 0) = mrYes then
       btnPost.Click
     else
       btnCancel.Click;
  end;
  btnClearForm.Click;
  btnClearForm.Click;
end;

procedure TfrmJobDataEntry.edJobNumExit(Sender: TObject);
begin
  if edJobNum.Text = '' then
  begin
    btnPost.Enabled := False;
    edJobNum.SetFocus;
    exit;
  end;

  bIsNewRecord           := False;
  bAutoGenerateJobNumber := False;

  LoadJobData(edJobnum.Text, cbPartNumber.Text); // load form data
  ShowVisiblePanels;
  UnLockForm;
  LockForm;
  Toolbar1.SetFocus;
  sDate := edFinalizedDate.Text;
  TurnAuthenticatedButtonsOn;

  if NOT VarIsNull(edLostDate.DataBinding.DataSource.DataSet.FieldValues['Lost_Sales_Date']) then
    btnLostJobClick(Self)
  else
    pnlLostJobBack.Visible := False;

  btnPost.Enabled   := False;
  btnCancel.Enabled := False;
  edClosedByPaymentDate.Enabled := False;
  edClosedByPaymentUser.Enabled := False;
  edClosedByPayment.Enabled :=
    (dmJobDataEntry.qryPCJobData.Active and
      dmJobDataEntry.qryPCJobData.FieldByName('Closed_By_Payment').IsNull);

  LoadPartNumbers;
end;

procedure TfrmJobDataEntry.LoadJobData(sJobnum, sPart: String);
var
  sTempJobNum, sTempSalesInitial, sSql, sFinalizedDate: String;
  FJobID: integer;
begin
  if dbJobPrepDate.Text = '' then dbJobPrepDate.Enabled := True;
  with dmJobDataEntry.qryDataEntry do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT LastJob FROM SalesReps WHERE SalesRep = '''+edSalesInitial.Text+'''');
    Open;
    if (StrToInt(edJobNum.Text) = (FieldByName('LastJob').AsInteger + 1)) then
    begin
      bAutoGenerateJobNumber  := True;
      sTempSalesInitial       := edSalesInitial.Text;
    end;
  end;    // with

  // handle jobnumber
  with dmJobDataEntry.qryPCJobData do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM PCJobData WHERE JobNum = ''' + edJobNum.Text + '''');
    SQL.Add('AND Part = ''' + cbPartNumber.Text + '''');
    Open;

    sJob_ID := VarNulltoString(FieldValues['ID']);
    sJobID := VarNulltoString(FieldValues['ID']);
    sCOD := VarNulltoString(FieldValues['tr_CKatDel']);
    sContractorID := VarNullToString(FieldValues['ContractorID']);
    sOldConstructionType := VarNullToString(FieldValues['Construction_Type']);
    sNewConstructionType := VarNullToString(FieldValues['Construction_Type']);

    FJobID := FieldByName('ID').AsInteger;

    if edCommittedDelivery.Text <> '' then
      dtOldCommitted  := dmJobDataEntry.qryPCJobData.FieldValues['Committed_Delivery_Date'];
    if edFollowUpDate.Text <> '' then
      dtOldFollowUpDate  := dmJobDataEntry.qryCustomteamlog.FieldValues['nextfollowupdate'];
    if edCustExpected.Text <> '' then
      sOldCustDate  := dmJobDataEntry.qryPCJobData.FieldValues['Customer_Expected_Delivery'];

    // Jobnumber exists...
    if Not Eof then
    begin
      if cbPartNumber.Text <> '' then
        AppLog.Msg := '  Job number and Part FOUND.'
      else
        AppLog.Msg := '  Job number FOUND (no part)';

      btnPost.Enabled := False;
      sTempJobNum := FieldByName('ID').AsString;
      sSql := 'SELECT * FROM customteamlog WHERE jobnum = ''' + sTempJobNum + '''';
      with dmJobDataEntry.qryCustomteamlog do
      begin
        Close;
        SQL.Clear;
        SQL.Add(sSql);
        Open;
      end;

      dmJobDataEntry.qryJobDepositInfo.Close;
      dmJobDataEntry.qryJobDepositInfo.Parameters.ParamByName('JobID').Value :=  FieldByName('ID').AsString;
      dmJobDataEntry.qryJobDepositInfo.Open;

      Self.ShowStatusMsg('Editing Job ' + edJobNum.Text);
    end
    else
    begin
//      AppLog.Msg := '  Job number and part not found... NEW JOB MODE (bIsNewRecord=True)';
      sTempJobNum  := edJobNum.Text;
      bIsNewRecord := True;
      dmJobDataEntry.qryPCJobData.Open;
      dmJobDataEntry.qryCustomteamlog.Open;
//      dmJobDataEntry.qryPCJobData.Insert;
      Self.ShowStatusMsg('Adding New Job ' + edJobNum.Text);
//      dmJobDataEntry.qryCustomteamlog.Insert;
//      dmJobDataEntry.qryCustomteamlog.FieldValues['loggedin'] := Now;
//      dmJobDataEntry.qryCustomteamlog.FieldValues['LoggedInBy'] := gasBinder.UserID;
//
      if bAutoGenerateJobNumber then dmJobDataEntry.qryPCJobData.FieldValues['Sales_Initial'] := sTempSalesInitial;
    end;
  end;    // with

  LockForm;
  // set up the lost jobs pane.
  pnlLostJobs.Color := clSilver;
  with dmJobDataEntry.qryLostJob do
  begin
    Close;
    SQL.Clear;
    if cbPartNumber.Text = '' then
      SQL.Add('SELECT Lost_Prospect_Date, Lost_Bid_Date, Lost_Sales_Date, ' +
              'Lost_Finalized_Date FROM DataEntryView WHERE JobNum = ''' +
              edJobNum.Text + '''')
    else
      SQL.Add('SELECT Lost_Prospect_Date, Lost_Bid_Date, Lost_Sales_Date, ' +
              'Lost_Finalized_Date FROM DataEntryView WHERE JobNum = ''' +
              edJobNum.Text + ''' AND Part = ''' +
              cbPartNumber.Text + '''');
    Open;
    if not ((FieldByName('Lost_Prospect_Date').IsNull) and
            (FieldByName('Lost_Bid_Date').IsNull) and
            (FieldByName('Lost_Sales_Date').IsNull) and
            (FieldByName('Lost_Finalized_Date').IsNull)) then
    begin
      if pnlLostJobs.Visible = False then
        btnLostJob.Click
      else
        SelectLostJobStage;
    end;

    with dmJobDataEntry.qrySearch do
    begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT * FROM Manuf_Task_Quantities WHERE JobID like ' )
    end;
  end;    // with

  if edCloseDate.Text <> '' then
  begin
    edSalesDate.Enabled := False;
  end;

  if edLostBidDate.Text <> '' then
  begin
    edSalesDate.Enabled := False;
  end;

  sJobNum  := edJobNum.Text;
  sPart    := cbPartNumber.Text;
  sInitial := edSalesInitial.Text;

  edAppDiscountAmount.Enabled := dmJobDataEntry.datApplianceJobs.RecordCount = 1;
  GetJobContacts(FJobID);

  GetLookupData();
  GetPartsQty(FJobID);
  GetTasksQty(FJobID);

  qryContractor.Close;
  qryContractor.Parameters.ParamByName('ContractorID').Value := StrToIntDef(sContractorID,0);
  qryContractor.Open;
  if qryContractor.RecordCount = 1 then
    FAccountManagerID := qryContractor.FieldByName('AccountManagerID').AsInteger;

  qryContractor.Close;
  LoadServices;

  qryProjects.Close;
  qryProjects.Parameters.ParamByName('ContractorID').Value := StrToIntDef(sContractorID,0);
  qryProjects.Open;
end;

function TfrmJobDataEntry.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

function TfrmJobDataEntry.VarNullToInt(varValue: Variant):Integer;
begin
  if VarIsNull(varValue) then
    Result := 0
  else
    Result := varValue;
end;

procedure TfrmJobDataEntry.cbAppliancePanelInstallPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  if cbAppliancePanelInstall.Checked = True then begin
    bAppliancePanelInstall  := True;
    btnPost.Enabled   := True;
    btnCancel.Enabled := True;
  end;
end;

procedure TfrmJobDataEntry.cbAppliancePanelMeasurePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  if cbAppliancePanelMeasure.Checked = True then begin
    bAppliancePanelMeasure  := True;
    btnPost.Enabled   := True;
    btnCancel.Enabled := True;
  end;
end;

procedure TfrmJobDataEntry.cbCADToolPropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
end;

procedure TfrmJobDataEntry.cbContractorKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then
    SendMessage(Self.Handle,WM_NEXTDLGCTL,0,0);
end;

procedure TfrmJobDataEntry.cbContractorPropertiesChange(Sender: TObject);
begin
  inherited;

  qryProjects.Close;
  qryProjects.Parameters.ParamByName('ContractorID').Value := StrToIntDef(sContractorID,0);
  qryProjects.Open;
end;

procedure TfrmJobDataEntry.cbContractorPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  with dmJobdataEntry.qrySearch do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT ID, AccountManagerID FROM Contractor WHERE Name = '''+DisplayValue+''' ');
    Open;
    sContractorID := VarNullToString(FieldValues['ID']);
    if Length(VarToStr(FieldValues['AccountManagerID'])) >0  then
      FAccountManagerID := StrToIntDef(VarToStr(FieldValues['AccountManagerID']),0);
  end;
end;

procedure TfrmJobDataEntry.cbFarmhousePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  if cbFarmhouse.Checked = True then begin
    btnPost.Enabled   := True;
    btnCancel.Enabled := True;
  end;
end;

procedure TfrmJobDataEntry.cbFinalTouchUpPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  if cbFinalTouchup.Checked = True then begin
    bFinalTouchUp         := True;
    cbKnobsPulls.Enabled  := True;
  end else begin
    cbKnobsPulls.Enabled := False;
    cbKnobsPulls.Checked := False;
  end;
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
end;

procedure TfrmJobDataEntry.cbHasPreOrderMaterialsClick(Sender: TObject);
begin
  inherited;
  btnEmail.Enabled := cbHasPreOrderMaterials.Checked;
end;

procedure TfrmJobDataEntry.cbInstallFinishedFloorPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  if cbInstallFinishedFloor.Checked then
  begin
    btnPost.Enabled   := True;
    btnCancel.Enabled := True;
  end;
end;

procedure TfrmJobDataEntry.cbKnobsPullsPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  if cbKnobsPulls.Checked = True then
  begin
    bKnobsPulls       := True;
    btnPost.Enabled   := True;
    btnCancel.Enabled := True;
  end;
end;

procedure TfrmJobDataEntry.cbLeadCategoryEnter(Sender: TObject);
begin
  inherited;
  if cbLeadType.Text = '' then
  begin
    MessageDlg('You must select a lead type before'+#13+#10+
               '      defining the lead category.', mtError, [mbOK], 0);
    cbLeadType.SetFocus;
    Abort;
  end
  else
  begin
    cbLeadCategory.Properties.Items.Clear;
    cbLeadSource.Properties.Items.Clear;
    with dmJobDataEntry.qryLeadCategories do
    begin
      sql.Clear;
      sql.Add('Select * from lead_categories where typeID = ' +
               cbLeadType.DataBinding.DataSource.DataSet.FieldValues['Lead_Type']);
      Open;
    end;
  end;
end;


procedure TfrmJobDataEntry.cbLeadSourceEnter(Sender: TObject);
var
  sSql: String;
begin
  inherited;
  if cbLeadCategory.Text = '' then
  begin
    MessageDlg('You must select a lead category before'+#13+#10+
               '      defining the lead source.', mtError, [mbOK], 0);
    cbLeadCategory.SetFocus;
    Abort;
  end

  else
  begin
    with dmJobDataEntry.qryCustomteamlog do
    begin
      if (State = dsEdit) or (State = dsInsert) then FieldByName('Lead_Source').Clear;
    end;

    with cbLeadSource.Properties.Items do
    begin
      Clear;
      if (cbLeadCategory.Text = 'Contractor') OR
          (cbLeadCategory.Text = 'Designer')   OR
           (cbLeadCategory.Text = 'Developer')  OR
            (cbLeadCategory.Text = 'Name Change') then
      begin
        cbLeadSource.Properties.Items := cbContractor.Properties.Items;
        cbLeadSource.Properties.DropDownListStyle := lsEditFixedList;
        cbLeadSource.Invalidate;
      end

    // trade partner sources
      else
      if cbLeadCategory.Text = 'Trade Partner' then
      begin
        with dmJobDataEntry.qrySearch do
        begin
          Close;
          SQL.Clear;
          SQL.Add('SELECT DISTINCT Name FROM Leads_Contacts WHERE Contact_Type ' +
                  '= ''Trade Partner'' AND CloseDate IS NULL');
          Open;
          while not Eof do
          begin
            cbLeadSource.Properties.Items.Add(FieldByName('Name').AsString);
            Next;
          end;    // while
          Close;
        end;    // with
        cbLeadSource.Properties.DropDownListStyle := lsEditFixedList;
      end

      // job
      else
      if cbLeadCategory.Text = 'Job Owner' then
      begin
        with dmJobDataEntry.qrySearch do
        begin
          Close;
          SQL.Clear;
          Sql.Add('Select Jobnum, part from pcjobdata where NOT Finalized_Sales Is Null');
          Open;
          while not Eof do
          begin
            if FieldByName('Part').AsString <> '' then
              cbLeadSource.Properties.Items.Add(FieldByName('Jobnum').AsString + '-' + FieldByName('Part').AsString)
            else
              cbLeadSource.Properties.Items.Add(FieldByName('Jobnum').AsString);
            Next;
          end;    // while
          Close;
        end;
        cbLeadSource.Properties.Items.Add('Unknown');
      end

      // friend/family
      else
      if cbLeadcategory.Text = 'Friend/Family' then
      begin
        with cbLeadSource.Properties.Items do
        begin
          Add('Type Source Here');
        end;
      end

      // other  (multiple categories...)
      else
      if cbLeadcategory.Text = 'Other' then
      begin
        cbLeadSource.Properties.Items.Add('Type Source Here');
      end

      // Past Projects
      else
      if cbLeadcategory.Text = 'Past Project' then
      begin
        cbLeadSource.Properties.Items.Add('Type Source Here');
      end

    // Drive by Job Site & Permit Leads (both use city list)
      else
      if (cbLeadCategory.Text = 'Drive by Job Site') or
          (cbLeadCategory.Text = 'Permit Leads') then
      begin
        with dmJobDataEntry.qrySearch do
        begin
          Close;
          SQL.Clear;
          Sql.Add('Select City from Cities');
          Open;
          while not Eof do
          begin
            cbLeadSource.Properties.Items.Add(FieldByName('City').AsString);
            Next;
          end;    // while
          cbLeadSource.Properties.Items.Add('Unknown');
          Close;
        end;
        cbLeadSource.Properties.DropDownListStyle:= lsEditFixedList;
      end

      // otherwise show items in lead_sources table.
      else
      begin
        cbLeadSource.Properties.Items.Clear;
        with dmJobDataEntry.qryLeadSources do
        begin
          sql.Clear;
          sSql := 'Select * from lead_sources where catID = ' +
                    cbLeadCategory.DataBinding.DataSource.DataSet.FieldValues['Lead_Category'];
          sql.Add(sSql);
          Open;
          while not Eof do
          begin
            cbLeadSource.Properties.Items.Add(FieldByName('Name').AsString);
          Next;
          end;
        end;
      end;
    end;
  end;
end;

procedure TfrmJobDataEntry.cbPartNumberClick(Sender: TObject);
var
  sTempJobNum, sTempSalesInitial: String;
  i: integer;
  FJobID: integer;
begin

  if edJobNum.Text = '' then
    exit;

  if cbPartNumber.Text = '' then
  begin
    edJobNumExit(self);
    exit;
  end;

  // set panel backgrounds
  for I := 0 to ComponentCount - 1 do
  begin
    if (Components[i] is TjvCaptionPanel) then
    begin
      UnlockPanel(Components[i] as TjvCaptionPanel);
      TjvCaptionPanel(Components[i]).Color := clBtnFace;
    end;
  end;

  bIsNewRecord           := False;
  bAutoGenerateJobNumber := False;
  with dmJobDataEntry.qryDataEntry do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT LastJob FROM SalesReps WHERE SalesRep = ''' + edSalesInitial.Text + '''');
    Open;
    if (StrToInt(edJobNum.Text) = (FieldByName('LastJob').AsInteger + 1)) then
    begin
      bAutoGenerateJobNumber   := True;
      sTempSalesInitial        := edSalesInitial.Text;
    end;
  end;    // with

  with dmJobDataEntry.qryPCJobData do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM PCJobData WHERE JobNum = ''' + edJobNum.Text +
            ''' AND Part = ''' + cbPartNumber.Text + '''');
    Open;
    // job exists
    if Not Eof then
    begin
      btnPost.Enabled := False;
      dmJobDataEntry.qryCustomteamlog.Close;
      dmJobDataEntry.qryCustomteamlog.SQL.Clear;
      dmJobDataEntry.qryCustomteamlog.SQL.Add('SELECT * FROM customteamlog WHERE jobnum = ''' + FieldByName('ID').AsString + '''');
      dmJobDataEntry.qryCustomteamlog.Open;

      dmJobDataEntry.qryJobDepositInfo.Close;
      dmJobDataEntry.qryJobDepositInfo.Parameters.ParamByName('JobID').Value :=  FieldByName('ID').AsString;
      dmJobDataEntry.qryJobDepositInfo.Open;

      qryProjects.Close;
      qryProjects.Parameters.ParamByName('ContractorID').Value := FieldByName('ContractorID').AsInteger;
      qryProjects.Open;
    end
    // job does not exist
    else
    begin
      dmJobDataEntry.qryPCJobData.Open;
      dmJobDataEntry.qryCustomteamlog.Open;
      dmJobDataEntry.qryPCJobData.Insert;
      dmJobDataEntry.qryCustomteamlog.Insert;
      bIsNewRecord := True;
      dmJobDataEntry.qryCustomteamlog.FieldValues['loggedin']   := Now;
      dmJobDataEntry.qryCustomteamlog.FieldValues['LoggedInBy'] := gasBinder.UserID;
      dmJobDataEntry.qryPCJobData.FieldValues['AccountManagerID'] := FAccountManagerID;
      if bAutoGenerateJobNumber then
        dmJobDataEntry.qryPCJobData.FieldValues['Sales_Initial'] := sTempSalesInitial;
    end;
  end;    // with

  edCloseDate.Enabled := False;
  GetJobContacts(dmJobDataEntry.qryPCJobData.FieldByName('ID').AsInteger);
  sJobID := dmJobDataEntry.qryPCJobData.FieldByName('ID').AsString;
  FJobID := dmJobDataEntry.qryPCJobData.FieldByName('ID').AsInteger;

  GetLookupData();
  GetPartsQty(FJobID);
  GetTasksQty(FJobID);

  LoadServices;

  LockForm;
end;


//*****************************************************************************
// toggle admin mode
//*****************************************************************************
procedure TfrmJobDataEntry.btnAdminModeClick(Sender: TObject);
var
  i: integer;
begin
  inherited;

  bAdminMode := NOT bAdminMode;

  if edJobNum.Text = '' then exit;

  if bAdminMode then
  begin
    btnAdminMode.Down := True;
    Self.Caption := 'Job Data Entry   *** ADMIN MODE ***';
    edJobnum.PopupMenu := popupJobNumber;
    // unlock all the work panels
    //UNLOCK FORM
    for I := 0 to ComponentCount - 1 do
    begin
      if (Components[i] is TjvCaptionPanel) then
      begin
        UnLockPanel(Components[i] as TjvCaptionPanel);
        (Components[i] as TjvCaptionPanel).Color  := clBtnFace;
      end;
    end;    // END UNLOCK
    UnlockForm;
    if bLostPanelVisible then
    begin
//      edLostDate.Properties.ReadOnly := False;
//      edLostDate.Enabled := True;
//      edLostDate.TabStop := True;
//      edLostDate.Style.StyleController := dmJobDataEntry.cxNormalEditStyle;
//      memLostJobComments.Enabled := True;
//      memLostJobComments.TabStop := True;
//      memLostJobComments.Style.StyleController := dmJobDataEntry.cxNormalEditStyle;
    end;
  end
  else
  begin
    btnAdminMode.Down := False;
    Self.Caption := 'Job Data Entry';
    edJobnum.PopupMenu := nil;
    LockForm;
  end;

  if edBidAmount.Text <> '' then edBidAmount.Enabled := False;
  if edBidFootage.Text <> '' then edBidFootage.Enabled := False;
  if edBidDate.Text <> '' then edBidDate.Enabled := False;

  if edSoldAmount.Text <> '' then edSoldAmount.Enabled := False;
  if edSoldFootage.Text <> '' then edSoldFootage.Enabled := False;
  if edSalesDate.Text <> '' then edSalesDate.Enabled := False;

  if edQualifier.Text <> '' then edQualifier.Enabled := False;


  if edFinalizedDate.Text = '' then
  begin
     edFinalizedAmount.Enabled := True;
     edFinalizedFootage.Enabled := True;
  end;

  if edFinalizedDate.Text <> '' then
  begin
    edFinalizedAmount.Enabled := False;
    edFinalizedFootage.Enabled := False;
  end;

//  if edSalesInitial.Text <> '' then edSalesInitial.Enabled := False;
  if edDateShipped.Text <> '' then edDateShipped.Enabled := False;

  edDesignDepositReceived.Enabled := False;
  edDepositInvoiced.Enabled := False;
  edDepositReceived.Enabled := False;
  edPreLienSent.Enabled := False;
  edPreBillSent.Enabled := False;
  edInCollections.Enabled := False;
  edFinalInvoice.Enabled := False;
  edClosedByPayment.Enabled := False;
  edPercentofJobComplete.Enabled := False;
  edMfgComplete.Enabled := False;
  edLostBidDate.Enabled := False;
  edLoginDate.Properties.ReadOnly := True;
  edLoginDate.Style.StyleController := dmJobDataEntry.cxLockedEditStyle;

  edCloseDate.Enabled := False;
  if edCloseDate.Text <> '' then
  begin
    edSalesDate.Enabled := False;
  end;
  edClosedByPaymentDate.Enabled := False;
  edClosedByPaymentUser.Enabled := False;
  edClosedByPayment.Enabled :=
    (dmJobDataEntry.qryPCJobData.Active and
      dmJobDataEntry.qryPCJobData.FieldByName('Closed_By_Payment').IsNull);

  lbNewPart.Enabled := False;
end;

//*****************************************************************************
// resize form
//*****************************************************************************
procedure TfrmJobDataEntry.FormResize(Sender: TObject);
begin
  inherited;

  Left := iFormLeft;

  if NOT bLostPanelVisible then
    Self.Width := 750
  else
    Self.Width := 979;
end;

//*****************************************************************************
// toggle lost job panel on/off
//*****************************************************************************
procedure TfrmJobDataEntry.btnLinkRecordClick(Sender: TObject);
begin
  inherited;
  try
    if frmLinkJobLead = nil then
      Application.CreateForm(TfrmLinkJobLead, frmLinkJobLead);

    with frmLinkJobLead do
    begin
      frmLinkJobLead.sJobID  := Self.sJobID;
      sJobNum                := edJobNum.Text;
      frmLinkJobLead.ShowModal;
  end;
  finally
    FreeAndNil(frmLinkJobLead);
 end;
end;

procedure TfrmJobDataEntry.btnLostJobClick(Sender: TObject);
const
  PANEL_WIDTH = integer(483);
begin
  inherited;
  // already down, remove panel
  if bLostPanelVisible then
  begin
    btnLostJob.Down   := False;
    bLostPanelVisible := False;
    pnlLostJobBack.Visible := False;
    edLostBidDate.Enabled := False;
    Self.Width := 750;
  end
  // no, show panel
  else
  begin
    btnLostJob.Down := True;

    if edJobnum.Text = '' then Exit;

    // allow edits if in admin mode.
//    edLostDate.Properties.ReadOnly := False;
//    if edLostDate.Text <> '' then edLostDate.Enabled := False else edLostDate.Enabled := True;
//    memLostJobComments.Properties.ReadOnly := False;
//    if memLostJobComments.Text <> '' then memLostJobComments.Enabled := False else memLostJobComments.Enabled := True;

    bLostPanelVisible      := True;
    pnlLostJobBack.Visible := True;
    Self.Width := 979;
  end;
  edLostBidDate.Enabled := True;
  edLostBidDate.Properties.ReadOnly := False;
  Self.Repaint;
end;

procedure TfrmJobDataEntry.btnMarginClick(Sender: TObject);
var
  iRecordID : integer;
begin
  inherited;
  if edFinalizedAmount.Text = '' then
  begin
    MessageDlg('You must have a valid finalized job record '+#13+#10+
               'to enter job costing and margin information.', mtInformation, [mbOK], 0);
    Exit;
  end;

  //find JobID
  with dmJobDataEntry.qryDataEntry2 do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM PCJobData WHERE JobNum = ' + edJobNum.Text + ' AND Part = ''' + cbPartNumber.Text + '''');
    Open;
    if not Eof then begin //should never be EOF
      sJobID := FieldValues['ID'];
    end;
  end;

  //determine if inserting or editing job costing record
  with dmJobDataEntry.qrySearch do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM JobCosting WHERE ExternalID = ''' + sJobID + ''' ');
    Open;
    if RecordCount > 0 then
    begin
      sAction := 'EDIT';
      sCostID := FieldValues['ID'];
    end
    else
    begin
      sAction := 'INSERT';
      sCostID := '0';
    end;
  end;

  try
    if frmJobCosting = nil then
      Application.CreateForm(TfrmJobCosting, frmJobCosting);

    with frmJobCosting do
    begin
      iRecordID       := 0;
      sAction         := self.sAction;
      sCostID         := self.sCostID;
      sCostJobID      := self.sJobID;
      sJobNum         := edJobNum.Text;
      ShowModal;
    end;
  finally
  end;
  FreeAndNil(frmJobCosting);
end;

//*****************************************************************************
// post data
//*****************************************************************************
procedure TfrmJobDataEntry.btnPostClick(Sender: TObject);
var
  sNextPartNumber, sNewJobID,
  sSalesRep, sSql1, sSql, sTotalFinalized, sRegion: String;
  sLongLeadMaterial, sLongLeadComments: string;
  sLoggedIn, sLoggedInBy :string;
begin
  inherited;
  AppLog.Msg := 'ENTER btnPostClick';

  //Toolbar1.SetFocus; Sets the State back to Browse ?????

  // required fields

  sNextPartNumber := '';
  with dmJobDataEntry.qryDataEntry do
  begin  //update vals in wo table.
    if bIsSplitJob AND not bIsAddOn then
    begin
      AppLog.Msg := '  POSTING a split job';
      Close;
      SQL.Clear;
      SQL.Add('SELECT Part FROM Workorder WHERE JobNum = ''' + edJobNum.Text + ''' AND ' +
              '(Part = '''' OR Part IS NULL)');
      Open;
      while not Eof do
      begin
        edit;
        Fields[0].Value := 'A';
        Post;
        Next;
      end;    // while
      //update ChangeLog with new Part
      Close;
      SQL.Clear;
      SQL.Add('SELECT JobID FROM Changelog WHERE JobID = '''+edJobNum.Text+''' ');
      Open;
      while not Eof do
      begin
        Edit;
        Fields[0].Value := edJobNum.Text + '-' + 'A';
        Post;
        Next;
      end;    // while
      //update DesEngSchedule with new Part
      Close;
      SQL.Clear;
      SQL.Add('SELECT JobID FROM Changelog WHERE JobID = ''' + edJobNum.Text + '''');
      while not Eof do
      begin
        Edit;
        Fields[0].Value := edJobNum.Text + '-' + 'A';
        Post;
        Next;
      end;    // while
    //Mark all parts as 'Split' in jobs table
    end
    else if bIsSplitJob AND bIsAddOn then
    begin
      Open;
      Edit;
      Post;
      refresh;
    end;
  end;    // with

  with dmJobDataEntry do
  begin
    if (edSalesInitial.Text = 'PD') and (edServices.Text = '') then
    begin
      dmJobDataEntry.qryPCJobData.Edit;
      edServices.DataBinding.Field.Value := 'Delivery/Install';
    end;

    if (qryPCJobData.State = dsInsert) or (qryPCJobData.State = dsEdit) then
    begin
      qryPCJobData.FieldValues['JobNum'] := StrToFloat(edJobNum.Text);
      if sContractorID <> '' then qryPCJobData.FieldValues['ContractorID'] := sContractorID;
      // if inserting a new record
      if qryPCJobData.State = dsInsert then
      begin
        // if part is blank or action is split Job
        if ((bIsSplitJob) OR (cbPartNumber.Text = ''))  AND not bIsAddOn then
        begin
          qryPCJobData.FieldValues['Sales_Class'] := 'Cont';
        end
        // else if action is contract change
        else
        if bIsContractChange then
        begin
          qryPCJobData.FieldValues['Sales_Class'] := 'CC';
        end
        // else action is AddOn
        else
        if bIsAddOn then
        begin
        //else
          qryPCJobData.FieldValues['Sales_Class'] := 'Add';
        end;
      end;

// POST data
      // part cannot be null !!!
      if qryPCJobData.FieldValues['Part'] = NULL then
        qryPCJobData.FieldValues['Part'] := '';

      qryPCJobData.FieldValues['AccountManagerID'] := FAccountManagerID;

      qryPCJobData.Post;
      sNewJobID := qryPCJobData.FieldValues['ID'];
      // post customteamlog table
      with dmJobDataEntry do
      begin
        if (qryCustomteamlog.State = dsInsert) or (qryCustomteamlog.State = dsEdit) then
        begin
          qryCustomteamlog.FieldValues['jobnum'] := sNewJobID;
          qryCustomteamlog.Post;
          end;
        end;
    end;
  end;    // with

  // post customteamlog table
  with dmJobDataEntry do
  begin
    if (qryCustomteamlog.State = dsInsert) or (qryCustomteamlog.State = dsEdit) then
    begin
      qryCustomteamlog.FieldValues['jobnum'] := qryPCJobData.FieldValues['ID'];

      with dmJobDataEntry.qryContractor do
      begin
        Close;
        SQL.Clear;
        SQL.Add(
          'SELECT AcctStage, AcctStatus '+
          'FROM Contractor '+
          'WHERE ID = '+IntToStr(qryPCJobData.FieldByName('ContractorID').AsInteger));
        Open;
      end;
    //post contractor status and stage one time at time of lost bid date
      if (edLostBidDate.text <> '') and (qryCustomteamlog.FieldValues['Lost_Bid_Status'] = NULL) and
        (qryCustomteamlog.FieldValues['Lost_Bid_Stage'] = null) then
      begin
        qryCustomteamlog.FieldValues['Lost_Bid_Status'] := qryContractor.FieldValues['AcctStage'];
        qryCustomteamlog.FieldValues['Lost_Bid_Stage']  := qryContractor.FieldValues['AcctStatus'];
      end;

      qryCustomteamlog.Post;
      AppLog.Msg := '  POSTed Customteamlog';
    end;
  end;    // with

  //FIND CS REGION
  sNewJobID := dmJobDataEntry.qryPCJobData.FieldValues['ID'];
  with dmJobDataEntry.qrySearch do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT Region FROM CSRegion_Reference WHERE SalesRep = '''+edSalesInitial.Text+''' OR JobName = '''+edOwner.Text+''' ') ;
    Open;
    First;
    sRegion := VarNullToString(FieldValues['Region']);
    sSql1 := ' UPDATE PCJobData SET CSRegion = '''+sRegion+''' WHERE ID = '''+sNewJobID+''' ';
    dmJobDataEntry.ADOCommand1.CommandText:= sSql1;
    dmJobDataEntry.ADOCommand1.Execute;
   end;

  // retrieve next jobnumber and post data entry and custom team log datasets
  with dmJobDataEntry do
  begin
    qryDataEntry.Close;
    qryDataEntry.SQL.Clear;
    sSalesRep := edSalesInitial.Text;

    if Pos('PD', UpperCase(sSalesRep)) = 1 then sSalesRep := 'PD';

    qryDataEntry.SQL.Add('SELECT LastJob FROM SalesReps WHERE SalesRep = ''' + sSalesRep + '''');
    qryDataEntry.Open;
    if (StrToInt(edJobNum.Text) = (qryDataEntry.FieldByName('LastJob').AsInteger + 1)) and
       (bIsNewRecord) and (cbPartNumber.Text = '') then
    begin
      qryDataEntry.Edit;
      qryDataEntry.FieldValues['LastJob'] := StrToInt(edJobNum.Text);
      qryDataEntry.Post;
    end;

    // assign next part number
    if sNextPartNumber <> '' then
    begin
      LoadPartNumbers;
      cbPartNumber.Text := sNextPartNumber;
    end;
  end;    // with

  //get JobNumFull for Change Log
  sPart   := cbPartNumber.Text;
  sJobNum := edJobNum.Text;
  if sPart = '' then
    sJobnumFull := sJobNum
  else
    sJobnumFull := sJobnum + '-' + sPart;

  //Find and mark split jobs
  if bIsSplitJob then
  begin
    sSql1 := ' UPDATE PCJobData SET SplitJob = ''1'' WHERE JobNum = '''+edJobNum.Text+''' AND Sales_Class = ''Cont'' ';
    dmJobDataEntry.ADOCommand1.CommandText := sSql1;
    dmJobDataEntry.ADOCommand1.Execute;
  end;

  // reset lookup tables...
  with dmJobDataEntry.qryLeadCategories do
  begin
    sql.clear;
    sql.add('select * from lead_categories');
    Open;
  end;

  //Post Mfg Engineering Quantities?

  //Update pd_TotalFinalizedSales
  if ((edSalesInitial.Text = 'PD') AND (edFinalizedDate.Text <> '')) then
  begin
    with dmJobDataEntry.qrySearch do
    begin
      Close;
      sql.Clear;
      sql.Add('SELECT SUM(Finalized_Sales_Amount) AS TotalFinalized FROM PCJobData WHERE JobNum = '''+edJobNum.Text+'''   ');
      Open;
      sTotalFinalized := VarNullToString(FieldValues['TotalFinalized']);
      sSql1 := ' UPDATE PCJobData SET pd_TotalFinalized = '''+sTotalFinalized+''' WHERE JobNum = '''+edJobNum.Text+''' ';
      dmJobDataEntry.ADOCommand1.CommandText:= sSql1;
      dmJobDataEntry.ADOCommand1.Execute;
    end;
  end;

  //did Sales Initial change?
  if sInitial <> edSalesInitial.Text then
  begin
    sSQL := 'UPDATE PCJobData SET LastUpdateBy_Initial = '''+gasBinder.UserID+''', LastUpdateDate_Initial = '''+DateTimeToStr(Now)+''' WHERE ID = '''+sNewJobID+''' ';
    dmJobDataEntry.ADOCommand1.CommandText := sSQL;
    dmJobDataEntry.ADOCommand1.Execute;
  end;

  if dmJobDataEntry.datApplianceJobs.State in [dsEdit] then dmJobDataEntry.datApplianceJobs.Post;
  //Services and WO region
  if ((bFinalTouchUp) and not (bKnobsPulls)) then
  begin
    sNextWoNum := IntToStr(GetNextWONumber);

    sRegion     := cbWORegion.Text;
    sLoggedIn   := DateToStr(Now);
    sLoggedInBy := gasbinder.UserID;
    //insert new workorder in workorder table
    sSql1 := ' INSERT into WORKORDER (wonum, jobnum, part, woJobID, woclass, woRegion, wologgedin, woCreatedBy, Stage, woComments) ';
    sSql1 := sSql1 + ' VALUES ('''+sNextWoNum+''', '''+sJobNum+''', '''+sPart+''', '''+sJobID+''',''DP'','''+sRegion+''',GETDATE(),'''+sLoggedInBy+''', ''1 - Customer Requests'', ''Touch-up and Detail'') ';
    dmJobDataEntry.ADOCommand1.CommandText := sSql1;
    dmJobDataEntry.ADOCommand1.Execute;
  end;

  //touch up and detail
  if ((bFinalTouchUp) and (bKnobsPulls)) then
  begin
    sNextWoNum := IntToStr(GetNextWONumber);
    sRegion     := cbWORegion.Text;
    sLoggedIn   := DateToStr(Now);
    sLoggedInBy := gasbinder.UserID;
    //insert new workorder in workorder table
    sSql1 := ' INSERT into WORKORDER (wonum, jobnum, part, woJobID, woclass, woRegion, wologgedin, woCreatedBy, Stage, woComments) ';
    sSql1 := sSql1 + ' VALUES ('''+sNextWoNum+''', '''+sJobNum+''', '''+sPart+''', '''+sJobID+''',''DP'','''+sRegion+''',GETDATE(),'''+sLoggedInBy+''', ''1 - Customer Requests'', ''Touch-up and Detail, Drill & Install Knobs and/or Pulls'') ';
    dmJobDataEntry.ADOCommand1.CommandText := sSql1;
    dmJobDataEntry.ADOCommand1.Execute;
  end;

  //return trip INSERT INTO WORKORDER
  if bReturnTrip then
  begin
    sNextWoNum := IntToStr(GetNextWONumber);
    sRegion     := cbWORegion.Text;
    sLoggedIn   := DateToStr(Now);
    sLoggedInBy := gasbinder.UserID;
    //insert new workorder in workorder table
    sSql1 := ' INSERT into WORKORDER (wonum, jobnum, part, woJobID, woclass, woRegion, wologgedin, woCreatedBy, Stage) ';
    sSql1 := sSql1 + ' VALUES ('''+sNextWoNum+''', '''+sJobNum+''', '''+sPart+''', '''+sJobID+''',''RT'','''+sRegion+''',GETDATE(),'''+sLoggedInBy+''', ''1 - Customer Requests'') ';
    dmJobDataEntry.ADOCommand1.CommandText := sSql1;
    dmJobDataEntry.ADOCommand1.Execute;
  end;

  //appliance panel measure
  if bAppliancePanelMeasure then
  begin
    sNextWoNum := IntToStr(GetNextWONumber);
    sRegion     := cbWORegion.Text;
    sLoggedIn   := DateToStr(Now);
    sLoggedInBy := gasbinder.UserID;
    //insert new workorder in workorder table
    sSql1 := ' INSERT into WORKORDER (wonum, jobnum, part, woJobID, woclass, woRegion, wologgedin, woCreatedBy, Stage) ';
    sSql1 := sSql1 + ' VALUES ('''+sNextWoNum+''', '''+sJobNum+''', '''+sPart+''', '''+sJobID+''',''APM'','''+sRegion+''',GETDATE(),'''+sLoggedInBy+''', ''1 - Customer Requests'') ';
    dmJobDataEntry.ADOCommand1.CommandText := sSql1;
    dmJobDataEntry.ADOCommand1.Execute;
  end;

  //appliance panel install
  if bAppliancePanelInstall then
  begin
    sNextWoNum := IntToStr(GetNextWONumber);
    sRegion     := cbWORegion.Text;
    sLoggedIn   := DateToStr(Now);
    sLoggedInBy := gasbinder.UserID;
    //insert new workorder in workorder table
    sSql1 := ' INSERT into WORKORDER (wonum, jobnum, part, woJobID, woclass, woRegion, wologgedin, woCreatedBy, Stage) ';
    sSql1 := sSql1 + ' VALUES ('''+sNextWoNum+''', '''+sJobNum+''', '''+sPart+''', '''+sJobID+''',''API'','''+sRegion+''',GETDATE(),'''+sLoggedInBy+''', ''1 - Customer Requests'') ';
    dmJobDataEntry.ADOCommand1.CommandText := sSql1;
    dmJobDataEntry.ADOCommand1.Execute;
  end;

  if (dmJobDataEntry.qryJobServices.State = dsInsert) or (dmJobDataEntry.qryJobServices.State = dsEdit) then
  with dmJobDataEntry.qryJobServices do
  begin
    FieldValues['JobID'] := sJobID;
    Post;
  end;

  updSetNoBid.Parameters.ParamByName('ContractorID').Value := sContractorID;
  updSetNoBid.Parameters.ParamByName('JobID').Value := sJobID;
  updSetNoBid.Execute;


  {************************************************************************************************************************************}
  // cleanup and exit
  MessageDlg('Job successfully updated.',MtInformation, [mbOK], 0);

  sOldConstructionType := edConstructionType.Text;
  if not bIsSplitJob then dmjobdataentry.qryPCJobData.Refresh;

  btnPost.Enabled   := False;
  btnCancel.Enabled := False;
  bIsNewRecord      := False; // not new any more, we just posted it.
  bIsContractChange := False;
  bIsAddon          := False;

  btnAdminMode.Down := False;
  btnEditMode.Down  := False;

  bIsSplitJob       := False;

  lbNewPart.Text := '';
  lbNewPart.Enabled := False;
  lbNewPart.Visible := False;
  cbPartNumber.Visible := True;
end;


procedure TfrmJobDataEntry.btnRepairClick(Sender: TObject);
var
  sJobID,sPart,sNextPart: String;
begin
  inherited;
  toolbar1.setfocus;
  if edJobnum.Text = '' then
  begin
    MessageDlg('You must enter a job number to '+#13+#10+
               '      create a repair job.', mtInformation, [mbOK], 0);
    Exit;
  end;
  Self.ShowStatusMsg('Creating an Add-on Job...');
  //Find Next Part Number
  with dmJobDataEntry.qrySearch do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT TOP(1) ID, Part FROM PcJobData WHERE JobNum = ''' + edJobNum.Text + ''' AND (Sales_Class = ''Repair'') ORDER BY ID DESC');  //initial job must be created first
    Open;
    if not EOF then
    begin //found existing addons for job
      sNextPart   := 'R2';
    end
    else
    begin //no existing addons found for job
      sNextPart   := 'R';
    end;
  end;

  with dmJobDataEntry.qryDataEntry do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM PCJobData WHERE JobNum = ' + edJobNum.Text + ' AND Part = ''' + cbPartNumber.Text + '''');
    Open;
    if not Eof then
    begin //should never be EOF
      // do pcjobdata data
      sJobID := FieldValues['ID'];
      dmJobDataEntry.qryPCJobData.Insert;  // add new record for add on
      dmJobDataEntry.qryPCJobData.FieldValues['Jobnum'] := edJobnum.Text;
      dmJobDataEntry.qryPCJobData.FieldValues['Part']   := sNextPart;
      dmJobDataEntry.qryPCJobData.FieldValues['Sales_Class'] := 'Repair';
      dmJobDataEntry.qryPCJobData.FieldValues['AccountManagerID'] := FAccountManagerID;

      cbpartNumber.Text := sNextPart;

      cbContractor.EditValue    := FieldByName('Contractor').AsString;
      edJobName.EditValue      := FieldByName('Job_Name').AsString;
      cbJobLocation.EditValue  := FieldByName('Job_Location').AsString;
      edSalesInitial.EditValue  := FieldValues['Sales_Initial'];
      edSiteReadyDate.EditValue := FieldValues['site_ready_date'];

      AppLog.Msg := '  Job inserted into pcjobdata (' + edJobnum.Text + '-' + sNextPart +')';
      // do customteamlog data
      Close;
      SQL.Clear;
      SQL.Add('Select * FROM customteamlog WHERE JobNum = ' + sJobID);
      Open;
      if not Eof then
      begin //should never be EOF
        dmjobDataEntry.qryCustomteamlog.Insert;
        dmJobDataEntry.qryCustomteamlog.FieldValues['JobNum'] := sJobID;
        cbProjectType.Databinding.Field.Value   := FieldValues['BidType'];
        edStreetNum.DataBinding.Field.Value     := FieldByName('street_num').AsString;
        edStreetName.DataBinding.field.Value    := FieldByName('street_name').AsString;
        edZip.DataBinding.field.Value           := FieldByName('Zip').AsString;
        edLead_Provider.DataBinding.Field.Value := FieldValues['Lead_Provider'];
        cbLeadType.DataBinding.Field.Value      := FieldValues['Lead_Type'];
        cbLeadCategory.DataBinding.Field.Value  := FieldValues['Lead_Category'];
        cbLeadSource.DataBinding.Field.Value    := FieldValues['Lead_Source'];
        edNumberOfUnits.DataBinding.Field.Value := FieldValues['Number_of_Units'];
        edLoginDate.Databinding.Field.Value     := Now;
        Applog.Msg := '  Job inserted into customteamlog.';
      end;
    end;
    Close;
  end;    // with

  if NOT bAdminMode then btnAdminModeClick(Self);  // go to data entry mode.

  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
  edSalesInitial.Enabled := True;
  Self.ShowStatusMsg('New Add-on created...');
  AppLog.Msg := 'EXIT TfrmJobDataEntry.btnAddOnClick';
  edCustExpected.SetFocus;
end;

function TfrmJobDataEntry.GetNextPartNumber: String;
var
  i: Integer;
  sPart, sNum,s,s1: String;
const
  Alphabet: Array [1..26] of Char = ('A','B','C','D','E','F','G','H','I','J',
            'K','L','M','N','O','P','Q','R','S','T','U','V','W','X','Y','Z');
begin
  AppLog.Msg := 'ENTER TfrmJobDataEntry.GetNextPartNumber';
  i := 1;

  // get next addon number
  if bIsAddOn then begin
    with cbPartNumber.Properties.Items do
    begin
      while IndexOf(IntToStr(i)) > -1 do
      begin
        inc(i);
      end;    // while
    end;    // with
    if i <> 1 then Result:= IntToStr(i)
    else
    begin
      with dmJobDataEntry.qryDataEntry do
      begin
        Close;
        SQL.Clear;
        SQL.Add('SELECT * FROM PcJobData WHERE JobNum = ''' + edJobNum.Text + '''');  //initial job must be created first
        Open;
        if not Eof then
          Result:= '1'
        else
          Result:= '';
      end;    // with
    end;
  end  // end if addon

  // get next contract change number
  else
  if bIsContractChange then
  begin
    with dmJobDataEntry.qryDataEntry do
    begin
      Close;
      SQL.Clear;
      SQL.Add('Select * from pcJobData WHERE Jobnum = ''' + edJobNum.Text +''' ');
      // include part in query
      if (cbPartNumber.Text <> '') then
        Sql.Add('AND Part Like ''' + cbPartNumber.Text + '-CC%''')
      else
        Sql.Add('AND Part Like ''CC%'' ')  ;
      Sql.Add('order by part desc');   // last part is first record
      Open;
      First;
      // if no matches found, then its the first contract change
      if EOF then
        if cbPartNumber.Text <> '' then
          Result := cbPartNumber.Text + '-CC1'
        else
          Result := 'CC1'
      // records found for this part, increment part number...
      else
      begin
        sPart := FieldValues['Part'];  // #-CC#
        // if user did not specify a part then it is on the original contract
        if sPart = '' then
        begin
          s := FieldByName('Part').AsString;
          i := StrToInt(s[3]);
          i := i + 1;
          Result := 'CC' + IntToStr(i);
        end
        // user selected a part
        else
        begin //extract CC number if part is present
          s := FieldByName('Part').AsString;
          s := Copy(s, Pos('-', s)+3, Length(s));
          i := StrToInt(s);
          i := i + 1;
          Result := cbPartNumber.Text + 'CC' + IntToStr(i)
        end;
      end;
    end;
  end

  //split job
  else
  if bIsSplitJob then
  begin
    // get next split char
    with cbPartNumber.Properties.Items do
    begin
      // locate existing part # and increment
      while IndexOf(Alphabet[i]) > -1 do
      begin
        inc(i);
      end;    // while
    end;    // with
    // if letter is not 'A'
    if i <> 1 then Result := Alphabet[i]   // assign next letter

    // otherwise set 'A' & 'B'
    else
    begin
      // make original job part 'A'
      // set result as B
      with dmJobDataEntry.qryDataEntry do
      begin
        Close;
        SQL.Clear;
        SQL.Add('SELECT * FROM PcJobData WHERE JobNum = ''' + edJobNum.Text + '''');
        Open;
        // have a record, make it 'A'
        if not Eof then
        begin
          Result := 'B';
          Edit;
          FieldValues['Part'] := 'A';
          Post;
        end
        // no records found...
        else
          Result := '';
      end;    // with
    end;
  end;  // end if split job

  AppLog.Msg := 'EXIT TfrmJobDataEntry.GetNextPartNumber =' + Result;
end;

function TfrmJobDataEntry.GetNextWONumber: Integer;
var
  sp: TADOStoredProc;
  Msgs: TStringList;
begin
  Result := -1;         // Assume Error

  sp := TADOStoredProc.Create(nil);
  with sp do
  begin
    try
      Connection := dmJobDataEntry.dbJobDataEntry;
      ProcedureName := 'spGetNextWONumber';
      with Parameters.AddParameter do
      begin
        Name := '@RETURN_VALUE';
        Direction := pdReturnValue;
        DataType := ftInteger;
        Value := 0;
      end;

      try
        ExecProc;
        // The procedure returns a -1 if an error occurs.
        Result := Parameters.ParamByName('@RETURN_VALUE').Value;
      except
        on E: Exception do
        begin
          raise Exception.Create('Cannot generate new WO# '+
            ' Error: ' + E.Message);
          Result := -1;
        end;
      end;
    finally
      sp.Free;
    end;
  end;
end;

procedure TfrmJobDataEntry.GetPartsQty(const aJobID: integer);
begin
  cdsPartsQty.Close;
  datPartsQty.Parameters.ParamByName('JobID').Value := aJobID;
  cdsPartsQty.Open;

  HasTasks := cdsPartsQty.RecordCount <> 0;
end;

procedure TfrmJobDataEntry.GetTasksQty(const aJobID: integer);
begin
  cdsTasksQty.Close;
  cdsTasksQty.Open;

  qryTasksQty.Close;
  qryTasksQty.Parameters.ParamByName('JobID').Value := aJobID;
  qryTasksQty.Open;
end;

procedure TfrmJobDataEntry.btnCancelClick(Sender: TObject);
var
  sLongLeadMaterial, sLongLeadComments: string;
begin
  inherited;
  AppLog.Msg := 'ENTER TfrmJobDataEntry.btnCancelClick';
  dmJobDataEntry.qryPCJobData.Cancel;
  dmJobDataEntry.qryCustomteamlog.Cancel;
  dmJobDataEntry.datApplianceJobs.Cancel;
  TurnAuthenticatedButtonsOff;
  btnPost.Enabled   := False;
  btnCancel.Enabled := False;
  edJobNum.SetFocus;

  Screen.Cursor := crSQLWait;
  try
    GetLongLeadData(sLongLeadMaterial, sLongLeadComments);

    if cdsPartsQty.State in [dsEdit, dsInsert] then cdsPartsQty.Post;
    if cdsPartsQty.ChangeCount > 0 then cdsPartsQty.ApplyUpdates(0);
    cdsPartsQty.Refresh;

    if Length(sJobID) > 0 then
    begin
      cmdUpdatePCJobData.CommandText :=
          'UPDATE PCJobData '+
          ' SET LongLeadMaterial = '+sLongLeadMaterial +
            ' ,LongLeadComments = '+QuotedStr(sLongLeadComments) +
          ' WHERE ID = '+sJobID;
      cmdUpdatePCJobData.Execute;

      UpdateTasks;

      qryTasksQty.Close;
      qryTasksQty.Parameters.ParamByName('JobID').Value := sJobID;
      qryTasksQty.Open;

      // Create 'Dummy' Manuf_Job_Quantities record
      cmdCreateManufJobQuantities.Parameters.ParamByName('JobID').Value := sJobID;
      cmdCreateManufJobQuantities.Execute;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
  lbNewPart.Text := '';
  lbNewPart.Visible := False;
  lbNewPart.Enabled := False;
  cbPartNumber.Visible := True;

  AppLog.Msg := 'EXIT TfrmJobDataEntry.btnCancelClick';
end;


//*****************************************************************************
// clear form
//*****************************************************************************
procedure TfrmJobDataEntry.btnClearFormClick(Sender: TObject);
var
  i: Integer;
begin
  inherited;
  AppLog.Msg := 'ENTER TfrmJobDataEntry.btnClearFormClick';

  if btnPost.Enabled then begin
     if MessageDlg('You have new data that has not been posted to the database.'
                 + #10 + #13 + 'Do you want to post this data now?',
                  mtConfirmation, [mbYes, mbNo], 0) = mrYes then
       btnPost.Click
     else
       btnCancel.Click;
  end;

  ClearForm;
  edJobNum.Clear;
  cbPartNumber.Clear;

  bLostPanelVisible      := False;
  bAdminMode             := False;
  bEditMode              := False;
  bIsContractChange      := False;
  bIsAddOn               := False;
  bIsSplitJob            := False;
  btnPost.Enabled        := False;
  btnCancel.Enabled      := False;
  Self.Caption      := 'Job Data Entry';
  LockForm;
  edJobNum.SetFocus;

  bIsNewRecord := False;
  // lock all panels
  for I := 0 to ComponentCount - 1 do
  begin
    if (Components[i] is TjvCaptionPanel) then
      LockPanel(Components[i] as TjvCaptionPanel);
  end;    // for

  if bLostPanelVisible then
  begin
    pnlLostJobs.Color := clSilver;
    btnLostJobClick(Self);
  end;

  // manage the GUI
  TurnAuthenticatedButtonsOff;
  LockForm;
  Self.OnResize := nil;
  Self.OnResize := FormResize;
  pnlNewBid.Show;
  pnlNewSales.Show;
  pnlSalesEng.Show;
  pnlMfg.Show;
  pnlShipping.Show;
  pnlAccounting.Show;

  AppLog.Msg := 'EXIT TfrmJobDataEntry.btnClearFormClick';
end;

procedure TfrmJobDataEntry.EngineeringTasks;
var
  frmEngineeringTasks: TfrmEngineeringTasks;
begin
  try
    frmEngineeringTasks := TfrmEngineeringTasks.Create(Self);
    frmEngineeringTasks.JobID  := StrToInt(sJob_ID);
    frmEngineeringTasks.ShowModal;
    LoadJobData(sJobNum,sPart);
  finally
    frmEngineeringTasks.Release;
  end;
end;

procedure TfrmJobDataEntry.ExecuteApp(sAppName, sPath: String);
var
  sPswrd, sColSec, sCommandLine, sAppName1, sDir: String;
  AssExc: TAssocExec;
  sAppType,sCurrDir: String;
begin
  try

    with frmProgress do
    begin
      frmProgress := TfrmProgress.Create(application);
      frmProgress.lblCaption.Caption := 'Executing... ';// + ExtractFilePath(sAppName);
      frmProgress.lblStatement.Caption := '';
      frmProgress.ProgressBar.Visible := false;
      frmProgress.btnCancel.Visible := False;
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
      exit;
    end;
    frmProgress.Update;
    Application.ProcessMessages;
    sCommandLine := sAppName;

    with JvCreateProcess do
    begin
      // execute the app
      frmProgress.Update;
      Application.ProcessMessages;
      CommandLine  := sCommandLine;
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
  end;  // try/except
end;

procedure TfrmJobDataEntry.GetJobContacts(const aJobID: integer);
begin
  qryJobContacts.Close;
  qryJobContacts.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobContacts.Open;
end;

procedure TfrmJobDataEntry.GetLatestAppVersion(sSentAppName: String);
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
  with dmGASBinder.qrySearch do
  begin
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

  with JvCreateProcess do begin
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

procedure TfrmJobDataEntry.GetLongLeadData(var aLongLeadMaterial,
  aLongLeadComments: String);
begin
  if cdsPartsQty.Locate('PartID',REVIEW_PARTID,[]) then
  begin
    if cdsPartsQty.FieldByName('TotalPartQty').AsFloat > 0 then
      aLongLeadMaterial := '1'
    else
      aLongLeadMaterial := '0';

    aLongLeadComments := cdsPartsQty.FieldByName('Comments').AsString;
  end
  else
  begin
    aLongLeadMaterial := '0';
  end;
end;

procedure TfrmJobDataEntry.GetLookupData;
begin
  qryEngineeringParts.Close;
  qryEngineeringParts.Open;

  qryPartsTasks.Close;
  qryPartsTasks.Open;
end;

procedure TfrmJobDataEntry.btnContractChangeClick(Sender: TObject);
var
  sJobID,sPart: String;
begin
  inherited;
  ToolBar1.SetFocus;
  AppLog.Msg := 'ENTER TfrmJobDataEntry.btnContractChangeClick';
  if edJobnum.Text = '' then begin
    MessageDlg('You must enter a job number to '+#13+#10+
               '      perform an add-on.', mtInformation, [mbOK], 0);
    Exit;
  end;
  bIsContractChange := True;

  Self.ShowStatusMsg('Creating a Contract Change...');
  with dmJobDataEntry.qryDataEntry2 do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM PCJobData WHERE JobNum = ' + edJobNum.Text + ' AND Part = ''' + cbPartNumber.Text + '''');
    Open;
    if not Eof then
    begin //should never be EOF
      // do pcjobdata data
      sJobID := FieldValues['ID'];
      sPart  := GetNextPartNumber;
      dmJobDataEntry.qryPCJobData.Insert;  // add new record for add on
      dmJobDataEntry.qryPCJobData.FieldValues['Jobnum'] := edJobnum.Text;
      dmJobDataEntry.qryPCJobData.FieldValues['Part']   := sPart;
      dmJobDataEntry.qryPCJobData.FieldValues['Sales_Class'] := 'CC';
      dmJobDataEntry.qryPCJobData.FieldValues['AccountManagerID'] := FAccountManagerID;
      cbpartNumber.Text := sPart;
      cbContractor.Databinding.Field.Value    := FieldByName('Contractor').AsString;
      dmJobDataEntry.qryPCJobData.FieldValues['Owner'] := FieldByName('Owner').AsString;
      dmJobDataEntry.qryPCJobData.FieldValues['Buyer'] := FieldByName('Buyer').AsString;
      edJobName.Databinding.Field.Value       := FieldByName('Job_Name').AsString;
      cbJobLocation.Databinding.Field.Value   := FieldByName('Job_Location').AsString;
      edSalesInitial.DataBinding.Field.Value  := FieldValues['Sales_Initial'];
//      edSiteReadyDate.DataBinding.Field.Value := FieldValues['site_ready_date'];
      if not(FieldByName('ProjectID').IsNull) then
        dmJobDataEntry.qryPCJobData.FieldValues['ProjectID'] := FieldByName('ProjectID').AsString;

      AppLog.Msg := '  Job inserted into pcjobdata (' + edJobnum.Text + '-' + sPart +')';
      // do customteamlog data
      dmJobDataEntry.qryDataEntry2.Close;
      dmJobDataEntry.qryDataEntry2.SQL.Clear;
      dmJobDataEntry.qryDataEntry2.SQL.Add('Select * FROM customteamlog WHERE JobNum = ' + sJobID);
      dmJobDataEntry.qryDataEntry2.Open;
      if not dmJobDataEntry.qryDataEntry2.Eof then
//      if dmJobDataEntry.qryDataEntry2.RecordCount = 0 then
      begin //should never be EOF
        if dmJobDataEntry.qryCustomteamlog.FieldByName('JobNum').isNull then
        begin
          dmJobDataEntry.qryCustomteamlog.Close;
          dmJobDataEntry.qryCustomteamlog.SQL.Clear;
          dmJobDataEntry.qryCustomteamlog.SQL.Add('SELECT * FROM customteamlog WHERE jobnum = ''' + sJobID + '''');
          dmJobDataEntry.qryCustomteamlog.Open;
        end;

        dmjobDataEntry.qryCustomteamlog.Insert;
        dmJobDataEntry.qryCustomteamlog.FieldValues['JobNum'] := sJobID;
        cbProjectType.Databinding.Field.Value   := FieldValues['BidType'];
        edStreetNum.DataBinding.Field.Value     := FieldByName('street_num').AsString;
        edStreetName.DataBinding.field.Value    := FieldByName('street_name').AsString;
        edZip.DataBinding.field.Value           := FieldByName('Zip').AsString;
        edLead_Provider.DataBinding.Field.Value := FieldValues['Lead_Provider'];
        cbLeadType.DataBinding.Field.Value      := FieldValues['Lead_Type'];
        cbLeadCategory.DataBinding.Field.Value  := FieldValues['Lead_Category'];
        cbLeadSource.DataBinding.Field.Value    := FieldValues['Lead_Source'];
        edNumberOfUnits.DataBinding.Field.Value := FieldValues['Number_of_Units'];
//        edFollowupDate.DataBinding.Field.Value  := FieldValues['nextfollowupdate'];
        edLoginDate.Databinding.Field.Value     := Now;
        Applog.Msg := '  Job inserted into customteamlog.';
      end;
    end;
    Close;
  end;    // with
  ShowStatusMsg('Entering New Contract Change...');
  AppLog.Msg := 'EXIT TfrmJobDataEntry.btnContractChangeClick';
end;


// ENTER/EXIT User data entry edit mode
procedure TfrmJobDataEntry.btnEditModeClick(Sender: TObject);
begin
  inherited;
  // open up the bid and sales panels for data entry
  bEditMode := NOT bEditMode;

  if edJobNum.Text = '' then exit;
  // enter edit mode
  if bEditMode  then begin
    AppLog.Msg := '    Entering EDIT MODE';
    btnEditMode.Down  := True;
    Self.Caption      := 'Job Data Entry   *** EDIT MODE ***';
    edJobnum.PopupMenu := popupJobNumber;
    UnlockPanel(pnlBasicJobInfo);
    pnlBasicJobInfo.Color := clBtnFace;
    UnlockPanel(pnlNewSales);
    pnlNewSales.Color := clBtnFace;
    UnlockPanel(pnlNewBid);
    pnlNewBid.Color   := clBtnFace;
    UnlockPanel(pnlLostJobs);
    pnlLostJobs.Color := clBtnFace;

    if edBidAmount.Text <> '' then edBidAmount.Enabled := False;
    if edBidFootage.Text <> '' then edBidFootage.Enabled := False;
    if edBidDate.Text <> '' then edBidDate.Enabled := False;

    if edSoldAmount.Text <> '' then edSoldAmount.Enabled := False;
    if edSoldFootage.Text <> '' then edSoldFootage.Enabled := False;
    if edSalesDate.Text <> '' then edSalesDate.Enabled := False;

    if edSalesInitial.Text <> '' then edSalesInitial.Enabled := False;

    edLostBidDate.Enabled := False;
//    if edLostDate.Text <> '' then edLostDate.Enabled := False;
//    if memLostJobComments.Text <> '' then memLostJobComments.Enabled := False;

    //unlock Master Change Log
    edSiteReadyDate.Enabled := True;

    // turn autoedit on
    with dmJobDataEntry do begin
      dsPCJobData.AutoEdit     := True;
      dsCustomTeamLog.AutoEdit := True
    end;
  end
  // otherwise, exit edit mode
  else begin
    AppLog.Msg       := '    Exiting EDIT MODE';
    btnEditMode.Down := False;
    Self.Caption     := 'Job Data Entry';
    edJobnum.PopupMenu := nil;
    LockForm;
//    LockPanel(pnlNewSales);
//    pnlNewSales.Color := clBtnFace;
//    LockPanel(pnlNewBid);
//    pnlNewBid.Color  := clBtnFace;
    // turn autoedit off
    with dmJobDataEntry do begin
      dsPCJobData.AutoEdit     := False;
      dsCustomTeamLog.AutoEdit := False;
    end;
  end;

  AppLog.Msg := '  EXIT TfrmJobDataEntry.btnEditModeClick';
end;

procedure TfrmJobDataEntry.btnPostMfgClick(Sender: TObject);
var
  sLongLeadMaterial, sLongLeadComments: string;
begin
  inherited;
  try
    GetLongLeadData(sLongLeadMaterial, sLongLeadComments);

    if cdsPartsQty.State in [dsEdit, dsInsert] then cdsPartsQty.Post;
    if cdsPartsQty.ChangeCount > 0 then cdsPartsQty.ApplyUpdates(0);
    cdsPartsQty.Refresh;

    if cbHasPreOrderMaterials.Checked then
    begin
      cmdCreateMTO.Parameters.ParamByName('JobID').Value := sJobID;
      cmdCreateMTO.Parameters.ParamByName('UserID').Value := gasBinder.UserID;
      cmdCreateMTO.Execute;
    end;

    cmdUpdatePCJobData.CommandText :=
        'UPDATE PCJobData '+
        ' SET LongLeadMaterial = '+sLongLeadMaterial +
          ' ,LongLeadComments = '+QuotedStr(sLongLeadComments) +
        ' WHERE ID = '+sJobID;
    cmdUpdatePCJobData.Execute;

    UpdateTasks;

    qryTasksQty.Close;
    qryTasksQty.Parameters.ParamByName('JobID').Value := sJobID;
    qryTasksQty.Open;

    // Create 'Dummy' Manuf_Job_Quantities record
    cmdCreateManufJobQuantities.Parameters.ParamByName('JobID').Value := sJobID;
    cmdCreateManufJobQuantities.Execute;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmJobDataEntry.btnErrorReportClick(Sender: TObject);
var
  iRecordID : integer;
begin
  inherited;
//  if edFinalizedAmount.Text = '' then begin
//    MessageDlg('You must have a valid finalized job record '+#13+#10+
//               'to enter job costing and margin information.', mtInformation, [mbOK], 0);
//    Exit;
//  end;

  //find JobOwner
  with dmJobDataEntry.qryDataEntry2 do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT Contractor, Owner FROM PCJobData WHERE JobNum = ' + edJobNum.Text + ' AND Part = ''' + cbPartNumber.Text + '''');
    Open;
    if not Eof then begin //should never be EOF
      sJobOwner   := FieldValues['Owner'];
      sContractor := FieldValues['Contractor'];
    end;
  end;

//  //determine if inserting or editing job costing record
//  with dmJobDataEntry.qrySearch do begin
//    Close;
//    SQL.Clear;
//    SQL.Add('SELECT * FROM JobCosting WHERE ExternalID = ''' + sJobID + ''' ');
//    Open;
//    if RecordCount > 0 then begin
//      sAction := 'EDIT';
//      sCostID := FieldValues['ID'];
//    end
//    else begin
//      sAction := 'INSERT';
//      sCostID := '0';
//    end;
//  end;

  if edSalesInitial.Text <> 'PD' then sCaller := 'Custom' else sCaller := 'Production';
  

  try
    if frmErrorsList = nil then
      Application.CreateForm(TfrmErrorsList, frmErrorsList);

      with frmErrorsList do begin
        sJobOwner   := self.sJobOwner;
        sContractor := self.sContractor;
        sCaller     := self.sCaller;
        ShowModal;
      end;
  finally
  end;
    FreeAndNil(frmErrorsList);
end;

//*****************************************************************************
// addon
//*****************************************************************************
procedure TfrmJobDataEntry.btnAddOnClick(Sender: TObject);
var
  sJobID,sPart,sNextPart: String;
begin
  inherited;
  AppLog.Msg := 'ENTER TfrmJobDataEntry.btnAddOnClick';
  if edJobnum.Text = '' then begin
    MessageDlg('You must enter a job number to '+#13+#10+
               '      perform an add-on.', mtInformation, [mbOK], 0);
    Exit;
  end;
  bIsAddOn := True;
  Self.ShowStatusMsg('Creating an Add-on Job...');
  //Find Next Part Number
  with dmJobDataEntry.qrySearch do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT TOP(1) ID, Part FROM PcJobData WHERE JobNum = ''' + edJobNum.Text + ''' AND (Sales_Class = ''Add'') AND (Sales_Class <> ''CC'') ORDER BY ID DESC');  //initial job must be created first
    Open;
    if not EOF then
    begin //found existing addons for job
      dmJobDataEntry.dsSearch.DataSet.Last;
      sNextPart   := dmJobDataEntry.dsSearch.DataSet.FieldValues['Part'];
      sNextPart   := LeftStr(sNextPart,4);
      sNextPart   := IntToStr(StrToInt(sNextPart) + 1);
//          sNextPart   := IntToStr(dmJobDataEntry.dsSearch.DataSet.FieldByName('Part').AsInteger + 1);
    end
    else
    begin //no existing addons found for job
      sNextPart   := '1';
    end;
  end;

  lbNewPart.Text := sNextPart;
  lbNewPart.Visible := True;
  lbNewPart.Enabled := False;
  cbPartNumber.Visible := False;

  with dmJobDataEntry.qryDataEntry do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM PCJobData WHERE JobNum = ' + edJobNum.Text + ' AND Part = ''' + cbPartNumber.Text + '''');
    Open;
    if not Eof then
    begin //should never be EOF
      // do pcjobdata data
      sJobID := FieldValues['ID'];
//      sPart  := sNextPart;
      dmJobDataEntry.qryPCJobData.Insert;  // add new record for add on
      dmJobDataEntry.qryPCJobData.FieldValues['Jobnum'] := edJobnum.Text;
      dmJobDataEntry.qryPCJobData.FieldValues['Part']   := sNextPart;
      dmJobDataEntry.qryPCJobData.FieldValues['Sales_Class'] := 'Add';
      cbContractor.Databinding.Field.Value    := FieldByName('Contractor').AsString;
//      dmJobDataEntry.qryPCJobData.FieldValues['ContractorID'] := sContractorID;
      dmJobDataEntry.qryPCJobData.FieldValues['ContractorID'] := FieldByName('ContractorID').AsString;
      sContractorID := FieldByName('ContractorID').AsString;
      edJobName.Databinding.Field.Value       := FieldByName('Job_Name').AsString;
      cbJobLocation.Databinding.Field.Value   := FieldByName('Job_Location').AsString;
      //PDFields
      dmJobDataEntry.qrypcJobData.FieldValues['Lot_Num'] := (FieldValues['Lot_Num']);
      dmJobDataEntry.qrypcJobData.FieldValues['pd_Release'] := (FieldValues['pd_Release']);
      dmJobDataEntry.qrypcJobData.FieldValues['pd_Plan'] := (FieldValues['pd_Plan']);
      dmJobDataEntry.qrypcJobData.FieldValues['pd_pctPM'] := (FieldValues['pd_pctPM']);
      dmJobDataEntry.qrypcJobData.FieldValues['pd_BuildSequence'] := (FieldValues['pd_BuildSequence']);
      dmJobDataEntry.qrypcJobData.FieldValues['AccountManagerID'] := FAccountManagerID;
      dmJobDataEntry.qrypcJobData.FieldValues['ProjectID'] := (FieldValues['ProjectID']);

//      edSalesInitial.DataBinding.Field.Value  := FieldValues['Sales_Initial'];
//      edSiteReadyDate.DataBinding.Field.Value := FieldValues['site_ready_date'];
      AppLog.Msg := '  Job inserted into pcjobdata (' + edJobnum.Text + '-' + sNextPart +')';
      // do customteamlog data
      Close;
      SQL.Clear;
      SQL.Add('Select * FROM customteamlog WHERE JobNum = ' + sJobID);
      Open;
      if not Eof then begin //should never be EOF
        dmjobDataEntry.qryCustomteamlog.Insert;
        dmJobDataEntry.qryCustomteamlog.FieldValues['JobNum'] := sJobID;
        cbProjectType.Databinding.Field.Value   := FieldValues['BidType'];
        edStreetNum.DataBinding.Field.Value     := FieldByName('street_num').AsString;
        edStreetName.DataBinding.field.Value    := FieldByName('street_name').AsString;
        edZip.DataBinding.field.Value           := FieldByName('Zip').AsString;
        edLead_Provider.DataBinding.Field.Value := FieldValues['Lead_Provider'];
        cbLeadType.DataBinding.Field.Value      := FieldValues['Lead_Type'];
        cbLeadCategory.DataBinding.Field.Value  := FieldValues['Lead_Category'];
        cbLeadSource.DataBinding.Field.Value    := FieldValues['Lead_Source'];
        edNumberOfUnits.DataBinding.Field.Value := FieldValues['Number_of_Units'];
//        edFollowupDate.DataBinding.Field.Value  := FieldValues['nextfollowupdate'];
        edLoginDate.Databinding.Field.Value     := Now;
        Applog.Msg := '  Job inserted into customteamlog.';
      end;
    end;
    Close;
  end;    // with

  ToolBar1.SetFocus;
  cbpartNumber.Text := sNextPart;

  if NOT bAdminMode then btnAdminModeClick(Self);  // go to data entry mode.
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
  edSalesInitial.Enabled := True;
  Self.ShowStatusMsg('New Add-on created...');
  AppLog.Msg := 'EXIT TfrmJobDataEntry.btnAddOnClick';
end;

//*****************************************************************************
// split job
//*****************************************************************************
procedure TfrmJobDataEntry.btnSelectProductsClick(Sender: TObject);
var
  frmSelectProductLineBids: TfrmSelectProductLineBids;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmSelectProductLineBids := TfrmSelectProductLineBids.Create(Self);
  try
    frmSelectProductLineBids.JobID := StrToIntDef(sJobID,0);
    frmSelectProductLineBids.UserID := gasBinder.UserID;
    frmSelectProductLineBids.RequiredMode := True;
    frmSelectProductLineBids.ShowAppliance := True;
    frmSelectProductLineBids.ShowCounterTop := True;
    frmSelectProductLineBids.ShowDesign := True;
    frmSelectProductLineBids.ShowFloor := True;
//    frmSelectProductLineBids.ShowTile := True;
//    frmSelectProductLineBids.ShowWood := True;
//    frmSelectProductLineBids.ShowCarpet := True;
    frmSelectProductLineBids.ShowWindow := True;
    frmSelectProductLineBids.ShowModal;
  finally
    frmSelectProductLineBids.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmJobDataEntry.btnServicesClick(Sender: TObject);
var
  iRecordID, iSplitJob : Integer; sDelivery, sInstall, sClass : String;
  dDelivery, dInstall : TDateTime;
begin
  inherited;
  if edFinalizedDate.Text = '' then
  begin
    MessageDlg('You must have a valid finalized job '+#13+#10+
               'record to order services.', mtInformation, [mbOK], 0);
    Exit;
  end;

  //find JobID
  with dmJobDataEntry.qryDataEntry2 do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM PCJobData WHERE JobNum = ' + edJobNum.Text + ' AND Part = ''' + cbPartNumber.Text + '''');
    Open;
    if not Eof then
    begin
      sJobID    := FieldValues['ID'];
      sJobNum   := FieldValues['JobNum'];
      sPart     := FieldValues['Part'];
      iSplitJob := VarNullToInt(FieldValues['SplitJob']);
      sClass    := FieldValues['Sales_Class'];
    end;
  end;

  //is this a split job? CONTRACT?
  if ((iSplitJob = -1) AND (sClass = 'Cont')) then //find original job with Part A
  with dmJobDataEntry.qrySearch do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM PCJOBDATA WHERE JobNum = ' + edJobNum.Text + ' and Part = ''A'' ');
    Open;
    if not Eof then
    begin //should never be EOF
      sJobID    := FieldValues['ID'];
      sJobNum   := FieldValues['JobNum'];
      sPart     := FieldValues['Part'];
    end;
  end;

  //is this a split job? ADDON?
  if ((iSplitJob = -1) AND (sClass = 'Add')) then //find original job with Part A
  with dmJobDataEntry.qrySearch do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM PCJOBDATA WHERE JobNum = ' + edJobNum.Text + ' and Part = ''1A'' ');
    Open;
    if not Eof then begin //should never be EOF
      sJobID    := FieldValues['ID'];
      sJobNum   := FieldValues['JobNum'];
      sPart     := FieldValues['Part'];
    end;
  end;

  //load the services form
  try
    if frmServices = nil then
      Application.CreateForm(TfrmServices, frmServices);

    if edCommittedDelivery.EditValue <> NULL then dDelivery := edCommittedDelivery.EditValue;
    if edPlannedInstall.EditValue <> NULL then  dInstall  := edPlannedInstall.EditValue;
    with frmServices do
    begin
      iRecordID   := 0;
      sJobID      := self.sJobID;
      sJobNum     := self.sJobNum;
      sPart       := self.sPart;
      sDelivery   := DateToStr(dDelivery + 14);
      sInstall    := DateToStr(dInstall + 14);
      ShowModal;
    end;
  finally
  end;
    FreeAndNil(frmServices);
end;

procedure TfrmJobDataEntry.btnSplitJobClick(Sender: TObject);
var
  sPart, sOrigID, sOrigPart: String;
  sFielda, sDateLog, sUserLog, sChangeFrom, sChangeCon, sWhy, sChangeTo, sWoNu: String;
  sStatusID, sBlank, sSql1, sJobNumFull2, sPart2, tempvar1, tempvar2, sTest : String;
begin
  inherited;
  Toolbar1.SetFocus;
  AppLog.Msg := 'ENTER TfrmJobDataEntry.btnSplitJobClick';
  if edJobnum.Text = '' then
  begin
    MessageDlg('You must enter a job number '+#13+#10+
               '      to split a job.', mtInformation, [mbOK], 0);
    Exit;
  end;

  if (MessageDlg('Are you sure you want to split this job?', mtConfirmation, [mbOK, mbCancel], 0) = mrCancel) then exit;

  bIsSplitJob := True;

  with dmJobDataEntry.qryDataEntry do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM PCJobData WHERE JobNum = ''' + edJobNum.Text
            + ''' AND Part = ''' + cbPartNumber.Text + '''');
    Open;
    if VarNullToString(FieldValues['Sales_Class']) = 'Add' then bIsAddOn := True;
    end;
  //SPLIT REGULAR JOB
  if NOT bIsAddOn then
  begin
    Self.ShowStatusMsg('Creating a Regular Split Job...');
    with dmJobDataEntry.qryDataEntry do
    begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT * FROM PCJobData WHERE JobNum = ''' + edJobNum.Text
             + ''' AND Part = ''' + cbPartNumber.Text + '''');
      Open;
      if not Eof then
      begin //should never be EOF
        dmJobDataEntry.qryPCJobData.Insert;  // add new record for add on
        sTempJobNum                           := FieldByName('ID').AsString;
        sPart                                 := GetNextPartNumber;
        dmJobDataEntry.qryPCJobData.FieldValues['Jobnum'] := edJobnum.Text;
        cbPartNumber.Text                     := sPart;
        dmJobDataEntry.qrypcJobData.FieldValues['Part'] := sPart;
        dmJobDataEntry.qryPCJobData.FieldValues['Sales_Class'] := 'Cont';
        cbContractor.Databinding.Field.Value    := dmJobDataEntry.qryDataEntry.FieldByName('Contractor').AsString;
        edJobName.Databinding.Field.Value       := FieldByName('Job_Name').AsString;
        cbJobLocation.Databinding.Field.Value   := FieldByName('Job_Location').AsString;
        edSalesInitial.DataBinding.Field.Value  := FieldValues['Sales_Initial'];
        edCustomerExpected.DataBinding.Field.Value := FieldValues['Customer_Expected_Delivery'];
        cbDepartment.DataBinding.Field.Value   := FieldValues['Department'];
        edSalesFieldMeasure.DataBinding.Field.Value   := FieldValues['Sales_Field_Measure'];
        edFinalFieldMeasure.DataBinding.Field.Value   := FieldValues['Final_Field_Measure'];
        edImplementSalesIssues.DataBinding.Field.Value   := FieldValues['Implement_Sales_Issues'];
        edFinalSalesDeposit.DataBinding.Field.Value := FieldValues['Deposit_Received'];
        edJobFolderLink.DataBinding.Field.Value := FieldValues['JobFolderLink'];
        edBuyer.DataBinding.Field.Value         := FieldValues['Buyer'];
        edOwner.DataBinding.Field.Value         := FieldValues['Owner'];
        edSalesDate.DataBinding.Field.Value     := FieldValues['Approved_Sales'];
        edCompSalesDate.DataBinding.Field.Value := FieldValues['Green_Folder_Completed'];
        cbInstall.DataBinding.Field.Value := FieldValues['Installed'];
        edPlannedInstall.DataBinding.Field.Value := FieldValues['Planned_Install_Date'];
        edDepositReceived.DataBinding.Field.Value := FieldValues['Deposit_Received'];
        edDesignDepositReceived.DataBinding.Field.Value := FieldValues['Design_Deposit_Received'];
        edDepositInvoiced.DataBinding.Field.Value := FieldValues['Deposit_Invoiced'];
        edPreLienSent.DataBinding.Field.Value := FieldValues['PreLien_Sent'];
        edPreBillSent.DataBinding.Field.Value := FieldValues['PreBill_Sent'];
        edSiteReadyDate.DataBinding.Field.Value := FieldValues['Site_Ready_Date'];
        edCommittedDelivery.DataBinding.Field.Value := FieldValues['Committed_Delivery_Date'];
        edMfgStartDate.DataBinding.Field.Value := FieldValues['Mfg_Start'];
        edPlannedInstall.DataBinding.Field.Value := FieldValues['Planned_Install_Date'];
        edServices.DataBinding.Field.Value := FieldByName('Services').AsString;
        dmJobDataEntry.qryPCJobData.FieldValues['Role_Contractor'] := sContractor;
        dmJobDataEntry.qryPCJobData.FieldValues['Role_Buyer'] := sBuyer;
        dmJobDataEntry.qryPCJobData.FieldValues['Role_Owner'] := sOwner;
        dmJobDataEntry.qryPCJobData.FieldValues['Role_Designer'] := sDesigner;
        dmJobDataEntry.qryPCJobData.FieldValues['Role_JobSuper'] := sJobSuper;
        edQualifier.DataBinding.Field.Value := FieldValues['Committed_Delivery_Qualifier'];
        memFinalizedSalesComments.DataBinding.Field.Value := FieldValues['Comments'];
        dmJobDataEntry.qrypcJobData.FieldValues['Lot_Num'] := (FieldValues['Lot_Num']);
        dmJobDataEntry.qrypcJobData.FieldValues['pd_Release'] := (FieldValues['pd_Release']);
        dmJobDataEntry.qrypcJobData.FieldValues['pd_Plan'] := (FieldValues['pd_Plan']);
        dmJobDataEntry.qrypcJobData.FieldValues['pd_pctPM'] := (FieldValues['pd_pctPM']);
        dmJobDataEntry.qrypcJobData.FieldValues['pd_BuildSequence'] := (FieldValues['pd_BuildSequence']);
        dmJobDataEntry.qrypcJobData.FieldValues['pd_PlannedFinalized'] := (FieldValues['pd_PlannedFinalized']);
        dmJobDataEntry.qrypcJobData.FieldValues['Scheduled_For_Measure'] := (FieldValues['Scheduled_For_Measure']);
        dmJobDataEntry.qrypcJobData.FieldValues['JobFolderLink'] := (FieldValues['JobFolderLink']);
        dmJobDataEntry.qrypcJobData.FieldValues['AccountManagerID'] := FAccountManagerID;
        dmJobDataEntry.qrypcJobData.FieldValues['Site_Issues_Sent'] := (FieldValues['Site_Issues_Sent']);
        dmJobDataEntry.qrypcJobData.FieldValues['ProjectID'] := FieldValues['ProjectID'];
        dmJobDataEntry.qrypcJobData.FieldValues['pd_POApproval'] := FieldValues['pd_POApproval'];

        // get customteamlog fields
        Close;
        SQL.Clear;
        SQL.Add('Select * FROM customteamlog WHERE JobNum = ''' + sTempJobNum + '''');
        Open;
        if not Eof then
        begin //should never be EOF
          dmJobDataEntry.qryCustomteamlog.Insert;  // add new record for add on
          dmJobDataEntry.qryCustomteamlog.FieldValues['JobNum'] := sTempJobNum;
          cbProjectType.Databinding.Field.Value   := FieldValues['BidType'];
          edStreetNum.DataBinding.Field.Value     := FieldByName('street_num').AsString;
          edStreetName.DataBinding.field.Value    := FieldByName('street_name').AsString;
          edZip.DataBinding.field.Value           := FieldByName('Zip').AsString;
          edLead_Provider.DataBinding.Field.Value := FieldValues['Lead_Provider'];
          cbLeadType.DataBinding.Field.Value      := FieldValues['Lead_Type'];
          cbLeadCategory.DataBinding.Field.Value  := FieldValues['Lead_Category'];
          cbLeadSource.DataBinding.Field.Value    := FieldValues['Lead_Source'];
          edNumberOfUnits.DataBinding.Field.Value := FieldValues['Number_of_Units'];
          edBidDate.DataBinding.Field.Value       := FieldValues['bidsubmitted'];
          edloginDate.Databinding.Field.Value     := Now;
        end;
      end;
      Close;
    end;    // with
    UpdateRecords;
  end
  else
  begin
    Self.ShowStatusMsg('Splitting Add-On...');
    with dmJobDataEntry.qryDataEntry do
    begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT * FROM PCJobData WHERE JobNum = ''' + edJobNum.Text
              + ''' AND Part = ''' + cbPartNumber.Text + '''');
      Open;
      sOrigID   := FieldValues['ID'];
      sOrigPart := FieldValues['Part'];
      if not Eof then
      begin //should never be EOF
        dmJobDataEntry.qryPCJobData.Insert;  // add new record for Part B
        sTempJobNum                           := FieldByName('ID').AsString;
        sPart                                 := cbPartNumber.Text + 'B';
        dmJobDataEntry.qryPCJobData.FieldValues['Jobnum'] := edJobnum.Text;
        cbPartNumber.Text                     := sPart;
        dmJobDataEntry.qrypcJobData.FieldValues['Part'] := sPart;
        dmJobDataEntry.qryPCJobData.FieldValues['Sales_Class'] := 'Add';
        dmJobDataEntry.qryPCJobData.FieldValues['SplitJob'] := 'True';
        cbContractor.Databinding.Field.Value    := dmJobDataEntry.qryDataEntry.FieldByName('Contractor').AsString;
        edJobName.Databinding.Field.Value       := FieldByName('Job_Name').AsString;
        cbJobLocation.Databinding.Field.Value   := FieldByName('Job_Location').AsString;
        edSalesInitial.DataBinding.Field.Value  := FieldValues['Sales_Initial'];
        edCustomerExpected.DataBinding.Field.Value := FieldValues['Customer_Expected_Delivery'];
        cbDepartment.DataBinding.Field.Value   := FieldValues['Department'];
        edSalesFieldMeasure.DataBinding.Field.Value   := FieldValues['Sales_Field_Measure'];
        edFinalFieldMeasure.DataBinding.Field.Value   := FieldValues['Final_Field_Measure'];
        edImplementSalesIssues.DataBinding.Field.Value   := FieldValues['Implement_Sales_Issues'];
        edFinalSalesDeposit.DataBinding.Field.Value := FieldValues['Deposit_Received'];
        edJobFolderLink.DataBinding.Field.Value := FieldValues['JobFolderLink'];
        edBuyer.DataBinding.Field.Value         := FieldValues['Buyer'];
        edOwner.DataBinding.Field.Value         := FieldValues['Owner'];
        edSalesDate.DataBinding.Field.Value     := FieldValues['Approved_Sales'];
        edCompSalesDate.DataBinding.Field.Value := FieldValues['Green_Folder_Completed'];
        cbInstall.DataBinding.Field.Value := FieldValues['Installed'];
        edPlannedInstall.DataBinding.Field.Value := FieldValues['Planned_Install_Date'];
        edDepositReceived.DataBinding.Field.Value := FieldValues['Deposit_Received'];
        edDesignDepositReceived.DataBinding.Field.Value := FieldValues['Design_Deposit_Received'];
        edDepositInvoiced.DataBinding.Field.Value := FieldValues['Deposit_Invoiced'];
        edPreLienSent.DataBinding.Field.Value := FieldValues['PreLien_Sent'];
        edPreBillSent.DataBinding.Field.Value := FieldValues['PreBill_Sent'];
        edSiteReadyDate.DataBinding.Field.Value := FieldValues['Site_Ready_Date'];
        edCommittedDelivery.DataBinding.Field.Value := FieldValues['Committed_Delivery_Date'];
        edMfgStartDate.DataBinding.Field.Value := FieldValues['Mfg_Start'];
        edPlannedInstall.DataBinding.Field.Value := FieldValues['Planned_Install_Date'];
        edQualifier.DataBinding.Field.Value := FieldValues['Committed_Delivery_Qualifier'];
        memFinalizedSalesComments.DataBinding.Field.Value := FieldValues['Comments'];
        edServices.DataBinding.Field.Value := FieldByName('Services').AsString;

      //Set contact Role fields to variables set in UpdateContacts procedure
        dmJobDataEntry.qryPCJobData.FieldValues['Role_Contractor'] := sContractor;
        dmJobDataEntry.qryPCJobData.FieldValues['Role_Buyer'] := sBuyer;
        dmJobDataEntry.qryPCJobData.FieldValues['Role_Owner'] := sOwner;
        dmJobDataEntry.qryPCJobData.FieldValues['Role_Designer'] := sDesigner;
        dmJobDataEntry.qryPCJobData.FieldValues['Role_JobSuper'] := sJobSuper;
        dmJobDataEntry.qrypcJobData.FieldValues['Lot_Num'] := (FieldValues['Lot_Num']);
        dmJobDataEntry.qrypcJobData.FieldValues['pd_Release'] := (FieldValues['pd_Release']);
        dmJobDataEntry.qrypcJobData.FieldValues['pd_Plan'] := (FieldValues['pd_Plan']);
        dmJobDataEntry.qrypcJobData.FieldValues['pd_pctPM'] := (FieldValues['pd_pctPM']);
        dmJobDataEntry.qrypcJobData.FieldValues['pd_BuildSequence'] := (FieldValues['pd_BuildSequence']);
        dmJobDataEntry.qrypcJobData.FieldValues['pd_PlannedFinalized'] := (FieldValues['pd_PlannedFinalized']);
        dmJobDataEntry.qrypcJobData.FieldValues['Scheduled_For_Measure'] := (FieldValues['Scheduled_For_Measure']);
        dmJobDataEntry.qrypcJobData.FieldValues['AccountManagerID'] := FAccountManagerID;
        dmJobDataEntry.qrypcJobData.FieldValues['Site_Issues_Sent'] := (FieldValues['Site_Issues_Sent']);
        dmJobDataEntry.qrypcJobData.FieldValues['ProjectID'] := FieldValues['ProjectID'];
        dmJobDataEntry.qrypcJobData.FieldValues['pd_POApproval'] := FieldValues['pd_POApproval'];
      // get customteamlog fields
        Close;
        SQL.Clear;
        SQL.Add('Select * FROM customteamlog WHERE JobNum = ''' + sTempJobNum + '''');
        Open;
        if not Eof then
        begin //should never be EOF
          dmJobDataEntry.qryCustomteamlog.Insert;  // add new record for add on
          dmJobDataEntry.qryCustomteamlog.FieldValues['JobNum'] := sTempJobNum;
          cbProjectType.Databinding.Field.Value   := FieldValues['BidType'];
          edStreetNum.DataBinding.Field.Value     := FieldByName('street_num').AsString;
          edStreetName.DataBinding.field.Value    := FieldByName('street_name').AsString;
          edZip.DataBinding.field.Value           := FieldByName('Zip').AsString;
          edLead_Provider.DataBinding.Field.Value := FieldValues['Lead_Provider'];
          cbLeadType.DataBinding.Field.Value      := FieldValues['Lead_Type'];
          cbLeadCategory.DataBinding.Field.Value  := FieldValues['Lead_Category'];
          cbLeadSource.DataBinding.Field.Value    := FieldValues['Lead_Source'];
          edNumberOfUnits.DataBinding.Field.Value := FieldValues['Number_of_Units'];
          edBidDate.DataBinding.Field.Value       := FieldValues['bidsubmitted'];
          edloginDate.Databinding.Field.Value     := Now;
        end;
      end;
      Close;
    end;    // with
    //UPDATE ADD-ON to PART A
    sPart := sOrigPart + 'A';
    with dmJobDataEntry.ADOCommand1 do
    begin
      CommandText := 'UPDATE PCJobData SET Part = '''+sPart+''', Sales_Class = ''Add'', SplitJob = ''True'' WHERE ID = '''+sOrigID+''' ';
      Execute;
    end;
  end;


  if NOT bAdminMode then btnAdminModeClick(Self);  // go to data entry mode.
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
  Self.ShowStatusMsg('New Add-on created...');
  AppLog.Msg := 'EXIT TfrmJobDataEntry.btnSplitJobClick';

  btnPost.Click;

  with dmJobDataEntry.qrySearch do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * FROM Changelog_Master WHERE JobID = '+sTempJobNum+' ORDER BY LogInDate DESC');
    Open;
    First;

    while not eof do
    begin
      with dmJobDataEntry.ADOCommand1 do
      begin
//        CommandText := 'INSERT INTO Changelog_Master (JobID, LogInDate, LoggedInBy, Contact, Comment, SiteReady, MfgStart, CommittedDelivery, PlannedInstall, Services) ' +
//        'Values ('''+dmJobDataEntry.qryPCJobData.FieldByName('ID').AsString+''','''+DateTimeToStr(dmJobDataEntry.qrySearch.FieldByName('LogInDate').AsDateTime)+''', '''+dmJobDataEntry.qrySearch.FieldByName('LoggedInBy').AsString+''', '''+dmJobDataEntry.qrySearch.FieldByName('Contact').AsString+''', '''+dmJobDataEntry.qrySearch.FieldByName('Comment').AsString+''', ' +
//        '  '''+dmJobDataEntry.qrySearch.FieldByName('SiteReady').AsString+''', '''+dmJobDataEntry.qrySearch.FieldByName('MfgStart').AsString+''', '''+dmJobDataEntry.qrySearch.FieldByName('CommittedDelivery').AsString+''',  ' +
//         '  '''+dmJobDataEntry.qrySearch.FieldByName('PlannedInstall').AsString+''',  '''+dmJobDataEntry.qrySearch.FieldByName('Services').AsString+''' )';
        CommandText :=
          'INSERT INTO Changelog_Master '+
          '	(JobID, '+
          '	 LogInDate, '+
          '	 LoggedInBy, '+
          '	 Contact, '+
          '	 Comment, '+
          '	 SiteReady, '+
          '	 MfgStart, '+
          '	 CommittedDelivery, '+
          '	 PlannedInstall, '+
          '	 Services, '+
          '	 NextFollowUp, '+
          '	 DeliveryStatus) '+
          'VALUES ( '+
            QuotedStr(dmJobDataEntry.qryPCJobData.FieldByName('ID').AsString) +', '+
            QuotedStr(DateTimeToStr(dmJobDataEntry.qrySearch.FieldByName('LogInDate').AsDateTime)) +', '+
            QuotedStr(dmJobDataEntry.qrySearch.FieldByName('LoggedInBy').AsString) +', '+
            QuotedStr(dmJobDataEntry.qrySearch.FieldByName('Contact').AsString) +', '+
            QuotedStr(dmJobDataEntry.qrySearch.FieldByName('Comment').AsString) +', '+
            QuotedStr(dmJobDataEntry.qrySearch.FieldByName('SiteReady').AsString) +', '+
            QuotedStr(dmJobDataEntry.qrySearch.FieldByName('MfgStart').AsString) +', '+
            QuotedStr(dmJobDataEntry.qrySearch.FieldByName('CommittedDelivery').AsString) +', '+
            QuotedStr(dmJobDataEntry.qrySearch.FieldByName('PlannedInstall').AsString) +', '+
            QuotedStr(dmJobDataEntry.qrySearch.FieldByName('Services').AsString) +', '+
            QuotedStr(DateTimeToStr(dmJobDataEntry.qrySearch.FieldByName('NextFollowUp').AsDateTime)) +', '+
            QuotedStr(dmJobDataEntry.qrySearch.FieldByName('DeliveryStatus').AsString) +')';
        Execute;
      end;
      Next;
    end;

    with dmJobDataEntry.ADOCommand1 do
    begin
      CommandText :=
        'UPDATE PCJobData SET Committed_Delivery_Qualifier = NF.DeliveryStatus '+
        'FROM PCJobData JD '+
        '  INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID '+
        '  INNER JOIN '+
        '  (SELECT ID, JobID, DeliveryStatus '+
        '   FROM dbo.ChangeLog_Master AS CLG '+
        '   WHERE (ID IN '+
        '    (SELECT MAX(ID) AS MaxID '+
        '     FROM dbo.ChangeLog_Master AS CL2 '+
        '     WHERE (CLG.JobID = JobID) '+
        '    GROUP BY JobID))) AS NF ON NF.JobID = JD.ID '+
        'WHERE JD.ID = '+ dmJobDataEntry.qryPCJobData.FieldByName('ID').AsString;
        Execute;
    end;
  end;
end;

procedure TfrmJobDataEntry.btnEmailClick(Sender: TObject);
begin
  inherited;
  SendEngineeringEmail;
end;

procedure TfrmJobDataEntry.btnEngineeringClick(Sender: TObject);
begin
  inherited;
  EngineeringTasks;
end;

procedure TfrmJobDataEntry.UpdateJobRole(const aRole: String;
  const aJobID: integer);
var
  SQL : String;
begin
  SQL :=
    'UPDATE PCJobData SET Role_'+StringReplace(aRole,' ','_',[rfReplaceAll])+' = NULL WHERE ID = '+IntToStr(aJobID);

  updJobRole.CommandText := SQL;
  updJobRole.Execute;
end;

procedure TfrmJobDataEntry.UpdateRecords;
var
  sSql1, sSql2: String;
begin
  //Find and update Task Tracking records with Part A
  sSql1 := ' UPDATE DesEngSchedule SET Part = ''A'' WHERE JobID = '''+sTempJobNum+''' ';
  dmJobDataEntry.ADOCommand1.CommandText := sSql1;
  dmJobDataEntry.ADOCommand1.Execute;

  //Find and update Custom App records with Part A
  sSql2 := ' UPDATE CustomApps SET Part = ''A'' WHERE pcJobID = '''+sTempJobNum+''' ';
  dmJobDataEntry.ADOCommand1.CommandText := sSql2;
  dmJobDataEntry.ADOCommand1.Execute;
end;

procedure TfrmJobDataEntry.UpdateTasks;
var
  PartsQtyID: integer;
  JobID: integer;
  LaborID: integer;
  PartID: integer;
  Department: String;
begin
  // for each PartsQty, get PartsTasks,
  cdsTasksQty.Close;
  datTasksQty.Parameters.ParamByName('JobID').Value := cdsPartsQty.FieldByName('JobID').AsInteger;
  cdsTasksQty.Open;

  cdsPartsQty.First;
  while not cdsPartsQty.eof do
  begin
    qryPartsTasks.Close;
    qryPartsTasks.Parameters.ParamByName('PartID').Value := cdsPartsQty.FieldByName('PartID').AsInteger;
    qryPartsTasks.Open;
    qryPartsTasks.First;
    while not qryPartsTasks.eof do
    begin
      PartsQtyID := cdsPartsQty.FieldByName('PartsQtyID').AsInteger;
      JobID := cdsPartsQty.FieldByName('JobID').AsInteger;
      LaborID := qryPartsTasks.FieldByName('LaborID').AsInteger;
      PartID := cdsPartsQty.FieldByName('PartID').AsInteger;
      Department := qryPartsTasks.FieldByName('Department').AsString;

      if cdsTasksQty.Locate('PartsQtyID;JobID;Task_ID',VarArrayOf([PartsQtyID,JobID,LaborID]),[]) then
      begin
        cdsTasksQty.Edit;
        cdsTasksQty.FieldByName('TotalQty').AsFloat := cdsPartsQty.FieldByName('TotalPartQty').AsFloat;
        cdsTasksQty.Post;
      end
      else
      begin
        cdsTasksQty.Insert;
        cdsTasksQty.FieldByName('JobID').AsInteger := JobID;
        cdsTasksQty.FieldByName('TotalQty').AsFloat := cdsPartsQty.FieldByName('TotalPartQty').AsFloat;
        cdsTasksQty.FieldByName('PartsQtyID').AsInteger := PartsQtyID;
        cdsTasksQty.FieldByName('PartID').AsInteger := PartID;
        cdsTasksQty.FieldByName('Task_ID').AsInteger := LaborID;
        cdsTasksQty.FieldByName('Department').AsString := Department;
        cdsTasksQty.Post;
      end;
      qryPartsTasks.Next;
    end;
    cdsPartsQty.Next;
  end;
  if cdsTasksQty.State in [dsEdit, dsInsert] then cdsTasksQty.Post;
  if cdsTasksQty.ChangeCount > 0 then cdsTasksQty.ApplyUpdates(0);
end;

procedure TfrmJobDataEntry.SelectLostJobStage;
begin
  AppLog.Msg := '  ENTER TfrmJobDataEntry.SelectLostJobStage';

  //determine where the job is lost.
  with dmJobDataEntry.qryLostJob do
  begin
    Close;
    SQL.Clear;

    // base query
    SQL.Add('SELECT bidsubmitted, Approved_Sales, Finalized_Sales, ' +
            'Closed_by_payment, loggedin, Closed_by_Finalized_sale, ' +
            'Lost_Prospect_Date, Lost_Bid_Date, Lost_Sales_Date, ' +
            'Lost_Finalized_Date FROM' +
            ' DataEntryView WHERE JobNum = ''' + edJobNum.Text + '''');
    // add part if present
    if cbPartNumber.Text <> '' then
      SQL.Add('AND Part = ''' + cbPartNumber.Text + '''');
    Open;
    // lost finalized sale
    if not FieldByName('Lost_Finalized_Date').IsNull then
    begin
      pnlLostJobs.Caption:= 'Lost Finalized Sale';
      edLostDate.DataBinding.DataField         := 'Lost_Finalized_Date';
      memLostJobComments.DataBinding.DataField := 'Lost_Job_Comments';
    end
    // lost sale
    else
    if not FieldByName('Lost_Sales_Date').IsNull then
    begin
      pnlLostJobs.Caption:= 'Lost Sale';
      edLostDate.DataBinding.DataField         := 'Lost_Sales_Date';
      memLostJobComments.DataBinding.DataField := 'Lost_Job_Comments';
    end
    // lost bid
    else
    if not FieldByName('Lost_Bid_Date').IsNull then
    begin
      pnlLostJobs.Caption:= 'Lost Bid';
      edLostDate.DataBinding.DataField         := 'Lost_Bid_Date';
      memLostJobComments.DataBinding.DataField := 'Lost_Job_Comments';
    end
    // lost prospect
    else
    if not FieldByName('Lost_Prospect_Date').IsNull then
    begin
      pnlLostJobs.Caption:= 'Lost Prospect';
      edLostDate.DataBinding.DataField         := 'Lost_Prospect_Date';
      memLostJobComments.DataBinding.DataField := 'Lost_Job_Comments';
    end
    // lost job
    else
    if (FieldByName('Closed_by_payment').Value <> NULL) and
     (DateOf(FieldByName('Closed_by_Finalized_sale').AsDateTime) <> StrToDate('1/1/1800')) then
    begin
      pnlLostJobs.Caption:= 'Lost Job';
      edLostDate.DataBinding.DataField         := '';
      memLostJobComments.DataBinding.DataField := '';
    end
    // lost finalized sale
    else
    if FieldByName('Finalized_Sales').Value <> NULL then
    begin
      pnlLostJobs.Caption:= 'Lost Finalized Sale';
      edLostDate.DataBinding.DataField         := 'Lost_Finalized_Date';
      memLostJobComments.DataBinding.DataField := 'Lost_Job_Comments';
    end
    // lost sale
    else
    if FieldByName('Approved_Sales').Value <> NULL then
    begin
      pnlLostJobs.Caption:= 'Lost Sale';
      edLostDate.DataBinding.DataField         := 'Lost_Sales_Date';
      memLostJobComments.DataBinding.DataField := 'Lost_Job_Comments';
    end
    // lost bid
    else
    if FieldByName('bidsubmitted').Value <> NULL then
    begin
      pnlLostJobs.Caption:= 'Lost Bid';
      edLostDate.DataBinding.DataField         := 'Lost_Bid_Date';
      memLostJobComments.DataBinding.DataField := 'Lost_Job_Comments';
    end
    // lost prospect
    else
    if FieldByName('loggedin').Value <> NULL then
    begin
      pnlLostJobs.Caption:= 'Lost Prospect';
      edLostDate.DataBinding.DataField         := 'Lost_Prospect_Date';
      memLostJobComments.DataBinding.DataField := 'Lost_Job_Comments';
    end;

    Close;
  end;    // with

  pnlLostJobs.Repaint;
  Application.ProcessMessages;

  AppLog.Msg := '  EXIT TfrmJobDataEntry.SelectLostJobStage';
end;

procedure TfrmJobDataEntry.SendEngineeringEmail;
var
  slBody, slAttachments: TStringList;
  sRecipients, sFileName, sSubject: String;
  sJobNumPart: String;
begin
  if Length(cbPartNumber.Text) = 0 then
    sJobNumPart := edJobnum.Text
  else
    sJobNumPart := edJobnum.Text+'-'+cbPartNumber.Text;

  sRecipients   := '';
  slBody        := TStringList.Create;
  slAttachments := TStringList.Create;
  sSubject      := 'Pre/Special Order Materials for Job#: '+sJobNumPart;

  sRecipients := 'AlanMcNeil@PrecisionCabinets.com;JakeCoughran@PrecisionCabinets.com';
//  sRecipients := 'SQLDEV03@precisioncabinets.com';

  with slBody do
  begin
    Add('This Job# '+sJobNumPart+' has Pre Order Materials <br>');
    Add('<br>');
    Add('====================================================================');
  end;

  spSendSQLEmail.Parameters.ParamByName('@USER').Value := gasBinder.UserID;
  spSendSQLEmail.Parameters.ParamByName('@SUBJECT').Value := sSubject;
  spSendSQLEmail.Parameters.ParamByName('@RECIPIENTS').Value := sRecipients;
  spSendSQLEmail.Parameters.ParamByName('@HTMLBODY').Value := slBody.Text;
  spSendSQLEmail.Parameters.ParamByName('@ATTACHMENT').Value := slAttachments.Text;
  try
    spSendSQLEmail.ExecProc;
    MessageDlg('Email Sent.', mtInformation, [mbOK], 0);
  except on E: Exception do
  end;

  FreeAndNil(slBody);
  FreeAndNil(slAttachments);
end;

procedure TfrmJobDataEntry.SendSQLEmail(sRecipients: String; slBody,
  slAttachments: TStringList; sSubject: String);
begin
  spSendSQLEmail.Parameters.ParamByName('@USER').Value := gasBinder.UserID;
  spSendSQLEmail.Parameters.ParamByName('@SUBJECT').Value := sSubject;
  spSendSQLEmail.Parameters.ParamByName('@RECIPIENTS').Value := sRecipients;
  spSendSQLEmail.Parameters.ParamByName('@HTMLBODY').Value := slBody.Text;
//  spSendSQLEmail.Parameters.ParamByName('@ATTACHMENT').Value := slAttachments.Text;
  spSendSQLEmail.ExecProc;
end;

procedure TfrmJobDataEntry.mitmAboutClick(Sender: TObject);
begin
  inherited;
end;

//*****************************************************************************
// on enter panel event
//*****************************************************************************
procedure TfrmJobDataEntry.OnEnterPanel(Sender: TObject);
begin
  inherited;
  AppLog.Msg := '  ENTER TfrmJobDataEntry.OnEnterPanel';
  TurnOffTabStops;
  TurnOnTabStops(Sender as TjvCaptionPanel);
  AppLog.Msg := '  EXIT TfrmJobDataEntry.OnEnterPanel';
end;

procedure TfrmJobDataEntry.OnExitEditObject(Sender: TObject);
begin
  qryProjects.Close;
  qryProjects.Parameters.ParamByName('ContractorID').Value := sContractorID;
  qryProjects.Open;
end;

//*****************************************************************************
// turn an individual jvCaptionPanels edit objects tab stop ON
//*****************************************************************************
procedure TfrmJobDataEntry.TurnOnTabStops(SentBox: TjvCaptionPanel);
var
  I: Integer;
begin
  AppLog.Msg := '  ENTER TurnOnTabStops(' + SentBox.Name + ')';
   // turn on tab stops for sent box
  if bAdminMode then begin//tabs won't be turned off in admin mode
    AppLog.Msg := '  ***ADMIN MODE*** Tabs stay on';
    exit;
  end;

  with SentBox do begin
    for I := 0 to SentBox.ControlCount - 1 do begin
      if (Controls[i] is TcxCustomTextEdit) then begin
        (Controls[i] as TcxCustomTextEdit).TabStop := True;
        AppLog.Msg := '    Tabs on for object: ' + (Controls[i] as TcxCustomTextEdit).Name;
      end;
    end;    // for
  end;    // with
  AppLog.Msg := '  EXIT TurnOnTabStops(' + SentBox.Name + ')';
end;

procedure TfrmJobDataEntry.tvJobContactsDblClick(Sender: TObject);
var
  iRecordID, FJobID : integer;
  sRole, sJobID, sContactID: String;
  frmJobContactList : TfrmJobContactList;
  SelectedContactID: integer;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  iRecordID := tvJobContacts.Controller.SelectedRecords[0].RecordIndex;
  sRole := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsRoleType.Index));
  sJobID := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsJobID.Index));
  sContactID := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsID.Index));

  FJobID := StrToIntDef(sJobID,0);

  frmJobContactList := TfrmJobContactList.Create(self);
  try
    frmJobContactList.JobID := FJobID;
    frmJobContactList.Role := sRole;
    frmJobContactList.UserID := gasBinder.UserID;
    frmJobContactList.SelectedContactID := StrToIntDef(sContactID,0);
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

procedure TfrmJobDataEntry.tvJobContactsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvJobContactsEmail then AAllow := True;

end;

procedure TfrmJobDataEntry.tvPartsQtyColumnHeaderClick(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmJobDataEntry.tvPartsQtyEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if (sender.Controller.FocusedRecordIndex = -1) then
    AAllow := True
  else
    if (sender.Controller.FocusedRecordIndex > -1) and ((AItem = tvPartsQtyTotalPartQty) OR (AItem = tvPartsQtyComments)) then
      AAllow := True
    else
      AAllow := False;
end;

procedure TfrmJobDataEntry.tvPartsQtyEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmJobDataEntry.tvPartsQtyKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if tvPartsQty.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

//*****************************************************************************
// turn ALL jvCaptionPanels edit objects tab stop OFF
//*****************************************************************************
procedure TfrmJobDataEntry.TurnOffTabStops;
var
  I,J: Integer;
begin
  AppLog.Msg := '  ENTER TurnOffTabStops';
  if bAdminMode then begin // don't turn off if in admin mode
    AppLog.Msg := '  ***ADMIN MODE*** tabs stay on';
    exit;
  end;

  for I := 0 to ComponentCount - 1 do begin
    if (Components[i] is TjvCaptionPanel) then
      for J := 0 to (Components[i] as TjvCaptionPanel).ControlCount - 1 do begin
        if ((Components[i] as TjvCaptionPanel).Controls[J] is TcxCustomTextEdit) then begin
          ((Components[i] as TjvCaptionPanel).Controls[J] as TcxCustomTextEdit).TabStop := False;
//          AppLog.Msg := '    Tabs off for object: ' + ((Components[i] as TjvCaptionPanel).Controls[J] as TcxCustomTextEdit).Name;
        end;
      end;    // for
  end;    // for
  AppLog.Msg := '  EXIT TurnOffTabStops';
end;

//*****************************************************************************
// part number enter
//*****************************************************************************
procedure TfrmJobDataEntry.cbPartNumberEnter(Sender: TObject);
begin
  inherited;
//  AppLog.Msg := 'ENTER TfrmJobDataEntry.cbPartNumberEnter';
//  LoadPartNumbers;  // load the part numbers
//  AppLog.Msg := 'EXIT TfrmJobDataEntry.cbPartNumberEnter';
end;


//*****************************************************************************
// part number exit
//*****************************************************************************
procedure TfrmJobDataEntry.cbPartNumberExit(Sender: TObject);
begin
  inherited;
  AppLog.Msg := 'ENTER TfrmJobDataEntry.cbPartNumberExit';

  if (bIsContractChange) then
  begin

  end
  // or a split job
  else
  if (bIsSplitJob) then
  begin

  end
  // or an addon
  else
  if (bIsAddOn) then
  begin

  end
  // otherwise its a regular job
  else
  if cbPartNumber.Text <> '' then
  begin
    LoadJobData(edJobnum.Text, cbPartNumber.Text); //edJobNumExit(self);
    LockForm;
    btnPost.Enabled := False;
    btnCancel.Enabled := False;
  end;
  TurnAuthenticatedButtonsOn;
  sDate := edFinalizedDate.Text;
  AppLog.Msg := 'EXIT TfrmJobDataEntry.cbPartNumberExit';
end;


//*****************************************************************************
// key press in part number box
//*****************************************************************************
procedure TfrmJobDataEntry.cbPartNumberKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then SendMessage(Self.Handle,WM_NEXTDLGCTL,0,0);
end;

procedure TfrmJobDataEntry.cbPartNumberKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if cbPartNumber.DroppedDown = False then edJobNumKeyPress(Sender,Key);
end;

procedure TfrmJobDataEntry.cbPartNumberPropertiesCloseUp(Sender: TObject);
begin
  inherited;
  if NOT VarIsNull(edLostDate.DataBinding.DataSource.DataSet.FieldValues['Lost_Sales_Date']) then
    btnLostJobClick(Self)
  else
    if bLostPanelVisible = True then btnLostJobClick(Self);
      //lock certain fields
  if edBidAmount.Text <> '' then edBidAmount.Enabled := False;
  if edBidFootage.Text <> '' then edBidFootage.Enabled := False;
  if edBidDate.Text <> '' then edBidDate.Enabled := False;

  if edSoldAmount.Text <> '' then edSoldAmount.Enabled := False;
  if edSoldFootage.Text <> '' then edSoldFootage.Enabled := False;
  if edSalesDate.Text <> '' then edSalesDate.Enabled := False;

  if edSalesInitial.Text <> '' then edSalesInitial.Enabled := False;
  edClosedByPaymentDate.Enabled := False;
  edClosedByPaymentUser.Enabled := False;
  edClosedByPayment.Enabled :=
    (dmJobDataEntry.qryPCJobData.Active and
      dmJobDataEntry.qryPCJobData.FieldByName('Closed_By_Payment').IsNull);
end;

procedure TfrmJobDataEntry.cbReturnTripPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  if cbReturnTrip.Checked = True then begin
    bReturnTrip       := True;
    btnPost.Enabled   := True;
    btnCancel.Enabled := True;
  end;
end;

procedure TfrmJobDataEntry.cbTrashPickUpPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  if cbTrashPickup.Checked then
  begin
    btnPost.Enabled   := True;
    btnCancel.Enabled := True;
  end;
end;

procedure TfrmJobDataEntry.cdsPartsQtyNewRecord(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('JobID').AsInteger := StrToIntDef(sJobID,-1);
end;

procedure TfrmJobDataEntry.cdsTasksQtyNewRecord(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('JobID').AsInteger := StrToIntDef(sJobID,-1);

end;

//*****************************************************************************
// load part numbers into edit list box
//*****************************************************************************
procedure TfrmJobDataEntry.LoadPartNumbers;
begin
//  AppLog.Msg := '  ENTER TfrmJobDataEntry.LoadPartNumbers';
  Screen.Cursor := crSQLWait;
  if edJobNum.Text = '' then exit;

  //Lookup and populate Part drop down.
  with cbPartNumber do
  begin
    Properties.Items.Clear;
    Clear;
  end;    // with

  // get all jobs w/this part.
  with dmJobDataEntry.qryDataEntry do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT Part FROM PCJobData WHERE JobNum = ''' + edJobNum.Text +
            ''' AND Part <> '''' AND Part IS NOT NULL ORDER BY CASE WHEN ISNUMERIC(LEFT(Part,1)) = 0 THEN '' ''+Part ELSE RIGHT(''000000'' + CAST(CAST(dbo.NumericOnly(Part) AS INT) AS VARCHAR(6)),6) END ');
    Open;
    First;
    while not Eof do
    begin
      cbPartNumber.Properties.Items.Add(Fields[0].AsString);
      Next;
    end;    // while
//    AppLog.Msg := '    Populated ' + IntToStr(cbPartNumber.Properties.Items.Count) + ' Parts for this job.';
  end;    // with
//  if cbPartNumber.Properties.Items.Count > 0 then cbPartNumber.ItemIndex := 0;

//  AppLog.Msg := '  EXIT TfrmJobDataEntry.LoadPartNumbers';
  Screen.Cursor := crDefault;
end;


//*****************************************************************************
// clear form
//*****************************************************************************
procedure TfrmJobDataEntry.Clear1Click(Sender: TObject);
var
  iRecordID, FJobID : integer;
  sJobID, sRole: String;
begin
  inherited;
  iRecordID := tvJobContacts.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsJobID.Index));
  sRole := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsRoleType.Index));
  FJobID := StrToIntDef(sJobID, 0);

  UpdateJobRole(sRole, FJobID);
  GetJobContacts(FJobID);
end;

procedure TfrmJobDataEntry.ClearForm;
begin
  AppLog.Msg := '  ENTER TfrmJobDataEntry.ClearForm';

  //clear all the fields
  with dmJobDataEntry do
  begin
   qryPCJobData.Close;
   qryCustomteamlog.Close;
   datApplianceJobs.Close;
  end;    // with

  qryJobContacts.Close;

  AppLog.Msg := '  EXIT TfrmJobDataEntry.ClearForm';
end;

procedure TfrmJobDataEntry.edBidDateEnter(Sender: TObject);
begin
  inherited;
    if edLostBidDate.Text <> '' then begin
      MessageDlg('This job has been marked as a Lost Bid and cannot be Bid.', mtError, [mbOK], 0);
      exit;
    end;
end;

procedure TfrmJobDataEntry.edBidDateExit(Sender: TObject);
begin
  inherited;
 if NOT bGodMode then begin
  if dmJobDataEntry.qryCustomteamlog.FieldValues['bidsubmitted'] < Today-7 then begin
    dmJobDataEntry.qryCustomteamlog.Edit;
    dmJobDataEntry.qryCustomteamlog.FieldByName('bidsubmitted').Clear;
    messagedlg('Please enter a Bid Date between today and 1 week ago.', mtError, [mbOK], 0);
  end;

  if dmJobDataEntry.qryCustomteamlog.FieldValues['bidsubmitted'] > Today then begin
    dmJobDataEntry.qryCustomteamlog.Edit;
    dmJobDataEntry.qryCustomteamlog.FieldByName('bidsubmitted').Clear;
    messagedlg('Please enter a Bid Date between today and 1 week ago.', mtError, [mbOK], 0);
  end;
 end;
end;

procedure TfrmJobDataEntry.edCommittedDeliveryClick(Sender: TObject);
begin
  inherited;
  // Job exists?
  with dmJobDataEntry.qrySearch do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM PCJobData WHERE JobNum = ''' + edJobNum.Text + '''');
    SQL.Add('AND Part = ''' + cbPartNumber.Text + '''');
    Open;
    sJobID := VarNulltoString(FieldValues['ID']);
  end;

  if (sJobID = '') or (dmJobDataEntry.qryPCJobData.State in [dsedit]) then
  begin
    messagedlg('Please save the job record before entering any key date fields.', mtError, [mbOK], 0);
    Toolbar1.SetFocus;
    exit;
  end;

  Screen.Cursor := crHourglass;
  if frmMasterChangeLog = nil then
      frmMasterChangeLog := TfrmMasterChangeLog.Create(Self);

  with frmMasterChangeLog do
  begin
    frmMasterChangeLog.sJobID := self.sJobID;
    frmMasterChangeLog.sReady := edSiteReadyDate.Text;
    frmMasterChangeLog.sStart := edMfgStartDate.Text;
    frmMasterChangeLog.sDelivery  := edCommittedDelivery.Text;
    frmMasterChangeLog.sInstall := edPlannedInstall.Text;
    frmMasterChangeLog.sServices := edServices.Text;
    ShowModal;
  end;
  FreeAndNil(frmMasterChangeLog);
  dmJobDataEntry.qryPCJobData.Close;
  dmJobDataEntry.qryPCJobData.Open;
  GetJobContacts(StrToIntDef(self.sJobID,0));
  Screen.Cursor := crDefault;
end;

procedure TfrmJobDataEntry.edCompSalesDateEnter(Sender: TObject);
begin
  inherited;
  if cbDepartment.Text = '' then
  begin
    messagedlg('Please assign the Department that sold the job.', mtError, [mbOK], 0);
    cbDepartment.SetFocus;
  end;
end;

procedure TfrmJobDataEntry.edConstructionTypePropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  sNewConstructionType := DisplayValue;
end;

procedure TfrmJobDataEntry.edCustExpectedEnter(Sender: TObject);
var
  frmCabExpectedDelvDate : TfrmCabExpectedDelvDate;
  ExpectedDate :TDateTime;
  Updated: boolean;
begin
  inherited;
  if dmJobDataEntry.qryPCJobData.State in [dsEdit, dsInsert] then
  begin
    MessageDlg('Please post the data before entering an '+#13+#10+'Expected Customer Delivery Date.', mtConfirmation, [mbOK], 0);
  end
  else
  begin
    frmCabExpectedDelvDate := TfrmCabExpectedDelvDate.Create(Self);
    try
      frmCabExpectedDelvDate.JobID := StrToInt(sJobID);
      frmCabExpectedDelvDate.UserID := gasBinder.UserID;
      frmCabExpectedDelvDate.ShowModal;
    finally
      ExpectedDate := frmCabExpectedDelvDate.ExpectedDate;
      Updated := frmCabExpectedDelvDate.Updated;
      frmCabExpectedDelvDate.Release;

      if Updated then
      begin
        if not(dmJobDataEntry.qryPCJobData.State in [dsEdit,dsInsert]) then
          dmJobDataEntry.qryPCJobData.Edit;
        dmJobDataEntry.qryPCJobData.FieldByName('Customer_Expected_Delivery').AsDateTime := ExpectedDate;

        frmJobDataEntry.btnPostClick(self);
      end;
    end;
  end;
  pnlBasicJobInfo.SetFocus;
end;

procedure TfrmJobDataEntry.edCustExpectedPropertiesGetDayState(Sender: TObject;
  ADate: TDateTime; AState: TCustomDrawState; AFont: TFont;
  var ABackgroundColor: TColor);
begin
  inherited;
  adodshighlightDates.DisableControls;
  if adodshighlightDates.Locate('CalendarDays',ADate,[]) then
  begin
    if adodshighlightDates.FieldByName('ColorThis').AsString = 'Red' then
     ABackgroundColor := clRed;
    if adodshighlightDates.FieldByName('ColorThis').AsString = 'Yellow' then
     ABackgroundColor := clYellow;
    if adodshighlightDates.FieldByName('ColorThis').AsString = 'Purple' then
     ABackgroundColor := clLime;
  end;
  adodshighlightDates.EnableControls;
end;

procedure TfrmJobDataEntry.edCustomerExpectedEnter(Sender: TObject);
var
  frmCabExpectedDelvDate : TfrmCabExpectedDelvDate;
  ExpectedDate :TDateTime;
  Updated: Boolean;
begin
  inherited;
  if dmJobDataEntry.qryPCJobData.State in [dsEdit, dsInsert] then
  begin
    MessageDlg('Please post the data before entering an '+#13+#10+'Expected Customer Delivery Date.', mtConfirmation, [mbOK], 0);
  end
  else
  begin
    frmCabExpectedDelvDate := TfrmCabExpectedDelvDate.Create(Self);
    try
      frmCabExpectedDelvDate.JobID := StrToInt(sJobID);
      frmCabExpectedDelvDate.UserID := gasBinder.UserID;
      frmCabExpectedDelvDate.ShowModal;
    finally
      ExpectedDate := frmCabExpectedDelvDate.ExpectedDate;
      Updated := frmCabExpectedDelvDate.Updated;
      frmCabExpectedDelvDate.Release;

      if Updated then
      begin
        if not(dmJobDataEntry.qryPCJobData.State in [dsEdit,dsInsert]) then
          dmJobDataEntry.qryPCJobData.Edit;
        dmJobDataEntry.qryPCJobData.FieldByName('Customer_Expected_Delivery').AsDateTime := ExpectedDate;

        frmJobDataEntry.btnPostClick(self);
      end;
    end;
  end;
  pnlNewSales.SetFocus;
end;

procedure TfrmJobDataEntry.edDateShippedPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmJobDataEntry.edFinalizedDateEnter(Sender: TObject);
begin
  inherited;
  if edLostBidDate.Text <> '' then
  begin
    MessageDlg('This job has been marked as a Lost Bid and cannot be Finalized.', mtError, [mbOK], 0);
    exit;
  end;
end;

procedure TfrmJobDataEntry.edFinalizedDateExit(Sender: TObject);
begin
  inherited;

  if dmJobDataEntry.qryPCJobData.FieldValues['Finalized_Sales'] < Today-7 then
  begin
    dmJobDataEntry.qryPCJobData.Edit;
    edFinalizedDate.Text := sDate;
    messagedlg('Please enter a Finalized Sales Date between today and 1 week ago.', mtError, [mbOK], 0);
  end;

  if dmJobDataEntry.qryPCJobData.FieldValues['Finalized_Sales'] > Today then
  begin
    dmJobDataEntry.qryPCJobData.Edit;
    edFinalizedDate.Text:= sDate;
    messagedlg('Please enter a Finalized Sales Date between today and 1 week ago.', mtError, [mbOK], 0);
  end;
end;

procedure TfrmJobDataEntry.edFinalizedDatePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmJobDataEntry.edFollowUpDatePropertiesInitPopup(Sender: TObject);
begin
  inherited;

  if frmFollowUpChangeLog = nil then
    frmFollowUpChangeLog := TfrmFollowUpChangeLog.Create(Self);

  with frmFollowUpChangeLog do
  begin
    frmFollowUpChangeLog.sPart   := cbPartNumber.Text;
    frmFollowUpChangeLog.sJobNum := edJobNum.Text;
    ShowModal;

//     if we have a new date...
    if frmFollowUpChangeLog.dtNewFollowupDate <> 0 then
    begin
      edFollowUpDate.DataBinding.DataSource.DataSet.Edit;
      edFollowUpDate.DataBinding.DataSource.DataSet.FieldValues['nextfollowupdate'] := frmFollowUpChangeLog.dtNewFollowupDate;
      frmJobDataEntry.btnPostClick(self);
    end;
  end;
  FreeAndNil(frmFollowUpChangeLog);
  pnlBasicJobInfo.SetFocus;
end;

procedure TfrmJobDataEntry.EditValueChanged(Sender: TObject);
begin
  inherited;
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
end;

//*****************************************************************************
// key press in jobnum edit box
//*****************************************************************************
procedure TfrmJobDataEntry.edJobNumKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then
    SendMessage(Self.Handle,WM_NEXTDLGCTL,0,0);
end;

procedure TfrmJobDataEntry.edJobNumKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  if Key = #13 then
  begin
    Perform(WM_NEXTDLGCTL, 0, 0);
    Key := #0;
  end;
end;

procedure TfrmJobDataEntry.edLogInDateEditing(Sender: TObject;
  var CanEdit: Boolean);
begin
  inherited;
  CanEdit := False;
end;

procedure TfrmJobDataEntry.edMfgStartDateEditing(Sender: TObject;
  var CanEdit: Boolean);
begin
  inherited;
  CanEdit := False;
end;

procedure TfrmJobDataEntry.edPlannedInstallEditing(Sender: TObject;
  var CanEdit: Boolean);
begin
  inherited;
  CanEdit := False;
end;

procedure TfrmJobDataEntry.edSalesDateEnter(Sender: TObject);
begin
  inherited;
  if edLostBidDate.Text <> '' then
  begin
    MessageDlg('This job has been marked as a Lost Bid and cannot be Sold.', mtError, [mbOK], 0);
    exit;
  end;

  if (edBidDate.Text = '') and (edSalesInitial.Text <> 'PD')  then
  begin
    MessageDlg('Please enter bid date.', mtWarning, [mbOK], 0);
  end;
end;

procedure TfrmJobDataEntry.edSalesDateExit(Sender: TObject);
begin
  inherited;

  if dmJobDataEntry.qryPCJobData.FieldValues['Approved_Sales'] < Today-7 then begin
  dmJobDataEntry.qryPCJobData.Edit;
  dmJobDataEntry.qryPCJobData.FieldByName('Approved_Sales').Clear;
  messagedlg('Please enter a Sales Date between today and 1 week ago.', mtError, [mbOK], 0);
  end;

  if dmJobDataEntry.qryPCJobData.FieldValues['Approved_Sales'] > Today then begin
  dmJobDataEntry.qryPCJobData.Edit;
  dmJobDataEntry.qryPCJobData.FieldByName('Approved_Sales').Clear;
  messagedlg('Please enter a Sales Date between today and 1 week ago.', mtError, [mbOK], 0);
  end;
end;

procedure TfrmJobDataEntry.edSalesInitialPropertiesChange(Sender: TObject);
begin
  inherited;
  btnSelectProducts.Enabled := edSalesInitial.Text = 'PD';
end;

procedure TfrmJobDataEntry.edSiteReadyDateEditing(Sender: TObject;
  var CanEdit: Boolean);
begin
  inherited;
  CanEdit := False; 
end;

procedure TfrmJobDataEntry.SalesRepClick(Sender: TObject);
begin
  AppLog.Msg := 'ENTER TfrmJobDataEntry.SalesRepClick(' + TComponent(Sender).Name + ')';
  GetNextJobNumber(TMenuItem(Sender).Caption);  /// retrieve slsreps next jobnumber
  AppLog.Msg := 'EXIT TfrmJobDataEntry.SalesRepClick(' + TComponent(Sender).Name + ')';
end;

procedure TfrmJobDataEntry.GetNextJobNumber(sSalesPerson: String);
var
  sSalesInitial: String;
begin
  AppLog.Msg := '  ENTER TfrmJobDataEntry.GetNextJobNumber('+sSalesPerson+')';
  sSalesPerson:= StringReplace(sSalesPerson, '&', '', [rfReplaceAll]);
  ClearForm;
  with dmJobDataEntry.qryDataEntry do begin
    Close;
    SQL.Clear;
    //SQL.Add('SELECT LastJob FROM SalesReps WHERE SalesRep = ''' + sSalesPerson + '''');
    SQL.Add('SELECT LastJob, SalesRep FROM SalesReps WHERE Name = ''' + sSalesPerson + '''');
    Open;
    edJobNum.Text:= IntToStr(FieldByName('LastJob').AsInteger + 1);
    sSalesInitial:= UpperCase(FieldByName('SalesRep').AsString);
    Close;
  end;    // with
  //edSalesInitial.Text:= sSalesPerson;
  with dmJobDataEntry.qryPCJobData do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM PcJobData WHERE JobNum = 0');
    Open;
    Insert; //edit;
    FieldValues['Sales_Initial'] := sSalesInitial;
  end;    // with
  AppLog.Msg := '    Next job number is ' + edJobnum.Text;
  cbPartNumber.SetFocus;
  AppLog.Msg := '  EXIT TfrmJobDataEntry.GetNextJobNumber('+sSalesPerson+')';
end;


//*****************************************************************************
// turn on authenticated buttons
//*****************************************************************************
procedure TfrmJobDataEntry.TurnAuthenticatedButtonsOn;
begin
  AppLog.Msg := '  ENTER TfrmJobDataEntry.TurnAuthenticatedButtonsOn';
  // if job function tool buttons are visible, enable them for use
//  if btnAddOn.Visible = True then btnAddOn.Enabled := True;
//  if btnSplitJob.Visible = True then btnSplitJob.Enabled := True;
//  if btnRepair.Visible = True then btnRepair.Enabled := True;
  if btnLostJob.Visible = True then btnLostJob.Enabled := True;
//  if GetComponentSUID('btnContractChange')[1] = '1' then btnContractChange.Enabled := True;
  AppLog.Msg := '  EXIT TfrmJobDataEntry.TurnAuthenticatedButtonsOn';
end;

//*****************************************************************************
// turn off authenticated buttons
//*****************************************************************************
procedure TfrmJobDataEntry.btnGodModeClick(Sender: TObject);
var i: integer;
begin
  inherited;
  AppLog.Msg := 'ENTER TfrmJobDataEntry.btnGodModeClick(Sender: TObject)';

  bGodMode := NOT bGodMode;

  if edJobNum.Text = '' then exit;

  if bGodMode then
  begin
    btnGodMode.Down := True;
    Self.Caption := 'Job Data Entry   *** GOD MODE ***';
    edJobnum.PopupMenu := popupJobNumber;
    // unlock all the work panels
    //UNLOCK FORM
    for I := 0 to ComponentCount - 1 do
    begin
    if (Components[i] is TjvCaptionPanel) then
    begin
      UnLockPanel(Components[i] as TjvCaptionPanel);
      (Components[i] as TjvCaptionPanel).Color  := clBtnFace;
      end;
    end;    // END UNLOCK
    UnlockForm;

    if bLostPanelVisible then
    begin
//      edLostDate.Properties.ReadOnly := False;
//      edLostDate.Enabled := True;
//      edLostDate.TabStop := True;
//      edLostDate.Style.StyleController := dmJobDataEntry.cxNormalEditStyle;
//      memLostJobComments.Enabled := True;
//      memLostJobComments.TabStop := True;
//      memLostJobComments.Style.StyleController := dmJobDataEntry.cxNormalEditStyle;
    end;
  end
  else
  begin
    btnGodMode.Down := False;
    Self.Caption := 'Job Data Entry';
    edJobnum.PopupMenu := nil;
    LockForm;
//    if bLostPanelVisible then
//      edLostDate.Style.StyleController   := dmJobDataEntry.cxLockedEditStyle;
//      edLostDate.Enabled := False;
//      edLostDate.TabStop := False;
//      memLostJobComments.Style.StyleController := dmJobDataEntry.cxLockedEditStyle;
//      memLostJobComments.Enabled := False;
//      memLostJobComments.TabStop := False;
  end;

  edLoginDate.Properties.ReadOnly := True;
  edLoginDate.Style.StyleController := dmJobDataEntry.cxLockedEditStyle;

  edClosedByPaymentDate.Enabled := False;
  edClosedByPaymentUser.Enabled := False;
  edClosedByPayment.Enabled :=
    (dmJobDataEntry.qryPCJobData.Active and
      dmJobDataEntry.qryPCJobData.FieldByName('Closed_By_Payment').IsNull);

  lbNewPart.Enabled := False;
  AppLog.Msg := 'EXIT TfrmJobDataEntry.btnAdminModeClick(Sender: TObject)';
end;

procedure TfrmJobDataEntry.btnNotifySalesRepClick(Sender: TObject);
var
  sRecipients: String;
  slBody: TStringList;
  sSubject, sGreenFolderComplete, sSalesRep, sSalesInitial: String;
  sCustomerExpected, sSiteReady, sCommittedDelivery, sPlannedInstall: String;
  sPaymentDue, sCustomerRep, sEmail: String;
begin
  if edCompSalesDate.Text = '' then
  begin
    MessageDlg('You must have a green folder complete date '+#13+#10+
               'before notifying the Sales Rep.', mtInformation, [mbOK], 0);
    Exit;
  end;

  screen.cursor := crSqlWait;

  if cbPartNumber.Text <> '' then
    sJobNumFull := edJobNum.Text + '-' + cbPartNumber.Text
  else
    sJobNumFull:= edJobNum.Text;

  //FIND PAYMENT DUE DATE
  with dmJobDataEntry.qrySearch do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT TOP (5) CalendarDays FROM Calendar WHERE (CalendarDays < '''+edCommittedDelivery.Text+''') AND (OfficeWorkdays LIKE ''Workday'') ORDER BY CalendarDays DESC ');
    Open;
    Last;
    sPaymentDue := FieldValues['CalendarDays'];

    sPlannedInstall       := edPlannedInstall.Text;
    sCommittedDelivery    := edCommittedDelivery.Text;
    sSiteReady            := edSiteReadyDate.Text;
    sCustomerExpected     := edCustomerExpected.Text;
    sGreenFolderComplete  := edCompSalesDate.Text;
    sSalesInitial         := edSalesInitial.Text;
    sRecipients := 'GreenFolderCompleteNotificationCustom@precisioncabinets.com;';
    slBody        := TSTringList.Create;
    sSubject      := 'Green Folder Complete Notification for Job # ' + sJobNumFull;

    // Find email address of Sales Rep & Design Eng
    with dmgasBinder.qrySearch do
    begin
      sql.Clear;
      sql.Add('Select * from Users where (UserInitials = '''+edSalesInitial.Text+''') ');
      Open;
      sSalesRep := VarToStr(FieldValues['FullName']);
      if edSalesInitial.Text = 'PD' then
      begin
        sSalesRep := 'The Production Dept.';
        sRecipients := sRecipients + 'GreenFolderCompleteNotificationProduction@precisioncabinets.com;';
      end;
    end;

    // body
    with slBody do
    begin
      Add('<br>');
      Add('Automated System Message: Precision Cabinets<br>');
      Add('<br>');
      Add('Job # ' + sJobNumFull + '     Job Name: ' + edJobName.Text + '     Job Location: ' + cbJobLocation.Text+'<br>');
      Add('<br>');
      Add('Your Committed Delivery Date is : ' + sCommittedDelivery+'<br>');

      if dmJobDataEntry.qryPCJobData.FieldValues['Installed'] = 'Y' then
        Add('Your Planned Install Date is : ' + sPlannedInstall+'<br>');

      Add('<br>');
      Add('Reminder: The remaining balance of $'+sCOD+' is due on ' + sPaymentDue+'<br>');
      Add('<br>');
      Add('I will be contacting you weekly to ensure we continue to have the latest information on your job<br>');
      Add('site progress. The earlier we know about changes to your schedule, the more flexibility we will<br>');
      Add('have to help you avoid costly delays.<br>');
      Add('<br>');
      Add('Between 7 and 10 days prior to delivery, our shipping department will contact you for site<br>');
      Add('specific information. We will coordinate delivery as well as installation dates.<br>');
      Add('<br>');
      Add('Please feel free to contact me or any of the following people for additional information.<br>');
      Add('<br>');
      Add('Please reference your Job number.<br>');
      Add('<br>');
      Add('Delivery and Installation:<br>');
      Add('Thomas Turner / Delivery Supervisor<br>');
      Add('Phone:  [925] 634-5552 ext.331<br>');
      Add('Mobile: [925] 250-4970<br>');
      Add('ThomasTurner@precisioncabinets.com<br>');
      Add('<br>');
      Add('Billing:<br>');
      Add('Brandie Smith / Accounts Receivable<br>');
      Add('Phone:  [925] 634-5552 ext.299<br>');
      Add('BrandieSmith@precisioncabinets.com<br>');
      Add('<br>');
      Add('Customer Service:<br>');

      if dmJobDataEntry.GetCustomerRepInfo(sSalesInitial, sCustomerRep, sEmail) then
      begin
        Add(sCustomerRep + ' / Customer Service Rep<br>');
        Add('Phone:  [925] 240-4500<br>');
        Add(sEmail + ' ');
      end;
    end;  // with Body
  end;

  //attachments  NONE
  SendSQLEmail(sRecipients, slBody, Nil, sSubject);  // send email(slRecipients, slBody, slAttachments, sSubject);  // send email
//  SendgbEmail(slRecipients, slBody, slAttachments, sSubject);  // send email(slRecipients, slBody, slAttachments, sSubject);  // send email

  MessageDlg('Notification emails have been sent.', mtError, [mbOK], 0);

  Screen.Cursor := crDefault;

  FreeAndNil(slBody);
//  FreeAndNil(slAttachments);
end;

procedure TfrmJobDataEntry.btnCSJobClick(Sender: TObject);
var
  sJobID,sNextPart: String;
begin
  inherited;
  toolbar1.setfocus;
  if edJobnum.Text = '' then begin
    MessageDlg('You must enter a job number to '+#13+#10+
               '      create an S job.', mtInformation, [mbOK], 0);
    Exit;
  end;
//  bIsAddOn := True;
  Self.ShowStatusMsg('Creating an Add-on Job...');
  //Find Next Part Number
  with dmJobDataEntry.qrySearch do begin
        Close;
        SQL.Clear;
        SQL.Add('SELECT TOP(1) ID, Part FROM PcJobData WHERE JobNum = ''' + edJobNum.Text + ''' AND (Sales_Class = ''CS'') ORDER BY ID DESC');  //initial job must be created first
        Open;
          if not EOF then begin //found existing addons for job
          sNextPart   := 'S2';
          end
          else begin //no existing addons found for job
          sNextPart   := 'S';
          end;
        end;

  with dmJobDataEntry.qryDataEntry do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM PCJobData WHERE JobNum = ' + edJobNum.Text + ' AND Part = ''' + cbPartNumber.Text + '''');
    Open;
    if not Eof then begin //should never be EOF
      // do pcjobdata data
      sJobID := FieldValues['ID'];
//      sPart  := sNextPart;
      dmJobDataEntry.qryPCJobData.Insert;  // add new record for add on
      dmJobDataEntry.qryPCJobData.FieldValues['Jobnum'] := edJobnum.Text;
      dmJobDataEntry.qryPCJobData.FieldValues['Part']   := sNextPart;
      dmJobDataEntry.qryPCJobData.FieldValues['Sales_Class'] := 'CS';
      dmJobDataEntry.qryPCJobData.FieldValues['AccountManagerID'] := FAccountManagerID;

      cbpartNumber.Text := sNextPart;

        cbContractor.EditValue    := FieldByName('Contractor').AsString;
        edJobName.EditValue      := FieldByName('Job_Name').AsString;
        cbJobLocation.EditValue  := FieldByName('Job_Location').AsString;
        edSalesInitial.EditValue  := FieldValues['Sales_Initial'];
        edSiteReadyDate.EditValue := FieldValues['site_ready_date'];

//      cbContractor.Databinding.Field.Value    := FieldByName('Contractor').AsString;
//      edJobName.Databinding.Field.Value       := FieldByName('Job_Name').AsString;
//      cbJobLocation.Databinding.Field.Value   := FieldByName('Job_Location').AsString;
//      edSalesInitial.DataBinding.Field.Value  := FieldValues['Sales_Initial'];
//      edSiteReadyDate.DataBinding.Field.Value := FieldValues['site_ready_date'];

      AppLog.Msg := '  Job inserted into pcjobdata (' + edJobnum.Text + '-' + sNextPart +')';
      // do customteamlog data
      Close;
      SQL.Clear;
      SQL.Add('Select * FROM customteamlog WHERE JobNum = ' + sJobID);
      Open;
      if not Eof then begin //should never be EOF
        dmjobDataEntry.qryCustomteamlog.Insert;
        dmJobDataEntry.qryCustomteamlog.FieldValues['JobNum'] := sJobID;
        cbProjectType.Databinding.Field.Value   := FieldValues['BidType'];
        edStreetNum.DataBinding.Field.Value     := FieldByName('street_num').AsString;
        edStreetName.DataBinding.field.Value    := FieldByName('street_name').AsString;
        edZip.DataBinding.field.Value           := FieldByName('Zip').AsString;
        edLead_Provider.DataBinding.Field.Value := FieldValues['Lead_Provider'];
        cbLeadType.DataBinding.Field.Value      := FieldValues['Lead_Type'];
        cbLeadCategory.DataBinding.Field.Value  := FieldValues['Lead_Category'];
        cbLeadSource.DataBinding.Field.Value    := FieldValues['Lead_Source'];
        edNumberOfUnits.DataBinding.Field.Value := FieldValues['Number_of_Units'];
//        edFollowupDate.DataBinding.Field.Value  := FieldValues['nextfollowupdate'];
        edLoginDate.Databinding.Field.Value     := Now;
        Applog.Msg := '  Job inserted into customteamlog.';
      end;
    end;
    Close;
  end;    // with

  if NOT bAdminMode then
    btnAdminModeClick(Self);  // go to data entry mode.
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
  edSalesInitial.Enabled := True;
  Self.ShowStatusMsg('New Add-on created...');
  AppLog.Msg := 'EXIT TfrmJobDataEntry.btnAddOnClick';
  edCustExpected.SetFocus;
end;

procedure TfrmJobDataEntry.TurnAuthenticatedButtonsOff;
begin
  AppLog.Msg := '  ENTER TfrmJobDataEntry.TurnAuthenticatedButtonsOff';
  // if job function tool buttons are visible, disable them until they can be
  // legitamently used.
//  if btnAddOn.Visible = True then
//    btnAddOn.Enabled := False;
//  if btnSplitJob.Visible = True then
//    btnSplitJob.Enabled := False;
//  if btnRepair.Visible = True then
//    btnRepair.Enabled := False;
  if btnLostJob.Visible = True then
    btnLostJob.Enabled := False;
//  if btnContractChange.Visible = True then
//    btnContractChange.Enabled := False;
  AppLog.Msg := '  EXIT TfrmJobDataEntry.TurnAuthenticatedButtonsOff';
end;



//*****************************************************************************
// Set focus to panels edit object
//*****************************************************************************
procedure TfrmJobDataEntry.BringFocusToActivePanel(SentBox: TjvCaptionPanel);
var
  I: Integer;
  iLowestTab, iLowestIndex: Integer;
begin
  AppLog.Msg := '  ENTER TfrmJobDataEntry.BringFocusToActiveGroup(' + SentBox.Name +')';
   //Open up individual group box
  iLowestTab := 1000000;

  with SentBox do begin
    for I := 0 to SentBox.ControlCount - 1 do
    begin
      if (Controls[i] is TcxCustomTextEdit) then
      begin
        //(Controls[i] as TcxCustomTextEdit).Properties.ReadOnly:= False;
        if (Controls[i] as TcxCustomTextEdit).TabStop = True then
          if (Controls[i] as TcxCustomTextEdit).TabOrder < iLowestTab then
          begin
            iLowestTab   := (Controls[i] as TcxCustomTextEdit).TabOrder;
            iLowestIndex := i;
          end;
      end;
    end;    // for
    (SentBox.Controls[iLowestIndex] as TcxCustomTextEdit).SetFocus;
    AppLog.Msg := '    Focus set to: ' + (SentBox.Controls[iLowestIndex] as TcxCustomTextEdit).Name;
  end;    // with
  AppLog.Msg := '  EXIT TfrmJobDataEntry.BringFocusToActiveGroup(' + SentBox.Name +')';
end;


//*****************************************************************************
// Open up form
//*****************************************************************************
procedure TfrmJobDataEntry.UnLockForm;
var
  sAllowDep : String;
begin

  with dmJobDataEntry.qrySearchUsers do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT AllowDepositField FROM Users WHERE UserID = '''+gasBinder.UserID+''' ');
    Open;
    sAllowDep := VarNullToString(FieldValues['AllowDepositField']);
    if sAllowDep = 'True' then edDepositReceived.Enabled := True else edDepositReceived.Enabled := False;
  end;

  // turn autoedit on
  with dmJobDataEntry do
  begin
    dsPCJobData.AutoEdit     := True;
    dsCustomTeamLog.AutoEdit := True
  end;
  AppLog.Msg := '  EXIT TfrmJobDataEntry.UnLockForm';
end;


//*****************************************************************************
// lock down entire form
// if it is a new record all panels are locked except basic job info
// if it is a existing record,
//*****************************************************************************
procedure TfrmJobDataEntry.LockForm;
var
  I: Integer;
//  I, iLowestTab, iNumPanelsOpen: Integer;
//  pnl2Open: TjvCaptionPanel;
  sAllowDep : String;
begin
  AppLog.Msg := '  ENTER TfrmJobDataEntry.LockForm';

  // dont lock if in admin mode
  if bAdminMode then exit;
  if bEditMode then exit;
  if bGodMode then exit;

//  iNumPanelsOpen := 0;
  //Locks down all panels except next editable one.
//  if bIsNewRecord then begin
//    AppLog.Msg := '    It''s a new record.';
    for I := 0 to ComponentCount - 1 do
    begin   // Iterate
      if (Components[i] is TjvCaptionPanel) then
      begin
        // if its a control panel...
        if TjvCaptionPanel(Components[i]).Tag = ldControl{1} then
        begin // .tag = 1
          if TjvCaptionPanel(Components[i]).Name = 'pnlBasicJobInfo' then
          begin
            {Un}LockPanel(Components[i] as TjvCaptionPanel);
            TjvCaptionPanel(Components[i]).Color  := clBtnFace; //clMoneyGreen;
            AppLog.Msg := '    Locking CONTROL panel ' + Components[i].Name;
          end
          else
          begin
            LockPanel(Components[i] as TjvCaptionPanel);
            TjvCaptionPanel(Components[i]).Color  := clBtnFace;
            AppLog.Msg := '    Locking panel ' + Components[i].Name;
          end;
        end
        else
        begin
          LockPanel(Components[i] as TjvCaptionPanel);
          TjvCaptionPanel(Components[i]).Color  := clBtnFace;
          AppLog.Msg := '    Locking Panel ' + Components[i].Name;
        end;
      end;
    end;    // for

    edJobNum.Style.StyleController     := dmJobDataEntry.cxNormalEditStyle;
    cbPartNumber.Style.StyleController := dmJobDataEntry.cxNormalEditStyle;

  with dmJobDataEntry.qrySearchUsers do begin
    Close;
    sql.Clear;
    sql.Add('SELECT AllowDepositField FROM Users WHERE UserID = '''+gasBinder.UserID+''' ');
    Open;
    sAllowDep := VarNullToString(FieldValues['AllowDepositField']);
    if sAllowDep = 'True' then edDepositReceived.Enabled := True else edDepositReceived.Enabled := False;
  end;

  edCloseDate.Enabled := False;
  if edCloseDate.Text <> '' then begin
    edSalesDate.Enabled := False;
  end;

  AppLog.Msg := '  EXIT TfrmJobDataEntry.LockForm';
end;



//*****************************************************************************
// lock down an individual panel
//*****************************************************************************
procedure TfrmJobDataEntry.LockPanel(pnl2Lock: TjvCaptionPanel);
var
  i: integer;
begin
  AppLog.Msg := '  ENTER TfrmJobDataEntry.LockPanel: ' + pnl2Lock.Name;
  with pnl2Lock do begin
    for I := 0 to pnl2Lock.ControlCount - 1 do begin
      if (Controls[i] is TcxCustomTextEdit) then begin
        if (Controls[i] as TcxCustomTextEdit).Tag <> ldEnabledWithTabStop{ldEnabledNoTabStop}{-1} then begin
          (Controls[i] as TcxCustomTextEdit).Enabled := False;
          AppLog.Msg := '    Locking ' + (Controls[i] as TcxCustomTextEdit).Name + ' as NOT enabled with tabstop';
        end
      end;
    end;  // for
    Tag    := ldControl {1}; // panel tag is control tag.
    Locked := True;
    Color  := clBtnFace;
    AppLog.Msg := '      Setting ' + pnl2Lock.Name + ' tag as ldControl';
  end; // with
  AppLog.Msg := '  EXIT TfrmJobDataEntry.LockPanel';
end;


//*****************************************************************************
// unlock an individual panel
//*****************************************************************************
procedure TfrmJobDataEntry.UnLockPanel(pnl2Unlock: TjvCaptionPanel);
var
  I: Integer;
begin
  AppLog.Msg := '    ENTER TfrmJobDataEntry.UnLockPanel('+pnl2UnLock.Name+')';
   //Open up individual group box
   // for each control in the panel
  for I := pnl2Unlock.ControlCount - 1 downto 0 do
  begin
  // if its an edit object
    if (pnl2Unlock.Controls[i] is TcxCustomTextEdit) then
    begin
      (pnl2Unlock.Controls[i] as TcxCustomTextEdit).Properties.ReadOnly := False;
      (pnl2Unlock.Controls[i] as TcxCustomTextEdit).Enabled := True;
      (pnl2Unlock.Controls[i] as TcxCustomTextEdit).TabStop := True;

      // show all as normal  1/22/10
      TcxCustomTextEdit(pnl2Unlock.Controls[i]).Style.StyleController := dmJobDataEntry.cxNormalEditStyle;
      AppLog.Msg := '      ' + pnl2Unlock.Controls[i].Name + ' Unlocked NORMAL style.';
    end;
  end;    // for
  Tag    := 0;
  pnl2Unlock.BringToFront;
  edCloseDate.Enabled := False;
end;

//*****************************************************************************
// See if a panels objects have any data entry in it
//*****************************************************************************
function TfrmJobDataEntry.StartedPanelsAreCompleted: Boolean;
var
  i: Integer;
begin
  //verify all boxes the user has begun have been finished.
  Result := True;

  for I := 0 to ComponentCount - 1 do begin
    if (Components[i] is TjvCaptionPanel) then
      // if panel is started
      if PanelIsStarted(TjvCaptionPanel(Components[i])) and (TjvCaptionPanel(Components[i]).Tag = 1{0}) then
        // and not finished then notify user.
        if not PanelIsFinished(TjvCaptionPanel(Components[i])) then begin
          MessageDlg('The ''' + TjvCaptionPanel(Components[i]).Caption +
                    ''' group has been started, but has not been finished.' +
                    '  Please finish this group before posting your data.',MtError, [mbOK], 0);
          Result := False;
          exit;
        end; // if not
  end;   // for

end;

//*****************************************************************************
// See if a panels objects have any data entry in it
//*****************************************************************************
function TfrmJobDataEntry.PanelIsStarted(SentBox: TjvCaptionPanel): Boolean;
var
  I: Integer;
begin
  AppLog.Msg := '    ENTER TfrmJobDataEntry.PanelIsStarted('+SentBox.Name+')';
  // is any data in specified panels objects?
  Result := False;
  with SentBox do begin
    for I := 0 to SentBox.ControlCount - 1 do begin
      if ((Controls[i] is TcxTextEdit) or (Controls[i] is TcxMaskEdit) or
          (Controls[i] is TcxDBComboBox) or (Controls[i] is TcxDBTextEdit) or
          (Controls[i] is TcxDBMaskEdit) or (Controls[i] is TcxDBDateEdit) or
          (Controls[i] is TcxDBCurrencyEdit)) then
        if VarToStr((Controls[i] as TcxCustomEdit).EditingValue) <> '' then begin
        //if (Controls[i] as TcxCustomEdit).EditValue <> Null then begin
          if (Controls[i] as TcxCustomEdit).Tag > ldNotChecked{-3} then begin
            Result := True;
            AppLog.Msg := '    ENTER TfrmJobDataEntry.PanelIsStarted('+SentBox.Name+')';
            exit;
          end;
        end;
    end;    // for
  end;    // with
  AppLog.Msg := '    ENTER TfrmJobDataEntry.PanelIsStarted('+SentBox.Name+')';
end;


//*****************************************************************************
// See if a panel is complete
//*****************************************************************************
function TfrmJobDataEntry.PanelIsFinished(SentBox: TjvCaptionPanel): Boolean;
var
  I: Integer;
begin
  AppLog.Msg := '    ENTER TfrmJobDataEntry.PanelIsFinished('+SentBox.Name+')';
  // is all data required for this group box here?
  Result := True;
  with SentBox do begin
    for I := 0 to SentBox.ControlCount - 1 do begin
      if (Controls[i] is TcxCustomEdit) then
        if VarToStr((Controls[i] as TcxCustomEdit).EditingValue) = '' then
        //if (Controls[i] as TcxCustomEdit).EditValue = Null then
          if not ItemCanBeBlank(Controls[i].Name) then begin
            Result := False;
            AppLog.Msg := '    EXIT TfrmJobDataEntry.PanelIsFinished('+SentBox.Name+'): FALSE';
            exit;
          end;
    end;    // for
  end;    // with
  AppLog.Msg := '    EXIT TfrmJobDataEntry.PanelIsFinished('+SentBox.Name+'): TRUE';
end;

//*****************************************************************************
// See if an edit object can be left blank
//*****************************************************************************
function TfrmJobDataEntry.ItemCanBeBlank(Name: String): Boolean;
begin
  AppLog.Msg := '      ENTER ItemCanBeBlank('+Name+')';
  Result:= False;
  if ListOfExemptComponents.IndexOf(Name) > -1 then begin
    AppLog.Msg := '      EXIT ItemCanBeBlank('+Name+'): TRUE';
    Result := True;
    Exit
  end;
  AppLog.Msg := '      EXIT ItemCanBeBlank('+Name+'): FALSE';
end;

//*****************************************************************************
// scroll lower data entry panel with scroll wheel
//*****************************************************************************
procedure TfrmJobDataEntry.FormMouseWheel(Sender: TObject; Shift: TShiftState;
  WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
begin
  with sbEditPanels.VertScrollBar do
  begin
    Position:= ScrollPos - (WheelDelta div 5);
  end;    // with
  Handled:= True;
end;


//function TfrmJobDataEntry.GetNextWONumber;
//begin
//  // get next workorder for user.
//  with dmJobDataEntry do
//  begin
//    qrySearch1.sql.Clear;
//    qrySearch1.sql.Add('Select * from NextWONumber where UserID = ''WO'' ');
//    qrySearch1.Open;
//    // get next wonum
//    if qrySearch1.RecordCount > 0 then
//    begin
//      sNextWoNum := qrySearch1.FieldByName('NextWONum').AsString;
//    end;
//  end;
//
//  // update users next wonum
//  with dmJobDataEntry do
//  begin
//    qrySearch1.Edit;
//    qrySearch1.FieldByName('NextWONum').AsInteger := StrToInt(sNextWonum) + 1;
//    qrySearch1.Post;
//  end;
//end;

procedure TfrmJobDataEntry.LoadServices;
begin
with dmJobDataEntry.qryJobServices do begin
    Close;
    sql.Clear;
    sql.add('SELECT *');
    sql.add('FROM JobServices WHERE JobID = ''' + sJobID + '''');
    Open;
  end;

  if cbWORegion.Text <> '' then cbWORegion.Enabled := False else cbWORegion.Enabled := True;
//  if cbFinalTouchUp.Checked = True then cbFinalTouchUp.Enabled := False else cbFinalTouchUp.Enabled := True;
//  if cbReturnTrip.Checked = True then cbReturnTrip.Enabled := False else cbReturnTrip.Enabled := True;
  if cbAppliancePanelMeasure.Checked = True then cbAppliancePanelMeasure.Enabled := False else cbAppliancePanelMeasure.Enabled := True;
  if cbAppliancePanelInstall.Checked = True then cbAppliancePanelInstall.Enabled := False else cbAppliancePanelInstall.Enabled := True;
//  cbKnobsPulls.Enabled := False;

  bFinalTouchUp           := False;
  bReturnTrip             := False;
  bAppliancePanelMeasure  := False;
  bAppliancePanelInstall  := False;
  bKnobsPulls             := False;

  btnEmail.Enabled := cbHasPreOrderMaterials.Checked;

end;
end.
