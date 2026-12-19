inherited frmChangePart: TfrmChangePart
  Left = 852
  Top = 476
  Caption = 'Change Part #'
  ClientHeight = 127
  ClientWidth = 217
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 235
  ExplicitHeight = 168
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 108
    Width = 217
    ExplicitTop = 108
    ExplicitWidth = 217
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 217
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmWorkorder.imgList
    TabOrder = 1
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
      Enabled = False
      ImageIndex = 15
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 47
      Top = 0
      Caption = 'btnCancel'
      Enabled = False
      ImageIndex = 14
      OnClick = btnCancelClick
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
  object Panel1: TPanel [2]
    Left = 0
    Top = 39
    Width = 217
    Height = 69
    Align = alClient
    TabOrder = 2
    object Label1: TLabel
      Left = 55
      Top = 32
      Width = 31
      Height = 13
      Caption = 'Part #'
    end
    object cbPart: TcxDBComboBox
      Left = 92
      Top = 29
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dmWorkorder.dsChangePart
      Properties.OnEditValueChanged = cbPartPropertiesEditValueChanged
      TabOrder = 0
      OnEnter = cbPartEnter
      Width = 75
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 140
    Top = 6
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 172
    Top = 6
  end
  inherited tmrCheckUpdate: TTimer
    Left = 108
    Top = 6
  end
end
