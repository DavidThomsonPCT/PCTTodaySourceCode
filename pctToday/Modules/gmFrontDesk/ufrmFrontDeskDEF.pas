unit ufrmFrontDeskDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, Vcl.AppEvnts,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  System.UITypes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxUIAClasses, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxLabel,
  cxCurrencyEdit, cxHyperLinkEdit, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxGridCustomView, cxGrid;

type
  TfrmFrontDeskDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsJobInfo: TDataSource;
    ToolButton1: TToolButton;
    pnlFrontDesk: TJvCaptionPanel;
    datJobInfo: TFDQuery;
    pnlJobContacts: TJvCaptionPanel;
    pnlBilling: TJvCaptionPanel;
    pnlSalesInfo: TJvCaptionPanel;
    datCustomTeamLog: TFDQuery;
    dsCustomTeamLog: TDataSource;
    edtJobNum: TcxDBTextEdit;
    edtJobName: TcxDBTextEdit;
    edtStreetNumber: TcxDBTextEdit;
    edtPart: TcxDBTextEdit;
    edtNumberOfUnits: TcxDBTextEdit;
    edtCustomerJobStatus: TcxDBTextEdit;
    edtJobFolderLink: TcxDBHyperLinkEdit;
    edtBidSubmitted: TcxDBDateEdit;
    edtBidAmount: TcxDBCurrencyEdit;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    cxLabel6: TcxLabel;
    cxLabel7: TcxLabel;
    cxLabel9: TcxLabel;
    cxLabel10: TcxLabel;
    cxLabel13: TcxLabel;
    cxLabel14: TcxLabel;
    cxLabel15: TcxLabel;
    cxLabel16: TcxLabel;
    edtStreetName: TcxDBTextEdit;
    edtSuitePOBox: TcxDBTextEdit;
    edtZip: TcxDBTextEdit;
    cxLabel17: TcxLabel;
    cbContractorID: TcxDBLookupComboBox;
    qryContractors: TFDQuery;
    dsContractors: TDataSource;
    qryCities: TFDQuery;
    dsCities: TDataSource;
    cbJobLocation: TcxDBLookupComboBox;
    qryStates: TFDQuery;
    dsStates: TDataSource;
    cbState: TcxDBLookupComboBox;
    cbSalesInitial: TcxDBLookupComboBox;
    qrySalesReps: TFDQuery;
    dsSalesReps: TDataSource;
    cbBidType: TcxDBLookupComboBox;
    cxLabel8: TcxLabel;
    qryProjectTypes: TFDQuery;
    dsProjectTypes: TDataSource;
    cxLabel11: TcxLabel;
    edtBidResult: TcxDBDateEdit;
    lblBuyer: TcxLabel;
    edtBuyer: TcxDBTextEdit;
    lblOwner: TcxLabel;
    edtOwner: TcxDBTextEdit;
    lblWoodType: TcxLabel;
    edtWoodType: TcxDBTextEdit;
    cxLabel12: TcxLabel;
    cbCustomerExpectedDelivery: TcxDBDateEdit;
    lblSalesDate: TcxLabel;
    edtApprovedSales: TcxDBDateEdit;
    lblSalesAmount: TcxLabel;
    edtSalesAmount: TcxDBCurrencyEdit;
    lblSalesFootage: TcxLabel;
    edtLFSIZE: TcxDBMaskEdit;
    lblInstall: TcxLabel;
    cbInstall: TcxDBComboBox;
    cxLabel18: TcxLabel;
    edtDesignAgreementDate: TcxDBDateEdit;
    cxLabel19: TcxLabel;
    edtDesignAgreementAmount: TcxDBCurrencyEdit;
    lblCompSalesDate: TcxLabel;
    edtTargetGrnFldrComplete: TcxDBDateEdit;
    pmClearContacts: TPopupMenu;
    Clear1: TMenuItem;
    updJobRole: TFDCommand;
    pmClearBillContact: TPopupMenu;
    MenuItem1: TMenuItem;
    dsJobContacts: TDataSource;
    qryJobContacts: TFDQuery;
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
    dsBillingContacts: TDataSource;
    qryBillingContacts: TFDQuery;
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
    datCounterTops: TFDQuery;
    dsCounterTops: TDataSource;
    cxLabel20: TcxLabel;
    cbSSSalesRep: TcxDBLookupComboBox;
    qrySSSalesReps: TFDQuery;
    dsSSSalesReps: TDataSource;
    cbAPSalesRep: TcxDBLookupComboBox;
    datAppliances: TFDQuery;
    dsAppliances: TDataSource;
    cxLabel22: TcxLabel;
    qryAppSalesReps: TFDQuery;
    dsAppSalesReps: TDataSource;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datJobInfoBeforePost(DataSet: TDataSet);
    procedure datJobInfoAfterOpen(DataSet: TDataSet);
    procedure tvJobContactsDblClick(Sender: TObject);
    procedure tvJobContactsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure Clear1Click(Sender: TObject);
    procedure MenuItem1Click(Sender: TObject);
    procedure tvBillContactDblClick(Sender: TObject);
    procedure tvBillContactEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure datCustomTeamLogAfterOpen(DataSet: TDataSet);
    procedure cbSalesInitialEnter(Sender: TObject);
  private
    FJobID: integer;
    FUserID: String;
    procedure GetJobInfo(const aJobID: integer);
    procedure UpdateJobRole(const aRole: String; const aJobID: Integer);
    procedure UpdateBillingContact(const aJobID: Integer);
    procedure GetJobContacts(const aJobID: Integer);
    procedure GetBillingContacts(const aJobID: Integer);
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmFrontDeskDEF: TfrmFrontDeskDEF;

