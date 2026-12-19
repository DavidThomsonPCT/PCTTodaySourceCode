//Title: Trade Partners Data Entry
unit ufrmTPDataEntry;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, JvComponent, JvComputerInfoEx, ADODB, ImgList, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, cxMemo, cxDBEdit, StdCtrls, Mask,
  DBCtrls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  ComCtrls, ToolWin, DateUtils, StrUtils, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxCalendar, cxCheckBox, ExtCtrls, uPCTSecureForm,
  cxGraphics, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxDBData,
  dxSkinsCore, dxSkinscxPCPainter, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPSContainerLnk,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, cxHyperLinkEdit,
  dxPScxExtDBEditorLnks, dxScrollbarAnnotations;

type
  TfrmTPDataEntry = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    tbSeparator1: TToolButton;
    btnPost: TToolButton;
    tbSeparator2: TToolButton;
    btnCancel: TToolButton;
    gbCompanyData: TGroupBox;
    lblCompanyName: TLabel;
    lblTrade: TLabel;
    lblStreetNumber: TLabel;
    lblAddress2: TLabel;
    lblCity: TLabel;
    lblZip: TLabel;
    lblLogInDate: TLabel;
    lblAssignedSalesPerson: TLabel;
    cbCity: TcxDBComboBox;
    cbAssignedSalesPerson: TcxDBComboBox;
    gbGeneralComments: TGroupBox;
    memoComments: TcxDBMemo;
    gbFollowup: TGroupBox;
    grdFollowUp: TcxGrid;
    grdFollowUpDBTableView1: TcxGridDBTableView;
    grdFollowUpLevel1: TcxGridLevel;
    lblStreetName: TLabel;
    lblContactName: TLabel;
    lblTitle: TLabel;
    cbCompanyName: TcxDBComboBox;
    edTitle: TcxDBTextEdit;
    lblEmail: TLabel;
    lblOfficePhone: TLabel;
    lblFax: TLabel;
    lblCellPhone: TLabel;
    cbxMailingOther: TcxDBCheckBox;
    cbLoggedIn: TcxDBDateEdit;
    tbSeparator3: TToolButton;
    btnNewContact: TToolButton;
    grdFollowUpDBTableView1EntryDate: TcxGridDBColumn;
    grdFollowUpDBTableView1UserName: TcxGridDBColumn;
    grdFollowUpDBTableView1Comments: TcxGridDBColumn;
    grdFollowUpDBTableView1NextFollowUp: TcxGridDBColumn;
    edContactName: TcxDBTextEdit;
    cxEditStyleControllerRequired: TcxEditStyleController;
    cxEditStyleControllerNormal: TcxEditStyleController;
    edStreet_Name: TcxDBTextEdit;
    edAddress2: TcxDBTextEdit;
    edZip: TcxDBTextEdit;
    edTrade: TcxDBTextEdit;
    gbMarketingHistory: TGroupBox;
    grdMktHistory: TcxGrid;
    gvMarketingHistory: TcxGridDBTableView;
    grdMktHistoryLevel1: TcxGridLevel;
    gvMarketingHistoryID: TcxGridDBColumn;
    gvMarketingHistoryContactID: TcxGridDBColumn;
    gvMarketingHistoryMarkTypeID: TcxGridDBColumn;
    gvMarketingHistoryMarkTypeName: TcxGridDBColumn;
    gvMarketingHistoryMarkDetailID: TcxGridDBColumn;
    gvMarketingHistoryMarkDetailName: TcxGridDBColumn;
    gvMarketingHistoryDeliveryMethod: TcxGridDBColumn;
    gvMarketingHistoryDeliveredBy: TcxGridDBColumn;
    gvMarketingHistoryDeliveryDate: TcxGridDBColumn;
    gvMarketingHistoryExportDate: TcxGridDBColumn;
    gvMarketingHistoryLast_Change_By: TcxGridDBColumn;
    gvMarketingHistoryLast_Change_Date: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    lblState: TLabel;
    cbState: TcxDBComboBox;
    lblAddReturnDT: TLabel;
    lblAddFixDT: TLabel;
    edAddressReturnDate: TcxDBDateEdit;
    edAddressFixDate: TcxDBDateEdit;
    cxEditStyleControllerLockDown: TcxEditStyleController;
    btnPreview: TToolButton;
    tbSeparator5: TToolButton;
    btnPageSetup: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    btnPrint: TToolButton;
    tbSeparator4: TToolButton;
    edFax: TcxDBMaskEdit;
    edOfficePhone: TcxDBMaskEdit;
    edCellPhone: TcxDBMaskEdit;
    edStreet_Number: TcxDBTextEdit;
    edPhoneExt: TcxDBMaskEdit;
    lblOfficePhoneExt: TLabel;
    lblDateClosed: TLabel;
    edCloseDate: TcxDBDateEdit;
    lblCloseNotes: TLabel;
    lblClosedBy: TLabel;
    edCloseNotes: TcxDBMemo;
    edCloseBy: TcxDBTextEdit;
    edEmail: TcxDBHyperLinkEdit;
    qryAssignedSalesReps: TADOQuery;
    procedure FormShow(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cbCompanyNameExit(Sender: TObject);
    procedure grdFollowUpDBTableView1Editing(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
      var AAllow: Boolean);
    procedure btnNewContactClick(Sender: TObject);
    procedure edContactNamePropertiesEditValueChanged(Sender: TObject);
    procedure edContactNameEditing(Sender: TObject; var CanEdit: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure mitmAboutClick(Sender: TObject);
    procedure SetValidationExitStyle(Sender: TObject);
    procedure btnPageSetupClick(Sender: TObject);
    procedure btnPreviewClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure edCloseDateExit(Sender: TObject);
    procedure edOfficePhonePropertiesChange(Sender: TObject);
  private
    { Private declarations }
    bDatabaseHasBeenUpdated: Boolean;
    //procedure RefreshForm;
    procedure SetEditAttributes;
  public
    { Public declarations }
    sContactType,
    sID,
    sCompanyName: String;
    bPostBtnClicked: Boolean;
    bUserIsAdmin: Boolean;
    fJobID: Extended;
    procedure ShowForm(sSentID, sType: String);
    procedure RefreshData(sSentID, sType: String);
  end;

var
  frmTPDataEntry: TfrmTPDataEntry;
  SimilarItems: TStringList;
implementation

uses
  uHandleQuotes, ufrmSimilarItems, uStrSimilar, ufrmLeads, ufrmSalesForm,
  ufrmLeadsDataEntry, uGridOperations, ufrmNJLDataEntry, udmLeads, uGasBinder;

{$R *.dfm}


(*******************************************************************************
Function: FormCreate
  Creates the form
Parameters:
  Sender
Returns:
  none
See Also:
  <FormShow>                                                         
*******************************************************************************)
procedure TfrmTPDataEntry.FormCreate(Sender: TObject);
begin
  Applog.Msg := '  ENTER TfrmTPDataEntry.FormCreate';
  FormRev:= '1.7';
  inherited;
  
  WindowState:= wsMaximized;
  // remove the gradient colors for printing
  //  Self.JvGradient1.StartColor := clWhite;
  //  Self.JvGradient1.EndColor   := clWhite;
  //  btnPost.Enabled := False;
  //  btnCancel.Enabled := False;

  Applog.Msg := '  EXIT TfrmTPDataEntry.FormCreate';
end;



(*******************************************************************************
Function: FormShow
  Sets bDatabaseHasBeenUpdated to False, then calls <RefreshForm>
Parameters:
  none
Returns:
  none
See Also:
  <RefreshForm>
*******************************************************************************)
procedure TfrmTPDataEntry.FormShow(Sender: TObject);
var
  sTableName, sFieldName: String;
begin
  Applog.Msg := '  ENTER TfrmTPDataEntry.FormShow';
  inherited;

  // load city combo box
  cbCity.Properties.Items.Clear;
  dmLeads.tblCities.First;
  while not dmLeads.tblCities.Eof do
  begin
    cbCity.Properties.Items.Add(dmLeads.tblCities.FieldByName('City').AsString);
    dmLeads.tblCities.Next;
  end;    // while

  // load sales reps combo box
  if dmLeads.tblSalesReps.Active = False then dmLeads.tblSalesReps.Open;
  dmLeads.tblSalesReps.First;
  cbAssignedSalesPerson.Properties.Items.Clear;
  while not dmLeads.tblSalesReps.EOF do
  begin
    cbAssignedSalesPerson.Properties.Items.Add(dmLeads.tblSalesReps.FieldByName('SalesRep').AsString);
    dmLeads.tblSalesReps.Next;
  end;

  // edit existing record
  if (UpperCase(sID) <> '0'{NULL}) then
  begin
    // get data entry info
    with dmLeads.qryContactDetail do
    begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT * FROM Leads_Contacts WHERE ID=' + sID);
      Open;
    end;    // with
    // get followup info
    with dmLeads.qryContactFollowUp do
    begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT * FROM Leads_ContactFollowUP WHERE ContactID = ' + sID);
      Open;
    end;    // with

    with dmLeads.qryMarketingHistory do
    begin
      Close;
      sql.clear;
      sql.Add('Select * from MarketingHistory where ContactID=' + sID);
      Open;
    end;
  end

  // insert new record
  else
  begin
    btnNewContact.Click;    //push new contact button ...
  end;

  // set the forms caption
  if UpperCase(sContactType) = 'CONTRACTOR' then
    self.Caption:= 'Contractor Contact Data Entry'
  else
  if UpperCase(sContactType) = 'TRADE PARTNER' then
  begin
    Self.Caption:= 'Trade Partner Contact Data Entry';
    cbCompanyName.Properties.DropDownListStyle := lsEditList;
  end
  else
  if (UpperCase(sContactType) = 'NEW LEAD') then
  begin
    self.Caption:= 'New Job Lead Contact Data Entry';
    cbCompanyName.Properties.ReadOnly := True;
  end
  else
  if (UpperCase(sContactType) = 'JOB') then
    self.Caption:= 'Job Contact Data Entry'
  else
    Self.Caption:= 'Contact Data Entry';

  edContactName.Style.StyleController := cxEditStyleControllerRequired;

  if bUserIsAdmin then
  begin
    cbAssignedSalesPerson.Properties.ReadOnly := False;
    bUserIsAdmin:= True;
  end;

  if (UpperCase(sContactType) = 'CONTRACTOR') or (UpperCase(sContactType) = 'JOB') then
    cbCompanyName.Properties.DropDownListStyle:= lsEditFixedList
  else
    cbCompanyName.Properties.DropDownListStyle:= lsEditList;

  if UpperCase(sContactType) = 'TRADE PARTNER' then begin
    lblTrade.Visible := True;
    edTrade.Visible  := True;
  end
  else begin
    lblTrade.Visible := False;
    edTrade.Visible  := False;
  end;

  btnNewContact.Enabled := False;
  bDatabaseHasBeenUpdated:= False;
  gvMarketingHistory.viewdata.Expand(True);

  SetEditAttributes;
  Applog.Msg := '  EXIT TfrmTPDataEntry.FormShow';
end;



(*******************************************************************************
Function: ShowForm
  used to show the data entry form with the specified contractor's data
  pre-populated on the form.
Parameters:
  SelectedContractor: String - specified contractor's name
Returns:
  none
See Also:
*******************************************************************************)
procedure TfrmTPDataEntry.ShowForm(sSentID, sType: String);
begin
  Applog.Msg := '  ENTER TfrmTPDataEntry.ShowForm('+sSentID+', '+sType+')';
  inherited;
  sContactType:= sType;
  sID:= sSentID;
  Application.ProcessMessages;

  // edit existing record
  if (UpperCase(sSentID) <> '0'{NULL}) then begin
    // get data entry info
    with dmLeads.qryContactDetail do begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT * FROM Leads_Contacts WHERE ID=' + sSentID);
      Open;
    end;    // with   
    // get followup info
    with dmLeads.qryContactFollowUp do begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT * FROM Leads_ContactFollowUP WHERE ContactID = ' + sSentID);
      Open;
    end;    // with

//    edEmail.Text         := dmLeads.qryContactDetail.FieldByName('email').AsString;
//    edStreet_Number.Text := dmLeads.qryContactDetail.FieldByName('street_number').AsString;
//    edStreet_Name.Text   := dmLeads.qryContactDetail.FieldByName('street_name').AsString;
//    edAddress2.Text      := dmLeads.qryContactDetail.FieldByName('address2').AsString;
//    cbCity.Text          := dmLeads.qryContactDetail.FieldByName('city').AsString;
//    cbState.Text         := dmLeads.qryContactDetail.FieldByName('state').AsString;
//    edZip.Text           := dmLeads.qryContactDetail.FieldByName('zip').AsString;
//    edTrade.Text         := dmLeads.qryContactDetail.FieldByName('Trade').AsString;
//    edAddressReturnDate.Text := dmLeads.qryContactDetail.FieldByName('AddReturnDate').AsString;
//    edAddressFixDate.Text    := dmLeads.qryContactDetail.FieldByName('AddFixDate').AsString;

    with dmLeads.qryMarketingHistory do begin    // get marketing history
      Close;
      sql.clear;
      sql.Add('Select * from MarketingHistory where ContactID=' + sSentID);
      Open;
    end;
  end

  // insert new record
  else begin
    with dmLeads.qryContactDetail do begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT * FROM Leads_Contacts WHERE ID IS NULL');
      Open;
    end;    // with
    
    with dmLeads.qryMarketingHistory do begin    // get marketing history
      Close;
      sql.clear;
      sql.Add('Select * from MarketingHistory where ID IS NULL');
      Open;
    end;    

    btnNewContact.Click;    //push new contact button ...
  end;

  // set the forms caption
  if UpperCase(sType) = 'CONTRACTOR' then
    self.Caption:= 'Contractor Contact Data Entry'
  else if UpperCase(sType) = 'TRADE PARTNER' then
    Self.Caption:= 'Trade Partner Contact Data Entry'
  else if UpperCase(sType) = 'NEW LEAD' then
    self.Caption:= 'New Job Lead Contact Data Entry'
  else 
    Self.Caption:= 'Contact Data Entry';

  edContactName.Style.StyleController := cxEditStyleControllerRequired;
    
  ShowModal;
  Applog.Msg := '  EXIT TfrmTPDataEntry.ShowForm('+sSentID+', '+sType+')';  
end;



procedure TfrmTPDataEntry.RefreshData(sSentID, sType: String);
begin
  inherited;

  with dmLeads.qryContactFollowUp do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM Leads_ContactFollowUP WHERE ContactID = ' + sSentID);
    Open;
  end;    // with

  with dmLeads.qryExtraQry do
  begin
    if UpperCase(sContactType) = 'CONTRACTOR' then
    begin  //these vals are already loaded on the contractor form.
//      cbCompanyName.Properties.Items   := frmLeadsDataEntry.cbCompanyName.Properties.Items;
//      cbAssignedSalesPerson.Properties.Items := frmLeadsDataEntry.cbAssignedSalesPerson.Properties.Items;
    end
    else
    begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT DISTINCT Company_Name FROM Leads_Contacts WHERE ' +
              'Contact_Type = ''' + sContactType + ''' AND Company_Name IS NOT ' +
              'NULL');
      Open;
      cbCompanyName.Properties.Items.Clear;
      while not Eof do begin
        with cbCompanyName.Properties.Items do
        begin
          Add(FieldByName('Company_Name').AsString);
        end;    // with
        Next;
      end;    // while
      Close;
      SQL.Clear;
      SQL.Add('SELECT DISTINCT City FROM Cities ORDER BY City');
      Open;
      cbCity.Properties.Items.Clear;
      while not Eof do begin
        with cbCity.Properties.Items do
        begin
          Add(FieldByName('City').AsString);
        end;    // with
        Next;
      end;    // while
      Close;
      SQL.Clear;
      SQL.Add('SELECT DISTINCT SalesRep FROM SalesReps WHERE Active = 1 ORDER ' +
              'BY SalesRep');
      Open;
      cbAssignedSalesPerson.Properties.Items.Clear;
      while not Eof do begin
        with cbAssignedSalesPerson.Properties.Items do
        begin
          Add(FieldByName('SalesRep').AsString);
        end;    // with
        Next;
      end;    // while
    end;
  end;    // with

  with dmLeads.qryContactDetail do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM Leads_Contacts WHERE ID = ' + sSentID);
    Open;
    edEmail.Text         := FieldByName('email').AsString;
    edStreet_Number.Text := FieldByName('street_number').AsString;
    edStreet_Name.Text   := FieldByName('street_name').AsString;
    edAddress2.Text      := FieldByName('address2').AsString;
    cbCity.Text          := FieldByName('city').AsString;
    cbState.Text         := FieldByName('state').AsString;
    edZip.Text           := FieldByName('zip').AsString;
    edTrade.Text         := FieldByName('Trade').AsString;
    edAddressReturnDate.Text := FieldByName('AddReturnDate').AsString;
    edAddressFixDate.Text    := FieldByName('AddFixDate').AsString;    
  end;    // with

end;



(*******************************************************************************
Function: btnPostClick
  Calls the Post routine for all data sets that have data waiting to be posted,
  then refreshes the form and disables btnPost.
Parameters:
  none
Returns:
  none
See Also:
*******************************************************************************)
procedure TfrmTPDataEntry.btnPostClick(Sender: TObject);
var
  lstErr: TStringList;
  sFieldList: String;
  I: Integer; 
  bFocusSet: Boolean;
begin
  inherited;

  // create the list to hold invalid fields
  lstErr    := TStringList.Create;
  bFocusSet := False;
  // validate the data before posting
  if edContactName.Text = '' then begin
    lstErr.Add('Contact Name');
    edContactName.SetFocus;
    bFocusSet := True;
  end;
  if edTitle.Text = '' then begin
    lstErr.Add('Title');
    edTitle.SetFocus;
    bFocusSet := True;
  end;

  // validate address info
  // no POBOX
  if (edAddress2.Text = '') AND (edStreet_Number.Text <> '') AND (edStreet_Name.Text = '') then begin
    lstErr.Add('Street_Name');
    if not bFocusSet then begin
      edStreet_Name.SetFocus;
      bFocusSet := True;
    end;
  end
  else if (edAddress2.Text = '') AND (edStreet_Number.Text = '') AND (edStreet_Name.Text <> '') then begin
    lstErr.Add('Street_Number');
    if not bFocusSet then begin    
      edStreet_Number.SetFocus;
      bFocusSet := True;
    end;
  end
  else if (edAddress2.Text = '') AND (edStreet_Number.Text = '') AND (edStreet_Name.Text = '') then begin
    lstErr.Add('Street Name, Street Number or Suite/PO Box');
    if not bFocusSet then begin    
      edAddress2.SetFocus;
      bFocusSet := True;
    end;
  end;
  if cbCity.Text = '' then begin
    lstErr.Add('City');
    if not bFocusSet then begin    
      cbCity.SetFocus;
      bFocusSet := True;
    end;
  end;
  if cbState.Text = '' then begin
    lstErr.Add('State');
    if not bFocusSet then begin    
      cbState.SetFocus;
      bFocusSet := True;
    end;
  end;
  if edZip.Text = '' then begin
    lstErr.Add('Zip');
    if not bFocusSet then begin    
      edZip.SetFocus;
      bFocusSet := True;
    end;
  end;
  if cbAssignedSalesPerson.Text = '' then begin
    lstErr.Add('Assigned Sales Person');
    if not bFocusSet then begin
      cbAssignedSalesPerson.SetFocus;
      bFocusSet := True;
    end;
  end;

  sFieldList := '';
  // if errors exits, display to user and return to data-entry
  if lstErr.Count > 0 then begin
    // create the string to hold the invalid fields.
    for I := 0 to lstErr.Count - 1 do begin
      if i = 0 then
        sFieldList := lstErr[i]
      else  
        sFieldList := sFieldList + ', ' + lstErr[i];
    end;
    MessageDlg('The following fields are required, '+#13+#10+'      Please enter a value.'+#13+#10+''+#13+#10+sFieldList, mtWarning, [mbOK], 0);
    FreeAndNil(lstErr);
    Exit;
  end
  else
    FreeAndNil(lstErr);

  // continue with post
  bPostBtnClicked:= True;
  with dmLeads.qryContactFollowUp do
    if (State = dsEdit) or (State = dsInsert) then
      Post;

  with dmLeads.qryContactDetail do 
    if (State = dsEdit) or (State = dsInsert) then
      Post;

  bDatabaseHasBeenUpdated := True;
  bPostBtnClicked         := False;
  btnPost.Enabled         := False;
  btnCancel.Enabled       := False;
  grdFollowUp.Enabled     := True;
  btnNewContact.Enabled   := True;
//  RefreshData(dmLeads.qryContactDetail.FieldByName('ID').AsString, sContactType);
end;



procedure TfrmTPDataEntry.btnPreviewClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.Preview(true, nil);
end;



procedure TfrmTPDataEntry.btnPrintClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.print(True,nil,nil);
end;



(*******************************************************************************
Function: btnCancelClick
  Disables btnPost, then flushes all the tables and queries of new data, then
  refreshes the form.
Parameters:
  none
Returns:
  none
See Also:
*******************************************************************************)
procedure TfrmTPDataEntry.btnCancelClick(Sender: TObject);
begin
  inherited;

  with dmLeads.qryContactDetail do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM Leads_Contacts WHERE ID = ' + sID);      
    Open;
    if Eof then begin
      grdFollowUp.Enabled:= False;
      cbState.Text := 'CA';
    end
    else begin
      RefreshData(sID, sContactType);
      grdFollowUp.Enabled:= True;
    end;
  end;    // with
  with dmLeads.qryContactFollowUp do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM Leads_ContactFollowUP WHERE ContactID = ' + sID);
    Open;
  end;    // with
  btnPost.Enabled := False;
  btnNewContact.Enabled := True;
end;





(*******************************************************************************
Function: FormClose
  Checks to see if there is any unposted data.  If so, asks the user if they
  want to post the data now, then posts if necessary.  If any new data has been
  entered while the data entry form is open, the Main grid is then refreshed.
Parameters:
  none
Returns:
  none
See Also:
*******************************************************************************)
procedure TfrmTPDataEntry.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  AppLog.Msg := '  ENTER frmTPDataEntry.FormClose';
  inherited;

  if btnPost.Enabled = True then begin
    if messagedlg('You have data that has not been posted to the database.' +
                  #10 + #13 + 'Do you want to post this data now?',
                  mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      btnPostClick(self);
  end;

  dmLeads.qryContactDetail.Close;
  dmLeads.qryContactFollowUp.Close;
  dmLeads.qryExtraQry.Close;
  btnPost.Enabled := False;

  if bDatabaseHasBeenUpdated then begin
    if UpperCase(sContactType) = 'CONTRACTOR' then
      if frmLeadsDataEntry <> nil then begin
        AppLog.Msg := '  Setting frmDataEntry.bDatabaseHasBeenUpdated:= True';
        frmLeadsDataEntry.bDatabaseHasBeenUpdated:= True;
      end
    else begin
      Screen.Cursor:= crHourGlass;
      AppLog.Msg := '  Calling frmLeads.btnRefreshGridClick(self);';
//      frmLeads.btnRefreshGridClick(self);
      AppLog.Msg := '    frmLeads.btnRefreshGridClick Complete';
      Screen.Cursor:= crArrow;
    end;
  end;
  Action := caHide; //caFree;  ??? objects being freed before ShowForm completes???
  AppLog.Msg := '  EXIT frmTPDataEntry.FormClose';
end;



// restores a data entry cell to normal color if text is in a required field.
procedure TfrmTPDataEntry.SetValidationExitStyle(Sender: TObject);
begin
  inherited;
  SetEditAttributes;
end;



procedure TfrmTPDataEntry.btnPageSetupClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.PageSetup(nil);
end;


(*******************************************************************************
Function: grdFollowUpDBTableView1Editing
  Sets permissions so that only the 'New Record' row may be edited.  All other
  rows are read only.
Parameters:
  none
Returns:
  none
See Also:
*******************************************************************************)
procedure TfrmTPDataEntry.grdFollowUpDBTableView1Editing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := True;
  if grdFollowUpDBTableView1.Controller.SelectedRecordCount <> 0 then
    AAllow := False;
end;


// add new contact
procedure TfrmTPDataEntry.btnNewContactClick(Sender: TObject);
var
  sFieldName, sTableName: String;
begin
  inherited;
  btnNewContact.Enabled := False;

  // cancel any other edits/inserts before new insert
  with dmLeads.qryContactDetail do begin
  if (State = dsInsert) OR (State = dsEdit) then
    Cancel
  else if State = dsInactive then  // inactive from insert button on frmLeads
    Open;
  end;

  dmLeads.qryContactDetail.Insert;
//  dmLeads.qryContactDetail.FieldValues['Lead_Number'] := frmSalesForm.sJobID;
  sFieldName := 'Name';
  // populate contractor info
  if (UpperCase(sContactType) = 'CONTRACTOR') OR (UpperCase(sContactType) = 'JOB') then
    sTableName := 'Contractor'
  else if UpperCase(sContactType) = 'TRADE PARTNER' then begin
    sTableName := 'leads_tradePartners';
    cbCompanyName.Style.Color := clWhite;
//    cbCompanyName.Properties.DropDownListStyle := lsEditList;
  end
  else if UpperCase(sContactType) = 'NEW LEAD' then begin
    sTableName := 'leads_newJobLeads';
    sFieldName := 'customer_name';
//    cbCompanyName.Properties.ReadOnly := True;
  end;

  with dmLeads.qrySearch do begin
    sql.clear;
    sql.Add('Select * from ' + sTableName + ' where ' + sFieldName + ' = ''' + sCompanyName + '''');
    Open;

    // load default data 
//    edStreet_Number.DataBinding.Field.Value := FieldValues['street_number'];
//    edStreet_Name.DataBinding.Field.Value := FieldValues['street_name'];
//    edAddress2.DataBinding.Field.Value := FieldValues['address2'];
    if (UpperCase(sContactType) <> 'TRADE PARTNER') AND (UpperCase(sContactType) <> 'NEW LEAD') then begin
      cbCompanyName.DataBinding.Field.Value := sCompanyName;
      cbCompanyName.Properties.Items.Add(sCompanyName);
      if FieldValues['state'] <> '' then
        cbState.DataBinding.Field.Value := FieldValues['state']
      else
        cbState.DataBinding.Field.Value := 'CA';
      edZip.DataBinding.Field.Value := FieldValues['zip'];
    end;

    cbCity.DataBinding.Field.Value := FieldValues['city'];
    if UpperCase(sContactType) <> 'NEW LEAD' then
      cbAssignedSalesPerson.DataBinding.Field.Value := FieldValues['sales_person']
    else
      cbAssignedSalesPerson.DataBinding.Field.Value := FieldValues['Assigned_Sales_Person'];
    edTrade.Text         := sContactType;
    Close;
    sql.Clear;
  end;

  // get followup info
  with dmLeads.qryContactFollowUp do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM Leads_ContactFollowUP WHERE ContactID IS NULL');
    Open;
  end;
  // get marketing info
  with dmLeads.qryMarketingHistory do begin    // get marketing history
    Close;
    sql.clear;
    sql.Add('Select * from MarketingHistory where ID IS NULL');
    Open;
  end;
end;


// set the data entry attributes.
procedure TfrmTPDataEntry.SetEditAttributes;
begin
  // display required fields without values as required style
  if edContactName.Text = '' then
    edContactName.Style.StyleController := cxEditStyleControllerRequired
  else
    edContactName.Style.StyleController := cxEditStyleControllerNormal; 
       
  if edTitle.Text = '' then
    edTitle.Style.StyleController := cxEditStyleControllerRequired
  else
    edTitle.Style.StyleController := cxEditStyleControllerNormal;  

  // street number
  if (edAddress2.Text = '') AND (edStreet_Number.Text = '') then
    edStreet_Number.Style.StyleController := cxEditStyleControllerRequired
  else
    edStreet_Number.Style.StyleController := cxEditStyleControllerNormal;  
  // street name
  if (edAddress2.Text = '') AND (edStreet_Name.Text = '') then
    edStreet_Name.Style.StyleController := cxEditStyleControllerRequired
  else
    edStreet_Name.Style.StyleController := cxEditStyleControllerNormal;
  // address 2
  if (edAddress2.Text = '') AND (edStreet_Number.Text = '') AND (edStreet_Name.Text = '') then begin
//    edStreet_Number.Style.StyleController := cxEditStyleControllerRequired;
//    edStreet_Name.Style.StyleController   := cxEditStyleControllerRequired;
    edAddress2.Style.StyleController      := cxEditStyleControllerRequired;
  end
  else begin
//    edStreet_Number.Style.StyleController := cxEditStyleControllerNormal;
//    edStreet_Name.Style.StyleController   := cxEditStyleControllerNormal;
    edAddress2.Style.StyleController := cxEditStyleControllerNormal;
  end;
      
  if cbcity.Text = '' then
    cbcity.Style.StyleController := cxEditStyleControllerRequired
  else
    cbCity.Style.StyleController := cxEditStyleControllerNormal; 

  if cbState.Text = '' then
    cbState.Style.StyleController := cxEditStyleControllerRequired
  else
    cbState.Style.StyleController := cxEditStyleControllerNormal;  

  if edZip.Text = '' then
    edZip.Style.StyleController := cxEditStyleControllerRequired
  else
    edZip.Style.StyleController := cxEditStyleControllerNormal;

  if cbAssignedSalesPerson.Text = '' then 
    cbAssignedSalesPerson.Style.StyleController := cxEditStyleControllerRequired
  else
    cbAssignedSalesPerson.Style.StyleController := cxEditStyleControllerNormal;       

  edOfficePhone.style.StyleController := cxEditStyleControllerNormal;
  edPhoneExt.style.StyleController    := cxEditStyleControllerNormal;
  edCellPhone.style.StyleController   := cxEditStyleControllerNormal;
  edFax.style.StyleController         := cxEditStyleControllerNormal;
  edEmail.style.StyleController       := cxEditStyleControllerNormal;
  cbCompanyName.style.StyleController := cxEditStyleControllerNormal;
  edTrade.style.StyleController       := cxEditStyleControllerNormal;     
  cbxMailingOther.Enabled := True; 
  edAddressReturnDate.style.StyleController := cxEditStyleControllerNormal;
  edAddressFixDate.style.StyleController    := cxEditStyleControllerNormal;
  frmTPDataEntry.Refresh;
  
end;



procedure TfrmTPDataEntry.edContactNamePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
    with Sender as TcxCustomTextEdit do
    begin
      if Text <> '' then
        Style.StyleController:= cxEditStyleControllerNormal
      else
        Style.StyleController:= cxEditStyleControllerRequired;
    end;    // with
end;

procedure TfrmTPDataEntry.edOfficePhonePropertiesChange(Sender: TObject);
begin
  inherited;
  if (Sender as TcxDBMaskEdit).Text = '' then
    (Sender as TcxDBMaskEdit).Text := NULL;
end;

// on edit... set security attributes
procedure TfrmTPDataEntry.edCloseDateExit(Sender: TObject);
begin
  inherited;
  edCloseBy.Text := gasBinder.UserID;
end;

procedure TfrmTPDataEntry.edContactNameEditing(Sender: TObject;
  var CanEdit: Boolean);
var slReps: TStringList;
    I: Integer;
    sSalesRep, stoadd: String;
begin
  inherited;
  
  CanEdit:= False;  // default

  // if editing a trade partner set CanEdit to True
  if UpperCase(sContactType) <> 'TRADE PARTNER' then begin
    CanEdit:= True;
    exit;
  end;

  if dmLeads.qryContactDetail.State = dsInsert then begin
    CanEdit:= True;
    exit
  end;

  if bUserIsAdmin then begin
    CanEdit:= True;
    exit;
  end;
 
end;



procedure TfrmTPDataEntry.mitmAboutClick(Sender: TObject);
begin
  frmLeads.mitmAboutClick(Sender);  //has the 'inherited' at the top of this function
end;


(*******************************************************************************
Function: cbCompanyNameExit
  Checks to see if the text in cbCompanyName is in the contractor table.  If so,
  data is populated normally, if not, we check to see if there is a similar
  contractor.  If so, we present the user with a list of similar contractors to
  choose from.  The user may either choose a similar contractor, or continue
  creating the new contractor with the name entered.  If no similar names are
  found we continue creating the new contractor.
Parameters:
  none
Returns:
  none
See Also:
*******************************************************************************)
procedure TfrmTPDataEntry.cbCompanyNameExit(Sender: TObject);
begin
  {if (cbCompanyName.Text = '') or (tblLeads_TradePartners.State = dsInsert) then
    exit;
  cbCompanyNameClick(self);
  SimilarItems.Clear;
  if tblLeads_TradePartners.Active = False then begin  // User has entered a new contractor
    with dmLeads.qryExtraQry do
    begin
      SQL.Clear;
      SQL.Add('SELECT Name FROM Leads_TradePartners');
      Open;
      First;
      while not Eof do
      begin
        if SoundExCompare(FieldByName('Name').AsString, cbCompanyName.Text) = 0 then //we have a phoenetic match
          SimilarItems.Add(FieldByName('Name').AsString)
        else if strSimilar(FieldByName('Name').AsString, cbCompanyName.Text) > 70 then // >70% chance of match (fuzzy search)
          SimilarItems.Add(FieldByName('Name').AsString);
        Next;
        Application.ProcessMessages;
      end;    // while
      Close;
    end;    // with

    if SimilarItems.Count > 0 then begin  //we have some matches

      if frmSimilarItems = nil then
        Application.CreateForm(TfrmSimilarItems, frmSimilarItems);

      frmSimilarItems.LoadForm(SimilarItems, @CurrentContractor, 'Leads_TradePartners', 'Name');
      if frmSimilarItems.ShowModal = mrNo then begin
        with tblLeads_TradePartners do
        begin
          if Active = False then begin
            Open;
            Insert;
          end;
        end;    // with


      end
      else begin // modal resut is not mrNo, CurrentContractor will be set to user's contractor selection
        cbCompanyName.Text:= CurrentContractor;
        cbCompanyNameClick(self);
      end;
    end
    else begin  // if we have no matches, insert the new contractor
      with tblLeads_TradePartners do
      begin
        if Active = False then begin
          Open;
          Insert;
        end;
      end;    // with
    end;
  end;     }
end;






initialization

  SimilarItems:= TStringList.Create;
  

finalization

  FreeAndNil(SimilarItems);

end.
