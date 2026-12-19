unit ufrmContractAmendmentsSummary;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, PCTExpandAll,
  PCTCollapseAll, PCTResetGrid, Vcl.ComCtrls, PCTRefreshButton, Vcl.ToolWin,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxCurrencyEdit, cxTextEdit, Data.Win.ADODB;

type
  TfrmContractAmendmentsSummary = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    btnAddTask: TButton;
    tvSummary: TcxGridDBTableView;
    lvSummary: TcxGridLevel;
    grdSummary: TcxGrid;
    qrySummary: TADODataSet;
    dsSummary: TDataSource;
    tvSummaryID: TcxGridDBColumn;
    tvSummaryProjectName: TcxGridDBColumn;
    tvSummaryBuilderName: TcxGridDBColumn;
    tvSummaryCACount: TcxGridDBColumn;
    ToolButton2: TToolButton;
    btnAddAmendment: TToolButton;
    tvSummaryStatus: TcxGridDBColumn;
    tvSummaryProjectType: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvSummaryEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvSummaryCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmContractAmendmentsSummary: TfrmContractAmendmentsSummary;

implementation

{$R *.dfm}

uses udmProdSchedule;

procedure TfrmContractAmendmentsSummary.FormShow(Sender: TObject);
begin
  qrySummary.Close;
  qrySummary.Open;
end;

procedure TfrmContractAmendmentsSummary.tvSummaryCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmContractAmendmentsSummary.tvSummaryEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
