unit ufrmProductList;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, Data.DB, Data.Win.ADODB,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  cxDBEdit, Vcl.StdCtrls, cxCheckBox, cxMaskEdit, cxSpinEdit, cxTextEdit,
  cxCurrencyEdit, cxMemo, System.Actions, Vcl.ActnList, cxHyperLinkEdit,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, cxCalendar, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTPageSetup, PCTExpandAll, PCTCollapseAll, PCTPrintPreview, PCTPrint,
  PCTResetGrid, PCTRefreshButton, cxBlobEdit, cxGridCustomPopupMenu,
  cxGridPopupMenu, cxGridExportLink, cxImageComboBox, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxBarBuiltInMenu, Vcl.AppEvnts, dxPScxDBEditorLnks,
  dxPSTextLnk;

type
  TfrmProductList = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    tbPCT: TToolBar;
    MainMenu1: TMainMenu;
    Maintenance1: TMenuItem;
    N1: TMenuItem;
    Vendor1: TMenuItem;
    Manufacturer1: TMenuItem;
    ProductType1: TMenuItem;
    Location1: TMenuItem;
    pnlMain: TPanel;
    tvAllProducts: TcxGridDBTableView;
    lvAllProducts: TcxGridLevel;
    grdProducts: TcxGrid;
    tvAllProductsProductID: TcxGridDBColumn;
    tvAllProductsPCTProductName: TcxGridDBColumn;
    tvAllProductsColorName: TcxGridDBColumn;
    tvAllProductsColorCode: TcxGridDBColumn;
    tvAllProductsComments: TcxGridDBColumn;
    tvAllProductsProductLocationName: TcxGridDBColumn;
    tvAllProductsLocationAbbreviation: TcxGridDBColumn;
    tvAllProductsQuantity: TcxGridDBColumn;
    tvAllProductsCategoryName: TcxGridDBColumn;
    tvAllProductsProductTypeName: TcxGridDBColumn;
    tvAllProductsCompanyName: TcxGridDBColumn;
    tvAllProductsDiscontinued: TcxGridDBColumn;
    tvAllProductsLength: TcxGridDBColumn;
    tvAllProductsWidth: TcxGridDBColumn;
    tvAllProductsThickness: TcxGridDBColumn;
    tvAllProductsOrderOfPreference: TcxGridDBColumn;
    tvAllProductsBookMatch: TcxGridDBColumn;
    tvAllProductsFinishType: TcxGridDBColumn;
    tvAllProductsMfgProcess: TcxGridDBColumn;
    tvAllProductsVendorCount: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    ToolBar1: TToolBar;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    ToolButton3: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton4: TToolButton;
    btnNew: TToolButton;
    ToolButton5: TToolButton;
    PCTPageSetup1: TPCTPageSetup;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    PriceGroup1: TMenuItem;
    qryProductPriceGroup: TADODataSet;
    dsProductPriceGroup: TDataSource;
    cxGridPopupMenu1: TcxGridPopupMenu;
    btnExportToExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    Finish1: TMenuItem;
    lvOptions: TcxGridLevel;
    tvOptions: TcxGridDBTableView;
    tvOptionsProductID: TcxGridDBColumn;
    tvOptionsProductName: TcxGridDBColumn;
    tvOptionsComments: TcxGridDBColumn;
    tvOptionsProductLocations: TcxGridDBColumn;
    tvOptionsProductTypeName: TcxGridDBColumn;
    tvOptionsDiscontinued: TcxGridDBColumn;
    tvOptionsLength: TcxGridDBColumn;
    tvOptionsWidth: TcxGridDBColumn;
    tvOptionsBookMatch: TcxGridDBColumn;
    tvOptionsFinishType: TcxGridDBColumn;
    tvOptionsMfgProcess: TcxGridDBColumn;
    tvOptionsProductSizeType: TcxGridDBColumn;
    tvOptionsVendorCount: TcxGridDBColumn;
    qrySolidSurface: TADODataSet;
    dsSolidSurface: TDataSource;
    qryAllProducts: TADODataSet;
    dsAllProducts: TDataSource;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    tvAllProductsManufacturerCount: TcxGridDBColumn;
    tvOptionsProductPriceGroupCode: TcxGridDBColumn;
    tvAllProductsProductPriceGroupCode: TcxGridDBColumn;
    tvOptionsManufacturerName: TcxGridDBColumn;
    tvOptionsManufacturerSKU: TcxGridDBColumn;
    tvOptionsManufacturerProductName: TcxGridDBColumn;
    tvOptionsThickness: TcxGridDBColumn;
    tvOptionsVendorList: TcxGridDBColumn;
    Reports1: TMenuItem;
    VendorPricing1: TMenuItem;
    ProductName1: TMenuItem;
    tvOptionsBrochure: TcxGridDBColumn;
    VendorGroup1: TMenuItem;
    tvAllProductsProductSizeType: TcxGridDBColumn;
    tvAllProductsPOSFilename: TcxGridDBColumn;
    tvAllProductsCost: TcxGridDBColumn;
    tvAllProductsEffectiveDate: TcxGridDBColumn;
    tvAllProductsVendorDiscontinuedDate: TcxGridDBColumn;
    tvAllProductsVendorProductName: TcxGridDBColumn;
    tvAllProductsVendorSKU: TcxGridDBColumn;
    tvAllProductsVendorGroupName: TcxGridDBColumn;
    tvAllProductsProductLineName: TcxGridDBColumn;
    ToolButton1: TToolButton;
    tvOptionsWebsite: TcxGridDBColumn;
    tvOptionsItemsPurchased: TcxGridDBColumn;
    N2: TMenuItem;
    CreateProducts1: TMenuItem;
    tvOptionsProductNameID: TcxGridDBColumn;
    tvOptionsProductTypeID: TcxGridDBColumn;
    lvSummary: TcxGridLevel;
    tvSummary: TcxGridDBTableView;
    qrySummary: TADODataSet;
    dsSummary: TDataSource;
    tvSummaryProductNameID: TcxGridDBColumn;
    tvSummaryProductName: TcxGridDBColumn;
    tvSummaryBrochure: TcxGridDBColumn;
    tvSummaryWebSite: TcxGridDBColumn;
    tvSummaryProductTypeID: TcxGridDBColumn;
    tvSummaryProductTypeName: TcxGridDBColumn;
    tvSummaryProductTypeComments: TcxGridDBColumn;
    tvSummaryMFGProcess: TcxGridDBColumn;
    tvSummaryProductSizeType: TcxGridDBColumn;
    tvSummaryUOM: TcxGridDBColumn;
    lvPricing: TcxGridLevel;
    tvPricing: TcxGridDBTableView;
    qryPricing: TADODataSet;
    dsPricing: TDataSource;
    tvPricingProductNameID: TcxGridDBColumn;
    tvPricingProductName: TcxGridDBColumn;
    tvPricingBrochure: TcxGridDBColumn;
    tvPricingWebSite: TcxGridDBColumn;
    tvPricingProductTypeID: TcxGridDBColumn;
    tvPricingProductTypeName: TcxGridDBColumn;
    tvPricingProductTypeComments: TcxGridDBColumn;
    tvPricingMFGProcess: TcxGridDBColumn;
    tvPricingProductSizeType: TcxGridDBColumn;
    tvPricingUOM: TcxGridDBColumn;
    tvPricingThickness: TcxGridDBColumn;
    tvPricingLength: TcxGridDBColumn;
    tvPricingWidth: TcxGridDBColumn;
    tvPricingFinishTypeID: TcxGridDBColumn;
    tvPricingFinishType: TcxGridDBColumn;
    tvPricingSQFTCost: TcxGridDBColumn;
    tvPricingSlabCost: TcxGridDBColumn;
    tvPricingVendorGroupID: TcxGridDBColumn;
    tvPricingVendorGroupName: TcxGridDBColumn;
    cxGridPopupMenu2: TcxGridPopupMenu;
    tvPricingProductID: TcxGridDBColumn;
    tvSummarySKUCount: TcxGridDBColumn;
    tvSummaryPricingRecords: TcxGridDBColumn;
    tvSummaryFinishesCount: TcxGridDBColumn;
    tvSummaryThicknessCount: TcxGridDBColumn;
    tvSummarySizeCount: TcxGridDBColumn;
    N3: TMenuItem;
    Collections1: TMenuItem;
    Groups1: TMenuItem;
    tvSummaryManufacturerName: TcxGridDBColumn;
    tvSummaryCollectionName: TcxGridDBColumn;
    tvSummaryGroupName: TcxGridDBColumn;
    tvSummaryManufacturerID: TcxGridDBColumn;
    tvSummaryCollectionID: TcxGridDBColumn;
    tvSummaryGroupID: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Vendor1Click(Sender: TObject);
    procedure Manufacturer1Click(Sender: TObject);
    procedure ProductType1Click(Sender: TObject);
    procedure Location1Click(Sender: TObject);
    procedure tvAllProductsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnNewClick(Sender: TObject);
    procedure PriceGroup1Click(Sender: TObject);
    procedure btnExportToExcelClick(Sender: TObject);
    procedure Finish1Click(Sender: TObject);
    procedure grdProductsFocusedViewChanged(Sender: TcxCustomGrid;
      APrevFocusedView, AFocusedView: TcxCustomGridView);
    procedure tvOptionsDblClick(Sender: TObject);
    procedure VendorPricing1Click(Sender: TObject);
    procedure tvOptionsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvAllProductsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure ProductName1Click(Sender: TObject);
    procedure tvOptionsWidthGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure VendorGroup1Click(Sender: TObject);
    procedure CreateProducts1Click(Sender: TObject);
    procedure tvSummaryEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvDetailEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPricingEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvDetailLengthGetDataText(Sender: TcxCustomGridTableItem;
      ARecordIndex: Integer; var AText: string);
    procedure Collections1Click(Sender: TObject);
    procedure Groups1Click(Sender: TObject);
    procedure tvSummaryDblClick(Sender: TObject);

  private
    { Private declarations }
    procedure GetProductList;
    procedure GetSolidSurface;
    procedure GetLookupData;
    procedure ProductSolidSurface(const aProductID: integer);
    procedure PriceGroupCRUD;
    procedure ProductNameCRUD;
    procedure GetSummary;
    procedure GetPricing;
  public
    { Public declarations }
  end;

