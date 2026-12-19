object frmMTOOrderMaterials: TfrmMTOOrderMaterials
  Left = 2409
  Top = 351
  Caption = 'MTO Product'
  ClientHeight = 832
  ClientWidth = 1118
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
  object grdItems: TcxGrid
    Left = 0
    Top = 40
    Width = 1118
    Height = 792
    Align = alClient
    TabOrder = 1
    object tvItems: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      ScrollbarAnnotations.CustomAnnotations = <>
      OnEditing = tvItemsEditing
      DataController.DataSource = dsItems
      DataController.Summary.DefaultGroupSummaryItems = <>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvItemsSKU
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvItemsQuantity
        end>
      DataController.Summary.SummaryGroups = <>
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.Footer = True
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmMTO.styOddRow
      Styles.Header = dmMTO.styBold
      OnCustomDrawColumnHeader = tvItemsCustomDrawColumnHeader
      object tvItemsManufacturer: TcxGridDBColumn
        DataBinding.FieldName = 'Manufacturer'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 93
      end
      object tvItemsSKU: TcxGridDBColumn
        DataBinding.FieldName = 'SKU'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 136
      end
      object tvItemsMaterialName: TcxGridDBColumn
        Caption = 'Material Name'
        DataBinding.FieldName = 'MaterialName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 158
      end
      object tvItemsPCTDescription: TcxGridDBColumn
        Caption = 'PCT Description'
        DataBinding.FieldName = 'PCTDescription'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 143
      end
      object tvItemsMaterialClass: TcxGridDBColumn
        Caption = 'Mat. Class'
        DataBinding.FieldName = 'MaterialClass'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvItemsQuantity: TcxGridDBColumn
        Caption = 'Order Qty'
        DataBinding.FieldName = 'Quantity'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;-,0'
        Properties.ReadOnly = False
        FooterAlignmentHorz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 66
      end
      object tvItemsStockQty: TcxGridDBColumn
        Caption = 'Stock'
        DataBinding.FieldName = 'StockQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvItemsAllocatedQty: TcxGridDBColumn
        Caption = 'Allocated'
        DataBinding.FieldName = 'AllocatedQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvItemsUOM: TcxGridDBColumn
        DataBinding.FieldName = 'UOM'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvItemsProductType: TcxGridDBColumn
        Caption = 'Product Type'
        DataBinding.FieldName = 'ProductType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 134
      end
      object tvItemsDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
        HeaderAlignmentHorz = taCenter
        Width = 352
      end
      object tvItemsSpecialInstructions: TcxGridDBColumn
        Caption = 'Special Instructions'
        DataBinding.FieldName = 'SpecialInstructions'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 285
      end
      object tvItemsItemID: TcxGridDBColumn
        DataBinding.FieldName = 'ItemID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
        Visible = False
      end
      object tvItemsItemCategoryID: TcxGridDBColumn
        DataBinding.FieldName = 'ItemCategoryID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
        Visible = False
      end
      object tvItemsProductID: TcxGridDBColumn
        DataBinding.FieldName = 'ProductID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
        Visible = False
      end
      object tvItemsCatalogID: TcxGridDBColumn
        DataBinding.FieldName = 'CatalogID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.ReadOnly = True
        Visible = False
      end
      object tvItemsProduct: TcxGridDBColumn
        DataBinding.FieldName = 'Product'
        Visible = False
      end
      object tvItemsVendor: TcxGridDBColumn
        DataBinding.FieldName = 'Vendor'
        Visible = False
        Width = 100
      end
      object tvItemsSpecialOrder: TcxGridDBColumn
        Caption = 'Special Order'
        DataBinding.FieldName = 'SpecialOrder'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.NullStyle = nssUnchecked
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 66
      end
      object tvItemsStockItem: TcxGridDBColumn
        Caption = 'Stock Item'
        DataBinding.FieldName = 'StockItem'
        PropertiesClassName = 'TcxCheckBoxProperties'
        Properties.NullStyle = nssUnchecked
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 63
      end
      object tvItemsPrice: TcxGridDBColumn
        DataBinding.FieldName = 'Price'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 87
      end
    end
    object lvItems: TcxGridLevel
      GridView = tvItems
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1118
    Height = 40
    Align = alTop
    ParentBackground = False
    TabOrder = 0
    object tbPCT: TToolBar
      Left = 1
      Top = 1
      Width = 188
      Height = 38
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      DrawingStyle = dsGradient
      Images = dmMTO.imgList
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
      object btnCollapse: TPCTCollapseAll
        Left = 94
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'btnCollapse'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdItems
      end
      object ToolButton2: TToolButton
        Left = 133
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 3
        Style = tbsSeparator
      end
      object btnExpand: TPCTExpandAll
        Left = 141
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'btnExpand'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdItems
      end
      object ToolButton3: TToolButton
        Left = 180
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 20
        Style = tbsSeparator
      end
    end
    object gbSearch: TGroupBox
      Left = 189
      Top = 1
      Width = 211
      Height = 38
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
      object edtQuickSearch: TEdit
        Left = 9
        Top = 12
        Width = 168
        Height = 21
        TabOrder = 0
        OnKeyDown = edtQuickSearchKeyDown
      end
      object JvXPToolButton1: TJvXPToolButton
        Left = 185
        Top = 14
        ImageIndex = 0
        OnClick = JvXPToolButton1Click
      end
    end
    object cbPreOrderComplete: TCheckBox
      Left = 609
      Top = 12
      Width = 120
      Height = 17
      Caption = 'Order Complete'
      TabOrder = 2
    end
    object btnAddMaterials: TButton
      Left = 456
      Top = 8
      Width = 105
      Height = 25
      Action = acAdd
      TabOrder = 3
    end
  end
  object dsItems: TDataSource
    DataSet = datItems
    Left = 192
    Top = 208
  end
  object alDB: TActionList
    Images = dmMTO.imgList
    OnUpdate = alDBUpdate
    Left = 48
    Top = 152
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
      Hint = 'Cancel changes'
      ImageIndex = 12
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
    object acAdd: TAction
      Category = 'DBAction'
      Caption = 'Add Materials'
      Hint = 'Add Materials'
      OnExecute = acAddExecute
    end
  end
  object datItems: TFDQuery
    CachedUpdates = True
    Connection = dmMTO.conMPCS
    SQL.Strings = (
      'SELECT MI.*'
      #9',MP.Description AS Product'
      #9',V.Vendor'
      #9',M.Manufacturer'
      #9',PT.Name AS ProductType'
      #9',MC.Description AS MaterialClass'
      #9',EL.StockQty'
      #9',EA.AllocatedQty'
      'FROM _MTO_Material MI'
      #9'INNER JOIN _MTO_Product MP ON MP.ProductID = MI.ProductID'
      
        #9'LEFT OUTER JOIN _MTO_ProductType PT ON PT.ProductTypeID = MI.Pr' +
        'oductTypeID'
      
        #9'LEFT OUTER JOIN _vMTO_ProductVendors V ON V.ProductID = MI.Prod' +
        'uctID'
      
        #9'LEFT OUTER JOIN _vMTO_ProductManufacturer M ON M.ProductID = MI' +
        '.ProductID'
      
        #9'LEFT OUTER JOIN MTO_Material_Class MC ON MC.ID = MI.MaterialCla' +
        'ssID'
      
        #9'LEFT OUTER JOIN (SELECT MaterialID, SUM(Qty) AS StockQty FROM E' +
        'dgeBandingLocation GROUP BY MaterialID) EL ON EL.MaterialID = MI' +
        '.MaterialID'
      
        #9'LEFT OUTER JOIN (SELECT MaterialID, SUM(Qty) AS AllocatedQty FR' +
        'OM EdgeBandingAllocation GROUP BY MaterialID) EA ON EA.MaterialI' +
        'D = MI.MaterialID'
      '')
    Left = 192
    Top = 152
    object datItemsMaterialID: TFDAutoIncField
      FieldName = 'MaterialID'
      Origin = 'MaterialID'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object datItemsSKU: TStringField
      FieldName = 'SKU'
      Origin = 'SKU'
      Size = 250
    end
    object datItemsMaterialName: TWideStringField
      FieldName = 'MaterialName'
      Origin = 'MaterialName'
      Size = 50
    end
    object datItemsDescription: TStringField
      FieldName = 'Description'
      Origin = 'Description'
      Required = True
      Size = 250
    end
    object datItemsUOM: TStringField
      FieldName = 'UOM'
      Origin = 'UOM'
    end
    object datItemsPrimaryVendorID: TIntegerField
      FieldName = 'PrimaryVendorID'
      Origin = 'PrimaryVendorID'
    end
    object datItemsSecondaryVendorID: TIntegerField
      FieldName = 'SecondaryVendorID'
      Origin = 'SecondaryVendorID'
    end
    object datItemsProductID: TIntegerField
      FieldName = 'ProductID'
      Origin = 'ProductID'
    end
    object datItemsProductTypeID: TIntegerField
      FieldName = 'ProductTypeID'
      Origin = 'ProductTypeID'
    end
    object datItemsMaterialCategoryID: TIntegerField
      FieldName = 'MaterialCategoryID'
      Origin = 'MaterialCategoryID'
    end
    object datItemsSpecialOrder: TBooleanField
      FieldName = 'SpecialOrder'
      Origin = 'SpecialOrder'
    end
    object datItemsStockItem: TBooleanField
      FieldName = 'StockItem'
      Origin = 'StockItem'
    end
    object datItemsLink: TStringField
      FieldName = 'Link'
      Origin = 'Link'
      Size = 500
    end
    object datItemsManufacturerID: TIntegerField
      FieldName = 'ManufacturerID'
      Origin = 'ManufacturerID'
    end
    object datItemsSpecialInstructions: TMemoField
      FieldName = 'SpecialInstructions'
      Origin = 'SpecialInstructions'
      BlobType = ftMemo
    end
    object datItemsPCTDescription: TStringField
      FieldName = 'PCTDescription'
      Origin = 'PCTDescription'
      Size = 250
    end
    object datItemsPrice: TCurrencyField
      FieldName = 'Price'
      Origin = 'Price'
    end
    object datItemsDiscontinued: TBooleanField
      FieldName = 'Discontinued'
      Origin = 'Discontinued'
    end
    object datItemsProduct: TStringField
      FieldName = 'Product'
      Origin = 'Product'
      Required = True
      Size = 250
    end
    object datItemsVendor: TStringField
      FieldName = 'Vendor'
      Origin = 'Vendor'
      Size = 250
    end
    object datItemsManufacturer: TStringField
      FieldName = 'Manufacturer'
      Origin = 'Manufacturer'
      Size = 250
    end
    object datItemsProductType: TStringField
      FieldName = 'ProductType'
      Origin = 'ProductType'
      Size = 250
    end
    object datItemsQuantity: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'Quantity'
    end
    object datItemsMaterialClassID: TIntegerField
      FieldName = 'MaterialClassID'
      Origin = 'MaterialClassID'
    end
    object datItemsMaterialClass: TStringField
      FieldName = 'MaterialClass'
      Origin = 'MaterialClass'
      Size = 150
    end
    object datItemsStockQty: TFMTBCDField
      FieldName = 'StockQty'
      Origin = 'StockQty'
      ReadOnly = True
      Precision = 38
      Size = 2
    end
    object datItemsAllocatedQty: TFMTBCDField
      FieldName = 'AllocatedQty'
      Origin = 'AllocatedQty'
      ReadOnly = True
      Precision = 38
      Size = 2
    end
  end
  object datMTOOrders: TFDQuery
    Connection = dmMTO.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM MTO_Orders '
      'WHERE MTO_ID = :MTOID')
    Left = 120
    Top = 128
    ParamData = <
      item
        Name = 'MTOID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
