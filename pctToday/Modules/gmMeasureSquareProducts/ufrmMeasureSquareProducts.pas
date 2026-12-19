unit ufrmMeasureSquareProducts;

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
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridExportLink, cxImageComboBox,
  ComObj;

type
  TfrmMeasureSquareProducts = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    tvProducts: TcxGridDBTableView;
    lvProducts: TcxGridLevel;
    grdProducts: TcxGrid;
    dsProducts: TDataSource;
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
    btnNew: TToolButton;
    ToolButton2: TToolButton;
    qryProducts: TFDQuery;
    btnExportStoneTile: TButton;
    btnExport8: TButton;
    btnExportExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    tvProductsID: TcxGridDBColumn;
    tvProductsProductLineID: TcxGridDBColumn;
    tvProductsMeasureSquareTypeID: TcxGridDBColumn;
    tvProductsSKU: TcxGridDBColumn;
    tvProductsColor: TcxGridDBColumn;
    tvProductsMaterialTypeID: TcxGridDBColumn;
    tvProductsDescription: TcxGridDBColumn;
    tvProductsUOMID: TcxGridDBColumn;
    tvProductsCalcMethodID: TcxGridDBColumn;
    tvProductsShapeID: TcxGridDBColumn;
    tvProductsWasteAddon: TcxGridDBColumn;
    tvProductsWidth: TcxGridDBColumn;
    tvProductsLength: TcxGridDBColumn;
    tvProductsHeight: TcxGridDBColumn;
    tvProductsPieceLength: TcxGridDBColumn;
    tvProductsThickness: TcxGridDBColumn;
    tvProductsUnitsPerBox: TcxGridDBColumn;
    tvProductsSellByBox: TcxGridDBColumn;
    tvProductsIsAddon: TcxGridDBColumn;
    tvProductsVendorID: TcxGridDBColumn;
    tvProductsVendorSKU: TcxGridDBColumn;
    tvProductsManufacturerID: TcxGridDBColumn;
    tvProductsHorizontalRepeat: TcxGridDBColumn;
    tvProductsHorizontalDrop: TcxGridDBColumn;
    tvProductsVerticalRepeat: TcxGridDBColumn;
    tvProductsVerticalDrop: TcxGridDBColumn;
    tvProductsRoom: TcxGridDBColumn;
    tvProductsType: TcxGridDBColumn;
    tvProductsMaterialType: TcxGridDBColumn;
    tvProductsUOM: TcxGridDBColumn;
    tvProductsCalcMethod: TcxGridDBColumn;
    tvProductsShape: TcxGridDBColumn;
    tvProductsSalesPrice: TcxGridDBColumn;
    tvProductsCostPrice: TcxGridDBColumn;
    tvProductsBoxSalesPrice: TcxGridDBColumn;
    tvProductsBoxCostPrice: TcxGridDBColumn;
    tvProductsManufacturer: TcxGridDBColumn;
    tvProductsVendor: TcxGridDBColumn;
    tvProductsProductLine: TcxGridDBColumn;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    MaterialType1: TMenuItem;
    Shape1: TMenuItem;
    rade1: TMenuItem;
    ype1: TMenuItem;
    Manufacturer1: TMenuItem;
    UnitofMeasure1: TMenuItem;
    N1: TMenuItem;
    ShowroomRoom1: TMenuItem;
    ShowroomWall1: TMenuItem;
    ShowroomSection1: TMenuItem;
    ShowroomSlot1: TMenuItem;
    tvProductsWall: TcxGridDBColumn;
    tvProductsSection: TcxGridDBColumn;
    tvProductsSlot: TcxGridDBColumn;
    CalcMethod1: TMenuItem;
    qryRoll8: TFDQuery;
    qryTile8: TFDQuery;
    qryWood8: TFDQuery;
    qryArea8: TFDQuery;
    qryLinear8: TFDQuery;
    qryCount8: TFDQuery;
    qryGeneral8: TFDQuery;
    qryVolume8: TFDQuery;
    dsRoll: TDataSource;
    dsTile: TDataSource;
    dsWood: TDataSource;
    dsArea: TDataSource;
    dsLinear: TDataSource;
    dsCount: TDataSource;
    dsGeneral: TDataSource;
    dsVolume: TDataSource;
    pnlExport: TPanel;
    grdExport8: TcxGrid;
    tvRoll: TcxGridDBTableView;
    tvRollNoSKU: TcxGridDBColumn;
    tvRollColor: TcxGridDBColumn;
    tvRollPath: TcxGridDBColumn;
    tvRollType: TcxGridDBColumn;
    tvRollDescription: TcxGridDBColumn;
    tvRollTrade: TcxGridDBColumn;
    tvRollUnit: TcxGridDBColumn;
    tvRollWidth: TcxGridDBColumn;
    tvRollLength: TcxGridDBColumn;
    tvRollHorizontalRepeat: TcxGridDBColumn;
    tvRollHorizontalDrop: TcxGridDBColumn;
    tvRollVerticalRepeat: TcxGridDBColumn;
    tvRollVerticalDrop: TcxGridDBColumn;
    tvRollSalesPrice: TcxGridDBColumn;
    tvRollCostPrice: TcxGridDBColumn;
    tvRollBoxSalesPrice: TcxGridDBColumn;
    tvRollBoxCostPrice: TcxGridDBColumn;
    tvRollSellByBox: TcxGridDBColumn;
    tvRollIsTaxable: TcxGridDBColumn;
    tvRollVendor: TcxGridDBColumn;
    tvRollVendorSku: TcxGridDBColumn;
    tvRollManufacturer: TcxGridDBColumn;
    tvTile: TcxGridDBTableView;
    tvTileNoSKU: TcxGridDBColumn;
    tvTileColor: TcxGridDBColumn;
    tvTilePath: TcxGridDBColumn;
    tvTileType: TcxGridDBColumn;
    tvTileDescription: TcxGridDBColumn;
    tvTileTrade: TcxGridDBColumn;
    tvTileUnit: TcxGridDBColumn;
    tvTileCalcMethod: TcxGridDBColumn;
    tvTileTileShape: TcxGridDBColumn;
    tvTileWasteAddon: TcxGridDBColumn;
    tvTileWidth: TcxGridDBColumn;
    tvTileLength: TcxGridDBColumn;
    tvTileThickness: TcxGridDBColumn;
    tvTileSalesPrice: TcxGridDBColumn;
    tvTileCostPrice: TcxGridDBColumn;
    tvTileBoxSalesPrice: TcxGridDBColumn;
    tvTileBoxCostPrice: TcxGridDBColumn;
    tvTileBoxName: TcxGridDBColumn;
    tvTileUnitsperBox: TcxGridDBColumn;
    tvTileSellByBox: TcxGridDBColumn;
    tvTileIsTaxable: TcxGridDBColumn;
    tvTileVendor: TcxGridDBColumn;
    tvTileVendorSku: TcxGridDBColumn;
    tvTileManufacturer: TcxGridDBColumn;
    tvWood: TcxGridDBTableView;
    tvWoodNoSKU: TcxGridDBColumn;
    tvWoodColor: TcxGridDBColumn;
    tvWoodPath: TcxGridDBColumn;
    tvWoodType: TcxGridDBColumn;
    tvWoodDescription: TcxGridDBColumn;
    tvWoodTrade: TcxGridDBColumn;
    tvWoodUnit: TcxGridDBColumn;
    tvWoodCalcMethod: TcxGridDBColumn;
    tvWoodTileShape: TcxGridDBColumn;
    tvWoodWasteAddon: TcxGridDBColumn;
    tvWoodWidth: TcxGridDBColumn;
    tvWoodLength: TcxGridDBColumn;
    tvWoodThickness: TcxGridDBColumn;
    tvWoodMaxLength: TcxGridDBColumn;
    tvWoodMinLength: TcxGridDBColumn;
    tvWoodSalesPrice: TcxGridDBColumn;
    tvWoodCostPrice: TcxGridDBColumn;
    tvWoodBoxSalesPrice: TcxGridDBColumn;
    tvWoodBoxCostPrice: TcxGridDBColumn;
    tvWoodBoxName: TcxGridDBColumn;
    tvWoodUnitsperBox: TcxGridDBColumn;
    tvWoodSellByBox: TcxGridDBColumn;
    tvWoodIsTaxable: TcxGridDBColumn;
    tvWoodVendor: TcxGridDBColumn;
    tvWoodVendorSku: TcxGridDBColumn;
    tvWoodManufacturer: TcxGridDBColumn;
    tvArea: TcxGridDBTableView;
    tvAreaNoSKU: TcxGridDBColumn;
    tvAreaColor: TcxGridDBColumn;
    tvAreaPath: TcxGridDBColumn;
    tvAreaType: TcxGridDBColumn;
    tvAreaDescription: TcxGridDBColumn;
    tvAreaTrade: TcxGridDBColumn;
    tvAreaUnit: TcxGridDBColumn;
    tvAreaWasteAddon: TcxGridDBColumn;
    tvAreaSalesPrice: TcxGridDBColumn;
    tvAreaCostPrice: TcxGridDBColumn;
    tvAreaBoxSalesPrice: TcxGridDBColumn;
    tvAreaBoxCostPrice: TcxGridDBColumn;
    tvAreaBoxName: TcxGridDBColumn;
    tvAreaUnitsperBox: TcxGridDBColumn;
    tvAreaSellByBox: TcxGridDBColumn;
    tvAreaIsTaxable: TcxGridDBColumn;
    tvAreaIsAddOn: TcxGridDBColumn;
    tvAreaVendor: TcxGridDBColumn;
    tvAreaVendorSku: TcxGridDBColumn;
    tvAreaManufacturer: TcxGridDBColumn;
    tvLinear: TcxGridDBTableView;
    tvLinearNoSKU: TcxGridDBColumn;
    tvLinearColor: TcxGridDBColumn;
    tvLinearPath: TcxGridDBColumn;
    tvLinearType: TcxGridDBColumn;
    tvLinearDescription: TcxGridDBColumn;
    tvLinearTrade: TcxGridDBColumn;
    tvLinearUnit: TcxGridDBColumn;
    tvLinearWasteAddon: TcxGridDBColumn;
    tvLinearWidth: TcxGridDBColumn;
    tvLinearSalesPrice: TcxGridDBColumn;
    tvLinearCostPrice: TcxGridDBColumn;
    tvLinearBoxSalesPrice: TcxGridDBColumn;
    tvLinearBoxCostPrice: TcxGridDBColumn;
    tvLinearBoxName: TcxGridDBColumn;
    tvLinearUnitsperBox: TcxGridDBColumn;
    tvLinearSellByBox: TcxGridDBColumn;
    tvLinearIsTaxable: TcxGridDBColumn;
    tvLinearIsAddOn: TcxGridDBColumn;
    tvLinearVendor: TcxGridDBColumn;
    tvLinearVendorSku: TcxGridDBColumn;
    tvLinearManufacturer: TcxGridDBColumn;
    tvCount: TcxGridDBTableView;
    tvCountNoSKU: TcxGridDBColumn;
    tvCountColor: TcxGridDBColumn;
    tvCountPath: TcxGridDBColumn;
    tvCountType: TcxGridDBColumn;
    tvCountDescription: TcxGridDBColumn;
    tvCountTrade: TcxGridDBColumn;
    tvCountUnit: TcxGridDBColumn;
    tvCountWasteAddon: TcxGridDBColumn;
    tvCountSalesPrice: TcxGridDBColumn;
    tvCountCostPrice: TcxGridDBColumn;
    tvCountBoxSalesPrice: TcxGridDBColumn;
    tvCountBoxCostPrice: TcxGridDBColumn;
    tvCountBoxName: TcxGridDBColumn;
    tvCountUnitsperBox: TcxGridDBColumn;
    tvCountSellByBox: TcxGridDBColumn;
    tvCountIsTaxable: TcxGridDBColumn;
    tvCountIsAddOn: TcxGridDBColumn;
    tvCountVendor: TcxGridDBColumn;
    tvCountVendorSku: TcxGridDBColumn;
    tvCountManufacturer: TcxGridDBColumn;
    tvGeneral: TcxGridDBTableView;
    tvGeneralNoSKU: TcxGridDBColumn;
    tvGeneralColor: TcxGridDBColumn;
    tvGeneralPath: TcxGridDBColumn;
    tvGeneralType: TcxGridDBColumn;
    tvGeneralDescription: TcxGridDBColumn;
    tvGeneralTrade: TcxGridDBColumn;
    tvGeneralUnit: TcxGridDBColumn;
    tvGeneralWasteAddon: TcxGridDBColumn;
    tvGeneralSalesPrice: TcxGridDBColumn;
    tvGeneralCostPrice: TcxGridDBColumn;
    tvGeneralBoxSalesPrice: TcxGridDBColumn;
    tvGeneralBoxCostPrice: TcxGridDBColumn;
    tvGeneralBoxName: TcxGridDBColumn;
    tvGeneralUnitsperBox: TcxGridDBColumn;
    tvGeneralSellByBox: TcxGridDBColumn;
    tvGeneralIsTaxable: TcxGridDBColumn;
    tvGeneralIsAddOn: TcxGridDBColumn;
    tvGeneralVendor: TcxGridDBColumn;
    tvGeneralVendorSku: TcxGridDBColumn;
    tvGeneralManufacturer: TcxGridDBColumn;
    tvVolume: TcxGridDBTableView;
    tvVolumeNoSKU: TcxGridDBColumn;
    tvVolumeColor: TcxGridDBColumn;
    tvVolumePath: TcxGridDBColumn;
    tvVolumeType: TcxGridDBColumn;
    tvVolumeDescription: TcxGridDBColumn;
    tvVolumeTrade: TcxGridDBColumn;
    tvVolumeUnit: TcxGridDBColumn;
    tvVolumeWasteAddon: TcxGridDBColumn;
    tvVolumeSalesPrice: TcxGridDBColumn;
    tvVolumeCostPrice: TcxGridDBColumn;
    tvVolumeBoxSalesPrice: TcxGridDBColumn;
    tvVolumeBoxCostPrice: TcxGridDBColumn;
    tvVolumeBoxName: TcxGridDBColumn;
    tvVolumeUnitsperBox: TcxGridDBColumn;
    tvVolumeSellByBox: TcxGridDBColumn;
    tvVolumeIsTaxable: TcxGridDBColumn;
    tvVolumeIsAddOn: TcxGridDBColumn;
    tvVolumeVendor: TcxGridDBColumn;
    tvVolumeVendorSku: TcxGridDBColumn;
    tvVolumeManufacturer: TcxGridDBColumn;
    lvRoll: TcxGridLevel;
    lvTile: TcxGridLevel;
    lvWood: TcxGridLevel;
    lvArea: TcxGridLevel;
    lvLinear: TcxGridLevel;
    lvCount: TcxGridLevel;
    lvGeneral: TcxGridLevel;
    lvVolume: TcxGridLevel;
    qryTileStone: TFDQuery;
    qryLinearStone: TFDQuery;
    qryCountStone: TFDQuery;
    qryGeneralStone: TFDQuery;
    qryVolumeStone: TFDQuery;
    qrySurfaceStone: TFDQuery;
    qryCutToSizeStone: TFDQuery;
    qryWallBaseStone: TFDQuery;
    DataSource1: TDataSource;
    DataSource2: TDataSource;
    DataSource3: TDataSource;
    DataSource4: TDataSource;
    DataSource5: TDataSource;
    dsSurface: TDataSource;
    dsCutToSize: TDataSource;
    dsWallBase: TDataSource;
    grdExportStone: TcxGrid;
    tvSurface: TcxGridDBTableView;
    tvSurfaceNoSKU: TcxGridDBColumn;
    tvSurfaceColor: TcxGridDBColumn;
    tvSurfacePath: TcxGridDBColumn;
    tvSurfaceType: TcxGridDBColumn;
    tvSurfaceDescription: TcxGridDBColumn;
    tvSurfaceTrade: TcxGridDBColumn;
    tvSurfaceUnit: TcxGridDBColumn;
    tvSurfaceWasteAddon: TcxGridDBColumn;
    tvSurfaceThickness: TcxGridDBColumn;
    tvSurfaceSalesPrice: TcxGridDBColumn;
    tvSurfaceCostPrice: TcxGridDBColumn;
    tvSurfaceBoxSalesPrice: TcxGridDBColumn;
    tvSurfaceBoxCostPrice: TcxGridDBColumn;
    tvSurfaceBoxName: TcxGridDBColumn;
    tvSurfaceUnitsperBox: TcxGridDBColumn;
    tvSurfaceSellByBox: TcxGridDBColumn;
    tvSurfaceIsTaxable: TcxGridDBColumn;
    tvSurfaceVendor: TcxGridDBColumn;
    tvSurfaceVendorSku: TcxGridDBColumn;
    tvSurfaceManufacturer: TcxGridDBColumn;
    cxGridDBTableView1: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    cxGridDBColumn5: TcxGridDBColumn;
    cxGridDBColumn6: TcxGridDBColumn;
    cxGridDBColumn7: TcxGridDBColumn;
    cxGridDBColumn8: TcxGridDBColumn;
    cxGridDBColumn9: TcxGridDBColumn;
    cxGridDBColumn10: TcxGridDBColumn;
    cxGridDBColumn11: TcxGridDBColumn;
    cxGridDBColumn12: TcxGridDBColumn;
    cxGridDBColumn13: TcxGridDBColumn;
    cxGridDBColumn14: TcxGridDBColumn;
    cxGridDBColumn15: TcxGridDBColumn;
    cxGridDBColumn16: TcxGridDBColumn;
    cxGridDBColumn17: TcxGridDBColumn;
    cxGridDBColumn18: TcxGridDBColumn;
    cxGridDBColumn19: TcxGridDBColumn;
    cxGridDBColumn20: TcxGridDBColumn;
    cxGridDBColumn21: TcxGridDBColumn;
    cxGridDBColumn22: TcxGridDBColumn;
    cxGridDBColumn23: TcxGridDBColumn;
    cxGridDBColumn24: TcxGridDBColumn;
    tvCuttoSize: TcxGridDBTableView;
    tvCuttoSizeNoSKU: TcxGridDBColumn;
    tvCuttoSizeColor: TcxGridDBColumn;
    tvCuttoSizePath: TcxGridDBColumn;
    tvCuttoSizeType: TcxGridDBColumn;
    tvCuttoSizeDescription: TcxGridDBColumn;
    tvCuttoSizeTrade: TcxGridDBColumn;
    tvCuttoSizeUnit: TcxGridDBColumn;
    tvCuttoSizeWasteAddon: TcxGridDBColumn;
    tvCuttoSizeThickness: TcxGridDBColumn;
    tvCuttoSizeSalesPrice: TcxGridDBColumn;
    tvCuttoSizeCostPrice: TcxGridDBColumn;
    tvCuttoSizeBoxSalesPrice: TcxGridDBColumn;
    tvCuttoSizeBoxCostPrice: TcxGridDBColumn;
    tvCuttoSizeBoxName: TcxGridDBColumn;
    tvCuttoSizeUnitsperBox: TcxGridDBColumn;
    tvCuttoSizeSellByBox: TcxGridDBColumn;
    tvCuttoSizeIsTaxable: TcxGridDBColumn;
    tvCuttoSizeVendor: TcxGridDBColumn;
    tvCuttoSizeVendorSku: TcxGridDBColumn;
    tvCuttoSizeManufacturer: TcxGridDBColumn;
    tvWallBase: TcxGridDBTableView;
    tvWallBaseNoSKU: TcxGridDBColumn;
    tvWallBaseColor: TcxGridDBColumn;
    tvWallBasePath: TcxGridDBColumn;
    tvWallBaseType: TcxGridDBColumn;
    tvWallBaseDescription: TcxGridDBColumn;
    tvWallBaseTrade: TcxGridDBColumn;
    tvWallBaseUnit: TcxGridDBColumn;
    tvWallBaseWasteAddon: TcxGridDBColumn;
    tvWallBaseThickness: TcxGridDBColumn;
    tvWallBaseHeight: TcxGridDBColumn;
    tvWallBasePieceLength: TcxGridDBColumn;
    tvWallBaseSalesPrice: TcxGridDBColumn;
    tvWallBaseCostPrice: TcxGridDBColumn;
    tvWallBaseBoxSalesPrice: TcxGridDBColumn;
    tvWallBaseBoxCostPrice: TcxGridDBColumn;
    tvWallBaseBoxName: TcxGridDBColumn;
    tvWallBaseUnitsperBox: TcxGridDBColumn;
    tvWallBaseSellByBox: TcxGridDBColumn;
    tvWallBaseIsTaxable: TcxGridDBColumn;
    tvWallBaseVendor: TcxGridDBColumn;
    tvWallBaseVendorSku: TcxGridDBColumn;
    tvWallBaseManufacturer: TcxGridDBColumn;
    cxGridDBTableView2: TcxGridDBTableView;
    cxGridDBColumn25: TcxGridDBColumn;
    cxGridDBColumn26: TcxGridDBColumn;
    cxGridDBColumn27: TcxGridDBColumn;
    cxGridDBColumn28: TcxGridDBColumn;
    cxGridDBColumn29: TcxGridDBColumn;
    cxGridDBColumn30: TcxGridDBColumn;
    cxGridDBColumn31: TcxGridDBColumn;
    cxGridDBColumn32: TcxGridDBColumn;
    cxGridDBColumn33: TcxGridDBColumn;
    cxGridDBColumn34: TcxGridDBColumn;
    cxGridDBColumn35: TcxGridDBColumn;
    cxGridDBColumn36: TcxGridDBColumn;
    cxGridDBColumn37: TcxGridDBColumn;
    cxGridDBColumn38: TcxGridDBColumn;
    cxGridDBColumn39: TcxGridDBColumn;
    cxGridDBColumn40: TcxGridDBColumn;
    cxGridDBColumn41: TcxGridDBColumn;
    cxGridDBColumn42: TcxGridDBColumn;
    cxGridDBColumn43: TcxGridDBColumn;
    cxGridDBColumn44: TcxGridDBColumn;
    cxGridDBTableView3: TcxGridDBTableView;
    cxGridDBColumn45: TcxGridDBColumn;
    cxGridDBColumn46: TcxGridDBColumn;
    cxGridDBColumn47: TcxGridDBColumn;
    cxGridDBColumn48: TcxGridDBColumn;
    cxGridDBColumn49: TcxGridDBColumn;
    cxGridDBColumn50: TcxGridDBColumn;
    cxGridDBColumn51: TcxGridDBColumn;
    cxGridDBColumn52: TcxGridDBColumn;
    cxGridDBColumn53: TcxGridDBColumn;
    cxGridDBColumn54: TcxGridDBColumn;
    cxGridDBColumn55: TcxGridDBColumn;
    cxGridDBColumn56: TcxGridDBColumn;
    cxGridDBColumn57: TcxGridDBColumn;
    cxGridDBColumn58: TcxGridDBColumn;
    cxGridDBColumn59: TcxGridDBColumn;
    cxGridDBColumn60: TcxGridDBColumn;
    cxGridDBColumn61: TcxGridDBColumn;
    cxGridDBColumn62: TcxGridDBColumn;
    cxGridDBColumn63: TcxGridDBColumn;
    cxGridDBColumn64: TcxGridDBColumn;
    cxGridDBTableView4: TcxGridDBTableView;
    cxGridDBColumn65: TcxGridDBColumn;
    cxGridDBColumn66: TcxGridDBColumn;
    cxGridDBColumn67: TcxGridDBColumn;
    cxGridDBColumn68: TcxGridDBColumn;
    cxGridDBColumn69: TcxGridDBColumn;
    cxGridDBColumn70: TcxGridDBColumn;
    cxGridDBColumn71: TcxGridDBColumn;
    cxGridDBColumn72: TcxGridDBColumn;
    tvGeneralThickness: TcxGridDBColumn;
    cxGridDBColumn73: TcxGridDBColumn;
    cxGridDBColumn74: TcxGridDBColumn;
    cxGridDBColumn75: TcxGridDBColumn;
    cxGridDBColumn76: TcxGridDBColumn;
    cxGridDBColumn77: TcxGridDBColumn;
    cxGridDBColumn78: TcxGridDBColumn;
    cxGridDBColumn79: TcxGridDBColumn;
    cxGridDBColumn80: TcxGridDBColumn;
    cxGridDBColumn81: TcxGridDBColumn;
    cxGridDBColumn82: TcxGridDBColumn;
    cxGridDBColumn83: TcxGridDBColumn;
    cxGridDBColumn84: TcxGridDBColumn;
    cxGridDBTableView5: TcxGridDBTableView;
    cxGridDBColumn85: TcxGridDBColumn;
    cxGridDBColumn86: TcxGridDBColumn;
    cxGridDBColumn87: TcxGridDBColumn;
    cxGridDBColumn88: TcxGridDBColumn;
    cxGridDBColumn89: TcxGridDBColumn;
    cxGridDBColumn90: TcxGridDBColumn;
    cxGridDBColumn91: TcxGridDBColumn;
    cxGridDBColumn92: TcxGridDBColumn;
    cxGridDBColumn93: TcxGridDBColumn;
    cxGridDBColumn94: TcxGridDBColumn;
    cxGridDBColumn95: TcxGridDBColumn;
    cxGridDBColumn96: TcxGridDBColumn;
    cxGridDBColumn97: TcxGridDBColumn;
    cxGridDBColumn98: TcxGridDBColumn;
    cxGridDBColumn99: TcxGridDBColumn;
    cxGridDBColumn100: TcxGridDBColumn;
    cxGridDBColumn101: TcxGridDBColumn;
    cxGridDBColumn102: TcxGridDBColumn;
    cxGridDBColumn103: TcxGridDBColumn;
    cxGridDBColumn104: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    cxGridLevel2: TcxGridLevel;
    cxGridLevel3: TcxGridLevel;
    cxGridLevel4: TcxGridLevel;
    cxGridLevel5: TcxGridLevel;
    lvSurface: TcxGridLevel;
    lvCuttoSize: TcxGridLevel;
    lvWallBase: TcxGridLevel;
    tvProductsClosedBy: TcxGridDBColumn;
    tvProductsClosedDate: TcxGridDBColumn;
    tvProductsClosedReason: TcxGridDBColumn;
    cbDebugMode: TCheckBox;
    cxStyleRepository1: TcxStyleRepository;
    cxStyle1: TcxStyle;
    tvProductsProductColor: TcxGridDBColumn;
    tvProductsCostExpiration: TcxGridDBColumn;
    ToolButton4: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    btnImport: TButton;
    ShowroomDesignation1: TMenuItem;
    tvProductsFinish: TcxGridDBColumn;
    tvProductsPriceGroup: TcxGridDBColumn;
    tvProductsDesignation: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvProductsDblClick(Sender: TObject);
    procedure tvProductsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvProductsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnNewClick(Sender: TObject);
    procedure btnExportExcelClick(Sender: TObject);
    procedure ype1Click(Sender: TObject);
    procedure MaterialType1Click(Sender: TObject);
    procedure Shape1Click(Sender: TObject);
    procedure rade1Click(Sender: TObject);
    procedure Manufacturer1Click(Sender: TObject);
    procedure UnitofMeasure1Click(Sender: TObject);
    procedure ShowroomRoom1Click(Sender: TObject);
    procedure ShowroomWall1Click(Sender: TObject);
    procedure ShowroomSection1Click(Sender: TObject);
    procedure ShowroomSlot1Click(Sender: TObject);
    procedure CalcMethod1Click(Sender: TObject);
    procedure btnExport8Click(Sender: TObject);
    procedure btnExportStoneTileClick(Sender: TObject);
    procedure cbDebugModeClick(Sender: TObject);
    procedure tvProductsColorStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvProductsColorGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure btnImportClick(Sender: TObject);
    procedure ShowroomDesignation1Click(Sender: TObject);

  private
    { Private declarations }
    procedure GetProducts;
    procedure EditLookups(const aTableName: String);
    procedure Export8ToExcel;
    procedure ExportStoneToExcel;
  public
    { Public declarations }
  end;

