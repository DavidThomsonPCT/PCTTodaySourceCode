inherited frmOptionsPricing: TfrmOptionsPricing
  Left = 1924
  Top = 33
  Caption = 'PCT Options Pricing Catalog'
  ClientHeight = 806
  ClientWidth = 1821
  Menu = MainMenu1
  Position = poMainFormCenter
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 787
    Width = 1821
  end
  object grdPricing: TcxGrid [1]
    Left = 0
    Top = 65
    Width = 1821
    Height = 722
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 658
    ExplicitHeight = 254
    object tvOptionsPricing: TcxGridDBTableView
      OnDblClick = tvOptionsPricingDblClick
      FilterBox.Visible = fvAlways
      OnEditing = tvOptionsPricingEditing
      DataController.DataSource = dmOptionsPricing.dsGrid
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'OPID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          FieldName = 'OPID'
          Column = tvOptionsPricingOPID
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Kind = skCount
          FieldName = 'OPID'
          Column = tvOptionsPricingOPID
        end>
      DateTimeHandling.IgnoreTimeForFiltering = True
      DateTimeHandling.UseLongDateFormat = False
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.FocusCellOnTab = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsCustomize.ColumnsQuickCustomizationReordering = qcrEnabled
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsSelection.HideFocusRectOnExit = False
      OptionsSelection.UnselectFocusedRecordOnExit = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmOptionsPricing.styOddRow
      OnCustomDrawColumnHeader = tvOptionsPricingCustomDrawColumnHeader
      object tvOptionsPricingOPID: TcxGridDBColumn
        Caption = 'ID #'
        DataBinding.FieldName = 'OPID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 35
      end
      object tvOptionsPricingType: TcxGridDBColumn
        DataBinding.FieldName = 'Type'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOptionsPricingCategory: TcxGridDBColumn
        DataBinding.FieldName = 'Category'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvOptionsPricingTerminology: TcxGridDBColumn
        DataBinding.FieldName = 'Terminology'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvOptionsPricingDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 300
      end
      object tvOptionsPricingListPrice: TcxGridDBColumn
        Caption = 'PCT Retail Price (1)'
        DataBinding.FieldName = 'ListPrice'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvOptionsPricingUnitOfMeasure: TcxGridDBColumn
        Caption = 'Unit of Measure (1)'
        DataBinding.FieldName = 'UnitOfMeasure'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvOptionsPricingListPrice2: TcxGridDBColumn
        Caption = 'PCT Retail Price (2)'
        DataBinding.FieldName = 'ListPrice2'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvOptionsPricingUnitOfMeasure2: TcxGridDBColumn
        Caption = 'Unit of Measure (2)'
        DataBinding.FieldName = 'UnitOfMeasure2'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvOptionsPricingStockItem: TcxGridDBColumn
        Caption = 'Stock Item'
        DataBinding.FieldName = 'StockItem'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvOptionsPricingVendor: TcxGridDBColumn
        Caption = 'Manufacturer'
        DataBinding.FieldName = 'Vendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvOptionsPricingDistributor: TcxGridDBColumn
        DataBinding.FieldName = 'Distributor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvOptionsPricingDist_LeadTime: TcxGridDBColumn
        Caption = 'Dist. Lead Time'
        DataBinding.FieldName = 'Dist_LeadTime'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvOptionsPricingDist_Stock: TcxGridDBColumn
        Caption = 'Dist. Stock Item'
        DataBinding.FieldName = 'Dist_Stock'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvOptionsPricingDist_Cost: TcxGridDBColumn
        Caption = 'Item Cost'
        DataBinding.FieldName = 'Dist_Cost'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvOptionsPricingDist_CostDate: TcxGridDBColumn
        Caption = 'Item Cost Updated'
        DataBinding.FieldName = 'Dist_CostDate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvOptionsPricingVendorDescription: TcxGridDBColumn
        Caption = 'Item Description'
        DataBinding.FieldName = 'VendorDescription'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvOptionsPricingVendorPartNum: TcxGridDBColumn
        Caption = 'Mfg Part #'
        DataBinding.FieldName = 'VendorPartNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvOptionsPricingPCTMaterialCost: TcxGridDBColumn
        Caption = 'PCT Material Cost'
        DataBinding.FieldName = 'PCTMaterialCost'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOptionsPricingPCTLaborCost: TcxGridDBColumn
        Caption = 'PCT Labor Cost'
        DataBinding.FieldName = 'PCTLaborCost'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOptionsPricingComments: TcxGridDBColumn
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 115
      end
      object tvOptionsPricingDiscontinued: TcxGridDBColumn
        DataBinding.FieldName = 'Discontinued'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOptionsPricingPriceUpdated: TcxGridDBColumn
        Caption = 'PCT Price Updated'
        DataBinding.FieldName = 'PriceUpdated'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvOptionsPricingLoggedInBy: TcxGridDBColumn
        Caption = 'Logged In By'
        DataBinding.FieldName = 'LoggedInBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOptionsPricingLoggedInDate: TcxGridDBColumn
        Caption = 'Logged In Date'
        DataBinding.FieldName = 'LoggedInDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOptionsPricingWidth: TcxGridDBColumn
        DataBinding.FieldName = 'Width'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOptionsPricingHeight: TcxGridDBColumn
        DataBinding.FieldName = 'Height'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOptionsPricingDepth: TcxGridDBColumn
        DataBinding.FieldName = 'Depth'
        Visible = False
        GroupSummaryAlignment = taRightJustify
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
    end
    object tvMTOMaterials: TcxGridDBTableView
      OnDblClick = tvMTOMaterialsDblClick
      Navigator.Buttons.First.Visible = True
      Navigator.Buttons.PriorPage.Visible = True
      Navigator.Buttons.Prior.Visible = True
      Navigator.Buttons.Next.Visible = True
      Navigator.Buttons.NextPage.Visible = True
      Navigator.Buttons.Last.Visible = True
      Navigator.Buttons.Insert.Visible = True
      Navigator.Buttons.Append.Visible = False
      Navigator.Buttons.Delete.Visible = True
      Navigator.Buttons.Edit.Visible = True
      Navigator.Buttons.Post.Visible = True
      Navigator.Buttons.Cancel.Visible = True
      Navigator.Buttons.Refresh.Visible = True
      Navigator.Buttons.SaveBookmark.Visible = True
      Navigator.Buttons.GotoBookmark.Visible = True
      Navigator.Buttons.Filter.Visible = True
      DataController.DataSource = dmOptionsPricing.dsMaterial
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'MaterialID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmOptionsPricing.styOddRow
      Styles.Header = dmOptionsPricing.styBold
      OnCustomDrawColumnHeader = tvMTOMaterialsCustomDrawColumnHeader
      object tvMTOMaterialsMatID: TcxGridDBColumn
        Caption = 'Material ID'
        DataBinding.FieldName = 'MaterialID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvMTOMaterialsProduct: TcxGridDBColumn
        DataBinding.FieldName = 'Product'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 63
      end
      object tvMTOMaterialsManufacturer: TcxGridDBColumn
        Caption = 'Manufacturer'
        DataBinding.FieldName = 'ManufacturerID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ManufacturerID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dmOptionsPricing.dsManufacturer
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvMTOMaterialsPartNum: TcxGridDBColumn
        Caption = 'Part #'
        DataBinding.FieldName = 'SKU'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvMTOMaterialsName: TcxGridDBColumn
        Caption = 'Name'
        DataBinding.FieldName = 'ProductTypeID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'ProductTypeID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dmOptionsPricing.dsProductType
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvMTOMaterialsUoM: TcxGridDBColumn
        DataBinding.FieldName = 'UoM'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvMTOMaterialsDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvMTOMaterialsPrimaryVendor: TcxGridDBColumn
        Caption = 'Primary Vendor'
        DataBinding.FieldName = 'PrimaryVendorID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'VendorID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dmOptionsPricing.dsPrimaryVendor
        HeaderAlignmentHorz = taCenter
        Width = 171
      end
      object tvMTOMaterialsSecondaryVendor: TcxGridDBColumn
        Caption = 'Secondary Vendor'
        DataBinding.FieldName = 'SecondaryVendorID'
        PropertiesClassName = 'TcxLookupComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.KeyFieldNames = 'VendorID'
        Properties.ListColumns = <
          item
            FieldName = 'Name'
          end>
        Properties.ListSource = dmOptionsPricing.dsSecondaryVendor
        HeaderAlignmentHorz = taCenter
        Width = 176
      end
      object tvMTOMaterialsSpecialOrder: TcxGridDBColumn
        Caption = 'Special Order'
        DataBinding.FieldName = 'SpecialOrder'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvMTOMaterialsStockItem: TcxGridDBColumn
        Caption = 'Stock Item'
        DataBinding.FieldName = 'StockItem'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.Alignment = taCenter
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvMTOMaterialsLink: TcxGridDBColumn
        DataBinding.FieldName = 'Link'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvMTOMaterialsSpecialInstructions: TcxGridDBColumn
        Caption = 'Special Instructions'
        DataBinding.FieldName = 'SpecialInstructions'
        PropertiesClassName = 'TcxMemoProperties'
        HeaderAlignmentHorz = taCenter
        Width = 357
      end
      object tvMTOMaterialsDiscontinued: TcxGridDBColumn
        Caption = 'Dis-Cont'#39'd'
        DataBinding.FieldName = 'Discontinued'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.NullStyle = nssUnchecked
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
    end
    object tvFinishMaterials: TcxGridDBTableView
      OnDblClick = tvFinishMaterialsDblClick
      Navigator.Buttons.First.Visible = True
      Navigator.Buttons.PriorPage.Visible = True
      Navigator.Buttons.Prior.Visible = True
      Navigator.Buttons.Next.Visible = True
      Navigator.Buttons.NextPage.Visible = True
      Navigator.Buttons.Last.Visible = True
      Navigator.Buttons.Insert.Visible = True
      Navigator.Buttons.Append.Visible = False
      Navigator.Buttons.Delete.Visible = True
      Navigator.Buttons.Edit.Visible = True
      Navigator.Buttons.Post.Visible = True
      Navigator.Buttons.Cancel.Visible = True
      Navigator.Buttons.Refresh.Visible = True
      Navigator.Buttons.SaveBookmark.Visible = True
      Navigator.Buttons.GotoBookmark.Visible = True
      Navigator.Buttons.Filter.Visible = True
      OnEditing = tvOptionsPricingEditing
      DataController.DataSource = dsFinishMaterials
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvFinishMaterialsVendor
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvFinishMaterialsVendor
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmOptionsPricing.styOddRow
      Styles.Header = dmOptionsPricing.styBold
      OnCustomDrawColumnHeader = tvMTOMaterialsCustomDrawColumnHeader
      object tvFinishMaterialsID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvFinishMaterialsVendor: TcxGridDBColumn
        DataBinding.FieldName = 'Vendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupIndex = 0
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvFinishMaterialsDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 225
      end
      object tvFinishMaterialsProductNumber: TcxGridDBColumn
        Caption = 'Product Number'
        DataBinding.FieldName = 'ProductNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 225
      end
      object tvFinishMaterialsUnitPrice: TcxGridDBColumn
        Caption = 'Unit Price'
        DataBinding.FieldName = 'UnitPrice'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 105
      end
      object tvFinishMaterialsSWPrice: TcxGridDBColumn
        Caption = 'Price of SW'
        DataBinding.FieldName = 'SWPrice'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 105
      end
      object tvFinishMaterialsFCPrice: TcxGridDBColumn
        Caption = 'Price of FC'
        DataBinding.FieldName = 'FCPrice'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 105
      end
      object tvFinishMaterialsUOM: TcxGridDBColumn
        DataBinding.FieldName = 'UOM'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinishMaterialsAdditionalInfo: TcxGridDBColumn
        Caption = 'Additional Info'
        DataBinding.FieldName = 'AdditionalInfo'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvFinishMaterialsMinQty: TcxGridDBColumn
        Caption = 'Min Qty'
        DataBinding.FieldName = 'MinQty'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinishMaterialsReorderQty: TcxGridDBColumn
        Caption = 'Reorder Qty'
        DataBinding.FieldName = 'ReorderQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFinishMaterialsSMIS: TcxGridDBColumn
        DataBinding.FieldName = 'SMIS'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvFinishMaterialsNotes: TcxGridDBColumn
        DataBinding.FieldName = 'Notes'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taLeftJustify
        HeaderAlignmentHorz = taCenter
        Width = 360
      end
    end
    object lvMTOMaterials: TcxGridLevel
      GridView = tvOptionsPricing
    end
  end
  object cxTabControl1: TcxTabControl [2]
    Left = 0
    Top = 41
    Width = 1821
    Height = 24
    Align = alTop
    TabOrder = 2
    Properties.CustomButtons.Buttons = <>
    Properties.MultiSelect = True
    Properties.TabIndex = 0
    Properties.Tabs.Strings = (
      'Options Pricing'
      'Special Materials'
      'Finish Materials')
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.SkinName = ''
    OnChange = cxTabControl1Change
    ExplicitWidth = 658
    ClientRectBottom = 24
    ClientRectRight = 1821
    ClientRectTop = 24
  end
  object pnlToolBar: TPanel [3]
    Left = 0
    Top = 0
    Width = 1821
    Height = 41
    Align = alTop
    TabOrder = 3
    ExplicitWidth = 658
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 507
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 41
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmOptionsPricing.imgList
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnRefreshGrid: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPricing
      end
      object PCTResetGrid1: TPCTResetGrid
        Left = 49
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'PCTResetGrid1'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPricing
      end
      object ToolButton2: TToolButton
        Left = 90
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object PCTPrint1: TPCTPrint
        Left = 98
        Top = 0
        Hint = 'Print'
        Caption = 'PCTPrint1'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 139
        Top = 0
        Hint = 'Print Preview'
        Caption = 'PCTPrintPreview1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPageSetup1: TPCTPageSetup
        Left = 180
        Top = 0
        Hint = 'Page Setup'
        Caption = 'PCTPageSetup1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton3: TToolButton
        Left = 221
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 229
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPricing
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 270
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPricing
      end
      object ToolButton4: TToolButton
        Left = 311
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 0
        Style = tbsSeparator
      end
      object btnAddNew: TToolButton
        Left = 319
        Top = 0
        Caption = 'btnAddNew'
        ImageIndex = 15
        OnClick = btnAddNewClick
      end
      object ToolButton5: TToolButton
        Left = 360
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 16
        Style = tbsSeparator
      end
      object btnAddMaterials: TToolButton
        Left = 368
        Top = 0
        Caption = 'btnAddMaterials'
        ImageIndex = 17
        OnClick = btnAddMaterialsClick
      end
      object ToolButton6: TToolButton
        Left = 409
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 18
        Style = tbsSeparator
      end
      object btnAddFinishMats: TToolButton
        Left = 417
        Top = 0
        Hint = 'Add Finishing Materials'
        Caption = 'Add Finishing Materials'
        ImageIndex = 18
        ParentShowHint = False
        ShowHint = True
        OnClick = btnAddFinishMatsClick
      end
      object ToolButton7: TToolButton
        Left = 458
        Top = 0
        Width = 8
        Caption = 'ToolButton7'
        ImageIndex = 19
        Style = tbsSeparator
      end
      object ToolButton8: TToolButton
        Left = 466
        Top = 0
        Caption = 'ToolButton8'
        ImageIndex = 19
        OnClick = ToolButton8Click
      end
    end
    object btnCalDoorPricing: TButton
      Left = 632
      Top = 8
      Width = 129
      Height = 25
      Caption = 'Caldoor Pricing'
      TabOrder = 1
      OnClick = btnCalDoorPricingClick
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 930
    Top = 6
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 962
    Top = 6
  end
  inherited tmrCheckUpdate: TTimer
    Left = 898
    Top = 6
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 84
    Top = 168
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    PrintTitle = 'Design Engineer Schedule'
    Version = 0
    Left = 760
    Top = 4
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdPricing
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Options Pricing')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.Caption = 'Work In Process Report'
      ReportDocument.CreationDate = 45737.566566215280000000
      ReportDocument.Creator = 'PCT'
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdPricing
    PopupMenus = <>
    Left = 830
    Top = 6
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 88
    Top = 224
  end
  object qryFinishMaterials: TADODataSet
    Connection = dmOptionsPricing.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT *'#13#10'FROM FinishingMaterials'
    Parameters = <>
    Left = 552
    Top = 256
  end
  object dsFinishMaterials: TDataSource
    DataSet = qryFinishMaterials
    Left = 552
    Top = 312
  end
  object SaveDialog1: TSaveDialog
    Left = 312
    Top = 376
  end
  object MainMenu1: TMainMenu
    Left = 328
    Top = 240
    object Caldoor1: TMenuItem
      Caption = 'Caldoor'
      object PricingModule1: TMenuItem
        Caption = 'Pricing Module'
        OnClick = PricingModule1Click
      end
    end
  end
end
