inherited frmExport: TfrmExport
  Left = 833
  Top = 582
  Caption = 'Export Information'
  ClientHeight = 150
  ClientWidth = 240
  Color = clBtnFace
  ExplicitWidth = 258
  ExplicitHeight = 190
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel [0]
    Left = 22
    Top = 70
    Width = 58
    Height = 13
    Caption = 'Export Date'
    Color = clBtnFace
    ParentColor = False
  end
  object Label2: TLabel [1]
    Left = 33
    Top = 97
    Width = 47
    Height = 13
    Caption = 'Export By'
    Color = clBtnFace
    ParentColor = False
  end
  inherited pctSecureStatusBar: TStatusBar
    Top = 131
    Width = 240
    ExplicitTop = 131
    ExplicitWidth = 240
  end
  object ToolBar1: TToolBar [3]
    Left = 0
    Top = 0
    Width = 240
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmMarketing.imgList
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
  object cbExportDate: TcxDateEdit [4]
    Left = 86
    Top = 67
    Properties.OnEditValueChanged = cbExportDatePropertiesEditValueChanged
    TabOrder = 2
    Width = 121
  end
  object edExportBy: TcxTextEdit [5]
    Left = 86
    Top = 94
    Enabled = False
    TabOrder = 3
    Text = 'edExportBy'
    Width = 121
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 160
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 192
  end
  inherited tmrCheckUpdate: TTimer
    Left = 128
  end
end
