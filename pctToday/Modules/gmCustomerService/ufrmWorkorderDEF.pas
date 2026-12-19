unit ufrmWorkorderDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList, Data.DB,
  Data.Win.ADODB, JvExExtCtrls, JvExtComponent, JvCaptionPanel, Vcl.ExtCtrls,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, cxDropDownEdit, cxCalendar, cxDBEdit, cxMaskEdit, cxTextEdit, cxLabel,
  Vcl.ComCtrls, Vcl.ToolWin, System.UItypes, Vcl.StdCtrls, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid,
  cxCurrencyEdit, cxDBLookupComboBox, cxBlobEdit, cxMemo, cxSpinEdit, cxTimeEdit,
  cxHyperLinkEdit, System.StrUtils, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPSContainerLnk,
  dxPSPrVwAdv, dxPSPrVwRibbon, dxPSLbxLnk, JvComponentBase, JvCreateProcess,
  dxPSImgLnk, dxUIAClasses;

type
  TfrmWorkorderDEF = class(TForm)
    pnlToolBar: TPanel;
    pnlJobInfo: TJvCaptionPanel;
    pnlRequest: TJvCaptionPanel;
    pnlProcessing: TJvCaptionPanel;
    pnlStage345: TPanel;
    pnlScoring: TJvCaptionPanel;
    pnlManu: TJvCaptionPanel;
    pnlAppointment: TJvCaptionPanel;
    qryJobInfo: TADODataSet;
    datWorkOrder: TADODataSet;
    datWORequests: TADODataSet;
    datWOInstructions: TADODataSet;
    datWOFollowUps: TADODataSet;
    dsJobInfo: TDataSource;
    dsWorkOrder: TDataSource;
    dsWORequests: TDataSource;
    dsWOInstructions: TDataSource;
    dsWOFollowUps: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    lblWoNumber: TcxLabel;
    lblContractor: TcxLabel;
    edWoNumber: TcxDBTextEdit;
    edContractor: TcxDBTextEdit;
    lblJobNumber: TcxLabel;
    edJobNumber: TcxDBTextEdit;
    lblPart: TcxLabel;
    lblBuyer: TcxLabel;
    edBuyer: TcxDBTextEdit;
    lblOwner: TcxLabel;
    edOwner: TcxDBTextEdit;
    lblJobName: TcxLabel;
    edJobName: TcxDBTextEdit;
    lblJobLocation: TcxLabel;
    lblStreetNum: TcxLabel;
    edStreetNum: TcxDBTextEdit;
    edSuitePOBox: TcxDBTextEdit;
    cxLabel1: TcxLabel;
    edLotNum: TcxDBTextEdit;
    lblStreetAddress: TcxLabel;
    edStreetName: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    edClosedByDel: TcxDBDateEdit;
    cxLabel3: TcxLabel;
    edInstallScorecardDate: TcxDBDateEdit;
    cxLabel4: TcxLabel;
    edPLComp: TcxDBDateEdit;
    lblLotNumber: TcxLabel;
    tbButtons: TToolBar;
    btnSave: TToolButton;
    ToolButton2: TToolButton;
    btnCancel: TToolButton;
    grdRequests: TcxGrid;
    tvRequests: TcxGridDBTableView;
    tvRequestsID: TcxGridDBColumn;
    tvRequestsJobID: TcxGridDBColumn;
    tvRequestswonum: TcxGridDBColumn;
    tvRequestsType: TcxGridDBColumn;
    tvRequestsComments: TcxGridDBColumn;
    tvRequestsRoom_Num: TcxGridDBColumn;
    tvRequestsCab_Num: TcxGridDBColumn;
    lvRequests: TcxGridLevel;
    lblRegion: TcxLabel;
    cbRegion: TcxDBComboBox;
    lblWorkorderClass: TcxLabel;
    cbWorkorderClass: TcxDBComboBox;
    lblWhoRequested: TcxLabel;
    edWhoRequested: TcxDBTextEdit;
    cxLabel5: TcxLabel;
    edWhoRequestedPhone: TcxDBTextEdit;
    lblProblemArises: TcxLabel;
    edProblemArises: TcxDBDateEdit;
    lblRequestTurnedIn: TcxLabel;
    edRequestTurnedIn: TcxDBDateEdit;
    lblJobDelay: TLabel;
    cbCauseJobDelay: TcxDBComboBox;
    Label2: TLabel;
    cbBillable: TcxDBComboBox;
    lblRequestCause: TLabel;
    cbRequestCause: TcxDBComboBox;
    lblDiscussed: TLabel;
    dbSolutionDiscussed: TcxDBDateEdit;
    lblCustApproved: TLabel;
    dbCustomerApproved: TcxDBDateEdit;
    Label3: TLabel;
    cbLogistics: TcxDBComboBox;
    cxLabel6: TcxLabel;
    dbFinalized: TcxDBDateEdit;
    cxLabel8: TcxLabel;
    edFinalized: TcxDBCurrencyEdit;
    cxLabel9: TcxLabel;
    dbPayReceived: TcxDBDateEdit;
    cxLabel7: TcxLabel;
    edworkorderCancelDate: TcxDBDateEdit;
    lblOneComplete: TLabel;
    dbStage1Complete: TcxDBDateEdit;
    edtJobLocation: TcxDBTextEdit;
    lblComments: TcxLabel;
    memComments: TcxDBMemo;
    cxLabel11: TcxLabel;
    memReason: TcxDBMemo;
    lblWorkorderWritten: TcxLabel;
    edWorkorderWritten: TcxDBDateEdit;
    edPartsNeededHeader: TcxDBTextEdit;
    cxLabel10: TcxLabel;
    edTargetedShopComplete: TcxDBDateEdit;
    Label4: TLabel;
    dbStage2Complete: TcxDBDateEdit;
    grdInstructions: TcxGrid;
    tvInstructions: TcxGridDBTableView;
    tvInstructionsID: TcxGridDBColumn;
    tvInstructionsJobNum: TcxGridDBColumn;
    tvInstructionsPart: TcxGridDBColumn;
    tvInstructionswonum: TcxGridDBColumn;
    tvInstructionsType: TcxGridDBColumn;
    tvInstructionsQuantity: TcxGridDBColumn;
    tvInstructionsCategory: TcxGridDBColumn;
    tvInstructionsParts: TcxGridDBColumn;
    tvInstructionsInstructions: TcxGridDBColumn;
    tvInstructionsWood_Type: TcxGridDBColumn;
    tvInstructionsFinish_Type: TcxGridDBColumn;
    tvInstructionsFinish_Color: TcxGridDBColumn;
    tvInstructionsMfgDate: TcxGridDBColumn;
    tvInstructionsFinishDate: TcxGridDBColumn;
    tvInstructionsLoggedInBy: TcxGridDBColumn;
    tvInstructionsLoggedInDate: TcxGridDBColumn;
    tvInstructionsCommitDate: TcxGridDBColumn;
    tvInstructionsCompletedQty: TcxGridDBColumn;
    tvInstructionsCompletedDate: TcxGridDBColumn;
    tvInstructionsCompletedBy: TcxGridDBColumn;
    tvInstructionsLocationCode: TcxGridDBColumn;
    tvInstructionsShippedQty: TcxGridDBColumn;
    tvInstructionsShippedDate: TcxGridDBColumn;
    tvInstructionsShippedBy: TcxGridDBColumn;
    tvInstructionsWOScannedComment: TcxGridDBColumn;
    lvInstructions: TcxGridLevel;
    lblWoReceived: TcxLabel;
    edWoReceived: TcxDBDateEdit;
    edBinNum: TcxDBTextEdit;
    lblTechnician: TcxLabel;
    edTechnician: TcxDBTextEdit;
    lblStopNum: TcxLabel;
    edStopNum: TcxDBTextEdit;
    cxLabel12: TcxLabel;
    edApptDate: TcxDBDateEdit;
    cxLabel13: TcxLabel;
    edApptTime: TcxDBTimeEdit;
    lblAppointmentTime: TcxLabel;
    edAppointmentTime: TcxDBTextEdit;
    lblArrivalTime: TcxLabel;
    edArrivalTime: TcxDBTextEdit;
    cxLabel14: TcxLabel;
    edScheduledBy: TcxDBTextEdit;
    cxLabel15: TcxLabel;
    edScheduledDate: TcxDBDateEdit;
    cxLabel16: TcxLabel;
    edApptComplete: TcxDBComboBox;
    cxLabel18: TcxLabel;
    edOnTime: TcxDBComboBox;
    cxLabel17: TcxLabel;
    edApptCompDate: TcxDBDateEdit;
    Label5: TLabel;
    edApptLoggedDate: TcxDBDateEdit;
    Label6: TLabel;
    edApptLoggedBy: TcxDBTextEdit;
    qryCECount: TADODataSet;
    qryCategory: TADODataSet;
    dsCategory: TDataSource;
    qryFinishType: TADODataSet;
    dsFinishType: TDataSource;
    pnlFollowUp: TJvCaptionPanel;
    pnlCustomerService: TPanel;
    Label7: TLabel;
    dbShippedDate: TcxDBDateEdit;
    qryCustomerService: TADODataSet;
    dsCustomerService: TDataSource;
    lblName: TLabel;
    lblTitle: TLabel;
    lblOffice: TLabel;
    lblCell: TLabel;
    Label9: TLabel;
    lblEmail: TLabel;
    cxLabel19: TcxLabel;
    edtName: TcxDBTextEdit;
    edtTitle: TcxDBTextEdit;
    edtPhone: TcxDBTextEdit;
    edtCell: TcxDBTextEdit;
    edtHomePhone: TcxDBTextEdit;
    edtEmail: TcxDBHyperLinkEdit;
    edtPart: TcxDBTextEdit;
    qryGetSalesRepRegion: TADODataSet;
    btnPrint: TToolButton;
    btnPrintWO: TToolButton;
    btnShowWOForm: TToolButton;
    updWOStage: TADOCommand;
    ToolButton4: TToolButton;
    btnWOErrors: TToolButton;
    ToolButton5: TToolButton;
    btnUpLoad: TToolButton;
    btnViewPictures: TToolButton;
    ToolButton6: TToolButton;
    btnContacts: TToolButton;
    ToolButton7: TToolButton;
    btnRequestSchedule: TToolButton;
    ToolButton8: TToolButton;
    btnAddMTO: TToolButton;
    ToolButton9: TToolButton;
    btnCommitedShipDate: TToolButton;
    updShippedDate: TADOCommand;
    ToolButton10: TToolButton;
    btnAdmin: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    qryJobNum: TADODataSet;
    edtJobNum: TcxTextEdit;
    cbPart: TcxComboBox;
    qryCity: TADODataSet;
    grdFollowUps: TcxGrid;
    tvFollowUps: TcxGridDBTableView;
    tvFollowUpsID: TcxGridDBColumn;
    tvFollowUpsLogInDate: TcxGridDBColumn;
    tvFollowUpsLoggedInBy: TcxGridDBColumn;
    tvFollowUpscontact: TcxGridDBColumn;
    tvFollowUpsComment: TcxGridDBColumn;
    tvFollowUpsactiontaken: TcxGridDBColumn;
    tvFollowUpsNewWorkOrderDate: TcxGridDBColumn;
    tvFollowUpsProductType: TcxGridDBColumn;
    lvFollowUps: TcxGridLevel;
    qryActionTaken: TADOQuery;
    dsActionTaken: TDataSource;
    qryWoodSearch: TADOQuery;
    dsWoodSearch: TDataSource;
    qryFinishColorSearch: TADOQuery;
    dsFinishColorSearch: TDataSource;
    updWONext: TADOCommand;
    ToolButton11: TToolButton;
    btnUpdateFollowUps: TToolButton;
    ToolButton12: TToolButton;
    qryJobNumPart: TADODataSet;
    updwobinnum: TADOCommand;
    lbStatus: TLabel;
    qryAllComplete: TADODataSet;
    qryJobErrorCount: TADODataSet;
    btnBillInfo: TButton;
    edtAppointmentLength: TcxDBCurrencyEdit;
    btnFieldCalendar: TButton;
    JvCreateProcess: TJvCreateProcess;
    btnCancelWO: TButton;
    cxLabel20: TcxLabel;
    edtWorkOrderWrittenBy: TcxDBTextEdit;
    cmdMiscFollowUp: TADOCommand;
    edtDoorOrderDate: TcxDBDateEdit;
    edtMfgStart: TcxDBDateEdit;
    edtCommittedDelv: TcxDBDateEdit;
    cxLabel21: TcxLabel;
    cxLabel22: TcxLabel;
    cxLabel23: TcxLabel;
    qryApplianceInfo: TADODataSet;
    dsApplianceInfo: TDataSource;
    cxLabel24: TcxLabel;
    edtInstallCompleteDate: TcxDBDateEdit;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datWORequestsNewRecord(DataSet: TDataSet);
    procedure tvRequestsColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvRequestsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvRequestsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvRequestsEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure tvRequestsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbStage1CompleteEnter(Sender: TObject);
    procedure tvInstructionsCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure edApptCompleteEnter(Sender: TObject);
    procedure edApptCompletePropertiesCloseUp(Sender: TObject);
    procedure edOnTimePropertiesCloseUp(Sender: TObject);
    procedure edOnTimeExit(Sender: TObject);
    procedure datWOInstructionsBeforePost(DataSet: TDataSet);
    procedure datWOFollowUpsBeforePost(DataSet: TDataSet);
    procedure datWorkOrderBeforePost(DataSet: TDataSet);
    procedure grdRequestsEnter(Sender: TObject);
    procedure grdInstructionsEnter(Sender: TObject);
    procedure grdFollowUpEnter(Sender: TObject);
    procedure datWorkOrderNewRecord(DataSet: TDataSet);
    procedure datWOFollowUpsNewRecord(DataSet: TDataSet);
    procedure edtEmailEnter(Sender: TObject);
    procedure edtEmailExit(Sender: TObject);
    procedure cbWorkorderClassPropertiesCloseUp(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure btnPrintWOClick(Sender: TObject);
    procedure btnShowWOFormClick(Sender: TObject);
    procedure datWorkOrderAfterPost(DataSet: TDataSet);
    procedure btnUpLoadClick(Sender: TObject);
    procedure btnViewPicturesClick(Sender: TObject);
    procedure btnRequestScheduleClick(Sender: TObject);
    procedure btnAddMTOClick(Sender: TObject);
    procedure btnCommitedShipDateClick(Sender: TObject);
    procedure btnAdminClick(Sender: TObject);
    procedure btnContactsClick(Sender: TObject);
    procedure btnWOErrorsClick(Sender: TObject);
    procedure datWOInstructionsNewRecord(DataSet: TDataSet);
    procedure edtJobNumEnter(Sender: TObject);
    procedure edtJobNumExit(Sender: TObject);
    procedure edtJobNumKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbPartPropertiesCloseUp(Sender: TObject);
    procedure tvFollowUpsCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvFollowUpsColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvFollowUpsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvFollowUpsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvFollowUpsEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure btnUpdateFollowUpsClick(Sender: TObject);
    procedure edApptCompleteExit(Sender: TObject);
    procedure btnWOErrClick(Sender: TObject);
    procedure btnBillInfoClick(Sender: TObject);
    procedure btnFieldCalendarClick(Sender: TObject);
    procedure btnCancelWOClick(Sender: TObject);
    procedure edApptDateExit(Sender: TObject);
    procedure edWorkorderWrittenPropertiesChange(Sender: TObject);
    procedure datWorkOrderAfterOpen(DataSet: TDataSet);
  private
    { Private declarations }
    FJobID: integer;
    FWONum, FWOID: integer;
    FUserID: String;
    FBarCodePrinter: String;
    FWorkOrderPrinter: String;
    FFromProdSchedule: boolean;
    FFromCustomSales: boolean;
    FStage1IsNull: boolean;
    FErrorCount: integer;
    procedure SaveData;
    procedure CancelData;
    procedure SetJobID(const Value: integer);
    procedure SetWOID(const Value: integer);
    procedure GetJobInfo(const aJobID: integer);
    procedure GetWorkOrder(const aWOID: integer);
    procedure GetWORequests(const aWOID: integer);
    procedure GetWOInstructions(const aWONum: integer);
    procedure GetWOFollowUps(const aWONum: integer);
    function GetNextWONumber(): Integer;
    procedure SetUserID(const Value: String);
    procedure OpenLookups;
    function GetSalesRepRegion(const aSalesRep: String): String;
    function GetJobImagesFolder(const aJobNum: String): String;
    procedure SetBarCodePrinter(const Value: String);
    procedure SetWorkOrderPrinter(const Value: String);
    procedure GetCustomerServiceContact(const aJobID: integer);
    procedure FindJob(const aJobNum : String); overload;
    procedure FindJob(const aJobNum, aPart : String); overload;
    function GetCityID(const aCity: String): integer;
    function AllComplete(const aWONum: integer): boolean;
    procedure LaunchExe(const sFile: string);
    procedure ExecuteApp(sAppName, sPath: String);
    procedure GetLatestAppVersion(sSentAppName: String);
  public
    { Public declarations }
    property JobID: integer read FJobID write SetJobID;
    property WOID: integer read FWOID write SetWOID;
    property UserID: String read FUserID write SetUserID;
    property WorkOrderPrinter: String read FWorkOrderPrinter write SetWorkOrderPrinter;
    property BarCodePrinter: String read FBarCodePrinter write SetBarCodePrinter;
    property FromProdSchedule: boolean read FFromProdSchedule write FFromProdSchedule;
    property FromCustomSales: boolean read FFromCustomSales write FFromCustomSales;
  end;

var
  frmWorkorderDEF: TfrmWorkorderDEF;
  LOCAL_APP_FOLDER:   String;
  SHARED_APP_FOLDER:  String;
  SHARED_ROOT_FOLDER: String;

implementation

{$R *.dfm}

uses uDMWorkorder, ufrmAppointmentScorecard, ufrmJobShipped, ufrmWOForm,
  ufrmUploadDocs, ufrmDocumentViewer, ufrmScheduleRequest, ufrmMTOItems,
  ufrmJobContactList, ufrmJobErrorsList, ufrmUpdateFollowups, ufrmWOBillingDEF,
  ufrmProgress, udmGasBinder, ugasBinder, ufrmCancelWorkOrder;

procedure TfrmWorkorderDEF.acCancelExecute(Sender: TObject);
begin
  CancelData;
end;

procedure TfrmWorkorderDEF.acSaveExecute(Sender: TObject);
begin
  SaveData;
end;

procedure TfrmWorkorderDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datWorkOrder.Active and (datWorkOrder.State in [dsEdit, dsInsert])) or
    (datWORequests.Active and (datWORequests.State in [dsEdit, dsInsert])) or
    (datWOInstructions.Active and (datWOInstructions.State in [dsEdit, dsInsert])) or
    (datWOFollowUps.Active and (datWOFollowUps.State in [dsEdit, dsInsert]));

  acCancel.Enabled := acSave.Enabled;
