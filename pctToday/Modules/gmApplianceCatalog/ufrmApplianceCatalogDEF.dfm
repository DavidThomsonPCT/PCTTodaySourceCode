object frmApplianceCatalogDEF: TfrmApplianceCatalogDEF
  Left = 2104
  Top = 53
  Caption = 'Appliance Catalog Data Entry'
  ClientHeight = 806
  ClientWidth = 707
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 707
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
      Images = dmApplianceCatalog.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object Separator1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object btnSave: TToolButton
        Left = 8
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object btnNew: TToolButton
        Left = 94
        Top = 0
        Action = acNew
      end
    end
  end
  object pnlApplianceCatalog: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 707
    Height = 190
    Align = alTop
    Buttons = []
    Caption = 'Appliance'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label1: TLabel
      Left = 68
      Top = 27
      Width = 34
      Height = 13
      Alignment = taRightJustify
      Caption = 'Vendor'
    end
    object Label2: TLabel
      Left = 74
      Top = 108
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Brand'
    end
    object Label3: TLabel
      Left = 78
      Top = 81
      Width = 24
      Height = 13
      Alignment = taRightJustify
      Caption = 'Type'
    end
    object Label4: TLabel
      Left = 74
      Top = 54
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Model'
      FocusControl = edtModel
    end
    object Label5: TLabel
      Left = 83
      Top = 135
      Width = 19
      Height = 13
      Alignment = taRightJustify
      Caption = 'Size'
      FocusControl = edtSize
    end
    object Label6: TLabel
      Left = 386
      Top = 54
      Width = 53
      Height = 13
      Alignment = taRightJustify
      Caption = 'Description'
    end
    object Label7: TLabel
      Left = 389
      Top = 26
      Width = 50
      Height = 13
      Alignment = taRightJustify
      Caption = 'Logged By'
      FocusControl = edtLoggedBy
    end
    object Label8: TLabel
      Left = 547
      Top = 26
      Width = 23
      Height = 13
      Alignment = taRightJustify
      Caption = 'Date'
      FocusControl = edtLoggedDate
    end
    object Label9: TLabel
      Left = 59
      Top = 162
      Width = 43
      Height = 13
      Alignment = taRightJustify
      Caption = 'Web Site'
    end
    object edtModel: TcxDBTextEdit
      Left = 108
      Top = 51
      DataBinding.DataField = 'Model'
      DataBinding.DataSource = dsCatalog
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
      Width = 250
    end
    object edtSize: TcxDBCurrencyEdit
      Left = 108
      Top = 132
      DataBinding.DataField = 'Size'
      DataBinding.DataSource = dsCatalog
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = ',0.00'
      TabOrder = 4
      Width = 75
    end
    object edtLoggedBy: TcxDBTextEdit
      Left = 445
      Top = 24
      DataBinding.DataField = 'LoggedBy'
      DataBinding.DataSource = dsCatalog
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 75
    end
    object edtLoggedDate: TcxDBDateEdit
      Left = 576
      Top = 24
      DataBinding.DataField = 'LoggedDate'
      DataBinding.DataSource = dsCatalog
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 72
    end
    object cbVendorID: TcxDBLookupComboBox
      Left = 108
      Top = 24
      DataBinding.DataField = 'VendorID'
      DataBinding.DataSource = dsCatalog
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'VendorID'
      Properties.ListColumns = <
        item
          FieldName = 'CompanyName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsVendor
      TabOrder = 0
      Width = 250
    end
    object cbBrand: TcxDBLookupComboBox
      Left = 108
      Top = 105
      DataBinding.DataField = 'BrandID'
      DataBinding.DataSource = dsCatalog
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'Brand'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsBrand
      TabOrder = 3
      Width = 250
    end
    object cbTypeID: TcxDBLookupComboBox
      Left = 108
      Top = 78
      DataBinding.DataField = 'TypeID'
      DataBinding.DataSource = dsCatalog
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'ApplianceType'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsType
      TabOrder = 2
      Width = 250
    end
    object mDescription: TcxDBMemo
      Left = 445
      Top = 51
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsCatalog
      Properties.ScrollBars = ssVertical
      TabOrder = 5
      Height = 102
      Width = 203
    end
    object edtWebSite: TcxDBHyperLinkEdit
      Left = 108
      Top = 159
      DataBinding.DataField = 'WebSite'
      DataBinding.DataSource = dsCatalog
      Properties.Alignment.Horz = taCenter
      Properties.UsePrefix = upNever
      TabOrder = 6
      Width = 540
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 231
    Width = 707
    Height = 218
    Align = alTop
    Buttons = []
    Caption = 'Cost History'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdCost: TcxGrid
      Left = 1
      Top = 24
      Width = 699
      Height = 187
      Align = alClient
      TabOrder = 0
      object tvCost: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvCostEditing
        DataController.DataSource = dsCost
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add a new Cost'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmApplianceCatalog.styOddRow
        OnCustomDrawColumnHeader = tvCostCustomDrawColumnHeader
        object tvCostID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soDescending
          Width = 55
        end
        object tvCostApplianceCatalogID: TcxGridDBColumn
          Caption = 'Appliance ID'
          DataBinding.FieldName = 'ApplianceCatalogID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvCostUMRP: TcxGridDBColumn
          DataBinding.FieldName = 'UMRP'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvCostDealerCost: TcxGridDBColumn
          Caption = 'Dealer Cost'
          DataBinding.FieldName = 'DealerCost'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvCostFreight: TcxGridDBColumn
          DataBinding.FieldName = 'Freight'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvCostInstall: TcxGridDBColumn
          DataBinding.FieldName = 'Install'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvCostDelivery: TcxGridDBColumn
          DataBinding.FieldName = 'Delivery'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvCostCostStart: TcxGridDBColumn
          Caption = 'Cost Start'
          DataBinding.FieldName = 'CostStart'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvCostCostEnd: TcxGridDBColumn
          Caption = 'Cost Expiration'
          DataBinding.FieldName = 'CostEnd'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvCostLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvCostLoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoggedDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
      end
      object lvCost: TcxGridLevel
        GridView = tvCost
      end
    end
  end
  object pnlAccessories: TJvCaptionPanel
    Left = 0
    Top = 449
    Width = 707
    Height = 176
    Align = alTop
    Buttons = []
    Caption = 'Accessories'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object grdAccessories: TcxGrid
      Left = 1
      Top = 24
      Width = 699
      Height = 145
      Align = alClient
      TabOrder = 0
      object tvAccessories: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvAccessoriesEditing
        DataController.DataSource = dsAccessories
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'Model'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmApplianceCatalog.styOddRow
        OnCustomDrawColumnHeader = tvCostCustomDrawColumnHeader
        object tvAccessoriesID: TcxGridDBColumn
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
        object tvAccessoriesCompanyName: TcxGridDBColumn
          Caption = 'Vendor'
          DataBinding.FieldName = 'CompanyName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvAccessoriesBrand: TcxGridDBColumn
          DataBinding.FieldName = 'Brand'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvAccessoriesApplianceType: TcxGridDBColumn
          Caption = 'Appliance Type'
          DataBinding.FieldName = 'ApplianceType'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvAccessoriesModel: TcxGridDBColumn
          DataBinding.FieldName = 'Model'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvAccessoriesVendorID: TcxGridDBColumn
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
        object tvAccessoriesBrandID: TcxGridDBColumn
          DataBinding.FieldName = 'BrandID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvAccessoriesTypeID: TcxGridDBColumn
          DataBinding.FieldName = 'TypeID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvAccessoriesSize: TcxGridDBColumn
          DataBinding.FieldName = 'Size'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00'
          HeaderAlignmentHorz = taCenter
        end
        object tvAccessoriesDescription: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvAccessoriesLoggedBy: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvAccessoriesLoggedDate: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoggedDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvAccessoriesUMRP: TcxGridDBColumn
          DataBinding.FieldName = 'UMRP'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvAccessoriesPrecisionCost: TcxGridDBColumn
          Caption = 'Precision Cost'
          DataBinding.FieldName = 'PrecisionCost'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvAccessoriesCostID: TcxGridDBColumn
          DataBinding.FieldName = 'CostID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvAccessoriesCostStart: TcxGridDBColumn
          Caption = 'Cost Start'
          DataBinding.FieldName = 'CostStart'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvAccessoriesCostEnd: TcxGridDBColumn
          Caption = 'Cost End'
          DataBinding.FieldName = 'CostEnd'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object tvAccessoriesFreight: TcxGridDBColumn
          DataBinding.FieldName = 'Freight'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvAccessoriesWebSite: TcxGridDBColumn
          Caption = 'Web Site'
          DataBinding.FieldName = 'WebSite'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.SingleClick = True
          Properties.UsePrefix = upNever
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
      end
      object lvAccessories: TcxGridLevel
        GridView = tvAccessories
      end
    end
  end
  object pnlModels: TJvCaptionPanel
    Left = 0
    Top = 625
    Width = 707
    Height = 176
    Align = alTop
    Buttons = []
    Caption = 'Models'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 4
    object grdModels: TcxGrid
      Left = 1
      Top = 24
      Width = 699
      Height = 145
      Align = alClient
      TabOrder = 0
      object tvModels: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvAccessoriesEditing
        DataController.DataSource = dsModels
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'Model'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmApplianceCatalog.styOddRow
        OnCustomDrawColumnHeader = tvCostCustomDrawColumnHeader
        object cxGridDBColumn1: TcxGridDBColumn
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
        object cxGridDBColumn2: TcxGridDBColumn
          Caption = 'Vendor'
          DataBinding.FieldName = 'CompanyName'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object cxGridDBColumn3: TcxGridDBColumn
          DataBinding.FieldName = 'Brand'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object cxGridDBColumn4: TcxGridDBColumn
          Caption = 'Appliance Type'
          DataBinding.FieldName = 'ApplianceType'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object cxGridDBColumn5: TcxGridDBColumn
          DataBinding.FieldName = 'Model'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object cxGridDBColumn6: TcxGridDBColumn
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
        object cxGridDBColumn7: TcxGridDBColumn
          DataBinding.FieldName = 'BrandID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object cxGridDBColumn8: TcxGridDBColumn
          DataBinding.FieldName = 'TypeID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object cxGridDBColumn9: TcxGridDBColumn
          DataBinding.FieldName = 'Size'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00'
          HeaderAlignmentHorz = taCenter
        end
        object cxGridDBColumn10: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object cxGridDBColumn11: TcxGridDBColumn
          Caption = 'Logged By'
          DataBinding.FieldName = 'LoggedBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object cxGridDBColumn12: TcxGridDBColumn
          Caption = 'Logged Date'
          DataBinding.FieldName = 'LoggedDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object cxGridDBColumn13: TcxGridDBColumn
          DataBinding.FieldName = 'UMRP'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn14: TcxGridDBColumn
          Caption = 'Precision Cost'
          DataBinding.FieldName = 'PrecisionCost'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn15: TcxGridDBColumn
          DataBinding.FieldName = 'CostID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object cxGridDBColumn16: TcxGridDBColumn
          Caption = 'Cost Start'
          DataBinding.FieldName = 'CostStart'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object cxGridDBColumn17: TcxGridDBColumn
          Caption = 'Cost End'
          DataBinding.FieldName = 'CostEnd'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 68
        end
        object cxGridDBColumn18: TcxGridDBColumn
          DataBinding.FieldName = 'Freight'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object cxGridDBColumn19: TcxGridDBColumn
          Caption = 'Web Site'
          DataBinding.FieldName = 'WebSite'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxHyperLinkEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          Properties.SingleClick = True
          Properties.UsePrefix = upNever
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 250
        end
      end
      object lvModels: TcxGridLevel
        GridView = tvModels
      end
    end
  end
  object alDB: TActionList
    Images = dmApplianceCatalog.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 184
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
  end
  object dsCatalog: TDataSource
    DataSet = datCatalog
    Left = 368
    Top = 152
  end
  object datCatalog: TFDQuery
    AfterPost = datCatalogAfterPost
    OnNewRecord = datCatalogNewRecord
    Connection = dmApplianceCatalog.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ApplianceCatalog'
      'WHERE ID = :ApplianceID')
    Left = 368
    Top = 121
    ParamData = <
      item
        Name = 'APPLIANCEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object qryVendor: TFDQuery
    Connection = dmApplianceCatalog.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT VPL.VendorID, V.CompanyName'
      'FROM VendorProductLines VPL'
      #9'INNER JOIN Vendor V ON V.VendorID = VPL.VendorID'
      'WHERE VPL.ProductLineID = 2'
      'ORDER BY V.CompanyName')
    Left = 202
    Top = 305
  end
  object qryBrand: TFDQuery
    Connection = dmApplianceCatalog.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM ApplianceCatalogBrand'
      'ORDER BY Brand')
    Left = 269
    Top = 305
  end
  object qryType: TFDQuery
    Connection = dmApplianceCatalog.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM ApplianceCatalogType'
      'ORDER BY ApplianceType')
    Left = 336
    Top = 305
  end
  object dsVendor: TDataSource
    DataSet = qryVendor
    Left = 200
    Top = 337
  end
  object dsBrand: TDataSource
    DataSet = qryBrand
    Left = 272
    Top = 337
  end
  object dsType: TDataSource
    DataSet = qryType
    Left = 336
    Top = 337
  end
  object datCost: TFDQuery
    OnNewRecord = datCostNewRecord
    Connection = dmApplianceCatalog.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM ApplianceCatalogCost'
      'WHERE ApplianceCatalogID = :ApplianceID')
    Left = 72
    Top = 311
    ParamData = <
      item
        Name = 'APPLIANCEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 1
      end>
  end
  object dsCost: TDataSource
    DataSet = datCost
    Left = 72
    Top = 343
  end
  object qryAccessories: TFDQuery
    Connection = dmApplianceCatalog.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'A.ID'
      #9',A.Model'
      #9',A.VendorID'
      #9',A.BrandID'
      #9',A.TypeID'
      #9',A.Size'
      #9',A.Description'
      #9',A.WebSite'
      #9',A.LoggedBy'
      #9',A.LoggedDate'
      #9',B.Brand'
      #9',T.ApplianceType'
      #9',C.ID AS CostID'
      #9',C.UMRP'
      #9',C.PrecisionCost'
      #9',C.CostStart'
      #9',C.CostEnd'
      #9',C.Freight'
      #9',V.CompanyName'
      'FROM ApplianceModelAccessory AC  '
      #9'INNER JOIN ApplianceCatalog A ON AC.Accessory = A.Model'
      #9'LEFT OUTER JOIN ApplianceCatalogBrand B ON B.ID = A.BrandID'
      #9'LEFT OUTER JOIN ApplianceCatalogType T ON T.ID = A.TypeID'
      #9'LEFT OUTER JOIN Vendor V ON V.VendorID = A.VendorID'
      #9'LEFT OUTER JOIN ('
      #9#9'SELECT ID'
      #9#9'  ,ApplianceCatalogID'
      #9#9'  ,UMRP'
      #9#9'  ,PrecisionCost'
      #9#9'  ,Freight'
      #9#9'  ,CostStart'
      #9#9'  ,CostEnd'
      #9#9'FROM ApplianceCatalogCost AS CL1'
      #9#9'WHERE ('
      #9#9#9#9'ID = ('
      #9#9#9#9#9'SELECT MAX(ID) AS MaxID'
      #9#9#9#9#9'FROM ApplianceCatalogCost AS CL2'
      #9#9#9#9#9'WHERE (CL1.ApplianceCatalogID = ApplianceCatalogID)'
      #9#9#9#9#9'GROUP BY ApplianceCatalogID'
      #9#9#9#9#9')'
      #9#9#9#9')'
      #9#9') AS C ON C.ApplianceCatalogID = A.ID'
      'WHERE AC.Model = :Model')
    Left = 176
    Top = 521
    ParamData = <
      item
        Name = 'MODEL'
        DataType = ftString
        ParamType = ptInput
        Value = 'DW2450'
      end>
  end
  object qryModels: TFDQuery
    Connection = dmApplianceCatalog.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'A.ID'
      #9',A.Model'
      #9',A.VendorID'
      #9',A.BrandID'
      #9',A.TypeID'
      #9',A.Size'
      #9',A.Description'
      #9',A.WebSite'
      #9',A.LoggedBy'
      #9',A.LoggedDate'
      #9',B.Brand'
      #9',T.ApplianceType'
      #9',C.ID AS CostID'
      #9',C.UMRP'
      #9',C.PrecisionCost'
      #9',C.CostStart'
      #9',C.CostEnd'
      #9',C.Freight'
      #9',V.CompanyName'
      'FROM ApplianceModelAccessory AC  '
      #9'INNER JOIN ApplianceCatalog A ON A.Model = AC.Model'
      #9'LEFT OUTER JOIN ApplianceCatalogBrand B ON B.ID = A.BrandID'
      #9'LEFT OUTER JOIN ApplianceCatalogType T ON T.ID = A.TypeID'
      #9'LEFT OUTER JOIN Vendor V ON V.VendorID = A.VendorID'
      #9'LEFT OUTER JOIN ('
      #9#9'SELECT ID'
      #9#9'  ,ApplianceCatalogID'
      #9#9'  ,UMRP'
      #9#9'  ,PrecisionCost'
      #9#9'  ,Freight'
      #9#9'  ,CostStart'
      #9#9'  ,CostEnd'
      #9#9'FROM ApplianceCatalogCost AS CL1'
      #9#9'WHERE ('
      #9#9#9#9'ID = ('
      #9#9#9#9#9'SELECT MAX(ID) AS MaxID'
      #9#9#9#9#9'FROM ApplianceCatalogCost AS CL2'
      #9#9#9#9#9'WHERE (CL1.ApplianceCatalogID = ApplianceCatalogID)'
      #9#9#9#9#9'GROUP BY ApplianceCatalogID'
      #9#9#9#9#9')'
      #9#9#9#9')'
      #9#9') AS C ON C.ApplianceCatalogID = A.ID'
      'WHERE AC.Accessory = :Model')
    Left = 264
    Top = 521
    ParamData = <
      item
        Name = 'MODEL'
        DataType = ftString
        ParamType = ptInput
        Value = '9009547'
      end>
  end
  object dsAccessories: TDataSource
    DataSet = qryAccessories
    Left = 176
    Top = 553
  end
  object dsModels: TDataSource
    DataSet = qryModels
    Left = 264
    Top = 553
  end
end
