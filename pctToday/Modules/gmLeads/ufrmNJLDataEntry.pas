//Title: New Job Leads Data Entry
unit ufrmNJLDataEntry;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, JvComponent, JvComputerInfoEx, ADODB, ImgList, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, cxMemo, cxDBEdit, StdCtrls, Mask,
  DBCtrls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  ComCtrls, ToolWin, StrUtils, DateUtils, cxCalendar, cxStyles, ExtCtrls,
  uPCTSecureForm, cxGraphics, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxDBData, cxCheckBox, dxSkinsCore, dxSkinscxPCPainter,
  pctuserClass, cxHyperLinkEdit, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, dxScrollbarAnnotations;

type
  TfrmNJLDataEntry = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    ToolButton3: TToolButton;
    btnCancel: TToolButton;
    gbJobData: TGroupBox;
    gbGeneralComments: TGroupBox;
    memoComments: TcxDBMemo;
    gbContacts: TGroupBox;
    gbFollowup: TGroupBox;
    grdFollowUp: TcxGrid;
    grdFollowUpDBTableView1: TcxGridDBTableView;
    grdFollowUpLevel1: TcxGridLevel;
    lblLead_Number: TLabel;
    lblLogin_Date: TLabel;
    lblLogged_In_By: TLabel;
    lblCustomer_Name: TLabel;
    lblContractor: TLabel;
    lblCity: TLabel;
    lblAssigned_Sales_Person: TLabel;
    lblProject_Type: TLabel;
    lblLead_Category: TLabel;
    lblLead_Source: TLabel;
    lblJob_Number_Assigned_Date: TLabel;
    lblLead_Closed_Date: TLabel;
    lblLead_Closed_Reason: TLabel;
    cbJob_Number_Assigned_Date: TcxDBDateEdit;
    cbLead_Closed_Date: TcxDBDateEdit;
    cbLogin_Date: TcxDBDateEdit;
    cbAssignedSalesPerson: TcxDBComboBox;
    cbLead_Category: TcxDBComboBox;
    cbLead_Source: TcxDBComboBox;
    cbProject_Type: TcxDBComboBox;
    edLead_Number: TcxDBMaskEdit;
    edLogged_In_By: TcxDBTextEdit;
    edCustomer_Name: TcxDBTextEdit;
    cxEditStyleControllerNormal: TcxEditStyleController;
    ToolButton2: TToolButton;
    btnNewRecord: TToolButton;
    grdFollowUpDBTableView1Login_Date: TcxGridDBColumn;
    grdFollowUpDBTableView1User_Name: TcxGridDBColumn;
    grdFollowUpDBTableView1Contact: TcxGridDBColumn;
    grdFollowUpDBTableView1Comments: TcxGridDBColumn;
    grdFollowUpDBTableView1FollowUp_Date: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    styContractor: TcxStyle;
    styNewLead: TcxStyle;
    pnlColorDescriptions: TPanel;
    Shape1: TShape;
    Shape2: TShape;
    lblContractorColor: TLabel;
    lblNewLeadColor: TLabel;
    cxEditStyleControllerRequired: TcxEditStyleController;
    lblLead_Provider: TLabel;
    edLead_Provider: TcxDBTextEdit;
    btnMigrateToBid: TToolButton;
    lblLead_Type: TLabel;
    cbLead_Type: TcxDBComboBox;
    lblJobNum: TLabel;
    edJobnum: TcxDBTextEdit;
    lblJobName: TLabel;
    edJobName: TcxDBTextEdit;
    lblStreet_Name: TLabel;
    btnContractorFollowup: TToolButton;
    btnBidFollowup: TToolButton;
    styOddRow: TcxStyle;
    lblClosedBy: TLabel;
    edClosedBy: TcxDBTextEdit;
    cbLead_Closed_Reason: TcxDBLookupComboBox;
    grdFollowUpDBTableView1Priority: TcxGridDBColumn;
    grdContacts: TcxGrid;
    tvContacts: TcxGridDBTableView;
    tvContactsID: TcxGridDBColumn;
    tvContactsFirst_Name: TcxGridDBColumn;
    tvContactsLast_Name: TcxGridDBColumn;
    tvContactsTitle: TcxGridDBColumn;
    tvContactsPhone: TcxGridDBColumn;
    tvContactsCell: TcxGridDBColumn;
    tvContactsFax: TcxGridDBColumn;
    tvContactsEmail: TcxGridDBColumn;
    tvContactsLinkID: TcxGridDBColumn;
    tvContactsCloseDate: TcxGridDBColumn;
    grdContactsDBTableView2: TcxGridDBTableView;
    lvContacts: TcxGridLevel;
    tvContactsContact_Type: TcxGridDBColumn;
    cbCity: TcxDBComboBox;
    edtStreetName: TcxDBTextEdit;
    edStreet_Num: TcxDBTextEdit;
    lblStreet_Num: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    cbCustomerType: TcxDBComboBox;
    cbScopeOfWork: TcxDBComboBox;
    cbSize: TcxDBComboBox;
    cbContractor: TcxDBLookupComboBox;
    qryGetContractorID: TADODataSet;
    procedure btnNewRecordClick(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure cbLead_CategoryClick(Sender: TObject);
    procedure cbContractorClick(Sender: TObject);
    procedure qryFollowUP_OLDAfterInsert(DataSet: TDataSet);
    procedure grdFollowUpDBTableView1Editing(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
      var AAllow: Boolean);
    procedure qryFollowUP_OLDBeforeInsert(DataSet: TDataSet);
    procedure qryNewJobLeads_OLDBeforePost(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure tvContactsCellClick(
      Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvContactsDblClick(Sender: TObject);
    procedure grdContactsDBTableView1NameStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure edCustomer_NamePropertiesEditValueChanged(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure mitmAboutClick(Sender: TObject);
    procedure btnMigrateToBidClick(Sender: TObject);
    procedure cbLead_TypePropertiesCloseUp(Sender: TObject);
    procedure cbLead_CategoryPropertiesCloseUp(Sender: TObject);
    procedure btnContractorFollowupClick(Sender: TObject);
    procedure cbContractorPropertiesEditValueChanged(Sender: TObject);
    procedure btnBidFollowupClick(Sender: TObject);
    procedure cbLead_Closed_ReasonPropertiesCloseUp(Sender: TObject);
    procedure cbLead_Closed_DateEditing(Sender: TObject; var CanEdit: Boolean);
  private
    { Private declarations   }
    bDatabaseHasBeenUpdated: Boolean;
    procedure UpdateContacts;
    procedure UpdateFollowUp;
    procedure RefreshForm;
    function GetContractorID(const aName: String): integer;
  public
    { Public declarations }
    bPostBtnClicked: Boolean;
    sSales_Initial, sCaller, sLeadID, sNJLContractor : string;
    Procedure ShowForm(iSentLeadNumber: Integer);
  end;

var
  frmNJLDataEntry: TfrmNJLDataEntry;


implementation

uses
  uHandleQuotes, uGridOperations, ufrmTPDataEntry, udmLeads, ufrmJobContactDEF,
  ugasBinder, ufrmNewBid, ufrmLeads, ufrmLeadsDataEntry, ufrmSalesDEF, ufrmContactDEF, udmContacts;

{$R *.dfm}

procedure TfrmNJLDataEntry.FormCreate(Sender: TObject);
begin
  FormRev:= '1.4f';
  inherited;
  bDatabaseHasBeenUpdated := False;
  btnNewRecord.Visible := False;
end;

procedure TfrmNJLDataEntry.FormShow(Sender: TObject);
var
  I: Integer;
begin
  inherited;
  try
    Screen.Cursor:= crSQLWait;
    bPostBtnClicked:= False;
    btnPost.Enabled := False;
    dmLeads.qryContractorLookup.Close;
    dmLeads.qryContractorLookup.Open;

    with dmLeads.qryExtraQry do
    begin
      if cbCity.Properties.Items.Count = 0 then
      begin
        Close;
        SQL.Clear;
        SQL.Add('SELECT DISTINCT City FROM Cities');
        Open;
        while not Eof do
        begin
          cbCity.Properties.Items.Add(FieldByName('City').AsString);
          Next;
        end;    // while
      end;
      if cbAssignedSalesPerson.Properties.Items.Count = 0 then
      begin
        Close;
        SQL.Clear;
        SQL.Add('SELECT DISTINCT SalesRep FROM SalesReps WHERE Active = 1 ' +
                'ORDER BY SalesRep');
        Open;
        while not Eof do
        begin
          cbAssignedSalesPerson.Properties.Items.Add(FieldByName('SalesRep').AsString);
          Next;
        end;    // while
        cbAssignedSalesPerson.Properties.Items.Add('N/A');
      end;
    end;    // with
    with gbJobData do
    begin
      for I := 0 to ControlCount - 1 do
      begin
        if Controls[I] is TcxCustomTextEdit then
        begin
          with TcxCustomTextEdit(Controls[I]) do
          begin
            if Style.StyleController = cxEditStyleControllerRequired then
              if text <> '' then
                Style.StyleController:= cxEditStyleControllerNormal;
          end;    // with
        end;
      end;    // for
    end;    // with

    RefreshForm;
    dmLeads.qryNewJobLeads.Edit;
  finally
  	Screen.Cursor:= crDefault;
  end;  // try/finally
end;

function TfrmNJLDataEntry.GetContractorID(const aName: String): integer;
begin
  Result := -1;
  qryGetContractorID.Close;
  qryGetContractorID.Parameters.ParamByName('Contractor').Value := aName;
  qryGetContractorID.Open;
  if (qryGetContractorID.RecordCount = 1) then
    Result := qryGetContractorID.FieldByName('ID').AsInteger;
  qryGetContractorID.Close;
end;

procedure TfrmNJLDataEntry.btnContractorFollowupClick(Sender: TObject);
var
  ID: integer;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  // show contractor data entr form

  if cbContractor.Text = '' then exit;

  ID := GetContractorID(cbContractor.Text);
  try
    if frmLeadsDataEntry = nil then Application.CreateForm(TfrmLeadsDataEntry, frmLeadsDataEntry);
    with frmLeadsDataEntry do
    begin
      if WindowState = wsMinimized then WindowState:= wsMaximized;
      frmLeadsDataEntry.sCaller := 'LEAD';
      frmLeadsDataEntry.sNJLContractor := cbContractor.Text;
      frmLeadsDataEntry.AsBusiness := 'Contractor';
      frmLeadsDataEntry.iContractorID := ID;
      ShowForm(sNJLContractor);
    end;    // with
  finally
   FreeAndNil(frmLeadsDataEntry);
  end;  // try/finally
  Screen.Cursor := crDefault;
end;

procedure TfrmNJLDataEntry.btnMigrateToBidClick(Sender: TObject);
begin
  inherited;
    Screen.Cursor := crSQLWait;
  //if Sales request information is missing, get out
  if not (((pctuser.GroupID = 1) and (pctuser.DeptID = 1)) or (pctuser.SecLvl = 111)) then
  begin
    MessageDlg('Please see Admin to convert this lead into a bid.', mtInformation, [mbOK], 0);
    Exit;
  end;

  //migrate job lead to bid...
  try
    if frmNewBid = nil then Application.CreateForm(TfrmNewBid, frmNewBid);

    with frmNewBid do
    begin
      ShowModal;
    end;

    if cbJob_Number_Assigned_Date.Text <> '' then
      bDatabaseHasBeenUpdated := True;
  finally
    FreeAndNil(frmNewBid);

    if edJobnum.Text <> '' then
      btnBidFollowup.Enabled := True;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmNJLDataEntry.btnNewRecordClick(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  btnCancel.Click;
  with dmLeads.qryNewJobLeads do
  begin
    if not Active then
    begin
      SQL.Clear;
      SQL.Add('SELECT * FROM Leads_NewJobLeads WHERE Lead_Number = NULL');
      Open;
    end;
    Insert;
  end;    // with
  RefreshForm;
  Screen.Cursor := crDefault;
end;

procedure TfrmNJLDataEntry.btnPostClick(Sender: TObject);
var
  //sTest: String;//debug
  NextFollowUp: TDateTime;
  FollowUpPriority, JobStatus: String;
begin
  inherited;

  bPostBtnClicked:= True;
  ToolBar1.SetFocus;
  NextFollowUp:= 0;
  with dmLeads.qryNewJobLeads do
  begin
    if (State = dsEdit) or (State = dsInsert) then
    begin
      if edCustomer_Name.Text = '' then
      begin
        MessageDlg('Please fill in the customer''s name.', mtError, [mbOK], 0);
        exit;
      end;
      if cbAssignedSalesPerson.Text = '' then
      begin
        MessageDlg('Please fill in the assigned sales person.', mtError, [mbOK], 0);
        exit;
      end;
      if edLead_Provider.Text = '' then
      begin
        MessageDlg('Please fill in the lead provider.', mtError, [mbOK], 0);
        exit;
      end;
      if cbLead_Category.Text = '' then
      begin
        MessageDlg('Please fill in the lead category.', mtError, [mbOK], 0);
        exit;
      end;
      if cbLead_Source.Text = '' then
      begin
        MessageDlg('Please fill in the lead source.', mtError, [mbOK], 0);
        exit;
      end;
      if cbCustomerType.Text = '' then
      begin
        MessageDlg('Please fill in the Customer Type.', mtError, [mbOK], 0);
        exit;
      end;
      if cbScopeofWork.Text = '' then
      begin
        MessageDlg('Please fill in the Scope of Work.', mtError, [mbOK], 0);
        exit;
      end;
      if cbSize.Text = '' then
      begin
        MessageDlg('Please fill in the Size.', mtError, [mbOK], 0);
        exit;
      end;
      if State = dsInsert then
      begin
        FieldValues['Login_Date'] := Now;
        FieldValues['Logged_In_By']:= GasBinder.UserID;
      end;
      FieldValues['Last_Changed_On']:= Now;
      FieldValues['Last_Changed_By']:= GASBinder.UserID;
      Post;
    end else begin
      Edit;
      FieldValues['Last_Changed_On']:= Now;
      FieldValues['Last_Changed_By']:= GASBinder.UserID;
      Post;
    end;
  end;
  with dmLeads.qryJobLeadsFollowUp do
  begin
    if (State = dsEdit) or (State = dsInsert) then
    begin
      NextFollowUp:= FieldByName('FollowUp_Date').AsDateTime;
      FollowUpPriority := FieldByName('Priority').AsString;
      JobStatus := FieldByName('Comments').AsString;
      Post;
    end;
  end;
  if NextFollowUp <> 0 then
  begin
    with dmLeads.qryNewJobLeads do
    begin
      edit;
      FieldByName('Next_Follow_Up').AsDateTime := NextFollowUp;
      FieldByName('Priority').AsString := FollowUpPriority;
      FieldByName('Job_Status').AsString := JobStatus;
      Post;
    end;
  end;
  bPostBtnClicked := False;
  btnPost.Enabled := False;
  bDatabaseHasBeenUpdated := True;
  RefreshForm;
  Screen.Cursor := crDefault;
end;

procedure TfrmNJLDataEntry.btnBidFollowupClick(Sender: TObject);
var
  sJ, sP: String;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  if Pos('-', edJobnum.Text) > 0 then
  begin
    sJ := Copy(edJobnum.Text, 1, Pos('-', edJobnum.Text) -1 );
    sP := Copy(edJobnum.Text, Pos('-', edJobnum.Text)+1, Length(edJobnum.Text));
  end
  else begin
    sJ := edJobnum.Text;
    sP := '';
  end;

  if frmSalesDEF = nil then
    Application.CreateForm(TfrmSalesDEF, frmSalesDEF);

  with frmSalesDEF do
  begin
    frmSalesDEF.sPart   := sP;
    frmSalesDEF.sJobNum := sJ;
    frmSalesDEF.sJobID  := dmLeads.qryNewJobLeads.FieldValues['JobID'];
    frmSalesDEF.sGrid   := 'BIDLOG';
    frmSalesDEF.ShowModal;
  end;    // with
  FreeAndNil(frmSalesDEF);
  Screen.Cursor := crDefault;
end;

procedure TfrmNJLDataEntry.btnCancelClick(Sender: TObject);
begin
  inherited;
      Screen.Cursor := crSQLWait;
  with dmLeads.qryNewJobLeads do
  begin
    if State = dsInsert then
    begin
      Close;
      Open;
      Insert;
    end 
    else if State = dsEdit then
    begin
      Close;
      Open;
    end;
  end;    // with

  with dmLeads.qryJobLeadsFollowUp do
  begin
    if (State = dsEdit) or (State = dsInsert) then
    begin
      Close;
      Open;
    end;
  end;    // with
  RefreshForm;
  btnPost.Enabled := false;
  Screen.Cursor := crDefault;
end;

procedure TfrmNJLDataEntry.cbLead_CategoryClick(Sender: TObject);
begin
  inherited;
  with dmLeads.qryNewJobLeads do
  begin
    if (State = dsEdit) or (State = dsInsert) then
      FieldByName('Lead_Source').Clear;
  end;    // with

  with cbLead_Source.Properties.Items do
  begin
    Clear;
    if cbLead_Category.Text = 'Magazine' then
    begin
      Add('Diablo Magazine');
      Add('Builder Architect');
      Add('California Home & Design Sourcebook');
      Add('California Home & Design');
      Add('Sacramento Magazine');
      Add('Builder & Developer');
      Add('Builder Architect - Sacramento');
      Add('Options - Homebuilder''s National Resource');
      Add('P.A.S.S Directory');
      Add('Northern California Golf Guide (Part of Sacramento Mag.)');
      Add('Unknown');
      cbLead_Source.Properties.DropDownListStyle:= lsEditFixedList;
    end else if cbLead_Category.Text = 'Signage' then
    begin
      Add('Job Site Sign');
      Add('Hinge Plates');
      cbLead_Source.Properties.DropDownListStyle:= lsEditFixedList;
    end else if cbLead_Category.Text = 'Direct Mail' then
    begin
      Add('Calendar');
      Add('Newsletter');
      Add('Ideabook');
      cbLead_Source.Properties.DropDownListStyle:= lsEditFixedList;
    end else if cbLead_Category.Text = 'Affiliates' then
    begin
      Add('NARI');
      Add('KCMI');
      Add('NKBA');
      Add('HBA');
      Add('BIA');
      Add('ABC');
      cbLead_Source.Properties.DropDownListStyle:= lsEditFixedList;
    end else if cbLead_Category.Text = 'Website' then
    begin
      Add('PCT Website');
      cbLead_Source.Properties.DropDownListStyle:= lsEditFixedList;
    end else if cbLead_Category.Text = 'Other' then
    begin
      Add('Type Source Here');
      cbLead_Source.Properties.DropDownListStyle:= lsEditList;
    end else if cbLead_Category.Text = 'Promotion' then
    begin
      Add('Type Promotion Here');
      cbLead_Source.Properties.DropDownListStyle:= lsEditList;
    end else if cbLead_Category.Text = 'Trade Partner' then
    begin
      with dmLeads.qryExtraQry do
      begin
        Close;
        SQL.Clear;
        SQL.Add('SELECT DISTINCT Name FROM Leads_Contacts WHERE Contact_Type ' +
                '= ''Trade Partner''');
        Open;
        while not Eof do
        begin
          cbLead_Source.Properties.Items.Add(FieldByName('Name').AsString);
          Next;
        end;    // while
      end;    // with
      cbLead_Source.Properties.DropDownListStyle:= lsEditFixedList;
    end else if cbLead_Category.Text = 'Existing Contractor' then
    begin
      cbLead_Source.Properties.Items:= cbContractor.Properties.Items;
      cbLead_Source.Properties.DropDownListStyle:= lsEditFixedList;
    end else if cbLead_Category.Text = 'New Contractor' then
    begin
      cbLead_Source.Properties.DropDownListStyle:= lsEditList;
    end else if cbLead_Category.Text = 'Contractor Signage' then
    begin
      Add('Website');
      Add('Business Cards');
      Add('Media');
      Add('Building');
      Add('Truck');
      cbLead_Source.Properties.DropDownListStyle:= lsEditFixedList;
    end else if cbLead_Category.Text = 'Unknown' then
    begin
      Add('Unknown');
      cbLead_Source.Properties.DropDownListStyle:= lsEditFixedList;
    end;
  end;    // with
end;

procedure TfrmNJLDataEntry.cbLead_CategoryPropertiesCloseUp(Sender: TObject);
begin
  inherited;
  with dmLeads.qryExtraQry do
  begin
    if (State = dsEdit) or (State = dsInsert) then
      FieldByName('Lead_Source').Clear;
  end;    // with


  with cbLead_Source.Properties.Items do
  begin
    Clear;
    
    // contractor sources
    if (cbLead_Category.Text = 'Contractor') OR
       (cbLead_Category.Text = 'Designer')   OR
       (cbLead_Category.Text = 'Developer')  then
    begin
      cbLead_Source.Properties.Items:= cbContractor.Properties.Items;
      cbLead_Source.Properties.DropDownListStyle:= lsEditFixedList;
    end 

    // trade partner sources
    else if cbLead_Category.Text = 'Trade Partner' then
    begin
      with dmLeads.qryExtraQry do
      begin
        Close;
        SQL.Clear;
        SQL.Add('SELECT DISTINCT Name FROM Leads_Contacts WHERE Contact_Type ' +
                '= ''Trade Partner''');
        Open;
        while not Eof do
        begin
          cbLead_Source.Properties.Items.Add(FieldByName('Name').AsString);
          Next;
        end;    // while
        Close;
      end;    // with
      cbLead_Source.Properties.DropDownListStyle:= lsEditFixedList;
    end 
    
    // job
    else if cbLead_Category.Text = 'Job Owner' then
    begin
      with dmLeads.qryExtraQry do
      begin
        Close;
        SQL.Clear;
        Sql.Add('Select Jobnum, part from pcjobdata where NOT Finalized_Sales Is Null');
        Open;
        while not Eof do begin
          if FieldByName('Part').AsString <> '' then
            cbLead_Source.Properties.Items.Add(FieldByName('Jobnum').AsString + '-' + FieldByName('Part').AsString)
          else
            cbLead_Source.Properties.Items.Add(FieldByName('Jobnum').AsString);
          Next;
        end;    // while
        Close;
      end;    
      cbLead_Source.Properties.Items.Add('Unknown');
    end

    //affiliates
    else if cbLead_Category.Text = 'Affiliates' then
    begin
      Add('NARI');
      Add('KCMI');
      Add('NKBA');
      Add('HBA');
      Add('BIA');
      Add('ABC');
      cbLead_Source.Properties.DropDownListStyle:= lsEditFixedList;
    end

    //promotions
    else if cbLead_Category.Text = 'Promotions' then
    begin
      Add('Type Promotion Here');
      cbLead_Source.Properties.DropDownListStyle:= lsEditList;
    end

    // employee
    else if cbLead_category.Text = 'Employee' then
    begin
      with cbLead_Source.Properties.Items do
      begin
        Add('Family');
        Add('Friend');
        Add('Other');
        cbLead_Source.Properties.DropDownListStyle:= lsEditList;
      end;
    end

    // friend/family
    else if cbLead_category.Text = 'Friend/Family' then
    begin
      with cbLead_Source.Properties.Items do begin
        Add('Type Name Here');
        cbLead_Source.Properties.DropDownListStyle:= lsEditList;
      end;
    end
    
    // other  (multiple categories...)
    else if cbLead_category.Text = 'Other' then
    begin
      cbLead_Source.Properties.Items.Add('Type Source Here');
      cbLead_Source.Properties.DropDownListStyle:= lsEditList;
    end

    // Past Projects
    else if cbLead_category.Text = 'Past Project' then
    begin
      cbLead_Source.Properties.Items.Add('Type Source Here');
      cbLead_Source.Properties.DropDownListStyle:= lsEditList;
    end  
    
    // magazine source
    else if cbLead_Category.Text = 'Magazine' then
    begin
      with cbLead_Source.Properties.Items do
      begin
        Add('110 Magazine');
        Add('65 Magazine');
        Add('Gentry');
        Add('Home Mag');
        Add('Home Improvement & Remodeling Magazine');
        Add('Diablo Magazine');
        Add('Builder Architect');
        Add('California Home & Design Sourcebook');
        Add('California Home & Design');
        Add('Sacramento Magazine');
        Add('Builder & Developer');
        Add('Builder Architect - Sacramento');
        Add('Options - Homebuilder''s National Resource');
        Add('P.A.S.S Directory');
        Add('Northern California Golf Guide (Part of Sacramento Mag.)');
        Add('Unknown');
      end;
      cbLead_Source.Properties.DropDownListStyle:= lsEditList;
    end 
    
    // signage source
    else if cbLead_Category.Text = 'Signage' then
    begin
      with cbLead_Source.Properties.Items do
      begin
        Add('Job Site Sign');
        Add('Hinge Plates');
      end;
      cbLead_Source.Properties.DropDownListStyle:= lsEditFixedList;
    end

    // direct mail source
    else if cbLead_Category.Text = 'Direct Mail' then begin
      with cbLead_Source.Properties.Items do begin
        Add('Calendar');
        Add('Newsletter');
        Add('Ideabook');
      end;
      cbLead_Source.Properties.DropDownListStyle:= lsEditFixedList;
    end
    
    // Website
    else if cbLead_Category.Text = 'Website' then begin
      with cbLead_Source.Properties.Items do begin
//        Add('Unknown');
        Add('PCT Website');
        Add('Houzz');
        Add('Schedule a chat')
//        Add('Yahoo');
//        Add('Unknown');
      end;
      cbLead_Source.Properties.DropDownListStyle:= lsEditFixedList;
    end 
   
    // Drive by Job Site & Permit Leads (both use city list)
    else if (cbLead_Category.Text = 'Drive by Job Site')
         or (cbLead_Category.Text = 'Permit Leads') then begin
      with dmLeads.qryExtraQry do begin
        Close;
        SQL.Clear;
        Sql.Add('Select City from Cities');
        Open;
        while not Eof do begin
          cbLead_Source.Properties.Items.Add(FieldByName('City').AsString);
          Next;
        end;    // while
        cbLead_Source.Properties.Items.Add('Unknown');
        Close;
      end;
      cbLead_Source.Properties.DropDownListStyle:= lsEditFixedList;
    end

    // Contractor Signage
    else if cbLead_Category.Text = 'Contractor Signage' then begin
      with cbLead_Source.Properties.Items do begin
        Add('Building');
        Add('Truck');
        Add('Website');
        Add('Business Cards');
        Add('Media');
      end;
      cbLead_Source.Properties.DropDownListStyle:= lsEditFixedList;
    end

  end;    // with
end;

procedure TfrmNJLDataEntry.cbLead_Closed_DateEditing(Sender: TObject;
  var CanEdit: Boolean);
begin
  inherited;
  CanEdit := False;
end;

procedure TfrmNJLDataEntry.cbLead_Closed_ReasonPropertiesCloseUp(
  Sender: TObject);
begin
  inherited;
  if cbLead_Closed_Reason.Text <> '' then begin
    cbLead_Closed_Date.Text := DateTimeToStr(Now);
    edClosedby.Text         := gasBinder.UserID;
  end
  else begin
    cbLead_Closed_Date.Text := '';
    edClosedby.Text         := '';
  end;
end;

procedure TfrmNJLDataEntry.cbLead_TypePropertiesCloseUp(Sender: TObject);
begin
  inherited;

  // clear out existing values
  cbLead_Category.Properties.Items.Clear;
  cbLead_Source.Properties.Items.Clear;
  with dmLeads.qryNewJobLeads do begin
    if (State = dsEdit) or (State = dsInsert) then begin
      FieldByName('Lead_Category').Clear;
      FieldByName('Lead_Source').Clear;
    end;
  end;    
   
  // referrals
  if cbLead_Type.Text = 'Referral' then 
    with cbLead_category.Properties.Items do begin
      Add('Contractor');
      Add('Designer');
      Add('Developer');
      Add('Trade Partner');
      Add('Job Owner');
      Add('Employee');
      Add('Friend/Family');
//      Add('Name Change');
      Add('Other');
    end
  // marketing
  else if cbLead_type.Text = 'Marketing'  then 
    with cbLead_category.Properties.Items do begin
      Add('Magazine');
      Add('Signage');
      Add('Direct Mail');
      Add('Website');
      Add('Affiliates');
      Add('Promotion');
      Add('Other');
    end
  // prospecting
  else if cbLead_Type.Text = 'Prospecting' then 
    with cbLead_category.Properties.Items do begin
      Add('Drive by Job Site');
      Add('Permit Leads');
      Add('Contractor Signage');
      Add('Website');
      Add('Affiliates');
      Add('Other');
    end
  // other
  else if cbLead_Type.Text = 'Other' then
    with cbLead_category.Properties.Items do begin
      Add('See Comments');
    end;
end;

procedure TfrmNJLDataEntry.UpdateContacts;
begin
  inherited;
  with dmLeads.qryContacts do
  begin
    Close;
    SQL.Clear;
    SQL.Add(
      'SELECT * '+
      'FROM Leads_Contacts '+
      'WHERE (Contact_Type = ''New Lead'' AND Lead_Number = '+edLead_Number.Text+')'
    );
    if edLead_Number.Text <> '' then
      Open;
  end;    // with
end;

procedure TfrmNJLDataEntry.cbContractorClick(Sender: TObject);
begin
  inherited;
  UpdateContacts;
end;

procedure TfrmNJLDataEntry.cbContractorPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  if cbContractor.Text <> '' then
    btnContractorFollowup.Enabled := True;
  btnPost.Enabled := True;  
end;

procedure TfrmNJLDataEntry.ShowForm(iSentLeadNumber: Integer);
var cSUID: Char;
begin
  inherited;
  with dmLeads.qryNewJobLeads do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM Leads_NewJobLeads WHERE Lead_Number = ' +
            IntToStr(iSentLeadNumber));
    Open;
//    cSUID := GetComponentSUID(btnMigrateToBid.Name)[3];

//    if (FieldByName('Job_Number_Assigned_Date').IsNull) and   //haven't assigned a job #
//       (FieldByName('Lead_Closed_Date').IsNull) and           //haven't closed the bid
//       (cSUID = '1') then //user's security settings allow them access
//      btnMigrateToBid.Visible := True
//    else
//      btnMigrateToBid.Visible:= False;

    if cbContractor.Text <> '' then
      btnContractorFollowup.Enabled := True;

    if edJobnum.Text <> '' then
      btnBidFollowup.Enabled := True;
  end;    // with
  dmLeads.qryNewJobLeads.Edit;
  ShowModal;
end;

procedure TfrmNJLDataEntry.qryFollowUP_OLDAfterInsert(DataSet: TDataSet);
begin
  {qryFollowUPAfterEdit(DataSet);
  with DataSet do begin
    FieldValues['Login_Date']:= Now;
    FieldValues['User_Name']:= JvComputerInfoEx1.Identification.LocalUserName;
    FieldValues['Lead_Number']:= qryNewJobLeads.FieldValues['Lead_Number'];

  end;    // with  }
end;

procedure TfrmNJLDataEntry.grdFollowUpDBTableView1Editing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if Sender.Controller.SelectedRecordCount <> 0 then
    AAllow:= False;
end;

procedure TfrmNJLDataEntry.qryFollowUP_OLDBeforeInsert(DataSet: TDataSet);
begin
  {if dmLeads.qryNewJobLeads.State = dsInsert then begin
    MessageDlg('Please fill out the ''Company Data'' section and post the new ' +
              'record before entering follow-up information.', mtWarning, [mbOK],0);
    Abort;
  end; }
end;

procedure TfrmNJLDataEntry.RefreshForm;
begin
  inherited;
  UpdateContacts;
  UpdateFollowUp;
end;

procedure TfrmNJLDataEntry.UpdateFollowUp;
begin
  inherited;
  with dmLeads.qryJobLeadsFollowUp do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM Leads_NewJobLeadsFollowUp WHERE Lead_Number = ' + edLead_Number.Text + ' ORDER BY Login_Date DESC');
    if edLead_Number.Text <> '' then
      Open;
  end;    // with
end;

procedure TfrmNJLDataEntry.qryNewJobLeads_OLDBeforePost(DataSet: TDataSet);
begin
  {if not bPostBtnClicked then
    Abort;}
end;

procedure TfrmNJLDataEntry.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;

  sSales_Initial := dmLeads.GetUsersSalesInitials;

  if btnPost.Enabled then begin
    if MessageDlg('You have new data that has not been posted to the database.'
                 + #10 + #13 + 'Do you want to post this data now?',
                  mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      btnPost.Click
    else
      btnCancel.Click;
  end;

  // return dataset to before edit session
      with dmLeads.qryNewJobLeads do begin
        Close;
        Sql.Clear;
        Sql.Add('SELECT * FROM Leads_NewJobLeads ');
        if {(sSales_Initial <> '') AND} (sSales_Initial <> 'ADMIN') AND (pctUser.SecLvl <> 111) then
          Sql.Add('WHERE Assigned_Sales_Person = ''' + sSales_Initial + '''');
        Sql.Add('ORDER BY Login_Date');
        Open;
      end;    // with
      // set filters
//      with frmLeads.cxGrid1DBTableViewNewJobLeads.DataController.Filter do begin
//        Clear;
//        frmLeads.cxGrid1DBTableViewNewJobLeads.DataController.Filter.Root.BoolOperatorKind := fboAND;
//        frmLeads.cxGrid1DBTableViewNewJobLeads.DataController.Filter.AddItem(Root,frmLeads.cxGrid1DBTableViewNewJobLeadsLead_Closed_Date,foEqual, NULL, 'Is Blank');
//        Active := True;
  //with dmLeads.qryNewJobLeads do begin
//    Close;
//    Sql.Clear;
////        Sql.Add('SELECT * FROM Leads_NewJobLeads WHERE Job_Number_Assigned_Date IS NULL ORDER BY Login_Date');
//    Sql.Add('SELECT * FROM Leads_NewJobLeads ORDER BY Login_Date');
//    Open;
//  end;    // with
end;

// insert new contact
procedure TfrmNJLDataEntry.tvContactsCellClick(
  Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  frmJobContactDEF: TfrmJobContactDEF;
begin
  AppLog.Msg := '  ENTER TfrmNJLDataEntry.grdContactsDBTableView1CellClick';
  inherited;
  AHandled:= True;
  if Sender.Controller.SelectedRecordCount = 0 then
  begin
    if dmLeads.qryNewJobLeads.State = dsInsert then
    begin
      MessageDlg('Please fill out the ''Job Data'' section and post the new ' +
              'record before entering contact information.', mtWarning, [mbOK],0);
      Exit;
    end;

    Screen.Cursor := crSQLWait;

    try
      frmJobContactDEF := TfrmJobContactDEF.Create(Self);
      frmJobContactDEF.ContactID := 0;
      frmJobContactDEF.Caller := 'LEADS';
      frmJobContactDEF.ContactType := 'New Lead';
      frmJobContactDEF.Action := 'INSERT';
      frmJobContactDEF.LeadID := StrToInt(edLead_Number.Text);
      frmJobContactDEF.ContractorName := VarToStr(cbContractor.Text);
      frmJobContactDEF.ShowModal;
    finally
      frmJobContactDEF.Release;
      dmLeads.qryContacts.Close;
      dmLeads.qryContacts.Open;
    end;
  end;
  AppLog.Msg := '  EXIT TfrmNJLDataEntry.grdContactsDBTableView1CellClick';
  Screen.Cursor := crDefault;
end;

// edit record
procedure TfrmNJLDataEntry.tvContactsDblClick(
  Sender: TObject);
var
  iRecordID: Integer;
  sContactID, sCaller, sLinkID, sLeadID: String;
  frmJobContactDEF: TfrmJobContactDEF;
begin
  inherited;
    Screen.Cursor := crSQLWait;
// edit existing record
  if tvContacts.Controller.SelectedRecordCount < 1 then exit;

  try
    frmJobContactDEF := TfrmJobContactDEF.Create(Self);

    iRecordID := tvContacts.Controller.SelectedRecords[0].RecordIndex;
    frmJobContactDEF.ContactID := StrToInt(VarToStr(tvContacts.DataController.GetValue(iRecordID, tvContactsID.Index)));
//    frmJobContactDEF.sLinkID := VarToStr(tvContacts.DataController.GetValue(iRecordID, tvContactsLinkID.Index));
    frmJobContactDEF.Caller := 'LEADS';
    frmJobContactDEF.ContactType := 'New Lead';
    frmJobContactDEF.LeadID := StrToInt(edLead_Number.Text);
    frmJobContactDEF.ContractorName := VarToStr(cbContractor.Text);
    frmJobContactDEF.ShowModal;
  finally
    frmJobContactDEF.Release;
    dmLeads.qryContacts.Close;
    dmLeads.qryContacts.Open;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmNJLDataEntry.grdContactsDBTableView1NameStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if ARecord.GridView.DataController.GetValue(ARecord.RecordIndex, tvContactsContact_Type.Index) = 'Contractor' then
    AStyle:= styContractor
  else
    AStyle:= styNewLead;
end;

procedure TfrmNJLDataEntry.edCustomer_NamePropertiesEditValueChanged(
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
  btnPost.Enabled := True;
end;



procedure TfrmNJLDataEntry.mitmAboutClick(Sender: TObject);
begin
  frmLeads.mitmAboutClick(Sender);  //has the 'inherited' at the top of this function
end;

end.
