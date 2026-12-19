object frmQty: TfrmQty
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Qty'
  ClientHeight = 74
  ClientWidth = 392
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 392
    Height = 74
    Align = alClient
    TabOrder = 0
    object Label1: TLabel
      Left = 35
      Top = 14
      Width = 46
      Height = 13
      Caption = 'Quantity:'
    end
    object lblMessage: TLabel
      Left = 40
      Top = 40
      Width = 50
      Height = 13
      Caption = 'Message'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object btnCancel: TButton
      Left = 164
      Top = 9
      Width = 54
      Height = 25
      Caption = 'Cancel'
      TabOrder = 0
      OnClick = btnCancelClick
    end
    object btnOK: TButton
      Left = 224
      Top = 9
      Width = 54
      Height = 25
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 1
      OnClick = btnOKClick
    end
    object edtQty: TcxCurrencyEdit
      Left = 87
      Top = 11
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      TabOrder = 2
      OnKeyDown = edtQtyKeyDown
      Width = 57
    end
    object btnRemove: TButton
      Left = 284
      Top = 9
      Width = 54
      Height = 25
      Caption = 'Remove'
      ModalResult = 2
      TabOrder = 3
      OnClick = btnRemoveClick
    end
  end
end
