unit ufrmChangeLogLotPCO;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxCurrencyEdit, cxDBLookupComboBox,
  cxTextEdit, cxCalendar, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, System.UITypes;

type
  TfrmChangeLogLotPCO = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    qryPCOs: TFDQuery;
    dsPCOs: TDataSource;
    datChangeLog: TFDQuery;
    dsChangeLog: TDataSource;
    grdChangeLog: TcxGrid;
    tvChangeLog: TcxGridDBTableView;
    tvChangeLogID: TcxGridDBColumn;
    tvChangeLogJobID: TcxGridDBColumn;
    tvChangeLogPCOID: TcxGridDBColumn;
    tvChangeLogComments: TcxGridDBColumn;
    tvChangeLogLoggedInBy: TcxGridDBColumn;
    tvChangeLogLoggedInDate: TcxGridDBColumn;
    lvChangeLog: TcxGridLevel;
    updPCProductionData: TFDCommand;
    datChangeLogID: TFDAutoIncField;
    datChangeLogJobID: TIntegerField;
    datChangeLogOldPCOID: TIntegerField;
    datChangeLogPCOID: TIntegerField;
    datChangeLogLoggedInDate: TSQLTimeStampField;
    datChangeLogLoggedInBy: TWideStringField;
    datChangeLogComments: TWideStringField;
    datChangeLogOldPCONumber: TIntegerField;
    tvChangeLogOldPCONumber: TcxGridDBColumn;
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
    procedure datChangeLogNewRecord(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datChangeLogAfterPost(DataSet: TDataSet);
  private
    FJobID: integer;
    FUserID: string;
    FProjectID: integer;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
    property JobID: integer read FJobID write FJobID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmChangeLogLotPCO: TfrmChangeLogLotPCO;

implementation

{$R *.dfm}

uses udmPCOs;

procedure TfrmChangeLogLotPCO.acCancelExecute(Sender: TObject);
begin
  datChangeLog.Cancel;
  datChangeLog.Close;
  datChangeLog.ParamByName('JobID').AsInteger := FJobID;
  datChangeLog.Open();
end;

procedure TfrmChangeLogLotPCO.acSaveExecute(Sender: TObject);
begin
  if datChangeLog.State in dsEditModes then datChangeLog.Post;
  datChangeLog.Close;
  datChangeLog.ParamByName('JobID').AsInteger := FJobID;
  datChangeLog.Open();
end;

procedure TfrmChangeLogLotPCO.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datChangeLog.Active and (datChangeLog.State in dsEditModes);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmChangeLogLotPCO.datChangeLogAfterPost(DataSet: TDataSet);
begin
  updPCProductionData.ParamByName('JobID').AsInteger := FJobID;
  updPCProductionData.ParamByName('PCOID').AsInteger := DataSet.FieldByName('PCOID').AsInteger;
  updPCProductionData.ParamByName('PCOLoggedDate').AsDateTime := DataSet.FieldByName('LoggedInDate').AsDateTime;
  updPCProductionData.ParamByName('PCOLoggedBy').AsString := DataSet.FieldByName('LoggedInBy').AsString;
  updPCProductionData.Execute();
end;

procedure TfrmChangeLogLotPCO.datChangeLogNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('LoggedInBy').AsString := FUserID;
  DataSet.FieldByName('LoggedInDate').AsDateTime := Now;
end;

procedure TfrmChangeLogLotPCO.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (dsChangeLog.DataSet.State in [dsInsert, dsEdit]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      dsChangeLog.DataSet.Post
    else
      dsChangeLog.DataSet.Cancel;
  end;
end;

procedure TfrmChangeLogLotPCO.FormShow(Sender: TObject);
begin
  qryPCOs.Close;
  qryPCOs.ParamByName('ProjectID').AsInteger := FProjectID;
  qryPCOs.Open();

  datChangeLog.Close;
  datChangeLog.ParamByName('JobID').AsInteger := FJobID;
  datChangeLog.Open();
end;

procedure TfrmChangeLogLotPCO.tvChangeLogCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
   (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmChangeLogLotPCO.tvChangeLogColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmChangeLogLotPCO.tvChangeLogCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmChangeLogLotPCO.tvChangeLogEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;

  if ((tvChangeLog.Controller.FocusedRowIndex = -1) and
      ((AItem = tvChangeLogPCOID) or
        (AItem = tvChangeLogComments))) then
      AAllow := True;
end;

procedure TfrmChangeLogLotPCO.tvChangeLogEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmChangeLogLotPCO.tvChangeLogKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

end.
