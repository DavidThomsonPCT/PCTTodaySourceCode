unit ufrmTasks;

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
  Vcl.ActnList, cxCurrencyEdit, cxTextEdit, cxDBLookupComboBox, cxImageComboBox,
  Vcl.StdCtrls, cxCalendar, cxBlobEdit, dxUIAClasses, Vcl.Menus, PCTExpandAll,
  PCTCollapseAll, PCTResetGrid, PCTRefreshButton;

type
  TfrmTasks = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    pnlLookups: TJvCaptionPanel;
    tvTasks: TcxGridDBTableView;
    lvTasks: TcxGridLevel;
    grdTasks: TcxGrid;
    qryTasks: TFDQuery;
    dsTasks: TDataSource;
    tvTasksID: TcxGridDBColumn;
    tvTasksDescription: TcxGridDBColumn;
    tvTasksLoggedBy: TcxGridDBColumn;
    tvTasksLoggedDate: TcxGridDBColumn;
    tvTasksUOMID: TcxGridDBColumn;
    tvTasksActive: TcxGridDBColumn;
    tvTasksNoOfTasks: TcxGridDBColumn;
    tvTasksNoofRooms: TcxGridDBColumn;
    tvTasksSpecialty: TcxGridDBColumn;
    tvTasksSortOrder: TcxGridDBColumn;
    tvTasksMostRecentLoggedDate: TcxGridDBColumn;
    tvTasksTimePerUnit: TcxGridDBColumn;
    tvTasksUOMDescription: TcxGridDBColumn;
    MainMenu1: TMainMenu;
    Module1: TMenuItem;
    askLevel1: TMenuItem;
    tvTasksTaskLevel: TcxGridDBColumn;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton1: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    btnNewTask: TButton;
    procedure FormShow(Sender: TObject);
    procedure tvTasksEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvTasksCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvTasksDblClick(Sender: TObject);
    procedure askLevel1Click(Sender: TObject);
    procedure btnNewTaskClick(Sender: TObject);
  private
    FUserID: String;
    procedure GetTasks;
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write FUserID;
  end;

var
  frmTasks: TfrmTasks;

implementation

{$R *.dfm}

uses udmInstallTaskTracking, ufrmTaskLevelsDEF, ufrmTaskDEF;

procedure TfrmTasks.askLevel1Click(Sender: TObject);
var
  frmTaskLevelsDEF: TfrmTaskLevelsDEF;
begin
  frmTaskLevelsDEF := TfrmTaskLevelsDEF.Create(Self);
  try
    frmTaskLevelsDEF.ShowModal;
  finally
   frmTaskLevelsDEF.Release;
  end;
end;

procedure TfrmTasks.btnNewTaskClick(Sender: TObject);
var
  frmTaskDEF: TfrmTaskDEF;
begin
  frmTaskDEF := TfrmTaskDEF.Create(Self);
  try
    frmTaskDEF.TaskID := 0;
    frmTaskDEF.UserID := FUserID;
    frmTaskDEF.ShowModal;
  finally
    frmTaskDEF.Release;
    GetTasks;
  end;
end;

procedure TfrmTasks.FormShow(Sender: TObject);
begin
  tvTasks.DataController.Filter.BeginUpdate;
  try
    tvTasks.DataController.Filter.Root.Clear;
    tvTasks.DataController.Filter.Root.AddItem
          (tvTasksActive, foEqual, True, 'Yes');
  finally
    tvTasks.DataController.Filter.Active := True;
    tvTasks.DataController.Filter.EndUpdate;
  end;

  GetTasks;
end;

procedure TfrmTasks.GetTasks;
begin
  qryTasks.Close;
  qryTasks.Open();
end;

procedure TfrmTasks.tvTasksCustomDrawColumnHeader(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmTasks.tvTasksDblClick(Sender: TObject);
var
  frmTaskDEF: TfrmTaskDEF;
  sTaskID: String;
  iRecordID: integer;
begin
  if tvTasks.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvTasks.Controller.SelectedRecords[0].RecordIndex;
  sTaskID := tvTasks.DataController.GetValue(iRecordID, tvTasksID.Index);

  frmTaskDEF := TfrmTaskDEF.Create(Self);
  try
    frmTaskDEF.TaskID := StrToIntDef(sTaskID,0);
    frmTaskDEF.UserID := FUserID;
    frmTaskDEF.ShowModal;
  finally
    frmTaskDEF.Release;
    GetTasks;
    tvTasks.DataController.Search.Locate(tvTasksID.Index, sTaskID);
  end;
end;

procedure TfrmTasks.tvTasksEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.


