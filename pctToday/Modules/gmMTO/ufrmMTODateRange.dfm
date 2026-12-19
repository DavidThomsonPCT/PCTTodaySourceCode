object frmMTODateRange: TfrmMTODateRange
  Left = 1084
  Top = 278
  Caption = 'MTO Date Range'
  ClientHeight = 103
  ClientWidth = 233
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OnShow = FormShow
  TextHeight = 13
  object edStartDate: TcxDateEdit
    Left = 88
    Top = 16
    Properties.ImmediatePost = True
    Properties.SaveTime = False
    Properties.ShowTime = False
    TabOrder = 0
    Width = 121
  end
  object edEndDate: TcxDateEdit
    Left = 88
    Top = 43
    Properties.ImmediatePost = True
    Properties.SaveTime = False
    Properties.ShowTime = False
    TabOrder = 1
    Width = 121
  end
  object lblFrom: TcxLabel
    Left = 24
    Top = 17
    Caption = 'Start Date:'
    TabOrder = 2
  end
  object lblEndDate: TcxLabel
    Left = 30
    Top = 44
    Caption = 'End Date:'
    TabOrder = 3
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
