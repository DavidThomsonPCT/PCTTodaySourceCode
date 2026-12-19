unit ufrmSalesMeasureDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, udmDeliverySchedule, PCTPrint,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, System.Actions, Vcl.ActnList,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, cxTextEdit,
  cxCalendar, cxDropDownEdit, cxDBLookupComboBox, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  Data.Win.ADODB, cxContainer, cxMaskEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBEdit, Vcl.StdCtrls, cxHyperLinkEdit, cxCheckBox, System.UITypes, Vcl.Menus,
  ufrmJobContactList;

type
  TfrmSalesMeasureDEF = class(TForm)
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    ToolButton3: TToolButton;
    ToolButton2: TToolButton;
    datJobFieldMeasure: TADODataSet;
    dsJobFieldMeasure: TDataSource;
    datFollowUp: TADODataSet;
    dsFollowUp: TDataSource;
    pnlTop: TPanel;
    pnlMain: TPanel;
    JvCaptionPanel1: TJvCaptionPanel;
    pnlJobInfo: TJvCaptionPanel;
    qryJobContacts: TADODataSet;
    dsJobContacts: TDataSource;
    qryJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    gbJobInfo: TGroupBox;
    lbljobnum: TLabel;
    lblpart: TLabel;
    lblJobOwner: TLabel;
    lblBuyer: TLabel;
    lblSalesRep: TLabel;
    lbljobname: TLabel;
    edtOwner: TcxDBTextEdit;
    edtBuyer: TcxDBTextEdit;
    edtSalesRep: TcxDBTextEdit;
    edtJobNum: TcxDBTextEdit;
    edtPart: TcxDBTextEdit;
    edtJobName: TcxDBTextEdit;
    gbJobSiteInfo: TGroupBox;
    lblcity: TLabel;
    lblstate: TLabel;
    lblzip: TLabel;
    lblsuitepobox: TLabel;
    lblstreetname: TLabel;
    lblstreetnum: TLabel;
    edtStreetNum: TcxDBTextEdit;
    edtCity: TcxDBTextEdit;
    edtState: TcxDBTextEdit;
    edtZip: TcxDBTextEdit;
    edtSuitePOBox: TcxDBTextEdit;
    edtStreetName: TcxDBTextEdit;
    pnlContacts: TJvCaptionPanel;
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
    pnlFollowUp: TJvCaptionPanel;
    grdFollowUps: TcxGrid;
    tvFollowUps: TcxGridDBTableView;
    tvFollowUpsAppID: TcxGridDBColumn;
    tvFollowUpsdatelogged: TcxGridDBColumn;
    tvFollowUpsuserlogged: TcxGridDBColumn;
    tvFollowUpsTeamCombo: TcxGridDBColumn;
    tvFollowUpsTeamText: TcxGridDBColumn;
    tvFollowUpscontact: TcxGridDBColumn;
    tvFollowUpswhy: TcxGridDBColumn;
    tvFollowUpsactiontaken: TcxGridDBColumn;
    tvFollowUpschangeto: TcxGridDBColumn;
    tvFollowUpsProductType: TcxGridDBColumn;
    lvFollowUps: TcxGridLevel;
    Label5: TLabel;
    ckReadyForMeasure: TcxCheckBox;
    Label6: TLabel;
    edtReadyForMeasureDate: TcxDBDateEdit;
    Label8: TLabel;
    edtReadyForMeasureBy: TcxDBTextEdit;
    Label9: TLabel;
    edtScheduledForMeasure: TcxDBDateEdit;
    Label10: TLabel;
    edtFirstMeasureCompleted: TcxDBDateEdit;
    Label11: TLabel;
    ckSecondMeasureNeeded: TcxDBCheckBox;
    Label15: TLabel;
    ckReadyForSecondMeasure: TcxDBCheckBox;
    Label12: TLabel;
    edtSecondScheduledMeasureDate: TcxDBDateEdit;
    Label13: TLabel;
    edtSecondMeasureCompletedDate: TcxDBDateEdit;
    Label14: TLabel;
    edtFinalFieldMeasure: TcxDBDateEdit;
    dsMethodOfContactJobs: TDataSource;
    qryMethodOfContactJobs: TADODataSet;
    pmClearContacts: TPopupMenu;
    Clear1: TMenuItem;
    updJobRole: TADOCommand;
    procedure tvFollowUpsCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvFollowUpsColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvFollowUpsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvFollowUpsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvFollowUpsEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure ckReadyForMeasurePropertiesEditValueChanged(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acCancelExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure datFollowUpBeforePost(DataSet: TDataSet);
    procedure datFollowUpNewRecord(DataSet: TDataSet);
    procedure datJobFieldMeasureBeforePost(DataSet: TDataSet);
    procedure datJobFieldMeasureAfterOpen(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure tvJobContactsDblClick(Sender: TObject);
    procedure tvJobContactsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure Clear1Click(Sender: TObject);
  private
    FJobID: integer;
    FUserID: string;
    function JobNumPart(const aJobNum, aPart: String): String;
    procedure UpdateJobRole(const aRole: String; const aJobID: Integer);
    procedure GetJobContacts(const aJobID: Integer);
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmSalesMeasureDEF: TfrmSalesMeasureDEF;

implementation

{$R *.dfm}

procedure TfrmSalesMeasureDEF.acCancelExecute(Sender: TObject);
begin
  datFollowUp.Cancel;
  datJobFieldMeasure.Cancel;
end;

procedure TfrmSalesMeasureDEF.acSaveExecute(Sender: TObject);
begin
  if datFollowUp.State in dsEditmodes then datFollowUp.Post;
  if datJobFieldMeasure.State in dsEditmodes then datJobFieldMeasure.Post;
end;

procedure TfrmSalesMeasureDEF.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datFollowUp.Active and (datFollowUp.State in dsEditmodes)) or
     (datJobFieldMeasure.Active and (datJobFieldMeasure.State in dsEditmodes));
  acCancel.Enabled := acSAve.Enabled;
end;

procedure TfrmSalesMeasureDEF.ckReadyForMeasurePropertiesEditValueChanged(
  Sender: TObject);
var
  DS: TDataSet;
begin
  if not ckReadyForMeasure.Focused then Exit; // ignore changes that come from record navigation or loading

  DS := edtReadyForMeasureBy.DataBinding.DataSource.DataSet;
  if not (DS.State in dsEditModes) then DS.Edit;
  if ckReadyForMeasure.Checked then
  begin
    DS.FieldByName(edtReadyForMeasureBy.DataBinding.DataField).AsString := FUserID;
    DS.FieldByName(edtReadyForMeasureDate.DataBinding.DataField).AsDateTime := Now;
  end
  else
  begin
    DS.FieldByName(edtReadyForMeasureBy.DataBinding.DataField).Clear;
    DS.FieldByName(edtReadyForMeasureDate.DataBinding.DataField).Clear;
  end;

end;

procedure TfrmSalesMeasureDEF.Clear1Click(Sender: TObject);
var
  iRecordID: Integer;
  sRole: String;
begin
  iRecordID := tvJobContacts.Controller.SelectedRecords[0].RecordIndex;
  sRole := VarToStr(tvJobContacts.DataController.GetValue(iRecordID, tvJobContactsRoleType.Index));
  UpdateJobRole(sRole, FJobID);
  GetJobContacts(FJobID);
end;

procedure TfrmSalesMeasureDEF.datJobFieldMeasureAfterOpen(DataSet: TDataSet);
begin
  ckReadyForMeasure.Checked := DataSet.FieldByName('ReadyForMeasure').AsBoolean;
end;

procedure TfrmSalesMeasureDEF.datJobFieldMeasureBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('ReadyForMeasure').AsBoolean := ckReadyForMeasure.Checked;
end;

procedure TfrmSalesMeasureDEF.datFollowUpBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('FollowUpSource').AsString) = 0 then
  begin
    MessageDlg('Please select a Team.', mtWarning, [mbOK], 0);
    abort;
  end;

  if Length(DataSet.FieldByName('Contact').AsString) = 0 then
  begin
    MessageDlg
      ('Please fill in the ''Contact'' field before posting a new follow-up record.',
      mtError, [mbOK], 0);
    abort;
  end;

  if Length(DataSet.FieldByName('Why').AsString) = 0 then
  begin
    MessageDlg
      ('Please fill in the ''Why'' field before posting a new follow-up record.',
      mtError, [mbOK], 0);
    abort;
  end;

  if DataSet.FieldByName('changeto').IsNull then
  begin
    MessageDlg
      ('Please fill in the ''Follow-up Date'' field before posting a new follow-up record.',
      mtError, [mbOK], 0);
    abort;
  end;

  if DataSet.FieldByName('ActionTaken').IsNull then
  begin
    MessageDlg
      ('Please fill in the ''Contact Method'' field before posting a new follow-up record.',
      mtError, [mbOK], 0);
    abort;
  end;
