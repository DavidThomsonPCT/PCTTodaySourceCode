unit ufrmMaintForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, ToolWin, dxSkinsCore,
  cxImage, cxCurrencyEdit, cxDBEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  cxControls, cxContainer, cxEdit, cxTextEdit, StdCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxStyles, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, DB, cxDBData, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, cxMemo, cxLookAndFeels, cxLookAndFeelPainters,
  cxNavigator, dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations, Vcl.AppEvnts, System.UITypes, Data.Win.ADODB,
  System.Actions, Vcl.ActnList, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  Vcl.Grids, Vcl.DBGrids, JvLabel, JvDBControls;

type
  TfrmMaintForm = class(TForm)
    pnlEmployee: TJvCaptionPanel;
    pnlFollowup: TJvCaptionPanel;
    grdChangeLog: TcxGrid;
    tvChangeLog: TcxGridDBTableView;
    tvChangeLogID: TcxGridDBColumn;
    tvChangeLogLogInDate: TcxGridDBColumn;
    tvChangeLogLoggedInBy: TcxGridDBColumn;
    tvChangeLogCategory: TcxGridDBColumn;
    tvChangeLogComments: TcxGridDBColumn;
    lvChangeLog: TcxGridLevel;
    Label3: TLabel;
    Label4: TLabel;
    tvChangeLogTaskDate: TcxGridDBColumn;
    tvChangeLogTime: TcxGridDBColumn;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    edRequestedBy: TcxDBTextEdit;
    Label2: TLabel;
    Label5: TLabel;
    cbRequestedDate: TcxDBDateEdit;
    Label6: TLabel;
    tvChangeLogRequestID: TcxGridDBColumn;
    memComments: TcxDBMemo;
    Label8: TLabel;
    cbStageDate: TcxDBDateEdit;
    tvChangeLogAction: TcxGridDBColumn;
    tvChangeLogFollowUpDate: TcxGridDBColumn;
    Label1: TLabel;
    cbStage: TcxDBComboBox;
    Label7: TLabel;
    cbNextFollowup: TcxDBDateEdit;
    datRequest: TADODataSet;
    datChangeLog: TADODataSet;
    dsRequest: TDataSource;
    dsChangeLog: TDataSource;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    qryDept: TADODataSet;
    dsDept: TDataSource;
    cbDept: TcxDBLookupComboBox;
    qryEquipmentList: TADODataSet;
    dsEquipmentList: TDataSource;
    cbEquipID: TcxDBLookupComboBox;
    Label9: TLabel;
    cbPriority: TcxDBComboBox;
    btnAdmin: TToolButton;
    procedure FormShow(Sender: TObject);
    procedure tvChangeLogKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvChangeLogCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvChangeLogColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvChangeLogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvChangeLogEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure cbStagePropertiesEditValueChanged(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datChangeLogBeforePost(DataSet: TDataSet);
    procedure datRequestNewRecord(DataSet: TDataSet);
    procedure cbEquipIDPropertiesChange(Sender: TObject);
    procedure datRequestAfterPost(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datChangeLogNewRecord(DataSet: TDataSet);
    procedure datChangeLogAfterOpen(DataSet: TDataSet);
    procedure tvChangeLogCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure btnAdminClick(Sender: TObject);
  private
    FEquipID, FRequestID: integer;
    FDept, FEquipment: String;
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    sGrid : String;
    property RequestID: integer read FRequestID write FRequestID;
    property EquipID: integer read FEquipID write FEquipID;
    property Dept: String read FDept write FDept;
    property Equipment: String read FEquipment write FEquipment;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmMaintForm: TfrmMaintForm;

implementation

uses ufrmMaintenance, udmMaintenance, uGasBinder, ufrmMaintAddItem;

{$R *.dfm}

procedure TfrmMaintForm.acCancelExecute(Sender: TObject);
begin
  inherited;
  datRequest.Cancel;
  datChangeLog.Cancel;
end;

procedure TfrmMaintForm.acSaveExecute(Sender: TObject);
begin
  inherited;
  if datRequest.State in [dsEdit, dsinsert] then datRequest.Post;
  if datChangeLog.State in [dsEdit, dsinsert] then datChangeLog.Post;
end;

procedure TfrmMaintForm.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled :=
    (datRequest.Active and (datRequest.State in [dsEdit, dsinsert])) or
      (datChangeLog.Active and (datChangeLog.State in [dsEdit, dsinsert]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmMaintForm.btnAdminClick(Sender: TObject);
begin
  cbDept.Enabled := btnAdmin.Down;
  cbEquipID.Enabled := btnAdmin.Down;
end;

procedure TfrmMaintForm.cbEquipIDPropertiesChange(Sender: TObject);
begin
  inherited;
  FEquipID := qryEquipmentList.FieldByName('ID').AsInteger;
end;

procedure TfrmMaintForm.cbStagePropertiesEditValueChanged(Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
  cbStageDate.Text := DateTimeToStr(Now);
end;

procedure TfrmMaintForm.datChangeLogAfterOpen(DataSet: TDataSet);
begin
  grdChangeLog.Enabled := True;
end;

procedure TfrmMaintForm.datChangeLogBeforePost(DataSet: TDataSet);
begin
  inherited;
  if Length(DataSet.FieldByName('Action').AsString) = 0 then
  begin
    MessageDlg('Please fill in the ''Action'' field before saving the record.', mtError, [mbOK],0);
    Abort;
  end;

  if Length(DataSet.FieldByName('Comments').AsString) = 0 then
  begin
    MessageDlg('Please fill in the ''Comments'' field before saving the record.', mtError, [mbOK],0);
    Abort;
  end;

  if DataSet.FieldByName('Time').AsFloat = 0 then
  begin
    MessageDlg('Please fill in the ''Time'' field before saving the record.', mtError, [mbOK],0);
    Abort;
  end;
end;

procedure TfrmMaintForm.datChangeLogNewRecord(DataSet: TDataSet);
begin
  Dataset.FieldByName('LoggedInBy').AsString := FUserID;
  DataSet.FieldByName('LoggedInDate').AsDateTime := Now;
  DataSet.FieldByName('TaskDate').AsDateTime := Now;
  DataSet.FieldByName('EquipID').AsString := IntToStr(FEquipID);
  DataSet.FieldByName('RequestID').AsString := IntToStr(FRequestID);
end;

procedure TfrmMaintForm.datRequestAfterPost(DataSet: TDataSet);
begin
  inherited;
  FRequestID  := DataSet.FieldbyName('ID').AsInteger;

  datChangeLog.Close;
  datChangeLog.Parameters.ParamByName('RequestID').Value := FRequestID;
  datChangeLog.Open;
end;

procedure TfrmMaintForm.datRequestNewRecord(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('EquipID').AsString := IntToStr(FEquipID);
  Dataset.FieldByName('RequestedBy').AsString := FUserID;
  DataSet.FieldByName('RequestedDate').AsDateTime := Now;
  DataSet.FieldByName('Stage').AsString := '1 - Review/Assess';
  DataSet.FieldByName('Dept').AsString := FDept;
  DataSet.FieldByName('Equipment').AsString := FEquipment;
end;

procedure TfrmMaintForm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datRequest.State in [dsInsert, dsEdit]) or (datChangeLog.State in [dsInsert, dsEdit]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datRequest.State in [dsInsert, dsEdit] then datRequest.Post;
      if datChangeLog.State in [dsInsert, dsEdit] then datChangeLog.Post;
    end;
  end;
end;

procedure TfrmMaintForm.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  qryDept.Close;
  qryDept.Open;

  qryEquipmentList.Close;
  qryEquipmentList.Open;

  datRequest.Close;
  datRequest.Parameters.ParamByName('ID').Value := FRequestID;
  datRequest.Open;
  if datRequest.RecordCount = 0 then datRequest.Insert
  else
  begin
    datChangeLog.Close;
    datChangeLog.Parameters.ParamByName('RequestID').Value := FRequestID;
    datChangeLog.Open;
  end;

  grdChangeLog.Enabled := True;
  memComments.Enabled := True;

  if cbStage.Text = '1 - Review/Assess' then
  begin
    cbDept.Enabled   := False;
    cbEquipID.Enabled := False;
    memComments.Enabled := True;
    cbStage.Enabled     := True;
  end;

  if cbStage.Text = '2 - Parts on Order' then
  begin
    cbDept.Enabled   := False;
    cbEquipID.Enabled := False;
    memComments.Enabled := True;
    cbStage.Enabled     := True;
  end;

  if cbStage.Text = '3 - In Process' then
  begin
    cbDept.Enabled   := False;
    cbEquipID.Enabled := False;
    memComments.Enabled := True;
    cbStage.Enabled     := True;
  end;

  if cbStage.Text = '4 - Scheduled to Repair' then
  begin
    cbDept.Enabled   := False;
    cbEquipID.Enabled := False;
    memComments.Enabled := True;
    cbStage.Enabled     := True;
  end;

  if cbStage.Text = '5 - Request Complete' then
  begin
    cbDept.Enabled   := False;
    cbEquipID.Enabled := False;
    memComments.Enabled := False;
    cbStage.Enabled     := False;
  end;
end;

procedure TfrmMaintForm.tvChangeLogCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmMaintForm.tvChangeLogCellClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
begin
  if datRequest.State in [dsInsert, dsEdit] then datRequest.Post;
end;

procedure TfrmMaintForm.tvChangeLogColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmMaintForm.tvChangeLogEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if ((tvChangeLog.Controller.FocusedRowIndex = -1) AND ((AItem <> tvChangeLogLogInDate) AND (AItem <> tvChangeLogLoggedInBy)))
    then AAllow := True else AAllow := False;
end;

procedure TfrmMaintForm.tvChangeLogEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
    Abort;
end;

procedure TfrmMaintForm.tvChangeLogKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if tvChangeLog.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

end.
