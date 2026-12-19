unit ufrmTLListView;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, PCTExpandAll, PCTCollapseAll, PCTPageSetup, PCTPrintPreview,
  PCTPrint, PCTResetGrid, Vcl.ComCtrls, PCTRefreshButton, Vcl.ToolWin,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, cxGridExportLink, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPScxCommon, cxCurrencyEdit, cxTextEdit, dxUIAClasses;

type
  TfrmTLListView = class(TForm)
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
    ToolButton4: TToolButton;
    JvCaptionPanel1: TJvCaptionPanel;
    qryListView: TFDQuery;
    dsListView: TDataSource;
    tvListView: TcxGridDBTableView;
    lvListView: TcxGridLevel;
    grdListView: TcxGrid;
    tvListViewRowNumber: TcxGridDBColumn;
    tvListViewAgglomerate: TcxGridDBColumn;
    tvListViewBasalt: TcxGridDBColumn;
    tvListViewGranite: TcxGridDBColumn;
    tvListViewLimestone: TcxGridDBColumn;
    tvListViewMarble: TcxGridDBColumn;
    tvListViewPorcelain: TcxGridDBColumn;
    tvListViewQuartz: TcxGridDBColumn;
    tvListViewQuartzite: TcxGridDBColumn;
    tvListViewSchist: TcxGridDBColumn;
    tvListViewSoapstone: TcxGridDBColumn;
    tvListViewTest: TcxGridDBColumn;
    tvListViewTravertine: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    SaveDialog1: TSaveDialog;
    procedure FormShow(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmTLListView: TfrmTLListView;

implementation

{$R *.dfm}

uses udmTLProducts;

procedure TfrmTLListView.btnExcelClick(Sender: TObject);
begin
  SaveDialog1.Filter := 'Excel Files (*.xls)|*.XLS';
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdListView, False, True, True, 'xls');
  end;
end;

procedure TfrmTLListView.FormShow(Sender: TObject);
var
  i: integer;
begin
  qryListView.Close;
  qryListView.Open();
  tvListView.ClearItems;
  tvListView.DataController.CreateAllItems;
  for I := 0 to tvListView.ColumnCount - 1 do
  begin
    if i = 0 then
    begin
      tvListView.Columns[i].PropertiesClass := TcxCurrencyEditProperties;
      TcxCurrencyEditProperties(tvListView.Columns[i].Properties).Alignment.Horz := taCenter;
      TcxCurrencyEditProperties(tvListView.Columns[i].Properties).DecimalPlaces := 0;
      TcxCurrencyEditProperties(tvListView.Columns[i].Properties).DisplayFormat := '0';
      tvListView.Columns[i].Width := 55;
      tvListView.Columns[i].Visible := False;
    end
    else
    begin
      tvListView.Columns[i].PropertiesClass := TcxTextEditProperties;
      tvListView.Columns[i].HeaderAlignmentHorz := taCenter;
      TcxTextEditProperties(tvListView.Columns[i].Properties).Alignment.Horz := taCenter;
      tvListView.Columns[i].Width := 225;
    end;
  end;
end;

end.
