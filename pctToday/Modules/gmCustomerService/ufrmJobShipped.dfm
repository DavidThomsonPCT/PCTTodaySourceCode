inherited frmJobShipped: TfrmJobShipped
  Left = 1304
  Top = 204
  Caption = 'Job Shipped Form'
  ClientHeight = 131
  ClientWidth = 211
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 229
  ExplicitHeight = 172
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 112
    Width = 211
    ExplicitTop = 112
    ExplicitWidth = 211
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 211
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
      ImageIndex = 15
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 47
      Top = 0
      Caption = 'btnCancel'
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
    Width = 211
    Height = 73
    Align = alClient
    TabOrder = 2
    object Label1: TLabel
      Left = 22
      Top = 32
      Width = 64
      Height = 13
      Caption = 'Shipped Date'
    end
    object dbShipped: TcxDBDateEdit
      Left = 92
      Top = 29
      DataBinding.DataField = 'Shipped'
      DataBinding.DataSource = dmWorkorder.dsShipped
      TabOrder = 0
      Width = 100
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 132
    Top = 6
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 164
    Top = 6
  end
  inherited tmrCheckUpdate: TTimer
    Left = 100
    Top = 6
  end
end
