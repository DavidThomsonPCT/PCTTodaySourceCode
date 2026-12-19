unit ufrmPOFlooringSplit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, Data.Win.ADODB,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.AppEvnts, cxCurrencyEdit,
  cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, cxDropDownEdit,
  cxImageComboBox, cxMemo, cxHyperLinkEdit;

type
  TfrmPOFlooringSplit = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    tvPOFlooringSplit: TcxGridDBTableView;
    lvPOFlooringSplit: TcxGridLevel;
    grdPOFlooringSplit: TcxGrid;
    datPO: TADODataSet;
    dsPO: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    ToolButton3: TToolButton;
    tvPOFlooringSplitPO_Num: TcxGridDBColumn;
    tvPOFlooringSplitJob_Name: TcxGridDBColumn;
    tvPOFlooringSplitJob_Location: TcxGridDBColumn;
    tvPOFlooringSplitSales_Initial: TcxGridDBColumn;
    tvPOFlooringSplitContractor: TcxGridDBColumn;
    tvPOFlooringSplitDate_Issued: TcxGridDBColumn;
    tvPOFlooringSplitIssued_By: TcxGridDBColumn;
    tvPOFlooringSplitPOType: TcxGridDBColumn;
    tvPOFlooringSplitProductLine: TcxGridDBColumn;
    tvPOFlooringSplitVendor: TcxGridDBColumn;
    tvPOFlooringSplitStage: TcxGridDBColumn;
    tvPOFlooringSplitInstallPO: TcxGridDBColumn;
    tvPOFlooringSplitAmount: TcxGridDBColumn;
    tvPOFlooringSplitHasFloorLines: TcxGridDBColumn;
    srProductLines: TcxStyleRepository;
    styDesignService: TcxStyle;
    styCabinets: TcxStyle;
    stySolidSurface: TcxStyle;
    styFloor: TcxStyle;
    styAppliances: TcxStyle;
    styWindow: TcxStyle;
    styAccountManager: TcxStyle;
    styAdmin: TcxStyle;
    styWood: TcxStyle;
    styCarpet: TcxStyle;
    styTile: TcxStyle;
    tvPOFlooringSplitPOComments: TcxGridDBColumn;
    tvPOFlooringSplitFloorDescription: TcxGridDBColumn;
    tvPOFlooringSplitFLSalesRep: TcxGridDBColumn;
    tvPOFlooringSplitCostAccrualDate: TcxGridDBColumn;
    tvPOFlooringSplitJobFolderLink: TcxGridDBColumn;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    tvPOFlooringSplitJobNumPart: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvPOFlooringSplitEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPOFlooringSplitCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvPOFlooringSplitProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPOFlooringSplit: TfrmPOFlooringSplit;

implementation

uses uGasBinder, udmPOFlooringSplit, ufrmPOFlooringSplitDEF, uGridOperations;

{$R *.dfm}

procedure TfrmPOFlooringSplit.FormCreate(Sender: TObject);
begin
  FormRev := '0.0c';
  inherited;
end;

procedure TfrmPOFlooringSplit.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(tvPOFlooringSplit);
  datPO.Close;
  datPO.Open;
end;

procedure TfrmPOFlooringSplit.tvPOFlooringSplitCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmPOFlooringSplit.tvPOFlooringSplitEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if (AItem = tvPOFlooringSplitProductLine) or
      (AItem = tvPOFlooringSplitJobFolderLink) then AAllow := True
end;

procedure TfrmPOFlooringSplit.tvPOFlooringSplitProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := VarToStr((ARecord.Values[Aitem.Index]));
  if (ContainsText(ProductLine, 'Cabinet')) then aStyle := styCabinets;
  if (ContainsText(ProductLine, 'Appliance')) then aStyle := styAppliances;
  if (ContainsText(ProductLine, 'Solid Surface')) then aStyle := stySolidSurface;
  if (ContainsText(ProductLine, 'Floor')) then aStyle := styFloor;
  if (ContainsText(ProductLine, 'Tile')) then aStyle := styTile;
  if (ContainsText(ProductLine, 'Wood')) then aStyle := styWood;
  if (ContainsText(ProductLine, 'Carpet')) then aStyle := styCarpet;
  if (ContainsText(ProductLine, 'Design')) then aStyle := styDesignService;
  if (ContainsText(ProductLine, 'Window')) then aStyle := styWindow;
end;

end.




