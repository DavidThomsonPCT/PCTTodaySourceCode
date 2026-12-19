unit ufrmDuplicateBids;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, Data.Win.ADODB, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  Vcl.ExtCtrls, PCTExpandAll, PCTCollapseAll, PCTPageSetup, PCTPrintPreview,
  PCTPrint, PCTResetGrid, PCTRefreshButton, Vcl.ComCtrls, Vcl.ToolWin, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, cxCurrencyEdit, cxTextEdit,
  cxCalendar, dxPSCore, dxPScxCommon, dxPScxDBEditorLnks, dxPSTextLnk;

type
  TfrmDuplicateBids = class(TForm)
    pnlToolBar: TPanel;
    tvBids: TcxGridDBTableView;
    lvBids: TcxGridLevel;
    grdBids: TcxGrid;
    qryBids: TADODataSet;
    dsBids: TDataSource;
    ToolBar2: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetFilters: TPCTResetGrid;
    btnPrint: TPCTPrint;
    Separator1: TToolButton;
    btnPrintPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    ToolButton3: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton4: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    tvBidsJobID: TcxGridDBColumn;
    tvBidsJobNum: TcxGridDBColumn;
    tvBidsPart: TcxGridDBColumn;
    tvBidsJob_Name: TcxGridDBColumn;
    tvBidsJob_Location: TcxGridDBColumn;
    tvBidsStreet_Num: TcxGridDBColumn;
    tvBidsStreet_Name: TcxGridDBColumn;
    tvBidsLoggedIn: TcxGridDBColumn;
    tvBidsbidtype: TcxGridDBColumn;
    tvBidsbidamount: TcxGridDBColumn;
    tvBidsContractor: TcxGridDBColumn;
    tvBidsOwner: TcxGridDBColumn;
    tvBidsPermitID: TcxGridDBColumn;
    tvBidsSales_Initial: TcxGridDBColumn;
    dxComponentPrinter1Link1: TdxGridReportLink;
    procedure FormShow(Sender: TObject);
    procedure tvBidsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvBidsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
  private
    FJobID: integer;
    procedure SetJobID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write SetJobID;
  end;

var
  frmDuplicateBids: TfrmDuplicateBids;

implementation

{$R *.dfm}

uses udmJobLeads;

procedure TfrmDuplicateBids.FormShow(Sender: TObject);
begin
  qryBids.Close;
  qryBids.Parameters.ParamByName('JobID').Value := FJobID;
  qryBids.Open;
end;

procedure TfrmDuplicateBids.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmDuplicateBids.tvBidsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmDuplicateBids.tvBidsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
