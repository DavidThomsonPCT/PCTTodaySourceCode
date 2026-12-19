object frmMTOOptions: TfrmMTOOptions
  Left = 2189
  Top = 274
  Caption = 'MTO Options'
  ClientHeight = 596
  ClientWidth = 1273
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  TextHeight = 15
  object grdItems: TcxGrid
    Left = 0
    Top = 41
    Width = 1273
    Height = 555
    Align = alClient
    TabOrder = 1
    object tvItems: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvItemsEditing
      DataController.DataSource = dsOptions
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Kind = skCount
          Position = spFooter
          Column = tvItemsTerminology
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvItemsQuantity
        end
        item
          Kind = skCount
          Column = tvItemsTerminology
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmMTO.styOddRow
      OnCustomDrawColumnHeader = tvItemsCustomDrawColumnHeader
      object tvItemsOPID: TcxGridDBColumn
        DataBinding.FieldName = 'OPID'
        DataBinding.IsNullValueType = True
        Visible = False
        SortIndex = 0
        SortOrder = soDescending
        Width = 63
      end
      object tvItemsCategory: TcxGridDBColumn
        DataBinding.FieldName = 'Category'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 221
      end
      object tvItemsVendorPartNum: TcxGridDBColumn
        Caption = 'Part #'
        DataBinding.FieldName = 'VendorPartNum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 266
      end
      object tvItemsQuantity: TcxGridDBColumn
        DataBinding.FieldName = 'Quantity'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 56
      end
      object tvItemsUnitOfMeasure: TcxGridDBColumn
        Caption = 'UoM'
        DataBinding.FieldName = 'UnitOfMeasure'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 48
      end
      object tvItemsVendorDescription: TcxGridDBColumn
        Caption = 'Product Description'
        DataBinding.FieldName = 'VendorDescription'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 237
      end
      object tvItemsTerminology: TcxGridDBColumn
        DataBinding.FieldName = 'Terminology'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 251
      end
      object tvItemsStockItem: TcxGridDBColumn
        Caption = 'PCT Stock Item'
        DataBinding.FieldName = 'StockItem'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 43
      end
      object tvItemsVendor: TcxGridDBColumn
        DataBinding.FieldName = 'Vendor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 147
      end
      object tvItemsDistributor: TcxGridDBColumn
        DataBinding.FieldName = 'Distributor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 168
      end
      object tvItemsDist_Cost: TcxGridDBColumn
        Caption = 'Cost'
        DataBinding.FieldName = 'Dist_Cost'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
    end
    object lvItems: TcxGridLevel
      GridView = tvItems
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1273
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 180
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      DrawingStyle = dsGradient
      Images = dmMTO.imgList
      ParentColor = False
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnPost: TToolButton
        Left = 8
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton3: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 2
        Style = tbsSeparator
      end
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 94
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdItems
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 133
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdItems
      end
      object ToolButton2: TToolButton
        Left = 172
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 19
        Style = tbsSeparator
      end
    end
    object gbSearch: TGroupBox
      Left = 181
      Top = 1
      Width = 211
      Height = 39
      Align = alLeft
      Caption = 'Quick Search'
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      TabOrder = 1
      Visible = False
      object edtQuickSearch: TEdit
        Left = 9
        Top = 12
        Width = 168
        Height = 21
        TabOrder = 0
        Visible = False
        OnKeyDown = edtQuickSearchKeyDown
      end
      object JvXPToolButton1: TJvXPToolButton
        Left = 185
        Top = 14
        ImageIndex = 0
      end
    end
  end
  object dsOptions: TDataSource
    DataSet = datOptions
    Left = 168
    Top = 160
  end
  object alDB: TActionList
    Images = dmMTO.imgList
    OnUpdate = alDBUpdate
    Left = 16
    Top = 136
    object acSave: TAction
      Category = 'DBAction'
      Caption = 'Save Changes'
      Hint = 'Save Changes'
      ImageIndex = 11
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = 'Cancel Changes'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object datOptions: TFDQuery
    CachedUpdates = True
    Connection = dmMTO.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM OptionsPricing'
      'WHERE Type = '#39'Upgrades'#39' '
      #9'AND Vendor <> '#39'PCT'#39
      #9'AND LEN(VendorPartNum) > 0')
    Left = 136
    Top = 160
  end
  object datMTOOrders: TFDQuery
    Connection = dmMTO.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM MTO_Orders '
      'WHERE MTO_ID = :MTOID')
    Left = 88
    Top = 136
    ParamData = <
      item
        Name = 'MTOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
