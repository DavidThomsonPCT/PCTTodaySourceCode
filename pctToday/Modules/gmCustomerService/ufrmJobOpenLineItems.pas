unit ufrmJobOpenLineItems;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, Menus, JvMenus, JvComponentBase, JvSystemPopup,
  ComCtrls, JvExControls, JvGradient, dxPSCore, dxPScxCommon,
  cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxControls, cxGridCustomView, cxGrid,
  ToolWin, ufrmWorkOrder, cxGraphics, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit,
  cxDropDownEdit, cxCalendar, cxCurrencyEdit, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, cxHyperLinkEdit, dxSkinsCore,
  dxSkinscxPCPainter, ExtCtrls, cxLookAndFeels, cxLookAndFeelPainters,
  cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxScrollbarAnnotations,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, Data.Win.ADODB, PCTExpandAll, PCTCollapseAll, PCTPageSetup,
  PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton;

type
  TfrmJobOpenLineItems = class(TForm)
    dxComponentPrinter1: TdxComponentPrinter;
    qryOpenItems: TADODataSet;
    dsOpenItems: TDataSource;
    pnlItems: TJvCaptionPanel;
    grdOpenItems: TcxGrid;
    tvOpenItems: TcxGridDBTableView;
    tvOpenItemswonum: TcxGridDBColumn;
    tvOpenItemsBarCode: TcxGridDBColumn;
    tvOpenItemswoJobID: TcxGridDBColumn;
    tvOpenItemsJobNum: TcxGridDBColumn;
    tvOpenItemsPart: TcxGridDBColumn;
    tvOpenItemsParts: TcxGridDBColumn;
    tvOpenItemsQuantity: TcxGridDBColumn;
    tvOpenItemsLocationCode: TcxGridDBColumn;
    tvOpenItemsCompletedDate: TcxGridDBColumn;
    tvOpenItemsCompletedQty: TcxGridDBColumn;
    tvOpenItemsShippedQty: TcxGridDBColumn;
    lvOpenItems: TcxGridLevel;
    dxComponentPrinter1Link1: TdxGridReportLink;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefreshGrid: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    qryWONum: TADODataSet;
    procedure tvOpenItemsJobNumCustomDrawHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure tvOpenItemsEditing(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
      var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
  private
    FJobNum: integer;
    FWONum: integer;
    { Private declarations }
    procedure GetJobOpenItems(const aJobNum: integer);
    procedure SetJobNum(const Value: integer);
    procedure SetWONum(const Value: integer);
  public
    { Public declarations }
    property JobNum: integer read FJobNum write SetJobNum;
    property WONum: integer read FWONum write SetWONum;
  end;

var
  frmJobOpenLineItems: TfrmJobOpenLineItems;

implementation

{$R *.dfm}

uses
  uGridOperations, udmWorkorder;

procedure TfrmJobOpenLineItems.FormShow(Sender: TObject);
begin
  inherited;
  if FWONum <> 0 then
  begin
    qryWONum.Close;
    qryWONum.Parameters.ParamByName('WONum').Value := FWONum;
    qryWONum.Open;
    if qryWONum.RecordCount = 1 then
      FJobNum := qryWONum.FieldByName('JobNum').AsInteger
    else
      FJobNum := 0;
    qryWONum.Close;
  end;

  GetJobOpenItems(FJobNum);
  SaveGridToRegistry(tvOpenItems);
end;

procedure TfrmJobOpenLineItems.GetJobOpenItems(const aJobNum: integer);
begin
  qryOpenItems.Close;
  qryOpenItems.Parameters.ParamByName('JobNum').Value := FJobNum;
  qryOpenItems.Open;
end;

procedure TfrmJobOpenLineItems.SetJobNum(const Value: integer);
begin
  FJobNum := Value;
end;

procedure TfrmJobOpenLineItems.SetWONum(const Value: integer);
begin
  FWONum := Value;
end;

procedure TfrmJobOpenLineItems.tvOpenItemsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmJobOpenLineItems.tvOpenItemsJobNumCustomDrawHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
