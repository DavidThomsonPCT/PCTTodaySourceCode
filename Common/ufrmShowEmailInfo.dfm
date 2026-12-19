object frmShowEmailInfo: TfrmShowEmailInfo
  Left = 0
  Top = 0
  Caption = 'Show Email Info'
  ClientHeight = 709
  ClientWidth = 906
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  TextHeight = 13
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 906
    Height = 73
    Align = alTop
    Buttons = []
    Caption = 'Recipients'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object lbRecipients: TcxLabel
      Left = 16
      Top = 24
      AutoSize = False
      Caption = 'Recipients'
      Properties.WordWrap = True
      TabOrder = 0
      Height = 33
      Width = 809
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 162
    Width = 906
    Height = 430
    Align = alClient
    Buttons = []
    Caption = 'Body'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object PageControl1: TPageControl
      Left = 1
      Top = 24
      Width = 898
      Height = 399
      ActivePage = tsText
      Align = alClient
      TabOrder = 0
      object tsText: TTabSheet
        Caption = 'Text'
        ImageIndex = 1
        object mBody: TcxMemo
          Left = 0
          Top = 0
          Align = alClient
          Lines.Strings = (
            'mBody')
          Properties.ReadOnly = True
          Properties.ScrollBars = ssVertical
          Style.Color = clBtnFace
          TabOrder = 0
          Height = 371
          Width = 890
        end
      end
    end
  end
  object JvCaptionPanel3: TJvCaptionPanel
    Left = 0
    Top = 592
    Width = 906
    Height = 117
    Align = alBottom
    Buttons = []
    Caption = 'Attachments'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object mAttachments: TcxMemo
      Left = 1
      Top = 24
      Align = alClient
      Lines.Strings = (
        'mAttachments')
      Properties.ReadOnly = True
      Properties.ScrollBars = ssBoth
      Style.Color = clBtnFace
      TabOrder = 0
      Height = 86
      Width = 898
    end
  end
  object JvCaptionPanel4: TJvCaptionPanel
    Left = 0
    Top = 73
    Width = 906
    Height = 89
    Align = alTop
    Buttons = []
    Caption = 'Subject'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object lbSubject: TcxLabel
      Left = 16
      Top = 24
      Caption = 'Subject'
      TabOrder = 0
    end
  end
end
