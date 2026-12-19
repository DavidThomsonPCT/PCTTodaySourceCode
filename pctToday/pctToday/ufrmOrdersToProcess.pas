unit ufrmOrdersToProcess;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxCurrencyEdit, cxTextEdit,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridLevel, cxClasses,
  cxGridCustomView, cxGrid, PCTExpandAll, Vcl.ComCtrls, PCTCollapseAll,
  Vcl.ToolWin, Vcl.ExtCtrls;

type
  TfrmOrdersToProcess = class(TForm)
    tv: TcxGridDBTableView;
    lv: TcxGridLevel;
    grd: TcxGrid;
    qryToProcess: TFDQuery;
    dsToProcess: TDataSource;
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
  frmOrdersToProcess: TfrmOrdersToProcess;

implementation

{$R *.dfm}

uses udmSalesDashBoard;

procedure TfrmOrdersToProcess.FormCreate(Sender: TObject);
begin
  TdxVisualRefinements.Reset;
end;

procedure TfrmOrdersToProcess.FormShow(Sender: TObject);
begin
  qryToProcess.Close;
  qryToProcess.Open();
end;

procedure TfrmOrdersToProcess.tvCustomDrawColumnHeader(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmOrdersToProcess.tvEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
