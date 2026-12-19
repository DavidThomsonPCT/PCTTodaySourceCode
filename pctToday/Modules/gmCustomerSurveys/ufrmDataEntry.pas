unit ufrmDataEntry;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, Menus, JvMenus, JvComponentBase, JvSystemPopup,
  ComCtrls, JvExControls, JvGradient, ToolWin, System.UITypes,
  cxGridDBTableView, DB, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, cxDBEdit, cxGraphics,
  cxMemo, cxHyperLinkEdit, cxLabel, cxGrid, cxCurrencyEdit, JvSearchFiles,
  cxDBLabel, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, StdCtrls,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxDBData,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxClasses,
  cxGridCustomView, ExtCtrls, dxSkinsCore, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Vcl.AppEvnts, dxSkinscxPCPainter, Data.Win.ADODB, System.Actions, Vcl.ActnList,
  Vcl.Grids, Vcl.DBGrids;

type
  TfrmDataEntry = class(TPCTSecureForm)
    ScrollBox1: TScrollBox;
    lblScore: TcxLabel;
    edFormLink: TcxDBHyperLinkEdit;
    lblLink: TcxLabel;
    memoComments: TcxDBMemo;
    lblComments: TcxLabel;
    lblNotes: TcxLabel;
    memoNotes: TcxDBMemo;
    edScore: TcxDBCurrencyEdit;
    DBlblJobNum: TcxDBLabel;
    lblJobNum: TcxLabel;
    lblPart: TcxLabel;
    lblContractor: TcxLabel;
    DBlblPart: TcxDBLabel;
    DBlblContractor: TcxDBLabel;
    lblContactName: TcxLabel;
    edContactName: TcxDBTextEdit;
    lblPhone: TcxLabel;
    mskedContactNum: TcxDBMaskEdit;
    cxLabel1: TcxLabel;
    edStreetNum: TcxDBTextEdit;
    lblStreetName: TcxLabel;
    edStreetName: TcxDBTextEdit;
    lblSuite: TcxLabel;
    edSuite: TcxDBTextEdit;
    lblCity: TcxLabel;
    lblState: TcxLabel;
    lblStage: TcxLabel;
    cbCity: TcxDBLookupComboBox;
    cbState: TcxDBLookupComboBox;
    cbCurrentStage: TcxDBLookupComboBox;
    Panel1: TPanel;
    grdFollowUps: TcxGrid;
    tvFollowUps: TcxGridDBTableView;
    lvFollowUps: TcxGridLevel;
    tvFollowUpsEntryDate: TcxGridDBColumn;
    tvFollowUpsUserName: TcxGridDBColumn;
    tvFollowUpsContact: TcxGridDBColumn;
    tvFollowUpsComments: TcxGridDBColumn;
    tvFollowUpsNextFollowup: TcxGridDBColumn;
    tvFollowUpsID: TcxGridDBColumn;
    tvFollowUpsJobNumber: TcxGridDBColumn;
    GroupBox2: TGroupBox;
    grdFollowUpsDBTableViewJobID: TcxGridDBColumn;
    cxLabel2: TcxLabel;
    cbCloseReason: TcxDBLookupComboBox;
    edZip: TcxDBTextEdit;
    cxLabel3: TcxLabel;
    edEmail: TcxDBHyperLinkEdit;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    cbContactLookup: TcxLookupComboBox;
    datCustomerSurvey: TADODataSet;
    dsCustomerSurvey: TDataSource;
    ActionList1: TActionList;
    datFollowUps: TADODataSet;
    dsFollowUps: TDataSource;
    qryStates: TADODataSet;
    dsStates: TDataSource;
    qryCities: TADODataSet;
    dsCities: TDataSource;
    qryJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    acSave: TAction;
    acCancel: TAction;
    qryContacts: TADODataSet;
    dsContacts: TDataSource;
    qryRoles: TADODataSet;
    dsRoles: TDataSource;
    pnlToolBar: TPanel;
    tlbrButtons: TToolBar;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    Separator1: TToolButton;
    btnAdmin: TToolButton;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure mitmAboutClick(Sender: TObject);
    procedure edReceivedDateEditing(Sender: TObject; var CanEdit: Boolean);
    procedure BoxEditing(Sender: TObject; var CanEdit: Boolean);
    procedure edReviewedDateEditing(Sender: TObject; var CanEdit: Boolean);
    procedure edScorePropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure tvFollowUpsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvFollowUpsCanFocusRecord(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      var AAllow: Boolean);
    procedure tvFollowUpsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvFollowUpsEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure tvFollowUpsColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvFollowUpsCustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure cbCurrentStagePropertiesPopup(Sender: TObject);
    procedure mskedContactNumPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure cbContactLookupPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption;
      var Error: Boolean);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datCustomerSurveyBeforePost(DataSet: TDataSet);
    procedure datCustomerSurveyNewRecord(DataSet: TDataSet);
    procedure datFollowUpsNewRecord(DataSet: TDataSet);
    procedure datFollowUpsAfterPost(DataSet: TDataSet);
    procedure datFollowUpsBeforePost(DataSet: TDataSet);
    procedure datCustomerSurveyAfterOpen(DataSet: TDataSet);
    procedure cbCurrentStagePropertiesChange(Sender: TObject);
    procedure btnAdminClick(Sender: TObject);
  private
    { Private declarations }
    FJobID: integer;
    FUserID: String;
    FIsAdmin: Boolean;
    procedure SetJobID(const Value: integer);
    procedure SetUserID(const Value: String);
    procedure SetIsAdmin(const Value: Boolean);
  public
    { Public declarations }
    property JobID: integer read FJobID write SetJobID;
    property UserID: String read FUserID write SetUserID;
    property IsAdmin: Boolean read FIsAdmin write SetIsAdmin;
  end;

