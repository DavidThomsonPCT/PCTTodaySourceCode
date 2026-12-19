object frmTLProductDEF: TfrmTLProductDEF
  Left = 0
  Top = 0
  Caption = 'Tile Product'
  ClientHeight = 785
  ClientWidth = 1483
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
    Width = 1483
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
      Images = dmTLProducts.ButtonImageList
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
    Width = 1483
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
    Width = 1483
    Height = 326
    Align = alTop
    TabOrder = 1
    object pnlProductInfo: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 523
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
      object Label5: TLabel
        Left = 327
        Top = 27
        Width = 51
        Height = 15
        Alignment = taRightJustify
        Caption = 'Wall Only'
      end
      object Label6: TLabel
        Left = 30
        Top = 114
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
        Top = 85
        Width = 68
        Height = 15
        Alignment = taRightJustify
        Caption = 'MFG Process'
      end
      object Label11: TLabel
        Left = 316
        Top = 56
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
      object mDescription: TcxDBMemo
        Tag = 1
        Left = 96
        Top = 111
        DataBinding.DataField = 'Description'
        DataBinding.DataSource = dsProduct
        TabOrder = 6
        Height = 145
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
        TabOrder = 7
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
        TabOrder = 8
        Width = 411
      end
      object edtMFGProcess: TcxDBTextEdit
        Left = 384
        Top = 82
        DataBinding.DataField = 'MFGProcess'
        DataBinding.DataSource = dsMaterialTypes
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 123
      end
      object cbPricingGroupID: TcxDBLookupComboBox
        Tag = 1
        Left = 384
        Top = 53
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
        Images = dmTLProducts.ButtonImageList
        TabOrder = 9
        OnClick = btnClearClick
      end
      object cbWallOnlyID: TcxDBLookupComboBox
        Tag = 1
        Left = 384
        Top = 24
        DataBinding.DataField = 'WallOnlyID'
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
        Properties.ListSource = dsWallOnly
        TabOrder = 3
        Width = 123
      end
    end
    object pnlFinishes: TJvCaptionPanel
      Left = 825
      Top = 1
      Width = 152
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
        Width = 144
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
          Styles.ContentOdd = dmTLProducts.styOddRow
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
      Left = 977
      Top = 1
      Width = 505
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
        Width = 497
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
          Styles.ContentOdd = dmTLProducts.styOddRow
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
            Properties.DecimalPlaces = 4
            Properties.DisplayFormat = '0.0000'
            FooterAlignmentHorz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 85
          end
          object tvSizesWidth: TcxGridDBColumn
            DataBinding.FieldName = 'Width'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 4
            Properties.DisplayFormat = '0.0000'
            HeaderAlignmentHorz = taCenter
            Width = 85
          end
          object tvSizesThickness: TcxGridDBColumn
            DataBinding.FieldName = 'Thickness'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            VisibleForCustomization = False
            Width = 85
          end
          object tvSizesMosaic: TcxGridDBColumn
            DataBinding.FieldName = 'Mosaic'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.Items.Strings = (
              'Yes'
              'No')
            HeaderAlignmentHorz = taCenter
            Width = 60
          end
          object tvSizesShapeID: TcxGridDBColumn
            Caption = 'Shape'
            DataBinding.FieldName = 'ShapeID'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxLookupComboBoxProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DropDownListStyle = lsFixedList
            Properties.KeyFieldNames = 'ID'
            Properties.ListColumns = <
              item
                FieldName = 'Description'
              end>
            Properties.ListOptions.GridLines = glNone
            Properties.ListOptions.ShowHeader = False
            Properties.ListSource = dsShapes
            HeaderAlignmentHorz = taCenter
            Width = 85
          end
          object tvSizesShapeDescription: TcxGridDBColumn
            Caption = 'Shape Description'
            DataBinding.FieldName = 'ShapeDescription'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 145
          end
        end
        object lvSizes: TcxGridLevel
          GridView = tvSizes
        end
      end
    end
    object pnlColors: TJvCaptionPanel
      Left = 524
      Top = 1
      Width = 301
      Height = 324
      Align = alRight
      Buttons = []
      Caption = 'Colors'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 3
      object grdColors: TcxGrid
        Left = 1
        Top = 24
        Width = 293
        Height = 293
        Align = alClient
        TabOrder = 0
        object tvColors: TcxGridDBTableView
          Navigator.Buttons.CustomButtons = <>
          ScrollbarAnnotations.CustomAnnotations = <>
          OnEditing = tvFinishesEditing
          DataController.DataSource = dsProductColors
          DataController.KeyFieldNames = 'ColorID'
          DataController.Summary.DefaultGroupSummaryItems = <>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvColorsColor
            end>
          DataController.Summary.SummaryGroups = <>
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsData.Deleting = False
          OptionsData.DeletingConfirmation = False
          OptionsView.CellAutoHeight = True
          OptionsView.Footer = True
          OptionsView.GroupByBox = False
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmTLProducts.styOddRow
          object tvColorsProductID: TcxGridDBColumn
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
          object tvColorsColorID: TcxGridDBColumn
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
          object tvColorsColor: TcxGridDBColumn
            DataBinding.FieldName = 'Color'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 105
          end
          object tvColorsColorType: TcxGridDBColumn
            Caption = 'Color Type'
            DataBinding.FieldName = 'ColorType'
            DataBinding.IsNullValueType = True
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 122
          end
        end
        object lvColors: TcxGridLevel
          GridView = tvColors
        end
      end
    end
  end
  object pnlProductSKUs: TJvCaptionPanel
    Left = 0
    Top = 433
    Width = 1483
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
      Width = 1475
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
        Styles.ContentOdd = dmTLProducts.styOddRow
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
        object tvSKUColor: TcxGridDBColumn
          DataBinding.FieldName = 'Color'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 125
        end
        object tvSKUWallOnly: TcxGridDBColumn
          Caption = 'WallOnly '
          DataBinding.FieldName = 'WallOnly'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvSKUColorType: TcxGridDBColumn
          Caption = 'Color Type'
          DataBinding.FieldName = 'ColorType'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 116
        end
        object tvSKULength: TcxGridDBColumn
          DataBinding.FieldName = 'Length'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 4
          Properties.DisplayFormat = ',0.0000'
          HeaderAlignmentHorz = taCenter
        end
        object tvSKUWidth: TcxGridDBColumn
          DataBinding.FieldName = 'Width'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 4
          Properties.DisplayFormat = ',0.0000'
          HeaderAlignmentHorz = taCenter
        end
        object tvSKUMosaic: TcxGridDBColumn
          DataBinding.FieldName = 'Mosaic'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvSKUShape: TcxGridDBColumn
          DataBinding.FieldName = 'Shape'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvSKUThickness: TcxGridDBColumn
          DataBinding.FieldName = 'Thickness'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          VisibleForCustomization = False
          Width = 70
        end
        object tvSKUShapeDescription: TcxGridDBColumn
          Caption = 'Shape Description'
          DataBinding.FieldName = 'ShapeDescription'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 250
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
          HeaderAlignmentHorz = taCenter
          Width = 290
        end
        object tvSKULocationCount: TcxGridDBColumn
          Caption = '# of Locations'
          DataBinding.FieldName = 'LocationCount'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          Visible = False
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
          Visible = False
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
          Visible = False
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
    Connection = dmTLProducts.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM TLProducts'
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
  object qryVendors: TFDQuery
    Connection = dmTLProducts.conMPCS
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
    Connection = dmTLProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT M.ID'
      #9',M.Description'
      #9',M.MFGProcessID, P.Description AS MFGProcess'
      'FROM TLMaterialTypes M'
      #9'LEFT OUTER JOIN TLMFGProcess P ON P.ID = M.MFGProcessID'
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
    Images = dmTLProducts.ButtonImageList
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
    Connection = dmTLProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM TLProductSizes'
      'WHERE ProductID = :ProductID')
    Left = 1028
    Top = 202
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
    Left = 1028
    Top = 258
  end
  object qrySKUs: TFDQuery
    Connection = dmTLProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT '
      #9'S.ID'
      #9',S.ProductID'
      #9',S.VendorID'
      #9',S.FinishID'
      #9',F.Description AS Finish'
      #9',S.ShapeID'
      #9',SH.Description AS Shape'
      #9',S.ShapeDescription'
      #9',S.ColorID'
      #9',CL.Description AS Color'
      #9',T.Description AS ColorType'
      #9',S.WallOnlyID'
      #9',BM.Description AS WallOnly'
      #9',S.Comments'
      #9',S.Length'
      #9',S.Width'
      #9',S.Thickness'
      #9',S.WasteFactor'
      #9',S.Discontinued'
      #9',S.Mosaic'
      
        #9',(SELECT COUNT(*) FROM PLSKULocation L WHERE L.SKUID = S.ID AND' +
        ' L.ProductLineID = 5) AS LocationCount'
      ' '#9',CS.SlabCost'
      #9',CS.SQFTCost'
      #9',CS.EffectiveDate'
      'FROM TLSKUs S'
      #9'LEFT OUTER JOIN TLFinishes F ON F.ID = S.FinishID'
      #9'LEFT OUTER JOIN TLShapes SH ON SH.ID = S.ShapeID'
      #9'LEFT OUTER JOIN TLColors CL ON CL.ID = S.ColorID'
      #9'LEFT OUTER JOIN TLColorTypes T ON T.ID = CL.ColorTypeID'
      #9'LEFT OUTER JOIN TLProducts P ON P.ID = S.ProductID'
      #9'LEFT OUTER JOIN TLMaterialTypes MT ON MT.ID = P.MaterialTypeID'
      #9'LEFT OUTER JOIN TLWallOnly BM ON BM.ID = P.WallOnlyID'
      ' '#9'LEFT OUTER JOIN '
      '      (SELECT *'
      '       FROM dbo.TLSKUCosts CL1'
      '       WHERE (ID = '
      #9#9'(SELECT MAX(ID)'
      '         FROM dbo.TLSKUCosts CL2 '
      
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
  object qryPricingGroup: TFDQuery
    Connection = dmTLProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM TLPricingGroup'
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
    Connection = dmTLProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'COUNT(*) AS Found'
      'FROM TLProducts'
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
    Connection = dmTLProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT PF.ProductID'
      #9',PF.FinishID'
      #9',F.Description AS Finish'
      'FROM TLProductFinishes PF'
      #9'INNER JOIN TLFinishes F ON F.ID = PF.FinishID'
      'WHERE ProductID = :ProductID')
    Left = 681
    Top = 170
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
    Left = 681
    Top = 226
  end
  object qryDiscontinued: TFDQuery
    Connection = dmTLProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM TLDiscontinuedReasons')
    Left = 512
    Top = 537
  end
  object dsDiscontinued: TDataSource
    DataSet = qryDiscontinued
    Left = 512
    Top = 585
  end
  object qryProductColors: TFDQuery
    Connection = dmTLProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT PF.ProductID'
      #9',PF.ColorID'
      #9',F.Description AS Color'
      #9',T.Description AS ColorType'
      'FROM TLProductColors PF'
      #9'INNER JOIN TLColors F ON F.ID = PF.ColorID'
      #9'LEFT OUTER JOIN TLColorTypes T ON T.ID = F.ColorTypeID'
      'WHERE ProductID = :ProductID')
    Left = 529
    Top = 186
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object dsProductColors: TDataSource
    DataSet = qryProductColors
    Left = 529
    Top = 242
  end
  object dsWallOnly: TDataSource
    DataSet = qryWallOnly
    Left = 280
    Top = 289
  end
  object qryWallOnly: TFDQuery
    Connection = dmTLProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM TLWallOnly'
      'ORDER BY Description')
    Left = 248
    Top = 289
  end
  object qryShapes: TFDQuery
    Connection = dmTLProducts.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM TLShapes')
    Left = 1096
    Top = 201
  end
  object dsShapes: TDataSource
    DataSet = qryShapes
    Left = 1096
    Top = 257
  end
end