var
  frmMeasureSquareProducts: TfrmMeasureSquareProducts;

implementation

uses uGasBinder, udmMeasureSquareProducts, ufrmMeasureSquareProductsDEF,
    uGridOperations, ufrmLookups, ufrmExport8, ufrmExportStone, ufrmMaterialType,
    ufrmImport;

{$R *.dfm}

procedure TfrmMeasureSquareProducts.btnExport8Click(Sender: TObject);
//var
//  frmExport8: TfrmExport8;
begin
  inherited;
  Export8ToExcel;
//  frmExport8 := TfrmExport8.Create(Self);
//  try
//    frmExport8.ShowModal;
//  finally
//    frmExport8.Release;
//  end;
end;

procedure TfrmMeasureSquareProducts.btnExportExcelClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdProducts, False, True, True, 'xlsx');
  end;
end;

procedure TfrmMeasureSquareProducts.btnExportStoneTileClick(Sender: TObject);
//var
//  frmExportStone: TfrmExportStone;
begin
  inherited;
  ExportStoneToExcel;
//  frmExportStone := TfrmExportStone.Create(Self);
//  try
//    frmExportStone.ShowModal;
//  finally
//    frmExportStone.Release;
//  end;
end;

procedure TfrmMeasureSquareProducts.btnImportClick(Sender: TObject);
var
  frmImport : TfrmImport;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmImport := TfrmImport.Create(self);
  try
    frmImport.UserID := gasBinder.UserID;
    frmImport.ShowModal;
  finally
    frmImport.Release;
    GetProducts;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmMeasureSquareProducts.btnNewClick(Sender: TObject);
