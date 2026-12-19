unit ufrmPermitMaintenance;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, ToolWin, dxSkinsCore,
  cxGraphics, cxCurrencyEdit, cxDBEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxMaskEdit, cxCalendar,
  cxTextEdit, cxControls, cxContainer, cxEdit, cxLabel, StdCtrls, cxMemo,
  cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  DB, cxDBData, cxCheckBox, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, strUtils, ADODB,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore,
  dxPSContainerLnk, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxDBEditorLnks, dxPSTextLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxScrollbarAnnotations, dxPSPrVwAdv, dxPSPrVwRibbon,
  Vcl.AppEvnts, System.Actions, Vcl.ActnList, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, System.UITypes, dxmdaset, cxDBEditRepository, dxUIAClasses;

type
  TfrmPermitMaint = class(TForm)
    dsContacts: TDataSource;
    dsFollowUp: TDataSource;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    updCreateLeadsFollowUp: TADOCommand;
    qryClosedReasonAll: TADODataSet;
    dsPermitClosedReason: TDataSource;
    qryPermitAssignedTo: TADODataSet;
    dsPermitAssignedTo: TDataSource;
    datPermit: TADODataSet;
    dsPermit: TDataSource;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    qryContacts: TADODataSet;
    datFollowUps: TADODataSet;
    qryContractorInfo: TADODataSet;
    dsContractorInfo: TDataSource;
    pnlPermits: TPanel;
    pnlPCT: TPanel;
    pnlPermitInfo: TJvCaptionPanel;
    lblReportDate: TcxLabel;
    edReportDate: TcxDBTextEdit;
    lblCounty: TcxLabel;
    edCounty: TcxDBTextEdit;
    lblBuildingDept: TcxLabel;
    edBuildingDept: TcxDBTextEdit;
    lblPermitStatus: TcxLabel;
    edPermitStatus: TcxDBTextEdit;
    lblProposedWork: TcxLabel;
    edProposedWork: TcxDBTextEdit;
    lblWorkIncludes: TcxLabel;
    lblSiteStreetNumber: TcxLabel;
    edSiteStreetNumber: TcxDBTextEdit;
    edSiteStreetName: TcxDBTextEdit;
    lblSiteCity: TcxLabel;
    edSiteCity: TcxDBTextEdit;
    edSiteState: TcxDBTextEdit;
    edSiteZip: TcxDBTextEdit;
    lblWorkValuation: TcxLabel;
    edWorkValuation: TcxDBCurrencyEdit;
    cxLabel4: TcxLabel;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    lblDateIssued: TcxLabel;
    edDateIssued: TcxDBDateEdit;
    cxDBMemo1: TcxDBMemo;
    pnlClosed: TJvCaptionPanel;
    pnlSecondRow: TPanel;
    pnlPermitContractor: TJvCaptionPanel;
    lblContractorName: TcxLabel;
    lblContractorPermitName: TcxDBTextEdit;
    lblContractorStreetNumber: TcxLabel;
    edContractorStreetNumber: TcxDBTextEdit;
    edContractorStreetName: TcxDBTextEdit;
    lblContractorCity: TcxLabel;
    edContractorCity: TcxDBTextEdit;
    edContractorState: TcxDBTextEdit;
    edContractorZip: TcxDBTextEdit;
    lblContractorPhone: TcxLabel;
    edContractorPhone: TcxDBTextEdit;
    lblLicense: TcxLabel;
    edLicense: TcxDBTextEdit;
    edtEmail: TcxDBTextEdit;
    cxLabel1: TcxLabel;
    cxLabel17: TcxLabel;
    cxDBTextEdit8: TcxDBTextEdit;
    pnlContactsFollowUps: TPanel;
    pnlContacts: TJvCaptionPanel;
    grdContacts: TcxGrid;
    tvContacts: TcxGridDBTableView;
    tvContactsFirst_Name: TcxGridDBColumn;
    tvContactsLast_Name: TcxGridDBColumn;
    tvContactsTitle: TcxGridDBColumn;
    tvContactsPhone: TcxGridDBColumn;
    tvContactsCell: TcxGridDBColumn;
    tvContactsFax: TcxGridDBColumn;
    tvContactsEmail: TcxGridDBColumn;
    tvContactsID: TcxGridDBColumn;
    tvContactsContact_Type: TcxGridDBColumn;
    tvContactsLinkID: TcxGridDBColumn;
    lvContacts: TcxGridLevel;
    pnlFollowUps: TJvCaptionPanel;
    grdFollowUp: TcxGrid;
    tvFollowUp: TcxGridDBTableView;
    tvFollowUpLogin_Date: TcxGridDBColumn;
    tvFollowUpUser_Name: TcxGridDBColumn;
    tvFollowUpFollowUpSource: TcxGridDBColumn;
    tvFollowUpContact: TcxGridDBColumn;
    tvFollowUpComments: TcxGridDBColumn;
    tvFollowUpFollowUp_Date: TcxGridDBColumn;
    lvFollowUp: TcxGridLevel;
    Label4: TLabel;
    mComments: TcxDBMemo;
    gbClosed: TGroupBox;
    cxLabel3: TcxLabel;
    edtClosedReason: TcxDBLookupComboBox;
    lblDateClosed: TcxLabel;
    edDateClosed: TcxDBDateEdit;
    cxLabel2: TcxLabel;
    mClosedComments: TcxDBMemo;
    pnlOwnerInfo: TJvCaptionPanel;
    lblOwnerFirstName: TcxLabel;
    edOwnerFirstName: TcxDBTextEdit;
    edOwnerLastName: TcxDBTextEdit;
    lblOwnerStreetNumber: TcxLabel;
    edOwnerStreetNumber: TcxDBTextEdit;
    edOwnerStreetName: TcxDBTextEdit;
    lblOwnerCity: TcxLabel;
    edOwnerCity: TcxDBTextEdit;
    lblOwnerPhone: TcxLabel;
    edOwnerPhone: TcxDBTextEdit;
    edOwnerState: TcxDBTextEdit;
    edOwnerZip: TcxDBTextEdit;
    edClosedBy: TcxDBTextEdit;
    By: TLabel;
    Label1: TLabel;
    tvContactsName: TcxGridDBColumn;
    tvContactsCloseDate: TcxGridDBColumn;
    tvContactsBillingContact: TcxGridDBColumn;
    tvFollowUpActionTaken: TcxGridDBColumn;
    tvFollowUpPriority: TcxGridDBColumn;
    sbArchitectDesigner: TScrollBox;
    pnlArchitectDesigner: TJvCaptionPanel;
    cxLabel22: TcxLabel;
    cxDBTextEdit17: TcxDBTextEdit;
    cxLabel23: TcxLabel;
    cxDBTextEdit18: TcxDBTextEdit;
    cxLabel24: TcxLabel;
    cxDBTextEdit19: TcxDBTextEdit;
    cxLabel25: TcxLabel;
    cxDBTextEdit20: TcxDBTextEdit;
    cxLabel19: TcxLabel;
    cxDBTextEdit12: TcxDBTextEdit;
    cxLabel20: TcxLabel;
    cxDBTextEdit13: TcxDBTextEdit;
    cxDBTextEdit14: TcxDBTextEdit;
    cxDBTextEdit15: TcxDBTextEdit;
    cxLabel18: TcxLabel;
    cxDBTextEdit9: TcxDBTextEdit;
    cxDBTextEdit10: TcxDBTextEdit;
    cxLabel21: TcxLabel;
    cxDBTextEdit16: TcxDBTextEdit;
    cxLabel26: TcxLabel;
    cxDBTextEdit11: TcxDBTextEdit;
    cxLabel27: TcxLabel;
    cxDBTextEdit21: TcxDBTextEdit;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnPost: TToolButton;
    ToolButton3: TToolButton;
    btnCancel: TToolButton;
    btnPrint: TToolButton;
    btnPrintPreview: TToolButton;
    btnLinkToContractor: TButton;
    btnContractor: TButton;
    cxLabel6: TcxLabel;
    edtName: TcxDBTextEdit;
    cxLabel7: TcxLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    Label2: TLabel;
    edtAccountManager: TcxDBTextEdit;
    Label3: TLabel;
    edtSalesPerson: TcxDBTextEdit;
    cxLabel8: TcxLabel;
    Bevel1: TBevel;
    edtPossibleJob: TcxDBCurrencyEdit;
    btnAssign: TButton;
    ToolButton1: TToolButton;
    btnAdmin: TToolButton;
    cxLabel5: TcxLabel;
    edtJobsMatched: TcxDBCurrencyEdit;
    qryClosedReasonSelect: TADODataSet;
    qryAccountManagers: TADODataSet;
    dsAccountManagers: TDataSource;
    edtUserID: TcxDBTextEdit;
    updFollowUpContractorID: TADOCommand;
    updContactsContractorID: TADOCommand;
    updPermitContractorID: TADOCommand;
    tvFollowUpPurposeID: TcxGridDBColumn;
    cxEditRepository1: TcxEditRepository;
    cxEditRepository1LookupComboBoxItem1: TcxEditRepositoryLookupComboBoxItem;
    qryContactMethodBusiness: TADODataSet;
    qryContactMethodBusinessActive: TADODataSet;
    dsContactMethodBusiness: TDataSource;
    dsContactMethodBusinessActive: TDataSource;
    qryFollowupPurpose: TADODataSet;
    dsFollowupPurpose: TDataSource;
    qryFollowupPurposeActive: TADODataSet;
    dsFollowupPurposeActive: TDataSource;
    cmdInsertIgnoreList: TADOCommand;
    btnSeeAllPermits: TButton;
    qryPermitCount: TADODataSet;
    btnAddToIgnore: TButton;
    qryInIgnoreList: TADODataSet;
    cxLabel9: TcxLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    pmReopen: TPopupMenu;
    ReOpen1: TMenuItem;
    pmReAssign: TPopupMenu;
    ReAssignAccountManager1: TMenuItem;
    procedure FormShow(Sender: TObject);
    procedure tvFollowUpEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure btnPrintClick(Sender: TObject);
    procedure btnPrintPreviewClick(Sender: TObject);
    procedure tvContactsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    function VarNullToString(varValue: Variant):String;
    procedure tvContactsCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvContactsColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvFollowUpColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvFollowUpKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvContactsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edAccountManagerEnter(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datPermitBeforePost(DataSet: TDataSet);
    procedure datFollowUpsNewRecord(DataSet: TDataSet);
    procedure datFollowUpsBeforePost(DataSet: TDataSet);
    procedure btnLinkToContractorClick(Sender: TObject);
    procedure datPermitAfterOpen(DataSet: TDataSet);
    procedure tvJobsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnContractorClick(Sender: TObject);
    procedure mClosedCommentsEnter(Sender: TObject);
    procedure tvFollowUpCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvFollowUpEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnAssignClick(Sender: TObject);
    procedure btnAdminClick(Sender: TObject);
    procedure edtClosedReasonPropertiesCloseUp(Sender: TObject);
    procedure tvFollowUpActionTakenGetPropertiesForEdit(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AProperties: TcxCustomEditProperties);
    procedure tvFollowUpPurposeIDGetPropertiesForEdit(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AProperties: TcxCustomEditProperties);
    procedure btnSeeAllPermitsClick(Sender: TObject);
    procedure btnAddToIgnoreClick(Sender: TObject);
    procedure ReOpen1Click(Sender: TObject);
    procedure ReAssignAccountManager1Click(Sender: TObject);
  private
    { Private declarations }
    FPermitID: integer;
    FContractorName: String;
    FContractorID: integer;
    FUserID: String;
    FAccountManagerID: integer;
    procedure SetPermitID(const Value: integer);
    procedure SetContractorName(const Value: String);
    procedure SetContractorID(const Value: integer);
    procedure SetUserID(const Value: String);
    procedure SetAccountManagerID(const Value: integer);
  public
    { Public declarations }
    sContractor, sOldContractorName, sAction, sContactID, sCaller, sLinkID, sContactType: String;
    property PermitID: integer read FPermitID write SetPermitID;
    property ContractorID: integer read FContractorID write SetContractorID;
    property ContractorName: String read FContractorName write SetContractorName;
    property UserID: String read FUserID write SetUserID;
    property AccountManagerID: integer read FAccountManagerID write SetAccountManagerID;
  end;

var
  frmPermitMaint: TfrmPermitMaint;

implementation

uses udmJobLeads, udmGasBinder, ugasBinder, ufrmBusinessSearch,
    ufrmPermitContact, ufrmPermitAcctMgrChangeLog, ufrmProductLines,
    ufrmLeadsDataEntry, ufrmPossibleJobMatches, ufrmContractorPermits,
    ufrmIgnoreReason, ufrmChangeLogAssigned;

{$R *.dfm}

procedure TfrmPermitMaint.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datFollowUps.State in [dsInsert, dsEdit]) or
      (datPermit.State in [dsInsert, dsEdit]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datPermit.Post;
      datFollowUps.Post;
    end;
  end;
end;

procedure TfrmPermitMaint.FormShow(Sender: TObject);
var
  fltFollowUps : TcxFilterCriteriaItemList;
begin
  qryClosedReasonAll.Close;
  qryClosedReasonAll.Open;
  qryClosedReasonSelect.Close;
  qryClosedReasonSelect.Open;

  qryContactMethodBusiness.Close;
  qryContactMethodBusiness.Open;
  qryContactMethodBusinessActive.Close;
  qryContactMethodBusinessActive.Open;

  qryFollowupPurpose.Close;
  qryFollowupPurpose.Open;
  qryFollowupPurposeActive.Close;
  qryFollowupPurposeActive.Open;

  qryPermitAssignedTo.Close;
  qryPermitAssignedTo.Parameters.ParamByName('PermitID').Value := FPermitID;
  qryPermitAssignedTo.Open;

  datPermit.Close;
  datPermit.Parameters.ParamByName('PermitID').Value := FPermitID;
  datPermit.Open;

  qryAccountManagers.Close;
  qryAccountManagers.Open;

  tvFollowUp.DataController.Filter.BeginUpdate;
  try
    tvFollowUp.DataController.Filter.Root.Clear;
    fltFollowUps := tvFollowUp.DataController.Filter.Root.AddItemList(fboOr);
    fltFollowUps.AddItem(tvFollowUpFollowUpSource, foEqual, 'AM', 'AM');
    fltFollowUps.AddItem(tvFollowUpFollowUpSource, foEqual, 'Admin', 'Admin');
  finally
    tvFollowUp.DataController.Filter.Active := True;
    tvFollowUp.DataController.Filter.EndUpdate;
  end;
  ToolBar1.SetFocus;

  if lblContractorPermitName.Text = 'Contractor' then
  begin
    lblContractorPermitName.Properties.ReadOnly := False;
    lblContractorPermitName.Enabled := True;
  end;
end;

procedure TfrmPermitMaint.mClosedCommentsEnter(Sender: TObject);
begin
  if datPermit.FieldByName('ClosedDate').IsNull then
  begin
    if not(datPermit.State in [dsinsert, dsEdit]) then datPermit.Edit;
    datPermit.FieldByName('ClosedDate').AsDateTime := Now;
    datPermit.FieldByName('ClosedBy').AsString := gasBinder.UserID;
  end;
end;

procedure TfrmPermitMaint.ReAssignAccountManager1Click(Sender: TObject);
var
  frmChangeLogAssigned: TfrmChangeLogAssigned;
begin
  Screen.Cursor := crSQLWait;
  frmChangeLogAssigned := TfrmChangeLogAssigned.Create(self);
  try
    frmChangeLogAssigned.PermitID := FPermitID;
    frmChangeLogAssigned.UserID := FUserID;
    frmChangeLogAssigned.ShowModal;
  finally
    frmChangeLogAssigned.Release;
  end;
  qryPermitAssignedTo.Close;
  qryPermitAssignedTo.Parameters.ParamByName('PermitID').Value := FPermitID;
  qryPermitAssignedTo.Open;
  ToolBar1.SetFocus;
  Screen.Cursor := crDefault;
end;

procedure TfrmPermitMaint.ReOpen1Click(Sender: TObject);
begin
  if not(datPermit.State in [dsEdit]) then datPermit.Edit;

  datPermit.FieldByName('ClosedReasonID').Clear;
  datPermit.FieldByName('ClosedComments').Clear;
  datPermit.FieldByName('ClosedDate').Clear;
  datPermit.FieldByName('ClosedBy').Clear;
end;

procedure TfrmPermitMaint.tvContactsCellClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  frmPermitContact: TfrmPermitContact;
  iRecordID: integer;
begin
  AHandled:= True;

  if Sender.Controller.SelectedRecordCount = 0 then
  begin
    frmPermitContact := TfrmPermitContact.Create(Self);
    try
      frmPermitContact.ContactID := 0;
      frmPermitContact.ContractorName := lblContractorPermitName.Text;
      frmPermitContact.PermitID := FPermitID;
      frmPermitContact.ContractorID := FContractorID;
      frmPermitContact.ShowModal;
    finally
      frmPermitContact.Release;
      qryContacts.Close;
      qryContacts.Open;
    end;
  end
  else
  begin
    iRecordID := tvContacts.Controller.SelectedRecords[0].RecordIndex;
    begin
      frmPermitContact := TfrmPermitContact.Create(Self);
      try
        frmPermitContact.ContactID := tvContacts.DataController.GetValue(iRecordID, tvContactsID.Index);
        frmPermitContact.ContractorName := lblContractorPermitName.Text;
        frmPermitContact.ContractorID := FContractorID;
        frmPermitContact.ShowModal;
      finally
        frmPermitContact.Release;
        qryContacts.Close;
        qryContacts.Open;
      end;
    end;
  end;
end;

procedure TfrmPermitMaint.tvContactsColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

function TfrmPermitMaint.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmPermitMaint.tvContactsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvContactsEmail then AAllow := True;
end;

procedure TfrmPermitMaint.tvContactsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if tvContacts.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmPermitMaint.tvFollowUpActionTakenGetPropertiesForEdit(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AProperties: TcxCustomEditProperties);
begin
  cxEditRepository1LookupComboBoxItem1.Properties.Assign(AProperties);
  cxEditRepository1LookupComboBoxItem1.Properties.ListSource := dsContactMethodBusinessActive;
  AProperties := cxEditRepository1LookupComboBoxItem1.Properties;
end;

procedure TfrmPermitMaint.tvFollowUpColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmPermitMaint.tvFollowUpCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmPermitMaint.tvFollowUpEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  tvFollowUp.OptionsView.DataRowHeight := 0;
  if (tvFollowUp.Controller.SelectedRecordCount <> 0) then AAllow:= False;

  if (tvFollowUp.Controller.SelectedRecordCount = 0) and (AItem = tvFollowUpComments) then
    tvFollowUp.OptionsView.DataRowHeight := 75;
end;

procedure TfrmPermitMaint.tvFollowUpEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmPermitMaint.tvFollowUpKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if tvFollowUp.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmPermitMaint.tvFollowUpPurposeIDGetPropertiesForEdit(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AProperties: TcxCustomEditProperties);
begin
  cxEditRepository1LookupComboBoxItem1.Properties.Assign(AProperties);
  cxEditRepository1LookupComboBoxItem1.Properties.ListSource := dsFollowupPurposeActive;
  AProperties := cxEditRepository1LookupComboBoxItem1.Properties;
end;

procedure TfrmPermitMaint.tvJobsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmPermitMaint.SetAccountManagerID(const Value: integer);
begin
  FAccountManagerID := Value;
end;

procedure TfrmPermitMaint.SetContractorID(const Value: integer);
begin
  FContractorID := Value;
end;

procedure TfrmPermitMaint.SetContractorName(const Value: String);
begin
  FContractorName := Value;
end;

procedure TfrmPermitMaint.SetPermitID(const Value: integer);
begin
  FPermitID := Value;
end;

procedure TfrmPermitMaint.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmPermitMaint.acCancelExecute(Sender: TObject);
begin
  datPermit.Cancel;
  datFollowUps.Cancel;

  qryContractorInfo.Close;
  qryContractorInfo.Parameters.ParamByName('ContractorID').Value := datPermit.FieldByName('ContractorID').AsInteger;
  qryContractorInfo.Open;
end;

procedure TfrmPermitMaint.acSaveExecute(Sender: TObject);
begin
  if datFollowUps.State in [dsInsert, dsEdit] then datFollowUps.Post;
  if datPermit.State in [dsInsert, dsEdit] then datPermit.Post;
end;

procedure TfrmPermitMaint.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datPermit.Active and (datPermit.State in [dsInsert, dsEdit])) or
    (datFollowUps.Active and (datFollowUps.State in [dsInsert, dsEdit]));

  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmPermitMaint.btnPrintClick(Sender: TObject);
