unit ufrmPurchasingItems;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.AppEvnts, cxCurrencyEdit,
  cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, cxGridExportLink,
  Data.Win.ADODB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxBarBuiltInMenu, cxGridCustomPopupMenu, cxGridPopupMenu, System.ImageList,
  Vcl.ImgList, cxImageList, cxDateUtils, System.DateUtils, cxVariants,
  System.Types, cxImageComboBox, cxButtons, udmPurchasingItems;

type
  TfrmPurchasingItems = class(TPCTSecureForm)
    tvItems: TcxGridDBTableView;
    lvItems: TcxGridLevel;
    grdItems: TcxGrid;
    dsItems: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    ToolButton3: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    qryItems: TFDQuery;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    MainCategories1: TMenuItem;
    cxGridPopupMenu1: TcxGridPopupMenu;
    tvItemsCVID: TcxGridDBColumn;
    tvItemsManufacturerID: TcxGridDBColumn;
    tvItemsMainCategoryID: TcxGridDBColumn;
    tvItemsSubCategoryID: TcxGridDBColumn;
    tvItemsPartNumber: TcxGridDBColumn;
    tvItemsPartName: TcxGridDBColumn;
    tvItemsPartDescription: TcxGridDBColumn;
    tvItemsUOM: TcxGridDBColumn;
    tvItemsPCTStockItem: TcxGridDBColumn;
    tvItemsManufacturer: TcxGridDBColumn;
    tvItemsMainCategory: TcxGridDBColumn;
    tvItemsSubCategory: TcxGridDBColumn;
    tvItemsVendorSKU: TcxGridDBColumn;
    tvItemsVendorItemDescription: TcxGridDBColumn;
    tvItemsVendor: TcxGridDBColumn;
    tvItemsPrice: TcxGridDBColumn;
    tvItemsExpirationDate: TcxGridDBColumn;
    SubCategories1: TMenuItem;
    Manufacturers1: TMenuItem;
    tvItemsVendorID: TcxGridDBColumn;
    tvItemsPriceExpired: TcxGridDBColumn;
    N1: TMenuItem;
    ImportfromCV1: TMenuItem;
    ExporttoCV1: TMenuItem;
    cxButton1: TcxButton;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvItemsDblClick(Sender: TObject);
    procedure tvItemsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvItemsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnNewClick(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure MainCategories1Click(Sender: TObject);
    procedure SubCategories1Click(Sender: TObject);
    procedure Manufacturers1Click(Sender: TObject);
    procedure ImportfromCV1Click(Sender: TObject);
    procedure ExporttoCV1Click(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
  private
    dmPurchasingItems: TdmPurchasingItems;
    procedure GetData;
    { Private declarations }
  public
    { Public declarations }
    constructor Create(AOwner: TComponent); override;
  end;

var
  frmPurchasingItems: TfrmPurchasingItems;

implementation

uses uGasBinder, ufrmPurchasingItemsDEF, uGridOperations,
  ufrmPurchasingItemsMainCategoriesDEF, ufrmPurchasingItemsSubCategoriesDEF,
  ufrmPurchasingManufacturers, ufrmSyncfromCV, ufrmMTOItems;

{$R *.dfm}

procedure TfrmPurchasingItems.btnExcelClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdItems, False, True, True, 'xls');
  end;
end;

procedure TfrmPurchasingItems.btnNewClick(Sender: TObject);
var
  frmPurchasingItemsDEF : TfrmPurchasingItemsDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmPurchasingItemsDEF := TfrmPurchasingItemsDEF.Create(self);
  try
    frmPurchasingItemsDEF.dmPurchasingItems := dmPurchasingItems;
    frmPurchasingItemsDEF.CVID := 0;
    frmPurchasingItemsDEF.UserID := gasBinder.UserID;
    frmPurchasingItemsDEF.ShowModal;
  finally
    frmPurchasingItemsDEF.Release;
    GetData;
    Screen.Cursor := crDefault;
  end;
end;

constructor TfrmPurchasingItems.Create(AOwner: TComponent);
begin
  inherited;
  dmPurchasingItems := TdmPurchasingItems.Create(Self);
end;

procedure TfrmPurchasingItems.cxButton1Click(Sender: TObject);
var
  frmMTOItems: TfrmMTOItems;
begin
  inherited;
  frmMTOItems := TfrmMTOItems.Create(Self);
  try
    frmMTOItems.dmPurchasingItems := dmPurchasingItems;
    frmMTOItems.ShowModal;
  finally
    frmMTOItems.Release;
  end;
end;

procedure TfrmPurchasingItems.ExporttoCV1Click(Sender: TObject);
begin
  inherited;
  ShowMessage('Not yet Immplemented');

end;

procedure TfrmPurchasingItems.FormCreate(Sender: TObject);
begin
  FormRev := '1.0a';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmPurchasingItems.FormShow(Sender: TObject);
var
  AItemList: TcxFilterCriteriaItemList;
begin
  inherited;

  tvItems.DataController.Filter.BeginUpdate;
  try
    tvItems.DataController.Filter.Root.Clear;
    AItemList := tvItems.DataController.Filter.Root.AddItemList(fboOr);
    AItemList.AddItem(tvItemsPriceExpired, foEqual, 'No', 'No');
    AItemList.AddItem(tvItemsPriceExpired, foEqual, NULL, 'No');
  finally
    tvItems.DataController.Filter.Active := True;
    tvItems.DataController.Filter.EndUpdate;
  end;

//  tvItems.DataController.Filter.BeginUpdate;
//  try
//    tvItems.DataController.Filter.Root.Clear;
//    tvItems.DataController.Filter.Root.AddItem(tvItemsPriceExpired, foEqual, 'No', 'No');
//    tvItems.DataController.Filter.Root.AddItem(tvItemsPriceExpired, foEqual, NULL, 'No');
//  finally
//    tvItems.DataController.Filter.Active := True;
//    tvItems.DataController.Filter.EndUpdate;
//  end;

  SaveGridToRegistry(tvItems);
  GetData;
end;

procedure TfrmPurchasingItems.GetData;
begin
  qryItems.Close;
  qryItems.Open;
  btnExpandAll.Click;
end;

procedure TfrmPurchasingItems.ImportfromCV1Click(Sender: TObject);
//var
//  frmSyncfromCV: TfrmSyncfromCV;
begin
  inherited;
//  frmSyncfromCV := TfrmSyncfromCV.Create(Self);
//  try
    TfrmSyncfromCV.Execute(dmPurchasingItems.conMPCS);
//    frmSyncfromCV.ShowModal;
//  finally
//    frmSyncfromCV.Release;
    GetData;
//  end;
end;

procedure TfrmPurchasingItems.MainCategories1Click(Sender: TObject);
var
  frmPurchasingItemsMainCategoriesDEF: TfrmPurchasingItemsMainCategoriesDEF;
begin
  inherited;
  frmPurchasingItemsMainCategoriesDEF := TfrmPurchasingItemsMainCategoriesDEF.Create(Self);
  try
    frmPurchasingItemsMainCategoriesDEF.dmPurchasingItems := dmPurchasingItems;
    frmPurchasingItemsMainCategoriesDEF.ShowModal;
  finally
    frmPurchasingItemsMainCategoriesDEF.Release;
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmPurchasingItems.Manufacturers1Click(Sender: TObject);
var
  frmPurchasingManufacturers: TfrmPurchasingManufacturers;
begin
  inherited;
  frmPurchasingManufacturers := TfrmPurchasingManufacturers.Create(Self);
  try
    frmPurchasingManufacturers.dmPurchasingItems := dmPurchasingItems;
    frmPurchasingManufacturers.ShowModal;
  finally
    frmPurchasingManufacturers.Release;
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmPurchasingItems.SubCategories1Click(Sender: TObject);
var
  frmPurchasingItemsSubCategoriesDEF: TfrmPurchasingItemsSubCategoriesDEF;
begin
  inherited;
  frmPurchasingItemsSubCategoriesDEF := TfrmPurchasingItemsSubCategoriesDEF.Create(Self);
  try
    frmPurchasingItemsSubCategoriesDEF.dmPurchasingItems := dmPurchasingItems;
    frmPurchasingItemsSubCategoriesDEF.ShowModal;
  finally
    frmPurchasingItemsSubCategoriesDEF.Release;
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmPurchasingItems.tvItemsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmPurchasingItems.tvItemsDblClick(Sender: TObject);
var
  iRecordID : integer;
  sCVID: String;
  frmPurchasingItemsDEF : TfrmPurchasingItemsDEF;
begin
  inherited;
  if tvItems.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crHourGlass;
  iRecordID := tvItems.Controller.SelectedRecords[0].RecordIndex;
  sCVID := VarToStr(tvItems.DataController.GetValue(iRecordID, tvItemsCVID.Index));

  frmPurchasingItemsDEF := TfrmPurchasingItemsDEF.Create(self);
  try
    frmPurchasingItemsDEF.dmPurchasingItems := dmPurchasingItems;
    frmPurchasingItemsDEF.CVID := StrToIntDef(sCVID,0);
    frmPurchasingItemsDEF.UserID := gasBinder.UserID;
    frmPurchasingItemsDEF.ShowModal;
  finally
    frmPurchasingItemsDEF.Release;
    GetData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmPurchasingItems.tvItemsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.


