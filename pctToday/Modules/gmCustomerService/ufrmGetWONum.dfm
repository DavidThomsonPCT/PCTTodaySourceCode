object frmGetWONum: TfrmGetWONum
  Left = 1001
  Top = 188
  Caption = 'Assign WO #'
  ClientHeight = 110
  ClientWidth = 231
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object lblWOnum: TLabel
    Left = 43
    Top = 32
    Width = 53
    Height = 13
    Hint = 'Assign a workorder number'
    Alignment = taRightJustify
    Caption = 'New WO #'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
    Transparent = True
  end
  object btnCreateWO: TButton
    Left = 8
    Top = 67
    Width = 215
    Height = 21
    Caption = 'Convert Customer Request to Workorder'
    Default = True
    TabOrder = 0
    OnClick = btnCreateWOClick
  end
  object edWONum: TcxTextEdit
    Left = 106
    Top = 29
    Enabled = False
    Properties.Alignment.Horz = taCenter
    Style.TextStyle = [fsBold]
    StyleDisabled.TextColor = clBlack
    TabOrder = 1
    Text = 'edWONum'
    Width = 91
  end
end
