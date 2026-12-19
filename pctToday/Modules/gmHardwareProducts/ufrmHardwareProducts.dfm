inherited frmHardwareProducts: TfrmHardwareProducts
  Left = 2104
  Top = 53
  Caption = 'Hardware Products'
  ClientHeight = 785
  ClientWidth = 1324
  Menu = MainMenu1
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitLeft = -214
  ExplicitWidth = 1342
  ExplicitHeight = 846
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 766
    Width = 1324
    ExplicitTop = 766
    ExplicitWidth = 1324
  end
  object grdHardware: TcxGrid [1]
    Left = 0
    Top = 41
    Width = 1324
    Height = 725
    Align = alClient
    TabOrder = 1
    RootLevelOptions.DetailTabsPosition = dtpTop
    OnActiveTabChanged = grdHardwareActiveTabChanged
    object tvProducts: TcxGridDBTableView
      OnDblClick = tvProductsDblClick
      OnEditing = tvProductsEditing
      DataController.DataSource = dsProducts
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvProductsVendor
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvProductsNoOfFinishes
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvProductsNoOfSKUs
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvProductsNoOfSKUs
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvProductsVendor
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvProductsNoOfFinishes
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvProductsNoOfSKUs
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvProductsNoOfSizes
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmHardwareProducts.styOddRow
      OnCustomDrawColumnHeader = tvProductsCustomDrawColumnHeader
      object tvProductsProductID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvProductsVendor: TcxGridDBColumn
        DataBinding.FieldName = 'Vendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupIndex = 0
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvProductsProductName: TcxGridDBColumn
        Caption = 'Product Name'
        DataBinding.FieldName = 'ProductName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvProductsVendorID: TcxGridDBColumn
        DataBinding.FieldName = 'VendorID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvProductsProductDescription: TcxGridDBColumn
        Caption = 'Product Description'
        DataBinding.FieldName = 'ProductDescription'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvProductsPulls: TcxGridDBColumn
        DataBinding.FieldName = 'Pulls'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvProductsKnobs: TcxGridDBColumn
        DataBinding.FieldName = 'Knobs'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvProductsTabPulls: TcxGridDBColumn
        Caption = 'Tab Pulls'
        DataBinding.FieldName = 'TabPulls'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvProductsAppliancePulls: TcxGridDBColumn
        Caption = 'Appliance Pulls'
        DataBinding.FieldName = 'AppliancePulls'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvProductsNoOfFinishes: TcxGridDBColumn
        Caption = '# of Finishes'
        DataBinding.FieldName = 'NoOfFinishes'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvProductsMinCenterToCenter: TcxGridDBColumn
        Caption = 'Min Center To Center'
        DataBinding.FieldName = 'MinCenterToCenter'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0000;(,0.0000)'
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 100
      end
      object tvProductsMaxCenterToCenter: TcxGridDBColumn
        Caption = 'Max Center To Center'
        DataBinding.FieldName = 'MaxCenterToCenter'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0000;(,0.0000)'
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvProductsNoOfSKUs: TcxGridDBColumn
        Caption = '# of SKUs'
        DataBinding.FieldName = 'NoOfSKUs'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvProductsNoOfSizes: TcxGridDBColumn
        Caption = '# of Sizes'
        DataBinding.FieldName = 'NoOfSizes'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvProductsWebSite: TcxGridDBColumn
        Caption = 'WebSite Link'
        DataBinding.FieldName = 'WebSite'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvProductsDiscontinuedDate: TcxGridDBColumn
        Caption = 'Discontinued Date'
        DataBinding.FieldName = 'DiscontinuedDate'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvProductsDiscontinuedBy: TcxGridDBColumn
        Caption = 'Discontinued By'
        DataBinding.FieldName = 'DiscontinuedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvProductsDiscontinuedReasonID: TcxGridDBColumn
        DataBinding.FieldName = 'DiscontinuedReasonID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
    end
    object tvSKUs: TcxGridDBTableView
      OnDblClick = tvSKUsDblClick
      OnEditing = tvProductsEditing
      DataController.DataSource = dsSKUs
      DataController.KeyFieldNames = 'ID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvSKUsVendor
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvSKUsVendor
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmHardwareProducts.styOddRow
      OnCustomDrawColumnHeader = tvProductsCustomDrawColumnHeader
      object tvSKUsID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvSKUsProductID: TcxGridDBColumn
        Caption = 'Product ID'
        DataBinding.FieldName = 'ProductID'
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
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSKUsProductFinishID: TcxGridDBColumn
        Caption = 'Product Finish ID'
        DataBinding.FieldName = 'ProductFinishID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSKUsProductChoiceID: TcxGridDBColumn
        Caption = 'Product Choice ID'
        DataBinding.FieldName = 'ProductChoiceID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSKUsVendor: TcxGridDBColumn
        DataBinding.FieldName = 'Vendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 220
      end
      object tvSKUsProductName: TcxGridDBColumn
        Caption = 'Product Name'
        DataBinding.FieldName = 'ProductName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 220
      end
      object tvSKUsPartNumber: TcxGridDBColumn
        Caption = 'Part #'
        DataBinding.FieldName = 'PartNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 164
      end
      object tvSKUsHardwareType: TcxGridDBColumn
        Caption = 'Type'
        DataBinding.FieldName = 'HardwareType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvSKUsFinish: TcxGridDBColumn
        DataBinding.FieldName = 'Finish'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvSKUsCenterToCenter: TcxGridDBColumn
        Caption = 'Center To Center'
        DataBinding.FieldName = 'CenterToCenter'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvSKUsOverAll: TcxGridDBColumn
        Caption = 'Overall'
        DataBinding.FieldName = 'OverAll'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvSKUsDiscontinuedDate: TcxGridDBColumn
        Caption = 'Discontinued Date'
        DataBinding.FieldName = 'DiscontinuedDate'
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
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSKUsDiscontinuedReasonID: TcxGridDBColumn
        Caption = 'Discontinued Reason ID'
        DataBinding.FieldName = 'DiscontinuedReasonID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSKUsLoggedBy: TcxGridDBColumn
        Caption = 'Logged By'
        DataBinding.FieldName = 'LoggedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSKUsLoggedDate: TcxGridDBColumn
        Caption = 'Logged Date'
        DataBinding.FieldName = 'LoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvSKUsCost: TcxGridDBColumn
        DataBinding.FieldName = 'Cost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
    end
    object tvSKUCosts: TcxGridDBTableView
      OnDblClick = tvSKUCostsDblClick
      OnMouseDown = tvSKUCostsMouseDown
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
      Styles.ContentOdd = dmHardwareProducts.styOddRow
      OnCustomDrawColumnHeader = tvProductsCustomDrawColumnHeader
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
      object tvSKUCostsPartNumber: TcxGridDBColumn
        Caption = 'Part #'
        DataBinding.FieldName = 'PartNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvSKUCostsCost: TcxGridDBColumn
        DataBinding.FieldName = 'Cost'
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
      object tvSKUCostsNewCost: TcxGridDBColumn
        Caption = 'New Cost'
        DataBinding.FieldName = 'NewCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.OnEditValueChanged = tvSKUCostsNewCostPropertiesEditValueChanged
        HeaderAlignmentHorz = taCenter
        Styles.Content = dmHardwareProducts.styNewCost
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
        Styles.Content = dmHardwareProducts.styNewCost
        Width = 75
      end
      object tvSKUCostsNewLoggedBy: TcxGridDBColumn
        Caption = 'New Logged By'
        DataBinding.FieldName = 'NewLoggedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Content = dmHardwareProducts.styNewCost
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
        Styles.Content = dmHardwareProducts.styNewCost
        Width = 70
      end
      object tvSKUCostsNewComments: TcxGridDBColumn
        Caption = 'New Comments'
        DataBinding.FieldName = 'NewComments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.Content = dmHardwareProducts.styNewCost
        Width = 150
      end
    end
    object btvSKUs: TcxGridDBBandedTableView
      OnDblClick = tvSKUsDblClick
      OnEditing = tvProductsEditing
      DataController.DataSource = dsSKUs
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmHardwareProducts.styOddRow
      OnCustomDrawColumnHeader = tvProductsCustomDrawColumnHeader
      Bands = <
        item
          Caption = 'Vendor Information'
          Width = 1089
        end
        item
          Caption = 'PCT Information'
        end>
      object btvSKUsID: TcxGridDBBandedColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 0
        Position.ColIndex = 0
        Position.RowIndex = 0
      end
      object btvSKUsProductID: TcxGridDBBandedColumn
        Caption = 'Product ID'
        DataBinding.FieldName = 'ProductID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 0
        Position.ColIndex = 1
        Position.RowIndex = 0
      end
      object btvSKUsVendorID: TcxGridDBBandedColumn
        Caption = 'Vendor ID'
        DataBinding.FieldName = 'VendorID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 0
        Position.ColIndex = 2
        Position.RowIndex = 0
      end
      object btvSKUsProductFinishID: TcxGridDBBandedColumn
        Caption = 'Product Finish ID'
        DataBinding.FieldName = 'ProductFinishID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 0
        Position.ColIndex = 3
        Position.RowIndex = 0
      end
      object btvSKUsProductChoiceID: TcxGridDBBandedColumn
        Caption = 'Product Choice ID'
        DataBinding.FieldName = 'ProductChoiceID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 0
        Position.ColIndex = 4
        Position.RowIndex = 0
      end
      object btvSKUsVendor: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Vendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 220
        Position.BandIndex = 0
        Position.ColIndex = 5
        Position.RowIndex = 0
      end
      object btvSKUsProductName: TcxGridDBBandedColumn
        Caption = 'Product Name'
        DataBinding.FieldName = 'ProductName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 220
        Position.BandIndex = 0
        Position.ColIndex = 6
        Position.RowIndex = 0
      end
      object btvSKUsPartNumber: TcxGridDBBandedColumn
        Caption = 'Part #'
        DataBinding.FieldName = 'PartNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 164
        Position.BandIndex = 0
        Position.ColIndex = 7
        Position.RowIndex = 0
      end
      object btvSKUsHardwareType: TcxGridDBBandedColumn
        Caption = 'Type'
        DataBinding.FieldName = 'HardwareType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
        Position.BandIndex = 0
        Position.ColIndex = 8
        Position.RowIndex = 0
      end
      object btvSKUsFinish: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Finish'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
        Position.BandIndex = 0
        Position.ColIndex = 9
        Position.RowIndex = 0
      end
      object btvSKUsCenterToCenter: TcxGridDBBandedColumn
        Caption = 'Center To Center'
        DataBinding.FieldName = 'CenterToCenter'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
        Position.BandIndex = 0
        Position.ColIndex = 10
        Position.RowIndex = 0
      end
      object btvSKUsOverAll: TcxGridDBBandedColumn
        Caption = 'Overall'
        DataBinding.FieldName = 'OverAll'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
        Position.BandIndex = 0
        Position.ColIndex = 11
        Position.RowIndex = 0
      end
      object btvSKUsDiscontinuedDate: TcxGridDBBandedColumn
        Caption = 'Discontinued Date'
        DataBinding.FieldName = 'DiscontinuedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 0
        Position.ColIndex = 12
        Position.RowIndex = 0
      end
      object btvSKUsDiscontinuedBy: TcxGridDBBandedColumn
        Caption = 'Discontinued By'
        DataBinding.FieldName = 'DiscontinuedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 0
        Position.ColIndex = 13
        Position.RowIndex = 0
      end
      object btvSKUsDiscontinuedReasonID: TcxGridDBBandedColumn
        Caption = 'Discontinued Reason ID'
        DataBinding.FieldName = 'DiscontinuedReasonID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
        Position.BandIndex = 0
        Position.ColIndex = 14
        Position.RowIndex = 0
      end
      object btvSKUsLoggedBy: TcxGridDBBandedColumn
        Caption = 'Logged By'
        DataBinding.FieldName = 'LoggedBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 0
        Position.ColIndex = 15
        Position.RowIndex = 0
      end
      object btvSKUsLoggedDate: TcxGridDBBandedColumn
        Caption = 'Logged Date'
        DataBinding.FieldName = 'LoggedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
        Position.BandIndex = 0
        Position.ColIndex = 16
        Position.RowIndex = 0
      end
      object btvSKUsCost: TcxGridDBBandedColumn
        DataBinding.FieldName = 'Cost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
        Position.BandIndex = 0
        Position.ColIndex = 17
        Position.RowIndex = 0
      end
    end
    object lvProducts: TcxGridLevel
      Caption = 'Products'
      GridView = tvProducts
    end
    object lvSKUs: TcxGridLevel
      Caption = 'SKUs'
      GridView = btvSKUs
    end
    object lvSKUCosts: TcxGridLevel
      Caption = 'SKU Cost'
      GridView = tvSKUCosts
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 1324
    Height = 41
    Align = alTop
    TabOrder = 2
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 383
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmHardwareProducts.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdHardware
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdHardware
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
        GridLink = grdHardware
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdHardware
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
        Caption = 'btnNewProduct'
        ImageIndex = 2
        OnClick = btnNewProductClick
      end
    end
    object pnlNewCost: TPanel
      Left = 498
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
        Caption = 'Copy to Cost'
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        OnClick = btnCopyCostsClick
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
        OptionsImage.Images = dmHardwareProducts.ButtonImageList
        TabOrder = 3
      end
      object btnCancel: TcxButton
        Left = 774
        Top = 1
        Width = 50
        Height = 37
        Align = alRight
        Action = acCancel
        OptionsImage.Images = dmHardwareProducts.ButtonImageList
        TabOrder = 4
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 652
    Top = 196
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 683
    Top = 196
  end
  inherited tmrCheckUpdate: TTimer
    Left = 622
    Top = 196
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 713
    Top = 196
  end
  object dsProducts: TDataSource
    DataSet = qryProducts
    Left = 136
    Top = 160
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 592
    Top = 196
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 744
    Top = 196
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdHardware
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
      ReportDocument.CreationDate = 45590.559822488420000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel File|*.xls|All Files|*.*'
    Left = 320
    Top = 168
  end
  object qryProducts: TFDQuery
    Connection = dmHardwareProducts.conHardware
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT P.*'
      #9',V.CompanyName AS Vendor'
      #9',CS.PullCount AS Pulls'
      #9',CS.KnobCount AS Knobs'
      #9',CS.TabPullCount AS TabPulls'
      #9',CS.AppliancePullCount AS AppliancePulls'
      
        #9',(SELECT COUNT(*) FROM ProductFinishes WHERE ProductID = P.ID) ' +
        'AS NoOfFinishes'
      
        #9',(SELECT MIN(CenterToCenter) FROM ProductChoices WHERE ProductI' +
        'D = P.ID AND HardwareTypeID <> 1) AS MinCenterToCenter'
      
        #9',(SELECT MAX(CenterToCenter) FROM ProductChoices WHERE ProductI' +
        'D = P.ID) AS MaxCenterToCenter'
      #9',(SELECT COUNT(*) FROM SKUs WHERE ProductID = P.ID) AS NoOfSKUs'
      
        #9',(SELECT COUNT(*) FROM ProductChoices WHERE ProductID = P.ID) A' +
        'S NoOfSizes'
      'FROM Products P'
      #9'LEFT OUTER JOIN mpcs.dbo.Vendor V ON V.VendorID = P.VendorID'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT S.ProductID'
      
        #9#9#9',SUM(CASE WHEN HT.Description = '#39'Knob'#39' THEN 1 ELSE 0 END) AS ' +
        'KnobCount'
      
        #9#9#9',SUM(CASE WHEN HT.Description = '#39'Pull'#39' THEN 1 ELSE 0 END) AS ' +
        'PullCount'
      
        #9#9#9',SUM(CASE WHEN HT.Description = '#39'Appliance Pull'#39' THEN 1 ELSE ' +
        '0 END) AS AppliancePullCount'
      
        #9#9#9',SUM(CASE WHEN HT.Description = '#39'Tab Pull'#39' THEN 1 ELSE 0 END)' +
        ' AS TabPullCount'
      #9#9'FROM SKUs S '
      
        #9#9#9'LEFT OUTER JOIN ProductChoices PC ON PC.ProductID = S.Product' +
        'ID AND PC.ID = S.ProductChoiceID'
      #9#9#9'LEFT OUTER JOIN HardwareTypes HT ON HT.ID = PC.HardwareTypeID'
      #9#9'GROUP BY S.ProductID) CS ON CS.ProductID = P.ID')
    Left = 64
    Top = 160
  end
  object MainMenu1: TMainMenu
    Left = 320
    Top = 216
    object Modules1: TMenuItem
      Caption = 'Modules'
      object HardwareTypes1: TMenuItem
        Caption = 'Hardware Types'
        OnClick = HardwareTypes1Click
      end
      object Finishies1: TMenuItem
        Caption = 'Finishies'
        OnClick = Finishies1Click
      end
    end
  end
  object qrySKUs: TFDQuery
    Connection = dmHardwareProducts.conHardware
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT S.*'
      #9',HF.Description AS Finish'
      #9',PC.CenterToCenter'
      #9',PC.OverAll'
      #9',HT.Description AS HardwareType'
      #9',P.ProductName'
      #9',V.CompanyName AS Vendor'
      #9',C.Cost'
      ' '#9',C.EffectiveDate'
      #9',C.LoggedBy AS CostLoggedBy'
      #9',C.LoggedDate AS CostLoggedDate'
      #9',C.Comments'
      #9',(SELECT COUNT(LSV.ID) '
      #9' FROM CompanyOptions.dbo.LotSelectionVersions LSV'
      
        #9#9'INNER JOIN CompanyOptions.dbo.LotHardwareChoices1 LHC1 ON LHC1' +
        '.JobID = LSV.JobID AND LHC1.VersionID = LSV.ID'
      
        #9#9'INNER JOIN CompanyOptions.dbo.LotHardwareChoices2 LHC2 ON LHC2' +
        '.JobID = LSV.JobID AND LHC2.VersionID = LSV.ID'
      
        #9#9'INNER JOIN mpcs.dbo.ChoiceHardwareStyleSizeCenter SSC ON SSC.S' +
        'tyleID = LHC1.StyleID AND SSC.SizeID = LHC1.SizeID AND SSC.Cente' +
        'rID = LHC1.CenterID'
      
        #9#9'INNER JOIN mpcs.dbo.ChoiceHardwareSKUs SKU ON SKU.HardwareChoi' +
        'ceID = SSC.ID AND SKU.HardwareFinishID = LHC2.FinishID'
      
        #9' WHERE LSV.FinalVersionDate IS NOT NULL AND SKU.SKU = S.PartNum' +
        'ber) AS SelectedCount'
      'FROM SKUs S'
      #9'LEFT OUTER JOIN Products P ON P.ID = S.ProductID'
      #9'LEFT OUTER JOIN mpcs.dbo.Vendor V ON V.VendorID = S.VendorID'
      
        #9'LEFT OUTER JOIN ProductFinishes PF ON PF.ProductID = S.ProductI' +
        'D AND PF.HardwareFinishID = S.ProductFinishID'
      
        #9'LEFT OUTER JOIN HardwareFinishes HF ON HF.ID = PF.HardwareFinis' +
        'hID'
      #9'LEFT OUTER JOIN ProductChoices PC ON PC.ID = S.ProductChoiceID'
      ' '#9'LEFT OUTER JOIN HardwareTypes HT ON HT.ID = PC.HardwareTypeID'
      #9'LEFT OUTER JOIN '
      '      (SELECT *'
      '       FROM dbo.SKUCosts CL1'
      '       WHERE (ID = '
      #9#9'(SELECT MAX(ID)'
      '         FROM dbo.SKUCosts CL2 '
      '         WHERE (CL1.SKUID = SKUID)'
      '        ))) C ON C.SKUID = S.ID')
    Left = 64
    Top = 216
  end
  object dsSKUs: TDataSource
    DataSet = qrySKUs
    Left = 136
    Top = 216
  end
  object datSKUCosts: TFDQuery
    CachedUpdates = True
    Connection = dmHardwareProducts.conHardware
    SQL.Strings = (
      'SELECT S.ID'
      #9',S.ProductID'
      #9',P.ProductName'
      #9',P.ProductDescription'
      #9',S.VendorID'
      #9',V.CompanyName AS Vendor'
      #9',C.Cost'
      #9',C.EffectiveDate'
      #9',C.LoggedBy'
      #9',C.LoggedDate'
      #9',C.Comments'
      #9',S.PartNumber'
      'FROM SKUs S'
      #9'LEFT OUTER JOIN mpcs.dbo.Vendor V ON V.VendorID = S.VendorID'
      #9'LEFT OUTER JOIN Products P ON P.ID = S.ProductID'
      #9'LEFT OUTER JOIN '
      '      (SELECT *'
      '       FROM dbo.SKUCosts CL1'
      '       WHERE (ID = '
      #9#9'(SELECT MAX(ID)'
      '         FROM dbo.SKUCosts CL2 '
      '         WHERE (CL1.SKUID = SKUID)'
      '        ))) C ON C.SKUID = S.ID'
      '')
    Left = 256
    Top = 152
    object datSKUCostsNewCost: TCurrencyField
      FieldKind = fkInternalCalc
      FieldName = 'NewCost'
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
    object datSKUCostsID: TFDAutoIncField
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object datSKUCostsProductID: TIntegerField
      FieldName = 'ProductID'
      Origin = 'ProductID'
    end
    object datSKUCostsProductName: TStringField
      FieldName = 'ProductName'
      Origin = 'ProductName'
      Size = 300
    end
    object datSKUCostsProductDescription: TStringField
      FieldName = 'ProductDescription'
      Origin = 'ProductDescription'
      Size = 2000
    end
    object datSKUCostsVendorID: TIntegerField
      FieldName = 'VendorID'
      Origin = 'VendorID'
    end
    object datSKUCostsVendor: TStringField
      FieldName = 'Vendor'
      Origin = 'Vendor'
      Size = 100
    end
    object datSKUCostsCost: TCurrencyField
      FieldName = 'Cost'
      Origin = 'Cost'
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
    object datSKUCostsPartNumber: TStringField
      FieldName = 'PartNumber'
      Origin = 'PartNumber'
      Size = 150
    end
  end
  object dsSKUCosts: TDataSource
    DataSet = datSKUCosts
    Left = 256
    Top = 208
  end
  object cmdCosts: TFDCommand
    Connection = dmHardwareProducts.conHardware
    CommandText.Strings = (
      'DECLARE @SKUID INT = :SKUID'
      'DECLARE @COST MONEY = :Cost'
      'DECLARE @EFFECTIVEDATE DATETIME = :EffectiveDate'
      'DECLARE @COMMENTS VARCHAR(500) = :Comments'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      ''
      'INSERT INTO SKUCosts '
      #9'(SKUID, Cost, EffectiveDate, Comments, LoggedBy, LoggedDate)'
      'VALUES'
      #9'(@SKUID,@Cost,@EFFECTIVEDATE, @COMMENTS, @USERID, GETDATE())')
    ParamData = <
      item
        Name = 'SKUID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'COST'
        DataType = ftFloat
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
    Top = 224
  end
  object pmPeriod: TPopupMenu
    Left = 176
    Top = 314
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
  object ActionList1: TActionList
    Images = dmHardwareProducts.ButtonImageList
    OnUpdate = ActionList1Update
    Left = 472
    Top = 168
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
  object imgLstSortGlyphs: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 20644048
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
end
