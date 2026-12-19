object SnapDialogForm: TSnapDialogForm
  Left = 0
  Top = 0
  Caption = 'Screen Snap Shot'
  ClientHeight = 319
  ClientWidth = 512
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object ScrollBox1: TScrollBox
    Left = 0
    Top = 0
    Width = 512
    Height = 278
    Align = alClient
    TabOrder = 0
    object Image1: TImage
      Left = 0
      Top = 0
      Width = 430
      Height = 246
      AutoSize = True
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 278
    Width = 512
    Height = 41
    Align = alBottom
    TabOrder = 1
    DesignSize = (
      512
      41)
    object btnEmail: TButton
      Left = 16
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Email'
      TabOrder = 0
      OnClick = btnEmailClick
    end
    object btnSave: TButton
      Left = 112
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Save'
      TabOrder = 1
      OnClick = btnSaveClick
    end
    object btnClose: TButton
      Left = 422
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = '&Close'
      TabOrder = 2
      OnClick = btnCloseClick
    end
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = 'jpg'
    Filter = 'JPEG|JPEG|All Files|*.*'
    Left = 176
    Top = 96
  end
end
