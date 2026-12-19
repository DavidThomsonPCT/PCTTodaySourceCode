inherited frmVerifyForm: TfrmVerifyForm
  Left = 1069
  Top = 268
  Caption = 'Verify Contact'
  ClientHeight = 119
  ClientWidth = 215
  ExplicitWidth = 233
  ExplicitHeight = 159
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel [0]
    Left = 8
    Top = 54
    Width = 62
    Height = 13
    Caption = 'Verified Date'
    Color = clBtnFace
    ParentColor = False
  end
  object Label2: TLabel [1]
    Left = 130
    Top = 54
    Width = 51
    Height = 13
    Caption = 'Verified By'
    Color = clBtnFace
    ParentColor = False
  end
  inherited pctSecureStatusBar: TStatusBar
    Top = 100
    Width = 215
    ExplicitTop = 100
    ExplicitWidth = 215
  end
  object ToolBar1: TToolBar [3]
    Left = 0
    Top = 0
    Width = 215
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmContactMgr.imgLstButtonGlyphs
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
      ImageIndex = 10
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
  object edVerifiedBy: TcxDBTextEdit [4]
    Left = 130
    Top = 70
    DataBinding.DataField = 'Verified_By'
    DataBinding.DataSource = dmContactMgr.dsVerifyForm
    Enabled = False
    TabOrder = 2
    Width = 75
  end
  object cbVerifiedDate: TcxDBDateEdit [5]
    Left = 8
    Top = 70
    DataBinding.DataField = 'Verified_Date'
    DataBinding.DataSource = dmContactMgr.dsVerifyForm
    Properties.OnEditValueChanged = cbVerifiedDatePropertiesEditValueChanged
    TabOrder = 3
    Width = 93
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 140
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 172
    Top = 4
  end
  inherited tmrCheckUpdate: TTimer
    Left = 108
    Top = 4
  end
end