implementation

uses udmFrontDesk, ufrmJobContactList, ufrmSalesRepChangeLog;

{$R *.dfm}

procedure TfrmFrontDeskDEF.acCancelExecute(Sender: TObject);
begin
  datJobInfo.Cancel;
  datCustomTeamLog.Cancel;
  datCounterTops.Cancel;
  datAppliances.Cancel;
  GetJobInfo(FJobID);
  GetJobContacts(FJobID);
  GetBillingContacts(FJobID);
end;

procedure TfrmFrontDeskDEF.acSaveExecute(Sender: TObject);
begin
  if datJobInfo.State in [dsEdit, dsInsert] then datJobInfo.Post;
  if datCustomTeamLog.State in [dsEdit, dsInsert] then datCustomTeamLog.Post;
  if datCounterTops.State in [dsEdit, dsInsert] then datCounterTops.Post;
  if datAppliances.State in [dsEdit, dsInsert] then datAppliances.Post;

  GetJobInfo(FJobID);
  GetJobContacts(FJobID);
  GetBillingContacts(FJobID);
end;

procedure TfrmFrontDeskDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datJobInfo.Active and (datJobInfo.State in [dsEdit, dsInsert])) or
     (datCustomTeamLog.Active and (datCustomTeamLog.State in [dsEdit, dsInsert])) or
       (datCounterTops.Active and (datCounterTops.State in [dsEdit, dsInsert])) or
        (datAppliances.Active and (datAppliances.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmFrontDeskDEF.cbSalesInitialEnter(Sender: TObject);
var
  frmSalesRepChangeLog: TfrmSalesRepChangeLog;
begin
  frmSalesRepChangeLog := TfrmSalesRepChangeLog.Create(Self);
  try
    frmSalesRepChangeLog.JobID := FJobID;
    frmSalesRepChangeLog.UserID := FUserID;
    frmSalesRepChangeLog.ShowModal;
  finally
    frmSalesRepChangeLog.Release;
    GetJobInfo(FJobID);
    edtJobFolderLink.SetFocus;
  end;
end;

procedure TfrmFrontDeskDEF.Clear1Click(Sender: TObject);
var
  iRecordID: Integer;
  sRole: String;
begin
  iRecordID := tvJobContacts.Controller.SelectedRecords[0].RecordIndex;
  sRole := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsRoleType.Index));
  UpdateJobRole(sRole, FJobID);
  GetJobContacts(FJobID);
end;

procedure TfrmFrontDeskDEF.datCustomTeamLogAfterOpen(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('bidresultdate').IsNull) then
  begin
    MessageDlg('This is a been Lost.', mtInformation, [mbOK], 0);
    edtBuyer.Enabled := False;
    edtOwner.Enabled := False;
    edtWoodType.Enabled := False;
    cbCustomerExpectedDelivery.Enabled := False;
    edtApprovedSales.Enabled := False;
    edtSalesAmount.Enabled := False;
    edtLFSIZE.Enabled := False;
    cbInstall.Enabled := False;
    edtDesignAgreementDate.Enabled := False;
    edtDesignAgreementAmount.Enabled := False;
    edtTargetGrnFldrComplete.Enabled := False;
  end;
end;

procedure TfrmFrontDeskDEF.datJobInfoAfterOpen(DataSet: TDataSet);
begin
  edtApprovedSales.Enabled := DataSet.FieldByName('Approved_Sales').IsNull;
  edtSalesAmount.Enabled := DataSet.FieldByName('Sales_Amount').IsNull;
end;

