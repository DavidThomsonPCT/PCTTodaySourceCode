unit ufrmReassign;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxCurrencyEdit, cxDropDownEdit, System.UITypes;

type
  TfrmReassign = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datChangeLog: TFDQuery;
    dsChangeLog: TDataSource;
    tvChangeLog: TcxGridDBTableView;
    lvChangeLog: TcxGridLevel;
    grdChangeLog: TcxGrid;
    tvChangeLogID: TcxGridDBColumn;
    tvChangeLogErrorID: TcxGridDBColumn;
    tvChangeLogAssignedFrom: TcxGridDBColumn;
    tvChangeLogAssignedTo: TcxGridDBColumn;
    tvChangeLogNotes: TcxGridDBColumn;
    tvChangeLogLoggedBy: TcxGridDBColumn;
    tvChangeLogLoggedDate: TcxGridDBColumn;
    updShopErrors: TFDCommand;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvChangeLogCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvChangeLogColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvChangeLogCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvChangeLogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvChangeLogEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure tvChangeLogKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datChangeLogNewRecord(DataSet: TDataSet);
    procedure datChangeLogAfterPost(DataSet: TDataSet);
  private
    FErrorID: integer;
    FUserID: string;
    FAssignedFrom: string;
    { Private declarations }
  public
    { Public declarations }
    property ErrorID: integer read FErrorID write FErrorID;
    property UserID: string read FUserID write FUserID;
    property AssignedFrom: string read FAssignedFrom write FAssignedFrom;
  end;

var
  frmReassign: TfrmReassign;

implementation

{$R *.dfm}

uses udmShopErrors;

procedure TfrmReassign.acCancelExecute(Sender: TObject);
begin
  datChangeLog.Cancel;
end;

procedure TfrmReassign.acSaveExecute(Sender: TObject);
begin
  if datChangeLog.State in [dsEdit, dsInsert] then datChangeLog.Post;
end;

procedure TfrmReassign.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := datChangeLog.Active and (datChangeLog.State in [dsInsert, dsEdit]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmReassign.datChangeLogAfterPost(DataSet: TDataSet);
begin
  updShopErrors.ParamByName('Department').AsString := DataSet.FieldByName('AssignedTo').AsString;
  updShopErrors.ParamByName('ErrorID').AsInteger := FErrorID;
  updShopErrors.Execute();
end;

procedure TfrmReassign.datChangeLogNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ErrorID').AsInteger := FErrorID;
  DataSet.FieldByName('AssignedFrom').AsString := FAssignedFrom;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmReassign.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datChangeLog.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datChangeLog.Post
    else
      datChangeLog.Cancel;
    end;
end;

procedure TfrmReassign.FormShow(Sender: TObject);
begin
  datChangeLog.Close;
  datChangeLog.ParamByName('ErrorID').AsInteger := FErrorID;
  datChangeLog.Open();
//  datChangeLog.Insert;
end;

procedure TfrmReassign.tvChangeLogCanFocusRecord(Sender: TcxCustomGridTableView;
  ARecord: TcxCustomGridRecord; var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
   (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmReassign.tvChangeLogColumnHeaderClick(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmReassign.tvChangeLogCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmReassign.tvChangeLogEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;

  if ((tvChangeLog.Controller.FocusedRowIndex = -1) and
    ((AItem = tvChangeLogAssignedTo) or (AItem = tvChangeLogNotes))) then
      AAllow := True;
end;

procedure TfrmReassign.tvChangeLogEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmReassign.tvChangeLogKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if tvChangeLog.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

end.
