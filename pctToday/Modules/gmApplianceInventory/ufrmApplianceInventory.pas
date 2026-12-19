unit ufrmApplianceInventory;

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
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridExportLink, dxBarBuiltInMenu,
  cxGridCustomPopupMenu, cxGridPopupMenu, dxUIAClasses;

type
  TfrmApplianceInventory = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    tvApplianceInventory: TcxGridDBTableView;
    lvApplianceInventory: TcxGridLevel;
    grdApplianceInventory: TcxGrid;
    dsItems: TDataSource;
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
    qryItems: TFDQuery;
    tvApplianceInventoryID: TcxGridDBColumn;
    tvApplianceInventoryPO_Num: TcxGridDBColumn;
    tvApplianceInventoryVendorID: TcxGridDBColumn;
    tvApplianceInventoryModelNumber: TcxGridDBColumn;
    tvApplianceInventoryPOPrice: TcxGridDBColumn;
    tvApplianceInventoryOrderQuantity: TcxGridDBColumn;
    tvApplianceInventoryOrderDate: TcxGridDBColumn;
    tvApplianceInventoryOrderBy: TcxGridDBColumn;
    tvApplianceInventoryInstallPrice: TcxGridDBColumn;
    tvApplianceInventoryFreightPrice: TcxGridDBColumn;
    tvApplianceInventoryBrand: TcxGridDBColumn;
    tvApplianceInventoryRoom: TcxGridDBColumn;
    tvApplianceInventoryLoginDate: TcxGridDBColumn;
    tvApplianceInventoryLoginBy: TcxGridDBColumn;
    tvApplianceInventoryPartDescription: TcxGridDBColumn;
    tvApplianceInventoryAvailableFromFactory: TcxGridDBColumn;
    tvApplianceInventoryScheduledDelivery: TcxGridDBColumn;
    tvApplianceInventoryDeliveryDate: TcxGridDBColumn;
    tvApplianceInventoryScanInBy: TcxGridDBColumn;
    tvApplianceInventoryScanInDate: TcxGridDBColumn;
    tvApplianceInventoryLocationIn: TcxGridDBColumn;
    tvApplianceInventoryScanOutBy: TcxGridDBColumn;
    tvApplianceInventoryScanOutDate: TcxGridDBColumn;
    tvApplianceInventoryLocationOut: TcxGridDBColumn;
    tvApplianceInventoryJobNum: TcxGridDBColumn;
    tvApplianceInventoryPart: TcxGridDBColumn;
    tvApplianceInventoryJob_Name: TcxGridDBColumn;
    tvApplianceInventoryVendor: TcxGridDBColumn;
    tvApplianceInventoryExtPrice: TcxGridDBColumn;
    btnPickUpForm: TButton;
    btnExporttoExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    tvApplianceInventoryCatalogDealerCost: TcxGridDBColumn;
    tvApplianceInventoryMaterialDeliveryDate: TcxGridDBColumn;
    cxGridPopupMenu1: TcxGridPopupMenu;
    tvApplianceInventoryDaysInOut: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvApplianceInventoryEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvApplianceInventoryCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnPickUpFormClick(Sender: TObject);
    procedure btnExporttoExcelClick(Sender: TObject);

  private
    { Private declarations }
    procedure GetBusinessTypeData;
  public
    { Public declarations }
  end;

var
  frmApplianceInventory: TfrmApplianceInventory;

implementation

uses uGasBinder, udmApplianceInventory, uGridOperations, ufrmPickUpForm;

{$R *.dfm}

procedure TfrmApplianceInventory.btnExporttoExcelClick(Sender: TObject);
begin
  inherited;
  SaveDialog1.Filter := 'Excel Files (*.xls)|*.XLS';
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdApplianceInventory, False, True, True, 'xls');
  end;
end;

procedure TfrmApplianceInventory.btnPickUpFormClick(Sender: TObject);
var
  frmPickUpForm : TfrmPickUpForm;
begin
  inherited;
  frmPickUpForm := TfrmPickUpForm.Create(Self);
  try
    frmPickUpForm.ShowModal;
  finally
    frmPickUpForm.Release;
  end;
end;

procedure TfrmApplianceInventory.FormCreate(Sender: TObject);
begin
  FormRev := '1.0f';
  inherited;
end;

procedure TfrmApplianceInventory.FormShow(Sender: TObject);
begin
  inherited;

  tvApplianceInventory.DataController.Filter.BeginUpdate;
  try
    tvApplianceInventory.DataController.Filter.Root.Clear;
    tvApplianceInventory.DataController.Filter.Root.AddItem(tvApplianceInventoryScanOutDate, foEqual, NULL, 'Scanned Out');
  finally
    tvApplianceInventory.DataController.Filter.Active := True;
    tvApplianceInventory.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvApplianceInventory);
  GetBusinessTypeData;
end;

procedure TfrmApplianceInventory.GetBusinessTypeData;
begin
  qryItems.Close;
  qryItems.Open;
end;

procedure TfrmApplianceInventory.tvApplianceInventoryCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmApplianceInventory.tvApplianceInventoryEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.




