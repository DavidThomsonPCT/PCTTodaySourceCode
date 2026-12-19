object frmIgnoreReason: TfrmIgnoreReason
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Reason for Ignoring'
  ClientHeight = 196
  ClientWidth = 366
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlBottom: TPanel
    Left = 0
    Top = 155
    Width = 366
    Height = 41
    Align = alBottom
    TabOrder = 0
    ExplicitLeft = 184
    ExplicitTop = 192
    ExplicitWidth = 185
    DesignSize = (
      366
      41)
    object btnOK: TButton
      Left = 40
      Top = 8
      Width = 75
      Height = 25
      Caption = 'OK'
      ModalResult = 1
      TabOrder = 0
    end
    object btnCancel: TButton
      Left = 253
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Cancel'
      ModalResult = 2
      TabOrder = 1
      ExplicitLeft = 504
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 366
    Height = 155
    Align = alClient
    Buttons = []
    Caption = 'Enter a Reason'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitLeft = 16
    ExplicitTop = 8
    ExplicitWidth = 593
    ExplicitHeight = 233
    object mReason: TcxMemo
      Left = 1
      Top = 24
      Align = alClient
      Lines.Strings = (
        'mReason')
      TabOrder = 0
      ExplicitLeft = 16
      ExplicitTop = 32
      ExplicitWidth = 393
      ExplicitHeight = 169
      Height = 124
      Width = 358
    end
  end
end