var
  frmProductList: TfrmProductList;

implementation

uses
  uGasBinder, udmProducts, ufrmVendorGroup, ufrmManufacturer,
  ufrmProductType,ufrmProductLocation, uGridOperations,
  ufrmProductPriceGroup, ufrmFinishType, ufrmVendorList, ufrmProductSolidSurface,
  ufrmVendorPricing, ufrmProductName, ufrmSolidSurfaceDataEntry,
  ufrmCollections, ufrmGroups;

{$R *.dfm}

procedure TfrmProductList.btnNewClick(Sender: TObject);
begin
  inherited;
  ProductSolidSurface(-1);
end;

procedure TfrmProductList.Collections1Click(Sender: TObject);
var
  frmCollections: TfrmCollections;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmCollections := TfrmCollections.Create(Self);
  try
    frmCollections.ShowModal;
  finally
    frmCollections.Release;
    btnRefreshGrid.Click;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductList.CreateProducts1Click(Sender: TObject);
var
  frmSolidSurfaceDataEntry: TfrmSolidSurfaceDataEntry;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmSolidSurfaceDataEntry := TfrmSolidSurfaceDataEntry.Create(Self);
  try
    frmSolidSurfaceDataEntry.ProductNameID := -1;
    frmSolidSurfaceDataEntry.UserID := gasBinder.UserID;
    frmSolidSurfaceDataEntry.ShowModal;
  finally
    frmSolidSurfaceDataEntry.Release;
    btnRefreshGrid.Click;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductList.Finish1Click(Sender: TObject);
