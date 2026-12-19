unit ufrmVendorPricing;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGridExportLink, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxTextEdit, cxCurrencyEdit,
  cxImageComboBox, cxCalendar, cxClasses, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxGridCustomView, cxGrid,
  Data.Win.ADODB, PCTExpandAll, PCTCollapseAll, PCTPageSetup, PCTPrintPreview,
  PCTPrint, PCTResetGrid, Vcl.ComCtrls, PCTRefreshButton, Vcl.ToolWin,
  Vcl.ExtCtrls, System.ImageList, Vcl.ImgList, cxGridCustomPopupMenu,
  cxGridPopupMenu, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  Datasnap.Provider, Datasnap.DBClient;

type
  TfrmVendorPricing = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton5: TToolButton;
    btnExportToExcel: TToolButton;
    datVendorPricing: TADODataSet;
    dsVendorPricing: TDataSource;
    tvPricing: TcxGridDBTableView;
    lvPricing: TcxGridLevel;
    grdPricing: TcxGrid;
    tvPricingProductID: TcxGridDBColumn;
    tvPricingProductLineName: TcxGridDBColumn;
    tvPricingProductName: TcxGridDBColumn;
    tvPricingWidth: TcxGridDBColumn;
    tvPricingLength: TcxGridDBColumn;
    tvPricingThickness: TcxGridDBColumn;
    tvPricingBookMatch: TcxGridDBColumn;
    tvPricingFinishType: TcxGridDBColumn;
    tvPricingVendor: TcxGridDBColumn;
    tvPricingVendorSKU: TcxGridDBColumn;
    tvPricingEffectiveDate: TcxGridDBColumn;
    tvPricingCost: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    styOdd: TcxStyle;
    SaveDialog1: TSaveDialog;
    ButtonImageList: TImageList;
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    tvPricingVendorGroupName: TcxGridDBColumn;
    cdsVendorPricing: TClientDataSet;
    dspVendorPricing: TDataSetProvider;
    cdsVendorPricingProductID: TAutoIncField;
    cdsVendorPricingProductLineName: TStringField;
    cdsVendorPricingWidth: TBCDField;
    cdsVendorPricingLength: TBCDField;
    cdsVendorPricingThickness: TBCDField;
    cdsVendorPricingBookMatch: TBooleanField;
    cdsVendorPricingFinishType: TStringField;
    cdsVendorPricingVendor: TStringField;
    cdsVendorPricingVendorSKU: TStringField;
    cdsVendorPricingEffectiveDate: TDateTimeField;
    cdsVendorPricingCost: TBCDField;
    cdsVendorPricingVendorGroupName: TStringField;
    cdsVendorPricingNewEffectiveDate: TDateTimeField;
    cdsVendorPricingNewCost: TCurrencyField;
    cdsVendorPricingDiscontinued: TDateTimeField;
    tvPricingNewEffectiveDate: TcxGridDBColumn;
    tvPricingNewCost: TcxGridDBColumn;
    tvPricingDiscontinued: TcxGridDBColumn;
    cdsVendorPricingProductName: TStringField;
    cdsVendorPricingProductTypeName: TStringField;
    tvPricingProductTypeName: TcxGridDBColumn;
    procedure btnExportToExcelClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvPricingLengthGetDataText(Sender: TcxCustomGridTableItem;
      ARecordIndex: Integer; var AText: string);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmVendorPricing: TfrmVendorPricing;

implementation

{$R *.dfm}

uses udmProducts;

procedure TfrmVendorPricing.btnExportToExcelClick(Sender: TObject);
begin
  SaveDialog1.Filter := 'Excel Files (*.xls)|*.XLS';
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdPricing, False, True, True, 'xls');
  end;

end;

procedure TfrmVendorPricing.FormShow(Sender: TObject);
begin
  cdsVendorPricing.Close;
  cdsVendorPricing.Open;
end;

procedure TfrmVendorPricing.tvPricingLengthGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  if Length(AText) > 0 then AText := AText + '''''';
end;

end.