var
  frmMeasureSquareProductsDEF : TfrmMeasureSquareProductsDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmMeasureSquareProductsDEF := TfrmMeasureSquareProductsDEF.Create(self);
  try
    frmMeasureSquareProductsDEF.ProductID := 0;
    frmMeasureSquareProductsDEF.UserID := gasBinder.UserID;
    frmMeasureSquareProductsDEF.ShowModal;
  finally
    frmMeasureSquareProductsDEF.Release;
    GetProducts;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmMeasureSquareProducts.CalcMethod1Click(Sender: TObject);
begin
  inherited;
  EditLookups('MeasureSquareCalcMethod');
end;

procedure TfrmMeasureSquareProducts.cbDebugModeClick(Sender: TObject);
begin
  inherited;
  pnlExport.Visible := cbDebugMode.Checked
end;

procedure TfrmMeasureSquareProducts.EditLookups(const aTableName: String);
var
  frmLookups : TfrmLookups;
begin
  inherited;
  frmLookups := TfrmLookups.Create(Self);
  try
    frmLookups.TableName := aTableName;
    frmLookups.ShowModal;
  finally
    frmLookups.Release;
  end;
end;

procedure TfrmMeasureSquareProducts.Export8ToExcel;
var
  I: integer;
  DefaultPath: String;
  vExcel,
  vWorkBookRoll, vWorkBookTile, vWorkBookWood, vWorkBookArea,
  vWorkBookLinear, vWorkBookCount, vWorkBookGeneral, vWorkBookVolume,
  vWorkSheet,
  vSourceRange,
  vDestRange : OleVariant;
