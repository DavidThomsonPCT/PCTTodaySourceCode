unit ufrmAddContractor;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, ToolWin, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, dxSkinsCore, cxControls, cxContainer, cxEdit,
  cxTextEdit, StdCtrls, cxGraphics, cxMaskEdit, cxDropDownEdit, cxDBEdit,
  cxCalendar, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxLabel,
  cxLookAndFeels, cxLookAndFeelPainters, Data.DB, Data.Win.ADODB;

type
  TfrmAddContractor = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    pnlAddContractor: TJvCaptionPanel;
    lblContactFirstName: TLabel;
    Label1: TLabel;
    lblContactStreetNum: TLabel;
    edContactStreet_Number: TcxDBTextEdit;
    lblContactStreetName: TLabel;
    edContactStreet_Name: TcxDBTextEdit;
    lblSuitePOBox: TLabel;
    edContactAddress2: TcxDBTextEdit;
    lblContactCity: TLabel;
    cbContactCity: TcxDBComboBox;
    Label2: TLabel;
    lblContactState: TLabel;
    cbContactState: TcxDBComboBox;
    lblContactZip: TLabel;
    edContactZip: TcxDBTextEdit;
    lblLead_Provider: TcxLabel;
    edLead_Provider: TcxDBTextEdit;
    lblLeadType: TLabel;
    cbLeadType: TcxDBLookupComboBox;
    lblLead_Category: TcxLabel;
    cbLeadCategory: TcxDBLookupComboBox;
    lblLead_Source: TcxLabel;
    cbLeadSource: TcxDBComboBox;
    edCompanyName: TcxDBTextEdit;
    edOwner: TcxDBTextEdit;
    edMainPhone: TcxDBTextEdit;
    spSendSQLEmail: TADOStoredProc;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure EmailContractor;
    procedure cbLeadSourceEnter(Sender: TObject);
    procedure cbLeadCategoryEnter(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sSelectedDashboardUser, sCompanyName, sLeadType : String;
    procedure SendSQLEmail(lstRecipients: String; slBody, slAttachments: TStringList;
      sSubject: String);
  end;

var
  frmAddContractor: TfrmAddContractor;

implementation

uses udmPctToday, ufrmJobNumRequest, uGasBinder, udmGasBinder;

{$R *.dfm}

procedure TfrmAddContractor.FormCreate(Sender: TObject);
begin
  FormRev := '0.0c';
  inherited;

end;

procedure TfrmAddContractor.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  with dmPctToday.qryContractor do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Contractor WHERE ID = 0');
    Open;
  end;

  //populate JobLocation list
  with dmPctToday.qryDataEntry do begin
    // populate cities list
    SQL.Clear;
    SQL.Add('SELECT DISTINCT City FROM Cities');
    Open;
    while not Eof do begin
        cbContactCity.Properties.Items.Add(Trim(FieldByName('City').AsString));
      Next;
    end;    // while
    Close;
    end;

  //populate Lead Information Fields
  with dmPctToday do begin
      qryLeadTypes.sql.Clear;
      qryLeadTypes.sql.Add('SELECT * from lead_types');
      qryLeadTypes.Open;
      qryLeadCategories.sql.Clear;
      qryLeadCategories.sql.Add('SELECT * from lead_Categories');
      qryLeadCategories.Open;
      qryLeadSources.sql.Clear;
      qryLeadSources.sql.Add('SELECT * from lead_Sources');
      qryLeadSources.Open;
    end;

end;

procedure TfrmAddContractor.SendSQLEmail(lstRecipients: String; slBody,
  slAttachments: TStringList; sSubject: String);
begin
  spSendSQLEmail.Parameters.ParamByName('@USER').Value := gasBinder.UserID;
  spSendSQLEmail.Parameters.ParamByName('@SUBJECT').Value := sSubject;
  spSendSQLEmail.Parameters.ParamByName('@RECIPIENTS').Value := lstRecipients;
  spSendSQLEmail.Parameters.ParamByName('@HTMLBODY').Value := slBody.Text;
  spSendSQLEmail.Parameters.ParamByName('@ATTACHMENT').Value := slAttachments.Text;
  spSendSQLEmail.ExecProc;
end;

procedure TfrmAddContractor.btnPostClick(Sender: TObject);
var sLeadType, sLeadCategory : String;
begin
  inherited;
  Toolbar1.SetFocus;

   // required fields
   if (edCompanyName.Text = '') OR  (edOwner.Text = '') OR (edMainPhone.Text = '') OR (edContactStreet_Number.Text = '') OR (edContactStreet_Name.Text = '') OR
   (cbContactCity.Text = '')  OR  (cbContactState.Text = '')  OR  (edContactZip.Text = '') OR (edLead_Provider.Text = '') OR (cbLeadType.Text = '') OR (cbLeadCategory.Text = '') OR (cbLeadSource.Text = '') then begin
      Toolbar1.SetFocus;
      MessageDlg('Please fill in all fields.', mtError, [mbOK],0);
      exit;
      end;

    with dmPctToday.qryContractor do begin
      Edit;
      FieldValues['Sales_Person'] := sSelectedDashboardUser;
      FieldValues['AcctStatus']   := 'Prospect';
      FieldValues['StatusDetail'] := '2';
      FieldValues['Customer_Type']:= 'Contractor';
      FieldValues['LoggedInBy']   := gasBinder.UserID;
      FieldValues['LogInDate']    := Now;
//      FieldValues['Lead_Type']    := cbLeadType.Text;
//      FieldValues['Lead_Category']:= cbLeadCategory.Text;
      Post;
      end;

    sCompanyName := edCompanyName.Text;

//    EmailContractor;

    MessageDlg('New Contractor: '''+ sCompanyName + ''' has been added to pctToday. ' +#13+#10
                + 'An email has been sent to Sales Support Staff for further processing.',
                mtInformation, [mbOK],0);
    self.Close;
end;

procedure TfrmAddContractor.cbLeadCategoryEnter(Sender: TObject);
begin
  inherited;
  // if lead type is not defined, notify user and abort
  if cbLeadType.Text = '' then begin
    MessageDlg('You must select a lead type before'+#13+#10+
               '      defining the lead category.', mtError, [mbOK], 0);
    cbLeadType.SetFocus;
    Abort;
  end
  // otherwise, populate lead_categories dropdown list
  else begin
    //find Lead Type ID
    with dmPctToday.qrySearchMPCS do begin
    Close;
    sql.Clear;
    sql.Add('SELECT TypeID FROM Lead_Types WHERE Name = '''+cbLeadType.Text+''' ');
    Open;
    sLeadType := FieldValues['TypeID'];
    end;

    // clear out existing values
    cbLeadCategory.Properties.Items.Clear;
    cbLeadSource.Properties.Items.Clear;
    with dmPctToday.qryLeadCategories do begin
      sql.Clear;
      sql.Add('Select * from lead_categories where typeID = '''+sLeadType+''' ');
      Open;
    end;
  end;
end;

procedure TfrmAddContractor.cbLeadSourceEnter(Sender: TObject);
var sSql, sLeadCategory : String;
begin
  inherited;
  // if category is not defined, notify user and abort
  if cbLeadCategory.Text = '' then begin
    MessageDlg('You must select a lead category before'+#13+#10+
               '      defining the lead source.', mtError, [mbOK], 0);
    cbLeadCategory.SetFocus;
    Abort;
  end

  // otherwise, populate the lead_source dropdown list
  else begin

  //find Lead Category ID
  with dmPctToday.qrySearchMPCS do begin
    Close;
    sql.Clear;
    sql.Add('SELECT CatID FROM Lead_Categories WHERE Name = '''+cbLeadCategory.Text+''' AND TypeID = '''+sLeadType+''' ');
    Open;
    sLeadCategory := FieldValues['CatID'];
    end;

    with cbLeadSource.Properties.Items do begin
      Clear;

    // contractor sources
    if (cbLeadCategory.Text = 'Contractor') OR
       (cbLeadCategory.Text = 'Designer')   OR
       (cbLeadCategory.Text = 'Developer')  OR
       (cbLeadCategory.Text = 'Name Change') then
    begin
      cbLeadSource.Properties.Items := frmJobNumRequest.cbContractorLookup.Properties.Items;
      cbLeadSource.Properties.DropDownListStyle := lsEditFixedList;
      cbLeadSource.Invalidate;
    end

    // trade partner sources
    else if cbLeadCategory.Text = 'Trade Partner' then begin
      with dmPctToday.qrySearchMPCS do begin
        Close;
        SQL.Clear;
        SQL.Add('SELECT DISTINCT Name FROM Leads_Contacts WHERE Contact_Type ' +
                '= ''Trade Partner'' AND CloseDate IS NULL');
        Open;
        while not Eof do begin
          cbLeadSource.Properties.Items.Add(FieldByName('Name').AsString);
          Next;
        end;    // while
        Close;
      end;    // with
      cbLeadSource.Properties.DropDownListStyle := lsEditFixedList;
    end

    // job
    else if cbLeadCategory.Text = 'Job Owner' then begin
      with dmPctToday.qrySearchMPCS do begin
        Close;
        SQL.Clear;
        Sql.Add('Select Jobnum, part from pcjobdata where NOT Finalized_Sales Is Null');
        Open;
        while not Eof do begin
          if FieldByName('Part').AsString <> '' then
            cbLeadSource.Properties.Items.Add(FieldByName('Jobnum').AsString + '-' + FieldByName('Part').AsString)
          else
            cbLeadSource.Properties.Items.Add(FieldByName('Jobnum').AsString);
          Next;
        end;    // while
        Close;
      end;
      cbLeadSource.Properties.Items.Add('Unknown');
    end

    // friend/family
    else if cbLeadcategory.Text = 'Friend/Family' then begin
      with cbLeadSource.Properties.Items do begin
        Add('Type Source Here');
      end;
    end

    // other  (multiple categories...)
    else if cbLeadcategory.Text = 'Other' then begin
      cbLeadSource.Properties.Items.Add('Type Source Here');
    end

    // Past Projects
    else if cbLeadcategory.Text = 'Past Project' then begin
      cbLeadSource.Properties.Items.Add('Type Source Here');
    end

    // Drive by Job Site & Permit Leads (both use city list)
    else if (cbLeadCategory.Text = 'Drive by Job Site')
         or (cbLeadCategory.Text = 'Permit Leads') then begin
      with dmPctToday.qrySearchMPCS do begin
        Close;
        SQL.Clear;
        Sql.Add('Select City from Cities');
        Open;
        while not Eof do begin
          cbLeadSource.Properties.Items.Add(FieldByName('City').AsString);
          Next;
        end;    // while
        cbLeadSource.Properties.Items.Add('Unknown');
        Close;
      end;
      cbLeadSource.Properties.DropDownListStyle:= lsEditFixedList;
    end

  // otherwise show items in lead_sources table.
    else begin
      cbLeadSource.Properties.Items.Clear;
      with dmPctToday.qryLeadSources do begin
          sql.Clear;
          sSql := 'Select * from lead_sources where catID = '''+sLeadCategory+''' ';
          sql.Add(sSql);
          Open;
          while not Eof do begin
            cbLeadSource.Properties.Items.Add(FieldByName('Name').AsString);
            Next;
        end;
        end;
      end;
    end;
  end;
end;

procedure TfrmAddContractor.EmailContractor;
var
  sRecipients: String;
  slBody, slAttachments:TStringList;
  sSubject, sSql1 : String;
begin

  Screen.Cursor := crSQLWait;

  sRecipients  := '';
  slBody        := TSTringList.Create;
  slAttachments := TSTringList.Create;
  sSubject      := 'New Contractor Request: ' + sCompanyName  ;

  // Find email address of Sales Team
  with dmGasBinder.qrySearch1 do
  begin
    sql.Clear;
    sql.Add('Select * from Users where (NotifyNewContractor = ''1'') ');
    Open;
    while not EOF do
    begin
//      if RecordCount > 0 then begin
      sRecipients := sRecipients + dmgasBinder.qrySearch1.FieldByName('email').AsString+';';
      Next;
      end;
//    else begin
//      FreeAndNil(slRecipients);
//      FreeAndNil(slBody);
//      FreeAndNil(slAttachments);
//      exit;  // no email address for recepient
//      end
  end;

  // body
  with slBody do
  begin
    Add('New Contractor Request:'+'<br>');
    Add('<br>');
    Add(' Company Name: ' + sCompanyName+'<br>');
    Add('<br>');
    Add('=========================================================================================================='+'<br>');
    Add('<br>');
    Add('A New Contractor has been added to pctToday. Please complete data entry from the Customer Grid. '+'<br>');
    Add('<br>');
    Add('Thank you. '+'<br>');
    Add('<br>');
    Add('=========================================================================================================='+'<br>');
  end;  // with Body

  //attachments  NONE

//  SendgbEmail(slRecipients, slBody, slAttachments, sSubject);  // send email
  SendSQLEmail(sRecipients, slBody, slAttachments, sSubject);  // send email

  screen.cursor := crArrow;

  FreeAndNil(slBody);
  FreeAndNil(slAttachments);
end;


procedure TfrmAddContractor.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmPctToday.qryContractor.Close;
end;

end.

