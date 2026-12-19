unit ufrmExportStone;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxTextEdit, Vcl.StdCtrls,
  Vcl.ExtCtrls, dxSpreadSheetCore, dxSpreadSheetCoreHistory,
  dxSpreadSheetConditionalFormatting, dxSpreadSheetConditionalFormattingRules,
  dxSpreadSheetClasses, dxSpreadSheetContainers, dxSpreadSheetFormulas,
  dxSpreadSheetHyperlinks, dxSpreadSheetFunctions, dxSpreadSheetGraphics,
  dxSpreadSheetPrinting, dxSpreadSheetTypes, dxSpreadSheetUtils, dxBarBuiltInMenu,
  dxSpreadSheet, cxGridExportLink, System.Types, ComObj, cxCurrencyEdit;

type
  TfrmExportStone = class(TForm)
    tvSurface: TcxGridDBTableView;
    lvSurface: TcxGridLevel;
    grdExportStone: TcxGrid;
    lvTile: TcxGridLevel;
    lvCuttoSize: TcxGridLevel;
    lvWallBase: TcxGridLevel;
    lvLinear: TcxGridLevel;
    lvCount: TcxGridLevel;
    lvGeneral: TcxGridLevel;
    lvVolume: TcxGridLevel;
    tvTile: TcxGridDBTableView;
    tvCuttoSize: TcxGridDBTableView;
    tvWallBase: TcxGridDBTableView;
    tvLinear: TcxGridDBTableView;
    tvCount: TcxGridDBTableView;
    tvGeneral: TcxGridDBTableView;
    tvVolume: TcxGridDBTableView;
    qrySurfaceStone: TFDQuery;
    dsSurface: TDataSource;
    qryTileStone: TFDQuery;
    dsTile: TDataSource;
    qryCutToSizeStone: TFDQuery;
    dsCutToSize: TDataSource;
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
    qryWallBaseStone: TFDQuery;
    dsWallBase: TDataSource;
    qryLinearStone: TFDQuery;
    dsLinear: TDataSource;
    tvLinearNoSKU: TcxGridDBColumn;
    tvLinearColor: TcxGridDBColumn;
    tvLinearPath: TcxGridDBColumn;
    tvLinearType: TcxGridDBColumn;
    tvLinearDescription: TcxGridDBColumn;
    tvLinearTrade: TcxGridDBColumn;
    tvLinearUnit: TcxGridDBColumn;
    tvLinearWasteAddon: TcxGridDBColumn;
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
    qryCountStone: TFDQuery;
    dsCount: TDataSource;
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
    qryGeneralStone: TFDQuery;
    dsGeneral: TDataSource;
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
    qryVolumeStone: TFDQuery;
    dsVolume: TDataSource;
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
    tvGeneralThickness: TcxGridDBColumn;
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
    procedure FormShow(Sender: TObject);
  private
    DefaultPath: String;
    procedure ExportToExcel;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmExportStone: TfrmExportStone;

implementation

{$R *.dfm}

uses udmMeasureSquareProducts;

