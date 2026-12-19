unit ufrmCurrentMonthRework;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxCurrencyEdit, cxTextEdit,
  cxCalendar, cxMemo, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, PCTExpandAll, Vcl.ComCtrls, PCTCollapseAll, Vcl.ToolWin,
  Vcl.ExtCtrls;

type
  TfrmCurrentMonthRework = class(TForm)
    qryCurrentMonthRework: TFDQuery;
    dsCurrentMonthRework: TDataSource;
    tv: TcxGridDBTableView;
    lv: TcxGridLevel;
    grd: TcxGrid;
    tvErrorID: TcxGridDBColumn;
    tvWonum: TcxGridDBColumn;
    tvJobID: TcxGridDBColumn;
    tvLoginBy: TcxGridDBColumn;
    tvLoginDate: TcxGridDBColumn;
    tvJobNum: TcxGridDBColumn;
    tvPart: TcxGridDBColumn;
    tvContractor: TcxGridDBColumn;
    tvProjectName: TcxGridDBColumn;
    tvErrorCost: TcxGridDBColumn;
    tvMainDepartment: TcxGridDBColumn;
    tvSubDepartment: TcxGridDBColumn;
    tvErrorComments: TcxGridDBColumn;
    tvActionTaken: TcxGridDBColumn;
    Panel1: TPanel;
    ToolBar1: TToolBar;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    procedure tvEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCurrentMonthRework: TfrmCurrentMonthRework;

implementation

{$R *.dfm}

uses udmSalesDashBoard;

procedure TfrmCurrentMonthRework.FormCreate(Sender: TObject);
begin
  TdxVisualRefinements.Reset;
end;

procedure TfrmCurrentMonthRework.FormShow(Sender: TObject);
begin
  qryCurrentMonthRework.Close;
  qryCurrentMonthRework.Open();
end;

procedure TfrmCurrentMonthRework.tvCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmCurrentMonthRework.tvEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