end;

function TfrmWorkorderDEF.AllComplete(const aWONum: integer): boolean;
begin
  Result := False;
  qryAllComplete.Close;
  qryAllComplete.Parameters.ParamByName('WoNum').Value := aWONum;
  qryAllComplete.Open;
  if qryAllComplete.RecordCount = 1 then
    Result := qryAllComplete.FieldByName('AllComplete').AsInteger = 1;
  qryAllComplete.Close;
end;

procedure TfrmWorkorderDEF.btnAddMTOClick(Sender: TObject);
var
  frmMTOItems: TfrmMTOItems;
begin
  Screen.Cursor := crSQLWait;

  frmMTOItems := TfrmMTOItems.Create(Self);
  try
    frmMTOItems.WONum       := IntToStr(FWONum);
    frmMTOItems.Caller      := 'WORKORDER';
    frmMTOItems.JobID       := FJobID;
    frmMTOItems.ShowModal;
  finally
    frmMTOItems.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmWorkorderDEF.btnAdminClick(Sender: TObject);
begin
  dbStage1Complete.Enabled := btnAdmin.Down;
  dbStage2Complete.Enabled := btnAdmin.Down;
  edFinalized.Enabled := btnAdmin.Down;
  dbFinalized.Enabled := btnAdmin.Down;
