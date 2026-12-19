object frmCustomerPaymentApplicationDEF: TfrmCustomerPaymentApplicationDEF
  Left = 2104
  Top = 53
  Caption = 'Customer Payment Application'
  ClientHeight = 126
  ClientWidth = 615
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
    Width = 615
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 611
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 133
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmCustomerPaymentApplication.ButtonImageList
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
      object btnNew: TToolButton
        Left = 94
        Top = 0
        Action = acNew
      end
    end
  end
  object pnlApplication: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 615
    Height = 85
    Align = alClient
    Buttons = []
    Caption = 'Application'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    ExplicitWidth = 611
    ExplicitHeight = 84
    object Label1: TLabel
      Left = 11
      Top = 27
      Width = 92
      Height = 15
      Alignment = taRightJustify
      Caption = 'Payment Application'
    end
    object edtDescription: TcxDBTextEdit
      Left = 109
      Top = 24
      DataBinding.DataField = 'Application'
      DataBinding.DataSource = dsApplication
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      Width = 332
    end
  end
  object alDB: TActionList
    Images = dmCustomerPaymentApplication.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 400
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
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      ImageIndex = 2
      OnExecute = acNewExecute
    end
  end
  object dsApplication: TDataSource
    DataSet = datApplication
    Left = 232
    Top = 48
  end
  object datApplication: TFDQuery
    Connection = dmCustomerPaymentApplication.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM CustomerPaymentApplication '
      'WHERE ID = :ID')
    Left = 160
    Top = 49
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
end
