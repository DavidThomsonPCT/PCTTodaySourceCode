object frmMainForm: TfrmMainForm
  Left = 0
  Top = 0
  Caption = 'Document Process'
  ClientHeight = 700
  ClientWidth = 1000
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  Visible = True
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 15
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 1000
    Height = 50
    Align = alTop
    TabOrder = 0
    object btnProcessNow: TButton
      Left = 10
      Top = 10
      Width = 120
      Height = 25
      Caption = 'Process Now'
      TabOrder = 0
      OnClick = btnProcessNowClick
    end
    object btnRefresh: TButton
      Left = 140
      Top = 10
      Width = 120
      Height = 25
      Caption = 'Refresh'
      TabOrder = 1
      OnClick = btnRefreshClick
    end
    object btnSettings: TButton
      Left = 270
      Top = 10
      Width = 120
      Height = 25
      Caption = 'Settings'
      TabOrder = 2
      OnClick = btnSettingsClick
    end
    object btnHistory: TButton
      Left = 400
      Top = 10
      Width = 120
      Height = 25
      Caption = 'History'
      TabOrder = 3
      OnClick = btnHistoryClick
    end
  end
  object grpStatus: TGroupBox
    Left = 0
    Top = 50
    Width = 1000
    Height = 87
    Align = alTop
    Caption = 'Status'
    TabOrder = 1
    object lblFilesToday: TLabel
      Left = 20
      Top = 25
      Width = 58
      Height = 15
      Caption = 'Files Today'
    end
    object lblPendingFiles: TLabel
      Left = 20
      Top = 50
      Width = 70
      Height = 15
      Caption = 'Pending Files'
    end
    object lblLastRun: TLabel
      Left = 250
      Top = 25
      Width = 45
      Height = 15
      Caption = 'Last Run'
    end
    object lblErrors: TLabel
      Left = 250
      Top = 50
      Width = 30
      Height = 15
      Caption = 'Errors'
    end
  end
  object MemoLog: TMemo
    Left = 0
    Top = 137
    Width = 1000
    Height = 544
    Align = alClient
    ScrollBars = ssVertical
    TabOrder = 2
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 681
    Width = 1000
    Height = 19
    Panels = <>
  end
  object tmrRefresh: TTimer
    OnTimer = tmrRefreshTimer
    Left = 104
    Top = 216
  end
end
