object frmRepeatableCount: TfrmRepeatableCount
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Repeatable Option'
  ClientHeight = 92
  ClientWidth = 448
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  TextHeight = 15
  object cxLabel1: TcxLabel
    Left = 24
    Top = 16
    Caption = 'How times should this Option be Repeatable?'
    TabOrder = 0
  end
  object Panel1: TPanel
    Left = 0
    Top = 51
    Width = 448
    Height = 41
    Align = alBottom
    TabOrder = 1
    ExplicitLeft = 288
    ExplicitTop = 96
    ExplicitWidth = 185
    DesignSize = (
      448
      41)
    object btnOK: TButton
      Left = 32
      Top = 8
      Width = 75
      Height = 25
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 0
      OnClick = btnOKClick
    end
    object Button2: TButton
      Left = 343
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Cancel'
      ModalResult = 2
      TabOrder = 1
      OnClick = Button2Click
      ExplicitLeft = 528
    end
  end
  object edtCopies: TcxCurrencyEdit
    Left = 274
    Top = 15
    Properties.Alignment.Horz = taCenter
    Properties.DecimalPlaces = 0
    Properties.DisplayFormat = ',0'
    TabOrder = 2
    Width = 87
  end
end
