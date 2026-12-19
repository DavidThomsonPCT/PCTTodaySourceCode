unit ufrmJobswithOpenSalesIssues;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxCurrencyEdit, cxTextEdit, PCTExpandAll, Vcl.ComCtrls, PCTCollapseAll,
  Vcl.ToolWin, Vcl.ExtCtrls;

type
  TfrmJobswithOpenSalesIssues = class(TForm)
    tv: TcxGridDBTableView;
    lv: TcxGridLevel;
    grd: TcxGrid;
    qryOpenIssues: TFDQuery;
    dsOpenIssues: TDataSource;
    tvJobID: TcxGridDBColumn;
    tvOrderProcessingPM: TcxGridDBColumn;
    tvJobNum: TcxGridDBColumn;
    tvPart: TcxGridDBColumn;
    tvPMTaskHours: TcxGridDBColumn;
    tvProjectName: TcxGridDBColumn;
    tvLot_Num: TcxGridDBColumn;
    tvPlan: TcxGridDBColumn;
    tvFinalized_Sales_Amount: TcxGridDBColumn;
    Panel1: TPanel;
    ToolBar1: TToolBar;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    tvIssuesCount: TcxGridDBColumn;
    procedure tvCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmJobswithOpenSalesIssues: TfrmJobswithOpenSalesIssues;

implementation

{$R *.dfm}

uses udmSalesDashBoard;

procedure TfrmJobswithOpenSalesIssues.FormCreate(Sender: TObject);
begin
  TdxVisualRefinements.Reset;
end;

procedure TfrmJobswithOpenSalesIssues.FormShow(Sender: TObject);
begin
  qryOpenIssues.Close;
  qryOpenIssues.Open();
end;

procedure TfrmJobswithOpenSalesIssues.tvCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmJobswithOpenSalesIssues.tvEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