end;

procedure TfrmSalesMeasureDEF.datFollowUpNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('datelogged').AsDateTime := Now;
  DataSet.FieldByName('userlogged').AsString := FUserID;
  DataSet.FieldByName('FollowUpSource').AsString := 'Cab';
  DataSet.FieldByName('JobID_New').AsInteger := FJobID;
  DataSet.FieldByName('JobID').AsString :=
    JobNumPart(qryJobInfo.FieldByName('JobNum').AsString, qryJobInfo.FieldByName('Part').AsString);
  DataSet.FieldByName('fielda').Value := 'FollowUp';
  DataSet.FieldByName('ProductType').Value := 'General Bid';
end;

procedure TfrmSalesMeasureDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datFollowUp.State in dsEditModes) or (datJobFieldMeasure.State in dsEditModes) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if (datFollowUp.State in dsEditModes) then datFollowUp.Post;
      if (datJobFieldMeasure.State in dsEditModes) then datJobFieldMeasure.Post;
    end
    else
    begin
      datFollowUp.Cancel;
      datJobFieldMeasure.Cancel;
    end;
  end;
end;

procedure TfrmSalesMeasureDEF.FormShow(Sender: TObject);
begin
  GetJobContacts(FJobID);

  datFollowUp.Close;
  datFollowUp.Parameters.ParamByName('JobID').Value := FJobID;
  datFollowUp.Open;

  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
  qryJobInfo.Open;

  qryMethodOfContactJobs.Close;
  qryMethodOfContactJobs.Open;

  datJobFieldMeasure.Close;
  datJobFieldMeasure.Parameters.ParamByName('JobID').Value := FJobID;
  datJobFieldMeasure.Open;
