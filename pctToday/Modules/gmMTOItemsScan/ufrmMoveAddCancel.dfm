object frmMoveAddCancel: TfrmMoveAddCancel
  Left = 0
  Top = 0
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Move Add Cancel'
  ClientHeight = 42
  ClientWidth = 522
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  TextHeight = 15
  object btnMove: TButton
    Left = 18
    Top = 9
    Width = 95
    Height = 25
    Caption = 'Move Item'
    ModalResult = 7
    TabOrder = 0
  end
  object btnAddItem: TButton
    Left = 218
    Top = 9
    Width = 95
    Height = 25
    Caption = 'Add Item'
    ModalResult = 5
    TabOrder = 1
  end
  object btnCancel: TButton
    Left = 419
    Top = 9
    Width = 95
    Height = 25
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 2
  end
end
