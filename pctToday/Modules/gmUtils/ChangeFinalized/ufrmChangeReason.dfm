object frmChangeReason: TfrmChangeReason
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Change Reason'
  ClientHeight = 130
  ClientWidth = 538
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnClose = FormClose
  TextHeight = 15
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 538
    Height = 89
    Align = alClient
    Buttons = []
    Caption = 'Change Reason'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    ExplicitLeft = 16
    ExplicitTop = 32
    ExplicitWidth = 577
    ExplicitHeight = 145
    object cxLabel1: TcxLabel
      Left = 15
      Top = 25
      Caption = 'Requested By'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 90
    end
    object cxLabel2: TcxLabel
      Left = 48
      Top = 54
      Caption = 'Reason'
      Properties.Alignment.Horz = taRightJustify
      AnchorX = 90
    end
    object edtRequestedBy: TcxTextEdit
      Left = 96
      Top = 24
      TabOrder = 2
      Width = 257
    end
    object edtReason: TcxTextEdit
      Left = 96
      Top = 53
      TabOrder = 3
      Width = 401
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 89
    Width = 538
    Height = 41
    Align = alBottom
    TabOrder = 1
    ExplicitLeft = 264
    ExplicitTop = 368
    ExplicitWidth = 185
    object btnOK: TButton
      Left = 232
      Top = 8
      Width = 75
      Height = 25
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 0
      OnClick = btnOKClick
    end
  end
end
