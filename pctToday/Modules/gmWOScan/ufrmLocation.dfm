object frmLocation: TfrmLocation
  Left = 0
  Top = 0
  BorderIcons = []
  BorderStyle = bsDialog
  Caption = 'Location'
  ClientHeight = 67
  ClientWidth = 391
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
    Width = 391
    Height = 67
    Align = alClient
    TabOrder = 0
    object Label1: TLabel
      Left = 19
      Top = 14
      Width = 44
      Height = 13
      Caption = 'Location:'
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
      Left = 244
      Top = 9
      Width = 54
      Height = 25
      Caption = 'Cancel'
      ModalResult = 2
      TabOrder = 0
      OnClick = btnCancelClick
    end
    object btnOK: TButton
      Left = 304
      Top = 9
      Width = 54
      Height = 25
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 1
      OnClick = btnOKClick
    end
    object edtLocation: TcxTextEdit
      Left = 69
      Top = 11
      TabOrder = 2
      OnKeyDown = edtLocationKeyDown
      Width = 169
    end
  end
end
