object frmExportStone: TfrmExportStone
  Left = 0
  Top = 0
  Caption = 'Measure Square Stone Export'
  ClientHeight = 648
  ClientWidth = 1060
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object grdExportStone: TcxGrid
    Left = 0
    Top = 0
    Width = 1060
    Height = 648
    Align = alClient
    TabOrder = 0
    RootLevelOptions.DetailTabsPosition = dtpTop
    ExplicitWidth = 1056
    ExplicitHeight = 647
    object tvSurface: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsSurface
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsView.GroupByBox = False
      object tvSurfaceNoSKU: TcxGridDBColumn
        DataBinding.FieldName = 'No./SKU'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSurfaceColor: TcxGridDBColumn
        DataBinding.FieldName = 'Color'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSurfacePath: TcxGridDBColumn
        DataBinding.FieldName = 'Path'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSurfaceType: TcxGridDBColumn
        DataBinding.FieldName = 'Type'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSurfaceDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSurfaceTrade: TcxGridDBColumn
        DataBinding.FieldName = 'Trade'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSurfaceUnit: TcxGridDBColumn
        DataBinding.FieldName = 'Unit'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSurfaceWasteAddon: TcxGridDBColumn
        DataBinding.FieldName = 'Waste Addon'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSurfaceThickness: TcxGridDBColumn
        DataBinding.FieldName = 'Thickness'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSurfaceSalesPrice: TcxGridDBColumn
        DataBinding.FieldName = 'SalesPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSurfaceCostPrice: TcxGridDBColumn
        DataBinding.FieldName = 'CostPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSurfaceBoxSalesPrice: TcxGridDBColumn
        DataBinding.FieldName = 'BoxSalesPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSurfaceBoxCostPrice: TcxGridDBColumn
        DataBinding.FieldName = 'BoxCostPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSurfaceBoxName: TcxGridDBColumn
        DataBinding.FieldName = 'BoxName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSurfaceUnitsperBox: TcxGridDBColumn
        DataBinding.FieldName = 'Units per Box'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSurfaceSellByBox: TcxGridDBColumn
        DataBinding.FieldName = 'SellByBox'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSurfaceIsTaxable: TcxGridDBColumn
        DataBinding.FieldName = 'IsTaxable'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSurfaceVendor: TcxGridDBColumn
        DataBinding.FieldName = 'Vendor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSurfaceVendorSku: TcxGridDBColumn
        DataBinding.FieldName = 'VendorSku'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSurfaceManufacturer: TcxGridDBColumn
        DataBinding.FieldName = 'Manufacturer'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object tvTile: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsTile
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvTileNoSKU
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsView.GroupByBox = False
      object tvTileNoSKU: TcxGridDBColumn
        DataBinding.FieldName = 'No./SKU'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileColor: TcxGridDBColumn
        DataBinding.FieldName = 'Color'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTilePath: TcxGridDBColumn
        DataBinding.FieldName = 'Path'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileType: TcxGridDBColumn
        DataBinding.FieldName = 'Type'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileTrade: TcxGridDBColumn
        DataBinding.FieldName = 'Trade'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileUnit: TcxGridDBColumn
        DataBinding.FieldName = 'Unit'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileCalcMethod: TcxGridDBColumn
        DataBinding.FieldName = 'Calc Method'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileTileShape: TcxGridDBColumn
        DataBinding.FieldName = 'Tile Shape'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileWasteAddon: TcxGridDBColumn
        DataBinding.FieldName = 'Waste Addon'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileWidth: TcxGridDBColumn
        DataBinding.FieldName = 'Width'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileLength: TcxGridDBColumn
        DataBinding.FieldName = 'Length'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileThickness: TcxGridDBColumn
        DataBinding.FieldName = 'Thickness'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileSalesPrice: TcxGridDBColumn
        DataBinding.FieldName = 'SalesPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileCostPrice: TcxGridDBColumn
        DataBinding.FieldName = 'CostPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileBoxSalesPrice: TcxGridDBColumn
        DataBinding.FieldName = 'BoxSalesPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileBoxCostPrice: TcxGridDBColumn
        DataBinding.FieldName = 'BoxCostPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileBoxName: TcxGridDBColumn
        DataBinding.FieldName = 'BoxName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileUnitsperBox: TcxGridDBColumn
        DataBinding.FieldName = 'Units per Box'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileSellByBox: TcxGridDBColumn
        DataBinding.FieldName = 'SellByBox'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileIsTaxable: TcxGridDBColumn
        DataBinding.FieldName = 'IsTaxable'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileVendor: TcxGridDBColumn
        DataBinding.FieldName = 'Vendor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileVendorSku: TcxGridDBColumn
        DataBinding.FieldName = 'VendorSku'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileManufacturer: TcxGridDBColumn
        DataBinding.FieldName = 'Manufacturer'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object tvCuttoSize: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsCutToSize
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsView.GroupByBox = False
      object tvCuttoSizeNoSKU: TcxGridDBColumn
        DataBinding.FieldName = 'No./SKU'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCuttoSizeColor: TcxGridDBColumn
        DataBinding.FieldName = 'Color'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCuttoSizePath: TcxGridDBColumn
        DataBinding.FieldName = 'Path'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCuttoSizeType: TcxGridDBColumn
        DataBinding.FieldName = 'Type'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCuttoSizeDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCuttoSizeTrade: TcxGridDBColumn
        DataBinding.FieldName = 'Trade'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCuttoSizeUnit: TcxGridDBColumn
        DataBinding.FieldName = 'Unit'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCuttoSizeWasteAddon: TcxGridDBColumn
        DataBinding.FieldName = 'Waste Addon'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCuttoSizeThickness: TcxGridDBColumn
        DataBinding.FieldName = 'Thickness'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCuttoSizeSalesPrice: TcxGridDBColumn
        DataBinding.FieldName = 'SalesPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCuttoSizeCostPrice: TcxGridDBColumn
        DataBinding.FieldName = 'CostPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCuttoSizeBoxSalesPrice: TcxGridDBColumn
        DataBinding.FieldName = 'BoxSalesPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCuttoSizeBoxCostPrice: TcxGridDBColumn
        DataBinding.FieldName = 'BoxCostPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCuttoSizeBoxName: TcxGridDBColumn
        DataBinding.FieldName = 'BoxName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCuttoSizeUnitsperBox: TcxGridDBColumn
        DataBinding.FieldName = 'Units per Box'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCuttoSizeSellByBox: TcxGridDBColumn
        DataBinding.FieldName = 'SellByBox'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCuttoSizeIsTaxable: TcxGridDBColumn
        DataBinding.FieldName = 'IsTaxable'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCuttoSizeVendor: TcxGridDBColumn
        DataBinding.FieldName = 'Vendor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCuttoSizeVendorSku: TcxGridDBColumn
        DataBinding.FieldName = 'VendorSku'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCuttoSizeManufacturer: TcxGridDBColumn
        DataBinding.FieldName = 'Manufacturer'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object tvWallBase: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsWallBase
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsView.GroupByBox = False
      object tvWallBaseNoSKU: TcxGridDBColumn
        DataBinding.FieldName = 'No./SKU'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWallBaseColor: TcxGridDBColumn
        DataBinding.FieldName = 'Color'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWallBasePath: TcxGridDBColumn
        DataBinding.FieldName = 'Path'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWallBaseType: TcxGridDBColumn
        DataBinding.FieldName = 'Type'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWallBaseDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWallBaseTrade: TcxGridDBColumn
        DataBinding.FieldName = 'Trade'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWallBaseUnit: TcxGridDBColumn
        DataBinding.FieldName = 'Unit'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWallBaseWasteAddon: TcxGridDBColumn
        DataBinding.FieldName = 'Waste Addon'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWallBaseThickness: TcxGridDBColumn
        DataBinding.FieldName = 'Thickness'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWallBaseHeight: TcxGridDBColumn
        DataBinding.FieldName = 'Height'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWallBasePieceLength: TcxGridDBColumn
        DataBinding.FieldName = 'Piece Length'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWallBaseSalesPrice: TcxGridDBColumn
        DataBinding.FieldName = 'SalesPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWallBaseCostPrice: TcxGridDBColumn
        DataBinding.FieldName = 'CostPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWallBaseBoxSalesPrice: TcxGridDBColumn
        DataBinding.FieldName = 'BoxSalesPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWallBaseBoxCostPrice: TcxGridDBColumn
        DataBinding.FieldName = 'BoxCostPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWallBaseBoxName: TcxGridDBColumn
        DataBinding.FieldName = 'BoxName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWallBaseUnitsperBox: TcxGridDBColumn
        DataBinding.FieldName = 'Units per Box'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWallBaseSellByBox: TcxGridDBColumn
        DataBinding.FieldName = 'SellByBox'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWallBaseIsTaxable: TcxGridDBColumn
        DataBinding.FieldName = 'IsTaxable'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWallBaseVendor: TcxGridDBColumn
        DataBinding.FieldName = 'Vendor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWallBaseVendorSku: TcxGridDBColumn
        DataBinding.FieldName = 'VendorSku'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWallBaseManufacturer: TcxGridDBColumn
        DataBinding.FieldName = 'Manufacturer'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object tvLinear: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsLinear
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvLinearNoSKU
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsView.GroupByBox = False
      object tvLinearNoSKU: TcxGridDBColumn
        DataBinding.FieldName = 'No./SKU'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLinearColor: TcxGridDBColumn
        DataBinding.FieldName = 'Color'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLinearPath: TcxGridDBColumn
        DataBinding.FieldName = 'Path'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLinearType: TcxGridDBColumn
        DataBinding.FieldName = 'Type'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLinearDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLinearTrade: TcxGridDBColumn
        DataBinding.FieldName = 'Trade'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLinearUnit: TcxGridDBColumn
        DataBinding.FieldName = 'Unit'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLinearWasteAddon: TcxGridDBColumn
        DataBinding.FieldName = 'Waste Addon'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLinearSalesPrice: TcxGridDBColumn
        DataBinding.FieldName = 'SalesPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLinearCostPrice: TcxGridDBColumn
        DataBinding.FieldName = 'CostPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLinearBoxSalesPrice: TcxGridDBColumn
        DataBinding.FieldName = 'BoxSalesPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLinearBoxCostPrice: TcxGridDBColumn
        DataBinding.FieldName = 'BoxCostPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLinearBoxName: TcxGridDBColumn
        DataBinding.FieldName = 'BoxName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLinearUnitsperBox: TcxGridDBColumn
        DataBinding.FieldName = 'Units per Box'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLinearSellByBox: TcxGridDBColumn
        DataBinding.FieldName = 'SellByBox'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLinearIsTaxable: TcxGridDBColumn
        DataBinding.FieldName = 'IsTaxable'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLinearIsAddOn: TcxGridDBColumn
        DataBinding.FieldName = 'IsAddOn'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLinearVendor: TcxGridDBColumn
        DataBinding.FieldName = 'Vendor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLinearVendorSku: TcxGridDBColumn
        DataBinding.FieldName = 'VendorSku'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLinearManufacturer: TcxGridDBColumn
        DataBinding.FieldName = 'Manufacturer'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object tvCount: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsCount
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvCountNoSKU
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsView.GroupByBox = False
      object tvCountNoSKU: TcxGridDBColumn
        DataBinding.FieldName = 'No./SKU'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCountColor: TcxGridDBColumn
        DataBinding.FieldName = 'Color'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCountPath: TcxGridDBColumn
        DataBinding.FieldName = 'Path'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCountType: TcxGridDBColumn
        DataBinding.FieldName = 'Type'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCountDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCountTrade: TcxGridDBColumn
        DataBinding.FieldName = 'Trade'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCountUnit: TcxGridDBColumn
        DataBinding.FieldName = 'Unit'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCountWasteAddon: TcxGridDBColumn
        DataBinding.FieldName = 'Waste Addon'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCountSalesPrice: TcxGridDBColumn
        DataBinding.FieldName = 'SalesPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCountCostPrice: TcxGridDBColumn
        DataBinding.FieldName = 'CostPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCountBoxSalesPrice: TcxGridDBColumn
        DataBinding.FieldName = 'BoxSalesPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCountBoxCostPrice: TcxGridDBColumn
        DataBinding.FieldName = 'BoxCostPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCountBoxName: TcxGridDBColumn
        DataBinding.FieldName = 'BoxName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCountUnitsperBox: TcxGridDBColumn
        DataBinding.FieldName = 'Units per Box'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCountSellByBox: TcxGridDBColumn
        DataBinding.FieldName = 'SellByBox'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCountIsTaxable: TcxGridDBColumn
        DataBinding.FieldName = 'IsTaxable'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCountIsAddOn: TcxGridDBColumn
        DataBinding.FieldName = 'IsAddOn'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCountVendor: TcxGridDBColumn
        DataBinding.FieldName = 'Vendor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCountVendorSku: TcxGridDBColumn
        DataBinding.FieldName = 'VendorSku'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCountManufacturer: TcxGridDBColumn
        DataBinding.FieldName = 'Manufacturer'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object tvGeneral: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsGeneral
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvGeneralNoSKU
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsView.GroupByBox = False
      object tvGeneralNoSKU: TcxGridDBColumn
        DataBinding.FieldName = 'No./SKU'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvGeneralColor: TcxGridDBColumn
        DataBinding.FieldName = 'Color'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvGeneralPath: TcxGridDBColumn
        DataBinding.FieldName = 'Path'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvGeneralType: TcxGridDBColumn
        DataBinding.FieldName = 'Type'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvGeneralDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvGeneralTrade: TcxGridDBColumn
        DataBinding.FieldName = 'Trade'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvGeneralUnit: TcxGridDBColumn
        DataBinding.FieldName = 'Unit'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvGeneralWasteAddon: TcxGridDBColumn
        DataBinding.FieldName = 'Waste Addon'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvGeneralThickness: TcxGridDBColumn
        DataBinding.FieldName = 'Thickness'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvGeneralSalesPrice: TcxGridDBColumn
        DataBinding.FieldName = 'SalesPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvGeneralCostPrice: TcxGridDBColumn
        DataBinding.FieldName = 'CostPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvGeneralBoxSalesPrice: TcxGridDBColumn
        DataBinding.FieldName = 'BoxSalesPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvGeneralBoxCostPrice: TcxGridDBColumn
        DataBinding.FieldName = 'BoxCostPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvGeneralBoxName: TcxGridDBColumn
        DataBinding.FieldName = 'BoxName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvGeneralUnitsperBox: TcxGridDBColumn
        DataBinding.FieldName = 'Units per Box'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvGeneralSellByBox: TcxGridDBColumn
        DataBinding.FieldName = 'SellByBox'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvGeneralIsTaxable: TcxGridDBColumn
        DataBinding.FieldName = 'IsTaxable'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvGeneralIsAddOn: TcxGridDBColumn
        DataBinding.FieldName = 'IsAddOn'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvGeneralVendor: TcxGridDBColumn
        DataBinding.FieldName = 'Vendor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvGeneralVendorSku: TcxGridDBColumn
        DataBinding.FieldName = 'VendorSku'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvGeneralManufacturer: TcxGridDBColumn
        DataBinding.FieldName = 'Manufacturer'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object tvVolume: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsVolume
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvVolumeNoSKU
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsView.GroupByBox = False
      object tvVolumeNoSKU: TcxGridDBColumn
        DataBinding.FieldName = 'No./SKU'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvVolumeColor: TcxGridDBColumn
        DataBinding.FieldName = 'Color'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvVolumePath: TcxGridDBColumn
        DataBinding.FieldName = 'Path'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvVolumeType: TcxGridDBColumn
        DataBinding.FieldName = 'Type'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvVolumeDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvVolumeTrade: TcxGridDBColumn
        DataBinding.FieldName = 'Trade'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvVolumeUnit: TcxGridDBColumn
        DataBinding.FieldName = 'Unit'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvVolumeWasteAddon: TcxGridDBColumn
        DataBinding.FieldName = 'Waste Addon'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvVolumeSalesPrice: TcxGridDBColumn
        DataBinding.FieldName = 'SalesPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvVolumeCostPrice: TcxGridDBColumn
        DataBinding.FieldName = 'CostPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvVolumeBoxSalesPrice: TcxGridDBColumn
        DataBinding.FieldName = 'BoxSalesPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvVolumeBoxCostPrice: TcxGridDBColumn
        DataBinding.FieldName = 'BoxCostPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvVolumeBoxName: TcxGridDBColumn
        DataBinding.FieldName = 'BoxName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvVolumeUnitsperBox: TcxGridDBColumn
        DataBinding.FieldName = 'Units per Box'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvVolumeSellByBox: TcxGridDBColumn
        DataBinding.FieldName = 'SellByBox'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvVolumeIsTaxable: TcxGridDBColumn
        DataBinding.FieldName = 'IsTaxable'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvVolumeIsAddOn: TcxGridDBColumn
        DataBinding.FieldName = 'IsAddOn'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvVolumeVendor: TcxGridDBColumn
        DataBinding.FieldName = 'Vendor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvVolumeVendorSku: TcxGridDBColumn
        DataBinding.FieldName = 'VendorSku'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvVolumeManufacturer: TcxGridDBColumn
        DataBinding.FieldName = 'Manufacturer'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object lvTile: TcxGridLevel
      Caption = 'Tile'
      GridView = tvTile
    end
    object lvLinear: TcxGridLevel
      Caption = 'Linear'
      GridView = tvLinear
    end
    object lvCount: TcxGridLevel
      Caption = 'Count'
      GridView = tvCount
    end
    object lvGeneral: TcxGridLevel
      Caption = 'General'
      GridView = tvGeneral
    end
    object lvVolume: TcxGridLevel
      Caption = 'Volume'
      GridView = tvVolume
    end
    object lvSurface: TcxGridLevel
      Caption = 'Surface'
      GridView = tvSurface
    end
    object lvCuttoSize: TcxGridLevel
      Caption = 'Cut to Size'
      GridView = tvCuttoSize
    end
    object lvWallBase: TcxGridLevel
      Caption = 'Wall Base'
      GridView = tvWallBase
    end
  end
  object qrySurfaceStone: TFDQuery
    Tag = 1
    Connection = dmMeasureSquareProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'P.SKU AS [No./SKU]'#9#9#9#9#9#9#9#9#9#9#9#9'--A'
      #9',NULL AS [Color]'#9#9#9#9#9#9#9#9#9#9#9#9'--B'
      #9',NULL AS [Path]'#9#9#9#9#9#9#9#9#9#9#9#9#9'--C'
      #9',P.MaterialType AS [Type]'#9#9#9#9#9#9#9#9#9#9'--D'
      #9',P.Description AS [Description]'#9#9#9#9#9#9#9#9#9'--E'
      #9',P.Trade AS [Trade]'#9#9#9#9#9#9#9#9#9#9#9#9'--F'
      #9',P.UOM AS [Unit]'#9#9#9#9#9#9#9#9#9#9#9#9'--G'
      #9',FORMAT(P.WasteAddon,'#39'0.00'#39') + '#39'%'#39' AS [Waste Addon]'#9#9#9#9'--H'
      #9',FORMAT(P.Thickness,'#39'0.0000'#39') + '#39'"'#39'  AS [Thickness]'#9#9#9#9'--I'
      #9',P.SalesPrice AS [SalesPrice]'#9#9#9#9#9#9#9#9#9'--J'
      #9',P.CostPrice AS [CostPrice]'#9#9#9#9#9#9#9#9#9#9'--K'
      #9',P.BoxSalesPrice AS [BoxSalesPrice]'#9#9#9#9#9#9#9#9'--L'
      #9',P.BoxCostPrice AS [BoxCostPrice]'#9#9#9#9#9#9#9#9'--M'
      #9',NULL AS [BoxName]'#9#9#9#9#9#9#9#9#9#9#9#9'--N'
      #9',P.UnitsPerBox AS [Units per Box]'#9#9#9#9#9#9#9#9'--O'
      #9',P.SellByBox AS [SellByBox]'#9#9#9#9#9#9#9#9#9#9'--P'
      #9',NULL AS [IsTaxable]'#9#9#9#9#9#9#9#9#9#9#9'--Q'
      #9',P.Vendor AS [Vendor]'#9#9#9#9#9#9#9#9#9#9#9'--R'
      #9',P.VendorSKU AS [VendorSku]'#9#9#9#9#9#9#9#9#9#9'--S'
      #9',P.Manufacturer AS [Manufacturer]'#9#9#9#9#9#9#9#9'--T'
      'FROM vMeasureSquareProducts P'
      'WHERE P.MaterialTypeID IN (1) AND P.ClosedDate IS NULL')
    Left = 240
    Top = 192
  end
  object dsSurface: TDataSource
    DataSet = qrySurfaceStone
    Left = 240
    Top = 224
  end
  object qryTileStone: TFDQuery
    Tag = 1
    Connection = dmMeasureSquareProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'P.SKU AS [No./SKU]'#9#9#9#9#9#9#9#9#9#9#9#9'--A'
      #9',NULL AS [Color]'#9#9#9#9#9#9#9#9#9#9#9#9'--B'
      #9',NULL AS [Path]'#9#9#9#9#9#9#9#9#9#9#9#9#9'--C'
      #9',P.MaterialType AS [Type]'#9#9#9#9#9#9#9#9#9#9'--D'
      #9',P.Description AS [Description]'#9#9#9#9#9#9#9#9#9'--E'
      #9',P.Trade AS [Trade]'#9#9#9#9#9#9#9#9#9#9#9#9'--F'
      #9',P.UOM AS [Unit]'#9#9#9#9#9#9#9#9#9#9#9#9'--G'
      #9',P.UOM AS [Calc Method]'#9#9#9#9#9#9#9#9#9#9#9'--H'
      #9',P.Shape AS [Tile Shape]'#9#9#9#9#9#9#9#9#9#9'--I'
      #9',FORMAT(P.WasteAddon,'#39'0.00'#39') + '#39'%'#39' AS [Waste Addon]'#9#9#9#9'--J'
      #9',FORMAT(P.Width,'#39'0.0000'#39') + '#39'"'#39' AS Width'#9#9#9#9#9#9'--K'
      #9',FORMAT(P.Length,'#39'0.0000'#39') + '#39'"'#39' AS Length'#9#9#9#9#9#9'--L'
      #9',FORMAT(P.Thickness,'#39'0.0000'#39') + '#39'"'#39'  AS [Thickness]'#9#9#9#9'--M'
      #9',P.SalesPrice AS [SalesPrice]'#9#9#9#9#9#9#9#9#9'--N'
      #9',P.CostPrice AS [CostPrice]'#9#9#9#9#9#9#9#9#9#9'--O'
      #9',P.BoxSalesPrice AS [BoxSalesPrice]'#9#9#9#9#9#9#9#9'--P'
      #9',P.BoxCostPrice AS [BoxCostPrice]'#9#9#9#9#9#9#9#9'--Q'
      #9',NULL AS [BoxName]'#9#9#9#9#9#9#9#9#9#9#9#9'--R'
      #9',P.UnitsPerBox AS [Units per Box]'#9#9#9#9#9#9#9#9'--S'
      #9',P.SellByBox AS [SellByBox]'#9#9#9#9#9#9#9#9#9#9'--T'
      #9',NULL AS [IsTaxable]'#9#9#9#9#9#9#9#9#9#9#9'--U'
      #9',P.Vendor AS [Vendor]'#9#9#9#9#9#9#9#9#9#9#9'--V'
      #9',P.VendorSKU AS [VendorSku]'#9#9#9#9#9#9#9#9#9#9'--W'
      #9',P.Manufacturer AS [Manufacturer]'#9#9#9#9#9#9#9#9'--X'
      'FROM vMeasureSquareProducts P'
      'WHERE P.MaterialTypeID IN (2,3,4,5,18) AND P.ClosedDate IS NULL')
    Left = 80
    Top = 192
  end
  object dsTile: TDataSource
    DataSet = qryTileStone
    Left = 80
    Top = 224
  end
  object qryCutToSizeStone: TFDQuery
    Tag = 1
    Connection = dmMeasureSquareProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'P.SKU AS [No./SKU]'#9#9#9#9#9#9#9#9#9#9#9#9'--A'
      #9',NULL AS [Color]'#9#9#9#9#9#9#9#9#9#9#9#9'--B'
      #9',NULL AS [Path]'#9#9#9#9#9#9#9#9#9#9#9#9#9'--C'
      #9',P.MaterialType AS [Type]'#9#9#9#9#9#9#9#9#9#9'--D'
      #9',P.Description AS [Description]'#9#9#9#9#9#9#9#9#9'--E'
      #9',P.Trade AS [Trade]'#9#9#9#9#9#9#9#9#9#9#9#9'--F'
      #9',P.UOM AS [Unit]'#9#9#9#9#9#9#9#9#9#9#9#9'--G'
      #9',FORMAT(P.WasteAddon,'#39'0.00'#39') + '#39'%'#39' AS [Waste Addon]'#9#9#9#9'--H'
      #9',FORMAT(P.Thickness,'#39'0.0000'#39') + '#39'"'#39'  AS [Thickness]'#9#9#9#9'--I'
      #9',P.SalesPrice AS [SalesPrice]'#9#9#9#9#9#9#9#9#9'--J'
      #9',P.CostPrice AS [CostPrice]'#9#9#9#9#9#9#9#9#9#9'--K'
      #9',P.BoxSalesPrice AS [BoxSalesPrice]'#9#9#9#9#9#9#9#9'--L'
      #9',P.BoxCostPrice AS [BoxCostPrice]'#9#9#9#9#9#9#9#9'--M'
      #9',NULL AS [BoxName]'#9#9#9#9#9#9#9#9#9#9#9#9'--N'
      #9',P.UnitsPerBox AS [Units per Box]'#9#9#9#9#9#9#9#9'--O'
      #9',P.SellByBox AS [SellByBox]'#9#9#9#9#9#9#9#9#9#9'--P'
      #9',NULL AS [IsTaxable]'#9#9#9#9#9#9#9#9#9#9#9'--Q'
      #9',P.Vendor AS [Vendor]'#9#9#9#9#9#9#9#9#9#9#9'--R'
      #9',P.VendorSKU AS [VendorSku]'#9#9#9#9#9#9#9#9#9#9'--S'
      #9',P.Manufacturer AS [Manufacturer]'#9#9#9#9#9#9#9#9'--T'
      'FROM vMeasureSquareProducts P'
      'WHERE P.MaterialTypeID IN (23) AND P.ClosedDate IS NULL')
    Left = 272
    Top = 192
  end
  object dsCutToSize: TDataSource
    DataSet = qryCutToSizeStone
    Left = 272
    Top = 224
  end
  object qryWallBaseStone: TFDQuery
    Tag = 1
    Connection = dmMeasureSquareProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'P.SKU AS [No./SKU]'#9#9#9#9#9#9#9#9#9#9#9#9'--A'
      #9',NULL AS [Color]'#9#9#9#9#9#9#9#9#9#9#9#9'--B'
      #9',NULL AS [Path]'#9#9#9#9#9#9#9#9#9#9#9#9#9'--C'
      #9',P.MaterialType AS [Type]'#9#9#9#9#9#9#9#9#9#9'--D'
      #9',P.Description AS [Description]'#9#9#9#9#9#9#9#9#9'--E'
      #9',P.Trade AS [Trade]'#9#9#9#9#9#9#9#9#9#9#9#9'--F'
      #9',P.UOM AS [Unit]'#9#9#9#9#9#9#9#9#9#9#9#9'--G'
      #9',FORMAT(P.WasteAddon,'#39'0.00'#39') + '#39'%'#39' AS [Waste Addon]'#9#9#9#9'--H'
      #9',FORMAT(P.Thickness,'#39'0.0000'#39') + '#39'"'#39'  AS [Thickness]'#9#9#9#9'--I'
      #9',FORMAT(P.Height,'#39'0.0000'#39') + '#39'"'#39' AS Height'#9#9#9#9#9#9'--J'
      #9',FORMAT(P.Length,'#39'0.0000'#39') + '#39'"'#39' AS [Piece Length]'#9#9#9#9'--K'
      #9',P.SalesPrice AS [SalesPrice]'#9#9#9#9#9#9#9#9#9'--L'
      #9',P.CostPrice AS [CostPrice]'#9#9#9#9#9#9#9#9#9#9'--M'
      #9',P.BoxSalesPrice AS [BoxSalesPrice]'#9#9#9#9#9#9#9#9'--N'
      #9',P.BoxCostPrice AS [BoxCostPrice]'#9#9#9#9#9#9#9#9'--O'
      #9',NULL AS [BoxName]'#9#9#9#9#9#9#9#9#9#9#9#9'--P'
      #9',P.UnitsPerBox AS [Units per Box]'#9#9#9#9#9#9#9#9'--Q'
      #9',P.SellByBox AS [SellByBox]'#9#9#9#9#9#9#9#9#9#9'--R'
      #9',NULL AS [IsTaxable]'#9#9#9#9#9#9#9#9#9#9#9'--S'
      #9',P.Vendor AS [Vendor]'#9#9#9#9#9#9#9#9#9#9#9'--T'
      #9',P.VendorSKU AS [VendorSku]'#9#9#9#9#9#9#9#9#9#9'--U'
      #9',P.Manufacturer AS [Manufacturer]'#9#9#9#9#9#9#9#9'--V'
      'FROM vMeasureSquareProducts P'
      'WHERE P.MaterialTypeID IN (24) AND P.ClosedDate IS NULL')
    Left = 304
    Top = 192
  end
  object dsWallBase: TDataSource
    DataSet = qryWallBaseStone
    Left = 304
    Top = 224
  end
  object qryLinearStone: TFDQuery
    Tag = 1
    Connection = dmMeasureSquareProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'P.SKU AS [No./SKU]'#9#9#9#9#9#9#9#9#9#9#9#9'--A'
      #9',NULL AS [Color]'#9#9#9#9#9#9#9#9#9#9#9#9'--B'
      #9',NULL AS [Path]'#9#9#9#9#9#9#9#9#9#9#9#9#9'--C'
      #9',P.MaterialType AS [Type]'#9#9#9#9#9#9#9#9#9#9'--D'
      #9',P.Description AS [Description]'#9#9#9#9#9#9#9#9#9'--E'
      #9',P.Trade AS [Trade]'#9#9#9#9#9#9#9#9#9#9#9#9'--F'
      #9',P.UOM AS [Unit]'#9#9#9#9#9#9#9#9#9#9#9#9'--G'
      #9',FORMAT(P.WasteAddon,'#39'0.00'#39') + '#39'%'#39' AS [Waste Addon]'#9#9#9#9'--H'
      #9',P.SalesPrice AS [SalesPrice]'#9#9#9#9#9#9#9#9#9'--I'
      #9',P.CostPrice AS [CostPrice]'#9#9#9#9#9#9#9#9#9#9'--J'
      #9',P.BoxSalesPrice AS [BoxSalesPrice]'#9#9#9#9#9#9#9#9'--K'
      #9',P.BoxCostPrice AS [BoxCostPrice]'#9#9#9#9#9#9#9#9'--L'
      #9',NULL AS [BoxName]'#9#9#9#9#9#9#9#9#9#9#9#9'--M'
      #9',P.UnitsPerBox AS [Units per Box]'#9#9#9#9#9#9#9#9'--N'
      #9',P.SellByBox AS [SellByBox]'#9#9#9#9#9#9#9#9#9#9'--O'
      #9',NULL AS [IsTaxable]'#9#9#9#9#9#9#9#9#9#9#9'--P'
      #9',P.IsAddon AS [IsAddOn]'#9#9#9#9#9#9#9#9#9#9#9'--Q'
      #9',P.Vendor AS [Vendor]'#9#9#9#9#9#9#9#9#9#9#9'--R'
      #9',P.VendorSKU AS [VendorSku]'#9#9#9#9#9#9#9#9#9#9'--S'
      #9',P.Manufacturer AS [Manufacturer]'#9#9#9#9#9#9#9#9'--T'
      'FROM vMeasureSquareProducts P'
      'WHERE P.MaterialTypeID IN (6,7,8,9,10) AND P.ClosedDate IS NULL')
    Left = 112
    Top = 192
  end
  object dsLinear: TDataSource
    DataSet = qryLinearStone
    Left = 112
    Top = 224
  end
  object qryCountStone: TFDQuery
    Tag = 1
    Connection = dmMeasureSquareProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'P.SKU AS [No./SKU]'#9#9#9#9#9#9#9#9#9#9#9#9'--A'
      #9',NULL AS [Color]'#9#9#9#9#9#9#9#9#9#9#9#9'--B'
      #9',NULL AS [Path]'#9#9#9#9#9#9#9#9#9#9#9#9#9'--C'
      #9',P.MaterialType AS [Type]'#9#9#9#9#9#9#9#9#9#9'--D'
      #9',P.Description AS [Description]'#9#9#9#9#9#9#9#9#9'--E'
      #9',P.Trade AS [Trade]'#9#9#9#9#9#9#9#9#9#9#9#9'--F'
      #9',P.UOM AS [Unit]'#9#9#9#9#9#9#9#9#9#9#9#9'--G'
      #9',FORMAT(P.WasteAddon,'#39'0.00'#39') + '#39'%'#39' AS [Waste Addon]'#9#9#9#9'--H'
      #9',P.SalesPrice AS [SalesPrice]'#9#9#9#9#9#9#9#9#9'--I'
      #9',P.CostPrice AS [CostPrice]'#9#9#9#9#9#9#9#9#9#9'--J'
      #9',P.BoxSalesPrice AS [BoxSalesPrice]'#9#9#9#9#9#9#9#9'--K'
      #9',P.BoxCostPrice AS [BoxCostPrice]'#9#9#9#9#9#9#9#9'--L'
      #9',NULL AS [BoxName]'#9#9#9#9#9#9#9#9#9#9#9#9'--M'
      #9',P.UnitsPerBox AS [Units per Box]'#9#9#9#9#9#9#9#9'--N'
      #9',P.SellByBox AS [SellByBox]'#9#9#9#9#9#9#9#9#9#9'--O'
      #9',NULL AS [IsTaxable]'#9#9#9#9#9#9#9#9#9#9#9'--P'
      #9',P.IsAddon AS [IsAddOn]'#9#9#9#9#9#9#9#9#9#9#9'--Q'
      #9',P.Vendor AS [Vendor]'#9#9#9#9#9#9#9#9#9#9#9'--R'
      #9',P.VendorSKU AS [VendorSku]'#9#9#9#9#9#9#9#9#9#9'--S'
      #9',P.Manufacturer AS [Manufacturer]'#9#9#9#9#9#9#9#9'--T'
      'FROM vMeasureSquareProducts P'
      'WHERE P.MaterialTypeID IN (11) AND P.ClosedDate IS NULL')
    Left = 144
    Top = 192
  end
  object dsCount: TDataSource
    DataSet = qryCountStone
    Left = 144
    Top = 224
  end
  object qryGeneralStone: TFDQuery
    Tag = 1
    Connection = dmMeasureSquareProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'P.SKU AS [No./SKU]'#9#9#9#9#9#9#9#9#9#9#9#9'--A'
      #9',NULL AS [Color]'#9#9#9#9#9#9#9#9#9#9#9#9'--B'
      #9',NULL AS [Path]'#9#9#9#9#9#9#9#9#9#9#9#9#9'--C'
      #9',P.MaterialType AS [Type]'#9#9#9#9#9#9#9#9#9#9'--D'
      #9',P.Description AS [Description]'#9#9#9#9#9#9#9#9#9'--E'
      #9',P.Trade AS [Trade]'#9#9#9#9#9#9#9#9#9#9#9#9'--F'
      #9',P.UOM AS [Unit]'#9#9#9#9#9#9#9#9#9#9#9#9'--G'
      #9',FORMAT(P.WasteAddon,'#39'0.00'#39') + '#39'%'#39' AS [Waste Addon]'#9#9#9#9'--H'
      #9',P.Thickness AS [Thickness]'#9#9#9#9#9#9#9#9#9#9'--I'
      #9',P.SalesPrice AS [SalesPrice]'#9#9#9#9#9#9#9#9#9'--J'
      #9',P.CostPrice AS [CostPrice]'#9#9#9#9#9#9#9#9#9#9'--K'
      #9',P.BoxSalesPrice AS [BoxSalesPrice]'#9#9#9#9#9#9#9#9'--L'
      #9',P.BoxCostPrice AS [BoxCostPrice]'#9#9#9#9#9#9#9#9'--M'
      #9',NULL AS [BoxName]'#9#9#9#9#9#9#9#9#9#9#9#9'--N'
      #9',P.UnitsPerBox AS [Units per Box]'#9#9#9#9#9#9#9#9'--O'
      #9',P.SellByBox AS [SellByBox]'#9#9#9#9#9#9#9#9#9#9'--P'
      #9',NULL AS [IsTaxable]'#9#9#9#9#9#9#9#9#9#9#9'--Q'
      #9',P.IsAddon AS [IsAddOn]'#9#9#9#9#9#9#9#9#9#9#9'--R'
      #9',P.Vendor AS [Vendor]'#9#9#9#9#9#9#9#9#9#9#9'--S'
      #9',P.VendorSKU AS [VendorSku]'#9#9#9#9#9#9#9#9#9#9'--T'
      #9',P.Manufacturer AS [Manufacturer]'#9#9#9#9#9#9#9#9'--U'
      'FROM vMeasureSquareProducts P'
      'WHERE P.MaterialTypeID IN (21,22) AND P.ClosedDate IS NULL')
    Left = 176
    Top = 192
  end
  object dsGeneral: TDataSource
    DataSet = qryGeneralStone
    Left = 176
    Top = 224
  end
  object qryVolumeStone: TFDQuery
    Tag = 1
    Connection = dmMeasureSquareProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'P.SKU AS [No./SKU]'#9#9#9#9#9#9#9#9#9#9#9#9'--A'
      #9',NULL AS [Color]'#9#9#9#9#9#9#9#9#9#9#9#9'--B'
      #9',NULL AS [Path]'#9#9#9#9#9#9#9#9#9#9#9#9#9'--C'
      #9',P.MaterialType AS [Type]'#9#9#9#9#9#9#9#9#9#9'--D'
      #9',P.Description AS [Description]'#9#9#9#9#9#9#9#9#9'--E'
      #9',P.Trade AS [Trade]'#9#9#9#9#9#9#9#9#9#9#9#9'--F'
      #9',P.UOM AS [Unit]'#9#9#9#9#9#9#9#9#9#9#9#9'--G'
      #9',FORMAT(P.WasteAddon,'#39'0.00'#39') + '#39'%'#39' AS [Waste Addon]'#9#9#9#9'--H'
      #9',P.SalesPrice AS [SalesPrice]'#9#9#9#9#9#9#9#9#9'--I'
      #9',P.CostPrice AS [CostPrice]'#9#9#9#9#9#9#9#9#9#9'--J'
      #9',P.BoxSalesPrice AS [BoxSalesPrice]'#9#9#9#9#9#9#9#9'--K'
      #9',P.BoxCostPrice AS [BoxCostPrice]'#9#9#9#9#9#9#9#9'--L'
      #9',NULL AS [BoxName]'#9#9#9#9#9#9#9#9#9#9#9#9'--M'
      #9',P.UnitsPerBox AS [Units per Box]'#9#9#9#9#9#9#9#9'--N'
      #9',P.SellByBox AS [SellByBox]'#9#9#9#9#9#9#9#9#9#9'--O'
      #9',NULL AS [IsTaxable]'#9#9#9#9#9#9#9#9#9#9#9'--P'
      #9',P.IsAddon AS [IsAddOn]'#9#9#9#9#9#9#9#9#9#9#9'--Q'
      #9',P.Vendor AS [Vendor]'#9#9#9#9#9#9#9#9#9#9#9'--R'
      #9',P.VendorSKU AS [VendorSku]'#9#9#9#9#9#9#9#9#9#9'--S'
      #9',P.Manufacturer AS [Manufacturer]'#9#9#9#9#9#9#9#9'--T'
      'FROM vMeasureSquareProducts P'
      'WHERE P.MaterialTypeID IN (12) AND P.ClosedDate IS NULL')
    Left = 208
    Top = 192
  end
  object dsVolume: TDataSource
    DataSet = qryVolumeStone
    Left = 208
    Top = 224
  end
end
