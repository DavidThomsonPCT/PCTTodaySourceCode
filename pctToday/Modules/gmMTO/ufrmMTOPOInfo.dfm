object frmMTOPOInfo: TfrmMTOPOInfo
  Left = 0
  Top = 0
  Caption = 'PO Info'
  ClientHeight = 141
  ClientWidth = 275
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 13
  object pnlMain: TPanel
    Left = 0
    Top = 41
    Width = 275
    Height = 100
    Align = alClient
    TabOrder = 0
    object Label1: TLabel
      Left = 43
      Top = 12
      Width = 26
      Height = 13
      Caption = 'PO#:'
      FocusControl = edtPONum
    end
    object Label2: TLabel
      Left = 11
      Top = 39
      Width = 58
      Height = 13
      Caption = 'GL Account:'
      FocusControl = edtGLAccount
    end
    object Label3: TLabel
      Left = 22
      Top = 66
      Width = 47
      Height = 13
      Caption = 'Freight $:'
      FocusControl = edtFreight
    end
    object edtPONum: TcxDBTextEdit
      Left = 75
      Top = 9
      DataBinding.DataField = 'PONum'
      DataBinding.DataSource = dsMTOPO
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.Color = clBtnFace
      TabOrder = 0
      Width = 130
    end
    object edtGLAccount: TcxDBTextEdit
      Left = 75
      Top = 36
      DataBinding.DataField = 'GLAccount'
      DataBinding.DataSource = dsMTOPO
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
      OnKeyDown = edtGLAccountKeyDown
      Width = 130
    end
    object edtFreight: TcxDBCurrencyEdit
      Left = 75
      Top = 63
      DataBinding.DataField = 'FreightPrice'
      DataBinding.DataSource = dsMTOPO
      Properties.Alignment.Horz = taCenter
      TabOrder = 2
      Width = 130
    end
  end
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 275
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 112
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmMTO.imgList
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
      object ToolButton4: TToolButton
        Left = 47
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnCancel: TToolButton
        Left = 55
        Top = 0
        Action = acCancel
      end
    end
  end
  object dsMTOPO: TDataSource
    DataSet = datMTOPO
    Left = 144
    Top = 64
  end
  object alDB: TActionList
    Images = dmMTO.imgList
    OnUpdate = alDBUpdate
    Left = 132
    Top = 8
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 11
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object datMTOPO: TFDQuery
    Connection = dmMTO.conMPCS
    SQL.Strings = (
      'SELECT '
      #9' PONum'
      #9',GLAccount'
      #9',FreightPrice'
      'FROM MTO_PO'
      'WHERE PONum = :PONum')
    Left = 112
    Top = 65
    ParamData = <
      item
        Name = 'PONUM'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
end
