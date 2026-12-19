object frmEmail: TfrmEmail
  Left = 0
  Top = 0
  Caption = 'Delivery Notification'
  ClientHeight = 782
  ClientWidth = 664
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
    Width = 664
    Height = 741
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
    ExplicitTop = 2
    object lblFrom: TLabel
      Left = 30
      Top = 26
      Width = 28
      Height = 13
      Caption = 'From:'
    end
    object lblTo: TLabel
      Left = 42
      Top = 53
      Width = 16
      Height = 13
      Caption = 'To:'
    end
    object lblSubject: TLabel
      Left = 18
      Top = 107
      Width = 40
      Height = 13
      Caption = 'Subject:'
    end
    object lblBody: TLabel
      Left = 30
      Top = 131
      Width = 28
      Height = 13
      Caption = 'Body:'
    end
    object HTMBody: THTMLabel
      Left = 64
      Top = 131
      Width = 545
      Height = 553
      BorderWidth = 1
      BorderStyle = bsSingle
      BorderColor = clMedGray
      HTMLText.Strings = (
        
          '<b>Jobsite Information:</b><br><br>'#9'<IND x="10"><b>Job #:  </b> ' +
          'jobnumpart<br><IND x="10"><b>Job Name:  </b> jobname<br><IND x="' +
          '10"><b>Job Location:  </b> address<br><IND x="10"><b>Cabinet Del' +
          'ivery:  </b> deliverydates<br><IND x="10"><b>Cabinet Install:  <' +
          '/b>Day After Delivery (Duration Typically 1-3 Days)<br><IND x="1' +
          '0"><b>Site Ready Date:  </b> sitereadydate<br><br>'#9'<b>Communicat' +
          'ion Schedule:</b><br><br><b>10 through 2 Weeks prior to Delivery' +
          ' and Install</b><br>Our Manufacturing Scheduler will regularly r' +
          'each out to ensure that your project is running on schedule.<br>' +
          '<br><b>2 - 5 Days prior to Delivery and Install</b><br>Our Deliv' +
          'ery and Install Schedulers will reach out to confirm your jobsit' +
          'e will be ready to accept product.<br><br>Reminder: To avoid del' +
          'ays, the payment of your remaining balance must be paid prior to' +
          ' delivery.<br><br><b>Delivery Questions?</b><br><br><b>3-10 Week' +
          's Prior to Delivery:</b><br>Thomas Turner<br>Scheduling Speciali' +
          'st<br>Main: (925) 634-5552 x331<br>Mobile: (925) 250-4970<br>tho' +
          'masturner@precisioncabinets.com<br><br><b>Within 1 Week of Deliv' +
          'ery:</b><br>Michele Jensen<br>Customer Service Supervisor<br>Mai' +
          'n: (925) 240-4500<br>michelejensen@precisioncabinets.com<br><br>' +
          '<b>Billing Questions?</b><br>Xavier Hernandez<br>Accounts Receiv' +
          'able Specialist<br>Main: (925) 634-5552 x284<br>xavierhernandez@' +
          'precisioncabinets.com<br><br>** This is an automated email, plea' +
          'se do not reply **<br>')
      Transparent = True
      Version = '2.5.0.2'
    end
    object Label1: TLabel
      Left = 42
      Top = 80
      Width = 18
      Height = 13
      Caption = 'CC:'
    end
    object edtFrom: TEdit
      Left = 64
      Top = 23
      Width = 384
      Height = 21
      TabOrder = 0
    end
    object edtTo: TEdit
      Left = 64
      Top = 50
      Width = 384
      Height = 21
      TabOrder = 1
    end
    object edtSubject: TEdit
      Left = 64
      Top = 104
      Width = 384
      Height = 21
      TabOrder = 2
      Text = 'Delivery/Install Confirmation Job # jobnumpart'
    end
    object edtCC: TEdit
      Left = 64
      Top = 77
      Width = 384
      Height = 21
      TabOrder = 3
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 741
    Width = 664
    Height = 41
    Align = alBottom
    TabOrder = 1
    ExplicitLeft = 112
    ExplicitTop = 760
    ExplicitWidth = 185
    DesignSize = (
      664
      41)
    object btnSend: TButton
      Left = 494
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Send'
      TabOrder = 0
      OnClick = btnSendClick
      ExplicitLeft = 1152
    end
    object btnClose: TButton
      Left = 579
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Close'
      TabOrder = 1
      OnClick = btnCloseClick
      ExplicitLeft = 1237
    end
  end
  object IdSMTP1: TIdSMTP
    SASLMechanisms = <>
    Left = 320
    Top = 160
  end
  object IdMessage1: TIdMessage
    AttachmentEncoding = 'MIME'
    BccList = <>
    CCList = <>
    Encoding = meDefault
    FromList = <
      item
      end>
    Recipients = <>
    ReplyTo = <>
    ConvertPreamble = True
    Left = 360
    Top = 152
  end
  object qryEmailData: TADODataSet
    Connection = dmSalesDEF.dbMPCS
    LockType = ltReadOnly
    Parameters = <>
    Left = 392
    Top = 376
  end
end
