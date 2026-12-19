unit ufrmMTOGetItems;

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
  Vcl.ExtCtrls, dxPScxCommon, dxPSContainerLnk, dxUIAClasses;

type
  TfrmMTOGetItems = class(TForm)
    pnlToolBar: TPanel;
    qryMTOReport: TADODataSet;
    dsMTOReport: TDataSource;
    ToolBar1: TToolBar;
    qryByJobID: TADODataSet;
    dxComponentPrinter1: TdxComponentPrinter;
    cxLookAndFeelController1: TcxLookAndFeelController;
    qryMTOList: TADODataSet;
    pnlPrintThis: TPanel;
    pnlHeader: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    cxDBLabel1: TcxDBLabel;
    cxDBLabel2: TcxDBLabel;
    grdMTO: TcxGrid;
    tvMTO: TcxGridDBTableView;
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
    tvMTOWhatEverThisIs: TcxGridDBColumn;
    tvMTOPercComplete: TcxGridDBColumn;
    tvMTOLocationCode: TcxGridDBColumn;
    tvMTOPutScanDate: TcxGridDBColumn;
    tvMTOPutScanBy: TcxGridDBColumn;
    tvMTOPutScanQty: TcxGridDBColumn;
    tvMTOGetScanDate: TcxGridDBColumn;
    tvMTOGetScanBy: TcxGridDBColumn;
    tvMTOGetScanQty: TcxGridDBColumn;
    tvMTOComments: TcxGridDBColumn;
    lvMTO: TcxGridLevel;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    ToolButton1: TToolButton;
    btnPrint: TToolButton;
    ToolButton2: TToolButton;
    PCTPrintPreview1: TPCTPrintPreview;
    cxLabel1: TcxLabel;
    qryMTOReportJob: TADODataSet;
    tvMTOPONum: TcxGridDBColumn;
    procedure tvMTOEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure tvMTOCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvMTOJobNumPartStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    FJobID: integer;
    procedure SetJobID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write SetJobID;
  end;

const
  ReportPath = 'C:\GetMTOItems\';

var
  frmMTOGetItems: TfrmMTOGetItems;

implementation

{$R *.dfm}

uses udmManufQuantities;

procedure TfrmMTOGetItems.btnPrintClick(Sender: TObject);
var
  sDateTime, sTempPath: String;
begin
  Screen.Cursor := crSQLWait;
  sDateTime := FormatDateTime('mmddyyyy_hhmmss',Now);
  sTempPath := IncludeTrailingPathDelimiter(GetEnvironmentVariable('Temp'));

  qryMTOList.Close;
  qryMTOList.Open;
  while not qryMTOList.eof do
  begin
    qryMTOReport.Filter := 'ID = '+ IntToStr(qryMTOList.FieldByName('ID').AsInteger);
    qryMTOReport.Filtered := True;
    if qryMTOReport.RecordCount > 0 then
    begin
      dxComponentPrinter1.ExportToPDF
       (ReportPath+'GetMTOItems_'+qryMTOReport.FieldByName('JobNumPart').AsString+'_'+sDateTime+'.pdf',False);
    end;
    qryMTOList.Next;
  end;
  qryMTOReport.Filter := '';
  qryMTOReport.Filtered := False;
  qryMTOList.Close;
  Screen.Cursor := crDefault;
end;

procedure TfrmMTOGetItems.FormShow(Sender: TObject);
begin
  if FJobID > 0 then
  begin
    dsMTOReport.DataSet := qryMTOReportJob;
    qryMTOReportJob.Close;
    qryMTOReportJob.Parameters.ParamByName('JobID').Value := FJobID;
    qryMTOReportJob.Open;
  end
  else
  begin
    dsMTOReport.DataSet := qryMTOReport;
    qryMTOReport.Close;
    qryMTOReport.Open;
  end;
end;

procedure TfrmMTOGetItems.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmMTOGetItems.tvMTOCustomDrawColumnHeader(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmMTOGetItems.tvMTOEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmMTOGetItems.tvMTOJobNumPartStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  HighLight: TcxCustomGridTableItem;
begin
  inherited;
  HighLight := (Sender as TcxGridDBTableView).GetColumnByFieldName('FASHighLight');

  if (HighLight <> nil) then
  begin
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'RED') then aStyle := dmManufQuantities.cxStyle1;
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'GREEN') then aStyle := dmManufQuantities.cxStyle2;
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'YELLOW') then aStyle := dmManufQuantities.cxStyle3;
  end;
end;

end.
