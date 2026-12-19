inherited frmDateChange: TfrmDateChange
  Left = 1005
  Top = 496
  Caption = 'Customer Expected Delivery Form'
  ClientHeight = 122
  ClientWidth = 276
  Color = clBtnFace
  ExplicitWidth = 294
  ExplicitHeight = 162
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel [0]
    Left = 8
    Top = 67
    Width = 136
    Height = 13
    Caption = 'Customer Expected Delivery'
  end
  inherited pctSecureStatusBar: TStatusBar
    Top = 103
    Width = 276
    ExplicitTop = 103
    ExplicitWidth = 276
  end
  object ToolBar1: TToolBar [2]
    Left = 0
    Top = 0
    Width = 276
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmLeads.imgLstNavButtons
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
      ImageIndex = 19
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 47
      Top = 0
      Caption = 'btnCancel'
      ImageIndex = 18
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
  object cxDBDateEdit1: TcxDBDateEdit [3]
    Left = 150
    Top = 64
    DataBinding.DataField = 'Customer_Expected_Delivery'
    DataBinding.DataSource = dmLeads.dsDateChange
    Properties.DateButtons = [btnClear, btnToday]
    TabOrder = 2
    Width = 100
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 188
    Top = 6
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 220
    Top = 6
  end
  inherited tmrCheckUpdate: TTimer
    Left = 156
    Top = 6
  end
end
