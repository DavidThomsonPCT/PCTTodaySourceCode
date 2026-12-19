object frmLoginInfo: TfrmLoginInfo
  Left = 0
  Top = 0
  Caption = 'Subscription Login Info'
  ClientHeight = 138
  ClientWidth = 366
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
    Width = 366
    Height = 41
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 398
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
      Images = dmSubscriptions.ButtonImageList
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
  object pnlClose: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 366
    Height = 97
    Align = alClient
    Buttons = []
    Caption = 'Subscription Login Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitTop = 33
    ExplicitWidth = 402
    ExplicitHeight = 188
    object Label2: TLabel
      Left = 32
      Top = 27
      Width = 53
      Height = 15
      Caption = 'Username'
      FocusControl = edtLoginUser
    end
    object Label1: TLabel
      Left = 32
      Top = 56
      Width = 50
      Height = 15
      Caption = 'Password'
      FocusControl = edtLoginPassword
    end
    object edtLoginUser: TcxDBTextEdit
      Left = 91
      Top = 24
      DataBinding.DataField = 'LoginUser'
      DataBinding.DataSource = dsSubscription
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 200
    end
    object edtLoginPassword: TcxDBTextEdit
      Left = 91
      Top = 53
      DataBinding.DataField = 'LoginPassword'
      DataBinding.DataSource = dsSubscription
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 200
    end
  end
  object alDB: TActionList
    Images = dmSubscriptions.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 144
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
  object datSubscription: TFDQuery
    Connection = dmSubscriptions.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'S.ID'
      #9',S.Company'
      #9',S.Product'
      #9',S.Notes'
      #9',S.PurchasedDate'
      #9',S.RenewalPeriodID'
      #9',S.PaymentID'
      #9',S.Amount'
      #9',S.SeatCount'
      #9',S.AdminUser'
      #9',S.LoginUser'
      #9',S.LoginPassword'
      #9',S.ClosedDate'
      #9',S.ClosedBy'
      #9',S.ClosedReason'
      'FROM Subscriptions S'
      'WHERE S.ID = :ID')
    Left = 112
    Top = 81
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsSubscription: TDataSource
    DataSet = datSubscription
    Left = 168
    Top = 80
  end
end
