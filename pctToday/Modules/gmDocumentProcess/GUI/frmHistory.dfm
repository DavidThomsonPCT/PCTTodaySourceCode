object frmHistory: TfrmHistory
  Left = 0
  Top = 0
  Caption = 'Processing History'
  ClientHeight = 561
  ClientWidth = 884
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnShow = FormShow
  TextHeight = 15
  object grdHistory: TDBGrid
    Left = 0
    Top = 0
    Width = 884
    Height = 526
    Align = alClient
    DataSource = dsHistory
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
  end
  object btnClose: TButton
    Left = 0
    Top = 526
    Width = 884
    Height = 35
    Align = alBottom
    Caption = 'Close'
    TabOrder = 1
    OnClick = btnCloseClick
  end
  object dsHistory: TDataSource
    Left = 224
    Top = 104
  end
  object qryHistory: TFDQuery
    Left = 152
    Top = 104
  end
end
