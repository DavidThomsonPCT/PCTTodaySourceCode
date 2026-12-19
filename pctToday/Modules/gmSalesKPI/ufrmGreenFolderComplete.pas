unit ufrmGreenFolderComplete;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxCurrencyEdit, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, Vcl.ExtCtrls, cxCalendar,
  cxGeometry, cxVariants, dxCustomData, cxCustomCanvas, dxCoreGraphics,
  dxChartCore, dxChartData, dxChartLegend, dxChartSimpleDiagram,
  dxChartXYDiagram, dxChartXYSeriesLineView, dxChartXYSeriesAreaView,
  dxChartMarkers, dxChartXYSeriesBarView, dxChartDBData, dxCoreClasses,
  dxChartPalette, dxChartControl;

type
  TfrmGreenFolderComplete = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    tvGFC: TcxGridDBTableView;
    lvGFC: TcxGridLevel;
    grdGFC: TcxGrid;
    qryGFC: TFDQuery;
    dsGFC: TDataSource;
    tvGFCWeekEndDate: TcxGridDBColumn;
    tvGFCCSGFC: TcxGridDBColumn;
    tvGFCCSBacklog: TcxGridDBColumn;
    tvGFCPDGFC: TcxGridDBColumn;
    tvGFCPDBacklog: TcxGridDBColumn;
    tvGFCCSPD: TcxGridDBColumn;
    tvGFCCSPDBacklog: TcxGridDBColumn;
    dxChartControl3: TdxChartControl;
    dxChartXYDiagram2: TdxChartXYDiagram;
    dxChartXYSeries2: TdxChartXYSeries;
    dxChartControl3XYSeries1: TdxChartXYSeries;
    dxChartControl4: TdxChartControl;
    dxChartXYDiagram3: TdxChartXYDiagram;
    dxChartXYSeries3: TdxChartXYSeries;
    dxChartXYSeries4: TdxChartXYSeries;
    Splitter1: TSplitter;
    procedure tvGFCEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
  private
    FReportDate: TDateTime;
    { Private declarations }
  public
    { Public declarations }
    property ReportDate: TDateTime read FReportDate write FReportDate;
  end;

var
  frmGreenFolderComplete: TfrmGreenFolderComplete;

implementation

{$R *.dfm}

uses udmSalesKPI;

procedure TfrmGreenFolderComplete.FormShow(Sender: TObject);
begin
  qryGFC.Close;
  qryGFC.ParamByName('ReportDate').AsDateTime := FReportDate;
  qryGFC.Open();
end;

procedure TfrmGreenFolderComplete.tvGFCEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
