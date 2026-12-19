unit ufrmVendorContactDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxGraphics, dxSkinsCore,
  cxHyperLinkEdit, cxDBEdit, cxMemo, cxDropDownEdit, cxCalendar, cxControls,
  cxContainer, cxEdit, cxTextEdit, cxMaskEdit, StdCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, ToolWin, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter,
  cxData, cxDataStorage, DB, cxDBData, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore,
  dxPSContainerLnk, PCTPageSetup, PCTPrintPreview, PCTPrint, CheckLst,
  cxCheckBox, DBCtrls, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  cxLookAndFeelPainters, cxGroupBox, cxRadioGroup, cxLookAndFeels, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxDBEditorLnks, dxPSTextLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxScrollbarAnnotations, dxPScxExtDBEditorLnks,
  dxScreenTip, dxCustomHint, cxHint, dxPSPrVwAdv, dxPSPrVwRibbon,
  System.Actions, Vcl.ActnList, Data.Win.ADODB, Vcl.AppEvnts,
  System.UITypes;

type
  TfrmVendorContactDEF = class(TForm)
    ToolBar1: TToolBar;
    tbSeparator1: TToolButton;
    pnlContactData: TJvCaptionPanel;
    gbCompanyData: TGroupBox;
    pnlFollowup: TJvCaptionPanel;
    pnlMarketing: TJvCaptionPanel;
    grdContactHistory: TcxGrid;
    tvContactHistory: TcxGridDBTableView;
    lvContactHistory: TcxGridLevel;
    grdMarketing: TcxGrid;
    tvMarketing: TcxGridDBTableView;
    lvMarketing: TcxGridLevel;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton2: TToolButton;
    gbCompanyMailingAddress: TGroupBox;
    lblStreetNumber: TLabel;
    edtVendorStreetNumber: TcxDBTextEdit;
    lblStreetName: TLabel;
    edtVendorStreetName: TcxDBTextEdit;
    lblAddress2: TLabel;
    edtVendorSuitePOBox: TcxDBTextEdit;
    lblCity: TLabel;
    lblState: TLabel;
    lblZip: TLabel;
    edtVendorZip: TcxDBTextEdit;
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
    gbClose: TGroupBox;
    GroupBox3: TGroupBox;
    lblEmail: TLabel;
    edEmail: TcxDBHyperLinkEdit;
    lblEmail2: TLabel;
    edEmail2: TcxDBHyperLinkEdit;
    edLinkedIn: TcxDBHyperLinkEdit;
    lblLinkedIn: TLabel;
    lblUnsubscribePrimaryEmail: TLabel;
    cbUnsubscribePrimaryEmail: TcxDBDateEdit;
    lblUnsubscribeAlternateEmail: TLabel;
    cbUnsubscribeAlternateEmail: TcxDBDateEdit;
    gbPhoneInformation: TGroupBox;
    edFaxPhone: TcxDBMaskEdit;
    edOfficePhone: TcxDBMaskEdit;
    edCellPhone: TcxDBMaskEdit;
    lblOfficePhoneExt: TLabel;
    edPhoneExt: TcxDBMaskEdit;
    lblType: TLabel;
    edHomePhone: TcxDBMaskEdit;
    edOtherPhone: TcxDBMaskEdit;
    Label1: TLabel;
    gbContactInformation: TGroupBox;
    lblContactSalutation: TLabel;
    edContactFirstName: TcxDBTextEdit;
    lblContactFirstName: TLabel;
    edContactLastName: TcxDBTextEdit;
    lblContactLastName: TLabel;
    lblContactTitle: TLabel;
    memoComments: TcxDBMemo;
    lblGeneralComments: TLabel;
    pnlVendorInfo: TJvCaptionPanel;
    gbCompanyInformation: TGroupBox;
    lblCompany: TLabel;
    lblMainPhone: TLabel;
    lblWebsite: TLabel;
    lblLoggedInDate: TLabel;
    lblLogInDate: TLabel;
    edtCompanyName: TcxDBTextEdit;
    edtMainPhone: TcxDBMaskEdit;
    edWebsite: TcxDBHyperLinkEdit;
    edLoggedInBy: TcxDBTextEdit;
    cbLoggedInDate: TcxDBDateEdit;
    cbContactCity: TcxDBLookupComboBox;
    cbSalutation: TcxDBComboBox;
    cbBestContactTime: TcxDBComboBox;
    rgPrimaryContact: TcxDBRadioGroup;
    tvContactHistoryCompany_Name: TcxGridDBColumn;
    tvContactHistoryTitle: TcxGridDBColumn;
    tvContactHistoryContact_Type: TcxGridDBColumn;
    tvContactHistoryLinked_Date: TcxGridDBColumn;
    tvContactHistoryLinked_By: TcxGridDBColumn;
    tvContactHistoryLinkID: TcxGridDBColumn;
    tvContactHistoryID: TcxGridDBColumn;
    lblDateClosed: TLabel;
    edCloseDate: TcxDBDateEdit;
    lblCloseNotes: TLabel;
    edCloseNotes: TcxDBMemo;
    lblClosedBy: TLabel;
    edCloseBy: TcxDBTextEdit;
    cbQuarterlyNewsletters: TcxDBCheckBox;
    cbEphoto: TcxDBCheckBox;
    cbYearlyCalendar: TcxDBCheckBox;
    cbMarketingPacket: TcxDBCheckBox;
    cbIdeabook: TcxDBCheckBox;
    cbPromotions: TcxDBCheckBox;
    cbEMarketing: TcxDBCheckBox;
    cbWebsiteUpdates: TcxDBCheckBox;
    cbCompanyPrimary: TcxDBCheckBox;
    cbContactPrimary: TcxDBCheckBox;
    cbOtherType: TcxDBComboBox;
    cbContactTitle: TcxDBComboBox;
    cbVerifiedDate: TcxDBDateEdit;
    Label2: TLabel;
    Label3: TLabel;
    edVerifiedBy: TcxDBTextEdit;
    tvMarketingID: TcxGridDBColumn;
    tvMarketingIssue: TcxGridDBColumn;
    tvMarketingExportDate: TcxGridDBColumn;
    tvMarketingExportBy: TcxGridDBColumn;
    Label4: TLabel;
    edtBillingContact: TcxDBCheckBox;
    ActionList1: TActionList;
    datContact: TADODataSet;
    dsContact: TDataSource;
    acSave: TAction;
    acCancel: TAction;
    qryVendorInfo: TADODataSet;
    dsVendorInfo: TDataSource;
    qryContactHistory: TADODataSet;
    dsContactHistory: TDataSource;
    qryCities: TADODataSet;
    dsCities: TDataSource;
    edtVendorCity: TcxDBTextEdit;
    edtVendorState: TcxDBTextEdit;
    qryMarketing: TADODataSet;
    dsMarketing: TDataSource;
    qryUsers: TADODataSet;
    dsUsers: TDataSource;
    procedure FormShow(Sender: TObject);
    procedure tvContactHistoryEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvMarketingEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure LockDownFields;
    procedure edCloseDatePropertiesEditValueChanged(Sender: TObject);
    procedure cbVerifiedDatePropertiesEditValueChanged(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure datContactNewRecord(DataSet: TDataSet);
    procedure datContactBeforePost(DataSet: TDataSet);
    procedure datContactAfterOpen(DataSet: TDataSet);
    procedure acCancelExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FVendorID: integer;
    FContactID: integer;
    FUserID: String;
    FlinkID: integer;
    { Private declarations }
  public
    { Public declarations }
    property VendorID: integer read FVendorID write FVendorID;
    property ContactID: integer read FContactID write FContactID;
    property UserID: String read FUserID write FUserID;
    property LinkID: integer read FlinkID write FLinkID;
  end;

var
  frmVendorContactDEF: TfrmVendorContactDEF;

implementation

uses udmVendor;

{$R *.dfm}

procedure TfrmVendorContactDEF.acCancelExecute(Sender: TObject);
begin
  datContact.Cancel;
end;

procedure TfrmVendorContactDEF.acSaveExecute(Sender: TObject);
begin
  if datContact.State in [dsInsert, dsEdit] then datContact.Post;
end;

procedure TfrmVendorContactDEF.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled := datContact.Active and (datContact.State in [dsInsert, dsEdit]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmVendorContactDEF.cbVerifiedDatePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  edVerifiedBy.Text := FUserID;
end;

procedure TfrmVendorContactDEF.datContactAfterOpen(DataSet: TDataSet);
begin
  edCloseDate.Enabled := DataSet.FieldByName('CloseDate').IsNull;
  edCloseNotes.Enabled := Length(DataSet.FieldByName('CloseMemo').AsString) = 0;
end;

procedure TfrmVendorContactDEF.datContactBeforePost(DataSet: TDataSet);
begin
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

  if Length(DataSet.FieldByName('Last_Name').AsString) = 0 then
  begin
    MessageDlg('Please enter a Last Name', mtError, [mbOK], 0);
    edContactLastName.SetFocus;
    Abort;
  end;

  if Length(DataSet.FieldByName('First_Name').AsString) = 0 then
  begin
    MessageDlg('Please enter a Last Name', mtError, [mbOK], 0);
    edContactFirstName.SetFocus;
    Abort;
  end;

  if not(DataSet.FieldByName('CloseDate').IsNull) and (Length(DataSet.FieldByName('CloseMemo').AsString) = 0) then
  begin
    MessageDlg('Please enter Close Notes', mtError, [mbOK], 0);
    edCloseNotes.SetFocus;
    Abort;
  end;

  if (Length(DataSet.FieldByName('Phone').AsString) = 0) and (Length(DataSet.FieldByName('Cell').AsString) = 0) then
  begin
    MessageDlg('Please enter an Office or Cell Phone', mtError, [mbOK], 0);
    edOfficePhone.SetFocus;
    Abort;
  end;

  DataSet.FieldByName('Last_Update_On').AsDateTime := Now;
  DataSet.FieldByName('Last_Update_By').AsString := FUserID;
end;

procedure TfrmVendorContactDEF.datContactNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('VendorID').AsInteger := FVendorID;
  DataSet.FieldByName('Contact_Type').AsString := 'Vendor';
  DataSet.FieldByName('Company_Name').AsString := qryVendorInfo.FieldbyName('CompanyName').AsString;
  DataSet.FieldByName('LogIn_Date').AsDateTime := Now;
  DataSet.FieldByName('LogIn_By').AsString := FUserID;
end;

procedure TfrmVendorContactDEF.edCloseDatePropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  edCloseBy.Text := FUserID;
end;

procedure TfrmVendorContactDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datContact.State in [dsInsert, dsEdit] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then datContact.Post;
  end;
end;

procedure TfrmVendorContactDEF.FormShow(Sender: TObject);
begin
  inherited;
  datContact.Close;
  datContact.Parameters.ParamByName('ContactID').Value := FContactID;
  datContact.Open;

  qryVendorInfo.Close;
  qryVendorInfo.Parameters.ParamByName('VendorID').Value := FVendorID;
  qryVendorInfo.Open;

  qryContactHistory.Close;
  qryContactHistory.Parameters.ParamByName('LinkID').Value := FLinkID;
  qryContactHistory.Open;

  qryMarketing.Close;
  qryMarketing.Parameters.ParamByName('ContactID').Value := FContactID;
  qryMarketing.Open;

  qryCities.Close;
  qryCities.Open;

  LockDownFields;
end;


procedure TfrmVendorContactDEF.LockDownFields;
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

  qryUsers.Close;
  qryUsers.Parameters.ParamByName('UserID').Value := FUserID;
  qryUsers.Open;
  if (qryUsers.RecordCount = 1) and
      ((qryUsers.FieldByName('GroupID').AsInteger = 1) or
        (qryUsers.FieldByName('SecurityLevel').AsInteger = 111))then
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
  qryUsers.Close;
end;

procedure TfrmVendorContactDEF.tvContactHistoryEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := True;
end;

procedure TfrmVendorContactDEF.tvMarketingEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.
