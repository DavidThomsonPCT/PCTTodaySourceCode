unit ufrmAssignRole;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MSSQL,
  FireDAC.Phys.MSSQLDef, FireDAC.VCLUI.Wait, FireDAC.Stan.Param, FireDAC.DatS,
  FireDAC.DApt.Intf, FireDAC.DApt, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, cxDBEdit, cxLabel,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.StdCtrls,
  Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxHyperLinkEdit, cxCalendar, cxBlobEdit,
  cxCheckBox, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, Vcl.Menus,
  System.UITypes, System.Actions, Vcl.ActnList, System.ImageList, Vcl.ImgList,
  cxImageList, Vcl.ComCtrls, Vcl.ToolWin, cxButtons, dxScreenTip, dxCustomHint,
  cxHint, System.StrUtils;

type
  TfrmAssignRole = class(TForm)
    pnlJobInfo: TJvCaptionPanel;
    GroupBox1: TGroupBox;
    qryJobInfo: TFDQuery;
    dsJobInfo: TDataSource;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    cxLabel6: TcxLabel;
    cxLabel7: TcxLabel;
    cxLabel8: TcxLabel;
    edtJobNum: TcxDBTextEdit;
    edtPart: TcxDBTextEdit;
    edtSalesInitial: TcxDBTextEdit;
    edtJobName: TcxDBTextEdit;
    edtJobLocation: TcxDBTextEdit;
    edtContractor: TcxDBTextEdit;
    edtArchitect: TcxDBTextEdit;
    edtDesigner: TcxDBTextEdit;
    datJobRoles: TFDQuery;
    cxLabel9: TcxLabel;
    cxLabel10: TcxLabel;
    cxLabel11: TcxLabel;
    cxLabel12: TcxLabel;
    cxLabel13: TcxLabel;
    cxLabel14: TcxLabel;
    cxLabel15: TcxLabel;
    cxLabel16: TcxLabel;
    cxLabel17: TcxLabel;
    dsJobRoles: TDataSource;
    edtContractorRole: TcxDBTextEdit;
    edtBuyerRole: TcxDBTextEdit;
    edtOwnerRole: TcxDBTextEdit;
    edtOwner2Role: TcxDBTextEdit;
    edtBillingRole: TcxDBTextEdit;
    edtDesignerRole: TcxDBTextEdit;
    edtJobSupervisorRole: TcxDBTextEdit;
    edtCustomerServiceRole: TcxDBTextEdit;
    edtOtherRole: TcxDBTextEdit;
    pnlAssignRole: TJvCaptionPanel;
    grdContacts: TcxGrid;
    tvContacts: TcxGridDBTableView;
    tvContactsID: TcxGridDBColumn;
    tvContactsContractorID: TcxGridDBColumn;
    tvContactsVendorID: TcxGridDBColumn;
    tvContactsJobNum: TcxGridDBColumn;
    tvContactsCustomer_Type: TcxGridDBColumn;
    tvContactsContact_Type: TcxGridDBColumn;
    tvContactsTrade: TcxGridDBColumn;
    tvContactsCompany_Name: TcxGridDBColumn;
    tvContactsSalutation: TcxGridDBColumn;
    tvContactsName: TcxGridDBColumn;
    tvContactsFirst_Name: TcxGridDBColumn;
    tvContactsLast_Name: TcxGridDBColumn;
    tvContactsTitle: TcxGridDBColumn;
    tvContactsPhone: TcxGridDBColumn;
    tvContactsPhone_ext: TcxGridDBColumn;
    tvContactsCell: TcxGridDBColumn;
    tvContactsHomePhone: TcxGridDBColumn;
    tvContactsFax: TcxGridDBColumn;
    tvContactsEmail: TcxGridDBColumn;
    tvContactsStreet_Number: TcxGridDBColumn;
    tvContactsStreet_Name: TcxGridDBColumn;
    tvContactsAddress2: TcxGridDBColumn;
    tvContactsCity: TcxGridDBColumn;
    tvContactsState: TcxGridDBColumn;
    tvContactsZip: TcxGridDBColumn;
    tvContactsLogin_Date: TcxGridDBColumn;
    tvContactsLogin_By: TcxGridDBColumn;
    tvContactsStage: TcxGridDBColumn;
    tvContactsCloseBy: TcxGridDBColumn;
    tvContactsCloseDate: TcxGridDBColumn;
    tvContactsCloseMemo: TcxGridDBColumn;
    tvContactsJobNumber: TcxGridDBColumn;
    tvContactsBillingContact: TcxGridDBColumn;
    lvContacts: TcxGridLevel;
    qryContacts: TFDQuery;
    dsContacts: TDataSource;
    cxStyleRepository1: TcxStyleRepository;
    styOdd: TcxStyle;
    pmAssignRole: TPopupMenu;
    Contractor1: TMenuItem;
    Contractor2: TMenuItem;
    Owner1: TMenuItem;
    Owner2: TMenuItem;
    Billing1: TMenuItem;
    Billing2: TMenuItem;
    JobSupervisor1: TMenuItem;
    CustomerService1: TMenuItem;
    Other1: TMenuItem;
    updJobRole: TFDCommand;
    pnlToolBar: TPanel;
    qryRoles: TFDQuery;
    dsRoles: TDataSource;
    datJobRolesID: TFMTBCDField;
    datJobRolesRole_Buyer: TWideStringField;
    datJobRolesRole_Contractor: TWideStringField;
    datJobRolesRole_CustomerService: TWideStringField;
    datJobRolesRole_Designer: TWideStringField;
    datJobRolesRole_JobSuper: TWideStringField;
    datJobRolesRole_Other: TWideStringField;
    datJobRolesRole_Owner: TWideStringField;
    datJobRolesRole_Owner_2: TWideStringField;
    datJobRolesBuyerName: TStringField;
    datJobRolesContractorName: TStringField;
    datJobRolesCustomerServiceName: TStringField;
    datJobRolesDesignerName: TStringField;
    datJobRolesJobSuperName: TStringField;
    datJobRolesOtherName: TStringField;
    datJobRolesOwnerName: TStringField;
    datJobRolesOwner2Name: TStringField;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datJobRolesBillingContactID: TIntegerField;
    datJobRolesBillingName: TStringField;
    ToolBar1: TToolBar;
    btnSave: TToolButton;
    ToolButton2: TToolButton;
    btnCancel: TToolButton;
    btnClearContractor: TcxButton;
    btnClearBuyer: TcxButton;
    btnClearOwner: TcxButton;
    btnClearOwner2: TcxButton;
    btnClearBilling: TcxButton;
    btnClearDesigner: TcxButton;
    btnClearJobSuper: TcxButton;
    btnClearCustomerService: TcxButton;
    btnClearOther: TcxButton;
    btnAddContact: TButton;
    procedure FormShow(Sender: TObject);
    procedure tvContactsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvContactsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvContactsDblClick(Sender: TObject);
    procedure Contractor1Click(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure btnClearContractorClick(Sender: TObject);
    procedure qryJobInfoAfterOpen(DataSet: TDataSet);
    procedure btnAddContactClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FJobID, FJobNumber: integer;
    FContractorID, FArchitectID, FDesignerID: integer;
    //ARecord, AFirstRecord: TcxCustomGridRecord;
    //AMaxIndex, AMinIndex: Integer;
    FUserID: string;
    procedure AssignRole(aTag : integer);
    procedure ClearRole(aTag : integer);
    procedure NewContact(const aContractorID, aJobID, aJobNumber,
      aContactID: integer; const aBusinessType: String);
    procedure SaveJobRoles;
    procedure GetJobInfo(const aJobID: integer);
    procedure GetContacts(const aContractorID, aArchitectID, aDesignerID, aJobNumber: integer);
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmAssignRole: TfrmAssignRole;

implementation

{$R *.dfm}

uses udmContacts, ufrmContactCRUD, ufrmContactType;

procedure TfrmAssignRole.acCancelExecute(Sender: TObject);
begin
  if datJobRoles.State in [dsEdit, dsInsert] then datJobRoles.Post;
  datJobRoles.CancelUpdates;
end;

procedure TfrmAssignRole.acSaveExecute(Sender: TObject);
begin
  SaveJobRoles;
end;

procedure TfrmAssignRole.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datJobRoles.Active and ((datJobRoles.ChangeCount > 0) or (datJobRoles.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmAssignRole.AssignRole(aTag: integer);
var
  iRecordID, FContactID : integer;
  sCloseDate: String;
begin
  iRecordID := tvContacts.Controller.SelectedRecords[0].RecordIndex;
  FContactID := StrToIntDef(VarToStr(tvContacts.DataController.GetValue(iRecordID, tvContactsID.Index)),0);
  sCloseDate := VarToStr(tvContacts.DataController.GetValue(iRecordID, tvContactsCloseDate.Index));

  if Length(sCloseDate) = 0 then
  begin
    if not(datJobRoles.State IN [dsEdit, dsInsert]) then datJobRoles.Edit;

    case aTag of
      1: datJobRoles.FieldByName('Role_Contractor').AsInteger := FContactID;
      2: datJobRoles.FieldByName('Role_Buyer').AsInteger := FContactID;
      3: datJobRoles.FieldByName('Role_Owner').AsInteger := FContactID;
      4: datJobRoles.FieldByName('Role_Owner_2').AsInteger := FContactID;
      5: datJobRoles.FieldByName('BillingContactID').AsInteger := FContactID;
      6: datJobRoles.FieldByName('Role_Designer').AsInteger := FContactID;
      7: datJobRoles.FieldByName('Role_JobSuper').AsInteger := FContactID;
      8: datJobRoles.FieldByName('Role_CustomerService').AsInteger := FContactID;
      9: datJobRoles.FieldByName('Role_Other').AsInteger := FContactID;
    end;
    if not(datJobRoles.State IN [dsEdit, dsInsert]) then datJobRoles.Post;
  end
  else
  begin
    MessageDlg('Closed Contacts cannot be Assigned.', mtWarning, [mbOK], 0);
  end;
end;

procedure TfrmAssignRole.btnClearContractorClick(Sender: TObject);
begin
  ClearRole(TMenuItem(Sender).Tag);
end;

procedure TfrmAssignRole.btnAddContactClick(Sender: TObject);
var
  frmContactType: TfrmContactType;
  sContactType : string;
begin
  SaveJobRoles;
  frmContactType := TfrmContactType.Create(Self);
  try
    frmContactType.JobID := FJobID;
    if frmContactType.ShowModal = mrOK then
    begin
      sContactType := frmContactType.ContactType;
    end;
  finally
    frmContactType.Release;
  end;

  if ContainsText(sContactType,'Job') then NewContact(-1, FJobID, FJobNumber, -1, 'Job Contact')
  else
  if ContainsText(sContactType,'Contractor') then NewContact(FContractorID, FJobID, FJobNumber, -1, 'Contractor')
  else
  if ContainsText(sContactType,'Design') then NewContact(FDesignerID, FJobID, FJobNumber, -1, 'Designer')
  else
  if ContainsText(sContactType,'Architect') then NewContact(FArchitectID, FJobID, FJobNumber, -1, 'Architect')
  else
    MessageDlg('No Contact Type Selected.', mtInformation, [mbOK], 0);

  qryRoles.Close;
  qryRoles.Open();
end;

procedure TfrmAssignRole.ClearRole(aTag: integer);
begin
  if not(datJobRoles.State IN [dsEdit, dsInsert]) then datJobRoles.Edit;
  case aTag of
    1: datJobRoles.FieldByName('Role_Contractor').Clear;
    2: datJobRoles.FieldByName('Role_Buyer').Clear;
    3: datJobRoles.FieldByName('Role_Owner').Clear;
    4: datJobRoles.FieldByName('Role_Owner_2').Clear;
    5: datJobRoles.FieldByName('BillingContactID').Clear;
    6: datJobRoles.FieldByName('Role_Designer').Clear;
    7: datJobRoles.FieldByName('Role_JobSuper').Clear;
    8: datJobRoles.FieldByName('Role_CustomerService').Clear;
    9: datJobRoles.FieldByName('Role_Other').Clear;
  end;
  if not(datJobRoles.State IN [dsEdit, dsInsert]) then datJobRoles.Post;
end;

procedure TfrmAssignRole.Contractor1Click(Sender: TObject);
begin
  AssignRole(TMenuItem(Sender).Tag);
end;

procedure TfrmAssignRole.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datJobRoles.State in [dsEdit, dsinsert] then datJobRoles.Post;
  if datJobRoles.ChangeCount > 0 then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      SaveJobRoles;
    end;
  end;
end;

procedure TfrmAssignRole.FormShow(Sender: TObject);
begin
  qryRoles.Close;
  qryRoles.Open();

  datJobRoles.Close;
  datJobRoles.ParamByName('JobID').AsInteger := FJobID;
  datJobRoles.Open();

  GetJobInfo(FJobID);
  GetContacts(FContractorID, FArchitectID, FDesignerID, FJobNumber);

  tvContacts.DataController.Groups.FullExpand;
  tvContacts.DataController.Filter.BeginUpdate;
  try
    tvContacts.DataController.Filter.Root.Clear;
    tvContacts.DataController.Filter.Root.AddItem(tvContactsCloseDate, foEqual, NULL,'NULL');
  finally
    tvContacts.DataController.Filter.Active := True;
    tvContacts.DataController.Filter.EndUpdate;
  end;

  ToolBar1.SetFocus;
end;

procedure TfrmAssignRole.GetContacts(const aContractorID, aArchitectID,
  aDesignerID, aJobNumber: integer);
begin
  qryContacts.Close;
  qryContacts.ParamByName('ContractorID').AsInteger := FContractorID;
  qryContacts.ParamByName('ArchitectID').AsInteger := FArchitectID;
  qryContacts.ParamByName('DesignerID').AsInteger := FDesignerID;
  qryContacts.ParamByName('JobNumber').AsInteger := FJobNumber;
  qryContacts.Open();
end;

procedure TfrmAssignRole.GetJobInfo(const aJobID: integer);
begin
  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobID').AsInteger := aJobID;
  qryJobInfo.Open();
end;

procedure TfrmAssignRole.NewContact(const aContractorID, aJobID, aJobNumber,
  aContactID: integer; const aBusinessType: String);
var
  frmContactCRUD: TfrmContactCRUD;
  FContactID :integer;
begin
  FContactID := 0;
  Screen.Cursor := crHourGlass;
  frmContactCRUD := TfrmContactCRUD.Create(self);
  try
    frmContactCRUD.JobNumber := aJobNumber;
    frmContactCRUD.JobID := aJobID;
    frmContactCRUD.ContractorID := aContractorID;
    frmContactCRUD.ContactID := aContactID;
    frmContactCRUD.UserID := FUserID;
    frmContactCRUD.BusinessType := aBusinessType;
    frmContactCRUD.ShowModal;
    FContactID := frmContactCRUD.ContactID;
  finally
    frmContactCRUD.Release;
    GetContacts(FContractorID, FArchitectID, FDesignerID, FJobNumber);
    GetJobInfo(FJobID);
    tvContacts.DataController.Groups.FullExpand;
    if FContactID > 0 then
    begin
      qryContacts.Locate('ID',FContactID,[]);
    end;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmAssignRole.qryJobInfoAfterOpen(DataSet: TDataSet);
begin
  FJobNumber := DataSet.FieldByName('JobNum').AsInteger;
  FContractorID := DataSet.FieldByName('ContractorID').AsInteger;
  FArchitectID := DataSet.FieldByName('ArchitectID').AsInteger;
  FDesignerID := DataSet.FieldByName('DesignerID').AsInteger;
end;

procedure TfrmAssignRole.SaveJobRoles;
var
  iErrors: integer;
begin
  if datJobRoles.State in [dsEdit, dsInsert] then datJobRoles.Post;
  if datJobRoles.ChangeCount > 0 then
  begin
    dmContacts.conMPCS.StartTransaction;
    iErrors := datJobRoles.ApplyUpdates;
    if iErrors = 0 then
    begin
      datJobRoles.CommitUpdates;
      dmContacts.conMPCS.Commit;
    end
    else
    dmContacts.conMPCS.Rollback;
  end;
end;

procedure TfrmAssignRole.tvContactsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmAssignRole.tvContactsDblClick(Sender: TObject);
var
  iRecordID, FContactID : integer;
  sCloseDate: String;
begin
  iRecordID := tvContacts.Controller.SelectedRecords[0].RecordIndex;
  FContactID := StrToIntDef(VarToStr(tvContacts.DataController.GetValue(iRecordID, tvContactsID.Index)),0);
  sCloseDate := VarToStr(tvContacts.DataController.GetValue(iRecordID, tvContactsCloseDate.Index));

  if Length(sCloseDate) = 0 then
  begin
    NewContact(FContractorID, FJobID, FJobNumber, FContactID, 'Job Contact');
  end
  else
  begin
    MessageDlg('Closed Contacts cannot be Edited.', mtWarning, [mbOK], 0);
  end;
end;

procedure TfrmAssignRole.tvContactsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
