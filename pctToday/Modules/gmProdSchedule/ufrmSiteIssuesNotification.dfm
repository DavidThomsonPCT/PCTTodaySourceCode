object frmSiteIssuesNotification: TfrmSiteIssuesNotification
  Left = 0
  Top = 0
  Caption = 'Site Issues Notification'
  ClientHeight = 464
  ClientWidth = 577
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  OnShow = FormShow
  TextHeight = 13
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 577
    Height = 423
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Email'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object lblFrom: TLabel
      Left = 62
      Top = 26
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'From:'
    end
    object lblTo: TLabel
      Left = 74
      Top = 53
      Width = 16
      Height = 13
      Alignment = taRightJustify
      Caption = 'To:'
    end
    object lblSubject: TLabel
      Left = 50
      Top = 147
      Width = 40
      Height = 13
      Alignment = taRightJustify
      Caption = 'Subject:'
    end
    object lblBody: TLabel
      Left = 62
      Top = 201
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Body:'
    end
    object Label1: TLabel
      Left = 72
      Top = 98
      Width = 18
      Height = 13
      Alignment = taRightJustify
      Caption = 'CC:'
    end
    object Label2: TLabel
      Left = 30
      Top = 174
      Width = 60
      Height = 13
      Alignment = taRightJustify
      Caption = 'Attachment:'
    end
    object edtFrom: TEdit
      Left = 96
      Top = 23
      Width = 384
      Height = 21
      TabOrder = 0
    end
    object edtTo: TEdit
      Left = 96
      Top = 50
      Width = 384
      Height = 39
      AutoSize = False
      TabOrder = 1
    end
    object edtSubject: TEdit
      Left = 96
      Top = 143
      Width = 384
      Height = 21
      TabOrder = 3
      Text = 'Site Concerns'
    end
    object edtCC: TEdit
      Left = 96
      Top = 95
      Width = 384
      Height = 42
      AutoSize = False
      TabOrder = 2
    end
    object mBody: TcxMemo
      Left = 96
      Top = 197
      TabOrder = 4
      Height = 217
      Width = 384
    end
    object edtAttachment: TEdit
      Left = 96
      Top = 170
      Width = 384
      Height = 21
      Enabled = False
      TabOrder = 5
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 423
    Width = 577
    Height = 41
    Align = alBottom
    TabOrder = 1
    DesignSize = (
      577
      41)
    object btnSend: TButton
      Left = 407
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Send'
      TabOrder = 0
      OnClick = btnSendClick
    end
    object btnClose: TButton
      Left = 492
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Close'
      TabOrder = 1
      OnClick = btnCloseClick
    end
  end
  object IdSMTP1: TIdSMTP
    SASLMechanisms = <>
    Left = 320
    Top = 96
  end
  object IdMessage1: TIdMessage
    AttachmentEncoding = 'UUE'
    BccList = <>
    CCList = <>
    Encoding = meDefault
    FromList = <
      item
      end>
    Recipients = <>
    ReplyTo = <>
    ConvertPreamble = True
    Left = 368
    Top = 96
  end
  object qryFromEmail: TADODataSet
    Connection = dmProdSchedule.dbMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT email'#13#10'FROM gasBinder.dbo.Users'#13#10'WHERE UserID = :UserID'#13#10
    Parameters = <
      item
        Name = 'UserID'
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 344
    Top = 224
  end
end
