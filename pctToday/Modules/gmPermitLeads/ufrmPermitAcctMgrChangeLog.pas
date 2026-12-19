unit ufrmPermitAcctMgrChangeLog;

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
  Vcl.StdCtrls, System.UITypes;

type
  TfrmPermitAcctMgrChangeLog = class(TForm)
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
    updContractorAcctManager: TADOCommand;
    dsAccountManagers: TDataSource;
    qryAccountManagers: TADODataSet;
    lbAdminCaption: TLabel;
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
  private
    FUserID: String;
    FIsAdmin: boolean;
    FPermitID: integer;
    procedure GetUserID(const Value: String);
    procedure SetIsAdmin(const Value: boolean);
    procedure SetPermitID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property PermitID: integer read FPermitID write SetPermitID;
    property IsAdmin: boolean read FIsAdmin write SetIsAdmin;
    property UserID: String read FUserID write GetUserID;
  end;

var
  frmPermitAcctMgrChangeLog: TfrmPermitAcctMgrChangeLog;

implementation

uses udmJobLeads, ugasBinder, udmgasBinder;

{$R *.dfm}

procedure TfrmPermitAcctMgrChangeLog.FormClose(Sender: TObject;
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

procedure TfrmPermitAcctMgrChangeLog.FormShow(Sender: TObject);
begin
  lbAdminCaption.Caption := '';
  if not(FIsAdmin) then lbAdminCaption.Caption := 'Only admin can make changes';

  qryAccountManagers.Close;
  qryAccountManagers.Open;

  datChangeLog.Close;
  datChangeLog.Parameters.ParamByName('PermitID').Value := FPermitID;
  datChangeLog.Open;

  Toolbar1.SetFocus;
end;

procedure TfrmPermitAcctMgrChangeLog.GetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmPermitAcctMgrChangeLog.SetIsAdmin(const Value: boolean);
begin
  FIsAdmin := Value;
end;

procedure TfrmPermitAcctMgrChangeLog.SetPermitID(const Value: integer);
begin
  FPermitID := Value;
end;

procedure TfrmPermitAcctMgrChangeLog.tvChangeCanFocusRecord(Sender: TcxCustomGridTableView;
  ARecord: TcxCustomGridRecord; var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
   (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmPermitAcctMgrChangeLog.tvChangeColumnHeaderClick(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmPermitAcctMgrChangeLog.tvChangeCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmPermitAcctMgrChangeLog.tvChangeEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;

  if ((tvChange.Controller.FocusedRowIndex = -1) and
    ((AItem = tvChangeSalesRep) or (AItem = tvChangeReason))) then
      AAllow := True
    else
      AAllow := False;
end;

procedure TfrmPermitAcctMgrChangeLog.tvChangeEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmPermitAcctMgrChangeLog.tvChangeKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if tvChange.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmPermitAcctMgrChangeLog.acCancelExecute(Sender: TObject);
begin
  datChangeLog.Cancel;
end;

procedure TfrmPermitAcctMgrChangeLog.acSaveExecute(Sender: TObject);
begin
  if datChangeLog.State in [dsEdit, dsInsert] then datChangeLog.Post;
end;

procedure TfrmPermitAcctMgrChangeLog.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datChangeLog.Active and (datChangeLog.State in [dsEdit, dsInsert]);

  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmPermitAcctMgrChangeLog.datChangeLogNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('PermitID').AsInteger := FPermitID;
  DataSet.FieldByName('AssignedBy').AsString := FUserID;
  DataSet.FieldByName('AssignedDate').AsDateTime := Now;
end;

end.
