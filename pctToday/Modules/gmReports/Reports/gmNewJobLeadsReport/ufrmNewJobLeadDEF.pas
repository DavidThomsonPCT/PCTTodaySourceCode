unit ufrmNewJobLeadDEF;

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
  cxDBLookupEdit, cxDBLookupComboBox, dxScrollbarAnnotations, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, System.Actions, Vcl.ActnList;

type
  TfrmNewJobLeadDEF = class(TForm)
    cxEditStyleControllerNormal: TcxEditStyleController;
    cxStyleRepository1: TcxStyleRepository;
    styContractor: TcxStyle;
    styNewLead: TcxStyle;
    cxEditStyleControllerRequired: TcxEditStyleController;
    styOddRow: TcxStyle;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    ToolButton3: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
    ActionList1: TActionList;
    pnlJobData: TJvCaptionPanel;
    lblLead_Number: TLabel;
    edLead_Number: TcxDBMaskEdit;
    lblCustomer_Name: TLabel;
    edCustomer_Name: TcxDBTextEdit;
    lblContractor: TLabel;
    cbContractor: TcxDBLookupComboBox;
    lblProject_Type: TLabel;
    cbProject_Type: TcxDBComboBox;
    lblJobName: TLabel;
    edJobName: TcxDBTextEdit;
    lblAssigned_Sales_Person: TLabel;
    cbAssignedSalesPerson: TcxDBComboBox;
    lblLogin_Date: TLabel;
    cbLogin_Date: TcxDBDateEdit;
    lblLogged_In_By: TLabel;
    edLogged_In_By: TcxDBTextEdit;
    lblStreet_Num: TLabel;
    edStreet_Num: TcxDBTextEdit;
    lblStreet_Name: TLabel;
    edtStreetName: TcxDBTextEdit;
    lblCity: TLabel;
    lblLead_Provider: TLabel;
    edLead_Provider: TcxDBTextEdit;
    lblLead_Type: TLabel;
    cbLead_Type: TcxDBComboBox;
    lblLead_Category: TLabel;
    cbLead_Category: TcxDBComboBox;
    lblLead_Source: TLabel;
    cbLead_Source: TcxDBComboBox;
    Label1: TLabel;
    cbCustomerType: TcxDBComboBox;
    Label2: TLabel;
    cbScopeOfWork: TcxDBComboBox;
    Label3: TLabel;
    cbSize: TcxDBComboBox;
    lblJob_Number_Assigned_Date: TLabel;
    cbJob_Number_Assigned_Date: TcxDBDateEdit;
    lblJobNum: TLabel;
    lblLead_Closed_Reason: TLabel;
    cbLead_Closed_Reason: TcxDBLookupComboBox;
    lblLead_Closed_Date: TLabel;
    cbLead_Closed_Date: TcxDBDateEdit;
    lblClosedBy: TLabel;
    gbGeneralComments: TGroupBox;
    memoComments: TcxDBMemo;
    pnlContactInfo: TJvCaptionPanel;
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
    tvContactsContact_Type: TcxGridDBColumn;
    grdContactsDBTableView2: TcxGridDBTableView;
    lvContacts: TcxGridLevel;
    Panel1: TPanel;
    Shape1: TShape;
    lblContractorColor: TLabel;
    Shape2: TShape;
    lblNewLeadColor: TLabel;
    pnlFollowUpInfo: TJvCaptionPanel;
    grdFollowUps: TcxGrid;
    tvFollowUps: TcxGridDBTableView;
    tvFollowUpsLogin_Date: TcxGridDBColumn;
    tvFollowUpsUser_Name: TcxGridDBColumn;
    tvFollowUpsContact: TcxGridDBColumn;
    tvFollowUpsComments: TcxGridDBColumn;
    tvFollowUpsFollowUp_Date: TcxGridDBColumn;
    tvFollowUpsPriority: TcxGridDBColumn;
    lvFollowUps: TcxGridLevel;
    acSave: TAction;
    acCancel: TAction;
    dsJobLeads: TDataSource;
    dsContacts: TDataSource;
    dsFollowUps: TDataSource;
    datJobLeads: TADODataSet;
    qryContacts: TADODataSet;
    datFollowUps: TADODataSet;
    qryContractors: TADODataSet;
    qrySalesRep: TADODataSet;
    qryCities: TADODataSet;
    dsContractors: TDataSource;
    dsCities: TDataSource;
    cbCity: TcxDBLookupComboBox;
    qryLeadsContacts: TADODataSet;
    qryJobs: TADODataSet;
    qryClosedReason: TADODataSet;
    dsClosedReason: TDataSource;
    edClosedBy: TcxDBTextEdit;
    edJobNum: TcxDBHyperLinkEdit;
    procedure FormShow(Sender: TObject);
    procedure cbLead_CategoryClick(Sender: TObject);
    procedure tvFollowUpsEditing(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
      var AAllow: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure tvContactsCellClick(
      Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvContactsDblClick(Sender: TObject);
    procedure grdContactsDBTableView1NameStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure cbLead_TypePropertiesCloseUp(Sender: TObject);
    procedure cbLead_CategoryPropertiesCloseUp(Sender: TObject);
    procedure cbLead_Closed_ReasonPropertiesCloseUp(Sender: TObject);
    procedure cbLead_Closed_DateEditing(Sender: TObject; var CanEdit: Boolean);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datFollowUpsNewRecord(DataSet: TDataSet);
    procedure tvFollowUpsCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvFollowUpsColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvFollowUpsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvFollowUpsEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure edCustomer_NamePropertiesEditValueChanged(Sender: TObject);
    procedure datJobLeadsBeforePost(DataSet: TDataSet);
    procedure datJobLeadsNewRecord(DataSet: TDataSet);
    procedure datFollowUpsAfterPost(DataSet: TDataSet);
    procedure edJobNumClick(Sender: TObject);
  private
    FLeadNumber: integer;
    procedure SetLeadNumber(const Value: integer);
    procedure GetContacts(const aLeadNumber: integer);
    procedure GetJobLeads(const aLeadNumber: integer);
    procedure GetFollowUps(const aLeadNumber: integer);
    { Private declarations   }
  public
    { Public declarations }
    property LeadNumber: integer read FLeadNumber write SetLeadNumber;
  end;

var
  frmNewJobLeadDEF: TfrmNewJobLeadDEF;


implementation

uses
  uHandleQuotes, uGridOperations, udmNewJobLeadsReport, ufrmJobContactDEF,
  ugasBinder, ufrmContactDEF, udmContacts, uExecuteApp;

{$R *.dfm}

procedure TfrmNewJobLeadDEF.FormShow(Sender: TObject);
var
  I: Integer;
begin
	Screen.Cursor:= crSQLWait;
  qryContractors.Close;
  qryContractorS.Open;

  qryCities.Close;
  qryCities.Open;

  qryClosedReason.Close;
  qryClosedReason.Open;

  GetJobleads(FLeadNumber);
  GetContacts(FLeadNumber);
  GetFollowUps(FLeadNumber);

  if cbAssignedSalesPerson.Properties.Items.Count = 0 then
  begin
    qrySalesRep.Close;
    qrySalesRep.Open;
    while not qrySalesRep.Eof do
    begin
      cbAssignedSalesPerson.Properties.Items.Add(qrySalesRep.FieldByName('SalesRep').AsString);
      qrySalesRep.Next;
    end;
    qrySalesRep.Close;
    cbAssignedSalesPerson.Properties.Items.Add('N/A');
  end;

  with pnlJobData do
  begin
    for I := 0 to ControlCount - 1 do
    begin
      if Controls[I] is TcxCustomTextEdit then
      begin
        with TcxCustomTextEdit(Controls[I]) do
        begin
          if Style.StyleController = cxEditStyleControllerRequired then
            if text <> '' then Style.StyleController:= cxEditStyleControllerNormal;
        end;
      end;
    end;
  end;
  ToolBar1.SetFocus;
  Screen.Cursor:= crDefault;
end;

procedure TfrmNewJobLeadDEF.GetContacts(const aLeadNumber: integer);
begin
  qryContacts.Close;
  qryContacts.Parameters.ParamByName('Leadnumber').Value := aLeadNumber;
  qryContacts.Open
end;

procedure TfrmNewJobLeadDEF.GetFollowUps(const aLeadNumber: integer);
begin
  datFollowUps.Close;
  datFollowUps.Parameters.ParamByName('LeadNumber').Value := aLeadNumber;
  datFollowUps.Open;
end;

procedure TfrmNewJobLeadDEF.GetJobLeads(const aLeadNumber: integer);
begin
  datJobLeads.Close;
  datJobLeads.Parameters.ParamByName('LeadNumber').Value := aLeadNumber;
  datJobLeads.Open;
end;

procedure TfrmNewJobLeadDEF.acCancelExecute(Sender: TObject);
begin
  datJobLeads.Cancel;
  datFollowUps.Cancel;
end;

procedure TfrmNewJobLeadDEF.acSaveExecute(Sender: TObject);
begin
  if datJobLeads.State in [dsinsert, dsEdit] then datJobLeads.Post;
  if datFollowUps.State in [dsinsert, dsEdit] then datFollowUps.Post;
end;

procedure TfrmNewJobLeadDEF.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datJobLeads.Active and (datJobLeads.State in [dsinsert, dsEdit])) or
    (datFollowUps.Active and (datFollowUps.State in [dsinsert, dsEdit]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmNewJobLeadDEF.cbLead_CategoryClick(Sender: TObject);
begin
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
    end
    else if cbLead_Category.Text = 'Signage' then
    begin
      Add('Job Site Sign');
      Add('Hinge Plates');
      cbLead_Source.Properties.DropDownListStyle:= lsEditFixedList;
    end
    else
    if cbLead_Category.Text = 'Direct Mail' then
    begin
      Add('Calendar');
      Add('Newsletter');
      Add('Ideabook');
      cbLead_Source.Properties.DropDownListStyle:= lsEditFixedList;
    end
    else
    if cbLead_Category.Text = 'Affiliates' then
    begin
      Add('NARI');
      Add('KCMI');
      Add('NKBA');
      Add('HBA');
      Add('BIA');
      Add('ABC');
      cbLead_Source.Properties.DropDownListStyle:= lsEditFixedList;
    end
    else
    if cbLead_Category.Text = 'Website' then
    begin
      Add('PCT Website');
      cbLead_Source.Properties.DropDownListStyle:= lsEditFixedList;
    end
    else
    if cbLead_Category.Text = 'Other' then
    begin
      Add('Type Source Here');
      cbLead_Source.Properties.DropDownListStyle:= lsEditList;
    end
    else
    if cbLead_Category.Text = 'Promotion' then
    begin
      Add('Type Promotion Here');
      cbLead_Source.Properties.DropDownListStyle:= lsEditList;
    end
    else
    if cbLead_Category.Text = 'Trade Partner' then
    begin
      qryLeadsContacts.Close;
      qryLeadsContacts.Open;
      while not qryLeadsContacts.eof do
      begin
        cbLead_Source.Properties.Items.Add(qryLeadsContacts.FieldByName('Name').AsString);
        qryLeadsContacts.Next;
      end;
      cbLead_Source.Properties.DropDownListStyle:= lsEditFixedList;
    end
    else
    if cbLead_Category.Text = 'Existing Contractor' then
    begin
      cbLead_Source.Properties.Items:= cbContractor.Properties.Items;
      cbLead_Source.Properties.DropDownListStyle:= lsEditFixedList;
    end
    else
    if cbLead_Category.Text = 'New Contractor' then
    begin
      cbLead_Source.Properties.DropDownListStyle:= lsEditList;
    end
    else
    if cbLead_Category.Text = 'Contractor Signage' then
    begin
      Add('Website');
      Add('Business Cards');
      Add('Media');
      Add('Building');
      Add('Truck');
      cbLead_Source.Properties.DropDownListStyle:= lsEditFixedList;
    end
    else
    if cbLead_Category.Text = 'Unknown' then
    begin
      Add('Unknown');
      cbLead_Source.Properties.DropDownListStyle:= lsEditFixedList;
    end;
  end;    // with
end;

procedure TfrmNewJobLeadDEF.cbLead_CategoryPropertiesCloseUp(Sender: TObject);
begin
  with cbLead_Source.Properties.Items do
  begin
    Clear;
    if (cbLead_Category.Text = 'Contractor') OR
        (cbLead_Category.Text = 'Designer')   OR
         (cbLead_Category.Text = 'Developer')  then
    begin
      cbLead_Source.Properties.Items:= cbContractor.Properties.Items;
      cbLead_Source.Properties.DropDownListStyle:= lsEditFixedList;
    end

    // trade partner sources
    else
    if cbLead_Category.Text = 'Trade Partner' then
    begin
      with qryLeadsContacts do
      begin
        Close;
        Open;
        while not Eof do
        begin
          cbLead_Source.Properties.Items.Add(FieldByName('Name').AsString);
          Next;
        end;    // while
        qryLeadsContacts.Close;
      end;    // with
      cbLead_Source.Properties.DropDownListStyle:= lsEditFixedList;
    end

    // job
    else
    if cbLead_Category.Text = 'Job Owner' then
    begin
      qryJobs.Close;
      qryJobs.Open;
      while not qryJobs.eof do
      begin
        cbLead_Source.Properties.Items.Add(qryJobs.FieldByName('JobNumPart').AsString);
        qryJobs.Next;
      end;
      qryJobs.Close;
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
    else
    if cbLead_Category.Text = 'Promotions' then
    begin
      Add('Type Promotion Here');
      cbLead_Source.Properties.DropDownListStyle:= lsEditList;
    end

    // employee
    else
    if cbLead_category.Text = 'Employee' then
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
    else
    if cbLead_category.Text = 'Friend/Family' then
    begin
      with cbLead_Source.Properties.Items do
      begin
        Add('Type Name Here');
        cbLead_Source.Properties.DropDownListStyle:= lsEditList;
      end;
    end

    // other  (multiple categories...)
    else
    if cbLead_category.Text = 'Other' then
    begin
      cbLead_Source.Properties.Items.Add('Type Source Here');
      cbLead_Source.Properties.DropDownListStyle:= lsEditList;
    end

    // Past Projects
    else
    if cbLead_category.Text = 'Past Project' then
    begin
      cbLead_Source.Properties.Items.Add('Type Source Here');
      cbLead_Source.Properties.DropDownListStyle:= lsEditList;
    end

    // magazine source
    else
    if cbLead_Category.Text = 'Magazine' then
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
    else
    if cbLead_Category.Text = 'Signage' then
    begin
      with cbLead_Source.Properties.Items do
      begin
        Add('Job Site Sign');
        Add('Hinge Plates');
      end;
      cbLead_Source.Properties.DropDownListStyle:= lsEditFixedList;
    end

    // direct mail source
    else
    if cbLead_Category.Text = 'Direct Mail' then
    begin
      with cbLead_Source.Properties.Items do
      begin
        Add('Calendar');
        Add('Newsletter');
        Add('Ideabook');
      end;
      cbLead_Source.Properties.DropDownListStyle:= lsEditFixedList;
    end

    // Website
    else
    if cbLead_Category.Text = 'Website' then
    begin
      with cbLead_Source.Properties.Items do
      begin
        Add('PCT Website');
        Add('Houzz');
        Add('Schedule a chat')
      end;
      cbLead_Source.Properties.DropDownListStyle:= lsEditFixedList;
    end

    // Drive by Job Site & Permit Leads (both use city list)
    else
    if (cbLead_Category.Text = 'Drive by Job Site') or
        (cbLead_Category.Text = 'Permit Leads') then
    begin
      qryCities.First;
      while not qryCities.eof do
      begin
        cbLead_Source.Properties.Items.Add(qryCities.FieldByName('City').AsString);
        qryCities.Next;
      end;
      cbLead_Source.Properties.Items.Add('Unknown');
      cbLead_Source.Properties.DropDownListStyle:= lsEditFixedList;
    end

    // Contractor Signage
    else
    if cbLead_Category.Text = 'Contractor Signage' then
    begin
      with cbLead_Source.Properties.Items do
      begin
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

procedure TfrmNewJobLeadDEF.cbLead_Closed_DateEditing(Sender: TObject;
  var CanEdit: Boolean);
begin
  CanEdit := False;
end;

procedure TfrmNewJobLeadDEF.cbLead_Closed_ReasonPropertiesCloseUp(
  Sender: TObject);
begin
  if cbLead_Closed_Reason.Text <> '' then
  begin
    cbLead_Closed_Date.Text := DateTimeToStr(Now);
    edClosedby.Text         := gasBinder.UserID;
  end
  else
  begin
    cbLead_Closed_Date.Text := '';
    edClosedby.Text         := '';
  end;
end;

procedure TfrmNewJobLeadDEF.cbLead_TypePropertiesCloseUp(Sender: TObject);
begin
  cbLead_Category.Properties.Items.Clear;
  cbLead_Source.Properties.Items.Clear;

  if cbLead_Type.Text = 'Referral' then
    with cbLead_category.Properties.Items do
    begin
      Add('Contractor');
      Add('Designer');
      Add('Developer');
      Add('Trade Partner');
      Add('Job Owner');
      Add('Employee');
      Add('Friend/Family');
      Add('Other');
    end
  else
  if cbLead_type.Text = 'Marketing'  then
    with cbLead_category.Properties.Items do
    begin
      Add('Magazine');
      Add('Signage');
      Add('Direct Mail');
      Add('Website');
      Add('Affiliates');
      Add('Promotion');
      Add('Other');
    end
  // prospecting
  else
  if cbLead_Type.Text = 'Prospecting' then
    with cbLead_category.Properties.Items do
    begin
      Add('Drive by Job Site');
      Add('Permit Leads');
      Add('Contractor Signage');
      Add('Website');
      Add('Affiliates');
      Add('Other');
    end
  // other
  else
  if cbLead_Type.Text = 'Other' then
    with cbLead_category.Properties.Items do
    begin
      Add('See Comments');
    end;
end;

procedure TfrmNewJobLeadDEF.datFollowUpsAfterPost(DataSet: TDataSet);
begin
  datJobLeads.Edit;
  datJobLeads.FieldByName('Next_Follow_Up').AsDateTime := DataSet.FieldByName('FollowUp_Date').AsDateTime;
  datJobLeads.FieldByName('Priority').AsString := DataSet.FieldByName('Priority').AsString;
  datJobLeads.FieldByName('Job_Status').AsString := DataSet.FieldByName('Comments').AsString;
  datJobLeads.Post;
end;

procedure TfrmNewJobLeadDEF.datFollowUpsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('Login_Date').AsDateTime := Now;
  DataSet.FieldByName('User_Name').AsString := GASBinder.UserID;
  DataSet.FieldByName('Lead_Number').AsInteger := FLeadNumber;
end;

procedure TfrmNewJobLeadDEF.datJobLeadsBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('Customer_Name').IsNull then
  begin
    MessageDlg('Please fill in the customer''s name.', mtError, [mbOK], 0);
    edCustomer_Name.SetFocus;
    Abort;
  end;

  if DataSet.FieldByName('Assigned_Sales_Person').IsNull then
  begin
    MessageDlg('Please fill in the assigned sales person.', mtError, [mbOK], 0);
    cbAssignedSalesPerson.SetFocus;
    Abort;
  end;

  if DataSet.FieldByName('Lead_Provider').IsNull then
  begin
    MessageDlg('Please fill in the lead provider.', mtError, [mbOK], 0);
    edLead_Provider.SetFocus;
    Abort;
  end;

  if DataSet.FieldByName('Lead_Category').IsNull then
  begin
    MessageDlg('Please fill in the lead category.', mtError, [mbOK], 0);
    cbLead_Category.SetFocus;
    Abort;
  end;

  if DataSet.FieldByName('Lead_Source').IsNull then
  begin
    MessageDlg('Please fill in the lead source.', mtError, [mbOK], 0);
    cbLead_Source.SetFocus;
    Abort;
  end;

  if DataSet.FieldByName('CustomerType').IsNull then
  begin
    MessageDlg('Please fill in the Customer Type.', mtError, [mbOK], 0);
    cbCustomerType.SetFocus;
    Abort;
  end;

  if DataSet.FieldByName('ScopeOfWork').IsNull then
  begin
    MessageDlg('Please fill in the Scope of Work.', mtError, [mbOK], 0);
    cbScopeofWork.SetFocus;
    Abort;
  end;

  if DataSet.FieldByName('Size').IsNull then
  begin
    MessageDlg('Please fill in the Size.', mtError, [mbOK], 0);
    cbSize.SetFocus;
    Abort;
  end;
  DataSet.FieldByName('Last_Changed_On').AsDateTime := Now;
  DataSet.FieldByName('Last_Changed_By').AsString := GASBinder.UserID;
end;

procedure TfrmNewJobLeadDEF.datJobLeadsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('Login_Date').AsDateTime := Now;
  DataSet.FieldByName('Logged_In_By').AsString := GasBinder.UserID;
end;

procedure TfrmNewJobLeadDEF.edCustomer_NamePropertiesEditValueChanged(
  Sender: TObject);
begin
  with Sender as TcxCustomTextEdit do
  begin
    if Text <> '' then
      Style.StyleController:= cxEditStyleControllerNormal
    else
      Style.StyleController:= cxEditStyleControllerRequired;
  end;
end;

procedure TfrmNewJobLeadDEF.edJobNumClick(Sender: TObject);
var
  iRecordID : Integer;
  sExeCmd : String;
begin
  Screen.Cursor := crHourGlass;

  sExeCmd := 'gmBidSalesForm.exe';
  ExecuteApp(sExeCmd  + ' Key=pctToday'
     + ' User=' + pctUser.UserID
     + ' AutoUpdate=True sCaller=VIEW sJobID=' + edJobNum.Text,
     ExtractFilePath(Application.exename));

  Screen.Cursor := crHourGlass;
end;

procedure TfrmNewJobLeadDEF.tvFollowUpsCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
      (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmNewJobLeadDEF.tvFollowUpsColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then abort;
end;

procedure TfrmNewJobLeadDEF.tvFollowUpsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmNewJobLeadDEF.tvFollowUpsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  begin
    if ((tvFollowUps.Controller.FocusedRowIndex = -1) and
         (AItem <> tvFollowUpsLogin_Date) and
          (AItem <> tvFollowUpsUser_Name)) then
      AAllow := True
    else
      AAllow := False;
  end;
end;

procedure TfrmNewJobLeadDEF.tvFollowUpsEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_DOWN) or (Key = VK_UP) then abort;
end;

procedure TfrmNewJobLeadDEF.SetLeadNumber(const Value: integer);
begin
  FLeadNumber := Value;
end;

procedure TfrmNewJobLeadDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datFollowUps.State in [dsEdit, dsInsert]) or
      (datJobLeads.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datFollowUps.State in [dsEdit, dsInsert] then datFollowUps.Post;
      if datJobLeads.State in [dsEdit, dsInsert] then datJobLeads.Post;
    end;
  end;
end;

// insert new contact
procedure TfrmNewJobLeadDEF.tvContactsCellClick(
  Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  frmJobContactDEF: TfrmJobContactDEF;
begin
  AHandled:= True;
  if Sender.Controller.SelectedRecordCount = 0 then
  begin
    if datJobLeads.State = dsInsert then
    begin
      MessageDlg('Please fill out the ''Job Data'' section and post the new ' +
              'record before entering contact information.', mtWarning, [mbOK],0);
      Exit;
    end;

    Screen.Cursor := crSQLWait;
    frmJobContactDEF := TfrmJobContactDEF.Create(Self);
    try
      frmJobContactDEF.ContactID := 0;
      frmJobContactDEF.Caller := 'LEADS';
      frmJobContactDEF.ContactType := 'New Lead';
      frmJobContactDEF.Action := 'INSERT';
      frmJobContactDEF.LeadID := StrToInt(edLead_Number.Text);
      frmJobContactDEF.ContractorName := VarToStr(cbContractor.Text);
      frmJobContactDEF.ShowModal;
    finally
      frmJobContactDEF.Release;
      GetContacts(FLeadNumber);
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmNewJobLeadDEF.tvContactsDblClick(
  Sender: TObject);
var
  iRecordID: Integer;
  sContactID, sCaller, sLinkID, sLeadID: String;
  frmJobContactDEF: TfrmJobContactDEF;
begin
  Screen.Cursor := crSQLWait;
  if tvContacts.Controller.SelectedRecordCount < 1 then exit;
  frmJobContactDEF := TfrmJobContactDEF.Create(Self);
  try
    iRecordID := tvContacts.Controller.SelectedRecords[0].RecordIndex;
    frmJobContactDEF.ContactID := StrToInt(VarToStr(tvContacts.DataController.GetValue(iRecordID, tvContactsID.Index)));
    frmJobContactDEF.Caller := 'LEADS';
    frmJobContactDEF.ContactType := 'New Lead';
    frmJobContactDEF.LeadID := StrToInt(edLead_Number.Text);
    frmJobContactDEF.ContractorName := VarToStr(cbContractor.Text);
    frmJobContactDEF.ShowModal;
  finally
    frmJobContactDEF.Release;
    GetContacts(FLeadNumber);
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmNewJobLeadDEF.grdContactsDBTableView1NameStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  if ARecord.GridView.DataController.GetValue(ARecord.RecordIndex, tvContactsContact_Type.Index) = 'Contractor' then
    AStyle:= styContractor
  else
    AStyle:= styNewLead;
end;

end.
