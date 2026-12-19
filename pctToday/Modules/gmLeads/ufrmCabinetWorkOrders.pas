unit ufrmCabinetWorkOrders;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, dxUIAClasses, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, PCTResetGrid, Vcl.ComCtrls, PCTRefreshButton, Vcl.ToolWin,
  Vcl.ExtCtrls, Data.Win.ADODB, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPScxCommon, PCTPageSetup, PCTPrintPreview, PCTPrint,
  cxCurrencyEdit, cxTextEdit, cxCalendar, cxTimeEdit, dxPScxDBEditorLnks,
  dxPSTextLnk, PCTExpandAll, PCTCollapseAll;

type
  TfrmCabinetWorkOrders = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    Separator1: TToolButton;
    Separator2: TToolButton;
    ToolButton2: TToolButton;
    tvWorkOrders: TcxGridDBTableView;
    lvWorkOrders: TcxGridLevel;
    grdWorkOrders: TcxGrid;
    qryWorkOrders: TADODataSet;
    dsWorkOrders: TDataSource;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    btnPrint: TPCTPrint;
    btnPrintPreview: TPCTPrintPreview;
    btnPrintPageSetup: TPCTPageSetup;
    tvWorkOrdersID: TcxGridDBColumn;
    tvWorkOrdersStage: TcxGridDBColumn;
    tvWorkOrderswoJobID: TcxGridDBColumn;
    tvWorkOrderswonum: TcxGridDBColumn;
    tvWorkOrderswoclass: TcxGridDBColumn;
    tvWorkOrdersWorkOrderCategory: TcxGridDBColumn;
    tvWorkOrdersBillable: TcxGridDBColumn;
    tvWorkOrdersInitialRequestDate: TcxGridDBColumn;
    tvWorkOrdersRequestLogistics: TcxGridDBColumn;
    tvWorkOrdersRequestPaperWorkComplete: TcxGridDBColumn;
    tvWorkOrdersTargetShopComplete: TcxGridDBColumn;
    tvWorkOrdersShopCompleteDate: TcxGridDBColumn;
    tvWorkOrdersComments: TcxGridDBColumn;
    tvWorkOrdersCSTechnician: TcxGridDBColumn;
    tvWorkOrdersAppointmentDate: TcxGridDBColumn;
    tvWorkOrdersAppointmentTime: TcxGridDBColumn;
    tvWorkOrdersWOCompleteDate: TcxGridDBColumn;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    procedure tvWorkOrdersCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvWorkOrdersEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
  private
    FJobID: integer;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
  end;

var
  frmCabinetWorkOrders: TfrmCabinetWorkOrders;

implementation

{$R *.dfm}

uses udmProductLines, uGridOperations;

procedure TfrmCabinetWorkOrders.FormShow(Sender: TObject);
begin
  qryWorkOrders.Close;
  qryWorkOrders.Parameters.ParamByName('JobID').Value := FJobID;
  qryWorkOrders.Open;
  SaveGridToRegistry(tvWorkOrders);

  btnExpandAll.Click;
end;

procedure TfrmCabinetWorkOrders.tvWorkOrdersCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCabinetWorkOrders.tvWorkOrdersEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
