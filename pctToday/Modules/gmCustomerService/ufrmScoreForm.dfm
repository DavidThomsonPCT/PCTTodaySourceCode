inherited frmScoreForm: TfrmScoreForm
  Left = 1098
  Top = 392
  Caption = 'Appointment Scorecard'
  ClientHeight = 581
  ClientWidth = 637
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 655
  ExplicitHeight = 622
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 562
    Width = 637
    ExplicitTop = 561
    ExplicitWidth = 633
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 637
    Height = 47
    ButtonHeight = 40
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmWorkorder.imgList
    TabOrder = 1
    ExplicitWidth = 633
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
      ImageIndex = 15
      ParentShowHint = False
      ShowHint = True
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 48
      Top = 0
      Caption = 'btnCancel'
      Enabled = False
      ImageIndex = 14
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
  object JvCaptionPanel1: TJvCaptionPanel [2]
    Left = 0
    Top = 47
    Width = 637
    Height = 234
    Align = alTop
    Buttons = []
    Caption = 'Workorder Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    Enabled = False
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 633
    object lblWoNumber: TcxLabel
      Left = 50
      Top = 21
      Caption = 'Workorder #'
    end
    object edWoNumber: TcxDBTextEdit
      Left = 123
      Top = 20
      DataBinding.DataField = 'wonum'
      DataBinding.DataSource = dmWorkorder.dsScorecardForm
      Enabled = False
      TabOrder = 1
      Width = 55
    end
    object lblJobNumber: TcxLabel
      Left = 186
      Top = 21
      Caption = 'Job #'
    end
    object edJobNumber: TcxDBTextEdit
      Left = 220
      Top = 20
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dmWorkorder.dsScorecardForm
      Enabled = False
      Properties.Alignment.Horz = taLeftJustify
      Properties.ReadOnly = True
      TabOrder = 3
      Width = 50
    end
    object lblPart: TcxLabel
      Left = 280
      Top = 21
      Caption = 'Part'
    end
    object edPart: TcxDBTextEdit
      Left = 303
      Top = 20
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dmWorkorder.dsScorecardForm
      Enabled = False
      Properties.ReadOnly = True
      TabOrder = 5
      Width = 35
    end
    object lblContractor: TcxLabel
      Left = 60
      Top = 47
      Caption = 'Contractor'
    end
    object edContractor: TcxDBTextEdit
      Left = 123
      Top = 46
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dmWorkorder.dsScorecardForm
      Enabled = False
      Properties.ReadOnly = True
      TabOrder = 7
      Width = 216
    end
    object lblJobName: TcxLabel
      Left = 65
      Top = 73
      Caption = 'Job Name'
    end
    object edJobName: TcxDBTextEdit
      Left = 123
      Top = 72
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dmWorkorder.dsScorecardForm
      Enabled = False
      Properties.ReadOnly = True
      TabOrder = 9
      Width = 216
    end
    object lblJobLocation: TcxLabel
      Left = 53
      Top = 151
      Caption = 'Job Location'
    end
    object lblStreetAddress: TcxLabel
      Left = 53
      Top = 125
      Caption = 'Street Name'
    end
    object edStreetName: TcxDBTextEdit
      Left = 123
      Top = 124
      DataBinding.DataField = 'Street_Name'
      DataBinding.DataSource = dmWorkorder.dsScorecardForm
      Enabled = False
      Properties.ReadOnly = True
      TabOrder = 12
      Width = 147
    end
    object lblLotNumber: TcxLabel
      Left = 206
      Top = 99
      Caption = '#'
    end
    object edStreetNum: TcxDBTextEdit
      Left = 123
      Top = 98
      DataBinding.DataField = 'Street_Num'
      DataBinding.DataSource = dmWorkorder.dsScorecardForm
      Enabled = False
      Properties.ReadOnly = True
      TabOrder = 14
      Width = 69
    end
    object lblStreetNum: TcxLabel
      Left = 72
      Top = 99
      Caption = 'Street #'
    end
    object edJobLocation: TcxDBComboBox
      Left = 123
      Top = 150
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dmWorkorder.dsScorecardForm
      Enabled = False
      TabOrder = 16
      Width = 147
    end
    object edSuitePOBox: TcxDBTextEdit
      Left = 218
      Top = 98
      DataBinding.DataField = 'SuitePOBox'
      DataBinding.DataSource = dmWorkorder.dsScorecardForm
      Enabled = False
      Properties.ReadOnly = True
      TabOrder = 17
      Width = 52
    end
    object lblRegion: TcxLabel
      Left = 80
      Top = 181
      Caption = 'Region'
    end
    object cbRegion: TcxDBComboBox
      Left = 123
      Top = 177
      DataBinding.DataField = 'woRegion'
      DataBinding.DataSource = dmWorkorder.dsScorecardForm
      Enabled = False
      Properties.DropDownListStyle = lsFixedList
      Properties.Items.Strings = (
        '1'
        '2'
        '3'
        '4'
        '5'
        '6'
        '7'
        '8'
        '9'
        '10'
        '11'
        '12'
        '13'
        '14'
        '15')
      Style.Color = 11777023
      TabOrder = 19
      Width = 50
    end
    object lblWorkorderClass: TcxLabel
      Left = 188
      Top = 179
      Caption = 'Class'
    end
    object cbWorkorderClass: TcxDBComboBox
      Left = 223
      Top = 177
      DataBinding.DataField = 'woclass'
      DataBinding.DataSource = dmWorkorder.dsScorecardForm
      Enabled = False
      Properties.DropDownListStyle = lsFixedList
      Properties.DropDownRows = 10
      Properties.Items.Strings = (
        'ADD'
        'CE'
        'CS'
        'DP2'
        'LC'
        'MISC'
        'MISC-D'
        'MISC-W'
        'PEND'
        'RT'
        'WARR')
      Style.Color = 11777023
      TabOrder = 21
      Width = 47
    end
    object lblComments: TcxLabel
      Left = 350
      Top = 107
      Caption = 'Comments'
    end
    object memComments: TcxDBMemo
      Left = 410
      Top = 106
      DataBinding.DataField = 'wocomments'
      DataBinding.DataSource = dmWorkorder.dsScorecardForm
      Enabled = False
      Properties.ScrollBars = ssVertical
      Style.Color = 11777023
      TabOrder = 23
      Height = 53
      Width = 215
    end
    object cxLabel1: TcxLabel
      Left = 331
      Top = 165
      Caption = 'Parts and Instructions'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      Width = 61
      AnchorX = 392
    end
    object memParts: TcxDBMemo
      Left = 410
      Top = 165
      DataBinding.DataField = 'wodescription'
      DataBinding.DataSource = dmWorkorder.dsScorecardForm
      Enabled = False
      Properties.ScrollBars = ssVertical
      Style.Color = 11777023
      TabOrder = 25
      Height = 58
      Width = 215
    end
    object cxLabel3: TcxLabel
      Left = 49
      Top = 203
      Caption = 'Scheduled By'
    end
    object edScheduledBy: TcxDBTextEdit
      Left = 123
      Top = 202
      DataBinding.DataField = 'woshippedby'
      DataBinding.DataSource = dmWorkorder.dsScorecardForm
      Enabled = False
      Properties.ReadOnly = True
      TabOrder = 27
      Width = 147
    end
  end
  object JvCaptionPanel3: TJvCaptionPanel [3]
    Left = 0
    Top = 281
    Width = 637
    Height = 281
    Align = alClient
    Buttons = []
    Caption = 'Complete/Missing Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    ExplicitWidth = 633
    ExplicitHeight = 280
    object Label3: TLabel
      Left = 476
      Top = 248
      Width = 63
      Height = 13
      Caption = 'Logged In By'
    end
    object Label4: TLabel
      Left = 261
      Top = 248
      Width = 74
      Height = 13
      Caption = 'Logged In Date'
    end
    object edApptCompleteDate: TcxDBDateEdit
      Left = 122
      Top = 245
      DataBinding.DataField = 'woappt_completedate'
      DataBinding.DataSource = dmWorkorder.dsScorecardForm
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      TabOrder = 0
      Width = 80
    end
    object cxLabel11: TcxLabel
      Left = 1
      Top = 245
      AutoSize = False
      Caption = 'Actual Complete Date'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.Shadow = False
      Style.TransparentBorder = True
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taRightJustify
      Properties.Alignment.Vert = taVCenter
      Height = 19
      Width = 115
      AnchorX = 116
      AnchorY = 255
    end
    object cxLabel12: TcxLabel
      Left = -24
      Top = 50
      AutoSize = False
      Caption = '100% Complete'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.Shadow = False
      Style.TransparentBorder = True
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taRightJustify
      Properties.Alignment.Vert = taVCenter
      Height = 19
      Width = 140
      AnchorX = 116
      AnchorY = 60
    end
    object edApptComplete: TcxDBComboBox
      Left = 122
      Top = 50
      DataBinding.DataField = 'woappt_complete'
      DataBinding.DataSource = dmWorkorder.dsScorecardForm
      Properties.Items.Strings = (
        'Yes'
        'No')
      Properties.OnCloseUp = edApptCompletePropertiesCloseUp
      TabOrder = 3
      Width = 80
    end
    object cxLabel14: TcxLabel
      Left = 3
      Top = 105
      Caption = 'Missing Items && Details'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object memMissingDetails: TcxDBMemo
      Left = 122
      Top = 105
      DataBinding.DataField = 'woappt_missing'
      DataBinding.DataSource = dmWorkorder.dsScorecardForm
      Enabled = False
      TabOrder = 5
      Height = 64
      Width = 216
    end
    object edApptLoggedBy: TcxDBTextEdit
      Left = 545
      Top = 245
      TabStop = False
      DataBinding.DataField = 'woappt_loggedinby'
      DataBinding.DataSource = dmWorkorder.dsScorecardForm
      Enabled = False
      Properties.Alignment.Horz = taLeftJustify
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 6
      Width = 80
    end
    object edApptLoggedDate: TcxDBDateEdit
      Left = 341
      Top = 245
      TabStop = False
      DataBinding.DataField = 'woappt_loggedindate'
      DataBinding.DataSource = dmWorkorder.dsScorecardForm
      Enabled = False
      Properties.Alignment.Horz = taLeftJustify
      Properties.DateButtons = [btnClear, btnToday]
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 7
      Width = 80
    end
    object cxLabel15: TcxLabel
      Left = 1
      Top = 23
      AutoSize = False
      Caption = 'Committed Date'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.Shadow = False
      Style.TransparentBorder = True
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taRightJustify
      Properties.Alignment.Vert = taVCenter
      Height = 19
      Width = 115
      AnchorX = 116
      AnchorY = 33
    end
    object edApptCommitDate: TcxDBDateEdit
      Left = 122
      Top = 23
      DataBinding.DataField = 'woappt_commitdate'
      DataBinding.DataSource = dmWorkorder.dsScorecardForm
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      TabOrder = 9
      Width = 80
    end
    object memMissingReasons: TcxDBMemo
      Left = 122
      Top = 175
      DataBinding.DataField = 'woappt_reason'
      DataBinding.DataSource = dmWorkorder.dsScorecardForm
      Enabled = False
      TabOrder = 10
      Height = 64
      Width = 216
    end
    object cxLabel2: TcxLabel
      Left = 42
      Top = 176
      Caption = 'Missed Reason'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object cxLabel4: TcxLabel
      Left = 210
      Top = 50
      AutoSize = False
      Caption = 'On Time'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.Shadow = False
      Style.TransparentBorder = True
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taRightJustify
      Properties.Alignment.Vert = taVCenter
      Height = 19
      Width = 44
      AnchorX = 254
      AnchorY = 60
    end
    object edOnTime: TcxDBComboBox
      Left = 258
      Top = 50
      DataBinding.DataField = 'woapptontime'
      DataBinding.DataSource = dmWorkorder.dsScorecardForm
      Properties.Items.Strings = (
        'Yes'
        'No')
      Properties.OnCloseUp = edOnTimePropertiesCloseUp
      TabOrder = 13
      Width = 80
    end
    object cxLabel13: TcxLabel
      Left = 24
      Top = 78
      Caption = '# of Missing Items'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edMissingItems: TcxDBTextEdit
      Left = 122
      Top = 77
      DataBinding.DataField = 'woappt_missingitems'
      DataBinding.DataSource = dmWorkorder.dsScorecardForm
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      TabOrder = 15
      Width = 46
    end
    object lblMainDept: TcxLabel
      Left = 361
      Top = 24
      Caption = 'Main Department'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object lblSubDept: TcxLabel
      Left = 364
      Top = 51
      Caption = 'Sub-Department'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edMainDept: TcxDBComboBox
      Left = 453
      Top = 23
      DataBinding.DataField = 'Missing_MainDept'
      DataBinding.DataSource = dmWorkorder.dsScorecardForm
      Properties.OnEditValueChanged = edMainDeptPropertiesEditValueChanged
      TabOrder = 18
      OnEnter = edMainDeptEnter
      Width = 172
    end
    object edSubDept: TcxDBComboBox
      Left = 453
      Top = 50
      DataBinding.DataField = 'Missing_SubDept'
      DataBinding.DataSource = dmWorkorder.dsScorecardForm
      Properties.OnEditValueChanged = edMainDeptPropertiesEditValueChanged
      TabOrder = 19
      OnEnter = edSubDeptEnter
      Width = 172
    end
    object memRoot: TcxDBMemo
      Left = 453
      Top = 104
      DataBinding.DataField = 'Missing_RootCause'
      DataBinding.DataSource = dmWorkorder.dsScorecardForm
      Properties.OnEditValueChanged = edMainDeptPropertiesEditValueChanged
      TabOrder = 20
      Height = 65
      Width = 172
    end
    object cxLabel5: TcxLabel
      Left = 387
      Top = 105
      Caption = 'Root Cause'
      Style.TextColor = clDefault
      Transparent = True
    end
    object cxLabel6: TcxLabel
      Left = 363
      Top = 174
      Caption = 'Countermeasure'
      Style.TextColor = clDefault
      Transparent = True
    end
    object memCounter: TcxDBMemo
      Left = 453
      Top = 173
      DataBinding.DataField = 'Missing_Counter'
      DataBinding.DataSource = dmWorkorder.dsScorecardForm
      Properties.OnEditValueChanged = edMainDeptPropertiesEditValueChanged
      TabOrder = 23
      Height = 66
      Width = 172
    end
    object cxLabel7: TcxLabel
      Left = 398
      Top = 78
      Caption = 'Category'
      Style.TextColor = clDefault
      Transparent = True
    end
    object edCategory: TcxDBTextEdit
      Left = 453
      Top = 77
      DataBinding.DataField = 'Missing_Category'
      DataBinding.DataSource = dmWorkorder.dsScorecardForm
      Properties.OnEditValueChanged = edMainDeptPropertiesEditValueChanged
      TabOrder = 25
      Width = 172
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 244
    Top = 8
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 276
    Top = 8
  end
  inherited tmrCheckUpdate: TTimer
    Left = 212
    Top = 8
  end
end
