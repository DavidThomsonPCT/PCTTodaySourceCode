unit ufrmCabinetLeadTime;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxTextEdit, cxCalendar, cxCurrencyEdit, cxMemo,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, Data.Win.ADODB, Vcl.ComCtrls,
  Vcl.ToolWin, Vcl.ExtCtrls, System.Actions, Vcl.ActnList, System.UITypes;

type
  TfrmCabinetLeadTime = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolbar: TPanel;
    ToolBar1: TToolBar;
    btnSave: TToolButton;
    ToolButton2: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    datLeadTime: TADODataSet;
    dsLeadTime: TDataSource;
    tvLeadTime: TcxGridDBTableView;
    lvLeadTime: TcxGridLevel;
    grdLeadTime: TcxGrid;
    tvLeadTimeID: TcxGridDBColumn;
    tvLeadTimeLoginBy: TcxGridDBColumn;
    tvLeadTimeLoginDate: TcxGridDBColumn;
    tvLeadTimeLeadTime: TcxGridDBColumn;
    tvLeadTimeComments: TcxGridDBColumn;
    procedure tvLeadTimeCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure FormShow(Sender: TObject);
    procedure tvLeadTimeCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvLeadTimeColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvLeadTimeEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvLeadTimeEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure datLeadTimeNewRecord(DataSet: TDataSet);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FUserID: String;
    procedure SetUserID(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmCabinetLeadTime: TfrmCabinetLeadTime;

implementation

{$R *.dfm}

uses udmLeads;

procedure TfrmCabinetLeadTime.acCancelExecute(Sender: TObject);
begin
  datLeadTime.Cancel;
end;

procedure TfrmCabinetLeadTime.acSaveExecute(Sender: TObject);
begin
  if datLeadTime.State in [dsEdit, dsInsert] then datLeadTime.Post;
end;

procedure TfrmCabinetLeadTime.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := (datLeadTime.Active) and (datLeadTime.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmCabinetLeadTime.datLeadTimeNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoginDate').AsDateTime := Now;
  DataSet.FieldByName('LoginBy').AsString := FUserID;
end;

procedure TfrmCabinetLeadTime.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datLeadTime.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datLeadTime.State in [dsEdit, dsInsert] then datLeadTime.Post;
    end;
  end;
end;

procedure TfrmCabinetLeadTime.FormShow(Sender: TObject);
begin
  datLeadTime.Close;
  datLeadTime.Open;
end;

procedure TfrmCabinetLeadTime.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmCabinetLeadTime.tvLeadTimeCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
        (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmCabinetLeadTime.tvLeadTimeColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmCabinetLeadTime.tvLeadTimeCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCabinetLeadTime.tvLeadTimeEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  if ((tvLeadTime.Controller.FocusedRowIndex = -1) and
      (AItem <> tvLeadTimeLoginDate) and
        (AItem <> tvLeadTimeLoginBy)) then
    AAllow := True
  else
    AAllow := False;
end;

procedure TfrmCabinetLeadTime.tvLeadTimeEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

end.
