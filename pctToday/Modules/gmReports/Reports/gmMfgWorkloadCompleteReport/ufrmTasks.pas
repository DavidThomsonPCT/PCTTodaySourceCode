unit ufrmTasks;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxLabel, PCTExpandAll,
  PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint, Vcl.ComCtrls,
  Vcl.ToolWin, Vcl.ExtCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  cxDBData, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, PCTResetGrid,
  PCTRefreshButton, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPScxCommon, cxGridExportLink, cxCurrencyEdit, cxTextEdit;

type
  TfrmTasks = class(TForm)
    Panel1: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton4: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton5: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton6: TToolButton;
    btnExport: TToolButton;
    ToolButton9: TToolButton;
    qryTasks: TFDQuery;
    dsTasks: TDataSource;
    tvTasks: TcxGridDBTableView;
    lvTasks: TcxGridLevel;
    grdTasks: TcxGrid;
    tvTasksJobID: TcxGridDBColumn;
    tvTasksJobNum: TcxGridDBColumn;
    tvTasksPart: TcxGridDBColumn;
    tvTasksContractor: TcxGridDBColumn;
    tvTasksJob_Name: TcxGridDBColumn;
    tvTasksDepartment: TcxGridDBColumn;
    tvTasksWorkcell: TcxGridDBColumn;
    tvTasksWorkstation: TcxGridDBColumn;
    tvTasksTaskType: TcxGridDBColumn;
    tvTasksQty: TcxGridDBColumn;
    tvTasksBaseline: TcxGridDBColumn;
    tvTasksProductivityBaseline: TcxGridDBColumn;
    tvTasksSchedule: TcxGridDBColumn;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    dxComponentPrinter1: TdxComponentPrinter;
    SaveDialog1: TSaveDialog;
    dxComponentPrinter1Link1: TdxGridReportLink;
    lblDepartment: TcxLabel;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    lblReportDate: TcxLabel;
    procedure btnExportClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvTasksCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvTasksEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    FDepartment: string;
    FDate: TDateTime;
    { Private declarations }
  public
    { Public declarations }
    property Department: string read FDepartment write FDepartment;
    property Date: TDateTime read FDate write FDate;
  end;

var
  frmTasks: TfrmTasks;

implementation

{$R *.dfm}

uses udmMfgWorkloadCompleteReport, uGridOperations;

procedure TfrmTasks.btnExportClick(Sender: TObject);
begin
  with SaveDialog1 do begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute  then
    ExportGridToExcel(SaveDialog1.FileName, grdTasks, False, True, True, 'xls');
  end;
end;

procedure TfrmTasks.FormShow(Sender: TObject);
begin
  lblDepartment.Caption := FDepartment;
  lblReportDate.Caption := DateToStr(FDate);

  SaveGridToRegistry(tvTasks);

  qryTasks.Close;
  qryTasks.ParamByName('Department').AsString := FDepartment;
  qryTasks.ParamByName('Date').AsDateTime := FDate;
  qryTasks.Open();
end;

procedure TfrmTasks.tvTasksCustomDrawColumnHeader(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmTasks.tvTasksEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow:= False;
end;

end.
