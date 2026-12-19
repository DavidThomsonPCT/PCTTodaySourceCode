inherited frmSurveyForm: TfrmSurveyForm
  Left = 2160
  Top = 177
  Caption = 'Survey Data Entry Form'
  ClientHeight = 867
  ClientWidth = 944
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 962
  ExplicitHeight = 908
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 845
    Width = 944
    Height = 22
    ExplicitTop = 845
    ExplicitWidth = 944
    ExplicitHeight = 22
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 944
    Height = 47
    ButtonHeight = 40
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Color = clBtnFace
    DrawingStyle = dsGradient
    Images = dmProdSchedule.imgList
    ParentColor = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 1
    object ToolButton2: TToolButton
      Left = 0
      Top = 0
      Width = 9
      Caption = 'ToolButton2'
      ImageIndex = 1
      Style = tbsSeparator
    end
    object btnPost: TToolButton
      Left = 9
      Top = 0
      Caption = 'btnPost'
      Enabled = False
      ImageIndex = 11
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 48
      Top = 0
      Caption = 'btnCancel'
      Enabled = False
      ImageIndex = 12
      ParentShowHint = False
      ShowHint = True
      OnClick = btnCancelClick
    end
    object ToolButton1: TToolButton
      Left = 87
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      ImageIndex = 13
      Style = tbsSeparator
    end
  end
  object pnlJobInfo: TJvCaptionPanel [2]
    Left = 0
    Top = 47
    Width = 944
    Height = 152
    Align = alTop
    Buttons = []
    Caption = 'Job Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object edContractor: TcxDBTextEdit
      Left = 74
      Top = 55
      TabStop = False
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dmProdSchedule.dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 0
      Width = 214
    end
    object lblJobnum: TcxLabel
      Left = 36
      Top = 29
      Caption = 'Job #'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 1
      Transparent = True
    end
    object edJobnum: TcxDBTextEdit
      Left = 74
      Top = 28
      TabStop = False
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dmProdSchedule.dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 2
      Width = 54
    end
    object lblPart: TcxLabel
      Left = 134
      Top = 29
      Caption = 'Part'
      TabOrder = 3
    end
    object edPart: TcxDBTextEdit
      Left = 164
      Top = 28
      TabStop = False
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dmProdSchedule.dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 4
      Width = 36
    end
    object lblContractor: TcxLabel
      Left = 12
      Top = 56
      Caption = 'Contractor'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 5
      Transparent = True
    end
    object lblJobName: TcxLabel
      Left = 17
      Top = 83
      Caption = 'Job Name'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 6
      Transparent = True
    end
    object edJobName: TcxDBTextEdit
      Left = 74
      Top = 82
      TabStop = False
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dmProdSchedule.dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 7
      Width = 214
    end
    object cbPCTDes: TcxDBComboBox
      Left = 389
      Top = 55
      DataBinding.DataField = 'pd_pctDES'
      DataBinding.DataSource = dmProdSchedule.dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 8
      Width = 80
    end
    object lblPCTDes: TcxLabel
      Left = 315
      Top = 56
      Caption = 'PCT Designer'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 9
      Transparent = True
    end
    object edLotNum: TcxDBTextEdit
      Left = 242
      Top = 28
      DataBinding.DataField = 'Lot_Num'
      DataBinding.DataSource = dmProdSchedule.dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      TabOrder = 10
      Width = 46
    end
    object cxLabel10: TcxLabel
      Left = 206
      Top = 29
      Caption = 'Lot #'
      TabOrder = 11
      Transparent = True
    end
    object edOwner: TcxDBTextEdit
      Left = 74
      Top = 109
      TabStop = False
      DataBinding.DataField = 'Owner'
      DataBinding.DataSource = dmProdSchedule.dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 12
      Width = 214
    end
    object lblJobLocation: TcxLabel
      Left = 32
      Top = 110
      Caption = 'Owner'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 13
      Transparent = True
    end
    object edRelease: TcxDBTextEdit
      Left = 389
      Top = 82
      DataBinding.DataField = 'pd_Release'
      DataBinding.DataSource = dmProdSchedule.dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      TabOrder = 14
      Width = 80
    end
    object lblRelease: TcxLabel
      Left = 341
      Top = 83
      Caption = 'Release'
      TabOrder = 15
    end
    object lblPlan: TcxLabel
      Left = 359
      Top = 29
      Caption = 'Plan'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 16
      Transparent = True
    end
    object edPlan: TcxDBTextEdit
      Left = 389
      Top = 28
      DataBinding.DataField = 'pd_Plan'
      DataBinding.DataSource = dmProdSchedule.dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      TabOrder = 17
      Width = 80
    end
    object cxLabel12: TcxLabel
      Left = 343
      Top = 110
      Caption = 'PCT PM'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 18
      Transparent = True
    end
    object cbPCTPM: TcxDBComboBox
      Left = 389
      Top = 109
      DataBinding.DataField = 'pd_pctPM'
      DataBinding.DataSource = dmProdSchedule.dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      TabOrder = 19
      Width = 80
    end
    object cxGroupBox1: TcxGroupBox
      Left = 493
      Top = 23
      Caption = 'Survey Monkey'
      ParentBackground = False
      ParentFont = False
      Style.BorderColor = clWindowFrame
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.LookAndFeel.SkinName = ''
      Style.Shadow = False
      Style.IsFontAssigned = True
      StyleDisabled.LookAndFeel.SkinName = ''
      TabOrder = 20
      Height = 108
      Width = 425
      object cxLabel2: TcxLabel
        Left = 40
        Top = 22
        Caption = 'Date Sent'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 0
        Transparent = True
      end
      object dbDateSent: TcxDBDateEdit
        Left = 98
        Top = 21
        DataBinding.DataField = 'pd_SurverySent1'
        DataBinding.DataSource = dmProdSchedule.dsJobInfo
        Properties.Alignment.Horz = taCenter
        Properties.OnEditValueChanged = dbDateSentPropertiesEditValueChanged
        TabOrder = 1
        Width = 100
      end
      object dbDateRec: TcxDBDateEdit
        Left = 292
        Top = 73
        DataBinding.DataField = 'pd_SurveyReceived'
        DataBinding.DataSource = dmProdSchedule.dsJobInfo
        Properties.Alignment.Horz = taCenter
        Properties.OnEditValueChanged = dbDateRecPropertiesEditValueChanged
        TabOrder = 2
        Width = 100
      end
      object cxLabel9: TcxLabel
        Left = 27
        Top = 49
        Caption = 'Date ReSent'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 3
        Transparent = True
      end
      object dbDateResent: TcxDBDateEdit
        Left = 98
        Top = 48
        DataBinding.DataField = 'pd_SurveySent2'
        DataBinding.DataSource = dmProdSchedule.dsJobInfo
        Properties.Alignment.Horz = taCenter
        Properties.OnEditValueChanged = dbDateResentPropertiesEditValueChanged
        TabOrder = 4
        Width = 100
      end
      object cxLabel11: TcxLabel
        Left = 212
        Top = 76
        Caption = 'Date Received'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 5
        Transparent = True
      end
      object cxLabel13: TcxLabel
        Left = 22
        Top = 76
        Caption = 'Third Attempt'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 6
        Transparent = True
      end
      object dbThirdAttempt: TcxDBDateEdit
        Left = 98
        Top = 75
        DataBinding.DataField = 'pd_ThirdSurvey'
        DataBinding.DataSource = dmProdSchedule.dsJobInfo
        Properties.Alignment.Horz = taCenter
        Properties.OnEditValueChanged = dbThirdAttemptPropertiesEditValueChanged
        TabOrder = 7
        Width = 100
      end
      object cxLabel14: TcxLabel
        Left = 214
        Top = 22
        Caption = 'Bounced Email'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 8
        Transparent = True
      end
      object dbBounced: TcxDBDateEdit
        Left = 292
        Top = 21
        DataBinding.DataField = 'pd_BouncedSurvey'
        DataBinding.DataSource = dmProdSchedule.dsJobInfo
        Properties.Alignment.Horz = taCenter
        Properties.OnEditValueChanged = dbBouncedPropertiesEditValueChanged
        TabOrder = 9
        Width = 100
      end
      object cxLabel15: TcxLabel
        Left = 243
        Top = 49
        Caption = 'Opt Out'
        ParentColor = False
        Style.Color = clBtnFace
        TabOrder = 10
        Transparent = True
      end
      object dbOptOut: TcxDBDateEdit
        Left = 292
        Top = 48
        DataBinding.DataField = 'pd_OptOutSurvey'
        DataBinding.DataSource = dmProdSchedule.dsJobInfo
        Properties.Alignment.Horz = taCenter
        Properties.OnEditValueChanged = dbOptOutPropertiesEditValueChanged
        TabOrder = 11
        Width = 100
      end
    end
  end
  object pnlSurveyQuest: TJvCaptionPanel [3]
    Left = 0
    Top = 199
    Width = 944
    Height = 646
    Align = alClient
    Buttons = []
    Caption = 'Survey Questions'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    TabOrder = 3
    object lblQuestion1: TcxLabel
      Left = 9
      Top = 44
      Caption = 
        '1: My design consultant was qualified and knowledgeable about ca' +
        'binetry design.'
      TabOrder = 0
    end
    object lblQuestion2: TcxLabel
      Left = 9
      Top = 74
      Caption = 
        '2: My design consultant was courteous and professional throughou' +
        't the selection process.'
      Style.TextColor = clNone
      TabOrder = 1
    end
    object lblQuestion3: TcxLabel
      Left = 9
      Top = 104
      Caption = 
        '3: My design consultant exceeded my expectations in helping me p' +
        'ersonalize my new home'#39's custom cabinetry.'
      TabOrder = 2
    end
    object lblQuestion4: TcxLabel
      Left = 9
      Top = 134
      Caption = 
        '4: My design consultant was able to answer all of my questions d' +
        'uring the consultation.'
      TabOrder = 3
    end
    object lblQuestion5: TcxLabel
      Left = 9
      Top = 164
      Caption = 
        '5: My design consultant was able to provide pricing for all opti' +
        'ons and selections during the consultation.'
      TabOrder = 4
    end
    object lblQuestion6: TcxLabel
      Left = 9
      Top = 263
      Caption = 
        '6: I was satisfied with Precision Cabinets'#39' high level of cabine' +
        'try options, selections, and customization options.'
      TabOrder = 5
    end
    object lblQuestion7: TcxLabel
      Left = 9
      Top = 293
      Caption = 
        '7: My time at Precision Cabinets was well spent and exceeded my ' +
        'expectations.'
      TabOrder = 6
    end
    object lblQuestion8: TcxLabel
      Left = 9
      Top = 323
      Caption = 
        '8: I consider Precision Cabinets to be a very important piece of' +
        ' my builder'#39's Options Program.'
      TabOrder = 7
    end
    object lblQuestion9: TcxLabel
      Left = 9
      Top = 353
      Caption = 
        '9: Where did we meet or exceed your expectations. Check all that' +
        ' apply.'
      TabOrder = 8
    end
    object edResult2: TcxDBCurrencyEdit
      Left = 866
      Top = 73
      DataBinding.DataField = 'A2'
      DataBinding.DataSource = dmProdSchedule.dsSurvey
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = ',0;(,0)'
      Style.BorderColor = clBtnShadow
      Style.Color = clBtnFace
      Style.TextColor = clBtnShadow
      TabOrder = 9
      Width = 39
    end
    object edResult3: TcxDBCurrencyEdit
      Left = 866
      Top = 103
      DataBinding.DataField = 'A3'
      DataBinding.DataSource = dmProdSchedule.dsSurvey
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = ',0;(,0)'
      Properties.ReadOnly = True
      TabOrder = 10
      Width = 39
    end
    object edResult4: TcxDBCurrencyEdit
      Left = 866
      Top = 133
      DataBinding.DataField = 'A4'
      DataBinding.DataSource = dmProdSchedule.dsSurvey
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '0;(0)'
      TabOrder = 11
      Width = 39
    end
    object edResult5: TcxDBCurrencyEdit
      Left = 866
      Top = 163
      DataBinding.DataField = 'A5'
      DataBinding.DataSource = dmProdSchedule.dsSurvey
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '0;(0)'
      TabOrder = 12
      Width = 39
    end
    object edResult6: TcxDBCurrencyEdit
      Left = 866
      Top = 262
      DataBinding.DataField = 'B6'
      DataBinding.DataSource = dmProdSchedule.dsSurvey
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '0;(0)'
      TabOrder = 13
      Width = 39
    end
    object edResult7: TcxDBCurrencyEdit
      Left = 866
      Top = 292
      DataBinding.DataField = 'B7'
      DataBinding.DataSource = dmProdSchedule.dsSurvey
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '0;(0)'
      TabOrder = 14
      Width = 39
    end
    object edResult8: TcxDBCurrencyEdit
      Left = 866
      Top = 322
      DataBinding.DataField = 'B8'
      DataBinding.DataSource = dmProdSchedule.dsSurvey
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '0;(0)'
      TabOrder = 15
      Width = 39
    end
    object edCompanyTotal: TcxDBCurrencyEdit
      Left = 866
      Top = 429
      DataBinding.DataField = 'Company_Total'
      DataBinding.DataSource = dmProdSchedule.dsSurvey
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '0;(0)'
      TabOrder = 16
      Width = 39
    end
    object lblCompany_Total: TcxLabel
      Left = 784
      Top = 430
      Caption = 'Company Total'
      TabOrder = 17
    end
    object edConsTotal: TcxDBCurrencyEdit
      Left = 866
      Top = 193
      DataBinding.DataField = 'Cons_Total'
      DataBinding.DataSource = dmProdSchedule.dsSurvey
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '0;(0)'
      TabOrder = 18
      Width = 39
    end
    object lblConsTotal: TcxLabel
      Left = 777
      Top = 194
      Caption = 'Consultant Total'
      TabOrder = 19
    end
    object edResult1: TcxDBCurrencyEdit
      Left = 866
      Top = 43
      DataBinding.DataField = 'A1'
      DataBinding.DataSource = dmProdSchedule.dsSurvey
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '0;(0)'
      TabOrder = 20
      Width = 39
    end
    object edConsAvg: TcxDBCurrencyEdit
      Left = 866
      Top = 223
      DataBinding.DataField = 'Cons_Avg'
      DataBinding.DataSource = dmProdSchedule.dsSurvey
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '0.0;(0.0)'
      TabOrder = 21
      Width = 39
    end
    object lblConsAvg: TcxLabel
      Left = 782
      Top = 224
      Caption = 'Consultant Avg'
      TabOrder = 22
    end
    object edCompanyAvg: TcxDBCurrencyEdit
      Left = 866
      Top = 459
      DataBinding.DataField = 'Company_Avg'
      DataBinding.DataSource = dmProdSchedule.dsSurvey
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '0.0;(0.0)'
      TabOrder = 23
      Width = 39
    end
    object lblCompanyAvg: TcxLabel
      Left = 789
      Top = 460
      Caption = 'Company Avg'
      TabOrder = 24
    end
    object cbQuestion1_Answer: TcxDBComboBox
      Left = 739
      Top = 43
      DataBinding.DataField = 'Question1_Answer'
      DataBinding.DataSource = dmProdSchedule.dsSurvey
      Properties.Items.Strings = (
        'Strongly Agree'
        'Agree'
        'Neutral'
        'Disagree'
        'Strongly Disagree')
      Properties.OnEditValueChanged = cbQuestion1_AnswerPropertiesEditValueChanged
      TabOrder = 25
      Width = 121
    end
    object cbQuestion3_Answer: TcxDBComboBox
      Left = 739
      Top = 103
      DataBinding.DataField = 'Question3_Answer'
      DataBinding.DataSource = dmProdSchedule.dsSurvey
      Properties.Items.Strings = (
        'Strongly Agree'
        'Agree'
        'Neutral'
        'Disagree'
        'Strongly Disagree')
      Properties.OnEditValueChanged = cbQuestion3_AnswerPropertiesEditValueChanged
      TabOrder = 26
      Width = 121
    end
    object cbQuestion4_Answer: TcxDBComboBox
      Left = 739
      Top = 133
      DataBinding.DataField = 'Question4_Answer'
      DataBinding.DataSource = dmProdSchedule.dsSurvey
      Properties.Items.Strings = (
        'Strongly Agree'
        'Agree'
        'Neutral'
        'Disagree'
        'Strongly Disagree')
      Properties.OnEditValueChanged = cbQuestion4_AnswerPropertiesEditValueChanged
      TabOrder = 27
      Width = 121
    end
    object cbQuestion5_Answer: TcxDBComboBox
      Left = 739
      Top = 163
      DataBinding.DataField = 'Question5_Answer'
      DataBinding.DataSource = dmProdSchedule.dsSurvey
      Properties.Items.Strings = (
        'Strongly Agree'
        'Agree'
        'Neutral'
        'Disagree'
        'Strongly Disagree')
      Properties.OnEditValueChanged = cbQuestion5_AnswerPropertiesEditValueChanged
      TabOrder = 28
      Width = 121
    end
    object cbQuestion6_Answer: TcxDBComboBox
      Left = 739
      Top = 262
      DataBinding.DataField = 'Question6_Answer'
      DataBinding.DataSource = dmProdSchedule.dsSurvey
      Properties.Items.Strings = (
        'Strongly Agree'
        'Agree'
        'Neutral'
        'Disagree'
        'Strongly Disagree')
      Properties.OnEditValueChanged = cbQuestion6_AnswerPropertiesEditValueChanged
      TabOrder = 29
      Width = 121
    end
    object cbQuestion7_Answer: TcxDBComboBox
      Left = 739
      Top = 292
      DataBinding.DataField = 'Question7_Answer'
      DataBinding.DataSource = dmProdSchedule.dsSurvey
      Properties.Items.Strings = (
        'Strongly Agree'
        'Agree'
        'Neutral'
        'Disagree'
        'Strongly Disagree')
      Properties.OnEditValueChanged = cbQuestion7_AnswerPropertiesEditValueChanged
      TabOrder = 30
      Width = 121
    end
    object cbQuestion8_Answer: TcxDBComboBox
      Left = 739
      Top = 322
      DataBinding.DataField = 'Question8_Answer'
      DataBinding.DataSource = dmProdSchedule.dsSurvey
      Properties.Items.Strings = (
        'Strongly Agree'
        'Agree'
        'Neutral'
        'Disagree'
        'Strongly Disagree')
      Properties.OnEditValueChanged = cbQuestion8_AnswerPropertiesEditValueChanged
      TabOrder = 31
      Width = 121
    end
    object edResult9: TcxDBCurrencyEdit
      Left = 32
      Top = 407
      DataBinding.DataField = 'B9'
      DataBinding.DataSource = dmProdSchedule.dsSurvey
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '0;(0)'
      TabOrder = 32
      Width = 39
    end
    object edResult10: TcxDBCurrencyEdit
      Left = 32
      Top = 459
      DataBinding.DataField = 'B10'
      DataBinding.DataSource = dmProdSchedule.dsSurvey
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '0;(0)'
      TabOrder = 33
      Width = 39
    end
    object edResult11: TcxDBCurrencyEdit
      Left = 149
      Top = 407
      DataBinding.DataField = 'B11'
      DataBinding.DataSource = dmProdSchedule.dsSurvey
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '0;(0)'
      TabOrder = 34
      Width = 39
    end
    object edResult12: TcxDBCurrencyEdit
      Left = 149
      Top = 460
      DataBinding.DataField = 'B12'
      DataBinding.DataSource = dmProdSchedule.dsSurvey
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '0;(0)'
      TabOrder = 35
      Width = 39
    end
    object edResult13: TcxDBCurrencyEdit
      Left = 253
      Top = 407
      DataBinding.DataField = 'B13'
      DataBinding.DataSource = dmProdSchedule.dsSurvey
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '0;(0)'
      TabOrder = 36
      Width = 39
    end
    object lblQuestion10: TcxLabel
      Left = 6
      Top = 494
      Caption = 
        '10. Is there anything else that you would like to tell us about ' +
        'your experience with Precision Cabinets? (Optional)'
      TabOrder = 37
    end
    object memOptional: TcxDBMemo
      Left = 32
      Top = 524
      DataBinding.DataField = 'Optional_Com'
      DataBinding.DataSource = dmProdSchedule.dsSurvey
      Properties.ScrollBars = ssVertical
      TabOrder = 38
      OnEnter = memOptionalEnter
      Height = 87
      Width = 429
    end
    object cbOptAvail: TcxDBCheckBox
      Left = 29
      Top = 385
      Caption = 'Options Available'
      DataBinding.DataField = 'OptionsAvail'
      DataBinding.DataSource = dmProdSchedule.dsSurvey
      Properties.NullStyle = nssUnchecked
      TabOrder = 39
      OnClick = cbOptAvailClick
    end
    object cbQualityProd: TcxDBCheckBox
      Left = 29
      Top = 435
      Caption = 'Quality Of Product'
      DataBinding.DataField = 'QualityProd'
      DataBinding.DataSource = dmProdSchedule.dsSurvey
      Properties.NullStyle = nssUnchecked
      TabOrder = 40
      OnClick = cbQualityProdClick
    end
    object cbDesOpt: TcxDBCheckBox
      Left = 146
      Top = 385
      Caption = 'Design Options'
      DataBinding.DataField = 'DesOpt'
      DataBinding.DataSource = dmProdSchedule.dsSurvey
      Properties.NullStyle = nssUnchecked
      TabOrder = 41
      OnClick = cbDesOptClick
    end
    object cbPerCus: TcxDBCheckBox
      Left = 146
      Top = 435
      Caption = 'Personalization'
      DataBinding.DataField = 'PerCus'
      DataBinding.DataSource = dmProdSchedule.dsSurvey
      Properties.NullStyle = nssUnchecked
      TabOrder = 42
      OnClick = cbPerCusClick
    end
    object cbNOTA: TcxDBCheckBox
      Left = 249
      Top = 385
      Caption = 'None Of The Above'
      DataBinding.DataField = 'NOTA'
      DataBinding.DataSource = dmProdSchedule.dsSurvey
      Properties.NullStyle = nssUnchecked
      TabOrder = 43
      OnClick = cbNOTAClick
    end
  end
  object cbQuestion2_Answer: TcxDBComboBox [4]
    Left = 742
    Top = 275
    DataBinding.DataField = 'Question2_Answer'
    DataBinding.DataSource = dmProdSchedule.dsSurvey
    Properties.Items.Strings = (
      'Strongly Agree'
      'Agree'
      'Neutral'
      'Disagree'
      'Strongly Disagree')
    Properties.OnEditValueChanged = cbQuestion2_AnswerPropertiesEditValueChanged
    TabOrder = 4
    Width = 121
  end
  object imgLstSortGlyphs: TImageList
    ShareImages = True
    Left = 1052
    Top = 162
    Bitmap = {
      494C010105000700040010001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000002000000001002000000000000020
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000BFBFBF00A0A0A000A0A0A000A0A0A000A0A0A000404040000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000009F9F
      9F00DFDFDF00CFCFCF00DFDFDF00EFEFEF00DFDFDF00DFDFDF00C0C0C0006060
      6000606060000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000009F9F9F00CFCF
      CF00C0C0C0009F9F9F00AFAFAF00AFAFAF00AFAFAF0090909000CFCFCF00C0C0
      C000909090006060600000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000009F9F9F00CFCFCF00C0C0
      C000C0C0C000CFCFCF00B0B0B000C0C0C000C0C0C000C0C0C000B0B0B000A0A0
      A000C0C0C0009090900060606000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CFCFCF00C0C0C000C0C0
      C000C0C0C000CFCFCF00AFAFAF00C0C0C000C0C0C000C0C0C000CFCFCF00CFCF
      CF00A0A0A000C0C0C00050505000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000DFDFDF00CFCFCF00CFCF
      CF00C0C0C000C0C0C000DFDFDF00A0A0A000C0C0C000C0C0C000CFCFCF00CFCF
      CF00DFDFDF00CFCFCF0060606000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000BFBFBF00C0C0C000CFCFCF00CFCF
      CF00CFCFCF00B0B0B0000000000090909000C0C0C000C0C0C000CFCFCF00A0A0
      A000C0C0C000C0C0C000C0C0C000404040000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000BFBFBF00C0C0C000C0C0C000C0C0
      C000C0C0C000DFDFDF00B0B0B000AFAFAF00A0A0A000AFAFAF00AFAFAF00C0C0
      C000C0C0C000C0C0C000C0C0C000404040000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000BFBFBF00C0C0C000C0C0C000C0C0
      C000CFCFCF00DFDFDF00C0C0C000CFCFCF00CFCFCF00C0C0C000BFBFBF00BFBF
      BF00C0C0C000C0C0C000C0C0C000404040000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000009F9F9F00CFCFCF00C0C0C000C0C0
      C000C0C0C000BFBFBF00A0A0A000C0C0C000B0B0B000A0A0A000BFBFBF00CFCF
      CF00C0C0C000C0C0C00090909000606060000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000DFDFDF00C0C0C000C0C0
      C000C0C0C000DFDFDF00BFBFBF00B0B0B000C0C0C000C0C0C000BFBFBF00C0C0
      C000C0C0C000C0C0C00060606000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000BFBFBF00C0C0C000C0C0
      C000CFCFCF00C0C0C000EFEFEF00CFCFCF00B0B0B000AFAFAF00CFCFCF00C0C0
      C000C0C0C000C0C0C00040404000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000CFCFCF00CFCF
      CF00CFCFCF00CFCFCF00CFCFCF00DFDFDF00CFCFCF00C0C0C000C0C0C000DFDF
      DF00CFCFCF005050500000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000CFCF
      CF00CFCFCF00DFDFDF00DFDFDF00CFCFCF00DFDFDF00DFDFDF00EFEFEF00CFCF
      CF00505050000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000BFBFBF00DFDFDF00CFCFCF00CFCFCF00DFDFDF00C0C0C000000000006060
      6000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000203
      0400020304000203040002030400020304000203040002030400000000000000
      0000000000000000000000000000000000000000000000000000000000000203
      0400020304000203040000000000000000000000000002030400020304000203
      0400000000000000000000000000000000000000000000000000020304000203
      0400000000000000000000000000020304000000000000000000000000000203
      0400020304000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000020304000203040000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000203
      0400020304000203040002030400020304000203040002030400020304000203
      0400000000000000000000000000000000000000000000000000000000000203
      0400020304000203040000000000000000000000000002030400020304000203
      0400000000000000000000000000000000000000000000000000020304000203
      0400000000000000000002030400020304000203040000000000000000000203
      0400020304000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000020304000203040000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000203
      0400020304000000000000000000000000000000000000000000020304000203
      0400000000000000000000000000000000000000000000000000000000000203
      0400020304000203040000000000000000000000000002030400020304000203
      0400000000000000000000000000000000000000000000000000020304000203
      0400000000000000000002030400020304000203040000000000000000000203
      0400020304000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000020304000203040000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000203
      0400020304000000000000000000000000000000000000000000000000000203
      0400020304000000000000000000000000000000000000000000000000000203
      0400020304000203040000000000000000000000000002030400020304000203
      0400020304000000000000000000000000000000000000000000020304000203
      0400000000000000000002030400020304000203040000000000000000000203
      0400020304000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000020304000203040000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000203
      0400020304000000000000000000000000000000000000000000000000000203
      0400020304000000000000000000000000000000000000000000020304000203
      0400000000000203040002030400000000000203040002030400000000000203
      0400020304000000000000000000000000000000000000000000020304000203
      0400000000000203040002030400000000000203040002030400000000000203
      0400020304000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000020304000203040000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000203
      0400020304000000000000000000000000000000000000000000000000000203
      0400020304000000000000000000000000000000000000000000020304000203
      0400000000000203040002030400000000000203040002030400000000000203
      0400020304000000000000000000000000000000000000000000020304000203
      0400000000000203040002030400000000000203040002030400000000000203
      0400020304000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000020304000203040000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000203
      0400020304000000000000000000000000000000000000000000000000000203
      0400020304000000000000000000000000000000000000000000020304000203
      0400000000000203040002030400000000000203040002030400000000000203
      0400020304000000000000000000000000000000000000000000020304000203
      0400000000000203040002030400000000000203040002030400000000000203
      0400020304000000000000000000000000000000000000000000000000000000
      0000000000000000000002030400020304000203040002030400000000000000
      0000000000000000000000000000000000000000000000000000000000000203
      0400020304000000000000000000000000000000000000000000000000000203
      0400020304000000000000000000000000000000000002030400020304000000
      0000000000000203040002030400000000000203040002030400000000000000
      0000020304000203040000000000000000000000000000000000020304000203
      0400000000000203040000000000000000000000000002030400000000000203
      0400020304000000000000000000000000000000000000000000000000000000
      0000000000000203040002030400000000000000000002030400020304000000
      0000000000000000000000000000000000000000000000000000000000000203
      0400020304000000000000000000000000000000000000000000000000000203
      0400020304000000000000000000000000000000000002030400020304000000
      0000000000000203040002030400000000000203040002030400000000000000
      0000020304000203040000000000000000000000000000000000020304000203
      0400020304000203040000000000000000000000000002030400020304000203
      0400020304000000000000000000000000000000000000000000000000000000
      0000000000000203040002030400000000000000000002030400020304000000
      0000000000000000000000000000000000000000000000000000000000000203
      0400020304000000000000000000000000000000000000000000020304000203
      0400000000000000000000000000000000000000000002030400020304000000
      0000000000000000000002030400020304000203040000000000000000000000
      0000020304000203040000000000000000000000000000000000020304000203
      0400020304000203040000000000000000000000000002030400020304000203
      0400020304000000000000000000000000000000000000000000000000000000
      0000020304000203040000000000000000000000000000000000020304000203
      0400000000000000000000000000000000000000000000000000000000000203
      0400020304000203040002030400020304000203040002030400020304000203
      0400000000000000000000000000000000000203040002030400020304000000
      0000000000000000000002030400020304000203040000000000000000000000
      0000000000000203040002030400000000000000000000000000020304000203
      0400020304000000000000000000000000000000000000000000020304000203
      0400020304000000000000000000000000000000000000000000000000000203
      0400020304000203040000000000000000000000000000000000020304000203
      0400020304000000000000000000000000000000000000000000000000000203
      0400020304000203040002030400020304000203040002030400000000000000
      0000000000000000000000000000000000000203040002030400000000000000
      0000000000000000000002030400020304000203040000000000000000000000
      0000000000000203040002030400000000000000000000000000020304000203
      0400020304000000000000000000000000000000000000000000020304000203
      0400020304000000000000000000000000000000000000000000000000000203
      0400020304000000000000000000000000000000000000000000000000000203
      0400020304000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000200000000100010000000000000100000000000000000000
      000000000000000000000000FFFFFF00F81F000000000000E007000000000000
      C003000000000000800100000000000080010000000000008001000000000000
      0200000000000000000000000000000000000000000000000000000000000000
      80010000000000008001000000000000C003000000000000E007000000000000
      F02F000000000000FFFF000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      E03FE38FCEE7FE7FE00FE38FCC67FE7FE7CFE38FCC67FE7FE7E7E387CC67FE7F
      E7E7C927C927FE7FE7E7C927C927FE7FE7E7C927C927FC3FE7E79933CBA7F99F
      E7E79933C387F99FE7CF9C73C387F3CFE00F1C79C7C7E3C7E03F3C79C7C7E7E7
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00000000000000000000000000000000
      000000000000}
  end
end
