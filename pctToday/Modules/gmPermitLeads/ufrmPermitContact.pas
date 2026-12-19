unit ufrmPermitContact;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, dxSkinsCore, cxGraphics, cxLookAndFeelPainters, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, DB,
  cxDBData, cxTextEdit, cxCalendar, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSCore, dxPSContainerLnk, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, cxGroupBox, cxRadioGroup, cxDBEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxCheckBox, cxMemo,
  cxDropDownEdit, cxHyperLinkEdit, cxMaskEdit, cxContainer, StdCtrls, ExtCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, PCTPageSetup, PCTPrintPreview,
  PCTPrint, ComCtrls, ToolWin, Menus, JvMenus, JvComponentBase, JvSystemPopup,
  JvExControls, JvGradient, cxLookAndFeels, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSPrVwAdv, dxPSPrVwRibbon,
  Vcl.AppEvnts, Data.Win.ADODB, System.Actions, Vcl.ActnList, System.UITypes;

type
  TfrmPermitContact = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    tbSeparator1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton2: TToolButton;
    JvCaptionPanel1: TJvCaptionPanel;
    gbCompanyInformation: TGroupBox;
    lblCompany: TLabel;
    lblTitle: TLabel;
    lblCustomerType: TLabel;
    lblTrade: TLabel;
    lblCompanyStage: TLabel;
    lblCompanyStatus: TLabel;
    lblMainPhone: TLabel;
    lblWebsite: TLabel;
    lblLoggedInDate: TLabel;
    lblLogInDate: TLabel;
    lblDateClosed: TLabel;
    lblCloseNotes: TLabel;
    lblClosedBy: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    edAssignedSalesRep: TcxDBTextEdit;
    edCustomerType: TcxDBTextEdit;
    edCompanyStatus: TcxDBTextEdit;
    edCompany: TcxDBTextEdit;
    edMainPhone: TcxDBMaskEdit;
    edWebsite: TcxDBHyperLinkEdit;
    edLoggedInBy: TcxDBTextEdit;
    cbLoggedInDate: TcxDBDateEdit;
    edCompanyStage: TcxDBTextEdit;
    cbTrade: TcxDBComboBox;
    edCloseDate: TcxDBDateEdit;
    edCloseNotes: TcxDBMemo;
    edCloseBy: TcxDBTextEdit;
    cbVerifiedDate: TcxDBDateEdit;
    edVerifiedBy: TcxDBTextEdit;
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
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    qryCities: TADODataSet;
    dsCities: TDataSource;
    datContact: TADODataSet;
    dsContact: TDataSource;
    qryContractor: TADODataSet;
    dsContractor: TDataSource;
    edCity: TcxDBLookupComboBox;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    procedure btnCancelClick(Sender: TObject);
    procedure cbVerifiedDatePropertiesEditValueChanged(Sender: TObject);
    procedure edCloseDatePropertiesEditValueChanged(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure LockDownFields;
    procedure FormCreate(Sender: TObject);
    procedure datContactNewRecord(DataSet: TDataSet);
    procedure datContactBeforePost(DataSet: TDataSet);
    procedure datContactAfterOpen(DataSet: TDataSet);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
  private
    FContractorID: integer;
    FContactID: integer;
    FContractorName: String;
    FPermitID: Integer;
    procedure SetContractorID(const Value: integer);
    procedure SetContactID(const Value: integer);
    procedure SetContractorName(const Value: String);
    procedure SetPermitID(const Value: Integer);
    { Private declarations }
  public
    { Public declarations }
    sContactID, sJobID, sContractor, sLinkID, sContactType: String;
    sCompanyName, sLeadID, sSalesRep, sTrade, sAction, sCaller, sGrid : String;
    property ContractorID: integer read FContractorID write SetContractorID;
    property ContactID: integer read FContactID write SetContactID;
    property ContractorName: String read FContractorName write SetContractorName;
    property PermitID: Integer read FPermitID write SetPermitID;
  end;

var
  frmPermitContact: TfrmPermitContact;

implementation

uses
  udmContacts, ugasbinder, pctUserClass, udmPermitContact;

{$R *.dfm}

procedure TfrmPermitContact.acCancelExecute(Sender: TObject);
begin
  inherited;
  datContact.Cancel;
end;

procedure TfrmPermitContact.acSaveExecute(Sender: TObject);
begin
  inherited;
  if datContact.State in [dsinsert, dsEdit] then datContact.Post;
end;

procedure TfrmPermitContact.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled := datContact.Active and (datContact.State in [dsinsert, dsEdit]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmPermitContact.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmContacts.qrycontact.cancel;
end;

procedure TfrmPermitContact.cbVerifiedDatePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  edVerifiedBy.Text := gasBinder.UserID;
end;

procedure TfrmPermitContact.datContactAfterOpen(DataSet: TDataSet);
begin
  inherited;
  if not(DataSet.FieldByName('CloseDate').IsNull) then
    edCloseDate.Enabled := False
  else
    edCloseDate.Enabled := True;

  if Length(DataSet.FieldByName('CloseMemo').AsString) > 0 then
    edCloseNotes.Enabled := False
  else
    edCloseNotes.Enabled := True;
end;

procedure TfrmPermitContact.datContactBeforePost(DataSet: TDataSet);
begin
  inherited;

  if Length(DataSet.FieldByName('Last_Name').AsString) = 0 then
  begin
    MessageDlg('Please enter a Last Name.', mtError, [mbOK], 0);
    edContactLastName.SetFocus;
    Abort;
  end;

  if Length(DataSet.FieldByName('First_Name').AsString) = 0 then
  begin
    MessageDlg('Please enter a First Name.', mtError, [mbOK], 0);
    edContactFirstName.SetFocus;
    Abort;
  end;

  if not(DataSet.FieldByName('CloseDate').IsNull) and
    (Length(DataSet.FieldByName('CloseMemo').AsString) = 0) then
  begin
    MessageDlg('Please enter a Close Notes.', mtError, [mbOK], 0);
    edCloseNotes.SetFocus;
    Abort;
  end;

  if (Length(DataSet.FieldByName('Phone').AsString) = 0) and
      (Length(DataSet.FieldByName('Cell').AsString) = 0) then
  begin
    MessageDlg('Please enter a Office or Cell Number.', mtError, [mbOK], 0);
    edOfficePhone.SetFocus;
    Abort;
  end;

  DataSet.FieldByName('Last_Update_On').AsDateTime := Now;
  DataSet.FieldByName('Last_Update_By').AsString := gasBinder.UserID;

  if DataSet.FieldByName('Verified_date').IsNull then
    DataSet.FieldByName('Stage').AsString := '1 - New Contacts to Verify';

  if not(DataSet.FieldByName('Verified_date').IsNull) then
    DataSet.FieldByName('Stage').AsString := '2 - Verified Contacts';
end;

procedure TfrmPermitContact.datContactNewRecord(DataSet: TDataSet);
begin
  inherited;

  DataSet.FieldByName('PermitID').AsInteger := FPermitID;
  DataSet.FieldByName('ContractorID').AsInteger := FContractorID;
  DataSet.FieldByName('Contact_Type').AsString := 'Permit';
  DataSet.FieldByName('Company_Name').AsString := FContractorName;
  DataSet.FieldByName('LogIn_Date').AsDateTime := Now;
  DataSet.FieldByName('LogIn_By').AsString := gasBinder.UserID;

  if DataSet.FieldByName('Verified_date').IsNull then
    DataSet.FieldByName('Stage').AsString := '1 - New Contacts to Verify';

  if not(DataSet.FieldByName('Verified_date').IsNull) then
    DataSet.FieldByName('Stage').AsString := '2 - Verified Contacts';
end;

procedure TfrmPermitContact.edCloseDatePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  edCloseBy.text := gasBinder.UserID;
end;

procedure TfrmPermitContact.FormCreate(Sender: TObject);
begin
  FormRev := '1.0d';
  inherited;
end;

procedure TfrmPermitContact.FormShow(Sender: TObject);
begin
  inherited;

  qryContractor.Close;
  qryContractor.Parameters.ParamByName('ContractorID').Value := FContractorID;
  qryContractor.Open;

  qryCities.Close;
  qryCities.Open;

  datContact.Close;
  datContact.Parameters.ParamByName('ContactID').Value := FContactID;
  datContact.Open;
  if datContact.RecordCount = 0 then
  begin
    cbSalutation.SetFocus;
  end;

  LockDownFields;
end;

procedure TfrmPermitContact.LockDownFields;
begin
  inherited;

  if ((edCloseDate.Text <> '') or (edCloseDate.Text <> NULL)) then
    edCloseDate.Enabled := True
  else
    edCloseDate.Enabled := False;

  if ((edCloseNotes.Text <> '') or (edCloseNotes.Text <> NULL)) then
    edCloseNotes.Enabled := True
  else
    edCloseNotes.Enabled := False;

  if ((pctUser.GroupID = 1) or (pctUser.SecLvl = 111)) then
  begin
    cbUnsubscribePrimaryEmail.Enabled   := True;
    cbUnsubscribeAlternateEmail.Enabled := True;
    cbVerifiedDate.Enabled          := True;
    cbQuarterlyNewsletters.Enabled  := True;
    cbYearlyCalendar.Enabled        := True;
    cbEPhoto.Enabled                := True;
    cbMarketingPacket.Enabled       := True;
    cbWebsiteUpdates.Enabled        := True;
    cbIdeaBook.Enabled              := True;
    cbEmarketing.Enabled            := True;
    cbPromotions.Enabled            := True;
  end
  else
  begin
    cbUnsubscribePrimaryEmail.Enabled   := False;
    cbUnsubscribeAlternateEmail.Enabled := False;
    cbVerifiedDate.Enabled          := False;
    cbQuarterlyNewsletters.Enabled  := False;
    cbYearlyCalendar.Enabled        := False;
    cbEPhoto.Enabled                := False;
    cbMarketingPacket.Enabled       := False;
    cbWebsiteUpdates.Enabled        := False;
    cbIdeaBook.Enabled              := False;
    cbEmarketing.Enabled            := False;
    cbPromotions.Enabled            := False;
  end;
end;

procedure TfrmPermitContact.SetContactID(const Value: integer);
begin
  FContactID := Value;
end;

procedure TfrmPermitContact.SetContractorID(const Value: integer);
begin
  FContractorID := Value;
end;

procedure TfrmPermitContact.SetContractorName(const Value: String);
begin
  FContractorName := Value;
end;

procedure TfrmPermitContact.SetPermitID(const Value: Integer);
begin
  FPermitID := Value;
end;

end.
