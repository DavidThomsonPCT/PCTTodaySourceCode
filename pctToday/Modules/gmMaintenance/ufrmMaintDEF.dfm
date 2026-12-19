inherited PCTSecureForm1: TPCTSecureForm1
  Left = 697
  Top = 408
  Caption = 'PCTSecureForm1'
  ClientHeight = 359
  ExplicitWidth = 672
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 340
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 658
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmMaintenance.imgList
    TabOrder = 1
    ExplicitWidth = 662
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
      Caption = 'btnPost'
      ImageIndex = 11
    end
    object btnCancel: TToolButton
      Left = 47
      Top = 0
      Caption = 'btnCancel'
      ImageIndex = 12
    end
    object ToolButton4: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 1
      Style = tbsSeparator
    end
  end
end
