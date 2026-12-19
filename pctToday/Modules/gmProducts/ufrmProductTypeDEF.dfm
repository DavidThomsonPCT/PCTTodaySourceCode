object frmProductTypeDEF: TfrmProductTypeDEF
  Left = 0
  Top = 0
  Caption = 'Product Type'
  ClientHeight = 206
  ClientWidth = 634
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 634
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    DrawingStyle = dsGradient
    Images = dmProducts.ButtonImageList
    ParentShowHint = False
    ShowHint = True
    TabOrder = 0
    ExplicitWidth = 592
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
  object pnlProduct: TJvCaptionPanel
    Left = 0
    Top = 39
    Width = 634
    Height = 167
    Align = alClient
    Buttons = []
    Caption = 'Product Type'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 592
    ExplicitHeight = 142
    object Label2: TLabel
      Left = 42
      Top = 43
      Width = 61
      Height = 13
      Caption = 'ProductType'
      FocusControl = edtProductTypeName
    end
    object Label3: TLabel
      Left = 352
      Top = 43
      Width = 50
      Height = 13
      Caption = 'Comments'
      FocusControl = mComments
    end
    object Label4: TLabel
      Left = 42
      Top = 70
      Width = 61
      Height = 13
      Caption = 'MFG Process'
    end
    object Label5: TLabel
      Left = 44
      Top = 97
      Width = 59
      Height = 13
      Caption = 'Product Size'
    end
    object Label1: TLabel
      Left = 80
      Top = 124
      Width = 23
      Height = 13
      Caption = 'UOM'
      FocusControl = lbUOM
    end
    object edtProductTypeName: TcxDBTextEdit
      Left = 109
      Top = 40
      DataBinding.DataField = 'ProductTypeName'
      DataBinding.DataSource = dsProductType
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      Width = 200
    end
    object mComments: TcxDBMemo
      Left = 352
      Top = 62
      DataBinding.DataField = 'ProductTypeComments'
      DataBinding.DataSource = dsProductType
      TabOrder = 3
      Height = 80
      Width = 217
    end
    object edtProductSizeType: TcxDBComboBox
      Left = 109
      Top = 94
      DataBinding.DataField = 'ProductSizeType'
      DataBinding.DataSource = dsProductType
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Exact'
        'Average')
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 2
      Width = 200
    end
    object edtMfgProcess: TcxDBComboBox
      Left = 109
      Top = 67
      DataBinding.DataField = 'MfgProcess'
      DataBinding.DataSource = dsProductType
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Man made'
        'Natural')
      Properties.OnChange = edtMfgProcessPropertiesChange
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 1
      Width = 200
    end
    object lbUOM: TcxDBTextEdit
      Left = 109
      Top = 121
      DataBinding.DataField = 'UOM'
      DataBinding.DataSource = dsProductType
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 200
    end
  end
  object alDB: TActionList
    Images = dmProducts.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 480
    Top = 80
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save changes'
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
      Caption = 'New Product Name'
      ImageIndex = 2
      OnExecute = acNewExecute
    end
  end
  object datProductType: TADODataSet
    Connection = dmProducts.conProducts
    CursorType = ctStatic
    CommandText = 'SELECT *'#13#10'FROM ProductType'#13#10'WHERE ProductTypeID = :ProductTypeID'
    Parameters = <
      item
        Name = 'ProductTypeID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 240
    Top = 8
  end
  object dsProductType: TDataSource
    DataSet = datProductType
    Left = 336
    Top = 8
  end
end
