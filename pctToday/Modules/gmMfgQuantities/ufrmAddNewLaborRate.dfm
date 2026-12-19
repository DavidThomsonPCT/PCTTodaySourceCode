inherited frmAddNewLaborRate: TfrmAddNewLaborRate
  Left = 1127
  Top = 256
  Caption = 'Labor Rate Data Entry Form'
  ClientHeight = 140
  ClientWidth = 252
  ExplicitWidth = 270
  ExplicitHeight = 180
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 121
    Width = 252
    ExplicitTop = 220
    ExplicitWidth = 243
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 252
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmMfgQuantities.imgList
    TabOrder = 1
    ExplicitWidth = 243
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
    object ToolButton2: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 13
      Style = tbsSeparator
    end
  end
  object pnlJobInfo: TJvCaptionPanel [2]
    Left = 0
    Top = 39
    Width = 252
    Height = 82
    Align = alClient
    Buttons = []
    Caption = 'New Labor Rate Information:'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object lblJobnum: TcxLabel
      Left = 33
      Top = 35
      Caption = 'Department'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object cbDepartment: TcxComboBox
      Left = 100
      Top = 34
      TabOrder = 1
      OnEnter = cbDepartmentEnter
      Width = 121
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 160
    Top = 6
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 192
    Top = 6
  end
  inherited tmrCheckUpdate: TTimer
    Left = 128
    Top = 6
  end
end
