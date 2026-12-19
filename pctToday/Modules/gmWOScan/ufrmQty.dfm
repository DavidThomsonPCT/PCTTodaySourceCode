object frmQty: TfrmQty
  Left = 0
  Top = 0
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = 'Qty'
  ClientHeight = 74
  ClientWidth = 521
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 521
    Height = 74
    Align = alClient
    TabOrder = 0
    object Label1: TLabel
      Left = 29
      Top = 20
      Width = 46
      Height = 13
      Caption = 'Quantity:'
    end
    object lblMessage: TLabel
      Left = 29
      Top = 44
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
    object Label2: TLabel
      Left = 312
      Top = 8
      Width = 64
      Height = 13
      Caption = 'WO Item Qty'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsUnderline]
      ParentFont = False
    end
    object Label3: TLabel
      Left = 416
      Top = 8
      Width = 81
      Height = 13
      Caption = 'Already Scanned'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsUnderline]
      ParentFont = False
    end
    object lbWOQty: TLabel
      Left = 312
      Top = 27
      Width = 64
      Height = 13
      Alignment = taCenter
      AutoSize = False
      Caption = '0'
    end
    object lbAlreadyScanned: TLabel
      Left = 416
      Top = 27
      Width = 81
      Height = 13
      Alignment = taCenter
      AutoSize = False
      Caption = '0'
    end
    object btnCancel: TButton
      Left = 158
      Top = 15
      Width = 54
      Height = 25
      Caption = 'Cancel'
      ModalResult = 2
      TabOrder = 0
      OnClick = btnCancelClick
    end
    object btnOK: TButton
      Left = 218
      Top = 15
      Width = 54
      Height = 25
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 1
      OnClick = btnOKClick
    end
    object edtQty: TcxCurrencyEdit
      Left = 81
      Top = 17
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      TabOrder = 2
      OnKeyDown = edtQtyKeyDown
      Width = 57
    end
  end
end
