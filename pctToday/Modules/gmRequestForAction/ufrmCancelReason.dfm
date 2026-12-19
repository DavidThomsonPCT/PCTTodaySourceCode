object frmCancelReason: TfrmCancelReason
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsToolWindow
  Caption = 'Cancel Reason'
  ClientHeight = 209
  ClientWidth = 461
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 461
    Height = 168
    Align = alClient
    Buttons = []
    Caption = 'Cancel Reason'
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
    ExplicitTop = 24
    ExplicitWidth = 561
    ExplicitHeight = 225
    object mCancelReason: TcxMemo
      Left = 1
      Top = 24
      Align = alClient
      Properties.ScrollBars = ssVertical
      Properties.OnChange = mCancelReasonPropertiesChange
      TabOrder = 0
      ExplicitLeft = 16
      ExplicitTop = 40
      ExplicitWidth = 505
      Height = 137
      Width = 453
    end
  end
  object pnlOKCancel: TPanel
    Left = 0
    Top = 168
    Width = 461
    Height = 41
    Align = alBottom
    TabOrder = 1
    ExplicitLeft = 152
    ExplicitTop = 328
    ExplicitWidth = 185
    DesignSize = (
      461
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
    object btnCancel: TButton
      Left = 352
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Cancel'
      ModalResult = 2
      TabOrder = 1
      OnClick = btnCancelClick
      ExplicitLeft = 522
    end
  end
end
