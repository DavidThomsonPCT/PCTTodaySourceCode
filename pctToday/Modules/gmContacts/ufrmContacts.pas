unit ufrmContacts;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, Data.DB, Data.Win.ADODB, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxCurrencyEdit, cxTextEdit, cxDBEdit, Vcl.StdCtrls, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, Vcl.Menus, cxMaskEdit, cxDropDownEdit,
  cxImageComboBox, cxPC, cxCalendar, cxBlobEdit, cxHyperLinkEdit,
  JvComponentBase, JvCreateProcess, dxScrollbarAnnotations, dxBarBuiltInMenu,
  dxUIAClasses;

type
  TfrmContacts = class(TForm)
    qryJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    qryJobContacts: TADODataSet;
    dsJobContacts: TDataSource;
    updJobRole: TADOCommand;
    pmClearContacts: TPopupMenu;
    Clear1: TMenuItem;
    cxLookAndFeelController1: TcxLookAndFeelController;
    qryBusinessInfo: TADODataSet;
    dsBusinessInfo: TDataSource;
    qryBusinessList: TADODataSet;
    cxPageControl1: TcxPageControl;
    tsJobs: TcxTabSheet;
    tsBusiness: TcxTabSheet;
    pnlJobInfo: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    cxDBTextEdit2: TcxDBTextEdit;
    cxDBTextEdit3: TcxDBTextEdit;
    cxDBTextEdit4: TcxDBTextEdit;
    edtJobID: TcxCurrencyEdit;
    Button1: TButton;
    pnlJobContacts: TJvCaptionPanel;
    grdJobContacts: TcxGrid;
    tvJobContacts: TcxGridDBTableView;
    tvJobContactsJobID: TcxGridDBColumn;
    tvJobContactsID: TcxGridDBColumn;
    tvJobContactsRoleType: TcxGridDBColumn;
    tvJobContactsFirst_Name: TcxGridDBColumn;
    tvJobContactsLast_Name: TcxGridDBColumn;
    tvJobContactsPhone: TcxGridDBColumn;
    tvJobContactsCell: TcxGridDBColumn;
    tvJobContactsEmail: TcxGridDBColumn;
    tvJobContactsName: TcxGridDBColumn;
    tvJobContactsTitle: TcxGridDBColumn;
    tvJobContactsSort: TcxGridDBColumn;
    lvJobContacts: TcxGridLevel;
    pnlSelectBusiness: TJvCaptionPanel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    cxDBTextEdit5: TcxDBTextEdit;
    cxDBTextEdit6: TcxDBTextEdit;
    cxDBTextEdit7: TcxDBTextEdit;
    cxDBTextEdit8: TcxDBTextEdit;
    cxDBTextEdit9: TcxDBTextEdit;
    cxDBTextEdit10: TcxDBTextEdit;
    cxDBTextEdit11: TcxDBTextEdit;
    cbBusiness: TcxImageComboBox;
    JvCaptionPanel2: TJvCaptionPanel;
    qryBusinessContacts: TADODataSet;
    dsBusinessContacts: TDataSource;
    grdBusinessContacts: TcxGrid;
    tvBusinessContacts: TcxGridDBTableView;
    tvBusinessContactsID: TcxGridDBColumn;
    tvBusinessContactsContractorID: TcxGridDBColumn;
    tvBusinessContactsVendorID: TcxGridDBColumn;
    tvBusinessContactsJobNum: TcxGridDBColumn;
    tvBusinessContactsCustomer_Type: TcxGridDBColumn;
    tvBusinessContactsContact_Type: TcxGridDBColumn;
    tvBusinessContactsTrade: TcxGridDBColumn;
    tvBusinessContactsCompany_Name: TcxGridDBColumn;
    tvBusinessContactsSalutation: TcxGridDBColumn;
    tvBusinessContactsName: TcxGridDBColumn;
    tvBusinessContactsFirst_Name: TcxGridDBColumn;
    tvBusinessContactsLast_Name: TcxGridDBColumn;
    tvBusinessContactsTitle: TcxGridDBColumn;
    tvBusinessContactsPhone: TcxGridDBColumn;
    tvBusinessContactsPhone_ext: TcxGridDBColumn;
    tvBusinessContactsCell: TcxGridDBColumn;
    tvBusinessContactsHomePhone: TcxGridDBColumn;
    tvBusinessContactsFax: TcxGridDBColumn;
    tvBusinessContactsEmail: TcxGridDBColumn;
    tvBusinessContactsStreet_Number: TcxGridDBColumn;
    tvBusinessContactsStreet_Name: TcxGridDBColumn;
    tvBusinessContactsAddress2: TcxGridDBColumn;
    tvBusinessContactsCity: TcxGridDBColumn;
    tvBusinessContactsState: TcxGridDBColumn;
    tvBusinessContactsZip: TcxGridDBColumn;
    tvBusinessContactsLogin_Date: TcxGridDBColumn;
    tvBusinessContactsLogin_By: TcxGridDBColumn;
    tvBusinessContactsStage: TcxGridDBColumn;
    tvBusinessContactsCloseBy: TcxGridDBColumn;
    tvBusinessContactsCloseDate: TcxGridDBColumn;
    tvBusinessContactsCloseMemo: TcxGridDBColumn;
    lvBusinessContacts: TcxGridLevel;
    pmEditContact: TPopupMenu;
    EditContact1: TMenuItem;
    jvExecuteApp: TJvCreateProcess;
    btnAdmin: TButton;
    edtJobNum: TEdit;
    cbPart: TcxComboBox;
    qryJobNum: TADODataSet;
    qryJobIDJobNumPart: TADODataSet;
    qryParts: TADODataSet;
    qryJobIDJobNum: TADODataSet;
    procedure Button1Click(Sender: TObject);
    procedure tvJobContactsDblClick(Sender: TObject);
    procedure tvJobContactsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure qryJobInfoAfterOpen(DataSet: TDataSet);
    procedure Clear1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbBusinessPropertiesCloseUp(Sender: TObject);
    procedure tvBusinessContactsDblClick(Sender: TObject);
    procedure tvBusinessContactsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure EditContact1Click(Sender: TObject);
    procedure btnAdminClick(Sender: TObject);
    procedure edtJobNumKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbPartPropertiesCloseUp(Sender: TObject);
    procedure edtJobNumEnter(Sender: TObject);
  private
    { Private declarations }
    FBusinessID, FJobID, FJobNumber: Integer;
    FUserID: String;
    FIsAdmin: Boolean;
    procedure ExecuteApp(sAppName, sPath: String);
    procedure GetBusinessInfo(const aID: integer);
    procedure GetBusinessContacts(const aContractorID: integer);
    procedure GetJobInfo(const aJobID: integer);
    procedure GetJobContacts(const aJobID: integer);
    procedure PopulateBusinessList;
    procedure UpdateJobRole(const aRole: String; const aJobID: integer);
    procedure GetJobID(const aJobNum: String); overload;
    procedure GetJobID(const aJobNum, aPart: String); overload;
  public
    { Public declarations }
  end;

