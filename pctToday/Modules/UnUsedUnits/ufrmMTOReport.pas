unit ufrmMTOReport;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxCurrencyEdit, cxTextEdit, cxCalendar, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, cxContainer, cxLabel,
  cxDBLabel, Vcl.StdCtrls, Vcl.ComCtrls, PCTPrintPreview, Vcl.ToolWin,
  cxClasses, dxPSCore, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxGridCustomView, cxGrid, Data.Win.ADODB,
  Vcl.ExtCtrls, dxPScxCommon, dxPSContainerLnk;

type
  TForm1 = class(TForm)
    pnlToolBar: TPanel;
    qryMTOReport: TADODataSet;
    dsMTOReport: TDataSource;
    tvMTO: TcxGridDBTableView;
    lvMTO: TcxGridLevel;
    grdMTO: TcxGrid;
    tvMTOID: TcxGridDBColumn;
    tvMTOBarCode: TcxGridDBColumn;
    tvMTOJobNumPart: TcxGridDBColumn;
    tvMTOCommitted_Delivery_Date: TcxGridDBColumn;
    tvMTOPartNum: TcxGridDBColumn;
    tvMTOPartDescription: TcxGridDBColumn;
    tvMTOQty: TcxGridDBColumn;
    tvMTOUOM: TcxGridDBColumn;
    tvMTOManuf: TcxGridDBColumn;
    tvMTOWONum: TcxGridDBColumn;
    tvMTORoomCabNo: TcxGridDBColumn;
    tvMTOQuantityReceiced: TcxGridDBColumn;
    tvMTOPercComplete: TcxGridDBColumn;
    tvMTOLocationCode: TcxGridDBColumn;
    tvMTOPutScanDate: TcxGridDBColumn;
    tvMTOPutScanBy: TcxGridDBColumn;
    tvMTOPutScanQty: TcxGridDBColumn;
    tvMTOGetScanDate: TcxGridDBColumn;
    tvMTOGetScanBy: TcxGridDBColumn;
    tvMTOGetScanQty: TcxGridDBColumn;
    tvMTOComments: TcxGridDBColumn;
    ToolBar1: TToolBar;
    PCTPrintPreview1: TPCTPrintPreview;
    pnlHeader: TPanel;
    Label1: TLabel;
    cxDBLabel1: TcxDBLabel;
    Label2: TLabel;
    cxDBLabel2: TcxDBLabel;
    Label3: TLabel;
    Panel3: TPanel;
    tvMTOWhatEverThisIs: TcxGridDBColumn;
    qryByJobID: TADODataSet;
    Button1: TButton;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    dxComponentPrinter1Link2: TdxGridReportLink;
    dxComponentPrinter1Link3: TdxCompositionReportLink;
    cxLookAndFeelController1: TcxLookAndFeelController;
    qryMTOList: TADODataSet;
    procedure tvMTOEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

const
  ReportPath = 'C:\GetMTOItems\';

var
  Form1: TForm1;

implementation

{$R *.dfm}

uses udmManufQuantities;

procedure TForm1.Button1Click(Sender: TObject);
var
  sDateTime, sTempPath: String;
begin
  sDateTime := FormatDateTime('mmddyyyy_hhmmss',Now);
  sTempPath := IncludeTrailingPathDelimiter(GetEnvironmentVariable('Temp'));

  qryMTOList.Close;
  qryMTOList.Open;
  while not qryMTOList.eof do
  begin
    qryMTOReport.Filter := 'ID = '+ IntToStr(qryMTOList.FieldByName('ID').AsInteger);
    qryMTOReport.Filtered := True;
    dxComponentPrinter1.ExportToPDF
      (ReportPath+'GetMTOItems_'+qryMTOReport.FieldByName('JobNumPart').AsString+'_'+sDateTime+'.pdf',False);

    qryMTOList.Next;
  end;
  qryMTOReport.Filter := '';
  qryMTOReport.Filtered := False;
  qryMTOList.Close;
end;

procedure TForm1.tvMTOEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
