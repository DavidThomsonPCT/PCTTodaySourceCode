unit ufrmTaskDepartmentChangelog;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  cxGraphics, dxUIAClasses, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  Data.Win.ADODB, cxContainer, cxCurrencyEdit, cxCalendar, cxTextEdit,
  Vcl.StdCtrls, System.UITypes;

type
  TfrmTaskDepartmentChangelog = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    tvCL: TcxGridDBTableView;
    lvCL: TcxGridLevel;
    grdCL: TcxGrid;
    datChangeLog: TADODataSet;
    dsChangeLog: TDataSource;
    Label1: TLabel;
    edtDepartment: TcxTextEdit;
    tvCLID: TcxGridDBColumn;
    tvCLTaskDepartmentID: TcxGridDBColumn;
    tvCLReason: TcxGridDBColumn;
    tvCLLoggedDate: TcxGridDBColumn;
    tvCLLoggedBy: TcxGridDBColumn;
    tvCLProductivityPercent: TcxGridDBColumn;
    updProductivity: TADOCommand;
    procedure acCancelExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure tvCLCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvCLColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvCLCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvCLEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvCLEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure tvCLKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure datChangeLogNewRecord(DataSet: TDataSet);
    procedure datChangeLogAfterPost(DataSet: TDataSet);
    procedure tvCLProductivityPercentGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
  private
    FTaskDepartmentID: integer;
    FDepartment: string;
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property TaskDepartmentID: integer read FTaskDepartmentID write FTaskDepartmentID;
    property Department: string read FDepartment write FDepartment;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmTaskDepartmentChangelog: TfrmTaskDepartmentChangelog;

implementation

{$R *.dfm}

uses udmMfgQuantities;

procedure TfrmTaskDepartmentChangelog.acCancelExecute(Sender: TObject);
begin
  datChangeLog.Cancel;
end;

procedure TfrmTaskDepartmentChangelog.acSaveExecute(Sender: TObject);
begin
  if datChangeLog.State in [dsInsert, dsEdit] then datChangeLog.Post;
end;

procedure TfrmTaskDepartmentChangelog.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datChangeLog.Active and (datChangeLog.State in [dsEdit, dsinsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmTaskDepartmentChangelog.datChangeLogAfterPost(DataSet: TDataSet);
begin
  updProductivity.Parameters.ParamByName('TaskDepartmentID').Value := DataSet.FieldByName('TaskDepartmentID').AsInteger;
  updProductivity.Parameters.ParamByName('ProductivityPercent').Value := DataSet.FieldByName('ProductivityPercent').AsFloat;
  updProductivity.Execute;
end;

procedure TfrmTaskDepartmentChangelog.datChangeLogNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('TaskDepartmentID').AsInteger := FTaskDepartmentID;
end;

procedure TfrmTaskDepartmentChangelog.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datChangeLog.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datChangeLog.Post
    else
      datChangeLog.Cancel;
  end;
end;

procedure TfrmTaskDepartmentChangelog.FormShow(Sender: TObject);
begin
  edtDepartment.Text := FDepartment;
  datChangeLog.Close;
  datChangeLog.Parameters.ParamByName('TaskDepartmentID').Value := FTaskDepartmentID;
  datChangeLog.Open;
end;

procedure TfrmTaskDepartmentChangelog.tvCLCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmTaskDepartmentChangelog.tvCLColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmTaskDepartmentChangelog.tvCLCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmTaskDepartmentChangelog.tvCLEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  if tvCL.Controller.FocusedRowIndex = -1 then  AAllow := True else AAllow := False;
  if ((AItem = tvCLLoggedDate) or
       (AItem = tvCLLoggedBy) or
        (AItem = tvCLTaskDepartmentID) or
         (AItem = tvCLID)) then AAllow := False;
end;

procedure TfrmTaskDepartmentChangelog.tvCLEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmTaskDepartmentChangelog.tvCLKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if tvCL.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then
      Abort;
end;

procedure TfrmTaskDepartmentChangelog.tvCLProductivityPercentGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

end.