procedure TfrmFrontDeskDEF.datJobInfoBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('JobFolderLink').AsString) > 0 then
  begin
    DataSet.FieldByName('JobFolderLink').AsString :=
      StringReplace(DataSet.FieldByName('JobFolderLink').AsString,'J:\','\\PCT-FS1\Job Folders\',[]);
  end;

  if not(DataSet.FieldByName('Approved_Sales').IsNull) then
  begin
    if DataSet.FieldByName('Customer_Expected_Delivery').IsNull then
    begin
      MessageDlg('Please enter a Customer Expected Delivery Date.', mtError, [mbOK], 0);
      Abort;
    end;
  end;
end;

procedure TfrmFrontDeskDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datJobInfo.State in [dsEdit, dsinsert]) or
      (datCustomTeamLog.State in [dsEdit, dsinsert]) or
       (datCounterTops.State in [dsEdit, dsinsert]) or
        (datAppliances.State in [dsEdit, dsinsert]) then

  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
    begin
      if (datJobInfo.State in [dsEdit, dsinsert]) then datJobInfo.Post;
      if (datCustomTeamLog.State in [dsEdit, dsinsert]) then datCustomTeamLog.Post;
      if (datCounterTops.State in [dsEdit, dsinsert]) then datCounterTops.Post;
      if (datAppliances.State in [dsEdit, dsinsert]) then datAppliances.Post;
    end
    else
    begin
      datJobInfo.Cancel;
      datCustomTeamLog.Cancel;
      datCounterTops.Cancel;
      datAppliances.Cancel;
    end;
  end;
end;

procedure TfrmFrontDeskDEF.FormShow(Sender: TObject);
begin
  qryContractors.Close;
  qryContractors.Open();

  qryCities.Close;
  qryCities.Open();

  qryStates.Close;
  qryStates.Open();

  qrySalesReps.Close;
  qrySalesReps.Open();

  qrySSSalesReps.Close;
  qrySSSalesReps.Open();

  qryAppSalesReps.Close;
  qryAppSalesReps.Open();

  qryProjectTypes.Close;
  qryProjectTypes.Open();

  GetJobInfo(FJobID);
  GetJobContacts(FJobID);
  GetBillingContacts(FJobID);
end;

procedure TfrmFrontDeskDEF.GetBillingContacts(const aJobID: Integer);
begin
  qryBillingContacts.Close;
  qryBillingContacts.ParamByName('JobID').Value := aJobID;
  qryBillingContacts.Open;
  qryBillingContacts.Filtered := True;
end;

procedure TfrmFrontDeskDEF.GetJobContacts(const aJobID: Integer);
begin
  qryJobContacts.Close;
  qryJobContacts.ParamByName('JobID').Value := aJobID;
  qryJobContacts.Open;
end;

procedure TfrmFrontDeskDEF.GetJobInfo(const aJobID: integer);
begin
  datJobInfo.Close;
  datJobInfo.ParamByName('JobID').AsInteger := aJobID;
  datJobInfo.Open;

  datCustomTeamLog.Close;
  datCustomTeamLog.ParamByName('JobID').AsInteger := aJobID;
  datCustomTeamLog.Open;

  datCounterTops.Close;
  datCounterTops.ParamByName('JobID').AsInteger := aJobID;
  datCounterTops.Open;

  datAppliances.Close;
  datAppliances.ParamByName('JobID').AsInteger := aJobID;
  datAppliances.Open;

  cbSSSalesRep.Enabled := datCounterTops.RecordCount = 1;
  cbAPSalesRep.Enabled := datAppliances.RecordCount = 1;
end;

procedure TfrmFrontDeskDEF.MenuItem1Click(Sender: TObject);
begin
  UpdateBillingContact(FJobID);
  GetBillingContacts(FJobID);
end;

procedure TfrmFrontDeskDEF.tvBillContactDblClick(Sender: TObject);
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
    frmJobContactList.SelectedContactID := datJobInfo.FieldByName('BillingContactID').AsInteger;
    frmJobContactList.ShowModal;
  finally
    FSelectedContactID := frmJobContactList.SelectedContactID;
    frmJobContactList.Release;
    Screen.Cursor := crDefault;
    if FSelectedContactID <> -1 then
    begin
      if not(datJobInfo.State in [dsEdit, dsInsert]) then datJobInfo.Edit;
      datJobInfo.FieldByName('BillingContactID').AsInteger := FSelectedContactID;
      acSave.Execute;
    end;
  end;
end;

procedure TfrmFrontDeskDEF.tvBillContactEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvBillContactEmail then AAllow := True;
end;

procedure TfrmFrontDeskDEF.tvJobContactsDblClick(Sender: TObject);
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

procedure TfrmFrontDeskDEF.tvJobContactsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvJobContactsEmail then AAllow := True;
end;

procedure TfrmFrontDeskDEF.UpdateBillingContact(const aJobID: Integer);
begin
  if not(datJobInfo.State in [dsEdit, dsInsert]) then datJobInfo.Edit;
  datJobInfo.FieldByName('BillingContactID').Clear;
  acSave.Execute;
end;

procedure TfrmFrontDeskDEF.UpdateJobRole(const aRole: String;
  const aJobID: Integer);
var
  sSQL: String;
begin
  sSQL := 'UPDATE PCJobData SET Role_' + StringReplace(aRole, ' ', '_',
    [rfReplaceAll]) + ' = NULL WHERE ID = ' + IntToStr(aJobID);

  updJobRole.CommandText.Text := sSQL;
  updJobRole.Execute;
end;

end.




