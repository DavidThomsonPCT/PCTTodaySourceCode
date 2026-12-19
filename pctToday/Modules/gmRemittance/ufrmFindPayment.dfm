object frmFindPayment: TfrmFindPayment
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Find Payment'
  ClientHeight = 81
  ClientWidth = 323
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object cxLabel1: TcxLabel
    Left = 40
    Top = 9
    Caption = 'Payment #'
    TabOrder = 0
  end
  object edtPaymentID: TcxCurrencyEdit
    Left = 107
    Top = 8
    Properties.Alignment.Horz = taCenter
    Properties.DecimalPlaces = 0
    Properties.DisplayFormat = '0'
    TabOrder = 1
    OnKeyDown = edtPaymentIDKeyDown
    Width = 121
  end
  object btnOk: TcxButton
    Left = 130
    Top = 44
    Width = 75
    Height = 25
    Caption = 'OK'
    ModalResult = 1
    TabOrder = 2
    OnClick = btnOkClick
  end
end
