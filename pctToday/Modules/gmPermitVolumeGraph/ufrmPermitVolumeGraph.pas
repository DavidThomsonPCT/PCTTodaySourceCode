unit ufrmPermitVolumeGraph;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.AppEvnts, cxCurrencyEdit,
  cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, cxGridExportLink,
  Data.Win.ADODB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxBarBuiltInMenu, cxGridCustomPopupMenu, cxGridPopupMenu, System.ImageList,
  Vcl.ImgList, cxImageList, cxDateUtils, System.DateUtils, cxVariants,
  System.Types, dxUIAClasses, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  cxGeometry, dxCustomData, cxCustomCanvas, dxCoreGraphics, dxChartCore,
  dxChartData, dxChartLegend, dxChartSimpleDiagram, dxChartXYDiagram,
  dxChartXYSeriesLineView, dxChartXYSeriesAreaView, dxChartMarkers,
  dxChartXYSeriesBarView, dxChartDBData, dxCoreClasses, dxChartPalette,
  dxChartControl;

type
  TfrmPermitVolumeGraph = class(TPCTSecureForm)
    JvCaptionPanel3: TJvCaptionPanel;
    JvCaptionPanel1: TJvCaptionPanel;
    Splitter1: TSplitter;
    qryYear20: TFDQuery;
    qryYear21: TFDQuery;
    qryYear22: TFDQuery;
    qryYear23: TFDQuery;
    qryYear24: TFDQuery;
    dsYear20: TDataSource;
    dsYear21: TDataSource;
    dsYear22: TDataSource;
    dsYear23: TDataSource;
    dsYear24: TDataSource;
    ccRank2: TdxChartControl;
    dxChartControl1XYDiagram1: TdxChartXYDiagram;
    dxChartControl1XYSeries1: TdxChartXYSeries;
    dxChartControl1XYSeries2: TdxChartXYSeries;
    dxChartControl1XYSeries3: TdxChartXYSeries;
    dxChartControl1XYSeries4: TdxChartXYSeries;
    dxChartControl1XYSeries5: TdxChartXYSeries;
    qryYear10: TFDQuery;
    qryYear11: TFDQuery;
    qryYear12: TFDQuery;
    qryYear13: TFDQuery;
    qryYear14: TFDQuery;
    dsYear14: TDataSource;
    dsYear13: TDataSource;
    dsYear12: TDataSource;
    dsYear11: TDataSource;
    dsYear10: TDataSource;
    ccRank1: TdxChartControl;
    dxChartXYDiagram1: TdxChartXYDiagram;
    dxChartXYSeries1: TdxChartXYSeries;
    dxChartXYSeries2: TdxChartXYSeries;
    dxChartXYSeries3: TdxChartXYSeries;
    dxChartXYSeries4: TdxChartXYSeries;
    dxChartXYSeries5: TdxChartXYSeries;
    qryYear15: TFDQuery;
    dsYear15: TDataSource;
    qryYear25: TFDQuery;
    dsyear25: TDataSource;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    procedure GetData;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPermitVolumeGraph: TfrmPermitVolumeGraph;

implementation

uses uGasBinder, uGridOperations, udmPermitVolumeGraph;

{$R *.dfm}

procedure TfrmPermitVolumeGraph.FormCreate(Sender: TObject);
begin
  FormRev := '1.0b';
  inherited;
end;

procedure TfrmPermitVolumeGraph.FormShow(Sender: TObject);
begin
  inherited;
  GetData;
end;

procedure TfrmPermitVolumeGraph.GetData;
begin
  qryYear10.Close;
  qryYear11.Close;
  qryYear12.Close;
  qryYear13.Close;
  qryYear14.Close;

  qryYear14.Open();
  qryYear13.Open();
  qryYear12.Open();
  qryYear11.Open();
  qryYear10.Open();


  qryYear20.Close;
  qryYear21.Close;
  qryYear22.Close;
  qryYear23.Close;
  qryYear24.Close;

  qryYear24.Open();
  qryYear23.Open();
  qryYear22.Open();
  qryYear21.Open();
  qryYear20.Open();
end;

end.