const
  xlOpenXMLWorkbook = $00000033;  // borrowed from Excel 2010 type lib import
begin
  DefaultPath := IncludeTrailingPathDelimiter(GetEnvironmentVariable('TMP'));
  for i := 0 to ComponentCount-1 do
  begin
    if (components[i] is TFDQuery) and (TFDQuery(components[i]).Tag = 1) then
    begin
      if TFDQuery(components[i]).Active = False then
        TFDQuery(components[i]).Active := True;
    end;
  end;

  for I := 0 to grdExport8.Levels.Count - 1 do
  begin
    grdExport8.ActiveLevel := grdExport8.Levels[i];
    ExportGridToXLSX(DefaultPath+grdExport8.Levels[i].Caption, grdExport8);
  end;

  if cbDebugMode.Checked then exit;

  vExcel := CreateOleObject('Excel.Application');
  vExcel.Visible := True;
  vExcel.DisplayAlerts := False;

  try
    vWorkBookVolume := vExcel.WorkBooks.Open(DefaultPath+'Volume.xlsx');
    vSourceRange := vWorkBookVolume.WorkSheets[1].UsedRange;
    {$region 'Volume Comments'}
    vSourceRange.Cells[1, 1].AddComment('VolumeProduct|FepID');
    vSourceRange.Cells[1, 2].AddComment('VolumeProduct|DisplayColor');
    vSourceRange.Cells[1, 3].AddComment('VolumeProduct|ProductPath');
    vSourceRange.Cells[1, 4].AddComment('VolumeProduct|ProductType');
    vSourceRange.Cells[1, 5].AddComment('VolumeProduct|FepDesc');
    vSourceRange.Cells[1, 6].AddComment('VolumeProduct|Trade');
    vSourceRange.Cells[1, 7].AddComment('VolumeProduct|Unit');
    vSourceRange.Cells[1, 8].AddComment('VolumeProduct|PreWasteAddon');
    vSourceRange.Cells[1, 9].AddComment('VolumeProduct|PreSalesPrice');
    vSourceRange.Cells[1, 10].AddComment('VolumeProduct|PreCostPrice');
    vSourceRange.Cells[1, 11].AddComment('VolumeProduct|PreBoxSalesPrice');
    vSourceRange.Cells[1, 12].AddComment('VolumeProduct|PreBoxCostPrice');
    vSourceRange.Cells[1, 13].AddComment('VolumeProduct|BoxName');
    vSourceRange.Cells[1, 14].AddComment('VolumeProduct|PreBoxUnitAmount');
    vSourceRange.Cells[1, 15].AddComment('VolumeProduct|SellByBox');
    vSourceRange.Cells[1, 16].AddComment('VolumeProduct|IsTaxable');
    vSourceRange.Cells[1, 17].AddComment('VolumeProduct|IsAddon');
    vSourceRange.Cells[1, 18].AddComment('VolumeProduct|Vendor');
    vSourceRange.Cells[1, 19].AddComment('VolumeProduct|VendorSku');
    vSourceRange.Cells[1, 20].AddComment('VolumeProduct|Manufacturer');
    {$endregion}

    vWorkBookVolume.SaveAs(FileName := DefaultPath + 'Result.xlsx', FileFormat:= xlOpenXMLWorkbook);

    vWorkBookGeneral := vExcel.WorkBooks.Open(DefaultPath+'General.xlsx');
    vSourceRange := vWorkBookGeneral.WorkSheets[1].UsedRange;
    vWorkSheet := vWorkBookVolume.WorkSheets.Add;
    vWorkSheet.Name := 'General';
    {$region 'General Comments'}
    vSourceRange.Cells[1, 1].AddComment('GeneralProduct|FepID');
    vSourceRange.Cells[1, 2].AddComment('GeneralProduct|DisplayColor');
    vSourceRange.Cells[1, 3].AddComment('GeneralProduct|ProductPath');
    vSourceRange.Cells[1, 4].AddComment('GeneralProduct|ProductType');
    vSourceRange.Cells[1, 5].AddComment('GeneralProduct|FepDesc');
    vSourceRange.Cells[1, 6].AddComment('GeneralProduct|Trade');
    vSourceRange.Cells[1, 7].AddComment('GeneralProduct|Unit');
    vSourceRange.Cells[1, 8].AddComment('GeneralProduct|PreWasteAddon');
    vSourceRange.Cells[1, 9].AddComment('GeneralProduct|PreSalesPrice');
    vSourceRange.Cells[1, 10].AddComment('GeneralProduct|PreCostPrice');
    vSourceRange.Cells[1, 11].AddComment('GeneralProduct|PreBoxSalesPrice');
    vSourceRange.Cells[1, 12].AddComment('GeneralProduct|PreBoxCostPrice');
    vSourceRange.Cells[1, 13].AddComment('GeneralProduct|BoxName');
    vSourceRange.Cells[1, 14].AddComment('GeneralProduct|PreBoxUnitAmount');
    vSourceRange.Cells[1, 15].AddComment('GeneralProduct|SellByBox');
    vSourceRange.Cells[1, 16].AddComment('GeneralProduct|IsTaxable');
    vSourceRange.Cells[1, 17].AddComment('GeneralProduct|IsAddon');
    vSourceRange.Cells[1, 18].AddComment('GeneralProduct|Vendor');
    vSourceRange.Cells[1, 19].AddComment('GeneralProduct|VendorSku');
    vSourceRange.Cells[1, 20].AddComment('GeneralProduct|Manufacturer');
    {$endregion}
    vDestRange := vWorkSheet.Range['A1', 'A1'];
    vSourceRange.Copy(vDestRange);
    vWorkBookGeneral.Close;
    vWorkBookVolume.SaveAs(FileName := DefaultPath + 'Result.xlsx', FileFormat:= xlOpenXMLWorkbook);

    vWorkBookCount := vExcel.WorkBooks.Open(DefaultPath+'Count.xlsx');
    vSourceRange := vWorkBookCount.WorkSheets[1].UsedRange;
    vWorkSheet := vWorkBookVolume.WorkSheets.Add;
    vWorkSheet.Name := 'Count';
    {$region 'Count Comments'}
    vSourceRange.Cells[1, 1].AddComment('CountProduct|FepID');
    vSourceRange.Cells[1, 2].AddComment('CountProduct|DisplayColor');
    vSourceRange.Cells[1, 3].AddComment('CountProduct|ProductPath');
    vSourceRange.Cells[1, 4].AddComment('CountProduct|ProductType');
    vSourceRange.Cells[1, 5].AddComment('CountProduct|FepDesc');
    vSourceRange.Cells[1, 6].AddComment('CountProduct|Trade');
    vSourceRange.Cells[1, 7].AddComment('CountProduct|Unit');
    vSourceRange.Cells[1, 8].AddComment('CountProduct|PreWasteAddon');
    vSourceRange.Cells[1, 9].AddComment('CountProduct|PreSalesPrice');
    vSourceRange.Cells[1, 10].AddComment('CountProduct|PreCostPrice');
    vSourceRange.Cells[1, 11].AddComment('CountProduct|PreBoxSalesPrice');
    vSourceRange.Cells[1, 12].AddComment('CountProduct|PreBoxCostPrice');
    vSourceRange.Cells[1, 13].AddComment('CountProduct|BoxName');
    vSourceRange.Cells[1, 14].AddComment('CountProduct|PreBoxUnitAmount');
    vSourceRange.Cells[1, 15].AddComment('CountProduct|SellByBox');
    vSourceRange.Cells[1, 16].AddComment('CountProduct|IsTaxable');
    vSourceRange.Cells[1, 17].AddComment('CountProduct|IsAddon');
    vSourceRange.Cells[1, 18].AddComment('CountProduct|Vendor');
    vSourceRange.Cells[1, 19].AddComment('CountProduct|VendorSku');
    vSourceRange.Cells[1, 20].AddComment('CountProduct|Manufacturer');
    {$endregion}
    vDestRange := vWorkSheet.Range['A1', 'A1'];
    vSourceRange.Copy(vDestRange);
    vWorkBookCount.Close;
    vWorkBookVolume.SaveAs(FileName := DefaultPath + 'Result.xlsx', FileFormat:= xlOpenXMLWorkbook);

    vWorkBookLinear := vExcel.WorkBooks.Open(DefaultPath+'Linear.xlsx');
    vSourceRange := vWorkBookLinear.WorkSheets[1].UsedRange;
    vWorkSheet := vWorkBookVolume.WorkSheets.Add;
    vWorkSheet.Name := 'Linear';
    {$region 'Linear Comments'}
    vSourceRange.Cells[1, 1].AddComment('LinearProduct|FepID');
    vSourceRange.Cells[1, 2].AddComment('LinearProduct|DisplayColor');
    vSourceRange.Cells[1, 3].AddComment('LinearProduct|ProductPath');
    vSourceRange.Cells[1, 4].AddComment('LinearProduct|ProductType');
    vSourceRange.Cells[1, 5].AddComment('LinearProduct|FepDesc');
    vSourceRange.Cells[1, 6].AddComment('LinearProduct|Trade');
    vSourceRange.Cells[1, 7].AddComment('LinearProduct|Unit');
    vSourceRange.Cells[1, 8].AddComment('LinearProduct|PreWasteAddon');
    vSourceRange.Cells[1, 9].AddComment('LinearProduct|PreWidth');
    vSourceRange.Cells[1, 10].AddComment('LinearProduct|PreSalesPrice');
    vSourceRange.Cells[1, 11].AddComment('LinearProduct|PreCostPrice');
    vSourceRange.Cells[1, 12].AddComment('LinearProduct|PreBoxSalesPrice');
    vSourceRange.Cells[1, 13].AddComment('LinearProduct|PreBoxCostPrice');
    vSourceRange.Cells[1, 14].AddComment('LinearProduct|BoxName');
    vSourceRange.Cells[1, 15].AddComment('LinearProduct|PreBoxUnitAmount');
    vSourceRange.Cells[1, 16].AddComment('LinearProduct|SellByBox');
    vSourceRange.Cells[1, 17].AddComment('LinearProduct|IsTaxable');
    vSourceRange.Cells[1, 18].AddComment('LinearProduct|IsAddon');
    vSourceRange.Cells[1, 19].AddComment('LinearProduct|Vendor');
    vSourceRange.Cells[1, 20].AddComment('LinearProduct|VendorSku');
    vSourceRange.Cells[1, 21].AddComment('LinearProduct|Manufacturer');
    {$endregion}

    vDestRange := vWorkSheet.Range['A1', 'A1'];
    vSourceRange.Copy(vDestRange);
    vWorkBookLinear.Close;
    vWorkBookVolume.SaveAs(FileName := DefaultPath + 'Result.xlsx', FileFormat:= xlOpenXMLWorkbook);

    vWorkBookArea := vExcel.WorkBooks.Open(DefaultPath+'Area.xlsx');
    vSourceRange := vWorkBookArea.WorkSheets[1].UsedRange;
    vWorkSheet := vWorkBookVolume.WorkSheets.Add;
    vWorkSheet.Name := 'Area';
    {$region 'Area Comments'}
    vSourceRange.Cells[1, 1].AddComment('AreaProduct|FepID');
    vSourceRange.Cells[1, 2].AddComment('AreaProduct|DisplayColor');
    vSourceRange.Cells[1, 3].AddComment('AreaProduct|ProductPath');
    vSourceRange.Cells[1, 4].AddComment('AreaProduct|ProductType');
    vSourceRange.Cells[1, 5].AddComment('AreaProduct|FepDesc');
    vSourceRange.Cells[1, 6].AddComment('AreaProduct|Trade');
    vSourceRange.Cells[1, 7].AddComment('AreaProduct|Unit');
    vSourceRange.Cells[1, 8].AddComment('AreaProduct|PreWasteAddon');
    vSourceRange.Cells[1, 9].AddComment('AreaProduct|PreSalesPrice');
    vSourceRange.Cells[1, 10].AddComment('AreaProduct|PreCostPrice');
    vSourceRange.Cells[1, 11].AddComment('AreaProduct|PreBoxSalesPrice');
    vSourceRange.Cells[1, 12].AddComment('AreaProduct|PreBoxCostPrice');
    vSourceRange.Cells[1, 13].AddComment('AreaProduct|BoxName');
    vSourceRange.Cells[1, 14].AddComment('AreaProduct|PreBoxUnitAmount');
    vSourceRange.Cells[1, 15].AddComment('AreaProduct|SellByBox');
    vSourceRange.Cells[1, 16].AddComment('AreaProduct|IsTaxable');
    vSourceRange.Cells[1, 17].AddComment('AreaProduct|IsAddon');
    vSourceRange.Cells[1, 18].AddComment('AreaProduct|Vendor');
    vSourceRange.Cells[1, 19].AddComment('AreaProduct|VendorSku');
    vSourceRange.Cells[1, 20].AddComment('AreaProduct|Manufacturer');
    {$endregion}
    vDestRange := vWorkSheet.Range['A1', 'A1'];
    vSourceRange.Copy(vDestRange);
    vWorkBookArea.Close;
    vWorkBookVolume.SaveAs(FileName := DefaultPath + 'Result.xlsx', FileFormat:= xlOpenXMLWorkbook);

    vWorkBookWood := vExcel.WorkBooks.Open(DefaultPath+'Wood.xlsx');
    vSourceRange := vWorkBookWood.WorkSheets[1].UsedRange;
    vWorkSheet := vWorkBookVolume.WorkSheets.Add;
    vWorkSheet.Name := 'Wood';
    {$region 'Wood Comments'}
    vSourceRange.Cells[1, 1].AddComment('PlankProduct|FepID');
    vSourceRange.Cells[1, 2].AddComment('PlankProduct|DisplayColor');
    vSourceRange.Cells[1, 3].AddComment('PlankProduct|ProductPath');
    vSourceRange.Cells[1, 4].AddComment('PlankProduct|ProductType');
    vSourceRange.Cells[1, 5].AddComment('PlankProduct|FepDesc');
    vSourceRange.Cells[1, 6].AddComment('PlankProduct|Trade');
    vSourceRange.Cells[1, 7].AddComment('PlankProduct|Unit');
    vSourceRange.Cells[1, 8].AddComment('PlankProduct|CalcMethod');
    vSourceRange.Cells[1, 9].AddComment('PlankProduct|PolyType');
    vSourceRange.Cells[1, 10].AddComment('PlankProduct|PreWasteAddon');
    vSourceRange.Cells[1, 11].AddComment('PlankProduct|PreWidth');
    vSourceRange.Cells[1, 12].AddComment('PlankProduct|PreLength');
    vSourceRange.Cells[1, 13].AddComment('PlankProduct|PreThickness');
    vSourceRange.Cells[1, 14].AddComment('PlankProduct|PreMaxLength');
    vSourceRange.Cells[1, 15].AddComment('PlankProduct|PreMinLength');
    vSourceRange.Cells[1, 16].AddComment('PlankProduct|PreSalesPrice');
    vSourceRange.Cells[1, 17].AddComment('PlankProduct|PreCostPrice');
    vSourceRange.Cells[1, 18].AddComment('PlankProduct|PreBoxSalesPrice');
    vSourceRange.Cells[1, 19].AddComment('PlankProduct|PreBoxCostPrice');
    vSourceRange.Cells[1, 20].AddComment('PlankProduct|BoxName');
    vSourceRange.Cells[1, 21].AddComment('PlankProduct|PreBoxUnitAmount');
    vSourceRange.Cells[1, 22].AddComment('PlankProduct|SellByBox');
    vSourceRange.Cells[1, 23].AddComment('PlankProduct|IsTaxable');
    vSourceRange.Cells[1, 24].AddComment('PlankProduct|Vendor');
    vSourceRange.Cells[1, 25].AddComment('PlankProduct|VendorSku');
    vSourceRange.Cells[1, 26].AddComment('PlankProduct|Manufacturer');
    {$endregion}
    vDestRange := vWorkSheet.Range['A1', 'A1'];
    vSourceRange.Copy(vDestRange);
    vWorkBookWood.Close;
    vWorkBookVolume.SaveAs(FileName := DefaultPath + 'Result.xlsx', FileFormat:= xlOpenXMLWorkbook);

    vWorkBookTile := vExcel.WorkBooks.Open(DefaultPath+'Tile.xlsx');
    vSourceRange := vWorkBookTile.WorkSheets[1].UsedRange;
    vWorkSheet := vWorkBookVolume.WorkSheets.Add;
    vWorkSheet.Name := 'Tile';
    {$region 'Tile Comments'}
    vSourceRange.Cells[1, 1].AddComment('TileProduct|FepID');
    vSourceRange.Cells[1, 2].AddComment('TileProduct|DisplayColor');
    vSourceRange.Cells[1, 3].AddComment('TileProduct|ProductPath');
    vSourceRange.Cells[1, 4].AddComment('TileProduct|ProductType');
    vSourceRange.Cells[1, 5].AddComment('TileProduct|FepDesc');
    vSourceRange.Cells[1, 6].AddComment('TileProduct|Trade');
    vSourceRange.Cells[1, 7].AddComment('TileProduct|Unit');
    vSourceRange.Cells[1, 8].AddComment('TileProduct|CalcMethod');
    vSourceRange.Cells[1, 9].AddComment('TileProduct|PolyType');
    vSourceRange.Cells[1, 10].AddComment('TileProduct|PreWasteAddon');
    vSourceRange.Cells[1, 11].AddComment('TileProduct|PreWidth');
    vSourceRange.Cells[1, 12].AddComment('TileProduct|PreLength');
    vSourceRange.Cells[1, 13].AddComment('TileProduct|PreThickness');
    vSourceRange.Cells[1, 14].AddComment('TileProduct|PreSalesPrice');
    vSourceRange.Cells[1, 15].AddComment('TileProduct|PreCostPrice');
    vSourceRange.Cells[1, 16].AddComment('TileProduct|PreBoxSalesPrice');
    vSourceRange.Cells[1, 17].AddComment('TileProduct|PreBoxCostPrice');
    vSourceRange.Cells[1, 18].AddComment('TileProduct|BoxName');
    vSourceRange.Cells[1, 19].AddComment('TileProduct|PreBoxUnitAmount');
    vSourceRange.Cells[1, 20].AddComment('TileProduct|SellByBox');
    vSourceRange.Cells[1, 21].AddComment('TileProduct|IsTaxable');
    vSourceRange.Cells[1, 22].AddComment('TileProduct|Vendor');
    vSourceRange.Cells[1, 23].AddComment('TileProduct|VendorSku');
    vSourceRange.Cells[1, 24].AddComment('TileProduct|Manufacturer');
    {$endregion}
    vDestRange := vWorkSheet.Range['A1', 'A1'];
    vSourceRange.Copy(vDestRange);
    vWorkBookTile.Close;
    vWorkBookVolume.SaveAs(FileName := DefaultPath + 'Result.xlsx', FileFormat:= xlOpenXMLWorkbook);

    vWorkBookRoll := vExcel.WorkBooks.Open(DefaultPath+'Roll.xlsx');
    vSourceRange := vWorkBookRoll.WorkSheets[1].UsedRange;
    vWorkSheet := vWorkBookVolume.WorkSheets.Add;
    vWorkSheet.Name := 'Roll';
    {$region 'Roll Comments'}
    vSourceRange.Cells[1, 1].AddComment('RollProduct|FepID');
    vSourceRange.Cells[1, 2].AddComment('RollProduct|DisplayColor');
    vSourceRange.Cells[1, 3].AddComment('RollProduct|ProductPath');
    vSourceRange.Cells[1, 4].AddComment('RollProduct|ProductType');
    vSourceRange.Cells[1, 5].AddComment('RollProduct|FepDesc');
    vSourceRange.Cells[1, 6].AddComment('RollProduct|Trade');
    vSourceRange.Cells[1, 7].AddComment('RollProduct|Unit');
    vSourceRange.Cells[1, 8].AddComment('RollProduct|PreWidth');
    vSourceRange.Cells[1, 9].AddComment('RollProduct|PreLength');
    vSourceRange.Cells[1, 10].AddComment('RollProduct|PreHoriRepeat');
    vSourceRange.Cells[1, 11].AddComment('RollProduct|PreHoriDrop');
    vSourceRange.Cells[1, 12].AddComment('RollProduct|PreVertRepeat');
    vSourceRange.Cells[1, 13].AddComment('RollProduct|PreVertDrop');
    vSourceRange.Cells[1, 14].AddComment('RollProduct|PreSalesPrice');
    vSourceRange.Cells[1, 15].AddComment('RollProduct|PreCostPrice');
    vSourceRange.Cells[1, 16].AddComment('RollProduct|PreBoxSalesPrice');
    vSourceRange.Cells[1, 17].AddComment('RollProduct|PreBoxCostPrice');
    vSourceRange.Cells[1, 18].AddComment('RollProduct|SellByBox');
    vSourceRange.Cells[1, 19].AddComment('RollProduct|IsTaxable');
    vSourceRange.Cells[1, 20].AddComment('RollProduct|Vendor');
    vSourceRange.Cells[1, 21].AddComment('RollProduct|VendorSku');
    vSourceRange.Cells[1, 22].AddComment('RollProduct|Manufacturer');
    {$endregion}

    vDestRange := vWorkSheet.Range['A1', 'A1'];
    vSourceRange.Copy(vDestRange);
    vWorkBookRoll.Close;
    vWorkBookVolume.SaveAs(FileName := DefaultPath + 'Result.xlsx', FileFormat:= xlOpenXMLWorkbook);

  finally
    vWorkBookRoll := UnAssigned;
    vWorkBookTile := UnAssigned;
    vWorkBookWood := UnAssigned;
    vWorkBookArea := UnAssigned;
    vWorkBookLinear := UnAssigned;
    vWorkBookCount := UnAssigned;
    vWorkBookGeneral := UnAssigned;
    vWorkBookVolume := UnAssigned;
    vExcel := UnAssigned;
  end;
