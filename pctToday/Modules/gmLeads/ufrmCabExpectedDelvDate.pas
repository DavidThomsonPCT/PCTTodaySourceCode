unit ufrmCabExpectedDelvDate;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxTextEdit, cxCalendar, cxCurrencyEdit, cxMemo,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, Vcl.ComCtrls, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Vcl.ExtCtrls, Data.Win.ADODB, cxContainer,
  cxDBEdit, Vcl.StdCtrls, cxLabel, cxDBLabel, cxMaskEdit, cxDropDownEdit,
  cxDBLookupComboBox, System.UITypes;

type
  TfrmCabExpectedDelvDate = class(TForm)
    datChangeLog: TADODataSet;
    dsChangeLog: TDataSource;
    pnlToolBar: TPanel;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    ToolBar1: TToolBar;
    btnSave: TToolButton;
    ToolButton2: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    grdChangelog: TcxGrid;
    tvChangelog: TcxGridDBTableView;
    lvChangelog: TcxGridLevel;
    tvChangelogID: TcxGridDBColumn;
    tvChangelogLoginDate: TcxGridDBColumn;
    tvChangelogLoginBy: TcxGridDBColumn;
    tvChangelogContactPerson: TcxGridDBColumn;
    tvChangelogExpectedDeliveryDate: TcxGridDBColumn;
    tvChangelogComments: TcxGridDBColumn;
    tvChangelogJobID: TcxGridDBColumn;
    updExpectedDeliveryDate: TADOCommand;
    tvChangelogWeeksFromDateEntered: TcxGridDBColumn;
    Label1: TLabel;
    datJobLeadTime: TADODataSet;
    dsJobLeadTime: TDataSource;
    edtJobLeadime: TcxDBCurrencyEdit;
    edtJobComments: TcxDBMemo;
    Label2: TLabel;
    edtLoginBy: TcxDBTextEdit;
    edtLoginDate: TcxDBDateEdit;
    Label3: TLabel;
    tvChangelogJobStatus: TcxGridDBColumn;
    qryJobStatus: TADODataSet;
    dsJobStatus: TDataSource;
    tvChangelogCabLeadWeeks: TcxGridDBColumn;
    updJobStatus: TADOCommand;
    procedure tvChangelogCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvChangelogColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvChangelogCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvChangelogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvChangelogEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure datChangeLogNewRecord(DataSet: TDataSet);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datChangeLogAfterPost(DataSet: TDataSet);
    procedure datJobLeadTimeNewRecord(DataSet: TDataSet);
    procedure datJobLeadTimeBeforePost(DataSet: TDataSet);
    procedure datChangeLogBeforePost(DataSet: TDataSet);
  private
    FJobID: integer;
    FUserID: String;
    procedure SetJobID(const Value: integer);
    procedure SetUserID(const Value: String);
    procedure GetChangeLog(const aJobID: integer);
    procedure GetJobLeadTime(const aJobID: integer);
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write SetJobID;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmCabExpectedDelvDate: TfrmCabExpectedDelvDate;

implementation

{$R *.dfm}

uses udmLeads;

procedure TfrmCabExpectedDelvDate.acCancelExecute(Sender: TObject);
begin
  datChangelog.Cancel;
  datJobLeadTime.Cancel;

  GetChangeLog(FJobID);
  GetJobLeadTime(FJobID);
end;

