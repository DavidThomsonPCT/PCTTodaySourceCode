unit ufrmExport8;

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
  TfrmExport8 = class(TForm)
    tvRoll: TcxGridDBTableView;
    lvRoll: TcxGridLevel;
    grdExport: TcxGrid;
    lvTile: TcxGridLevel;
    lvWood: TcxGridLevel;
    lvArea: TcxGridLevel;
    lvLinear: TcxGridLevel;
    lvCount: TcxGridLevel;
    lvGeneral: TcxGridLevel;
    lvVolume: TcxGridLevel;
    tvTile: TcxGridDBTableView;
    tvWood: TcxGridDBTableView;
    tvArea: TcxGridDBTableView;
    tvLinear: TcxGridDBTableView;
    tvCount: TcxGridDBTableView;
    tvGeneral: TcxGridDBTableView;
    tvVolume: TcxGridDBTableView;
    qryRoll: TFDQuery;
    dsRoll: TDataSource;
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
    qryTile: TFDQuery;
    dsTile: TDataSource;
    qryWood: TFDQuery;
    dsWood: TDataSource;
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
    qryArea: TFDQuery;
    dsArea: TDataSource;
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
    qryLinear: TFDQuery;
    dsLinear: TDataSource;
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
    qryCount: TFDQuery;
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
    qryGeneral: TFDQuery;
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
    qryVolume: TFDQuery;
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
    procedure FormShow(Sender: TObject);
  private
    DefaultPath: String;
    procedure ExportToExcel;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmExport8: TfrmExport8;

implementation

{$R *.dfm}

uses udmMeasureSquareProducts;

procedure TfrmExport8.ExportToExcel;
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

  for I := 0 to grdExport.Levels.Count - 1 do
  begin
    grdExport.ActiveLevel := grdExport.Levels[i];
    ExportGridToXLSX(DefaultPath+grdExport.Levels[i].Caption, grdExport);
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

procedure TfrmExport8.FormShow(Sender: TObject);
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