end;

procedure TfrmWorkorderDEF.btnBillInfoClick(Sender: TObject);
var
  frmWOBillingDEF: TfrmWOBillingDEF;
begin
  frmWOBillingDEF := TfrmWOBillingDEF.Create(Self);
  try
    frmWOBillingDEF.WONum := FWONum;
    frmWOBillingDEF.UserID := FUserID;
    frmWOBillingDEF.FromProdSchedule := FFromProdSchedule;
    frmWOBillingDEF.FromCustomSales := FFromCustomSales;
    frmWOBillingDEF.ShowModal;
  finally
    frmWOBillingDEF.Release;
  end;
end;

procedure TfrmWorkorderDEF.btnCommitedShipDateClick(Sender: TObject);
begin
  if not(qryJobInfo.FieldbyName('Shipped').IsNull) then
  begin
    MessageDlg('This job has already been shipped!', mtError, [mbOK], 0);
    Abort;
  end;

  Screen.Cursor := crSQLWait;
  if (MessageDlg('Update Job''s Shipped Date with Today''s Date?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    updShippedDate.Parameters.ParamByName('JobID').Value := FJobID;
    updShippedDate.Execute;
    MessageDlg('Shipped date added!', mtInformation, [mbOK], 0);
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmWorkorderDEF.btnContactsClick(Sender: TObject);
var
  sRole, sContactID: String;
  frmJobContactList : TfrmJobContactList;
  SelectedContactID: integer;
begin
  Screen.Cursor := crHourGlass;

  frmJobContactList := TfrmJobContactList.Create(self);
  try
    frmJobContactList.JobID := FJobID;
    frmJobContactList.Role := 'CustomerService';
    frmJobContactList.UserID := FUserID;
    frmJobContactList.SelectedContactID := StrToIntDef(sContactID,0);
    frmJobContactList.ShowModal;
  finally
    frmJobContactList.Release;
    Screen.Cursor := crDefault;
    if SelectedContactID <> -1 then
    begin
      GetCustomerServiceContact(FJobID);
    end;
  end;
end;

procedure TfrmWorkorderDEF.btnFieldCalendarClick(Sender: TObject);
begin
  LaunchExe('gmCSTechnicianCalendar.exe');
end;

procedure TfrmWorkorderDEF.btnPrintClick(Sender: TObject);
begin
  dxComponentPrinter1.Print(True,nil,nil);
end;

procedure TfrmWorkorderDEF.CancelData;
begin
  datWorkOrder.Cancel;
  datWORequests.Cancel;
  datWOInstructions.Cancel;
  datWOFollowUps.Cancel;
  btnBillInfo.Enabled := ContainsText(cbWorkorderClass.Text ,'misc');
end;

procedure TfrmWorkorderDEF.cbPartPropertiesCloseUp(Sender: TObject);
begin
  FindJob(edtJobNum.Text, cbPart.Text);
end;

procedure TfrmWorkorderDEF.cbWorkorderClassPropertiesCloseUp(Sender: TObject);
begin
  btnCommitedShipDate.Enabled :=
    ((cbWorkorderClass.Text = 'ADD') and (edApptCompDate.Text <> '') and (edClosedByDel.Text = ''));
  btnBillInfo.Enabled := ContainsText(cbWorkorderClass.Text ,'misc');
end;

procedure TfrmWorkorderDEF.edtEmailEnter(Sender: TObject);
begin
  Screen.Cursor := crHandPoint;
end;

procedure TfrmWorkorderDEF.edtEmailExit(Sender: TObject);
begin
  Screen.Cursor := crDefault;
end;

procedure TfrmWorkorderDEF.edtJobNumEnter(Sender: TObject);
begin
  qryJobInfo.Close;
  datWorkOrder.Close;
  datWORequests.Close;
  datWOInstructions.Close;
  datWOFollowUps.Close;

  edtJobNum.Clear;
  cbPart.Properties.Items.Clear;
  edtPart.Visible := True;
  cbPart.Visible := False;

  pnlRequest.Enabled := False;
  pnlProcessing.Enabled := False;
  pnlStage345.Enabled := False;
  pnlFollowUp.Enabled := False;
end;

procedure TfrmWorkorderDEF.edtJobNumExit(Sender: TObject);
begin
  if (Length(edtJobNum.Text) > 0) then
  begin
    FindJob(edtJobNum.Text);
  end;
end;

procedure TfrmWorkorderDEF.edtJobNumKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) and (Length(edtJobNum.Text) > 0) then
  begin
    FindJob(edtJobNum.Text);
  end;
end;

procedure TfrmWorkorderDEF.edWorkorderWrittenPropertiesChange(Sender: TObject);
begin
  if (Sender AS TcxDBDateEdit).DataBinding.DataSource.State in [dsEdit, dsInsert] then
  begin
    if Length((Sender AS TcxDBDateEdit).Text) = 0 then
    begin
      (Sender AS TcxDBDateEdit).DataBinding.DataSource.DataSet.FieldByName('WorkOrder_Written_By').Clear;
      (Sender AS TcxDBDateEdit).DataBinding.DataSource.DataSet.FieldByName('WorkOrder_Written').Clear;
    end
    else
    begin
      (Sender AS TcxDBDateEdit).DataBinding.DataSource.DataSet.FieldByName('WorkOrder_Written_By').AsString := FUserID;
//      (Sender AS TcxDBDateEdit).DataBinding.DataSource.DataSet.FieldByName('MeasureRequestDate').AsDateTime := Now;
    end;
  end;
end;

procedure TfrmWorkorderDEF.ExecuteApp(sAppName, sPath: String);
var
  sCommandLine, sAppName1, sCurrDir: String;
begin
  try
    with frmProgress do
    begin
      frmProgress := TfrmProgress.Create(application);
      frmProgress.lblCaption.Caption := 'Executing... ';
      frmProgress.lblStatement.Caption := '';
      frmProgress.ProgressBar.Visible := false;
      frmProgress.btnCancel.Visible := False;
      frmProgress.Update;
    end;
    Application.ProcessMessages;

    if Pos('.exe',sAppName) > 0 then
      sAppName1:= LeftStr(sAppName, Pos('.exe', sAppName) + 3);

    sCurrDir := GetCurrentDir;
    if (not FileExists(sAppName1)) then
    begin
      frmProgress.lblCaption.Caption:= 'Application not found!';
      frmProgress.lblStatement.Caption:= 'Getting latest version of ' + sAppName1;
      frmProgress.Show;
      GetLatestAppVersion(sAppName);
      exit;
    end;
    frmProgress.Update;
    Application.ProcessMessages;
    sCommandLine := sAppName;

    with jvCreateProcess do
    begin
      frmProgress.Update;
      Application.ProcessMessages;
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
  end;
end;

procedure TfrmWorkorderDEF.datWOFollowUpsBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('Comment').AsString) = 0 then
  begin
    MessageDlg('Please fill in the ''Comments'' field before posting a new Follow-Up record.', mtError, [mbOK],0);
    Abort;
  end;

  if DataSet.FieldByName('NewWorkOrderDate').IsNull then
  begin
    MessageDlg('Please fill in the ''Follow-up Date'' field before posting a new Follow-Up record.', mtError, [mbOK],0);
    Abort;
  end;

  updWONext.Parameters.ParamByName('ID').Value := FWOID;
  updWONext.Parameters.ParamByName('NextFollowUpDate').Value := DataSet.FieldByName('NewWorkOrderDate').AsDateTime;
  updWONext.Parameters.ParamByName('LastFollowDate').Value := DataSet.FieldByName('LogInDate').AsDateTime;
  updWONext.Parameters.ParamByName('LastFollowBy').Value := DataSet.FieldByName('LoggedInBy').AsString;
  updWONext.Execute;