procedure TfrmCabExpectedDelvDate.acSaveExecute(Sender: TObject);
begin
  if (MessageDlg('Are you sure you want to update the Lead Time?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    if datChangeLog.State in [dsEdit, dsInsert] then datChangelog.Post;
    if datJobLeadTime.State in [dsEdit, dsInsert] then datJobLeadTime.Post;

    GetChangeLog(FJobID);
    GetJobLeadTime(FJobID);
  end
  else
  begin
    btnCancel.Click;
  end;
end;

procedure TfrmCabExpectedDelvDate.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    ((datChangeLog.Active) and (datChangelog.State in [dsEdit, dsInsert])) or
    ((datJobLeadTime.Active) and (datJobLeadTime.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmCabExpectedDelvDate.datChangeLogAfterPost(DataSet: TDataSet);
begin
  updExpectedDeliveryDate.Parameters.ParamByName('JobID').Value := FJobID;
  updExpectedDeliveryDate.Parameters.ParamByName('ExpectedDate').Value := DataSet.FieldByName('ExpectedDeliveryDate').AsString;
  updExpectedDeliveryDate.Execute;

  updJobStatus.Parameters.ParamByName('JobID').Value := FJobID;
  updJobStatus.Parameters.ParamByName('JobStatus').Value := DataSet.FieldByName('JobStatus').AsString;
  updJobStatus.Execute;

  DataSet.Refresh;
end;

procedure TfrmCabExpectedDelvDate.datChangeLogBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('JobStatus').IsNull then
  begin
    MessageDlg('Please select a Job Status.', mtWarning, [mbOK], 0);
    Abort;
  end;
  if DataSet.FieldByName('ExpectedDeliveryDate').IsNull then
  begin
    MessageDlg('Please enter a Customer Expected Cab. Delivery Date.', mtWarning, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmCabExpectedDelvDate.datChangeLogNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('LoginBy').AsString := FUserID;
  DataSet.FieldByName('LoginDate').AsDateTime := Now;
end;

procedure TfrmCabExpectedDelvDate.datJobLeadTimeBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('Comments').AsString) = 0 then
  begin
    MessageDlg('Please enter a comment.', mtWarning, [mbOK], 0);
    Abort;
  end;

  DataSet.FieldByName('LoginBy').AsString := FUserID;
  DataSet.FieldByName('LoginDate').AsDateTime := Now;
end;

procedure TfrmCabExpectedDelvDate.datJobLeadTimeNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('LoginBy').AsString := FUserID;
  DataSet.FieldByName('LoginDate').AsDateTime := Now;
end;

procedure TfrmCabExpectedDelvDate.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datChangeLog.State in [dsEdit, dsInsert]) or (datJobLeadTime.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datChangeLog.State in [dsEdit, dsInsert] then datChangeLog.Post;
      if datJobLeadTime.State in [dsEdit, dsInsert] then datJobLeadTime.Post;
    end;
  end;
end;

procedure TfrmCabExpectedDelvDate.FormShow(Sender: TObject);
begin
  qryJobStatus.Close;
  qryJobStatus.Open;

  GetChangeLog(FJobID);
  GetJobLeadTime(FJobID);

  grdChangelog.SetFocus;
end;

procedure TfrmCabExpectedDelvDate.GetChangeLog(const aJobID: integer);
begin
  datChangeLog.Close;
  datChangeLog.Parameters.ParamByName('JobID').Value := FJobID;
  datChangelog.Open;
end;

procedure TfrmCabExpectedDelvDate.GetJobLeadTime(const aJobID: integer);
begin
  datJobLeadTime.Close;
  datJobLeadTime.Parameters.ParamByName('JobID').Value := FJobID;
  datJobLeadTime.Open;
end;

procedure TfrmCabExpectedDelvDate.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmCabExpectedDelvDate.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmCabExpectedDelvDate.tvChangelogCanFocusRecord(Sender: TcxCustomGridTableView;
  ARecord: TcxCustomGridRecord; var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
        (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmCabExpectedDelvDate.tvChangelogColumnHeaderClick(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmCabExpectedDelvDate.tvChangelogCustomDrawColumnHeader(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCabExpectedDelvDate.tvChangelogEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  if ((tvChangelog.Controller.FocusedRowIndex = -1) and
      (AItem <> tvChangelogLoginDate) and
        (AItem <> tvChangelogLoginBy)) then
    AAllow := True
  else
    AAllow := False;
end;

procedure TfrmCabExpectedDelvDate.tvChangelogEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

end.
