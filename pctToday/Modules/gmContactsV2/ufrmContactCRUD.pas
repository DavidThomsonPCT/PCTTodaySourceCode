unit ufrmContactCRUD;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, System.Actions, Vcl.ActnList,
  Vcl.ComCtrls, Vcl.ToolWin, Datasnap.DBClient, Datasnap.Provider, Data.DB,
  Data.Win.ADODB, cxMemo, cxDBEdit, cxGroupBox, cxRadioGroup, cxDropDownEdit,
  cxCalendar, cxHyperLinkEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  cxCheckBox, cxMaskEdit, cxTextEdit, Vcl.StdCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, Vcl.ExtCtrls, cxPC, cxCurrencyEdit, Midaslib,
  cxLabel, cxDBLabel, cxImageComboBox, System.StrUtils, System.UITypes,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmContactCRUD = class(TForm)
    pnlTop: TPanel;
    pnlMain: TPanel;
    pnlContactData: TJvCaptionPanel;
    gbCompanyData: TGroupBox;
    gbCompanyMailingAddress: TGroupBox;
    lblStreetNumber: TLabel;
    lblStreetName: TLabel;
    lblAddress2: TLabel;
    lblCity: TLabel;
    lblState: TLabel;
    lblZip: TLabel;
    edCompanyStreet_Number: TcxDBTextEdit;
    edCompanyStreet_Name: TcxDBTextEdit;
    edCompanyAddress2: TcxDBTextEdit;
    cbCompanyState: TcxDBComboBox;
    edCompanyZip: TcxDBTextEdit;
    cbCompanyPrimary: TcxDBCheckBox;
    gbContactMailingAddress: TGroupBox;
    lblContactStreetNum: TLabel;
    lblContactStreetName: TLabel;
    lblSuitePOBox: TLabel;
    lblContactCity: TLabel;
    lblContactState: TLabel;
    lblContactZip: TLabel;
    edContactStreet_Number: TcxDBTextEdit;
    edContactStreet_Name: TcxDBTextEdit;
    edContactAddress2: TcxDBTextEdit;
    cbContactState: TcxDBComboBox;
    edContactZip: TcxDBTextEdit;
    cbContactCity: TcxDBLookupComboBox;
    cbContactPrimary: TcxDBCheckBox;
    gbClose: TGroupBox;
    cbQuarterlyNewsletters: TcxDBCheckBox;
    cbEphoto: TcxDBCheckBox;
    cbYearlyCalendar: TcxDBCheckBox;
    cbMarketingPacket: TcxDBCheckBox;
    cbIdeabook: TcxDBCheckBox;
    cbPromotions: TcxDBCheckBox;
    cbEMarketing: TcxDBCheckBox;
    cbWebsiteUpdates: TcxDBCheckBox;
    GroupBox3: TGroupBox;
    lblEmail: TLabel;
    lblEmail2: TLabel;
    lblLinkedIn: TLabel;
    lblUnsubscribePrimaryEmail: TLabel;
    lblUnsubscribeAlternateEmail: TLabel;
    edEmail: TcxDBHyperLinkEdit;
    edEmail2: TcxDBHyperLinkEdit;
    edLinkedIn: TcxDBHyperLinkEdit;
    cbUnsubscribePrimaryEmail: TcxDBDateEdit;
    cbUnsubscribeAlternateEmail: TcxDBDateEdit;
    gbPhoneInformation: TGroupBox;
    lblOfficePhoneExt: TLabel;
    lblType: TLabel;
    Label1: TLabel;
    rgPrimaryContact: TcxDBRadioGroup;
    edFaxPhone: TcxDBMaskEdit;
    edOfficePhone: TcxDBMaskEdit;
    edCellPhone: TcxDBMaskEdit;
    edPhoneExt: TcxDBMaskEdit;
    edHomePhone: TcxDBMaskEdit;
    edOtherPhone: TcxDBMaskEdit;
    cbBestContactTime: TcxDBComboBox;
    cbOtherType: TcxDBComboBox;
    gbContactInformation: TGroupBox;
    lblContactSalutation: TLabel;
    lblContactFirstName: TLabel;
    lblContactLastName: TLabel;
    lblContactTitle: TLabel;
    lblGeneralComments: TLabel;
    edContactFirstName: TcxDBTextEdit;
    edContactLastName: TcxDBTextEdit;
    memoComments: TcxDBMemo;
    cbSalutation: TcxDBComboBox;
    cbContactTitle: TcxDBComboBox;
    dsContact: TDataSource;
    ToolBar1: TToolBar;
    tbSeparator1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsBusinessInfo: TDataSource;
    dsJobInfo: TDataSource;
    pnlBusiness: TJvCaptionPanel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label11: TLabel;
    edtName: TcxDBTextEdit;
    edtOwner: TcxDBTextEdit;
    edtCity: TcxDBTextEdit;
    edtPhone: TcxDBTextEdit;
    edtCustomerType: TcxDBTextEdit;
    edtPCTRep: TcxDBTextEdit;
    edtPDSRep: TcxDBTextEdit;
    edtAcctStatus: TcxDBTextEdit;
    pnlJobInfo: TJvCaptionPanel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    edtJobNum: TcxDBTextEdit;
    edtPart: TcxDBTextEdit;
    edtSalesInitials: TcxDBTextEdit;
    edtJobName: TcxDBTextEdit;
    lblJobLocation: TcxLabel;
    edJobLocation: TcxDBTextEdit;
    lblContractor: TcxLabel;
    edContractor: TcxDBTextEdit;
    edtContractorOwner: TcxDBTextEdit;
    cxLabel1: TcxLabel;
    edtArchitect: TcxDBTextEdit;
    edtArchitectOwner: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    edtDesigner: TcxDBTextEdit;
    edtDesignerOwner: TcxDBTextEdit;
    pnlSelectBusiness: TJvCaptionPanel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    cxDBTextEdit3: TcxDBTextEdit;
    cxDBTextEdit4: TcxDBTextEdit;
    cxDBTextEdit5: TcxDBTextEdit;
    cxDBTextEdit6: TcxDBTextEdit;
    cxDBTextEdit7: TcxDBTextEdit;
    cxDBTextEdit8: TcxDBTextEdit;
    cbBusiness: TcxImageComboBox;
    gbClosed: TGroupBox;
    lblDateClosed: TLabel;
    edCloseDate: TcxDBDateEdit;
    lblClosedBy: TLabel;
    edCloseBy: TcxDBTextEdit;
    lblCloseNotes: TLabel;
    edCloseNotes: TcxDBMemo;
    edtBillingContact: TcxDBCheckBox;
    Label6: TLabel;
    dsCities: TDataSource;
    cbCompanyCity: TcxDBLookupComboBox;
    qryJobInfo: TFDQuery;
    qryBusinessInfo: TFDQuery;
    qryBusinessList: TFDQuery;
    qryCities: TFDQuery;
    datContact: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acCancelExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure datContactNewRecord(DataSet: TDataSet);
    procedure datContactAfterPost(DataSet: TDataSet);
    procedure cbBusinessPropertiesCloseUp(Sender: TObject);
    procedure datContactBeforePost(DataSet: TDataSet);
  private
    FID, FJobID: integer;
    FContractorID: integer;
    FContactID: integer;
    FJobNumber: integer;
    FUserID: String;
    FBusinessType: String;
    procedure GetBusinessInfo(const aID: integer);
    procedure PopulateBusinessList;
    procedure SetJobID(const Value: integer);
    procedure SetContractorID(const Value: integer);
    procedure SetContactID(const Value: integer);
    procedure SetJobNumber(const Value: integer);
    procedure SetUserID(const Value: String);
    procedure SetBusinessType(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    property JobNumber: integer read FJobNumber write SetJobNumber;
    property JobID: integer read FJobID write SetJobID;
    property ContractorID: integer read FContractorID write SetContractorID;
    property ContactID: integer read FContactID write SetContactID;
    property UserID: String read FUserID write SetUserID;
    property BusinessType: String read FBusinessType write SetBusinessType;
  end;

var
  frmContactCRUD: TfrmContactCRUD;

implementation

{$R *.dfm}

uses udmContacts;

procedure TfrmContactCRUD.acCancelExecute(Sender: TObject);
begin
  datContact.Cancel;
end;

procedure TfrmContactCRUD.acSaveExecute(Sender: TObject);
begin
  if datContact.State in [dsEdit, dsInsert] then datContact.Post;
  Close;
end;

procedure TfrmContactCRUD.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acCancel.Enabled := (datContact.Active) and (datContact.State in [dsEdit, dsInsert]);
  acSave.Enabled   := (datContact.Active) and (datContact.State in [dsEdit, dsInsert]);
end;

procedure TfrmContactCRUD.cbBusinessPropertiesCloseUp(Sender: TObject);
begin
  FID := cbBusiness.Properties.Items[cbBusiness.ItemIndex].Value;
  GetBusinessInfo(FID);
end;

procedure TfrmContactCRUD.datContactAfterPost(DataSet: TDataSet);
begin
  FContactID := DataSet.FieldByName('ID').AsInteger;
end;

procedure TfrmContactCRUD.datContactBeforePost(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('CloseDate').IsNull) then
    DataSet.FieldByName('CloseBy').AsString := FUserID;

  if DataSet.FieldByName('BillingContact').AsBoolean then
  begin
    if Length(DataSet.FieldByName('Email').AsString) = 0 then
    begin
      MessageDlg('Billing Contact must have an Email.', mtError, [mbOK], 0);
      edEmail.SetFocus;
      Abort;
    end;
    if Length(DataSet.FieldByName('Phone').AsString) = 0 then
    begin
      MessageDlg('Billing Contact must have an Office Phone.', mtError, [mbOK], 0);
      edOfficePhone.SetFocus;
      Abort;
    end;
  end;
end;

procedure TfrmContactCRUD.datContactNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('Stage').AsString := '1 - New Contacts to Verify';
  if (FContractorID = -1) then
  begin
    DataSet.FieldByName('JobNumber').AsInteger := FJobNumber;
    DataSet.FieldByName('Job_Number').AsInteger := FJobID;
    DataSet.FieldByName('Contact_Type').AsString := 'Job';
    DataSet.FieldByName('Login_Date').AsDateTime := Now;
    DataSet.FieldByName('Login_By').AsString := FUserID;
  end
  else
  begin
    DataSet.FieldByName('ContractorID').AsInteger := FID;
    DataSet.FieldByName('Contact_Type').AsString := 'Contractor';
    DataSet.FieldByName('Login_Date').AsDateTime := Now;
    DataSet.FieldByName('Login_By').AsString := FUserID;
  end;
end;

procedure TfrmContactCRUD.FormShow(Sender: TObject);
begin
  pnlJobInfo.Visible := False;
  pnlSelectBusiness.Visible := False;
  pnlBusiness.Visible := False;

  if (FContractorID = -1) and (FJobID = -1) then
  begin
    pnlSelectBusiness.Visible := True;
    Self.Height := Self.Height - (pnlJobInfo.Height + pnlBusiness.Height);
    PopulateBusinessList;
  end
  else
  if (FContractorID = -1) and (FJobID <> -1)then
  begin
    pnlJobInfo.Visible := True;
    Self.Height := Self.Height - (pnlBusiness.Height + pnlSelectBusiness.Height);
  end
  else
  begin
    pnlBusiness.Visible := True;
    Self.Height := Self.Height - (pnlJobInfo.Height + pnlSelectBusiness.Height);
  end;

  pnlBusiness.Caption := 'Business Info for '+FBusinessType;
  if (ContainsText(FBusinessType, 'Job Contact')) then pnlJobInfo.CaptionColor := $20D1D2EF;
  if (ContainsText(FBusinessType, 'Contractor')) then pnlBusiness.CaptionColor := $20E3C9B3;
  if (ContainsText(FBusinessType, 'Architect')) then pnlBusiness.CaptionColor := $20B4EBD0;
  if (ContainsText(FBusinessType, 'Designer')) then pnlBusiness.CaptionColor := $2091E4FF;

  if FContractorID <> -1 then
  begin
    FID := FContractorID;
    GetBusinessInfo(FContractorID);
  end;

  qryCities.Close;
  qryCities.Open;

  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobID').Value := FJobID;
  qryJobInfo.Open;

  datContact.Close;
  datContact.ParamByName('ID').Value := FContactID;
  datContact.Open;
  gbClosed.Enabled := datContact.RecordCount = 1;
end;

procedure TfrmContactCRUD.GetBusinessInfo(const aID: integer);
begin
  Screen.Cursor := crSQLWait;
  qryBusinessInfo.Close;
  qryBusinessInfo.ParamByName('ID').Value := aID;
  qryBusinessInfo.Open;
  Screen.Cursor := crDefault;
end;

procedure TfrmContactCRUD.PopulateBusinessList;
begin
  Screen.Cursor := crHourGlass;
  try
    qryBusinessList.Close;
    qryBusinessList.Open;
    while not qryBusinessList.eof do
    begin
      with cbBusiness.Properties.Items.Add do
      begin
        Value := qryBusinessList.FieldByName('ID').AsString;
        Description := qryBusinessList.FieldByName('Name').AsString;
      end;
      qryBusinessList.Next;
    end;
  finally
    qryBusinessList.Close;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmContactCRUD.SetBusinessType(const Value: String);
begin
  FBusinessType := Value;
end;

procedure TfrmContactCRUD.SetContactID(const Value: integer);
begin
  FContactID := Value;
end;

procedure TfrmContactCRUD.SetContractorID(const Value: integer);
begin
  FContractorID := Value;
end;

procedure TfrmContactCRUD.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmContactCRUD.SetJobNumber(const Value: integer);
begin
  FJobNumber := Value;
end;

procedure TfrmContactCRUD.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.
