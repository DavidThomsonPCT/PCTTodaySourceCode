inherited frmJobSearch: TfrmJobSearch
  Left = 1390
  Top = 92
  Caption = 'Job Search'
  ClientHeight = 121
  ClientWidth = 167
  ExplicitWidth = 185
  ExplicitHeight = 161
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 102
    Width = 167
    ExplicitTop = 110
    ExplicitWidth = 173
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 167
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmMfgQuantities.imgList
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
    object ToolButton2: TToolButton
      Left = 47
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 1
      Style = tbsSeparator
    end
  end
  object Panel1: TPanel [2]
    Left = 0
    Top = 39
    Width = 167
    Height = 63
    Align = alClient
    TabOrder = 2
    object Label1: TLabel
      Left = 37
      Top = 25
      Width = 31
      Height = 13
      Caption = 'Job ID'
    end
    object edJobID: TcxTextEdit
      Left = 74
      Top = 22
      TabOrder = 0
      Width = 48
    end
  end
end
