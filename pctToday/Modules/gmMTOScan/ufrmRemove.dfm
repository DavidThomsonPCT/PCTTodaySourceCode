object frmRemove: TfrmRemove
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Confirm'
  ClientHeight = 74
  ClientWidth = 205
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
    Width = 205
    Height = 74
    Align = alClient
    TabOrder = 0
    ExplicitWidth = 217
    object Label1: TLabel
      Left = 28
      Top = 11
      Width = 149
      Height = 16
      Caption = 'Barcode already Scanned.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object btnCancel: TButton
      Left = 22
      Top = 39
      Width = 54
      Height = 25
      Caption = 'Cancel'
      TabOrder = 0
      OnClick = btnCancelClick
    end
    object btnRemove: TButton
      Left = 123
      Top = 39
      Width = 54
      Height = 25
      Caption = 'Remove'
      ModalResult = 1
      TabOrder = 1
      OnClick = btnRemoveClick
    end
  end
end
