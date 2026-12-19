inherited frmMeasureSquareProducts: TfrmMeasureSquareProducts
  Left = 2104
  Top = 53
  Caption = 'Measure Square Products'
  ClientHeight = 795
  ClientWidth = 1432
  Menu = MainMenu1
  Position = poOwnerFormCenter
  ExplicitWidth = 1446
  ExplicitHeight = 855
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 776
    Width = 1432
    ExplicitTop = 775
    ExplicitWidth = 1428
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 1432
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 1428
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 383
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmMeasureSquareProducts.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProducts
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProducts
      end
      object ToolButton1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 86
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPreview: TPCTPrintPreview
        Left = 125
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPageSetup: TPCTPageSetup
        Left = 164
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Page Setup'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton3: TToolButton
        Left = 203
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 211
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProducts
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProducts
      end
      object ToolButton4: TToolButton
        Left = 289
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 12
        Style = tbsSeparator
      end
      object btnNew: TToolButton
        Left = 297
        Top = 0
        Hint = 'Create a New Permit P F L'
        Caption = 'New Reason'
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnNewClick
      end
      object ToolButton2: TToolButton
        Left = 336
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object btnExportExcel: TToolButton
        Left = 344
        Top = 0
        Hint = 'Export to Excel'
        Caption = 'Export to Excel'
        ImageIndex = 11
        ParentShowHint = False
        ShowHint = True
        OnClick = btnExportExcelClick
      end
    end
    object btnExportStoneTile: TButton
      Left = 407
      Top = 8
      Width = 200
      Height = 25
      Caption = 'Export to Measure Square Stone && Tile'
      TabOrder = 1
      OnClick = btnExportStoneTileClick
    end
    object btnExport8: TButton
      Left = 632
      Top = 8
      Width = 200
      Height = 25
      Caption = 'Export to Measure Square 8'
      TabOrder = 2
      OnClick = btnExport8Click
    end
    object cbDebugMode: TCheckBox
      Left = 1312
      Top = 8
      Width = 97
      Height = 17
      Caption = 'Debug Mode'
      TabOrder = 3
      Visible = False
      OnClick = cbDebugModeClick
    end
    object btnImport: TButton
      Left = 1016
      Top = 8
      Width = 200
      Height = 25
      Caption = 'Import Vendor Price List'
      TabOrder = 4
      Visible = False
      OnClick = btnImportClick
    end
  end
  object grdProducts: TcxGrid [2]
    Left = 0
    Top = 41
    Width = 1432
    Height = 431
    Align = alClient
    TabOrder = 2
    ExplicitWidth = 1428
    ExplicitHeight = 430
    object tvProducts: TcxGridDBTableView
      OnDblClick = tvProductsDblClick
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvProductsEditing
      DataController.DataSource = dsProducts
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvProductsProductLine
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsSelection.MultiSelect = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmMeasureSquareProducts.styOddRow
      OnCustomDrawColumnHeader = tvProductsCustomDrawColumnHeader
      object tvProductsID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvProductsProductLineID: TcxGridDBColumn
        DataBinding.FieldName = 'ProductLineID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvProductsMeasureSquareTypeID: TcxGridDBColumn
        DataBinding.FieldName = 'MeasureSquareTypeID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvProductsMaterialTypeID: TcxGridDBColumn
        DataBinding.FieldName = 'MaterialTypeID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvProductsUOMID: TcxGridDBColumn
        Caption = 'UOM ID'
        DataBinding.FieldName = 'UOMID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvProductsCalcMethodID: TcxGridDBColumn
        Caption = 'Calc Method ID'
        DataBinding.FieldName = 'CalcMethodID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvProductsShapeID: TcxGridDBColumn
        Caption = 'Shape ID'
        DataBinding.FieldName = 'ShapeID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvProductsManufacturerID: TcxGridDBColumn
        Caption = 'Manufacturer ID'
        DataBinding.FieldName = 'ManufacturerID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvProductsVendorID: TcxGridDBColumn
        Caption = 'Vendor ID'
        DataBinding.FieldName = 'VendorID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvProductsProductLine: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'ProductLine'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupIndex = 0
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 125
      end
      object tvProductsType: TcxGridDBColumn
        Caption = 'Measure Square Type'
        DataBinding.FieldName = 'Type'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvProductsSKU: TcxGridDBColumn
        Caption = 'Product Name / SKU'
        DataBinding.FieldName = 'SKU'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 150
      end
      object tvProductsColor: TcxGridDBColumn
        DataBinding.FieldName = 'Color'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        OnGetDisplayText = tvProductsColorGetDisplayText
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvProductsColorStylesGetContentStyle
        VisibleForCustomization = False
        Width = 75
      end
      object tvProductsProductColor: TcxGridDBColumn
        Caption = 'Color'
        DataBinding.FieldName = 'ProductColor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProductsFinish: TcxGridDBColumn
        DataBinding.FieldName = 'Finish'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProductsMaterialType: TcxGridDBColumn
        Caption = 'Type'
        DataBinding.FieldName = 'MaterialType'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvProductsDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvProductsUOM: TcxGridDBColumn
        Caption = 'Units of Measure'
        DataBinding.FieldName = 'UOM'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProductsCalcMethod: TcxGridDBColumn
        Caption = 'Calc Method'
        DataBinding.FieldName = 'CalcMethod'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProductsShape: TcxGridDBColumn
        DataBinding.FieldName = 'Shape'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvProductsWasteAddon: TcxGridDBColumn
        Caption = 'Waste Addon'
        DataBinding.FieldName = 'WasteAddon'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00 %'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvProductsWidth: TcxGridDBColumn
        DataBinding.FieldName = 'Width'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvProductsLength: TcxGridDBColumn
        DataBinding.FieldName = 'Length'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvProductsHeight: TcxGridDBColumn
        DataBinding.FieldName = 'Height'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvProductsPieceLength: TcxGridDBColumn
        Caption = 'Piece Length'
        DataBinding.FieldName = 'PieceLength'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvProductsThickness: TcxGridDBColumn
        DataBinding.FieldName = 'Thickness'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvProductsSalesPrice: TcxGridDBColumn
        Caption = 'Sales Price'
        DataBinding.FieldName = 'SalesPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProductsCostPrice: TcxGridDBColumn
        Caption = 'Cost Price'
        DataBinding.FieldName = 'CostPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProductsBoxSalesPrice: TcxGridDBColumn
        Caption = 'Box Sales Price'
        DataBinding.FieldName = 'BoxSalesPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProductsBoxCostPrice: TcxGridDBColumn
        Caption = 'Box Cost Price'
        DataBinding.FieldName = 'BoxCostPrice'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProductsCostExpiration: TcxGridDBColumn
        Caption = 'Cost Expir. Date'
        DataBinding.FieldName = 'CostExpiration'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvProductsPriceGroup: TcxGridDBColumn
        DataBinding.FieldName = 'PriceGroup'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvProductsSellByBox: TcxGridDBColumn
        Caption = 'Sell By Box'
        DataBinding.FieldName = 'SellByBox'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = True
          end
          item
            Description = 'No'
            Value = False
          end
          item
          end>
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvProductsUnitsPerBox: TcxGridDBColumn
        Caption = 'Units Per Box'
        DataBinding.FieldName = 'UnitsPerBox'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvProductsIsAddon: TcxGridDBColumn
        Caption = 'Is Addon'
        DataBinding.FieldName = 'IsAddon'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = True
          end
          item
            Description = 'No'
            Value = False
          end
          item
          end>
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvProductsVendor: TcxGridDBColumn
        DataBinding.FieldName = 'Vendor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvProductsVendorSKU: TcxGridDBColumn
        Caption = 'Vendor SKU'
        DataBinding.FieldName = 'VendorSKU'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvProductsManufacturer: TcxGridDBColumn
        DataBinding.FieldName = 'Manufacturer'
        DataBinding.IsNullValueType = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvProductsHorizontalRepeat: TcxGridDBColumn
        Caption = 'Horizontal Repeat'
        DataBinding.FieldName = 'HorizontalRepeat'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvProductsHorizontalDrop: TcxGridDBColumn
        Caption = 'Horizontal Drop'
        DataBinding.FieldName = 'HorizontalDrop'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvProductsVerticalRepeat: TcxGridDBColumn
        Caption = 'Vertical Repeat'
        DataBinding.FieldName = 'VerticalRepeat'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvProductsVerticalDrop: TcxGridDBColumn
        Caption = 'Vertical Drop'
        DataBinding.FieldName = 'VerticalDrop'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvProductsRoom: TcxGridDBColumn
        Caption = 'Showroom Room'
        DataBinding.FieldName = 'Room'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvProductsWall: TcxGridDBColumn
        Caption = 'Showroom Wall'
        DataBinding.FieldName = 'Wall'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvProductsDesignation: TcxGridDBColumn
        Caption = 'Showroom Designation'
        DataBinding.FieldName = 'Designation'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvProductsSection: TcxGridDBColumn
        Caption = 'Showroom Section'
        DataBinding.FieldName = 'Section'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvProductsSlot: TcxGridDBColumn
        Caption = 'Showroom Slot'
        DataBinding.FieldName = 'Slot'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvProductsClosedBy: TcxGridDBColumn
        Caption = 'Closed By'
        DataBinding.FieldName = 'ClosedBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvProductsClosedDate: TcxGridDBColumn
        Caption = 'Closed Date'
        DataBinding.FieldName = 'ClosedDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvProductsClosedReason: TcxGridDBColumn
        Caption = 'Closed Reason'
        DataBinding.FieldName = 'ClosedReason'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
    end
    object lvProducts: TcxGridLevel
      GridView = tvProducts
    end
  end
  object pnlExport: TPanel [3]
    Left = 0
    Top = 472
    Width = 1432
    Height = 304
    Align = alBottom
    TabOrder = 3
    Visible = False
    ExplicitTop = 471
    ExplicitWidth = 1428
    object grdExport8: TcxGrid
      Left = 1
      Top = 1
      Width = 536
      Height = 302
      Align = alLeft
      TabOrder = 0
      RootLevelOptions.DetailTabsPosition = dtpTop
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
          OnGetDisplayText = tvProductsColorGetDisplayText
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvProductsColorStylesGetContentStyle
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
          OnGetDisplayText = tvProductsColorGetDisplayText
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvProductsColorStylesGetContentStyle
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
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvTileCostPrice: TcxGridDBColumn
          DataBinding.FieldName = 'CostPrice'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvTileBoxSalesPrice: TcxGridDBColumn
          DataBinding.FieldName = 'BoxSalesPrice'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvTileBoxCostPrice: TcxGridDBColumn
          DataBinding.FieldName = 'BoxCostPrice'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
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
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWoodColor: TcxGridDBColumn
          DataBinding.FieldName = 'Color'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          OnGetDisplayText = tvProductsColorGetDisplayText
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvProductsColorStylesGetContentStyle
          Width = 75
        end
        object tvWoodPath: TcxGridDBColumn
          DataBinding.FieldName = 'Path'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWoodType: TcxGridDBColumn
          DataBinding.FieldName = 'Type'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWoodDescription: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWoodTrade: TcxGridDBColumn
          DataBinding.FieldName = 'Trade'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWoodUnit: TcxGridDBColumn
          DataBinding.FieldName = 'Unit'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWoodCalcMethod: TcxGridDBColumn
          DataBinding.FieldName = 'Calc Method'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWoodTileShape: TcxGridDBColumn
          DataBinding.FieldName = 'Tile Shape'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWoodWasteAddon: TcxGridDBColumn
          DataBinding.FieldName = 'Waste Addon'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWoodWidth: TcxGridDBColumn
          DataBinding.FieldName = 'Width'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWoodLength: TcxGridDBColumn
          DataBinding.FieldName = 'Length'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWoodThickness: TcxGridDBColumn
          DataBinding.FieldName = 'Thickness'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWoodMaxLength: TcxGridDBColumn
          DataBinding.FieldName = 'MaxLength'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWoodMinLength: TcxGridDBColumn
          DataBinding.FieldName = 'MinLength'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWoodSalesPrice: TcxGridDBColumn
          DataBinding.FieldName = 'SalesPrice'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;-,0.00'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWoodCostPrice: TcxGridDBColumn
          DataBinding.FieldName = 'CostPrice'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;-,0.00'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWoodBoxSalesPrice: TcxGridDBColumn
          DataBinding.FieldName = 'BoxSalesPrice'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;-,0.00'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWoodBoxCostPrice: TcxGridDBColumn
          DataBinding.FieldName = 'BoxCostPrice'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;-,0.00'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWoodBoxName: TcxGridDBColumn
          DataBinding.FieldName = 'BoxName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWoodUnitsperBox: TcxGridDBColumn
          DataBinding.FieldName = 'Units per Box'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWoodSellByBox: TcxGridDBColumn
          DataBinding.FieldName = 'SellByBox'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWoodIsTaxable: TcxGridDBColumn
          DataBinding.FieldName = 'IsTaxable'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWoodVendor: TcxGridDBColumn
          DataBinding.FieldName = 'Vendor'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWoodVendorSku: TcxGridDBColumn
          DataBinding.FieldName = 'VendorSku'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvWoodManufacturer: TcxGridDBColumn
          DataBinding.FieldName = 'Manufacturer'
          DataBinding.IsNullValueType = True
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
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvAreaColor: TcxGridDBColumn
          DataBinding.FieldName = 'Color'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          OnGetDisplayText = tvProductsColorGetDisplayText
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvProductsColorStylesGetContentStyle
          Width = 75
        end
        object tvAreaPath: TcxGridDBColumn
          DataBinding.FieldName = 'Path'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvAreaType: TcxGridDBColumn
          DataBinding.FieldName = 'Type'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvAreaDescription: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvAreaTrade: TcxGridDBColumn
          DataBinding.FieldName = 'Trade'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvAreaUnit: TcxGridDBColumn
          DataBinding.FieldName = 'Unit'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvAreaWasteAddon: TcxGridDBColumn
          DataBinding.FieldName = 'Waste Addon'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvAreaSalesPrice: TcxGridDBColumn
          DataBinding.FieldName = 'SalesPrice'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;-,0.00'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvAreaCostPrice: TcxGridDBColumn
          DataBinding.FieldName = 'CostPrice'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;-,0.00'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvAreaBoxSalesPrice: TcxGridDBColumn
          DataBinding.FieldName = 'BoxSalesPrice'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;-,0.00'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvAreaBoxCostPrice: TcxGridDBColumn
          DataBinding.FieldName = 'BoxCostPrice'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;-,0.00'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvAreaBoxName: TcxGridDBColumn
          DataBinding.FieldName = 'BoxName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvAreaUnitsperBox: TcxGridDBColumn
          DataBinding.FieldName = 'Units per Box'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvAreaSellByBox: TcxGridDBColumn
          DataBinding.FieldName = 'SellByBox'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvAreaIsTaxable: TcxGridDBColumn
          DataBinding.FieldName = 'IsTaxable'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvAreaIsAddOn: TcxGridDBColumn
          DataBinding.FieldName = 'IsAddOn'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvAreaVendor: TcxGridDBColumn
          DataBinding.FieldName = 'Vendor'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvAreaVendorSku: TcxGridDBColumn
          DataBinding.FieldName = 'VendorSku'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvAreaManufacturer: TcxGridDBColumn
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
          OnGetDisplayText = tvProductsColorGetDisplayText
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvProductsColorStylesGetContentStyle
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
        object tvLinearWidth: TcxGridDBColumn
          DataBinding.FieldName = 'Width'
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
          OnGetDisplayText = tvProductsColorGetDisplayText
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvProductsColorStylesGetContentStyle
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
          OnGetDisplayText = tvProductsColorGetDisplayText
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvProductsColorStylesGetContentStyle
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
          OnGetDisplayText = tvProductsColorGetDisplayText
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvProductsColorStylesGetContentStyle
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
    object grdExportStone: TcxGrid
      Left = 537
      Top = 1
      Width = 894
      Height = 302
      Align = alClient
      TabOrder = 1
      RootLevelOptions.DetailTabsPosition = dtpTop
      ExplicitWidth = 890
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
          OnGetDisplayText = tvProductsColorGetDisplayText
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvProductsColorStylesGetContentStyle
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
      object cxGridDBTableView1: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsTile
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = cxGridDBColumn1
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsView.GroupByBox = False
        object cxGridDBColumn1: TcxGridDBColumn
          DataBinding.FieldName = 'No./SKU'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn2: TcxGridDBColumn
          DataBinding.FieldName = 'Color'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          OnGetDisplayText = tvProductsColorGetDisplayText
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvProductsColorStylesGetContentStyle
          Width = 75
        end
        object cxGridDBColumn3: TcxGridDBColumn
          DataBinding.FieldName = 'Path'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn4: TcxGridDBColumn
          DataBinding.FieldName = 'Type'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn5: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn6: TcxGridDBColumn
          DataBinding.FieldName = 'Trade'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn7: TcxGridDBColumn
          DataBinding.FieldName = 'Unit'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn8: TcxGridDBColumn
          DataBinding.FieldName = 'Calc Method'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn9: TcxGridDBColumn
          DataBinding.FieldName = 'Tile Shape'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn10: TcxGridDBColumn
          DataBinding.FieldName = 'Waste Addon'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn11: TcxGridDBColumn
          DataBinding.FieldName = 'Width'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn12: TcxGridDBColumn
          DataBinding.FieldName = 'Length'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn13: TcxGridDBColumn
          DataBinding.FieldName = 'Thickness'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn14: TcxGridDBColumn
          DataBinding.FieldName = 'SalesPrice'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;-,0.00'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn15: TcxGridDBColumn
          DataBinding.FieldName = 'CostPrice'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;-,0.00'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn16: TcxGridDBColumn
          DataBinding.FieldName = 'BoxSalesPrice'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;-,0.00'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn17: TcxGridDBColumn
          DataBinding.FieldName = 'BoxCostPrice'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;-,0.00'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn18: TcxGridDBColumn
          DataBinding.FieldName = 'BoxName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn19: TcxGridDBColumn
          DataBinding.FieldName = 'Units per Box'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn20: TcxGridDBColumn
          DataBinding.FieldName = 'SellByBox'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn21: TcxGridDBColumn
          DataBinding.FieldName = 'IsTaxable'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn22: TcxGridDBColumn
          DataBinding.FieldName = 'Vendor'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn23: TcxGridDBColumn
          DataBinding.FieldName = 'VendorSku'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn24: TcxGridDBColumn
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
          OnGetDisplayText = tvProductsColorGetDisplayText
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvProductsColorStylesGetContentStyle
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
          OnGetDisplayText = tvProductsColorGetDisplayText
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvProductsColorStylesGetContentStyle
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
      object cxGridDBTableView2: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsLinear
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = cxGridDBColumn25
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsView.GroupByBox = False
        object cxGridDBColumn25: TcxGridDBColumn
          DataBinding.FieldName = 'No./SKU'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn26: TcxGridDBColumn
          DataBinding.FieldName = 'Color'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          OnGetDisplayText = tvProductsColorGetDisplayText
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvProductsColorStylesGetContentStyle
          Width = 75
        end
        object cxGridDBColumn27: TcxGridDBColumn
          DataBinding.FieldName = 'Path'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn28: TcxGridDBColumn
          DataBinding.FieldName = 'Type'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn29: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn30: TcxGridDBColumn
          DataBinding.FieldName = 'Trade'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn31: TcxGridDBColumn
          DataBinding.FieldName = 'Unit'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn32: TcxGridDBColumn
          DataBinding.FieldName = 'Waste Addon'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn33: TcxGridDBColumn
          DataBinding.FieldName = 'SalesPrice'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;-,0.00'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn34: TcxGridDBColumn
          DataBinding.FieldName = 'CostPrice'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;-,0.00'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn35: TcxGridDBColumn
          DataBinding.FieldName = 'BoxSalesPrice'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;-,0.00'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn36: TcxGridDBColumn
          DataBinding.FieldName = 'BoxCostPrice'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;-,0.00'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn37: TcxGridDBColumn
          DataBinding.FieldName = 'BoxName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn38: TcxGridDBColumn
          DataBinding.FieldName = 'Units per Box'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn39: TcxGridDBColumn
          DataBinding.FieldName = 'SellByBox'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn40: TcxGridDBColumn
          DataBinding.FieldName = 'IsTaxable'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn41: TcxGridDBColumn
          DataBinding.FieldName = 'IsAddOn'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn42: TcxGridDBColumn
          DataBinding.FieldName = 'Vendor'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn43: TcxGridDBColumn
          DataBinding.FieldName = 'VendorSku'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn44: TcxGridDBColumn
          DataBinding.FieldName = 'Manufacturer'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object cxGridDBTableView3: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsCount
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = cxGridDBColumn45
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsView.GroupByBox = False
        object cxGridDBColumn45: TcxGridDBColumn
          DataBinding.FieldName = 'No./SKU'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn46: TcxGridDBColumn
          DataBinding.FieldName = 'Color'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          OnGetDisplayText = tvProductsColorGetDisplayText
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvProductsColorStylesGetContentStyle
          Width = 75
        end
        object cxGridDBColumn47: TcxGridDBColumn
          DataBinding.FieldName = 'Path'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn48: TcxGridDBColumn
          DataBinding.FieldName = 'Type'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn49: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn50: TcxGridDBColumn
          DataBinding.FieldName = 'Trade'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn51: TcxGridDBColumn
          DataBinding.FieldName = 'Unit'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn52: TcxGridDBColumn
          DataBinding.FieldName = 'Waste Addon'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn53: TcxGridDBColumn
          DataBinding.FieldName = 'SalesPrice'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;-,0.00'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn54: TcxGridDBColumn
          DataBinding.FieldName = 'CostPrice'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;-,0.00'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn55: TcxGridDBColumn
          DataBinding.FieldName = 'BoxSalesPrice'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;-,0.00'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn56: TcxGridDBColumn
          DataBinding.FieldName = 'BoxCostPrice'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;-,0.00'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn57: TcxGridDBColumn
          DataBinding.FieldName = 'BoxName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn58: TcxGridDBColumn
          DataBinding.FieldName = 'Units per Box'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn59: TcxGridDBColumn
          DataBinding.FieldName = 'SellByBox'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn60: TcxGridDBColumn
          DataBinding.FieldName = 'IsTaxable'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn61: TcxGridDBColumn
          DataBinding.FieldName = 'IsAddOn'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn62: TcxGridDBColumn
          DataBinding.FieldName = 'Vendor'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn63: TcxGridDBColumn
          DataBinding.FieldName = 'VendorSku'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn64: TcxGridDBColumn
          DataBinding.FieldName = 'Manufacturer'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object cxGridDBTableView4: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsGeneral
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = cxGridDBColumn65
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsView.GroupByBox = False
        object cxGridDBColumn65: TcxGridDBColumn
          DataBinding.FieldName = 'No./SKU'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn66: TcxGridDBColumn
          DataBinding.FieldName = 'Color'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          OnGetDisplayText = tvProductsColorGetDisplayText
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvProductsColorStylesGetContentStyle
          Width = 75
        end
        object cxGridDBColumn67: TcxGridDBColumn
          DataBinding.FieldName = 'Path'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn68: TcxGridDBColumn
          DataBinding.FieldName = 'Type'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn69: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn70: TcxGridDBColumn
          DataBinding.FieldName = 'Trade'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn71: TcxGridDBColumn
          DataBinding.FieldName = 'Unit'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn72: TcxGridDBColumn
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
        object cxGridDBColumn73: TcxGridDBColumn
          DataBinding.FieldName = 'SalesPrice'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;-,0.00'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn74: TcxGridDBColumn
          DataBinding.FieldName = 'CostPrice'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;-,0.00'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn75: TcxGridDBColumn
          DataBinding.FieldName = 'BoxSalesPrice'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;-,0.00'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn76: TcxGridDBColumn
          DataBinding.FieldName = 'BoxCostPrice'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;-,0.00'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn77: TcxGridDBColumn
          DataBinding.FieldName = 'BoxName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn78: TcxGridDBColumn
          DataBinding.FieldName = 'Units per Box'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn79: TcxGridDBColumn
          DataBinding.FieldName = 'SellByBox'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn80: TcxGridDBColumn
          DataBinding.FieldName = 'IsTaxable'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn81: TcxGridDBColumn
          DataBinding.FieldName = 'IsAddOn'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn82: TcxGridDBColumn
          DataBinding.FieldName = 'Vendor'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn83: TcxGridDBColumn
          DataBinding.FieldName = 'VendorSku'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn84: TcxGridDBColumn
          DataBinding.FieldName = 'Manufacturer'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object cxGridDBTableView5: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsVolume
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = cxGridDBColumn85
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsView.GroupByBox = False
        object cxGridDBColumn85: TcxGridDBColumn
          DataBinding.FieldName = 'No./SKU'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn86: TcxGridDBColumn
          DataBinding.FieldName = 'Color'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          OnGetDisplayText = tvProductsColorGetDisplayText
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvProductsColorStylesGetContentStyle
          Width = 75
        end
        object cxGridDBColumn87: TcxGridDBColumn
          DataBinding.FieldName = 'Path'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn88: TcxGridDBColumn
          DataBinding.FieldName = 'Type'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn89: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn90: TcxGridDBColumn
          DataBinding.FieldName = 'Trade'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn91: TcxGridDBColumn
          DataBinding.FieldName = 'Unit'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn92: TcxGridDBColumn
          DataBinding.FieldName = 'Waste Addon'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn93: TcxGridDBColumn
          DataBinding.FieldName = 'SalesPrice'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;-,0.00'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn94: TcxGridDBColumn
          DataBinding.FieldName = 'CostPrice'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;-,0.00'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn95: TcxGridDBColumn
          DataBinding.FieldName = 'BoxSalesPrice'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;-,0.00'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn96: TcxGridDBColumn
          DataBinding.FieldName = 'BoxCostPrice'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00;-,0.00'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn97: TcxGridDBColumn
          DataBinding.FieldName = 'BoxName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn98: TcxGridDBColumn
          DataBinding.FieldName = 'Units per Box'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn99: TcxGridDBColumn
          DataBinding.FieldName = 'SellByBox'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn100: TcxGridDBColumn
          DataBinding.FieldName = 'IsTaxable'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn101: TcxGridDBColumn
          DataBinding.FieldName = 'IsAddOn'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn102: TcxGridDBColumn
          DataBinding.FieldName = 'Vendor'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn103: TcxGridDBColumn
          DataBinding.FieldName = 'VendorSku'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn104: TcxGridDBColumn
          DataBinding.FieldName = 'Manufacturer'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
      end
      object cxGridLevel1: TcxGridLevel
        Caption = 'Tile'
        GridView = cxGridDBTableView1
      end
      object cxGridLevel2: TcxGridLevel
        Caption = 'Linear'
        GridView = cxGridDBTableView2
      end
      object cxGridLevel3: TcxGridLevel
        Caption = 'Count'
        GridView = cxGridDBTableView3
      end
      object cxGridLevel4: TcxGridLevel
        Caption = 'General'
        GridView = cxGridDBTableView4
      end
      object cxGridLevel5: TcxGridLevel
        Caption = 'Volume'
        GridView = cxGridDBTableView5
      end
      object lvSurface: TcxGridLevel
        Caption = 'Surface'
        GridView = tvSurface
      end
      object lvCuttoSize: TcxGridLevel
        Caption = 'CuttoSize'
        GridView = tvCuttoSize
      end
      object lvWallBase: TcxGridLevel
        Caption = 'WallBase'
        GridView = tvWallBase
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 866
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 903
    Top = 4
  end
  inherited tmrCheckUpdate: TTimer
    Left = 830
    Top = 4
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 939
    Top = 4
  end
  object dsProducts: TDataSource
    DataSet = qryProducts
    Left = 128
    Top = 224
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 80
    Top = 104
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 976
    Top = 4
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdProducts
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Perint P F Ls')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45184.572318935180000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object qryProducts: TFDQuery
    Connection = dmMeasureSquareProducts.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM vMeasureSquareProducts')
    Left = 128
    Top = 168
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel|*.xlsx|All Files|*.*'
    Left = 288
    Top = 104
  end
  object MainMenu1: TMainMenu
    Left = 104
    Top = 344
    object Modules1: TMenuItem
      Caption = 'Modules'
      object ype1: TMenuItem
        Caption = 'Type'
        OnClick = ype1Click
      end
      object MaterialType1: TMenuItem
        Caption = 'Material Type'
        OnClick = MaterialType1Click
      end
      object Shape1: TMenuItem
        Caption = 'Shape'
        OnClick = Shape1Click
      end
      object rade1: TMenuItem
        Caption = 'Trade'
        OnClick = rade1Click
      end
      object Manufacturer1: TMenuItem
        Caption = 'Manufacturer'
        OnClick = Manufacturer1Click
      end
      object CalcMethod1: TMenuItem
        Caption = 'Calc Method'
        OnClick = CalcMethod1Click
      end
      object UnitofMeasure1: TMenuItem
        Caption = 'Unit of Measure'
        OnClick = UnitofMeasure1Click
      end
      object N1: TMenuItem
        Caption = '-'
      end
      object ShowroomRoom1: TMenuItem
        Caption = 'Showroom Room'
        OnClick = ShowroomRoom1Click
      end
      object ShowroomWall1: TMenuItem
        Caption = 'Showroom Wall'
        OnClick = ShowroomWall1Click
      end
      object ShowroomDesignation1: TMenuItem
        Caption = 'Showroom Designation'
        OnClick = ShowroomDesignation1Click
      end
      object ShowroomSection1: TMenuItem
        Caption = 'Showroom Section'
        OnClick = ShowroomSection1Click
      end
      object ShowroomSlot1: TMenuItem
        Caption = 'Showroom Slot'
        OnClick = ShowroomSlot1Click
      end
    end
  end
  object qryRoll8: TFDQuery
    Tag = 1
    Connection = dmMeasureSquareProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'P.SKU AS [No./SKU]'#9#9#9#9#9#9#9#9#9#9#9#9'--A'
      #9',P.Color AS [Color]'#9#9#9#9#9#9#9#9#9#9#9#9'--B'
      #9',P.Path AS [Path]'#9#9#9#9#9#9#9#9#9#9#9#9#9'--C'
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
    Left = 136
    Top = 552
  end
  object qryTile8: TFDQuery
    Tag = 1
    Connection = dmMeasureSquareProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'P.SKU AS [No./SKU]'#9#9#9#9#9#9#9#9#9#9#9#9'--A'
      #9',P.Color AS [Color]'#9#9#9#9#9#9#9#9#9#9#9#9'--B'
      #9',P.Path AS [Path]'#9#9#9#9#9#9#9#9#9#9#9#9#9'--C'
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
    Left = 168
    Top = 552
  end
  object qryWood8: TFDQuery
    Tag = 1
    Connection = dmMeasureSquareProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'P.SKU AS [No./SKU]'#9#9#9#9#9#9#9#9#9#9#9#9'--A'
      #9',P.Color AS [Color]'#9#9#9#9#9#9#9#9#9#9#9#9'--B'
      #9',P.Path AS [Path]'#9#9#9#9#9#9#9#9#9#9#9#9#9'--C'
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
    Left = 200
    Top = 552
  end
  object qryArea8: TFDQuery
    Tag = 1
    Connection = dmMeasureSquareProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'P.SKU AS [No./SKU]'#9#9#9#9#9#9#9#9#9#9#9#9'--A'
      #9',P.Color AS [Color]'#9#9#9#9#9#9#9#9#9#9#9#9'--B'
      #9',P.Path AS [Path]'#9#9#9#9#9#9#9#9#9#9#9#9#9'--C'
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
    Left = 232
    Top = 552
  end
  object qryLinear8: TFDQuery
    Tag = 1
    Connection = dmMeasureSquareProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'P.SKU AS [No./SKU]'#9#9#9#9#9#9#9#9#9#9#9#9'--A'
      #9',P.Color AS [Color]'#9#9#9#9#9#9#9#9#9#9#9#9'--B'
      #9',P.Path AS [Path]'#9#9#9#9#9#9#9#9#9#9#9#9#9'--C'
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
    Left = 264
    Top = 552
  end
  object qryCount8: TFDQuery
    Tag = 1
    Connection = dmMeasureSquareProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'P.SKU AS [No./SKU]'#9#9#9#9#9#9#9#9#9#9#9#9'--A'
      #9',P.Color AS [Color]'#9#9#9#9#9#9#9#9#9#9#9#9'--B'
      #9',P.Path AS [Path]'#9#9#9#9#9#9#9#9#9#9#9#9#9'--C'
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
    Left = 296
    Top = 552
  end
  object qryGeneral8: TFDQuery
    Tag = 1
    Connection = dmMeasureSquareProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'P.SKU AS [No./SKU]'#9#9#9#9#9#9#9#9#9#9#9#9'--A'
      #9',P.Color AS [Color]'#9#9#9#9#9#9#9#9#9#9#9#9'--B'
      #9',P.Path AS [Path]'#9#9#9#9#9#9#9#9#9#9#9#9#9'--C'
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
    Left = 328
    Top = 552
  end
  object qryVolume8: TFDQuery
    Tag = 1
    Connection = dmMeasureSquareProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'P.SKU AS [No./SKU]'#9#9#9#9#9#9#9#9#9#9#9#9'--A'
      #9',P.Color AS [Color]'#9#9#9#9#9#9#9#9#9#9#9#9'--B'
      #9',P.Path AS [Path]'#9#9#9#9#9#9#9#9#9#9#9#9#9'--C'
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
    Left = 360
    Top = 552
  end
  object dsRoll: TDataSource
    DataSet = qryRoll8
    Left = 136
    Top = 584
  end
  object dsTile: TDataSource
    DataSet = qryTile8
    Left = 168
    Top = 584
  end
  object dsWood: TDataSource
    DataSet = qryWood8
    Left = 200
    Top = 584
  end
  object dsArea: TDataSource
    DataSet = qryArea8
    Left = 232
    Top = 584
  end
  object dsLinear: TDataSource
    DataSet = qryLinear8
    Left = 264
    Top = 584
  end
  object dsCount: TDataSource
    DataSet = qryCount8
    Left = 296
    Top = 584
  end
  object dsGeneral: TDataSource
    DataSet = qryGeneral8
    Left = 328
    Top = 584
  end
  object dsVolume: TDataSource
    DataSet = qryVolume8
    Left = 360
    Top = 584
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
      #9',P.Color AS [Color]'#9#9#9#9#9#9#9#9#9#9#9#9'--B'
      #9',P.Path AS [Path]'#9#9#9#9#9#9#9#9#9#9#9#9#9'--C'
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
      'WHERE P.MaterialTypeID IN (2,3,4,5, 18) AND P.ClosedDate IS NULL')
    Left = 648
    Top = 568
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
      #9',P.Color AS [Color]'#9#9#9#9#9#9#9#9#9#9#9#9'--B'
      #9',P.Path AS [Path]'#9#9#9#9#9#9#9#9#9#9#9#9#9'--C'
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
    Left = 680
    Top = 568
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
      #9',P.Color AS [Color]'#9#9#9#9#9#9#9#9#9#9#9#9'--B'
      #9',P.Path AS [Path]'#9#9#9#9#9#9#9#9#9#9#9#9#9'--C'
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
    Left = 712
    Top = 568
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
      #9',P.Color AS [Color]'#9#9#9#9#9#9#9#9#9#9#9#9'--B'
      #9',P.Path AS [Path]'#9#9#9#9#9#9#9#9#9#9#9#9#9'--C'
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
    Left = 744
    Top = 568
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
      #9',P.Color AS [Color]'#9#9#9#9#9#9#9#9#9#9#9#9'--B'
      #9',P.Path AS [Path]'#9#9#9#9#9#9#9#9#9#9#9#9#9'--C'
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
    Left = 776
    Top = 568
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
      #9',P.Color AS [Color]'#9#9#9#9#9#9#9#9#9#9#9#9'--B'
      #9',P.Path AS [Path]'#9#9#9#9#9#9#9#9#9#9#9#9#9'--C'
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
    Left = 808
    Top = 568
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
      #9',P.Color AS [Color]'#9#9#9#9#9#9#9#9#9#9#9#9'--B'
      #9',P.Path AS [Path]'#9#9#9#9#9#9#9#9#9#9#9#9#9'--C'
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
    Left = 840
    Top = 568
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
      #9',P.Color AS [Color]'#9#9#9#9#9#9#9#9#9#9#9#9'--B'
      #9',P.Path AS [Path]'#9#9#9#9#9#9#9#9#9#9#9#9#9'--C'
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
    Left = 872
    Top = 568
  end
  object DataSource1: TDataSource
    DataSet = qryTileStone
    Left = 648
    Top = 600
  end
  object DataSource2: TDataSource
    DataSet = qryLinearStone
    Left = 680
    Top = 600
  end
  object DataSource3: TDataSource
    DataSet = qryCountStone
    Left = 712
    Top = 600
  end
  object DataSource4: TDataSource
    DataSet = qryGeneralStone
    Left = 744
    Top = 600
  end
  object DataSource5: TDataSource
    DataSet = qryVolumeStone
    Left = 776
    Top = 600
  end
  object dsSurface: TDataSource
    DataSet = qrySurfaceStone
    Left = 808
    Top = 600
  end
  object dsCutToSize: TDataSource
    DataSet = qryCutToSizeStone
    Left = 840
    Top = 600
  end
  object dsWallBase: TDataSource
    DataSet = qryWallBaseStone
    Left = 872
    Top = 600
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 288
    Top = 208
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
    end
  end
end
