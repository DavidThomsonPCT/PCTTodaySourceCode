unit ufrmAllTasks;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges, cxGridExportLink,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxCurrencyEdit, cxTextEdit,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, Vcl.ExtCtrls, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, dxUIAClasses, Vcl.ComCtrls, Vcl.ToolWin, PCTExpandAll,
  PCTCollapseAll;

type
  TfrmAllTasks = class(TForm)
    qryAllTasks: TFDQuery;
    dsAllTasks: TDataSource;
    Panel1: TPanel;
    tvAllTasks: TcxGridDBTableView;
    lvAllTasks: TcxGridLevel;
    grdAllTasks: TcxGrid;
    tvAllTasksID: TcxGridDBColumn;
    tvAllTasksJobID: TcxGridDBColumn;
    tvAllTasksRoomNumber: TcxGridDBColumn;
    tvAllTasksRoomName: TcxGridDBColumn;
    tvAllTasksTaskID: TcxGridDBColumn;
    tvAllTasksTask: TcxGridDBColumn;
    tvAllTasksTaskQty: TcxGridDBColumn;
    tvAllTasksEstMinutes: TcxGridDBColumn;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    SaveDialog1: TSaveDialog;
    tvAllTasksEstHours: TcxGridDBColumn;
    ToolButton2: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    procedure tvAllTasksCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvAllTasksEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
    procedure ToolButton1Click(Sender: TObject);
  private
    FJobID: integer;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
  end;

var
  frmAllTasks: TfrmAllTasks;

implementation

{$R *.dfm}

uses udmInstallTaskTracking;

procedure TfrmAllTasks.FormShow(Sender: TObject);
begin
  qryAllTasks.Close;
  qryAllTasks.ParamByName('JobID').AsInteger := FJobID;
  qryAllTasks.Open();

  tvAllTasks.DataController.Filter.BeginUpdate;
  try
    tvAllTasks.DataController.Filter.Root.Clear;
    tvAllTasks.DataController.Filter.Root.AddItem(tvAllTasksTaskQty, foNotEqual, '0','0');
  finally
    tvAllTasks.DataController.Filter.Active := True;
    tvAllTasks.DataController.Filter.EndUpdate;
  end;

  tvAllTasks.DataController.Groups.FullExpand;
end;

procedure TfrmAllTasks.ToolButton1Click(Sender: TObject);
begin
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdAllTasks, False, True, True, 'xls');
  end;
end;

procedure TfrmAllTasks.tvAllTasksCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmAllTasks.tvAllTasksEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
