object frmSQLInfo: TfrmSQLInfo
  Left = 705
  Top = 276
  Caption = 'SQL Information'
  ClientHeight = 742
  ClientWidth = 929
  Color = 15138815
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnCanResize = FormCanResize
  OnResize = FormResize
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object mmo: TMemo
    Left = 8
    Top = 40
    Width = 913
    Height = 161
    ScrollBars = ssVertical
    TabOrder = 0
  end
  object bbExit: TBitBtn
    Left = 838
    Top = 8
    Width = 75
    Height = 25
    Caption = 'E&xit'
    TabOrder = 1
    Kind = bkAbort
  end
  object sgFields: TStringGrid
    Left = 8
    Top = 224
    Width = 913
    Height = 425
    ColCount = 4
    DefaultColWidth = 175
    FixedCols = 0
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goColSizing, goColMoving, goRowSelect, goThumbTracking]
    TabOrder = 2
  end
  object tmr: TTimer
    Enabled = False
    Interval = 300
    OnTimer = tmrTimer
    Left = 704
    Top = 4
  end
end