begin
  dxComponentPrinter1.Print(False, nil, nil);
end;

procedure TfrmPermitMaint.btnPrintPreviewClick(Sender: TObject);
begin
  dxComponentPrinter1.Preview(True, nil);
end;

procedure TfrmPermitMaint.btnSeeAllPermitsClick(Sender: TObject);
var
  frmContractorPermits: TfrmContractorPermits;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmContractorPermits := TfrmContractorPermits.Create(Self);
  try
    frmContractorPermits.UserID := FUserID;
    frmContractorPermits.ContractorName := lblContractorPermitName.Text;
    frmContractorPermits.ShowModal;
  finally
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmPermitMaint.btnAddToIgnoreClick(Sender: TObject);
var
  frmIgnoreReason : TfrmIgnoreReason;
  sReason : String;
begin
  Screen.Cursor := crSQLWait;
  frmIgnoreReason := TfrmIgnoreReason.Create(Self);
  try
    if frmIgnoreReason.ShowModal = mrOk then
    begin
      sReason := frmIgnoreReason.Reason;
      cmdInsertIgnoreList.Parameters.ParamByName('PermitContractor').Value := lblContractorPermitName.Text;
      cmdInsertIgnoreList.Parameters.ParamByName('UserID').Value := gasBinder.UserID;
      cmdInsertIgnoreList.Parameters.ParamByName('Reason').Value := sReason;
      cmdInsertIgnoreList.Execute;
    end;
  finally
    frmIgnoreReason.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmPermitMaint.btnAdminClick(Sender: TObject);