procedure TfrmExportStone.ExportToExcel;
var
  I: integer;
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

  for I := 0 to grdExportStone.Levels.Count - 1 do
  begin
    grdExportStone.ActiveLevel := grdExportStone.Levels[i];
    ExportGridToXLSX(DefaultPath+grdExportStone.Levels[i].Caption, grdExportStone);
  end;

  vExcel := CreateOleObject('Excel.Application');
  vExcel.Visible := True;
  vExcel.DisplayAlerts := False;
  try
    vWorkBookVolume := vExcel.WorkBooks.Open(DefaultPath+'Volume.xlsx');
    vWorkBookVolume.SaveAs(FileName := DefaultPath+'' + 'Result.xlsx', FileFormat:= xlOpenXMLWorkbook);

    vWorkBookGeneral := vExcel.WorkBooks.Open(DefaultPath+'General.xlsx');
    vSourceRange := vWorkBookGeneral.WorkSheets[1].UsedRange;
    vWorkSheet := vWorkBookVolume.WorkSheets.Add;
    vWorkSheet.Name := 'General';
    vDestRange := vWorkSheet.Range['A1', 'A1'];
    vSourceRange.Copy(vDestRange);
    vWorkBookGeneral.Close;
    vWorkBookVolume.SaveAs(FileName := DefaultPath+'Result.xlsx', FileFormat:= xlOpenXMLWorkbook);

    vWorkBookCount := vExcel.WorkBooks.Open(DefaultPath+'Count.xlsx');
    vSourceRange := vWorkBookCount.WorkSheets[1].UsedRange;
    vWorkSheet := vWorkBookVolume.WorkSheets.Add;
    vWorkSheet.Name := 'Count';
    vDestRange := vWorkSheet.Range['A1', 'A1'];
    vSourceRange.Copy(vDestRange);
    vWorkBookCount.Close;
    vWorkBookVolume.SaveAs(FileName := DefaultPath+'Result.xlsx', FileFormat:= xlOpenXMLWorkbook);

    vWorkBookLinear := vExcel.WorkBooks.Open(DefaultPath+'Linear.xlsx');
    vSourceRange := vWorkBookLinear.WorkSheets[1].UsedRange;
    vWorkSheet := vWorkBookVolume.WorkSheets.Add;
    vWorkSheet.Name := 'Linear';
    vDestRange := vWorkSheet.Range['A1', 'A1'];
    vSourceRange.Copy(vDestRange);
    vWorkBookLinear.Close;
    vWorkBookVolume.SaveAs(FileName := DefaultPath+'Result.xlsx', FileFormat:= xlOpenXMLWorkbook);

    vWorkBookArea := vExcel.WorkBooks.Open(DefaultPath+'Area.xlsx');
    vSourceRange := vWorkBookArea.WorkSheets[1].UsedRange;
    vWorkSheet := vWorkBookVolume.WorkSheets.Add;
    vWorkSheet.Name := 'Area';
    vDestRange := vWorkSheet.Range['A1', 'A1'];
    vSourceRange.Copy(vDestRange);
    vWorkBookArea.Close;
    vWorkBookVolume.SaveAs(FileName := DefaultPath+'Result.xlsx', FileFormat:= xlOpenXMLWorkbook);

    vWorkBookWood := vExcel.WorkBooks.Open(DefaultPath+'Wood.xlsx');
    vSourceRange := vWorkBookWood.WorkSheets[1].UsedRange;
    vWorkSheet := vWorkBookVolume.WorkSheets.Add;
    vWorkSheet.Name := 'Wood';
    vDestRange := vWorkSheet.Range['A1', 'A1'];
    vSourceRange.Copy(vDestRange);
    vWorkBookWood.Close;
    vWorkBookVolume.SaveAs(FileName := DefaultPath+'Result.xlsx', FileFormat:= xlOpenXMLWorkbook);

    vWorkBookTile := vExcel.WorkBooks.Open(DefaultPath+'Tile.xlsx');
    vSourceRange := vWorkBookTile.WorkSheets[1].UsedRange;
    vWorkSheet := vWorkBookVolume.WorkSheets.Add;
    vWorkSheet.Name := 'Tile';
    vDestRange := vWorkSheet.Range['A1', 'A1'];
    vSourceRange.Copy(vDestRange);
    vWorkBookTile.Close;
    vWorkBookVolume.SaveAs(FileName := DefaultPath+'Result.xlsx', FileFormat:= xlOpenXMLWorkbook);

    vWorkBookRoll := vExcel.WorkBooks.Open(DefaultPath+'Roll.xlsx');
    vSourceRange := vWorkBookRoll.WorkSheets[1].UsedRange;
    vWorkSheet := vWorkBookVolume.WorkSheets.Add;
    vWorkSheet.Name := 'Roll';
    vDestRange := vWorkSheet.Range['A1', 'A1'];
    vSourceRange.Copy(vDestRange);
    vWorkBookRoll.Close;
    vWorkBookVolume.SaveAs(FileName := DefaultPath+'Result.xlsx', FileFormat:= xlOpenXMLWorkbook);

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

procedure TfrmExportStone.FormShow(Sender: TObject);
var
  i: Integer;
begin
  for i := 0 to ComponentCount-1 do
  begin
    if (components[i] is TFDQuery) then
    begin
      if TFDQuery(components[i]).Active = False then
        TFDQuery(components[i]).Active := True;
    end;
  end;
//  ExportToExcel;
end;

end.
