unit ufrmEdgeBandingGetItems;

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
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, PCTPrint, dxPScxDBEditorLnks,
  dxPSTextLnk, dxPSLbxLnk;

type
  TfrmEdgeBandingGetItems = class(TForm)
    pnlToolBar: TPanel;
    dsEdgeBandingReport: TDataSource;
    ToolBar1: TToolBar;
    dxComponentPrinter1: TdxComponentPrinter;
    cxLookAndFeelController1: TcxLookAndFeelController;
    pnlPrintThis: TPanel;
    pnlHeader: TPanel;
    Label3: TLabel;
    grdEdgeBanding: TcxGrid;
    tvEdgeBanding: TcxGridDBTableView;
    tvEdgeBandingID: TcxGridDBColumn;
    tvEdgeBandingBarCode: TcxGridDBColumn;
    tvEdgeBandingJobNumPart: TcxGridDBColumn;
    tvEdgeBandingCommittedDeliveryDate: TcxGridDBColumn;
    tvEdgeBandingPartNum: TcxGridDBColumn;
    tvEdgeBandingPartDescription: TcxGridDBColumn;
    tvEdgeBandingQty: TcxGridDBColumn;
    tvEdgeBandingUOM: TcxGridDBColumn;
    tvEdgeBandingManuf: TcxGridDBColumn;
    tvEdgeBandingWONum: TcxGridDBColumn;
    tvEdgeBandingRoomCabNo: TcxGridDBColumn;
    tvEdgeBandingQuantityReceiced: TcxGridDBColumn;
    tvEdgeBandingWhatEverThisIs: TcxGridDBColumn;
    tvEdgeBandingPercComplete: TcxGridDBColumn;
    tvEdgeBandingLocationCode: TcxGridDBColumn;
    tvEdgeBandingComments: TcxGridDBColumn;
    lvEdgeBanding: TcxGridLevel;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    PCTPrintPreview1: TPCTPrintPreview;
    cxLabel1: TcxLabel;
    qryEdgeBandingFinal: TFDQuery;
    tvEdgeBandingPONum: TcxGridDBColumn;
    tvEdgeBandingEdgeBandingNum: TcxGridDBColumn;
    tvEdgeBandingReceivedDate: TcxGridDBColumn;
    tvEdgeBandingPart: TcxGridDBColumn;
    tvEdgeBandingFASTotalPercentComplete: TcxGridDBColumn;
    tvEdgeBandingReceivedDateTime: TcxGridDBColumn;
    tvEdgeBandingReceivedQty: TcxGridDBColumn;
    tvEdgeBandingReceivedLocationCode: TcxGridDBColumn;
    tvEdgeBandingGetLocationCode: TcxGridDBColumn;
    tvEdgeBandingGetDateTime: TcxGridDBColumn;
    tvEdgeBandingGetQty: TcxGridDBColumn;
    qryEdgeBandingStorage: TFDQuery;
    btnPrint: TPCTPrint;
    dxComponentPrinter1Link3: TdxCompositionReportLink;
    dxCPHeader: TdxCustomContainerReportLink;
    dxCPGrid: TdxGridReportLink;
    tvEdgeBandingMaterialClass: TcxGridDBColumn;
    tvEdgeBandingSchedule: TcxGridDBColumn;
    lblDate: TcxLabel;
    procedure tvEdgeBandingEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
    procedure tvEdgeBandingCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvEdgeBandingCommitted_Delivery_DateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvEdgeBandingFASTotalPercentCompleteStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

const
  ReportPath = 'C:\GetEdgeBandingItems\';

var
  frmEdgeBandingGetItems: TfrmEdgeBandingGetItems;

implementation

{$R *.dfm}

uses udmEdgeBandingItemsToGet;

procedure TfrmEdgeBandingGetItems.FormShow(Sender: TObject);
begin
  self.Caption := 'EdgeBanding - Milling';
  dxComponentPrinter1Link3.PrinterPage.PageHeader.CenterTitle.Text := 'Milling';
  dsEdgeBandingReport.DataSet := qryEdgeBandingFinal;

//  tvEdgeBanding.DataController.Filter.BeginUpdate;
//  try
//    tvEdgeBanding.DataController.Filter.Root.Clear;
//    tvEdgeBanding.DataController.Filter.Root.AddItem
//          (tvEdgeBandingSchedule, foEqual, '(00) Today','Today');
//  finally
//    tvEdgeBanding.DataController.Filter.Active := True;
//    tvEdgeBanding.DataController.Filter.EndUpdate;
//  end;

  qryEdgeBandingFinal.Close;
  qryEdgeBandingFinal.Open();

  tvEdgeBanding.DataController.Groups.FullExpand;

  lblDate.Caption := DateToStr(Date);
end;

procedure TfrmEdgeBandingGetItems.tvEdgeBandingCommitted_Delivery_DateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  HighLight: TcxCustomGridTableItem;
begin
  inherited;
  HighLight := (Sender as TcxGridDBTableView).GetColumnByFieldName('CDD_HighLight');

  if (HighLight <> nil) then
  begin
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'RED') then aStyle := dmEdgeBandingItemsToGet.styRed;
  end;
end;

procedure TfrmEdgeBandingGetItems.tvEdgeBandingCustomDrawColumnHeader(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmEdgeBandingGetItems.tvEdgeBandingEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmEdgeBandingGetItems.tvEdgeBandingFASTotalPercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  HighLight: TcxCustomGridTableItem;
begin
  inherited;
  HighLight := (Sender as TcxGridDBTableView).GetColumnByFieldName('FAS_HighLight');

  if (HighLight <> nil) then
  begin
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'RED') then aStyle := dmEdgeBandingItemsToGet.styRed;
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'GREEN') then aStyle := dmEdgeBandingItemsToGet.styGreen;
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'YELLOW') then aStyle := dmEdgeBandingItemsToGet.styYellow;
  end;
end;

end.
