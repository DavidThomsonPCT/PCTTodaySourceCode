unit ufrmSolidSurfaceCustomerServiceDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  System.Actions, Vcl.ActnList, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxDBEdit, cxMemo, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  Vcl.StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel, dxCore,
  cxDateUtils, Data.DB, Data.Win.ADODB, cxCalendar, cxCurrencyEdit, dxmdaset,
  cxLabel, cxDBLabel, cxImageComboBox, cxCheckBox, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid,
  cxHyperLinkEdit, Vcl.Menus, System.UITypes;

type
  TfrmSolidSurfaceCustomerServiceDEF = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolbar: TPanel;
    ToolBar1: TToolBar;
    btnSave: TToolButton;
    ToolButton2: TToolButton;
    btnCancel: TToolButton;
    pnlPOInfo: TJvCaptionPanel;
    Label10: TLabel;
    datCS: TADODataSet;
    dsCS: TDataSource;
    edtID: TcxDBTextEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    ToolButton1: TToolButton;
    edtLoginBy: TcxDBTextEdit;
    edtLoginDate: TcxDBDateEdit;
    edtType: TcxDBLookupComboBox;
    qryType: TADODataSet;
    dsType: TDataSource;
    pnlJobInfo: TJvCaptionPanel;
    qryJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    Label14: TLabel;
    edtAssignedTo: TcxDBLookupComboBox;
    qryAssignedTo: TADODataSet;
    dsAssignedTo: TDataSource;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    Label5: TLabel;
    edtJobNum: TcxDBTextEdit;
    Label11: TLabel;
    edtSalesInitials: TcxDBTextEdit;
    Label6: TLabel;
    edtJobName: TcxDBTextEdit;
    Label7: TLabel;
    edtJobLocation: TcxDBTextEdit;
    Label15: TLabel;
    edtOwner: TcxDBTextEdit;
    Label16: TLabel;
    edtBuyer: TcxDBTextEdit;
    Label18: TLabel;
    edtPDSSalesRep: TcxDBTextEdit;
    Label17: TLabel;
    edtPart: TcxDBTextEdit;
    edtStreet_Num: TcxDBTextEdit;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    edtStreet_Name: TcxDBTextEdit;
    edtSuitePOBox: TcxDBTextEdit;
    edtState: TcxDBTextEdit;
    edtZip: TcxDBTextEdit;
    Label8: TLabel;
    edtContractor: TcxDBTextEdit;
    Label9: TLabel;
    edtComments: TcxDBMemo;
    JvCaptionPanel1: TJvCaptionPanel;
    datFollowUp: TADODataSet;
    dsFollowUp: TDataSource;
    qryActionTaken: TADODataSet;
    dsActionTaken: TDataSource;
    grdFollowUp: TcxGrid;
    tvFollowUp: TcxGridDBTableView;
    tvFollowUpID: TcxGridDBColumn;
    tvFollowUpLoggedInDate: TcxGridDBColumn;
    tvFollowUpLoggedInBy: TcxGridDBColumn;
    tvFollowUpFollowUpSource: TcxGridDBColumn;
    tvFollowUpType: TcxGridDBColumn;
    tvFollowUpContact: TcxGridDBColumn;
    tvFollowUpFollowUpNotes: TcxGridDBColumn;
    tvFollowUpActionTaken: TcxGridDBColumn;
    tvFollowUpNextFollowUp: TcxGridDBColumn;
    lvFollowUp: TcxGridLevel;
    Label13: TLabel;
    edtClosedBy: TcxDBTextEdit;
    Label12: TLabel;
    edtClosedDate: TcxDBDateEdit;
    qryJobContacts: TADODataSet;
    dsJobContacts: TDataSource;
    updJobRole: TADOCommand;
    pmClearContacts: TPopupMenu;
    Clear1: TMenuItem;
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
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datCSNewRecord(DataSet: TDataSet);
    procedure edtClosedDatePropertiesCloseUp(Sender: TObject);
    procedure edtAssignedToPropertiesNewLookupDisplayText(Sender: TObject;
      const AText: TCaption);
    procedure edtTypePropertiesNewLookupDisplayText(Sender: TObject;
      const AText: TCaption);
    procedure datFollowUpNewRecord(DataSet: TDataSet);
    procedure tvFollowUpCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvFollowUpColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvFollowUpEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvFollowUpEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure datFollowUpBeforePost(DataSet: TDataSet);
    procedure tvJobContactsDblClick(Sender: TObject);
    procedure Clear1Click(Sender: TObject);
    procedure tvJobContactsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure grdFollowUpEnter(Sender: TObject);
    procedure datCSAfterPost(DataSet: TDataSet);
  private
    { Private declarations }
    FSolidSurfaceID: integer;
    FUserID: String;
    FCSID: integer;
    FJobID: integer;
    procedure SetSolidSurfaceID(const Value: integer);
    procedure SetUserID(const Value: String);
    procedure SetCSID(const Value: integer);
    procedure SetJobID(const Value: integer);
    procedure AddType(const aType: String);
    procedure AddAssignedTo(const aAssignedTo: String);
    procedure GetJobInfo(const aJobID: integer);
    procedure GetJobContacts(const aJobID: integer);
    procedure UpdateJobRole(const aRole: String; const aJobID: integer);
  public
    { Public declarations }
    property SolidSurfaceID: integer read FSolidSurfaceID write SetSolidSurfaceID;
    property UserID: String read FUserID write SetUserID;
    property CSID: integer read FCSID write SetCSID;
    property JobID: integer read FJobID write SetJobID;
  end;

