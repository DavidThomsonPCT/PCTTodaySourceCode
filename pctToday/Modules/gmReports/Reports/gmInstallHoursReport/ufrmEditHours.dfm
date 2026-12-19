inherited frmEditHours: TfrmEditHours
  Left = 1373
  Top = 181
  Caption = 'Edit Total Hours'
  ClientHeight = 122
  ClientWidth = 165
  ExplicitWidth = 183
  ExplicitHeight = 162
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 103
    Width = 165
    ExplicitTop = 103
    ExplicitWidth = 165
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 165
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmInstallHours.imgList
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
      ImageIndex = 11
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 47
      Top = 0
      Caption = 'btnCancel'
      ImageIndex = 12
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
    Width = 165
    Height = 64
    Align = alClient
    TabOrder = 2
    object Label1: TLabel
      Left = 14
      Top = 28
      Width = 55
      Height = 13
      Caption = 'Total Hours'
    end
    object edHours: TcxTextEdit
      Left = 75
      Top = 25
      TabOrder = 0
      Width = 70
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 152
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 184
  end
  inherited tmrCheckUpdate: TTimer
    Left = 120
  end
end
