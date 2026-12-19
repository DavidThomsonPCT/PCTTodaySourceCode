unit ufrmProjectOptions;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  cxGraphics, dxUIAClasses, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, cxCurrencyEdit,
  cxTextEdit, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, PCTExpandAll, PCTCollapseAll, PCTPageSetup,
  PCTPrintPreview, PCTPrint, PCTResetGrid, Vcl.ComCtrls, PCTRefreshButton,
  Vcl.ToolWin, Vcl.ExtCtrls, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPScxCommon, cxGridExportLink;

type
  TfrmProjectOptions = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    ToolButton3: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExcel: TToolButton;
    qryProjectOptions: TFDQuery;
    dsProjectOptions: TDataSource;
    tvProject: TcxGridDBTableView;
    lvProject: TcxGridLevel;
    grdProject: TcxGrid;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    tvProjectID: TcxGridDBColumn;
    tvProjectProjectName: TcxGridDBColumn;
    tvProjectBuilder: TcxGridDBColumn;
    tvProjectProjectOptionCode: TcxGridDBColumn;
    tvProjectDescription: TcxGridDBColumn;
    SaveDialog1: TSaveDialog;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
  private
    FOptionsID: integer;
    { Private declarations }
  public
    { Public declarations }
    property OptionsID: integer read FOptionsID write FOptionsID;
  end;

var
  frmProjectOptions: TfrmProjectOptions;

implementation

{$R *.dfm}

uses udmCompanyOptions, uGridOperations;

procedure TfrmProjectOptions.btnExcelClick(Sender: TObject);
begin
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdProject, False, True, True, 'xls');
  end;
end;

procedure TfrmProjectOptions.FormCreate(Sender: TObject);
begin
  TdxVisualRefinements.Reset;
end;

procedure TfrmProjectOptions.FormShow(Sender: TObject);
begin
  SaveGridToRegistry(tvProject);

  qryProjectOptions.Close;
  qryProjectOptions.ParamByName('OptionsID').AsInteger := FOptionsID;
  qryProjectOptions.Open();
end;

end.
