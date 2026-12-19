unit ufrmUncompletedTasks;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, udmMfgQuantities, Data.DB,
  Data.Win.ADODB, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxDBData, cxCurrencyEdit, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  Vcl.ComCtrls, Vcl.ToolWin, Datasnap.DBClient, Datasnap.Provider,
  System.Actions, Vcl.ActnList, Vcl.ExtCtrls, cxCalendar, cxTextEdit,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxCheckBox;

type
  TfrmUncompletedTasks = class(TForm)
    datTasks: TADODataSet;
    dsTasks: TDataSource;
    pnlToolBar: TPanel;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dspTasks: TDataSetProvider;
    cdsTasks: TClientDataSet;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    tvTasks: TcxGridDBTableView;
    lvTasks: TcxGridLevel;
    grdTasks: TcxGrid;
    tvTasksManufID: TcxGridDBColumn;
    tvTasksJobID: TcxGridDBColumn;
    tvTasksPartID: TcxGridDBColumn;
    tvTasksLaborID: TcxGridDBColumn;
    tvTasksTotalTaskQty: TcxGridDBColumn;
    tvTasksRemainingTaskQty: TcxGridDBColumn;
    tvTasksCompletedTaskQty: TcxGridDBColumn;
    tvTasksPercentComplete: TcxGridDBColumn;
    tvTasksTaskCompleteDate: TcxGridDBColumn;
    tvTasksPart: TcxGridDBColumn;
    tvTasksFinishType: TcxGridDBColumn;
    tvTasksSort_Dept: TcxGridDBColumn;
    tvTasksWorkStation: TcxGridDBColumn;
    tvTasksTask_Type: TcxGridDBColumn;
    tvTasksTask_Group: TcxGridDBColumn;
    tvTasksStartRange: TcxGridDBColumn;
    tvTasksComments: TcxGridDBColumn;
    cdsTasksManufID: TAutoIncField;
    cdsTasksJobID: TWideStringField;
    cdsTasksPartID: TIntegerField;
    cdsTasksLaborID: TIntegerField;
    cdsTasksTotalTaskQty: TFloatField;
    cdsTasksRemainingTaskQty: TFloatField;
    cdsTasksCompletedTaskQty: TFloatField;
    cdsTasksPercentComplete: TFloatField;
    cdsTasksTaskCompleteDate: TDateTimeField;
    cdsTasksPart: TStringField;
    cdsTasksFinishType: TWideStringField;
    cdsTasksSort_Dept: TWideStringField;
    cdsTasksWorkStation: TWideStringField;
    cdsTasksTask_Type: TWideStringField;
    cdsTasksTask_Group: TWideStringField;
    cdsTasksStartRange: TFloatField;
    cdsTasksComments: TStringField;
    cdsTasksComplete: TBooleanField;
    tvTasksComplete: TcxGridDBColumn;
    updCompleteTasks: TADOCommand;
    procedure tvTasksPercentCompleteGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure tvTasksCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvTasksEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure FormShow(Sender: TObject);
  private
    FJobID: integer;
    FUserID: String;
    procedure GetTasks(const aJobID: integer);
    procedure UpdateTasks;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmUncompletedTasks: TfrmUncompletedTasks;

implementation

{$R *.dfm}

procedure TfrmUncompletedTasks.acCancelExecute(Sender: TObject);
begin
  if cdsTasks.State in dsEditModes then cdsTasks.Post;
  if cdsTasks.ChangeCount > 0 then cdsTasks.CancelUpdates;
end;

procedure TfrmUncompletedTasks.acSaveExecute(Sender: TObject);
begin
  if cdsTasks.State in dsEditModes then cdsTasks.Post;
  UpdateTasks;
end;

procedure TfrmUncompletedTasks.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (cdsTasks.Active and ((cdsTasks.State in dsEditModes) or (cdsTasks.CHangeCount > 0)));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmUncompletedTasks.FormShow(Sender: TObject);
begin
  GetTasks(FJobID);
end;

procedure TfrmUncompletedTasks.GetTasks(const aJobID: integer);
begin
  cdsTasks.Close;
  datTasks.Parameters.ParamByName('JobID').Value := FJobID;
  cdsTasks.Open;
end;

procedure TfrmUncompletedTasks.tvTasksCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmUncompletedTasks.tvTasksEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvTasksComplete then AAllow := True;
end;

procedure TfrmUncompletedTasks.tvTasksPercentCompleteGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
var
  rPercentage: real;
begin
  rPercentage := StrToFloatDef(AText,0);
  rPercentage := rPercentage * 100;
  AText := Format('%.0n',[rPercentage])+'%';
end;

procedure TfrmUncompletedTasks.UpdateTasks;
begin
  cdsTasks.DisableControls;
  cdsTasks.First;
  while not cdsTasks.eof do
  begin
    if cdsTasks.FieldByName('Complete').AsBoolean then
    begin
      updCompleteTasks.Parameters.ParamByName('ManufID').Value := cdsTasks.FieldByName('ManufID').AsInteger;
      updCompleteTasks.Parameters.ParamByName('UserID').Value := FUserID;
      updCompleteTasks.Execute;
    end;
    cdsTasks.Next;
  end;
  GetTasks(FJobID);
  cdsTasks.EnableControls;
end;

end.
