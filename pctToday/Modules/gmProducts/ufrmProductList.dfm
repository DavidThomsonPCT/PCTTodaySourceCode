inherited frmProductList: TfrmProductList
  Left = 2104
  Top = 53
  Caption = 'Products'
  ClientHeight = 805
  ClientWidth = 1251
  Menu = MainMenu1
  Position = poOwnerFormCenter
  ExplicitWidth = 1265
  ExplicitHeight = 865
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 786
    Width = 1251
    ExplicitTop = 785
    ExplicitWidth = 1247
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 1251
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 1247
    object tbPCT: TToolBar
      Left = 1
      Top = 1
      Width = 8
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      DrawingStyle = dsGradient
      Images = dmProducts.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
    end
    object ToolBar1: TToolBar
      Left = 9
      Top = 1
      Width = 504
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmProducts.ButtonImageList
      TabOrder = 1
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProducts
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProducts
      end
      object ToolButton2: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object PCTPrint1: TPCTPrint
        Left = 86
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 125
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPageSetup1: TPCTPageSetup
        Left = 164
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Page Setup'
        ImageIndex = 10
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton3: TToolButton
        Left = 203
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 211
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProducts
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdProducts
      end
      object ToolButton4: TToolButton
        Left = 289
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnNew: TToolButton
        Left = 297
        Top = 0
        Hint = 'Click to Create New'
        Caption = 'New Product'
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnNewClick
      end
      object ToolButton5: TToolButton
        Left = 336
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object btnExportToExcel: TToolButton
        Left = 344
        Top = 0
        Caption = 'Export to Excel'
        ImageIndex = 12
        OnClick = btnExportToExcelClick
      end
      object ToolButton1: TToolButton
        Left = 383
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 13
        Style = tbsSeparator
      end
    end
  end
  object pnlMain: TPanel [2]
    Left = 0
    Top = 41
    Width = 1251
    Height = 745
    Align = alClient
    TabOrder = 2
    ExplicitWidth = 1247
    ExplicitHeight = 744
    object grdProducts: TcxGrid
      Left = 1
      Top = 1
      Width = 1249
      Height = 743
      Align = alClient
      TabOrder = 0
      RootLevelOptions.DetailTabsPosition = dtpTop
      OnFocusedViewChanged = grdProductsFocusedViewChanged
      ExplicitWidth = 1245
      ExplicitHeight = 742
      object tvAllProducts: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvAllProductsEditing
        DataController.DataSource = dsAllProducts
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ProductID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvAllProductsCategoryName
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvAllProductsProductTypeName
          end>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProducts.styOddRow
        OnCustomDrawColumnHeader = tvAllProductsCustomDrawColumnHeader
        object tvAllProductsManufacturerCount: TcxGridDBColumn
          Caption = '# of Mfg'
          DataBinding.FieldName = 'ManufacturerCount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvAllProductsProductID: TcxGridDBColumn
          Caption = 'Product ID'
          DataBinding.FieldName = 'ProductID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvAllProductsVendorCount: TcxGridDBColumn
          Caption = '# of Vendors'
          DataBinding.FieldName = 'VendorCount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 67
        end
        object tvAllProductsCompanyName: TcxGridDBColumn
          Caption = 'Vendor'
          DataBinding.FieldName = 'CompanyName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvAllProductsVendorDiscontinuedDate: TcxGridDBColumn
          Caption = 'Vendor Discontinued Date'
          DataBinding.FieldName = 'VendorDiscontinuedDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taRightJustify
          HeaderAlignmentHorz = taCenter
          Width = 77
        end
        object tvAllProductsVendorProductName: TcxGridDBColumn
          Caption = 'Vendor Product Name'
          DataBinding.FieldName = 'VendorProductName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taRightJustify
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvAllProductsVendorSKU: TcxGridDBColumn
          Caption = 'Vendor SKU'
          DataBinding.FieldName = 'VendorSKU'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taRightJustify
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvAllProductsVendorGroupName: TcxGridDBColumn
          Caption = 'Vendor Group Name'
          DataBinding.FieldName = 'VendorGroupName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taRightJustify
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvAllProductsProductLineName: TcxGridDBColumn
          Caption = 'Product Line'
          DataBinding.FieldName = 'ProductLineName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvAllProductsPCTProductName: TcxGridDBColumn
          Caption = 'Product Name'
          DataBinding.FieldName = 'ProductName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvAllProductsMfgProcess: TcxGridDBColumn
          Caption = 'Mfg Process'
          DataBinding.FieldName = 'MfgProcess'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvAllProductsCategoryName: TcxGridDBColumn
          Caption = 'Product Line'
          DataBinding.FieldName = 'CategoryName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 130
        end
        object tvAllProductsProductTypeName: TcxGridDBColumn
          Caption = 'Product Type'
          DataBinding.FieldName = 'ProductTypeName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 130
        end
        object tvAllProductsProductSizeType: TcxGridDBColumn
          Caption = 'Product Size Type'
          DataBinding.FieldName = 'ProductSizeType'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvAllProductsFinishType: TcxGridDBColumn
          Caption = 'Product Finish'
          DataBinding.FieldName = 'FinishType'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvAllProductsBookMatch: TcxGridDBColumn
          Caption = 'Book Match'
          DataBinding.FieldName = 'BookMatch'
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
              Description = 'N/A'
            end>
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvAllProductsColorName: TcxGridDBColumn
          Caption = 'Color'
          DataBinding.FieldName = 'ColorName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object tvAllProductsColorCode: TcxGridDBColumn
          Caption = 'Color Code'
          DataBinding.FieldName = 'ColorCode'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvAllProductsThickness: TcxGridDBColumn
          DataBinding.FieldName = 'Thickness'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 3
          Properties.DisplayFormat = ',0.000'
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvAllProductsLength: TcxGridDBColumn
          DataBinding.FieldName = 'Length'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 3
          Properties.DisplayFormat = ',0.000'
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvAllProductsWidth: TcxGridDBColumn
          DataBinding.FieldName = 'Width'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 3
          Properties.DisplayFormat = ',0.000'
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvAllProductsComments: TcxGridDBColumn
          Caption = 'Product Comments'
          DataBinding.FieldName = 'Comments'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxBlobEditProperties'
          Properties.BlobEditKind = bekMemo
          Properties.BlobPaintStyle = bpsText
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvAllProductsCost: TcxGridDBColumn
          DataBinding.FieldName = 'Cost'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvAllProductsEffectiveDate: TcxGridDBColumn
          Caption = 'Effective Date'
          DataBinding.FieldName = 'EffectiveDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
        end
        object tvAllProductsProductPriceGroupCode: TcxGridDBColumn
          Caption = 'Price Group'
          DataBinding.FieldName = 'ProductPriceGroupCode'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvAllProductsQuantity: TcxGridDBColumn
          DataBinding.FieldName = 'Quantity'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvAllProductsOrderOfPreference: TcxGridDBColumn
          Caption = 'Order Of Preference'
          DataBinding.FieldName = 'OrderOfPreference'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvAllProductsDiscontinued: TcxGridDBColumn
          Caption = 'Discontinued'
          DataBinding.FieldName = 'ProductDiscontinued'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.SaveTime = False
          Properties.ShowTime = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvAllProductsPOSFilename: TcxGridDBColumn
          Caption = 'Brochure'
          DataBinding.FieldName = 'POSFilename'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.SingleClick = True
          Properties.Prefix = ''
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvAllProductsProductLocationName: TcxGridDBColumn
          Caption = 'Location Name'
          DataBinding.FieldName = 'ProductLocationName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvAllProductsLocationAbbreviation: TcxGridDBColumn
          Caption = 'Showroom Locations'
          DataBinding.FieldName = 'LocationAbbreviation'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 126
        end
      end
      object tvSummary: TcxGridDBTableView
        OnDblClick = tvSummaryDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvSummaryEditing
        DataController.DataSource = dsSummary
        DataController.KeyFieldNames = 'ProductNameID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvSummaryProductName
          end
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            Column = tvSummarySKUCount
          end
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            Column = tvSummaryPricingRecords
          end
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvSummaryProductTypeName
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvSummaryProductName
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvSummarySKUCount
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvSummaryPricingRecords
          end
          item
            Format = ',0'
            Kind = skCount
            Column = tvSummaryProductTypeName
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProducts.styOddRow
        OnCustomDrawColumnHeader = tvOptionsCustomDrawColumnHeader
        object tvSummaryManufacturerID: TcxGridDBColumn
          Caption = 'MFG ID'
          DataBinding.FieldName = 'ManufacturerID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvSummaryManufacturerName: TcxGridDBColumn
          Caption = 'Manufacturer'
          DataBinding.FieldName = 'ManufacturerName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvSummaryCollectionID: TcxGridDBColumn
          Caption = 'Collection ID'
          DataBinding.FieldName = 'CollectionID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvSummaryCollectionName: TcxGridDBColumn
          Caption = 'MFG. Collection'
          DataBinding.FieldName = 'CollectionName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvSummaryGroupID: TcxGridDBColumn
          Caption = 'Group ID'
          DataBinding.FieldName = 'GroupID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvSummaryGroupName: TcxGridDBColumn
          Caption = 'MFG. Group'
          DataBinding.FieldName = 'GroupName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvSummaryProductTypeID: TcxGridDBColumn
          Caption = 'Product Type ID'
          DataBinding.FieldName = 'ProductTypeID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSummaryProductTypeName: TcxGridDBColumn
          Caption = 'Product Type'
          DataBinding.FieldName = 'ProductTypeName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupIndex = 0
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 1
          SortOrder = soAscending
          Width = 75
        end
        object tvSummaryProductNameID: TcxGridDBColumn
          Caption = 'Product Name ID'
          DataBinding.FieldName = 'ProductNameID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSummaryProductName: TcxGridDBColumn
          Caption = 'Product Name'
          DataBinding.FieldName = 'ProductName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 200
        end
        object tvSummaryProductTypeComments: TcxGridDBColumn
          Caption = 'Product Type Comments'
          DataBinding.FieldName = 'ProductTypeComments'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxMemoProperties'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvSummaryMFGProcess: TcxGridDBColumn
          Caption = 'MFG Process'
          DataBinding.FieldName = 'MFGProcess'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvSummaryProductSizeType: TcxGridDBColumn
          Caption = 'Product Size'
          DataBinding.FieldName = 'ProductSizeType'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvSummaryUOM: TcxGridDBColumn
          DataBinding.FieldName = 'UOM'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvSummaryFinishesCount: TcxGridDBColumn
          Caption = '# Finishes'
          DataBinding.FieldName = 'FinishesCount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvSummaryThicknessCount: TcxGridDBColumn
          Caption = '# Thickness'
          DataBinding.FieldName = 'ThicknessCount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvSummarySizeCount: TcxGridDBColumn
          Caption = '# Sizes'
          DataBinding.FieldName = 'SizeCount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          Visible = False
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvSummarySKUCount: TcxGridDBColumn
          Caption = '# SKU'
          DataBinding.FieldName = 'SKUCount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvSummaryPricingRecords: TcxGridDBColumn
          Caption = '# Pricing'
          DataBinding.FieldName = 'PricingRecords'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
        end
        object tvSummaryBrochure: TcxGridDBColumn
          DataBinding.FieldName = 'Brochure'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.SingleClick = True
          Properties.Prefix = ''
          HeaderAlignmentHorz = taCenter
          Width = 290
        end
        object tvSummaryWebSite: TcxGridDBColumn
          DataBinding.FieldName = 'WebSite'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.SingleClick = True
          Properties.Prefix = ''
          HeaderAlignmentHorz = taCenter
          Width = 290
        end
      end
      object tvOptions: TcxGridDBTableView
        OnDblClick = tvOptionsDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvAllProductsEditing
        DataController.DataSource = dsSolidSurface
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ProductID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvOptionsProductID
          end
          item
            Format = ',0'
            Kind = skSum
            Position = spFooter
            Column = tvOptionsItemsPurchased
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvOptionsProductID
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvOptionsItemsPurchased
          end>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsData.Inserting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProducts.styOddRow
        OnCustomDrawColumnHeader = tvOptionsCustomDrawColumnHeader
        object tvOptionsProductID: TcxGridDBColumn
          Caption = 'PDS Product ID'
          DataBinding.FieldName = 'ProductID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvOptionsManufacturerName: TcxGridDBColumn
          Caption = 'Manufacturer'
          DataBinding.FieldName = 'ManufacturerName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvOptionsManufacturerSKU: TcxGridDBColumn
          Caption = 'MFG SKU'
          DataBinding.FieldName = 'ManufacturerSKU'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvOptionsManufacturerProductName: TcxGridDBColumn
          Caption = 'MFG Product Name'
          DataBinding.FieldName = 'ManufacturerProductName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvOptionsMfgProcess: TcxGridDBColumn
          Caption = 'Mfg Process'
          DataBinding.FieldName = 'MfgProcess'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvOptionsProductTypeID: TcxGridDBColumn
          Caption = 'Product Type ID'
          DataBinding.FieldName = 'ProductTypeID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvOptionsProductTypeName: TcxGridDBColumn
          Caption = 'Product Type'
          DataBinding.FieldName = 'ProductTypeName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvOptionsProductNameID: TcxGridDBColumn
          Caption = 'Product Name ID'
          DataBinding.FieldName = 'ProductNameID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvOptionsProductName: TcxGridDBColumn
          Caption = 'Product Name'
          DataBinding.FieldName = 'ProductName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 200
        end
        object tvOptionsFinishType: TcxGridDBColumn
          Caption = 'Product Finish'
          DataBinding.FieldName = 'FinishType'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 1
          SortOrder = soAscending
          Width = 65
        end
        object tvOptionsBookMatch: TcxGridDBColumn
          Caption = 'Book Match'
          DataBinding.FieldName = 'BookMatch'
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
              Description = 'N/A'
            end>
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvOptionsProductSizeType: TcxGridDBColumn
          Caption = 'Product Size'
          DataBinding.FieldName = 'ProductSizeType'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvOptionsThickness: TcxGridDBColumn
          DataBinding.FieldName = 'Thickness'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = ',0.0 cm'
          HeaderAlignmentHorz = taCenter
          SortIndex = 2
          SortOrder = soAscending
          Width = 80
        end
        object tvOptionsLength: TcxGridDBColumn
          DataBinding.FieldName = 'Length'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          OnGetDisplayText = tvOptionsWidthGetDisplayText
          HeaderAlignmentHorz = taCenter
          SortIndex = 3
          SortOrder = soAscending
          Width = 80
        end
        object tvOptionsWidth: TcxGridDBColumn
          DataBinding.FieldName = 'Width'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          OnGetDisplayText = tvOptionsWidthGetDisplayText
          HeaderAlignmentHorz = taCenter
          SortIndex = 4
          SortOrder = soAscending
          Width = 80
        end
        object tvOptionsComments: TcxGridDBColumn
          Caption = 'Product Comments'
          DataBinding.FieldName = 'Comments'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxBlobEditProperties'
          Properties.BlobEditKind = bekMemo
          Properties.BlobPaintStyle = bpsText
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvOptionsProductPriceGroupCode: TcxGridDBColumn
          Caption = 'PDS Group'
          DataBinding.FieldName = 'ProductPriceGroupCode'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvOptionsVendorCount: TcxGridDBColumn
          Caption = '# of Vendors'
          DataBinding.FieldName = 'VendorCount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
        end
        object tvOptionsVendorList: TcxGridDBColumn
          Caption = 'List of Vendors'
          DataBinding.FieldName = 'VendorList'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvOptionsProductLocations: TcxGridDBColumn
          Caption = 'Showroom Locations'
          DataBinding.FieldName = 'Locations'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvOptionsItemsPurchased: TcxGridDBColumn
          Caption = '# of Items Purchased'
          DataBinding.FieldName = 'ItemsPurchased'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
        end
        object tvOptionsDiscontinued: TcxGridDBColumn
          Caption = 'Showroom Discontinued'
          DataBinding.FieldName = 'ProductDiscontinued'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.SaveTime = False
          Properties.ShowTime = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvOptionsBrochure: TcxGridDBColumn
          DataBinding.FieldName = 'Brochure'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.SingleClick = True
          Properties.Prefix = ''
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
        object tvOptionsWebsite: TcxGridDBColumn
          DataBinding.FieldName = 'Website'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.SingleClick = True
          Properties.Prefix = ''
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
      end
      object tvPricing: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvPricingEditing
        DataController.DataSource = dsPricing
        DataController.KeyFieldNames = 'ProductID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvPricingProductName
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvPricingProductName
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.Footer = True
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmProducts.styOddRow
        OnCustomDrawColumnHeader = tvOptionsCustomDrawColumnHeader
        object tvPricingProductNameID: TcxGridDBColumn
          Caption = 'Product Name ID'
          DataBinding.FieldName = 'ProductNameID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPricingProductName: TcxGridDBColumn
          Caption = 'Product Name'
          DataBinding.FieldName = 'ProductName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvPricingBrochure: TcxGridDBColumn
          DataBinding.FieldName = 'Brochure'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.SingleClick = True
          Properties.Prefix = ''
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvPricingWebSite: TcxGridDBColumn
          DataBinding.FieldName = 'WebSite'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.SingleClick = True
          Properties.Prefix = ''
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvPricingProductTypeID: TcxGridDBColumn
          Caption = 'Product Type ID'
          DataBinding.FieldName = 'ProductTypeID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPricingProductTypeName: TcxGridDBColumn
          Caption = 'Product Type'
          DataBinding.FieldName = 'ProductTypeName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvPricingProductTypeComments: TcxGridDBColumn
          Caption = 'Product Type Comments'
          DataBinding.FieldName = 'ProductTypeComments'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxMemoProperties'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvPricingMFGProcess: TcxGridDBColumn
          Caption = 'MFG Process'
          DataBinding.FieldName = 'MFGProcess'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvPricingProductSizeType: TcxGridDBColumn
          Caption = 'Product Size'
          DataBinding.FieldName = 'ProductSizeType'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvPricingUOM: TcxGridDBColumn
          DataBinding.FieldName = 'UOM'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPricingProductID: TcxGridDBColumn
          Caption = 'PDS Product ID'
          DataBinding.FieldName = 'ProductID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPricingThickness: TcxGridDBColumn
          DataBinding.FieldName = 'Thickness'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = ',0.0 cm'
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvPricingLength: TcxGridDBColumn
          DataBinding.FieldName = 'Length'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          OnGetDataText = tvDetailLengthGetDataText
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvPricingWidth: TcxGridDBColumn
          DataBinding.FieldName = 'Width'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          OnGetDataText = tvDetailLengthGetDataText
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvPricingFinishTypeID: TcxGridDBColumn
          Caption = 'Finish Type ID'
          DataBinding.FieldName = 'FinishTypeID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPricingFinishType: TcxGridDBColumn
          Caption = 'Finish Type'
          DataBinding.FieldName = 'FinishType'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvPricingSQFTCost: TcxGridDBColumn
          Caption = 'SQFT Cost'
          DataBinding.FieldName = 'SQFTCost'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvPricingSlabCost: TcxGridDBColumn
          Caption = 'Slab Cost'
          DataBinding.FieldName = 'SlabCost'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvPricingVendorGroupID: TcxGridDBColumn
          Caption = 'Vendor Group ID'
          DataBinding.FieldName = 'VendorGroupID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPricingVendorGroupName: TcxGridDBColumn
          Caption = 'Vendor Group'
          DataBinding.FieldName = 'VendorGroupName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
      end
      object lvAllProducts: TcxGridLevel
        Caption = 'All'
        GridView = tvAllProducts
      end
      object lvSummary: TcxGridLevel
        Caption = 'Product Summary'
        GridView = tvSummary
      end
      object lvOptions: TcxGridLevel
        Caption = 'Product Options'
        GridView = tvOptions
      end
      object lvPricing: TcxGridLevel
        Caption = 'Product Pricing'
        GridView = tvPricing
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 334
    Top = 140
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 414
    Top = 140
  end
  inherited tmrCheckUpdate: TTimer
    Left = 254
    Top = 140
  end
  object MainMenu1: TMainMenu
    Left = 264
    Top = 208
    object Reports1: TMenuItem
      Caption = 'Reports'
    end
    object Maintenance1: TMenuItem
      Caption = 'Modules'
      object ProductName1: TMenuItem
        Caption = 'Product Name'
        OnClick = ProductName1Click
      end
      object ProductType1: TMenuItem
        Caption = 'Product Type'
        OnClick = ProductType1Click
      end
      object PriceGroup1: TMenuItem
        Caption = 'Price Group'
        OnClick = PriceGroup1Click
      end
      object Finish1: TMenuItem
        Caption = 'Finish'
        OnClick = Finish1Click
      end
      object N2: TMenuItem
        Caption = '-'
      end
      object CreateProducts1: TMenuItem
        Caption = 'Create Products'
        OnClick = CreateProducts1Click
      end
      object N1: TMenuItem
        Caption = '-'
      end
      object Vendor1: TMenuItem
        Caption = 'Vendor'
        OnClick = Vendor1Click
      end
      object VendorPricing1: TMenuItem
        Caption = 'Vendor Pricing'
        OnClick = VendorPricing1Click
      end
      object VendorGroup1: TMenuItem
        Caption = 'Vendor Group'
        OnClick = VendorGroup1Click
      end
      object Manufacturer1: TMenuItem
        Caption = 'Manufacturer'
        OnClick = Manufacturer1Click
      end
      object Location1: TMenuItem
        Caption = 'Location'
        OnClick = Location1Click
      end
      object N3: TMenuItem
        Caption = '-'
      end
      object Collections1: TMenuItem
        Caption = 'Collections'
        OnClick = Collections1Click
      end
      object Groups1: TMenuItem
        Caption = 'Groups'
        OnClick = Groups1Click
      end
    end
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 104
    Top = 201
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 544
    Top = 145
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdProducts
      PageNumberFormat = pnfNumeral
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45239.639387881940000000
      ShrinkToPageWidth = True
      TimeFormat = 0
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object qryProductPriceGroup: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM ProductPriceGroup'
    Parameters = <>
    Left = 168
    Top = 513
  end
  object dsProductPriceGroup: TDataSource
    DataSet = qryProductPriceGroup
    Left = 168
    Top = 569
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdProducts
    PopupMenus = <>
    Left = 352
    Top = 593
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel|*.xls'
    Left = 672
    Top = 161
  end
  object qrySolidSurface: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT P.ProductID'#13#10#9',P.ProductTypeID'#13#10#9',P.ProductNameID'#13#10#9',PN.P' +
      'roductName'#13#10#9',P.Length'#13#10#9',P.Width'#13#10#9',P.Thickness'#13#10#9',P.Comments'#13#10 +
      #9',P.Discontinued'#13#10#9',SUBSTRING(('#13#10#9#9#9'SELECT ISNULL(LocationAbbrev' +
      'iation, '#39#39') + '#39','#39#13#10#9#9#9'FROM Product LL'#13#10#9#9#9'LEFT OUTER JOIN Produc' +
      'tLocations LOCS ON LOCS.ProductID = LL.ProductID'#13#10#9#9#9'LEFT OUTER ' +
      'JOIN ProductLocation LOC ON LOC.ProductLocationID = LOCS.Product' +
      'LocationID'#13#10#9#9#9'WHERE LL.ProductID = P.ProductID'#13#10#9#9#9'GROUP BY ISN' +
      'ULL(LocationAbbreviation, '#39#39')'#13#10#9#9#9'FOR XML PATH('#39#39')'#13#10#9#9#9'), 1, ('#13#10 +
      #9#9#9'LEN(('#13#10#9#9#9#9#9'SELECT ISNULL(LocationAbbreviation, '#39#39') + '#39','#39#13#10#9#9 +
      #9#9#9'FROM Product LL'#13#10#9#9#9#9#9'LEFT OUTER JOIN ProductLocations LOCS O' +
      'N LOCS.ProductID = LL.ProductID'#13#10#9#9#9#9#9'LEFT OUTER JOIN ProductLoc' +
      'ation LOC ON LOC.ProductLocationID = LOCS.ProductLocationID'#13#10#9#9#9 +
      #9#9'WHERE LL.ProductID = P.ProductID'#13#10#9#9#9#9#9'GROUP BY ISNULL(Locatio' +
      'nAbbreviation, '#39#39')'#13#10#9#9#9#9#9'FOR XML PATH('#39#39')'#13#10#9#9#9#9#9'))'#13#10#9#9#9') - 1) AS' +
      ' Locations'#13#10#9',SUBSTRING(('#13#10#9#9#9'SELECT ISNULL(CompanyName, '#39#39') + '#39 +
      ','#39#13#10#9#9#9'FROM Product LL'#13#10#9#9#9'LEFT OUTER JOIN ProductVendors PV ON ' +
      'PV.ProductID = LL.ProductID'#13#10#9#9#9'LEFT OUTER JOIN mpcs.dbo.Vendor ' +
      'V ON V.VendorID = PV.VendorID'#13#10#9#9#9'WHERE LL.ProductID = P.Product' +
      'ID'#13#10#9#9#9'GROUP BY ISNULL(CompanyName, '#39#39')'#13#10#9#9#9'FOR XML PATH('#39#39')'#13#10#9#9 +
      #9'), 1, ('#13#10#9#9#9'LEN(('#13#10#9#9#9#9#9'SELECT ISNULL(CompanyName, '#39#39') + '#39','#39#13#10#9 +
      #9#9#9#9'FROM Product LL'#13#10#9#9#9#9#9#9'LEFT OUTER JOIN ProductVendors PV ON ' +
      'PV.ProductID = LL.ProductID'#13#10#9#9#9#9#9#9'LEFT OUTER JOIN mpcs.dbo.Vend' +
      'or V ON V.VendorID = PV.VendorID'#13#10#9#9#9#9#9'WHERE LL.ProductID = P.Pr' +
      'oductID'#13#10#9#9#9#9#9'GROUP BY ISNULL(CompanyName, '#39#39')'#13#10#9#9#9#9#9'FOR XML PAT' +
      'H('#39#39')'#13#10#9#9#9#9#9'))'#13#10#9#9#9') - 1) AS VendorList'#13#10#9',TYP.ProductTypeName'#13#10 +
      #9',PPG.ProductPriceGroupCode'#13#10#9',P.BookMatch'#13#10#9',FIN.FinishType'#13#10#9',' +
      'P.MfgProcess'#13#10#9',P.ProductSizeType'#13#10#9',(SELECT COUNT(*) AS VendorC' +
      'ount FROM ProductVendors PV WHERE PV.ProductID = P.ProductID) AS' +
      ' VendorCount'#13#10#9',PN.Brochure'#13#10#9',PN.Website'#13#10#9',(SELECT SUM(OrderQu' +
      'antity) FROM mpcs.dbo._MTO_PurchaseOrders_Items WHERE ProductID ' +
      '= P.ProductID) AS ItemsPurchased'#13#10'FROM Product P'#13#10#9'LEFT OUTER JO' +
      'IN ProductPriceGroup PPG ON PPG.ProductPriceGroupID = P.PriceGro' +
      'upID'#13#10#9'LEFT OUTER JOIN ProductFinish FIN ON FIN.FinishTypeID = P' +
      '.FinishTypeID'#13#10#9'LEFT OUTER JOIN ProductName PN ON PN.ProductName' +
      'ID = P.ProductNameID'#13#10#9'LEFT OUTER JOIN ProductType TYP ON TYP.Pr' +
      'oductTypeID = P.ProductTypeID'#13#10'WHERE P.ProductLineID = 2'#13#10
    Parameters = <>
    Left = 480
    Top = 216
  end
  object dsSolidSurface: TDataSource
    DataSet = qrySolidSurface
    Left = 480
    Top = 280
  end
  object qryAllProducts: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT P.ProductID'#13#10#9',PN.ProductName'#13#10#9',P.Thickness'#13#10#9',P.Length'#13 +
      #10#9',P.Width'#13#10#9',P.Comments'#13#10#9',P.Discontinued'#13#10#9',P.BookMatch'#13#10#9',P.M' +
      'fgProcess'#13#10#9',P.ProductSizeType'#13#10#9',TYP.ProductTypeName'#13#10#9',PPG.Pro' +
      'ductPriceGroupCode'#13#10#9',FIN.FinishType'#13#10#9',(SELECT COUNT(*) AS Vend' +
      'orCount FROM ProductVendors PV WHERE PV.ProductID = P.ProductID)' +
      ' AS VendorCount'#13#10#9',V.CompanyName'#13#10#9',PV.Cost'#13#10#9',PV.EffectiveDate'#13 +
      #10#9',PV.VendorDiscontinuedDate'#13#10#9',PV.VendorProductName'#13#10#9',PV.Vendo' +
      'rSKU'#13#10#9',VG.VendorGroupName'#13#10#9',PL.LocationAbbreviation'#13#10#9',PL.Prod' +
      'uctLocationName'#13#10#9',LN.ProductLineName'#13#10'FROM Product P'#13#10#9'LEFT OUT' +
      'ER JOIN ProductType TYP ON TYP.ProductTypeID = P.ProductTypeID'#13#10 +
      #9'LEFT OUTER JOIN ProductPriceGroup PPG ON PPG.ProductPriceGroupI' +
      'D = P.PriceGroupID'#13#10#9'LEFT OUTER JOIN ProductFinish FIN ON FIN.Fi' +
      'nishTypeID = P.FinishTypeID'#13#10#9'LEFT OUTER JOIN ProductName PN ON ' +
      'PN.ProductNameID = P.ProductNameID'#13#10#9'LEFT OUTER JOIN ProductVend' +
      'ors PV ON PV.ProductID = P.ProductID'#13#10#9'LEFT OUTER JOIN mpcs.dbo.' +
      'Vendor V ON V.VendorID = PV.VendorID'#13#10#9'LEFT OUTER JOIN VendorGro' +
      'up VG ON VG.VendorGroupID = PV.VendorGroupID'#13#10#9'LEFT OUTER JOIN P' +
      'roductLocations PLS ON PLS.ProductID = P.ProductID'#13#10#9'LEFT OUTER ' +
      'JOIN ProductLocation PL ON PL.ProductLocationID = PLS.ProductLoc' +
      'ationID'#13#10#9'LEFT OUTER JOIN ProductLine LN ON LN.ProductLineID = P' +
      '.ProductLineID'#13#10#13#10
    Parameters = <>
    Left = 384
    Top = 216
  end
  object dsAllProducts: TDataSource
    DataSet = qryAllProducts
    Left = 384
    Top = 280
  end
  object qrySummary: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'MPC.ManufacturerID'#13#10#9',M.ManufacturerName'#13#10#9',MC.Collect' +
      'ionID'#13#10#9',C.CollectionName'#13#10#9',MG.GroupID'#13#10#9',G.GroupName'#13#10#9',PN.Pro' +
      'ductNameID'#13#10#9',PN.ProductName'#13#10#9',PN.Brochure'#13#10#9',PN.WebSite'#13#10#9',PN.' +
      'ProductTypeID'#13#10#9',PT.ProductTypeName'#13#10#9',PT.ProductTypeComments'#13#10#9 +
      ',PT.MFGProcess'#13#10#9',PT.ProductSizeType'#13#10#9',PT.UOM'#13#10#9',(SELECT COUNT(' +
      '*) FROM Product WHERE ProductNameID = PN.ProductNameID) AS SKUCo' +
      'unt'#13#10#9',(SELECT COUNT(*) FROM Product P INNER JOIN ProductVendors' +
      ' PV ON PV.ProductID = P.ProductID AND P.ProductNameID = PN.Produ' +
      'ctNameID) AS PricingRecords'#13#10#9',(SELECT COUNT(DISTINCT FinishType' +
      'ID) FROM Product WHERE ProductNameID = PN.ProductNameID) AS Fini' +
      'shesCount'#13#10#9',(SELECT COUNT(DISTINCT Thickness) FROM Product WHER' +
      'E ProductNameID = PN.ProductNameID) AS ThicknessCount'#13#10#9',(SELECT' +
      ' COUNT(DISTINCT CAST(ROUND(ISNULL([Length],0),0) AS varchar(10))' +
      ' + CAST(ROUND(ISNULL(Width,0),0) AS VARCHAR(10))) FROM Product W' +
      'HERE ProductNameID = PN.ProductNameID) AS SizeCount'#13#10'FROM Produc' +
      'tName PN'#13#10#9'LEFT OUTER JOIN ProductType PT ON PT.ProductTypeID = ' +
      'PN.ProductTypeID'#13#10#9'LEFT OUTER JOIN ManufacturerProductCollection' +
      ' MPC ON MPC.ProductNameID = PN.ProductNameID'#13#10#9'LEFT OUTER JOIN M' +
      'anufacturer M ON M.ManufacturerID = MPC.ManufacturerID'#13#10#9'LEFT OU' +
      'TER JOIN ManufacturerCollections MC ON MC.ManufacturerID = MPC.M' +
      'anufacturerID AND MC.CollectionID = MPC.CollectionID'#13#10#9'LEFT OUTE' +
      'R JOIN Collections C ON C.CollectionID = MC.CollectionID'#13#10#13#10#9'LEF' +
      'T OUTER JOIN ManufacturerProductGroup MPG ON MPG.ProductNameID =' +
      ' PN.ProductNameID'#13#10#9'LEFT OUTER JOIN ManufacturerGroups MG ON MG.' +
      'ManufacturerID = MPG.ManufacturerID AND MG.GroupID = MPG.GroupID' +
      #13#10#9'LEFT OUTER JOIN Groups G ON G.GroupID = MG.GroupID'
    Parameters = <>
    Left = 336
    Top = 377
  end
  object dsSummary: TDataSource
    DataSet = qrySummary
    Left = 336
    Top = 425
  end
  object qryPricing: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' PN.ProductNameID'#13#10#9',PN.ProductName'#13#10#9',PN.Brochure'#13#10#9',' +
      'PN.WebSite'#13#10#9',PN.ProductTypeID'#13#10#9',PT.ProductTypeName'#13#10#9',PT.Produ' +
      'ctTypeComments'#13#10#9',PT.MFGProcess'#13#10#9',PT.ProductSizeType'#13#10#9',PT.UOM'#13 +
      #10#9',P.ProductID'#13#10#9',P.Thickness'#13#10#9',P.Length'#13#10#9',P.Width'#13#10#9',P.Finish' +
      'TypeID'#13#10#9',PF.FinishType'#13#10#9',PV.SQFTCost'#13#10#9',PV.SlabCost'#13#10#9',PV.Vend' +
      'orGroupID'#13#10#9',VG.VendorGroupName'#13#10'FROM ProductVendors PV'#13#10#9'INNER ' +
      'JOIN Product P ON P.ProductID = PV.ProductID'#13#10#9'INNER JOIN Produc' +
      'tName PN ON PN.ProductNameID = P.ProductNameID'#13#10#9'LEFT OUTER JOIN' +
      ' ProductType PT ON PT.ProductTypeID = PN.ProductTypeID'#13#10#9'LEFT OU' +
      'TER JOIN mpcs.dbo.Vendor V ON V.VendorID = PV.VendorID'#13#10#9'LEFT OU' +
      'TER JOIN VendorGroup VG ON VG.VendorGroupID = PV.VendorGroupID'#13#10 +
      #9'LEFT OUTER JOIN ProductFinish PF ON PF.FinishTypeID = P.FinishT' +
      'ypeID'#13#10'WHERE P.ProductLineID = 2'#13#10
    Parameters = <>
    Left = 520
    Top = 377
  end
  object dsPricing: TDataSource
    DataSet = qryPricing
    Left = 520
    Top = 425
  end
  object cxGridPopupMenu2: TcxGridPopupMenu
    Grid = grdProducts
    PopupMenus = <>
    Left = 664
    Top = 457
  end
end
