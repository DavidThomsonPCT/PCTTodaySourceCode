object frmBiggerNotes: TfrmBiggerNotes
  Left = 0
  Top = 0
  Caption = 'Notes'
  ClientHeight = 820
  ClientWidth = 935
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  DesignSize = (
    935
    820)
  TextHeight = 15
  object mNotes: TcxDBMemo
    Left = 7
    Top = 47
    Anchors = [akLeft, akTop, akRight, akBottom]
    DataBinding.DataSource = dsNotes
    TabOrder = 0
    Height = 765
    Width = 921
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 935
    Height = 41
    Align = alTop
    TabOrder = 1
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
      Images = dmBuilderBillingProfiles.ButtonImageList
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
  object alDB: TActionList
    Images = dmBuilderBillingProfiles.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 96
    Top = 136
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
  object datNotes: TFDQuery
    Connection = dmBuilderBillingProfiles.conMPCS
    SQL.Strings = (
      'SELECT ID, BillingNotes, PaymentCycleNotes'
      'FROM BuilderBillingProfiles'
      'WHERE ID = :ID ')
    Left = 280
    Top = 88
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsNotes: TDataSource
    DataSet = datNotes
    Left = 280
    Top = 144
  end
end
