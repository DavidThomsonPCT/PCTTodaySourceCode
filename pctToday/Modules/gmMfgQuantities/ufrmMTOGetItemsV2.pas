unit ufrmMTOGetItemsV2;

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
  TfrmMTOGetItemsV2 = class(TForm)
    pnlToolBar: TPanel;
    dsMTOReportJob: TDataSource;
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
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    PCTPrintPreview1: TPCTPrintPreview;
    cxLabel1: TcxLabel;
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
    qryByJobID: TADODataSet;
    ADODataSet2: TADODataSet;
    qryMTOReportJob: TADODataSet;
    qryCalendar: TADODataSet;
    qryMTOList: TADODataSet;
    PCTPrint1: TPCTPrint;
    tvMTOMaterialClass: TcxGridDBColumn;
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
    FJobID: integer;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
  end;

var
  frmMTOGetItemsV2: TfrmMTOGetItemsV2;

implementation

{$R *.dfm}

uses udmMfgQuantities;

procedure TfrmMTOGetItemsV2.FormShow(Sender: TObject);
begin
  qryCalendar.Close;
  qryCalendar.Open;

  qryMTOReportJob.Close;
  qryMTOReportJob.Parameters.ParamByName('JobID').Value := FJobID;
  qryMTOReportJob.Open;
end;

procedure TfrmMTOGetItemsV2.tvMTOCommitted_Delivery_DateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  sOne, sTwo, sThree, sFour, sFive, sSix : String;
  sGray, sRed, sOrange, sYellow, sBlue : String;
begin
  inherited;

  qryCalendar.First;
  sOne   := DateToStr(qryCalendar.FieldValues['CalendarDays']);
  Next;
  sTwo   := DateToStr(qryCalendar.FieldValues['CalendarDays']);
  Next;
  sThree := DateToStr(qryCalendar.FieldValues['CalendarDays']);
  Next;
  sFour  := DateToStr(qryCalendar.FieldValues['CalendarDays']);
  Next;
  sFive  := DateToStr(qryCalendar.FieldValues['CalendarDays']);
  Next;
  sSix    := DateToStr(qryCalendar.FieldValues['CalendarDays']);

  sGray   := sOne;
  sRed    := sTwo;
  sOrange := sThree;
  sYellow := sFour;
  sBlue   := sFive;

  if (ARecord.Values[tvMTOCommittedDeliveryDate.Index] <= sRed) then AStyle := dmMfgQuantities.cxStyle1; //red
end;

procedure TfrmMTOGetItemsV2.tvMTOCustomDrawColumnHeader(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmMTOGetItemsV2.tvMTOEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmMTOGetItemsV2.tvMTOFASTotalPercentCompleteStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  HighLight: TcxCustomGridTableItem;
begin
  inherited;
  HighLight := (Sender as TcxGridDBTableView).GetColumnByFieldName('FAS_HighLight');

  if (HighLight <> nil) then
  begin
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'RED') then aStyle := dmMfgQuantities.cxStyle1;
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'GREEN') then aStyle := dmMfgQuantities.cxStyle2;
    if (UpperCase(VarToStr(ARecord.Values[HighLight.Index])) = 'YELLOW') then aStyle := dmMfgQuantities.cxStyle3;
  end;
end;

end.