var
  frmSolidSurfaceCustomerServiceDEF: TfrmSolidSurfaceCustomerServiceDEF;

implementation

{$R *.dfm}

uses udmSolidSurfaceTracking, ufrmJobContactList;

procedure TfrmSolidSurfaceCustomerServiceDEF.acCancelExecute(Sender: TObject);
begin
  datCS.Cancel;
  datCS.Close;
  datCS.Parameters.ParamByName('CSID').Value := FCSID;
  datCS.Open;

  datFollowUp.Cancel;

  datFollowUp.Close;
  datFollowUp.Parameters.ParamByName('CustomerServiceID').Value := FCSID;
  datFollowUp.Open;
end;

procedure TfrmSolidSurfaceCustomerServiceDEF.acSaveExecute(Sender: TObject);
begin
  if datCS.State in [dsEdit, dsInsert] then datCS.Post;
  if datFollowUp.State in [dsEdit, dsInsert] then datFollowUp.Post;
end;

procedure TfrmSolidSurfaceCustomerServiceDEF.AddAssignedTo(
  const aAssignedTo: String);
var
  cmd: TADOCommand;
begin
  try
    cmd := TADOCommand.Create(Self);
    cmd.Connection := dmSolidSurfaceTracking.conMPCS;
    cmd.CommandText := '';
    cmd.CommandText :=
      'DECLARE @ASSIGNEDTO VARCHAR(100) = '+QuotedStr(aAssignedTo) +
      ' '+
      ';WITH assignedto AS (SELECT @ASSIGNEDTO AS [Description]) '+
      '  MERGE CounterTop_CS_AssignedTo su '+
      '      USING assignedto sa ON su.[Description] = sa.[Description]'+
      '        WHEN NOT MATCHED BY TARGET THEN INSERT ([Description]) VALUES (sa.[Description]);';

    cmd.Execute;
  finally
    cmd.Free;
    qryAssignedTo.Close;
    qryAssignedTo.Open;
  end;
end;

procedure TfrmSolidSurfaceCustomerServiceDEF.AddType(const aType: String);
var
  cmd: TADOCommand;
begin
  try
    cmd := TADOCommand.Create(Self);
    cmd.Connection := dmSolidSurfaceTracking.conMPCS;
    cmd.CommandText := '';
    cmd.CommandText :=
      'DECLARE @TYPE VARCHAR(100) = '+QuotedStr(aType) +
      ' '+
      ';WITH thetype AS (SELECT @TYPE AS [Description]) '+
      '  MERGE CounterTop_CS_Type su '+
      '      USING thetype sa ON su.[Description] = sa.[Description]'+
      '        WHEN NOT MATCHED BY TARGET THEN INSERT ([Description]) VALUES (sa.[Description]);';

    cmd.Execute;
  finally
    cmd.Free;
    qryAssignedTo.Close;
    qryAssignedTo.Open;
  end;
end;

procedure TfrmSolidSurfaceCustomerServiceDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
      (datCS.Active and (datCS.State in [dsEdit, dsInsert])) or
      (datFollowUp.Active and (datFollowUp.State in [dsEdit, dsInsert]));

  acCancel.Enabled :=
      (datCS.Active and (datCS.State in [dsEdit, dsInsert])) or
      (datFollowUp.Active and (datFollowUp.State in [dsEdit, dsInsert]));
end;

procedure TfrmSolidSurfaceCustomerServiceDEF.Clear1Click(Sender: TObject);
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

procedure TfrmSolidSurfaceCustomerServiceDEF.datCSAfterPost(DataSet: TDataSet);
begin
  FCSID := DataSet.FieldByName('ID').AsInteger;
end;

procedure TfrmSolidSurfaceCustomerServiceDEF.datCSNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('CounterTopID').AsInteger := FSolidSurfaceID;
  DataSet.FieldByName('LoginDate').AsDateTime := Now;
  DataSet.FieldByName('LoginBy').AsString := FUserID;
end;

