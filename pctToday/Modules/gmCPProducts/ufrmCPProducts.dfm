inherited frmCPProducts: TfrmCPProducts
  Left = 2104
  Top = 53
  Caption = 'Carpet Products'
  ClientHeight = 799
  ClientWidth = 1810
  Menu = MainMenu1
  Position = poOwnerFormCenter
  WindowState = wsMaximized
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1828
  ExplicitHeight = 860
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 780
    Width = 1810
    ExplicitTop = 780
    ExplicitWidth = 1810
  end
  object grdCPProducts: TcxGrid [1]
    Left = 0
    Top = 41
    Width = 1810
    Height = 739
    Align = alClient
    TabOrder = 1
    RootLevelOptions.DetailTabsPosition = dtpTop
    OnActiveTabChanged = grdCPProductsActiveTabChanged
    object tvSKUs: TcxGridDBTableView
      OnDblClick = tvSKUsDblClick
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvSKUsEditing
      DataController.DataSource = dsSKUs
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvSKUsCompanyName
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvSKUsCompanyName
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmCPProducts.styOddRow
      OnCustomDrawColumnHeader = tvSKUsCustomDrawColumnHeader
      object tvSKUsID: TcxGridDBColumn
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
      object tvSKUsVendorID: TcxGridDBColumn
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
      object tvSKUsCompanyName: TcxGridDBColumn
        Caption = 'Vendor'
        DataBinding.FieldName = 'CompanyName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupIndex = 0
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 100
      end
      object tvSKUsMaterialTypeID: TcxGridDBColumn
        Caption = 'Material Type ID'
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
      object tvSKUsMaterialType: TcxGridDBColumn
        Caption = 'Material Type'
        DataBinding.FieldName = 'MaterialType'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 100
      end
      object tvSKUsProductID: TcxGridDBColumn
        Caption = 'Product ID'
        DataBinding.FieldName = 'ProductID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSKUsProductName: TcxGridDBColumn
        Caption = 'Product Name'
        DataBinding.FieldName = 'ProductName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 195
      end
      object tvSKUsCollection: TcxGridDBColumn
        DataBinding.FieldName = 'Collection'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvSKUsDescription: TcxGridDBColumn
        Caption = 'Product Description'
        DataBinding.FieldName = 'Description'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 190
      end
      object tvSKUsPricingGroup: TcxGridDBColumn
        Caption = 'Pricing Group'
        DataBinding.FieldName = 'PricingGroup'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvSKUsComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        DataBinding.IsNullValueType = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvSKUsColor: TcxGridDBColumn
        DataBinding.FieldName = 'Color'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSKUsColorType: TcxGridDBColumn
        Caption = 'Color Type'
        DataBinding.FieldName = 'ColorType'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvSKUsShape: TcxGridDBColumn
        DataBinding.FieldName = 'Shape'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSKUsLength: TcxGridDBColumn
        DataBinding.FieldName = 'Length'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSKUsWidth: TcxGridDBColumn
        DataBinding.FieldName = 'Width'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 1
        Properties.DisplayFormat = ',0.0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSKUsWasteFactor: TcxGridDBColumn
        Caption = 'Waste Factor'
        DataBinding.FieldName = 'WasteFactor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSKUsConstructionTypeID: TcxGridDBColumn
        Caption = 'Book Match ID'
        DataBinding.FieldName = 'ConstructionTypeID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSKUsColorID: TcxGridDBColumn
        Caption = 'Color ID'
        DataBinding.FieldName = 'ColorID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSKUsShapeID: TcxGridDBColumn
        Caption = 'Pattern Type ID'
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
      object tvSKUsDiscontinued: TcxGridDBColumn
        DataBinding.FieldName = 'Discontinued'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSKUsDiscontinuedBy: TcxGridDBColumn
        Caption = 'Discontinued By'
        DataBinding.FieldName = 'DiscontinuedBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvSKUsDiscontinuedReasonID: TcxGridDBColumn
        Caption = 'Discontinued Reason ID'
        DataBinding.FieldName = 'DiscontinuedReasonID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 87
      end
      object tvSKUsDiscontinuedReason: TcxGridDBColumn
        Caption = 'Discontinued Reason'
        DataBinding.FieldName = 'DiscontinuedReason'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvSKUsSQFTCost: TcxGridDBColumn
        Caption = 'SQFT Cost'
        DataBinding.FieldName = 'SQFTCost'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvSKUsExpireDate: TcxGridDBColumn
        Caption = 'Expire Date'
        DataBinding.FieldName = 'ExpireDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSKUsEfectiveDate: TcxGridDBColumn
        Caption = 'Cost Effective Date'
        DataBinding.FieldName = 'EffectiveDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSKUsBrochure: TcxGridDBColumn
        DataBinding.FieldName = 'Brochure'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        HeaderAlignmentHorz = taCenter
        Width = 195
      end
      object tvSKUsWebSite: TcxGridDBColumn
        DataBinding.FieldName = 'WebSite'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        HeaderAlignmentHorz = taCenter
        Width = 195
      end
      object tvSKUsLoggedBy: TcxGridDBColumn
        Caption = 'Logged By'
        DataBinding.FieldName = 'LoggedBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSKUsLoggedDate: TcxGridDBColumn
        Caption = 'Logged Date'
        DataBinding.FieldName = 'LoggedDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSKUsRoom: TcxGridDBColumn
        DataBinding.FieldName = 'Room'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvSKUsWall: TcxGridDBColumn
        DataBinding.FieldName = 'Wall'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvSKUsSection: TcxGridDBColumn
        DataBinding.FieldName = 'Section'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSKUsDesignation: TcxGridDBColumn
        DataBinding.FieldName = 'Designation'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvSKUsSlot: TcxGridDBColumn
        DataBinding.FieldName = 'Slot'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSKUsCollectionID: TcxGridDBColumn
        DataBinding.FieldName = 'CollectionID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
    end
    object tvAdminProducts: TcxGridDBTableView
      PopupMenu = pmShowroom
      OnDblClick = tvAdminProductsDblClick
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvAdminProductsEditing
      DataController.DataSource = dsAdminProducts
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvAdminProductsMaterialType
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvAdminProductsSKUCOUNT
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvAdminProductsSKULocationCount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvAdminProductsMaterialType
        end
        item
          Format = ',0'
          Kind = skSum
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvAdminProductsSKUCOUNT
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvAdminProductsSKULocationCount
        end
        item
          Format = ',0'
          Kind = skSum
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmCPProducts.styOddRow
      OnCustomDrawColumnHeader = tvSKUsCustomDrawColumnHeader
      object tvAdminProductsID: TcxGridDBColumn
        Caption = 'Product ID'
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
      object tvAdminProductsMaterialTypeID: TcxGridDBColumn
        Caption = 'Material Type ID'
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
      object tvAdminProductsVendor: TcxGridDBColumn
        DataBinding.FieldName = 'Vendor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 125
      end
      object tvAdminProductsMaterialType: TcxGridDBColumn
        Caption = 'Material Type'
        DataBinding.FieldName = 'MaterialType'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 100
      end
      object tvAdminProductsVendorID: TcxGridDBColumn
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
      object tvAdminProductsConstructionType: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'ConstructionType'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 163
      end
      object tvAdminProductsProductName: TcxGridDBColumn
        Caption = 'Product Name'
        DataBinding.FieldName = 'ProductName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvAdminProductsCollection: TcxGridDBColumn
        DataBinding.FieldName = 'Collection'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvAdminProductsPricingGroup: TcxGridDBColumn
        Caption = 'Pricing Group'
        DataBinding.FieldName = 'PricingGroup'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvAdminProductsDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 190
      end
      object tvAdminProductsMaxLen: TcxGridDBColumn
        Caption = 'Max Length'
        DataBinding.FieldName = 'MaxLen'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvAdminProductsMaxWid: TcxGridDBColumn
        Caption = 'Max Width'
        DataBinding.FieldName = 'MaxWid'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvAdminProductsCollectionID: TcxGridDBColumn
        Caption = 'Collection ID'
        DataBinding.FieldName = 'CollectionID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvAdminProductsConstructionTypeID: TcxGridDBColumn
        Caption = 'Book Match ID'
        DataBinding.FieldName = 'ConstructionTypeID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvAdminProductsDimensionID: TcxGridDBColumn
        Caption = 'Dimension ID'
        DataBinding.FieldName = 'DimensionID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvAdminProductsPricingGroupID: TcxGridDBColumn
        Caption = 'Pricing Group ID'
        DataBinding.FieldName = 'PricingGroupID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvAdminProductsTile: TcxGridDBColumn
        DataBinding.FieldName = 'Tile'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvAdminProductsRoll: TcxGridDBColumn
        DataBinding.FieldName = 'Roll'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvAdminProductsColorCount: TcxGridDBColumn
        Caption = '# of Colors'
        DataBinding.FieldName = 'ColorCount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvAdminProductsSizeCount: TcxGridDBColumn
        Caption = '# of Sizes'
        DataBinding.FieldName = 'SizeCount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvAdminProductsHasLocations: TcxGridDBColumn
        Caption = 'In Showroom'
        DataBinding.FieldName = 'InShowroom'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvAdminProductsHasCustom: TcxGridDBColumn
        Caption = 'Has Custom Material'
        DataBinding.FieldName = 'HasCustom'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvAdminProductsSKUCOUNT: TcxGridDBColumn
        Caption = 'No of SKUs'
        DataBinding.FieldName = 'SKUCOUNT'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAdminProductsSKULocationCount: TcxGridDBColumn
        Caption = 'Total Showroom SKUs'
        DataBinding.FieldName = 'SKULocationCount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAdminProductsBrochure: TcxGridDBColumn
        Caption = 'Brochure (Single Click)'
        DataBinding.FieldName = 'Brochure'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        OnGetDataText = tvSalesProductsBrochureGetDataText
        HeaderAlignmentHorz = taCenter
        Width = 132
      end
      object tvAdminProductsWebSite: TcxGridDBColumn
        Caption = 'WebSite (Single Click)'
        DataBinding.FieldName = 'WebSite'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        OnGetDisplayText = tvSalesProductsWebSiteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 157
      end
      object tvAdminProductsLoggedBy: TcxGridDBColumn
        Caption = 'Logged By'
        DataBinding.FieldName = 'LoggedBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvAdminProductsLoggedDate: TcxGridDBColumn
        Caption = 'Logged Date'
        DataBinding.FieldName = 'LoggedDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mmdd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAdminProductsDiscontinued: TcxGridDBColumn
        Caption = 'Discontinued Date'
        DataBinding.FieldName = 'Discontinued'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 79
      end
      object tvAdminProductsDiscontinuedBy: TcxGridDBColumn
        Caption = 'Discontinued By'
        DataBinding.FieldName = 'DiscontinuedBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 83
      end
      object tvAdminProductsDiscontinuedReasonID: TcxGridDBColumn
        Caption = 'Discontinued Reason ID'
        DataBinding.FieldName = 'DiscontinuedReasonID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvAdminProductsDiscontinuedReason: TcxGridDBColumn
        Caption = 'Discontinued Reason'
        DataBinding.FieldName = 'DiscontinuedReason'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
    end
    object tvSalesProducts: TcxGridDBTableView
      PopupMenu = pmShowroom
      OnDblClick = tvSalesProductsDblClick
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvSalesProductsEditing
      DataController.DataSource = dsSalesProducts
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvSalesProductsMaterialType
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvSalesProductsSKUCOUNT
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvSalesProductsSKULocationCount
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvSalesProductsMaterialType
        end
        item
          Format = ',0'
          Kind = skSum
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvSalesProductsSKUCOUNT
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvSalesProductsSKULocationCount
        end
        item
          Format = ',0'
          Kind = skSum
        end>
      DataController.Summary.SummaryGroups = <>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmCPProducts.styOddRow
      OnCustomDrawColumnHeader = tvSKUsCustomDrawColumnHeader
      object tvSalesProductsID: TcxGridDBColumn
        Caption = 'Product ID'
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
      object tvSalesProductsMaterialTypeID: TcxGridDBColumn
        Caption = 'Material Type ID'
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
      object tvSalesProductsVendor: TcxGridDBColumn
        DataBinding.FieldName = 'Vendor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 125
      end
      object tvSalesProductsMaterialType: TcxGridDBColumn
        Caption = 'Material Type'
        DataBinding.FieldName = 'MaterialType'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        Width = 100
      end
      object tvSalesProductsVendorID: TcxGridDBColumn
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
      object tvSalesProductsConstructionType: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'ConstructionType'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 163
      end
      object tvSalesProductsProductName: TcxGridDBColumn
        Caption = 'Product Name'
        DataBinding.FieldName = 'ProductName'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvSalesProductsCollection: TcxGridDBColumn
        DataBinding.FieldName = 'Collection'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvSalesProductsPricingGroup: TcxGridDBColumn
        Caption = 'Pricing Group'
        DataBinding.FieldName = 'PricingGroup'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSalesProductsDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 190
      end
      object tvSalesProductsMaxLen: TcxGridDBColumn
        Caption = 'Max Length'
        DataBinding.FieldName = 'MaxLen'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvSalesProductsMaxWid: TcxGridDBColumn
        Caption = 'Max Width'
        DataBinding.FieldName = 'MaxWid'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvSalesProductsCollectionID: TcxGridDBColumn
        Caption = 'Collection ID'
        DataBinding.FieldName = 'CollectionID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSalesProductsConstructionTypeID: TcxGridDBColumn
        Caption = 'Book Match ID'
        DataBinding.FieldName = 'ConstructionTypeID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSalesProductsDimensionID: TcxGridDBColumn
        Caption = 'Dimension ID'
        DataBinding.FieldName = 'DimensionID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSalesProductsPricingGroupID: TcxGridDBColumn
        Caption = 'Pricing Group ID'
        DataBinding.FieldName = 'PricingGroupID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSalesProductsTile: TcxGridDBColumn
        DataBinding.FieldName = 'Tile'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSalesProductsRoll: TcxGridDBColumn
        DataBinding.FieldName = 'Roll'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSalesProductsColorCount: TcxGridDBColumn
        Caption = '# of Colors'
        DataBinding.FieldName = 'ColorCount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvSalesProductsSizeCount: TcxGridDBColumn
        Caption = '# of Sizes'
        DataBinding.FieldName = 'SizeCount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvSalesProductsHasLocations: TcxGridDBColumn
        Caption = 'In Showroom'
        DataBinding.FieldName = 'InShowroom'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvSalesProductsHasCustom: TcxGridDBColumn
        Caption = 'Has Custom Material'
        DataBinding.FieldName = 'HasCustom'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSalesProductsSKUCOUNT: TcxGridDBColumn
        Caption = 'No of SKUs'
        DataBinding.FieldName = 'SKUCOUNT'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSalesProductsSKULocationCount: TcxGridDBColumn
        Caption = 'Total Showroom SKUs'
        DataBinding.FieldName = 'SKULocationCount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSalesProductsBrochure: TcxGridDBColumn
        Caption = 'Brochure (Single Click)'
        DataBinding.FieldName = 'Brochure'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        OnGetDataText = tvSalesProductsBrochureGetDataText
        HeaderAlignmentHorz = taCenter
        Width = 132
      end
      object tvSalesProductsWebSite: TcxGridDBColumn
        Caption = 'WebSite (Single Click)'
        DataBinding.FieldName = 'WebSite'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        OnGetDisplayText = tvSalesProductsWebSiteGetDisplayText
        HeaderAlignmentHorz = taCenter
        Width = 157
      end
      object tvSalesProductsDiscontinued: TcxGridDBColumn
        Caption = 'Discontinued Date'
        DataBinding.FieldName = 'Discontinued'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 79
      end
      object tvSalesProductsDiscontinuedBy: TcxGridDBColumn
        Caption = 'Discontinued By'
        DataBinding.FieldName = 'DiscontinuedBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 83
      end
      object tvSalesProductsDiscontinuedReasonID: TcxGridDBColumn
        Caption = 'Discontinued Reason ID'
        DataBinding.FieldName = 'DiscontinuedReasonID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvSalesProductsDiscontinuedReason: TcxGridDBColumn
        Caption = 'Discontinued Reason'
        DataBinding.FieldName = 'DiscontinuedReason'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
    end
    object tvSKUCosts: TcxGridDBTableView
      OnDblClick = tvSKUCostsDblClick
      OnMouseDown = tvSKUCostsMouseDown
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvSKUCostsEditing
      DataController.DataSource = dsSKUCosts
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvSKUCostsVendor
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvSKUCostsVendor
        end>
      DataController.Summary.SummaryGroups = <>
      DataController.OnCompare = tvSKUCostsDataControllerCompare
      DateTimeHandling.IgnoreTimeForFiltering = True
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.AlwaysShowEditor = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.GoToNextCellOnEnter = True
      OptionsBehavior.FocusCellOnCycle = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsSelection.HideSelection = True
      OptionsSelection.InvertSelect = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmCPProducts.styOddRow
      OnCustomDrawColumnHeader = tvSKUsCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvSKUCostsCustomDrawGroupCell
      object tvSKUCostsID: TcxGridDBColumn
        Caption = 'SKU ID'
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Focusing = False
        Width = 55
      end
      object tvSKUCostsProductID: TcxGridDBColumn
        Caption = 'Product ID'
        DataBinding.FieldName = 'ProductID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Focusing = False
        Width = 55
      end
      object tvSKUCostsVendorID: TcxGridDBColumn
        Caption = 'Vendor ID'
        DataBinding.FieldName = 'VendorID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Focusing = False
        Width = 55
      end
      object tvSKUCostsVendor: TcxGridDBColumn
        DataBinding.FieldName = 'Vendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupIndex = 0
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Options.Focusing = False
        SortIndex = 1
        SortOrder = soAscending
        Width = 150
      end
      object tvSKUCostsProductDescription: TcxGridDBColumn
        DataBinding.FieldName = 'ProductDescription'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Focusing = False
        Width = 150
      end
      object tvSKUCostsMaterialType: TcxGridDBColumn
        Caption = 'Material Type'
        DataBinding.FieldName = 'MaterialType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        Options.Focusing = False
        SortIndex = 0
        SortOrder = soAscending
        Width = 95
      end
      object tvSKUCostsConstructionType: TcxGridDBColumn
        Caption = 'Construction Type'
        DataBinding.FieldName = 'ConstructionType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvSKUCostsProductName: TcxGridDBColumn
        Caption = 'Product Name'
        DataBinding.FieldName = 'ProductName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Options.Focusing = False
        Width = 150
      end
      object tvSKUCostsCollection: TcxGridDBColumn
        DataBinding.FieldName = 'Collection'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvSKUCostsPricingGroup: TcxGridDBColumn
        Caption = 'Pricing Group'
        DataBinding.FieldName = 'PricingGroup'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvSKUCostsColor: TcxGridDBColumn
        DataBinding.FieldName = 'Color'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Options.Focusing = False
        Width = 75
      end
      object tvSKUCostsShape: TcxGridDBColumn
        DataBinding.FieldName = 'Shape'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Options.Focusing = False
        Width = 75
      end
      object tvSKUCostsLength: TcxGridDBColumn
        DataBinding.FieldName = 'Length'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00'
        HeaderAlignmentHorz = taCenter
        Options.Focusing = False
        Width = 75
      end
      object tvSKUCostsWidth: TcxGridDBColumn
        DataBinding.FieldName = 'Width'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00'
        HeaderAlignmentHorz = taCenter
        Options.Focusing = False
        Width = 75
      end
      object tvSKUCostsFinishID: TcxGridDBColumn
        Caption = 'Finish ID'
        DataBinding.FieldName = 'FinishID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Focusing = False
        Width = 55
      end
      object tvSKUCostsSlabCost: TcxGridDBColumn
        Caption = 'Slab Cost'
        DataBinding.FieldName = 'SlabCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Focusing = False
        VisibleForCustomization = False
        Width = 70
      end
      object tvSKUCostsSQFTCost: TcxGridDBColumn
        Caption = 'SQFT Cost'
        DataBinding.FieldName = 'SQFTCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Options.Focusing = False
        Width = 70
      end
      object tvSKUCostsEffectiveDate: TcxGridDBColumn
        Caption = 'Cost Effective Date'
        DataBinding.FieldName = 'EffectiveDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Options.Focusing = False
        Width = 75
      end
      object tvSKUCostsLoggedBy: TcxGridDBColumn
        Caption = 'Logged By'
        DataBinding.FieldName = 'LoggedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Focusing = False
        Width = 55
      end
      object tvSKUCostsLoggedDate: TcxGridDBColumn
        Caption = 'Logged Date'
        DataBinding.FieldName = 'LoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Focusing = False
        Width = 70
      end
      object tvSKUCostsComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Focusing = False
        Width = 150
      end
      object tvSKUCostsNewSQFTCost: TcxGridDBColumn
        Caption = 'New SQFT Cost'
        DataBinding.FieldName = 'NewSQFTCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.OnEditValueChanged = tvSKUCostsNewSQFTCostPropertiesEditValueChanged
        HeaderAlignmentHorz = taCenter
        Styles.Content = dmCPProducts.styNewCost
        Width = 70
      end
      object tvSKUCostsNewEffectiveDate: TcxGridDBColumn
        Caption = 'New Effective Date'
        DataBinding.FieldName = 'NewEffectiveDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Styles.Content = dmCPProducts.styNewCost
        Width = 75
      end
      object tvSKUCostsNewLoggedBy: TcxGridDBColumn
        Caption = 'New Logged By'
        DataBinding.FieldName = 'NewLoggedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Content = dmCPProducts.styNewCost
        Width = 55
      end
      object tvSKUCostsNewLoggedDate: TcxGridDBColumn
        Caption = 'New Logged Date'
        DataBinding.FieldName = 'NewLoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Styles.Content = dmCPProducts.styNewCost
        Width = 70
      end
      object tvSKUCostsNewComments: TcxGridDBColumn
        Caption = 'New Comments'
        DataBinding.FieldName = 'NewComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Content = dmCPProducts.styNewCost
        Width = 150
      end
      object tvSKUCostsDiscontinued: TcxGridDBColumn
        Caption = 'Discontinued Date'
        DataBinding.FieldName = 'Discontinued'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 82
      end
      object tvSKUCostsDiscontinuedBy: TcxGridDBColumn
        Caption = 'Discontinued By'
        DataBinding.FieldName = 'DiscontinuedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 96
      end
      object tvSKUCostsDiscontinuedReasonID: TcxGridDBColumn
        Caption = 'Discontinued Reason ID'
        DataBinding.FieldName = 'DiscontinuedReasonID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvSKUCostsDiscontinuedReason: TcxGridDBColumn
        Caption = 'Discontinued Reason'
        DataBinding.FieldName = 'DiscontinuedReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
    end
    object lvSalesProducts: TcxGridLevel
      Caption = 'Sales Products'
      GridView = tvSalesProducts
    end
    object lvAdminProducts: TcxGridLevel
      Caption = 'Admin Products'
      GridView = tvAdminProducts
    end
    object lvSKUs: TcxGridLevel
      Caption = 'SKUs'
      GridView = tvSKUs
    end
    object lvSKUCosts: TcxGridLevel
      Caption = 'SKU Cost'
      GridView = tvSKUCosts
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 1810
    Height = 41
    Align = alTop
    TabOrder = 2
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 383
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmCPProducts.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdCPProducts
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        OnClick = btnResetGridClick
        GridLink = grdCPProducts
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
        GridLink = grdCPProducts
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdCPProducts
      end
      object ToolButton2: TToolButton
        Left = 289
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 6
        Style = tbsSeparator
      end
      object btnExcel: TToolButton
        Left = 297
        Top = 0
        Caption = 'Export to Excel'
        ImageIndex = 11
        OnClick = btnExcelClick
      end
      object ToolButton4: TToolButton
        Left = 336
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 12
        Style = tbsSeparator
      end
      object btnNewProduct: TToolButton
        Left = 344
        Top = 0
        Hint = 'New Product'
        Caption = 'New Product'
        Enabled = False
        ImageIndex = 2
        OnClick = btnNewProductClick
      end
    end
    object pnlNewCost: TPanel
      Left = 984
      Top = 1
      Width = 825
      Height = 39
      Align = alRight
      TabOrder = 1
      Visible = False
      object Label1: TLabel
        Left = 16
        Top = 13
        Width = 93
        Height = 13
        Caption = 'New Effective Date'
      end
      object Label2: TLabel
        Left = 232
        Top = 13
        Width = 108
        Height = 13
        Caption = 'Cost Update Comment'
      end
      object btnCopyCosts: TButton
        Left = 596
        Top = 8
        Width = 122
        Height = 25
        Action = acCopy
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
      end
      object edtNewEffectiveDate: TcxDateEdit
        Left = 115
        Top = 10
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        TabOrder = 1
        Width = 100
      end
      object edtNewCostComment: TcxTextEdit
        Left = 346
        Top = 10
        TabOrder = 2
        Width = 239
      end
      object btnNewCostPost: TcxButton
        Left = 724
        Top = 1
        Width = 50
        Height = 37
        Align = alRight
        Action = acSave
        OptionsImage.Images = dmCPProducts.ButtonImageList
        TabOrder = 3
      end
      object btnCancel: TcxButton
        Left = 774
        Top = 1
        Width = 50
        Height = 37
        Align = alRight
        Action = acCancel
        OptionsImage.Images = dmCPProducts.ButtonImageList
        TabOrder = 4
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 482
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 519
    Top = 4
  end
  inherited tmrCheckUpdate: TTimer
    Left = 446
    Top = 4
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 555
    Top = 4
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 120
    Top = 168
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 592
    Top = 4
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdCPProducts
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
        'Carpet SKUs')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45519.561432303240000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel File|*.xls|All Files|*.*'
    Left = 232
    Top = 160
  end
  object qrySKUs: TFDQuery
    Connection = dmCPProducts.conMPCS
    SQL.Strings = (
      'SELECT V.CompanyName'
      #9',P.MaterialTypeID'
      #9',P.ProductName'
      #9',P.Description'
      #9',P.Brochure'
      #9',P.WebSite'
      #9',S.ID'
      #9',S.ProductID'
      #9',S.VendorID'
      #9',S.ColorID'
      #9',P.ConstructionTypeID'
      #9',P.CollectionID'
      #9',S.Comments'
      #9',S.Length'
      #9',S.Width'
      #9',S.ShapeID'
      #9',SH.Description AS Shape'
      #9',S.WasteFactor'
      #9',S.Discontinued'
      ' '#9',S.DiscontinuedBy'
      #9',S.DiscontinuedReasonID'
      #9',S.LoggedBy'
      #9',S.LoggedDate'
      
        #9',CASE WHEN ISNULL(S.Custom,0) = 1 THEN '#39'Yes'#39' ELSE '#39'No'#39' END AS C' +
        'ustom '
      #9',DR.Reason AS DiscontinuedReason'
      #9',BM.Description AS ConstructionType'
      #9',F.Description AS Color'
      #9',CTT.Description AS ColorType'
      #9',MT.Description AS MaterialType'
      #9',CT.Description AS Collection'
      #9',(((S.Length/12) * (S.Width/12)) * CL.SQFTCost) AS SlabCost'
      #9',CL.SQFTCost'
      #9',CL.ExpireDate'
      #9',CL.EffectiveDate'
      #9',SR.Description AS Room'
      #9',SW.Name AS Wall'
      #9',SS.Description AS Section'
      #9',SD.Description AS Designation'
      #9',SLT.Description AS Slot'
      #9',PG.Description AS PricingGroup'
      'FROM dbo.CPSKUs S'
      #9'LEFT OUTER JOIN dbo.CPProducts P ON S.ProductID = P.ID'
      
        #9'LEFT OUTER JOIN dbo.CPMaterialTypes MT ON MT.ID = P.MaterialTyp' +
        'eID'
      #9'LEFT OUTER JOIN dbo.CPColors F ON F.ID = S.ColorID'
      #9'LEFT OUTER JOIN dbo.CPColorTypes CTT ON CTT.ID = F.ColorTypeID'
      #9'LEFT OUTER JOIN dbo.CPShapes SH ON SH.ID = S.ShapeID'
      
        #9'LEFT OUTER JOIN dbo.CPConstructionTypes BM ON P.ConstructionTyp' +
        'eID = BM.ID'
      #9'LEFT OUTER JOIN dbo.CPCollections CT ON P.CollectionID = CT.ID'
      
        #9'LEFT OUTER JOIN dbo.CPPricingGroup PG ON PG.ID = P.PricingGroup' +
        'ID'
      #9'LEFT OUTER JOIN dbo.Vendor V ON S.VendorID = V.VendorID'
      
        #9'LEFT OUTER JOIN dbo.PLSKULocation PLL ON PLL.SKUID = S.ID AND P' +
        'LL.ProductLineID = 7'
      
        #9'LEFT OUTER JOIN dbo.ShowroomLocation SL ON SL.ID = PLL.Location' +
        'ID'
      #9'LEFT OUTER JOIN ShowroomRoom SR ON SR.ID = SL.RoomID'
      #9'LEFT OUTER JOIN ShowroomWall SW ON SR.ID = SL.WallID'
      #9'LEFT OUTER JOIN ShowroomSection SS ON SS.ID = SL.SectionID'
      
        #9'LEFT OUTER JOIN ShowroomDesignation SD ON SD.ID = SS.Designatio' +
        'nID'
      #9'LEFT OUTER JOIN ShowroomSlot SLT ON SLT.ID = SL.SlotID'
      
        ' '#9'LEFT OUTER JOIN CPDiscontinuedReasons DR ON DR.ID = S.Disconti' +
        'nuedReasonID'
      #9'LEFT OUTER JOIN '
      '      (SELECT *'
      '       FROM dbo.CPSKUCosts CL1'
      '       WHERE (ID = '
      #9#9'(SELECT MAX(ID)'
      '         FROM dbo.CPSKUCosts CL2 '
      
        '         WHERE (CL1.SKUID = SKUID  AND ISNULL(CONVERT(VARCHAR(10' +
        '),EffectiveDate, 120),CONVERT(VARCHAR(10),GETDATE(),120)) <= CON' +
        'VERT(VARCHAR(10),GETDATE(),120))'
      '        ))) CL ON S.ID = CL.SKUID'
      '')
    Left = 272
    Top = 224
  end
  object dsSKUs: TDataSource
    DataSet = qrySKUs
    Left = 272
    Top = 280
  end
  object MainMenu1: TMainMenu
    Left = 80
    Top = 376
    object Views1: TMenuItem
      Caption = 'Views'
      object Views2: TMenuItem
        Caption = 'Product Main View'
        OnClick = Views2Click
      end
      object ListView1: TMenuItem
        Caption = 'List View'
        OnClick = ListView1Click
      end
    end
    object Modules1: TMenuItem
      Caption = 'Modules'
      object MaterialTypes1: TMenuItem
        Caption = 'Material Types'
        OnClick = MaterialTypes1Click
      end
      object Shapes1: TMenuItem
        Caption = 'Shapes'
        OnClick = Shapes1Click
      end
      object ColorTypes1: TMenuItem
        Caption = 'Color Types'
        OnClick = ColorTypes1Click
      end
      object Colors1: TMenuItem
        Caption = 'Colors'
        OnClick = Colors1Click
      end
      object ConstructionTypes1: TMenuItem
        Caption = 'Construction Types'
        OnClick = ConstructionTypes1Click
      end
      object MaterialLaborCosts1: TMenuItem
        Caption = 'Material Labor Costs'
        OnClick = MaterialLaborCosts1Click
      end
      object BidMarkups1: TMenuItem
        Caption = 'Bid Markups'
        OnClick = BidMarkups1Click
      end
      object Options1: TMenuItem
        Caption = 'Options'
        OnClick = Options1Click
      end
      object ProductFinishes1: TMenuItem
        Caption = 'Product Finishes'
        Visible = False
        OnClick = ProductFinishes1Click
      end
      object PricingGroup1: TMenuItem
        Caption = 'Pricing Group'
        OnClick = PricingGroup1Click
      end
      object PriceTypes1: TMenuItem
        Caption = 'Price Types'
        OnClick = PriceTypes1Click
      end
      object DiscontinuedReasons1: TMenuItem
        Caption = 'Discontinued Reasons'
        OnClick = DiscontinuedReasons1Click
      end
      object Collections1: TMenuItem
        Caption = 'Collections'
        OnClick = Collections1Click
      end
    end
    object RefreshSelectors1: TMenuItem
      Caption = 'Refresh Selectors'
      object RunRefresh1: TMenuItem
        Caption = 'Run Refresh'
        OnClick = RunRefresh1Click
      end
    end
  end
  object qryAdminProducts: TFDQuery
    Connection = dmCPProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT P.ID'
      #9',P.MaterialTypeID'
      #9',MT.Description AS MaterialType'
      #9',P.VendorID'
      #9',V.CompanyName  AS Vendor'
      #9',P.ProductName'
      #9',P.Description'
      #9',P.Brochure'
      #9',P.WebSite'
      #9',P.ConstructionTypeID'
      #9',P.PricingGroupID'
      #9',BM.Description AS ConstructionType'
      #9',PG.Description AS PricingGroup'
      #9',P.CollectionID'
      #9',CL.Description AS Collection'
      #9',P.Discontinued'
      #9',P.DiscontinuedBy'
      #9',P.DiscontinuedReasonID'
      #9',P.LoggedBy'
      #9',P.LoggedDate'
      #9',DR.Reason AS DiscontinuedReason'
      
        #9',(SELECT COUNT(*) FROM CPSKUs WHERE ProductID = P.ID) AS SKUCOU' +
        'NT'
      
        #9',(SELECT COUNT(*) FROM CPProductsizes WHERE ProductID = P.ID) A' +
        'S SizeCount'
      
        #9',CASE WHEN (SELECT COUNT(*) AS SKULocationCount FROM CPSKUs S I' +
        'NNER JOIN PLSKULocation L ON L.SKUID = S.ID AND L.ProductLineID ' +
        '= 7 WHERE S.ProductID = P.ID) > 0 THEN '#39'Showroom'#39' ELSE '#39'Non-Show' +
        'room'#39' END AS InShowroom'
      
        ' '#9',CASE WHEN (SELECT COUNT(S.ID) FROM CPSKUs S WHERE ISNULL(S.Cu' +
        'stom,0) = 1 AND S.ProductID = P.ID) > 0 THEN '#39'Yes'#39' ELSE '#39'No'#39' END' +
        ' AS HasCustom'
      
        ' '#9',(SELECT MAX(Length) AS MaxLen FROM CPProductsizes WHERE Produ' +
        'ctID = P.ID) AS MaxLen'
      
        #9',(SELECT MAX(Width) AS MaxWid FROM CPProductsizes WHERE Product' +
        'ID = P.ID) AS MaxWid'
      
        ' '#9',(SELECT COUNT(*) FROM CPProductColors WHERE ProductID = P.ID)' +
        ' AS ColorCount'
      
        #9',(SELECT COUNT(*) FROM CPProductSizes WHERE ProductID = P.ID) A' +
        'S SizeCount'
      
        #9',CASE WHEN ISNULL(SH.Roll,0) = 0 THEN '#39'No'#39' ELSE '#39'Yes'#39' END AS Ro' +
        'll'
      
        #9',CASE WHEN ISNULL(SH.Tile,0) = 0 THEN '#39'No'#39' ELSE '#39'Yes'#39' END AS Ti' +
        'le'
      'FROM CPProducts P'
      #9'LEFT OUTER JOIN CPMaterialTypes MT ON MT.ID = P.MaterialTypeID'
      #9'LEFT OUTER JOIN Vendor V ON V.VendorID = P.VendorID'
      
        #9'LEFT OUTER JOIN CPConstructionTypes BM ON BM.ID = P.Constructio' +
        'nTypeID'
      #9'LEFT OUTER JOIN CPCollections CL ON CL.ID = P.CollectionID'
      #9'LEFT OUTER JOIN CPPricingGroup PG ON PG.ID = P.PricingGroupID'
      
        #9'LEFT OUTER JOIN CPDiscontinuedReasons DR ON DR.ID = P.Discontin' +
        'uedReasonID'
      #9'--LEFT OUTER JOIN CPShapes SH ON SH.ID = PS.ShapeID'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT ProductID'
      #9#9#9',COUNT(CASE WHEN ShapeID = 1 THEN 1 END) AS Roll'
      #9#9#9',COUNT(CASE WHEN ShapeID = 2 THEN 1 END) AS Tile '
      #9#9' FROM CPSKUs'
      #9#9' GROUP BY ProductID) SH ON SH.ProductID = P.ID'
      ' ORDER BY ProductName'
      '')
    Left = 184
    Top = 224
  end
  object dsAdminProducts: TDataSource
    DataSet = qryAdminProducts
    Left = 184
    Top = 280
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdCPProducts
    PopupMenus = <>
    Left = 272
    Top = 464
  end
  object qrySalesProducts: TFDQuery
    Connection = dmCPProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT P.ID'
      #9',P.MaterialTypeID'
      #9',MT.Description AS MaterialType'
      #9',P.VendorID'
      #9',V.CompanyName  AS Vendor'
      #9',P.ProductName'
      #9',P.Description'
      #9',P.Brochure'
      #9',P.WebSite'
      #9',P.ConstructionTypeID'
      #9',P.PricingGroupID'
      #9',BM.Description AS ConstructionType'
      #9',PG.Description AS PricingGroup'
      #9',P.CollectionID'
      #9',CL.Description AS Collection'
      #9',P.Discontinued'
      #9',P.DiscontinuedBy'
      #9',P.DiscontinuedReasonID'
      #9',DR.Reason AS DiscontinuedReason'
      
        #9',(SELECT COUNT(*) FROM CPSKUs WHERE ProductID = P.ID) AS SKUCOU' +
        'NT'
      
        #9',(SELECT COUNT(*) FROM CPProductsizes WHERE ProductID = P.ID) A' +
        'S SizeCount'
      
        #9',CASE WHEN (SELECT COUNT(*) AS SKULocationCount FROM CPSKUs S I' +
        'NNER JOIN PLSKULocation L ON L.SKUID = S.ID AND L.ProductLineID ' +
        '= 7 WHERE S.ProductID = P.ID) > 0 THEN '#39'Showroom'#39' ELSE '#39'Non-Show' +
        'room'#39' END AS InShowroom'
      
        ' '#9',CASE WHEN (SELECT COUNT(S.ID) FROM CPSKUs S WHERE ISNULL(S.Cu' +
        'stom,0) = 1 AND S.ProductID = P.ID) > 0 THEN '#39'Yes'#39' ELSE '#39'No'#39' END' +
        ' AS HasCustom'
      
        ' '#9',(SELECT MAX(Length) AS MaxLen FROM CPProductsizes WHERE Produ' +
        'ctID = P.ID) AS MaxLen'
      
        #9',(SELECT MAX(Width) AS MaxWid FROM CPProductsizes WHERE Product' +
        'ID = P.ID) AS MaxWid'
      
        ' '#9',(SELECT COUNT(*) FROM CPProductColors WHERE ProductID = P.ID)' +
        ' AS ColorCount'
      
        #9',(SELECT COUNT(*) FROM CPProductSizes WHERE ProductID = P.ID) A' +
        'S SizeCount'
      
        #9',CASE WHEN ISNULL(SH.Roll,0) = 0 THEN '#39'No'#39' ELSE '#39'Yes'#39' END AS Ro' +
        'll'
      
        #9',CASE WHEN ISNULL(SH.Tile,0) = 0 THEN '#39'No'#39' ELSE '#39'Yes'#39' END AS Ti' +
        'le'
      'FROM CPProducts P'
      #9'LEFT OUTER JOIN CPMaterialTypes MT ON MT.ID = P.MaterialTypeID'
      #9'LEFT OUTER JOIN Vendor V ON V.VendorID = P.VendorID'
      
        #9'LEFT OUTER JOIN CPConstructionTypes BM ON BM.ID = P.Constructio' +
        'nTypeID'
      #9'LEFT OUTER JOIN CPCollections CL ON CL.ID = P.CollectionID'
      #9'LEFT OUTER JOIN CPPricingGroup PG ON PG.ID = P.PricingGroupID'
      
        #9'LEFT OUTER JOIN CPDiscontinuedReasons DR ON DR.ID = P.Discontin' +
        'uedReasonID'
      #9'--LEFT OUTER JOIN CPShapes SH ON SH.ID = PS.ShapeID'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT ProductID'
      #9#9#9',COUNT(CASE WHEN ShapeID = 1 THEN 1 END) AS Roll'
      #9#9#9',COUNT(CASE WHEN ShapeID = 2 THEN 1 END) AS Tile '
      #9#9' FROM CPSKUs'
      #9#9' GROUP BY ProductID) SH ON SH.ProductID = P.ID'
      ' ORDER BY ProductName'
      '')
    Left = 64
    Top = 224
  end
  object dsSalesProducts: TDataSource
    DataSet = qrySalesProducts
    Left = 64
    Top = 280
  end
  object pmShowroom: TPopupMenu
    OnPopup = pmShowroomPopup
    Left = 80
    Top = 488
    object ShowroomLocations1: TMenuItem
      Caption = 'Showroom Locations'
      OnClick = ShowroomLocations1Click
    end
  end
  object datSKUCosts: TFDQuery
    CachedUpdates = True
    Connection = dmCPProducts.conMPCS
    SQL.Strings = (
      'SELECT S.ID'
      #9',S.ProductID'
      #9',P.ProductName'
      #9',P.Description AS ProductDescription'
      #9',MT.Description AS MaterialType'
      #9',CT.Description AS Collection'
      #9',BM.Description AS ConstructionType'
      #9',S.VendorID'
      #9',V.CompanyName AS Vendor'
      #9',S.ColorID'
      #9',F.Description AS Color'
      #9',S.Length'
      #9',S.Width'
      #9',S.ShapeID'
      #9',SH.Description AS Shape'
      #9',S.WasteFactor'
      #9',S.Discontinued'
      #9',S.DiscontinuedBy'
      #9',S.DiscontinuedReasonID'
      #9',DR.Reason AS DiscontinuedReason'
      #9',C.SlabCost'
      #9',C.SQFTCost'
      #9',C.EffectiveDate'
      #9',C.LoggedBy'
      #9',C.LoggedDate'
      #9',C.Comments'
      #9',PG.Description AS PricingGroup'
      'FROM CPSKUs S'
      #9'LEFT OUTER JOIN Vendor V ON V.VendorID = S.VendorID'
      #9'LEFT OUTER JOIN CPProducts P ON P.ID = S.ProductID'
      #9'LEFT OUTER JOIN CPMaterialTypes MT ON MT.ID = P.MaterialTypeID'
      #9'LEFT OUTER JOIN CPColors F ON F.ID = S.ColorID '
      #9'LEFT OUTER JOIN CPShapes SH ON SH.ID = S.ShapeID '
      
        #9'LEFT OUTER JOIN dbo.CPConstructionTypes BM ON P.ConstructionTyp' +
        'eID = BM.ID'
      #9'LEFT OUTER JOIN dbo.CPCollections CT ON P.CollectionID = CT.ID'
      
        #9'LEFT OUTER JOIN dbo.CPPricingGroup PG ON PG.ID = P.PricingGroup' +
        'ID'
      
        #9'LEFT OUTER JOIN CPDiscontinuedReasons DR ON DR.ID = S.Discontin' +
        'uedReasonID'
      #9'LEFT OUTER JOIN '
      '      (SELECT *'
      '       FROM dbo.CPSKUCosts CL1'
      '       WHERE (ID = '
      #9#9'(SELECT MAX(ID)'
      '         FROM dbo.CPSKUCosts CL2 '
      '         WHERE (CL1.SKUID = SKUID)'
      '        ))) C ON C.SKUID = S.ID'
      '')
    Left = 352
    Top = 224
    object datSKUCostsID: TFDAutoIncField
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object datSKUCostsProductID: TIntegerField
      FieldName = 'ProductID'
      Origin = 'ProductID'
      Required = True
    end
    object datSKUCostsProductName: TStringField
      FieldName = 'ProductName'
      Origin = 'ProductName'
      Size = 250
    end
    object datSKUCostsProductDescription: TStringField
      FieldName = 'ProductDescription'
      Origin = 'ProductDescription'
      Size = 250
    end
    object datSKUCostsMaterialType: TStringField
      FieldName = 'MaterialType'
      Origin = 'MaterialType'
      Size = 250
    end
    object datSKUCostsVendorID: TIntegerField
      FieldName = 'VendorID'
      Origin = 'VendorID'
      Required = True
    end
    object datSKUCostsVendor: TStringField
      FieldName = 'Vendor'
      Origin = 'Vendor'
      Size = 100
    end
    object datSKUCostsLength: TBCDField
      FieldName = 'Length'
      Origin = 'Length'
      Precision = 10
      Size = 3
    end
    object datSKUCostsWidth: TBCDField
      FieldName = 'Width'
      Origin = 'Width'
      Precision = 10
      Size = 3
    end
    object datSKUCostsSlabCost: TCurrencyField
      FieldName = 'SlabCost'
      Origin = 'SlabCost'
    end
    object datSKUCostsSQFTCost: TCurrencyField
      FieldName = 'SQFTCost'
      Origin = 'SQFTCost'
    end
    object datSKUCostsEffectiveDate: TSQLTimeStampField
      FieldName = 'EffectiveDate'
      Origin = 'EffectiveDate'
    end
    object datSKUCostsLoggedBy: TWideStringField
      FieldName = 'LoggedBy'
      Origin = 'LoggedBy'
      Size = 50
    end
    object datSKUCostsLoggedDate: TSQLTimeStampField
      FieldName = 'LoggedDate'
      Origin = 'LoggedDate'
    end
    object datSKUCostsComments: TStringField
      FieldName = 'Comments'
      Origin = 'Comments'
      Size = 250
    end
    object datSKUCostsNewSQFTCost: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'NewSQFTCost'
    end
    object datSKUCostsNewEffectiveDate: TDateTimeField
      FieldKind = fkInternalCalc
      FieldName = 'NewEffectiveDate'
    end
    object datSKUCostsNewLoggedBy: TStringField
      FieldKind = fkInternalCalc
      FieldName = 'NewLoggedBy'
      Size = 50
    end
    object datSKUCostsNewLoggedDate: TDateTimeField
      FieldKind = fkInternalCalc
      FieldName = 'NewLoggedDate'
    end
    object datSKUCostsNewComments: TStringField
      FieldKind = fkInternalCalc
      FieldName = 'NewComments'
      Size = 250
    end
    object datSKUCostsWasteFactor: TBCDField
      FieldName = 'WasteFactor'
      Origin = 'WasteFactor'
      Precision = 5
      Size = 2
    end
    object datSKUCostsDiscontinued: TSQLTimeStampField
      FieldName = 'Discontinued'
      Origin = 'Discontinued'
    end
    object datSKUCostsDiscontinuedBy: TStringField
      FieldName = 'DiscontinuedBy'
      Origin = 'DiscontinuedBy'
      Size = 50
    end
    object datSKUCostsDiscontinuedReasonID: TIntegerField
      FieldName = 'DiscontinuedReasonID'
      Origin = 'DiscontinuedReasonID'
    end
    object datSKUCostsDiscontinuedReason: TStringField
      FieldName = 'DiscontinuedReason'
      Origin = 'DiscontinuedReason'
      Size = 500
    end
    object datSKUCostsColorID: TIntegerField
      FieldName = 'ColorID'
      Origin = 'ColorID'
    end
    object datSKUCostsColor: TStringField
      FieldName = 'Color'
      Origin = 'Color'
      Size = 150
    end
    object datSKUCostsShapeID: TIntegerField
      FieldName = 'ShapeID'
      Origin = 'ShapeID'
    end
    object datSKUCostsShape: TStringField
      FieldName = 'Shape'
      Origin = 'Shape'
      Size = 150
    end
    object datSKUCostsCollection: TStringField
      FieldName = 'Collection'
      Origin = 'Collection'
      Size = 150
    end
    object datSKUCostsConstructionType: TStringField
      FieldName = 'ConstructionType'
      Origin = 'ConstructionType'
      Size = 150
    end
    object datSKUCostsPricingGroup: TIntegerField
      FieldName = 'PricingGroup'
      Origin = 'PricingGroup'
    end
  end
  object dsSKUCosts: TDataSource
    DataSet = datSKUCosts
    Left = 352
    Top = 280
  end
  object ActionList1: TActionList
    Images = dmCPProducts.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 488
    Top = 200
    object acSave: TAction
      Hint = 'Save New Costs'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Hint = 'Cancel New Costs '
      ImageIndex = 1
      OnExecute = acCancelExecute
    end
    object acCopy: TAction
      Caption = 'Copy SQFT to Cost'
      Hint = 'Copy old SQFT Cost to New SQFT Cost'
      OnExecute = acCopyExecute
    end
  end
  object cmdCosts: TFDCommand
    Connection = dmCPProducts.conMPCS
    CommandText.Strings = (
      'DECLARE @SKUID INT = :SKUID'
      'DECLARE @SQFTCOST MONEY = :SQFTCost'
      'DECLARE @EFFECTIVEDATE DATETIME = :EffectiveDate'
      'DECLARE @COMMENTS VARCHAR(500) = :Comments'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      ''
      'INSERT INTO CPSKUCosts '
      
        #9'(SKUID, SQFTCost, EffectiveDate, Comments, LoggedBy, LoggedDate' +
        ')'
      'VALUES'
      
        #9'(@SKUID,@SQFTCost,@EFFECTIVEDATE, @COMMENTS, @USERID, GETDATE()' +
        ')')
    ParamData = <
      item
        Name = 'SKUID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SQFTCOST'
        DataType = ftCurrency
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'EFFECTIVEDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'COMMENTS'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 488
    Top = 296
  end
  object pmPeriod: TPopupMenu
    Left = 80
    Top = 434
    object GroupByDayMeet: TMenuItem
      Caption = 'Group By Day'
      Checked = True
      OnClick = GroupByDayMeetClick
    end
    object GroupByWeekMeet: TMenuItem
      Caption = 'Group By Week'
      ImageIndex = 9
      OnClick = GroupByWeekMeetClick
    end
    object GroupByMonthMeet: TMenuItem
      Caption = 'Group By Month'
      ImageIndex = 10
      OnClick = GroupByMonthMeetClick
    end
    object GroupByQuarterMeet: TMenuItem
      Caption = 'Group By Quarter'
      ImageIndex = 11
      OnClick = GroupByQuarterMeetClick
    end
    object GroupYearMeet: TMenuItem
      Caption = 'Group By Year'
      ImageIndex = 11
      OnClick = GroupYearMeetClick
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object Clear1: TMenuItem
      Caption = 'Clear'
      OnClick = Clear1Click
    end
  end
  object imgLstSortGlyphs: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 26738872
    ImageInfo = <
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF00000000000000
          000000000000FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF0000000000FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF0000000000FF00FF00FF00FF00FF00FF000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF0000000000000000000000000000000000FF00FF00FF00FF00FF00FF000000
          0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF0000000000000000000000000000000000FF00FF00FF00FF00FF00FF000000
          0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00BDBDBD00A5A5A500A5A5A500A5A5A500A5A5
          A50042424200FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C9C9C00DEDEDE00CECECE00DEDEDE00EFEFEF00DEDEDE00DEDE
          DE00C6C6C6006363630063636300FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF009C9C9C00CECECE00C6C6C6009C9C9C00ADADAD00ADADAD00ADADAD009494
          9400CECECE00C6C6C6009494940063636300FF00FF00FF00FF00FF00FF009C9C
          9C00CECECE00C6C6C600C6C6C600CECECE00B5B5B500C6C6C600C6C6C600C6C6
          C600B5B5B500A5A5A500C6C6C6009494940063636300FF00FF00FF00FF00CECE
          CE00C6C6C600C6C6C600C6C6C600CECECE00ADADAD00C6C6C600C6C6C600C6C6
          C600CECECE00CECECE00A5A5A500C6C6C60052525200FF00FF00FF00FF00DEDE
          DE00CECECE00CECECE00C6C6C600C6C6C600DEDEDE00A5A5A500C6C6C600C6C6
          C600CECECE00CECECE00DEDEDE00CECECE0063636300FF00FF00BDBDBD00C6C6
          C600CECECE00CECECE00CECECE00B5B5B500FF00FF0094949400C6C6C600C6C6
          C600CECECE00A5A5A500C6C6C600C6C6C600C6C6C60042424200BDBDBD00C6C6
          C600C6C6C600C6C6C600C6C6C600DEDEDE00B5B5B500ADADAD00A5A5A500ADAD
          AD00ADADAD00C6C6C600C6C6C600C6C6C600C6C6C60042424200BDBDBD00C6C6
          C600C6C6C600C6C6C600CECECE00DEDEDE00C6C6C600CECECE00CECECE00C6C6
          C600BDBDBD00BDBDBD00C6C6C600C6C6C600C6C6C600424242009C9C9C00CECE
          CE00C6C6C600C6C6C600C6C6C600BDBDBD00A5A5A500C6C6C600B5B5B500A5A5
          A500BDBDBD00CECECE00C6C6C600C6C6C6009494940063636300FF00FF00DEDE
          DE00C6C6C600C6C6C600C6C6C600DEDEDE00BDBDBD00B5B5B500C6C6C600C6C6
          C600BDBDBD00C6C6C600C6C6C600C6C6C60063636300FF00FF00FF00FF00BDBD
          BD00C6C6C600C6C6C600CECECE00C6C6C600EFEFEF00CECECE00B5B5B500ADAD
          AD00CECECE00C6C6C600C6C6C600C6C6C60042424200FF00FF00FF00FF00FF00
          FF00CECECE00CECECE00CECECE00CECECE00CECECE00DEDEDE00CECECE00C6C6
          C600C6C6C600DEDEDE00CECECE0052525200FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00CECECE00CECECE00DEDEDE00DEDEDE00CECECE00DEDEDE00DEDE
          DE00EFEFEF00CECECE0052525200FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00BDBDBD00DEDEDE00CECECE00CECECE00DEDEDE00C6C6
          C600FF00FF0063636300FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end>
  end
  object cxGridPopupMenu2: TcxGridPopupMenu
    Grid = grdCPProducts
    PopupMenus = <>
    Left = 272
    Top = 520
  end
  object spRefreshSelector: TFDStoredProc
    Connection = dmCPProducts.conMPCS
    StoredProcName = 'spPopulateCPProductselector'
    Left = 640
    Top = 256
    ParamData = <
      item
        Position = 1
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        ParamType = ptResult
      end>
  end
end
