unit ufrmCurrentSalesBacklog;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxCurrencyEdit, cxTextEdit,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  PCTExpandAll, Vcl.ComCtrls, PCTCollapseAll, Vcl.ToolWin, Vcl.ExtCtrls;

type
  TfrmCurrentSalesBacklog = class(TForm)
    qrySalesBackLog: TFDQuery;
    dsSalesBackLog: TDataSource;
    tv: TcxGridDBTableView;
    lv: TcxGridLevel;
    grd: TcxGrid;
    tvJobID: TcxGridDBColumn;
    tvJobNum: TcxGridDBColumn;
    tvPart: TcxGridDBColumn;
    tvContractor: TcxGridDBColumn;
    tvProjectName: TcxGridDBColumn;
    tvLot_Num: TcxGridDBColumn;
    tvPlan: TcxGridDBColumn;
    tvArchitecturalLayout: TcxGridDBColumn;
    tvGarageLocation: TcxGridDBColumn;
    tvFinalized_Sales_Amount: TcxGridDBColumn;
    Panel1: TPanel;
    ToolBar1: TToolBar;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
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
  frmCurrentSalesBacklog: TfrmCurrentSalesBacklog;

implementation

{$R *.dfm}

uses udmSalesDashBoard;

procedure TfrmCurrentSalesBacklog.FormCreate(Sender: TObject);
begin
  TdxVisualRefinements.Reset;
end;

procedure TfrmCurrentSalesBacklog.FormShow(Sender: TObject);
begin
  qrySalesBackLog.Close;
  qrySalesBackLog.Open();
end;

procedure TfrmCurrentSalesBacklog.tvCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmCurrentSalesBacklog.tvEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
