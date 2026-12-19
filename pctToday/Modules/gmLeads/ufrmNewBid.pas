unit ufrmNewBid;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, ComCtrls, ToolWin, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, JvExControls, JvGradient, cxControls,
  cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDBEdit, udmLeads, cxGraphics,
  cxDropDownEdit, cxCalendar, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  cxLabel, dxSkinsCore, cxLookAndFeels, cxLookAndFeelPainters, cxClasses,
  Vcl.AppEvnts;

type
  TfrmNewBid = class(TPCTSecureForm)
    tlbrBtns: TToolBar;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    pnlBackground: TPanel;
    edJobNum: TcxDBMaskEdit;
    lblJobNum: TcxLabel;
    lblPart: TcxLabel;
    edPart: TcxDBTextEdit;
    cbContractor: TcxDBLookupComboBox;
    lblContractor: TcxLabel;
    lblJob_Name: TcxLabel;
    edJob_Name: TcxDBTextEdit;
    cbbidtype: TcxDBComboBox;
    lblProjectType: TcxLabel;
    lblStreetAddress: TcxLabel;
    edStreetNum: TcxDBTextEdit;
    lblJobLocation: TcxLabel;
    lblLead_Provider: TcxLabel;
    edLead_Provider: TcxDBTextEdit;
    cbLead_Category: TcxDBComboBox;
    lblLead_Category: TcxLabel;
    lblLead_Source: TcxLabel;
    cbLead_Source: TcxDBComboBox;
    lblNumberOfUnits: TcxLabel;
    edNumberOfUnits: TcxDBMaskEdit;
    lblSalesInitial: TcxLabel;
    lblSiteReady: TcxLabel;
    edSiteReadyDate: TcxDBDateEdit;
    edFollowUpDate: TcxDBDateEdit;
    lblFollowUpDate: TcxLabel;
    lblLogInDate: TcxLabel;
    edLogInDate: TcxDBDateEdit;
    styNormal: TcxEditStyleController;
    styRequired: TcxEditStyleController;
    cbJob_Location: TcxDBLookupComboBox;
    cbSales_Initial: TcxDBComboBox;
    popJobNum: TPopupMenu;
    lblStreetName: TcxLabel;
    edStreetName: TcxDBTextEdit;
    cbLead_Type: TcxDBComboBox;
    cxLabel1: TcxLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure TextBoxExit(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure SalesRepClick(Sender: TObject);
    procedure ManuallyEnterJobClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure mitmAboutClick(Sender: TObject);
  private
    { Private declarations }
    iJobNum,
    iJobID: Integer;
    bPostSuccessfull: Boolean;
    sSalesInitials,
    sPart, sLeadNum: String;
    procedure MoveJobInfo;
    procedure AddSalesRep(sSalesRep: String);
    procedure LoadRecordInfo;
    procedure CreateFollowUpEntry(const LoginDate, FollowUp: TDateTime;
          const sUserID, sContact, sComments: String);
    procedure CreateSiteReadyEntry(SiteReadyDate: TDateTime);
  public
    { Public declarations }
    property JobNum: Integer read iJobNum write iJobNum;
    property Part: String read sPart write sPart;
  end;

var
  frmNewBid: TfrmNewBid;

implementation

uses
  ufrmSelectJobNum, uGASBinder, ufrmNJLDataEntry;

{$R *.dfm}

procedure TfrmNewBid.FormCreate(Sender: TObject);
var
  I: Integer;
  sSalesInits,
  sSalesName: String;
  TempMenuItem: TMenuItem;
begin
  FormRev:= '1.1a';
  inherited;
  sSalesInits:= dmLeads.qryNewJobLeads.FieldByName('Assigned_Sales_Person').AsString;
  with dmLeads.qryExtraQry2 do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT DISTINCT SalesRep FROM SalesReps WHERE Active = ''True''');
    Open;
    while not Eof do begin
      // add name to right click menu
      AddSalesRep(FieldByName('SalesRep').AsString);
      Next;
    end;
    Close;
    SQL.Clear;
    SQL.Add('SELECT Name FROM SalesReps WHERE SalesRep = ''' + sSalesInits + '''');
    Open;
    if not Eof then
      sSalesName:= FieldByName('Name').AsString;
    Close;
  end;

  //add menu item for manually entering job/part
  TempMenuItem:= TMenuItem.Create(popJobNum);
  TempMenuItem.Caption:= 'Manually Enter Job # or Part';
  TempMenuItem.OnClick:= ManuallyEnterJobClick;
  popJobNum.Items.Add(TempMenuItem);

  with popJobNum do begin
    for I := 0 to Items.Count - 1 do begin
      if Items[I].Caption = sSalesName then begin
        Items[I].Click;
        break;
      end;
    end;
  end;
  bPostSuccessfull:= False;
end;

procedure TfrmNewBid.FormShow(Sender: TObject);
var
  I: Integer;
begin
  inherited;
  for I := 0 to ComponentCount - 1 do
    if Components[I] is TcxCustomTextEdit then
      TcxCustomTextEdit(Components[I]).OnExit(Components[I]);

  frmNewBid.edLead_Provider.Text := frmNJLDataEntry.edLead_Provider.Text;
  frmNewBid.cbLead_Type.Text := frmNJLDataEntry.cbLead_Type.Text;
  frmNewBid.cbLead_Category.Text := frmNJLDataEntry.cbLead_Category.Text;
  frmNewBid.cbLead_Source.Text := frmNJLDataEntry.cbLead_Source.Text;
end;


procedure TfrmNewBid.TextBoxExit(Sender: TObject);
begin
  inherited;
  with TcxCustomTextEdit(Sender) do begin
    if Name = edPart.Name then
      exit;

    if Text = '' then
      Style.StyleController := styRequired
    else
      Style.StyleController := styNormal;
  end;
end;

procedure TfrmNewBid.AddSalesRep(sSalesRep: String);
var
  mnuItem: TMenuItem;
  sName: String;
  iLastJobNum: Integer;
begin
  //add sales rep to jobnum popup menu & cbSales_Initial.
  cbSales_Initial.Properties.Items.Add(sSalesRep);

  with dmLeads.qryExtraQry do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT Name, LastJob FROM SalesReps WHERE SalesRep = ''' + sSalesRep + '''');
    Open;
    sName:= FieldByName('Name').AsString;
    iLastJobNum:= FieldByName('LastJob').AsInteger;
    Close;
  end;

  if iLastJobNum = -1 then  //don't add these to the pop up menu
    exit;

  mnuItem:= TMenuItem.Create(popJobNum);
  mnuItem.Caption:= sName;
  mnuItem.OnClick:= SalesRepClick;
  popJobNum.Items.Add(mnuItem);
end;

procedure TfrmNewBid.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmLeads.qryNewJobLeads.Cancel;  // cancel the job insert.
  Close;
end;

procedure TfrmNewBid.btnPostClick(Sender: TObject);
var
  I: Integer;
  sJobnum: String;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  bPostSuccessfull:= False;
  tlbrBtns.SetFocus;  //exit focused text box.
  if (edJobNum.Text = '0') or (edJobNum.Text = '1') then begin
    MessageDlg('Please select a valid job number', mtError, [mbOK], 0);
    exit;
  end;

  for I := 0 to ComponentCount - 1 do
    if Components[I] is TcxCustomTextEdit then
      if TcxCustomTextEdit(Components[I]).Style.StyleController = styRequired then begin
        MessageDlg('Please complete all required fields before posting.', mtError, [mbOK], 0);
        exit;
      end;

  with dmLeads.qryPCJobData do begin
    Post;
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM PCJobData WHERE JobNum = ' + IntToStr(iJobNum) +
            ' AND Part = ''' + sPart + '''');
    Open;
    iJobID:= FieldByName('ID').AsInteger;
    Edit;
    FieldByName('Sales_Class').AsString:= 'Cont';
    Post;
  end;
  with dmLeads.qryCustomTeamLog do begin
    FieldByName('JobNum').AsInteger:= iJobID;
    Post;
  end;

  //update job counter...
  with dmLeads.qryExtraQry2 do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT LastJob FROM SalesReps WHERE SalesRep = ''' +
            cbSales_Initial.Text + '''');
    Open;
    if FieldByName('LastJob').AsInteger + 1 = iJobNum then begin
      Edit;
      FieldByName('LastJob').AsInteger:= iJobNum;
      Post;
    end;
  end;

  //update the job lead table.
  with dmLeads.qryNewJobLeads do begin
    Edit;
    // provide job assigned information
    sJobnum := edJobnum.Text;
    if edPart.Text <> '' then
      sJobnum := sJobnum + '-' + sPart;
    FieldByName('Job_Number_Assigned').AsString := sJobnum;
    FieldByName('Job_Number_Assigned_Date').AsDateTime:= Now;
    FieldByName('JobID').AsInteger:= iJobID;

    // close the lead
    FieldByName('lead_closed_date').AsDateTime  := Now;
    FieldByName('lead_closed_reason').AsInteger := 2; // "job # assigned" value
    FieldByName('lead_closed_by').AsString      := gasbinder.UserID;

    Post;
  end;

  MoveJobInfo;
  bPostSuccessfull:= True;
  Self.Hide;
  MessageDlg('New bid created successfully.', mtInformation, [mbOK], 0);
  Self.Close;
  Screen.Cursor := crArrow;
end;


procedure TfrmNewBid.CreateFollowUpEntry(const LoginDate, FollowUp: TDateTime;
  const sUserID, sContact, sComments: String);
var
  sJobID: String;
begin
  sJobID:= IntToStr(iJobNum);
  if sPart <> '' then
    sJobID:= sJobID + '-' + sPart;

  with dmLeads.qryExtraQry2 do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT TOP(1) * FROM ChangeLog');
    Open;
    Insert;
    FieldByName('FieldA').AsString       := 'FollowUp';
    FieldByName('JobID').AsString        := sJobID;
    FieldByName('DateLogged').AsDateTime := LoginDate;
    FieldByName('UserLogged').AsString   := sUserID;
    FieldByName('Contact').AsString      := sContact;
    FieldByName('Why').AsString          := sComments;
    FieldByName('ChangeTo').AsDateTime   := FollowUp;
    Post;
  end;
end;

procedure TfrmNewBid.CreateSiteReadyEntry(SiteReadyDate: TDateTime);
var
  sJobID: String;
begin
  sJobID:= IntToStr(iJobNum);
  if sPart <> '' then
    sJobID:= sJobID + '-' + sPart;

  with dmLeads.qryExtraQry2 do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT TOP(1) * FROM ChangeLog_Ready');
    Open;
    Insert;
//    FieldByName('FieldA').AsString:= 'Ready';
    FieldByName('JobID').AsString:= sJobID;
    FieldByName('LogInDate').AsDateTime:= Now;
    FieldByName('LoggedInBy').AsString:= GASBinder.UserID;
    FieldByName('Comment').AsString:= 'Initial Entry';
    FieldByName('NewReadyDate').AsDateTime:= SiteReadyDate;
    Post;
  end;
end;

procedure TfrmNewBid.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  frmNJLDataEntry.btnPost.Enabled := False; // auto-post new data
  if bPostSuccessfull then
    frmNJLDataEntry.btnMigrateToBid.Enabled := False;
end;


// insert new job and load data
procedure TfrmNewBid.LoadRecordInfo;
var
  I: Integer;
begin
  with dmLeads do begin
    with qryPCJobData do begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT * FROM PCJobData WHERE ID IS NULL');
      Open;
      Insert;
      if qryNewJobLeads.FieldByName('Contractor').AsString <> '' then
        FieldByName('Contractor').AsString:= qryNewJobLeads.FieldByName('Contractor').AsString;
      if qryNewJobLeads.FieldByName('Job_Name').AsString <> '' then
        FieldByName('Job_Name').AsString:= qryNewJobLeads.FieldByName('Job_Name').AsString;
      if qryNewJobLeads.FieldByName('City').AsString <> '' then
        FieldByName('Job_Location').AsString := qryNewJobLeads.FieldByName('City').AsString;

      FieldByName('Sales_Initial').AsString  := sSalesInitials;
      FieldByName('JobNum').AsInteger        := iJobNum;
      FieldByName('Part').AsString           := sPart;
    end;

    with qryCustomTeamLog do begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT * FROM CustomTeamLog WHERE ID IS NULL');
      Open;
      Insert;

      if NOT VarIsNull(qryNewJobLeads.FieldValues['Street_Num'])  then
        FieldByName('Street_Num').AsString := qryNewJobLeads.FieldValues['Street_Num'];
      if NOT VarIsNull(qryNewJobLeads.FieldValues['Street_Name'])  then
        FieldByName('Street_Name').AsString := qryNewJobLeads.FieldValues['Street_Name'];
      if NOT VarIsNull(qryNewJobLeads.FieldByName('Project_Type').AsString) then
        FieldByName('bidtype').AsString:= qryNewJobLeads.FieldByName('Project_Type').AsString;
      if NOT VarIsNull(qryNewJobLeads.FieldByName('Lead_Provider').AsString) then
        FieldByName('Lead_Provider').AsString:= qryNewJobLeads.FieldByName('Lead_Provider').AsString;
      if NOT VarIsNull(qryNewJobLeads.FieldByName('Lead_Category').AsString) then
        FieldByName('Lead_Category').AsString:= qryNewJobLeads.FieldByName('Lead_Category').AsString;
      if NOT VarIsNull(qryNewJobLeads.FieldByName('Lead_Source').AsString) then
        FieldByName('Lead_Source').AsString:= qryNewJobLeads.FieldByName('Lead_Source').AsString;
      FieldByName('loggedin').AsDateTime:= Now;
      if NOT VarIsNull(qryNewJobLeads.FieldByName('Lead_Type').AsString) then
        FieldByName('Lead_Type').AsString:= qryNewJobLeads.FieldByName('Lead_Type').AsString;
      FieldByName('loggedin').AsDateTime:= Now;

    end;

    with qryNewJobLeads do begin
      Edit;
      FieldValues['Lead_Closed_Date']   := Now;
      FieldValues['Lead_Closed_Reason'] := 2;
      FieldValues['Lead_Closed_By']     := gasBinder.UserID;
//      Post;
    end;
  end;
  // set required fields
  for I := 0 to ComponentCount - 1 do
    if Components[I] is TcxCustomTextEdit then
      TcxCustomTextEdit(Components[I]).OnExit(Components[I]);
end;

procedure TfrmNewBid.ManuallyEnterJobClick(Sender: TObject);
var
  iTempJobNum: Integer;
  sTempPart: String;
begin
  //show manual job form.
  iTempJobNum:= iJobNum;
  sTempPart:= sPart;

  try
    if frmSelectJobNum = nil then
      Application.CreateForm(TfrmSelectJobNum, frmSelectJobNum);
    frmSelectJobNum.ShowModal;
  finally
    FreeAndNil(frmSelectJobNum);
    Application.ProcessMessages;
  end;

  if (iTempJobNum <> iJobNum) or (sTempPart <> sPart) then
    LoadRecordInfo;
end;

procedure TfrmNewBid.mitmAboutClick(Sender: TObject);
begin
  frmNJLDataEntry.mitmAboutClick(Sender);
end;

procedure TfrmNewBid.MoveJobInfo;
var
  I: Integer;
  iRecNo: Integer;
  NextFollowUp,
  EntryDate: TDateTime;
  sSQL : String;
begin
  // move all associated info w/ job lead to bid stage
  //contacts
  //follow up
  NextFollowUp:= 0;
  EntryDate:= 0;
  with dmLeads do begin
    //move follow up info
//    with qryExtraQry2 do begin
//      Close;
//      SQL.Clear;
//      SQL.Add('SELECT TOP(1) * FROM ChangeLog');
//      Open;
//    end;
    with qryJobLeadsFollowUp do begin
      First;
      //if eof, create 'initial entry' record.
      if eof then begin
        NextFollowUp := qryCustomTeamLog.FieldByName('nextfollowupdate').AsDateTime;
        CreateFollowUpEntry(Now,              //Login Date
                            NextFollowUp,     //Follow Up Date
                            GASBinder.UserID, //Login By
                            '',               //contact
                            'Initial Entry'); //comments
      end
      else begin
        while not eof do begin
          CreateFollowUpEntry(FieldByName('Login_Date').AsDateTime,     //Login Date
                              FieldByName('FollowUp_Date').AsDateTime,  //Follow Up Date
                              FieldByName('User_Name').AsString,        //Login By
                              FieldByName('Contact').AsString,          //contact
                              FieldByName('Comments').AsString);        //comments
          //get most recent follow up
          if FieldByName('Login_Date').AsDateTime > EntryDate then begin
            NextFollowUp := FieldByName('FollowUp_Date').AsDateTime;
            EntryDate    := FieldByName('Login_Date').AsDateTime;
          end;
          Next;
        end;
      end;
    end;

    //set follow up date in customteamlog table
    //if nextfollowup <> 0...
    if NextFollowUp <> 0 then begin
      with qryCustomTeamLog do begin
        edit;
        FieldByName('nextfollowupdate').AsDateTime := NextFollowUp;
        Post;
      end;
    end;
    //create site ready date entry in changelog table
    CreateSiteReadyEntry(edSiteReadyDate.Date);

    //update existing new job lead contacts to link with new bid
    sLeadNum := frmNJLDataEntry.edLead_Number.Text;

//    with qryContacts2 do begin
//      Close;
//      sql.Clear;
//      sql.Add(' UPDATE Leads_Contacts SET contact_type=''Job'', Job_Number = ''' + IntToStr(iJobID) + '''');
//      sql.Add(' WHERE Leads_Contacts.Lead_Number = ''' + sLeadNum + '''');
//      Open;
//    end;

      sSql :=        ' UPDATE Leads_Contacts SET contact_type=''Job'', Job_Number = ''' + IntToStr(iJobID) + ''', Company_Name = ''' + cbContractor.Text + '''';
      sSql := sSql + ' WHERE Leads_Contacts.Lead_Number = ''' + sLeadNum + '''';
      dmLeads.adoCommand.CommandText := sSql;
      dmLeads.adoCommand.Execute;


//    //move contact info
//    with qryExtraQry2 do begin
//      Close;
//      SQL.Clear;
//      SQL.Add('SELECT TOP(1) * FROM Leads_Contacts');
//      Open;
//    end;
//    with qryContacts do begin //already open on calling form.
//      First;
//      iRecNo:= RecNo;
//      while not Eof do begin
//        if FieldByName('Contact_Type').AsString = 'New Lead' then begin
//          qryExtraQry2.Insert;
//          for I := 0 to FieldCount - 1 do
//            if Fields[I].CanModify then
//              qryExtraQry2.Fields[I].Value:= FieldByName(qryExtraQry2.Fields[I].FieldName).Value;
//          qryExtraQry2.FieldByName('Contact_Type').AsString:= 'Job';
//          qryExtraQry2.FieldByName('Lead_Number').AsInteger:= iJobID;
//          qryExtraQry2.Post;
//        end;
//        Next;
//      end;
//      RecNo:= iRecNo;
//    end;

  end;
end;

procedure TfrmNewBid.SalesRepClick(Sender: TObject);
var
  sSalesRep,
  sSalesInits: String;
  iJobNumTemp: Integer;
begin
  //set job num and sales rep variables.
  sSalesRep := TMenuItem(Sender).Caption;
  //strip off the '&' in the caption
  sSalesRep:= StringReplace(sSalesRep, '&', '', [rfReplaceAll]);
  iJobNumTemp:= -1;
  sPart:= '';
  with dmLeads.qryExtraQry do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM SalesReps WHERE Name = ''' + sSalesRep + '''');
    Open;
    if not Eof then begin
      iJobNumTemp:= FieldByName('LastJob').AsInteger + 1;
      sSalesInits:= FieldByName('SalesRep').AsString;
    end;
    Close;
    //make sure jobnum doesn't already exist
    if iJobNumTemp <> -1 then begin
      SQL.Clear;
      SQL.Add('SELECT JobNum FROM PCJobData WHERE JobNum = ' + IntToStr(iJobNumTemp));
      Open;
      if not Eof then
        iJobNumTemp := -1;
      Close;
    end;
  end;
  if iJobNumTemp <> -1 then begin
    iJobNum:= iJobNumTemp;
    sSalesInitials:= sSalesInits;
  end else begin
    iJobNum:= 0;
    sSalesInitials:= '';
  end;
  LoadRecordInfo;
end;

end.