var
  frmFinishType: TfrmFinishType;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmFinishType := TfrmFinishType.Create(Self);
  try
    frmFinishType.ShowModal;
  finally
    frmFinishType.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductList.FormCreate(Sender: TObject);
begin
  FormRev := '3.0p';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmProductList.FormShow(Sender: TObject);
begin
  inherited;
  GetLookupData;
  grdProducts.ActiveLevel := lvOptions;
end;

procedure TfrmProductList.GetLookupData;
begin
  Screen.Cursor := crHourGlass;
  try
    qryProductPriceGroup.Close;
    qryProductPriceGroup.Open;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductList.GetPricing;
begin
  qryPricing.Close;
  qryPricing.Open;
end;

procedure TfrmProductList.GetProductList;
begin
  Screen.Cursor := crHourGlass;
  try
    qryAllProducts.Connection := dmProducts.conProducts;
    qryAllProducts.Close;
    qryAllProducts.Open;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductList.GetSolidSurface;
begin
  Screen.Cursor := crHourGlass;
  try
    qrySolidSurface.Close;
    qrySolidSurface.Open;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductList.GetSummary;
begin
  qrySummary.Close;
  qrySummary.Open;
end;

procedure TfrmProductList.grdProductsFocusedViewChanged(
  Sender: TcxCustomGrid; APrevFocusedView, AFocusedView: TcxCustomGridView);
