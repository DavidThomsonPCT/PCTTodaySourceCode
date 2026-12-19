inherited frmSearch: TfrmSearch
  Left = 1507
  Top = 469
  Caption = 'Job Add-On Request Form'
  ClientHeight = 207
  ClientWidth = 243
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 261
  ExplicitHeight = 248
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 188
    Width = 243
    ExplicitTop = 178
    ExplicitWidth = 233
  end
  object Panel1: TPanel [1]
    Left = 0
    Top = 0
    Width = 243
    Height = 188
    Align = alClient
    TabOrder = 1
    ExplicitWidth = 233
    ExplicitHeight = 178
    object Label1: TLabel
      Left = 56
      Top = 69
      Width = 28
      Height = 13
      Caption = 'Job #'
    end
    object Label2: TLabel
      Left = 27
      Top = 101
      Width = 57
      Height = 13
      Caption = 'Next Part #'
    end
    object Label3: TLabel
      Left = 21
      Top = 18
      Width = 188
      Height = 26
      Caption = 
        'Please enter the Job # that you would like to create an add-on f' +
        'or:'
      WordWrap = True
    end
    object edJobNumSearch: TcxTextEdit
      Left = 90
      Top = 66
      TabOrder = 0
      Width = 100
    end
    object edPartSearch: TcxTextEdit
      Left = 90
      Top = 98
      TabStop = False
      Enabled = False
      TabOrder = 3
      Width = 50
    end
    object btnAddon: TcxButton
      Left = 129
      Top = 142
      Width = 80
      Height = 25
      Caption = 'Create Add-On'
      LookAndFeel.Kind = lfStandard
      TabOrder = 2
      OnClick = btnAddonClick
    end
    object btnSearch: TcxButton
      Left = 18
      Top = 142
      Width = 80
      Height = 25
      Caption = 'Search'
      LookAndFeel.Kind = lfStandard
      TabOrder = 1
      OnClick = btnSearchClick
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 104
    Top = 20
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 144
    Top = 20
  end
  inherited tmrCheckUpdate: TTimer
    Left = 72
    Top = 20
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 68
    Top = 80
  end
  object qryFindJob: TFDQuery
    Connection = dmPctToday.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    Left = 160
    Top = 88
  end
end