end;

procedure TfrmSalesMeasureDEF.GetJobContacts(const aJobID: Integer);
begin
  qryJobContacts.Close;
  qryJobContacts.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobContacts.Open;
end;

function TfrmSalesMeasureDEF.JobNumPart(const aJobNum, aPart: String): String;
begin
  Result := '';
  if Length(aPart) > 0 then
    Result := aJobNum + '-' + aPart
  else
    Result := aJobNum;
end;

procedure TfrmSalesMeasureDEF.tvFollowUpsCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
      (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmSalesMeasureDEF.tvFollowUpsColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmSalesMeasureDEF.tvFollowUpsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmSalesMeasureDEF.tvFollowUpsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  if ((tvFollowUps.Controller.FocusedRowIndex = -1) and
       (AItem <> tvFollowUpsdatelogged) and
        (AItem <> tvFollowUpsuserlogged)) then
    AAllow := True
  else
    AAllow := False;
end;

procedure TfrmSalesMeasureDEF.tvFollowUpsEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_DOWN) or (Key = VK_UP) then abort;
end;

procedure TfrmSalesMeasureDEF.tvJobContactsDblClick(Sender: TObject);
var
  iRecordID: Integer;
  sRole, sContactID: String;
  frmJobContactList: TfrmJobContactList;
  SelectedContactID: Integer;
begin
  inherited;
  Screen.Cursor := crHourglass;
  iRecordID := tvJobContacts.Controller.SelectedRecords[0].RecordIndex;
  sRole := VarToStr(tvJobContacts.DataController.GetValue(iRecordID,
    tvJobContactsRoleType.Index));
  sContactID := VarToStr(tvJobContacts.DataController.GetValue(iRecordID,
    tvJobContactsID.Index));

  frmJobContactList := TfrmJobContactList.Create(Self);
  try
    frmJobContactList.JobID := FJobID;
    frmJobContactList.Role := sRole;
    frmJobContactList.UserID := UserID;
    frmJobContactList.SelectedContactID := StrToIntDef(sContactID, 0);
    frmJobContactList.ShowModal;
  finally
    frmJobContactList.Release;
    Screen.Cursor := crDefault;
    if SelectedContactID <> -1 then
    begin
      GetJobContacts(FJobID);
    end;
  end;

end;

procedure TfrmSalesMeasureDEF.tvJobContactsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvJobContactsEmail then AAllow := True;
end;

procedure TfrmSalesMeasureDEF.UpdateJobRole(const aRole: String;
  const aJobID: Integer);
var
  SQL: String;
begin
  SQL := 'UPDATE PCJobData SET Role_' + StringReplace(aRole, ' ', '_',
    [rfReplaceAll]) + ' = NULL WHERE ID = ' + IntToStr(aJobID);

  updJobRole.CommandText := SQL;
  updJobRole.Execute;
end;

end.
