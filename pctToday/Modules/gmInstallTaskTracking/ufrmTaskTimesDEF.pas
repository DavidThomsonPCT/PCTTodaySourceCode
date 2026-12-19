unit ufrmTaskTimesDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, JvExExtCtrls, JvExtComponent, JvCaptionPanel, System.Actions,
  Vcl.ActnList, cxCurrencyEdit, cxTextEdit, cxDBLookupComboBox, cxContainer,
  cxDBEdit, cxLabel, cxImageComboBox, dxUIAClasses;

type
  TfrmTaskTimesDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlLookups: TJvCaptionPanel;
    tvLookups: TcxGridDBTableView;
    lvLookups: TcxGridLevel;
    grdLookups: TcxGrid;
    datTaskTimes: TFDQuery;
    dsTaskTimes: TDataSource;
    tvLookupsID: TcxGridDBColumn;
    tvLookupsDescription: TcxGridDBColumn;
    tvLookupsLoggedBy: TcxGridDBColumn;
    tvLookupsLoggedDate: TcxGridDBColumn;
    tvLookupsTaskID: TcxGridDBColumn;
    tvLookupsTimePerTask: TcxGridDBColumn;
    pnlTasks: TJvCaptionPanel;
    qryTask: TFDQuery;
    dsTask: TDataSource;
    cxLabel1: TcxLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    tvLookupsActive: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure datTaskTimesNewRecord(DataSet: TDataSet);
    procedure tvLookupsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvLookupsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
  private
    FUserID: String;
    FTaskID: integer;
    { Private declarations }
  public
    { Public declarations }
    property TaskID: integer read FTaskID write FTaskID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmTaskTimesDEF: TfrmTaskTimesDEF;

implementation

{$R *.dfm}

uses udmInstallTaskTracking;

procedure TfrmTaskTimesDEF.acCancelExecute(Sender: TObject);
begin
  datTaskTimes.Cancel;
end;

procedure TfrmTaskTimesDEF.acSaveExecute(Sender: TObject);
begin
  if datTaskTimes.State in [dsEdit, dsInsert] then datTaskTimes.Post;
end;

procedure TfrmTaskTimesDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := ((datTaskTimes.Active) and (datTaskTimes.State in [dsEdit, dsInsert]));
  acCancel.Enabled :=acSave.Enabled;
end;

procedure TfrmTaskTimesDEF.datTaskTimesNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('TaskID').AsInteger := FTaskID;
  DataSet.FieldByName('Active').AsBoolean := True;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmTaskTimesDEF.FormShow(Sender: TObject);
begin
  qryTask.Close;
  qryTask.ParamByName('TaskID').AsInteger := FTaskID;
  qryTask.Open();

  datTaskTimes.Close;
  datTaskTimes.ParamByName('TaskID').AsInteger := FTaskID;
  datTaskTimes.Open();
end;

procedure TfrmTaskTimesDEF.tvLookupsCustomDrawColumnHeader(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmTaskTimesDEF.tvLookupsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := True;
  if (AItem = tvLookupsLoggedBy) or (AItem = tvLookupsLoggedDate) then
    AAllow := False;
end;

end.


