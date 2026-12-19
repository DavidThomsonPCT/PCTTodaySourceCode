unit ufrmAddProjectTasks;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxCurrencyEdit,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, cxTextEdit, Vcl.StdCtrls;

type
  TfrmAddProjectTasks = class(TForm)
    pnlProjectTasks: TJvCaptionPanel;
    qryProjectTasks: TFDQuery;
    dsProjectTasks: TDataSource;
    tvTasks: TcxGridDBTableView;
    lvTasks: TcxGridLevel;
    grdTasks: TcxGrid;
    tvTasksID: TcxGridDBColumn;
    tvTasksProjectID: TcxGridDBColumn;
    tvTasksTaskID: TcxGridDBColumn;
    tvTasksTaskStart: TcxGridDBColumn;
    tvTasksTaskDuration: TcxGridDBColumn;
    tvTasksProjectName: TcxGridDBColumn;
    tvTasksTaskName: TcxGridDBColumn;
    tvTasksProductLine: TcxGridDBColumn;
    pnlButtons: TPanel;
    btnAdd: TButton;
    btnCancel: TButton;
    datJobSchedule: TFDQuery;
    qryTaskExists: TFDQuery;
    procedure tvTasksEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
    procedure btnAddClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
  private
    FProjectID: integer;
    FJobID: integer;
    { Private declarations }
    function TaskExists(const aProjectID, aTaskID: integer): boolean;
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
    property JobID: integer read FJobID write FJobID;
  end;

var
  frmAddProjectTasks: TfrmAddProjectTasks;

implementation

{$R *.dfm}

uses udmProductProjectSchedule;

procedure TfrmAddProjectTasks.btnAddClick(Sender: TObject);
var
  i, iErrors, RecIdx: integer;
  sTaskID: string;
begin
  datJobSchedule.Close;
  datJobSchedule.ParamByName('ProjectID').AsInteger := FProjectID;
  datJobSchedule.ParamByName('JobID').AsInteger := FJobID;
  datJobSchedule.Open();

  for i := 0 to tvTasks.Controller.SelectedRecordCount - 1 do
  begin
    RecIdx := tvTasks.Controller.SelectedRecords[i].RecordIndex;
    sTaskID := VarToStr(tvTasks.DataController.GetValue(RecIdx, tvTasksTaskID.Index));
    if not(TaskExists(FProjectID, StrToIntDef(sTaskID,0))) then
    begin
      datJobSchedule.Insert;
      datJobSchedule.FieldByName('ProjectID').AsInteger := FProjectID;
      datJobSchedule.FieldByName('JobID').AsInteger := FJobID;
      datJobSchedule.FieldByName('TaskID').AsInteger := StrToIntDef(sTaskID,0);
      datJobSchedule.Post;
    end;
  end;
  Close;
end;

procedure TfrmAddProjectTasks.btnCancelClick(Sender: TObject);
begin
  if datJobSchedule.State in [dsEdit, dsInsert] then datJobSchedule.Post;
  datJobSchedule.Cancel;
  Close;
end;

procedure TfrmAddProjectTasks.FormShow(Sender: TObject);
begin
  qryProjectTasks.Close;
  qryProjectTasks.ParamByName('ProjectID').AsInteger := FProjectID;
  qryProjectTasks.ParamByName('JobID').AsInteger := FJobID;
  qryProjectTasks.Open();
end;

function TfrmAddProjectTasks.TaskExists(const aProjectID, aTaskID: integer): boolean;
begin
  qryTaskExists.Close;
  qryTaskExists.ParamByName('ProjectID').AsInteger := aProjectID;
  qryTaskExists.ParamByName('TaskID').AsInteger := aTaskID;
  qryTaskExists.Open;
  Result := qryTaskExists.FieldByName('Count').AsInteger > 0;
  qryTaskExists.Close;
end;

procedure TfrmAddProjectTasks.tvTasksEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
