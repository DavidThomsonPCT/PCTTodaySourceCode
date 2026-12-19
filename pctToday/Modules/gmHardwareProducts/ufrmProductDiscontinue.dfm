object frmProductDiscontinue: TfrmProductDiscontinue
  Left = 0
  Top = 0
  Caption = 'Discontinue Product'
  ClientHeight = 170
  ClientWidth = 401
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
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 401
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitTop = -6
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmHardwareProducts.ButtonImageList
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
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 401
    Height = 129
    Align = alClient
    AutoDrag = False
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
    TabOrder = 1
    object GroupBox1: TGroupBox
      Left = 6
      Top = 23
      Width = 379
      Height = 89
      Caption = 'Discontinued'
      TabOrder = 0
      object Label11: TLabel
        Left = 23
        Top = 23
        Width = 24
        Height = 15
        Alignment = taRightJustify
        Caption = 'Date'
      end
      object Label1: TLabel
        Left = 193
        Top = 23
        Width = 13
        Height = 15
        Alignment = taRightJustify
        Caption = 'By'
      end
      object Label2: TLabel
        Left = 9
        Top = 52
        Width = 38
        Height = 15
        Alignment = taRightJustify
        Caption = 'Reason'
      end
      object edtDiscontinuedBy: TcxDBTextEdit
        Left = 212
        Top = 20
        DataBinding.DataField = 'DiscontinuedBy'
        DataBinding.DataSource = dsProduct
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 102
      end
      object cbDiscontinuedReasonID: TcxDBLookupComboBox
        Left = 53
        Top = 49
        DataBinding.DataField = 'DiscontinuedReasonID'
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
        Properties.ListSource = dsReasons
        TabOrder = 1
        Width = 261
      end
      object edtDiscontinued: TcxDBDateEdit
        Left = 53
        Top = 20
        DataBinding.DataField = 'DiscontinuedDate'
        DataBinding.DataSource = dsProduct
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        TabOrder = 2
        Width = 100
      end
    end
  end
  object alDB: TActionList
    Images = dmHardwareProducts.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 136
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
  end
  object qryReasons: TFDQuery
    Connection = dmHardwareProducts.conHardware
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT *'
      'FROM DiscontinuedReasons'
      'ORDER BY Description ')
    Left = 224
    Top = 57
  end
  object dsReasons: TDataSource
    DataSet = qryReasons
    Left = 256
    Top = 56
  end
  object datProduct: TFDQuery
    OnNewRecord = datProductNewRecord
    Connection = dmHardwareProducts.conHardware
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT ID'
      #9',DiscontinuedDate'
      #9',DiscontinuedBy'
      #9',DiscontinuedReasonID'
      'FROM Products'
      'WHERE ID = :ProductID')
    Left = 104
    Top = 97
    ParamData = <
      item
        Name = 'PRODUCTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 5
      end>
  end
  object dsProduct: TDataSource
    DataSet = datProduct
    Left = 136
    Top = 96
  end
end
