object frmPurposeDateRange: TfrmPurposeDateRange
  Left = 1254
  Top = 285
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = 'Select a Date Range'
  ClientHeight = 104
  ClientWidth = 237
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object edStartDate: TcxDateEdit
    Left = 88
    Top = 16
    Properties.DateButtons = [btnClear, btnToday]
    Properties.ImmediatePost = True
    Properties.SaveTime = False
    Properties.ShowTime = False
    TabOrder = 0
    Width = 121
  end
  object lblFrom: TcxLabel
    Left = 24
    Top = 16
    Caption = 'Start Date:'
  end
  object lblEndDate: TcxLabel
    Left = 27
    Top = 40
    Caption = 'End Date:'
  end
  object edEndDate: TcxDateEdit
    Left = 88
    Top = 40
    Properties.DateButtons = [btnClear, btnToday]
    Properties.ImmediatePost = True
    Properties.SaveTime = False
    Properties.ShowTime = False
    TabOrder = 3
    Width = 121
  end
  object btnOK: TcxButton
    Left = 120
    Top = 72
    Width = 75
    Height = 25
    Caption = 'OK'
    Default = True
    LookAndFeel.Kind = lfOffice11
    TabOrder = 4
    OnClick = btnOKClick
  end
  object btnCancel: TcxButton
    Left = 32
    Top = 72
    Width = 75
    Height = 25
    Caption = 'Cancel'
    LookAndFeel.Kind = lfOffice11
    ModalResult = 2
    TabOrder = 5
  end
end