var
  frmContacts: TfrmContacts;

implementation

{$R *.dfm}

uses udmJobContacts, ufrmJobContactList, ufrmContactCRUD;

procedure TfrmContacts.btnAdminClick(Sender: TObject);
begin
  if FIsAdmin then
  begin
    btnAdmin.Caption := 'Admin Off';
    FisAdmin := False;
  end
  else
  begin
    btnAdmin.Caption := 'Admin On';
    FisAdmin := True;
  end;
end;

procedure TfrmContacts.Button1Click(Sender: TObject);
begin
  GetJobInfo(Round(edtJobID.Value));
  GetJobContacts(Round(edtJobID.Value));
end;

procedure TfrmContacts.cbBusinessPropertiesCloseUp(Sender: TObject);
begin
  FBusinessID := cbBusiness.Properties.Items[cbBusiness.ItemIndex].Value;
  GetBusinessInfo(FBusinessID);
  GetBusinessContacts(FBusinessID);
end;

procedure TfrmContacts.cbPartPropertiesCloseUp(Sender: TObject);
begin
  GetJobID(edtJobNum.Text, cbPart.Text);
end;

procedure TfrmContacts.Clear1Click(Sender: TObject);
var
  iRecordID : integer;
  sJobID, sContactID, sRole: String;
begin
  iRecordID := tvJobContacts.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsJobID.Index));
  sRole := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsRoleType.Index));
  UpdateJobRole(sRole, FJobID);
  GetJobInfo(FJobID);
  GetJobContacts(FJobID);
end;

procedure TfrmContacts.EditContact1Click(Sender: TObject);
var
  iRecordID : integer;
  sRole, sContactID: String;
  SelectedContactID: integer;
  frmContactCRUD: TfrmContactCRUD;
  FContactID :integer;
