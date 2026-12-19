object frmGetMoveCancel: TfrmGetMoveCancel
  Left = 0
  Top = 0
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Get Move Cancel'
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
  object btnGet: TButton
    Left = 16
    Top = 8
    Width = 75
    Height = 25
    Caption = 'Get Item'
    ModalResult = 6
    TabOrder = 0
  end
  object btnMove: TButton
    Left = 154
    Top = 8
    Width = 75
    Height = 25
    Caption = 'Move Item'
    ModalResult = 7
    TabOrder = 1
  end
  object btnAddItem: TButton
    Left = 293
    Top = 8
    Width = 75
    Height = 25
    Caption = 'Add Item'
    ModalResult = 5
    TabOrder = 2
  end
  object btnCancel: TButton
    Left = 432
    Top = 8
    Width = 75
    Height = 25
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 3
  end
end
