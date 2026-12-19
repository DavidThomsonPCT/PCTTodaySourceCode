unit ufrmContractorRepCreditTerms;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxCurrencyEdit, cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPScxPageControlProducer, dxPScxGridLnk, System.StrUtils,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPScxCommon, cxClasses, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, Data.Win.ADODB, cxGridLevel, cxGridCustomView, cxGrid,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, dxPScxDBEditorLnks, dxPSTextLnk,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, dxPScxExtDBEditorLnks;

type
  TfrmContractorRepCreditTerms = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetFrid: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    qryContractorPL: TADODataSet;
    dsContractorPL: TDataSource;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    srProductLines: TcxStyleRepository;
    styDesignService: TcxStyle;
    styCabinets: TcxStyle;
    stySolidSurface: TcxStyle;
    styFloor: TcxStyle;
    styWood: TcxStyle;
    styCarpet: TcxStyle;
    styAppliances: TcxStyle;
    styWindow: TcxStyle;
    pnlDetails: TJvCaptionPanel;
    grd: TcxGrid;
    tv: TcxGridDBTableView;
    tvContractorID: TcxGridDBColumn;
    tvName: TcxGridDBColumn;
    tvProductLine: TcxGridDBColumn;
    tvSalesRep: TcxGridDBColumn;
    tvNotes: TcxGridDBColumn;
    tvBillingTerms: TcxGridDBColumn;
    lv: TcxGridLevel;
    procedure FormShow(Sender: TObject);
    procedure tvProductLineStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
  private
    FContractorID: integer;
    procedure SetContractorID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property ContractorID: integer read FContractorID write SetContractorID;
  end;

var
  frmContractorRepCreditTerms: TfrmContractorRepCreditTerms;

implementation

{$R *.dfm}

uses udmLeads;

procedure TfrmContractorRepCreditTerms.FormShow(Sender: TObject);
begin
  qryContractorPL.Close;
  qryContractorPL.Parameters.ParamByName('ContractorID').Value := FContractorID;
  qryContractorPL.Open;
  pnlDetails.Caption := qryContractorPL.FieldByName('Name').AsString;
end;

procedure TfrmContractorRepCreditTerms.SetContractorID(const Value: integer);
begin
  FContractorID := Value;
end;

procedure TfrmContractorRepCreditTerms.tvProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := (ARecord.Values[Aitem.Index]);
  if (ContainsText(ProductLine, 'Design Service')) then aStyle := styDesignService;
  if (ContainsText(ProductLine, 'Cabinet')) then aStyle := styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then aStyle := stySolidSurface;
  if (ContainsText(ProductLine, 'Flooring')) then aStyle := styFloor;
  if (ContainsText(ProductLine, 'Wood')) then aStyle := styWood;
  if (ContainsText(ProductLine, 'Carpet')) then aStyle := styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then aStyle := styAppliances;
  if (ContainsText(ProductLine, 'Window Covering')) then aStyle := styWindow;
end;

end.
