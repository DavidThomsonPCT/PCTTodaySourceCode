object frmSplitHours: TfrmSplitHours
  Left = 0
  Top = 0
  Caption = 'Split Hours'
  ClientHeight = 114
  ClientWidth = 317
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnShow = FormShow
  TextHeight = 15
  object pnlHours: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 317
    Height = 73
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Hours on Jobs'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object cxLabel1: TcxLabel
      Left = 24
      Top = 32
      Caption = 'Enter Split Hours'
      TabOrder = 0
    end
    object edtHours1: TcxCurrencyEdit
      Left = 122
      Top = 31
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      TabOrder = 1
      Width = 64
    end
    object edtHours2: TcxCurrencyEdit
      Left = 202
      Top = 31
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      TabOrder = 2
      Width = 64
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 73
    Width = 317
    Height = 41
    Align = alBottom
    TabOrder = 1
    object btnOK: TButton
      Left = 20
      Top = 7
      Width = 75
      Height = 25
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 0
      OnClick = btnOKClick
    end
    object btnCancel: TButton
      Left = 224
      Top = 7
      Width = 75
      Height = 25
      Caption = 'Cancel'
      ModalResult = 2
      TabOrder = 1
    end
  end
end
