inherited frmWDProducts: TfrmWDProducts
  Left = 2104
  Top = 53
  Caption = 'Wood Products'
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
  object grdWDProducts: TcxGrid [1]
    Left = 0
    Top = 41
    Width = 1810
    Height = 739
    Align = alClient
    TabOrder = 1
    RootLevelOptions.DetailTabsPosition = dtpTop
    OnActiveTabChanged = grdWDProductsActiveTabChanged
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
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmWDProducts.styOddRow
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
        Width = 95
      end
      object tvSKUsSpecies: TcxGridDBColumn
        DataBinding.FieldName = 'Species'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvSKUsFinishAttribute: TcxGridDBColumn
        Caption = 'Finish Attribute'
        DataBinding.FieldName = 'FinishAttribute'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvSKUsMFGProcess: TcxGridDBColumn
        Caption = 'MFG Process'
        DataBinding.FieldName = 'MFGProcess'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSKUsPricingGroup: TcxGridDBColumn
        Caption = 'Price Group'
        DataBinding.FieldName = 'Pricing Group'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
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
      object tvSKUsComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        DataBinding.IsNullValueType = True
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvSKUsSizing: TcxGridDBColumn
        DataBinding.FieldName = 'Sizing'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvSKUsMinLength: TcxGridDBColumn
        DataBinding.FieldName = 'Min. Length'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 4
        Properties.DisplayFormat = ',0.0000'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSKUsMaxLength: TcxGridDBColumn
        Caption = 'Max. Length'
        DataBinding.FieldName = 'MaxLength'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 4
        Properties.DisplayFormat = ',0.0000'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSKUsWidth: TcxGridDBColumn
        DataBinding.FieldName = 'Width'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 4
        Properties.DisplayFormat = ',0.0000'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSKUsThickness: TcxGridDBColumn
        DataBinding.FieldName = 'Thickness'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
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
      object tvSKUsColumn2: TcxGridDBColumn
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
        Caption = 'Effective Date'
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
    end
    object tvAdminProducts: TcxGridDBTableView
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
          Column = tvAdminProductsSizeCount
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
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvAdminProductsSizeCount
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
      Styles.ContentOdd = dmWDProducts.styOddRow
      OnCustomDrawColumnHeader = tvSKUsCustomDrawColumnHeader
      object tvAdminProductsID: TcxGridDBColumn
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
      object tvAdminProductsVendor: TcxGridDBColumn
        DataBinding.FieldName = 'Vendor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 125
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
      object tvAdminProductsDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 190
      end
      object tvAdminProductsCollection: TcxGridDBColumn
        DataBinding.FieldName = 'Collection'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvAdminProductsSpecies: TcxGridDBColumn
        DataBinding.FieldName = 'Species'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvAdminProductsMaxLen: TcxGridDBColumn
        Caption = 'Max Length'
        DataBinding.FieldName = 'MaxLen'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 4
        Properties.DisplayFormat = ',0.0000'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvAdminProductsMaxWid: TcxGridDBColumn
        Caption = 'Max Width'
        DataBinding.FieldName = 'MaxWid'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 4
        Properties.DisplayFormat = ',0.0000'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvAdminProductsWallOnlyID: TcxGridDBColumn
        Caption = 'WallOnly ID'
        DataBinding.FieldName = 'WallOnlyID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvAdminProductsWallOnly: TcxGridDBColumn
        Caption = 'Wall Only'
        DataBinding.FieldName = 'WallOnly'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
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
      object tvAdminProductsPricingGroup: TcxGridDBColumn
        Caption = 'Pricing Group'
        DataBinding.FieldName = 'PricingGroup'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvAdminProductsSKUCOUNT: TcxGridDBColumn
        Caption = 'No of SKUs'
        DataBinding.FieldName = 'SKUCOUNT'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAdminProductsColorCount: TcxGridDBColumn
        Caption = 'No of Colors'
        DataBinding.FieldName = 'ColorCount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAdminProductsSizeCount: TcxGridDBColumn
        Caption = 'No of Sizes'
        DataBinding.FieldName = 'SizeCount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAdminProductsShapeCount: TcxGridDBColumn
        Caption = 'No of Shapes'
        DataBinding.FieldName = 'ShapeCount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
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
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvAdminProductsBrochure: TcxGridDBColumn
        DataBinding.FieldName = 'Brochure'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvAdminProductsWebSite: TcxGridDBColumn
        DataBinding.FieldName = 'WebSite'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        HeaderAlignmentHorz = taCenter
        Width = 350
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
      object tvAdminProductsColumn2: TcxGridDBColumn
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
        Width = 81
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
          Column = tvSalesProductsSizeCount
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
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvSalesProductsSizeCount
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
      Styles.ContentOdd = dmWDProducts.styOddRow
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
      object tvSalesProductsSpecies: TcxGridDBColumn
        DataBinding.FieldName = 'Species'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvSalesProductsDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 190
      end
      object tvSalesProductsMaxLen: TcxGridDBColumn
        Caption = 'Max Length'
        DataBinding.FieldName = 'MaxLen'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 4
        Properties.DisplayFormat = ',0.0000'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSalesProductsMaxWid: TcxGridDBColumn
        Caption = 'Max Width'
        DataBinding.FieldName = 'MaxWid'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 4
        Properties.DisplayFormat = ',0.0000'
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
      object tvSalesProductsPricingGroup: TcxGridDBColumn
        Caption = 'Pricing Group'
        DataBinding.FieldName = 'PricingGroup'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSalesProductsHasLocations: TcxGridDBColumn
        Caption = 'In Showroom'
        DataBinding.FieldName = 'InShowroom'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvSalesProductsSKUCOUNT: TcxGridDBColumn
        Caption = '# of SKUs'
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
      object tvSalesProductsSizeCount: TcxGridDBColumn
        Caption = '# of Sizes'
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
        Width = 70
      end
      object tvSalesProductsColorCount: TcxGridDBColumn
        Caption = '# of Colors'
        DataBinding.FieldName = 'ColorCount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSalesProductsShapeCount: TcxGridDBColumn
        Caption = '# of Shapes'
        DataBinding.FieldName = 'ShapeCount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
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
      Styles.ContentOdd = dmWDProducts.styOddRow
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
        SortIndex = 0
        SortOrder = soAscending
        Width = 150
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
      object tvSKUCostsProductDescription: TcxGridDBColumn
        DataBinding.FieldName = 'ProductDescription'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Focusing = False
        Width = 150
      end
      object tvSKUCostsCollection: TcxGridDBColumn
        DataBinding.FieldName = 'Collection'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvSKUCostsSizing: TcxGridDBColumn
        DataBinding.FieldName = 'Sizing'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvSKUCostsMinLength: TcxGridDBColumn
        Caption = 'Min. Length'
        DataBinding.FieldName = 'MinLength'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 4
        Properties.DisplayFormat = ',0.0000'
        HeaderAlignmentHorz = taCenter
        Options.Focusing = False
        Width = 75
      end
      object tvSKUCostsMaxLength: TcxGridDBColumn
        Caption = 'Max. Length'
        DataBinding.FieldName = 'MaxLength'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 4
        Properties.DisplayFormat = ',0.0000'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSKUCostsWidth: TcxGridDBColumn
        DataBinding.FieldName = 'Width'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 4
        Properties.DisplayFormat = ',0.0000'
        HeaderAlignmentHorz = taCenter
        Options.Focusing = False
        Width = 75
      end
      object tvSKUCostsThickness: TcxGridDBColumn
        DataBinding.FieldName = 'Thickness'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Options.Focusing = False
        VisibleForCustomization = False
        Width = 75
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
        Caption = 'Effective Date'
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
        Styles.Content = dmWDProducts.styNewCost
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
        Styles.Content = dmWDProducts.styNewCost
        Width = 75
      end
      object tvSKUCostsNewLoggedBy: TcxGridDBColumn
        Caption = 'New Logged By'
        DataBinding.FieldName = 'NewLoggedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Content = dmWDProducts.styNewCost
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
        Styles.Content = dmWDProducts.styNewCost
        Width = 70
      end
      object tvSKUCostsNewComments: TcxGridDBColumn
        Caption = 'New Comments'
        DataBinding.FieldName = 'NewComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Content = dmWDProducts.styNewCost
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
      Images = dmWDProducts.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdWDProducts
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
        GridLink = grdWDProducts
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
        GridLink = grdWDProducts
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdWDProducts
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
        OptionsImage.Images = dmWDProducts.ButtonImageList
        TabOrder = 3
      end
      object btnCancel: TcxButton
        Left = 774
        Top = 1
        Width = 50
        Height = 37
        Align = alRight
        Action = acCancel
        OptionsImage.Images = dmWDProducts.ButtonImageList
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
    Left = 112
    Top = 160
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 592
    Top = 4
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdWDProducts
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
        'Wood SKUs')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45699.465738194440000000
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
    Connection = dmWDProducts.conMPCS
    SQL.Strings = (
      'SELECT V.CompanyName'
      #9',P.ProductName'
      #9',P.Description'
      #9',P.Brochure'
      #9',P.WebSite'
      #9',S.ID'
      #9',S.ProductID'
      #9',S.VendorID'
      #9',S.Comments'
      #9',S.Sizing'
      #9',S.MinLength'
      #9',S.MaxLength'
      #9',S.Width'
      #9',S.Thickness'
      #9',S.WasteFactor'
      #9',S.Discontinued'
      ' '#9',S.DiscontinuedBy'
      #9',S.DiscontinuedReasonID'
      #9',S.LoggedBy'
      #9',S.LoggedDate'
      #9',DR.Reason AS DiscontinuedReason'
      #9',(((S.MaxLength/12) * (S.Width/12)) * CS.SQFTCost) AS SlabCost'
      #9',CS.SQFTCost'
      #9',CS.ExpireDate'
      #9',CS.EffectiveDate'
      #9',SR.Description AS Room'
      #9',WD.Description AS Wall'
      #9',SS.Description AS Section'
      #9',SD.Description AS Designation'
      #9',SLT.Description AS Slot'
      #9',COL.Description AS [Collection]'
      #9',SPE.Description AS Species'
      #9',FAT.Description AS FinishAttribute'
      #9',SPE.MFGProcess'
      #9',PG.Description AS PricingGroup'
      'FROM dbo.WDSKUs S'
      #9'LEFT OUTER JOIN dbo.WDProducts P ON S.ProductID = P.ID'
      #9'LEFT OUTER JOIN dbo.Vendor V ON S.VendorID = V.VendorID'
      
        #9'LEFT OUTER JOIN dbo.PLSKULocation PLL ON PLL.SKUID = S.ID AND P' +
        'LL.ProductLineID = 6'
      
        #9'LEFT OUTER JOIN dbo.ShowroomLocation SL ON SL.ID = PLL.Location' +
        'ID'
      #9'LEFT OUTER JOIN ShowroomRoom SR ON SR.ID = SL.RoomID'
      #9'LEFT OUTER JOIN ShowroomWall SW ON SW.ID = SL.WallID'
      #9'LEFT OUTER JOIN ShowroomDirection WD ON WD.ID = SW.DirectionID'
      #9'LEFT OUTER JOIN ShowroomSection SS ON SS.ID = SL.SectionID'
      
        #9'LEFT OUTER JOIN ShowroomDesignation SD ON SD.ID = SS.Designatio' +
        'nID'
      #9'LEFT OUTER JOIN ShowroomSlot SLT ON SLT.ID = SL.SlotID'
      
        ' '#9'LEFT OUTER JOIN WDDiscontinuedReasons DR ON DR.ID = S.Disconti' +
        'nuedReasonID'
      #9'LEFT OUTER JOIN WDCollections COL ON COL.ID = P.CollectionID'
      #9'LEFT OUTER JOIN WDSpecies SPE ON SPE.ID = P.SpeciesID'
      
        #9'LEFT OUTER JOIN WDProductFinishAttributes PAT ON PAT.ProductID ' +
        '= P.ID'
      
        #9'LEFT OUTER JOIN WDFinishAttributes FAT ON FAT.ID = PAT.FinishAt' +
        'tributeID'
      #9'LEFT OUTER JOIN WDPricingGroup PG ON PG.ID = P.PricingGroupID'
      #9'LEFT OUTER JOIN '
      '      (SELECT *'
      '       FROM dbo.WDSKUCosts CL1'
      '       WHERE (ID = '
      #9#9'(SELECT MAX(ID)'
      '         FROM dbo.WDSKUCosts CL2 '
      
        '         WHERE (CL1.SKUID = SKUID  AND ISNULL(CONVERT(VARCHAR(10' +
        '),EffectiveDate, 120),CONVERT(VARCHAR(10),GETDATE(),120)) <= CON' +
        'VERT(VARCHAR(10),GETDATE(),120))'
      '        ))) CS ON S.ID = CS.SKUID'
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
    Left = 72
    Top = 392
    object Views1: TMenuItem
      Caption = 'Views'
    end
    object Modules1: TMenuItem
      Caption = 'Modules'
      object Species1: TMenuItem
        Caption = 'Species'
        OnClick = Species1Click
      end
      object FinishAttributes1: TMenuItem
        Caption = 'Finish Attributes'
        OnClick = FinishAttributes1Click
      end
      object Collections1: TMenuItem
        Caption = 'Collections'
        OnClick = Collections1Click
      end
      object BidMarkups1: TMenuItem
        Caption = 'Bid Markups'
        OnClick = BidMarkups1Click
      end
      object Options1: TMenuItem
        Caption = 'Options'
        OnClick = Options1Click
      end
      object PricingGroup1: TMenuItem
        Caption = 'Pricing Group'
        OnClick = PricingGroup1Click
      end
      object DiscontinuedReasons1: TMenuItem
        Caption = 'Discontinued Reasons'
        OnClick = DiscontinuedReasons1Click
      end
    end
  end
  object qryAdminProducts: TFDQuery
    Connection = dmWDProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT P.ID'
      #9',P.SpeciesID'
      #9',MT.Description AS Species'
      #9',P.VendorID'
      #9',V.CompanyName  AS Vendor'
      #9',P.ProductName'
      #9',P.Description'
      #9',P.Brochure'
      #9',P.WebSite'
      #9',P.PricingGroupID'
      #9',PG.Description AS PricingGroup'
      ' '#9',P.Discontinued'
      #9',P.DiscontinuedBy'
      #9',P.DiscontinuedReasonID'
      #9',P.LoggedBy'
      #9',P.LoggedDate'
      #9',DR.Reason AS DiscontinuedReason'
      
        #9',(SELECT COUNT(*) FROM WDSKUs WHERE ProductID = P.ID AND Discon' +
        'tinued IS NULL) AS SKUCOUNT'
      
        #9',(SELECT COUNT(*) FROM WDProductSizes WHERE ProductID = P.ID) A' +
        'S SizeCount'
      
        #9',(SELECT COUNT(*) AS SKULocationCount FROM WDSKUs S INNER JOIN ' +
        'PLSKULocation L ON L.SKUID = S.ID WHERE S.ProductID = P.ID AND L' +
        '.ProductLineID = 6 AND S.Discontinued IS NULL) AS SKULocationCou' +
        'nt'
      
        #9',(SELECT MAX(Width) AS MaxWid FROM WDProductsizes WHERE Product' +
        'ID = P.ID) AS MaxWid'
      ' '#9',P.CollectionID'
      #9',C.Description AS Collection'
      'FROM WDProducts P'
      #9'LEFT OUTER JOIN WDSpecies MT ON MT.ID = P.SpeciesID'
      #9'LEFT OUTER JOIN Vendor V ON V.VendorID = P.VendorID'
      #9'LEFT OUTER JOIN WDPricingGroup PG ON PG.ID = P.PricingGroupID'
      
        #9'LEFT OUTER JOIN WDDiscontinuedReasons DR ON DR.ID = P.Discontin' +
        'uedReasonID '
      ' '#9'LEFT OUTER JOIN WDCollections C ON C.ID = P.CollectionID'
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
    Grid = grdWDProducts
    PopupMenus = <>
    Left = 272
    Top = 464
  end
  object qrySalesProducts: TFDQuery
    Connection = dmWDProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT P.ID'
      #9',P.SpeciesID'
      #9',MT.Description AS Species'
      #9',P.VendorID'
      #9',V.CompanyName  AS Vendor'
      #9',P.ProductName'
      #9',P.Description'
      #9',P.Brochure'
      #9',P.WebSite'
      #9',P.PricingGroupID'
      #9',PG.Description AS PricingGroup'
      #9',P.Discontinued'
      #9',P.DiscontinuedBy'
      #9',P.DiscontinuedReasonID'
      #9',DR.Reason AS DiscontinuedReason'
      
        #9',(SELECT COUNT(*) FROM WDSKUs WHERE ProductID = P.ID) AS SKUCOU' +
        'NT'
      
        #9',(SELECT COUNT(*) FROM WDProductSizes WHERE ProductID = P.ID) A' +
        'S SizeCount'
      
        #9',(SELECT COUNT(*) FROM WDProductColors WHERE ProductID = P.ID) ' +
        'AS ColorCount'
      
        #9',CASE WHEN (SELECT COUNT(*) AS SKULocationCount FROM WDSKUs S I' +
        'NNER JOIN PLSKULocation L ON L.SKUID = S.ID AND L.ProductLineID ' +
        '= 6 WHERE S.ProductID = P.ID) > 0 THEN '#39'Yes'#39' ELSE '#39'No'#39' END AS In' +
        'Showroom'
      
        #9',(SELECT MAX(Width) AS MaxWid FROM WDProductsizes WHERE Product' +
        'ID = P.ID) AS MaxWid'
      #9',P.CollectionID'
      #9',C.Description AS Collection'
      'FROM WDProducts P'
      #9'LEFT OUTER JOIN WDSpecies MT ON MT.ID = P.SpeciesID'
      #9'LEFT OUTER JOIN Vendor V ON V.VendorID = P.VendorID'
      #9'LEFT OUTER JOIN WDPricingGroup PG ON PG.ID = P.PricingGroupID'
      
        #9'LEFT OUTER JOIN WDDiscontinuedReasons DR ON DR.ID = P.Discontin' +
        'uedReasonID'
      #9'LEFT OUTER JOIN WDCollections C ON C.ID = P.CollectionID'
      ' ORDER BY ProductName')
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
    Left = 72
    Top = 504
    object ShowroomLocations1: TMenuItem
      Caption = 'Showroom Locations'
      OnClick = ShowroomLocations1Click
    end
  end
  object datSKUCosts: TFDQuery
    CachedUpdates = True
    Connection = dmWDProducts.conMPCS
    SQL.Strings = (
      'SELECT S.ID'
      #9',S.ProductID'
      #9',P.ProductName'
      #9',P.Description AS ProductDescription'
      #9',S.VendorID'
      #9',V.CompanyName AS Vendor'
      #9',S.Sizing'
      #9',S.MinLength'
      #9',S.MaxLength'
      #9',S.Width'
      #9',S.Thickness'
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
      #9',P.CollectionID'
      #9',COL.Description AS Collection'
      'FROM WDSKUs S'
      #9'LEFT OUTER JOIN Vendor V ON V.VendorID = S.VendorID'
      #9'LEFT OUTER JOIN WDProducts P ON P.ID = S.ProductID'
      
        #9'LEFT OUTER JOIN WDDiscontinuedReasons DR ON DR.ID = S.Discontin' +
        'uedReasonID'
      #9'LEFT OUTER JOIN WDCollections COL ON COL.ID = P.CollectionID'
      #9'LEFT OUTER JOIN '
      '      (SELECT *'
      '       FROM dbo.WDSKUCosts CL1'
      '       WHERE (ID = '
      #9#9'(SELECT MAX(ID)'
      '         FROM dbo.WDSKUCosts CL2 '
      '         WHERE (CL1.SKUID = SKUID)'
      '        ))) C ON C.SKUID = S.ID'
      '')
    Left = 352
    Top = 176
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
    object datSKUCostsSizing: TStringField
      FieldName = 'Sizing'
      Size = 10
    end
    object datSKUCostsMinLength: TBCDField
      FieldName = 'MinLength'
      Precision = 10
      Size = 3
    end
    object datSKUCostsMaxLength: TBCDField
      FieldName = 'MaxLength'
      Precision = 10
      Size = 3
    end
    object datSKUCostsWidth: TBCDField
      FieldName = 'Width'
      Origin = 'Width'
      Precision = 10
      Size = 3
    end
    object datSKUCostsThickness: TStringField
      FieldName = 'Thickness'
      Origin = 'Thickness'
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
    object datSKUCostsCollectionID: TIntegerField
      FieldName = 'CollectionID'
      Origin = 'CollectionID'
    end
    object datSKUCostsCollection: TStringField
      FieldName = 'Collection'
      Origin = 'Collection'
      Size = 150
    end
  end
  object dsSKUCosts: TDataSource
    DataSet = datSKUCosts
    Left = 352
    Top = 232
  end
  object ActionList1: TActionList
    Images = dmWDProducts.ButtonImageList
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
    Connection = dmWDProducts.conMPCS
    CommandText.Strings = (
      'DECLARE @SKUID INT = :SKUID'
      'DECLARE @SQFTCOST MONEY = :SQFTCost'
      'DECLARE @EFFECTIVEDATE DATETIME = :EffectiveDate'
      'DECLARE @COMMENTS VARCHAR(500) = :Comments'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      ''
      'INSERT INTO WDSKUCosts '
      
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
    Left = 384
    Top = 304
  end
  object pmPeriod: TPopupMenu
    Left = 72
    Top = 450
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
    DesignInfo = 29360288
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
    Grid = grdWDProducts
    PopupMenus = <>
    Left = 272
    Top = 520
  end
end
