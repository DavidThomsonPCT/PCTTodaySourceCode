unit ufrmContactDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxGraphics, dxSkinsCore,
  cxHyperLinkEdit,
  cxDBEdit, cxMemo, cxDropDownEdit, cxCalendar, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, StdCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, ToolWin, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter,
  cxData, cxDataStorage, DB, cxDBData, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore,
  dxPSContainerLnk, PCTPageSetup, PCTPrintPreview, PCTPrint, CheckLst,
  cxCheckBox, DBCtrls, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  cxLookAndFeelPainters, cxGroupBox, cxRadioGroup, cxLookAndFeels, cxNavigator,
  dxDateRanges, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxDBEditorLnks, dxPSTextLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxScrollbarAnnotations, dxPScxExtDBEditorLnks;

type
  TfrmContactDEF = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    tbSeparator1: TToolButton;
    pnlContactData: TJvCaptionPanel;
    gbCompanyData: TGroupBox;
    pnlFollowup: TJvCaptionPanel;
    pnlMarketing: TJvCaptionPanel;
    grdFollowUp: TcxGrid;
    gvContactHistory: TcxGridDBTableView;
    Level1: TcxGridLevel;
    grdMarketing: TcxGrid;
    gvMarketing: TcxGridDBTableView;
    Level2: TcxGridLevel;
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
    edCompanyStreet_Number: TcxDBTextEdit;
    lblStreetName: TLabel;
    edCompanyStreet_Name: TcxDBTextEdit;
    lblAddress2: TLabel;
    edCompanyAddress2: TcxDBTextEdit;
    lblCity: TLabel;
    cbCompanyCity: TcxDBComboBox;
    lblState: TLabel;
    cbCompanyState: TcxDBComboBox;
    lblZip: TLabel;
    edCompanyZip: TcxDBTextEdit;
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
    edAssignedSalesRep: TcxDBTextEdit;
    edCustomerType: TcxDBTextEdit;
    edCompanyStatus: TcxDBTextEdit;
    edCompany: TcxDBTextEdit;
    edMainPhone: TcxDBMaskEdit;
    edWebsite: TcxDBHyperLinkEdit;
    edLoggedInBy: TcxDBTextEdit;
    cbLoggedInDate: TcxDBDateEdit;
    edCompanyStage: TcxDBTextEdit;
    cbContactCity: TcxDBLookupComboBox;
    cbSalutation: TcxDBComboBox;
    cbBestContactTime: TcxDBComboBox;
    rgPrimaryContact: TcxDBRadioGroup;
    gvContactHistoryCompany_Name: TcxGridDBColumn;
    gvContactHistoryTitle: TcxGridDBColumn;
    gvContactHistoryContact_Type: TcxGridDBColumn;
    gvContactHistoryLinked_Date: TcxGridDBColumn;
    gvContactHistoryLinked_By: TcxGridDBColumn;
    gvContactHistoryLinkID: TcxGridDBColumn;
    gvContactHistoryID: TcxGridDBColumn;
    cbTrade: TcxDBComboBox;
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
    gvMarketingExportDate: TcxGridDBColumn;
    gvMarketingExportBy: TcxGridDBColumn;
    gvMarketingColumn1: TcxGridDBColumn;
    gvMarketingIssue: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure edContactNamePropertiesEditValueChanged(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure gvContactHistoryEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvMarketingEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure LockDownFields;
    procedure edCloseDatePropertiesEditValueChanged(Sender: TObject);
    function ValidateGridData: Boolean;
    procedure cbVerifiedDatePropertiesEditValueChanged(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sContactID, sContractorID, sJobID, sContractor, sLinkID, sContactType, sCompanyName, sLeadID, sSalesRep, sTrade, sAction, sCaller, sGrid : String;
  end;

var
  frmContactDEF: TfrmContactDEF;

implementation
uses udmContactMgr, ugasbinder, pctUserClass ;

{$R *.dfm}

procedure TfrmContactDEF.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmContactMgr.qrycontact.cancel;
end;

procedure TfrmContactDEF.btnPostClick(Sender: TObject);
var
  sSql1, sSql2 : String;
begin
  inherited;

  Toolbar1.setfocus;
  if not ValidateGridData then exit;

  with dmContactMgr.qrycontact do
    if (State = dsInsert) then
    begin
      if sContactType = 'Contractor' then
      begin
        FieldValues['Contact_Type'] := 'Contractor';
        FieldValues['Company_Name'] := sContractor;
        FieldValues['LogIn_Date']    := Now;
        FieldValues['LogIn_By']   := gasBinder.UserID;
        if FieldByName('Verified_date').IsNull then FieldValues['Stage'] := '1 - New Contacts to Verify';
        if not(FieldByName('Verified_date').IsNull) then FieldValues['Stage'] := '2 - Verified Contacts';
        if not FieldByName('CloseDate').IsNull then FieldValues['Stage'] := '3 - Closed Contacts';

        Post;
      end;

      if sContactType = 'New Lead' then
      begin
        FieldValues['Lead_Number']   := sLeadID;
        FieldValues['Contact_Type'] := 'New Lead';
        FieldValues['Company_Name'] := sContractor;
        FieldValues['LogIn_Date']    := Now;
        FieldValues['LogIn_By']   := gasBinder.UserID;
        if FieldByName('Verified_date').IsNull then FieldValues['Stage'] := '1 - New Contacts to Verify';
        if not(FieldByName('Verified_date').IsNull) then FieldValues['Stage'] := '2 - Verified Contacts';
        if not FieldByName('CloseDate').IsNull then FieldValues['Stage'] := '3 - Closed Contacts';
        Post;
      end;

      if sContactType = 'Trade Partner' then
      begin
        FieldValues['Trade']        := sTrade;
        FieldValues['Contact_Type'] := 'Trade Partner';
        FieldValues['Company_Name'] := sContractor;
        FieldValues['Assigned_Sales_Person']  := sSalesRep;
        FieldValues['LogIn_Date']   := Now;
        FieldValues['LogIn_By']     := gasBinder.UserID;
        if FieldByName('Verified_date').IsNull then FieldValues['Stage'] := '1 - New Contacts to Verify';
        if not(FieldByName('Verified_date').IsNull) then FieldValues['Stage'] := '2 - Verified Contacts';
        if not FieldByName('CloseDate').IsNull then FieldValues['Stage'] := '3 - Closed Contacts';
        Post;
      end;

      if sContactType = 'Permit' then
      begin
        FieldValues['Contact_Type'] := 'Permit';
        FieldValues['Company_Name'] := sContractor;
        FieldValues['LogIn_Date']   := Now;
        FieldValues['LogIn_By']     := gasBinder.UserID;
        if FieldByName('Verified_date').IsNull then FieldValues['Stage'] := '1 - New Contacts to Verify';
        if not(FieldByName('Verified_date').IsNull) then FieldValues['Stage'] := '2 - Verified Contacts';
        if not FieldByName('CloseDate').IsNull then FieldValues['Stage'] := '3 - Closed Contacts';
        Post;
      end;
    end;

  with dmContactMgr.qrycontact do
  begin
    if (State = dsEdit)then
    begin
      FieldValues['Last_Update_On'] := Now;
      FieldValues['Last_Update_By'] := gasBinder.UserID;
      if FieldByName('Verified_date').IsNull then FieldValues['Stage'] := '1 - New Contacts to Verify';
      if not(FieldByName('Verified_date').IsNull) then FieldValues['Stage'] := '2 - Verified Contacts';
      if not FieldByName('CloseDate').IsNull then FieldValues['Stage'] := '3 - Closed Contacts';
      Post;
    end;
  end;

  btnPost.Enabled   := False;
  btnCancel.Enabled := False;

  if (edCloseDate.Text <> '') then
      edCloseDate.Enabled       := False
  else
      edCloseDate.Enabled       := True;

  if (edCloseNotes.Text <> '') then
      edCloseNotes.Enabled       := False
  else
      edCloseNotes.Enabled       := True;

//    //run update queries to determine stages
//    sSql1 := ' UPDATE Leads_Contacts SET Stage = ''1 - New Contacts to Verify'' WHERE (Verified_Date IS NULL) ';
//    dmContactMgr.ADOCommand1.CommandText := sSql1;
//    dmContactMgr.ADOCommand1.Execute;
//
//    sSql2 := ' UPDATE Leads_Contacts SET Stage = ''2 - Verified Contacts'' WHERE (Verified_Date IS NOT NULL) ';
//    dmContactMgr.ADOCommand1.CommandText := sSql2;
//    dmContactMgr.ADOCommand1.Execute;
end;

procedure TfrmContactDEF.cbVerifiedDatePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  edVerifiedBy.Text := gasBinder.UserID;
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
end;

function TfrmContactDEF.ValidateGridData: Boolean;
var
  I: Integer;
  bError: Boolean;
  lstErrors: TStringList;
  strErr: String;
begin
  // validate data entry
  lstErrors := TStringList.Create;
  bError := False;
  strErr := '';
  Result := True;    //validate success

  if (edContactLastName.Text = '') then begin
    bError := True;
    Result := False;
    lstErrors.Add('Last Name');
  end;

  if (edContactFirstName.Text = '') then begin
    bError := True;
    Result := False;
    lstErrors.Add('First Name');
  end;

//  if (cbContactTitle.Text = '') then begin
//    bError := True;
//    Result := False;
//    lstErrors.Add('Title');
//  end;

  if ((edCloseDate.Text <> '') AND (edCloseNotes.Text = '')) then begin
    bError := True;
    Result := False;
    lstErrors.Add('Close Notes');
  end;

//  if (((edOtherPhone.DataBinding.Field.Value <> '') OR (edOtherPhone.DataBinding.Field.Value <> NULL))  AND ((edOtherType.Text = '') OR (edOtherType.Text = NULL))) then begin
//    bError := True;
//    Result := False;
//    lstErrors.Add('Other Phone - Type');
//  end;

  if ((edOfficePhone.Text = '') AND (edCellPhone.Text = '')) then begin
    bError := True;
    Result := False;
    lstErrors.Add('Office or Cell Phone');
  end;

  if bError then begin
    for I := 0 to lstErrors.Count - 1 do
      if i = 0 then
        strErr := lstErrors[i]
      else
        strErr := strErr + ', ' + lstErrors[i];
    MessageDlg('You must fill in the below required fields:'+#13+#10 + strErr, mtError, [mbOK], 0);
  end;
end;

procedure TfrmContactDEF.edCloseDatePropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
  edCloseBy.text    := gasbinder.userid;
end;

procedure TfrmContactDEF.edContactNamePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled   := True;
  btnCancel.Enabled := True;
end;

procedure TfrmContactDEF.FormCreate(Sender: TObject);
begin
  FormRev := '1.1e';
  inherited;
end;

procedure TfrmContactDEF.FormShow(Sender: TObject);
begin
  inherited;

  with dmContactMgr.qrycontact do
  begin
    Close;
    sql.Clear;
    sql.add('SELECT * ');
    sql.add('FROM leads_contacts WHERE ID = ''' + sContactID + '''' );
    Open;
  end;

  if sContractorID <> '' then
  begin
    with dmContactMgr.qrycon do
    begin
      Close;
      sql.Clear;
      sql.add('SELECT * ');
      sql.add('FROM ContractorView WHERE ID = '+sContractorID+' ');
      Open;
    end;
  end
  else
  begin
    with dmContactMgr.qrycon do
    begin
      Close;
      sql.Clear;
      sql.add('SELECT * ');
      sql.add('FROM ContractorView WHERE Name = ''' + sContractor + ''' ' );
      Open;
    end;
  end;

  with dmContactMgr.qryContactHistory do
  begin
    Close;
    sql.Clear;
    sql.add('SELECT * ');
    sql.add('FROM ContactsView WHERE LinkID = ''' + sLinkID + '''' );
    Open;
  end;

  with dmContactMgr.qryCities do
  begin
    Close;
    sql.Clear;
    sql.add('SELECT * ');
    sql.add('FROM Cities' );
    Open;
  end;

  with dmContactMgr.qrymarketing do
  begin
    Close;
    sql.Clear;
    sql.add('SELECT Issue, ContactID, ExportDate, ExportBy, ''e-Marketing'' AS MarketingType ');
    sql.add('FROM Marketing_EMarketing_History ');
    sql.add(' WHERE contactID = ''' + sContactID + '''' );
    sql.Add('UNION ALL ');
    sql.Add('SELECT Issue, ContactID, ExportDate, ExportBy, ''Journal'' AS MarketingType ');
    sql.Add('FROM Marketing_Journal_History ' );
    sql.add(' WHERE contactID = ''' + sContactID + '''' );
    sql.Add('UNION ALL ');
    sql.Add('SELECT '''' AS Issue, ContactID, LastSent AS ExportDate, LastSentBy, ''Packet'' AS MarketingType ');
    sql.Add('FROM MarketingPacket_History ');
    sql.add(' WHERE contactID = ''' + sContactID + '''' );
    sql.add(' ORDER BY ExportDate DESC ');

    Open;
  end;

  LockDownFields;

  if sAction = 'INSERT' then
  begin
    dmContactMgr.dscontact.Edit;
    cbQuarterlyNewsletters.DataBinding.Field.Value := 'True';
    cbYearlyCalendar.DataBinding.Field.Value := 'True';
    cbEPhoto.DataBinding.Field.Value := 'True';
    cbMarketingPacket.DataBinding.Field.Value := 'True';
    cbCompanyPrimary.DataBinding.Field.Value := 'True';
  end;

  if sContactType = 'Trade Partner' then
  begin
    if sAction = 'EDIT' then
    begin
      edCompany.Text          := sCompanyName;
      edAssignedSalesRep.Text := sSalesRep;
      edCustomerType.Text     := 'Trade Partner';
      cbTrade.Text            := sTrade;
    end;

    if sAction = 'INSERT' then
    begin
      dmContactMgr.qrycon.edit;
      edCompany.Enabled := True;
      edAssignedSalesRep.Enabled := True;
      edCustomerType.DataBinding.Field.Value := 'Trade Partner';
      cbTrade.Enabled := True;
    end;
  end;
end;

procedure TfrmContactDEF.LockDownFields;
begin
  inherited;
  if (edCloseDate.Text <> '') then
    edCloseDate.Enabled := False
  else
    edCloseDate.Enabled := True;

  if (edCloseNotes.Text <> '') then
      edCloseNotes.Enabled := False
  else
    edCloseNotes.Enabled       := True;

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

procedure TfrmContactDEF.gvContactHistoryEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := True;
  if gvContactHistory.Controller.SelectedRecordCount <> 0 then
    AAllow := False;
end;

procedure TfrmContactDEF.gvMarketingEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := True;
  if gvMarketing.Controller.SelectedRecordCount <> 0 then
    AAllow := False;
end;

end.