procedure TfrmSolidSurfaceCustomerServiceDEF.datFollowUpBeforePost(
  DataSet: TDataSet);
begin
  if DataSet.FieldByName('FollowUpDate').AsDateTime < Date then
  begin
    MessageDlg('Follow Up Date cannot be in the Past.', mtError, [mbOK], 0);
    Abort;
  end;

  if DataSet.FieldByName('FollowUpDate').IsNull then
  begin
    MessageDlg('Please enter a Follow Up Date.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmSolidSurfaceCustomerServiceDEF.datFollowUpNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('CustomerServiceID').AsInteger := FCSID;
  DataSet.FieldByName('CounterTopID').AsInteger := FSolidSurfaceID;
  DataSet.FieldByName('LoggedInDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedInBy').AsString := FUserID;
  DataSet.FieldByName('FollowUpSource').AsString := 'SS';
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmSolidSurfaceCustomerServiceDEF.edtAssignedToPropertiesNewLookupDisplayText(
  Sender: TObject; const AText: TCaption);
begin
  if Length(Trim(AText)) > 0 then AddAssignedTo(AText);
end;

procedure TfrmSolidSurfaceCustomerServiceDEF.edtClosedDatePropertiesCloseUp(
  Sender: TObject);
var
  sDate: String;
begin
  sDate := DateToStr(edtClosedDate.Date);
  if sDate <> '0/0/0000' then
    datCS.FieldByName('ClosedBy').AsString := FUserID
  else
    datCS.FieldByName('ClosedBy').Clear;
end;

procedure TfrmSolidSurfaceCustomerServiceDEF.edtTypePropertiesNewLookupDisplayText(
  Sender: TObject; const AText: TCaption);
begin
  if Length(Trim(AText)) > 0 then AddType(AText);
end;

procedure TfrmSolidSurfaceCustomerServiceDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datCS.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datCS.State in [dsEdit, dsInsert] then datCS.Post;
    end;
  end;
end;

procedure TfrmSolidSurfaceCustomerServiceDEF.FormShow(Sender: TObject);
begin
  qryType.Close;
  qryType.Open;
  qryAssignedTo.Close;
  qryAssignedTo.Open;

  GetJobInfo(FJobID);
  GetJobContacts(FJobID);

  qryActionTaken.Close;
  qryActionTaken.Open;

  datCS.Close;
  datCS.Parameters.ParamByName('CSID').Value := FCSID;
  datCS.Open;

  datFollowUp.Close;
  datFollowUp.Parameters.ParamByName('CustomerServiceID').Value := FCSID;
  datFollowUp.Open;
end;

procedure TfrmSolidSurfaceCustomerServiceDEF.GetJobContacts(const aJobID: integer);
begin
  qryJobContacts.Close;
  qryJobContacts.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobContacts.Open;
end;

procedure TfrmSolidSurfaceCustomerServiceDEF.GetJobInfo(const aJobID: integer);
begin
  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobInfo.Open;
end;

procedure TfrmSolidSurfaceCustomerServiceDEF.grdFollowUpEnter(Sender: TObject);
begin
  if datCS.State in [dsInsert] then
    datCS.Post
  else
  begin
    if FCSID = -1 then
    begin
      MessageDlg('Please create a Customer Service record before entering Follow Up info.', mtError, [mbOK], 0);
      edtAssignedTo.SetFocus;
    end;
  end;
end;

procedure TfrmSolidSurfaceCustomerServiceDEF.SetSolidSurfaceID(const Value: integer);
begin
  FSolidSurfaceID := Value;
end;

procedure TfrmSolidSurfaceCustomerServiceDEF.SetCSID(const Value: integer);
begin
  FCSID := Value;
end;

procedure TfrmSolidSurfaceCustomerServiceDEF.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmSolidSurfaceCustomerServiceDEF.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmSolidSurfaceCustomerServiceDEF.tvFollowUpCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
      (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmSolidSurfaceCustomerServiceDEF.tvFollowUpColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmSolidSurfaceCustomerServiceDEF.tvFollowUpEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  if Sender.Controller.SelectedRecordCount <> 0 then AAllow := False;
end;

procedure TfrmSolidSurfaceCustomerServiceDEF.tvFollowUpEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmSolidSurfaceCustomerServiceDEF.tvJobContactsDblClick(
  Sender: TObject);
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

procedure TfrmSolidSurfaceCustomerServiceDEF.tvJobContactsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmSolidSurfaceCustomerServiceDEF.UpdateJobRole(const aRole: String;
  const aJobID: integer);
var
  SQL : String;
begin
  SQL :=
    'UPDATE PCJobData SET Role_'+StringReplace(aRole,' ','_',[rfReplaceAll])+' = NULL WHERE ID = '+IntToStr(aJobID);

  updJobRole.CommandText := SQL;
  updJobRole.Execute;
end;

end.
