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
  Vcl.ExtCtrls, dxPScxCommon, dxPSContainerLnk, dxUIAClasses, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, PCTPrint;

type
  TfrmMTOGetItems = class(TForm)
    pnlToolBar: TPanel;
    dsMTOReport: TDataSource;
    ToolBar1: TToolBar;
    dxComponentPrinter1: TdxComponentPrinter;
    cxLookAndFeelController1: TcxLookAndFeelController;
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
    tvMTOCommittedDeliveryDate: TcxGridDBColumn;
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
    tvMTOComments: TcxGridDBColumn;
    lvMTO: TcxGridLevel;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    PCTPrintPreview1: TPCTPrintPreview;
    cxLabel1: TcxLabel;
    qryMTOFinal: TFDQuery;
    tvMTOPONum: TcxGridDBColumn;
    tvMTOFASHighlight: TcxGridDBColumn;
    tvMTOMTONum: TcxGridDBColumn;
    tvMTOReceivedDate: TcxGridDBColumn;
    tvMTOPart: TcxGridDBColumn;
    tvMTOFASTotalPercentComplete: TcxGridDBColumn;
    tvMTOReceivedDateTime: TcxGridDBColumn;
    tvMTOReceivedQty: TcxGridDBColumn;
    tvMTOReceivedLocationCode: TcxGridDBColumn;
    tvMTOGetLocationCode: TcxGridDBColumn;
    tvMTOGetDateTime: TcxGridDBColumn;
    tvMTOGetQty: TcxGridDBColumn;
    qryMTOStorage: TFDQuery;
    btnPrint: TPCTPrint;
    dxComponentPrinter1Link3: TdxCompositionReportLink;
    dxCPHeader: TdxCustomContainerReportLink;
    dxCPGrid: TdxGridReportLink;
    tvMTOMaterialClass: TcxGridDBColumn;
    tvMTOOnHandQty: TcxGridDBColumn;
    procedure tvMTOEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
    procedure tvMTOCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvMTOCommitted_Delivery_DateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvMTOFASTotalPercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    FFinal: boolean;
    FStorage: boolean;
    { Private declarations }
  public
    { Public declarations }
    property Final: boolean read FFinal write FFinal;
    property Storage: boolean read FStorage write FStorage;

  end;

const
  ReportPath = 'C:\GetMTOItems\';

var
  frmMTOGetItems: TfrmMTOGetItems;

implementation

{$R *.dfm}

uses udmMTOItemsToGet;

procedure TfrmMTOGetItems.FormShow(Sender: TObject);
begin
  if FFinal then
  begin
    self.Caption := 'MTO - Final Assemably';
//    dxComponentPrinter1.CurrentLink.ReportTitle.Text := 'Final Assembly';
    dxComponentPrinter1Link3.PrinterPage.PageHeader.CenterTitle.Text := 'Final Assembly';
    dsMTOReport.DataSet := qryMTOFinal;
    qryMTOFinal.Close;
    qryMTOFinal.Open();
  end
  else
  begin
    self.Caption := 'MTO - Storage';
//    dxComponentPrinter1.CurrentLink.ReportTitle.Text := 'Storage';
    dxComponentPrinter1Link3.PrinterPage.PageHeader.CenterTitle.Text := 'Storage';
    dsMTOReport.DataSet := qryMTOStorage;
    qryMTOStorage.Close;
    qryMTOStorage.Open();
  end;
end;

procedure TfrmMTOGetItems.tvMTOCommitted_Delivery_DateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  HighLight: TcxCustomGridTableItem;
begin
  inherited;
  HighLight := (Sender as TcxGridDBTableView).GetColumnByFieldName('CDD_HighLight');

  if (HighLight <> nil) then
  begin
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'RED') then aStyle := dmMTOItemsToGet.styRed;
  end;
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

procedure TfrmMTOGetItems.tvMTOFASTotalPercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  HighLight: TcxCustomGridTableItem;
begin
  inherited;
  HighLight := (Sender as TcxGridDBTableView).GetColumnByFieldName('FAS_HighLight');

  if (HighLight <> nil) then
  begin
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'RED') then aStyle := dmMTOItemsToGet.styRed;
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'GREEN') then aStyle := dmMTOItemsToGet.styGreen;
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'YELLOW') then aStyle := dmMTOItemsToGet.styYellow;
  end;
end;

end.
