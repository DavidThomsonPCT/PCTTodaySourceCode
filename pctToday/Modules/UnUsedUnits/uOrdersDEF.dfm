object frmOrdersDEF: TfrmOrdersDEF
  Left = 0
  Top = 0
  Caption = 'Merchandise Order'
  ClientHeight = 606
  ClientWidth = 898
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object ActionToolBar1: TActionToolBar
    Left = 0
    Top = 0
    Width = 898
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
    ExplicitWidth = 811
  end
  object Panel1: TPanel
    Left = 0
    Top = 537
    Width = 898
    Height = 69
    Align = alBottom
    TabOrder = 1
    ExplicitWidth = 811
    object cxLabel2: TcxLabel
      Left = 24
      Top = 9
      Caption = 'Order Complete Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 140
    end
    object edtCompleteDate: TcxDBDateEdit
      Left = 146
      Top = 9
      DataBinding.DataField = 'CompleteDate'
      DataBinding.DataSource = dsOrders
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 1
      Width = 121
    end
    object cxLabel3: TcxLabel
      Left = 123
      Top = 38
      Caption = 'By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 140
    end
    object edtCompleteBy: TcxDBTextEdit
      Left = 146
      Top = 38
      DataBinding.DataField = 'CompleteBy'
      DataBinding.DataSource = dsOrders
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 93
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 42
    Width = 898
    Height = 63
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Orders'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 811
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
      Properties.DisplayFormat = '0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 71
    end
    object cxLabel4: TcxLabel
      Left = 418
      Top = 24
      Caption = 'Ordered Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 492
    end
    object edtOrderedDate: TcxDBDateEdit
      Left = 498
      Top = 23
      DataBinding.DataField = 'OrderedDate'
      DataBinding.DataSource = dsOrders
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 3
      Width = 121
    end
    object cxLabel5: TcxLabel
      Left = 642
      Top = 24
      Caption = 'By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 659
    end
    object edtOrderedBy: TcxDBTextEdit
      Left = 665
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
    Top = 105
    Width = 898
    Height = 432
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
    ExplicitWidth = 811
    object grdOrders: TcxGrid
      Left = 1
      Top = 24
      Width = 890
      Height = 401
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 803
      object tvOrders: TcxGridDBTableView
        DataController.DataSource = dsOrderItems
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvOrdersSKUID
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvOrdersOrderedQty
          end>
        NewItemRow.InfoText = 'Click here to add a new Order Item'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.FocusCellOnCycle = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        object tvOrdersOrderID: TcxGridDBColumn
          Caption = 'Order ID'
          DataBinding.FieldName = 'OrderID'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvOrdersID: TcxGridDBColumn
          Caption = 'Order ItemID'
          DataBinding.FieldName = 'ID'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvOrdersSKUID: TcxGridDBColumn
          Caption = 'SKU ID'
          DataBinding.FieldName = 'SKUID'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 104
        end
        object tvOrdersProductID: TcxGridDBColumn
          DataBinding.FieldName = 'ProductID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListSource = dsProducts
          HeaderAlignmentHorz = taCenter
        end
        object tvOrdersSizeID: TcxGridDBColumn
          DataBinding.FieldName = 'SizeID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListSource = dsSizes
          HeaderAlignmentHorz = taCenter
        end
        object tvOrdersColorID: TcxGridDBColumn
          DataBinding.FieldName = 'ColorID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'Description'
            end>
          Properties.ListSource = dsColors
          HeaderAlignmentHorz = taCenter
        end
        object tvOrdersOrderedQty: TcxGridDBColumn
          Caption = 'Ordered Qty'
          DataBinding.FieldName = 'OrderedQty'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvOrdersOrderedBy: TcxGridDBColumn
          Caption = 'Ordered By'
          DataBinding.FieldName = 'OrderedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvOrdersOrderedDate: TcxGridDBColumn
          Caption = 'Ordered Date'
          DataBinding.FieldName = 'OrderedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
      end
      object lvOrders: TcxGridLevel
        GridView = tvOrders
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
  end
  object datOrderItems: TFDQuery
    OnNewRecord = datOrderItemsNewRecord
    CachedUpdates = True
    Connection = dmPrecisionMerchandise.conMerch
    SQL.Strings = (
      'SELECT *'
      'FROM OrderItems'
      'WHERE OrderID = :OrderID')
    Left = 568
    Top = 272
    ParamData = <
      item
        Name = 'ORDERID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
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
    object datOrderItemsReceivedQty: TIntegerField
      FieldName = 'ReceivedQty'
      Origin = 'ReceivedQty'
    end
    object datOrderItemsReceivedBy: TStringField
      FieldName = 'ReceivedBy'
      Origin = 'ReceivedBy'
      Size = 50
    end
    object datOrderItemsReceivedDate: TSQLTimeStampField
      FieldName = 'ReceivedDate'
      Origin = 'ReceivedDate'
    end
    object datOrderItemsProductID: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'ProductID'
    end
    object datOrderItemsSizeID: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'SizeID'
    end
    object datOrderItemsColorID: TIntegerField
      FieldKind = fkInternalCalc
      FieldName = 'ColorID'
    end
  end
  object dsOrderItems: TDataSource
    DataSet = datOrderItems
    Left = 616
    Top = 272
  end
  object datOrders: TFDQuery
    AfterPost = datOrdersAfterPost
    OnNewRecord = datOrdersNewRecord
    Connection = dmPrecisionMerchandise.conMerch
    SQL.Strings = (
      'SELECT *'
      'FROM Orders'
      'WHERE ID = :OrderID')
    Left = 544
    Top = 82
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
    Left = 576
    Top = 82
  end
  object qryProducts: TFDQuery
    MasterSource = dsSKUs
    MasterFields = 'ProductID'
    Connection = dmPrecisionMerchandise.conMerch
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM Products'
      'WHERE ID = :ProductID')
    Left = 112
    Top = 233
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qrySizes: TFDQuery
    MasterSource = dsSKUs
    MasterFields = 'SizeID'
    Connection = dmPrecisionMerchandise.conMerch
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM Sizes'
      'WHERE ID = :SizeID')
    Left = 112
    Top = 281
    ParamData = <
      item
        Name = 'SIZEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryColors: TFDQuery
    MasterSource = dsSKUs
    MasterFields = 'ColorID'
    Connection = dmPrecisionMerchandise.conMerch
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM Colors'
      'WHERE ID = :SizeID')
    Left = 112
    Top = 337
    ParamData = <
      item
        Name = 'SIZEID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsProducts: TDataSource
    DataSet = qryProducts
    Left = 160
    Top = 233
  end
  object dsSizes: TDataSource
    DataSet = qrySizes
    Left = 160
    Top = 281
  end
  object dsColors: TDataSource
    DataSet = qryColors
    Left = 160
    Top = 337
  end
  object qrySKUs: TFDQuery
    Connection = dmPrecisionMerchandise.conMerch
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM SKUs')
    Left = 344
    Top = 241
  end
  object dsSKUs: TDataSource
    DataSet = qrySKUs
    Left = 384
    Top = 241
  end
end
