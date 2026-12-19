object frmCancelPayment: TfrmCancelPayment
  Left = 0
  Top = 0
  Caption = 'Cancel Payment'
  ClientHeight = 207
  ClientWidth = 446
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
    Width = 446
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
      Images = dmAccounting.imgList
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
    Width = 446
    Height = 166
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Cancel Payment'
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
      Left = 21
      Top = 24
      Caption = 'Cancel Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 88
    end
    object edtCancelledDate: TcxDBDateEdit
      Left = 94
      Top = 23
      DataBinding.DataField = 'CancelledDate'
      DataBinding.DataSource = dsCancel
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 1
      Width = 121
    end
    object cxLabel2: TcxLabel
      Left = 257
      Top = 24
      Caption = 'Cancel By'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 2
      AnchorX = 313
    end
    object edtCancelledBy: TcxDBTextEdit
      Left = 319
      Top = 23
      DataBinding.DataField = 'CancelledBy'
      DataBinding.DataSource = dsCancel
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 95
    end
    object cxLabel3: TcxLabel
      Left = 7
      Top = 53
      Caption = 'Cancel Reason'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 4
      AnchorX = 88
    end
    object mCancelledReason: TcxDBMemo
      Left = 94
      Top = 52
      DataBinding.DataField = 'CancelledReason'
      DataBinding.DataSource = dsCancel
      TabOrder = 5
      Height = 89
      Width = 320
    end
  end
  object alDB: TActionList
    Images = dmAccounting.imgList
    OnUpdate = alDBUpdate
    Left = 232
    Top = 32
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 11
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      OnExecute = acCancelExecute
    end
  end
  object datCancel: TFDQuery
    Connection = dmAccounting.conMPCS
    SQL.Strings = (
      'SELECT ID, CancelledDate, CancelledBy, CancelledReason'
      'FROM CustomerPayment'
      'WHERE ID  = :PaymentID')
    Left = 176
    Top = 89
    ParamData = <
      item
        Name = 'PAYMENTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsCancel: TDataSource
    DataSet = datCancel
    OnStateChange = dsCancelStateChange
    Left = 176
    Top = 145
  end
end