begin
  Screen.Cursor := crHourGlass;

  iRecordID := tvBusinessContacts.Controller.SelectedRecords[0].RecordIndex;
  sContactID := VarToStr(tvBusinessContacts.DataController.GetValue(iRecordID, tvBusinessContactsID.Index));
  FContactID := StrToIntDef(sContactID,0);
  sRole := 'Business';

  try
    frmContactCRUD := TfrmContactCRUD.Create(self);
    frmContactCRUD.JobNumber := -1;
    frmContactCRUD.JobID := -1;
    frmContactCRUD.ContractorID := FBusinessID;
    frmContactCRUD.ContactID := FContactID;
    frmContactCRUD.UserID := FUserID;
    frmContactCRUD.ShowModal;
    FContactID := frmContactCRUD.ContactID;
  finally
    frmContactCRUD.Release;
    GetBusinessContacts(FBusinessID);
    if FContactID > 0 then
    begin
      qryBusinessContacts.Locate('ID',FContactID,[]);
    end;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmContacts.edtJobNumEnter(Sender: TObject);
begin
  cbPart.Properties.Items.Clear;
  cbPart.Text := '';
  cbPart.Enabled := False;
end;

procedure TfrmContacts.edtJobNumKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    GetJobID(edtJobNum.Text);
  end;
end;

procedure TfrmContacts.ExecuteApp(sAppName, sPath: String);
var
  sCommandLine: String;
begin
  with jvExecuteApp do
  begin
    Application.ProcessMessages;
    if sCommandLine = '' then sCommandLine := sAppName;

    if UpperCase(sPath) <> UpperCase(ExtractFilePath(sCommandLine)) then
      jvExecuteApp.CommandLine      := sPath + '\' + sCommandLine
    else
    jvExecuteApp.CommandLine := sCommandLine;

    jvExecuteApp.CurrentDirectory := sPath;
    jvExecuteApp.WaitForTerminate := False;
    jvExecuteApp.Run;
    Application.ProcessMessages;
  end;
end;

procedure TfrmContacts.FormShow(Sender: TObject);
begin
  cxPageControl1.HideTabs:= True;

  FUserID := 'Test';
  PopulateBusinessList;
  FIsAdmin := False;

  tvBusinessContacts.DataController.Filter.BeginUpdate;
  try
    tvBusinessContacts.DataController.Filter.Root.Clear;
    tvBusinessContacts.DataController.Filter.Root.AddItem
          (tvBusinessContactsCloseDate, foEqual, NULL,'NULL');
  finally
    tvBusinessContacts.DataController.Filter.Active := True;
    tvBusinessContacts.DataController.Filter.EndUpdate;
  end;
end;

procedure TfrmContacts.GetBusinessContacts(const aContractorID: integer);
begin
  Screen.Cursor := crSQLWait;
  qryBusinessContacts.Close;
  qryBusinessContacts.Parameters.ParamByName('ContractorID').Value := aContractorID;
  qryBusinessContacts.Open;
  tvBusinessContacts.DataController.Groups.FullExpand;
  Screen.Cursor := crDefault;
end;

procedure TfrmContacts.GetBusinessInfo(const aID: integer);
begin
  Screen.Cursor := crSQLWait;
  qryBusinessInfo.Close;
  qryBusinessInfo.Parameters.ParamByName('ID').Value := aID;
  qryBusinessInfo.Open;
  Screen.Cursor := crDefault;
end;

procedure TfrmContacts.GetJobContacts(const aJobID: integer);
begin
  qryJobContacts.Close;
  qryJobContacts.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobContacts.Open;
end;

procedure TfrmContacts.GetJobID(const aJobNum: String);
begin
  qryJobNum.Close;
  qryJobNum.Parameters.ParamByName('JobNum').Value := aJobNum;
  qryJobNum.Open;
  if (qryJobNum.RecordCount = 1) and (qryJobNum.FieldByName('RecCount').AsInteger = 1) then
  begin
    qryJobIDJobNum.Close;
    qryJobIDJobNum.Parameters.ParamByName('JobNum').Value := aJobNum;
    qryJobIDJobNum.Open;
    if qryJobIDJobNum.RecordCount = 1 then edtJobID.Text := qryJobIDJobNum.FieldByName('ID').AsString;
    qryJobIDJobNum.Close;
    qryJobNum.Close;
    edtJobID.SetFocus;
    GetJobInfo(Round(edtJobID.Value));
    GetJobContacts(Round(edtJobID.Value));
    Exit;
  end
  else
  begin
    qryParts.Close;
    qryParts.Parameters.ParamByName('JobNum').Value := aJobNum;
    qryParts.Open;
    while not qryParts.eof do
    begin
      cbPart.Properties.Items.Add(qryParts.FieldByName('Part').AsString);
      qryParts.Next;
    end;
    cbPart.ItemIndex := 0;
    qryParts.Close;
    cbPart.Enabled := True;
  end;
