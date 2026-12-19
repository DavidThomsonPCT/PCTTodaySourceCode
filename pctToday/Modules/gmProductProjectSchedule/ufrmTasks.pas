unit ufrmTasks;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxTextEdit, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, PCTPageSetup, PCTPrintPreview,
  PCTPrint, PCTResetGrid, Vcl.ComCtrls, PCTRefreshButton, Vcl.ToolWin,
  Vcl.ExtCtrls, System.StrUtils, cxCurrencyEdit, cxDBLookupComboBox;

type
  TfrmTasks = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    ToolButton3: TToolButton;
    btnNew: TToolButton;
    ToolButton2: TToolButton;
    qryTaskList: TFDQuery;
    dsTaskList: TDataSource;
    pnlTasks: TJvCaptionPanel;
    grdTasks: TcxGrid;
    tvTasks: TcxGridDBTableView;
    tvTasksID: TcxGridDBColumn;
    tvTasksProductLineID: TcxGridDBColumn;
    tvTasksProductLine: TcxGridDBColumn;
    tvTasksTaskName: TcxGridDBColumn;
    tvTasksTaskReferenceStart: TcxGridDBColumn;
    lvTasks: TcxGridLevel;
    tvTasksUsedCount: TcxGridDBColumn;
    qryStartReference: TFDQuery;
    dsStartReference: TDataSource;
    procedure tvTasksProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure btnNewClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvTasksDblClick(Sender: TObject);
    procedure tvTasksEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvTasksCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmTasks: TfrmTasks;

implementation

{$R *.dfm}

uses udmProductProjectSchedule, ufrmTaskDEF;

procedure TfrmTasks.btnNewClick(Sender: TObject);
var
  frmTaskDEF: TfrmTaskDEF;
begin
  frmTaskDEF := TfrmTaskDEF.Create(Self);
  try
    frmTaskDEF.TaskID := 0;
    frmTaskDEF.ShowModal;
  finally
    qryTaskList.Close;
    qryTaskList.Open();
    frmTaskDEF.Release;
  end;

end;

procedure TfrmTasks.FormShow(Sender: TObject);
begin
  qryTaskList.Close;
  qryTaskList.Open();

  qryStartReference.Close;
  qryStartReference.Open();
end;

procedure TfrmTasks.tvTasksCustomDrawColumnHeader(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmTasks.tvTasksDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID: String;
  frmTaskDEF : TfrmTaskDEF;
begin
  iRecordID := tvTasks.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvTasks.DataController.GetValue(iRecordID, tvTasksID.Index));

  frmTaskDEF := TfrmTaskDEF.Create(self);
  try
    frmTaskDEF.TaskID := StrToIntDef(sID,0);
    frmTaskDEF.ShowModal;
  finally
    frmTaskDEF.Release;
  end;
end;

procedure TfrmTasks.tvTasksEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmTasks.tvTasksProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  ProductLine := VarToStr(ARecord.Values[AItem.Index]);
  if (ContainsText(ProductLine, 'Manager')) then aStyle := dmProductProjectSchedule.styAccountManager;
  if (ContainsText(ProductLine, 'Design Service')) then AStyle := dmProductProjectSchedule.styDesignService;
  if (ContainsText(ProductLine, 'Cabinet')) then AStyle := dmProductProjectSchedule.styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then AStyle := dmProductProjectSchedule.stySolidSurface;
  if (ContainsText(ProductLine, 'Flooring')) then AStyle := dmProductProjectSchedule.styFloor;
  if (ContainsText(ProductLine, 'Tile')) then AStyle := dmProductProjectSchedule.styTile;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := dmProductProjectSchedule.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then AStyle := dmProductProjectSchedule.styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := dmProductProjectSchedule.styAppliances;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := dmProductProjectSchedule.styWindow;
end;

end.
