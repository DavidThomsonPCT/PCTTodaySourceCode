object MainForm: TMainForm
  Left = 0
  Top = 0
  Caption = 'PCT-CoffeeCup Email Reader'
  ClientHeight = 500
  ClientWidth = 950
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnClose = FormClose
  OnCreate = FormCreate
  TextHeight = 15
  object pnlButtons: TPanel
    Left = 0
    Top = 0
    Width = 950
    Height = 49
    Align = alTop
    TabOrder = 0
    object lblStatus: TLabel
      Left = 804
      Top = 18
      Width = 79
      Height = 15
      Caption = 'Not connected'
    end
    object btnTestConnection: TButton
      Left = 16
      Top = 12
      Width = 140
      Height = 27
      Caption = 'Test Connection'
      TabOrder = 0
      OnClick = btnTestConnectionClick
    end
    object btnReadEmails: TButton
      Left = 168
      Top = 12
      Width = 140
      Height = 27
      Caption = 'Read Emails'
      TabOrder = 1
      OnClick = btnReadEmailsClick
    end
    object btnSaveToDatabase: TButton
      Left = 320
      Top = 12
      Width = 270
      Height = 27
      Caption = 'Save to Database and Delete Emails'
      TabOrder = 2
      OnClick = btnSaveToDatabaseClick
    end
    object chkDryRun: TCheckBox
      Left = 602
      Top = 17
      Width = 190
      Height = 17
      Caption = 'Dry Run (no save/delete)'
      TabOrder = 3
      OnClick = chkDryRunClick
    end
  end
  object pnlSubjects: TPanel
    Left = 0
    Top = 49
    Width = 950
    Height = 33
    Align = alTop
    TabOrder = 1
  end
  object pcMain: TPageControl
    Left = 0
    Top = 82
    Width = 950
    Height = 418
    Align = alClient
    TabOrder = 2
  end
end