end;

procedure TfrmWorkorderDEF.datWOFollowUpsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsString := qryJobInfo.FieldByName('JobNumPart').AsString;
  DataSet.FieldByName('WONum').AsInteger := FWONum;
  DataSet.FieldByName('WOID').AsInteger := FWOID;
  DataSet.FieldByName('LoggedInBy').AsString := FUserID;
  DataSet.FieldByName('LogInDate').AsDateTime := Now;
end;

procedure TfrmWorkorderDEF.datWOInstructionsBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('Category').AsString) = 0 then
  begin
    MessageDlg('Please fill in the ''Category'' field for the Part Information.', mtError, [mbOK],0);
    Abort;
  end;

  if Length(DataSet.FieldByName('Finish_Type').AsString) = 0 then
  begin
    MessageDlg('Please fill in the ''Finish Type'' field for the Part Information.', mtError, [mbOK],0);
    Abort;
  end;

  if not(datWorkOrder.FieldByName('woTargetedShopComplete').IsNull) then
  begin
    DataSet.FieldByName('mfg_CommitDate').AsDateTime :=
      datWorkOrder.FieldByName('woTargetedShopComplete').AsDateTime;
  end;
end;

procedure TfrmWorkorderDEF.datWOInstructionsNewRecord(DataSet: TDataSet);
begin
  Dataset.FieldByName('LoggedInDate').AsDateTime := Now;
  Dataset.FieldByName('LoggedInBy').AsString := FUserID;
  Dataset.FieldByName('JobID').AsInteger := FJobID;
  Dataset.FieldByName('JobNum').AsInteger := qryJobInfo.FieldByName('JobNum').AsInteger;
  Dataset.FieldByName('Part').AsString := qryJobInfo.FieldByName('Part').AsString;
  Dataset.FieldByName('WONum').AsString := IntToStr(FWONum);
end;

procedure TfrmWorkorderDEF.datWORequestsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('woID').AsInteger := FWOID;
end;

procedure TfrmWorkorderDEF.datWorkOrderAfterOpen(DataSet: TDataSet);
begin
  FStage1IsNull := DataSet.FieldByName('Stage_1_Complete_DT').IsNull;
end;

procedure TfrmWorkorderDEF.datWorkOrderAfterPost(DataSet: TDataSet);
begin
  FWOID := DataSet.FieldByName('ID').AsInteger;
  updWOStage.Parameters.ParamByName('WONum').Value := DataSet.FieldByName('WONum').AsString;
  updWOStage.Execute;
end;

