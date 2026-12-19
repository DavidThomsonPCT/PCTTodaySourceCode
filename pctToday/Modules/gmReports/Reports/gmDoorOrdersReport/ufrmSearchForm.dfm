inherited frmSearchForm: TfrmSearchForm
  Left = 1228
  Top = 478
  Caption = 'Search Form'
  ClientHeight = 143
  ClientWidth = 297
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 124
    Width = 297
  end
  object pnlJobSearch: TJvCaptionPanel [1]
    Left = 0
    Top = 0
    Width = 297
    Height = 124
    Align = alClient
    Buttons = []
    Caption = ''
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label1: TLabel
      Left = 30
      Top = 43
      Width = 28
      Height = 13
      Caption = 'Job #'
    end
    object Label2: TLabel
      Left = 168
      Top = 43
      Width = 20
      Height = 13
      Caption = 'Part'
    end
    object edJobNum: TcxTextEdit
      Left = 64
      Top = 40
      TabOrder = 0
      Width = 91
    end
    object btnJobSearch: TButton
      Left = 108
      Top = 77
      Width = 83
      Height = 25
      Caption = 'Search'
      TabOrder = 1
      OnClick = btnJobSearchClick
    end
    object edPart: TcxTextEdit
      Left = 194
      Top = 40
      TabOrder = 2
      Width = 49
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 204
    Top = 65524
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 236
    Top = 65524
  end
  inherited tmrCheckUpdate: TTimer
    Left = 172
    Top = 65524
  end
end
