unit ufrmAcctManagerChangeLog;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, System.StrUtils,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxDBLookupComboBox, cxTextEdit, cxCalendar, ToolWin,
  ADODB, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations, System.Actions, Vcl.ActnList, cxCurrencyEdit,
  Vcl.StdCtrls;

type
  TfrmAcctManagerChangeLog = class(TForm)
    tvChange: TcxGridDBTableView;
    lvChange: TcxGridLevel;
    grdChange: TcxGrid;
    datChangeLog: TADODataSet;
    dsChangeLog: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
    tvChangeID: TcxGridDBColumn;
    tvChangeContractorID: TcxGridDBColumn;
    tvChangeSalesRep: TcxGridDBColumn;
    tvChangeLoggedBy: TcxGridDBColumn;
    tvChangeLoggedDate: TcxGridDBColumn;
    tvChangeReason: TcxGridDBColumn;
    updAcctManager: TADOCommand;
    dsAccountManagers: TDataSource;
    qryAccountManagers: TADODataSet;
    lbAdminCaption: TLabel;
    updJobAcctManager: TADOCommand;
    tvChangeProductLine: TcxGridDBColumn;
    procedure tvChangeCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvChangeEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvChangeCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvChangeEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure tvChangeKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvChangeColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure FormShow(Sender: TObject);
    procedure datChangeLogNewRecord(DataSet: TDataSet);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datChangeLogAfterPost(DataSet: TDataSet);
  private
    FContractorID: integer;
    FUserID: String;
    FIsAdmin: boolean;
    FJobID: integer;
    FProductLine: String;
    procedure SetContractorID(const Value: integer);
    procedure GetUserID(const Value: String);
    procedure SetIsAdmin(const Value: boolean);
    procedure SetJobID(const Value: integer);
    procedure SetProductLine(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    property ContractorID: integer read FContractorID write SetContractorID;
    property IsAdmin: boolean read FIsAdmin write SetIsAdmin;
    property UserID: String read FUserID write GetUserID;
    property JobID: integer read FJobID write SetJobID;
    property ProductLine: String read FProductLine write SetProductLine;
  end;

var
  frmAcctManagerChangeLog: TfrmAcctManagerChangeLog;

implementation

uses udmLeads, ugasBinder, udmgasBinder;

{$R *.dfm}

procedure TfrmAcctManagerChangeLog.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datChangeLog.State in [dsInsert, dsEdit]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datChangeLog.Post
    else
      datChangeLog.Cancel;
  end;
end;

procedure TfrmAcctManagerChangeLog.FormShow(Sender: TObject);
begin
  lbAdminCaption.Caption := '';
  if not(FIsAdmin) then lbAdminCaption.Caption := 'Only admin can make changes';


//  tvChange.DataController.Filter.BeginUpdate;
//  try
//    tvChange.DataController.Filter.Root.Clear;
//    tvChange.DataController.Filter.Root.AddItem
//          (tvChangeProductLine, foEqual, FProductLine,FProductLine);
//  finally
//    tvChange.DataController.Filter.Active := True;
//    tvChange.DataController.Filter.EndUpdate;
//  end;

  qryAccountManagers.Close;
  qryAccountManagers.Open;

  if FContractorID <> -1 then
  begin
    datChangeLog.Close;
    datChangeLog.Parameters.ParamByName('ContractorID').Value := FContractorID;
    datChangeLog.Open;
  end
  else
  if FJobID <> -1 then
  begin
    datChangeLog.Close;
    datChangeLog.Parameters.ParamByName('JobID').Value := FJobID;
    datChangeLog.Open;
  end;

  Toolbar1.SetFocus;
end;

procedure TfrmAcctManagerChangeLog.GetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmAcctManagerChangeLog.SetContractorID(const Value: integer);
begin
  FContractorID := Value;
end;

procedure TfrmAcctManagerChangeLog.SetIsAdmin(const Value: boolean);
begin
  FIsAdmin := Value;
end;

procedure TfrmAcctManagerChangeLog.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmAcctManagerChangeLog.SetProductLine(const Value: String);
begin
  FProductLine := Value;
end;

procedure TfrmAcctManagerChangeLog.tvChangeCanFocusRecord(Sender: TcxCustomGridTableView;
  ARecord: TcxCustomGridRecord; var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
   (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmAcctManagerChangeLog.tvChangeColumnHeaderClick(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmAcctManagerChangeLog.tvChangeCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmAcctManagerChangeLog.tvChangeEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;

  if ((tvChange.Controller.FocusedRowIndex = -1) and
    ((AItem = tvChangeSalesRep) or (AItem = tvChangeReason))) then
      AAllow := True
    else
      AAllow := False;
end;

procedure TfrmAcctManagerChangeLog.tvChangeEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmAcctManagerChangeLog.tvChangeKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if tvChange.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmAcctManagerChangeLog.acCancelExecute(Sender: TObject);
begin
  datChangeLog.Cancel;
end;

procedure TfrmAcctManagerChangeLog.acSaveExecute(Sender: TObject);
begin
  if datChangeLog.State in [dsEdit, dsInsert] then datChangeLog.Post;
end;

procedure TfrmAcctManagerChangeLog.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datChangeLog.Active and (datChangeLog.State in [dsEdit, dsInsert]);

  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmAcctManagerChangeLog.datChangeLogAfterPost(DataSet: TDataSet);
begin
  if FContractorID <> -1 then
  begin
    updAcctManager.Parameters.ParamByName('ContractorID').Value := DataSet.FieldByName('ContractorID').AsInteger;
    updAcctManager.Parameters.ParamByName('AccountManagerID').Value := DataSet.FieldByName('AccountManagerID').AsString;
    updAcctManager.Execute;
  end;
  if FJobID <> -1 then
  begin
    updJobAcctManager.Parameters.ParamByName('JobID').Value := DataSet.FieldByName('JobID').AsInteger;
    updJobAcctManager.Parameters.ParamByName('AccountManagerID').Value := DataSet.FieldByName('AccountManagerID').AsString;
    updJobAcctManager.Parameters.ParamByName('ProductLine').Value := FProductLine;
    updJobAcctManager.Execute;
  end;
end;

procedure TfrmAcctManagerChangeLog.datChangeLogNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ContractorID').AsInteger := FContractorID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('ProductLine').AsString := FProductLine;
end;

end.