var
  frmDataEntry: TfrmDataEntry;

implementation

uses udmCustomerSurveys, ufrmCustSurvey, ufrmStageChanges;

{$R *.dfm}

procedure TfrmDataEntry.FormCreate(Sender: TObject);
begin
  FormRev:= '5.1g';
  inherited;
end;

procedure TfrmDataEntry.FormShow(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crHourGlass;

  btnAdmin.Enabled := FIsAdmin;
  datCustomerSurvey.Close;
  datCustomerSurvey.Parameters.ParamByName('JobID').Value := FJobID;
  datCustomerSurvey.Open;

  datFollowUps.Close;
  datFollowUps.Parameters.ParamByName('JobID').Value := FJobID;
  datFollowUps.Open;

  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
  qryJobInfo.Open;

  dmCustomerSurveys.qryCloseDetail.Open;

  if cbCurrentStage.Text = 'Closed' then
    cbCloseReason.Enabled := True
  else
    cbCloseReason.Enabled := False;

  qryStates.Close;
  qryStates.Open;
  qryCities.Close;
  qryCities.Open;

  dmCustomerSurveys.qryContactSelect.Close;
  dmCustomerSurveys.qryContactSelect.Parameters.ParamByName('JobID').Value := FJobID;
  dmCustomerSurveys.qryContactSelect.Open;

  qryRoles.Close;
  qryRoles.Parameters.ParamByName('JobID').Value := FJobID;
  qryRoles.Open;

  Caption:= 'Survey Data Entry (Rev ' + FormRev + ')   ' + qryJobInfo.FieldByName('JobNumPart').AsString;
  Screen.Cursor := crDefault;
end;

procedure TfrmDataEntry.acCancelExecute(Sender: TObject);
begin
  inherited;
  datCustomerSurvey.Cancel;
  datFollowUps.Cancel;
end;

procedure TfrmDataEntry.acSaveExecute(Sender: TObject);
begin
  inherited;
  if datCustomerSurvey.State in [dsInsert, dsEdit] then datCustomerSurvey.Post;
  if datFollowUps.State in [dsInsert, dsEdit] then datFollowUps.Post;

  datCustomerSurvey.Close;
  datCustomerSurvey.Parameters.ParamByName('JobID').Value := FJobID;
  datCustomerSurvey.Open;
end;

procedure TfrmDataEntry.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled :=
    (datCustomerSurvey.Active and (datCustomerSurvey.State in [dsinsert, dsEdit])) or
    (datFollowUps.Active and (datFollowUps.State in [dsinsert, dsEdit]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmDataEntry.BoxEditing(Sender: TObject; var CanEdit: Boolean);
begin
  inherited;
  with TcxDBTextEdit(Sender).DataBinding.DataSource.DataSet do
  begin
    if not FieldByName('CloseDate').IsNull then
    begin
      CanEdit:= False;
      MessageDlg('This survey has been closed, no further editing is allowed.', mtError, [mbOK], 0);
    end;
  end;
end;

procedure TfrmDataEntry.btnAdminClick(Sender: TObject);
begin
  inherited;
  cbContactLookup.Enabled := btnAdmin.Down;
  edContactName.Enabled := btnAdmin.Down;
  mskedContactNum.Enabled := btnAdmin.Down;
  edStreetNum.Enabled := btnAdmin.Down;
  edStreetName.Enabled := btnAdmin.Down;
  edSuite.Enabled := btnAdmin.Down;
  cbCity.Enabled := btnAdmin.Down;
  cbState.Enabled := btnAdmin.Down;
  edZip.Enabled := btnAdmin.Down;

  edEmail.Properties.ReadOnly := not(btnAdmin.Down);
  if edEmail.Properties.ReadOnly then
    edEmail.Style.Color := clBtnFace
  else
    edEmail.Style.Color := clWindow;

  cbCurrentStage.Enabled := btnAdmin.Down;
  cbCloseReason.Enabled := btnAdmin.Down;
  edScore.Enabled := btnAdmin.Down;
end;

procedure TfrmDataEntry.cbContactLookupPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
var
  iRecord : integer;
  sContactID : String;
begin
  if cbContactLookup.Text <> '' then
  begin
    iRecord := cbContactLookup.Properties.Grid.DataController.FocusedRecordIndex;
    sContactID := VarToStr(cbContactLookup.Properties.Grid.DataController.GetValue(iRecord,1));

    qryContacts.Close;
    qryContacts.Parameters.ParamByName('ContactID').Value := StrToIntDef(sContactID, -1);
    qryContacts.Open;

    if not(datCustomerSurvey.State in [dsEdit]) then datCustomerSurvey.Edit;

    edContactName.Text := qryContacts.FieldbyName('Name').AsString;
    mskedContactNum.Text := qryContacts.FieldbyName('CalcPhone').AsString;
    edStreetNum.Text := qryContacts.FieldbyName('Street_Number').AsString;
    edStreetName.Text := qryContacts.FieldbyName('Street_Name').AsString;
    edSuite.Text := qryContacts.FieldbyName('Address2').AsString;
    cbCity.Text := qryContacts.FieldbyName('City').AsString;
    cbState.Text := qryContacts.FieldbyName('State').AsString;
    edZip.Text := qryContacts.FieldbyName('Zip').AsString;
    edEmail.Text := qryContacts.FieldbyName('Email').AsString;
    qryContacts.Close;
  end;
end;

procedure TfrmDataEntry.cbCurrentStagePropertiesChange(Sender: TObject);
begin
  inherited;
  if cbCurrentStage.Text = 'Closed' then
    cbCloseReason.Enabled := True
  else
  begin
    cbCloseReason.Enabled := False;
    cbCloseReason.Clear;
  end;

end;

procedure TfrmDataEntry.cbCurrentStagePropertiesPopup(Sender: TObject);
var
  frmStageChanges : TfrmStageChanges;
begin
  inherited;
  frmStageChanges := TfrmStageChanges.Create(Self);
  try
    frmStageChanges.JobID := FJobID;
    frmStageChanges.UserID := FUserID;
    frmStageChanges.ShowModal;
    if not(datCustomerSurvey.State in [dsEdit]) then datCustomerSurvey.Edit;
    datCustomerSurvey.FieldByName('MailedDate').AsDateTime := frmStageChanges.MailDate;
    datCustomerSurvey.FieldByName('CurrentStage').AsInteger := frmStageChanges.CurrentStage;
  finally
    frmStageChanges.Release;
  end;
end;

procedure TfrmDataEntry.datCustomerSurveyAfterOpen(DataSet: TDataSet);
begin
  inherited;
  if DataSet.FieldByName('CurrentStage').AsInteger = 4 then
    cbCloseReason.Enabled := True
  else
    cbCloseReason.Enabled := False;

  cbContactLookup.Enabled := DataSet.FieldByName('ContactName').IsNull;
  edContactName.Enabled := DataSet.FieldByName('ContactName').IsNull;
  mskedContactNum.Enabled := DataSet.FieldByName('ContactName').IsNull;
  edStreetNum.Enabled := DataSet.FieldByName('ContactName').IsNull;
  edStreetName.Enabled := DataSet.FieldByName('ContactName').IsNull;
  edSuite.Enabled := DataSet.FieldByName('ContactName').IsNull;
  cbCity.Enabled := DataSet.FieldByName('ContactName').IsNull;
  cbState.Enabled := DataSet.FieldByName('ContactName').IsNull;
  edZip.Enabled := DataSet.FieldByName('ContactName').IsNull;

  edEmail.Properties.ReadOnly := not(DataSet.FieldByName('ContactName').IsNull);
  if edEmail.Properties.ReadOnly then
    edEmail.Style.Color := clBtnFace
  else
    edEmail.Style.Color := clWindow;

  cbCurrentStage.Enabled := DataSet.FieldByName('ContactName').IsNull;
  cbCloseReason.Enabled := DataSet.FieldByName('ContactName').IsNull;
  edScore.Enabled := DataSet.FieldByName('ContactName').IsNull;
end;

procedure TfrmDataEntry.datCustomerSurveyBeforePost(DataSet: TDataSet);
begin
  inherited;
  if DataSet.FieldByName('CurrentStage').AsInteger = 4 then
  begin
    if DataSet.FieldByName('CloseDetail').IsNull then
    begin
      MessageDlg('Please enter a reason for the closed survey.', mtError, [mbOK], 0);
      cbClosereason.SetFocus;
      Abort;
    end;
  end;
  DataSet.FieldByName('LastChangeBy').AsString := FUserID;
  DataSet.FieldByName('LastChangeDate').AsDateTime := Now;
end;

procedure TfrmDataEntry.datCustomerSurveyNewRecord(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('ID').AsInteger := qryJobInfo.FieldByName('JobNum').AsInteger;
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmDataEntry.datFollowUpsAfterPost(DataSet: TDataSet);
begin
  inherited;
  if not(DataSet.FieldByName('NextFollowup').IsNull) then
  begin
    if not(datCustomerSurvey.State in [dsEdit]) then datCustomerSurvey.Edit;
    datCustomerSurvey.FieldByName('NextFollowUpDate').AsDateTime := DataSet.FieldByName('NextFollowUp').AsDateTime;
    datCustomerSurvey.FieldByName('NextFollowUpBy').AsString := DataSet.FieldByName('UserName').AsString;
    datCustomerSurvey.Post;
  end;
end;

procedure TfrmDataEntry.datFollowUpsBeforePost(DataSet: TDataSet);
begin
  inherited;
  if DataSet.FieldByName('NextFollowup').IsNull then
  begin
    MessageDlg('Please Enter a FollowUp Date.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmDataEntry.datFollowUpsNewRecord(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('JobNumber').AsInteger := qryJobInfo.FieldByName('JobNum').AsInteger;
  DataSet.FieldByName('UserName').AsString := FUserID;
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('EntryDate').AsDateTime := now;
end;

procedure TfrmDataEntry.edReceivedDateEditing(Sender: TObject;
  var CanEdit: Boolean);
begin
  inherited;
  BoxEditing(Sender, CanEdit);

  if not CanEdit then exit;

  with TcxDBTextEdit(Sender).DataBinding.DataSource.DataSet do
  begin
    if FieldByName('MailedDate').IsNull then begin
      CanEdit:= False;
      MessageDlg('Please enter a mailed date before entering a received date.', mtError, [mbOK], 0);
    end;
  end;
end;

procedure TfrmDataEntry.edReviewedDateEditing(Sender: TObject;
  var CanEdit: Boolean);
begin
  inherited;
  BoxEditing(Sender, CanEdit);

  if not CanEdit then exit;

  with TcxDBTextEdit(Sender).DataBinding.DataSource.DataSet do
   begin
    if FieldByName('ReceivedDate').IsNull then
    begin
      CanEdit:= False;
      MessageDlg('Please enter a date received before entering a reviewed date.', mtError, [mbOK], 0);
    end;
  end;
end;

procedure TfrmDataEntry.edScorePropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  if (DisplayValue < 0) or (DisplayValue > 5) then
  begin
    MessageDlg('The score must be between 0 and 5.', mtError, [mbOK], 0);
    DisplayValue:= '';
    TcxTextEdit(Sender).SetFocus;
  end;
end;

procedure TfrmDataEntry.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if (datCustomerSurvey.State in [dsInsert, dsEdit]) or
      (datFollowUps.State in [dsInsert, dsEdit]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datCustomerSurvey.State in [dsInsert, dsEdit] then datCustomerSurvey.Post;
      if datFollowUps.State in [dsInsert, dsEdit] then datFollowUps.Post;
    end
    else
    begin
      datCustomerSurvey.Cancel;
      datFollowUps.Cancel;
    end;
  end;
end;

procedure TfrmDataEntry.tvFollowUpsCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
      (ARecord.RecordIndex <> -1) then AAllow:= False;
end;

procedure TfrmDataEntry.tvFollowUpsColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmDataEntry.tvFollowUpsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmDataEntry.tvFollowUpsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  if TcxGridDBTableView(Sender).Controller.SelectedRowCount <> 0 then AAllow:= False;

  if not TcxGridDBTableView(Sender).DataController.DataSet.Active then
  begin
    AAllow:= False;
    exit;
  end;
end;

procedure TfrmDataEntry.tvFollowUpsEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmDataEntry.tvFollowUpsKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if tvFollowUps.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmDataEntry.mitmAboutClick(Sender: TObject);
begin
  frmCustSurvey.mitmAboutClick(Sender);
end;

procedure TfrmDataEntry.mskedContactNumPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
  inherited;
  if (Error) then
  begin
    MessageDlg('Please enter a valid value.', mtError, [mbOK], 0);
    DisplayValue:= '';
    TcxTextEdit(Sender).SetFocus;
    Error := False;
  end;
end;

procedure TfrmDataEntry.SetIsAdmin(const Value: Boolean);
begin
  FIsAdmin := Value;
end;

procedure TfrmDataEntry.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmDataEntry.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.
