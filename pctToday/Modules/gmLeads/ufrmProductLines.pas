unit ufrmProductLines;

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
  dxmdaset, Datasnap.DBClient, Datasnap.Provider, SHellAPI, cxTimeEdit, cxPC,
  dxCore, cxDateUtils, System.Math, System.DateUtils,
  dxBarBuiltInMenu, dxSpellCheckerCore, dxSpellChecker, cxGridBandedTableView,
  cxGridDBBandedTableView, dxUIAClasses;

type
  TControlProc = reference to procedure(const AControl: TControl);

type
  TfrmProductLines = class(TForm)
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
    datAppliance: TADODataSet;
    dsAppliance: TDataSource;
    datPCJobDataCustomProcess: TADODataSet;
    dsPCJobDataCustomProcess: TDataSource;
    updCustomTeamLog: TADOCommand;
    qryReasonForNoApplianceBid: TADODataSet;
    dsReasonForNoApplianceBid: TDataSource;
    qryProductLineRole: TADODataSet;
    sbProcess: TScrollBox;
    pnlAllProducts: TPanel;
    pnl2Appliance: TJvCaptionPanel;
    pnl0AccountManager: TJvCaptionPanel;
    sbAppliance: TScrollBox;
    pnlAppQualifying: TJvCaptionPanel;
    pnlAppBid: TJvCaptionPanel;
    pnlAppFinal: TJvCaptionPanel;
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
    pnl3CounterTop: TJvCaptionPanel;
    sbCounterTop: TScrollBox;
    qryReasonForNoCounterTopBid: TADODataSet;
    dsReasonForNoCounterTopBid: TDataSource;
    pnlCttQualifying: TJvCaptionPanel;
    pnlCttBid: TJvCaptionPanel;
    pnlCttSold: TJvCaptionPanel;
    datCounterTop: TADODataSet;
    dsCounterTop: TDataSource;
    splContactsProductLines: TSplitter;
    cmdInsAppliance: TADOCommand;
    cmdInsCounterTop: TADOCommand;
    qrySalesReps: TADODataSet;
    dsSalesReps: TDataSource;
    pnlApplianceLeads: TPanel;
    Label2: TLabel;
    edtAppRequestBid: TcxDBImageComboBox;
    Label79: TLabel;
    edtNoAppBidReasonID: TcxDBLookupComboBox;
    Label80: TLabel;
    edtApplianceBidComment: TcxDBMemo;
    qryAppPOSummary: TADODataSet;
    dsAppPOSummary: TDataSource;
    qryPOInfo: TADODataSet;
    dsPOInfo: TDataSource;
    pnlTop: TPanel;
    pnlJobInfo: TPanel;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnSave: TToolButton;
    ToolButton3: TToolButton;
    ToolButton4: TToolButton;
    btnAdmin: TToolButton;
    ToolButton5: TToolButton;
    btnContractor: TToolButton;
    ToolButton6: TToolButton;
    btnArcitect: TToolButton;
    ToolButton8: TToolButton;
    btnDesigner: TToolButton;
    ToolButton7: TToolButton;
    btnCloseOut: TButton;
    btnViewPO: TButton;
    dsProductLineSummary: TDataSource;
    srProductLines: TcxStyleRepository;
    Label99: TLabel;
    edtCttRequestBid: TcxDBImageComboBox;
    Label98: TLabel;
    edtNoCttBidReasonID: TcxDBLookupComboBox;
    Label97: TLabel;
    edtCounterTopBidComment: TcxDBMemo;
    spViewProductLines: TADOStoredProc;
    pnl8DesignServices: TJvCaptionPanel;
    sbDesignServices: TScrollBox;
    edtAppFinalizedBy: TcxDBTextEdit;
    edtAppFinalizedDate: TcxDBDateEdit;
    edtAppFinalizedAmount: TcxDBCurrencyEdit;
    Label95: TcxLabel;
    Label96: TcxLabel;
    Label90: TcxLabel;
    pnlCounterTopDescription: TJvCaptionPanel;
    mCttDescription: TcxDBMemo;
    qryAppPriceSchedule: TADODataSet;
    dsAppPriceSchedule: TDataSource;
    qryCabLeadTime: TADODataSet;
    dsCabLeadTime: TDataSource;
    datDesign: TADODataSet;
    dsDesign: TDataSource;
    pnlDSFinal: TJvCaptionPanel;
    Labeld126: TLabel;
    Labeld127: TLabel;
    Labeld121: TLabel;
    edDSFinalizedBy: TcxDBTextEdit;
    edtDSFinalizedDate: TcxDBDateEdit;
    edtDSFinalizedAmount: TcxDBCurrencyEdit;
    pnlDSSold: TJvCaptionPanel;
    Labeld116: TLabel;
    Labeld117: TLabel;
    Labeld111: TLabel;
    edtDSSoldBy: TcxDBTextEdit;
    edtDSSoldDate: TcxDBDateEdit;
    edtDSSoldAmount: TcxDBCurrencyEdit;
    cxLabeld3: TcxLabel;
    edtDSSoldRevision: TcxDBCurrencyEdit;
    pnlDSQualifying: TJvCaptionPanel;
    Labeld99: TLabel;
    Labeld98: TLabel;
    Labeld97: TLabel;
    edtDSRequestBid: TcxDBImageComboBox;
    edtNoDSBidReasonID: TcxDBLookupComboBox;
    edtDesignBidComment: TcxDBMemo;
    pnlDSDescription: TJvCaptionPanel;
    edtDSDescription: TcxDBMemo;
    cmdInsDesign: TADOCommand;
    datWindow: TADODataSet;
    dsWindow: TDataSource;
    cmdInsWindow: TADOCommand;
    qryReasonForNoDesignBid: TADODataSet;
    dsReasonForNoDesignBid: TDataSource;
    qryReasonForNoWindowBid: TADODataSet;
    dsReasonForNoWindowBid: TDataSource;
    pnl9Window: TJvCaptionPanel;
    sbWindow: TScrollBox;
    pnlWCQualifying: TJvCaptionPanel;
    Labelw99: TLabel;
    Labelw98: TLabel;
    Labelw97: TLabel;
    edtWCRequestBid: TcxDBImageComboBox;
    edtNoWCBidReasonID: TcxDBLookupComboBox;
    edtWindowBidComment: TcxDBMemo;
    pnlWCBidProposal: TJvCaptionPanel;
    pnlWCSold: TJvCaptionPanel;
    pnlWCDescription: TJvCaptionPanel;
    mWCDescription: TcxDBMemo;
    pnl4Flooring: TJvCaptionPanel;
    sbFlooring: TScrollBox;
    datFloor: TADODataSet;
    dsFloor: TDataSource;
    cmdInsFloor: TADOCommand;
    qryFLPOSummary: TADODataSet;
    dsFLPOSummary: TDataSource;
    btnJobFolderLink: TButton;
    qryCanBid: TADODataSet;
    Label149: TLabel;
    edtWCLoggedInBy: TcxDBTextEdit;
    Label154: TLabel;
    edtWCLoggedInDate: TcxDBDateEdit;
    Label155: TLabel;
    edtDSLoggedInBy: TcxDBTextEdit;
    Label156: TLabel;
    edtDSLoggedInDate: TcxDBDateEdit;
    Label157: TLabel;
    edtSSLoggedInBy: TcxDBTextEdit;
    Label158: TLabel;
    edtSSLoggedInDate: TcxDBDateEdit;
    Label159: TLabel;
    edtAppLoggedInBy: TcxDBTextEdit;
    Label160: TLabel;
    edtAppLoggedInDate: TcxDBDateEdit;
    pnlFLDescription: TJvCaptionPanel;
    edtFLDescription: TcxDBMemo;
    pnlFlQualifying: TJvCaptionPanel;
    Labelt99: TLabel;
    Labelt98: TLabel;
    Labelt97: TLabel;
    edtFLRequestBid: TcxDBImageComboBox;
    edtNoFLBidReasonID: TcxDBLookupComboBox;
    edtFloorBidComment: TcxDBMemo;
    Label43: TLabel;
    edtFLLoggedInBy: TcxDBTextEdit;
    Label44: TLabel;
    edtFLLoggedInDate: TcxDBDateEdit;
    pnlFLBid: TJvCaptionPanel;
    datProductLineBids: TADODataSet;
    dsProductLineBids: TDataSource;
    pnlApplianceJobDescription: TJvCaptionPanel;
    mAppDescription: TcxDBMemo;
    qryApplianceProvider: TADODataSet;
    dsApplianceProvider: TDataSource;
    pnlDSAccountsReceivable: TJvCaptionPanel;
    Label84: TLabel;
    Label93: TLabel;
    Label114: TLabel;
    Label118: TLabel;
    Label119: TLabel;
    Label120: TLabel;
    edtDSDepositReceived: TcxDBDateEdit;
    edtDSDepositInvoiced: TcxDBDateEdit;
    edtDSPreBillSent: TcxDBDateEdit;
    edtDSFinalInvoice: TcxDBDateEdit;
    edtDSClosedByPayment: TcxDBDateEdit;
    edtDSClosedByPaymentDate: TcxDBDateEdit;
    edtDSClosedByPaymentUser: TcxDBTextEdit;
    pnlAppSold: TJvCaptionPanel;
    Label85: TcxLabel;
    edtAppSoldBy: TcxDBTextEdit;
    Label1: TcxLabel;
    edtAppSoldRevision: TcxDBCurrencyEdit;
    Label86: TcxLabel;
    edtAppSoldDate: TcxDBDateEdit;
    Label70: TcxLabel;
    edtAppSoldAmount: TcxDBCurrencyEdit;
    Label33: TLabel;
    edtAppRequestedBy: TcxDBTextEdit;
    Label26: TLabel;
    edtAppRequestedDate: TcxDBDateEdit;
    edtAppCompleteDate: TcxDBDateEdit;
    Label29: TLabel;
    edtAppCompleteBy: TcxDBTextEdit;
    Label34: TLabel;
    Label35: TLabel;
    edtAppBidSentBy: TcxDBTextEdit;
    Label30: TLabel;
    edtAppBidSentDate: TcxDBDateEdit;
    edtAppBidSentAmount: TcxDBCurrencyEdit;
    Label31: TLabel;
    edtAppPriceScheduleID: TcxDBLookupComboBox;
    Label32: TLabel;
    Label62: TLabel;
    edtCttRequestedBy: TcxDBTextEdit;
    Label63: TLabel;
    edtCttRequestedDate: TcxDBDateEdit;
    Label100: TLabel;
    edtCttCompleteBy: TcxDBTextEdit;
    Label101: TLabel;
    edtCttCompleteDate: TcxDBDateEdit;
    Label107: TLabel;
    edtCttBidSentBy: TcxDBTextEdit;
    Label102: TLabel;
    edtCttBidSentDate: TcxDBDateEdit;
    Label103: TLabel;
    edtCttBidSentAmount: TcxDBCurrencyEdit;
    Label116: TLabel;
    edtCttSoldBy: TcxDBTextEdit;
    Label117: TLabel;
    edtCttSoldDate: TcxDBDateEdit;
    cxLabel1: TcxLabel;
    edtCttSoldRevision: TcxDBCurrencyEdit;
    Label111: TLabel;
    edtCttSoldAmount: TcxDBCurrencyEdit;
    pnlCttFinal: TJvCaptionPanel;
    Label126: TLabel;
    edtCttFinalized_By: TcxDBTextEdit;
    Label127: TLabel;
    edtCttFinalizedDate: TcxDBDateEdit;
    Label121: TLabel;
    edtCttFinalizedAmount: TcxDBCurrencyEdit;
    Labelw105: TLabel;
    edtWCRequestedBy: TcxDBTextEdit;
    Labelw106: TLabel;
    edtWCCompleteBy: TcxDBTextEdit;
    Labelw107: TLabel;
    edtWCBidSendBy: TcxDBTextEdit;
    Labelw100: TLabel;
    edtWCRequestedDate: TcxDBDateEdit;
    Labelw101: TLabel;
    edtWCCompleteDate: TcxDBDateEdit;
    Labelw102: TLabel;
    edtWCBidSentDate: TcxDBDateEdit;
    Labelw103: TLabel;
    edtWCBidSentAmount: TcxDBCurrencyEdit;
    pnlWCFinal: TJvCaptionPanel;
    Labelw126: TLabel;
    edWCFinalizedBy: TcxDBTextEdit;
    Labelw127: TLabel;
    edtWCFinalizedDate: TcxDBDateEdit;
    Labelw121: TLabel;
    edtWCFinalizedAmount: TcxDBCurrencyEdit;
    Labelw116: TLabel;
    edtWCSoldBy: TcxDBTextEdit;
    Labelw117: TLabel;
    edtWCSoldDate: TcxDBDateEdit;
    Labelw111: TLabel;
    edtWCSoldAmount: TcxDBCurrencyEdit;
    qryMeetingCount: TADOQuery;
    btnMeetings: TButton;
    pnlDesignTopBidProposal: TJvCaptionPanel;
    Labeld105: TLabel;
    edtDSRequestedBy: TcxDBTextEdit;
    Labeld106: TLabel;
    edtDSCompleteBy: TcxDBTextEdit;
    Labeld107: TLabel;
    edtDSBidSendBy: TcxDBTextEdit;
    Labeld100: TLabel;
    edtDSRequestedDate: TcxDBDateEdit;
    Labeld101: TLabel;
    edtDSCompleteDate: TcxDBDateEdit;
    Labeld102: TLabel;
    edtDSBidSentDate: TcxDBDateEdit;
    Labeld103: TLabel;
    edtDSBidSentAmount: TcxDBCurrencyEdit;
    qryAllowProductLines: TADODataSet;
    edtAppSalesProbability: TcxDBComboBox;
    Label141: TLabel;
    qryCttPriceSchedule: TADODataSet;
    dsCttPriceSchedule: TDataSource;
    Label143: TLabel;
    edtCttSalesProbability: TcxDBComboBox;
    Label151: TLabel;
    edtCttPriceScheduleID: TcxDBLookupComboBox;
    qryCabPriceschedule: TADODataSet;
    dsCabPriceschedule: TDataSource;
    qryWCPriceschedule: TADODataSet;
    dsWCPriceschedule: TDataSource;
    Label163: TLabel;
    edtWCPriceScheduleID: TcxDBLookupComboBox;
    pnlBillingContact: TJvCaptionPanel;
    qryBillingContacts: TADODataSet;
    dsBillingContacts: TDataSource;
    grdBillContact: TcxGrid;
    tvBillContact: TcxGridDBTableView;
    tvBillContactID: TcxGridDBColumn;
    tvBillContactRoleType: TcxGridDBColumn;
    tvBillContactFirstName: TcxGridDBColumn;
    tvBillContactLastName: TcxGridDBColumn;
    tvBillContactPhone: TcxGridDBColumn;
    tvBillContactCell: TcxGridDBColumn;
    tvBillContactEmail: TcxGridDBColumn;
    tvBillContactName: TcxGridDBColumn;
    tvBillContactTitle: TcxGridDBColumn;
    lvBillContact: TcxGridLevel;
    pmClearBillContact: TPopupMenu;
    MenuItem1: TMenuItem;
    qryJobStatus: TADODataSet;
    dsJobStatus: TDataSource;
    updAddApplianceProvider: TADOCommand;
    qryApplianceDeliveries: TADODataSet;
    dsApplianceDeliveries: TDataSource;
    pnlDeliveryInfo: TJvCaptionPanel;
    Panel1: TPanel;
    btnAddDelivery: TButton;
    grdDelivery: TcxGrid;
    tvDelivery: TcxGridDBTableView;
    tvDeliveryID: TcxGridDBColumn;
    tvDeliveryAppID: TcxGridDBColumn;
    tvDeliveryPONUm: TcxGridDBColumn;
    tvDeliveryRequestDate: TcxGridDBColumn;
    tvDeliveryAvailableDate: TcxGridDBColumn;
    tvDeliveryCommittedSiteInspection: TcxGridDBColumn;
    tvDeliverySiteInspectionComplete: TcxGridDBColumn;
    tvDeliveryCommittedDeliveryDate: TcxGridDBColumn;
    tvDeliveryShipDate: TcxGridDBColumn;
    tvDeliveryInstallCompleteDate: TcxGridDBColumn;
    tvDeliveryComments: TcxGridDBColumn;
    lvDelivery: TcxGridLevel;
    datApplianceDelivery: TADODataSet;
    dsApplianceDelivery: TDataSource;
    btnJobLead: TButton;
    qryAppCurrentPriceSchedule: TADODataSet;
    qryAccountManagers: TADODataSet;
    dsAccountManagers: TDataSource;
    qryMethodOfContactJobs: TADODataSet;
    dsMethodOfContactJobs: TDataSource;
    qryReasonForNoFloorBid: TADODataSet;
    dsReasonForNoFloorBid: TDataSource;
    sbAccountManager: TScrollBox;
    pnlApplianceAM: TJvCaptionPanel;
    Label196: TLabel;
    mAMAppDescription: TcxDBMemo;
    pnlSolidSurfaceAM: TJvCaptionPanel;
    pnlFlooringAM: TJvCaptionPanel;
    pnlDesignServiceAM: TJvCaptionPanel;
    pnlWindowCoveringAM: TJvCaptionPanel;
    cbNoWCBidReasonID: TcxDBLookupComboBox;
    mAMSSDescription: TcxDBMemo;
    Label197: TLabel;
    mAMFLDescription: TcxDBMemo;
    Label198: TLabel;
    mAMDSDescription: TcxDBMemo;
    Label199: TLabel;
    mAMWCDescription: TcxDBMemo;
    Label200: TLabel;
    pnlAcctManagerGeneral: TJvCaptionPanel;
    mAccountManagerNotes: TcxDBMemo;
    pnlAMCabinets: TJvCaptionPanel;
    Label201: TLabel;
    mAMJobDescription: TcxDBMemo;
    pnlAMButtons: TPanel;
    btnBids: TButton;
    btnLeadComplete: TButton;
    Label202: TLabel;
    edtLeadComleteBy: TcxDBTextEdit;
    edtLeadCompleteDate: TcxDBDateEdit;
    qryContractorInfo: TADODataSet;
    qryRecipients: TADODataSet;
    qryContactInfo: TADODataSet;
    styAdmin: TcxStyle;
    Label204: TLabel;
    edtCabLeadLoginBy: TcxDBTextEdit;
    edtCabLeadLoginDate: TcxDBDateEdit;
    Label205: TLabel;
    edtCabAMLoggedInBy: TcxDBTextEdit;
    edtCabAMloggedin: TcxDBDateEdit;
    datTile: TADODataSet;
    dsTile: TDataSource;
    datWood: TADODataSet;
    dsWood: TDataSource;
    datCarpet: TADODataSet;
    dsCarpet: TDataSource;
    pnl5Tile: TJvCaptionPanel;
    sbTile: TScrollBox;
    pnlTLQualifying: TJvCaptionPanel;
    Label224: TLabel;
    Label225: TLabel;
    Label226: TLabel;
    Label227: TLabel;
    Label228: TLabel;
    edtRequestTileBid: TcxDBImageComboBox;
    NoTileBidReasonID: TcxDBLookupComboBox;
    edtTileBidComment: TcxDBMemo;
    edtLoggedInBy: TcxDBTextEdit;
    edtTLLoggedInDate: TcxDBDateEdit;
    pnlTLBid: TJvCaptionPanel;
    Label229: TLabel;
    Label230: TLabel;
    Label231: TLabel;
    Label232: TLabel;
    Label233: TLabel;
    Label234: TLabel;
    Label235: TLabel;
    edtTLRequestedBy: TcxDBTextEdit;
    edtTLRequestedDate: TcxDBDateEdit;
    edtTLCompleteBy: TcxDBTextEdit;
    edtTLCompleteDate: TcxDBDateEdit;
    edtTLBidSentBy: TcxDBTextEdit;
    edtTLBidSentDate: TcxDBDateEdit;
    edtTLBidSentAmount: TcxDBCurrencyEdit;
    pnlTLSold: TJvCaptionPanel;
    Label236: TLabel;
    Label237: TLabel;
    Label238: TLabel;
    edtTLSoldBy: TcxDBTextEdit;
    edtTLSoldDate: TcxDBDateEdit;
    edtTLSoldAmount: TcxDBCurrencyEdit;
    edtTLSoldRevision: TcxDBCurrencyEdit;
    cxLabel5: TcxLabel;
    pnlTLStage7: TJvCaptionPanel;
    pnlTLFinal: TJvCaptionPanel;
    Label249: TLabel;
    Label250: TLabel;
    Label251: TLabel;
    edtTLFinalizedBy: TcxDBTextEdit;
    edtTLFinalizedDate: TcxDBDateEdit;
    edtTLFinalizedAmount: TcxDBCurrencyEdit;
    JvCaptionPanel15: TJvCaptionPanel;
    mTLDescription: TcxDBMemo;
    pnl6Wood: TJvCaptionPanel;
    sbWood: TScrollBox;
    pnlWDQualifying: TJvCaptionPanel;
    Label260: TLabel;
    Label261: TLabel;
    Label262: TLabel;
    Label263: TLabel;
    Label264: TLabel;
    edtRequestWoodBid: TcxDBImageComboBox;
    edtNoWoodBidReasonID: TcxDBLookupComboBox;
    edtWoodBidComment: TcxDBMemo;
    edtWDLoggedInBy: TcxDBTextEdit;
    edtWDLoggedInDate: TcxDBDateEdit;
    pnlWDBid: TJvCaptionPanel;
    Label265: TLabel;
    Label266: TLabel;
    Label267: TLabel;
    Label268: TLabel;
    Label269: TLabel;
    Label270: TLabel;
    Label271: TLabel;
    edtWDRequestedBy: TcxDBTextEdit;
    edtWDRequestedDate: TcxDBDateEdit;
    edtWDCompleteBy: TcxDBTextEdit;
    edtWDCompleteDate: TcxDBDateEdit;
    edtWDBidSentBy: TcxDBTextEdit;
    edtWDBidSentDate: TcxDBDateEdit;
    edtWDBidSentAmount: TcxDBCurrencyEdit;
    pnlWDSold: TJvCaptionPanel;
    Label272: TLabel;
    Label273: TLabel;
    Label274: TLabel;
    edtWDSoldBy: TcxDBTextEdit;
    edtWDSoldDate: TcxDBDateEdit;
    edtWDSoldAmount: TcxDBCurrencyEdit;
    edtWDSoldRevision: TcxDBCurrencyEdit;
    cxLabel7: TcxLabel;
    pnlWDFinal: TJvCaptionPanel;
    Label285: TLabel;
    Label286: TLabel;
    Label287: TLabel;
    edtWDFinalizedBy: TcxDBTextEdit;
    edtWDFinalizedDate: TcxDBDateEdit;
    edtWDFinalizedAmount: TcxDBCurrencyEdit;
    JvCaptionPanel22: TJvCaptionPanel;
    mWDDescription: TcxDBMemo;
    pnl7Carpet: TJvCaptionPanel;
    sbCarpet: TScrollBox;
    pnlCPQualifying: TJvCaptionPanel;
    Label296: TLabel;
    Label297: TLabel;
    Label298: TLabel;
    Label299: TLabel;
    Label300: TLabel;
    edtRequestCarpetBid: TcxDBImageComboBox;
    edtNoCarpetBidReasonID: TcxDBLookupComboBox;
    edtCarpetBidComment: TcxDBMemo;
    edtCPLoggedInBy: TcxDBTextEdit;
    edtCPLoggedInDate: TcxDBDateEdit;
    pnlCPBid: TJvCaptionPanel;
    Label301: TLabel;
    Label302: TLabel;
    Label303: TLabel;
    Label304: TLabel;
    Label305: TLabel;
    Label306: TLabel;
    Label307: TLabel;
    edtCPRequestedBy: TcxDBTextEdit;
    edtCPRequestedDate: TcxDBDateEdit;
    edtCPCompleteBy: TcxDBTextEdit;
    edtCPCompleteDate: TcxDBDateEdit;
    edtCpBidSentBy: TcxDBTextEdit;
    edtCPBidSentDate: TcxDBDateEdit;
    edtCPBidSentAmount: TcxDBCurrencyEdit;
    pnlCPSold: TJvCaptionPanel;
    Label308: TLabel;
    Label309: TLabel;
    Label310: TLabel;
    edtCPSoldBy: TcxDBTextEdit;
    edtCPSoldDate: TcxDBDateEdit;
    edtCPSoldAmount: TcxDBCurrencyEdit;
    edtCPSoldRevision: TcxDBCurrencyEdit;
    cxLabel9: TcxLabel;
    pnlCPFinal: TJvCaptionPanel;
    Label321: TLabel;
    Label322: TLabel;
    Label323: TLabel;
    edtCPFinalizedBy: TcxDBTextEdit;
    edtCPFinalizedDate: TcxDBDateEdit;
    edtCPFinalizedAmount: TcxDBCurrencyEdit;
    JvCaptionPanel29: TJvCaptionPanel;
    mCPDescription: TcxDBMemo;
    qryTLPOSummary: TADODataSet;
    dsTLPOSummary: TDataSource;
    qryWDPOSummary: TADODataSet;
    dsWDPOSummary: TDataSource;
    qryCPPOSummary: TADODataSet;
    dsCPPOSummary: TDataSource;
    pnlTileAM: TJvCaptionPanel;
    Label332: TLabel;
    mAMTLDescription: TcxDBMemo;
    pnlWoodAM: TJvCaptionPanel;
    Label333: TLabel;
    mAMWDDescription: TcxDBMemo;
    pnlCarpetAM: TJvCaptionPanel;
    Label334: TLabel;
    mAMCPDescription: TcxDBMemo;
    cmdInsTile: TADOCommand;
    cmdInsWood: TADOCommand;
    cmdInsCarpet: TADOCommand;
    btnFlooring: TButton;
    qryReasonForNoTileBid: TADODataSet;
    dsReasonForNoTileBid: TDataSource;
    qryReasonForNoWoodBid: TADODataSet;
    dsReasonForNoWoodBid: TDataSource;
    qryReasonForNoCarpetBid: TADODataSet;
    dsReasonForNoCarpetBid: TDataSource;
    spTWC: TADOStoredProc;
    dsTWC: TDataSource;
    gbProductLines: TGroupBox;
    grdPLSummary: TcxGrid;
    tvPLSummary: TcxGridDBTableView;
    tvPLSummaryJobID: TcxGridDBColumn;
    tvPLSummaryProductLine: TcxGridDBColumn;
    tvPLSummarySortOrder: TcxGridDBColumn;
    tvPLSummaryProductSalesRep: TcxGridDBColumn;
    tvPLSummaryStageDate: TcxGridDBColumn;
    tvPLSummaryStage: TcxGridDBColumn;
    tvPLSummaryScheduledDeliveryDate: TcxGridDBColumn;
    tvTWC: TcxGridDBTableView;
    tvTWCUniqueID: TcxGridDBColumn;
    tvTWCJobID: TcxGridDBColumn;
    tvTWCJobNum: TcxGridDBColumn;
    tvTWCProductLine: TcxGridDBColumn;
    tvTWCSubProductLine: TcxGridDBColumn;
    tvTWCProductSalesRep: TcxGridDBColumn;
    tvTWCStageDate: TcxGridDBColumn;
    tvTWCSortOrder: TcxGridDBColumn;
    tvTWCStage: TcxGridDBColumn;
    tvTWCCommittedDeliveryDate: TcxGridDBColumn;
    lvPLSummary: TcxGridLevel;
    lvTWC: TcxGridLevel;
    Label339: TLabel;
    edtTLSquareFootage: TcxDBCurrencyEdit;
    Label340: TLabel;
    edtWDSquareFootage: TcxDBCurrencyEdit;
    Label341: TLabel;
    edtCPSquareFootage: TcxDBCurrencyEdit;
    Label344: TLabel;
    edtTLSoldSquareFoot: TcxDBCurrencyEdit;
    Label345: TLabel;
    edtTLFinalizedSquareFoot: TcxDBCurrencyEdit;
    Label346: TLabel;
    edtWDSoldSquareFoot: TcxDBCurrencyEdit;
    Label347: TLabel;
    edtWDFinalizedSquareFoot: TcxDBCurrencyEdit;
    Label348: TLabel;
    edtCPSoldSquareFoot: TcxDBCurrencyEdit;
    Label349: TLabel;
    edtCPFinalizedSquareFoot: TcxDBCurrencyEdit;
    Label350: TLabel;
    edtTLPriceScheduleID: TcxDBLookupComboBox;
    qryTLPriceSchedule: TADODataSet;
    dsTLPriceSchedule: TDataSource;
    qryWDPriceSchedule: TADODataSet;
    dsWDPriceSchedule: TDataSource;
    qryCPPriceSchedule: TADODataSet;
    dsCPPriceSchedule: TDataSource;
    Label351: TLabel;
    edtWDPriceScheduleID: TcxDBLookupComboBox;
    Label352: TLabel;
    edtCPPriceScheduleID: TcxDBLookupComboBox;
    qryCttCurrentPriceSchedule: TADODataSet;
    qryTLCurrentPriceSchedule: TADODataSet;
    qryWDCurrentPriceSchedule: TADODataSet;
    qryCPCurrentPriceSchedule: TADODataSet;
    btnFLBidEntry: TButton;
    btnTLBidEntry: TButton;
    btnTLSoldEntry: TButton;
    btnTLFinalEntry: TButton;
    btnWDBidEntry: TButton;
    btnWDSoldEntry: TButton;
    btnWDFinalEntry: TButton;
    btnCPBidEntry: TButton;
    btnCPSoldEntry: TButton;
    btnCPFinalEntry: TButton;
    qryFLPriceSchedule: TADODataSet;
    dsFLPriceSchedule: TDataSource;
    pnlTLStage5: TJvCaptionPanel;
    pnlTLStage6: TJvCaptionPanel;
    Label252: TLabel;
    edtTLMaterialsReceived: TcxDBDateEdit;
    Label104: TLabel;
    edtTLOrderedDate: TcxDBDateEdit;
    Label259: TLabel;
    edtTLDeliveryInstallComplete: TcxDBDateEdit;
    pnlTLStage9: TJvCaptionPanel;
    Label240: TLabel;
    edtTLInstallInspectedComplete: TcxDBDateEdit;
    btnSSFinalEntry: TButton;
    btnSSSoldEntry: TButton;
    btnSSBidEntry: TButton;
    pnlTLOperations: TJvCaptionPanel;
    btnTLOperations: TButton;
    pnlSSOperations: TJvCaptionPanel;
    btnCttOperations: TButton;
    pnlWDOperations: TJvCaptionPanel;
    pnlCPOperations: TJvCaptionPanel;
    pnlWCOperations: TJvCaptionPanel;
    btnWDOperations: TButton;
    btnCPOperations: TButton;
    btnWCOperations: TButton;
    btnTLViewPO: TButton;
    Label142: TLabel;
    edtTlOrderCompleteBy: TcxDBTextEdit;
    Label144: TLabel;
    edtTLMaterialsScheduledDate: TcxDBDateEdit;
    Label145: TLabel;
    edtTLMaterialsReceivedBy: TcxDBTextEdit;
    Label146: TLabel;
    edtTLMaterialDeliveryDate: TcxDBDateEdit;
    Label147: TLabel;
    edtTLDeliveryInstallBy: TcxDBTextEdit;
    Label241: TLabel;
    edtTLSchInstallCompleteDate: TcxDBDateEdit;
    Label242: TLabel;
    edtTLInstallInspectedBy: TcxDBTextEdit;
    qryTlJobSchedule: TADODataSet;
    dsTLJobSchedule: TDataSource;
    pnlWDStage9: TJvCaptionPanel;
    Label243: TLabel;
    Label245: TLabel;
    Label246: TLabel;
    edtWDInstallInspectedComplete: TcxDBDateEdit;
    edtWDSchInstallCompleteDate: TcxDBDateEdit;
    edtWDInstallInspectedBy: TcxDBTextEdit;
    qryWDJobSchedule: TADODataSet;
    dsWDJobSchedule: TDataSource;
    qryCPJobSchedule: TADODataSet;
    dsCPJobSchedule: TDataSource;
    qryWCJobSchedule: TADODataSet;
    dsWCJobSchedule: TDataSource;
    qrySSJobSchedule: TADODataSet;
    dsSSJobSchedule: TDataSource;
    pnlWDStage5: TJvCaptionPanel;
    Label108: TLabel;
    Label247: TLabel;
    edtWDOrderCompleteDate: TcxDBDateEdit;
    btnWDViewPO: TButton;
    edtWDOrderCompleteBy: TcxDBTextEdit;
    pnlWDStage6: TJvCaptionPanel;
    Label248: TLabel;
    Label253: TLabel;
    Label254: TLabel;
    edtWDMaterialsReceivedDate: TcxDBDateEdit;
    edtMaterialsScheduledDate: TcxDBDateEdit;
    edtWDMaterialsReceivedBy: TcxDBTextEdit;
    pnlWDStage7: TJvCaptionPanel;
    Label255: TLabel;
    Label256: TLabel;
    Label257: TLabel;
    edtWDDeliveryInstallComplete: TcxDBDateEdit;
    edtWDMaterialDeliveryDate: TcxDBDateEdit;
    edtDeliveryInstallBy: TcxDBTextEdit;
    pnlCPStage5: TJvCaptionPanel;
    Label109: TLabel;
    Label258: TLabel;
    edtCPOrderCompleteDate: TcxDBDateEdit;
    btnCPViewPO: TButton;
    edtCPOrderCompleteBy: TcxDBTextEdit;
    pnlCPStage6: TJvCaptionPanel;
    Label275: TLabel;
    Label276: TLabel;
    Label277: TLabel;
    edtCPMaterialsReceivedDate: TcxDBDateEdit;
    edtCPMaterialsScheduledDate: TcxDBDateEdit;
    edtCPMaterialsReceivedBy: TcxDBTextEdit;
    pnlCPStage7: TJvCaptionPanel;
    Label278: TLabel;
    Label279: TLabel;
    Label280: TLabel;
    edtCPDeliveryInstallComplete: TcxDBDateEdit;
    edtCPMaterialDeliveryDate: TcxDBDateEdit;
    edtCPDeliveryInstallBy: TcxDBTextEdit;
    pnlCPStage9: TJvCaptionPanel;
    Label281: TLabel;
    Label283: TLabel;
    Label284: TLabel;
    edtCPInstallInspectedComplete: TcxDBDateEdit;
    edtCPInstallCompleteDate: TcxDBDateEdit;
    edtCPInstallInspectedBy: TcxDBTextEdit;
    pnlWCStage5: TJvCaptionPanel;
    Label113: TLabel;
    Label115: TLabel;
    edtWCOrderCompleteDate: TcxDBDateEdit;
    btnWCViewPO: TButton;
    edtWCOrderCompleteBy: TcxDBTextEdit;
    pnlWCStage6: TJvCaptionPanel;
    Label132: TLabel;
    Label139: TLabel;
    Label288: TLabel;
    edtWCMaterialsReceivedDate: TcxDBDateEdit;
    edtWCMaterialsScheduledDate: TcxDBDateEdit;
    edtWCMaterialsReceivedBy: TcxDBTextEdit;
    pnlWCStage7: TJvCaptionPanel;
    Label291: TLabel;
    Label292: TLabel;
    Label293: TLabel;
    edtWCDeliveryInstallComplete: TcxDBDateEdit;
    edtWCMaterialDeliveryDate: TcxDBDateEdit;
    edtWCDeliveryInstallBy: TcxDBTextEdit;
    pnlWCStage9: TJvCaptionPanel;
    Label294: TLabel;
    Label311: TLabel;
    Label312: TLabel;
    edtWCInstallInspectedComplete: TcxDBDateEdit;
    edtWCSchInstallCompleteDate: TcxDBDateEdit;
    edtWCInstallInspectedBy: TcxDBTextEdit;
    pnlSSStage5: TJvCaptionPanel;
    Label83: TLabel;
    Label87: TLabel;
    edtSSOrderCompleteDate: TcxDBDateEdit;
    btnSSViewPO: TButton;
    edtSSOrderCompleteBy: TcxDBTextEdit;
    pnlSSStage6: TJvCaptionPanel;
    Label88: TLabel;
    Label89: TLabel;
    Label91: TLabel;
    edtSSMaterialsReceivedDate: TcxDBDateEdit;
    edtSSMaterialsScheduledDate: TcxDBDateEdit;
    edtSSMaterialsReceivedBy: TcxDBTextEdit;
    pnlSSStage7: TJvCaptionPanel;
    Label92: TLabel;
    Label94: TLabel;
    Label112: TLabel;
    edtSSDeliveryInstallComplete: TcxDBDateEdit;
    edtSSMaterialDeliveryDate: TcxDBDateEdit;
    edtSSDeliveryInstallBy: TcxDBTextEdit;
    pnlSSStage9: TJvCaptionPanel;
    Label122: TLabel;
    Label124: TLabel;
    Label125: TLabel;
    edtSSInstallInspectedComplete: TcxDBDateEdit;
    edtSSSchInstallCompleteDate: TcxDBDateEdit;
    edtSSInstallInspectedBy: TcxDBTextEdit;
    pnlAppOperations: TJvCaptionPanel;
    pnlAppStage5: TJvCaptionPanel;
    Label36: TLabel;
    Label37: TLabel;
    edtAppOrderCompleteDate: TcxDBDateEdit;
    btnAppViewPO: TButton;
    edtAppOrderCompleteBy: TcxDBTextEdit;
    pnlAppStage6: TJvCaptionPanel;
    Label38: TLabel;
    Label39: TLabel;
    Label41: TLabel;
    edtAppMaterialsReceivedDate: TcxDBDateEdit;
    edtAppMaterialsScheduledDate: TcxDBDateEdit;
    edtAppMaterialsReceivedBy: TcxDBTextEdit;
    pnlAppStage7: TJvCaptionPanel;
    Label57: TLabel;
    Label58: TLabel;
    Label59: TLabel;
    edtAppDeliveryInstallComplete: TcxDBDateEdit;
    edtAppMaterialDeliveryDate: TcxDBDateEdit;
    edtAppDeliveryInstallBy: TcxDBTextEdit;
    pnlAppStage9: TJvCaptionPanel;
    Label60: TLabel;
    Label65: TLabel;
    Label66: TLabel;
    edtAppInstallInspectedComplete: TcxDBDateEdit;
    edtAppSchInstallCompleteDate: TcxDBDateEdit;
    edtAppInstallInspectedBy: TcxDBTextEdit;
    btnAppOperations: TButton;
    qryAppJobSchedule: TADODataSet;
    dsAppJobSchedule: TDataSource;
    pcFollowUps: TcxPageControl;
    tsSales: TcxTabSheet;
    tsOperations: TcxTabSheet;
    pnlFollowUp: TJvCaptionPanel;
    datOPSFollowUps: TADODataSet;
    dsOPSFollowUps: TDataSource;
    grdOPSFollowUp: TcxGrid;
    tvOPSFollowUp: TcxGridDBTableView;
    tvOPSFollowUpID: TcxGridDBColumn;
    tvOPSFollowUpLoggedInDate: TcxGridDBColumn;
    tvOPSFollowUpLoggedInBy: TcxGridDBColumn;
    tvOPSFollowUpFollowUpSource: TcxGridDBColumn;
    tvOPSFollowUpType: TcxGridDBColumn;
    tvOPSFollowUpContact: TcxGridDBColumn;
    tvOPSFollowUpFollowUpNotes: TcxGridDBColumn;
    tvOPSFollowUpActionTaken: TcxGridDBColumn;
    tvOPSFollowUpNextFollowUp: TcxGridDBColumn;
    lvOPSFollowUp: TcxGridLevel;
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
    tvOPSFollowUpProductLineID: TcxGridDBColumn;
    qryProductLines: TADODataSet;
    dsProductLines: TDataSource;
    tvPLSummaryProductLineID: TcxGridDBColumn;
    qryServicesProvided: TADODataSet;
    dsServicesProvided: TDataSource;
    edtAppServicesProvidedID: TcxDBLookupComboBox;
    edtCttServicesProvidedID: TcxDBLookupComboBox;
    edtTLServicesProvidedID: TcxDBLookupComboBox;
    edtWDServicesProvidedID: TcxDBLookupComboBox;
    edtCPServicesProvidedID: TcxDBLookupComboBox;
    edtWCServicesProvidedID: TcxDBLookupComboBox;
    pnlAppStage8: TJvCaptionPanel;
    Label61: TLabel;
    edtAppInstallStartDate: TcxDBDateEdit;
    Label67: TLabel;
    edtAppActuallInstallStartDate: TcxDBDateEdit;
    pnlSSStage8: TJvCaptionPanel;
    Label77: TLabel;
    edtSSActualInstallStartDate: TcxDBDateEdit;
    Label123: TLabel;
    edtSSInstallStartDate: TcxDBDateEdit;
    pnlTLStage8: TJvCaptionPanel;
    Label78: TLabel;
    edtActualInstallStartDate: TcxDBDateEdit;
    edtTLInstallStartDate: TcxDBDateEdit;
    Label239: TLabel;
    pnlWDStage8: TJvCaptionPanel;
    Label81: TLabel;
    edtWDActuallInstallStartDate: TcxDBDateEdit;
    Label244: TLabel;
    edtWDInstallStartDate: TcxDBDateEdit;
    pnlCPStage8: TJvCaptionPanel;
    Label82: TLabel;
    edtCPActualInstallStartDate: TcxDBDateEdit;
    Label282: TLabel;
    edtCPInstallStartDate: TcxDBDateEdit;
    pnlWCStage8: TJvCaptionPanel;
    Label110: TLabel;
    edtWCActualInstallStartDate: TcxDBDateEdit;
    Label295: TLabel;
    edtWCInstallStartDate: TcxDBDateEdit;
    Label128: TLabel;
    edtAppActualInstallStartBy: TcxDBTextEdit;
    Label129: TLabel;
    edtSSInstallStartBy: TcxDBTextEdit;
    Label137: TLabel;
    edtTLInstallStartBy: TcxDBTextEdit;
    Label138: TLabel;
    edtWDInstallStartBy: TcxDBTextEdit;
    Label140: TLabel;
    edtCPInstallStartBy: TcxDBTextEdit;
    Label148: TLabel;
    edtWCInstallStartBy: TcxDBTextEdit;
    Label150: TLabel;
    Label153: TLabel;
    Label313: TLabel;
    Label314: TLabel;
    Label315: TLabel;
    Label316: TLabel;
    btnViewWO: TButton;
    Label317: TLabel;
    cbAppOnHouseLabor: TcxDBCheckBox;
    Label318: TLabel;
    edtAppInHouseBy: TcxDBTextEdit;
    Label319: TLabel;
    cbSSOnHouseLabor: TcxDBCheckBox;
    Label320: TLabel;
    cbSSOnHouseBy: TcxDBTextEdit;
    Label324: TLabel;
    cbTLInHouseLabor: TcxDBCheckBox;
    Label327: TLabel;
    edtTLInHouseBy: TcxDBTextEdit;
    Label328: TLabel;
    cbWDInHouseLabor: TcxDBCheckBox;
    Label329: TLabel;
    edtWDInHouseBy: TcxDBTextEdit;
    Label330: TLabel;
    cbCPInHouseLabor: TcxDBCheckBox;
    Label331: TLabel;
    edtCPInHouseBy: TcxDBTextEdit;
    Label355: TLabel;
    cbWCInhouseLabor: TcxDBCheckBox;
    Label356: TLabel;
    edtWCInHouseBy: TcxDBTextEdit;
    btnAppBidEntry: TButton;
    btnAppSoldEntry: TButton;
    btnAppFinalEntry: TButton;
    qryPOCount: TADODataSet;
    qryWOCount: TADODataSet;
    pnlAppStage10: TJvCaptionPanel;
    Label357: TLabel;
    Label359: TLabel;
    edtAppJobReviewDate: TcxDBDateEdit;
    edtAppJobReviewBy: TcxDBTextEdit;
    Label360: TLabel;
    mAppJobReviewComments: TcxDBMemo;
    pnlSSStage10: TJvCaptionPanel;
    Label361: TLabel;
    Label362: TLabel;
    Label363: TLabel;
    edtSSJobReviewDate: TcxDBDateEdit;
    edtSSJobReviewBy: TcxDBTextEdit;
    mSSJobReviewComments: TcxDBMemo;
    pnlTLStage10: TJvCaptionPanel;
    Label364: TLabel;
    Label365: TLabel;
    Label366: TLabel;
    edtTLJobReviewDate: TcxDBDateEdit;
    edtTLJobReviewBy: TcxDBTextEdit;
    mTLJobReviewComments: TcxDBMemo;
    pnlWDStage10: TJvCaptionPanel;
    Label367: TLabel;
    Label368: TLabel;
    Label369: TLabel;
    edtWDJobReviewDate: TcxDBDateEdit;
    edtWDJobReviewBy: TcxDBTextEdit;
    mWDJobReviewComments: TcxDBMemo;
    pnlCPStage10: TJvCaptionPanel;
    Label370: TLabel;
    Label371: TLabel;
    Label372: TLabel;
    edtCPJobReviewDate: TcxDBDateEdit;
    edtCPJobReviewBy: TcxDBTextEdit;
    mCPJobReviewComments: TcxDBMemo;
    pnlWCStage10: TJvCaptionPanel;
    Label373: TLabel;
    Label374: TLabel;
    Label375: TLabel;
    edtWCJobReviewDate: TcxDBDateEdit;
    edtWCJobReviewBy: TcxDBTextEdit;
    mWCJobReviewComments: TcxDBMemo;
    tvPLSummaryStageAmount: TcxGridDBColumn;
    edtFLSSBidBy: TcxDBTextEdit;
    edtFLSSBidDate: TcxDBDateEdit;
    edtFLSSBidAmount: TcxDBCurrencyEdit;
    Label136: TLabel;
    Label336: TLabel;
    Label342: TLabel;
    Label343: TLabel;
    Label353: TLabel;
    edtFLTLBidAmount: TcxDBCurrencyEdit;
    edtFLTLBidDate: TcxDBDateEdit;
    edtFLTLBidBy: TcxDBTextEdit;
    Label354: TLabel;
    edtFLWDBidAmount: TcxDBCurrencyEdit;
    edtFLWDBidDate: TcxDBDateEdit;
    edtFLWDBidBy: TcxDBTextEdit;
    Label358: TLabel;
    edtFLCPBidAmount: TcxDBCurrencyEdit;
    edtFLCPBidDate: TcxDBDateEdit;
    edtFLCPBidBy: TcxDBTextEdit;
    pnlFLSold: TJvCaptionPanel;
    Label376: TLabel;
    Label377: TLabel;
    Label378: TLabel;
    Label379: TLabel;
    Label380: TLabel;
    Label381: TLabel;
    Label382: TLabel;
    Button1: TButton;
    edtFLSSSoldBy: TcxDBTextEdit;
    edtFLSSSoldDate: TcxDBDateEdit;
    edtFLSSSoldAmount: TcxDBCurrencyEdit;
    edtFLTLSoldAmount: TcxDBCurrencyEdit;
    edtFLTLSoldDate: TcxDBDateEdit;
    edtFLTLSoldBy: TcxDBTextEdit;
    edtFLWDSoldAmount: TcxDBCurrencyEdit;
    edtFLWDSoldDate: TcxDBDateEdit;
    edtFLWDSoldBy: TcxDBTextEdit;
    edtFLCPSoldAmount: TcxDBCurrencyEdit;
    edtFLCPSoldDate: TcxDBDateEdit;
    edtFLCPSoldBy: TcxDBTextEdit;
    btnViewJobSchedule: TButton;
    btnViewPI: TButton;
    qryPICount: TADODataSet;
    btnWCBidEntry: TButton;
    btnWCSoldEntry: TButton;
    btnWCFinalEntry: TButton;
    Label23: TcxLabel;
    edtAppBidRevision: TcxDBCurrencyEdit;
    cxLabel2: TcxLabel;
    edtCttBidSendRevision: TcxDBCurrencyEdit;
    cxLabel6: TcxLabel;
    edtTLBidRevision: TcxDBCurrencyEdit;
    cxLabel8: TcxLabel;
    edtWDBidRevision: TcxDBCurrencyEdit;
    cxLabel10: TcxLabel;
    edtCPBidRevision: TcxDBCurrencyEdit;
    cxLabeld4: TcxLabel;
    edtDSBidRevision: TcxDBCurrencyEdit;
    cxLabelw3: TcxLabel;
    edtWCBidRevision: TcxDBCurrencyEdit;
    cxLabelw4: TcxLabel;
    edtWCSoldRevision: TcxDBCurrencyEdit;
    btnAppMeasure: TButton;
    btnCttMeasure: TButton;
    btnTLMeasure: TButton;
    btnWDMeasure: TButton;
    btnCPMeasure: TButton;
    btnWCMeasure: TButton;
    btnAppGFC: TButton;
    btnCttGFC: TButton;
    btnTLGFC: TButton;
    btnWCGFC: TButton;
    lblAppSpecHome: TLabel;
    qrySpecHome: TADODataSet;
    dsSpecHome: TDataSource;
    lcAppSpecHomeID: TcxDBLookupComboBox;
    lblCttSpecHome: TLabel;
    lcCttSpecHomeID: TcxDBLookupComboBox;
    lblTLSpecHome: TLabel;
    lcTLSpecHomeID: TcxDBLookupComboBox;
    lblWDSpecHome: TLabel;
    lcWDSpecHomeID: TcxDBLookupComboBox;
    lblCPSpecHome: TLabel;
    lcCPSpecHomeID: TcxDBLookupComboBox;
    lblWCSpecHome: TLabel;
    lcWCSpecHomeID: TcxDBLookupComboBox;
    Label289: TLabel;
    qryPaidAmount: TADODataSet;
    edtTLPaidAmount: TcxCurrencyEdit;
    Label290: TLabel;
    edtCttPaidAmount: TcxCurrencyEdit;
    Label325: TLabel;
    edtAppPaidAmount: TcxCurrencyEdit;
    Label326: TLabel;
    edtWDPaidAmount: TcxCurrencyEdit;
    Label383: TLabel;
    edtCPPaidAmount: TcxCurrencyEdit;
    Label384: TLabel;
    edtWCPaidAmount: TcxCurrencyEdit;
    pcDeliveryInfo: TcxPageControl;
    tsCabinets: TcxTabSheet;
    pnlCabsDelivery: TJvCaptionPanel;
    Label69: TLabel;
    Label68: TLabel;
    Label18: TLabel;
    Label42: TLabel;
    Label40: TLabel;
    Label177: TLabel;
    edtJobStatus: TcxDBLookupComboBox;
    edtCustomerExpectedDeliveryDate: TcxDBDateEdit;
    edtCabLeadTime: TcxDBCurrencyEdit;
    edtTargetCabinetGFC: TcxDBDateEdit;
    edtTargetCabinetFinalizedAmount: TcxDBCurrencyEdit;
    edtCabAcctManager: TcxDBLookupComboBox;
    tsAppliance: TcxTabSheet;
    pnlAppDelivery: TJvCaptionPanel;
    Label164: TLabel;
    Label165: TLabel;
    Label166: TLabel;
    Label168: TLabel;
    Label167: TLabel;
    Label170: TLabel;
    edtCustomerExpectedDelivery: TcxDBDateEdit;
    edtCommittedDeliveryDate: TcxDBDateEdit;
    edtAppDeliveryInstallScheduled: TcxDBDateEdit;
    edtAppDelvWeeks: TcxDBCurrencyEdit;
    edtAppTargetDelivery: TcxDateEdit;
    edtAppAcctManager: TcxDBLookupComboBox;
    tsCounterTop: TcxTabSheet;
    pnlSSDelivery: TJvCaptionPanel;
    Label171: TLabel;
    Label172: TLabel;
    Label173: TLabel;
    Label174: TLabel;
    Label175: TLabel;
    Label176: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    cxDBDateEdit2: TcxDBDateEdit;
    cxDBDateEdit3: TcxDBDateEdit;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    cxDateEdit1: TcxDateEdit;
    edtSSAcctManager: TcxDBLookupComboBox;
    tsDesign: TcxTabSheet;
    pnlDSDelivery: TJvCaptionPanel;
    Label178: TLabel;
    Label179: TLabel;
    Label180: TLabel;
    Label181: TLabel;
    Label182: TLabel;
    Label183: TLabel;
    cxDBDateEdit4: TcxDBDateEdit;
    cxDBDateEdit5: TcxDBDateEdit;
    cxDBDateEdit6: TcxDBDateEdit;
    cxDBCurrencyEdit2: TcxDBCurrencyEdit;
    cxDateEdit2: TcxDateEdit;
    edtDSAcctManager: TcxDBLookupComboBox;
    tsFlooring: TcxTabSheet;
    pnlFLDelivery: TJvCaptionPanel;
    Label184: TLabel;
    Label185: TLabel;
    Label186: TLabel;
    Label187: TLabel;
    Label188: TLabel;
    Label189: TLabel;
    cxDBDateEdit7: TcxDBDateEdit;
    cxDBDateEdit8: TcxDBDateEdit;
    cxDBDateEdit9: TcxDBDateEdit;
    cxDBCurrencyEdit3: TcxDBCurrencyEdit;
    cxDateEdit3: TcxDateEdit;
    edtFLAcctManager: TcxDBLookupComboBox;
    tsWindows: TcxTabSheet;
    pnlWCDelivery: TJvCaptionPanel;
    Label190: TLabel;
    Label191: TLabel;
    Label192: TLabel;
    Label193: TLabel;
    Label194: TLabel;
    Label195: TLabel;
    cxDBDateEdit10: TcxDBDateEdit;
    cxDBDateEdit11: TcxDBDateEdit;
    cxDBDateEdit12: TcxDBDateEdit;
    cxDBCurrencyEdit4: TcxDBCurrencyEdit;
    cxDateEdit4: TcxDateEdit;
    edtWCAcctManager: TcxDBLookupComboBox;
    tsTile: TcxTabSheet;
    pnlTLDelivery: TJvCaptionPanel;
    Label206: TLabel;
    Label207: TLabel;
    Label208: TLabel;
    Label209: TLabel;
    Label210: TLabel;
    Label211: TLabel;
    cxDBDateEdit13: TcxDBDateEdit;
    cxDBDateEdit14: TcxDBDateEdit;
    cxDBDateEdit15: TcxDBDateEdit;
    cxDBCurrencyEdit5: TcxDBCurrencyEdit;
    cxDateEdit5: TcxDateEdit;
    edtTLAcctManager: TcxDBLookupComboBox;
    tsWood: TcxTabSheet;
    pnlWDDelivery: TJvCaptionPanel;
    Label212: TLabel;
    Label213: TLabel;
    Label214: TLabel;
    Label215: TLabel;
    Label216: TLabel;
    Label217: TLabel;
    cxDBDateEdit16: TcxDBDateEdit;
    cxDBDateEdit17: TcxDBDateEdit;
    cxDBDateEdit18: TcxDBDateEdit;
    cxDBCurrencyEdit6: TcxDBCurrencyEdit;
    cxDateEdit6: TcxDateEdit;
    edtWDAcctManager: TcxDBLookupComboBox;
    tsCarpet: TcxTabSheet;
    pnlCPDelivery: TJvCaptionPanel;
    Label218: TLabel;
    Label219: TLabel;
    Label220: TLabel;
    Label221: TLabel;
    Label222: TLabel;
    Label223: TLabel;
    cxDBDateEdit19: TcxDBDateEdit;
    cxDBDateEdit20: TcxDBDateEdit;
    cxDBDateEdit21: TcxDBDateEdit;
    cxDBCurrencyEdit7: TcxDBCurrencyEdit;
    cxDateEdit7: TcxDateEdit;
    edtCPAcctManager: TcxDBLookupComboBox;
    gbProjectInfo: TGroupBox;
    lblMarket: TLabel;
    Label20: TLabel;
    Label4: TLabel;
    lblcontractor: TLabel;
    Label7: TLabel;
    cbArchitect: TcxDBLookupComboBox;
    cbDesigner: TcxDBLookupComboBox;
    cbContractor: TcxDBLookupComboBox;
    edtCustomerJobStatus: TcxDBTextEdit;
    gbJobSiteInfo: TGroupBox;
    lblcity: TLabel;
    lblstate: TLabel;
    lblzip: TLabel;
    lblsuitepobox: TLabel;
    lblstreetname: TLabel;
    lblstreetnum: TLabel;
    edtStreetNum: TcxDBTextEdit;
    edtCity: TcxDBTextEdit;
    edtState: TcxDBTextEdit;
    edtZip: TcxDBTextEdit;
    edtSuitePOBox: TcxDBTextEdit;
    edtStreetName: TcxDBTextEdit;
    gbJobInfo: TGroupBox;
    lbljobnum: TLabel;
    lblpart: TLabel;
    lblJobOwner: TLabel;
    lblBuyer: TLabel;
    lblSalesRep: TLabel;
    lbljobname: TLabel;
    lbSalesRep: TLabel;
    edtOwner: TcxDBTextEdit;
    edtBuyer: TcxDBTextEdit;
    edtSalesRep: TcxDBTextEdit;
    edtJobNum: TcxDBTextEdit;
    edtPart: TcxDBTextEdit;
    edtJobName: TcxDBTextEdit;
    edtPLSalesRep: TcxDBLookupComboBox;
    dsStages: TDataSource;
    qryStages: TADODataSet;
    qryProjectList: TADODataSet;
    dsProjectList: TDataSource;
    datProductionProcess: TADODataSet;
    dsProductionProcess: TDataSource;
    datProjectData: TADODataSet;
    dsProjectData: TDataSource;
    pnl1CabinetCUS: TJvCaptionPanel;
    sbCabinet: TScrollBox;
    pnlCabinetQualifyingCUS: TJvCaptionPanel;
    Label49: TLabel;
    lblBidType: TLabel;
    lblBidComments: TLabel;
    Label50: TLabel;
    Label51: TLabel;
    Label52: TLabel;
    edtCabinetBudget: TcxDBCurrencyEdit;
    cbbidlogtype: TcxDBComboBox;
    mCTLComments: TcxDBMemo;
    edtCabLoggedInBy: TcxDBTextEdit;
    edtCabloggedin: TcxDBDateEdit;
    edtCabBidDueDate: TcxDBDateEdit;
    pnlCabBidProposalCUS: TJvCaptionPanel;
    Label53: TLabel;
    Label54: TLabel;
    Label55: TLabel;
    Label56: TLabel;
    Label64: TLabel;
    Label74: TLabel;
    Label75: TLabel;
    edtCusBidDate: TcxDBDateEdit;
    edtCusBidAmount: TcxDBCurrencyEdit;
    edtCabSalesProbability: TcxDBComboBox;
    edtCabPriceScheduleID: TcxDBLookupComboBox;
    edtCusCabBidBy: TcxDBTextEdit;
    edtCusBidPricePerLF: TcxCurrencyEdit;
    edtCusBidLF: TcxDBCurrencyEdit;
    pnlCabFinal: TJvCaptionPanel;
    gbCabSalesEngineering: TGroupBox;
    Label76: TLabel;
    Label105: TLabel;
    edtCabGreenFolderCompleted: TcxDBDateEdit;
    edtCabCommittedDeliveryDate1: TcxDBDateEdit;
    gbCabManufacturing: TGroupBox;
    Label106: TLabel;
    Label130: TLabel;
    Label131: TLabel;
    edtFinalizedSales: TcxDBDateEdit;
    edtCabFinalizedSalesAmount: TcxDBCurrencyEdit;
    edtCabMfgStart: TcxDBDateEdit;
    gbCabStorage: TGroupBox;
    Label133: TLabel;
    Label134: TLabel;
    edtCabClosedbyMfg: TcxDBDateEdit;
    edtCabCommittedDeliveryDate2: TcxDBDateEdit;
    pnlCabSoldCUS: TJvCaptionPanel;
    Label135: TLabel;
    Label169: TLabel;
    Label335: TLabel;
    Label337: TLabel;
    edtCabSoldDate: TcxDBDateEdit;
    edtCabSoldAmount: TcxDBCurrencyEdit;
    edtCabDesignDeposit: TcxDBDateEdit;
    cbDesignDeposit: TcxDBCheckBox;
    edtCabDesignDepositAmount: TcxDBCurrencyEdit;
    pnlCabAccountsReceivable: TJvCaptionPanel;
    Label338: TLabel;
    Label401: TLabel;
    Label402: TLabel;
    Label403: TLabel;
    Label404: TLabel;
    Label405: TLabel;
    Label406: TLabel;
    edtCabDepositInvoiced: TcxDBDateEdit;
    edtCabDepositReceived: TcxDBDateEdit;
    edtCabPreLienSent: TcxDBDateEdit;
    edtCabPreBillSent: TcxDBDateEdit;
    edtCabFinalInvoice: TcxDBDateEdit;
    edtCabClosedByPayment: TcxDBDateEdit;
    edtCabClosedByPaymentUser: TcxDBTextEdit;
    edtCabClosedByPaymentDate: TcxDBDateEdit;
    pnlCabDelivery: TJvCaptionPanel;
    Label407: TLabel;
    Label408: TLabel;
    edtCabShipped: TcxDBDateEdit;
    edtInstallScorecardDate: TcxDBDateEdit;
    gbPreliminaryDesign: TGroupBox;
    Label409: TLabel;
    Label410: TLabel;
    edtCabPrelimAppliances: TcxDBDateEdit;
    cbPrelimAppliances: TcxDBCheckBox;
    edtCabPrelimDrawings: TcxDBDateEdit;
    gbFinalDesign: TGroupBox;
    Label411: TLabel;
    Label412: TLabel;
    Label413: TLabel;
    Label414: TLabel;
    Label415: TLabel;
    Label416: TLabel;
    Label417: TLabel;
    Label418: TLabel;
    Label419: TLabel;
    Label420: TLabel;
    Label421: TLabel;
    Label422: TLabel;
    Label423: TLabel;
    edtCabBlackBook: TcxDBDateEdit;
    edtAppSpecs: TcxDBDateEdit;
    cbAppSpecs: TcxDBCheckBox;
    edtSinkSpecs: TcxDBDateEdit;
    cbSinkSpecs: TcxDBCheckBox;
    edtCounters: TcxDBDateEdit;
    cbCounters: TcxDBCheckBox;
    dbCabSelect: TcxDBDateEdit;
    edtCustFinishPrice: TcxDBDateEdit;
    cbCustFinishPrice: TcxDBCheckBox;
    edtCustMatPrice: TcxDBDateEdit;
    cbCustMatPrice: TcxDBCheckBox;
    edtCustomApps: TcxDBDateEdit;
    cbCustomApps: TcxDBCheckBox;
    dbSubmitFinal: TcxDBDateEdit;
    edtFloorDate: TcxDBDateEdit;
    cbFloorNA: TcxDBCheckBox;
    edtTileDate: TcxDBDateEdit;
    cbTileNA: TcxDBCheckBox;
    edtWoodDate: TcxDBDateEdit;
    cbWoodNA: TcxDBCheckBox;
    edtCarpetDate: TcxDBDateEdit;
    cbCarpetNA: TcxDBCheckBox;
    gbFinalApproval: TGroupBox;
    Label424: TLabel;
    Label425: TLabel;
    Label426: TLabel;
    Label427: TLabel;
    Label428: TLabel;
    Label429: TLabel;
    Label430: TLabel;
    Label431: TLabel;
    Label432: TLabel;
    dbFinalMeasure: TcxDBDateEdit;
    edtSiteConcerns: TcxDBDateEdit;
    cbSiteConcerns: TcxDBCheckBox;
    dbDepositInvoiced: TcxDBDateEdit;
    dbDeposits: TcxDBDateEdit;
    dbFinalDraw: TcxDBDateEdit;
    dbFinalContract: TcxDBDateEdit;
    edtCustFinishApprove: TcxDBDateEdit;
    cbCustFinishApprove: TcxDBCheckBox;
    edtCustSuppliedMat: TcxDBDateEdit;
    cbCustSuppliedMat: TcxDBCheckBox;
    edtApplianceProvider: TcxDBLookupComboBox;
    pnlCabJobDescriptionCUS: TJvCaptionPanel;
    edtCabDescription: TcxDBMemo;
    btnProductBidsCUS: TButton;
    qryProjectTypes: TADODataSet;
    dsProjectTypes: TDataSource;
    cbBidType: TcxDBLookupComboBox;
    tsAllFollowUps: TcxTabSheet;
    tvAllFollowUps: TcxGridDBTableView;
    lvAllFollowUps: TcxGridLevel;
    grdAllFollowUps: TcxGrid;
    qryAllFollowUps: TADODataSet;
    dsAllFollowUps: TDataSource;
    tvAllFollowUpsID: TcxGridDBColumn;
    tvAllFollowUpsJobID: TcxGridDBColumn;
    tvAllFollowUpsLoggedDate: TcxGridDBColumn;
    tvAllFollowUpsLoggedBy: TcxGridDBColumn;
    tvAllFollowUpsContact: TcxGridDBColumn;
    tvAllFollowUpsComments: TcxGridDBColumn;
    tvAllFollowUpsFollowUpDate: TcxGridDBColumn;
    tvAllFollowUpsWoNum: TcxGridDBColumn;
    tvAllFollowUpsSourceTable: TcxGridDBColumn;
    Label3: TLabel;
    edtCabDepositAmount: TcxDBCurrencyEdit;
    gbSalesMeasure: TGroupBox;
    Label5: TLabel;
    Label6: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    datJobFieldMeasure: TADODataSet;
    dsJobFieldMeasure: TDataSource;
    ckSecondMeasureNeeded: TcxDBCheckBox;
    edtReadyForMeasureDate: TcxDBDateEdit;
    edtScheduledForMeasure: TcxDBDateEdit;
    edtFirstMeasureCompleted: TcxDBDateEdit;
    edtSecondScheduledMeasureDate: TcxDBDateEdit;
    edtSecondMeasureCompletedDate: TcxDBDateEdit;
    edtReadyForMeasureBy: TcxDBTextEdit;
    edtFinalFieldMeasure: TcxDBDateEdit;
    ckReadyForMeasure: TcxCheckBox;
    Label15: TLabel;
    ckReadyForSecondMeasure: TcxDBCheckBox;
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
    procedure datApplianceNewRecord(DataSet: TDataSet);
    procedure btnContractorClick(Sender: TObject);
    procedure btnArcitectClick(Sender: TObject);
    procedure btnDesignerClick(Sender: TObject);
    procedure btnAdminClick(Sender: TObject);
    procedure cbApplianceRequestBidPropertiesCloseUp(Sender: TObject);
    procedure cbCounterTopRequestBidPropertiesCloseUp(Sender: TObject);
    procedure sbCabinetPRDMouseWheel(Sender: TObject; Shift: TShiftState;
      WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
    procedure btnViewPOClick(Sender: TObject);
    procedure edtTargetCabinetGFCPropertiesChange(Sender: TObject);
    procedure tvPLSummaryProductLineStylesGetContentStyle
      (Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure datPCJobDataCustomProcessNewRecord(DataSet: TDataSet);
    procedure tvFollowUpsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvPLSummaryCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure edtAppSoldDatePropertiesCloseUp(Sender: TObject);
    procedure edtAppSoldDatePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure edtAppFinalizedDatePropertiesCloseUp(Sender: TObject);
    procedure edtAppFinalizedDatePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure datApplianceBeforePost(DataSet: TDataSet);
    procedure edtAppRequestedDatePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure edtAppRequestedDatePropertiesCloseUp(Sender: TObject);
    procedure edtAppCompleteDatePropertiesCloseUp(Sender: TObject);
    procedure edtAppCompleteDatePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure edtAppBidSentDatePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure edtAppBidSentDatePropertiesCloseUp(Sender: TObject);
    procedure edtCttRequestedDatePropertiesCloseUp(Sender: TObject);
    procedure edtCttRequestedDatePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure edtCttCompleteDatePropertiesCloseUp(Sender: TObject);
    procedure edtCttCompleteDatePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure edtCttBidSentDatePropertiesCloseUp(Sender: TObject);
    procedure edtCttBidSentDatePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure edtCttSoldDatePropertiesCloseUp(Sender: TObject);
    procedure edtCttSoldDatePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure edtCttFinalizedDatePropertiesCloseUp(Sender: TObject);
    procedure edtCttFinalizedDatePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure datCounterTopBeforePost(DataSet: TDataSet);
    procedure datJobInfoAfterOpen(DataSet: TDataSet);
    procedure edtCustomerExpectedDeliveryDateEnter(Sender: TObject);
    procedure datJobInfoBeforePost(DataSet: TDataSet);
    procedure datDesignNewRecord(DataSet: TDataSet);
    procedure edtDSRequestBidPropertiesCloseUp(Sender: TObject);
    procedure edtDSRequestedDatePropertiesCloseUp(Sender: TObject);
    procedure edtDSRequestedDatePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure edtDSCompleteDatePropertiesCloseUp(Sender: TObject);
    procedure edtDSCompleteDatePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure edtDSBidSentDatePropertiesCloseUp(Sender: TObject);
    procedure edtDSBidSentDatePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure edtDSSoldDatePropertiesCloseUp(Sender: TObject);
    procedure edtDSSoldDatePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure edtDSFinalizedDatePropertiesCloseUp(Sender: TObject);
    procedure edtDSFinalizedDatePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure datWindowBeforePost(DataSet: TDataSet);
    procedure edtWCRequestBidPropertiesCloseUp(Sender: TObject);
    procedure btnBidsClick(Sender: TObject);
    procedure btnJobFolderLinkClick(Sender: TObject);
    procedure edtProdBidDateEnter(Sender: TObject);
    procedure datProductLineBidsNewRecord(DataSet: TDataSet);
    procedure edtFLRequestBidPropertiesCloseUp(Sender: TObject);
    procedure tvMeetingsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnMeetingsClick(Sender: TObject);
    procedure datFloorBeforePost(DataSet: TDataSet);
    procedure tvBillContactEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure MenuItem1Click(Sender: TObject);
    procedure tvBillContactDblClick(Sender: TObject);
    procedure edtAppDelvWeeksExit(Sender: TObject);
    procedure edtApplianceProviderPropertiesNewLookupDisplayText
      (Sender: TObject; const AText: TCaption);
    procedure datApplianceDeliveryNewRecord(DataSet: TDataSet);
    procedure tvDeliveryEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure datApplianceDeliveryAfterPost(DataSet: TDataSet);
    procedure datDesignBeforePost(DataSet: TDataSet);
    procedure btnJobLeadClick(Sender: TObject);
    procedure edtAppAcctManagerEnter(Sender: TObject);
    procedure edtCabAcctManagerEnter(Sender: TObject);
    procedure edtSSAcctManagerEnter(Sender: TObject);
    procedure edtDSAcctManagerEnter(Sender: TObject);
    procedure edtFLAcctManagerEnter(Sender: TObject);
    procedure edtWCAcctManagerEnter(Sender: TObject);
    procedure datProductLineBidsAfterOpen(DataSet: TDataSet);
    procedure datProductLineBidsBeforePost(DataSet: TDataSet);
    procedure tvFollowUpsTeamTextStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure btnLeadCompleteClick(Sender: TObject);
    procedure edtCustomerJobStatusEnter(Sender: TObject);
    procedure edtCustomerJobStatusPropertiesChange(Sender: TObject);
    procedure datCabinetAfterOpen(DataSet: TDataSet);
    procedure datTileBeforePost(DataSet: TDataSet);
    procedure datWoodBeforePost(DataSet: TDataSet);
    procedure datCarpetBeforePost(DataSet: TDataSet);
    procedure edtTLAcctManagerEnter(Sender: TObject);
    procedure edtWDAcctManagerEnter(Sender: TObject);
    procedure edtCPAcctManagerEnter(Sender: TObject);
    procedure btnFlooringClick(Sender: TObject);
    procedure tvTWCSubProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure edtAppBidSentDateExit(Sender: TObject);
    procedure edtTLBidSentDatePropertiesCloseUp(Sender: TObject);
    procedure edtWDBidSentDatePropertiesCloseUp(Sender: TObject);
    procedure edtCPBidSentDatePropertiesCloseUp(Sender: TObject);
    procedure btnFLBidEntryClick(Sender: TObject);
    procedure btnFLSoldEntryClick(Sender: TObject);
    procedure btnFLFinalEntryClick(Sender: TObject);
    procedure btnSSFinalEntryClick(Sender: TObject);
    procedure btnSSSoldEntryClick(Sender: TObject);
    procedure btnSSBidEntryClick(Sender: TObject);
    procedure btnCttOperationsClick(Sender: TObject);
    procedure btnTLOperationsClick(Sender: TObject);
    procedure btnWDOperationsClick(Sender: TObject);
    procedure btnCPOperationsClick(Sender: TObject);
    procedure btnWCOperationsClick(Sender: TObject);
    procedure btvTLSummaryEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnWCViewPOClick(Sender: TObject);
    procedure btnCPViewPOClick(Sender: TObject);
    procedure btnWDViewPOClick(Sender: TObject);
    procedure btnTLViewPOClick(Sender: TObject);
    procedure btnSSViewPOClick(Sender: TObject);
    procedure btnAppOperationsClick(Sender: TObject);
    procedure btnAppViewPOClick(Sender: TObject);
    procedure datOPSFollowUpsBeforePost(DataSet: TDataSet);
    procedure datOPSFollowUpsNewRecord(DataSet: TDataSet);
    procedure tvOPSFollowUpCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvOPSFollowUpEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvOPSFollowUpProductLineIDStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure btnViewWOClick(Sender: TObject);
    procedure btnAppBidEntryClick(Sender: TObject);
    procedure btnAppSoldEntryClick(Sender: TObject);
    procedure btnAppFinalEntryClick(Sender: TObject);
    procedure btnViewJobScheduleClick(Sender: TObject);
    procedure btnViewPIClick(Sender: TObject);
    procedure btnWCBidEntryClick(Sender: TObject);
    procedure btnAppMeasureClick(Sender: TObject);
    procedure btnCttMeasureClick(Sender: TObject);
    procedure btnTLMeasureClick(Sender: TObject);
    procedure btnWDMeasureClick(Sender: TObject);
    procedure btnCPMeasureClick(Sender: TObject);
    procedure btnWCMeasureClick(Sender: TObject);
    procedure btnAppGFCClick(Sender: TObject);
    procedure btnCttGFCClick(Sender: TObject);
    procedure btnTLGFCClick(Sender: TObject);
    procedure btnWCGFCClick(Sender: TObject);
    procedure lcAppSpecHomeIDEnter(Sender: TObject);
    procedure lcCttSpecHomeIDEnter(Sender: TObject);
    procedure lcTLSpecHomeIDEnter(Sender: TObject);
    procedure lcCPSpecHomeIDEnter(Sender: TObject);
    procedure lcWCSpecHomeIDEnter(Sender: TObject);
    procedure lcWDSpecHomeIDEnter(Sender: TObject);
    procedure edtCabSoldDateEnter(Sender: TObject);
    procedure btnProductBidsPRDClick(Sender: TObject);
    procedure datProjectDataNewRecord(DataSet: TDataSet);
    procedure edtQualifyStageCompleteDatePropertiesCloseUp(Sender: TObject);
    procedure edtBidStageCompleteDatePropertiesCloseUp(Sender: TObject);
    procedure edtSoldStageCompleteDatePropertiesCloseUp(Sender: TObject);
    procedure edtModelStageCompleteDatePropertiesCloseUp(Sender: TObject);
    procedure edtFinalStageCompleteDatePropertiesCloseUp(Sender: TObject);
    procedure edtProjectStageCompleteDatePropertiesCloseUp(Sender: TObject);
    procedure edtCusBidDateEnter(Sender: TObject);
    procedure sbCabinetMouseWheel(Sender: TObject; Shift: TShiftState;
      WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
    procedure btnJobFolderLinkMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure tvAllFollowUpsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure edtTargetCabinetGFCEnter(Sender: TObject);
    procedure datJobFieldMeasureNewRecord(DataSet: TDataSet);
    procedure datJobFieldMeasureAfterOpen(DataSet: TDataSet);
    procedure datJobFieldMeasureBeforePost(DataSet: TDataSet);
    procedure ckReadyForMeasurePropertiesEditValueChanged(Sender: TObject);
  private
    { Private declarations }
    FJobID, FContractorID: Integer;
    FApplianceID, FSolidSurfaceID, FFloorID, FDesignID, FWindowID: Integer;
    FTileID, FWoodID, FCarpetID, FProductLineID: Integer;
    FUserID, FProductLine: String;
    HasCabinets, HasApplianceBid, HasCounterTopBid, HasDesignBid, HasWindowBid: Boolean;
    HasFloorBid, HasTileBid, HasWoodBid, HasCarpetBid: Boolean;
    IsSales, IsSupervisor, IsAdmin: Boolean;
    FShowAppliance, FShowCounterTop, FShowDesign, FShowWindow, FShowFloor: Boolean;
    FShowTile, FShowWood, FShowCarpet: Boolean;
    FAllowCabinets, FAllowAppliance, FAllowSolidSurface, FAllowFloor: Boolean;
    FAllowDesign, FAllowWindow, FAllowWood, FAllowTile, FAllowCarpet: Boolean;
    FAccountManager, FShowCabinets: Boolean;
    FAlreadyAssigned: boolean;
    FJobClosed: boolean;
    FOperations, FSales: Boolean;
    FProduction: Boolean;
    function DateBackDated(const aDate: TDateTime): Boolean;
    procedure SetProductLineRole(const aUserID: String);
    function JobNumPart(const aJobNum, aPart: String): String;
    procedure CancelData;
    procedure DisableNAs;
    procedure GetLookupData;
    procedure GetJobInfo(const aJobID: Integer);
    procedure GetJobContacts(const aJobID: Integer);
    procedure GetBillingContacts(const aJobID: Integer);
    procedure GetSalesFollowUps(const aJobID: Integer);
    procedure GetOperationsFollowUps(const aJobID: Integer);
    procedure GetProductLineBids(const aJobID: Integer);
    procedure GetCabinet(const aJobID: Integer);
    procedure GetAppliance(const aJobID: Integer);
    procedure GetApplianceDeliveries(const aAppID: Integer);
    procedure GetCounterTop(const aJobID: Integer);
    procedure GetDesign(const aJobID: Integer);
    procedure GetWindow(const aJobID: Integer);
    procedure GetFlooring(const aJobID: Integer);
    procedure GetTile(const aJobID: Integer);
    procedure GetWood(const aJobID: Integer);
    procedure GetCarpet(const aJobID: Integer);
    procedure GetProductLineSummary(const aJobID: Integer);
    procedure GetPCJobDataCustomProcess(const aJobID: Integer);
    procedure GetProductionProcess(const aJobID: integer);
    procedure GetFieldMeasureInfo(const aJobID: integer);
    function HasStyleDisabledProp(AControl: TcxControl): Boolean;
    procedure SaveData;
    procedure SetJobID(const Value: Integer);
    procedure SetUserID(const Value: String);
    procedure SetStyleDisabed;
    procedure UpdateJobRole(const aRole: String; const aJobID: Integer);
    procedure UpdateBillingContact(const aJobID: Integer;
      const aProductType: String);
    procedure CabinetLockdown;
    procedure ApplianceLockdown;
    procedure CounterTopLockdown;
    procedure FlooringLockdown;
    procedure DesignLockdown;
    procedure WindowLockdown;
    procedure TileLockdown;
    procedure WoodLockdown;
    procedure CarpetLockdown;
    procedure SetAllowProductLines(const aUserID: String);
    procedure CalculateAppTargetDelivery;
    procedure AddApplianceProvider(const aVendor: String);
    function CurrentAppPriceScheduleID() : integer;
    function CurrentCttPriceScheduleID() : integer;
    function CurrentTLPriceScheduleID() : integer;
    function CurrentWDPriceScheduleID() : integer;
    function CurrentCPPriceScheduleID() : integer;
    procedure SetAccountManager(const Value: Boolean);
    procedure PositionPanels(const aProductLine: String);
    procedure GetAllData;
    function GetProductLineID(const aProductLine: String): integer;
    procedure ViewPOs(const aProductLine: String);
    procedure ViewOperations(const aProductLine: String);
    procedure FilterOPSFollowUps(const aProductLineID: integer; aProductLine: string);
    procedure ViewWOs;
    function GetPOCount(const aJobID, aProductLineID: integer): integer;
    function GetWOCount(const aJobID, aProductLineID: integer): integer;
    function GetPICount(const aJobID, aProductLineID: integer): integer;
    function CalcBidPricePerLF(const aPrice, aLF: real): real;
  public
    { Public declarations }
    property JobID: Integer read FJobID write SetJobID;
    property UserID: String read FUserID write SetUserID;
    property ShowCabinets: Boolean read FShowCabinets write FShowCabinets;
    property ShowAppliance: Boolean read FShowAppliance write FShowAppliance;
    property ShowCounterTop: Boolean read FShowCounterTop
      write FShowCounterTop;
    property ShowDesign: Boolean read FShowDesign write FShowDesign;
    property ShowWindow: Boolean read FShowWindow write FShowWindow;
    property ShowFloor: Boolean read FShowFloor write FShowFloor;
    property ShowTile: Boolean read FShowTile write FShowTile;
    property ShowWood: Boolean read FShowWood write FShowWood;
    property ShowCarpet: Boolean read FShowCarpet write FShowCarpet;
    property AccountManager: Boolean read FAccountManager write SetAccountManager;
    property Operations: Boolean read FOperations write FOperations;
    property Sales: Boolean read FSales write FSales;
  end;

var
  frmProductLines: TfrmProductLines;

implementation

{$R *.dfm}

uses udmProductLines, ufrmJobContactList, ufrmCloseOut,
  ufrmLeadsDataEntry, udmSolidSurfaceTracking, ufrmShowroomMeetings,
  ufrmProductFinalized, ufrmOperationsJobSchedule,
  ufrmSolidSurfaceFinalized, ufrmCabExpectedDelvDate, ufrmFloorFinalized,
  ufrmWindowCoveringFinalized, ufrmSelectProductLineBids,
  ufrmJobPurchaseOrders, ufrmDesignFinalized, ufrmAcctManagerChangeLog,
  ufrmJobLeadInformation, ufrmShowEmailInfo, udmGasBinder, ufrmLeadJobRequirements,
  ufrmChangelogContractorJobStatus, ufrmBidSoldBreakdown, ufrmTileFinalized,
  ufrmWoodFinalized, ufrmCarpetFinalized, ufrmSelectFloorLineBids,
  ufrmFloorBidSoldFinalized, ufrmOperationDEF, ufrmProductPurchaseOrders,
  ugasBinder, ufrmProductWorkOrders, ufrmApplianceBidSoldFinalized,
  ufrmProductReworks, ufrmWindowBidSoldFinalized, ufrmProductMeasure,
  ufrmProductGFC, ufrmChangeLogSpecHome, ufrmProductLineBids,
  ufrmCabinetBid, ufrmProjectRevisionTracking, ufrmJobFolderLinkDEF,
  ufrmCabinetWorkOrders, ufrmChangelogTargetGreenFolderDate;

procedure TfrmProductLines.acCancelExecute(Sender: TObject);
begin
  CancelData;
  tvFollowUps.OptionsView.DataRowHeight := 0;
end;

procedure TfrmProductLines.acSaveExecute(Sender: TObject);
begin
  ToolBar1.SetFocus;
  SaveData;
  tvFollowUps.OptionsView.DataRowHeight := 0;
end;

procedure TfrmProductLines.AddApplianceProvider(const aVendor: String);
begin
  updAddApplianceProvider.Parameters.ParamByName('VendorName').Value := aVendor;
  updAddApplianceProvider.Execute;
  qryApplianceProvider.Close;
  qryApplianceProvider.Open;
end;

procedure TfrmProductLines.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    ((datJobInfo.Active) and (datJobInfo.State in dsEditModes)) or
    ((datProjectData.Active) and (datProjectData.State in dsEditModes)) or
    ((datProductLineBids.Active) and (datProductLineBids.State in [dsInsert, dsEdit])) or
    ((datAppliance.Active) and (datAppliance.State in [dsInsert, dsEdit])) or
    ((datCounterTop.Active) and (datCounterTop.State in [dsInsert, dsEdit])) or
    ((datFollowUp.Active) and (datFollowUp.State in [dsInsert, dsEdit])) or
    ((datOPSFollowUps.Active) and (datOPSFollowUps.State in [dsInsert, dsEdit])) or
    ((datCabinet.Active) and (datCabinet.State in [dsInsert, dsEdit])) or
    ((datDesign.Active) and (datDesign.State in [dsInsert, dsEdit])) or
    ((datWindow.Active) and (datWindow.State in [dsInsert, dsEdit])) or
    ((datFloor.Active) and (datFloor.State in [dsInsert, dsEdit])) or
    ((datTile.Active) and (datTile.State in [dsInsert, dsEdit])) or
    ((datWood.Active) and (datWood.State in [dsInsert, dsEdit])) or
    ((datCarpet.Active) and (datCarpet.State in [dsInsert, dsEdit])) or
    ((datApplianceDelivery.Active) and (datApplianceDelivery.State in [dsInsert, dsEdit])) or
    ((datPCJobDataCustomProcess.Active) and (datPCJobDataCustomProcess.State in [dsInsert, dsEdit])) or
    ((datProductionProcess.Active) and (datProductionProcess.State in [dsInsert, dsEdit])) or
    ((datJobFieldMeasure.Active) and (datJobFieldMeasure.State in [dsInsert, dsEdit]));

  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmProductLines.ApplianceLockdown;
begin
  btnAppViewPO.Enabled := HasApplianceBid;

//  btnFinalizeAppliance.Visible := (btnAdmin.Down or FAllowAppliance) and
//    FShowAppliance and not(FShowCounterTop and FShowDesign and FShowFloor and
//    FShowWindow);

  edtAppRequestBid.Enabled := datProductLineBids.FieldByName('RequestApplianceBid').AsBoolean = False;
  edtNoAppBidReasonID.Enabled := datProductLineBids.FieldByName('RequestApplianceBid').AsBoolean = False;
  // edtApplianceBidComment.Enabled := datProductLineBids.FieldByName('RequestApplianceBid').AsBoolean = False;
  edtApplianceBidComment.Properties.ReadOnly := datProductLineBids.FieldByName('RequestApplianceBid').AsBoolean = True;
  if edtApplianceBidComment.Properties.ReadOnly then
    edtApplianceBidComment.Style.Color := clbtnFace
  else
    edtApplianceBidComment.Style.Color := clWindow;

  mAppDescription.Enabled := HasApplianceBid;
//  edtAppSalesProbability.Enabled := HasApplianceBid;
//  edtAppPriceScheduleID.Enabled := HasApplianceBid;
  edtAppServicesProvidedID.Enabled := HasApplianceBid;

//  edtAppSoldDate.Enabled := HasApplianceBid and IsAdmin;
//  edtAppBidRevision.Enabled := HasApplianceBid and IsAdmin;
//  edtAppSoldAmount.Enabled := HasApplianceBid and IsAdmin;

//  edtAppFinalizedDate.Enabled := HasApplianceBid and
//    (IsAdmin or (FAllowAppliance and datAppliance.FieldByName('Finalized_Date').IsNull));
//
//  edtAppSoldRevision.Enabled := HasApplianceBid and
//    (IsAdmin or (FAllowAppliance and datAppliance.FieldByName('Sold_Revision').IsNull));
//
//  edtAppFinalizedAmount.Enabled := HasApplianceBid and
//    (IsAdmin or (FAllowAppliance and datAppliance.FieldByName('Finalized_Amount').IsNull));

//  edtAppDeliveryInstallScheduled.Enabled := HasApplianceBid and IsAdmin;

//  edtAppOrderNumber.Enabled := False;
//
//  edtAppOrderDate.Enabled := HasApplianceBid and
//    (IsAdmin or (FAllowAppliance and datAppliance.FieldByName('Ordered_Date').IsNull));
//
//  edtAppRequestDate.Enabled := HasApplianceBid and
//    (IsAdmin or (FAllowAppliance and datAppliance.FieldByName('Order_Requested_Date').IsNull));
//
//  edtAppAvailableDate.Enabled := HasApplianceBid and
//    (IsAdmin or (FAllowAppliance and datAppliance.FieldByName('Order_Available_Date').IsNull));
//
//  edtAppSiteInspection.Enabled := HasApplianceBid and
//    (IsAdmin or (FAllowAppliance and datAppliance.FieldByName('SiteInspection_Scheduled').IsNull));
//
//  edtAppSiteInspectionComplete.Enabled := HasApplianceBid and
//    (IsAdmin or (FAllowAppliance and datAppliance.FieldByName('SiteInspection_Complete').IsNull));
//
//  edtAppSiteIssuesNum.Enabled := HasApplianceBid and
//    (IsAdmin or (FAllowAppliance and datAppliance.FieldByName('SiteIssues_Count').IsNull));
//
//  edtAppSiteIssuesSent.Enabled := HasApplianceBid and
//    (IsAdmin or (FAllowAppliance and datAppliance.FieldByName('SiteIssues_Sent').IsNull));
//
//  edtAppSiteIssuesComplete.Enabled := HasApplianceBid and
//    (IsAdmin or (FAllowAppliance and datAppliance.FieldByName('SiteIssues_Complete').IsNull));
//
//  edtAppDeliveryInstallDate.Enabled := HasApplianceBid and
//    (IsAdmin or (FAllowAppliance and datAppliance.FieldByName('DeliveryInstall_Scheduled').IsNull));

//  edtAppDeliveryInstallComplete.Enabled := HasApplianceBid and
//    (IsAdmin or (FAllowAppliance and datAppliance.FieldByName('DeliveryInstall_Complete').IsNull));

//  edtAppDelInstallInspComplete.Enabled := HasApplianceBid and
//    (IsAdmin or (FAllowAppliance and datAppliance.FieldByName('InstallInspected_Complete').IsNull));
//
//  edtAppDepositInvoiced.Enabled := False;
//  edtAppDepositReceived.Enabled := False;
//  edtAppPreBillSent.Enabled := False;
//  edtAppFinalInvoice.Enabled := False;
//  edtAppClosedByPayment.Enabled := False;
//  edtAppClosedByPaymentUser.Enabled := False;
//  edtAppClosedByPaymentDate.Enabled := False;
//  edtAppDeliveryInstallComments.Enabled := False;

//  edtAppRequestedDate.Enabled := HasApplianceBid and
//    (IsAdmin or datAppliance.FieldByName('Requested_Date').IsNull);

//  edtAppCompleteDate.Enabled := HasApplianceBid and
//    (IsAdmin or (datAppliance.FieldByName('Complete_Date').IsNull and
//    not(datAppliance.FieldByName('Requested_Date').IsNull)));

//  edtAppBidSentDate.Enabled := HasApplianceBid and
//    (IsAdmin or (datAppliance.FieldByName('BidSent_Date').IsNull and
//    not(datAppliance.FieldByName('Requested_Date').IsNull) and
//    not(datAppliance.FieldByName('Complete_Date').IsNull)));

//  edtAppBidSentAmount.Enabled := HasApplianceBid and
//    (IsAdmin or (datAppliance.FieldByName('BidSent_Amount').IsNull and
//    not(datAppliance.FieldByName('Requested_Date').IsNull)));
end;

procedure TfrmProductLines.btnArcitectClick(Sender: TObject);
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
        frmLeadsDataEntry.sSentContractor := cbArchitect.Text;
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

procedure TfrmProductLines.btnBidsClick(Sender: TObject);
var
  frmSelectProductLineBids: TfrmSelectProductLineBids;
begin
  Screen.Cursor := crSQLWait;
  frmSelectProductLineBids := TfrmSelectProductLineBids.Create(Self);
  try
    frmSelectProductLineBids.JobID := FJobID;
    frmSelectProductLineBids.UserID := FUserID;
    frmSelectProductLineBids.RequiredMode := True;
    frmSelectProductLineBids.ShowAppliance := True;
    frmSelectProductLineBids.ShowCounterTop := True;
    frmSelectProductLineBids.ShowDesign := True;
    frmSelectProductLineBids.ShowFloor := True;
//    frmSelectProductLineBids.ShowTile := True;
//    frmSelectProductLineBids.ShowWood := True;
//    frmSelectProductLineBids.ShowCarpet := True;
    frmSelectProductLineBids.ShowWindow := True;
    frmSelectProductLineBids.ContractorID := FContractorID;
    frmSelectProductLineBids.ShowModal;
  finally
    frmSelectProductLineBids.Release;
    GetAllData;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductLines.btnCloseOutClick(Sender: TObject);
var
  frmCloseOut: TfrmCloseOut;
begin
  Screen.Cursor := crHourglass;

  if (datJobInfo.State in dsEditModes) or
    (datProjectData.State in dsEditModes) or
    (datProductLineBids.State in dsEditModes) or
    (datAppliance.State in dsEditModes) or
    (datCounterTop.State in dsEditModes) or
    (datFollowUp.State in dsEditModes) or
    (datOPSFollowUps.State in dsEditModes) or
    (datCabinet.State in dsEditModes) or
    (datDesign.State in dsEditModes) or
    (datWindow.State in dsEditModes) or
    (datFloor.State in dsEditModes) or
    (datTile.State in dsEditModes) or
    (datWood.State in dsEditModes) or
    (datCarpet.State in dsEditModes) or
    (datJobFieldMeasure.State in dsEditModes) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes)
    then
      SaveData
    else
      CancelData;
  end;

  try
    frmCloseOut := TfrmCloseOut.Create(Self);
    frmCloseOut.JobID := FJobID;
    frmCloseOut.ShowCabinets := Self.ShowCabinets;
    frmCloseOut.ShowAppliance := Self.ShowAppliance;
    frmCloseOut.ShowCounterTop := Self.ShowCounterTop;
    frmCloseOut.ShowFloor := Self.ShowFloor;
    frmCloseOut.ShowTile := (Self.ShowFloor) or (Self.ShowTile);
    frmCloseOut.ShowWood := (Self.ShowFloor) or (Self.ShowWood);
    frmCloseOut.ShowCarpet := (Self.ShowFloor) or (Self.ShowCarpet);
    frmCloseOut.ShowDesign := Self.ShowDesign;
    frmCloseOut.ShowWindow := Self.ShowWindow;
    frmCloseOut.AccountManager := Self.AccountManager;
    frmCloseOut.UserID := FUserID;
    frmCloseOut.IsAdmin := IsSupervisor;
    frmCloseOut.Production := FProduction;
    frmCloseOut.ShowModal;
  finally
    frmCloseOut.Release;
    GetAllData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductLines.btnContractorClick(Sender: TObject);
var
  sProductLine: String;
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

      if FAccountManager then
        sProductLine := 'AccountManager'
      else
        sProductLine := FProductLine;

      with frmLeadsDataEntry do
      begin
        frmLeadsDataEntry.SelectedContractor := cbContractor.Text;
        frmLeadsDataEntry.iContractorID := datJobInfo.FieldByName('ContractorID').AsInteger;
        frmLeadsDataEntry.sContractor := cbContractor.Text;
        frmLeadsDataEntry.ProductLine := sProductLine;
        frmLeadsDataEntry.AsBusiness := 'Contractor';
        frmLeadsDataEntry.ShowModal;
      end;
    finally
      FreeAndNil(frmLeadsDataEntry);
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductLines.btnCPMeasureClick(Sender: TObject);
var
  frmProductMeasure: TfrmProductMeasure;
begin
  Screen.Cursor := crSQLWait;
  try
    frmProductMeasure := TfrmProductMeasure.Create(Self);
    frmProductMeasure.JobID := FJobID;
    frmProductMeasure.ProductID := datCarpet.FieldByName('ID').AsInteger;
    frmProductMeasure.ProductLineID := 7;
    frmProductMeasure.UserID := FUserID;
    frmProductMeasure.ShowModal;
  finally
    frmProductMeasure.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductLines.btnCPOperationsClick(Sender: TObject);
begin
  ViewOperations('Carpet');
end;

procedure TfrmProductLines.btnCPViewPOClick(Sender: TObject);
begin
  ViewPOs('Carpet');
end;

procedure TfrmProductLines.btnCttGFCClick(Sender: TObject);
var
  frmProductGFC: TfrmProductGFC;
begin
  Screen.Cursor := crSQLWait;
  try
    frmProductGFC := TfrmProductGFC.Create(Self);
    frmProductGFC.JobID := FJobID;
    frmProductGFC.ProductID := datCounterTop.FieldByName('ID').AsInteger;
    frmProductGFC.ProductLineID := 3;
    frmProductGFC.UserID := FUserID;
    frmProductGFC.ShowModal;
  finally
    frmProductGFC.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductLines.btnCttMeasureClick(Sender: TObject);
var
  frmProductMeasure: TfrmProductMeasure;
begin
  Screen.Cursor := crSQLWait;
  try
    frmProductMeasure := TfrmProductMeasure.Create(Self);
    frmProductMeasure.JobID := FJobID;
    frmProductMeasure.ProductID := datCounterTop.FieldByName('ID').AsInteger;
    frmProductMeasure.ProductLineID := 3;
    frmProductMeasure.UserID := FUserID;
    frmProductMeasure.ShowModal;
  finally
    frmProductMeasure.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductLines.btnCttOperationsClick(Sender: TObject);
begin
  ViewOperations('Solid');
end;

procedure TfrmProductLines.btnDesignerClick(Sender: TObject);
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
        frmLeadsDataEntry.sSentContractor := cbDesigner.Text;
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

procedure TfrmProductLines.btnFLBidEntryClick(Sender: TObject);
var
  frmFloorBidSoldFinalized: TfrmFloorBidSoldFinalized;
begin
  SaveData;

  Screen.Cursor := crSQLWait;
  frmFloorBidSoldFinalized := TfrmFloorBidSoldFinalized.Create(Self);
  try
    frmFloorBidSoldFinalized.JobID := FJobID;
    frmFloorBidSoldFinalized.UserID := FUserID;
    frmFloorBidSoldFinalized.ShowSold := True;
    frmFloorBidSoldFinalized.IsAdmin := IsSuperVisor;
    frmFloorBidSoldFinalized.ShowModal;
  finally
    frmFloorBidSoldFinalized.Release;
    GetAllData;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductLines.btnFLFinalEntryClick(Sender: TObject);
var
  frmFloorBidSoldFinalized: TfrmFloorBidSoldFinalized;
begin
  SaveData;
  Screen.Cursor := crSQLWait;
  frmFloorBidSoldFinalized := TfrmFloorBidSoldFinalized.Create(Self);
  try
    frmFloorBidSoldFinalized.JobID := FJobID;
    frmFloorBidSoldFinalized.UserID := FUserID;
    frmFloorBidSoldFinalized.ShowFinalized := True;
    frmFloorBidSoldFinalized.IsAdmin := IsSuperVisor;
    frmFloorBidSoldFinalized.ShowModal;
  finally
    frmFloorBidSoldFinalized.Release;
    GetAllData;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductLines.btnViewJobScheduleClick(Sender: TObject);
var
  frmOperationsJobSchedule : TfrmOperationsJobSchedule;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  frmOperationsJobSchedule := TfrmOperationsJobSchedule.Create(self);
  try
    frmOperationsJobSchedule.JobID := FJobID;
    frmOperationsJobSchedule.ProjectID := datJobInfo.FieldByName('ProjectID').AsInteger;
    frmOperationsJobSchedule.UserID := FUserID;
    frmOperationsJobSchedule.ShowModal;
  finally
    frmOperationsJobSchedule.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductLines.btnViewPIClick(Sender: TObject);
var
  frmProductReWorks: TfrmProductReworks;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  frmProductReWorks := TfrmProductReWorks.Create(self);
  try
    frmProductReWorks.JobID := FJobID;
    frmProductReWorks.ProductLineID := FProductLineID;
    frmProductReWorks.UserID := gasBinder.UserID;
    frmProductReWorks.ShowModal;
  finally
    frmProductReworks.Release;
    btnViewPI.Caption := 'View/Add Process Improve. ('+IntToStr(GetPICount(FJobID, FProductLineID))+')';
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductLines.btnViewPOClick(Sender: TObject);
begin
  ViewPOs(FProductLine);
end;

procedure TfrmProductLines.btnViewWOClick(Sender: TObject);
begin
  ViewWOs;
end;

procedure TfrmProductLines.btnWCBidEntryClick(Sender: TObject);
var
  frmWindowBidSoldFinalized: TfrmWindowBidSoldFinalized;
begin
  SaveData;

  Screen.Cursor := crSQLWait;
  frmWindowBidSoldFinalized := TfrmWindowBidSoldFinalized.Create(Self);
  try
    frmWindowBidSoldFinalized.JobID := FJobID;
    frmWindowBidSoldFinalized.UserID := FUserID;
    frmWindowBidSoldFinalized.ShowBid := True;
    frmWindowBidSoldFinalized.IsAdmin := IsSuperVisor;
    frmWindowBidSoldFinalized.ShowModal;
  finally
    frmWindowBidSoldFinalized.Release;
    GetAllData;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductLines.btnWCGFCClick(Sender: TObject);
var
  frmProductGFC: TfrmProductGFC;
begin
  Screen.Cursor := crSQLWait;
  try
    frmProductGFC := TfrmProductGFC.Create(Self);
    frmProductGFC.JobID := FJobID;
    frmProductGFC.ProductID := datAppliance.FieldByName('ID').AsInteger;
    frmProductGFC.ProductLineID := 8;
    frmProductGFC.UserID := FUserID;
    frmProductGFC.ShowModal;
  finally
    frmProductGFC.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductLines.btnWCMeasureClick(Sender: TObject);
var
  frmProductMeasure: TfrmProductMeasure;
begin
  Screen.Cursor := crSQLWait;
  try
    frmProductMeasure := TfrmProductMeasure.Create(Self);
    frmProductMeasure.JobID := FJobID;
    frmProductMeasure.ProductID := datWindow.FieldByName('ID').AsInteger;
    frmProductMeasure.ProductLineID := 8;
    frmProductMeasure.UserID := FUserID;
    frmProductMeasure.ShowModal;
  finally
    frmProductMeasure.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductLines.btnWCOperationsClick(Sender: TObject);
begin
  ViewOperations('Window');
end;

procedure TfrmProductLines.btnWCViewPOClick(Sender: TObject);
begin
  ViewPOs('Window');
end;

procedure TfrmProductLines.btnWDMeasureClick(Sender: TObject);
var
  frmProductMeasure: TfrmProductMeasure;
begin
  Screen.Cursor := crSQLWait;
  try
    frmProductMeasure := TfrmProductMeasure.Create(Self);
    frmProductMeasure.JobID := FJobID;
    frmProductMeasure.ProductID := datWood.FieldByName('ID').AsInteger;
    frmProductMeasure.ProductLineID := 6;
    frmProductMeasure.UserID := FUserID;
    frmProductMeasure.ShowModal;
  finally
    frmProductMeasure.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductLines.btnWDOperationsClick(Sender: TObject);
begin
  ViewOperations('Wood');
end;

procedure TfrmProductLines.btnWDViewPOClick(Sender: TObject);
begin
  ViewPOs('Wood');
end;

procedure TfrmProductLines.btvTLSummaryEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmProductLines.btnAppSoldEntryClick(Sender: TObject);
var
  frmApplianceBidSoldFinalized : TfrmApplianceBidSoldFinalized;
begin
  SaveData;
  Screen.Cursor := crSQLWait;
  frmApplianceBidSoldFinalized := TfrmApplianceBidSoldFinalized.Create(Self);
  try
    frmApplianceBidSoldFinalized.JobID := FJobID;
    frmApplianceBidSoldFinalized.UserID := FUserID;
    frmApplianceBidSoldFinalized.ShowSold := True;
    frmApplianceBidSoldFinalized.IsAdmin := IsSuperVisor;
    frmApplianceBidSoldFinalized.ShowModal;
  finally
    frmApplianceBidSoldFinalized.Release;
    GetAllData;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductLines.btnAppFinalEntryClick(Sender: TObject);
var
  frmApplianceBidSoldFinalized: TfrmApplianceBidSoldFinalized;
begin
  SaveData;
  Screen.Cursor := crSQLWait;
  frmApplianceBidSoldFinalized := TfrmApplianceBidSoldFinalized.Create(Self);
  try
    frmApplianceBidSoldFinalized.JobID := FJobID;
    frmApplianceBidSoldFinalized.UserID := FUserID;
    frmApplianceBidSoldFinalized.ShowFinalized := True;
    frmApplianceBidSoldFinalized.IsAdmin := IsSuperVisor;
    frmApplianceBidSoldFinalized.ShowModal;
  finally
    frmApplianceBidSoldFinalized.Release;
    GetAllData;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductLines.btnAppGFCClick(Sender: TObject);
var
  frmProductGFC: TfrmProductGFC;
begin
  Screen.Cursor := crSQLWait;
  try
    frmProductGFC := TfrmProductGFC.Create(Self);
    frmProductGFC.JobID := FJobID;
    frmProductGFC.ProductID := datAppliance.FieldByName('ID').AsInteger;
    frmProductGFC.ProductLineID := 2;
    frmProductGFC.UserID := FUserID;
    frmProductGFC.ShowModal;
  finally
    frmProductGFC.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductLines.btnAppBidEntryClick(Sender: TObject);
var
  frmApplianceBidSoldFinalized: TfrmApplianceBidSoldFinalized;
begin
  SaveData;

  Screen.Cursor := crSQLWait;
  frmApplianceBidSoldFinalized := TfrmApplianceBidSoldFinalized.Create(Self);
  try
    frmApplianceBidSoldFinalized.JobID := FJobID;
    frmApplianceBidSoldFinalized.UserID := FUserID;
    frmApplianceBidSoldFinalized.ShowBid := True;
    frmApplianceBidSoldFinalized.IsAdmin := IsSuperVisor;
    frmApplianceBidSoldFinalized.ShowModal;
  finally
    frmApplianceBidSoldFinalized.Release;
    GetAllData;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductLines.btnAppOperationsClick(Sender: TObject);
begin
  ViewOperations('Appliance');
end;

procedure TfrmProductLines.btnAppViewPOClick(Sender: TObject);
begin
  ViewPOs('Appliance');
end;

procedure TfrmProductLines.btnFlooringClick(Sender: TObject);
var
  frmSelectFloorLineBids: TfrmSelectFloorLineBids;
begin
  Screen.Cursor := crSQLWait;
  frmSelectFloorLineBids := TfrmSelectFloorLineBids.Create(Self);
  try
    frmSelectFloorLineBids.JobID := FJobID;
    frmSelectFloorLineBids.UserID := FUserID;
    frmSelectFloorLineBids.RequiredMode := True;
    frmSelectFloorLineBids.ShowTile := True;
    frmSelectFloorLineBids.ShowWood := True;
    frmSelectFloorLineBids.ShowCarpet := True;
    frmSelectFloorLineBids.ShowModal;
  finally
    frmSelectFloorLineBids.Release;
    GetAllData;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductLines.btnFLSoldEntryClick(Sender: TObject);
var
  frmFloorBidSoldFinalized: TfrmFloorBidSoldFinalized;
begin
  SaveData;
  Screen.Cursor := crSQLWait;
  frmFloorBidSoldFinalized := TfrmFloorBidSoldFinalized.Create(Self);
  try
    frmFloorBidSoldFinalized.JobID := FJobID;
    frmFloorBidSoldFinalized.UserID := FUserID;
    frmFloorBidSoldFinalized.ShowSold := True;
    frmFloorBidSoldFinalized.IsAdmin := IsSuperVisor;
    frmFloorBidSoldFinalized.ShowModal;
  finally
    frmFloorBidSoldFinalized.Release;
    GetAllData;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductLines.btnJobLeadClick(Sender: TObject);
var
  frmJobLeadInformation: TfrmJobLeadInformation;
begin
  SaveData;
  frmJobLeadInformation := TfrmJobLeadInformation.Create(self);
  try
    frmJobLeadInformation.JobID := FJobID;
    frmJobLeadInformation.UserID := FUserID;
    frmJobLeadInformation.IsAdmin := IsSupervisor;
    frmJobLeadInformation.ShowModal;
  finally
    frmJobLeadInformation.Release;
  end;
  GetAllData;
end;

procedure TfrmProductLines.btnJobFolderLinkClick(Sender: TObject);
begin
  ShellExecute(Handle, 'open', PChar(datJobInfo.FieldByName('JobFolderLink').AsString), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmProductLines.btnJobFolderLinkMouseDown(Sender: TObject;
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

procedure TfrmProductLines.btnLeadCompleteClick(Sender: TObject);
var
  frmLeadJobRequirements: TfrmLeadJobRequirements;
begin
  if FJobClosed then
  begin
    MessageDlg('This Job is Closed.', mtInformation, [mbOK], 0);
    exit;
  end;

  SaveData;
  frmLeadJobRequirements := TfrmLeadJobRequirements.Create(self);
  try
    frmLeadJobRequirements.JobID := FJobID;
    frmLeadJobRequirements.UserID := FUSerID;
    frmLeadJobRequirements.IsAdmin := IsSupervisor;
    frmLeadJobRequirements.ShowModal;
  finally
    frmLeadJobRequirements.Release;
    GetAllData;
  end;
end;

procedure TfrmProductLines.btnAppMeasureClick(Sender: TObject);
var
  frmProductMeasure: TfrmProductMeasure;
begin
  SaveData;
  Screen.Cursor := crSQLWait;
  try
    frmProductMeasure := TfrmProductMeasure.Create(Self);
    frmProductMeasure.JobID := FJobID;
    frmProductMeasure.ProductID := datAppliance.FieldByName('ID').AsInteger;
    frmProductMeasure.ProductLineID := 2;
    frmProductMeasure.UserID := FUserID;
    frmProductMeasure.ShowModal;
  finally
    frmProductMeasure.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductLines.btnMeetingsClick(Sender: TObject);
var
  frmShowroomMeetings: TfrmShowroomMeetings;
begin
  Screen.Cursor := crSQLWait;
  try
    frmShowroomMeetings := TfrmShowroomMeetings.Create(Self);
    frmShowroomMeetings.JobID := FJobID;
    frmShowroomMeetings.ContractorID := FContractorID;
    frmShowroomMeetings.ShowModal;
  finally
    frmShowroomMeetings.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductLines.btnProductBidsPRDClick(Sender: TObject);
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

procedure TfrmProductLines.btnSSBidEntryClick(Sender: TObject);
var
  frmFloorBidSoldFinalized: TfrmFloorBidSoldFinalized;
begin
  SaveData;

  Screen.Cursor := crSQLWait;
  frmFloorBidSoldFinalized := TfrmFloorBidSoldFinalized.Create(Self);
  try
    frmFloorBidSoldFinalized.JobID := FJobID;
    frmFloorBidSoldFinalized.UserID := FUserID;
    frmFloorBidSoldFinalized.ShowBid := True;
    frmFloorBidSoldFinalized.IsAdmin := IsSuperVisor;
    frmFloorBidSoldFinalized.ShowModal;
  finally
    frmFloorBidSoldFinalized.Release;
    GetAllData;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductLines.btnSSFinalEntryClick(Sender: TObject);
var
  frmFloorBidSoldFinalized: TfrmFloorBidSoldFinalized;
begin
  SaveData;
  Screen.Cursor := crSQLWait;
  frmFloorBidSoldFinalized := TfrmFloorBidSoldFinalized.Create(Self);
  try
    frmFloorBidSoldFinalized.JobID := FJobID;
    frmFloorBidSoldFinalized.UserID := FUserID;
    frmFloorBidSoldFinalized.ShowFinalized := True;
    frmFloorBidSoldFinalized.IsAdmin := IsSuperVisor;
    frmFloorBidSoldFinalized.ShowModal;
  finally
    frmFloorBidSoldFinalized.Release;
    GetAllData;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductLines.btnSSSoldEntryClick(Sender: TObject);
var
  frmFloorBidSoldFinalized: TfrmFloorBidSoldFinalized;
begin
  SaveData;
  Screen.Cursor := crSQLWait;
  frmFloorBidSoldFinalized := TfrmFloorBidSoldFinalized.Create(Self);
  try
    frmFloorBidSoldFinalized.JobID := FJobID;
    frmFloorBidSoldFinalized.UserID := FUserID;
    frmFloorBidSoldFinalized.ShowSold := True;
    frmFloorBidSoldFinalized.IsAdmin := IsSuperVisor;
    frmFloorBidSoldFinalized.ShowModal;
  finally
    frmFloorBidSoldFinalized.Release;
    GetAllData;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductLines.btnSSViewPOClick(Sender: TObject);
begin
  ViewPOs('Solid');
end;

procedure TfrmProductLines.btnTLGFCClick(Sender: TObject);
var
  frmProductGFC: TfrmProductGFC;
begin
  Screen.Cursor := crSQLWait;
  try
    frmProductGFC := TfrmProductGFC.Create(Self);
    frmProductGFC.JobID := FJobID;
    frmProductGFC.ProductID := datTile.FieldByName('ID').AsInteger;
    frmProductGFC.ProductLineID := 5;
    frmProductGFC.UserID := FUserID;
    frmProductGFC.ShowModal;
  finally
    frmProductGFC.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductLines.btnTLMeasureClick(Sender: TObject);
var
  frmProductMeasure: TfrmProductMeasure;
begin
  Screen.Cursor := crSQLWait;
  try
    frmProductMeasure := TfrmProductMeasure.Create(Self);
    frmProductMeasure.JobID := FJobID;
    frmProductMeasure.ProductID := datTile.FieldByName('ID').AsInteger;
    frmProductMeasure.ProductLineID := 5;
    frmProductMeasure.UserID := FUserID;
    frmProductMeasure.ShowModal;
  finally
    frmProductMeasure.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductLines.btnTLOperationsClick(Sender: TObject);
begin
  ViewOperations('Tile');
end;

procedure TfrmProductLines.btnTLViewPOClick(Sender: TObject);
begin
  ViewPOs('Tile');
end;

procedure TfrmProductLines.btnAdminClick(Sender: TObject);
begin
  IsAdmin := btnAdmin.Down;

  cbArchitect.Enabled := IsAdmin;
  cbDesigner.Enabled := IsAdmin;

  CabinetLockdown;
  ApplianceLockdown;
  CounterTopLockdown;
  FlooringLockdown;
  TileLockdown;
  WoodLockdown;
  CarpetLockdown;
  DesignLockdown;
  WindowLockdown;

end;

procedure TfrmProductLines.CabinetLockdown;
begin
  cbContractor.Enabled := HasCabinets and
    (datJobInfo.FieldByName('Contractor').IsNull or IsAdmin);
  edtCustomerJobStatus.Enabled := True;
  cbArchitect.Enabled := HasCabinets and
    (datJobInfo.FieldByName('ArchitectID').IsNull or IsAdmin);
  cbDesigner.Enabled := HasCabinets and
    (datJobInfo.FieldByName('DesignerID').IsNull or IsAdmin);
  cbBidType.Enabled := HasCabinets and
    (datJobInfo.FieldByName('bidtype').IsNull or IsAdmin);

  edtCustomerExpectedDeliveryDate.Enabled := HasCabinets;

  edtCabAcctManager.Enabled := (IsAdmin);
  edtAppAcctManager.Enabled := (IsAdmin);
  edtSSAcctManager.Enabled := (IsAdmin);
  edtTLAcctManager.Enabled := (IsAdmin);
  edtWDAcctManager.Enabled := (IsAdmin);
  edtCPAcctManager.Enabled := (IsAdmin);
  edtDSAcctManager.Enabled := (IsAdmin);
  edtFLAcctManager.Enabled := (IsAdmin);
  edtWCAcctManager.Enabled := (IsAdmin);

  edtPLSalesRep.Enabled := HasCabinets and IsAdmin;

  edtCabSoldDate.Enabled := (IsAdmin);
  edtCabSoldAmount.Enabled := (IsAdmin);
  edtCabDesignDeposit.Enabled := (IsAdmin);
  cbDesignDeposit.Enabled := (IsAdmin);
  edtCabDesignDepositAmount.Enabled := (IsAdmin);

  edtCabBlackBook.Enabled := (IsAdmin);
  dbFinalMeasure.Enabled := (IsAdmin);
  edtSiteConcerns.Enabled := (IsAdmin);
  cbSiteConcerns.Enabled := (IsAdmin);
  dbDepositInvoiced.Enabled := (IsAdmin);
  dbDeposits.Enabled := (IsAdmin);
  dbFinalDraw.Enabled := (IsAdmin);
  dbFinalContract.Enabled := (IsAdmin);
  edtCustFinishApprove.Enabled := (IsAdmin);
  cbCustFinishApprove.Enabled := (IsAdmin);
  edtCustSuppliedMat.Enabled := (IsAdmin);
  cbCustSuppliedMat.Enabled := (IsAdmin);
end;

function TfrmProductLines.CalcBidPricePerLF(const aPrice, aLF: real): real;
begin
  Result := 0;
  if (aLF = 0) or (aPrice = 0) then
  else
    Result := aPrice / aLF;
end;

procedure TfrmProductLines.CalculateAppTargetDelivery;
var
  fDays: real;
  dtDeliveryDate: TDateTime;
begin
  edtAppTargetDelivery.Clear;
  if not(datAppliance.Active) or
    (datAppliance.FieldByName('WeeksFromCabDelvToAppDelv').AsFloat = 0) then exit;

  fDays := Ceil(datAppliance.FieldByName('WeeksFromCabDelvToAppDelv').AsFloat * 7);

  if datJobInfo.FieldByName('Committed_Delivery_Date').IsNull and
    datJobInfo.FieldByName('Customer_Expected_Delivery').IsNull then
  else
  begin
    if not(datJobInfo.FieldByName('Committed_Delivery_Date').IsNull) then
      dtDeliveryDate := datJobInfo.FieldByName('Committed_Delivery_Date').AsDateTime
    else if not(datJobInfo.FieldByName('Customer_Expected_Delivery').IsNull)
    then
      dtDeliveryDate := datJobInfo.FieldByName('Customer_Expected_Delivery').AsDateTime;

    edtAppTargetDelivery.Date := IncDay(dtDeliveryDate, Round(fDays));
  end;
end;

procedure TfrmProductLines.CancelData;
begin
  if (datJobInfo.State in dsEditModes) then datJobInfo.Cancel;
  if (datProjectData.State in dsEditModes) then datProjectData.Cancel;
  if (datProductLineBids.State in dsEditModes) then datProductLineBids.Cancel;
  if (datAppliance.State in dsEditModes) then datAppliance.Cancel;
  if (datCounterTop.State in dsEditModes) then datCounterTop.Cancel;
  if (datFollowUp.State in dsEditModes) then datFollowUp.Cancel;
  if (datOPSFollowUps.State in dsEditModes) then datOPSFollowUps.Cancel;
  if (datCabinet.State in dsEditModes) then datCabinet.Cancel;
  if (datDesign.State in dsEditModes) then datDesign.Cancel;
  if (datWindow.State in dsEditModes) then datWindow.Cancel;
  if (datFloor.State in dsEditModes) then datFloor.Cancel;
  if (datTile.State in dsEditModes) then datTile.Cancel;
  if (datWood.State in dsEditModes) then datWood.Cancel;
  if (datCarpet.State in dsEditModes) then datCarpet.Cancel;
  if (datPCJobDataCustomProcess.State in dsEditModes) then datPCJobDataCustomProcess.Cancel;
  if (datApplianceDelivery.State in dsEditModes) then datApplianceDelivery.Cancel;
  if (datProductionProcess.State in dsEditModes) then datProductionProcess.Cancel;
  if (datJobFieldMeasure.State in dsEditModes) then datJobFieldMeasure.Cancel;

  ToolBar1.SetFocus;
  GetBillingContacts(FJobID);
  GetFieldMeasureInfo(FJobID);
  CalculateAppTargetDelivery;
end;

procedure TfrmProductLines.CarpetLockdown;
begin
  btnCPViewPO.Enabled := HasCarpetBid;

  edtRequestCarpetBid.Enabled := datProductLineBids.FieldByName('RequestCarpetBid').AsBoolean = False;
  edtNoFLBidReasonID.Enabled := datProductLineBids.FieldByName('RequestCarpetBid').AsBoolean = False;
  // edtCarpetBidComment.Enabled := datProductLineBids.FieldByName('RequestCarpetBid').AsBoolean = False;

  edtCarpetBidComment.Properties.ReadOnly := datProductLineBids.FieldByName('RequestCarpetBid').AsBoolean = True;
  if edtCarpetBidComment.Properties.ReadOnly then
    edtCarpetBidComment.Style.Color := clbtnFace
  else
    edtCarpetBidComment.Style.Color := clWindow;

  mCPDescription.Enabled := HasCarpetBid;
  edtCPServicesProvidedID.Enabled := HasCarpetBid;
end;

procedure TfrmProductLines.cbApplianceRequestBidPropertiesCloseUp
  (Sender: TObject);
begin
  edtNoAppBidReasonID.Enabled := edtAppRequestBid.Text = 'No';
  if edtAppRequestBid.Text = 'Yes' then
  begin
    edtNoAppBidReasonID.Clear;
  end;
end;

procedure TfrmProductLines.cbCounterTopRequestBidPropertiesCloseUp
  (Sender: TObject);
begin
  edtNoCttBidReasonID.Enabled := edtCttRequestBid.Text = 'No';
  if edtCttRequestBid.Text = 'Yes' then
  begin
    edtNoCttBidReasonID.Clear;
  end;
end;

procedure TfrmProductLines.ckReadyForMeasurePropertiesEditValueChanged(
  Sender: TObject);
var
  DS: TDataSet;
begin
  if not ckReadyForMeasure.Focused then Exit; // ignore changes that come from record navigation or loading

  DS := edtReadyForMeasureBy.DataBinding.DataSource.DataSet;
  if not (DS.State in dsEditModes) then DS.Edit;
  if ckReadyForMeasure.Checked then
  begin
    DS.FieldByName(edtReadyForMeasureBy.DataBinding.DataField).AsString := FUserID;
    DS.FieldByName(edtReadyForMeasureDate.DataBinding.DataField).AsDateTime := Now;
  end
  else
  begin
    DS.FieldByName(edtReadyForMeasureBy.DataBinding.DataField).Clear;
    DS.FieldByName(edtReadyForMeasureDate.DataBinding.DataField).Clear;
  end;
end;

procedure TfrmProductLines.Clear1Click(Sender: TObject);
var
  iRecordID: Integer;
  sRole: String;
begin
  iRecordID := tvJobContacts.Controller.SelectedRecords[0].RecordIndex;
  sRole := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsRoleType.Index));
  UpdateJobRole(sRole, FJobID);
  GetJobContacts(FJobID);
end;

procedure TfrmProductLines.CounterTopLockdown;
begin
  btnSSViewPO.Enabled := HasCounterTopBid;
  edtCttRequestBid.Enabled := datProductLineBids.FieldByName('RequestCounterTopBid').AsBoolean = False;
  edtNoCttBidReasonID.Enabled := datProductLineBids.FieldByName('RequestCounterTopBid').AsBoolean = False;
  edtCounterTopBidComment.Properties.ReadOnly := datProductLineBids.FieldByName('RequestCounterTopBid').AsBoolean = True;
  if edtCounterTopBidComment.Properties.ReadOnly then
    edtCounterTopBidComment.Style.Color := clbtnFace
  else
    edtCounterTopBidComment.Style.Color := clWindow;

  mCttDescription.Enabled := HasCounterTopBid;
  edtCttSalesProbability.Enabled := HasCounterTopBid;
  edtCttServicesProvidedID.Enabled := HasCounterTopBid;
end;

function TfrmProductLines.CurrentAppPriceScheduleID: integer;
begin
  Result := 0;
  qryAppCurrentPriceSchedule.Close;
  qryAppCurrentPriceSchedule.Open;
  if qryAppCurrentPriceSchedule.RecordCount = 1 then
    Result := qryAppCurrentPriceSchedule.FieldByName('ID').AsInteger;
  qryAppCurrentPriceSchedule.Close;
end;

function TfrmProductLines.CurrentCPPriceScheduleID: integer;
begin
  Result := 0;
  qryCPCurrentPriceSchedule.Close;
  qryCPCurrentPriceSchedule.Open;
  if qryCPCurrentPriceSchedule.RecordCount = 1 then
    Result := qryCPCurrentPriceSchedule.FieldByName('ID').AsInteger;
  qryCPCurrentPriceSchedule.Close;
end;

function TfrmProductLines.CurrentCttPriceScheduleID: integer;
begin
  Result := 0;
  qryCttCurrentPriceSchedule.Close;
  qryCttCurrentPriceSchedule.Open;
  if qryCttCurrentPriceSchedule.RecordCount = 1 then
    Result := qryCttCurrentPriceSchedule.FieldByName('ID').AsInteger;
  qryCttCurrentPriceSchedule.Close;
end;

function TfrmProductLines.CurrentTLPriceScheduleID: integer;
begin
  Result := 0;
  qryTLCurrentPriceSchedule.Close;
  qryTLCurrentPriceSchedule.Open;
  if qryTLCurrentPriceSchedule.RecordCount = 1 then
    Result := qryTLCurrentPriceSchedule.FieldByName('ID').AsInteger;
  qryTLCurrentPriceSchedule.Close;
end;

function TfrmProductLines.CurrentWDPriceScheduleID: integer;
begin
  Result := 0;
  qryWDCurrentPriceSchedule.Close;
  qryWDCurrentPriceSchedule.Open;
  if qryWDCurrentPriceSchedule.RecordCount = 1 then
    Result := qryWDCurrentPriceSchedule.FieldByName('ID').AsInteger;
  qryWDCurrentPriceSchedule.Close;
end;

procedure TfrmProductLines.edtTLAcctManagerEnter(Sender: TObject);
var
  frmAcctManagerChangeLog: TfrmAcctManagerChangeLog;
begin
  Screen.Cursor := crSQLWait;
  if datTile.State in [dsEdit, dsInsert] then datTile.Post;

  frmAcctManagerChangeLog := TfrmAcctManagerChangeLog.Create(self);
  try
    frmAcctManagerChangeLog.ContractorID := -1;
    frmAcctManagerChangeLog.UserID := FUserID;
    frmAcctManagerChangeLog.IsAdmin := btnAdmin.Down;
    frmAcctManagerChangeLog.JobID := FJobID;
    frmAcctManagerChangeLog.ProductLine := 'Tile';
    frmAcctManagerChangeLog.ShowModal;
  finally
    frmAcctManagerChangeLog.Release;
    GetTile(FJobID)
  end;

  Toolbar1.Setfocus;
  Screen.Cursor := crDefault
end;

procedure TfrmProductLines.edtTLBidSentDatePropertiesCloseUp(Sender: TObject);
begin
  if datTile.State in [dsEdit, dsInsert] then
  begin
    if Length(edtTLBidSentDate.Text) = 0 then
      datTile.FieldByName('BidSent_By').Clear
    else
      datTile.FieldByName('BidSent_By').AsString := FUserID;

    if datTile.FieldByName('PriceScheduleID').IsNull then
    begin
      datTile.FieldByName('PriceScheduleID').AsInteger := CurrentTLPriceScheduleID();
    end;
  end;
end;

procedure TfrmProductLines.datApplianceBeforePost(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('BidSent_Date').IsNull) then
  begin
    if DataSet.FieldByName('OriginalBid_Date').IsNull then
      DataSet.FieldByName('OriginalBid_Date').AsDateTime :=
        DataSet.FieldByName('BidSent_Date').AsDateTime;
  end;
end;

procedure TfrmProductLines.datApplianceDeliveryAfterPost(DataSet: TDataSet);
begin
  pnlContacts.Height := 198;
  pnlContacts.Height := 135;
  pnlDeliveryInfo.Visible := True;
  GetApplianceDeliveries(FApplianceID);
end;

procedure TfrmProductLines.datApplianceDeliveryNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('AppID').Asinteger := FApplianceID;
end;

procedure TfrmProductLines.datApplianceNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('LoggedIn_By').AsString := FUserID;
  DataSet.FieldByName('LoggedIn_Date').AsDateTime := Now;
  DataSet.FieldByName('AccountManagerID').AsInteger := datJobInfo.FieldByName('AccountManagerID').AsInteger;
end;

procedure TfrmProductLines.datCabinetAfterOpen(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('BidSubmitted').IsNull) then edtCusBidDate.Style.Color := clBtnFace;
  if not(DataSet.FieldByName('BidBy').IsNull) then edtCusCabBidBy.Style.Color := clBtnFace;
  if not(DataSet.FieldByName('bidamount').IsNull) then edtCusBidAmount.Style.Color := clBtnFace;
  if not(DataSet.FieldByName('LFbid').IsNull) then edtCusBidLF.Style.Color := clBtnFace;
end;

procedure TfrmProductLines.datCabinetNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmProductLines.datCarpetBeforePost(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('BidSent_Date').IsNull) then
  begin
    if DataSet.FieldByName('OriginalBid_Date').IsNull then
      DataSet.FieldByName('OriginalBid_Date').AsDateTime :=
        DataSet.FieldByName('BidSent_Date').AsDateTime;
  end;
end;

procedure TfrmProductLines.datCounterTopBeforePost(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('BidSent_Date').IsNull) then
  begin
    if DataSet.FieldByName('OriginalBid_Date').IsNull then
      DataSet.FieldByName('OriginalBid_Date').AsDateTime :=
        DataSet.FieldByName('BidSent_Date').AsDateTime;
  end;
end;

procedure TfrmProductLines.datDesignBeforePost(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('Finalized_Date').IsNull) then
  begin
    DataSet.FieldByName('DeliveryInstall_Complete').AsDateTime := DataSet.FieldByName('Finalized_Date').AsDateTime;
    DataSet.FieldByName('InstallInspected_Complete').AsDateTime := DataSet.FieldByName('Finalized_Date').AsDateTime;
  end;
end;

procedure TfrmProductLines.datDesignNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

function TfrmProductLines.DateBackDated(const aDate: TDateTime): Boolean;
begin
  Result := aDate < Date;
end;

procedure TfrmProductLines.datFollowUpAfterPost(DataSet: TDataSet);
begin
  updCustomTeamLog.Parameters.ParamByName('JobID').Value := DataSet.FieldByName('JobID_New').AsInteger;
  updCustomTeamLog.Parameters.ParamByName('Date').Value := DataSet.FieldByName('changeto').AsDateTime;
  updCustomTeamLog.Execute;

  qryAllFollowUps.Close;
  qryAllFollowUps.Parameters.ParamByName('JobID').Value := FJobID;
  qryAllFollowUps.Open;
end;

procedure TfrmProductLines.datFollowUpBeforePost(DataSet: TDataSet);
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

procedure TfrmProductLines.datFollowUpNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('datelogged').AsDateTime := Now;
  DataSet.FieldByName('userlogged').AsString := FUserID;

  if FOperations then
  begin
	  DataSet.FieldByName('FollowUpSource').AsString := 'OPS'
  end
  else
  begin
    if (ContainsText(FProductLine, 'Design Service')) then
    begin
      DataSet.FieldByName('FollowUpSource').AsString := 'DS'
    end
    else
    if (ContainsText(FProductLine, 'Manager')) then
    begin
      DataSet.FieldByName('FollowUpSource').AsString := 'AM'
    end
    else
    if (ContainsText(FProductLine, 'Solid Surface')) then
    begin
//      DataSet.FieldByName('FollowUpSource').AsString := 'CF'
      DataSet.FieldByName('FollowUpSource').AsString := 'SS'
    end
    else
    if (ContainsText(FProductLine, 'Floor')) then
    begin
      DataSet.FieldByName('FollowUpSource').AsString := 'CF'
    end
    else
    if (ContainsText(FProductLine, 'Tile')) then
    begin
//      DataSet.FieldByName('FollowUpSource').AsString := 'CF'
      DataSet.FieldByName('FollowUpSource').AsString := 'TL'
    end
    else
    if (ContainsText(FProductLine, 'Wood')) then
    begin
//      DataSet.FieldByName('FollowUpSource').AsString := 'CF'
      DataSet.FieldByName('FollowUpSource').AsString := 'WD'
    end
    else
    if (ContainsText(FProductLine, 'Carpet')) then
    begin
//      DataSet.FieldByName('FollowUpSource').AsString := 'CF'
      DataSet.FieldByName('FollowUpSource').AsString := 'CP'
    end
    else
    if (ContainsText(FProductLine, 'Appliance')) then
    begin
      DataSet.FieldByName('FollowUpSource').AsString := 'APP'
    end
    else
    if (ContainsText(FProductLine, 'Window Covering')) then
    begin
      DataSet.FieldByName('FollowUpSource').AsString := 'WC'
    end
    else
      DataSet.FieldByName('FollowUpSource').AsString := 'Cab';
  end;

  DataSet.FieldByName('JobID_New').AsInteger := FJobID;
  DataSet.FieldByName('JobID').AsString :=
    JobNumPart(datJobInfo.FieldByName('JobNum').AsString,datJobInfo.FieldByName('Part').AsString);
  DataSet.FieldByName('fielda').Value := 'FollowUp';
  DataSet.FieldByName('ProductType').Value := 'General Bid';
end;

procedure TfrmProductLines.datJobFieldMeasureAfterOpen(DataSet: TDataSet);
begin
  ckReadyForMeasure.Checked := DataSet.FieldByName('ReadyForMeasure').AsBoolean;
  ckReadyForSecondMeasure.Enabled := DataSet.FieldByName('SecondMeasureNeeded').AsBoolean;
end;

procedure TfrmProductLines.datJobFieldMeasureBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('ReadyForMeasure').AsBoolean := ckReadyForMeasure.Checked;
end;

procedure TfrmProductLines.datJobFieldMeasureNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmProductLines.datJobInfoAfterOpen(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('Customer_Expected_Delivery').IsNull) then
  begin
    if DataSet.FieldByName('Green_Folder_Completed').IsNull then
    begin
      qryCabLeadTime.Close;
      qryCabLeadTime.Parameters.ParamByName('JobID').Value :=
        DataSet.FieldByName('ID').AsInteger;
      qryCabLeadTime.Open;

      if qryCabLeadTime.FieldByName('LeadDiff').AsInteger < 0 then
        edtCustomerExpectedDeliveryDate.Style.Color := $008080FF
      else
      if (qryCabLeadTime.FieldByName('LeadDiff').AsInteger >= 0) and
          (qryCabLeadTime.FieldByName('LeadDiff').AsInteger < 1) then
        edtCustomerExpectedDeliveryDate.Style.Color := $000080FF
      else
      if (qryCabLeadTime.FieldByName('LeadDiff').AsInteger >= 1) and
          (qryCabLeadTime.FieldByName('LeadDiff').AsInteger < 2) then
        edtCustomerExpectedDeliveryDate.Style.Color := clYellow;

      qryCabLeadTime.Close;
    end;
  end;

  btnJobFolderLink.Enabled := Length(DataSet.FieldByName('JobFolderLink').AsString) > 0;

  FJobClosed := not(DataSet.FieldByName('BidResultDate').IsNull);
end;

procedure TfrmProductLines.datJobInfoBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('Contractor').AsString := cbContractor.Text;
end;

procedure TfrmProductLines.datOPSFollowUpsBeforePost(DataSet: TDataSet);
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

procedure TfrmProductLines.datOPSFollowUpsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProductLineID').AsInteger := GetProductLineID(FProductLine);
  DataSet.FieldByName('LoggedInDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedInBy').AsString := FUserID;
  DataSet.FieldByName('FollowUpSource').AsString := 'OPS';
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmProductLines.datPCJobDataCustomProcessNewRecord
  (DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmProductLines.datProjectDataNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmProductLines.datProductLineBidsAfterOpen(DataSet: TDataSet);
begin
  pnlApplianceAM.Visible := False;
  pnlSolidSurfaceAM.Visible := False;
  pnlFlooringAM.Visible := False;
  pnlTileAM.Visible := False;
  pnlWoodAM.Visible := False;
  pnlCarpetAM.Visible := False;
  pnlDesignServiceAM.Visible := False;
  pnlWindowCoveringAM.Visible := False;

  pnlWindowCoveringAM.Visible := (DataSet.FieldByName('RequestWindowBid').AsBoolean);
  pnlDesignServiceAM.Visible := (DataSet.FieldByName('RequestDesignBid').AsBoolean);
  pnlCarpetAM.Visible := (DataSet.FieldByName('RequestCarpetBid').AsBoolean);
  pnlWoodAM.Visible := (DataSet.FieldByName('RequestWoodBid').AsBoolean);
  pnlTileAM.Visible := (DataSet.FieldByName('RequestTileBid').AsBoolean);
  pnlFlooringAM.Visible := (DataSet.FieldByName('RequestFloorBid').AsBoolean);
  pnlSolidSurfaceAM.Visible := (DataSet.FieldByName('RequestCounterTopBid').AsBoolean);
  pnlApplianceAM.Visible := (DataSet.FieldByName('RequestApplianceBid').AsBoolean);
end;

procedure TfrmProductLines.datProductLineBidsBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('RequestApplianceBid').AsBoolean then
  begin
    DataSet.FieldByName('NoApplianceBidReasonID').Clear;
  end;
  if DataSet.FieldByName('RequestCounterTopBid').AsBoolean then
  begin
    DataSet.FieldByName('NoCounterTopBidReasonID').Clear;
  end;
  if DataSet.FieldByName('RequestDesignBid').AsBoolean then
  begin
    DataSet.FieldByName('NoDesignBidReasonID').Clear;
  end;
  if DataSet.FieldByName('RequestDesignBid').AsBoolean then
  begin
    DataSet.FieldByName('NoDesignBidReasonID').Clear;
  end;
  if DataSet.FieldByName('RequestFloorBid').AsBoolean then
  begin
    DataSet.FieldByName('NoFloorBidReasonID').Clear;
  end;
  if DataSet.FieldByName('RequestTileBid').AsBoolean then
  begin
    DataSet.FieldByName('NoTileBidReasonID').Clear;
  end;
  if DataSet.FieldByName('RequestWoodBid').AsBoolean then
  begin
    DataSet.FieldByName('NoWoodBidReasonID').Clear;
  end;
  if DataSet.FieldByName('RequestCarpetBid').AsBoolean then
  begin
    DataSet.FieldByName('NoCarpetBidReasonID').Clear;
  end;
end;

procedure TfrmProductLines.datProductLineBidsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmProductLines.datTileBeforePost(DataSet: TDataSet);
begin
//  if (DataSet.FieldByName('DeliveryInstall_Complete').IsNull) and
//    not(DataSet.FieldByName('InstallInspected_Complete').IsNull) then
//  begin
//    MessageDlg('Tile Must be Shipped first.', mtWarning, [mbOK], 0);
////    edtTLDeliveryInstallComplete.SetFocus;
//    abort;
//  end;

  if not(DataSet.FieldByName('BidSent_Date').IsNull) then
  begin
    if DataSet.FieldByName('OriginalBid_Date').IsNull then
      DataSet.FieldByName('OriginalBid_Date').AsDateTime :=
        DataSet.FieldByName('BidSent_Date').AsDateTime;
  end;
end;

procedure TfrmProductLines.datFloorBeforePost(DataSet: TDataSet);
begin
//  if (DataSet.FieldByName('DeliveryInstall_Complete').IsNull) and
//    not(DataSet.FieldByName('InstallInspected_Complete').IsNull) then
//  begin
//    MessageDlg('Flooring Must be Shipped first.', mtWarning, [mbOK], 0);
////    edtFLDeliveryInstallComplete.SetFocus;
//    abort;
//  end;

  if not(DataSet.FieldByName('BidSent_Date').IsNull) then
  begin
    if DataSet.FieldByName('OriginalBid_Date').IsNull then
      DataSet.FieldByName('OriginalBid_Date').AsDateTime :=
        DataSet.FieldByName('BidSent_Date').AsDateTime;
  end;
end;

procedure TfrmProductLines.datWindowBeforePost(DataSet: TDataSet);
begin
//  if not(DataSet.FieldByName('Finalized_Date').IsNull) and
//    (DataSet.FieldByName('Finalized_Amount').AsCurrency = 0) then
//  begin
//    MessageDlg('Please enter a Finalized Sales Amount.', mtWarning, [mbOK], 0);
////    edtWCFinalizedAmount.SetFocus;
//    abort;
//  end;
//
//  if not(DataSet.FieldByName('Sold_Amount').IsNull) and
//    (DataSet.FieldByName('Bid_Revision').IsNull) then
//  begin
//    MessageDlg('Please enter a Revision #.', mtWarning, [mbOK], 0);
////    edtWCBidRevision.SetFocus;
//    abort;
//  end;
//
//  if not(DataSet.FieldByName('Finalized_Amount').IsNull) and
//    (DataSet.FieldByName('Sold_Revision').IsNull) then
//  begin
//    MessageDlg('Please enter a Revision #.', mtWarning, [mbOK], 0);
////    edtWCSoldRevision.SetFocus;
//    abort;
//  end;

  if not(DataSet.FieldByName('BidSent_Date').IsNull) then
  begin
    if DataSet.FieldByName('OriginalBid_Date').IsNull then
      DataSet.FieldByName('OriginalBid_Date').AsDateTime :=
        DataSet.FieldByName('BidSent_Date').AsDateTime;
  end;
end;

procedure TfrmProductLines.datWoodBeforePost(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('BidSent_Date').IsNull) then
  begin
    if DataSet.FieldByName('OriginalBid_Date').IsNull then
      DataSet.FieldByName('OriginalBid_Date').AsDateTime :=
        DataSet.FieldByName('BidSent_Date').AsDateTime;
  end;
end;

procedure TfrmProductLines.DesignLockdown;
begin
  edtDSRequestBid.Enabled := datProductLineBids.FieldByName('RequestDesignBid').AsBoolean = False;
  edtNoDSBidReasonID.Enabled := datProductLineBids.FieldByName('RequestDesignBid').AsBoolean = False;
  // edtDesignBidComment.Enabled := datProductLineBids.FieldByName('RequestDesignBid').AsBoolean = False;
  edtDesignBidComment.Properties.ReadOnly := datProductLineBids.FieldByName('RequestDesignBid').AsBoolean = True;
  if edtDesignBidComment.Properties.ReadOnly then
    edtDesignBidComment.Style.Color := clbtnFace
  else
    edtDesignBidComment.Style.Color := clWindow;

  edtDSDescription.Enabled := HasDesignBid;

  edtDSSoldDate.Enabled := HasDesignBid and IsAdmin;
  edtDSSoldRevision.Enabled := HasDesignBid and IsAdmin;
  edtDSSoldAmount.Enabled := HasDesignBid and IsAdmin;

  edtDSRequestedDate.Enabled := HasDesignBid and
    (IsAdmin or datDesign.FieldByName('Requested_Date').IsNull);

  edtDSCompleteDate.Enabled := HasDesignBid and
    (IsAdmin or (datDesign.FieldByName('Complete_Date').IsNull and
    not(datDesign.FieldByName('Requested_Date').IsNull)));

  edtDSBidSentDate.Enabled := HasDesignBid and
    (IsAdmin or (datDesign.FieldByName('BidSent_Date').IsNull and
    not(datDesign.FieldByName('Requested_Date').IsNull) and
    not(datDesign.FieldByName('Complete_Date').IsNull)));

  edtDSBidSentAmount.Enabled := HasDesignBid and
    (IsAdmin or (datDesign.FieldByName('BidSent_Amount').IsNull and
    not(datDesign.FieldByName('Requested_Date').IsNull)));

  edtDSFinalizedDate.Enabled := HasDesignBid and
    (IsAdmin or (FAllowDesign and datDesign.FieldByName('Finalized_Date').IsNull));
  edtDSSoldRevision.Enabled := HasDesignBid and
    (IsAdmin or (FAllowDesign and datDesign.FieldByName('Sold_Revision').IsNull));
  edtDSFinalizedAmount.Enabled := HasDesignBid and
    (IsAdmin or (FAllowDesign and datDesign.FieldByName('Finalized_Amount').IsNull));

  edtDSDepositInvoiced.Enabled := False;
  edtDSDepositReceived.Enabled := False;
  edtDSPreBillSent.Enabled := False;
  edtDSFinalInvoice.Enabled := False;
  edtDSClosedByPayment.Enabled := False;
  edtDSClosedByPaymentUser.Enabled := False;
  edtDSClosedByPaymentDate.Enabled := False;
end;

procedure TfrmProductLines.DisableNAs;
begin
end;

procedure TfrmProductLines.edtAppAcctManagerEnter(Sender: TObject);
var
  frmAcctManagerChangeLog: TfrmAcctManagerChangeLog;
begin
  Screen.Cursor := crSQLWait;
  if datAppliance.State in [dsEdit, dsInsert] then datAppliance.Post;

  frmAcctManagerChangeLog := TfrmAcctManagerChangeLog.Create(self);
  try
    frmAcctManagerChangeLog.ContractorID := -1;
    frmAcctManagerChangeLog.UserID := FUserID;
    frmAcctManagerChangeLog.IsAdmin := btnAdmin.Down;
    frmAcctManagerChangeLog.JobID := FJobID;
    frmAcctManagerChangeLog.ProductLine := 'Appliance';
    frmAcctManagerChangeLog.ShowModal;
  finally
    frmAcctManagerChangeLog.Release;
    GetAppliance(FJobID)
  end;
  Toolbar1.Setfocus;
  Screen.Cursor := crDefault
end;

procedure TfrmProductLines.edtAppBidSentDateExit(Sender: TObject);
begin
  if datAppliance.State in [dsEdit, dsInsert] then
  begin
    if Length(edtAppBidSentDate.Text) = 0 then
      datAppliance.FieldByName('BidSent_By').Clear
    else
      datAppliance.FieldByName('BidSent_By').AsString := FUserID;
  end;

  if datAppliance.FieldByName('PriceScheduleID').IsNull then
  begin
    datAppliance.FieldByName('PriceScheduleID').AsInteger := CurrentAppPriceScheduleID();
  end;
end;

procedure TfrmProductLines.edtAppBidSentDatePropertiesCloseUp(Sender: TObject);
begin
  if datAppliance.State in [dsEdit, dsInsert] then
  begin
    if Length(edtAppBidSentDate.Text) = 0 then
      datAppliance.FieldByName('BidSent_By').Clear
    else
      datAppliance.FieldByName('BidSent_By').AsString := FUserID;

    if datAppliance.FieldByName('PriceScheduleID').IsNull then
    begin
      datAppliance.FieldByName('PriceScheduleID').AsInteger := CurrentAppPriceScheduleID();
    end;
  end;
end;

procedure TfrmProductLines.edtAppBidSentDatePropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  tmpDate: TDateTime;
begin
  if IsAdmin then exit;

  if Length(VarToStr(DisplayValue)) > 0 then
  begin
    tmpDate := VarToDateTime(DisplayValue);
    if Length(VarToStr(DisplayValue)) > 0 then
    begin
      if DateBackDated(tmpDate) then
      begin
        MessageDlg('Cannot Back Date.', mtError, [mbOK], 0);
        edtAppBidSentDate.SetFocus;
      end;
    end;
  end;
end;

procedure TfrmProductLines.edtAppCompleteDatePropertiesCloseUp(Sender: TObject);
begin
  if datAppliance.State in [dsEdit, dsInsert] then
  begin
    if Length(edtAppCompleteDate.Text) = 0 then
      datAppliance.FieldByName('Complete_By').Clear
    else
      datAppliance.FieldByName('Complete_By').AsString := FUserID;
  end;
end;

procedure TfrmProductLines.edtAppCompleteDatePropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  tmpDate: TDateTime;
begin
  inherited;
  if IsAdmin then
    exit;
  if Length(VarToStr(DisplayValue)) > 0 then
  begin
    tmpDate := VarToDateTime(DisplayValue);
    if Length(VarToStr(DisplayValue)) > 0 then
    begin
      if DateBackDated(tmpDate) then
      begin
        MessageDlg('Cannot Back Date.', mtError, [mbOK], 0);
        edtAppCompleteDate.SetFocus;
      end;
    end;
  end;
end;

procedure TfrmProductLines.edtAppDelvWeeksExit(Sender: TObject);
begin
  CalculateAppTargetDelivery;
end;

procedure TfrmProductLines.edtAppFinalizedDatePropertiesCloseUp
  (Sender: TObject);
begin
  if datAppliance.State in [dsEdit, dsInsert] then
  begin
    if Length(edtAppFinalizedDate.Text) = 0 then
      datAppliance.FieldByName('Finalized_By').Clear
    else
      datAppliance.FieldByName('Finalized_By').AsString := FUserID;
  end;
end;

procedure TfrmProductLines.edtAppFinalizedDatePropertiesValidate
  (Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var
  tmpDate: TDateTime;
begin
  inherited;
  if IsAdmin then exit;

  if Length(VarToStr(DisplayValue)) > 0 then
  begin
    tmpDate := VarToDateTime(DisplayValue);
    if Length(VarToStr(DisplayValue)) > 0 then
    begin
      if DateBackDated(tmpDate) then
      begin
        MessageDlg('Cannot Back Date Bid Submitted Date.', mtError, [mbOK], 0);
        edtAppFinalizedDate.SetFocus;
      end;
    end;
  end;
end;

procedure TfrmProductLines.edtApplianceProviderPropertiesNewLookupDisplayText
  (Sender: TObject; const AText: TCaption);
begin
  AddApplianceProvider(AText);
end;

procedure TfrmProductLines.edtAppRequestedDatePropertiesCloseUp
  (Sender: TObject);
begin
  if datAppliance.State in [dsEdit, dsInsert] then
  begin
    if Length(edtAppRequestedDate.Text) = 0 then
      datAppliance.FieldByName('Requested_By').Clear
    else
      datAppliance.FieldByName('Requested_By').AsString := FUserID;
  end;
end;

procedure TfrmProductLines.edtAppRequestedDatePropertiesValidate
  (Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var
  tmpDate: TDateTime;
begin
  inherited;
  if IsAdmin then exit;

  if Length(VarToStr(DisplayValue)) > 0 then
  begin
    tmpDate := VarToDateTime(DisplayValue);
    if Length(VarToStr(DisplayValue)) > 0 then
    begin
      if DateBackDated(tmpDate) then
      begin
        MessageDlg('Cannot Back Date.', mtError, [mbOK], 0);
        edtAppRequestedDate.SetFocus;
      end;
    end;
  end;
end;

procedure TfrmProductLines.edtAppSoldDatePropertiesCloseUp(Sender: TObject);
begin
  if datAppliance.State in [dsEdit, dsInsert] then
  begin
    if Length(edtAppSoldDate.Text) = 0 then
      datAppliance.FieldByName('Sold_By').Clear
    else
      datAppliance.FieldByName('Sold_By').AsString := FUserID;
  end;
end;

procedure TfrmProductLines.edtAppSoldDatePropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  tmpDate: TDateTime;
begin
  if IsAdmin then exit;

  if Length(VarToStr(DisplayValue)) > 0 then
  begin
    tmpDate := VarToDateTime(DisplayValue);
    if Length(VarToStr(DisplayValue)) > 0 then
    begin
      if DateBackDated(tmpDate) then
      begin
        MessageDlg('Cannot Back Date Bid Submitted Date.', mtError, [mbOK], 0);
        edtAppSoldDate.SetFocus;
      end;
    end;
  end;
end;

procedure TfrmProductLines.edtProdBidDateEnter(Sender: TObject);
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
  end;
end;

procedure TfrmProductLines.edtBidStageCompleteDatePropertiesCloseUp(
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

procedure TfrmProductLines.edtCabAcctManagerEnter(Sender: TObject);
var
  frmAcctManagerChangeLog: TfrmAcctManagerChangeLog;
begin
  Screen.Cursor := crSQLWait;
  if datJobInfo.State in [dsEdit, dsInsert] then datJobInfo.Post;

  frmAcctManagerChangeLog := TfrmAcctManagerChangeLog.Create(self);
  try
    frmAcctManagerChangeLog.ContractorID := -1;
    frmAcctManagerChangeLog.UserID := FUserID;
    frmAcctManagerChangeLog.IsAdmin := btnAdmin.Down;
    frmAcctManagerChangeLog.JobID := FJobID;
    frmAcctManagerChangeLog.ProductLine := 'Cabinets';
    frmAcctManagerChangeLog.ShowModal;
  finally
    frmAcctManagerChangeLog.Release;
    GetJobInfo(FJobID);
  end;

  Toolbar1.Setfocus;
  Screen.Cursor := crDefault
end;

procedure TfrmProductLines.edtCabSoldDateEnter(Sender: TObject);
var
  frmBidSoldBreakdown: TfrmBidSoldBreakdown;
begin
//  SaveData;
//
//  if FJobClosed then
//  begin
//    MessageDlg('This Job is Closed.', mtInformation, [mbOK], 0);
//    exit;
//  end;
//
//  frmBidSoldBreakdown := TfrmBidSoldBreakdown.Create(Self);
//  try
//    frmBidSoldBreakdown.JobID := FJobID;
//    frmBidSoldBreakdown.UserID := FUserID;
//    frmBidSoldBreakdown.IsAdmin := IsSupervisor;
//    frmBidSoldBreakdown.BidSold := 'Sold';
//    frmBidSoldBreakdown.ShowModal;
//  finally
//    frmBidSoldBreakdown.Release;
//    GetAllData;
//  end;
end;

procedure TfrmProductLines.edtCPAcctManagerEnter(Sender: TObject);
var
  frmAcctManagerChangeLog: TfrmAcctManagerChangeLog;
begin
  Screen.Cursor := crSQLWait;
  if datCarpet.State in [dsEdit, dsInsert] then datCarpet.Post;

  frmAcctManagerChangeLog := TfrmAcctManagerChangeLog.Create(self);
  try
    frmAcctManagerChangeLog.ContractorID := -1;
    frmAcctManagerChangeLog.UserID := FUserID;
    frmAcctManagerChangeLog.IsAdmin := btnAdmin.Down;
    frmAcctManagerChangeLog.JobID := FJobID;
    frmAcctManagerChangeLog.ProductLine := 'Carpet';
    frmAcctManagerChangeLog.ShowModal;
  finally
    frmAcctManagerChangeLog.Release;
    GetCarpet(FJobID)
  end;

  Toolbar1.Setfocus;
  Screen.Cursor := crDefault
end;

procedure TfrmProductLines.edtCPBidSentDatePropertiesCloseUp(Sender: TObject);
begin
  if datCarpet.State in [dsEdit, dsInsert] then
  begin
    if Length(edtCPBidSentDate.Text) = 0 then
      datCarpet.FieldByName('BidSent_By').Clear
    else
      datCarpet.FieldByName('BidSent_By').AsString := FUserID;

    if datCarpet.FieldByName('PriceScheduleID').IsNull then
    begin
      datCarpet.FieldByName('PriceScheduleID').AsInteger := CurrentCPPriceScheduleID();
    end;
  end;
end;

procedure TfrmProductLines.edtCttBidSentDatePropertiesCloseUp(Sender: TObject);
begin
  if datCounterTop.State in [dsEdit, dsInsert] then
  begin
    if Length(edtCttBidSentDate.Text) = 0 then
      datCounterTop.FieldByName('BidSent_By').Clear
    else
      datCounterTop.FieldByName('BidSent_By').AsString := FUserID;

    if datCounterTop.FieldByName('PriceScheduleID').IsNull then
    begin
      datCounterTop.FieldByName('PriceScheduleID').AsInteger := CurrentCttPriceScheduleID();
    end;
  end;
end;

procedure TfrmProductLines.edtCttBidSentDatePropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  tmpDate: TDateTime;
begin
  if IsAdmin then exit;

  if Length(VarToStr(DisplayValue)) > 0 then
  begin
    tmpDate := VarToDateTime(DisplayValue);
    if Length(VarToStr(DisplayValue)) > 0 then
    begin
      if DateBackDated(tmpDate) then
      begin
        MessageDlg('Cannot Back Date.', mtError, [mbOK], 0);
        edtCttBidSentDate.SetFocus;
      end;
    end;
  end;
end;

procedure TfrmProductLines.edtCttCompleteDatePropertiesCloseUp(Sender: TObject);
begin
  if datCounterTop.State in [dsEdit, dsInsert] then
  begin
    if Length(edtCttCompleteDate.Text) = 0 then
      datCounterTop.FieldByName('Complete_By').Clear
    else
      datCounterTop.FieldByName('Complete_By').AsString := FUserID;
  end;
end;

procedure TfrmProductLines.edtCttCompleteDatePropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  tmpDate: TDateTime;
begin
  if IsAdmin then exit;

  if Length(VarToStr(DisplayValue)) > 0 then
  begin
    tmpDate := VarToDateTime(DisplayValue);
    if Length(VarToStr(DisplayValue)) > 0 then
    begin
      if DateBackDated(tmpDate) then
      begin
        MessageDlg('Cannot Back Date.', mtError, [mbOK], 0);
        edtCttCompleteDate.SetFocus;
      end;
    end;
  end;
end;

procedure TfrmProductLines.edtCttFinalizedDatePropertiesCloseUp
  (Sender: TObject);
begin
  if datCounterTop.State in [dsEdit, dsInsert] then
  begin
    if Length(edtCttFinalizedDate.Text) = 0 then
      datCounterTop.FieldByName('Finalized_By').Clear
    else
      datCounterTop.FieldByName('Finalized_By').AsString := FUserID;
  end;
end;

procedure TfrmProductLines.edtCttFinalizedDatePropertiesValidate
  (Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var
  tmpDate: TDateTime;
begin
  inherited;
  if IsAdmin then exit;

  if Length(VarToStr(DisplayValue)) > 0 then
  begin
    tmpDate := VarToDateTime(DisplayValue);
    if Length(VarToStr(DisplayValue)) > 0 then
    begin
      if DateBackDated(tmpDate) then
      begin
        MessageDlg('Cannot Back Date Bid Submitted Date.', mtError, [mbOK], 0);
        edtCttFinalizedDate.SetFocus;
      end;
    end;
  end;
end;

procedure TfrmProductLines.edtCttRequestedDatePropertiesCloseUp
  (Sender: TObject);
begin
  if datCounterTop.State in [dsEdit, dsInsert] then
  begin
    if Length(edtCttRequestedDate.Text) = 0 then
      datCounterTop.FieldByName('Requested_By').Clear
    else
      datCounterTop.FieldByName('Requested_By').AsString := FUserID;
  end;
end;

procedure TfrmProductLines.edtCttRequestedDatePropertiesValidate
  (Sender: TObject; var DisplayValue: Variant; var ErrorText: TCaption;
  var Error: Boolean);
var
  tmpDate: TDateTime;
begin
  if IsAdmin then exit;

  if Length(VarToStr(DisplayValue)) > 0 then
  begin
    tmpDate := VarToDateTime(DisplayValue);
    if Length(VarToStr(DisplayValue)) > 0 then
    begin
      if DateBackDated(tmpDate) then
      begin
        MessageDlg('Cannot Back Date.', mtError, [mbOK], 0);
        edtCttRequestedDate.SetFocus;
      end;
    end;
  end;
end;

procedure TfrmProductLines.edtCttSoldDatePropertiesCloseUp(Sender: TObject);
begin
  if datCounterTop.State in [dsEdit, dsInsert] then
  begin
    if Length(edtCttSoldDate.Text) = 0 then
      datCounterTop.FieldByName('Sold_By').Clear
    else
      datCounterTop.FieldByName('Sold_By').AsString := FUserID;
  end;
end;

procedure TfrmProductLines.edtCttSoldDatePropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  tmpDate: TDateTime;
begin
  if IsAdmin then exit;

  if Length(VarToStr(DisplayValue)) > 0 then
  begin
    tmpDate := VarToDateTime(DisplayValue);
    if Length(VarToStr(DisplayValue)) > 0 then
    begin
      if DateBackDated(tmpDate) then
      begin
        MessageDlg('Cannot Back Date Bid Submitted Date.', mtError, [mbOK], 0);
        edtCttSoldDate.SetFocus;
      end;
    end;
  end;
end;

procedure TfrmProductLines.edtCusBidDateEnter(Sender: TObject);
var
  frmBidSoldBreakdown: TfrmBidSoldBreakdown;
begin
  SaveData;

  if FJobClosed then
  begin
    MessageDlg('This Job is Closed.', mtInformation, [mbOK], 0);
    exit;
  end;

  frmBidSoldBreakdown := TfrmBidSoldBreakdown.Create(Self);
  try
    frmBidSoldBreakdown.JobID := FJobID;
    frmBidSoldBreakdown.UserID := FUserID;
    frmBidSoldBreakdown.IsAdmin := IsSupervisor;
    frmBidSoldBreakdown.BidSold := 'Bid';
    frmBidSoldBreakdown.ShowModal;
  finally
    frmBidSoldBreakdown.Release;
    GetAllData;
    edtCusBidPricePerLF.Value := CalcBidPricePerLF(edtCusBidAmount.Value, edtCusBidLF.Value);
  end;
end;

procedure TfrmProductLines.edtCustomerExpectedDeliveryDateEnter
  (Sender: TObject);
var
  frmCabExpectedDelvDate: TfrmCabExpectedDelvDate;
begin
  if (datJobInfo.State in dsEditModes) or
      (datProjectData.State in dsEditModes) or
       (datProductLineBids.State in dsEditModes) or
        (datAppliance.State in dsEditModes) or
         (datCounterTop.State in dsEditModes) or
          (datFollowUp.State in dsEditModes) or
           (datOPSFollowUps.State in dsEditModes) or
            (datCabinet.State in dsEditModes) or
             (datDesign.State in dsEditModes) or
              (datWindow.State in dsEditModes) or
               (datJobFieldMeasure.State in dsEditModes) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes)
    then
      SaveData
    else
      exit;
  end;

  frmCabExpectedDelvDate := TfrmCabExpectedDelvDate.Create(Self);
  try
    frmCabExpectedDelvDate.JobID := FJobID;
    frmCabExpectedDelvDate.UserID := FUserID;
    frmCabExpectedDelvDate.ShowModal;
  finally
    frmCabExpectedDelvDate.Release;
    GetJobInfo(FJobID);
    ToolBar1.SetFocus;
  end;
end;

procedure TfrmProductLines.edtCustomerJobStatusEnter(Sender: TObject);
var
  frmChangelogContractorJobStatus: TfrmChangelogContractorJobStatus;
begin
  if (datJobInfo.State in dsEditModes) or
      (datProjectData.State in dsEditModes) or
       (datProductLineBids.State in dsEditModes) or
        (datAppliance.State in dsEditModes) or
         (datCounterTop.State in dsEditModes) or
          (datFollowUp.State in dsEditModes) or
           (datOPSFollowUps.State in dsEditModes) or
            (datCabinet.State in dsEditModes) or
             (datDesign.State in dsEditModes) or
              (datWindow.State in dsEditModes) or
               (datFloor.State in dsEditModes) or
                (datTile.State in dsEditModes) or
                 (datWood.State in dsEditModes) or
                  (datCarpet.State in dsEditModes) or
                   (datJobFieldMeasure.State in dsEditModes) then
  begin
    MessageDlg('Please Save/Cancel Changes before Continuing.', mtWarning, [mbOK], 0);
  end
  else
  begin
    frmChangelogContractorJobStatus := TfrmChangelogContractorJobStatus.Create(Self);
    try
      frmChangelogContractorJobStatus.JobID := FJobID;
      frmChangelogContractorJobStatus.UserID := FUserID;
      frmChangelogContractorJobStatus.ShowModal;
    finally
      frmChangelogContractorJobStatus.Release;
      GetAllData;
    end;
    Toolbar1.Setfocus;
  end;
end;

procedure TfrmProductLines.edtDSAcctManagerEnter(Sender: TObject);
var
  frmAcctManagerChangeLog: TfrmAcctManagerChangeLog;
begin
  Screen.Cursor := crSQLWait;
  if datDesign.State in [dsEdit, dsInsert] then datDesign.Post;

  frmAcctManagerChangeLog := TfrmAcctManagerChangeLog.Create(self);
  try
    frmAcctManagerChangeLog.ContractorID := -1;
    frmAcctManagerChangeLog.UserID := FUserID;
    frmAcctManagerChangeLog.IsAdmin := btnAdmin.Down;
    frmAcctManagerChangeLog.JobID := FJobID;
    frmAcctManagerChangeLog.ProductLine := 'Design Service';
    frmAcctManagerChangeLog.ShowModal;
  finally
    frmAcctManagerChangeLog.Release;
    GetDesign(FJobID)
  end;

  Toolbar1.Setfocus;
  Screen.Cursor := crDefault
end;

procedure TfrmProductLines.edtDSBidSentDatePropertiesCloseUp(Sender: TObject);
begin
  if datDesign.State in [dsEdit, dsInsert] then
  begin
    if Length(edtDSBidSentDate.Text) = 0 then
      datDesign.FieldByName('BidSent_By').Clear
    else
      datDesign.FieldByName('BidSent_By').AsString := FUserID;
  end;
end;

procedure TfrmProductLines.edtDSBidSentDatePropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  tmpDate: TDateTime;
begin
  if IsAdmin then exit;

  if Length(VarToStr(DisplayValue)) > 0 then
  begin
    tmpDate := VarToDateTime(DisplayValue);
    if Length(VarToStr(DisplayValue)) > 0 then
    begin
      if DateBackDated(tmpDate) then
      begin
        MessageDlg('Cannot Back Date.', mtError, [mbOK], 0);
        edtDSBidSentDate.SetFocus;
      end;
    end;
  end;
end;

procedure TfrmProductLines.edtDSCompleteDatePropertiesCloseUp(Sender: TObject);
begin
  if datDesign.State in [dsEdit, dsInsert] then
  begin
    if Length(edtDSCompleteDate.Text) = 0 then
      datDesign.FieldByName('Complete_By').Clear
    else
      datDesign.FieldByName('Complete_By').AsString := FUserID;
  end;
end;

procedure TfrmProductLines.edtDSCompleteDatePropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  tmpDate: TDateTime;
begin
  if IsAdmin then exit;

  if Length(VarToStr(DisplayValue)) > 0 then
  begin
    tmpDate := VarToDateTime(DisplayValue);
    if Length(VarToStr(DisplayValue)) > 0 then
    begin
      if DateBackDated(tmpDate) then
      begin
        MessageDlg('Cannot Back Date.', mtError, [mbOK], 0);
        edtDSCompleteDate.SetFocus;
      end;
    end;
  end;
end;

procedure TfrmProductLines.edtDSFinalizedDatePropertiesCloseUp(Sender: TObject);
begin
  if datDesign.State in [dsEdit, dsInsert] then
  begin
    if Length(edtDSFinalizedDate.Text) = 0 then
      datDesign.FieldByName('Finalized_By').Clear
    else
      datDesign.FieldByName('Finalized_By').AsString := FUserID;
  end;
end;

procedure TfrmProductLines.edtDSFinalizedDatePropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  tmpDate: TDateTime;
begin
  inherited;
  if IsAdmin then exit;

  if Length(VarToStr(DisplayValue)) > 0 then
  begin
    tmpDate := VarToDateTime(DisplayValue);
    if Length(VarToStr(DisplayValue)) > 0 then
    begin
      if DateBackDated(tmpDate) then
      begin
        MessageDlg('Cannot Back Date Bid Submitted Date.', mtError, [mbOK], 0);
        edtDSFinalizedDate.SetFocus;
      end;
    end;
  end;
end;

procedure TfrmProductLines.edtDSRequestBidPropertiesCloseUp(Sender: TObject);
begin
  edtNoDSBidReasonID.Enabled := edtDSRequestBid.Text = 'No';
  if edtDSRequestBid.Text = 'Yes' then
  begin
    edtNoDSBidReasonID.Clear;
  end;
end;

procedure TfrmProductLines.edtDSRequestedDatePropertiesCloseUp(Sender: TObject);
begin
  if datDesign.State in [dsEdit, dsInsert] then
  begin
    if Length(edtDSRequestedDate.Text) = 0 then
      datDesign.FieldByName('Requested_By').Clear
    else
      datDesign.FieldByName('Requested_By').AsString := FUserID;
  end;
end;

procedure TfrmProductLines.edtDSRequestedDatePropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  tmpDate: TDateTime;
begin
  if IsAdmin then exit;

  if Length(VarToStr(DisplayValue)) > 0 then
  begin
    tmpDate := VarToDateTime(DisplayValue);
    if Length(VarToStr(DisplayValue)) > 0 then
    begin
      if DateBackDated(tmpDate) then
      begin
        MessageDlg('Cannot Back Date.', mtError, [mbOK], 0);
        edtDSRequestedDate.SetFocus;
      end;
    end;
  end;
end;

procedure TfrmProductLines.edtDSSoldDatePropertiesCloseUp(Sender: TObject);
begin
  if datDesign.State in [dsEdit, dsInsert] then
  begin
    if Length(edtDSSoldDate.Text) = 0 then
      datDesign.FieldByName('Sold_By').Clear
    else
      datDesign.FieldByName('Sold_By').AsString := FUserID;
  end;
end;

procedure TfrmProductLines.edtDSSoldDatePropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  tmpDate: TDateTime;
begin
  if IsAdmin then exit;

  if Length(VarToStr(DisplayValue)) > 0 then
  begin
    tmpDate := VarToDateTime(DisplayValue);
    if Length(VarToStr(DisplayValue)) > 0 then
    begin
      if DateBackDated(tmpDate) then
      begin
        MessageDlg('Cannot Back Date Bid Submitted Date.', mtError, [mbOK], 0);
        edtDSSoldDate.SetFocus;
      end;
    end;
  end;
end;

procedure TfrmProductLines.edtTargetCabinetGFCEnter(Sender: TObject);
var
  frmChangelogTargetGreenFolderDate: TfrmChangelogTargetGreenFolderDate;
begin
  if (datJobInfo.State in dsEditModes) or
      (datProjectData.State in dsEditModes) or
       (datProductLineBids.State in dsEditModes) or
        (datAppliance.State in dsEditModes) or
         (datCounterTop.State in dsEditModes) or
          (datFollowUp.State in dsEditModes) or
           (datOPSFollowUps.State in dsEditModes) or
            (datCabinet.State in dsEditModes) or
             (datDesign.State in dsEditModes) or
              (datWindow.State in dsEditModes) or
               (datJobFieldMeasure.State in dsEditModes) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes)
    then
      SaveData
    else
      exit;
  end;

  frmChangelogTargetGreenFolderDate := TfrmChangelogTargetGreenFolderDate.Create(Self);
  try
    frmChangelogTargetGreenFolderDate.JobID := FJobID;
    frmChangelogTargetGreenFolderDate.UserID := FUserID;
    frmChangelogTargetGreenFolderDate.ShowModal;
  finally
    frmChangelogTargetGreenFolderDate.Release;
    GetJobInfo(FJobID);
    ToolBar1.SetFocus;
  end;
end;

procedure TfrmProductLines.edtTargetCabinetGFCPropertiesChange(Sender: TObject);
begin
  edtTargetCabinetGFC.Style.Color := clWindow;

  if edtTargetCabinetGFC.Date = Date then
    edtTargetCabinetGFC.Style.Color := dmProductLines.styGreen.Color;

  if edtTargetCabinetGFC.Date < Date then
    edtTargetCabinetGFC.Style.Color := dmProductLines.styRed.Color;
end;

procedure TfrmProductLines.edtFinalStageCompleteDatePropertiesCloseUp(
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

procedure TfrmProductLines.edtFLAcctManagerEnter(Sender: TObject);
var
  frmAcctManagerChangeLog: TfrmAcctManagerChangeLog;
begin
  Screen.Cursor := crSQLWait;
  if datFloor.State in [dsEdit, dsInsert] then datFloor.Post;

  frmAcctManagerChangeLog := TfrmAcctManagerChangeLog.Create(self);
  try
    frmAcctManagerChangeLog.ContractorID := -1;
    frmAcctManagerChangeLog.UserID := FUserID;
    frmAcctManagerChangeLog.IsAdmin := btnAdmin.Down;
    frmAcctManagerChangeLog.JobID := FJobID;
    frmAcctManagerChangeLog.ProductLine := 'Flooring';
    frmAcctManagerChangeLog.ShowModal;
  finally
    frmAcctManagerChangeLog.Release;
    GetFlooring(FJobID)
  end;

  Toolbar1.Setfocus;
  Screen.Cursor := crDefault
end;

procedure TfrmProductLines.edtFLRequestBidPropertiesCloseUp(Sender: TObject);
begin
  edtNoFLBidReasonID.Enabled := edtFLRequestBid.Text = 'No';
  if edtFLRequestBid.Text = 'Yes' then
  begin
    edtNoFLBidReasonID.Clear;
  end;
end;

procedure TfrmProductLines.edtModelStageCompleteDatePropertiesCloseUp(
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

procedure TfrmProductLines.edtProjectStageCompleteDatePropertiesCloseUp(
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

procedure TfrmProductLines.edtQualifyStageCompleteDatePropertiesCloseUp(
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

procedure TfrmProductLines.edtSoldStageCompleteDatePropertiesCloseUp(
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

procedure TfrmProductLines.edtSSAcctManagerEnter(Sender: TObject);
var
  frmAcctManagerChangeLog: TfrmAcctManagerChangeLog;
begin
  Screen.Cursor := crSQLWait;
  if datCounterTop.State in [dsEdit, dsInsert] then datCounterTop.Post;

  frmAcctManagerChangeLog := TfrmAcctManagerChangeLog.Create(self);
  try
    frmAcctManagerChangeLog.ContractorID := -1;
    frmAcctManagerChangeLog.UserID := FUserID;
    frmAcctManagerChangeLog.IsAdmin := btnAdmin.Down;
    frmAcctManagerChangeLog.JobID := FJobID;
    frmAcctManagerChangeLog.ProductLine := 'Solid Surface';
    frmAcctManagerChangeLog.ShowModal;
  finally
    frmAcctManagerChangeLog.Release;
    GetCounterTop(FJobID)
  end;

  Toolbar1.Setfocus;
  Screen.Cursor := crDefault
end;

procedure TfrmProductLines.edtWCAcctManagerEnter(Sender: TObject);
var
  frmAcctManagerChangeLog: TfrmAcctManagerChangeLog;
begin
  Screen.Cursor := crSQLWait;
  if datWindow.State in [dsEdit, dsInsert] then datWindow.Post;

  frmAcctManagerChangeLog := TfrmAcctManagerChangeLog.Create(self);
  try
    frmAcctManagerChangeLog.ContractorID := -1;
    frmAcctManagerChangeLog.UserID := FUserID;
    frmAcctManagerChangeLog.IsAdmin := btnAdmin.Down;
    frmAcctManagerChangeLog.JobID := FJobID;
    frmAcctManagerChangeLog.ProductLine := 'Window Covering';
    frmAcctManagerChangeLog.ShowModal;
  finally
    frmAcctManagerChangeLog.Release;
    GetWindow(FJobID)
  end;

  Toolbar1.Setfocus;
  Screen.Cursor := crDefault
end;

procedure TfrmProductLines.edtWCRequestBidPropertiesCloseUp(Sender: TObject);
begin
  edtNoWCBidReasonID.Enabled := edtWCRequestBid.Text = 'No';
  if edtWCRequestBid.Text = 'Yes' then
  begin
    edtNoWCBidReasonID.Clear;
  end;
end;

procedure TfrmProductLines.edtWDAcctManagerEnter(Sender: TObject);
var
  frmAcctManagerChangeLog: TfrmAcctManagerChangeLog;
begin
  Screen.Cursor := crSQLWait;
  if datWood.State in [dsEdit, dsInsert] then datWood.Post;

  frmAcctManagerChangeLog := TfrmAcctManagerChangeLog.Create(self);
  try
    frmAcctManagerChangeLog.ContractorID := -1;
    frmAcctManagerChangeLog.UserID := FUserID;
    frmAcctManagerChangeLog.IsAdmin := btnAdmin.Down;
    frmAcctManagerChangeLog.JobID := FJobID;
    frmAcctManagerChangeLog.ProductLine := 'Wood';
    frmAcctManagerChangeLog.ShowModal;
  finally
    frmAcctManagerChangeLog.Release;
    GetWood(FJobID)
  end;

  Toolbar1.Setfocus;
  Screen.Cursor := crDefault
end;

procedure TfrmProductLines.edtWDBidSentDatePropertiesCloseUp(Sender: TObject);
begin
  if datWood.State in [dsEdit, dsInsert] then
  begin
    if Length(edtWDBidSentDate.Text) = 0 then
      datWood.FieldByName('BidSent_By').Clear
    else
      datWood.FieldByName('BidSent_By').AsString := FUserID;

    if datWood.FieldByName('PriceScheduleID').IsNull then
    begin
      datwood.FieldByName('PriceScheduleID').AsInteger := CurrentWDPriceScheduleID();
    end;
  end;
end;

procedure TfrmProductLines.FlooringLockdown;
begin
//  edtFLRequestBid.Enabled := datProductLineBids.FieldByName('RequestFloorBid').AsBoolean = False;
//  edtNoFLBidReasonID.Enabled := datProductLineBids.FieldByName('RequestFloorBid').AsBoolean = False;
  // edtFloorBidComment.Enabled := datProductLineBids.FieldByName('RequestFloorBid').AsBoolean = False;

//  edtFloorBidComment.Properties.ReadOnly := datProductLineBids.FieldByName('RequestFloorBid').AsBoolean = True;
//  if edtFloorBidComment.Properties.ReadOnly then
//    edtFloorBidComment.Style.Color := clbtnFace
//  else
//    edtFloorBidComment.Style.Color := clWindow;
//
//  edtFLDescription.Enabled := HasFloorBid;

//  edtFLSoldDate.Enabled := HasFloorBid and IsAdmin;
//  edtFLBidRevision.Enabled := HasFloorBid and IsAdmin;
//  edtFLSoldAmount.Enabled := HasFloorBid; // and IsAdmin;

//  edtFLRequestedDate.Enabled := HasFloorBid and
//    (IsAdmin or datFloor.FieldByName('Requested_Date').IsNull);

//  edtFLCompleteDate.Enabled := HasFloorBid and
//    (IsAdmin or (datFloor.FieldByName('Complete_Date').IsNull and
//    not(datFloor.FieldByName('Requested_Date').IsNull)));

//  edtFLBidSentDate.Enabled := HasFloorBid and
//    (IsAdmin or (datFloor.FieldByName('BidSent_Date').IsNull and
//    not(datFloor.FieldByName('Requested_Date').IsNull) and
//    not(datFloor.FieldByName('Complete_Date').IsNull)));

//  edtFLBidSentAmount.Enabled := HasFloorBid; // and
//    (IsAdmin or (datFloor.FieldByName('BidSent_Amount').IsNull and
//    not(datFloor.FieldByName('Requested_Date').IsNull)));

//  edtFLFinalizedDate.Enabled := HasFloorBid and
//    (IsAdmin or (FAllowFloor and datFloor.FieldByName('Finalized_Date').IsNull));
//  edtFLSoldRevision.Enabled := HasFloorBid and
//    (IsAdmin or (FAllowFloor and datFloor.FieldByName('Sold_Revision').IsNull));
//  edtFLFinalizedAmount.Enabled := HasFloorBid; // and
//    (IsAdmin or (FAllowFloor and datFloor.FieldByName('Finalized_Amount').IsNull));
//  edtFLMaterialReceived.Enabled := HasFloorBid and
//    (IsAdmin or (FAllowFloor and datFloor.FieldByName('Materials_Delivered').IsNull));
//  edtFLSiteInspectionScheduled.Enabled := HasFloorBid and
//    (IsAdmin or (FAllowFloor and datFloor.FieldByName('SiteInspection_Scheduled').IsNull));
//  edtFLSiteInspectionComplete.Enabled := HasFloorBid and
//    (IsAdmin or (FAllowFloor and datFloor.FieldByName('SiteInspection_Complete').IsNull));
//  edtFLSiteIssuesCount.Enabled := HasFloorBid and
//    (IsAdmin or (FAllowFloor and datFloor.FieldByName('SiteIssues_Count').IsNull));
//  edtFLSiteIssuesSent.Enabled := HasFloorBid and
//    (IsAdmin or (FAllowFloor and datFloor.FieldByName('SiteIssues_Sent').IsNull));
//  edtFLSiteIssuesComplete.Enabled := HasFloorBid and
//    (IsAdmin or (FAllowFloor and datFloor.FieldByName('SiteIssues_Complete').IsNull));
//  edtFLDeliveryInstallScheduled.Enabled := HasFloorBid and
//    (IsAdmin or (FAllowFloor and datFloor.FieldByName('DeliveryInstall_Scheduled').IsNull));
//  edtFLDeliveryInstallComplete.Enabled := HasFloorBid and
//    (IsAdmin or (FAllowFloor and datFloor.FieldByName('DeliveryInstall_Complete').IsNull));
//  edtFLDelInstallInspComplete.Enabled := HasFloorBid and
//    (IsAdmin or (FAllowFloor and datFloor.FieldByName('InstallInspected_Complete').IsNull));

//  edtFLDepositInvoiced.Enabled := False;
//  edtFLDepositReceived.Enabled := False;
//  edtFLPreLienSent.Enabled := False;
//  edtFLPreBillSent.Enabled := False;
//  edtFLFinalInvoice.Enabled := False;
//  edtFLClosedByPayment.Enabled := False;
//  edtFLClosedByPaymentUser.Enabled := False;
//  edtFLClosedByPaymentDate.Enabled := False;
//  edtFLDeliveryInstallComments.Enabled := False;
end;

procedure TfrmProductLines.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datJobInfo.State in dsEditModes) or
      (datProjectData.State in dsEditModes) or
       (datProductLineBids.State in dsEditModes) or
        (datAppliance.State in dsEditModes) or
         (datCounterTop.State in dsEditModes) or
          (datFollowUp.State in dsEditModes) or
           (datOPSFollowUps.State in dsEditModes) or
            (datCabinet.State in dsEditModes) or
             (datDesign.State in dsEditModes) or
              (datWindow.State in dsEditModes) or
               (datFloor.State in dsEditModes) or
                (datJobFieldMeasure.State in dsEditModes) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes)
    then
      SaveData
    else
      CancelData;
  end;
end;

procedure TfrmProductLines.FormShow(Sender: TObject);
begin
  Screen.Cursor := crSQLWait;

  pnl1CabinetCUS.CaptionColor := gasBinder.styCabinets.Color;
  pnl2Appliance.CaptionColor := gasBinder.styAppliance.Color;
  pnl3CounterTop.CaptionColor := gasBinder.stySolidSurface.Color;
  pnl4Flooring.CaptionColor := gasBinder.styFlooring.Color;
  pnl5Tile.CaptionColor := gasBinder.styTile.Color;
  pnl6Wood.CaptionColor := gasBinder.styWood.Color;
  pnl7Carpet.CaptionColor := gasBinder.styCarpet.Color;
  pnl8DesignServices.CaptionColor := gasBinder.styDesign.Color;
  pnl9Window.CaptionColor := gasBinder.styWindow.Color;

  pnlAppDelivery.CaptionColor := gasBinder.styAppliance.Color;
  pnlFLDelivery.CaptionColor := gasBinder.styFlooring.Color;
  pnlSSDelivery.CaptionColor := gasBinder.stySolidSurface.Color;
  pnlTLDelivery.CaptionColor := gasBinder.styTile.Color;
  pnlWDDelivery.CaptionColor := gasBinder.styWood.Color;
  pnlCPDelivery.CaptionColor := gasBinder.styCarpet.Color;
  pnlDSDelivery.CaptionColor := gasBinder.styDesign.Color;
  pnlWCDelivery.CaptionColor := gasBinder.styWindow.Color;

  pnlAcctManagerGeneral.CaptionColor := gasBinder.styAccountManager.Color;
  pnlAMCabinets.CaptionColor := gasBinder.styCabinets.Color;
  pnlApplianceAM.CaptionColor := gasBinder.styAppliance.Color;
  pnlSolidSurfaceAM.CaptionColor := gasBinder.stySolidSurface.Color;
  pnlFlooringAM.CaptionColor := gasBinder.styFlooring.Color;
  pnlTileAM.CaptionColor := gasBinder.styTile.Color;
  pnlWoodAM.CaptionColor := gasBinder.styWood.Color;
  pnlCarpetAM.CaptionColor := gasBinder.styCarpet.Color;
  pnlDesignServiceAM.CaptionColor := gasBinder.styDesign.Color;
  pnlWindowCoveringAM.CaptionColor := gasBinder.styWindow.Color;

  pcDeliveryInfo.Properties.HideTabs := True;

  SetProductLineRole(FUserID);

  sbProcess.VertScrollBar.Position := 0;
  sbProcess.HorzScrollBar.Position := 0;

  sbAccountManager.VertScrollBar.Position := 0;
  sbCabinet.VertScrollBar.Position := 0;
  sbAppliance.VertScrollBar.Position := 0;
  sbCounterTop.VertScrollBar.Position := 0;
  sbDesignServices.VertScrollBar.Position := 0;
  sbWindow.VertScrollBar.Position := 0;
  sbFlooring.VertScrollBar.Position := 0;
  sbTile.VertScrollBar.Position := 0;
  sbWood.VertScrollBar.Position := 0;
  sbCarpet.VertScrollBar.Position := 0;

  IsAdmin := False;

  pnl1CabinetCUS.Visible := True;
  pnl2Appliance.Visible := True;
  pnl3CounterTop.Visible := True;
  pnl4Flooring.Visible := True;
  pnl5Tile.Visible := True;
  pnl6Wood.Visible := True;
  pnl7Carpet.Visible := True;
  pnl8DesignServices.Visible := True;
  pnl9Window.Visible := True;

  tvFollowUps.DataController.Filter.Root.Clear;

  pnlBillingContact.Height := 50;

  pnlAllProducts.Width := 4250;

  pcFollowUps.ActivePageIndex := 0;
  if FOperations then pcFollowUps.ActivePageIndex := 1;

  btnViewPO.Enabled := not(FShowCabinets);

  if (FShowCabinets) then
  begin
    FProductLine := 'Cabinets';
    FProductLineID := 1;
    pcDeliveryInfo.ActivePage := tsCabinets;
  end
  else
  if (FShowAppliance) then
  begin
    FProductLine := 'Appliance';
    FProductLineID := 2;
    pcDeliveryInfo.ActivePage := tsAppliance;
    if FOperations then
      sbAppliance.VertScrollBar.Position :=
        pnlAppQualifying.Height + pnlAppBid.Height;// + pnlAppSold.Height + pnlAppFinal.Height;
  end
  else if (FShowCounterTop) then
  begin
    FProductLine := 'Solid Surface';
    FProductLineID := 3;
    pcDeliveryInfo.ActivePage := tsCounterTop;
    if FOperations then
      sbCounterTop.VertScrollBar.Position :=
        pnlCttBid.Height;// + pnlCttSold.Height + pnlCttFinal.Height;
  end
  else if (ShowDesign) then
  begin
    FProductLine := 'Design Service';
    FProductLineID := 9;
    pcDeliveryInfo.ActivePage := tsDesign;
  end
  else if (ShowFloor) then
  begin
    FProductLine := 'Floor';
    FProductLineID := 4;
    pcDeliveryInfo.ActivePage := tsFlooring;
  end
  else if (ShowTile) then
  begin
    FProductLine := 'Tile';
    FProductLineID := 5;
    pcDeliveryInfo.ActivePage := tsTile;
    if FOperations then
      sbTile.VertScrollBar.Position :=
        pnlTLBid.Height; // + pnlTLSold.Height + pnlTLFinal.Height;
  end
  else if (ShowWood) then
  begin
    FProductLine := 'Wood';
    FProductLineID := 6;
    pcDeliveryInfo.ActivePage := tsWood;
    if FOperations then
      sbWood.VertScrollBar.Position :=
        pnlWDBid.Height; // + pnlWDSold.Height + pnlWDFinal.Height;
  end
  else if (ShowCarpet) then
  begin
    FProductLine := 'Carpet';
    FProductLineID := 7;
    pcDeliveryInfo.ActivePage := tsCarpet;
    if FOperations then
      sbCarpet.VertScrollBar.Position :=
        pnlCPBid.Height; // + pnlCPSold.Height + pnlCPFinal.Height;
  end
  else if (ShowWindow) then
  begin
    FProductLine := 'Window Covering';
    FProductLineID := 8;
    pcDeliveryInfo.ActivePage := tsWindows;
    if FOperations then
      sbWindow.VertScrollBar.Position :=
        pnlWCQualifying.Height; // + pnlWCBidProposal.Height + pnlWCSold.Height + pnlWCFinal.Height;
  end
  else if (FAccountManager) then
  begin
    FProductLine := 'Acct. Manager';
    pnlBillingContact.Visible := False;
    pcDeliveryInfo.ActivePage := tsCabinets;
  end
  else
  begin
    FProductLine := 'Cabinets';
    FProductLineID := 1;
    pcDeliveryInfo.ActivePage := tsCabinets;
  end;

  FilterOPSFollowUps(FProductLineID, FProductLine);

  qryBillingContacts.Filter := 'ProductLine = ' + QuotedStr(FProductLine);

  SetAllowProductLines(FUserID);

  SetStyleDisabed;
  GetLookupData;
  GetAllData;
  PositionPanels(FProductLine);

  DisableNAs;
  ToolBar1.SetFocus;

  if edtCustomerJobStatus.Text = '' then
    edtCustomerJobStatus.Style.Color := $008080FF;

  if edtCustomerJobStatus.Text = 'Awarded' then
    edtCustomerJobStatus.Style.Color := clMoneyGreen;

  if edtCustomerJobStatus.Text = 'Bidding' then
    edtCustomerJobStatus.Style.Color := clYellow;

  tvFollowUpsTeamCombo.Visible := (FUserID = 'JakeS') or (FUserID = 'MichellG')
    or (FUserID = 'Paul') or FAccountManager;

  tvFollowUpsTeamText.Visible :=
    not((FUserID = 'JakeS') or (FUserID = 'MichellG') or (FUserID = 'Paul') or FAccountManager);

  pnlContacts.Height := 198;

  pnl1CabinetCUS.Visible := not(FProduction);
  Screen.Cursor := crDefault;
end;

procedure TfrmProductLines.GetCabinet(const aJobID: Integer);
begin
  datCabinet.Close;
  datCabinet.Parameters.ParamByName('JobID').Value := aJobID;
  datCabinet.Open;

  HasCabinets := datCabinet.RecordCount = 1;
  FAlreadyAssigned := not(datCabinet.FieldByName('Loggedin').IsNull);
  CabinetLockdown;
  edtCusBidPricePerLF.Value := CalcBidPricePerLF(datCabinet.FieldByName('BidAmount').AsFloat,datJobInfo.FieldByName('LFbid').AsFloat);
//  edtProdBidPricePerLF.Value := edtBidPricePerLF.Value;
end;

procedure TfrmProductLines.GetCarpet(const aJobID: Integer);
begin
  datCarpet.Close;
  datCarpet.Parameters.ParamByName('JobID').Value := aJobID;
  datCarpet.Open;
  FCarpetID := datCarpet.FieldByName('ID').AsInteger;
  HasCarpetBid := datCarpet.RecordCount = 1;

  qryCPJobSchedule.Close;
  qryCPJobSchedule.Parameters.ParamByName('JobID').Value := aJobID;
  qryCPJobSchedule.Parameters.ParamByName('ProductLineID').Value := 7;
  qryCPJobSchedule.Open;

  qryPaidAmount.Close;
  qryPaidAmount.Parameters.ParamByName('ProductLineID').Value := 7;
  qryPaidAmount.Parameters.ParamByName('ProductID').Value := FCarpetID;
  qryPaidAmount.Open;
  if qryPaidAmount.RecordCount = 1 then
    edtCPPaidAmount.Value := qryPaidAmount.FieldByName('PaidAmount').AsCurrency;
  qryPaidAmount.Close;

  CarpetLockdown;
end;

procedure TfrmProductLines.GetAllData;
begin
  GetJobInfo(FJobID);
  GetJobContacts(FJobID);
  GetBillingContacts(FJobID);
  GetSalesFollowUps(FJobID);
  GetOperationsFollowUps(FJobID);
  GetProductLineBids(FJobID);
  GetCabinet(FJobID);
  GetAppliance(FJobID);
  GetCounterTop(FJobID);
  GetDesign(FJobID);
  GetWindow(FJobID);
  GetFlooring(FJobID);
  GetPCJobDataCustomProcess(FJobID);
  GetProductLineSummary(FJobID);
  GetProductionProcess(FJobID);
  GetFieldMeasureInfo(FJobID);
end;

procedure TfrmProductLines.GetAppliance(const aJobID: Integer);
begin
  datAppliance.Close;
  datAppliance.Parameters.ParamByName('JobID').Value := aJobID;
  datAppliance.Open;
  FApplianceID := datAppliance.FieldByName('App_Job_ID').AsInteger;
  HasApplianceBid := datAppliance.RecordCount = 1;

  qryAppJobSchedule.Close;
  qryAppJobSchedule.Parameters.ParamByName('JobID').Value := aJobID;
  qryAppJobSchedule.Parameters.ParamByName('ProductLineID').Value := 2;
  qryAppJobSchedule.Open;

  ApplianceLockdown;
  CalculateAppTargetDelivery;

  qryPaidAmount.Close;
  qryPaidAmount.Parameters.ParamByName('ProductLineID').Value := 2;
  qryPaidAmount.Parameters.ParamByName('ProductID').Value := FApplianceID;
  qryPaidAmount.Open;
  if qryPaidAmount.RecordCount = 1 then
    edtAppPaidAmount.Value := qryPaidAmount.FieldByName('PaidAmount').AsCurrency;
  qryPaidAmount.Close;

  GetApplianceDeliveries(FApplianceID);
end;

procedure TfrmProductLines.GetApplianceDeliveries(const aAppID: Integer);
begin
  qryApplianceDeliveries.Close;
  qryApplianceDeliveries.Parameters.ParamByName('ApplianceID').Value := FApplianceID;
  qryApplianceDeliveries.Open;

  if qryApplianceDeliveries.RecordCount > 0 then
  begin
    pnlContacts.Height := 135;
    pnlDeliveryInfo.Visible := True;
  end;
end;

procedure TfrmProductLines.GetBillingContacts(const aJobID: Integer);
begin
  qryBillingContacts.Close;
  qryBillingContacts.Parameters.ParamByName('JobID').Value := aJobID;
  qryBillingContacts.Open;
  qryBillingContacts.Filtered := True;
end;

procedure TfrmProductLines.GetCounterTop(const aJobID: Integer);
begin
  datCounterTop.Close;
  datCounterTop.Parameters.ParamByName('JobID').Value := aJobID;
  datCounterTop.Open;
  FSolidSurfaceID := datCounterTop.FieldByName('ID').AsInteger;
  HasCounterTopBid := datCounterTop.RecordCount = 1;

  qrySSJobSchedule.Close;
  qrySSJobSchedule.Parameters.ParamByName('JobID').Value := aJobID;
  qrySSJobSchedule.Parameters.ParamByName('ProductLineID').Value := 3;
  qrySSJobSchedule.Open;

  qryPaidAmount.Close;
  qryPaidAmount.Parameters.ParamByName('ProductLineID').Value := 3;
  qryPaidAmount.Parameters.ParamByName('ProductID').Value := FSolidSurfaceID;
  qryPaidAmount.Open;
  if qryPaidAmount.RecordCount = 1 then
    edtCttPaidAmount.Value := qryPaidAmount.FieldByName('PaidAmount').AsCurrency;
  qryPaidAmount.Close;

  CounterTopLockdown;
end;

procedure TfrmProductLines.GetDesign(const aJobID: Integer);
begin
  datDesign.Close;
  datDesign.Parameters.ParamByName('JobID').Value := aJobID;
  datDesign.Open;
  FDesignID := datDesign.FieldByName('ID').AsInteger;

  HasDesignBid := datDesign.RecordCount = 1;

  DesignLockdown;
end;

procedure TfrmProductLines.GetWindow(const aJobID: Integer);
begin
  datWindow.Close;
  datWindow.Parameters.ParamByName('JobID').Value := aJobID;
  datWindow.Open;

  qryWCJobSchedule.Close;
  qryWCJobSchedule.Parameters.ParamByName('JobID').Value := aJobID;
  qryWCJobSchedule.Parameters.ParamByName('ProductLineID').Value := 8;
  qryWCJobSchedule.Open;

  HasWindowBid := datWindow.RecordCount = 1;
  FWindowID := datWindow.FieldByName('ID').AsInteger;

  qryPaidAmount.Close;
  qryPaidAmount.Parameters.ParamByName('ProductLineID').Value := 8;
  qryPaidAmount.Parameters.ParamByName('ProductID').Value := FWindowID;
  qryPaidAmount.Open;
  if qryPaidAmount.RecordCount = 1 then
    edtWCPaidAmount.Value := qryPaidAmount.FieldByName('PaidAmount').AsCurrency;
  qryPaidAmount.Close;

  WindowLockdown;
end;

function TfrmProductLines.GetWOCount(const aJobID, aProductLineID: integer): integer;
begin
  Result := 0;
  qryWOCount.Close;
  qryWOCount.Parameters.ParamByName('JobID').Value := aJobID;
  qryWOCount.Parameters.ParamByName('ProductLineID').Value := aProductLineID;
  qryWOCount.Open;
  if qryWOCount.RecordCount = 1 then
    Result := qryWOCount.FieldByName('WOCount').AsInteger;
  qryWOCount.Close;
end;

procedure TfrmProductLines.GetWood(const aJobID: Integer);
begin
  datWood.Close;
  datWood.Parameters.ParamByName('JobID').Value := aJobID;
  datWood.Open;
  FWoodID := datWood.FieldByName('ID').AsInteger;

  HasWoodBid := datWood.RecordCount = 1;

  qryWDJobSchedule.Close;
  qryWDJobSchedule.Parameters.ParamByName('JobID').Value := aJobID;
  qryWDJobSchedule.Parameters.ParamByName('ProductLineID').Value := 6;
  qryWDJobSchedule.Open;

  qryPaidAmount.Close;
  qryPaidAmount.Parameters.ParamByName('ProductLineID').Value := 6;
  qryPaidAmount.Parameters.ParamByName('ProductID').Value := FWoodID;
  qryPaidAmount.Open;
  if qryPaidAmount.RecordCount = 1 then
    edtWDPaidAmount.Value := qryPaidAmount.FieldByName('PaidAmount').AsCurrency;
  qryPaidAmount.Close;

  WoodLockdown;
end;

procedure TfrmProductLines.GetFieldMeasureInfo(const aJobID: integer);
begin
  datJobFieldMeasure.Close;
  datJobFieldMeasure.Parameters.ParamByName('JobID').Value := aJobID;
  datJobFieldMeasure.Open;
end;

procedure TfrmProductLines.GetFlooring(const aJobID: Integer);
begin
  datFloor.Close;
  datFloor.Parameters.ParamByName('JobID').Value := aJobID;
  datFloor.Open;
  HasFloorBid := datFloor.RecordCount = 1;
  FFloorID := datFloor.FieldByName('ID').AsInteger;

  GetTile(aJobID);
  GetWood(aJobID);
  GetCarpet(aJobID);

  FlooringLockdown;
end;

procedure TfrmProductLines.GetSalesFollowUps(const aJobID: Integer);
begin
  datFollowUp.Close;
  datFollowUp.Parameters.ParamByName('JobID').Value := aJobID;
  datFollowUp.Open;
end;

procedure TfrmProductLines.GetJobContacts(const aJobID: Integer);
begin
  qryJobContacts.Close;
  qryJobContacts.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobContacts.Open;
end;

procedure TfrmProductLines.GetJobInfo(const aJobID: Integer);
begin
  datJobInfo.Close;
  datJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
  datJobInfo.Open;
  FContractorID := datJobInfo.FieldByName('ContractorID').AsInteger;

  datProjectData.Close;
  datProjectData.Parameters.ParamByName('JobID').Value := aJobID;
  datProjectData.Open;

  qryAppPOSummary.Close;
  qryAppPOSummary.Parameters.ParamByName('JobID').Value := aJobID;
  qryAppPOSummary.Open;

//  qryCttPOSummary.Close;
//  qryCttPOSummary.Parameters.ParamByName('JobID').Value := aJobID;
//  qryCttPOSummary.Open;
//
//  qryWCPOSummary.Close;
//  qryWCPOSummary.Parameters.ParamByName('JobID').Value := aJobID;
//  qryWCPOSummary.Open;

  qryTLPOSummary.Close;
  qryTLPOSummary.Parameters.ParamByName('JobID').Value := aJobID;
  qryTLPOSummary.Open;

  qryWDPOSummary.Close;
  qryWDPOSummary.Parameters.ParamByName('JobID').Value := aJobID;
  qryWDPOSummary.Open;

  qryCPPOSummary.Close;
  qryCPPOSummary.Parameters.ParamByName('JobID').Value := aJobID;
  qryCPPOSummary.Open;

  qryPOInfo.Close;
  qryPOInfo.Parameters.ParamByName('JobID').Value := aJobID;
  qryPOInfo.Open;

  if datjobInfo.FieldByName('Sales_Initial').AsString = 'PD' then
  begin
    lblAppSpecHome.Visible := True;
    lcAppSpecHomeID.Visible := True;
    lblCttSpecHome.Visible := True;
    lcCttSpecHomeID.Visible := True;
    lblTLSpecHome.Visible := True;
    lcTLSpecHomeID.Visible := True;
    lblWDSpecHome.Visible := True;
    lcWDSpecHomeID.Visible := True;
    lblCPSpecHome.Visible := True;
    lcCPSpecHomeID.Visible := True;
    lblWCSpecHome.Visible := True;
    lcWCSpecHomeID.Visible := True;
  end
  else
  begin
    lblAppSpecHome.Visible := False;
    lcAppSpecHomeID.Visible := False;
    lblCttSpecHome.Visible := False;
    lcCttSpecHomeID.Visible := False;
    lblTLSpecHome.Visible := False;
    lcTLSpecHomeID.Visible := False;
    lblWDSpecHome.Visible := False;
    lcWDSpecHomeID.Visible := False;
    lblCPSpecHome.Visible := False;
    lcCPSpecHomeID.Visible := False;
    lblWCSpecHome.Visible := False;
    lcWCSpecHomeID.Visible := False;
  end;
end;

procedure TfrmProductLines.GetLookupData;
begin
  qryBusiness.Close;
  qryBusiness.Open;

  qryMethodOfContactJobs.Close;
  qryMethodOfContactJobs.Open;

  qryReasonForNoApplianceBid.Close;
  qryReasonForNoApplianceBid.Open;

  qryReasonForNoCounterTopBid.Close;
  qryReasonForNoCounterTopBid.Open;

  qryReasonForNoDesignBid.Close;
  qryReasonForNoDesignBid.Open;

  qryReasonForNoFloorBid.Close;
  qryReasonForNoFloorBid.Open;

  qryReasonForNoTileBid.Close;
  qryReasonForNoTileBid.Open;

  qryReasonForNoWoodBid.Close;
  qryReasonForNoWoodBid.Open;

  qryReasonForNoCarpetBid.Close;
  qryReasonForNoCarpetBid.Open;

  qryReasonForNoWindowBid.Close;
  qryReasonForNoWindowBid.Open;

  qrySalesReps.Close;
  qrySalesReps.Open;

  qryAppPriceSchedule.Close;
  qryAppPriceSchedule.Open;

  qryApplianceProvider.Close;
  qryApplianceProvider.Open;

  qryCttPriceschedule.Close;
  qryCttPriceschedule.Open;

  qryFLPriceschedule.Close;
  qryFLPriceschedule.Open;
  qryTLPriceschedule.Close;
  qryTLPriceschedule.Open;
  qryWDPriceschedule.Close;
  qryWDPriceschedule.Open;
  qryCPPriceschedule.Close;
  qryCPPriceschedule.Open;

  qryCabPriceschedule.Close;
  qryCabPriceschedule.Open;

  qryWCPriceschedule.Close;
  qryWCPriceschedule.Open;

  qryMeetingCount.Close;
  qryMeetingCount.Parameters.ParamByName('JobID').Value := FJobID;
  qryMeetingCount.Open;
  btnMeetings.Caption := 'Job Meetings (' +
    IntToStr(qryMeetingCount.FieldByName('MeetingCount').AsInteger) + ')';
  btnMeetings.Enabled := qryMeetingCount.FieldByName('MeetingCount')
    .AsInteger > 0;
  qryMeetingCount.Close;

  qryJobStatus.Close;
  qryJobStatus.Open;

  qryAccountManagers.Close;
  qryAccountManagers.Open;

  qryProductLines.Close;
  qryProductLines.Open;

  qryServicesProvided.Close;
  qryServicesProvided.Open;

  qrySpecHome.Close;
  qrySpecHome.Open;

  qryStages.Close;
  qryStages.Open;

  qryProjectList.Close;
  qryProjectList.Parameters.ParamByName('ContractorID').Value := FContractorID;
  qryProjectList.Open;

  qryProjectTypes.Close;
  qryProjectTypes.Open;

  qryAllFollowUps.Close;
  qryAllFollowUps.Parameters.ParamByName('JobID').Value := FjobID;
  qryAllFollowUps.OPen;
end;

procedure TfrmProductLines.GetOperationsFollowUps(const aJobID: Integer);
begin
  datOPSFollowUps.Close;
  datOPSFollowUps.Parameters.ParamByName('JobID').Value := aJobID;
  datOPSFollowUps.Open;
end;

procedure TfrmProductLines.GetPCJobDataCustomProcess(const aJobID: Integer);
begin
  datPCJobDataCustomProcess.Close;
  datPCJobDataCustomProcess.Parameters.ParamByName('JobID').Value := aJobID;
  datPCJobDataCustomProcess.Open;
end;

function TfrmProductLines.GetPICount(const aJobID, aProductLineID: integer): integer;
begin
  Result := 0;
  qryPICount.Close;
  qryPICount.Parameters.ParamByName('JobID').Value := aJobID;
  qryPICount.Parameters.ParamByName('ProductLineID').Value := aProductLineID;
  qryPICount.Open;
  if qryPICount.RecordCount = 1 then
    Result := qryPICount.FieldByName('PICount').AsInteger;
  qryPICount.Close;
end;

function TfrmProductLines.GetPOCount(const aJobID, aProductLineID: integer): integer;
begin
  Result := 0;
  qryPOCount.Close;
  qryPOCount.Parameters.ParamByName('JobID').Value := aJobID;
  qryPOCount.Parameters.ParamByName('ProductLineID').Value := aProductLineID;
  qryPOCount.Open;
  if qryPOCount.RecordCount = 1 then
    Result := qryPOCount.FieldByName('POCount').AsInteger;
  qryPOCount.Close;
end;

procedure TfrmProductLines.GetProductionProcess(const aJobID: integer);
begin
  datProductionProcess.Close;
  datProductionProcess.Parameters.ParamByName('JobID').Value := aJobID;
  datProductionProcess.Open;
end;

procedure TfrmProductLines.GetProductLineBids(const aJobID: Integer);
begin
  datProductLineBids.Close;
  datProductLineBids.Parameters.ParamByName('JobID').Value := aJobID;
  datProductLineBids.Open;
end;

function TfrmProductLines.GetProductLineID(const aProductLine: String): integer;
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

procedure TfrmProductLines.GetProductLineSummary(const aJobID: Integer);
begin
  spViewProductLines.Close;
  spViewProductLines.Parameters.ParamByName('@JobID').Value := aJobID;
  spViewProductLines.Parameters.ParamByName('@HideBlank').Value := 0;
  spViewProductLines.Open;

  spTWC.Close;
  spTWC.Parameters.ParamByName('@JobID').Value := aJobID;
  spTWC.Open;
end;

procedure TfrmProductLines.GetTile(const aJobID: Integer);
begin
  datTile.Close;
  datTile.Parameters.ParamByName('JobID').Value := aJobID;
  datTile.Open;

  HasTileBid := datTile.RecordCount = 1;
  FTileID := datTile.FieldByName('ID').AsInteger;

  qryTLJobSchedule.Close;
  qryTLJobSchedule.Parameters.ParamByName('JobID').Value := aJobID;
  qryTLJobSchedule.Parameters.ParamByName('ProductLineID').Value := 5;
  qryTLJobSchedule.Open;

  qryPaidAmount.Close;
  qryPaidAmount.Parameters.ParamByName('ProductLineID').Value := 5;
  qryPaidAmount.Parameters.ParamByName('ProductID').Value := FTileID;
  qryPaidAmount.Open;
  if qryPaidAmount.RecordCount = 1 then
    edtTLPaidAmount.Value := qryPaidAmount.FieldByName('PaidAmount').AsCurrency;
  qryPaidAmount.Close;

  TileLockdown;
end;

function TfrmProductLines.HasStyleDisabledProp(AControl: TcxControl): Boolean;
var
  Ctx: TRttiContext;
  Prop: TRttiProperty;
begin
  Prop := Ctx.GetType(AControl.ClassType).GetProperty('StyleDisabled');
  Result := (Prop <> nil) and (Prop.Visibility in [mvPublic, mvPublished]);
end;

function TfrmProductLines.JobNumPart(const aJobNum, aPart: String): String;
begin
  Result := '';
  if Length(aPart) > 0 then
    Result := aJobNum + '-' + aPart
  else
    Result := aJobNum;
end;

procedure TfrmProductLines.lcAppSpecHomeIDEnter(Sender: TObject);
var
  frmChangeLogSpecHome: TfrmChangeLogSpecHome;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  SaveData;
  frmChangeLogSpecHome := TfrmChangeLogSpecHome.Create(Self);
  try
    frmChangeLogSpecHome.JobID := FJobID;
    frmChangeLogSpecHome.UserID := FUserID;
    frmChangeLogSpecHome.ProductLineID := 2;
    frmChangeLogSpecHome.ShowModal;
  finally
    frmChangeLogSpecHome.Release;
    GetAllData;
    btnAppMeasure.SetFocus;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductLines.lcCPSpecHomeIDEnter(Sender: TObject);
var
  frmChangeLogSpecHome: TfrmChangeLogSpecHome;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  SaveData;
  frmChangeLogSpecHome := TfrmChangeLogSpecHome.Create(Self);
  try
    frmChangeLogSpecHome.JobID := FJobID;
    frmChangeLogSpecHome.UserID := FUserID;
    frmChangeLogSpecHome.ProductLineID := 7;
    frmChangeLogSpecHome.ShowModal;
  finally
    frmChangeLogSpecHome.Release;
    GetAllData;
    btnCPMeasure.SetFocus;
  end;
  Screen.Cursor := crDefault;end;

procedure TfrmProductLines.lcCttSpecHomeIDEnter(Sender: TObject);
var
  frmChangeLogSpecHome: TfrmChangeLogSpecHome;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  SaveData;
  frmChangeLogSpecHome := TfrmChangeLogSpecHome.Create(Self);
  try
    frmChangeLogSpecHome.JobID := FJobID;
    frmChangeLogSpecHome.UserID := FUserID;
    frmChangeLogSpecHome.ProductLineID := 3;
    frmChangeLogSpecHome.ShowModal;
  finally
    frmChangeLogSpecHome.Release;
    GetAllData;
    btnCttMeasure.SetFocus;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductLines.lcTLSpecHomeIDEnter(Sender: TObject);
var
  frmChangeLogSpecHome: TfrmChangeLogSpecHome;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  SaveData;
  frmChangeLogSpecHome := TfrmChangeLogSpecHome.Create(Self);
  try
    frmChangeLogSpecHome.JobID := FJobID;
    frmChangeLogSpecHome.UserID := FUserID;
    frmChangeLogSpecHome.ProductLineID := 5;
    frmChangeLogSpecHome.ShowModal;
  finally
    frmChangeLogSpecHome.Release;
    GetAllData;
    btnTLMeasure.SetFocus;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductLines.lcWDSpecHomeIDEnter(Sender: TObject);
var
  frmChangeLogSpecHome: TfrmChangeLogSpecHome;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  SaveData;
  frmChangeLogSpecHome := TfrmChangeLogSpecHome.Create(Self);
  try
    frmChangeLogSpecHome.JobID := FJobID;
    frmChangeLogSpecHome.UserID := FUserID;
    frmChangeLogSpecHome.ProductLineID := 6;
    frmChangeLogSpecHome.ShowModal;
  finally
    frmChangeLogSpecHome.Release;
    GetAllData;
    btnWDMeasure.SetFocus;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductLines.lcWCSpecHomeIDEnter(Sender: TObject);
var
  frmChangeLogSpecHome: TfrmChangeLogSpecHome;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  SaveData;
  frmChangeLogSpecHome := TfrmChangeLogSpecHome.Create(Self);
  try
    frmChangeLogSpecHome.JobID := FJobID;
    frmChangeLogSpecHome.UserID := FUserID;
    frmChangeLogSpecHome.ProductLineID := 8;
    frmChangeLogSpecHome.ShowModal;
  finally
    frmChangeLogSpecHome.Release;
    GetAllData;
    btnWCMeasure.SetFocus;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductLines.MenuItem1Click(Sender: TObject);
begin
  UpdateBillingContact(FJobID, FProductLine);
  GetBillingContacts(FJobID);
end;

procedure TfrmProductLines.PositionPanels(const aProductLine: String);
begin
  btnViewPO.Enabled := False;
  btnViewWO.Enabled := False;
  btnViewPI.Enabled := False;
  btnAppOperations.Enabled := False;
  btnCttOperations.Enabled := False;
  btnTLOperations.Enabled := False;
  btnWDOperations.Enabled := False;
  btnCPOperations.Enabled := False;
  btnWCOperations.Enabled := False;

  lbSalesRep.Visible := False;
  edtPLSalesRep.Visible := False;

  if (aProductLine = 'Acct. Manager') then
  begin
    sbProcess.HorzScrollBar.Position := 0;
    pnlBillingContact.CaptionColor := gasBinder.styAccountManager.Color;
    pnlFollowUp.CaptionColor := gasBinder.styAccountManager.Color;
    pcDeliveryInfo.ActivePage := tsCabinets;
    tvPLSummary.DataController.Search.Locate(tvPLSummaryProductLine.Index, 'Acct. Manager');
    tvPLSummary.Controller.GoToNext(False);
    tvPLSummary.Controller.GoToPrev(False);
  end
  else
  if (aProductLine = 'Cabinets') then
  begin
    sbProcess.HorzScrollBar.Position := 425;
    pnlBillingContact.CaptionColor := gasBinder.styCabinets.Color;
    pnlFollowUp.CaptionColor := gasBinder.styCabinets.Color;
    pcDeliveryInfo.ActivePage := tsCabinets;
    tvPLSummary.DataController.Search.Locate(tvPLSummaryProductLine.Index, 'Cabinets');
    tvPLSummary.Controller.GoToNext(False);
    tvPLSummary.Controller.GoToPrev(False);
    lbSalesRep.Caption := 'Cab Rep';
    edtPLSalesRep.DataBinding.DataSource := dsJobInfo;
    btnViewWO.Enabled := True;
  end
  else if (aProductLine = 'Appliance') then
  begin
    btnViewPO.Enabled := HasApplianceBid;
    btnViewWO.Enabled := HasApplianceBid;
    btnViewPI.Enabled := HasApplianceBid;
    btnAppOperations.Enabled := HasApplianceBid;
    sbProcess.HorzScrollBar.Position := 850;
    pnlBillingContact.CaptionColor := gasBinder.styAppliance.Color;
    pnlFollowUp.CaptionColor := gasBinder.styAppliance.Color;
    pcDeliveryInfo.ActivePage := tsAppliance;
    tsAppliance.Enabled := HasApplianceBid;
    tvPLSummary.DataController.Search.Locate(tvPLSummaryProductLine.Index, 'Appliance');
    tvPLSummary.Controller.GoToNext(False);
    tvPLSummary.Controller.GoToPrev(False);
    lbSalesRep.Caption := 'App Rep';
    lbSalesRep.Visible := True;
    edtPLSalesRep.Visible := True;
    qrySalesReps.Filter := 'IsApp = 1';
    edtPLSalesRep.DataBinding.DataSource := dsAppliance;
  end
  else if (aProductLine = 'Solid Surface') then
  begin
    btnViewPO.Enabled := HasCounterTopBid;
    btnViewWO.Enabled := HasCounterTopBid;
    btnViewPI.Enabled := HasCounterTopBid;
    btnCttOperations.Enabled := HasCounterTopBid;
    sbProcess.HorzScrollBar.Position := 1275;
    pnlBillingContact.CaptionColor := gasBinder.stySolidSurface.Color;
    pnlFollowUp.CaptionColor := gasBinder.stySolidSurface.Color;
    pcDeliveryInfo.ActivePage := tsCounterTop;
    tsCounterTop.Enabled := HasCounterTopBid;
    tvPLSummary.DataController.Search.Locate(tvPLSummaryProductLine.Index, 'Solid Surface');
    tvPLSummary.Controller.GoToNext(False);
    tvPLSummary.Controller.GoToPrev(False);
    lbSalesRep.Caption := 'SS Rep';
    lbSalesRep.Visible := True;
    edtPLSalesRep.Visible := True;
    qrySalesReps.Filter := 'IsCF = 1';
    edtPLSalesRep.DataBinding.DataSource := dsCounterTop;
  end
  else if (aProductLine = 'Floor') then
  begin
    sbProcess.HorzScrollBar.Position := 1700;
    pnlBillingContact.CaptionColor := gasBinder.styFlooring.Color;
    pnlFollowUp.CaptionColor := gasBinder.styFlooring.Color;
    pcDeliveryInfo.ActivePage := tsFlooring;
    tsFlooring.Enabled := HasFloorBid;
    tvPLSummary.DataController.Search.Locate(tvPLSummaryProductLine.Index, 'Floor');
    tvPLSummary.Controller.GoToNext(False);
    tvPLSummary.Controller.GoToPrev(False);
    lbSalesRep.Caption := 'CF Rep';
    lbSalesRep.Visible := True;
    edtPLSalesRep.Visible := True;
    qrySalesReps.Filter := 'IsFL = 1';
    edtPLSalesRep.DataBinding.DataSource := dsFloor;
  end
  else if (aProductLine = 'Tile') then
  begin
    btnViewPO.Enabled := HasTileBid;
    btnViewWO.Enabled := HasTileBid;
    btnViewPI.Enabled := HasTileBid;
    btnTLOperations.Enabled := HasTileBid;
    sbProcess.HorzScrollBar.Position := 2125;
    pnlBillingContact.CaptionColor := gasBinder.styTile.Color;
    pnlFollowUp.CaptionColor := gasBinder.styTile.Color;
    pcDeliveryInfo.ActivePage := tsTile;
    tsTile.Enabled := HasTileBid;
    tvPLSummary.DataController.Search.Locate(tvPLSummaryProductLine.Index, 'Tile');
    tvPLSummary.Controller.GoToNext(False);
    tvPLSummary.Controller.GoToPrev(False);
    lbSalesRep.Caption := 'TL Rep';
    lbSalesRep.Visible := True;
    edtPLSalesRep.Visible := True;
    qrySalesReps.Filter := 'IsCF = 1';
    edtPLSalesRep.DataBinding.DataSource := dsTile;
  end
  else if (aProductLine = 'Wood') then
  begin
    btnViewPO.Enabled := HasWoodBid;
    btnViewWO.Enabled := HasWoodBid;
    btnViewPI.Enabled := HasWoodBid;
    btnWDOperations.Enabled := HasWoodBid;
    sbProcess.HorzScrollBar.Position := 2550;
    pnlBillingContact.CaptionColor := gasBinder.styWood.Color;
    pnlFollowUp.CaptionColor := gasBinder.styWood.Color;
    pcDeliveryInfo.ActivePage := tsWood;
    tsWood.Enabled := HasWoodBid;
    tvPLSummary.DataController.Search.Locate(tvPLSummaryProductLine.Index, 'Wood');
    tvPLSummary.Controller.GoToNext(False);
    tvPLSummary.Controller.GoToPrev(False);
    lbSalesRep.Caption := 'WD Rep';
    lbSalesRep.Visible := True;
    edtPLSalesRep.Visible := True;
    qrySalesReps.Filter := 'IsCF = 1';
    edtPLSalesRep.DataBinding.DataSource := dsWood;
  end
  else if (aProductLine = 'Carpet') then
  begin
    btnViewPO.Enabled := HasCarpetBid;
    btnViewWO.Enabled := HasCarpetBid;
    btnViewPI.Enabled := HasCarpetBid;
    btnCPOperations.Enabled := HasCarpetBid;
    sbProcess.HorzScrollBar.Position := 2975;
    pnlBillingContact.CaptionColor := gasBinder.styCarpet.Color;
    pnlFollowUp.CaptionColor := gasBinder.styCarpet.Color;
    pcDeliveryInfo.ActivePage := tsCarpet;
    tsCarpet.Enabled := HasCarpetBid;
    tvPLSummary.DataController.Search.Locate(tvPLSummaryProductLine.Index, 'Carpet');
    tvPLSummary.Controller.GoToNext(False);
    tvPLSummary.Controller.GoToPrev(False);
    lbSalesRep.Caption := 'CP Rep';
    lbSalesRep.Visible := True;
    edtPLSalesRep.Visible := True;
    qrySalesReps.Filter := 'IsCF = 1';
    edtPLSalesRep.DataBinding.DataSource := dsCarpet;
  end
  else if (aProductLine = 'Design Service') then
  begin
    btnViewPO.Enabled := HasDesignBid;
    btnViewWO.Enabled := HasDesignBid;
    btnViewPI.Enabled := HasDesignBid;
    sbProcess.HorzScrollBar.Position := 3400;
    pnlBillingContact.CaptionColor := gasBinder.styDesign.Color;
    pnlFollowUp.CaptionColor := gasBinder.styDesign.Color;
    pcDeliveryInfo.ActivePage := tsDesign;
    tsDesign.Enabled := HasDesignBid;
    tvPLSummary.DataController.Search.Locate(tvPLSummaryProductLine.Index, 'Design Service');
    tvPLSummary.Controller.GoToNext(False);
    tvPLSummary.Controller.GoToPrev(False);
    lbSalesRep.Caption := 'DS Rep';
    lbSalesRep.Visible := True;
    edtPLSalesRep.Visible := True;
    qrySalesReps.Filter := 'IsDS = 1';
    edtPLSalesRep.DataBinding.DataSource := dsDesign;
  end
  else if (aProductLine = 'Window Covering') then
  begin
    btnViewPO.Enabled := HasWindowBid;
    btnViewWO.Enabled := HasWindowBid;
    btnViewPI.Enabled := HasWindowBid;
    btnWCOperations.Enabled := HasWindowBid;
    sbProcess.HorzScrollBar.Position := 3825;
    pnlBillingContact.CaptionColor := gasBinder.styWindow.Color;
    pnlFollowUp.CaptionColor := gasBinder.styWindow.Color;
    pcDeliveryInfo.ActivePage := tsWindows;
    tsWindows.Enabled := HasWindowBid;
    tvPLSummary.DataController.Search.Locate(tvPLSummaryProductLine.Index, 'Window Covering');
    tvPLSummary.Controller.GoToPrev(False);
    tvPLSummary.Controller.GoToNext(False);
    lbSalesRep.Caption := 'WC Rep';
    lbSalesRep.Visible := True;
    edtPLSalesRep.Visible := True;
    qrySalesReps.Filter := 'IsWC = 1';
    edtPLSalesRep.DataBinding.DataSource := dsWindow;
  end;
  btnViewPO.Caption := 'View PO''s ('+IntToStr(GetPOCount(FJobID, FProductLineID))+')';
  btnViewWO.Caption := 'View WO''s ('+IntToStr(GetWOCount(FJobID, FProductLineID))+')';
  btnViewPI.Caption := 'View/Add Process Improve. ('+IntToStr(GetPICount(FJobID, FProductLineID))+')';
end;

procedure TfrmProductLines.SaveData;
begin
  if (datJobInfo.State in dsEditModes) then datJobInfo.Post;
  if (datProjectData.State in dsEditModes) then datProjectData.Post;
  if (datProductLineBids.State in dsEditModes) then datProductLineBids.Post;
  if (datAppliance.State in dsEditModes) then datAppliance.Post;
  if (datCounterTop.State in dsEditModes) then datCounterTop.Post;
  if (datFloor.State in dsEditModes) then datFloor.Post;
  if (datTile.State in dsEditModes) then datTile.Post;
  if (datWood.State in dsEditModes) then datWood.Post;
  if (datCarpet.State in dsEditModes) then datCarpet.Post;
  if (datFollowUp.State in dsEditModes) then datFollowUp.Post;
  if (datOPSFollowUps.State in dsEditModes) then datOPSFollowUps.Post;
  if (datCabinet.State in dsEditModes) then datCabinet.Post;
  if (datDesign.State in dsEditModes) then datDesign.Post;
  if (datWindow.State in dsEditModes) then datWindow.Post;
  if (datPCJobDataCustomProcess.State in dsEditModes) then datPCJobDataCustomProcess.Post;
  if (datApplianceDelivery.State in dsEditModes) then datApplianceDelivery.Post;
  if (datProductionProcess.State in dsEditModes) then datProductionProcess.Post;
  if (datJobFieldMeasure.State in dsEditModes) then datJobFieldMeasure.Post;

  if datProductLineBids.FieldByName('RequestApplianceBid').AsBoolean then
  begin
    cmdInsAppliance.Parameters.ParamByName('JobID').Value := datJobInfo.FieldByName('ID').AsInteger;
    cmdInsAppliance.Parameters.ParamByName('UserID').Value := FUserID;
    cmdInsAppliance.Execute;
  end;

  if datProductLineBids.FieldByName('RequestCounterTopBid').AsBoolean then
  begin
    cmdInsCounterTop.Parameters.ParamByName('JobID').Value := datJobInfo.FieldByName('ID').AsInteger;
    cmdInsCounterTop.Parameters.ParamByName('UserID').Value := FUserID;
    cmdInsCounterTop.Execute;
  end;

  if datProductLineBids.FieldByName('RequestDesignBid').AsBoolean then
  begin
    cmdInsDesign.Parameters.ParamByName('JobID').Value := datJobInfo.FieldByName('ID').AsInteger;
    cmdInsDesign.Parameters.ParamByName('UserID').Value := FUserID;
    cmdInsDesign.Execute;
  end;

  if datProductLineBids.FieldByName('RequestFloorBid').AsBoolean then
  begin
    cmdInsFloor.Parameters.ParamByName('JobID').Value := datJobInfo.FieldByName('ID').AsInteger;
    cmdInsFloor.Parameters.ParamByName('UserID').Value := FUserID;
    cmdInsFloor.Execute;
  end;

  if datProductLineBids.FieldByName('RequestTileBid').AsBoolean then
  begin
    cmdInsTile.Parameters.ParamByName('JobID').Value := datJobInfo.FieldByName('ID').AsInteger;
    cmdInsTile.Parameters.ParamByName('UserID').Value := FUserID;
    cmdInsTile.Execute;
  end;

  if datProductLineBids.FieldByName('RequestWoodBid').AsBoolean then
  begin
    cmdInsWood.Parameters.ParamByName('JobID').Value := datJobInfo.FieldByName('ID').AsInteger;
    cmdInsWood.Parameters.ParamByName('UserID').Value := FUserID;
    cmdInsWood.Execute;
  end;

  if datProductLineBids.FieldByName('RequestCarpetBid').AsBoolean then
  begin
    cmdInsCarpet.Parameters.ParamByName('JobID').Value := datJobInfo.FieldByName('ID').AsInteger;
    cmdInsCarpet.Parameters.ParamByName('UserID').Value := FUserID;
    cmdInsCarpet.Execute;
  end;

  if datProductLineBids.FieldByName('RequestWindowBid').AsBoolean then
  begin
    cmdInsWindow.Parameters.ParamByName('JobID').Value := datJobInfo.FieldByName('ID').AsInteger;
    cmdInsWindow.Parameters.ParamByName('UserID').Value := FUserID;
    cmdInsWindow.Execute;
  end;
  GetallData;
end;

procedure TfrmProductLines.sbCabinetMouseWheel(Sender: TObject;
  Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint;
  var Handled: Boolean);
begin
  with (Sender AS TScrollBox).VertScrollBar do
  begin
    Position := ScrollPos - (WheelDelta div 5);
  end; // with
  Handled := True;
end;

procedure TfrmProductLines.sbCabinetPRDMouseWheel(Sender: TObject;
  Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint;
  var Handled: Boolean);
begin
  with (Sender AS TScrollBox).VertScrollBar do
  begin
    Position := ScrollPos - (WheelDelta div 5);
  end; // with
  Handled := True;
end;

procedure TfrmProductLines.SetProductLineRole(const aUserID: String);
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

procedure TfrmProductLines.SetAccountManager(const Value: Boolean);
begin
  FAccountManager := Value;
end;

procedure TfrmProductLines.SetAllowProductLines(const aUserID: String);
begin
  FAllowCabinets := False;
  FAllowAppliance := False;
  FAllowSolidSurface := False;
  FAllowFloor := False;
  FAllowDesign := False;
  FAllowWindow := False;

  qryAllowProductLines.Close;
  qryAllowProductLines.Parameters.ParamByName('UserID').Value := aUserID;
  qryAllowProductLines.Open;
  if qryAllowProductLines.RecordCount = 1 then
  begin
    FAllowCabinets := qryAllowProductLines.FieldByName('AllowCabinets').AsBoolean;
    FAllowAppliance := qryAllowProductLines.FieldByName('AllowAppliance').AsBoolean;
    FAllowSolidSurface := qryAllowProductLines.FieldByName('AllowSolidSurface').AsBoolean;
    FAllowFloor := qryAllowProductLines.FieldByName('AllowFlooring').AsBoolean;
    FAllowTile := qryAllowProductLines.FieldByName('AllowFlooring').AsBoolean;
    FAllowWood := qryAllowProductLines.FieldByName('AllowFlooring').AsBoolean;
    FAllowCarpet := qryAllowProductLines.FieldByName('AllowFlooring').AsBoolean;
    FAllowDesign := qryAllowProductLines.FieldByName('AllowDesignServices').AsBoolean;
    FAllowWindow := qryAllowProductLines.FieldByName('AllowWindowCovering').AsBoolean;
  end;
  qryAllowProductLines.Close;
end;

procedure TfrmProductLines.SetJobID(const Value: Integer);
begin
  FJobID := Value;
end;

procedure TfrmProductLines.SetStyleDisabed;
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

procedure TfrmProductLines.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmProductLines.TileLockdown;
begin
  btnTLViewPO.Enabled := HasTileBid;

  edtRequestTileBid.Enabled := datProductLineBids.FieldByName('RequestTileBid').AsBoolean = False;
  edtNoFLBidReasonID.Enabled := datProductLineBids.FieldByName('RequestTileBid').AsBoolean = False;
  // edtTileBidComment.Enabled := datProductLineBids.FieldByName('RequestTileBid').AsBoolean = False;

  edtTileBidComment.Properties.ReadOnly := datProductLineBids.FieldByName('RequestTileBid').AsBoolean = True;
  if edtTileBidComment.Properties.ReadOnly then
    edtTileBidComment.Style.Color := clbtnFace
  else
    edtTileBidComment.Style.Color := clWindow;

  mTLDescription.Enabled := HasTileBid;
  edtTLServicesProvidedID.Enabled := HasTileBid;

  edtTLSoldDate.Enabled := HasTileBid and IsAdmin;
  edtTLSoldRevision.Enabled := HasTileBid and IsAdmin;
//  edtTLSoldAmount.Enabled := HasTileBid and IsAdmin;

//  edtTLRequestedDate.Enabled := HasTileBid and
//    (IsAdmin or datTile.FieldByName('Requested_Date').IsNull);
//
//  edtTLCompleteDate.Enabled := HasTileBid and
//    (IsAdmin or (datTile.FieldByName('Complete_Date').IsNull and
//    not(datTile.FieldByName('Requested_Date').IsNull)));
//
//  edtTLBidSentDate.Enabled := HasTileBid and
//    (IsAdmin or (datTile.FieldByName('BidSent_Date').IsNull and
//    not(datTile.FieldByName('Requested_Date').IsNull) and
//    not(datTile.FieldByName('Complete_Date').IsNull)));
//
//  edtTLBidSentAmount.Enabled := HasTileBid;// and
//    (IsAdmin or (datTile.FieldByName('BidSent_Amount').IsNull and
//    not(datTile.FieldByName('Requested_Date').IsNull)));

//  edtTLFinalizedDate.Enabled := HasTileBid and
//    (IsAdmin or (FAllowTile and datTile.FieldByName('Finalized_Date').IsNull));
  edtTLSoldRevision.Enabled := HasTileBid and
    (IsAdmin or (FAllowTile and datTile.FieldByName('Sold_Revision').IsNull));
//  edtTLFinalizedAmount.Enabled := HasTileBid and
//    (IsAdmin or (FAllowTile and datTile.FieldByName('Finalized_Amount').IsNull));
  edtTLMaterialsReceived.Enabled := HasTileBid and
    (IsAdmin or (FAllowTile and datTile.FieldByName('Materials_Delivered').IsNull));
//  edtTLSiteInspectionScheduled.Enabled := HasTileBid and
//    (IsAdmin or (FAllowTile and datTile.FieldByName('SiteInspection_Scheduled').IsNull));
//  edtTLSiteInspectionComplete.Enabled := HasTileBid and
//    (IsAdmin or (FAllowTile and datTile.FieldByName('SiteInspection_Complete').IsNull));
//  edtTLSiteIssuesCount.Enabled := HasTileBid and
//    (IsAdmin or (FAllowTile and datTile.FieldByName('SiteIssues_Count').IsNull));
//  edtTLSiteIssuesSent.Enabled := HasTileBid and
//    (IsAdmin or (FAllowTile and datTile.FieldByName('SiteIssues_Sent').IsNull));
//  edtTLSiteIssuesComplete.Enabled := HasTileBid and
//    (IsAdmin or (FAllowTile and datTile.FieldByName('SiteIssues_Complete').IsNull));
//  edtTLDeliveryInstallScheduled.Enabled := HasTileBid and
//    (IsAdmin or (FAllowTile and datTile.FieldByName('DeliveryInstall_Scheduled').IsNull));
  edtTLDeliveryInstallComplete.Enabled := HasTileBid and
    (IsAdmin or (FAllowTile and datTile.FieldByName('DeliveryInstall_Complete').IsNull));
//  edtTLInstallInspectedScheduled.Enabled := HasTileBid and
//    (IsAdmin or (FAllowTile and datTile.FieldByName('InstallInspected_Complete').IsNull));

//  edtTLDepositInvoiced.Enabled := False;
//  edtTLDepositReceived.Enabled := False;
//  edtTLPreLienSent.Enabled := False;
//  edtTLPreBillSent.Enabled := False;
//  edtTLFinalInvoice.Enabled := False;
//  edtTLClosedByPayment.Enabled := False;
//  edtTLClosedByPaymentUser.Enabled := False;
//  edtTLClosedByPaymentDate.Enabled := False;
//  edtTLDeliveryInstallComments.Enabled := False;
end;

procedure TfrmProductLines.tvAllFollowUpsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmProductLines.tvBillContactDblClick(Sender: TObject);
var
  frmJobContactList: TfrmJobContactList;
  FSelectedContactID: Integer;
begin
  Screen.Cursor := crHourglass;

  frmJobContactList := TfrmJobContactList.Create(Self);
  try
    frmJobContactList.JobID := FJobID;
    frmJobContactList.Role := 'Billing Contact';
    frmJobContactList.UserID := UserID;
    frmJobContactList.SelectedContactID := datAppliance.FieldByName('BillingContactID').AsInteger;
    frmJobContactList.ShowModal;
  finally
    FSelectedContactID := frmJobContactList.SelectedContactID;
    frmJobContactList.Release;
    Screen.Cursor := crDefault;
    if FSelectedContactID <> -1 then
    begin
      if (ContainsText(FProductLine, 'Design Service')) then
      begin
        if not(datDesign.State in [dsEdit, dsInsert]) then datDesign.Edit;
        datDesign.FieldByName('BillingContactID').AsInteger := FSelectedContactID;
      end;

      if (ContainsText(FProductLine, 'Cabinet')) then
      begin
        if not(datCabinet.State in [dsEdit, dsInsert]) then datCabinet.Edit;
        datCabinet.FieldByName('BillingContactID').AsInteger := FSelectedContactID;
      end;

      if (ContainsText(FProductLine, 'Solid Surface')) then
      begin
        if not(datCounterTop.State in [dsEdit, dsInsert]) then datCounterTop.Edit;
        datCounterTop.FieldByName('BillingContactID').AsInteger := FSelectedContactID;
      end;

      if (ContainsText(FProductLine, 'Flooring')) then
      begin
        if not(datFloor.State in [dsEdit, dsInsert]) then datFloor.Edit;
        datFloor.FieldByName('BillingContactID').AsInteger := FSelectedContactID;
      end;

      if (ContainsText(FProductLine, 'Appliance')) then
      begin
        if not(datAppliance.State in [dsEdit, dsInsert]) then datAppliance.Edit;
        datAppliance.FieldByName('BillingContactID').AsInteger := FSelectedContactID;
      end;

      if (ContainsText(FProductLine, 'Window Covering')) then
      begin
        if not(datWindow.State in [dsEdit, dsInsert]) then datWindow.Edit;
        datWindow.FieldByName('BillingContactID').AsInteger := FSelectedContactID;
      end;
    end;
    SaveData;
  end;
end;

procedure TfrmProductLines.tvBillContactEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvBillContactEmail then AAllow := True;
end;

procedure TfrmProductLines.tvDeliveryEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmProductLines.tvFollowUpsCanFocusRecord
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

procedure TfrmProductLines.tvFollowUpsColumnHeaderClick
  (Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then abort;
end;

procedure TfrmProductLines.tvFollowUpsCustomDrawColumnHeader
  (Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProductLines.tvFollowUpsEditing(Sender: TcxCustomGridTableView;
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

procedure TfrmProductLines.tvFollowUpsEditKeyDown
  (Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_DOWN) or (Key = VK_UP) then abort;
end;

procedure TfrmProductLines.tvFollowUpsTeamTextStylesGetContentStyle(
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

procedure TfrmProductLines.tvJobContactsDblClick(Sender: TObject);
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

procedure TfrmProductLines.tvJobContactsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvJobContactsEmail then AAllow := True;
end;

procedure TfrmProductLines.tvMeetingsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmProductLines.tvOPSFollowUpCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
      (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmProductLines.tvOPSFollowUpEditing(Sender: TcxCustomGridTableView;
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

procedure TfrmProductLines.tvOPSFollowUpProductLineIDStylesGetContentStyle(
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

procedure TfrmProductLines.tvPLSummaryCellClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  APoint: TPoint;
  AHitTest: TcxCustomGridHitTest;
  iRecordID: Integer;
begin
  APoint := GetMouseCursorPos;
  APoint := Sender.Site.ScreenToClient((APoint));
  AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);

  if AHitTest is TcxGridRecordHitTest then
  begin
    iRecordID := tvPLSummary.Controller.SelectedRecords[0].RecordIndex;
    FProductLine := tvPLSummary.DataController.GetValue(iRecordID, tvPLSummaryProductLine.Index);
    FProductLineID := StrToIntDef(tvPLSummary.DataController.GetValue(iRecordID, tvPLSummaryProductLineID.Index),0);

    pnlBillingContact.Visible := not(FProductLine = 'Acct. Manager' );
    PositionPanels(FProductLine);
  end;

  tvBillContact.OptionsView.NoDataToDisplayInfoText := FProductLine + ' Billing Contact not Assigned';

  qryBillingContacts.Filter := 'ProductLine = ' + QuotedStr(FProductLine);

  FilterOPSFollowUps(FProductLineID, FProductLine);

  Screen.Cursor := crDefault;
end;

procedure TfrmProductLines.tvPLSummaryProductLineStylesGetContentStyle
  (Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := VarToStr(ARecord.Values[AItem.Index]);
  if (ContainsText(ProductLine, 'Manager')) then aStyle := gasBinder.styAccountManager;
  if (ContainsText(ProductLine, 'Design Service')) then AStyle := gasBinder.styDesign;
  if (ContainsText(ProductLine, 'Cabinet')) then AStyle := gasBinder.styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then AStyle := gasBinder.stySolidSurface;
  if (ContainsText(ProductLine, 'Floor')) then AStyle := gasBinder.styFlooring;
  if (ContainsText(ProductLine, 'Tile')) then AStyle := gasBinder.styTile;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then AStyle := gasBinder.styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := gasBinder.styAppliance;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := gasBinder.styWindow;
end;

procedure TfrmProductLines.tvTWCSubProductLineStylesGetContentStyle(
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

procedure TfrmProductLines.UpdateBillingContact(const aJobID: Integer;
  const aProductType: String);
begin
  if (ContainsText(FProductLine, 'Cabinet')) then
  begin
    if not(datCabinet.State in [dsEdit, dsInsert]) then datCabinet.Edit;
    datCabinet.FieldByName('BillingContactID').Clear;
  end;

  if (ContainsText(FProductLine, 'Appliance')) then
  begin
    if not(datAppliance.State in [dsEdit, dsInsert]) then datAppliance.Edit;
    datAppliance.FieldByName('BillingContactID').Clear;
  end;

  if (ContainsText(FProductLine, 'Solid Surface')) then
  begin
    if not(datCounterTop.State in [dsEdit, dsInsert]) then datCounterTop.Edit;
    datCounterTop.FieldByName('BillingContactID').Clear;
  end;

  if (ContainsText(FProductLine, 'Flooring')) then
  begin
    if not(datFloor.State in [dsEdit, dsInsert]) then datFloor.Edit;
    datFloor.FieldByName('BillingContactID').Clear;
  end;

  if (ContainsText(FProductLine, 'Design Service')) then
  begin
    if not(datDesign.State in [dsEdit, dsInsert]) then datDesign.Edit;
    datDesign.FieldByName('BillingContactID').Clear;
  end;

  if (ContainsText(FProductLine, 'Window Covering')) then
  begin
    if not(datWindow.State in [dsEdit, dsInsert]) then datWindow.Edit;
    datWindow.FieldByName('BillingContactID').Clear;
  end;
  SaveData;
end;

procedure TfrmProductLines.UpdateJobRole(const aRole: String;
  const aJobID: Integer);
var
  SQL: String;
begin
  SQL := 'UPDATE PCJobData SET Role_' + StringReplace(aRole, ' ', '_',
    [rfReplaceAll]) + ' = NULL WHERE ID = ' + IntToStr(aJobID);

  updJobRole.CommandText := SQL;
  updJobRole.Execute;
end;

procedure TfrmProductLines.ViewOperations(const aProductLine: String);
var
  frmOperationDEF: TfrmOperationDEF;
begin
  Screen.Cursor := crSQLWait;
  frmOperationDEF := TfrmOperationDEF.Create(self);
  try
    frmOperationDEF.JobID := FJobID;
    frmOperationDEF.ProductLineID := GetProductLineID(aProductLine);
    frmOperationDEF.UserID := FUserID;
    frmOperationDEF.ShowModal;
  finally
    frmOperationDEF.Release;
    GetAllData;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductLines.FilterOPSFollowUps(const aProductLineID: integer;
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

procedure TfrmProductLines.ViewPOs(const aProductLine: String);
var
  frmProductPurchaseOrders: TfrmProductPurchaseOrders;
begin
  Screen.Cursor := crHourglass;
  SaveData;
  frmProductPurchaseOrders := TfrmProductPurchaseOrders.Create(Self);
  try
    frmProductPurchaseOrders.JobID := FJobID;
    frmProductPurchaseOrders.ProductLineID := GetProductLineID(aProductLine);
    frmProductPurchaseOrders.UserID := FUserID;
    frmProductPurchaseOrders.Operations := FOperations;
    frmProductPurchaseOrders.ShowModal;
  finally
    frmProductPurchaseOrders.Release;
  end;
  GetAllData;
  btnViewPO.Caption := 'View PO''s ('+IntToStr(GetPOCount(FJobID, FProductLineID))+')';
  Screen.Cursor := crDefault;
end;

procedure TfrmProductLines.ViewWOs;
var
  frmProductWorkOrders: TfrmProductWorkOrders;
  frmCabinetWorkOrders: TfrmCabinetWorkOrders;
begin
  Screen.Cursor := crHourglass;
  SaveData;

  if FProductLine = 'Cabinets' then
  begin
    frmCabinetWorkOrders := TfrmCabinetWorkOrders.Create(self);
    try
      frmCabinetWorkOrders.JobID := FJobID;
      frmCabinetWorkOrders.ShowModal;
    finally
      frmCabinetWorkOrders.Release;
    end;
  end
  else
  begin
    frmProductWorkOrders := TfrmProductWorkOrders.Create(Self);
    try
      frmProductWorkOrders.JobID := FJobID;
      frmProductWorkOrders.ProductLineID := FProductLineID;
      frmProductWorkOrders.UserID := FUserID;
      frmProductWorkOrders.AccountManager := FAccountManager;
      frmProductWorkOrders.Operations := FOperations;
      frmProductWorkOrders.ShowModal;
    finally
      frmProductWorkOrders.Release;
      btnViewWO.Caption := 'View WO''s ('+IntToStr(GetWOCount(FJobID, FProductLineID))+')';
    end;
  end;
  GetAllData;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductLines.WindowLockdown;
begin
  btnWCViewPO.Enabled := HasWindowBid;

//  btnFinalizeWindow.Visible := (btnAdmin.Down or FAllowWindow) and
//    FShowWindow and not(FShowAppliance and FShowCounterTop and FShowDesign and
//    FShowFloor);

  edtWCRequestBid.Enabled := datProductLineBids.FieldByName('RequestWindowBid')
    .AsBoolean = False;
  edtNoWCBidReasonID.Enabled := datProductLineBids.FieldByName
    ('RequestWindowBid').AsBoolean = False;
  // edtWindowBidComment.Enabled := datProductLineBids.FieldByName('RequestWindowBid').AsBoolean = False;
  edtWindowBidComment.Properties.ReadOnly := datProductLineBids.FieldByName
    ('RequestWindowBid').AsBoolean = True;
  if edtWindowBidComment.Properties.ReadOnly then
    edtWindowBidComment.Style.Color := clbtnFace
  else
    edtWindowBidComment.Style.Color := clWindow;

  mWCDescription.Enabled := HasWindowBid;
  edtWCServicesProvidedID.Enabled := HasWindowBid;

//  edtWCRequestedDate.Enabled := HasWindowBid and
//    (IsAdmin or datWindow.FieldByName('Requested_Date').IsNull);

//  edtWCCompleteDate.Enabled := HasWindowBid and
//    (IsAdmin or (datWindow.FieldByName('Complete_Date').IsNull and
//    not(datWindow.FieldByName('Requested_Date').IsNull)));

//  edtWCBidSentDate.Enabled := HasWindowBid and
//    (IsAdmin or (datWindow.FieldByName('BidSent_Date').IsNull and
//    not(datWindow.FieldByName('Requested_Date').IsNull) and
//    not(datWindow.FieldByName('Complete_Date').IsNull)));

//  edtWCBidSentAmount.Enabled := HasWindowBid and
//    (IsAdmin or (datWindow.FieldByName('BidSent_Amount').IsNull and
//    not(datWindow.FieldByName('Requested_Date').IsNull)));

//  edtWCSoldDate.Enabled := HasWindowBid and IsAdmin;
//  edtWCBidRevision.Enabled := HasWindowBid and IsAdmin;
//  edtWCSoldAmount.Enabled := HasWindowBid and IsAdmin;

//  edtWCFinalizedDate.Enabled := HasWindowBid and
//    (IsAdmin or (FAllowWindow and datWindow.FieldByName('Finalized_Date').IsNull));

//  edtWCSoldRevision.Enabled := HasWindowBid and
//    (IsAdmin or (FAllowWindow and datWindow.FieldByName('Sold_Revision').IsNull));

//  edtWCFinalizedAmount.Enabled := HasWindowBid and
//    (IsAdmin or (FAllowWindow and datWindow.FieldByName('Finalized_Amount').IsNull));

//  edtWCMaterialDelivered.Enabled := HasWindowBid and
//    (IsAdmin or (FAllowWindow and datWindow.FieldByName('Materials_Delivered').IsNull));
//
//  edtWCSiteInspection.Enabled := HasWindowBid and
//    (IsAdmin or (FAllowWindow and datWindow.FieldByName('SiteInspection_Scheduled').IsNull));
//
//  edtWCSiteInspectionComplete.Enabled := HasWindowBid and
//    (IsAdmin or (FAllowWindow and datWindow.FieldByName('SiteInspection_Complete').IsNull));
//
//  edtWCSiteIssuesNum.Enabled := HasWindowBid and
//    (IsAdmin or (FAllowWindow and datWindow.FieldByName('SiteIssues_Count').IsNull));
//
//  edtWCSiteIssuesSent.Enabled := HasWindowBid and
//    (IsAdmin or (FAllowWindow and datWindow.FieldByName('SiteIssues_Sent').IsNull));
//
//  edtWCSiteIssuesComplete.Enabled := HasWindowBid and
//    (IsAdmin or (FAllowWindow and datWindow.FieldByName('SiteIssues_Complete').IsNull));
//
//  edtWCDeliveryInstallDate.Enabled := HasWindowBid and
//    (IsAdmin or (FAllowWindow and datWindow.FieldByName('DeliveryInstall_Scheduled').IsNull));
//
//  edtWCDeliveryInstallComplete.Enabled := HasWindowBid and
//    (IsAdmin or (FAllowWindow and datWindow.FieldByName('DeliveryInstall_Complete').IsNull));
//
//  edtWCDeliveryInstallInspected.Enabled := HasWindowBid and
//    (IsAdmin or (FAllowWindow and datWindow.FieldByName('InstallInspected_Scheduled').IsNull));
//
//  edtWCDelInstallInspComplete.Enabled := HasWindowBid and
//    (IsAdmin or (FAllowWindow and datWindow.FieldByName('InstallInspected_Complete').IsNull));
//
//  edtWCDepositInvoiced.Enabled := False;
//  edtWCDepositReceived.Enabled := False;
//  edtWCPreBillSent.Enabled := False;
//  edtWCFinalInvoice.Enabled := False;
//  edtWCClosedByPayment.Enabled := False;
//  edtWCClosedByPaymentUser.Enabled := False;
//  edtWCClosedByPaymentDate.Enabled := False;
//  edtWCDeliveryInstallComments.Enabled := False;
end;

procedure TfrmProductLines.WoodLockdown;
begin
  btnWDViewPO.Enabled := HasWoodBid;

  edtRequestWoodBid.Enabled := datProductLineBids.FieldByName('RequestWoodBid').AsBoolean = False;
  edtNoFLBidReasonID.Enabled := datProductLineBids.FieldByName('RequestWoodBid').AsBoolean = False;
  // edtWoodBidComment.Enabled := datProductLineBids.FieldByName('RequestWoodBid').AsBoolean = False;

  edtWoodBidComment.Properties.ReadOnly := datProductLineBids.FieldByName('RequestWoodBid').AsBoolean = True;
  if edtWoodBidComment.Properties.ReadOnly then
    edtWoodBidComment.Style.Color := clbtnFace
  else
    edtWoodBidComment.Style.Color := clWindow;

  mWDDescription.Enabled := HasWoodBid;
  edtWDServicesProvidedID.Enabled := HasWoodBid;

  edtWDSoldDate.Enabled := HasWoodBid and IsAdmin;
  edtWDSoldRevision.Enabled := HasWoodBid and IsAdmin;
//  edtWDSoldAmount.Enabled := HasWoodBid and IsAdmin;

//  edtWDRequestedDate.Enabled := HasWoodBid and
//    (IsAdmin or datWood.FieldByName('Requested_Date').IsNull);
//
//  edtWDCompleteDate.Enabled := HasWoodBid and
//    (IsAdmin or (datWood.FieldByName('Complete_Date').IsNull and
//    not(datWood.FieldByName('Requested_Date').IsNull)));
//
//  edtWDBidSentDate.Enabled := HasWoodBid and
//    (IsAdmin or (datWood.FieldByName('BidSent_Date').IsNull and
//    not(datWood.FieldByName('Requested_Date').IsNull) and
//    not(datWood.FieldByName('Complete_Date').IsNull)));

//  edtWDBidSentAmount.Enabled := HasWoodBid and
//    (IsAdmin or (datWood.FieldByName('BidSent_Amount').IsNull and
//    not(datWood.FieldByName('Requested_Date').IsNull)));

//  edtWDFinalizedDate.Enabled := HasWoodBid and
//    (IsAdmin or (FAllowWood and datWood.FieldByName('Finalized_Date').IsNull));
//  edtWDSoldRevision.Enabled := HasWoodBid and
//    (IsAdmin or (FAllowWood and datWood.FieldByName('Sold_Revision').IsNull));
//  edtWDFinalizedAmount.Enabled := HasWoodBid and
//    (IsAdmin or (FAllowWood and datWood.FieldByName('Finalized_Amount').IsNull));
//  edtWDMaterialsReceived.Enabled := HasWoodBid and
//    (IsAdmin or (FAllowWood and datWood.FieldByName('Materials_Delivered').IsNull));
//  edtWDSiteInspectionScheduled.Enabled := HasWoodBid and
//    (IsAdmin or (FAllowWood and datWood.FieldByName('SiteInspection_Scheduled').IsNull));
//  edtWDSiteInspectionComplete.Enabled := HasWoodBid and
//    (IsAdmin or (FAllowWood and datWood.FieldByName('SiteInspection_Complete').IsNull));
//  edtWDSiteIssuesCount.Enabled := HasWoodBid and
//    (IsAdmin or (FAllowWood and datWood.FieldByName('SiteIssues_Count').IsNull));
//  edtWDSiteIssuesSent.Enabled := HasWoodBid and
//    (IsAdmin or (FAllowWood and datWood.FieldByName('SiteIssues_Sent').IsNull));
//  edtWDSiteIssuesComplete.Enabled := HasWoodBid and
//    (IsAdmin or (FAllowWood and datWood.FieldByName('SiteIssues_Complete').IsNull));
//  edtWDDeliveryInstallScheduled.Enabled := HasWoodBid and
//    (IsAdmin or (FAllowWood and datWood.FieldByName('DeliveryInstall_Scheduled').IsNull));
//  edtWDDeliveryInstallComplete.Enabled := HasWoodBid and
//    (IsAdmin or (FAllowWood and datWood.FieldByName('DeliveryInstall_Complete').IsNull));
//  edtWDInstallInspectedScheduled.Enabled := HasWoodBid and
//    (IsAdmin or (FAllowWood and datWood.FieldByName('InstallInspected_Complete').IsNull));

//  edtWDDepositInvoiced.Enabled := False;
//  edtWDDepositReceived.Enabled := False;
//  edtWDPreLienSent.Enabled := False;
//  edtWDPreBillSent.Enabled := False;
//  edtWDFinalInvoice.Enabled := False;
//  edtWDClosedByPayment.Enabled := False;
//  edtWDClosedByPaymentUser.Enabled := False;
//  edtWDClosedByPaymentDate.Enabled := False;
//  edtWDDeliveryInstallComments.Enabled := False;
end;

procedure TfrmProductLines.edtCustomerJobStatusPropertiesChange(
  Sender: TObject);
begin
  edtCustomerJobStatus.Style.Color := $008080FF;

  if ContainsText(edtCustomerJobStatus.Text,'Not Awarded') then
    edtCustomerJobStatus.Style.Color := $008080FF
  else
  if ContainsText(edtCustomerJobStatus.Text, 'Awarded') then
    edtCustomerJobStatus.Style.Color := clMoneyGreen
  else
  if ContainsText(edtCustomerJobStatus.Text, 'Bidding') then
    edtCustomerJobStatus.Style.Color := clYellow;
end;

end.


