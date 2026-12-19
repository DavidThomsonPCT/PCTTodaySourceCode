unit ufrmProjectTasks;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxCurrencyEdit, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, PCTPageSetup, PCTPrintPreview,
  PCTPrint, PCTResetGrid, Vcl.ComCtrls, PCTRefreshButton, Vcl.ToolWin,
  Vcl.ExtCtrls, System.StrUtils, cxTextEdit, cxContainer, cxDBEdit, Vcl.StdCtrls,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon;

type
  TfrmProjectTasks = class(TForm)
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
    qryProjectTask: TFDQuery;
    dsProjectTask: TDataSource;
    pnlProjectTasks: TJvCaptionPanel;
    grdProjectTasks: TcxGrid;
    tvProjectTasks: TcxGridDBTableView;
    tvProjectTasksID: TcxGridDBColumn;
    tvProjectTasksProjectID: TcxGridDBColumn;
    tvProjectTasksTaskID: TcxGridDBColumn;
    tvProjectTasksProjectName: TcxGridDBColumn;
    tvProjectTasksProductLine: TcxGridDBColumn;
    tvProjectTasksTaskName: TcxGridDBColumn;
    tvProjectTasksTaskStart: TcxGridDBColumn;
    tvProjectTasksTaskDuration: TcxGridDBColumn;
    tvProjectTasksHasJobSchedule: TcxGridDBColumn;
    lvProjectTasks: TcxGridLevel;
    qryProject: TFDQuery;
    pnlBuilder: TJvCaptionPanel;
    dsProject: TDataSource;
    Label1: TLabel;
    Label2: TLabel;
    edtBuilder: TcxDBTextEdit;
    edtProjectName: TcxDBTextEdit;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    procedure tvProjectTasksProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure FormShow(Sender: TObject);
    procedure btnNewClick(Sender: TObject);
    procedure tvProjectTasksDblClick(Sender: TObject);
    procedure tvProjectTasksEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvProjectTasksCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
  private
    FProjectID: integer;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
  end;

var
  frmProjectTasks: TfrmProjectTasks;

implementation

{$R *.dfm}

uses udmProductProjectSchedule, ufrmProjectTaskDEF;

procedure TfrmProjectTasks.btnNewClick(Sender: TObject);
var
  frmProjectTaskDEF: TfrmProjectTaskDEF;
begin
  frmProjectTaskDEF := TfrmProjectTaskDEF.Create(Self);
  try
    frmProjectTaskDEF.ProjectID := FProjectID;
    frmProjectTaskDEF.TaskScheduleID := 0;
    frmProjectTaskDEF.ShowModal;
  finally
    frmProjectTaskDEF.Release;
  end;
  qryProjectTask.Close;
  qryProjectTask.ParamByName('ProjectID').AsInteger := FProjectID;
  qryProjectTask.Open();
end;

procedure TfrmProjectTasks.FormShow(Sender: TObject);
begin
  qryProject.Close;
  qryProject.ParamByName('ProjectID').AsInteger := FProjectID;
  qryProject.Open();

  qryProjectTask.Close;
  qryProjectTask.ParamByName('ProjectID').AsInteger := FProjectID;
  qryProjectTask.Open();

  dxComponentPrinter1Link1.PrinterPage.PageHeader.LeftTitle.Append('Project Name: '+
    qryProject.FieldByName('ProjectName').AsString);
end;

procedure TfrmProjectTasks.tvProjectTasksCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProjectTasks.tvProjectTasksDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID: String;
  frmProjectTaskDEF: TfrmProjectTaskDEF;
begin
  iRecordID := tvProjectTasks.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvProjectTasks.DataController.GetValue(iRecordID, tvProjectTasksTaskID.Index));

  frmProjectTaskDEF := TfrmProjectTaskDEF.Create(Self);
  try
    frmProjectTaskDEF.ProjectID := FProjectID;
    frmProjectTaskDEF.TaskScheduleID :=  StrToIntDef(sID,0);
    frmProjectTaskDEF.ShowModal;
  finally
    frmProjectTaskDEF.Release;
  end;
end;

procedure TfrmProjectTasks.tvProjectTasksEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmProjectTasks.tvProjectTasksProductLineStylesGetContentStyle(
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
