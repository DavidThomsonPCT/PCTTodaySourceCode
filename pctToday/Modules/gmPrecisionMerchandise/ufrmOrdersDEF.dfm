object frmOrdersDEF: TfrmOrdersDEF
  Left = 0
  Top = 0
  Caption = 'Merchandise Order'
  ClientHeight = 707
  ClientWidth = 1020
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object ActionToolBar1: TActionToolBar
    Left = 0
    Top = 0
    Width = 1020
    Height = 42
    ActionManager = ActionManager1
    Caption = 'ActionToolBar1'
    Color = clMenuBar
    ColorMap.DisabledFontColor = 7171437
    ColorMap.HighlightColor = clWhite
    ColorMap.BtnSelectedFont = clBlack
    ColorMap.UnusedColor = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    Spacing = 0
  end
  object Panel1: TPanel
    Left = 0
    Top = 608
    Width = 1020
    Height = 99
    Align = alBottom
    TabOrder = 1
    object cxLabel2: TcxLabel
      Left = 33
      Top = 37
      Caption = 'Complete Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 116
    end
    object edtCompleteDate: TcxDBDateEdit
      Left = 122
      Top = 36
      DataBinding.DataField = 'CompleteDate'
      DataBinding.DataSource = dsOrders
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 4
      OnExit = edtCompleteDateExit
      Width = 121
    end
    object cxLabel3: TcxLabel
      Left = 44
      Top = 66
      Caption = 'Complete By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 116
    end
    object edtCompleteBy: TcxDBTextEdit
      Left = 122
      Top = 65
      DataBinding.DataField = 'CompleteBy'
      DataBinding.DataSource = dsOrders
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 121
    end
    object edtCost: TcxDBCurrencyEdit
      Left = 123
      Top = 7
      DataBinding.DataField = 'Cost'
      DataBinding.DataSource = dsOrders
      Properties.Alignment.Horz = taCenter
      TabOrder = 3
      Width = 121
    end
    object cxLabel11: TcxLabel
      Left = 53
      Top = 8
      Caption = 'Order Cost'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 114
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 42
    Width = 1020
    Height = 56
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Requests'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object cxLabel1: TcxLabel
      Left = 8
      Top = 24
      Caption = 'Order #'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 52
    end
    object edtID: TcxDBCurrencyEdit
      Left = 58
      Top = 23
      DataBinding.DataField = 'ID'
      DataBinding.DataSource = dsOrders
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '#'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 71
    end
    object cxLabel4: TcxLabel
      Left = 148
      Top = 24
      Caption = 'Ordered Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 222
    end
    object edtOrderedDate: TcxDBDateEdit
      Left = 228
      Top = 23
      DataBinding.DataField = 'OrderedDate'
      DataBinding.DataSource = dsOrders
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 3
      Width = 121
    end
    object cxLabel5: TcxLabel
      Left = 372
      Top = 24
      Caption = 'By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 389
    end
    object edtOrderedBy: TcxDBTextEdit
      Left = 395
      Top = 23
      DataBinding.DataField = 'OrderedBy'
      DataBinding.DataSource = dsOrders
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 93
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 98
    Width = 1020
    Height = 510
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Order Items'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object grdOrders: TcxGrid
      Left = 1
      Top = 81
      Width = 1012
      Height = 422
      Align = alClient
      TabOrder = 0
      object tvOrders: TcxGridDBTableView
        OnDblClick = tvOrdersDblClick
        OnEditing = tvOrdersEditing
        DataController.DataModeController.SmartRefresh = True
        DataController.DataSource = dsOrderItems
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvOrdersProduct
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvOrdersOrderedQty
          end
          item
            Format = '$,0.00;($,0.00)'
            Kind = skSum
            Column = tvOrdersPrice
          end>
        NewItemRow.InfoText = 'Click here to add a new Order Item'
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.ShowEditButtons = gsebAlways
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmPrecisionMerchandise.styOddRow
        object tvOrdersID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvOrdersOrderID: TcxGridDBColumn
          DataBinding.FieldName = 'OrderID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvOrdersSKUID: TcxGridDBColumn
          DataBinding.FieldName = 'SKUID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvOrdersProduct: TcxGridDBColumn
          DataBinding.FieldName = 'Product'
          PropertiesClassName = 'TcxTextEditProperties'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 350
        end
        object tvOrdersSize: TcxGridDBColumn
          DataBinding.FieldName = 'Size'
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 129
        end
        object tvOrdersColor: TcxGridDBColumn
          DataBinding.FieldName = 'Color'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 157
        end
        object tvOrdersOrderedQty: TcxGridDBColumn
          Caption = 'Ordered Qty'
          DataBinding.FieldName = 'OrderedQty'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 103
        end
        object tvOrdersOrderedBy: TcxGridDBColumn
          Caption = 'Ordered By'
          DataBinding.FieldName = 'OrderedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvOrdersOrderedDate: TcxGridDBColumn
          Caption = 'Ordered Date'
          DataBinding.FieldName = 'OrderedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.ShowTime = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvOrdersProductID: TcxGridDBColumn
          DataBinding.FieldName = 'ProductID'
          Visible = False
          VisibleForCustomization = False
          Width = 55
        end
        object tvOrdersSizeID: TcxGridDBColumn
          DataBinding.FieldName = 'SizeID'
          Visible = False
          VisibleForCustomization = False
          Width = 55
        end
        object tvOrdersColorID: TcxGridDBColumn
          DataBinding.FieldName = 'ColorID'
          Visible = False
          VisibleForCustomization = False
          Width = 55
        end
        object tvOrdersPrice: TcxGridDBColumn
          Caption = 'Price/Unit'
          DataBinding.FieldName = 'Price'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 94
        end
        object tvOrdersEdit: TcxGridDBColumn
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Buttons = <
            item
              Caption = 'Edit'
              Default = True
              Kind = bkText
            end>
          Properties.ViewStyle = vsButtonsAutoWidth
          Properties.OnButtonClick = tvOrdersColumn1PropertiesButtonClick
          VisibleForCustomization = False
          Width = 65
        end
        object tvOrdersDelete: TcxGridDBColumn
          PropertiesClassName = 'TcxButtonEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Buttons = <
            item
              Caption = 'Delete'
              Default = True
              Kind = bkText
            end>
          Properties.ViewStyle = vsButtonsAutoWidth
          Properties.OnButtonClick = tvOrdersColumn2PropertiesButtonClick
          VisibleForCustomization = False
          Width = 65
        end
      end
      object lvOrders: TcxGridLevel
        GridView = tvOrders
      end
    end
    object Panel2: TPanel
      Left = 1
      Top = 24
      Width = 1012
      Height = 57
      Align = alTop
      TabOrder = 1
      object cxLabel6: TcxLabel
        Left = 167
        Top = 1
        Caption = 'Product'
        TabOrder = 0
      end
      object cxLabel7: TcxLabel
        Left = 410
        Top = 1
        Caption = 'Size'
        TabOrder = 1
      end
      object cxLabel8: TcxLabel
        Left = 548
        Top = 1
        Caption = 'Color'
        TabOrder = 2
      end
      object edtOrderedQty: TcxCurrencyEdit
        Left = 651
        Top = 24
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        TabOrder = 3
        Width = 98
      end
      object cxLabel9: TcxLabel
        Left = 665
        Top = 1
        Caption = 'Ordered Qty'
        TabOrder = 4
      end
      object cbProducts: TcxLookupComboBox
        Left = 17
        Top = 24
        Properties.Alignment.Horz = taCenter
        Properties.DropDownListStyle = lsFixedList
        Properties.GridMode = True
        Properties.KeyFieldNames = 'ProductID'
        Properties.ListColumns = <
          item
            FieldName = 'Product'
          end>
        Properties.ListSource = dsProducts
        Properties.OnChange = cxLookupComboBox1PropertiesChange
        TabOrder = 5
        Width = 344
      end
      object cbSizes: TcxLookupComboBox
        Left = 364
        Top = 24
        Properties.Alignment.Horz = taCenter
        Properties.GridMode = True
        Properties.KeyFieldNames = 'SizeID'
        Properties.ListColumns = <
          item
            FieldName = 'Size'
          end>
        Properties.ListSource = dsSizes
        Properties.OnChange = cxLookupComboBox2PropertiesChange
        TabOrder = 6
        Width = 124
      end
      object cbColors: TcxLookupComboBox
        Left = 492
        Top = 24
        Properties.GridMode = True
        Properties.KeyFieldNames = 'ColorID'
        Properties.ListColumns = <
          item
            FieldName = 'Color'
          end>
        Properties.ListSource = dsColors
        Properties.OnChange = cxLookupComboBox3PropertiesChange
        TabOrder = 7
        Width = 154
      end
      object cxButton1: TcxButton
        Left = 877
        Top = 24
        Width = 106
        Height = 23
        Action = acAdd
        TabOrder = 8
      end
      object cxLabel10: TcxLabel
        Left = 768
        Top = 1
        Caption = 'Price/Unit'
        TabOrder = 9
      end
      object edtPrice: TcxCurrencyEdit
        Left = 753
        Top = 24
        Properties.Alignment.Horz = taCenter
        TabOrder = 10
        Width = 93
      end
    end
  end
  object ActionManager1: TActionManager
    ActionBars = <
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 0
          end
          item
            Caption = '-'
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 1
          end>
        ActionBar = ActionToolBar1
      end>
    Images = dmPrecisionMerchandise.ButtonImageList
    OnUpdate = ActionManager1Update
    Left = 368
    Top = 8
    StyleName = 'Platform Default'
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      OnExecute = acCancelExecute
    end
    object acAdd: TAction
      Caption = 'Add to Order'
      Hint = 'Add to Order'
      OnExecute = acAddExecute
    end
  end
  object datOrderItems: TFDQuery
    OnNewRecord = datOrderItemsNewRecord
    CachedUpdates = True
    Connection = dmPrecisionMerchandise.conMerch
    SQL.Strings = (
      'SELECT *'
      'FROM OrderItems '
      'WHERE OrderID = :OrderID')
    Left = 80
    Top = 320
    ParamData = <
      item
        Name = 'ORDERID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 3
      end>
    object datOrderItemsID: TFDAutoIncField
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object datOrderItemsOrderID: TIntegerField
      FieldName = 'OrderID'
      Origin = 'OrderID'
    end
    object datOrderItemsSKUID: TIntegerField
      FieldName = 'SKUID'
      Origin = 'SKUID'
    end
    object datOrderItemsOrderedQty: TIntegerField
      FieldName = 'OrderedQty'
      Origin = 'OrderedQty'
    end
    object datOrderItemsOrderedBy: TStringField
      FieldName = 'OrderedBy'
      Origin = 'OrderedBy'
      Size = 50
    end
    object datOrderItemsOrderedDate: TSQLTimeStampField
      FieldName = 'OrderedDate'
      Origin = 'OrderedDate'
    end
    object datOrderItemsProductID: TIntegerField
      FieldName = 'ProductID'
      Origin = 'ProductID'
    end
    object datOrderItemsSizeID: TIntegerField
      FieldName = 'SizeID'
      Origin = 'SizeID'
    end
    object datOrderItemsColorID: TIntegerField
      FieldName = 'ColorID'
      Origin = 'ColorID'
    end
    object datOrderItemsProduct: TStringField
      FieldKind = fkLookup
      FieldName = 'Product'
      LookupDataSet = qryAllProducts
      LookupKeyFields = 'ID'
      LookupResultField = 'Description'
      KeyFields = 'ProductID'
      Size = 250
      Lookup = True
    end
    object datOrderItemsSize: TStringField
      FieldKind = fkLookup
      FieldName = 'Size'
      LookupDataSet = qryAllSizes
      LookupKeyFields = 'ID'
      LookupResultField = 'Description'
      KeyFields = 'SizeID'
      Size = 250
      Lookup = True
    end
    object datOrderItemsColor: TStringField
      FieldKind = fkLookup
      FieldName = 'Color'
      LookupDataSet = qryAllColors
      LookupKeyFields = 'ID'
      LookupResultField = 'Description'
      KeyFields = 'ColorID'
      Size = 250
      Lookup = True
    end
    object datOrderItemsPrice: TCurrencyField
      FieldName = 'Price'
      Origin = 'Price'
    end
  end
  object dsOrderItems: TDataSource
    DataSet = datOrderItems
    Left = 112
    Top = 320
  end
  object datOrders: TFDQuery
    BeforePost = datOrdersBeforePost
    AfterPost = datOrdersAfterPost
    OnNewRecord = datOrdersNewRecord
    Connection = dmPrecisionMerchandise.conMerch
    SQL.Strings = (
      'SELECT *'
      'FROM Orders'
      'WHERE ID = :OrderID')
    Left = 192
    Top = 266
    ParamData = <
      item
        Name = 'ORDERID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsOrders: TDataSource
    DataSet = datOrders
    Left = 224
    Top = 266
  end
  object qryProducts: TFDQuery
    DetailFields = 'ProductID'
    Connection = dmPrecisionMerchandise.conMerch
    FetchOptions.AssignedValues = [evCache]
    FetchOptions.Cache = [fiBlobs, fiMeta]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT'
      #9'ProductID'
      #9',Product'
      'FROM vProducts'
      '')
    Left = 224
    Top = 345
  end
  object qrySizes: TFDQuery
    Filtered = True
    DetailFields = 'ProductID;SizeID'
    Connection = dmPrecisionMerchandise.conMerch
    FetchOptions.AssignedValues = [evCache]
    FetchOptions.Cache = [fiBlobs, fiMeta]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT'
      #9'ProductID'
      #9',SizeID'
      #9',Size'
      'FROM vProducts'
      '')
    Left = 224
    Top = 393
  end
  object qryColors: TFDQuery
    Filtered = True
    DetailFields = 'ProductID;ColorID'
    Connection = dmPrecisionMerchandise.conMerch
    FetchOptions.AssignedValues = [evCache]
    FetchOptions.Cache = [fiBlobs, fiMeta]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'ColorID'
      #9',Color'
      #9',ProductID'
      #9',SizeID'
      'FROM vProducts'
      '')
    Left = 224
    Top = 449
  end
  object dsProducts: TDataSource
    DataSet = qryProducts
    Left = 256
    Top = 345
  end
  object dsSizes: TDataSource
    DataSet = qrySizes
    Left = 256
    Top = 393
  end
  object dsColors: TDataSource
    DataSet = qryColors
    Left = 256
    Top = 449
  end
  object qryLookupSKUID: TFDQuery
    Filtered = True
    DetailFields = 'ProductID;ColorID'
    Connection = dmPrecisionMerchandise.conMerch
    FetchOptions.AssignedValues = [evCache]
    FetchOptions.Cache = [fiBlobs, fiMeta]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'ColorID'
      #9',ProductID'
      #9',SizeID'
      #9',SKUID'
      'FROM vProducts'
      '')
    Left = 520
    Top = 345
  end
  object qryAllProducts: TFDQuery
    Connection = dmPrecisionMerchandise.conMerch
    SQL.Strings = (
      'SELECT *'
      'FROM Products')
    Left = 656
    Top = 328
  end
  object dsAllProducts: TDataSource
    DataSet = qryAllProducts
    Left = 688
    Top = 328
  end
  object qryAllSizes: TFDQuery
    Connection = dmPrecisionMerchandise.conMerch
    SQL.Strings = (
      'SELECT *'
      'FROM Sizes')
    Left = 656
    Top = 360
  end
  object dsAllSizes: TDataSource
    DataSet = qryAllSizes
    Left = 688
    Top = 360
  end
  object qryAllColors: TFDQuery
    Connection = dmPrecisionMerchandise.conMerch
    SQL.Strings = (
      'SELECT *'
      'FROM Colors')
    Left = 656
    Top = 392
  end
  object dsAllColors: TDataSource
    DataSet = qryAllColors
    Left = 688
    Top = 392
  end
end
