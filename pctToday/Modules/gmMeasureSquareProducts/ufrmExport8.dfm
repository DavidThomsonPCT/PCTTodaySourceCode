object frmExport8: TfrmExport8
  Left = 0
  Top = 0
  Caption = 'Measure Square Export 8'
  ClientHeight = 649
  ClientWidth = 1064
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object grdExport: TcxGrid
    Left = 0
    Top = 0
    Width = 1064
    Height = 649
    Align = alClient
    TabOrder = 0
    RootLevelOptions.DetailTabsPosition = dtpTop
    ExplicitWidth = 1060
    ExplicitHeight = 648
    object tvRoll: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsRoll
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvRollNoSKU
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsView.GroupByBox = False
      object tvRollNoSKU: TcxGridDBColumn
        DataBinding.FieldName = 'No./SKU'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvRollColor: TcxGridDBColumn
        DataBinding.FieldName = 'Color'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvRollPath: TcxGridDBColumn
        DataBinding.FieldName = 'Path'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvRollType: TcxGridDBColumn
        DataBinding.FieldName = 'Type'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvRollDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvRollTrade: TcxGridDBColumn
        DataBinding.FieldName = 'Trade'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvRollUnit: TcxGridDBColumn
        DataBinding.FieldName = 'Unit'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvRollWidth: TcxGridDBColumn
        DataBinding.FieldName = 'Width'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvRollLength: TcxGridDBColumn
        DataBinding.FieldName = 'Length'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvRollHorizontalRepeat: TcxGridDBColumn
        DataBinding.FieldName = 'Horizontal Repeat'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvRollHorizontalDrop: TcxGridDBColumn
        DataBinding.FieldName = 'Horizontal Drop'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvRollVerticalRepeat: TcxGridDBColumn
        DataBinding.FieldName = 'Vertical Repeat'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvRollVerticalDrop: TcxGridDBColumn
        DataBinding.FieldName = 'Vertical Drop'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvRollSalesPrice: TcxGridDBColumn
        DataBinding.FieldName = 'SalesPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvRollCostPrice: TcxGridDBColumn
        DataBinding.FieldName = 'CostPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvRollBoxSalesPrice: TcxGridDBColumn
        DataBinding.FieldName = 'BoxSalesPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvRollBoxCostPrice: TcxGridDBColumn
        DataBinding.FieldName = 'BoxCostPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvRollSellByBox: TcxGridDBColumn
        DataBinding.FieldName = 'SellByBox'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvRollIsTaxable: TcxGridDBColumn
        DataBinding.FieldName = 'IsTaxable'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvRollVendor: TcxGridDBColumn
        DataBinding.FieldName = 'Vendor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvRollVendorSku: TcxGridDBColumn
        DataBinding.FieldName = 'VendorSku'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvRollManufacturer: TcxGridDBColumn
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
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileColor: TcxGridDBColumn
        DataBinding.FieldName = 'Color'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTilePath: TcxGridDBColumn
        DataBinding.FieldName = 'Path'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileType: TcxGridDBColumn
        DataBinding.FieldName = 'Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileTrade: TcxGridDBColumn
        DataBinding.FieldName = 'Trade'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileUnit: TcxGridDBColumn
        DataBinding.FieldName = 'Unit'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileCalcMethod: TcxGridDBColumn
        DataBinding.FieldName = 'Calc Method'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileTileShape: TcxGridDBColumn
        DataBinding.FieldName = 'Tile Shape'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileWasteAddon: TcxGridDBColumn
        DataBinding.FieldName = 'Waste Addon'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileWidth: TcxGridDBColumn
        DataBinding.FieldName = 'Width'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileLength: TcxGridDBColumn
        DataBinding.FieldName = 'Length'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileThickness: TcxGridDBColumn
        DataBinding.FieldName = 'Thickness'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileSalesPrice: TcxGridDBColumn
        DataBinding.FieldName = 'SalesPrice'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileCostPrice: TcxGridDBColumn
        DataBinding.FieldName = 'CostPrice'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileBoxSalesPrice: TcxGridDBColumn
        DataBinding.FieldName = 'BoxSalesPrice'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileBoxCostPrice: TcxGridDBColumn
        DataBinding.FieldName = 'BoxCostPrice'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileBoxName: TcxGridDBColumn
        DataBinding.FieldName = 'BoxName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileUnitsperBox: TcxGridDBColumn
        DataBinding.FieldName = 'Units per Box'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileSellByBox: TcxGridDBColumn
        DataBinding.FieldName = 'SellByBox'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileIsTaxable: TcxGridDBColumn
        DataBinding.FieldName = 'IsTaxable'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileVendor: TcxGridDBColumn
        DataBinding.FieldName = 'Vendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileVendorSku: TcxGridDBColumn
        DataBinding.FieldName = 'VendorSku'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvTileManufacturer: TcxGridDBColumn
        DataBinding.FieldName = 'Manufacturer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object tvWood: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsWood
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvWoodNoSKU
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsView.GroupByBox = False
      object tvWoodNoSKU: TcxGridDBColumn
        DataBinding.FieldName = 'No./SKU'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWoodColor: TcxGridDBColumn
        DataBinding.FieldName = 'Color'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWoodPath: TcxGridDBColumn
        DataBinding.FieldName = 'Path'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWoodType: TcxGridDBColumn
        DataBinding.FieldName = 'Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWoodDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWoodTrade: TcxGridDBColumn
        DataBinding.FieldName = 'Trade'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWoodUnit: TcxGridDBColumn
        DataBinding.FieldName = 'Unit'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWoodCalcMethod: TcxGridDBColumn
        DataBinding.FieldName = 'Calc Method'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWoodTileShape: TcxGridDBColumn
        DataBinding.FieldName = 'Tile Shape'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWoodWasteAddon: TcxGridDBColumn
        DataBinding.FieldName = 'Waste Addon'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWoodWidth: TcxGridDBColumn
        DataBinding.FieldName = 'Width'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWoodLength: TcxGridDBColumn
        DataBinding.FieldName = 'Length'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWoodThickness: TcxGridDBColumn
        DataBinding.FieldName = 'Thickness'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWoodMaxLength: TcxGridDBColumn
        DataBinding.FieldName = 'MaxLength'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWoodMinLength: TcxGridDBColumn
        DataBinding.FieldName = 'MinLength'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWoodSalesPrice: TcxGridDBColumn
        DataBinding.FieldName = 'SalesPrice'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWoodCostPrice: TcxGridDBColumn
        DataBinding.FieldName = 'CostPrice'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWoodBoxSalesPrice: TcxGridDBColumn
        DataBinding.FieldName = 'BoxSalesPrice'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWoodBoxCostPrice: TcxGridDBColumn
        DataBinding.FieldName = 'BoxCostPrice'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWoodBoxName: TcxGridDBColumn
        DataBinding.FieldName = 'BoxName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWoodUnitsperBox: TcxGridDBColumn
        DataBinding.FieldName = 'Units per Box'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWoodSellByBox: TcxGridDBColumn
        DataBinding.FieldName = 'SellByBox'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWoodIsTaxable: TcxGridDBColumn
        DataBinding.FieldName = 'IsTaxable'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWoodVendor: TcxGridDBColumn
        DataBinding.FieldName = 'Vendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWoodVendorSku: TcxGridDBColumn
        DataBinding.FieldName = 'VendorSku'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWoodManufacturer: TcxGridDBColumn
        DataBinding.FieldName = 'Manufacturer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object tvArea: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsArea
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvAreaNoSKU
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsView.GroupByBox = False
      object tvAreaNoSKU: TcxGridDBColumn
        DataBinding.FieldName = 'No./SKU'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAreaColor: TcxGridDBColumn
        DataBinding.FieldName = 'Color'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAreaPath: TcxGridDBColumn
        DataBinding.FieldName = 'Path'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAreaType: TcxGridDBColumn
        DataBinding.FieldName = 'Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAreaDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAreaTrade: TcxGridDBColumn
        DataBinding.FieldName = 'Trade'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAreaUnit: TcxGridDBColumn
        DataBinding.FieldName = 'Unit'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAreaWasteAddon: TcxGridDBColumn
        DataBinding.FieldName = 'Waste Addon'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAreaSalesPrice: TcxGridDBColumn
        DataBinding.FieldName = 'SalesPrice'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAreaCostPrice: TcxGridDBColumn
        DataBinding.FieldName = 'CostPrice'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAreaBoxSalesPrice: TcxGridDBColumn
        DataBinding.FieldName = 'BoxSalesPrice'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAreaBoxCostPrice: TcxGridDBColumn
        DataBinding.FieldName = 'BoxCostPrice'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAreaBoxName: TcxGridDBColumn
        DataBinding.FieldName = 'BoxName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAreaUnitsperBox: TcxGridDBColumn
        DataBinding.FieldName = 'Units per Box'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAreaSellByBox: TcxGridDBColumn
        DataBinding.FieldName = 'SellByBox'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAreaIsTaxable: TcxGridDBColumn
        DataBinding.FieldName = 'IsTaxable'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAreaIsAddOn: TcxGridDBColumn
        DataBinding.FieldName = 'IsAddOn'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAreaVendor: TcxGridDBColumn
        DataBinding.FieldName = 'Vendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAreaVendorSku: TcxGridDBColumn
        DataBinding.FieldName = 'VendorSku'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAreaManufacturer: TcxGridDBColumn
        DataBinding.FieldName = 'Manufacturer'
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
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLinearColor: TcxGridDBColumn
        DataBinding.FieldName = 'Color'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLinearPath: TcxGridDBColumn
        DataBinding.FieldName = 'Path'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLinearType: TcxGridDBColumn
        DataBinding.FieldName = 'Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLinearDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLinearTrade: TcxGridDBColumn
        DataBinding.FieldName = 'Trade'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLinearUnit: TcxGridDBColumn
        DataBinding.FieldName = 'Unit'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLinearWasteAddon: TcxGridDBColumn
        DataBinding.FieldName = 'Waste Addon'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLinearWidth: TcxGridDBColumn
        DataBinding.FieldName = 'Width'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLinearSalesPrice: TcxGridDBColumn
        DataBinding.FieldName = 'SalesPrice'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLinearCostPrice: TcxGridDBColumn
        DataBinding.FieldName = 'CostPrice'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLinearBoxSalesPrice: TcxGridDBColumn
        DataBinding.FieldName = 'BoxSalesPrice'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLinearBoxCostPrice: TcxGridDBColumn
        DataBinding.FieldName = 'BoxCostPrice'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLinearBoxName: TcxGridDBColumn
        DataBinding.FieldName = 'BoxName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLinearUnitsperBox: TcxGridDBColumn
        DataBinding.FieldName = 'Units per Box'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLinearSellByBox: TcxGridDBColumn
        DataBinding.FieldName = 'SellByBox'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLinearIsTaxable: TcxGridDBColumn
        DataBinding.FieldName = 'IsTaxable'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLinearIsAddOn: TcxGridDBColumn
        DataBinding.FieldName = 'IsAddOn'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLinearVendor: TcxGridDBColumn
        DataBinding.FieldName = 'Vendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLinearVendorSku: TcxGridDBColumn
        DataBinding.FieldName = 'VendorSku'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvLinearManufacturer: TcxGridDBColumn
        DataBinding.FieldName = 'Manufacturer'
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
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCountColor: TcxGridDBColumn
        DataBinding.FieldName = 'Color'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCountPath: TcxGridDBColumn
        DataBinding.FieldName = 'Path'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCountType: TcxGridDBColumn
        DataBinding.FieldName = 'Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCountDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCountTrade: TcxGridDBColumn
        DataBinding.FieldName = 'Trade'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCountUnit: TcxGridDBColumn
        DataBinding.FieldName = 'Unit'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCountWasteAddon: TcxGridDBColumn
        DataBinding.FieldName = 'Waste Addon'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCountSalesPrice: TcxGridDBColumn
        DataBinding.FieldName = 'SalesPrice'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCountCostPrice: TcxGridDBColumn
        DataBinding.FieldName = 'CostPrice'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCountBoxSalesPrice: TcxGridDBColumn
        DataBinding.FieldName = 'BoxSalesPrice'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCountBoxCostPrice: TcxGridDBColumn
        DataBinding.FieldName = 'BoxCostPrice'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCountBoxName: TcxGridDBColumn
        DataBinding.FieldName = 'BoxName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCountUnitsperBox: TcxGridDBColumn
        DataBinding.FieldName = 'Units per Box'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCountSellByBox: TcxGridDBColumn
        DataBinding.FieldName = 'SellByBox'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCountIsTaxable: TcxGridDBColumn
        DataBinding.FieldName = 'IsTaxable'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCountIsAddOn: TcxGridDBColumn
        DataBinding.FieldName = 'IsAddOn'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCountVendor: TcxGridDBColumn
        DataBinding.FieldName = 'Vendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCountVendorSku: TcxGridDBColumn
        DataBinding.FieldName = 'VendorSku'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvCountManufacturer: TcxGridDBColumn
        DataBinding.FieldName = 'Manufacturer'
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
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvGeneralColor: TcxGridDBColumn
        DataBinding.FieldName = 'Color'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvGeneralPath: TcxGridDBColumn
        DataBinding.FieldName = 'Path'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvGeneralType: TcxGridDBColumn
        DataBinding.FieldName = 'Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvGeneralDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvGeneralTrade: TcxGridDBColumn
        DataBinding.FieldName = 'Trade'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvGeneralUnit: TcxGridDBColumn
        DataBinding.FieldName = 'Unit'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvGeneralWasteAddon: TcxGridDBColumn
        DataBinding.FieldName = 'Waste Addon'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvGeneralSalesPrice: TcxGridDBColumn
        DataBinding.FieldName = 'SalesPrice'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvGeneralCostPrice: TcxGridDBColumn
        DataBinding.FieldName = 'CostPrice'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvGeneralBoxSalesPrice: TcxGridDBColumn
        DataBinding.FieldName = 'BoxSalesPrice'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvGeneralBoxCostPrice: TcxGridDBColumn
        DataBinding.FieldName = 'BoxCostPrice'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvGeneralBoxName: TcxGridDBColumn
        DataBinding.FieldName = 'BoxName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvGeneralUnitsperBox: TcxGridDBColumn
        DataBinding.FieldName = 'Units per Box'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvGeneralSellByBox: TcxGridDBColumn
        DataBinding.FieldName = 'SellByBox'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvGeneralIsTaxable: TcxGridDBColumn
        DataBinding.FieldName = 'IsTaxable'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvGeneralIsAddOn: TcxGridDBColumn
        DataBinding.FieldName = 'IsAddOn'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvGeneralVendor: TcxGridDBColumn
        DataBinding.FieldName = 'Vendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvGeneralVendorSku: TcxGridDBColumn
        DataBinding.FieldName = 'VendorSku'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvGeneralManufacturer: TcxGridDBColumn
        DataBinding.FieldName = 'Manufacturer'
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
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvVolumeColor: TcxGridDBColumn
        DataBinding.FieldName = 'Color'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvVolumePath: TcxGridDBColumn
        DataBinding.FieldName = 'Path'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvVolumeType: TcxGridDBColumn
        DataBinding.FieldName = 'Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvVolumeDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvVolumeTrade: TcxGridDBColumn
        DataBinding.FieldName = 'Trade'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvVolumeUnit: TcxGridDBColumn
        DataBinding.FieldName = 'Unit'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvVolumeWasteAddon: TcxGridDBColumn
        DataBinding.FieldName = 'Waste Addon'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvVolumeSalesPrice: TcxGridDBColumn
        DataBinding.FieldName = 'SalesPrice'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvVolumeCostPrice: TcxGridDBColumn
        DataBinding.FieldName = 'CostPrice'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvVolumeBoxSalesPrice: TcxGridDBColumn
        DataBinding.FieldName = 'BoxSalesPrice'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvVolumeBoxCostPrice: TcxGridDBColumn
        DataBinding.FieldName = 'BoxCostPrice'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvVolumeBoxName: TcxGridDBColumn
        DataBinding.FieldName = 'BoxName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvVolumeUnitsperBox: TcxGridDBColumn
        DataBinding.FieldName = 'Units per Box'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvVolumeSellByBox: TcxGridDBColumn
        DataBinding.FieldName = 'SellByBox'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvVolumeIsTaxable: TcxGridDBColumn
        DataBinding.FieldName = 'IsTaxable'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvVolumeIsAddOn: TcxGridDBColumn
        DataBinding.FieldName = 'IsAddOn'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvVolumeVendor: TcxGridDBColumn
        DataBinding.FieldName = 'Vendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvVolumeVendorSku: TcxGridDBColumn
        DataBinding.FieldName = 'VendorSku'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvVolumeManufacturer: TcxGridDBColumn
        DataBinding.FieldName = 'Manufacturer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object lvRoll: TcxGridLevel
      Caption = 'Roll'
      GridView = tvRoll
    end
    object lvTile: TcxGridLevel
      Caption = 'Tile'
      GridView = tvTile
    end
    object lvWood: TcxGridLevel
      Caption = 'Wood'
      GridView = tvWood
    end
    object lvArea: TcxGridLevel
      Caption = 'Area'
      GridView = tvArea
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
  end
  object qryRoll: TFDQuery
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
      #9',FORMAT(P.Width,'#39'0.0000'#39') + '#39'"'#39' AS Width'#9#9#9#9#9#9'--H'
      #9',FORMAT(P.Length,'#39'0.0000'#39') + '#39'"'#39' AS Length'#9#9#9#9#9#9'--I'
      
        #9',FORMAT(P.HorizontalRepeat,'#39'0.0000'#39') + '#39'"'#39' AS [Horizontal Repea' +
        't]'#9'--J'
      
        #9',FORMAT(P.HorizontalDrop,'#39'0.0000'#39') + '#39'"'#39' AS [Horizontal Drop]'#9'-' +
        '-K'
      
        #9',FORMAT(P.VerticalRepeat,'#39'0.0000'#39') + '#39'"'#39' AS [Vertical Repeat]'#9'-' +
        '-L'
      #9',FORMAT(P.VerticalDrop,'#39'0.0000'#39') + '#39'"'#39' AS [Vertical Drop]'#9#9'--M'
      #9',P.SalesPrice AS [SalesPrice]'#9#9#9#9#9#9#9#9#9'--N'
      #9',P.CostPrice AS [CostPrice]'#9#9#9#9#9#9#9#9#9#9'--O'
      #9',P.BoxSalesPrice AS [BoxSalesPrice]'#9#9#9#9#9#9#9#9'--P'
      #9',P.BoxCostPrice AS [BoxCostPrice]'#9#9#9#9#9#9#9#9'--Q'
      #9',P.SellByBox AS [SellByBox]'#9#9#9#9#9#9#9#9#9#9'--R'
      #9',NULL AS [IsTaxable]'#9#9#9#9#9#9#9#9#9#9#9'--S'
      #9',P.Vendor AS [Vendor]'#9#9#9#9#9#9#9#9#9#9#9'--T'
      #9',P.VendorSKU AS [VendorSku]'#9#9#9#9#9#9#9#9#9#9'--U'
      #9',P.Manufacturer AS [Manufacturer]'#9#9#9#9#9#9#9#9'--V'
      'FROM vMeasureSquareProducts P'
      'WHERE P.MaterialTypeID IN (13,15) AND P.ClosedDate IS NULL')
    Left = 88
    Top = 64
  end
  object dsRoll: TDataSource
    DataSet = qryRoll
    Left = 88
    Top = 96
  end
  object qryTile: TFDQuery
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
      'WHERE P.MaterialTypeID IN (2,3,18) AND P.ClosedDate IS NULL')
    Left = 120
    Top = 64
  end
  object dsTile: TDataSource
    DataSet = qryTile
    Left = 120
    Top = 96
  end
  object qryWood: TFDQuery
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
      #9',FORMAT(P.MaxLength,'#39'0.0000'#39') + '#39'"'#39'  AS [MaxLength]'#9#9#9#9'--N'
      #9',FORMAT(P.MinLength,'#39'0.0000'#39') + '#39'"'#39'  AS [MinLength]'#9#9#9#9'--O'
      #9',P.SalesPrice AS [SalesPrice]'#9#9#9#9#9#9#9#9#9'--P'
      #9',P.CostPrice AS [CostPrice]'#9#9#9#9#9#9#9#9#9#9'--Q'
      #9',P.BoxSalesPrice AS [BoxSalesPrice]'#9#9#9#9#9#9#9#9'--R'
      #9',P.BoxCostPrice AS [BoxCostPrice]'#9#9#9#9#9#9#9#9'--S'
      #9',NULL AS [BoxName]'#9#9#9#9#9#9#9#9#9#9#9#9'--T'
      #9',P.UnitsPerBox AS [Units per Box]'#9#9#9#9#9#9#9#9'--U'
      #9',P.SellByBox AS [SellByBox]'#9#9#9#9#9#9#9#9#9#9'--V'
      #9',NULL AS [IsTaxable]'#9#9#9#9#9#9#9#9#9#9#9'--W'
      #9',P.Vendor AS [Vendor]'#9#9#9#9#9#9#9#9#9#9#9'--X'
      #9',P.VendorSKU AS [VendorSku]'#9#9#9#9#9#9#9#9#9#9'--Y'
      #9',P.Manufacturer AS [Manufacturer]'#9#9#9#9#9#9#9#9'--Z'
      'FROM vMeasureSquareProducts P'
      'WHERE P.MaterialTypeID IN (16,17) AND P.ClosedDate IS NULL')
    Left = 152
    Top = 64
  end
  object dsWood: TDataSource
    DataSet = qryWood
    Left = 152
    Top = 96
  end
  object qryArea: TFDQuery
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
      'WHERE P.MaterialTypeID IN (1,19,20) AND P.ClosedDate IS NULL')
    Left = 184
    Top = 64
  end
  object dsArea: TDataSource
    DataSet = qryArea
    Left = 184
    Top = 96
  end
  object qryLinear: TFDQuery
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
      #9',FORMAT(P.Width,'#39'0.0000'#39') + '#39'"'#39' AS Width'#9#9#9#9#9#9'--I'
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
      'WHERE P.MaterialTypeID IN (6,7,8,9,10) AND P.ClosedDate IS NULL')
    Left = 216
    Top = 64
  end
  object dsLinear: TDataSource
    DataSet = qryLinear
    Left = 216
    Top = 96
  end
  object qryCount: TFDQuery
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
    Left = 248
    Top = 64
  end
  object dsCount: TDataSource
    DataSet = qryCount
    Left = 248
    Top = 96
  end
  object qryGeneral: TFDQuery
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
      'WHERE P.MaterialTypeID IN (21,22) AND P.ClosedDate IS NULL')
    Left = 280
    Top = 64
  end
  object dsGeneral: TDataSource
    DataSet = qryGeneral
    Left = 280
    Top = 96
  end
  object qryVolume: TFDQuery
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
    Left = 312
    Top = 64
  end
  object dsVolume: TDataSource
    DataSet = qryVolume
    Left = 312
    Top = 96
  end
end
