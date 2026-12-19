object frmWDProductDEF: TfrmWDProductDEF
  Left = 0
  Top = 0
  Caption = 'Wood Product'
  ClientHeight = 785
  ClientWidth = 1163
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  TextHeight = 15
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1163
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 133
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmWDProducts.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object Separator1: TToolButton
        Tag = 1
        Left = 0
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object btnSave: TToolButton
        Tag = 1
        Left = 8
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Tag = 1
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Tag = 1
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object btnNew: TToolButton
        Tag = 1
        Left = 94
        Top = 0
        Action = acNew
      end
    end
    object btnCreateSKUs: TButton
      Tag = 1
      Left = 960
      Top = 8
      Width = 97
      Height = 25
      Action = acCreateSKUs
      TabOrder = 2
    end
    object btnProductChoices: TButton
      Tag = 1
      Left = 785
      Top = 8
      Width = 144
      Height = 25
      Caption = 'Create Product Choices'
      TabOrder = 1
      OnClick = btnProductChoicesClick
    end
    object btnVendor: TButton
      Left = 184
      Top = 8
      Width = 75
      Height = 25
      Action = acVendor
      TabOrder = 3
    end
    object btnDiscontinueProduct: TButton
      Tag = 1
      Left = 408
      Top = 8
      Width = 121
      Height = 25
      Caption = 'Discontinue Product'
      TabOrder = 4
      OnClick = btnDiscontinueProductClick
    end
  end
  object pnlDiscontinued: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1163
    Height = 66
    Align = alTop
    Buttons = []
    Caption = 'Product Discontinued'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clRed
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object lbDis1: TLabel
      Left = 66
      Top = 29
      Width = 24
      Height = 15
      Alignment = taRightJustify
      Caption = 'Date'
    end
    object lbDis2: TLabel
      Left = 246
      Top = 29
      Width = 13
      Height = 15
      Alignment = taRightJustify
      Caption = 'By'
    end
    object lbDis3: TLabel
      Left = 443
      Top = 29
      Width = 38
      Height = 15
      Alignment = taRightJustify
      Caption = 'Reason'
    end
    object edtDiscontinued: TcxDBDateEdit
      Left = 96
      Top = 26
      DataBinding.DataField = 'Discontinued'
      DataBinding.DataSource = dsProduct
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 100
    end
    object edtDiscontinuedBy: TcxDBTextEdit
      Left = 265
      Top = 26
      DataBinding.DataField = 'DiscontinuedBy'
      DataBinding.DataSource = dsProduct
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 106
    end
    object cxDBLookupComboBox1: TcxDBLookupComboBox
      Left = 487
      Top = 26
      Enabled = False
      Properties.ListColumns = <>
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 418
    end
  end
  object pnlTop: TPanel
    Left = 0
    Top = 107
    Width = 1163
    Height = 326
    Align = alTop
    TabOrder = 1
    object pnlProductInfo: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 535
      Height = 324
      Align = alClient
      Buttons = []
      Caption = 'Product Info'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object Label1: TLabel
        Left = 53
        Top = 27
        Width = 37
        Height = 15
        Alignment = taRightJustify
        Caption = 'Vendor'
      end
      object Label2: TLabel
        Left = 13
        Top = 56
        Width = 77
        Height = 15
        Alignment = taRightJustify
        Caption = 'Product Name'
        FocusControl = edtProductName
      end
      object Label3: TLabel
        Left = 51
        Top = 114
        Width = 39
        Height = 15
        Alignment = taRightJustify
        Caption = 'Species'
      end
      object Label6: TLabel
        Left = 30
        Top = 143
        Width = 60
        Height = 15
        Alignment = taRightJustify
        Caption = 'Description'
      end
      object Label7: TLabel
        Left = 42
        Top = 265
        Width = 48
        Height = 15
        Alignment = taRightJustify
        Caption = 'Brochure'
      end
      object Label8: TLabel
        Left = 47
        Top = 294
        Width = 43
        Height = 15
        Alignment = taRightJustify
        Caption = 'WebSite'
      end
      object Label10: TLabel
        Left = 310
        Top = 27
        Width = 68
        Height = 15
        Alignment = taRightJustify
        Caption = 'MFG Process'
      end
      object Label11: TLabel
        Left = 316
        Top = 59
        Width = 62
        Height = 15
        Alignment = taRightJustify
        Caption = 'Price Group'
      end
      object Label4: TLabel
        Left = 35
        Top = 85
        Width = 54
        Height = 15
        Alignment = taRightJustify
        Caption = 'Collection'
      end
      object edtProductName: TcxDBTextEdit
        Tag = 1
        Left = 96
        Top = 53
        DataBinding.DataField = 'ProductName'
        DataBinding.DataSource = dsProduct
        Properties.Alignment.Horz = taCenter
        TabOrder = 1
        Width = 200
      end
      object cbVendorID: TcxDBLookupComboBox
        Tag = 1
        Left = 96
        Top = 24
        DataBinding.DataField = 'VendorID'
        DataBinding.DataSource = dsProduct
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'VendorID'
        Properties.ListColumns = <
          item
            FieldName = 'CompanyName'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsVendors
        Properties.OnChange = cbVendorIDPropertiesChange
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 200
      end
      object cbSpeciesID: TcxDBLookupComboBox
        Tag = 1
        Left = 96
        Top = 111
        DataBinding.DataField = 'SpeciesID'
        DataBinding.DataSource = dsProduct
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.GridMode = True
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsSpecies
        Properties.OnChange = cbSpeciesIDPropertiesChange
        TabOrder = 3
        Width = 200
      end
      object mDescription: TcxDBMemo
        Tag = 1
        Left = 96
        Top = 140
        DataBinding.DataField = 'Description'
        DataBinding.DataSource = dsProduct
        TabOrder = 5
        Height = 116
        Width = 411
      end
      object edtBrochure: TcxDBHyperLinkEdit
        Tag = 1
        Left = 96
        Top = 262
        DataBinding.DataField = 'Brochure'
        DataBinding.DataSource = dsProduct
        Properties.Alignment.Horz = taCenter
        Properties.UsePrefix = upNever
        TabOrder = 6
        Width = 385
      end
      object edtWebSite: TcxDBHyperLinkEdit
        Tag = 1
        Left = 96
        Top = 291
        DataBinding.DataField = 'WebSite'
        DataBinding.DataSource = dsProduct
        Properties.Alignment.Horz = taCenter
        Properties.UsePrefix = upNever
        TabOrder = 7
        Width = 411
      end
      object cbPricingGroupID: TcxDBLookupComboBox
        Tag = 1
        Left = 384
        Top = 56
        DataBinding.DataField = 'PricingGroupID'
        DataBinding.DataSource = dsProduct
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsPricingGroup
        Properties.OnChange = cbWallOnlyIDPropertiesChange
        TabOrder = 4
        Width = 123
      end
      object btnClear: TButton
        Tag = 1
        Left = 482
        Top = 263
        Width = 25
        Height = 22
        Hint = 'Clear Doc'
        ImageAlignment = iaCenter
        ImageIndex = 12
        Images = dmWDProducts.ButtonImageList
        TabOrder = 8
        OnClick = btnClearClick
      end
      object cbCollectionID: TcxDBLookupComboBox
        Tag = 1
        Left = 96
        Top = 82
        DataBinding.DataField = 'CollectionID'
        DataBinding.DataSource = dsProduct
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.GridMode = True
        Properties.KeyFieldNames = 'ID'
        Properties.ListColumns = <
          item
            FieldName = 'Description'
          end>
        Properties.ListOptions.GridLines = glNone
        Properties.ListOptions.ShowHeader = False
        Properties.ListSource = dsCollections
        TabOrder = 2
        Width = 200
      end
      object edtMFGProcess: TcxDBTextEdit
        Left = 384
        Top = 24
        DataBinding.DataField = 'MFGProcess'
        DataBinding.DataSource = dsSpeciesMFGProcess
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 9
        Width = 123
      end
    end
    object pnlFinishes: TJvCaptionPanel
      Left = 536
      Top = 1
      Width = 212
      Height = 324
      Align = alRight
      Buttons = []
      Caption = 'Finish Attribute'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      object grdFinishes: TcxGrid
        Left = 1
        Top = 24
        Width = 204
        Height = 293
        Align = alClient
        TabOrder = 0
        object tvFinishes: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnEditing = tvFinishesEditing
          DataController.DataSource = dsProductFinishes
          DataController.KeyFieldNames = 'FinishID'
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
            end>
          DataController.Summary.SummaryGroups = <>
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsView.CellAutoHeight = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmWDProducts.styOddRow
          object tvFinishesProductID: TcxGridDBColumn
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
          object tvFinishesFinishID: TcxGridDBColumn
            Caption = 'Finish Attribute ID'
            DataBinding.FieldName = 'FinishAttributeID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvFinishesFinishAttribute: TcxGridDBColumn
            Caption = 'Finish Attribute'
            DataBinding.FieldName = 'FinishAttribute'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 165
          end
        end
        object lvFinishes: TcxGridLevel
          GridView = tvFinishes
        end
      end
    end
    object pnlSizes: TJvCaptionPanel
      Left = 748
      Top = 1
      Width = 414
      Height = 324
      Align = alRight
      Buttons = []
      Caption = 'Sizes'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 2
      object grdSizes: TcxGrid
        Left = 1
        Top = 24
        Width = 406
        Height = 293
        Align = alClient
        TabOrder = 0
        object tvSizes: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnEditing = tvFinishesEditing
          DataController.DataSource = dsSizes
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.KeyFieldNames = 'ID'
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
            end>
          DataController.Summary.SummaryGroups = <>
          NewItemRow.InfoText = 'Click here to add a new Sizes'
          OptionsBehavior.CellHints = True
          OptionsBehavior.FocusCellOnTab = True
          OptionsBehavior.FocusFirstCellOnNewRecord = True
          OptionsBehavior.GoToNextCellOnEnter = True
          OptionsBehavior.FocusCellOnCycle = True
          OptionsCustomize.ColumnMoving = False
          OptionsCustomize.ColumnSorting = False
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsView.CellAutoHeight = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmWDProducts.styOddRow
          object tvSizesID: TcxGridDBColumn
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
          object tvSizesProductID: TcxGridDBColumn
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
          object tvSizesSizing: TcxGridDBColumn
            DataBinding.FieldName = 'Sizing'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 85
          end
          object tvSizesMinLength: TcxGridDBColumn
            Caption = 'Min Length'
            DataBinding.FieldName = 'MinLength'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 4
            Properties.DisplayFormat = '0.0000'
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object tvSizesMaxLength: TcxGridDBColumn
            Caption = 'Max Length'
            DataBinding.FieldName = 'MaxLength'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 4
            Properties.DisplayFormat = '0.0000'
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object tvSizesWidth: TcxGridDBColumn
            DataBinding.FieldName = 'Width'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 4
            Properties.DisplayFormat = '0.0000'
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object tvSizesThickness: TcxGridDBColumn
            DataBinding.FieldName = 'Thickness'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
        end
        object lvSizes: TcxGridLevel
          GridView = tvSizes
        end
      end
    end
  end
  object pnlProductSKUs: TJvCaptionPanel
    Left = 0
    Top = 433
    Width = 1163
    Height = 352
    Align = alClient
    Buttons = []
    Caption = 'Product SKU'#39's'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdSKU: TcxGrid
      Left = 1
      Top = 24
      Width = 1155
      Height = 321
      Align = alClient
      TabOrder = 0
      object tvSKU: TcxGridDBTableView
        OnDblClick = tvSKUDblClick
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvFinishesEditing
        DataController.DataSource = dsSKU
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvSKULocationCount
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmWDProducts.styOddRow
        object tvSKUID: TcxGridDBColumn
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
        object tvSKUProductID: TcxGridDBColumn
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
        object tvSKUVendorID: TcxGridDBColumn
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
        object tvSKUSizing: TcxGridDBColumn
          DataBinding.FieldName = 'Sizing'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvSKUMinLength: TcxGridDBColumn
          Caption = 'Min. Length'
          DataBinding.FieldName = 'MinLength'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00'
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvSKUMaxLength: TcxGridDBColumn
          Caption = 'Max. Length'
          DataBinding.FieldName = 'MaxLength'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00'
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvSKUWidth: TcxGridDBColumn
          DataBinding.FieldName = 'Width'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00'
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvSKUThickness: TcxGridDBColumn
          DataBinding.FieldName = 'Thickness'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 85
        end
        object tvSKUWasteFactor: TcxGridDBColumn
          Caption = 'Waste Factor'
          DataBinding.FieldName = 'WasteFactor'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvSKUComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxMemoProperties'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 358
        end
        object tvSKULocationCount: TcxGridDBColumn
          Caption = '# of Locations'
          DataBinding.FieldName = 'LocationCount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvSKUDiscontinued: TcxGridDBColumn
          Caption = 'Discontinued Date'
          DataBinding.FieldName = 'Discontinued'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 96
        end
        object tvSKUSlabCost: TcxGridDBColumn
          DataBinding.FieldName = 'SlabCost'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvSKUSQFTCost: TcxGridDBColumn
          Caption = 'Current SQFT Cost'
          DataBinding.FieldName = 'SQFTCost'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvSKUEffectiveDate: TcxGridDBColumn
          Caption = 'Effective Date'
          DataBinding.FieldName = 'EffectiveDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
      end
      object lvSKU: TcxGridLevel
        GridView = tvSKU
      end
    end
  end
  object datProduct: TFDQuery
    AfterOpen = datProductAfterOpen
    BeforePost = datProductBeforePost
    AfterPost = datProductAfterPost
    OnNewRecord = datProductNewRecord
    Connection = dmWDProducts.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM WDProducts'
      'WHERE ID = :ProductID')
    Left = 128
    Top = 296
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftString
        ParamType = ptInput
        Value = '5'
      end>
  end
  object qryVendors: TFDQuery
    Connection = dmWDProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT VendorID, CompanyName'
      'FROM Vendor'
      'ORDER BY CompanyName')
    Left = 152
    Top = 121
  end
  object dsVendors: TDataSource
    DataSet = qryVendors
    Left = 184
    Top = 121
  end
  object dsProduct: TDataSource
    DataSet = datProduct
    Left = 168
    Top = 296
  end
  object qrySpecies: TFDQuery
    Connection = dmWDProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM WDSpecies'
      'ORDER BY Description'
      #9
      ' ')
    Left = 240
    Top = 265
  end
  object dsSpecies: TDataSource
    DataSet = qrySpecies
    Left = 320
    Top = 265
  end
  object alDB: TActionList
    Images = dmWDProducts.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 304
    Top = 8
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      ImageIndex = 2
      OnExecute = acNewExecute
    end
    object acCreateSKUs: TAction
      Category = 'DBAction'
      Caption = 'Create SKUs'
      Hint = 'Create SKUs'
      OnExecute = acCreateSKUsExecute
    end
    object acVendor: TAction
      Category = 'DBAction'
      Caption = 'Vendor'
      OnExecute = acVendorExecute
    end
  end
  object qrySizes: TFDQuery
    Connection = dmWDProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM WDProductsizes'
      'WHERE ProductID = :ProductID')
    Left = 780
    Top = 162
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 213
      end>
  end
  object dsSizes: TDataSource
    DataSet = qrySizes
    Left = 780
    Top = 194
  end
  object qrySKUs: TFDQuery
    Connection = dmWDProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT '
      #9'S.ID'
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
      
        #9',(SELECT COUNT(*) FROM PLSKULocation L WHERE L.SKUID = S.ID AND' +
        ' L.ProductLineID = 6) AS LocationCount'
      ' '#9',CS.SlabCost'
      #9',CS.SQFTCost'
      #9',CS.EffectiveDate'
      'FROM WDSKUs S'
      #9'LEFT OUTER JOIN WDProducts P ON P.ID = S.ProductID'
      ' '#9'LEFT OUTER JOIN '
      '      (SELECT *'
      '       FROM dbo.WDSKUCosts CL1'
      '       WHERE (ID = '
      #9#9'(SELECT MAX(ID)'
      '         FROM dbo.WDSKUCosts CL2 '
      
        '         WHERE (CL1.SKUID = SKUID  AND ISNULL(CONVERT(VARCHAR(10' +
        '),EffectiveDate, 120),CONVERT(VARCHAR(10),GETDATE(),120)) <= CON' +
        'VERT(VARCHAR(10),GETDATE(),120))'
      '        ))) CS ON S.ID = CS.SKUID'
      'WHERE S.ProductID = :ProductID')
    Left = 344
    Top = 543
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 168
      end>
  end
  object dsSKU: TDataSource
    DataSet = qrySKUs
    Left = 346
    Top = 601
  end
  object qrySKUFinishes: TFDQuery
    Connection = dmWDProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM WDFinishes'
      'ORDER BY Description')
    Left = 216
    Top = 471
  end
  object dsSKUFinishes: TDataSource
    DataSet = qrySKUFinishes
    Left = 216
    Top = 527
  end
  object qryPricingGroup: TFDQuery
    Connection = dmWDProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM WDPricingGroup'
      'ORDER BY Description')
    Left = 416
    Top = 177
  end
  object dsPricingGroup: TDataSource
    DataSet = qryPricingGroup
    Left = 448
    Top = 177
  end
  object qryProductExists: TFDQuery
    Connection = dmWDProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'COUNT(*) AS Found'
      'FROM WDProducts'
      'WHERE VendorID = :VendorID'
      #9'AND ProductName = :ProductName'
      '')
    Left = 816
    Top = 497
    ParamData = <
      item
        Name = 'VENDORID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRODUCTNAME'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryProductFinishes: TFDQuery
    Connection = dmWDProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT PF.ProductID'
      #9',PF.FinishAttributeID'
      #9',F.Description AS FinishAttribute'
      'FROM WDProductFinishAttributes PF'
      #9'INNER JOIN WDFinishAttributes F ON F.ID = PF.FinishAttributeID'
      'WHERE ProductID = :ProductID')
    Left = 609
    Top = 162
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object dsProductFinishes: TDataSource
    DataSet = qryProductFinishes
    Left = 609
    Top = 194
  end
  object qryDiscontinued: TFDQuery
    Connection = dmWDProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM WDDiscontinuedReasons')
    Left = 512
    Top = 537
  end
  object dsDiscontinued: TDataSource
    DataSet = qryDiscontinued
    Left = 512
    Top = 585
  end
  object qrySKUColors: TFDQuery
    Connection = dmWDProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM WDColors'
      'ORDER BY Description')
    Left = 88
    Top = 543
  end
  object dsSKUColors: TDataSource
    DataSet = qrySKUColors
    Left = 88
    Top = 599
  end
  object qryCollections: TFDQuery
    Connection = dmWDProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM WDCollections'
      'ORDER BY Description'
      #9
      ' ')
    Left = 224
    Top = 193
  end
  object dsCollections: TDataSource
    DataSet = qryCollections
    Left = 256
    Top = 193
  end
  object qrySpeciesMFGProcess: TFDQuery
    Connection = dmWDProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM WDSpecies'
      'WHERE ID = :SpeciesID')
    Left = 672
    Top = 537
    ParamData = <
      item
        Name = 'SPECIESID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object dsSpeciesMFGProcess: TDataSource
    DataSet = qrySpeciesMFGProcess
    Left = 672
    Top = 601
  end
end
