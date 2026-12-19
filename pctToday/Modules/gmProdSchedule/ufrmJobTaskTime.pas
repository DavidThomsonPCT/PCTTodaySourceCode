unit ufrmJobTaskTime;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, Data.DB, Data.Win.ADODB, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxMaskEdit, cxDropDownEdit, cxCalendar, cxDBEdit, cxCurrencyEdit,
  cxTextEdit, cxLabel, Vcl.StdCtrls, PCTExpandAll, PCTCollapseAll, PCTPageSetup,
  PCTPrintPreview, PCTPrint, PCTResetGrid, Vcl.ComCtrls, PCTRefreshButton,
  Vcl.ToolWin, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon;

type
  TfrmJobTaskTime = class(TForm)
    JvCaptionPanel2: TJvCaptionPanel;
    qryJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    qryTaskTime: TADODataSet;
    dsTaskTime: TDataSource;
    pnlJobInfo: TJvCaptionPanel;
    lblBidDate: TLabel;
    lblBidAmount: TLabel;
    lblBidLF: TLabel;
    lblSalesDate: TLabel;
    lblSalesAmount: TLabel;
    lblSalesLF: TLabel;
    lblFinalDate: TLabel;
    lblFinalAmount: TLabel;
    lblFinalLF: TLabel;
    lblJobnum: TcxLabel;
    edJobnum: TcxDBTextEdit;
    lblPart: TcxLabel;
    lblSalesRep: TcxLabel;
    edSalesRep: TcxDBTextEdit;
    lblContractor: TcxLabel;
    edContractor: TcxDBTextEdit;
    lblJobName: TcxLabel;
    edJobName: TcxDBTextEdit;
    edBidAmount: TcxDBCurrencyEdit;
    edBidDate: TcxDBDateEdit;
    edSalesDate: TcxDBDateEdit;
    edSalesAmount: TcxDBCurrencyEdit;
    edBidLF: TcxDBTextEdit;
    edFinalizedDate: TcxDBDateEdit;
    edFinalizedAmount: TcxDBCurrencyEdit;
    edSalesLF: TcxDBTextEdit;
    lblJobLocation: TcxLabel;
    edJobLocation: TcxDBTextEdit;
    edFinalizedLF: TcxDBTextEdit;
    edPart: TcxDBTextEdit;
    tvTaskTime: TcxGridDBTableView;
    lvTaskTime: TcxGridLevel;
    grdTaskTime: TcxGrid;
    tvTaskTimeJobID: TcxGridDBColumn;
    tvTaskTimeDepartment: TcxGridDBColumn;
    tvTaskTimeLoggedBy: TcxGridDBColumn;
    tvTaskTimeTrackingType: TcxGridDBColumn;
    tvTaskTimeTask: TcxGridDBColumn;
    tvTaskTimeTimeOnTask: TcxGridDBColumn;
    tvTaskTimeLoggedDate: TcxGridDBColumn;
    tvTaskTimeComments: TcxGridDBColumn;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    ToolButton3: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton4: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    procedure FormShow(Sender: TObject);
  private
    FJobID: integer;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
  end;

var
  frmJobTaskTime: TfrmJobTaskTime;

implementation

{$R *.dfm}

uses udmProdSchedule, uGridOperations;

procedure TfrmJobTaskTime.FormShow(Sender: TObject);
begin
  SaveGridToRegistry(tvTaskTime);

  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
  qryJobInfo.Open;

  qryTaskTime.Close;
  qryTaskTime.Parameters.ParamByName('JobID').Value := FJobID;
  qryTaskTime.Open;

  tvTaskTime.DataController.Groups.FullExpand;
end;

end.
