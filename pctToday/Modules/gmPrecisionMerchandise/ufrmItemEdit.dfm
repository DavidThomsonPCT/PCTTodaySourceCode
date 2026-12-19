object frmItemEdit: TfrmItemEdit
  Left = 0
  Top = 0
  Caption = 'Item Edit'
  ClientHeight = 222
  ClientWidth = 513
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
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 42
    Width = 513
    Height = 180
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Item Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    ExplicitHeight = 151
    object cbProductID: TcxDBLookupComboBox
      Left = 80
      Top = 23
      DataBinding.DataField = 'ProductID'
      DataBinding.DataSource = dsItem
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.GridMode = True
      Properties.KeyFieldNames = 'ProductID'
      Properties.ListColumns = <
        item
          FieldName = 'Product'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsProducts
      Properties.OnChange = cbProductIDPropertiesChange
      TabOrder = 0
      Width = 369
    end
    object cxLabel1: TcxLabel
      Left = 28
      Top = 24
      Caption = 'Product'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 1
      AnchorX = 74
    end
    object cxLabel2: TcxLabel
      Left = 50
      Top = 53
      Caption = 'Size'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 74
    end
    object cxLabel3: TcxLabel
      Left = 41
      Top = 82
      Caption = 'Color'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 3
      AnchorX = 74
    end
    object cxLabel4: TcxLabel
      Left = 5
      Top = 111
      Caption = 'Ordered Qty'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 74
    end
    object cbSizeID: TcxDBLookupComboBox
      Left = 80
      Top = 52
      DataBinding.DataField = 'SizeID'
      DataBinding.DataSource = dsItem
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.GridMode = True
      Properties.KeyFieldNames = 'SizeID'
      Properties.ListColumns = <
        item
          FieldName = 'Size'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsSizes
      Properties.OnChange = cbSizeIDPropertiesChange
      TabOrder = 5
      Width = 369
    end
    object cbColorID: TcxDBLookupComboBox
      Left = 80
      Top = 81
      DataBinding.DataField = 'ColorID'
      DataBinding.DataSource = dsItem
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.GridMode = True
      Properties.KeyFieldNames = 'ColorID'
      Properties.ListColumns = <
        item
          FieldName = 'Color'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsColors
      Properties.OnChange = cbColorIDPropertiesChange
      TabOrder = 6
      Width = 369
    end
    object edtOrderedQty: TcxDBCurrencyEdit
      Left = 80
      Top = 110
      DataBinding.DataField = 'OrderedQty'
      DataBinding.DataSource = dsItem
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0,'
      TabOrder = 7
      Width = 121
    end
    object cxLabel5: TcxLabel
      Left = 17
      Top = 140
      Caption = 'Price/Unit'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 8
      AnchorX = 74
    end
    object edtPrice: TcxDBCurrencyEdit
      Left = 80
      Top = 139
      DataBinding.DataField = 'Price'
      DataBinding.DataSource = dsItem
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 2
      Properties.DisplayFormat = '$,0.00;($,0.00)'
      TabOrder = 9
      Width = 121
    end
  end
  object ActionToolBar1: TActionToolBar
    Left = 0
    Top = 0
    Width = 513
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
  object datItem: TFDQuery
    Connection = dmPrecisionMerchandise.conMerch
    SQL.Strings = (
      'SELECT *'
      'FROM OrderItems'
      'WHERE ID = :ItemID')
    Left = 144
    Top = 72
    ParamData = <
      item
        Name = 'ITEMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 3
      end>
  end
  object dsItem: TDataSource
    DataSet = datItem
    Left = 176
    Top = 72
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
    Left = 312
    Top = 73
  end
  object dsProducts: TDataSource
    DataSet = qryProducts
    Left = 344
    Top = 73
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
      ''
      '')
    Left = 312
    Top = 105
  end
  object dsSizes: TDataSource
    DataSet = qrySizes
    Left = 344
    Top = 105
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
      ''
      '')
    Left = 312
    Top = 133
  end
  object dsColors: TDataSource
    DataSet = qryColors
    Left = 344
    Top = 141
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
      end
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
end
