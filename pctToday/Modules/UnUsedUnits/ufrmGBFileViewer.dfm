inherited frmGBFileViewer: TfrmGBFileViewer
  Left = 668
  Top = 210
  Caption = 'pctFileViewer'
  ClientHeight = 321
  Menu = MainMenu1
  OldCreateOrder = True
  ExplicitLeft = 668
  ExplicitTop = 210
  PixelsPerInch = 96
  TextHeight = 13
  inherited JvGradient1: TJvGradient
    Height = 302
    ExplicitHeight = 304
  end
  inherited pctSecureStatusBar: TStatusBar
    Top = 302
    ExplicitTop = 304
  end
  object Memo1: TMemo [2]
    Left = 7
    Top = 9
    Width = 563
    Height = 284
    Anchors = [akLeft, akTop, akRight, akBottom]
    Color = clInfoBk
    ScrollBars = ssBoth
    TabOrder = 1
  end
  object MainMenu1: TMainMenu
    Left = 80
    Top = 92
    object File1: TMenuItem
      Caption = '&File'
      object Open1: TMenuItem
        Caption = '&Open'
        OnClick = Open1Click
      end
      object N1: TMenuItem
        Caption = '-'
      end
      object Exit1: TMenuItem
        Caption = '&Exit'
        OnClick = Exit1Click
      end
    end
  end
  object JvOpenDialog1: TJvOpenDialog
    Height = 0
    Width = 0
    Left = 194
    Top = 74
  end
end
