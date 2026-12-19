object frmCancelShopError: TfrmCancelShopError
  Left = 0
  Top = 0
  Caption = 'Cancel Shop Error'
  ClientHeight = 187
  ClientWidth = 514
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
    Width = 514
    Height = 41
    Align = alTop
    TabOrder = 0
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
      Images = dmShopErrors.ButtonImageList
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
    object btnCancelError: TcxButton
      Left = 1192
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Cancel'
      TabOrder = 1
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 514
    Height = 146
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Cancel Shop Error'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object cxLabel1: TcxLabel
      Left = 46
      Top = 24
      Caption = 'Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 74
    end
    object edtCancelledDate: TcxDBDateEdit
      Left = 80
      Top = 23
      DataBinding.DataField = 'CancelledDate'
      DataBinding.DataSource = dsShopError
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnChange = edtCancelledDatePropertiesChange
      TabOrder = 1
      Width = 121
    end
    object cxLabel2: TcxLabel
      Left = 281
      Top = 24
      Caption = 'By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 298
    end
    object edtCancelledBy: TcxDBTextEdit
      Left = 304
      Top = 23
      DataBinding.DataField = 'CancelledBy'
      DataBinding.DataSource = dsShopError
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 121
    end
    object cxLabel3: TcxLabel
      Left = 32
      Top = 53
      Caption = 'Reason'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 74
    end
    object mCancelledReason: TcxDBMemo
      Left = 80
      Top = 52
      DataBinding.DataField = 'CancelledReason'
      DataBinding.DataSource = dsShopError
      TabOrder = 5
      Height = 77
      Width = 345
    end
  end
  object alDB: TActionList
    Images = dmShopErrors.ButtonImageList
    Left = 120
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
      OnUpdate = acCancelUpdate
    end
  end
  object datShopError: TFDQuery
    Connection = dmShopErrors.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM ShopErrors'
      'WHERE ID = :ID')
    Left = 208
    Top = 9
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 136
      end>
  end
  object dsShopError: TDataSource
    DataSet = datShopError
    Left = 248
    Top = 9
  end
end
