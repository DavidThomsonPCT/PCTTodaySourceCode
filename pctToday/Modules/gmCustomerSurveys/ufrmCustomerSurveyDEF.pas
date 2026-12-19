unit ufrmCustomerSurveyDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  System.Actions, Vcl.ActnList, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxDBEdit, cxLabel, JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, Winapi.ShellAPI,
  cxHyperLinkEdit, cxCalendar, Vcl.StdCtrls, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  cxDBData, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, cxCurrencyEdit,
  System.UITypes, dxUIAClasses;

type
  TfrmCustomerSurveyDEF = class(TForm)
    pnlToolBar: TPanel;
    Toolbar: TToolBar;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    Separator1: TToolButton;
    btnAdmin: TToolButton;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    qryJobInfo: TFDQuery;
    dsJobInfo: TDataSource;
    pnlJobInfo: TJvCaptionPanel;
    lblJobNum: TcxLabel;
    lblPart: TcxLabel;
    lblContractor: TcxLabel;
    cxLabel5: TcxLabel;
    edtJobNum: TcxDBTextEdit;
    edtPart: TcxDBTextEdit;
    edtContractor: TcxDBTextEdit;
    dsRolesContact: TDataSource;
    qryRolesContact: TFDQuery;
    dsContact: TDataSource;
    qryContact: TFDQuery;
    cxLabel1: TcxLabel;
    edtStreetNum: TcxDBTextEdit;
    edtStreetName: TcxDBTextEdit;
    edtJobLocation: TcxDBTextEdit;
    edtState: TcxDBTextEdit;
    edtZip: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    cxLabel6: TcxLabel;
    cxLabel7: TcxLabel;
    edtName: TcxDBTextEdit;
    cxLabel8: TcxLabel;
    edtCalcPhone: TcxDBTextEdit;
    cxLabel9: TcxLabel;
    edtEmail: TcxDBTextEdit;
    dsCustomerSurvey: TDataSource;
    datCustomerSurvey: TFDQuery;
    pnlStage: TJvCaptionPanel;
    cxLabel10: TcxLabel;
    edtEmailedDate: TcxDBDateEdit;
    edtEmailedBy: TcxDBTextEdit;
    cxLabel11: TcxLabel;
    cxLabel12: TcxLabel;
    edtCalledDate: TcxDBDateEdit;
    cxLabel13: TcxLabel;
    edtCalledBy: TcxDBTextEdit;
    cxLabel14: TcxLabel;
    edtTextDate: TcxDBDateEdit;
    cxLabel15: TcxLabel;
    edtTextBy: TcxDBTextEdit;
    cxLabel16: TcxLabel;
    edtCompleteDate: TcxDBDateEdit;
    cxLabel17: TcxLabel;
    edtCompleteBy: TcxDBTextEdit;
    GroupBox1: TGroupBox;
    cxLabel18: TcxLabel;
    cxLabel19: TcxLabel;
    cxLabel20: TcxLabel;
    cbCloseDetail: TcxDBLookupComboBox;
    qryClosedReason: TFDQuery;
    dsCloseReason: TDataSource;
    edtCloseDate: TcxDBDateEdit;
    edtCloseBy: TcxDBTextEdit;
    pnlFollowUp: TJvCaptionPanel;
    dsFollowUps: TDataSource;
    datFollowUps: TFDQuery;
    grdFollowUps: TcxGrid;
    tvFollowUps: TcxGridDBTableView;
    tvFollowUpsEntryDate: TcxGridDBColumn;
    tvFollowUpsUserName: TcxGridDBColumn;
    tvFollowUpsContact: TcxGridDBColumn;
    tvFollowUpsComments: TcxGridDBColumn;
    tvFollowUpsNextFollowup: TcxGridDBColumn;
    tvFollowUpsID: TcxGridDBColumn;
    tvFollowUpsJobNumber: TcxGridDBColumn;
    grdFollowUpsDBTableViewJobID: TcxGridDBColumn;
    lvFollowUps: TcxGridLevel;
    cxLabel21: TcxLabel;
    edtScore: TcxDBCurrencyEdit;
    qryStage: TFDQuery;
    cxLabel22: TcxLabel;
    edtBuyer: TcxDBTextEdit;
    cbContactRole: TcxDBLookupComboBox;
    btnContacts: TButton;
    cxLabel23: TcxLabel;
    edtCell: TcxDBTextEdit;
    lblLink: TcxLabel;
    edFormLink: TcxDBHyperLinkEdit;
    cxLabel24: TcxLabel;
    edtSales_Initial: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure edtEmailClick(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure datFollowUpsNewRecord(DataSet: TDataSet);
    procedure datFollowUpsBeforePost(DataSet: TDataSet);
    procedure datFollowUpsAfterPost(DataSet: TDataSet);
    procedure datCustomerSurveyAfterOpen(DataSet: TDataSet);
    procedure datCustomerSurveyAfterPost(DataSet: TDataSet);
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
    procedure tvFollowUpsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnAdminClick(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtCloseDatePropertiesEditValueChanged(Sender: TObject);
    procedure edtEmailedDatePropertiesChange(Sender: TObject);
    procedure edtCalledDatePropertiesChange(Sender: TObject);
    procedure edtTextDatePropertiesChange(Sender: TObject);
    procedure edtCompleteDatePropertiesChange(Sender: TObject);
    procedure datCustomerSurveyNewRecord(DataSet: TDataSet);
    procedure datCustomerSurveyBeforePost(DataSet: TDataSet);
    procedure btnContactsClick(Sender: TObject);
  private
    FUserID: String;
    FJobID: integer;
    FIsAdmin: Boolean;
    procedure GetStage(const aJobID: integer);
    procedure LockDown;
    procedure GetSurveyData();
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
    property IsAdmin: Boolean read FIsAdmin write FIsAdmin;
  end;

var
  frmCustomerSurveyDEF: TfrmCustomerSurveyDEF;

implementation

{$R *.dfm}

uses udmCustomerSurveys, ugasBinder, ufrmAssignRole;

procedure TfrmCustomerSurveyDEF.acCancelExecute(Sender: TObject);
begin
  datCustomerSurvey.Cancel;
  datFollowUps.Cancel;
  datCustomerSurvey.Close;
  datCustomerSurvey.ParamByName('JobID').Value := FJobID;
  datCustomerSurvey.Open;
  datFollowUps.Close;
  datFollowUps.ParamByName('JobID').Value := FJobID;
  datFollowUps.Open;
end;

procedure TfrmCustomerSurveyDEF.acSaveExecute(Sender: TObject);
begin
  if datCustomerSurvey.State in [dsInsert, dsEdit] then datCustomerSurvey.Post;
  if datFollowUps.State in [dsInsert, dsEdit] then datFollowUps.Post;

  datCustomerSurvey.Close;
  datCustomerSurvey.ParamByName('JobID').Value := FJobID;
  datCustomerSurvey.Open;

  datFollowUps.Close;
  datFollowUps.ParamByName('JobID').Value := FJobID;
  datFollowUps.Open;
end;

procedure TfrmCustomerSurveyDEF.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datCustomerSurvey.Active and (datCustomerSurvey.State in [dsInsert, dsEdit])) or
      (datFollowUps.Active and (datFollowUps.State in [dsInsert, dsEdit]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmCustomerSurveyDEF.btnAdminClick(Sender: TObject);
begin
  LockDown;
end;

procedure TfrmCustomerSurveyDEF.btnContactsClick(Sender: TObject);
var
  frmAssignRole: TfrmAssignRole;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmAssignRole := TfrmAssignRole.Create(Self);
  try
    frmAssignRole.JobID := FJobID;
    frmAssignRole.UserID := FUserID;
    frmAssignRole.ShowModal;
  finally
    frmAssignRole.Release;
    GetSurveyData();
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmCustomerSurveyDEF.datCustomerSurveyAfterOpen(DataSet: TDataSet);
begin
  GetStage(FJobID);
  LockDown;
end;

procedure TfrmCustomerSurveyDEF.datCustomerSurveyAfterPost(DataSet: TDataSet);
begin
  GetStage(FJobID);
end;

procedure TfrmCustomerSurveyDEF.datCustomerSurveyBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('LastChangeDate').AsDateTime := Now;
  DataSet.FieldByName('LastChangeBy').AsString := FUserID;
end;

procedure TfrmCustomerSurveyDEF.datCustomerSurveyNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('LastChangeDate').AsDateTime := Now;
  DataSet.FieldByName('LastChangeBy').AsString := FUserID;
end;

procedure TfrmCustomerSurveyDEF.datFollowUpsAfterPost(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('NextFollowup').IsNull) then
  begin
    if not(datCustomerSurvey.State in [dsEdit]) then datCustomerSurvey.Edit;
    datCustomerSurvey.FieldByName('NextFollowUpDate').AsDateTime := DataSet.FieldByName('NextFollowUp').AsDateTime;
    datCustomerSurvey.FieldByName('NextFollowUpBy').AsString := DataSet.FieldByName('UserName').AsString;
    datCustomerSurvey.Post;
  end;
end;

procedure TfrmCustomerSurveyDEF.datFollowUpsBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('NextFollowup').IsNull then
  begin
    MessageDlg('Please Enter a FollowUp Date.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmCustomerSurveyDEF.datFollowUpsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobNumber').AsInteger := qryJobInfo.FieldByName('JobNum').AsInteger;
  DataSet.FieldByName('UserName').AsString := FUserID;
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('EntryDate').AsDateTime := now;
end;

procedure TfrmCustomerSurveyDEF.edtCalledDatePropertiesChange(Sender: TObject);
begin
  if datCustomerSurvey.State in [dsEdit, dsInsert] then
  begin
    if Length(edtCalledDate.Text) = 0 then
      datCustomerSurvey.FieldByName('CalledBy').Clear
    else
      datCustomerSurvey.FieldByName('CalledBy').AsString := FUserID;
  end;
end;

procedure TfrmCustomerSurveyDEF.edtCloseDatePropertiesEditValueChanged(
  Sender: TObject);
begin
  edtCloseBy.Text := FUserID;
end;

procedure TfrmCustomerSurveyDEF.edtCompleteDatePropertiesChange(
  Sender: TObject);
begin
  if datCustomerSurvey.State in [dsEdit, dsInsert] then
  begin
    if Length(edtCompleteDate.Text) = 0 then
      datCustomerSurvey.FieldByName('CompleteBy').Clear
    else
      datCustomerSurvey.FieldByName('CompleteBy').AsString := FUserID;
  end;
end;

procedure TfrmCustomerSurveyDEF.edtEmailClick(Sender: TObject);
begin
  ShellExecute(self.WindowHandle, 'open', PChar(edtEmail.text), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmCustomerSurveyDEF.edtEmailedDatePropertiesChange(Sender: TObject);
begin
  if datCustomerSurvey.State in [dsEdit, dsInsert] then
  begin
    if Length(edtEmailedDate.Text) = 0 then
      datCustomerSurvey.FieldByName('EmailedBy').Clear
    else
      datCustomerSurvey.FieldByName('EmailedBy').AsString := FUserID;
  end;
end;

procedure TfrmCustomerSurveyDEF.edtTextDatePropertiesChange(Sender: TObject);
begin
  if datCustomerSurvey.State in [dsEdit, dsInsert] then
  begin
    if Length(edtTextDate.Text) = 0 then
      datCustomerSurvey.FieldByName('TextBy').Clear
    else
      datCustomerSurvey.FieldByName('TextBy').AsString := FUserID;
  end;
end;

procedure TfrmCustomerSurveyDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datCustomerSurvey.State in [dsInsert, dsEdit]) or (datFollowUps.State in [dsInsert, dsEdit]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datCustomerSurvey.State in [dsInsert, dsEdit] then datCustomerSurvey.Post;
      if datFollowUps.State in [dsInsert, dsEdit] then datFollowUps.Post;
    end;
  end;
end;

procedure TfrmCustomerSurveyDEF.FormShow(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;

  btnAdmin.Enabled := FIsAdmin;

  GetSurveyData();

  toolbar.SetFocus;
  Screen.Cursor := crDefault;
end;

procedure TfrmCustomerSurveyDEF.GetStage(const aJobID: integer);
begin
  qryStage.Close;
  qryStage.ParamByName('JobID').AsInteger := aJobID;
  qryStage.Open();
  pnlStage.Caption := 'Survey Stage - '+ qryStage.FieldByName('Stage').AsString;
  qryStage.Close;
end;

procedure TfrmCustomerSurveyDEF.GetSurveyData();
var
  sFormLink: String;
begin
  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobID').Value := FJobID;
  qryJobInfo.Open();

  qryRolesContact.Close;
  qryRolesContact.ParamByName('JobID').Value := FJobID;
  qryRolesContact.Open();

  qryContact.Close;
  qryContact.Open();

  qryClosedReason.Close;
  qryClosedReason.Open();

  datCustomerSurvey.Close;
  datCustomerSurvey.ParamByName('JobID').Value := FJobID;
  datCustomerSurvey.Open;

  sFormLink := datCustomerSurvey.FieldByName('FormLink').AsString;
  if Length(sFormLink) = 0 then
  begin
    sFormLink := dmCustomerSurveys.SurveyDoc(qryJobInfo.FieldByName('JobNum').AsInteger);
    if Length(sFormLink) > 0 then
    begin
      datCustomerSurvey.Edit;
      datCustomerSurvey.FieldByName('FormLink').AsString  := sFormLink;
      if FileExists(sFormLink) then datCustomerSurvey.Post;
    end;
  end;

  datFollowUps.Close;
  datFollowUps.ParamByName('JobID').Value := FJobID;
  datFollowUps.Open;

  Caption:= 'Customer Survey Data Entry for Job#' + qryJobInfo.FieldByName('JobNumPart').AsString;
end;

procedure TfrmCustomerSurveyDEF.LockDown;
begin
  cbContactRole.Enabled := (datCustomerSurvey.FieldByName('CloseDate').IsNull) or (btnAdmin.Down);
  edtScore.Enabled := cbContactRole.Enabled;
  edtEmailedDate.Enabled := cbContactRole.Enabled;
  edtCalledDate.Enabled := cbContactRole.Enabled;
  edtTextDate.Enabled := cbContactRole.Enabled;
  edtCompleteDate.Enabled := cbContactRole.Enabled;
  cbCloseDetail.Enabled := cbContactRole.Enabled;
  edtCloseDate.Enabled := cbContactRole.Enabled;
end;

procedure TfrmCustomerSurveyDEF.tvFollowUpsCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
      (ARecord.RecordIndex <> -1) then AAllow:= False;
end;

procedure TfrmCustomerSurveyDEF.tvFollowUpsColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmCustomerSurveyDEF.tvFollowUpsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCustomerSurveyDEF.tvFollowUpsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  if ((TcxGridDBTableView(Sender).Controller.FocusedRowIndex = -1) and
       ((AItem = tvFollowUpsContact) or
        (AItem = tvFollowUpsComments) or
         (AItem = tvFollowUpsNextFollowup))) then
    AAllow := True
  else
    AAllow := False;
end;

procedure TfrmCustomerSurveyDEF.tvFollowUpsEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmCustomerSurveyDEF.tvFollowUpsKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if tvFollowUps.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

end.