var
  fci : TcxFilterCriteriaItemList;
begin
  inherited;

  btnNew.Enabled := AFocusedView = tvOptions;

  if (AFocusedView = tvAllProducts) and not(qryAllProducts.Active) then
  begin
    GetProductList;
    with tvAllProducts.DataController.Filter do
    begin
      Clear;
      fci := Root.AddItemList(fboAND);
      fci.AddItem(tvAllProductsDiscontinued, foLike, '','Blank');
      Active := True;
    end;
    SaveGridtoRegistry(tvAllProducts);
  end;

  if (AFocusedView = tvOptions) and not(qrySolidSurface.Active) then
  begin
    GetSolidSurface;
    with tvOptions.DataController.Filter do
    begin
      Clear;
      fci := Root.AddItemList(fboAND);
      fci.AddItem(tvOptionsDiscontinued, foLike, '','Blank');
      Active := True;
    end;
    SaveGridtoRegistry(tvOptions);
    btnNew.Hint := 'Click to Create New Solid Surface Product';
  end;

  if (AFocusedView = tvSummary) and not(qrySummary.Active) then
  begin
    GetSummary;
  end;

  if (AFocusedView = tvPricing) and not(qryPricing.Active) then
  begin
    GetPricing;
  end;
end;

procedure TfrmProductList.Groups1Click(Sender: TObject);
var
  frmGroups: TfrmGroups;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmGroups := TfrmGroups.Create(Self);
  try
    frmGroups.ShowModal;
  finally
    frmGroups.Release;
    btnRefreshGrid.Click;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductList.Location1Click(Sender: TObject);
var
  frmProductLocation: TfrmProductLocation;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmProductLocation := TfrmProductLocation.Create(Self);
  try
    frmProductLocation.ShowModal;
  finally
    frmProductLocation.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductList.Manufacturer1Click(Sender: TObject);
var
  frmManufacturer: TfrmManufacturer;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmManufacturer := TfrmManufacturer.Create(Self);
  try
    frmManufacturer.ShowModal;
  finally
    frmManufacturer.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductList.PriceGroup1Click(Sender: TObject);
begin
  inherited;
  PriceGroupCRUD;
end;

procedure TfrmProductList.PriceGroupCRUD;
var
  frmProductPriceGroup: TfrmProductPriceGroup;
begin
  Screen.Cursor := crHourGlass;
  frmProductPriceGroup := TfrmProductPriceGroup.Create(Self);
  try
    frmProductPriceGroup.ShowModal;
  finally
    frmProductPriceGroup.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductList.ProductName1Click(Sender: TObject);
begin
  inherited;
  ProductNameCRUD;
  btnRefreshGrid.Click;
end;

procedure TfrmProductList.ProductNameCRUD;
var
  frmProductName: TfrmProductName;
begin
  Screen.Cursor := crHourGlass;
  frmProductName := TfrmProductName.Create(Self);
  try
    frmProductName.UserID := gasBinder.UserID;
    frmProductName.ShowModal;
  finally
    frmProductName.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductList.ProductSolidSurface(const aProductID: integer);
var
  frmProductSolidSurface: TfrmProductSolidSurface;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmProductSolidSurface := TfrmProductSolidSurface.Create(Self);
  try
    frmProductSolidSurface.UserID := gasBinder.UserID;
    frmProductSolidSurface.ProductID := aProductID;
    frmProductSolidSurface.ShowModal;
  finally
    frmProductSolidSurface.Release;
    GetProductList;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductList.ProductType1Click(Sender: TObject);
