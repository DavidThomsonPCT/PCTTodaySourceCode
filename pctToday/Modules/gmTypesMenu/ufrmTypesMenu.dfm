inherited frmTypesMenu: TfrmTypesMenu
  Left = 2104
  Top = 53
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Types / Reasons'
  ClientHeight = 446
  ClientWidth = 339
  Position = poOwnerFormCenter
  ExplicitWidth = 347
  ExplicitHeight = 477
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 427
    Width = 339
    ExplicitTop = 427
    ExplicitWidth = 339
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 339
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 656
      Height = 39
      Align = alLeft
      Caption = 'ToolBar1'
      TabOrder = 0
    end
  end
  object Panel1: TPanel [2]
    Left = 0
    Top = 41
    Width = 339
    Height = 386
    Align = alClient
    TabOrder = 2
  end
  object Button1: TButton [3]
    Left = 80
    Top = 64
    Width = 169
    Height = 25
    Caption = 'Closed Bid Reasons'
    TabOrder = 3
    OnClick = Button1Click
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 62
    Top = 88
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 62
    Top = 142
  end
  inherited tmrCheckUpdate: TTimer
    Left = 62
    Top = 52
  end
  object JvCreateProcess: TJvCreateProcess
    Left = 136
    Top = 241
  end
end
