object frmSSProductDEF: TfrmSSProductDEF
  Left = 0
  Top = 0
  Caption = 'Solid Surface Product'
  ClientHeight = 786
  ClientWidth = 1093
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
    Width = 1093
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
      Images = dmSSProducts.ButtonImageList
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
    Width = 1093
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
    Width = 1093
    Height = 326
    Align = alTop
    TabOrder = 1
    object pnlProductInfo: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 528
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
        Left = 20
        Top = 85
        Width = 70
        Height = 15
        Alignment = taRightJustify
        Caption = 'Material Type'
      end
      object Label4: TLabel
        Left = 313
        Top = 27
        Width = 65
        Height = 15
        Alignment = taRightJustify
        Caption = 'Pattern Type'
      end
      object Label5: TLabel
        Left = 314
        Top = 56
        Width = 64
        Height = 15
        Alignment = taRightJustify
        Caption = 'Book Match'
      end
      object Label6: TLabel
        Left = 30
        Top = 175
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
      object Label9: TLabel
        Left = 316
        Top = 117
        Width = 62
        Height = 15
        Alignment = taRightJustify
        Caption = 'Dimensions'
      end
      object Label10: TLabel
        Left = 310
        Top = 146
        Width = 68
        Height = 15
        Alignment = taRightJustify
        Caption = 'MFG Process'
      end
      object Label11: TLabel
        Left = 316
        Top = 85
        Width = 62
        Height = 15
        Alignment = taRightJustify
        Caption = 'Price Group'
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
      object cbMaterialTypeID: TcxDBLookupComboBox
        Tag = 1
        Left = 96
        Top = 82
        DataBinding.DataField = 'MaterialTypeID'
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
        Properties.ListSource = dsMaterialTypes
        TabOrder = 2
        Width = 200
      end
      object cbPatternTypeID: TcxDBLookupComboBox
        Tag = 1
        Left = 384
        Top = 24
        DataBinding.DataField = 'PatternTypeID'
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
        Properties.ListSource = dsPatternTypes
        Properties.OnChange = cbPatternTypeIDPropertiesChange
        TabOrder = 3
        Width = 123
      end
      object mDescription: TcxDBMemo
        Tag = 1
        Left = 96
        Top = 172
        DataBinding.DataField = 'Description'
        DataBinding.DataSource = dsProduct
        TabOrder = 8
        Height = 84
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
        TabOrder = 9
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
        TabOrder = 10
        Width = 411
      end
      object cbDimensionID: TcxDBLookupComboBox
        Left = 384
        Top = 114
        DataBinding.DataField = 'DimensionID'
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
        Properties.ListSource = dsDimensions
        TabOrder = 5
        Visible = False
        Width = 123
      end
      object edtDimension: TcxDBTextEdit
        Left = 384
        Top = 114
        DataBinding.DataField = 'Dimension'
        DataBinding.DataSource = dsMaterialTypes
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 6
        Width = 123
      end
      object edtMFGProcess: TcxDBTextEdit
        Left = 384
        Top = 143
        DataBinding.DataField = 'MFGProcess'
        DataBinding.DataSource = dsMaterialTypes
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 123
      end
      object cbPricingGroupID: TcxDBLookupComboBox
        Tag = 1
        Left = 384
        Top = 82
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
        Properties.OnChange = cbBookMatchIDPropertiesChange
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
        Images = dmSSProducts.ButtonImageList
        TabOrder = 11
        OnClick = btnClearClick
      end
      object cbBookMatch: TcxDBTextEdit
        Left = 384
        Top = 53
        DataBinding.DataField = 'BookMatch'
        DataBinding.DataSource = dsMaterialTypes
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 12
        Width = 123
      end
    end
    object pnlFinishes: TJvCaptionPanel
      Left = 529
      Top = 1
      Width = 256
      Height = 324
      Align = alRight
      Buttons = []
      Caption = 'Finishes'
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
        Width = 248
        Height = 293
        Align = alClient
        TabOrder = 0
        object tvFinishes: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnEditing = tvFinishesEditing
          DataController.DataSource = dsProductFinishes
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvFinishesFinishType
            end>
          DataController.Summary.SummaryGroups = <>
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsView.CellAutoHeight = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmSSProducts.styOddRow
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
            DataBinding.FieldName = 'FinishID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvFinishesFinishType: TcxGridDBColumn
            Caption = 'Finish Type'
            DataBinding.FieldName = 'FinishType'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 105
          end
          object tvFinishesFinish: TcxGridDBColumn
            DataBinding.FieldName = 'Finish'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 105
          end
        end
        object lvFinishes: TcxGridLevel
          GridView = tvFinishes
        end
      end
    end
    object pnlSizes: TJvCaptionPanel
      Left = 785
      Top = 1
      Width = 307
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
        Width = 299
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
              Column = tvSizesLength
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
          Styles.ContentOdd = dmSSProducts.styOddRow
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
          object tvSizesLength: TcxGridDBColumn
            DataBinding.FieldName = 'Length'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = '0.00'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 85
          end
          object tvSizesWidth: TcxGridDBColumn
            DataBinding.FieldName = 'Width'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = '0.00'
            HeaderAlignmentHorz = taCenter
            Width = 85
          end
          object tvSizesThickness: TcxGridDBColumn
            DataBinding.FieldName = 'Thickness'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 85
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
    Width = 1093
    Height = 353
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
      Width = 1085
      Height = 322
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
            Column = tvSKUFinish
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
        Styles.ContentOdd = dmSSProducts.styOddRow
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
        object tvSKUFinish: TcxGridDBColumn
          DataBinding.FieldName = 'Finish'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvSKUPatternType: TcxGridDBColumn
          Caption = 'Pattern Type'
          DataBinding.FieldName = 'PatternType'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvSKUBookMatch: TcxGridDBColumn
          Caption = 'Book Match '
          DataBinding.FieldName = 'BookMatch'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvSKULength: TcxGridDBColumn
          DataBinding.FieldName = 'Length'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00'
          HeaderAlignmentHorz = taCenter
        end
        object tvSKUWidth: TcxGridDBColumn
          DataBinding.FieldName = 'Width'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00'
          HeaderAlignmentHorz = taCenter
        end
        object tvSKUThickness: TcxGridDBColumn
          DataBinding.FieldName = 'Thickness'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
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
        object tvSKUCustom: TcxGridDBColumn
          Caption = 'Custom Material'
          DataBinding.FieldName = 'Custom'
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
          HeaderAlignmentHorz = taCenter
          Width = 70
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
    Connection = dmSSProducts.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM SSProducts'
      'WHERE ID = :ProductID')
    Left = 136
    Top = 224
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftString
        ParamType = ptInput
        Value = '5'
      end>
  end
  object qryPatternTypes: TFDQuery
    Connection = dmSSProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM SSPatternTypes'
      'ORDER BY Description')
    Left = 384
    Top = 169
  end
  object dsPatternTypes: TDataSource
    DataSet = qryPatternTypes
    Left = 416
    Top = 169
  end
  object qryVendors: TFDQuery
    Connection = dmSSProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT VendorID, CompanyName'
      'FROM Vendor'
      'ORDER BY CompanyName')
    Left = 200
    Top = 105
  end
  object dsVendors: TDataSource
    DataSet = qryVendors
    Left = 200
    Top = 145
  end
  object dsProduct: TDataSource
    DataSet = datProduct
    Left = 168
    Top = 224
  end
  object qryMaterialTypes: TFDQuery
    Connection = dmSSProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT M.ID'
      #9',M.Description'
      #9',M.MFGProcessID, P.Description AS MFGProcess'
      #9',M.DimensionID, D.Description AS Dimension'
      #9',M.BookMatchID, B.Description AS BookMatch'
      'FROM SSMaterialTypes M'
      #9'LEFT OUTER JOIN SSDimensions D ON D.ID = M.DimensionID'
      #9'LEFT OUTER JOIN SSMFGProcess P ON P.ID = M.MFGProcessID'
      #9'LEFT OUTER JOIN SSBookMatches B ON B.ID = M.BookMatchID'
      ' ')
    Left = 112
    Top = 121
  end
  object dsMaterialTypes: TDataSource
    DataSet = qryMaterialTypes
    Left = 144
    Top = 121
  end
  object alDB: TActionList
    Images = dmSSProducts.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 304
    Top = 104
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
    Connection = dmSSProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM SSproductSizes'
      'WHERE ProductID = :ProductID')
    Left = 884
    Top = 138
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
    Left = 892
    Top = 194
  end
  object qrySKUs: TFDQuery
    Connection = dmSSProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT '
      #9'S.ID'
      #9',S.ProductID'
      #9',S.VendorID'
      #9',S.FinishID'
      #9',F.Description AS Finish'
      #9',S.PatternTypeID'
      #9',PT.Description AS PatternType'
      #9',S.BookMatchID'
      #9',BM.Description AS BookMatch'
      #9',S.Comments'
      #9',S.Length'
      #9',S.Width'
      #9',S.Thickness'
      #9',S.WasteFactor'
      #9',S.Discontinued'
      #9',S.Custom'
      
        #9',(SELECT COUNT(*) FROM PLSKULocation L WHERE L.SKUID = S.ID AND' +
        ' L.ProductLineID = 3) AS LocationCount'
      ' '#9',CL.SlabCost'
      #9',CL.SQFTCost'
      #9',CL.EffectiveDate'
      'FROM SSSKUs S'
      #9'LEFT OUTER JOIN SSFinishes F ON F.ID = S.FinishID'
      #9'LEFT OUTER JOIN SSPatternTypes PT ON PT.ID = S.PatternTypeID'
      #9'LEFT OUTER JOIN SSProducts P ON P.ID = S.ProductID'
      #9'LEFT OUTER JOIN SSMaterialTypes MT ON MT.ID = P.MaterialTypeID'
      #9'LEFT OUTER JOIN SSBookMatches BM ON BM.ID = MT.BookMatchID'
      ' '#9'LEFT OUTER JOIN '
      '      (SELECT *'
      '       FROM dbo.SSSKUCosts CL1'
      '       WHERE (ID = '
      #9#9'(SELECT MAX(ID)'
      '         FROM dbo.SSSKUCosts CL2 '
      
        '         WHERE (CL1.SKUID = SKUID  AND ISNULL(CONVERT(VARCHAR(10' +
        '),EffectiveDate, 120),CONVERT(VARCHAR(10),GETDATE(),120)) <= CON' +
        'VERT(VARCHAR(10),GETDATE(),120))'
      '        ))) CL ON S.ID = CL.SKUID'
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
    Left = 386
    Top = 545
  end
  object qrySKUFinishes: TFDQuery
    Connection = dmSSProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM SSFinishes'
      'ORDER BY Description')
    Left = 216
    Top = 471
  end
  object dsSKUFinishes: TDataSource
    DataSet = qrySKUFinishes
    Left = 216
    Top = 511
  end
  object qryDimensions: TFDQuery
    Connection = dmSSProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM SSDimensions'
      'ORDER BY Description')
    Left = 384
    Top = 241
  end
  object dsDimensions: TDataSource
    DataSet = qryDimensions
    Left = 416
    Top = 241
  end
  object qryPricingGroup: TFDQuery
    Connection = dmSSProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM SSPricingGroup'
      'ORDER BY Description')
    Left = 384
    Top = 281
  end
  object dsPricingGroup: TDataSource
    DataSet = qryPricingGroup
    Left = 416
    Top = 281
  end
  object qryProductExists: TFDQuery
    Connection = dmSSProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'COUNT(*) AS Found'
      'FROM SSProducts'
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
    Connection = dmSSProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT PF.ProductID'
      #9',PF.FinishID'
      #9',F.Description AS Finish'
      #9',T.Description AS FinishType'
      'FROM SSProductFinishes PF'
      #9'INNER JOIN SSFinishes F ON F.ID = PF.FinishID'
      #9'INNER JOIN SSFinishTypes T ON T.ID = F.FinishTypeID'
      'WHERE ProductID = :ProductID')
    Left = 641
    Top = 146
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
    Left = 641
    Top = 202
  end
  object qryDiscontinued: TFDQuery
    Connection = dmSSProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM SSDiscontinuedReasons')
    Left = 512
    Top = 537
  end
  object dsDiscontinued: TDataSource
    DataSet = qryDiscontinued
    Left = 512
    Top = 585
  end
  object qryWasteFactor: TFDQuery
    Connection = dmSSProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT WasteFactor '
      'FROM SSPatternTypes '
      'WHERE ID = :PatternTypeID')
    Left = 128
    Top = 305
    ParamData = <
      item
        Name = 'PATTERNTYPEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
end
