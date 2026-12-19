unit ufrmSelectorsToFinalize;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxCurrencyEdit, cxTextEdit,
  cxCalendar, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, PCTExpandAll, Vcl.ComCtrls, PCTCollapseAll, Vcl.ToolWin,
  Vcl.ExtCtrls;

type
  TfrmSelectorsToFinalize = class(TForm)
    qryToFinalize: TFDQuery;
    dsToFinalize: TDataSource;
    tv: TcxGridDBTableView;
    lv: TcxGridLevel;
    grd: TcxGrid;
    tvID: TcxGridDBColumn;
    tvBuilder: TcxGridDBColumn;
    tvProjectName: TcxGridDBColumn;
    tvJobNum: TcxGridDBColumn;
    tvLot_Num: TcxGridDBColumn;
    tvRevisionStatus: TcxGridDBColumn;
    tvRevisionStatusDate: TcxGridDBColumn;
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
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmSelectorsToFinalize: TfrmSelectorsToFinalize;

implementation

{$R *.dfm}

uses udmSalesDashBoard;

procedure TfrmSelectorsToFinalize.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  TdxVisualRefinements.Reset;
end;

procedure TfrmSelectorsToFinalize.FormShow(Sender: TObject);
begin
  qryToFinalize.Close;
  qryToFinalize.Open();
end;

procedure TfrmSelectorsToFinalize.tvCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmSelectorsToFinalize.tvEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
