object frmBadgeNumber: TfrmBadgeNumber
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Login'
  ClientHeight = 88
  ClientWidth = 228
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesigned
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 228
    Height = 88
    Align = alClient
    TabOrder = 0
    object Label1: TLabel
      Left = 37
      Top = 17
      Width = 43
      Height = 13
      Caption = 'Login as:'
    end
    object btnCancel: TButton
      Left = 27
      Top = 44
      Width = 55
      Height = 25
      Caption = 'Cancel'
      ModalResult = 2
      TabOrder = 0
      OnClick = btnCancelClick
    end
    object btnLogin: TButton
      Left = 134
      Top = 44
      Width = 55
      Height = 25
      Caption = 'Login'
      ModalResult = 1
      TabOrder = 1
      OnClick = btnLoginClick
    end
    object edtBadgeNumber: TEdit
      Left = 88
      Top = 14
      Width = 89
      Height = 21
      TabOrder = 2
      OnKeyDown = edtBadgeNumberKeyDown
    end
  end
end
