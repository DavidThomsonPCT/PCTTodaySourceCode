unit ufrmBuilderOptions;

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
  TfrmBuilderOptions = class(TForm)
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
    qryBuilderOptions: TFDQuery;
    dsBuilderOptions: TDataSource;
    tvBuilder: TcxGridDBTableView;
    lvBuilder: TcxGridLevel;
    grdBuilder: TcxGrid;
    tvBuilderBuilder: TcxGridDBColumn;
    tvBuilderProgramName: TcxGridDBColumn;
    tvBuilderCompanyOptionCode: TcxGridDBColumn;
    tvBuilderBuilderOptionCode: TcxGridDBColumn;
    tvBuilderDescription: TcxGridDBColumn;
    tvBuilderID: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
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
  frmBuilderOptions: TfrmBuilderOptions;

implementation

{$R *.dfm}

uses udmCompanyOptions, uGridOperations;

procedure TfrmBuilderOptions.btnExcelClick(Sender: TObject);
begin
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdBuilder, False, True, True, 'xls');
  end;
end;

procedure TfrmBuilderOptions.FormCreate(Sender: TObject);
begin
  TdxVisualRefinements.Reset;
end;

procedure TfrmBuilderOptions.FormShow(Sender: TObject);
begin
  SaveGridToRegistry(tvBuilder);

  qryBuilderOptions.Close;
  qryBuilderOptions.ParamByName('OptionsID').AsInteger := FOptionsID;
  qryBuilderOptions.Open();
end;

end.
