unit ufrmChangeLogAssigned;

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
  cxDropDownEdit, System.UITypes;

type
  TfrmChangeLogAssigned = class(TForm)
    tvChange: TcxGridDBTableView;
    lvChange: TcxGridLevel;
    grdChange: TcxGrid;
    cxStyleRepository1: TcxStyleRepository;
    styOddRow: TcxStyle;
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
    cxReadOnly: TcxStyle;
    tvChangeID: TcxGridDBColumn;
    tvChangePermitID: TcxGridDBColumn;
    tvChangeAccountManagerID: TcxGridDBColumn;
    tvChangeComments: TcxGridDBColumn;
    tvChangeAssignedBy: TcxGridDBColumn;
    tvChangeAssignedDate: TcxGridDBColumn;
    qryAccountManagers: TADODataSet;
    dsAccountManagers: TDataSource;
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
    procedure datChangeLogBeforePost(DataSet: TDataSet);
  private
    FPermitID: integer;
    FProductLine: String;
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property PermitID: integer read FPermitID write FPermitID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmChangeLogAssigned: TfrmChangeLogAssigned;

implementation

uses udmJobLeads, ugasBinder;

{$R *.dfm}


procedure TfrmChangeLogAssigned.FormClose(Sender: TObject;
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

procedure TfrmChangeLogAssigned.FormShow(Sender: TObject);
begin
  Toolbar1.SetFocus;

  qryAccountManagers.Close;
  qryAccountManagers.Open;

  datChangeLog.Close;
  datChangeLog.Parameters.ParamByName('PermitID').Value := FPermitID;
  datChangeLog.Open;
end;

procedure TfrmChangeLogAssigned.tvChangeCanFocusRecord(Sender: TcxCustomGridTableView;
  ARecord: TcxCustomGridRecord; var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
   (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmChangeLogAssigned.tvChangeColumnHeaderClick(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmChangeLogAssigned.tvChangeCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmChangeLogAssigned.tvChangeEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;

  if ((tvChange.Controller.FocusedRowIndex = -1) and
    ((AItem = tvChangeAccountManagerID) or
     (AItem = tvChangeComments))) then
      AAllow := True
    else
      AAllow := False;
end;

procedure TfrmChangeLogAssigned.tvChangeEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmChangeLogAssigned.tvChangeKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if tvChange.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmChangeLogAssigned.acCancelExecute(Sender: TObject);
begin
  datChangeLog.Cancel;
end;

procedure TfrmChangeLogAssigned.acSaveExecute(Sender: TObject);
begin
  if datChangeLog.State in [dsEdit, dsInsert] then datChangeLog.Post;
end;

procedure TfrmChangeLogAssigned.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datChangeLog.Active and (datChangeLog.State in [dsEdit, dsInsert]);

  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmChangeLogAssigned.datChangeLogBeforePost(
  DataSet: TDataSet);
begin
  if DataSet.FieldByName('AccountManagerID').IsNull then
  begin
    MessageDlg('Please select an Account Manager.', mtError, [mbOK], 0);
    Abort;
  end;

  if Length(DataSet.FieldByName('Comments').AsString) = 0 then
  begin
    MessageDlg('Please enter some Comments.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmChangeLogAssigned.datChangeLogNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('PermitID').AsInteger := FPermitID;
  DataSet.FieldByName('AssignedBy').AsString := FUserID;
  DataSet.FieldByName('AssignedDate').AsDateTime := Now;
end;

end.
