inherited frmPOSearch: TfrmPOSearch
  Left = 2292
  Top = 348
  Caption = 'PO # Search Form'
  ClientHeight = 141
  ClientWidth = 210
  ExplicitWidth = 224
  ExplicitHeight = 181
  TextHeight = 13
  object Label1: TLabel [0]
    Left = 8
    Top = 62
    Width = 86
    Height = 13
    Caption = 'Purchase Order #'
    Color = clBtnFace
    ParentColor = False
  end
  object Label2: TLabel [1]
    Left = 27
    Top = 94
    Width = 67
    Height = 13
    Caption = 'Work Order #'
    Color = clBtnFace
    ParentColor = False
  end
  inherited pctSecureStatusBar: TStatusBar
    Top = 122
    Width = 210
    ExplicitTop = 121
    ExplicitWidth = 206
  end
  object ToolBar1: TToolBar [3]
    Left = 0
    Top = 0
    Width = 210
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmWorkorder.imgList
    TabOrder = 1
    ExplicitWidth = 206
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      Style = tbsSeparator
    end
    object btnSearch: TToolButton
      Left = 8
      Top = 0
      Caption = 'btnSearch'
      ImageIndex = 24
      ParentShowHint = False
      ShowHint = True
      OnClick = btnSearchClick
    end
    object btnCancel: TToolButton
      Left = 47
      Top = 0
      Hint = 'Clear Form...'
      Caption = 'btnCancel'
      ImageIndex = 14
      ParentShowHint = False
      ShowHint = True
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
  object edPONum: TcxTextEdit [4]
    Left = 100
    Top = 59
    TabOrder = 2
    Width = 100
  end
  object edWONum: TcxTextEdit [5]
    Left = 100
    Top = 91
    Enabled = False
    TabOrder = 3
    Width = 100
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 132
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 164
    Top = 4
  end
  inherited tmrCheckUpdate: TTimer
    Left = 100
    Top = 4
  end
end
