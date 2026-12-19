unit ufrmCabExpectedDelivery;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxTextEdit, cxCalendar, cxCurrencyEdit, cxMemo,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, Vcl.ComCtrls, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Vcl.ExtCtrls, Data.Win.ADODB, System.UITypes;

type
  TfrmCabExpectedDelivery = class(TForm)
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
    tvChangelogWeeksFromDateEntered: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    styOdd: TcxStyle;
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
  private
    FJobID: integer;
    FUserID: String;
    FExpectedDate: TDateTime;
    FUpdated: boolean;
    procedure SetJobID(const Value: integer);
    procedure SetUserID(const Value: String);
    procedure SetExpectedDate(const Value: TDateTime);
    procedure SetUpdated(const Value: boolean);
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write SetJobID;
    property UserID: String read FUserID write SetUserID;
    property ExpectedDate: TDateTime read FExpectedDate write SetExpectedDate;
    property Updated: boolean read FUpdated write SetUpdated;
  end;

var
  frmCabExpectedDelivery: TfrmCabExpectedDelivery;

implementation

{$R *.dfm}

uses udmpctToday;

procedure TfrmCabExpectedDelivery.acCancelExecute(Sender: TObject);
begin
  datChangelog.Cancel;
end;

procedure TfrmCabExpectedDelivery.acSaveExecute(Sender: TObject);
begin
  if datChangeLog.State in [dsEdit, dsInsert] then datChangelog.Post;

end;

procedure TfrmCabExpectedDelivery.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := (datChangeLog.Active) and (datChangelog.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmCabExpectedDelivery.datChangeLogAfterPost(DataSet: TDataSet);
begin
  FExpectedDate :=
    DataSet.FieldByName('ExpectedDeliveryDate').AsDateTime;
  FUpdated := True;

  DataSet.Refresh;
end;

procedure TfrmCabExpectedDelivery.datChangeLogNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('LoginBy').AsString := FUserID;
  DataSet.FieldByName('LoginDate').AsDateTime := Now;
end;

procedure TfrmCabExpectedDelivery.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datChangeLog.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datChangeLog.State in [dsEdit, dsInsert] then datChangeLog.Post;
    end;
  end;
end;

procedure TfrmCabExpectedDelivery.FormShow(Sender: TObject);
begin
  FUpdated := False;
  datChangeLog.Close;
  datChangeLog.Parameters.ParamByName('JobID').Value := FJobID;
  datChangelog.Open;
end;

procedure TfrmCabExpectedDelivery.SetExpectedDate(const Value: TDateTime);
begin
  FExpectedDate := Value;
end;

procedure TfrmCabExpectedDelivery.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmCabExpectedDelivery.SetUpdated(const Value: boolean);
begin
  FUpdated := Value;
end;

procedure TfrmCabExpectedDelivery.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmCabExpectedDelivery.tvChangelogCanFocusRecord(Sender: TcxCustomGridTableView;
  ARecord: TcxCustomGridRecord; var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
        (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmCabExpectedDelivery.tvChangelogColumnHeaderClick(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmCabExpectedDelivery.tvChangelogCustomDrawColumnHeader(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCabExpectedDelivery.tvChangelogEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  if ((tvChangelog.Controller.FocusedRowIndex = -1) and
      (AItem <> tvChangelogLoginDate) and
        (AItem <> tvChangelogLoginBy)) then
    AAllow := True
  else
    AAllow := False;
end;

procedure TfrmCabExpectedDelivery.tvChangelogEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

end.
