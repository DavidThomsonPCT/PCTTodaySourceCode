unit ufrmJobContactList;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxTextEdit, cxDBEdit, cxPC, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  Data.DB, Data.Win.ADODB, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxLabel, cxDBLabel, Datasnap.DBClient, Datasnap.Provider, Vcl.Menus,
  cxCalendar, cxBlobEdit, System.UITypes, cxHyperLinkEdit, System.StrUtils,
  dxScrollbarAnnotations, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxButtons, cxMemo, cxRichEdit,
  JvExStdCtrls, JvRichEdit, Vcl.ComCtrls, cxCheckBox, dxUIAClasses;

type
  TfrmJobContactList = class(TForm)
    pnlMain: TPanel;
    pnlContacts: TJvCaptionPanel;
    tvContacts: TcxGridDBTableView;
    lvContacts: TcxGridLevel;
    grdContacts: TcxGrid;
    qryContacts: TADODataSet;
    dsContacts: TDataSource;
    tvContactsID: TcxGridDBColumn;
    tvContactsContractorID: TcxGridDBColumn;
    tvContactsVendorID: TcxGridDBColumn;
    tvContactsJobNum: TcxGridDBColumn;
    tvContactsContact_Type: TcxGridDBColumn;
    tvContactsTrade: TcxGridDBColumn;
    tvContactsCompany_Name: TcxGridDBColumn;
    tvContactsName: TcxGridDBColumn;
    tvContactsSalutation: TcxGridDBColumn;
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
    tvContactsCustomer_Type: TcxGridDBColumn;
    datJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    pnlJobInfo: TJvCaptionPanel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    lblContractor: TcxLabel;
    edContractor: TcxDBTextEdit;
    lblJobLocation: TcxLabel;
    edJobLocation: TcxDBTextEdit;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    edtDesigner: TcxDBTextEdit;
    Label1: TLabel;
    edtContractorOwner: TcxDBTextEdit;
    edtArchitectOwner: TcxDBTextEdit;
    edtDesignerOwner: TcxDBTextEdit;
    edtSalesInitials: TcxDBTextEdit;
    edtJobName: TcxDBTextEdit;
    edtPart: TcxDBTextEdit;
    edtJobNum: TcxDBTextEdit;
    edtArchitect: TcxDBTextEdit;
    btnBusiness: TButton;
    pmEditContact: TPopupMenu;
    EditContact1: TMenuItem;
    tvContactsCloseBy: TcxGridDBColumn;
    tvContactsCloseDate: TcxGridDBColumn;
    tvContactsCloseMemo: TcxGridDBColumn;
    updJobRole: TADOCommand;
    qryBusiness: TADODataSet;
    dsBusiness: TDataSource;
    cbArchitects: TcxDBLookupComboBox;
    cbDesigners: TcxDBLookupComboBox;
    pmEditArchitectDesigner: TPopupMenu;
    Edit1: TMenuItem;
    btnNewJobContact: TcxButton;
    btnContractor: TcxButton;
    btnArchitech: TcxButton;
    btnDesigner: TcxButton;
    tvContactsJobNumber: TcxGridDBColumn;
    JvCaptionPanel1: TJvCaptionPanel;
    qrySelectedContact: TADODataSet;
    dsSelectedContact: TDataSource;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    edtPhone: TcxDBTextEdit;
    edtCell: TcxDBTextEdit;
    edtEmail: TcxDBTextEdit;
    edtName: TcxDBTextEdit;
    edtTitle: TcxDBTextEdit;
    Panel1: TPanel;
    Label5: TLabel;
    lbContact: TLabel;
    Label12: TLabel;
    Label6: TLabel;
    Label13: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    tvContactsBillingContact: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvContactsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvContactsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvContactsDblClick(Sender: TObject);
    procedure btnBusinessClick(Sender: TObject);
    procedure EditContact1Click(Sender: TObject);
    procedure datJobInfoAfterOpen(DataSet: TDataSet);
    procedure tvContactsCloseDateCustomDrawHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datJobInfoAfterPost(DataSet: TDataSet);
    procedure cbArchitectsPropertiesCloseUp(Sender: TObject);
    procedure cbDesignersPropertiesCloseUp(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Edit1Click(Sender: TObject);
    procedure btnNewJobContactClick(Sender: TObject);
    procedure tvContactsCompany_NameStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure btnContractorClick(Sender: TObject);
    procedure btnArchitechClick(Sender: TObject);
    procedure btnDesignerClick(Sender: TObject);
  private
    FJobID: integer;
    FArchitectID: integer;
    FDesignerID: integer;
    FContractorID: integer;
    FContactID, FSelectedContactID: integer;
    FRole: String;
    FJobNumber: integer;
    FUserID: String;
    FIsAdmin: Boolean;
    procedure GetContacts(const aContractorID, aArchitectID, aDesignerID
      , aJobNumber: integer);
    procedure GetJobInfo(const aJobID: integer);
    procedure NewContact(const aContractorID, aJobID, aJobNumber,
      aContactID: integer; const aBusinessType: String);
    procedure SetJobID(const Value: integer);
    procedure SetRole(const Value: String);
    procedure SetUserID(const Value: String);
    procedure UpdateJobRole(const aRole: String; const aJobID,
      aContactID: integer); overload;
    procedure SetIsAdmin(const Value: Boolean);
    procedure SetSelectedContactID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write SetJobID;
    property Role: String read FRole write SetRole;
    property UserID: String read FUserID write SetUserID;
    property IsAdmin: Boolean read FIsAdmin write SetIsAdmin;
    property SelectedContactID: integer read FSelectedContactID write SetSelectedContactID;
  end;

var
  frmJobContactList: TfrmJobContactList;

implementation

{$R *.dfm}

uses udmJobContacts, ufrmContactCRUD;

{ TfrmContactList }

procedure TfrmJobContactList.btnArchitechClick(Sender: TObject);
begin
  if datJobInfo.State in [dsInsert, dsEdit] then datJobInfo.Post;
  NewContact(FArchitectID, FJobID, FJobNumber, -1, 'Architect');
end;

procedure TfrmJobContactList.btnBusinessClick(Sender: TObject);
begin
  NewContact(-1, -1, FJobNumber, -1, 'Job Contact');
end;

procedure TfrmJobContactList.cbArchitectsPropertiesCloseUp(Sender: TObject);
begin
  btnArchitech.Enabled := Length(cbArchitects.Text) > 0;
  if datJobInfo.State in [dsInsert,dsEdit] then datJobInfo.Post;
end;

procedure TfrmJobContactList.cbDesignersPropertiesCloseUp(Sender: TObject);
begin
  btnDesigner.Enabled := Length(cbDesigners.Text) > 0;
  if datJobInfo.State in [dsInsert,dsEdit] then datJobInfo.Post;
end;

procedure TfrmJobContactList.btnContractorClick(Sender: TObject);
begin
  NewContact(FContractorID, FJobID, FJobNumber, -1, 'Contractor');
end;

procedure TfrmJobContactList.btnDesignerClick(Sender: TObject);
begin
  if datJobInfo.State in [dsInsert, dsEdit] then datJobInfo.Post;
  NewContact(FDesignerID, FJobID, FJobNumber, -1, 'Designer');
end;

procedure TfrmJobContactList.btnNewJobContactClick(Sender: TObject);
begin
  NewContact(-1, FJobID, FJobNumber, -1, 'Job Contact');
end;

procedure TfrmJobContactList.Edit1Click(Sender: TObject);
begin
  FIsAdmin := True;
  cbArchitects.Visible := FIsAdmin;
  cbDesigners.Visible := FIsAdmin;
  edtArchitect.Visible := not(FisAdmin);
  edtDesigner.Visible := not(FisAdmin);
end;

procedure TfrmJobContactList.EditContact1Click(Sender: TObject);
var
  iRecordID, FContactorID, FContactID : integer;
  sCloseDate: String;
begin
  iRecordID := tvContacts.Controller.SelectedRecords[0].RecordIndex;
  FContractorID := StrToIntDef(VarToStr(tvContacts.DataController.GetValue(iRecordID, tvContactsContractorID.Index)),0);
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

procedure TfrmJobContactList.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datJobInfo.State in [dsInsert, dsEdit] then datJobInfo.Post;
end;

procedure TfrmJobContactList.FormShow(Sender: TObject);
begin
  cbArchitects.Visible := FIsAdmin;
  cbDesigners.Visible := FIsAdmin;
  edtArchitect.Visible := not(FisAdmin);
  edtDesigner.Visible := not(FisAdmin);

  GetJobInfo(FJobID);
  GetContacts(FContractorID, FArchitectID, FDesignerID, FJobNumber);
  qryBusiness.Close;
  qryBusiness.Open;

  qrySelectedContact.Close;
  qrySelectedContact.Parameters.ParamByName('ContactID').Value := FSelectedContactID;
  qrySelectedContact.Open;

  pnlContacts.Caption := 'Contacts - '+FRole;
  FContactID := -1;
  tvContacts.DataController.Groups.FullExpand;
  tvContacts.DataController.Filter.BeginUpdate;
  try
    tvContacts.DataController.Filter.Root.Clear;
    tvContacts.DataController.Filter.Root.AddItem
          (tvContactsCloseDate, foEqual, NULL,'NULL');
  finally
    tvContacts.DataController.Filter.Active := True;
    tvContacts.DataController.Filter.EndUpdate;
  end;

  lbContact.Caption := StringReplace(lbContact.Caption, '<contact>', FRole, [rfReplaceAll, rfIgnoreCase]);
end;

procedure TfrmJobContactList.GetContacts(const aContractorID, aArchitectID,
  aDesignerID, aJobNumber: integer);
begin
  qryContacts.Close;
  qryContacts.Parameters.ParamByName('ContractorID').Value := aContractorID;
  qryContacts.Parameters.ParamByName('ArchitectID').Value := aArchitectID;
  qryContacts.Parameters.ParamByName('DesignerID').Value := aDesignerID;
  qryContacts.Parameters.ParamByName('JobNumber').Value := aJobNumber;
  qryContacts.Open;
end;

procedure TfrmJobContactList.GetJobInfo(const aJobID: integer);
begin
  datJobInfo.Close;
  datJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
  datJobInfo.Open;
end;

procedure TfrmJobContactList.NewContact(const aContractorID, aJobID, aJobNumber,
  aContactID: integer; const aBusinessType: String);
var
  frmContactCRUD: TfrmContactCRUD;
  FContactID :integer;
begin
  Screen.Cursor := crHourGlass;
  try
    frmContactCRUD := TfrmContactCRUD.Create(self);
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

procedure TfrmJobContactList.datJobInfoAfterOpen(DataSet: TDataSet);
begin
  FArchitectID := DataSet.FieldByName('ArchitectID').AsInteger;
  FDesignerID := DataSet.FieldByName('DesignerID').AsInteger;
  FContractorID := DataSet.FieldByName('ContractorID').AsInteger;
  FJobNumber := DataSet.FieldByName('JobNum').AsInteger;

  btnArchitech.Enabled := not(DataSet.FieldByName('ArchitectID').IsNull);
  btnDesigner.Enabled := not(DataSet.FieldByName('DesignerID').IsNull);
  btnContractor.Enabled := not(DataSet.FieldByName('ContractorID').IsNull);
end;

procedure TfrmJobContactList.datJobInfoAfterPost(DataSet: TDataSet);
begin
  FArchitectID := DataSet.FieldByName('ArchitectID').AsInteger;
  FDesignerID := DataSet.FieldByName('DesignerID').AsInteger;
end;

procedure TfrmJobContactList.SetSelectedContactID(const Value: integer);
begin
  FSelectedContactID := Value;
end;

procedure TfrmJobContactList.SetIsAdmin(const Value: Boolean);
begin
  FIsAdmin := Value;
end;

procedure TfrmJobContactList.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmJobContactList.SetRole(const Value: String);
begin
  FRole := Value;
end;

procedure TfrmJobContactList.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmJobContactList.tvContactsCloseDateCustomDrawHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmJobContactList.tvContactsCompany_NameStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  BusinessType: TcxCustomGridTableItem;
  sBusinesstype: String;
begin
  BusinessType := (Sender as TcxGridDBTableView).GetColumnByFieldName('Contact_Type');

  if (BusinessType <> nil) then
  begin
    sBusinessType := VarToStr(ARecord.Values[BusinessType.Index]);
    if (ContainsText(sBusinessType, 'Job Contact')) then aStyle := dmJobContacts.styJobContact;
    if (ContainsText(sBusinessType, 'Contractor')) then aStyle := dmJobContacts.styContractor;
    if (ContainsText(sBusinessType, 'Architect')) then aStyle := dmJobContacts.styArchitect;
    if (ContainsText(sBusinessType, 'Designer')) then aStyle := dmJobContacts.styDesigner;
  end;
end;

procedure TfrmJobContactList.tvContactsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmJobContactList.tvContactsDblClick(Sender: TObject);
var
  iRecordID : integer;
  sContactID, sCloseDate: String;
  Site: TcxGridSite;
  p: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
  msg: String;
begin
  Site := Sender as TcxGridSite;
  p := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(p);
  msg := StringReplace('Assign this contact as the <contact>?','<contact>',FRole,[]);
  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      if (MessageDlg(msg, mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      begin
        iRecordID := tvContacts.Controller.SelectedRecords[0].RecordIndex;
        sContactID := VarToStr(tvContacts.DataController.GetValue(iRecordID, tvContactsID.Index));
        sCloseDate := VarToStr(tvContacts.DataController.GetValue(iRecordID, tvContactsCloseDate.Index));

        if Length(sCloseDate) = 0 then
        begin
          if (ContainsText(FRole,'Billing Contact')) then
          begin
            FSelectedContactID := StrToIntDef(sContactID,-1);
          end
          else
          begin
            FContactID := StrToIntDef(sContactID,-1);
            UpdateJobRole(FRole, FJobID, FContactID);
          end;
          Close;
        end
        else
        begin
          MessageDlg('Closed Contacts cannot be assigned to a Job.', mtWarning, [mbOK], 0);
        end;
      end;
    end;
  end;
end;

procedure TfrmJobContactList.tvContactsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmJobContactList.UpdateJobRole(const aRole: String; const aJobID,
  aContactID: integer);
var
  SQL : String;
  sRole: String;
begin
  if aRole = 'Sales Agent' then
    sRole := 'Buyer'
  else
  if aRole = 'Purchasing Agent' then
    sRole := 'Contractor'
  else
    sRole := aRole;

  SQL :=
    'UPDATE PCJobData SET Role_'+StringReplace(sRole,' ','_',[rfReplaceAll])+' = '+ IntToStr(aContactID) +' WHERE ID = '+IntToStr(aJobID);

  updJobRole.CommandText := SQL;
  updJobRole.Execute;
end;

end.
