unit ufrmContractorHistory;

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
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts;

type
  TfrmContractorHistory = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    btnRefreshGrid: TToolButton;
    btnResetFilters: TToolButton;
    ToolButton4: TToolButton;
    btnPrintGrid: TToolButton;
    btnPrintPreview: TToolButton;
    btnPageSetup: TToolButton;
    ToolButton9: TToolButton;
    btnCollapseGrid: TToolButton;
    btnExpandGrid: TToolButton;
    grdContractorHistory: TcxGrid;
    grdContractorHistoryDBTableViewContractorHistory: TcxGridDBTableView;
    grdContractorHistoryDBTableViewContractorHistoryJobNum: TcxGridDBColumn;
    grdContractorHistoryDBTableViewContractorHistoryPart: TcxGridDBColumn;
    grdContractorHistoryDBTableViewContractorHistorySales_Class: TcxGridDBColumn;
    grdContractorHistoryDBTableViewContractorHistoryBidtype: TcxGridDBColumn;
    grdContractorHistoryDBTableViewContractorHistoryContractor: TcxGridDBColumn;
    grdContractorHistoryDBTableViewContractorHistoryJob_Name: TcxGridDBColumn;
    grdContractorHistoryDBTableViewContractorHistoryBuyer: TcxGridDBColumn;
    grdContractorHistoryDBTableViewContractorHistoryOwner: TcxGridDBColumn;
    grdContractorHistoryDBTableViewContractorHistoryJob_Location: TcxGridDBColumn;
    grdContractorHistoryDBTableViewContractorHistorySoldBy: TcxGridDBColumn;
    grdContractorHistoryDBTableViewContractorHistoryApproved_Sales: TcxGridDBColumn;
    grdContractorHistoryDBTableViewContractorHistorySales_Amount: TcxGridDBColumn;
    grdContractorHistoryDBTableViewContractorHistoryFinalized_Sales: TcxGridDBColumn;
    grdContractorHistoryDBTableViewContractorHistoryFinalized_Sales_Amount: TcxGridDBColumn;
    grdContractorHistoryDBTableViewContractorHistoryLF_Final: TcxGridDBColumn;
    grdContractorHistoryDBTableViewContractorHistoryID: TcxGridDBColumn;
    grdContractorHistoryDBTableViewContractorHistorySales_Process: TcxGridDBColumn;
    grdContractorHistoryDBTableViewContractorHistoryEvent_Date: TcxGridDBColumn;
    grdContractorHistoryDBTableViewContractorHistoryLoggedInBy: TcxGridDBColumn;
    grdContractorHistoryLevel1: TcxGridLevel;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    grdContractorHistoryDBTableViewContractorHistoryGreenFolderLink: TcxGridDBColumn;
    ToolButton1: TToolButton;
    procedure FormCreate(Sender: TObject);
    procedure btnRefreshGridClick(Sender: TObject);
    procedure btnResetFiltersClick(Sender: TObject);
    procedure btnCollapseGridClick(Sender: TObject);
    procedure btnExpandGridClick(Sender: TObject);
    procedure btnPrintGridClick(Sender: TObject);
    procedure btnPrintPreviewClick(Sender: TObject);
    procedure btnPageSetupClick(Sender: TObject);
    procedure grdContractorHistoryDBTableViewContractorHistoryJobNumCustomDrawHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure grdContractorHistoryDBTableViewContractorHistoryEditing(
      Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
      var AAllow: Boolean);
    procedure grdContractorHistoryDBTableViewContractorHistoryGreenFolderLinkGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmContractorHistory: TfrmContractorHistory;

implementation

{$R *.dfm}

uses
  uGridOperations, udmWorkorder;

procedure TfrmContractorHistory.FormCreate(Sender: TObject);
begin
  FormRev:= '1.1b';
  inherited;
  SaveGridToRegistry(grdContractorHistoryDBTableViewContractorHistory);
  if not dmWorkOrder.tblSvcDefaults.Active then
    dmWorkOrder.tblSvcDefaults.Open;
end;

procedure TfrmContractorHistory.FormShow(Sender: TObject);
begin
  inherited;
  btnCollapseGrid.Click;
end;

procedure TfrmContractorHistory.btnRefreshGridClick(Sender: TObject);
begin
  inherited;
  with dmWorkOrder.tblDataEntryView do begin
    Close;
    Open;
  end;    // with
  btnCollapseGrid.Click;
end;

procedure TfrmContractorHistory.btnResetFiltersClick(Sender: TObject);
begin
  inherited;
  LoadGridFromRegistry(TcxCustomGridTableView(grdContractorHistoryLevel1.GridView));
  btnRefreshGrid.Click;
end;

procedure TfrmContractorHistory.btnCollapseGridClick(Sender: TObject);
begin
  inherited;
  TcxCustomGridTableView(grdContractorHistoryLevel1.GridView).ViewData.Collapse(true);
end;

procedure TfrmContractorHistory.btnExpandGridClick(Sender: TObject);
begin
  inherited;
  TcxCustomGridTableView(grdContractorHistoryLevel1.GridView).ViewData.Expand(True);
end;

procedure TfrmContractorHistory.btnPrintGridClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.Print(True, nil, nil);
end;

procedure TfrmContractorHistory.btnPrintPreviewClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.Preview(True, nil);
end;

procedure TfrmContractorHistory.btnPageSetupClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.PageSetup(nil);
end;

procedure TfrmContractorHistory.grdContractorHistoryDBTableViewContractorHistoryEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if (AItem.index = grdContractorHistoryDBTableViewContractorHistoryGreenFolderLink.Index)then
    AAllow := True;
end;

procedure TfrmContractorHistory.grdContractorHistoryDBTableViewContractorHistoryGreenFolderLinkGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  AText := ExtractFilename(AText);
end;

procedure TfrmContractorHistory.grdContractorHistoryDBTableViewContractorHistoryJobNumCustomDrawHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