begin
  edtClosedReason.Enabled := (btnAdmin.Down) or (datPermit.FieldByName('ClosedReasonID').IsNull);
  mClosedComments.Enabled := (btnAdmin.Down) or (datPermit.FieldByName('ClosedReasonID').IsNull);
  btnAddToIgnore.Enabled := (btnAdmin.Down);
  if edtClosedReason.Enabled then
    edtClosedReason.Properties.ListSource.DataSet := qryClosedReasonSelect
  else
    edtClosedReason.Properties.ListSource.DataSet := qryClosedReasonAll;

 ReOpen1.Enabled := (btnAdmin.Down);
end;

procedure TfrmPermitMaint.btnAssignClick(Sender: TObject);
var
  frmPossibleJobMatches: TfrmPossibleJobMatches;
begin
  Screen.Cursor := crSQLWait;
  frmPossibleJobMatches := TfrmPossibleJobMatches.Create(Self);
  try
    frmPossibleJobMatches.PermitID := FPermitID;
    frmPossibleJobMatches.UserID := FUserID;
    frmPossibleJobMatches.ShowModal;
  finally
    frmPossibleJobMatches.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmPermitMaint.btnContractorClick(Sender: TObject);
begin
  if frmLeadsDataEntry = nil then
    Application.CreateForm(TfrmLeadsDataEntry, frmLeadsDataEntry);

  frmLeadsDataEntry.SelectedContractor := edtName.Text;
  frmLeadsDataEntry.iContractorID := FContractorID;
  frmLeadsDataEntry.sContractor := edtName.Text;
  frmLeadsDataEntry.ProductLine := 'AccountManager';
  frmLeadsDataEntry.AsBusiness := 'Contractor';
  frmLeadsDataEntry.Show;
