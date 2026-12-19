object frmAddQty: TfrmAddQty
  Left = 0
  Top = 0
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Add Qty'
  ClientHeight = 46
  ClientWidth = 231
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object Label21: TLabel
    Left = 36
    Top = 11
    Width = 61
    Height = 15
    Alignment = taRightJustify
    Caption = ' Qty to Add'
  end
  object edtPutQty: TcxCurrencyEdit
    Left = 103
    Top = 8
    Properties.Alignment.Horz = taCenter
    Properties.DecimalPlaces = 0
    Properties.DisplayFormat = ',0'
    TabOrder = 0
    OnKeyDown = edtPutQtyKeyDown
    Width = 42
  end
end