procedure TfrmWorkorderDEF.datWorkOrderBeforePost(DataSet: TDataSet);
begin
  if FWONum = 0 then
  begin
    DataSet.FieldByName('WONum').AsInteger := GetNextWONumber;
    FWONum := DataSet.FieldByName('WONum').AsInteger;
  end;

  if not(DataSet.FieldByName('Stage_1_Complete_DT').IsNull) then
    DataSet.FieldByName('Stage_1_CompleteBy').AsString := FUserID;

  if not(DataSet.FieldByName('Stage_2_Complete_DT').IsNull) then
    DataSet.FieldByName('Stage_2_CompleteBy').AsString := FUserID;

  if not(DataSet.FieldByName('woTargetedShopComplete').IsNull) and
    DataSet.FieldByName('woReceived').IsNull then
  begin
    DataSet.FieldByName('mfg_CommitDate').AsDateTime :=
      DataSet.FieldByName('woTargetedShopComplete').AsDateTime;
  end;

  if not(DataSet.FieldByName('woapptdate').IsNull) then
  begin
    if DataSet.FieldByName('woshippedby').IsNull then DataSet.FieldByName('woshippedby').AsString := FUserID;
    if DataSet.FieldByName('WO_Scheduled').IsNull then DataSet.FieldByName('WO_Scheduled').AsDateTime := Now;
  end
  else
  begin
    if not(DataSet.FieldByName('woshippedby').IsNull) then DataSet.FieldByName('woshippedby').Clear;
    if not(DataSet.FieldByName('WO_Scheduled').IsNull) then DataSet.FieldByName('WO_Scheduled').Clear;
  end;

  if (ContainsText(DataSet.FieldByName('woCLass').AsString,'Misc')) and
      (FStage1IsNull) and not(DataSet.FieldByName('Stage_1_Complete_DT').IsNull) then
  begin
    cmdMiscFollowUp.Parameters.ParamByName('JobNumPart').Value := qryJobInfo.FieldByName('JobNumPart').AsString;
    cmdMiscFollowUp.Parameters.ParamByName('WONum').Value := DataSet.FieldByName('woNum').AsInteger;
    cmdMiscFollowUp.Parameters.ParamByName('WOID').Value := DataSet.FieldByName('ID').AsInteger;
    cmdMiscFollowUp.Execute;
  end;
end;

procedure TfrmWorkorderDEF.datWorkOrderNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('jobnum').AsString := qryJobInfo.FieldByName('JobNum').AsString;
  DataSet.FieldByName('part').AsString := qryJobInfo.FieldByName('Part').AsString;
  DataSet.FieldByName('wologgedin').AsDateTime := Now;
  DataSet.FieldByName('woLastChangeBy').AsString := FUserID;
  DataSet.FieldByName('woshippedby').AsString := FUserID;
  DataSet.FieldByName('woLastChangeDate').AsDateTime := Now;
  DataSet.FieldByName('woCity').AsInteger := GetCityID(qryJobInfo.FieldByName('Job_Location').AsString);
  DataSet.FieldByName('woRegion').AsString := GetSalesRepRegion(qryJobInfo.FieldByName('Sales_Initial').AsString);
  DataSet.FieldByName('woCreatedBy').AsString := FUserID;
  DataSet.FieldByName('woJobID').AsInteger := FJobID;
end;

procedure TfrmWorkorderDEF.dbStage1CompleteEnter(Sender: TObject);
begin
  if cbWorkorderClass.Text = '' then
  begin
    MessageDlg('Please enter a WO Class.', mtWarning, [mbOK], 0);
    cbWorkorderClass.SetFocus;
  end;
end;

procedure TfrmWorkorderDEF.edApptCompleteEnter(Sender: TObject);
begin
  begin
    if ((cbWorkorderClass.Text = 'CE') or (cbWorkorderClass.Text = 'CS') or (cbWorkorderClass.Text = 'WARR')) then
    begin
      qryCECount.Close;
      qryCECount.Parameters.ParamByName('WONum').Value := FWONum;
      qryCECount.Open;
      if qryCECount.RecordCount = 1 then
      begin
        if qryCECount.FieldByName('TotalCount').AsInteger = 0 then
        begin
          MessageDlg('Please add your error record prior to scoring this workorder.', mtError, [mbOK], 0);
        end;
      end;
    end;
    qryCECount.Close;
  end;
end;

procedure TfrmWorkorderDEF.edApptCompleteExit(Sender: TObject);
begin
  if ((cbWorkorderClass.Text = 'CE') and (FErrorCount = 0) and (edApptComplete.Text = 'Yes')) then
  begin
    MessageDlg('No errors. Cannot 100% Complete', mtError, [mbOK], 0);
  end
  else
  begin
    if Length(Trim(edApptComplete.Text)) = 0 then
    begin
      if not(datWorkOrder.State in [dsEdit, dsInsert]) then datWorkOrder.Edit;
      datWorkOrder.FieldByName('woappt_percent').Clear;
      datWorkOrder.FieldByName('woCompleteDate').Clear;
    end;
  end;
end;

procedure TfrmWorkorderDEF.edApptCompletePropertiesCloseUp(Sender: TObject);
var
  frmAppointmentScorecard: TfrmAppointmentScorecard;
