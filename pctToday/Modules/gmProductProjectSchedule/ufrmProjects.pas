unit ufrmProjects;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, PCTPageSetup, PCTPrintPreview, PCTPrint,
  PCTResetGrid, Vcl.ComCtrls, PCTRefreshButton, Vcl.ToolWin, Vcl.ExtCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxTextEdit, cxCurrencyEdit, Vcl.StdCtrls, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon;

type
  TfrmProjects = class(TForm)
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
    qryProjects: TFDQuery;
    dsProjects: TDataSource;
    grdProjects: TcxGrid;
    tvProjects: TcxGridDBTableView;
    tvProjectsID: TcxGridDBColumn;
    tvProjectsBuilderID: TcxGridDBColumn;
    tvProjectsBuilderName: TcxGridDBColumn;
    tvProjectsProjectName: TcxGridDBColumn;
    lvProjects: TcxGridLevel;
    tvProjectsProjectTaskCount: TcxGridDBColumn;
    Button1: TButton;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    procedure tvProjectsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvProjectsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnNewClick(Sender: TObject);
    procedure tvProjectsDblClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmProjects: TfrmProjects;

implementation

{$R *.dfm}

uses udmProductProjectSchedule, ufrmProjectDEF, ufrmProjectTasks;

procedure TfrmProjects.btnNewClick(Sender: TObject);
var
  frmProjectDEF: TfrmProjectDEF;
begin
  frmProjectDEF := TfrmProjectDEF.Create(Self);
  try
    frmProjectDEF.ProjectID := 0;
    frmProjectDEF.ShowModal;
  finally
    frmProjectDEF.Release;
    qryProjects.Close;
    qryProjects.Open();
  end;
end;

procedure TfrmProjects.Button1Click(Sender: TObject);
var
  iRecordID : integer;
  sID: String;
  frmProjectTasks: TfrmProjectTasks;
begin
  iRecordID := tvProjects.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvProjects.DataController.GetValue(iRecordID, tvProjectsID.Index));

  frmProjectTasks := TfrmProjectTasks.Create(Self);
  try
    frmProjectTasks.ProjectID := StrToIntDef(sID,0);
    frmProjectTasks.ShowModal;
  finally
    frmProjectTasks.Release;
    qryProjects.Close;
    qryProjects.Open();
  end;

end;

procedure TfrmProjects.FormShow(Sender: TObject);
begin
  qryProjects.Close;
  qryProjects.Open();
end;

procedure TfrmProjects.tvProjectsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProjects.tvProjectsDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID: String;
  frmProjectDEF : TfrmProjectDEF;
begin
  iRecordID := tvProjects.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvProjects.DataController.GetValue(iRecordID, tvProjectsID.Index));

  frmProjectDEF := TfrmProjectDEF.Create(self);
  try
    frmProjectDEF.ProjectID := StrToIntDef(sID,0);
    frmProjectDEF.ShowModal;
  finally
    frmProjectDEF.Release;
  end;
end;

procedure TfrmProjects.tvProjectsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