end;

procedure TfrmMeasureSquareProducts.ExportStoneToExcel;
var
  I: integer;
  DefaultPath: String;
  vExcel,
  vWorkBookTile, vWorkBookLinear, vWorkBookCount, vWorkBookGeneral,
  vWorkBookVolume, vWorkBookSurface, vWorkBookCutToSize, vWorkBookWallBase,
  vWorkSheet,
  vSourceRange,
  vDestRange : OleVariant;
const
  xlOpenXMLWorkbook = $00000033;  // borrowed from Excel 2010 type lib import
begin
  DefaultPath := IncludeTrailingPathDelimiter(GetEnvironmentVariable('TMP'));
  for i := 0 to ComponentCount-1 do
  begin
    if (components[i] is TFDQuery) and (TFDQuery(components[i]).Tag = 1) then
    begin
      if TFDQuery(components[i]).Active = False then
        TFDQuery(components[i]).Active := True;
    end;
  end;

  for I := 0 to grdExport8.Levels.Count - 1 do
  begin
    grdExportStone.ActiveLevel := grdExportStone.Levels[i];
    ExportGridToXLSX(DefaultPath+grdExportStone.Levels[i].Caption, grdExportStone);
  end;

  if cbDebugMode.Checked then exit;

  vExcel := CreateOleObject('Excel.Application');
  vExcel.Visible := True;
  vExcel.DisplayAlerts := False;

  try
    vWorkBookWallBase := vExcel.WorkBooks.Open(DefaultPath+'WallBase.xlsx');
    vSourceRange := vWorkBookWallBase.WorkSheets[1].UsedRange;
    {$region 'Wall Base Comments'}
    vSourceRange.Cells[1, 1].AddComment('StoneWallBaseProduct|FepID');
    vSourceRange.Cells[1, 2].AddComment('StoneWallBaseProduct|DisplayColor');
    vSourceRange.Cells[1, 3].AddComment('StoneWallBaseProduct|ProductPath');
    vSourceRange.Cells[1, 4].AddComment('StoneWallBaseProduct|ProductType');
    vSourceRange.Cells[1, 5].AddComment('StoneWallBaseProduct|FepDesc');
    vSourceRange.Cells[1, 6].AddComment('StoneWallBaseProduct|Trade');
    vSourceRange.Cells[1, 7].AddComment('StoneWallBaseProduct|Unit');
    vSourceRange.Cells[1, 8].AddComment('StoneWallBaseProduct|PreWasteAddon');
    vSourceRange.Cells[1, 9].AddComment('StoneWallBaseProduct|PreThickness');
    vSourceRange.Cells[1, 10].AddComment('StoneWallBaseProduct|PreHeight');
    vSourceRange.Cells[1, 11].AddComment('StoneWallBaseProduct|PrePieceLength');
    vSourceRange.Cells[1, 12].AddComment('StoneWallBaseProduct|PreSalesPrice');
    vSourceRange.Cells[1, 13].AddComment('StoneWallBaseProduct|PreCostPrice');
    vSourceRange.Cells[1, 14].AddComment('StoneWallBaseProduct|PreBoxSalesPrice');
    vSourceRange.Cells[1, 15].AddComment('StoneWallBaseProduct|PreBoxCostPrice');
    vSourceRange.Cells[1, 16].AddComment('StoneWallBaseProduct|BoxName');
    vSourceRange.Cells[1, 17].AddComment('StoneWallBaseProduct|PreBoxUnitAmount');
    vSourceRange.Cells[1, 18].AddComment('StoneWallBaseProduct|SellByBox');
    vSourceRange.Cells[1, 19].AddComment('StoneWallBaseProduct|IsTaxable');
    vSourceRange.Cells[1, 20].AddComment('StoneWallBaseProduct|Vendor');
    vSourceRange.Cells[1, 21].AddComment('StoneWallBaseProduct|VendorSku');
    vSourceRange.Cells[1, 22].AddComment('StoneWallBaseProduct|Manufacturer');
    {$endregion}

    vWorkBookWallBase.SaveAs(FileName := DefaultPath + 'Result.xlsx', FileFormat:= xlOpenXMLWorkbook);

    vWorkBookCutToSize := vExcel.WorkBooks.Open(DefaultPath+'CutToSize.xlsx');
    vSourceRange := vWorkBookCutToSize.WorkSheets[1].UsedRange;
    vWorkSheet := vWorkBookWallBase.WorkSheets.Add;
    vWorkSheet.Name := 'Cut to Size';
    {$region 'Cut To Size Comments'}
    vSourceRange.Cells[1, 1].AddComment('StoneProduct|FepID');
    vSourceRange.Cells[1, 2].AddComment('StoneProduct|DisplayColor');
    vSourceRange.Cells[1, 3].AddComment('StoneProduct|ProductPath');
    vSourceRange.Cells[1, 4].AddComment('StoneProduct|ProductType');
    vSourceRange.Cells[1, 5].AddComment('StoneProduct|FepDesc');
    vSourceRange.Cells[1, 6].AddComment('StoneProduct|Trade');
    vSourceRange.Cells[1, 7].AddComment('StoneProduct|Unit');
    vSourceRange.Cells[1, 8].AddComment('StoneProduct|PreWasteAddon');
    vSourceRange.Cells[1, 9].AddComment('StoneProduct|PreThickness');
    vSourceRange.Cells[1, 10].AddComment('StoneProduct|PreSalesPrice');
    vSourceRange.Cells[1, 11].AddComment('StoneProduct|PreCostPrice');
    vSourceRange.Cells[1, 12].AddComment('StoneProduct|PreBoxSalesPrice');
    vSourceRange.Cells[1, 13].AddComment('StoneProduct|PreBoxCostPrice');
    vSourceRange.Cells[1, 14].AddComment('StoneProduct|BoxName');
    vSourceRange.Cells[1, 15].AddComment('StoneProduct|PreBoxUnitAmount');
    vSourceRange.Cells[1, 16].AddComment('StoneProduct|SellByBox');
    vSourceRange.Cells[1, 17].AddComment('StoneProduct|IsTaxable');
    vSourceRange.Cells[1, 18].AddComment('StoneProduct|Vendor');
    vSourceRange.Cells[1, 19].AddComment('StoneProduct|VendorSku');
    vSourceRange.Cells[1, 20].AddComment('StoneProduct|Manufacturer');
    {$endregion}
    vDestRange := vWorkSheet.Range['A1', 'A1'];
    vSourceRange.Copy(vDestRange);
    vWorkBookCutToSize.Close;
    vWorkBookWallBase.SaveAs(FileName := DefaultPath + 'Result.xlsx', FileFormat:= xlOpenXMLWorkbook);

    vWorkBookSurface := vExcel.WorkBooks.Open(DefaultPath+'Surface.xlsx');
    vSourceRange := vWorkBookSurface.WorkSheets[1].UsedRange;
    vWorkSheet := vWorkBookWallBase.WorkSheets.Add;
    vWorkSheet.Name := 'Surface';
    {$region 'Surface Comments'}
    vSourceRange.Cells[1, 1].AddComment('SurfaceProduct|FepID');
    vSourceRange.Cells[1, 2].AddComment('SurfaceProduct|DisplayColor');
    vSourceRange.Cells[1, 3].AddComment('SurfaceProduct|ProductPath');
    vSourceRange.Cells[1, 4].AddComment('SurfaceProduct|ProductType');
    vSourceRange.Cells[1, 5].AddComment('SurfaceProduct|FepDesc');
    vSourceRange.Cells[1, 6].AddComment('SurfaceProduct|Trade');
    vSourceRange.Cells[1, 7].AddComment('SurfaceProduct|Unit');
    vSourceRange.Cells[1, 8].AddComment('SurfaceProduct|PreWasteAddon');
    vSourceRange.Cells[1, 9].AddComment('SurfaceProduct|PreThickness');
    vSourceRange.Cells[1, 10].AddComment('SurfaceProduct|PreSalesPrice');
    vSourceRange.Cells[1, 11].AddComment('SurfaceProduct|PreCostPrice');
    vSourceRange.Cells[1, 12].AddComment('SurfaceProduct|PreBoxSalesPrice');
    vSourceRange.Cells[1, 13].AddComment('SurfaceProduct|PreBoxCostPrice');
    vSourceRange.Cells[1, 14].AddComment('SurfaceProduct|BoxName');
    vSourceRange.Cells[1, 15].AddComment('SurfaceProduct|PreBoxUnitAmount');
    vSourceRange.Cells[1, 16].AddComment('SurfaceProduct|SellByBox');
    vSourceRange.Cells[1, 17].AddComment('SurfaceProduct|IsTaxable');
    vSourceRange.Cells[1, 18].AddComment('SurfaceProduct|Vendor');
    vSourceRange.Cells[1, 19].AddComment('SurfaceProduct|VendorSku');
    vSourceRange.Cells[1, 20].AddComment('SurfaceProduct|Manufacturer');
    {$endregion}
    vDestRange := vWorkSheet.Range['A1', 'A1'];
    vSourceRange.Copy(vDestRange);
    vWorkBookSurface.Close;
    vWorkBookWallBase.SaveAs(FileName := DefaultPath + 'Result.xlsx', FileFormat:= xlOpenXMLWorkbook);

    vWorkBookVolume := vExcel.WorkBooks.Open(DefaultPath+'Volume.xlsx');
    vSourceRange := vWorkBookVolume.WorkSheets[1].UsedRange;
    vWorkSheet := vWorkBookWallBase.WorkSheets.Add;
    vWorkSheet.Name := 'Volume';
    {$region 'Volume Comments'}
    vSourceRange.Cells[1, 1].AddComment('VolumeProduct|FepID');
    vSourceRange.Cells[1, 2].AddComment('VolumeProduct|DisplayColor');
    vSourceRange.Cells[1, 3].AddComment('VolumeProduct|ProductPath');
    vSourceRange.Cells[1, 4].AddComment('VolumeProduct|ProductType');
    vSourceRange.Cells[1, 5].AddComment('VolumeProduct|FepDesc');
    vSourceRange.Cells[1, 6].AddComment('VolumeProduct|Trade');
    vSourceRange.Cells[1, 7].AddComment('VolumeProduct|Unit');
    vSourceRange.Cells[1, 8].AddComment('VolumeProduct|PreWasteAddon');
    vSourceRange.Cells[1, 9].AddComment('VolumeProduct|PreSalesPrice');
    vSourceRange.Cells[1, 10].AddComment('VolumeProduct|PreCostPrice');
    vSourceRange.Cells[1, 11].AddComment('VolumeProduct|PreBoxSalesPrice');
    vSourceRange.Cells[1, 12].AddComment('VolumeProduct|PreBoxCostPrice');
    vSourceRange.Cells[1, 13].AddComment('VolumeProduct|BoxName');
    vSourceRange.Cells[1, 14].AddComment('VolumeProduct|PreBoxUnitAmount');
    vSourceRange.Cells[1, 15].AddComment('VolumeProduct|SellByBox');
    vSourceRange.Cells[1, 16].AddComment('VolumeProduct|IsTaxable');
    vSourceRange.Cells[1, 17].AddComment('VolumeProduct|IsAddon');
    vSourceRange.Cells[1, 18].AddComment('VolumeProduct|Vendor');
    vSourceRange.Cells[1, 19].AddComment('VolumeProduct|VendorSku');
    vSourceRange.Cells[1, 20].AddComment('VolumeProduct|Manufacturer');
    {$endregion}

    vDestRange := vWorkSheet.Range['A1', 'A1'];
    vSourceRange.Copy(vDestRange);
    vWorkBookVolume.Close;
    vWorkBookWallBase.SaveAs(FileName := DefaultPath + 'Result.xlsx', FileFormat:= xlOpenXMLWorkbook);

    vWorkBookGeneral := vExcel.WorkBooks.Open(DefaultPath+'General.xlsx');
    vSourceRange := vWorkBookGeneral.WorkSheets[1].UsedRange;
    vWorkSheet := vWorkBookWallBase.WorkSheets.Add;
    vWorkSheet.Name := 'General';
    {$region 'General Comments'}
    vSourceRange.Cells[1, 1].AddComment('GeneralProduct|FepID');
    vSourceRange.Cells[1, 2].AddComment('GeneralProduct|DisplayColor');
    vSourceRange.Cells[1, 3].AddComment('GeneralProduct|ProductPath');
    vSourceRange.Cells[1, 4].AddComment('GeneralProduct|ProductType');
    vSourceRange.Cells[1, 5].AddComment('GeneralProduct|FepDesc');
    vSourceRange.Cells[1, 6].AddComment('GeneralProduct|Trade');
    vSourceRange.Cells[1, 7].AddComment('GeneralProduct|Unit');
    vSourceRange.Cells[1, 8].AddComment('GeneralProduct|PreWasteAddon');
    vSourceRange.Cells[1, 9].AddComment('GeneralProduct|PreThickness');
    vSourceRange.Cells[1, 10].AddComment('GeneralProduct|PreSalesPrice');
    vSourceRange.Cells[1, 11].AddComment('GeneralProduct|PreCostPrice');
    vSourceRange.Cells[1, 12].AddComment('GeneralProduct|PreBoxSalesPrice');
    vSourceRange.Cells[1, 13].AddComment('GeneralProduct|PreBoxCostPrice');
    vSourceRange.Cells[1, 14].AddComment('GeneralProduct|BoxName');
    vSourceRange.Cells[1, 15].AddComment('GeneralProduct|PreBoxUnitAmount');
    vSourceRange.Cells[1, 16].AddComment('GeneralProduct|SellByBox');
    vSourceRange.Cells[1, 17].AddComment('GeneralProduct|IsTaxable');
    vSourceRange.Cells[1, 18].AddComment('GeneralProduct|IsAddon');
    vSourceRange.Cells[1, 19].AddComment('GeneralProduct|Vendor');
    vSourceRange.Cells[1, 20].AddComment('GeneralProduct|VendorSku');
    vSourceRange.Cells[1, 21].AddComment('GeneralProduct|Manufacturer');
    {$endregion}
    vDestRange := vWorkSheet.Range['A1', 'A1'];
    vSourceRange.Copy(vDestRange);
    vWorkBookGeneral.Close;
    vWorkBookWallBase.SaveAs(FileName := DefaultPath + 'Result.xlsx', FileFormat:= xlOpenXMLWorkbook);

    vWorkBookCount := vExcel.WorkBooks.Open(DefaultPath+'Count.xlsx');
    vSourceRange := vWorkBookCount.WorkSheets[1].UsedRange;
    vWorkSheet := vWorkBookWallBase.WorkSheets.Add;
    vWorkSheet.Name := 'Count';
    {$region 'Count Comments'}
    vSourceRange.Cells[1, 1].AddComment('CountProduct|FepID');
    vSourceRange.Cells[1, 2].AddComment('CountProduct|DisplayColor');
    vSourceRange.Cells[1, 3].AddComment('CountProduct|ProductPath');
    vSourceRange.Cells[1, 4].AddComment('CountProduct|ProductType');
    vSourceRange.Cells[1, 5].AddComment('CountProduct|FepDesc');
    vSourceRange.Cells[1, 6].AddComment('CountProduct|Trade');
    vSourceRange.Cells[1, 7].AddComment('CountProduct|Unit');
    vSourceRange.Cells[1, 8].AddComment('CountProduct|PreWasteAddon');
    vSourceRange.Cells[1, 9].AddComment('CountProduct|PreSalesPrice');
    vSourceRange.Cells[1, 10].AddComment('CountProduct|PreCostPrice');
    vSourceRange.Cells[1, 11].AddComment('CountProduct|PreBoxSalesPrice');
    vSourceRange.Cells[1, 12].AddComment('CountProduct|PreBoxCostPrice');
    vSourceRange.Cells[1, 13].AddComment('CountProduct|BoxName');
    vSourceRange.Cells[1, 14].AddComment('CountProduct|PreBoxUnitAmount');
    vSourceRange.Cells[1, 15].AddComment('CountProduct|SellByBox');
    vSourceRange.Cells[1, 16].AddComment('CountProduct|IsTaxable');
    vSourceRange.Cells[1, 17].AddComment('CountProduct|IsAddon');
    vSourceRange.Cells[1, 18].AddComment('CountProduct|Vendor');
    vSourceRange.Cells[1, 19].AddComment('CountProduct|VendorSku');
    vSourceRange.Cells[1, 20].AddComment('CountProduct|Manufacturer');
    {$endregion}
    vDestRange := vWorkSheet.Range['A1', 'A1'];
    vSourceRange.Copy(vDestRange);
    vWorkBookCount.Close;
    vWorkBookWallBase.SaveAs(FileName := DefaultPath + 'Result.xlsx', FileFormat:= xlOpenXMLWorkbook);

    vWorkBookLinear := vExcel.WorkBooks.Open(DefaultPath+'Linear.xlsx');
    vSourceRange := vWorkBookLinear.WorkSheets[1].UsedRange;
    vWorkSheet := vWorkBookWallBase.WorkSheets.Add;
    vWorkSheet.Name := 'Linear';
    {$region 'Linear Comments'}
    vSourceRange.Cells[1, 1].AddComment('LinearProduct|FepID');
    vSourceRange.Cells[1, 2].AddComment('LinearProduct|DisplayColor');
    vSourceRange.Cells[1, 3].AddComment('LinearProduct|ProductPath');
    vSourceRange.Cells[1, 4].AddComment('LinearProduct|ProductType');
    vSourceRange.Cells[1, 5].AddComment('LinearProduct|FepDesc');
    vSourceRange.Cells[1, 6].AddComment('LinearProduct|Trade');
    vSourceRange.Cells[1, 7].AddComment('LinearProduct|Unit');
    vSourceRange.Cells[1, 8].AddComment('LinearProduct|PreWasteAddon');
    vSourceRange.Cells[1, 9].AddComment('LinearProduct|PreSalesPrice');
    vSourceRange.Cells[1, 10].AddComment('LinearProduct|PreCostPrice');
    vSourceRange.Cells[1, 11].AddComment('LinearProduct|PreBoxSalesPrice');
    vSourceRange.Cells[1, 12].AddComment('LinearProduct|PreBoxCostPrice');
    vSourceRange.Cells[1, 13].AddComment('LinearProduct|BoxName');
    vSourceRange.Cells[1, 14].AddComment('LinearProduct|PreBoxUnitAmount');
    vSourceRange.Cells[1, 15].AddComment('LinearProduct|SellByBox');
    vSourceRange.Cells[1, 16].AddComment('LinearProduct|IsTaxable');
    vSourceRange.Cells[1, 17].AddComment('LinearProduct|IsAddon');
    vSourceRange.Cells[1, 18].AddComment('LinearProduct|Vendor');
    vSourceRange.Cells[1, 19].AddComment('LinearProduct|VendorSku');
    vSourceRange.Cells[1, 20].AddComment('LinearProduct|Manufacturer');
    {$endregion}
    vDestRange := vWorkSheet.Range['A1', 'A1'];
    vSourceRange.Copy(vDestRange);
    vWorkBookLinear.Close;
    vWorkBookWallBase.SaveAs(FileName := DefaultPath + 'Result.xlsx', FileFormat:= xlOpenXMLWorkbook);

    vWorkBookTile := vExcel.WorkBooks.Open(DefaultPath+'Tile.xlsx');
    vSourceRange := vWorkBookTile.WorkSheets[1].UsedRange;
    vWorkSheet := vWorkBookWallBase.WorkSheets.Add;
    vWorkSheet.Name := 'Tile';
    {$region 'Tile Comments'}
    vSourceRange.Cells[1, 1].AddComment('TileProduct|FepID');
    vSourceRange.Cells[1, 2].AddComment('TileProduct|DisplayColor');
    vSourceRange.Cells[1, 3].AddComment('TileProduct|ProductPath');
    vSourceRange.Cells[1, 4].AddComment('TileProduct|ProductType');
    vSourceRange.Cells[1, 5].AddComment('TileProduct|FepDesc');
    vSourceRange.Cells[1, 6].AddComment('TileProduct|Trade');
    vSourceRange.Cells[1, 7].AddComment('TileProduct|Unit');
    vSourceRange.Cells[1, 8].AddComment('TileProduct|CalcMethod');
    vSourceRange.Cells[1, 9].AddComment('TileProduct|PolyType');
    vSourceRange.Cells[1, 10].AddComment('TileProduct|PreWasteAddon');
    vSourceRange.Cells[1, 11].AddComment('TileProduct|PreWidth');
    vSourceRange.Cells[1, 12].AddComment('TileProduct|PreLength');
    vSourceRange.Cells[1, 13].AddComment('TileProduct|PreThickness');
    vSourceRange.Cells[1, 14].AddComment('TileProduct|PreSalesPrice');
    vSourceRange.Cells[1, 15].AddComment('TileProduct|PreCostPrice');
    vSourceRange.Cells[1, 16].AddComment('TileProduct|PreBoxSalesPrice');
    vSourceRange.Cells[1, 17].AddComment('TileProduct|PreBoxCostPrice');
    vSourceRange.Cells[1, 18].AddComment('TileProduct|BoxName');
    vSourceRange.Cells[1, 19].AddComment('TileProduct|PreBoxUnitAmount');
    vSourceRange.Cells[1, 20].AddComment('TileProduct|SellByBox');
    vSourceRange.Cells[1, 21].AddComment('TileProduct|IsTaxable');
    vSourceRange.Cells[1, 22].AddComment('TileProduct|Vendor');
    vSourceRange.Cells[1, 23].AddComment('TileProduct|VendorSku');
    vSourceRange.Cells[1, 24].AddComment('TileProduct|Manufacturer');
    {$endregion}

    vDestRange := vWorkSheet.Range['A1', 'A1'];
    vSourceRange.Copy(vDestRange);
    vWorkBookTile.Close;
    vWorkBookWallBase.SaveAs(FileName := DefaultPath + 'Result.xlsx', FileFormat:= xlOpenXMLWorkbook);

  finally
    vWorkBookWallBase := UnAssigned;
    vWorkBookTile := UnAssigned;
    vWorkBookCutToSize := UnAssigned;
    vWorkBookSurface := UnAssigned;
    vWorkBookLinear := UnAssigned;
    vWorkBookCount := UnAssigned;
    vWorkBookGeneral := UnAssigned;
    vWorkBookWallBase := UnAssigned;
    vExcel := UnAssigned;
  end;
