unit ufrmSRChangelog;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, PCTExpandAll, PCTCollapseAll,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, Data.Win.ADODB, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPScxCommon, cxGridExportLink, cxCurrencyEdit, cxTextEdit,
  cxCalendar, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmSRChangelog = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefresh: TPCTRefreshButton;
    btnReset: TPCTResetGrid;
    ToolButton4: TToolButton;
    btnPrint: TPCTPrint;
    btnPrintPreview: TPCTPrintPreview;
    btnSetupPage: TPCTPageSetup;
    ToolButton5: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExportToExcel: TToolButton;
    tvChangeLog: TcxGridDBTableView;
    lvChangeLog: TcxGridLevel;
    grdChangeLog: TcxGrid;
    dsChangelog: TDataSource;
    dxComponentPrinter1: TdxComponentPrinter;
    SaveDialog1: TSaveDialog;
    dxComponentPrinter1Link1: TdxGridReportLink;
    tvChangeLogID: TcxGridDBColumn;
    tvChangeLogContractorID: TcxGridDBColumn;
    tvChangeLogProductLine: TcxGridDBColumn;
    tvChangeLogSalesRep: TcxGridDBColumn;
    tvChangeLogLoggedBy: TcxGridDBColumn;
    tvChangeLogLoggedDate: TcxGridDBColumn;
    tvChangeLogReason: TcxGridDBColumn;
    qryChangelog: TFDQuery;
    procedure btnExportToExcelClick(Sender: TObject);
    procedure tvChangeLogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvChangeLogCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure FormShow(Sender: TObject);
  private
    FContractorID: integer;
    procedure SetContractorID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property ContractorID: integer read FContractorID write SetContractorID;
  end;

var
  frmSRChangelog: TfrmSRChangelog;

implementation

{$R *.dfm}

uses udmCustomerFollowups;

procedure TfrmSRChangelog.btnExportToExcelClick(Sender: TObject);
begin
  SaveDialog1.Filter := 'Excel Files (*.xls)|*.XLS';
  if SaveDialog1.Execute() then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdChangeLog, False, True, True, 'xls');
  end;
end;

procedure TfrmSRChangelog.FormShow(Sender: TObject);
begin
  qryChangelog.Close;
  qryChangelog.ParamByName('ContractorID').AsInteger := FContractorID;
  qryChangelog.Open;
end;

procedure TfrmSRChangelog.SetContractorID(const Value: integer);
begin
  FContractorID := Value;
end;

procedure TfrmSRChangelog.tvChangeLogCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmSRChangelog.tvChangeLogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
