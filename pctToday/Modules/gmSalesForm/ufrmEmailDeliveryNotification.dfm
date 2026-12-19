object frmEmailDeliveryNotification: TfrmEmailDeliveryNotification
  Left = 0
  Top = 0
  Caption = 'Delivery Notification'
  ClientHeight = 699
  ClientWidth = 738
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
    Width = 738
    Height = 658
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
      Caption = 'From:'
    end
    object lblTo: TLabel
      Left = 74
      Top = 53
      Width = 16
      Height = 13
      Caption = 'To:'
    end
    object lblSubject: TLabel
      Left = 54
      Top = 147
      Width = 36
      Height = 13
      Caption = 'Subject'
    end
    object lblBody: TLabel
      Left = 62
      Top = 204
      Width = 28
      Height = 13
      Caption = 'Body:'
    end
    object HTMLBody: THTMLabel
      Left = 96
      Top = 204
      Width = 545
      Height = 437
      BorderWidth = 1
      BorderStyle = bsSingle
      BorderColor = clMedGray
      HTMLText.Strings = (
        
          '<IND x="10"><b>Jobsite Information:</b><br><br>'#9'<IND x="15"><b>J' +
          'ob #:  </b> jobnumpart<br><IND x="15"><b>Job Name:  </b> jobname' +
          '<br><IND x="15"><b>Job Location:  </b> address<br><IND x="15"><b' +
          '>Cabinet Delivery:  </b> deliverydates<br><IND x="15"><b>Cabinet' +
          ' Install:  </b>Day After Delivery (Duration Typically 1-3 Days)<' +
          'br><IND x="15"><b>Site Ready Date:  </b> sitereadydate<br><br><I' +
          'ND x="10"><b>Communication Schedule:</b><br><br><IND x="10"><b>1' +
          '0 through 2 Weeks prior to Delivery and Install</b><br><IND x="1' +
          '0">Our Manufacturing Scheduler will regularly reach out to ensur' +
          'e that your project is running on schedule.<br><br><IND x="10"><' +
          'b>2 - 5 Days prior to Delivery and Install</b><br><IND x="10">Ou' +
          'r Delivery and Install Schedulers will reach out to confirm your' +
          ' jobsite will be ready to accept product.<br><br><IND x="10">Rem' +
          'inder: To avoid delays, the payment of your remaining balance mu' +
          'st be paid prior to delivery.<br><br><IND x="10"><b>Delivery Que' +
          'stions?</b><IND x="10"><br><IND x="10">Michele Jensen<br><IND x=' +
          '"10">Customer Service Supervisor<br><IND x="10">Main: (925) 240-' +
          '4500<br><IND x="10">michelejensen@precisioncabinets.com<br><br><' +
          'IND x="10"><b>Billing Questions?</b><br><IND x="10">Xavier Herna' +
          'ndez<br><IND x="10">Accounts Receivable Specialist<br><IND x="10' +
          '">Main: (925) 634-5552 x284<br><IND x="10">xavierhernandez@preci' +
          'sioncabinets.com<br><br><IND x="10">')
      Transparent = True
      Version = '2.5.0.4'
    end
    object Label1: TLabel
      Left = 72
      Top = 98
      Width = 18
      Height = 13
      Caption = 'CC:'
    end
    object Label2: TLabel
      Left = 7
      Top = 173
      Width = 83
      Height = 13
      Caption = 'Cabinet Delivery:'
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
      Width = 545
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
      Text = 'Delivery/Install Confirmation Job # jobnumpart'
    end
    object edtCC: TEdit
      Left = 96
      Top = 95
      Width = 545
      Height = 42
      AutoSize = False
      TabOrder = 2
    end
    object edtCabinetDelivery: TEdit
      Left = 96
      Top = 170
      Width = 384
      Height = 21
      TabOrder = 4
    end
    object btnRefreshCabDelv: TBitBtn
      Left = 486
      Top = 168
      Width = 35
      Height = 25
      Hint = 'Refresh Cabinet Delivery Dates'
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        00000000000000000000150F091D51392270845D37B7A97747EAA97747EA845D
        37B751392270150F091D00000000000000000000000000000000000000000000
        000000000000291D11397F5A35B0B8824DFFB8824DFFB8824DFFB8824DFFB882
        4DFFB8824DFF3928184F00000000000000000000000000000000000000000000
        0000150F091D7F5A35B0B8824DFF8A613ABF4A341F661610091F1610091F4A34
        1F663E2C1A56000000003827174D000000000000000000000000000000000000
        000051392270B8824DFF8A613ABF21170E2E0000000000000000000000000000
        0000000000003827174DB8824DFF3827174D0000000000000000000000000000
        0000845D37B7B8824DFF4A341F66000000000000000000000000000000000000
        00003827174DB8824DFFB8824DFFB8824DFF3827174D00000000B8824DFFB882
        4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF00000000020302043827
        174DB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF3827174D3827174DB882
        4DFFB8824DFFB8824DFFB8824DFFB8824DFF3827174D0000000000000000B882
        4DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFFB8824DFF000000003827
        174DB8824DFFB8824DFFB8824DFF3827174D0000000000000000000000000000
        0000000000004A341F66B8824DFF845D37B70000000000000000000000000000
        0000422E1B5BB8824DFF3827174D000000000000000000000000000000000000
        000021170E2E8A613ABFB8824DFF513922700000000000000000000000000000
        00000C0805103827174D01010001563D24774A341F661610091F1610091F4A34
        1F668A613ABFB8824DFF7F5A35B0150F091D0000000000000000000000000000
        000000000000010100014F38216EB8824DFFB8824DFFB8824DFFB8824DFFB882
        4DFFB8824DFF7F5A35B0291D1139000000000000000000000000000000000000
        00000000000000000000150F091D51392270845D37B7A97747EAA97747EA845D
        37B751392270150F091D00000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000}
      ParentShowHint = False
      ShowHint = True
      TabOrder = 5
      OnClick = btnRefreshCabDelvClick
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 658
    Width = 738
    Height = 41
    Align = alBottom
    TabOrder = 1
    DesignSize = (
      738
      41)
    object btnSend: TButton
      Left = 568
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'Send'
      TabOrder = 0
      OnClick = btnSendClick
    end
    object btnClose: TButton
      Left = 653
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
    Top = 160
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
    Left = 360
    Top = 152
  end
  object qryEmailData: TADODataSet
    Connection = dmSalesDEF.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE'#9'@JOBID INT = :JobID'#13#10#13#10'DECLARE @JOBNUMPART VARCHAR(50)'#13#10 +
      'DECLARE @JOBNAME VARCHAR(250)'#13#10'DECLARE @ADDRESS VARCHAR(MAX)'#13#10'DE' +
      'CLARE @DELIVERYDATES VARCHAR(75)'#13#10'DECLARE @COMMITTEDDATE DATETIM' +
      'E'#13#10'DECLARE @SITEREADYDATE VARCHAR(10)'#13#10'DECLARE @SALESREP VARCHAR' +
      '(10)'#13#10#13#10'SELECT '#13#10#9'@JOBNUMPART = CASE WHEN LEN(JD.Part) = 0 THEN ' +
      'CAST(JD.JobNum AS VARCHAR(20)) ELSE CAST(JD.JobNum AS VARCHAR(20' +
      ')) +'#39'-'#39'+JD.Part END'#13#10#9',@JOBNAME = JD.Job_Name'#13#10#9',@ADDRESS = ISNU' +
      'LL(CTL.Street_Num,'#39#39') +'#39' '#39'+ ISNULL(CTL.Street_Name,'#39#39')+'#39', '#39'+ ISN' +
      'ULL(JD.Job_Location,'#39#39')+'#39', '#39'+ISNULL(CTL.State,'#39'CA'#39')+'#39' '#39'+ISNULL(C' +
      'TL.Zip,'#39#39')'#13#10#9',@COMMITTEDDATE = JD.Committed_Delivery_Date'#13#10#9',@SI' +
      'TEREADYDATE = CONVERT(VARCHAR(10), JD.Site_Ready_Date, 101)'#13#10#9',@' +
      'SALESREP = JD.Sales_Initial'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN cust' +
      'omteamlog CTL ON CTL.jobnum = JD.ID'#13#10'WHERE JD.ID = @JOBID'#13#10'SET D' +
      'ATEFIRST 1; -- 1 = Monday'#13#10'DECLARE @MONDAY DATE = DATEADD(DAY, 1' +
      ' - DATEPART(WEEKDAY, @COMMITTEDDATE), @COMMITTEDDATE);'#13#10'DECLARE ' +
      '@FRIDAY DATE = DATEADD(DAY, 5 - DATEPART(WEEKDAY, @COMMITTEDDATE' +
      '), @COMMITTEDDATE);'#13#10#13#10'SELECT @DELIVERYDATES = '#39'Between '#39'+'#13#10#9'FOR' +
      'MAT(@MONDAY, '#39'MMMM'#39')+'#39' '#39'+'#13#10#9'CAST(DAY(@MONDAY) AS VARCHAR(2)) +'#13#10 +
      #9'CASE '#13#10#9#9'WHEN DAY(@MONDAY) % 100 IN (11, 12, 13) THEN '#39'th'#39' -- S' +
      'pecial case for teens'#13#10#9#9'WHEN DAY(@MONDAY) % 10 = 1 THEN '#39'st'#39#13#10#9 +
      #9'WHEN DAY(@MONDAY) % 10 = 2 THEN '#39'nd'#39#13#10#9#9'WHEN DAY(@MONDAY) % 10 ' +
      '= 3 THEN '#39'rd'#39#13#10#9#9'ELSE '#39'th'#39#13#10#9'END'#13#10#9'+ '#39' - '#39'+'#13#10#9'FORMAT(@FRIDAY, '#39'M' +
      'MMM'#39')+'#39' '#39'+'#13#10#9'CAST(DAY(@FRIDAY) AS VARCHAR(2)) +'#13#10#9'CASE '#13#10#9#9'WHEN ' +
      'DAY(@FRIDAY) % 100 IN (11, 12, 13) THEN '#39'th'#39' -- Special case for' +
      ' teens'#13#10#9#9'WHEN DAY(@FRIDAY) % 10 = 1 THEN '#39'st'#39#13#10#9#9'WHEN DAY(@FRID' +
      'AY) % 10 = 2 THEN '#39'nd'#39#13#10#9#9'WHEN DAY(@FRIDAY) % 10 = 3 THEN '#39'rd'#39#13#10 +
      #9#9'ELSE '#39'th'#39#13#10#9'END'#13#10#13#10#9'DECLARE @CC VARCHAR(MAX);'#13#10#13#10#9'SET @CC = '#39'm' +
      'ichelejensen@precisioncabinets.com;'#39#13#10#9#9'+ (SELECT U.eMail FROM S' +
      'alesReps SR INNER JOIN gasBinder.dbo.Users U ON U.UserID = SR.Us' +
      'erID WHERE SalesRep = @SALESREP)'#13#10#13#10'SELECT @JOBNUMPART AS JobNum' +
      'Part'#13#10#9',@JOBNAME AS JobName'#13#10#9',@ADDRESS AS Address'#13#10#9',@DELIVERYD' +
      'ATES AS DeliveryDates'#13#10#9',@COMMITTEDDATE AS CommittedDate'#13#10#9',@SIT' +
      'EREADYDATE AS SiteReadyDate'#13#10#9',@SALESREP AS SalesRep'#13#10#9',@CC AS C' +
      'C'
    Parameters = <
      item
        Name = 'JobID'
        Size = -1
        Value = Null
      end>
    Left = 544
    Top = 272
  end
  object qryFromEmail: TADODataSet
    Connection = dmSalesDEF.dbMPCS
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
    Left = 464
    Top = 272
  end
end