end;

procedure TfrmMeasureSquareProducts.FormCreate(Sender: TObject);
begin
  FormRev := '1.0q';
  inherited;
end;

procedure TfrmMeasureSquareProducts.FormShow(Sender: TObject);
begin
  inherited;
  cbDebugMode.Visible := gasBinder.UserID = 'DavidT';
  tvProducts.DataController.Filter.BeginUpdate;
  try
    tvProducts.DataController.Filter.Root.Clear;
    tvProducts.DataController.Filter.Root.AddItem(tvProductsClosedDate, foLike, '', 'blank');
  finally
    tvProducts.DataController.Filter.Active := True;
    tvProducts.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvProducts);
  GetProducts;
end;

procedure TfrmMeasureSquareProducts.GetProducts;
begin
  qryProducts.Close;
  qryProducts.Open;

  tvProducts.DataController.Groups.FullExpand
end;

procedure TfrmMeasureSquareProducts.Manufacturer1Click(Sender: TObject);
begin
  inherited;
  EditLookups('MeasureSquareManufacturer');
end;

procedure TfrmMeasureSquareProducts.MaterialType1Click(Sender: TObject);
var
  frmMaterialType: TfrmMaterialType;
begin
  inherited;
  frmMaterialType := TfrmMaterialType.Create(Self);
  try
    frmMaterialType.ShowModal;
  finally
    frmMaterialType.Release;
  end;
