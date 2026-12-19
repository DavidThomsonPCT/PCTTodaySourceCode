unit ufrmVendorOpenClosed;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxCurrencyEdit, cxDropDownEdit,
  cxTextEdit, cxCalendar, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  Data.Win.ADODB, System.UITypes;

type
  TfrmVendorOpenClosed = class(TForm)
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    datStatus: TADODataSet;
    dsStatus: TDataSource;
    tvStatus: TcxGridDBTableView;
    lvStatus: TcxGridLevel;
    grdStatus: TcxGrid;
    tvStatusID: TcxGridDBColumn;
    tvStatusVendorID: TcxGridDBColumn;
    tvStatusStatus: TcxGridDBColumn;
    tvStatusLoggedBy: TcxGridDBColumn;
    tvStatusLoggedDate: TcxGridDBColumn;
    tvStatusReason: TcxGridDBColumn;
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datStatusBeforePost(DataSet: TDataSet);
    procedure datStatusNewRecord(DataSet: TDataSet);
    procedure tvStatusCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvStatusColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvStatusCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvStatusEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvStatusEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure tvStatusKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    FVendorID: integer;
    FUserID: string;
    { Private declarations }
  public
    { Public declarations }
    property VendorID: integer read FVendorID write FVendorID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmVendorOpenClosed: TfrmVendorOpenClosed;

implementation

{$R *.dfm}

uses udmVendor;

procedure TfrmVendorOpenClosed.acCancelExecute(Sender: TObject);
begin
  datStatus.Cancel;
end;

procedure TfrmVendorOpenClosed.acSaveExecute(Sender: TObject);
begin
  if datStatus.State in [dsEdit, dsInsert] then datStatus.Post;
end;

procedure TfrmVendorOpenClosed.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datStatus.Active and (datStatus.State in [dsInsert, dsEdit]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmVendorOpenClosed.datStatusBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('Status').AsString) = 0 then
  begin
    MessageDlg('Please select a Status.', mtError, [mbOK], 0);
    Abort;
  end;

  if Length(DataSet.FieldByName('Reason').AsString) = 0 then
  begin
    MessageDlg('Please enter a Reason.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmVendorOpenClosed.datStatusNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('VendorID').AsInteger := FVendorID;
end;

procedure TfrmVendorOpenClosed.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datStatus.State in [dsEdit, dsInsert] then
  begin
  if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    datStatus.Post
  else
    datStatus.Cancel;
  end;
end;

procedure TfrmVendorOpenClosed.FormShow(Sender: TObject);
begin
  datStatus.Close;
  datStatus.Parameters.ParamByName('VendorID').Value := FVendorID;
  datStatus.Open;
end;

procedure TfrmVendorOpenClosed.tvStatusCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
      (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmVendorOpenClosed.tvStatusColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmVendorOpenClosed.tvStatusCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmVendorOpenClosed.tvStatusEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if (tvStatus.Controller.FocusedRowIndex = -1) and
    ((AItem = tvStatusStatus) or (AItem = tvStatusReason)) then AAllow := True;
end;

procedure TfrmVendorOpenClosed.tvStatusEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmVendorOpenClosed.tvStatusKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if tvStatus.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

end.