var
  frmProductType: TfrmProductType;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmProductType := TfrmProductType.Create(Self);
  try
    frmProductType.ShowModal;
  finally
    frmProductType.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductList.Vendor1Click(Sender: TObject);
var
  frmVendorList: TfrmVendorList;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmVendorList := TfrmVendorList.Create(Self);
  try
    frmVendorList.ShowModal;
  finally
    frmVendorList.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductList.VendorGroup1Click(Sender: TObject);
var
  frmVendorGroup: TfrmVendorGroup;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmVendorGroup := TfrmVendorGroup.Create(Self);
  try
    frmVendorGroup.ShowModal;
  finally
    frmVendorGroup.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductList.VendorPricing1Click(Sender: TObject);
var
  frmVendorPricing: TfrmVendorPricing;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmVendorPricing := TfrmVendorPricing.Create(Self);
  try
    frmVendorPricing.ShowModal;
  finally
    frmVendorPricing.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductList.btnExportToExcelClick(Sender: TObject);
begin
  inherited;
  SaveDialog1.Filter := 'Excel Files (*.xls)|*.XLS';
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdProducts, False, True, True, 'xls');
  end;
end;

procedure TfrmProductList.tvAllProductsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProductList.tvAllProductsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if (AItem = tvOptionsBrochure) or (AItem = tvOptionsWebSite) then AAllow := True;
end;

procedure TfrmProductList.tvDetailEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmProductList.tvDetailLengthGetDataText(
  Sender: TcxCustomGridTableItem; ARecordIndex: Integer; var AText: string);
begin
  inherited;
  if Length(AText) > 0 then AText := AText + '''''';
end;

procedure TfrmProductList.tvPricingEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmProductList.tvOptionsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProductList.tvOptionsDblClick(Sender: TObject);
var
  iRecordID : integer;
  sProductID, sProductTypeID, sProductNameID: String;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
  frmSolidSurfaceDataEntry: TfrmSolidSurfaceDataEntry;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);

  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvOptions.Controller.SelectedRecords[0].RecordIndex;
      sProductID := VarToStr(tvOptions.DataController.GetValue(iRecordID, tvOptionsProductID.Index));
      sProductTypeID := VarToStr(tvOptions.DataController.GetValue(iRecordID, tvOptionsProductTypeID.Index));
      sProductNameID := VarToStr(tvOptions.DataController.GetValue(iRecordID, tvOptionsProductNameID.Index));
      frmSolidSurfaceDataEntry := TfrmSolidSurfaceDataEntry.Create(Self);
      try
        frmSolidSurfaceDataEntry.ProductTypeID := StrToIntDef(sProductTypeID,-1);
        frmSolidSurfaceDataEntry.ProductNameID := StrToIntDef(sProductNameID,-1);
        frmSolidSurfaceDataEntry.UserID := gasBinder.UserID;
        frmSolidSurfaceDataEntry.ShowModal;
      finally
        frmSolidSurfaceDataEntry.Release;
      end;
      btnRefreshGrid.Click;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductList.tvOptionsWidthGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if Length(AText) > 0 then AText := AText + '''''';
end;

procedure TfrmProductList.tvSummaryDblClick(Sender: TObject);
var
  iRecordID : integer;
  sProductTypeID, sProductNameID: String;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
  frmSolidSurfaceDataEntry: TfrmSolidSurfaceDataEntry;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);

  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvSummary.Controller.SelectedRecords[0].RecordIndex;
      sProductTypeID := VarToStr(tvSummary.DataController.GetValue(iRecordID, tvSummaryProductTypeID.Index));
      sProductNameID := VarToStr(tvSummary.DataController.GetValue(iRecordID, tvSummaryProductNameID.Index));
      frmSolidSurfaceDataEntry := TfrmSolidSurfaceDataEntry.Create(Self);
      try
        frmSolidSurfaceDataEntry.ProductTypeID := StrToIntDef(sProductTypeID,-1);
        frmSolidSurfaceDataEntry.ProductNameID := StrToIntDef(sProductNameID,-1);
        frmSolidSurfaceDataEntry.UserID := gasBinder.UserID;
        frmSolidSurfaceDataEntry.ShowModal;
      finally
        frmSolidSurfaceDataEntry.Release;
      end;
      btnRefreshGrid.Click;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProductList.tvSummaryEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.