end;

procedure TfrmMeasureSquareProducts.rade1Click(Sender: TObject);
begin
  inherited;
  EditLookups('MeasureSquareTrade');
end;

procedure TfrmMeasureSquareProducts.Shape1Click(Sender: TObject);
begin
  inherited;
  EditLookups('MeasureSquareShape');
end;

procedure TfrmMeasureSquareProducts.ShowroomDesignation1Click(Sender: TObject);
begin
  inherited;
  EditLookups('ShowroomDesignation');
end;

procedure TfrmMeasureSquareProducts.ShowroomRoom1Click(Sender: TObject);
begin
  inherited;
  EditLookups('ShowroomRoom');
end;

procedure TfrmMeasureSquareProducts.ShowroomSection1Click(Sender: TObject);
begin
  inherited;
  EditLookups('ShowroomSection');
end;

procedure TfrmMeasureSquareProducts.ShowroomSlot1Click(Sender: TObject);
begin
  inherited;
  EditLookups('ShowroomSlot');
end;

procedure TfrmMeasureSquareProducts.ShowroomWall1Click(Sender: TObject);
begin
  inherited;
  EditLookups('ShowroomWall');
end;

procedure TfrmMeasureSquareProducts.tvProductsColorGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  AText := '';
end;

procedure TfrmMeasureSquareProducts.tvProductsColorStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  inherited;
  if Length(VarToStr(ARecord.Values[Aitem.Index])) = 0 then exit;
  cxStyle1.Color := StrTointDef(VarToStr(ARecord.Values[Aitem.Index]),0);
  AStyle := cxStyle1;
end;

procedure TfrmMeasureSquareProducts.tvProductsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmMeasureSquareProducts.tvProductsDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID: String;
  frmMeasureSquareProductsDEF : TfrmMeasureSquareProductsDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  iRecordID := tvProducts.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvProducts.DataController.GetValue(iRecordID, tvProductsID.Index));

  frmMeasureSquareProductsDEF := TfrmMeasureSquareProductsDEF.Create(self);
  try
    frmMeasureSquareProductsDEF.ProductID := StrToIntDef(sID,0);
    frmMeasureSquareProductsDEF.UserID := gasBinder.UserID;
    frmMeasureSquareProductsDEF.ShowModal;
  finally
    frmMeasureSquareProductsDEF.Release;
    GetProducts;
    tvProducts.DataController.Search.Locate(tvProductsID.Index, sID);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmMeasureSquareProducts.tvProductsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmMeasureSquareProducts.UnitofMeasure1Click(Sender: TObject);
begin
  inherited;
  EditLookups('MeasureSquareUOM');
end;

procedure TfrmMeasureSquareProducts.ype1Click(Sender: TObject);
begin
  inherited;
  EditLookups('MeasureSquareType');
end;

end.




