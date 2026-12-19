unit ufrmNewBusiness;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls,
  Vcl.ToolWin, Vcl.ExtCtrls, System.Actions, Vcl.ActnList, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  Vcl.StdCtrls, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, System.StrUtils, cxSpinEdit, cxDBEdit, cxCheckBox,
  cxCurrencyEdit, System.UITypes, ShellAPI, cxMemo, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Data.DB, dxUIAClasses;

type
  TfrmNewBusiness = class(TForm)
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    dsContractor: TDataSource;
    dsCities: TDataSource;
    pnlNewBusiness: TJvCaptionPanel;
    Label2: TLabel;
    edtName: TcxDBTextEdit;
    Label3: TLabel;
    edtOwner: TcxDBTextEdit;
    Label4: TLabel;
    edtStreetNumber: TcxDBTextEdit;
    Label5: TLabel;
    edtStreetName: TcxDBTextEdit;
    Label6: TLabel;
    edtAddress2: TcxDBTextEdit;
    Label7: TLabel;
    Label8: TLabel;
    edtState: TcxDBTextEdit;
    Label9: TLabel;
    edtZip: TcxDBTextEdit;
    Label10: TLabel;
    Label15: TLabel;
    edtLicenseNumber: TcxDBCurrencyEdit;
    cbCity: TcxDBLookupComboBox;
    chkBClassLicense: TcxDBCheckBox;
    chkLicenseActive: TcxDBCheckBox;
    gbLeads: TGroupBox;
    Label11: TLabel;
    lblLead_Provider: TLabel;
    edLeadProvider: TcxDBTextEdit;
    lblLead_Category: TLabel;
    lblLead_Source: TLabel;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    btnStateLicense: TToolButton;
    Label12: TLabel;
    edtEmail: TcxDBTextEdit;
    Label13: TLabel;
    edtWebSite: TcxDBTextEdit;
    Label14: TLabel;
    cbBusinessType: TcxDBLookupComboBox;
    dsBusinessType: TDataSource;
    dsLeadTypes: TDataSource;
    dsLeadCategories: TDataSource;
    dsLeadSources: TDataSource;
    cbLeadType: TcxDBLookupComboBox;
    cbLeadCategory: TcxDBLookupComboBox;
    cbLeadSource: TcxDBLookupComboBox;
    cbOpenClosed: TcxDBLookupComboBox;
    Label1: TLabel;
    dsStatus: TDataSource;
    edtPhone: TcxDBMaskEdit;
    Label16: TLabel;
    mLead_Comments: TcxDBMemo;
    qryCities: TFDQuery;
    qryStatus: TFDQuery;
    qryBusinessType: TFDQuery;
    qryLeadTypes: TFDQuery;
    qryLeadCategories: TFDQuery;
    qryLeadSources: TFDQuery;
    datContractor: TFDQuery;
    qryEmailWebSite: TFDQuery;
    InsChangelogOpenClosed: TFDCommand;
    InsChangelogBusinessType: TFDCommand;
    qryContractorName: TFDQuery;
    qryJobs: TFDQuery;
    qryMasterlistExists: TFDQuery;
    qryCSLB: TFDQuery;
    qryLeadsContacts: TFDQuery;
    qryCity: TFDQuery;
    qryContractorExists: TFDQuery;
    updPermit: TFDCommand;
    procedure acCancelExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure FormShow(Sender: TObject);
    procedure edtCustomerTypePropertiesCloseUp(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datContractorBeforePost(DataSet: TDataSet);
    procedure btnStateLicenseClick(Sender: TObject);
    function ProperCase(const aInput: String): string;
    procedure datContractorNewRecord(DataSet: TDataSet);
    procedure datContractorAfterPost(DataSet: TDataSet);
    procedure edtLicenseNumberKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtLicenseNumberExit(Sender: TObject);
    procedure cbBusinessTypePropertiesChange(Sender: TObject);
    procedure edtNamePropertiesChange(Sender: TObject);
    procedure edtStreetNumberPropertiesChange(Sender: TObject);
    procedure edtStreetNamePropertiesChange(Sender: TObject);
    procedure cbCityPropertiesChange(Sender: TObject);
    procedure edLeadProviderPropertiesChange(Sender: TObject);
    procedure cbLeadTypePropertiesChange(Sender: TObject);
    procedure cbLeadCategoryPropertiesChange(Sender: TObject);
    procedure cbLeadSourcePropertiesChange(Sender: TObject);
    procedure cbOpenClosedIDPropertiesChange(Sender: TObject);
  private
    { Private declarations }
    FContractorID: integer;
    FContractorName: String;
    FUserID: String;
    FPermitID: integer;
    FCallingApp: String;
    function ContractorExists(const aLicenseNumber: String): boolean;
    function MasterlistExists(const aLicenseNumber: String): boolean;
    procedure ValidateLicenseNumber;
    procedure GetEmailWebSite(const aLicenseNumber: String);
    function GetLicenseSite(const aLicenseNumber: String): String;
  public
    { Public declarations }
    property ContractorID: integer read FContractorID write FContractorID;
    property ContractorName: String read FContractorName write FContractorName;
    property UserID: String read FUserID write FUserID;
    property PermitID: integer read FPermitID write FPermitID;
    property CallingApp: String read FCallingApp write FCallingApp;
  end;

var
  frmNewBusiness: TfrmNewBusiness;

implementation

{$R *.dfm}

uses udmAccountManager;

procedure TfrmNewBusiness.acCancelExecute(Sender: TObject);
begin
  FContractorID := 0;
  datContractor.Cancel;
end;

procedure TfrmNewBusiness.acSaveExecute(Sender: TObject);
begin
  if datContractor.State in [dsinsert, dsEdit] then datContractor.Post;
end;

procedure TfrmNewBusiness.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datContractor.Active and (datContractor.State in [dsInsert, dsEdit]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmNewBusiness.cbBusinessTypePropertiesChange(Sender: TObject);
begin
  if Length(cbBusinessType.Text) = 0 then
    cbBusinessType.Style.Color := $00B3B3FF
  else
    cbBusinessType.Style.Color := clWindow;
end;

procedure TfrmNewBusiness.cbCityPropertiesChange(Sender: TObject);
begin
  if Length(cbCity.Text) = 0 then
    cbCity.Style.Color := $00B3B3FF
  else
    cbCity.Style.Color := clWindow;
end;

procedure TfrmNewBusiness.cbLeadCategoryPropertiesChange(Sender: TObject);
begin
  if Length(cbLeadCategory.Text) = 0 then
    cbLeadCategory.Style.Color := $00B3B3FF
  else
    cbLeadCategory.Style.Color := clWindow;

  cbLeadSource.Text := '';
  qryLeadSources.Close;
  qryLeadSources.ParamByName('Category').Value := cbLeadCategory.Text;
  qryLeadSources.Open;
end;

procedure TfrmNewBusiness.cbLeadSourcePropertiesChange(Sender: TObject);
begin
  if Length((Sender AS TcxDBLookupComboBox).Text) = 0 then
    (Sender AS TcxDBLookupComboBox).Style.Color := $00B3B3FF
  else
    (Sender AS TcxDBLookupComboBox).Style.Color := clWindow;
end;

procedure TfrmNewBusiness.cbLeadTypePropertiesChange(Sender: TObject);
begin
  if Length(cbLeadType.Text) = 0 then
    cbLeadType.Style.Color := $00B3B3FF
  else
    cbLeadType.Style.Color := clWindow;

  cbLeadSource.Text := '';
  qryLeadCategories.Close;
  qryLeadCategories.ParamByName('TypeName').Value := cbLeadType.Text;
  qryLeadCategories.Open;
end;

procedure TfrmNewBusiness.cbOpenClosedIDPropertiesChange(Sender: TObject);
begin
  if Length(cbOpenClosed.Text) = 0 then
    cbOpenClosed.Style.Color := $00B3B3FF
  else
    cbOpenClosed.Style.Color := clWindow;
end;

function TfrmNewBusiness.ContractorExists(
  const aLicenseNumber: String): boolean;
begin
  qryContractorExists.Close;
  qryContractorExists.ParamByName('LicenseNumber').Value := aLicenseNumber;
  qryContractorExists.Open;
  Result := qryContractorExists.RecordCount > 0;
  qryContractorExists.Close;
end;

procedure TfrmNewBusiness.datContractorAfterPost(DataSet: TDataSet);
begin
  FContractorID := DataSet.FieldByName('ID').AsInteger;
  FContractorName := DataSet.FieldByName('Name').AsString;

  InsChangelogBusinessType.ParamByName('ContractorID').Value := FContractorID;
  InsChangelogBusinessType.ParamByName('BusinessType').Value := cbBusinessType.Text;
  InsChangelogBusinessType.ParamByName('UserID').Value := FUserID;
  InsChangelogBusinessType.Execute;

  InsChangelogOpenClosed.ParamByName('ContractorID').Value := FContractorID;
  InsChangelogOpenClosed.ParamByName('OpenClosed').Value := cbOpenClosed.Text;
  InsChangelogOpenClosed.ParamByName('UserID').Value := FUserID;
  InsChangelogOpenClosed.Execute;

  updPermit.ParamByName('ContractorID').AsInteger :=  FContractorID;
  updPermit.ParamByName('PermitID').AsInteger :=  FPermitID;
  updPermit.ParamByName('UserID').AsString :=  FUserID;
  updPermit.Execute();
end;

procedure TfrmNewBusiness.datContractorBeforePost(DataSet: TDataSet);
begin
  if Length(cbBusinessType.Text) = 0 then
  begin
    MessageDlg('Please select a Business Type.', mtError, [mbOK], 0);
    cbBusinessType.SetFocus;
    Abort;
  end;

  if ContainsText(cbBusinessType.Text, 'Contractor') then
  begin
    if Length(edtLicenseNumber.Text) = 0 then
    begin
      MessageDlg('Please enter a valid License Number.', mtError, [mbOK], 0);
      edtLicenseNumber.SetFocus;
      Abort;
    end;
  end;

  if Length(cbOpenClosed.Text) = 0 then
  begin
    MessageDlg('Please select a Business Status.', mtError, [mbOK], 0);
    cbOpenClosed.SetFocus;
    Abort;
  end;

  if Length(edtName.Text) = 0 then
  begin
    MessageDlg('Please enter a Business Name.', mtError, [mbOK], 0);
    edtName.SetFocus;
    Abort;
  end;

  if Length(edtStreetNumber.Text) = 0 then
  begin
    MessageDlg('Please enter a Street Number.', mtError, [mbOK], 0);
    edtStreetNumber.SetFocus;
    Abort;
  end;

  if Length(edtStreetName.Text) = 0 then
  begin
    MessageDlg('Please enter a Street Name.', mtError, [mbOK], 0);
    edtStreetName.SetFocus;
    Abort;
  end;

  if Length(cbCity.Text) = 0 then
  begin
    MessageDlg('Please select a City.', mtError, [mbOK], 0);
    cbCity.SetFocus;
    Abort;
  end;

  if Length(edLeadProvider.Text) = 0 then
  begin
    MessageDlg('Please enter a Lead Provider.', mtError, [mbOK], 0);
    edLeadProvider.SetFocus;
    Abort;
  end;

  if Length(cbLeadType.Text) = 0 then
  begin
    MessageDlg('Please select a Lead Type.', mtError, [mbOK], 0);
    cbLeadType.SetFocus;
    Abort;
  end;

  if Length(cbLeadCategory.Text) = 0 then
  begin
    MessageDlg('Please select a Lead Category.', mtError, [mbOK], 0);
    cbLeadCategory.SetFocus;
    Abort;
  end;

  if Length(cbLeadSource.Text) = 0 then
  begin
    MessageDlg('Please select a Lead Source.', mtError, [mbOK], 0);
    cbLeadSource.SetFocus;
    Abort;
  end;
end;

procedure TfrmNewBusiness.datContractorNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('State').AsString := 'CA';
  DataSet.FieldByName('LoggedInBy').AsString := FUserID;
  DataSet.FieldByName('LogInDate').AsDateTime := Now;
  DataSet.FieldByName('CreatedFrom').AsString := FCallingApp;
end;

procedure TfrmNewBusiness.edLeadProviderPropertiesChange(Sender: TObject);
begin
  if Length(edLeadProvider.Text) = 0 then
    edLeadProvider.Style.Color := $00B3B3FF
  else
    edLeadProvider.Style.Color := clWindow;
end;

procedure TfrmNewBusiness.edtCustomerTypePropertiesCloseUp(Sender: TObject);
begin
  edtLicenseNumber.Enabled := ContainsText(cbBusinessType.Text, 'Contractor');
  chkBClassLicense.Enabled := ContainsText(cbBusinessType.Text, 'Contractor');
  chkLicenseActive.Enabled := ContainsText(cbBusinessType.Text, 'Contractor');

  if edtLicenseNumber.Enabled then
    edtLicenseNumber.Style.Color := $00B3B3FF
  else
  begin
    edtLicenseNumber.Clear;
    edtLicenseNumber.Style.Color := clWindow;
  end;
end;

procedure TfrmNewBusiness.edtLicenseNumberExit(Sender: TObject);
begin
  if Length(edtLicenseNumber.Text) > 0 then ValidateLicenseNumber;
end;

procedure TfrmNewBusiness.edtLicenseNumberKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    if Length(edtLicenseNumber.Text) > 0 then ValidateLicenseNumber;
  end;
end;

procedure TfrmNewBusiness.edtNamePropertiesChange(Sender: TObject);
begin
  if Length(edtName.Text) = 0 then
    edtName.Style.Color := $00B3B3FF
  else
    edtName.Style.Color := clWindow;
end;

procedure TfrmNewBusiness.edtStreetNamePropertiesChange(Sender: TObject);
begin
  if Length(edtStreetName.Text) = 0 then
    edtStreetName.Style.Color := $00B3B3FF
  else
    edtStreetName.Style.Color := clWindow;
end;

procedure TfrmNewBusiness.edtStreetNumberPropertiesChange(Sender: TObject);
begin
  if Length(edtStreetNumber.Text) = 0 then
    edtStreetNumber.Style.Color := $00B3B3FF
  else
    edtStreetNumber.Style.Color := clWindow;
end;

procedure TfrmNewBusiness.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datContractor.State in [dsinsert, dsEdit] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datContractor.Post
    else
      datContractor.Cancel;
  end;
end;

procedure TfrmNewBusiness.FormShow(Sender: TObject);
begin
  FContractorID := 0;
  FContractorName := '';

  qryCities.Close;
  qryCities.Open;

  qryStatus.Close;
  qryStatus.Open;

  qryBusinessType.Close;
  qryBusinessType.Open;

  qryLeadTypes.Close;
  qryLeadTypes.Open;

  qryLeadCategories.Close;
  qryLeadCategories.Open;

  qryLeadSources.Close;
  qryLeadSources.Open;

  datContractor.Close;
  datContractor.ParamByName('ContractorID').Value := FContractorID;
  datContractor.Open;
  if datContractor.RecordCount = 0 then datContractor.Insert;

  edtLicenseNumber.Enabled := ContainsText(cbBusinessType.Text, 'Contractor');
  chkBClassLicense.Enabled := ContainsText(cbBusinessType.Text, 'Contractor');
  chkLicenseActive.Enabled := ContainsText(cbBusinessType.Text, 'Contractor');
end;

procedure TfrmNewBusiness.GetEmailWebSite(const aLicenseNumber: String);
begin
  qryEmailWebSite.Close;
  qryEmailWebSite.ParamByName('LicenseNumber').Value := aLicenseNumber;
  qryEmailWebSite.Open;
  if qryEmailWebSite.RecordCount = 1 then
  begin
    if not(datContractor.State in [dsinsert, dsEdit]) then datContractor.Edit;
    datContractor.FieldByName('Email').AsString := qryEmailWebSite.FieldByName('Email').AsString;
    datContractor.FieldByName('Web_Site').AsString := qryEmailWebSite.FieldByName('webSite').AsString;
  end;
  qryEmailWebSite.Close;
end;

function TfrmNewBusiness.GetLicenseSite(const aLicenseNumber: String): String;
begin
  Result := '';
  if Length(aLicenseNumber) = 0 then
  begin
    qryCSLB.Close;
    qryCSLB.ParamByName('Name').Value := 'LicenseSite';
    qryCSLB.Open;
    if (qryCSLB.RecordCount = 1) and (Length(qrycslb.FieldByName('Value').AsString) > 0) then
      Result := qrycslb.FieldByName('Value').AsString;
    qryCSLB.Close;
  end
  else
  begin
    qryCSLB.Close;
    qryCSLB.ParamByName('Name').Value := 'LicenseSiteLicenseNumber';
    qryCSLB.Open;
    if (qryCSLB.RecordCount = 1) and (Length(qrycslb.FieldByName('Value').AsString) > 0) then
      Result := qrycslb.FieldByName('Value').AsString+aLicenseNumber ;
    qryCSLB.Close;
  end;
end;

function TfrmNewBusiness.MasterlistExists(
  const aLicenseNumber: String): boolean;
begin
  qryMasterlistExists.Close;
  qryMasterlistExists.ParamByName('LicenseNumber').Value := aLicenseNumber;
  qryMasterlistExists.Open;
  Result :=  qryMasterlistExists.RecordCount = 1;
//  qryMasterlistExists.Close;
end;

function TfrmNewBusiness.ProperCase(const aInput: String): string;
var
  i:integer;
  t, sInput: string;
begin
  sInput := aInput;
   for i:=2 to Length(aInput) do
   begin
     if (sInput[i-1] in [' ']) then
     begin
       sInput[i] := UpCase(sInput[i]);
     end
     else
     begin
       t := LowerCase(sInput[i]);
       sInput[i] :=t [1];
     end;
   end;
   Result:=sInput;
end;

procedure TfrmNewBusiness.ValidateLicenseNumber;
begin
  if ContractorExists(edtLicenseNumber.Text) then
    MessageDlg('Contractor already exists with this License #.', mtError, [mbOK], 0)
  else
  begin
    if MasterlistExists(edtLicenseNumber.Text) then
    begin
      if qryMasterlistExists.FieldByName('BClassLicense').AsBoolean then
      begin
//        MessageDlg('Contractor found in State Masterlist.', mtInformation, [mbOK], 0);
        datContractor.FieldByName('Name').AsString := qryMasterlistExists.FieldByName('BusinessName').AsString;
        datContractor.FieldByName('Street_Name').AsString := qryMasterlistExists.FieldByName('MailingAddress').AsString;
        datContractor.FieldByName('City').AsString := qryMasterlistExists.FieldByName('City').AsString;
        datContractor.FieldByName('State').AsString := qryMasterlistExists.FieldByName('State').AsString;
        datContractor.FieldByName('Zip').AsString := qryMasterlistExists.FieldByName('Zipcode').AsString;
        datContractor.FieldByName('Phone').AsString := qryMasterlistExists.FieldByName('BusinessPhone').AsString;
        datContractor.FieldByName('BClassLicense').AsBoolean:= qryMasterlistExists.FieldByName('BClassLicense').AsBoolean;
        datContractor.FieldByName('LicenseActive').AsBoolean:= True;
        GetEmailWebSite(edtLicenseNumber.Text);
      end
      else
      begin
        MessageDlg('Contractor is not B Classification.', mtInformation, [mbOK], 0);
        edtLicenseNumber.SetFocus;
      end;
    end;
  end;
end;

procedure TfrmNewBusiness.btnStateLicenseClick(Sender: TObject);
var
  URL: String;
begin
  edtLicenseNumber.SelectAll;
  edtLicenseNumber.CopyToClipboard;

  URL := GetLicenseSite(edtLicenseNumber.Text);

  ShellExecute(self.WindowHandle, 'open',
    PChar(URL), nil, nil, SW_SHOWNORMAL);
end;

end.
