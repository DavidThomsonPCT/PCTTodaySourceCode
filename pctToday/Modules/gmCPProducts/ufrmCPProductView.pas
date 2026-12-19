unit ufrmCPProductView;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid, Vcl.ComCtrls,
  PCTRefreshButton, Vcl.ToolWin, Vcl.ExtCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxTextEdit, cxCurrencyEdit,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  cxGridExportLink;

type
  TfrmCPProductView = class(TForm)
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
    tvProducts: TcxGridDBTableView;
    lvProducts: TcxGridLevel;
    grdProducts: TcxGrid;
    qryProducts: TFDQuery;
    dsProducts: TDataSource;
    tvProductsProductType: TcxGridDBColumn;
    tvProductsDescription: TcxGridDBColumn;
    tvProductsVendor: TcxGridDBColumn;
    tvProductsSlabSizeWidth: TcxGridDBColumn;
    tvProductsSlabSizeHeight: TcxGridDBColumn;
    tvProductsWasteFactor: TcxGridDBColumn;
    tvProductsPDSPriceGroup: TcxGridDBColumn;
    tvProductsCounterLaborCostSqFt: TcxGridDBColumn;
    tvProductsWallLaborCostSqFt: TcxGridDBColumn;
    tvProductsMaterialGroupCostSqFt: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    tvProductsSKUID: TcxGridDBColumn;
    tvProductsMaterialCostSqft: TcxGridDBColumn;
    tvProductsMaterialTaxMarkupSqft: TcxGridDBColumn;
    tvProductsMaterialDeliveryMarkupSqft: TcxGridDBColumn;
    tvProductsTotalMaterialCostSqft: TcxGridDBColumn;
    tvProductsTotalCounterLaborCostSqFt: TcxGridDBColumn;
    tvProductsTotalWallLaborCostSqFt: TcxGridDBColumn;
    tvProductsMaterialRiskPremium: TcxGridDBColumn;
    tvProductsPDSGroupCost: TcxGridDBColumn;
    SaveDialog1: TSaveDialog;
    tvProductsPartialSlabMatlCostSqFt: TcxGridDBColumn;
    tvProductsPDSCounterGroupCostSqFt: TcxGridDBColumn;
    tvProductsPDSWallGroupCostSqFt: TcxGridDBColumn;
    procedure tvProductsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvProductsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCPProductView: TfrmCPProductView;

implementation

{$R *.dfm}

uses udmCPProducts;

procedure TfrmCPProductView.btnExcelClick(Sender: TObject);
begin
  SaveDialog1.Filter := 'Excel Files (*.xls)|*.XLS';
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdProducts, False, True, True, 'xls');
  end;
end;

procedure TfrmCPProductView.FormShow(Sender: TObject);
begin
  qryProducts.Close;
  qryProducts.Open();
end;

procedure TfrmCPProductView.tvProductsCustomDrawColumnHeader(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmCPProductView.tvProductsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
