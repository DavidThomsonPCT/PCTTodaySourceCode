unit ufrmLeadsInformation;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxMaskEdit, cxDropDownEdit,
  cxCalendar, cxDBEdit, cxTextEdit, Data.DB, Data.Win.ADODB, Vcl.StdCtrls,
  Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.ToolWin, System.ImageList, Vcl.ImgList,
  System.Actions, Vcl.ActnList, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  dxUIAClasses;

type
  TfrmLeadsInformation = class(TForm)
    pnlMain: TPanel;
    gbLeadInfo: TGroupBox;
    lblLeadType: TLabel;
    lblLead_Provider: TLabel;
    lblLead_Category: TLabel;
    lblLead_Source: TLabel;
    gbLogged: TGroupBox;
    lblLoggedInBy: TLabel;
    lblLogInDate: TLabel;
    datContractor: TADODataSet;
    dsContractor: TDataSource;
    edtLogInDate: TcxDBDateEdit;
    edtLoggedInBy: TcxDBTextEdit;
    cbLeadType: TcxDBComboBox;
    cbLeadCategory: TcxDBComboBox;
    edLeadProvider: TcxDBTextEdit;
    cbLeadSource: TcxDBComboBox;
    pnlToolBar: TPanel;
    qryContractorName: TADODataSet;
    qryLeadsContacts: TADODataSet;
    qryJobs: TADODataSet;
    qryCity: TADODataSet;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    ButtonImageList: TImageList;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    procedure FormShow(Sender: TObject);
    procedure cbLead_TypePropertiesCloseUp(Sender: TObject);
    procedure cbLead_CategoryPropertiesCloseUp(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
  private
    FContractorID: integer;
    FIsAdmin: boolean;
    procedure SetContractorID(const Value: integer);
    procedure SetIsAdmin(const Value: boolean);
    { Private declarations }
  public
    { Public declarations }
    property ContractorID: integer read FContractorID write SetContractorID;
    property IsAdmin: boolean read FIsAdmin write SetIsAdmin;
  end;

var
  frmLeadsInformation: TfrmLeadsInformation;

implementation

{$R *.dfm}

uses udmLeads;

procedure TfrmLeadsInformation.acCancelExecute(Sender: TObject);
begin
  datContractor.Cancel;
end;

procedure TfrmLeadsInformation.acSaveExecute(Sender: TObject);
begin
  if datContractor.State in [dsEdit, dsinsert] then datContractor.Post;
end;

procedure TfrmLeadsInformation.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datContractor.Active and (datContractor.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmLeadsInformation.cbLead_CategoryPropertiesCloseUp(
  Sender: TObject);
begin
  with cbLeadSource.Properties.Items do
  begin
    Clear;

    // contractor sources
    if (cbLeadCategory.Text = 'Contractor') or
         (cbLeadCategory.Text = 'Designer') or
           (cbLeadCategory.Text = 'Developer') or
             (cbLeadCategory.Text = 'Name Change') then
    begin
      Screen.Cursor := crSQLWait;
      qryContractorName.Close;
      qryContractorName.Open;
      qryContractorName.First;
      while not qryContractorName.eof do
      begin
        cbLeadSource.Properties.Items.Add(qryContractorName.FieldByName('Name').AsString);
        qryContractorName.Next;
      end;
      qryContractorName.Close;
      cbLeadSource.Properties.DropDownListStyle:= lsEditFixedList;
      Screen.Cursor := crDefault;
    end

    // trade partner sources
    else
    if cbLeadCategory.Text = 'Trade Partner' then
    begin
      qryLeadsContacts.Close;
      qryLeadsContacts.Open;
      qryLeadsContacts.First;
      while not qryLeadsContacts.eof do
      begin
        cbLeadSource.Properties.Items.Add(qryLeadsContacts.FieldByName('Name').AsString);
        qryLeadsContacts.Next;
      end;
      qryLeadsContacts.Close;
      cbLeadSource.Properties.DropDownListStyle:= lsEditFixedList;
    end

    // job
    else
    if cbLeadCategory.Text = 'Job Owner' then
    begin
      qryJobs.Close;
      qryJobs.Open;
      qryJobs.First;
      while not qryJobs.eof do
      begin
        cbLeadSource.Properties.Items.Add(qryJobs.FieldByName('JobNumPart').AsString);
        qryJobs.Next;
      end;
      qryJobs.Close;
      cbLeadSource.Properties.Items.Add('Unknown');
    end

    // employee
    else
    if cbLeadcategory.Text = 'Employee' then
    begin
      with cbLeadSource.Properties.Items do
      begin
        Add('Family');
        Add('Friend');
        Add('Other');
      end;
    end

    // friend/family
    else
    if cbLeadcategory.Text = 'Friend/Family' then
    begin
      with cbLeadSource.Properties.Items do
      begin
        Add('Type Source Here');
      end;
    end

    // affiliates
    else
    if cbLeadCategory.Text = 'Affiliates' then
    begin
      with cbLeadSource.Properties.Items do
      begin
        Add('NARI');
        Add('KCMA');
        Add('NKBA');
        Add('HBA');
        Add('BIA');
        Add('ABC');
      end;
    end

    // other  (multiple categories...)
    else
    if cbLeadcategory.Text = 'Other' then
    begin
      cbLeadSource.Properties.Items.Add('Type Source Here');
    end

    // Past Projects
    else
    if cbLeadcategory.Text = 'Past Project' then
    begin
      cbLeadSource.Properties.Items.Add('Type Source Here');
    end

    // magazine source
    else
    if cbLeadCategory.Text = 'Magazine' then
    begin
      with cbLeadSource.Properties.Items do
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
      cbLeadSource.Properties.DropDownListStyle:= lsEditFixedList;
    end

    // signage source
    else
    if cbLeadCategory.Text = 'Signage' then
    begin
      with cbLeadSource.Properties.Items do
      begin
        Add('Building');
        Add('Truck');
        Add('Job Site Sign');
        Add('Hinge Plates');
      end;
      cbLeadSource.Properties.DropDownListStyle:= lsEditFixedList;
    end

    // built in campaign
    else
    if cbLeadCategory.Text = 'Built-in Campaign' then
    begin
      with cbLeadSource.Properties.Items do
      begin
        Add('Flyer/Touch-up Kit');
      end;
      cbLeadSource.Properties.DropDownListStyle:= lsEditFixedList;
    end

    // direct mail source
    else
    if cbLeadCategory.Text = 'Direct Mail' then
    begin
      with cbLeadSource.Properties.Items do
      begin
        Add('Green Brochure');
        Add('Calendar');
        Add('Newsletter');
        Add('Thank You Cards');
        Add('New Product Sell Sheets');
      end;
      cbLeadSource.Properties.DropDownListStyle:= lsEditFixedList;
    end

    // Website
    else
    if cbLeadCategory.Text = 'Website' then
    begin
      with cbLeadSource.Properties.Items do
      begin
        Add('Unknown');
        Add('PCT Website');
        Add('Google');
        Add('Yahoo');
        Add('Houzz');
      end;
      cbLeadSource.Properties.DropDownListStyle:= lsEditFixedList;
    end

    // Drive by Job Site & Permit Leads (both use city list)
    else
    if (cbLeadCategory.Text = 'Drive by Job Site') or
        (cbLeadCategory.Text = 'Permit Leads') then
    begin
      qryCity.Close;
      qryCity.Open;
      qryCity.First;
      while not qryCity.eof do
      begin
        cbLeadSource.Properties.Items.Add(qryCity.FieldByName('City').AsString);
        qryCity.Next;
      end;
      qryCity.Close;
      cbLeadSource.Properties.Items.Add('Unknown');
      cbLeadSource.Properties.DropDownListStyle:= lsEditFixedList;
    end

    // Contractor Signage
    else
    if cbLeadCategory.Text = 'Contractor Signage' then
    begin
      with cbLeadSource.Properties.Items do
      begin
        Add('Building');
        Add('Truck');
        Add('Website');
        Add('Business Cards');
        Add('Media');
      end;
      cbLeadSource.Properties.DropDownListStyle:= lsEditFixedList;
    end
  end;
end;

procedure TfrmLeadsInformation.cbLead_TypePropertiesCloseUp(Sender: TObject);
begin
  if cbLeadtype.Text = '' then Exit;

  cbLeadCategory.Properties.Items.Clear;
  cbLeadSource.Properties.Items.Clear;

  // referrals
  if cbLeadType.Text = 'Referral' then
    with cbLeadcategory.Properties.Items do
    begin
      Add('Contractor');
      Add('Designer');
      Add('Developer');
      Add('Trade Partner');
      Add('Job Owner');
      Add('Employee');
      Add('Friend/Family');
      Add('Name Change');
      Add('Other');
    end
  // marketing
  else
  if cbLeadtype.Text = 'Marketing'  then
    with cbLeadcategory.Properties.Items do
    begin
      Add('Affiliates');
      Add('Magazine');
      Add('Signage');
      Add('Direct Mail');
      Add('Website');
      Add('Built-in Campaign');
      Add('Other');
    end
  // prospecting
  else
  if cbLeadType.Text = 'Prospecting' then
    with cbLeadcategory.Properties.Items do
    begin
      Add('Affiliates');
      Add('Drive by Job Site');
      Add('Permit Leads');
      Add('Website');
      Add('Contractor Signage');
      Add('Past Project');
      Add('Other');
    end
  // other
  else
  if cbLeadType.Text = 'Other' then
    with cbLeadcategory.Properties.Items do
    begin
      Add('Type Source Here');
    end;
end;

procedure TfrmLeadsInformation.FormShow(Sender: TObject);
begin
  datContractor.Close;
  datContractor.Parameters.ParamByName('ID').Value := FContractorID;
  datContractor.Open;

  edtLoggedInBy.Enabled := False;
  edtLogInDate.Enabled := False;

  if FIsAdmin then
  begin
    cbLeadType.Style.Color := clWhite;
    cbLeadType.Enabled := True;
    cbLeadCategory.Style.Color := clWhite;
    cbLeadCategory.Enabled := True;
    edLeadProvider.Style.Color := clWhite;
    edLeadProvider.Enabled := True;
    cbLeadSource.Style.Color := clWhite;
    cbLeadSource.Enabled := True;
  end
  else
  begin
    cbLeadType.Enabled := False;
    cbLeadCategory.Enabled := False;
    edLeadProvider.Enabled := False;
    cbLeadSource.Enabled := False;
  end;
end;

procedure TfrmLeadsInformation.SetContractorID(const Value: integer);
begin
  FContractorID := Value;
end;

procedure TfrmLeadsInformation.SetIsAdmin(const Value: boolean);
begin
  FIsAdmin := Value;
end;

end.