begin
  if edApptComplete.Text = 'Yes' then
  begin
    if not(AllComplete(FWONum)) then
    begin
      if (MessageDlg('Not all Items have been Completed.'+#13+#10+
          'Are you sure you want to Complete this?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      begin
        edApptCompDate.Enabled  := True;
        if not(datWorkOrder.State in [dsEdit, dsInsert]) then datWorkOrder.Edit;

        datWorkOrder.FieldByName('woappt_loggedindate').AsDateTime := Now;
        datWorkOrder.FieldByName('woappt_loggedinby').AsString :=FUserID;
        datWorkOrder.FieldByName('woappt_percent').AsInteger := 1;
        datWorkOrder.FieldByName('woCompleteDate').AsDateTime := Now;
      end;
    end
    else
    begin
      edApptCompDate.Enabled  := True;
      if not(datWorkOrder.State in [dsEdit, dsInsert]) then datWorkOrder.Edit;

      datWorkOrder.FieldByName('woappt_loggedindate').AsDateTime := Now;
      datWorkOrder.FieldByName('woappt_loggedinby').AsString :=FUserID;
      datWorkOrder.FieldByName('woappt_percent').AsInteger := 1;
      datWorkOrder.FieldByName('woCompleteDate').AsDateTime := Now;
    end;
  end
  else
  if edApptComplete.Text = 'No' then
  begin
    if not(datWorkOrder.State in [dsEdit, dsInsert]) then datWorkOrder.Edit;
    datWorkOrder.FieldByName('woCompleteDate').AsDateTime := Now;

    Screen.Cursor:= crSQLWait;
    SaveData;
    frmAppointmentScorecard := TfrmAppointmentScorecard.Create(Self);
    try
      frmAppointmentScorecard.WONum := FWONum;
      frmAppointmentScorecard.UserID := FUserID;
      frmAppointmentScorecard.ShowModal;
    finally
      frmAppointmentScorecard.Release;
    end;
    Screen.Cursor:= crDefault;
  end
  else
  if Length(Trim(edApptComplete.Text)) = 0 then
  begin
    if not(datWorkOrder.State in [dsEdit, dsInsert]) then datWorkOrder.Edit;
    datWorkOrder.FieldByName('woappt_percent').Clear;
    datWorkOrder.FieldByName('woCompleteDate').Clear;
  end;
end;

procedure TfrmWorkorderDEF.edApptDateExit(Sender: TObject);
begin
  if edScheduledDate.Text = '' then
  begin
    if not(datWorkOrder.State in [dsEdit, dsinsert]) then datWorkOrder.Edit;
    datWorkOrder.FieldByName('woshippedby').AsString := FUserID;
    datWorkOrder.FieldByName('WO_Scheduled').AsDateTime := Now;
  end;
end;

procedure TfrmWorkorderDEF.edOnTimeExit(Sender: TObject);
var
  frmJobShipped: TfrmJobShipped;
begin
  if ((edApptCompDate.Text <> '') AND (cbWOrkorderClass.Text = 'ADD')) then
  begin
    try
      frmJobShipped := TfrmJobShipped.Create(Self);
      frmJobShipped.sJobNum  := qryJobInfo.FieldByName('JobNum').AsString;
      frmJobShipped.sPart := qryJobInfo.FieldByName('Part').AsString;
      frmJobShipped.ShowModal;
    finally
      FreeAndNil(frmJobShipped);
    end;
  end;
end;

procedure TfrmWorkorderDEF.edOnTimePropertiesCloseUp(Sender: TObject);
var
  frmAppointmentScorecard: TfrmAppointmentScorecard;
begin
  if edOnTime.Text = 'Yes' then
  begin
    if not(datWorkOrder.State in [dsEdit, dsInsert]) then datWorkOrder.Edit;
    datWorkOrder.FieldByName('woappt_ontimepercent').AsInteger := 1;
  end;

  if edOnTime.Text = 'No' then
  begin
    SaveData;
    Screen.Cursor:= crSQLWait;
    frmAppointmentScorecard := TfrmAppointmentScorecard.Create(Self);
    try
      frmAppointmentScorecard.WONum := FWONum;
      frmAppointmentScorecard.UserID := FUserID;
      frmAppointmentScorecard.ShowModal;
    finally
      frmAppointmentScorecard.Release;
    end;
    GetJobInfo(FJobID);
    Screen.Cursor:= crDefault;
  end;
end;

procedure TfrmWorkorderDEF.FindJob(const aJobNum, aPart: String);
begin
  qryJobNumPart.Close;
  qryJobNumPart.Parameters.ParamByName('JobNum').Value := aJobNum;
  qryJobNumPart.Parameters.ParamByName('Part').Value := aPart;
  qryJobNumPart.Open;

  if qryJobNumPart.RecordCount = 1 then
  begin
    GetJobInfo(qryJobNumPart.FieldByName('ID').AsInteger);
  end;
  qryJobNumPart.Close;
end;

procedure TfrmWorkorderDEF.FindJob(const aJobNum: String);
begin
  qryJobNum.Close;
  qryJobNum.Parameters.ParamByName('JobNum').Value := aJobNum;
  qryJobNum.Open;
  if qryJobNum.RecordCount = 0 then
  begin
    MessageDlg('No Job Found.', mtError, [mbOK], 0);
    edtJobNum.SetFocus;
  end
  else
  if qryJobNum.RecordCount = 1 then
  begin
    GetJobInfo(qryJobNum.FieldByName('ID').AsInteger);
    edtPart.Visible := True;
    cbPart.Visible  := False;
  end
  else
  if qryJobNum.RecordCount > 1 then
  begin
    edtPart.Visible := False;
    cbPart.Visible  := True;
    cbPart.Properties.Items.Clear;
    while not qryJobNum.eof do
    begin
      cbPart.Properties.Items.Append(qryJobNum.FieldByName('Part').AsString);
      qryJobNum.Next;
    end;
    cbPart.ItemIndex := 0;
  end;
  qryJobNum.Close;
end;

procedure TfrmWorkorderDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datWorkOrder.State in [dsEdit, dsInsert]) or
      (datWORequests.State in [dsEdit, dsInsert]) or
       (datWOInstructions.State in [dsEdit, dsInsert]) or
        (datWOFollowUps.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      SaveData
    else
      CancelData;
  end;
end;

procedure TfrmWorkorderDEF.FormShow(Sender: TObject);
begin
  btnAdmin.Enabled := (FUserID = 'MicheleJ');
  FErrorCount := 0;
  OpenLookups;

  if (FJobID = -1) and (FWOID = -1) then
  begin
    pnlRequest.Enabled := False;
    pnlProcessing.Enabled := False;
    pnlStage345.Enabled := False;
    pnlFollowUp.Enabled := False;

    edtJobNum.Visible := True;
    cbPart.Visible := True;
    edJobNumber.Visible := False;
    edtPart.Visible := False;
  end
  else
  begin
    GetJobInfo(FJobID);
  end;

  if FFromProdSchedule or FFromCustomSales then
  begin
    btnShowWOForm.Enabled := False;
    btnWOErrors.Enabled := False;
    btnUpLoad.Enabled := False;
    btnViewPictures.Enabled := False;
    btnContacts.Enabled := False;
    btnRequestSchedule.Enabled := False;
    btnUpdateFollowUps.Enabled := False;
    btnAddMTO.Enabled := False;
    btnCommitedShipDate.Enabled := False;
    btnAdmin.Enabled := False;
    grdInstructions.Enabled := False;
    memComments.Enabled := False;
    memReason.Enabled := False;
    edWorkorderWritten.Enabled := False;
    edPartsNeededHeader.Enabled := False;
    edTargetedShopComplete.Enabled := False;
    dbStage2Complete.Enabled := False;
    edWoReceived.Enabled := False;
    edBinNum.Enabled := False;
    edTechnician.Enabled := False;
    edStopNum.Enabled := False;
    edApptDate.Enabled := False;
    edApptTime.Enabled := False;
    //edAppointmentTime.Enabled := False;
    edArrivalTime.Enabled := False;
    edScheduledBy.Enabled := False;
    edApptComplete.Enabled := False;
    edOnTime.Enabled := False;
    edtEmail.Enabled := False;
  end;
end;

function TfrmWorkorderDEF.GetCityID(const aCity: String): integer;
begin
  Result := 0;
  qryCity.Close;
  qryCity.Parameters.ParamByName('City').Value := aCity;
  qryCity.Open;
  if qryCity.RecordCount = 1 then
    Result  := qryCity.FieldByName('ID').AsInteger;
  qryCity.Close;
end;

procedure TfrmWorkorderDEF.GetCustomerServiceContact(const aJobID: integer);
begin
  edtEmail.Enabled := False;
  qryCustomerService.Close;
  qryCustomerService.Parameters.ParamByName('JobID').Value := aJobID;
  qryCustomerService.Open;
  if qryCustomerService.RecordCount = 1 then
  begin
    edtEmail.Enabled := Length(qryCustomerService.FieldByName('Email').AsString) > 0;
  end;
end;

function TfrmWorkorderDEF.GetJobImagesFolder(const aJobNum: String): String;
var
  stTopFolder, sServerArray_A, sServerArray_B: String;
  intJobnum: Integer;
begin
  // validate
  if Length(aJobNum) = 0 then
  begin
    Result := '';
  end
  else
  begin
    if Pos('-', aJobNum) = 0 then
      intJobNum:= StrToInt(aJobNum)
    else
      intJobNum:= StrToInt(LeftStr(aJobNum, (Pos('-', aJobNum)-1)));

    dmWorkorder.qryJobDocs.Close;
    dmWorkorder.qryJobDocs.Open;
    if dmWorkorder.qryJobDocs.RecordCount = 1 then
    begin
      sServerArray_A := dmWorkorder.qryJobDocs.FieldByName('JobDocsServer1').AsString;
      sServerArray_B := dmWorkorder.qryJobDocs.FieldByName('JobDocsServer2').AsString;
    end;
    dmWorkorder.qryJobDocs.Close;

    stTopFolder := sServerArray_A;
    stTopFolder := stTopFolder + IntToStr((intJobNum div 1000) * 1000);
    stTopFolder := stTopFolder + '\' + aJobNum;
    // if destination folder does not exist in old array, then reset to new array
    if not DirectoryExists(stTopFolder) then
    begin
      stTopFolder := sServerArray_B;
      stTopFolder := stTopFolder + IntToStr((intJobNum div 1000) * 1000);
      stTopFolder := stTopFolder + '\' + aJobNum;
      if DirectoryExists(stTopFolder) then
        Result := stTopFolder
      else
      begin
        Result := '';
      end;
    end
    else
      Result := stTopFolder;
  end;
end;

procedure TfrmWorkorderDEF.GetJobInfo(const aJobID: integer);
begin
  pnlRequest.Enabled := False;
  pnlProcessing.Enabled := False;
  pnlStage345.Enabled := False;
  pnlFollowUp.Enabled := False;

  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobInfo.Open;

  if qryJobInfo.RecordCount = 1 then
  begin
    FJobID := qryJobInfo.FieldByName('ID').AsInteger;
    pnlRequest.Enabled := True;
    pnlProcessing.Enabled := True;
    pnlStage345.Enabled := True;
    pnlFollowUp.Enabled := True;

    GetWorkOrder(FWOID);
    GetCustomerServiceContact(FJobID);

    qryWoodSearch.Close;
    qryWoodSearch.Parameters.ParamByName('JobNum').Value := qryJobInfo.FieldByName('JobNum').AsInteger;
    qryWoodSearch.Open;

    qryFinishColorSearch.Close;
    qryFinishColorSearch.Parameters.ParamByName('JobNum').Value := qryJobInfo.FieldByName('JobNum').AsInteger;
    qryFinishColorSearch.Open;
  end;

  qryJobErrorCount.Close;
  qryJobErrorCount.Parameters.ParamByName('JobID').Value := FJobID;
  qryJobErrorCount.Parameters.ParamByName('WONum').Value := FWONum;
  qryJobErrorCount.Open;
  btnWOErrors.Caption :='(0)';
  if qryJobErrorCount.RecordCount = 1 then
    btnWOErrors.Caption :='('+qryJobErrorCount.FieldByName('JobErrorCount').AsString+')';
  qryJobErrorCount.Close;

  btnBillInfo.Enabled := ContainsText(cbWorkorderClass.Text ,'misc');

  qryApplianceInfo.Close;
  qryApplianceInfo.Parameters.ParamByName('JobID').Value := FJobID;
  qryApplianceInfo.Open;
end;

procedure TfrmWorkorderDEF.GetLatestAppVersion(sSentAppName: String);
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
  sWorkingDirectory:=  GetCurrentDir; //ExtractFileDir(sAppName);
  sWorkingDirectory := 'C:\pcttoday\modules';
  if pos('.\', sWorkingDirectory) = 1 then begin
    sWorkingDirectory:= RightStr(sWorkingDirectory, Length(sWorkingDirectory) - 2);
    sWorkingDirectory:= ExtractFilePath(Application.ExeName) + sWorkingDirectory;
  end;

  sAppName:= ExtractFileName(sAppName);                                          //strip off any blanks
  sDBServer:= 'dbServer=' + dmgasBinder.sServer;
  with dmGASBinder.qrySearch do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM gasApps WHERE AppID = ''' + sAppName + ''' AND Active = 1');
    Open;
    if not Eof then begin
      sAppVer:= FieldByName('CurrentVersion').AsString;
    end else begin
      MessageDlg('Cannot find a current version of ' + sAppName + '. Please notify IT',
                 mtError, [mbOK], 0);
      exit;
    end;
  end;    // with

  sCommandLine := SHARED_APP_FOLDER + 'gasGUM.EXE AppID=' + sAppName + //debug
                    ' AppVer=' + sAppVer + ' AppDir=' + sWorkingDirectory +
                    ' AutoUpdate=True ' + sDBServer + ' ' + sAppParams;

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

function TfrmWorkorderDEF.GetNextWONumber: Integer;
var
  sp: TADOStoredProc;
begin
  Result := -1;         // Assume Error

  sp := TADOStoredProc.Create(nil);
  with sp do
  begin
    try
      Connection := dmWorkOrder.dbMPCS;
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

function TfrmWorkorderDEF.GetSalesRepRegion(const aSalesRep: String): String;
begin
  Result := '';
  qryGetSalesRepRegion.Close;
  qryGetSalesRepRegion.Parameters.ParamByName('SalesRep').Value := aSalesRep;
  qryGetSalesRepRegion.Open;
  if qryGetSalesRepRegion.RecordCount = 1 then
    Result := qryGetSalesRepRegion.FieldByName('Region').AsString;
  qryGetSalesRepRegion.Close;
end;

procedure TfrmWorkorderDEF.GetWOFollowUps(const aWONum: integer);
begin
  datWOFollowUps.Close;
  datWOFollowUps.Parameters.ParamByName('WONum').Value := aWONum;
  datWOFollowUps.Open;
end;

procedure TfrmWorkorderDEF.GetWOInstructions(const aWONum: integer);
begin
  datWOInstructions.Close;
  datWOInstructions.Parameters.ParamByName('WONum').Value := aWONum;
  datWOInstructions.Open;
end;

procedure TfrmWorkorderDEF.GetWORequests(const aWOID: integer);
begin
  datWORequests.Close;
  datWORequests.Parameters.ParamByName('WOID').Value := aWOID;
  datWORequests.Open;
end;

procedure TfrmWorkorderDEF.GetWorkOrder(const aWOID: integer);
begin
  updwobinnum.Parameters.ParamByName('WOID').Value := aWOID;
  updwobinnum.Execute;

  datWorkOrder.Close;
  datWorkOrder.Parameters.ParamByName('WOID').Value := aWOID;
  datWorkOrder.Open;

  if datWorkOrder.RecordCount = 1 then
  begin
    FWONum := StrToIntDef(datWorkOrder.FieldByName('WONum').AsString,0);
    GetWORequests(datWorkOrder.FieldByName('ID').AsInteger);
    GetWOInstructions(FWONum);
    GetWOFollowUps(FWONum);

    edtJobNum.Visible := False;
    cbPart.Visible := False;
    edJobNumber.Visible := True;
    edtPart.Visible := True;

    if (datWorkOrder.FieldByName('wobinnum').AsString = 'Completed') or
        (datWorkOrder.FieldByName('wobinnum').AsString = 'Partial') then
      lbStatus.Caption := 'Status'
    else
      lbStatus.Caption := 'Bin #';
  end
  else
  if aWOID = -1 then
  begin
    datWorkOrder.Insert;
  end;
end;

procedure TfrmWorkorderDEF.grdFollowUpEnter(Sender: TObject);
begin
  if datWorkOrder.State in [dsInsert] then
  begin
    MessageDlg('Please save changes before Entering Follow-Ups.', mtConfirmation, [mbOK], 0);
    tbButtons.SetFocus;
  end;
end;

procedure TfrmWorkorderDEF.grdInstructionsEnter(Sender: TObject);
begin
  if datWorkOrder.State in [dsInsert] then
  begin
    MessageDlg('Please save changes before Entering Instructions.', mtConfirmation, [mbOK], 0);
    tbButtons.SetFocus;
  end;
end;

procedure TfrmWorkorderDEF.grdRequestsEnter(Sender: TObject);
begin
  if datWorkOrder.State in [dsInsert] then
  begin
    MessageDlg('Please save changes before Entering Request.', mtConfirmation, [mbOK], 0);
    tbButtons.SetFocus;
  end;
end;

procedure TfrmWorkorderDEF.LaunchExe(const sFile: string);
begin
  Screen.Cursor := crHourGlass;

  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + FUserID
     + ' AutoUpdate=True',
     ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

procedure TfrmWorkorderDEF.OpenLookups;
begin
  qryCategory.Close;
  qryCategory.Open;

  qryFinishType.Close;
  qryFinishType.Open;

  qryActionTaken.Close;
  qryActionTaken.Open;
end;

procedure TfrmWorkorderDEF.SaveData;
begin
  try
    if datWorkOrder.State in [dsEdit, dsInsert] then datWorkOrder.Post;
    if datWORequests.State in [dsEdit, dsInsert] then datWORequests.Post;
    if datWOInstructions.State in [dsEdit, dsInsert] then datWOInstructions.Post;
    if datWOFollowUps.State in [dsEdit, dsInsert] then datWOFollowUps.Post;
    GetJobInfo(FJobID);
  except on E: Exception do

  end;
end;

procedure TfrmWorkorderDEF.SetBarCodePrinter(const Value: String);
begin
  FBarCodePrinter := Value;
end;

procedure TfrmWorkorderDEF.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmWorkorderDEF.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmWorkorderDEF.SetWOID(const Value: integer);
begin
  FWOID := Value;
end;

procedure TfrmWorkorderDEF.SetWorkOrderPrinter(const Value: String);
begin
  FWorkOrderPrinter := Value;
end;

procedure TfrmWorkorderDEF.btnShowWOFormClick(Sender: TObject);
var
  frmWoForm: TfrmWoForm;
begin
  SaveData;
  if ((edWoNumber.Text = '') OR (edWoNumber.Text = NULL)) then
  begin
    MessageDlg('Please select a record with a WorkOrder Number.', mtError, [mbOK], 0);
    exit;
  end;

  Screen.Cursor:= crSQLWait;
  frmWoForm := TfrmWoForm.Create(Self);
  try
    frmWoForm.WoNum := FWONum;
    frmWoForm.ShowModal;
  finally
    frmWoForm.Release;
  end;
  Screen.Cursor:= crDefault;
end;

procedure TfrmWorkorderDEF.btnUpdateFollowUpsClick(Sender: TObject);
var
  frmUpdateFollowups: TfrmUpdateFollowups;
begin
  Screen.Cursor := crSQLWait;
  frmUpdateFollowups := TfrmUpdateFollowups.Create(Self);
  try
    frmUpdateFollowups.WONum := FWONum;
    frmUpdateFollowups.WOID := FWOID;
    frmUpdateFollowups.JobNum := qryJobInfo.FieldByName('JobNum').AsInteger;
    frmUpdateFollowups.ShowModal;
  finally
    frmUpdateFollowups.Release;
  end;
    Screen.Cursor := crDefault;
end;

procedure TfrmWorkorderDEF.btnUpLoadClick(Sender: TObject);
var
  frmUploadJobDocs : TfrmUploadJobDocs;
begin
  Screen.Cursor := crHourGlass;
  frmUploadJobDocs := TfrmUploadJobDocs.Create(Self);
  try
    frmUploadJobDocs.Caption := 'Upload WorkOrder Pictures for Job #' + qryJobInfo.FieldByName('JobNum').AsString;
    frmUploadJobDocs.sJobnum := qryJobInfo.FieldByName('JobNum').AsString;;
    frmUploadJobDocs.sCaller := 'WORKORDER';
    frmUploadJobDocs.ShowModal;
  finally
    frmUploadJobDocs.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmWorkorderDEF.btnViewPicturesClick(Sender: TObject);
var
  sDocsPath: String;
  frmDocumentViewer : TfrmDocumentViewer;
begin
  sDocsPath := GetJobImagesFolder(qryJobInfo.FieldByName('JobNum').AsString);
  frmDocumentViewer := TfrmDocumentViewer.Create(Self);
  try
    frmDocumentViewer.Jobnum := qryJobInfo.FieldByName('JobNum').AsInteger;
    frmDocumentViewer.DefaultFolder := sDocsPath;
    frmDocumentViewer.Show;
  finally
//    frmDocumentViewer.Release;
  end;
end;

procedure TfrmWorkorderDEF.btnWOErrorsClick(Sender: TObject);
var
  frmJobErrorsList : TfrmJobErrorsList;
begin
  begin
    frmJobErrorsList := TfrmJobErrorsList.Create(Self);
    try
      frmJobErrorsList.JobID := FJobID;
      frmJobErrorsList.WONum := FWONum;
      frmJobErrorsList.Caller := 'WO';
      frmJobErrorsList.ShowModal;
    finally
      frmJobErrorsList.Release;
    end;
  end;
end;

procedure TfrmWorkorderDEF.btnCancelWOClick(Sender: TObject);
var
  frmCancelWorkOrder : TfrmCancelWorkOrder;
begin
  frmCancelWorkOrder := TfrmCancelWorkOrder.Create(Self);
  try
    frmCancelWorkOrder.WOID := FWOID;
    frmCancelWorkOrder.UserID := FUserID;
    frmCancelWorkOrder.ShowModal;
  finally
    frmCancelWorkOrder.Release;
    GetWorkOrder(FWOID);
  end;
end;

procedure TfrmWorkorderDEF.btnWOErrClick(Sender: TObject);
var
  frmJobErrorsList : TfrmJobErrorsList;
begin
  begin
    frmJobErrorsList := TfrmJobErrorsList.Create(Self);
    try
      frmJobErrorsList.JobID := FJobID;
      frmJobErrorsList.WONum := FWONum;
      frmJobErrorsList.Caller := 'WO';
      frmJobErrorsList.ShowModal;
    finally
      frmJobErrorsList.Release;
    end;
  end;
end;

procedure TfrmWorkorderDEF.btnPrintWOClick(Sender: TObject);
var
  frmWoForm: TfrmWoForm;
begin
  SaveData;

  if ((edWoNumber.Text = '') OR (edWoNumber.Text = NULL)) then
  begin
    MessageDlg('Please select a record with a WorkOrder Number.', mtError, [mbOK], 0);
    exit;
  end;

  Screen.Cursor:= crSQLWait;
  frmWoForm := TfrmWoForm.Create(Self);
  try
    frmWoForm.WoNum := FWONum;
    frmWoForm.bPrint := False;
    frmWoForm.WorkOrderPrinter := FWorkOrderPrinter;
    frmWoForm.BarCodePrinter   := FBarCodePrinter;
    frmWoForm.ShowModal;
  finally
    frmWoForm.Release;
  end;
  Screen.Cursor:= crDefault;
end;

procedure TfrmWorkorderDEF.btnRequestScheduleClick(Sender: TObject);
var
  frmScheduleRequest: TfrmScheduleRequest;
begin
  Screen.Cursor := crSQLWait;
  if FWONum = -1 then
  begin
    MessageDlg('Please choose a valid work order record.', mtInformation, [mbOK], 0);
    Exit;
  end;

  frmScheduleRequest := TfrmScheduleRequest.Create(Self);
  try
    frmScheduleRequest.JobID := FJobID;
    frmScheduleRequest.WONum := FWONum;
    frmScheduleRequest.UserID := FUSerID;
    frmScheduleRequest.ShowModal;
  finally
    frmScheduleRequest.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmWorkorderDEF.tvFollowUpsCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
      (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmWorkorderDEF.tvFollowUpsColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmWorkorderDEF.tvFollowUpsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmWorkorderDEF.tvFollowUpsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  if ((tvFollowUps.Controller.FocusedRowIndex = -1) and
      (AItem <> tvFollowUpsLogInDate) and
        (AItem <> tvFollowUpsLoggedInBy)) then
    AAllow := True
  else
    AAllow := False;
end;

procedure TfrmWorkorderDEF.tvFollowUpsEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmWorkorderDEF.tvInstructionsCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
      (ARecord.RecordIndex <> -1) then
    AAllow:= False;
 end;

procedure TfrmWorkorderDEF.tvRequestsColumnHeaderClick(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmWorkorderDEF.tvRequestsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmWorkorderDEF.tvRequestsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  if (btnAdmin.Down) or (dbStage2Complete.Text = '') then
    AAllow := True
  else
    AAllow := False;
end;

procedure TfrmWorkorderDEF.tvRequestsEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmWorkorderDEF.tvRequestsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP)  then Abort;
end;

end.




