object frmChangeLog: TfrmChangeLog
  Left = 964
  Top = 447
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = 'Change Log'
  ClientHeight = 290
  ClientWidth = 339
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlInfo: TPanel
    Left = 0
    Top = 0
    Width = 339
    Height = 251
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 0
    ExplicitWidth = 213
    ExplicitHeight = 167
    object lblNewDate: TcxLabel
      Left = 18
      Top = 8
      Caption = 'New Date'
    end
    object lblContact: TcxLabel
      Left = 27
      Top = 32
      Caption = 'Contact'
    end
    object lblNotes: TcxLabel
      Left = 0
      Top = 64
      Caption = 'Comments:'
    end
    object edNewDate: TcxDBDateEdit
      Left = 72
      Top = 8
      DataBinding.DataField = 'changeto'
      DataBinding.DataSource = dmJobDataEntry.dsChangeLog
      TabOrder = 3
      Width = 121
    end
    object edContact: TcxDBTextEdit
      Left = 72
      Top = 32
      DataBinding.DataField = 'Contact'
      DataBinding.DataSource = dmJobDataEntry.dsChangeLog
      TabOrder = 4
      Width = 121
    end
    object memoComments: TcxDBMemo
      Left = 0
      Top = 162
      Align = alBottom
      DataBinding.DataField = 'why'
      DataBinding.DataSource = dmJobDataEntry.dsChangeLog
      Properties.WantReturns = False
      TabOrder = 5
      ExplicitTop = 78
      Height = 89
      Width = 339
    end
  end
  object pnlButtons: TPanel
    Left = 0
    Top = 251
    Width = 339
    Height = 39
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 1
    object btnCancel: TcxButton
      Left = 8
      Top = 8
      Width = 80
      Height = 25
      Caption = 'Cancel'
      LookAndFeel.Kind = lfOffice11
      ModalResult = 2
      TabOrder = 0
      OnClick = btnCancelClick
    end
    object btnOK: TcxButton
      Left = 125
      Top = 8
      Width = 80
      Height = 25
      Caption = 'OK'
      LookAndFeel.Kind = lfOffice11
      TabOrder = 1
      OnClick = btnOKClick
    end
  end
  object JvComputerInfoEx1: TJvComputerInfoEx
    Left = 28
    Top = 98
  end
end