end;

procedure TfrmContacts.GetJobID(const aJobNum, aPart: String);
begin
  qryJobIDJobNumPart.Close;
  qryJobIDJobNumPart.Parameters.ParamByName('JobNum').Value := aJobNum;
  qryJobIDJobNumPart.Parameters.ParamByName('Part').Value := aPart;
  qryJobIDJobNumPart.Open;
  if qryJobIDJobNumPart.RecordCount = 1 then
  begin
    edtJobID.Text := qryJobIDJobNumPart.FieldByName('ID').AsString;
    GetJobInfo(Round(edtJobID.Value));
    GetJobContacts(Round(edtJobID.Value));
  end;
  qryJobIDJobNumPart.Close;
  qryJobNum.Close;
  edtJobID.SetFocus;
end;

procedure TfrmContacts.GetJobInfo(const aJobID: integer);
begin
  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobInfo.Open;
end;

procedure TfrmContacts.PopulateBusinessList;
begin
  Screen.Cursor := crHourGlass;
  try
    qryBusinessList.Close;
    qryBusinessList.Open;
    while not qryBusinessList.eof do
    begin
      with cbBusiness.Properties.Items.Add do
      begin
        Value := qryBusinessList.FieldByName('ID').AsString;
        Description := qryBusinessList.FieldByName('Name').AsString;
      end;
      qryBusinessList.Next;
    end;
  finally
    qryBusinessList.Close;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmContacts.qryJobInfoAfterOpen(DataSet: TDataSet);
begin
  FJobID := DataSet.FieldByName('ID').AsInteger;
  FJobNumber := DataSet.FieldByName('JobNum').AsInteger;
end;

procedure TfrmContacts.tvBusinessContactsDblClick(Sender: TObject);
var
  sRole: String;
  SelectedContactID: integer;
  frmContactCRUD: TfrmContactCRUD;
  FContactID :integer;
begin
  Screen.Cursor := crHourGlass;
  sRole := 'Business';
  try
    frmContactCRUD := TfrmContactCRUD.Create(self);
    frmContactCRUD.JobNumber := -1;
    frmContactCRUD.JobID := -1;
    frmContactCRUD.ContractorID := FBusinessID;
    frmContactCRUD.ContactID := -1;
    frmContactCRUD.UserID := FUserID;
    frmContactCRUD.ShowModal;
    FContactID := frmContactCRUD.ContactID;
  finally
    frmContactCRUD.Release;
    GetBusinessContacts(FBusinessID);
    if FContactID > 0 then
    begin
      qryBusinessContacts.Locate('ID',FContactID,[]);
    end;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmContacts.tvBusinessContactsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmContacts.tvJobContactsDblClick(Sender: TObject);
var
  iRecordID : integer;
  sRole, sContact, LOCAL_APP_FOLDER: String;
  frmJobContactList : TfrmJobContactList;
begin
  Screen.Cursor := crHourGlass;
  LOCAL_APP_FOLDER   := '.\modules\';
  iRecordID := tvJobContacts.Controller.SelectedRecords[0].RecordIndex;
  sRole := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsRoleType.Index));
  sContact := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsID.Index));

  frmJobContactList := TfrmJobContactList.Create(self);
  try
    frmJobContactList.JobID := FJobID;
    frmJobContactList.Role := sRole;
    frmJobContactList.UserID := FUserID;
    frmJobContactList.SelectedContactID := StrToIntDef(sContact,-1);
    frmJobContactList.ShowModal;
  finally
    frmJobContactList.Release;
  end;

  GetJobInfo(FJobID);
  GetJobContacts(FJobID);
  Screen.Cursor := crDefault;
end;

procedure TfrmContacts.tvJobContactsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmContacts.UpdateJobRole(const aRole: String; const aJobID: integer);
var
  SQL : String;
begin
  SQL :=
    'UPDATE PCJobData SET Role_'+StringReplace(aRole,' ','_',[rfReplaceAll])+' = NULL WHERE ID = '+IntToStr(aJobID);

  updJobRole.CommandText := SQL;
  updJobRole.Execute;
end;

end.
