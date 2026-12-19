unit ufrmVendorSpending;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxTextEdit, cxCurrencyEdit, cxCalendar, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPScxCommon, cxClasses, cxGridCustomPopupMenu, cxGridPopupMenu,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, Data.Win.ADODB,
  cxGridLevel, cxGridCustomView, cxGrid, PCTPageSetup, PCTPrintPreview,
  PCTPrint, PCTExpandAll, PCTCollapseAll, PCTResetGrid, PCTRefreshButton,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, dxBarBuiltInMenu, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxDBEditorLnks, dxPSTextLnk;

type
  TfrmVendorSpending = class(TForm)
    pnlTop: TPanel;
    pnlGrid: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefresh: TPCTRefreshButton;
    btnReset: TPCTResetGrid;
    ToolButton3: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnPrint: TPCTPrint;
    btnPrintPreview: TPCTPrintPreview;
    btnPrintSetup: TPCTPageSetup;
    ToolButton5: TToolButton;
    tvPOAmount: TcxGridDBTableView;
    lvPOAmount: TcxGridLevel;
    grdPOAmount: TcxGrid;
    qryPOAmount: TADODataSet;
    dsPOAmount: TDataSource;
    tvPOAmountVendorID: TcxGridDBColumn;
    tvPOAmountCompanyName: TcxGridDBColumn;
    tvPOAmountProductLine: TcxGridDBColumn;
    tvPOAmountProductInstall: TcxGridDBColumn;
    tvPOAmountPOAmount: TcxGridDBColumn;
    tvPOAmountApprovedDate: TcxGridDBColumn;
    tvPOAmountDate_Issued: TcxGridDBColumn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmVendorSpending: TfrmVendorSpending;

implementation

{$R *.dfm}

uses udmVendor, uGridOperations;

procedure TfrmVendorSpending.FormShow(Sender: TObject);
begin
  qryPOAmount.Close;
  qryPOAmount.Open;
  SaveGridToRegistry(tvPOAmount);
end;

end.