end;

procedure TfrmPermitMaint.btnLinkToContractorClick(Sender: TObject);
var
  frmBusinessSearch: TfrmBusinessSearch;
  iContractorID: integer;
  sPermitContractorName: String;
begin
  Screen.Cursor := crSQLWait;
  edLicense.SelectAll;
  edLicense.CopyToClipboard;
  frmBusinessSearch := TfrmBusinessSearch.Create(Self);
  try
    frmBusinessSearch.UserID := gasBinder.UserID;
    frmBusinessSearch.LicenseNumber := datPermit.FieldByName('License').AsString;
    frmBusinessSearch.ShowLinkButton := True;
    frmBusinessSearch.PermitID := FPermitID;
    frmBusinessSearch.ShowModal;
  finally
    iContractorID := frmBusinessSearch.ContractorID;
    frmBusinessSearch.Release;
  end;

  qryClosedReasonAll.Close;
  qryClosedReasonAll.Open;
  qryClosedReasonSelect.Close;
  qryClosedReasonSelect.Open;

  qryContactMethodBusiness.Close;
  qryContactMethodBusiness.Open;
  qryContactMethodBusinessActive.Close;
  qryContactMethodBusinessActive.Open;

  qryFollowupPurpose.Close;
  qryFollowupPurpose.Open;
  qryFollowupPurposeActive.Close;
  qryFollowupPurposeActive.Open;

  qryPermitAssignedTo.Close;
  qryPermitAssignedTo.Parameters.ParamByName('PermitID').Value := FPermitID;
  qryPermitAssignedTo.Open;

  datPermit.Close;
  datPermit.Parameters.ParamByName('PermitID').Value := FPermitID;
  datPermit.Open;

  qryAccountManagers.Close;
  qryAccountManagers.Open;

  if iContractorID > 0 then
  begin
    if not(datPermit.State in [dsEdit]) then datPermit.Edit;
    FContractorID := iContractorID;
    datPermit.FieldByName('ContractorID').AsInteger := FContractorID;
    datPermit.FieldByName('ContractorLinkedMethod').AsString := 'Alias Name Match';
    datPermit.FieldByName('ContractorLinkedBy').AsString := FUserID;
    datPermit.FieldByName('ContractorLinkedDate').AsDateTime := Now;
    datPermit.Post;

    qryContractorInfo.Close;
    qryContractorInfo.Parameters.ParamByName('ContractorID').Value := FContractorID;
    qryContractorInfo.Open;

    sPermitContractorName := datPermit.FieldByName('ContractorName').AsString;

    if (datPermit.FieldByName('Rank_Test').AsInteger = 1) or
        (datPermit.FieldByName('Rank_Test').AsInteger = 2) then
    begin
      updCreateLeadsFollowUp.Parameters.ParamByName('ContractorName').Value := sPermitContractorName;
      updCreateLeadsFollowUp.Parameters.ParamByName('UserName').Value := gasBinder.UserID;
      updCreateLeadsFollowUp.Parameters.ParamByName('ContractorID').Value := FContractorID;
      updCreateLeadsFollowUp.Parameters.ParamByName('Comments').Value :=
           'Permit Pulled for Construction Type: '+
              datPermit.FieldByName('WorkIncludes').AsString+' '+'Valued: '+
              FormatCurr('$#,###,##0',datPermit.FieldByName('WorkValuation').AsCurrency);
      updCreateLeadsFollowUp.Parameters.ParamByName('PermitID').Value := FPermitID;
      updCreateLeadsFollowUp.Execute;
    end;

    updFollowUpContractorID.Parameters.ParamByName('ContractorID').Value := FContractorID;
    updFollowUpContractorID.Parameters.ParamByName('ContractorName').Value := sPermitContractorName;
    updFollowUpContractorID.Execute;

    updContactsContractorID.Parameters.ParamByName('ContractorID').Value := FContractorID;
    updContactsContractorID.Parameters.ParamByName('ContractorName').Value := sPermitContractorName;
    updContactsContractorID.Execute;

    updPermitContractorID.Parameters.ParamByName('ContractorID').Value := FContractorID;
    updPermitContractorID.Parameters.ParamByName('ContractorName').Value := sPermitContractorName;
    updPermitContractorID.Execute;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmPermitMaint.datFollowUpsBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('NextFollowup').IsNull then
  begin
    MessageDlg('Followup date is a required field.'+#13+#10+'       Please enter a date.', mtInformation, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmPermitMaint.datFollowUpsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('EntryDate').AsDateTime := Now;
  DataSet.FieldByName('username').AsString := gasBinder.UserID;
  DataSet.FieldByName('Contractor').AsString := FContractorName;
  DataSet.FieldByName('ContractorID').AsInteger := FContractorID;
  DataSet.FieldByName('FollowUpSource').AsString := 'AM';
  DataSet.FieldByName('PermitID').AsInteger := FPermitID;
  DataSet.FieldByName('AccountManagerID').AsInteger := FAccountManagerID;
end;

procedure TfrmPermitMaint.datPermitAfterOpen(DataSet: TDataSet);
begin
  btnContractor.Enabled := not(DataSet.FieldByName('ContractorID').IsNull);

  if DataSet.FieldByName('ContractorID').IsNull then
  begin
    qryContacts.Close;
    qryContacts.Parameters.ParamByName('ContractorName').Value := FContractorName;
    qryContacts.Open;

    datFollowUps.Close;
    datFollowUps.Parameters.ParamByName('ContractorName').Value := FContractorName;
    datFollowUps.Open;

    FAccountManagerID := qryPermitAssignedTo.FieldByName('AccountManagerID').AsInteger;
    pnlPermitContractor.Caption := 'Permit Contractor';
  end
  else
  begin
    qryContacts.Close;
    qryContacts.Parameters.ParamByName('ContractorID').Value := DataSet.FieldByName('ContractorID').AsInteger;
    qryContacts.Open;

    datFollowUps.Close;
    datFollowUps.Parameters.ParamByName('ContractorID').Value := DataSet.FieldByName('ContractorID').AsInteger;
    datFollowUps.Open;

    qryContractorInfo.Close;
    qryContractorInfo.Parameters.ParamByName('ContractorID').Value := DataSet.FieldByName('ContractorID').AsInteger;
    qryContractorInfo.Open;
    FAccountManagerID := qryContractorInfo.FieldByName('AccountManagerID').AsInteger;
    pnlPermitContractor.Caption := 'Permit Contractor (Linked)';
  end;

  btnLinkToContractor.Enabled := DataSet.FieldByName('ContractorID').IsNull;
  btnAddToIgnore.Enabled := (DataSet.FieldByName('ContractorID').IsNull) and (btnAdmin.Down);

  if edtPossibleJob.Value > 0 then
  begin
    edtPossibleJob.StyleDisabled.Color := clRed;
    edtPossibleJob.StyleDisabled.TextStyle := [fsBold];
  end;

  if edtJobsMatched.Value > 0 then
  begin
    edtJobsMatched.StyleDisabled.Color := clRed;
    edtJobsMatched.StyleDisabled.TextStyle := [fsBold];
  end;

  edtClosedReason.Enabled := DataSet.FieldByName('ClosedReasonID').IsNull;
  mClosedComments.Enabled := DataSet.FieldByName('ClosedReasonID').IsNull;

  if edtClosedReason.Enabled then
    edtClosedReason.Properties.ListSource.DataSet := qryClosedReasonSelect
  else
    edtClosedReason.Properties.ListSource.DataSet := qryClosedReasonAll;

  qryPermitCount.Close;
  qryPermitCount.Parameters.ParamByName('PermitContractorName').Value :=
    datPermit.FieldByName('ContractorName').AsString;
  qryPermitCount.Open;
  btnSeeAllPermits.Caption :=
    StringReplace(btnSeeAllPermits.Caption,
      '()',
      '('+qryPermitCount.FieldByName('PermitCount').AsString+')',
      []);
  qryPermitCount.Close;

  qryInIgnoreList.Close;
  qryInIgnoreList.Parameters.ParamByName('PermitContractorName').Value := datPermit.FieldByName('ContractorName').AsString;
  qryInIgnoreList.Open;

  if qryInIgnoreList.FieldByName('InIgnoreList').AsInteger > 0 then
  begin
    btnAddToIgnore.Caption := 'Already in Ignore List';
    btnAddToIgnore.Enabled := False;
  end;

  if ContainsText(DataSet.FieldByName('PermitStatus').AsString,'Renewal') or
      ContainsText(DataSet.FieldByName('PermitStatus').AsString,'Pending') then
        edPermitStatus.StyleDisabled.Color := dmJobLeads.styRed.Color;
end;

procedure TfrmPermitMaint.datPermitBeforePost(DataSet: TDataSet);
begin
  if (not(DataSet.FieldByName('ClosedDate').IsNull)) and
    (DataSet.FieldByName('ClosedReasonID').AsInteger = 0) then
  begin
    MessageDlg('Please enter a Closed Reason.', mtWarning, [mbOK], 0);
    Abort;
  end;

  if (DataSet.FieldByName('ClosedReasonID').AsInteger = 3) and
    (Length(DataSet.FieldByName('ClosedComments').AsString) = 0) then
  begin
    MessageDlg('Please enter a Closed Comment.', mtWarning, [mbOK], 0);
    Abort;
  end;

  DataSet.FieldByName('LastChangeDate').AsDateTime := Now;
  DataSet.FieldByName('LastChangeBy').AsString := gasBinder.UserID;
  if FContractorID <> 0 then
    DataSet.FieldByname('ContractorID').AsInteger := FContractorID;
end;

procedure TfrmPermitMaint.edAccountManagerEnter(Sender: TObject);
var
  frmPermitAcctMgrChangeLog: TfrmPermitAcctMgrChangeLog;
begin
  Screen.Cursor := crSQLWait;
  frmPermitAcctMgrChangeLog := TfrmPermitAcctMgrChangeLog.Create(self);
  try
    frmPermitAcctMgrChangeLog.PermitID := FPermitID;
    frmPermitAcctMgrChangeLog.UserID := gasBinder.UserID;
    frmPermitAcctMgrChangeLog.IsAdmin := True;
    frmPermitAcctMgrChangeLog.ShowModal;
  finally
    frmPermitAcctMgrChangeLog.Release;
    qryPermitAssignedTo.Close;
    qryPermitAssignedTo.Parameters.ParamByName('PermitID').Value := FPermitID;
    qryPermitAssignedTo.Open;
  end;

  Toolbar1.Setfocus;
  Screen.Cursor := crDefault
end;

procedure TfrmPermitMaint.edtClosedReasonPropertiesCloseUp(Sender: TObject);
begin
  if not(datPermit.State in [dsEdit]) then datPermit.Edit;
  datPermit.FieldByName('ClosedDate').AsDateTime := Now;
  datPermit.FieldByName('ClosedBy').AsString := gasBinder.UserID;
end;

end.
