object frmChangeSelectedRecordSpelling: TfrmChangeSelectedRecordSpelling
  Left = 254
  Top = 137
  BorderStyle = bsDialog
  Caption = 'Change Spelling'
  ClientHeight = 114
  ClientWidth = 320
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
  object lblChngTo: TLabel
    Left = 40
    Top = 52
    Width = 56
    Height = 13
    Caption = 'Change To:'
  end
  object lblCurrSpelling: TLabel
    Left = 16
    Top = 25
    Width = 80
    Height = 13
    Caption = 'Current Spelling:'
  end
  object edtCurrentSpelling: TEdit
    Left = 104
    Top = 24
    Width = 200
    Height = 21
    ReadOnly = True
    TabOrder = 0
  end
  object btnChange: TButton
    Left = 176
    Top = 80
    Width = 113
    Height = 25
    Hint = 'Post changes to the database'
    Caption = 'Change'
    Default = True
    ParentShowHint = False
    ShowHint = True
    TabOrder = 3
    OnClick = btnChangeClick
  end
  object btnCancel: TButton
    Left = 40
    Top = 80
    Width = 113
    Height = 25
    Hint = 'Cancel changes'
    Caption = 'Cancel'
    ModalResult = 2
    ParentShowHint = False
    ShowHint = True
    TabOrder = 2
  end
  object cbChangeTo: TcxComboBox
    Left = 104
    Top = 48
    Properties.IncrementalSearch = False
    Properties.Sorted = True
    Style.LookAndFeel.Kind = lfStandard
    StyleDisabled.LookAndFeel.Kind = lfStandard
    StyleFocused.LookAndFeel.Kind = lfStandard
    StyleHot.LookAndFeel.Kind = lfStandard
    TabOrder = 1
    Width = 201
  end
  object qryChange: TADOQuery
    CursorType = ctStatic
    Parameters = <>
    Left = 152
  end
  object cmdChange: TADOCommand
    CommandTimeout = 9999999
    Parameters = <>
    Left = 176
  end
  object JvComputerInfoEx1: TJvComputerInfoEx
    Left = 204
  end
end
