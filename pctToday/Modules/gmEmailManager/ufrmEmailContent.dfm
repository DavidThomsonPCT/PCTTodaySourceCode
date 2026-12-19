object frmEmailContent: TfrmEmailContent
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'Email Content'
  ClientHeight = 750
  ClientWidth = 639
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlContent: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 639
    Height = 709
    Align = alClient
    Buttons = []
    Caption = 'Content'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    ExplicitLeft = 8
    ExplicitTop = 64
    ExplicitWidth = 609
    ExplicitHeight = 654
    object edtEmailContent: TcxDBMemo
      Left = 1
      Top = 24
      Align = alClient
      DataBinding.DataField = 'EmailContent'
      DataBinding.DataSource = dsEmailContent
      TabOrder = 0
      ExplicitLeft = 24
      ExplicitTop = 8
      Height = 678
      Width = 631
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 639
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitLeft = -590
    ExplicitWidth = 1229
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmEmailManager.ButtonImageList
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
  object datEmailContent: TADODataSet
    Connection = dmEmailManager.conMPCS
    CursorType = ctStatic
    CommandText = 'SELECT ID, EmailContent'#13#10'FROM pctEmails'#13#10'WHERE ID = :ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 302
    Top = 216
  end
  object dsEmailContent: TDataSource
    DataSet = datEmailContent
    Left = 302
    Top = 272
  end
  object alDB: TActionList
    Images = dmEmailManager.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 176
    Top = 240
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
    end
  end
end
