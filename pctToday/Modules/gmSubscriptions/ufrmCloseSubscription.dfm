object frmCloseSubscription: TfrmCloseSubscription
  Left = 0
  Top = 0
  Caption = 'Close Subscription'
  ClientHeight = 229
  ClientWidth = 402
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
    Width = 402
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
    Width = 402
    Height = 188
    Align = alClient
    Buttons = []
    Caption = 'Close Subscription'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 398
    ExplicitHeight = 187
    object Label1: TLabel
      Left = 24
      Top = 27
      Width = 24
      Height = 15
      Caption = 'Date'
      FocusControl = edtClosedDate
    end
    object Label2: TLabel
      Left = 208
      Top = 27
      Width = 13
      Height = 15
      Caption = 'By'
      FocusControl = edtClosedBy
    end
    object Label3: TLabel
      Left = 10
      Top = 56
      Width = 38
      Height = 15
      Caption = 'Reason'
    end
    object edtClosedDate: TcxDBDateEdit
      Left = 54
      Top = 24
      DataBinding.DataField = 'ClosedDate'
      DataBinding.DataSource = dsSubscription
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.OnChange = edtClosedDatePropertiesChange
      TabOrder = 0
      Width = 121
    end
    object edtClosedBy: TcxDBTextEdit
      Left = 227
      Top = 24
      DataBinding.DataField = 'ClosedBy'
      DataBinding.DataSource = dsSubscription
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 121
    end
    object mClosedReason: TcxDBMemo
      Left = 54
      Top = 53
      DataBinding.DataField = 'ClosedReason'
      DataBinding.DataSource = dsSubscription
      TabOrder = 2
      Height = 113
      Width = 297
    end
  end
  object alDB: TActionList
    Images = dmSubscriptions.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 272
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
    Left = 224
    Top = 129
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
    Left = 264
    Top = 128
  end
end
