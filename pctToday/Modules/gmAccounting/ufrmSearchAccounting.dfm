object frmSearchAccounting: TfrmSearchAccounting
  Left = 751
  Top = 193
  BorderIcons = [biSystemMenu]
  Caption = 'Job Search'
  ClientHeight = 136
  ClientWidth = 354
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poMainFormCenter
  TextHeight = 13
  object lblText: TcxLabel
    Left = 108
    Top = 21
    Caption = 'Enter Job Number to Find:'
    TabOrder = 0
  end
  object edSearchValue: TcxTextEdit
    Left = 94
    Top = 54
    TabOrder = 1
    Width = 167
  end
  object btnCancel: TBitBtn
    Left = 94
    Top = 98
    Width = 75
    Height = 25
    Cancel = True
    Caption = '&Cancel'
    ModalResult = 2
    NumGlyphs = 2
    TabOrder = 2
    OnClick = btnCancelClick
  end
  object btnSearch: TBitBtn
    Left = 186
    Top = 98
    Width = 75
    Height = 25
    Caption = '&Search'
    Default = True
    NumGlyphs = 2
    TabOrder = 3
    OnClick = btnSearchClick
  end
end
