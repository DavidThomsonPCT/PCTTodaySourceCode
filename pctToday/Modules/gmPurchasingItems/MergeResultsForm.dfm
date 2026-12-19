object frmMergeResults: TfrmMergeResults
  Left = 0
  Top = 0
  Caption = 'Merge Results'
  ClientHeight = 800
  ClientWidth = 1200
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  TextHeight = 15
  object btnRefresh: TButton
    Left = 8
    Top = 8
    Width = 100
    Height = 25
    Caption = 'Refresh'
    TabOrder = 0
    OnClick = btnRefreshClick
  end
  object grdSummary: TDBGrid
    Left = 8
    Top = 40
    Width = 1184
    Height = 80
    DataSource = dsSummary
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
  end
  object grdInserted: TDBGrid
    Left = 8
    Top = 136
    Width = 1184
    Height = 280
    DataSource = dsInserted
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
  end
  object grdUpdated: TDBGrid
    Left = 8
    Top = 432
    Width = 1184
    Height = 340
    DataSource = dsUpdated
    TabOrder = 3
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
  end
  object dsSummary: TDataSource
    Left = 200
    Top = 328
  end
  object dsInserted: TDataSource
    Left = 240
    Top = 328
  end
  object dsUpdated: TDataSource
    Left = 280
    Top = 328
  end
  object qrySummary: TFDQuery
    Left = 200
    Top = 272
  end
  object qryInserted: TFDQuery
    Left = 240
    Top = 272
  end
  object qryUpdated: TFDQuery
    Left = 280
    Top = 272
  end
end
