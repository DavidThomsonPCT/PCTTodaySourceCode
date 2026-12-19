unit ufrmTasks;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, udmMixedConstruction, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxDBData,
  cxCurrencyEdit, cxTextEdit, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, System.Actions, Vcl.ActnList,
  Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, Vcl.PlatformDefaultStyleActnCtrls;

type
  TfrmTasks = class(TForm)
    qryTasks: TFDQuery;
    dsTasks: TDataSource;
    grdTasks: TcxGrid;
    tvTasks: TcxGridDBTableView;
    tvTasksManufID: TcxGridDBColumn;
    tvTasksJobID: TcxGridDBColumn;
    tvTasksPartID: TcxGridDBColumn;
    tvTasksConstructionType: TcxGridDBColumn;
    tvTasksPart: TcxGridDBColumn;
    tvTasksFinishType: TcxGridDBColumn;
    tvTasksLaborID: TcxGridDBColumn;
    tvTasksDepartment: TcxGridDBColumn;
    tvTasksSort_Dept: TcxGridDBColumn;
    tvTasksComments: TcxGridDBColumn;
    tvTasksWorkCell: TcxGridDBColumn;
    tvTasksTask_Group: TcxGridDBColumn;
    tvTasksTask_Type: TcxGridDBColumn;
    tvTasksTotalTaskQty: TcxGridDBColumn;
    tvTasksCompletedTaskQty: TcxGridDBColumn;
    tvTasksRemainingTaskQty: TcxGridDBColumn;
    tvTasksPercentComplete: TcxGridDBColumn;
    tvTasksTotalBaselineMins: TcxGridDBColumn;
    tvTasksTotalBaselineHours: TcxGridDBColumn;
    tvTasksPartType: TcxGridDBColumn;
    tvTasksWorkStation: TcxGridDBColumn;
    tvTasksSchedule: TcxGridDBColumn;
    tvTasksStartRange: TcxGridDBColumn;
    tvTasksJobSchedule_Adj: TcxGridDBColumn;
    tvTasksActualCumulativeTaskExclEng: TcxGridDBColumn;
    tvTasksAdjTask: TcxGridDBColumn;
    lvTasks: TcxGridLevel;
    ActionManager1: TActionManager;
    ActionToolBar1: TActionToolBar;
    acExpandAll: TAction;
    acCollapseAll: TAction;
    procedure tvTasksEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
    procedure acExpandAllExecute(Sender: TObject);
    procedure acCollapseAllExecute(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    FdmMixedConstruction: TdmMixedConstruction;
    FJobID: integer;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property dmMixedConstruction: TdmMixedConstruction read FdmMixedConstruction write FdmMixedConstruction;
  end;

var
  frmTasks: TfrmTasks;

implementation

{$R *.dfm}

procedure TfrmTasks.acCollapseAllExecute(Sender: TObject);
begin
  tvTasks.DataController.Groups.FullCollapse;
end;

procedure TfrmTasks.acExpandAllExecute(Sender: TObject);
begin
  tvTasks.DataController.Groups.FullExpand
end;

procedure TfrmTasks.FormCreate(Sender: TObject);
begin
  TdxVisualRefinements.Reset;
end;

procedure TfrmTasks.FormShow(Sender: TObject);
begin
  qryTasks.Close;
  qryTasks.ParamByName('JobID').AsInteger := FJobID;
  qryTasks.Open();
end;

procedure TfrmTasks.tvTasksEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
