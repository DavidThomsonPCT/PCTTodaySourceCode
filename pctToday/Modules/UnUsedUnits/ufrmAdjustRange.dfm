inherited frmAdjustRange: TfrmAdjustRange
  Left = 1267
  Top = 455
  Caption = 'Adjust Range'
  ClientHeight = 201
  ClientWidth = 233
  Color = clBtnFace
  ExplicitWidth = 251
  ExplicitHeight = 241
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 182
    Width = 233
    ExplicitLeft = 1
    ExplicitTop = 952
    ExplicitWidth = 969
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 233
    Height = 47
    ButtonHeight = 40
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmMfgQuantities.imgList
    TabOrder = 1
    object ToolButton2: TToolButton
      Left = 0
      Top = 0
      Width = 9
      Caption = 'ToolButton2'
      ImageIndex = 1
      Style = tbsSeparator
    end
    object btnPost: TToolButton
      Left = 9
      Top = 0
      Caption = 'btnPost'
      ImageIndex = 11
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 48
      Top = 0
      Caption = 'btnCancel'
      ImageIndex = 12
      ParentShowHint = False
      ShowHint = True
      OnClick = btnCancelClick
    end
    object ToolButton1: TToolButton
      Left = 87
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      ImageIndex = 13
      Style = tbsSeparator
    end
  end
  object pnlCS: TJvCaptionPanel [2]
    Left = 0
    Top = 47
    Width = 233
    Height = 135
    Align = alClient
    Buttons = []
    Caption = 'Adjust Range'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Verdana'
    Font.Style = []
    OutlookLook = True
    ParentFont = False
    Resizable = False
    TabOrder = 2
    object Label1: TLabel
      Left = 24
      Top = 96
      Width = 69
      Height = 13
      Caption = 'Adjusted By'
    end
    object Label2: TLabel
      Left = 12
      Top = 69
      Width = 81
      Height = 13
      Caption = 'Adjusted Date'
    end
    object cxLabel38: TcxLabel
      Left = 24
      Top = 40
      Caption = 'Adjustment'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object cxAdjust: TcxTextEdit
      Left = 99
      Top = 39
      Properties.OnEditValueChanged = cxTextEdit1PropertiesEditValueChanged
      TabOrder = 1
      Width = 90
    end
    object cxAdjustBy: TcxTextEdit
      Left = 99
      Top = 93
      Enabled = False
      TabOrder = 2
      Width = 90
    end
    object cxAdjustDate: TcxDateEdit
      Left = 99
      Top = 66
      Enabled = False
      TabOrder = 3
      Width = 90
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 180
    Top = 6
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 196
    Top = 24
  end
  inherited tmrCheckUpdate: TTimer
    Left = 148
    Top = 6
  end
end
