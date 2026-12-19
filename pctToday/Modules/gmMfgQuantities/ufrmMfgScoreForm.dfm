inherited frmMfgScoreForm: TfrmMfgScoreForm
  Left = 2097
  Top = 12
  Caption = 'Manufacturing Scorecard'
  ClientHeight = 812
  ClientWidth = 1049
  Color = clBtnFace
  ExplicitWidth = 1063
  ExplicitHeight = 852
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 793
    Width = 1049
    ExplicitTop = 792
    ExplicitWidth = 1045
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 1049
    Height = 47
    ButtonHeight = 40
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmMfgQuantities.imgList
    TabOrder = 1
    ExplicitWidth = 1045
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
    object btnGoldenKey: TToolButton
      Left = 95
      Top = 0
      Caption = 'btnGoldenKey'
      Enabled = False
      ImageIndex = 29
      OnClick = btnGoldenKeyClick
    end
    object ToolButton4: TToolButton
      Left = 134
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 14
      Style = tbsSeparator
    end
    object btnPrint: TToolButton
      Left = 142
      Top = 0
      Hint = 'Print'
      Caption = 'Print'
      ImageIndex = 3
      ParentShowHint = False
      ShowHint = True
      OnClick = btnPrintClick
    end
    object ToolButton3: TToolButton
      Left = 181
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
      ImageIndex = 0
      Style = tbsSeparator
    end
    object btnWoScore: TToolButton
      Left = 189
      Top = 0
      Caption = 'btnWoScore'
      ImageIndex = 0
    end
  end
  object pnlJobInfo: TJvCaptionPanel [2]
    Left = 0
    Top = 47
    Width = 1049
    Height = 108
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
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Verdana'
    Font.Style = []
    OutlookLook = True
    ParentFont = False
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 1045
    object Label5: TLabel
      Left = 405
      Top = 49
      Width = 102
      Height = 13
      Caption = 'Committed Install'
    end
    object Label6: TLabel
      Left = 403
      Top = 73
      Width = 103
      Height = 13
      Caption = 'Construction Type'
    end
    object Label7: TLabel
      Left = 805
      Top = 49
      Width = 132
      Height = 13
      Caption = 'Punchlist Del Complete'
    end
    object Label8: TLabel
      Left = 789
      Top = 73
      Width = 148
      Height = 13
      Caption = 'Punchlist Install Complete'
    end
    object stCommittedInstall: TStaticText
      Left = 514
      Top = 47
      Width = 79
      Height = 20
      Alignment = taCenter
      AutoSize = False
      BevelKind = bkTile
      Caption = 'stCommittedInstall'
      TabOrder = 19
    end
    object edCommittedInstall: TcxDBDateEdit
      Left = 513
      Top = 46
      DataBinding.DataField = 'Committed_CabInstall'
      DataBinding.DataSource = dmMfgQuantities.dsInstall
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clBtnText
      TabOrder = 8
      Width = 85
    end
    object edContractor: TcxDBTextEdit
      Left = 96
      Top = 46
      TabStop = False
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dmMfgQuantities.dsInstall
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clBtnText
      TabOrder = 0
      Width = 200
    end
    object lblJobnum: TcxLabel
      Left = 54
      Top = 23
      Caption = 'Job #'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edJobnum: TcxDBTextEdit
      Left = 96
      Top = 22
      TabStop = False
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dmMfgQuantities.dsInstall
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.BorderStyle = ebsSingle
      StyleDisabled.TextColor = clBtnText
      TabOrder = 1
      Width = 54
    end
    object lblPart: TcxLabel
      Left = 154
      Top = 23
      Caption = 'Part'
    end
    object edPart: TcxDBTextEdit
      Left = 185
      Top = 22
      TabStop = False
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dmMfgQuantities.dsInstall
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.BorderStyle = ebsSingle
      StyleDisabled.TextColor = clBtnText
      TabOrder = 2
      Width = 36
    end
    object lblSalesRep: TcxLabel
      Left = 227
      Top = 17
      Caption = 'Sales Rep'
      ParentColor = False
      Style.Color = clBtnFace
      Properties.Alignment.Horz = taCenter
      Properties.WordWrap = True
      Transparent = True
      Width = 35
      AnchorX = 245
    end
    object lblContractor: TcxLabel
      Left = 25
      Top = 47
      Caption = 'Contractor'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object lblJobName: TcxLabel
      Left = 30
      Top = 71
      Caption = 'Job Name'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edJobName: TcxDBTextEdit
      Left = 96
      Top = 70
      TabStop = False
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dmMfgQuantities.dsInstall
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clBtnText
      TabOrder = 3
      Width = 200
    end
    object lblJobLocation: TcxLabel
      Left = 429
      Top = 23
      Caption = 'Job  Location'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edJobLocation: TcxDBTextEdit
      Left = 513
      Top = 22
      TabStop = False
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dmMfgQuantities.dsInstall
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clBtnText
      TabOrder = 4
      Width = 239
    end
    object edSalesRep: TcxDBTextEdit
      Left = 266
      Top = 22
      TabStop = False
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dmMfgQuantities.dsInstall
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.BorderStyle = ebsSingle
      StyleDisabled.TextColor = clBtnText
      TabOrder = 5
      Width = 30
    end
    object lblLFSizeFinal: TcxLabel
      Left = 626
      Top = 47
      Caption = 'LF Size Final'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edLFSizeFinal: TcxDBTextEdit
      Left = 706
      Top = 46
      TabStop = False
      DataBinding.DataField = 'LF_Size_Final'
      DataBinding.DataSource = dmMfgQuantities.dsInstall
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clBtnText
      TabOrder = 6
      Width = 46
    end
    object cbHighlight: TcxDBCheckBox
      Left = 799
      Top = 22
      Caption = 'New Punchlist Check'
      DataBinding.DataField = 'Highlight_PL'
      DataBinding.DataSource = dmMfgQuantities.dsInstall
      ParentBackground = False
      ParentColor = False
      Properties.NullStyle = nssUnchecked
      Style.BorderStyle = ebsSingle
      Style.Color = clBtnFace
      StyleDisabled.Color = clCaptionText
      TabOrder = 9
    end
    object edConstructionType: TcxDBTextEdit
      Left = 513
      Top = 70
      DataBinding.DataField = 'Construction_Type'
      DataBinding.DataSource = dmMfgQuantities.dsInstall
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clBtnText
      TabOrder = 10
      Width = 239
    end
    object edPunchDelComp: TcxDBDateEdit
      Left = 943
      Top = 46
      DataBinding.DataField = 'Punch_Del_CompleteDate'
      DataBinding.DataSource = dmMfgQuantities.dsInstall
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clBtnText
      TabOrder = 11
      Width = 80
    end
    object edPunchInstComp: TcxDBDateEdit
      Left = 943
      Top = 70
      DataBinding.DataField = 'Punch_Inst_CompleteDate'
      DataBinding.DataSource = dmMfgQuantities.dsInstall
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clBtnText
      TabOrder = 12
      Width = 80
    end
  end
  object pnlCS: TJvCaptionPanel [3]
    Left = 0
    Top = 155
    Width = 1049
    Height = 277
    Align = alCustom
    Buttons = []
    Caption = 'Customer Service'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Verdana'
    Font.Style = []
    OutlookLook = True
    ParentFont = False
    Resizable = False
    TabOrder = 3
    object Label1: TLabel
      Left = 800
      Top = 222
      Width = 76
      Height = 13
      Caption = 'Logged In By'
    end
    object Label2: TLabel
      Left = 788
      Top = 192
      Width = 88
      Height = 13
      Caption = 'Logged In Date'
    end
    object edClosedByCS: TcxDBDateEdit
      Left = 183
      Top = 185
      DataBinding.DataField = 'mfg_completedate'
      DataBinding.DataSource = dmMfgQuantities.dsDP
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edClosedByCSPropertiesEditValueChanged
      StyleDisabled.TextColor = clBtnText
      TabOrder = 0
      Width = 85
    end
    object cxLabel1: TcxLabel
      Left = 48
      Top = 186
      Caption = 'Actual Complete Date'
      ParentColor = False
      Style.Color = clBtnFace
      Style.Shadow = False
      Style.TransparentBorder = True
      Properties.Alignment.Horz = taRightJustify
      Properties.Alignment.Vert = taVCenter
      Transparent = True
      AnchorX = 177
      AnchorY = 195
    end
    object cxLabel2: TcxLabel
      Left = 81
      Top = 157
      Caption = '100% Complete'
      ParentColor = False
      Style.Color = clBtnFace
      Style.Shadow = False
      Style.TransparentBorder = True
      Properties.Alignment.Horz = taRightJustify
      Properties.Alignment.Vert = taVCenter
      Transparent = True
      AnchorX = 177
      AnchorY = 166
    end
    object edCSComplete: TcxDBComboBox
      Left = 183
      Top = 156
      DataBinding.DataField = 'mfg_complete'
      DataBinding.DataSource = dmMfgQuantities.dsDP
      Properties.Items.Strings = (
        'Yes'
        'No')
      Properties.OnCloseUp = edCSCompletePropertiesCloseUp
      StyleDisabled.TextColor = clBtnText
      TabOrder = 3
      Width = 85
    end
    object cxLabel7: TcxLabel
      Left = 513
      Top = 23
      Caption = '# of Missing Items'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edCSMissingItems: TcxDBTextEdit
      Left = 629
      Top = 22
      DataBinding.DataField = 'mfg_items'
      DataBinding.DataSource = dmMfgQuantities.dsDP
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clBtnText
      TabOrder = 5
      Width = 46
    end
    object memCSMissingComments: TcxDBMemo
      Left = 629
      Top = 48
      DataBinding.DataField = 'mfg_missing'
      DataBinding.DataSource = dmMfgQuantities.dsDP
      Enabled = False
      StyleDisabled.TextColor = clBtnText
      TabOrder = 6
      Height = 53
      Width = 343
    end
    object edLoggedInByCS: TcxDBTextEdit
      Left = 882
      Top = 219
      TabStop = False
      DataBinding.DataField = 'mfg_loggedinby'
      DataBinding.DataSource = dmMfgQuantities.dsDP
      Enabled = False
      Properties.Alignment.Horz = taLeftJustify
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clBtnText
      TabOrder = 7
      Width = 90
    end
    object edLoggedInDateCS: TcxDBDateEdit
      Left = 882
      Top = 192
      TabStop = False
      DataBinding.DataField = 'mfg_loggedindate'
      DataBinding.DataSource = dmMfgQuantities.dsDP
      Enabled = False
      Properties.Alignment.Horz = taLeftJustify
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clBtnText
      TabOrder = 8
      Width = 90
    end
    object cxLabel9: TcxLabel
      Left = 79
      Top = 130
      Caption = 'Committed Date'
      ParentColor = False
      Style.Color = clBtnFace
      Style.Shadow = False
      Style.TransparentBorder = True
      Properties.Alignment.Horz = taRightJustify
      Properties.Alignment.Vert = taVCenter
      Transparent = True
      AnchorX = 177
      AnchorY = 139
    end
    object edCScommit: TcxDBDateEdit
      Left = 183
      Top = 129
      DataBinding.DataField = 'woTargetedShopComplete'
      DataBinding.DataSource = dmMfgQuantities.dsDP
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clBtnText
      TabOrder = 10
      Width = 85
    end
    object cxLabel11: TcxLabel
      Left = 121
      Top = 23
      Caption = 'Received'
      ParentColor = False
      Style.Color = clBtnFace
      Style.Shadow = False
      Style.TransparentBorder = True
      Properties.Alignment.Horz = taRightJustify
      Properties.Alignment.Vert = taVCenter
      Transparent = True
      AnchorX = 177
      AnchorY = 32
    end
    object cxLabel8: TcxLabel
      Left = 479
      Top = 47
      Caption = 'Missing Item Description'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object cxLabel21: TcxLabel
      Left = 475
      Top = 114
      Caption = 'Reason for Missing Items'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object memCSMissingReasons: TcxDBMemo
      Left = 630
      Top = 108
      DataBinding.DataField = 'mfg_reason'
      DataBinding.DataSource = dmMfgQuantities.dsDP
      Enabled = False
      StyleDisabled.TextColor = clBtnText
      TabOrder = 14
      Height = 52
      Width = 342
    end
    object cxLabel22: TcxLabel
      Left = 864
      Top = 24
      Caption = 'Bin #'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edCSBin: TcxDBTextEdit
      Left = 905
      Top = 22
      DataBinding.DataField = 'wobinnum'
      DataBinding.DataSource = dmMfgQuantities.dsDP
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clBtnText
      TabOrder = 16
      Width = 47
    end
    object cxLabel29: TcxLabel
      Left = 109
      Top = 50
      Caption = 'Engineered'
      ParentColor = False
      Style.Color = clBtnFace
      Style.Shadow = False
      Style.TransparentBorder = True
      Properties.Alignment.Horz = taRightJustify
      Properties.Alignment.Vert = taVCenter
      Transparent = True
      AnchorX = 177
      AnchorY = 59
    end
    object edEngineered: TcxDBDateEdit
      Left = 183
      Top = 49
      DataBinding.DataField = 'woEngineered'
      DataBinding.DataSource = dmMfgQuantities.dsDP
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edClosedByCSPropertiesEditValueChanged
      StyleDisabled.TextColor = clBtnText
      TabOrder = 18
      Width = 85
    end
    object cxLabel30: TcxLabel
      Left = 96
      Top = 77
      Caption = 'Manufactured'
      ParentColor = False
      Style.Color = clBtnFace
      Style.Shadow = False
      Style.TransparentBorder = True
      Properties.Alignment.Horz = taRightJustify
      Properties.Alignment.Vert = taVCenter
      Transparent = True
      AnchorX = 177
      AnchorY = 86
    end
    object edManufactured: TcxDBDateEdit
      Left = 183
      Top = 76
      DataBinding.DataField = 'woManufactured'
      DataBinding.DataSource = dmMfgQuantities.dsDP
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edClosedByCSPropertiesEditValueChanged
      Properties.OnValidate = edManufacturedPropertiesValidate
      StyleDisabled.TextColor = clBtnText
      TabOrder = 20
      Width = 85
    end
    object cxLabel31: TcxLabel
      Left = 127
      Top = 104
      Caption = 'Finished'
      ParentColor = False
      Style.Color = clBtnFace
      Style.Shadow = False
      Style.TransparentBorder = True
      Properties.Alignment.Horz = taRightJustify
      Properties.Alignment.Vert = taVCenter
      Transparent = True
      AnchorX = 177
      AnchorY = 113
    end
    object edFinished: TcxDBDateEdit
      Left = 183
      Top = 103
      DataBinding.DataField = 'woFinished'
      DataBinding.DataSource = dmMfgQuantities.dsDP
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edClosedByCSPropertiesEditValueChanged
      Properties.OnValidate = edFinishedPropertiesValidate
      StyleDisabled.TextColor = clBtnText
      TabOrder = 22
      Width = 85
    end
    object memPartsComment: TcxDBMemo
      Left = 183
      Top = 212
      DataBinding.DataField = 'woPartsComment'
      DataBinding.DataSource = dmMfgQuantities.dsDP
      Properties.OnEditValueChanged = edClosedByMfg1PropertiesEditValueChanged
      StyleDisabled.TextColor = clBtnText
      TabOrder = 23
      Height = 53
      Width = 500
    end
    object cxLabel38: TcxLabel
      Left = 111
      Top = 210
      Caption = 'Comments'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object cxLabel34: TcxLabel
      Left = 552
      Top = 165
      Caption = 'Department'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object cbDepartment: TcxDBComboBox
      Left = 630
      Top = 165
      DataBinding.DataField = 'Missing_Dept'
      DataBinding.DataSource = dmMfgQuantities.dsDP
      Enabled = False
      Properties.Items.Strings = (
        'Engineering'
        'Doors'
        'Milling'
        'Face Frame'
        'Line Sanding'
        'Nailing'
        'Custom'
        'Finishing'
        'Molding'
        'Final Assembly')
      StyleDisabled.TextColor = clBtnText
      TabOrder = 26
      Width = 105
    end
    object cxLabel35: TcxLabel
      Left = 758
      Top = 165
      Caption = 'Process'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object cbProcess: TcxDBComboBox
      Left = 812
      Top = 165
      DataBinding.DataField = 'Missing_Process'
      DataBinding.DataSource = dmMfgQuantities.dsDP
      Enabled = False
      Properties.Items.Strings = (
        'Vendor'
        'Produce Order'
        'Send Order'
        'Confirm Order'
        'Door Receiving'
        'Door Boring'
        'Custom Modification'
        'Sanding'
        'Towline'
        'Door Glazing'
        'Finish QA'
        'Install Doors'
        'Drill Knobs'
        'Final Inspection')
      StyleDisabled.TextColor = clBtnText
      TabOrder = 28
      Width = 160
    end
    object edWOReceived: TcxDBDateEdit
      Left = 183
      Top = 22
      DataBinding.DataField = 'woReceived'
      DataBinding.DataSource = dmMfgQuantities.dsDP
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edWOReceivedPropertiesEditValueChanged
      StyleDisabled.TextColor = clBtnText
      TabOrder = 29
      Width = 85
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel [4]
    Left = 0
    Top = 432
    Width = 1049
    Height = 361
    Align = alBottom
    Buttons = []
    Caption = 'Parts Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = True
    Resizable = False
    TabOrder = 4
    ExplicitTop = 431
    ExplicitWidth = 1045
    object grdParts: TcxGrid
      Left = 1
      Top = 24
      Width = 1041
      Height = 330
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Verdana'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      ExplicitWidth = 1037
      object gvParts: TcxGridDBTableView
        OnKeyDown = gvPartsKeyDown
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnCanFocusRecord = gvPartsCanFocusRecord
        OnEditing = gvPartsEditing
        OnEditKeyDown = gvPartsEditKeyDown
        DataController.DataSource = dmMfgQuantities.dsPartsEdit
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = gvPartsParts
          end>
        DataController.Summary.SummaryGroups = <>
        NewItemRow.InfoText = 'Click here to add new Parts or Instructions'
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Appending = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OnColumnHeaderClick = gvPartsColumnHeaderClick
        object gvPartsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvPartsglKeyField: TcxGridDBColumn
          Caption = 'Key Field'
          DataBinding.FieldName = 'glKeyField'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvPartsJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 35
        end
        object gvPartsjobnum: TcxGridDBColumn
          Caption = 'Job Num'
          DataBinding.FieldName = 'jobnum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 35
        end
        object gvPartspart: TcxGridDBColumn
          Caption = 'Part'
          DataBinding.FieldName = 'part'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 35
        end
        object gvPartswonum: TcxGridDBColumn
          DataBinding.FieldName = 'wonum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvPartsQuantity: TcxGridDBColumn
          Caption = 'Qty'
          DataBinding.FieldName = 'Quantity'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 35
        end
        object gvPartsCategory: TcxGridDBColumn
          DataBinding.FieldName = 'Category'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsEditList
          Properties.KeyFieldNames = 'Part'
          Properties.ListColumns = <
            item
              FieldName = 'Part'
            end>
          Properties.ListSource = dmMfgQuantities.dsCategory
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object gvPartsParts: TcxGridDBColumn
          DataBinding.FieldName = 'Parts'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          HeaderAlignmentHorz = taCenter
          Width = 230
        end
        object gvPartsInstructions: TcxGridDBColumn
          DataBinding.FieldName = 'Instructions'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 300
        end
        object gvPartsWood_Type: TcxGridDBColumn
          Caption = 'Wood Type'
          DataBinding.FieldName = 'Wood_Type'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownAutoSize = True
          Properties.DropDownListStyle = lsEditList
          Properties.KeyFieldNames = 'Wood'
          Properties.ListColumns = <
            item
              FieldName = 'Wood'
            end>
          Properties.ListSource = dmMfgQuantities.dsWoodSearch
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object gvPartsFinish_Type: TcxGridDBColumn
          Caption = 'Finish Type'
          DataBinding.FieldName = 'Finish_Type'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownAutoSize = True
          Properties.DropDownListStyle = lsEditList
          Properties.KeyFieldNames = 'FinishType'
          Properties.ListColumns = <
            item
              FieldName = 'FinishType'
            end>
          Properties.ListSource = dmMfgQuantities.dsFinishTypeSearch
          HeaderAlignmentHorz = taCenter
          Width = 80
        end
        object gvPartsFinish_Color: TcxGridDBColumn
          Caption = 'Finish Color'
          DataBinding.FieldName = 'Finish_Color'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownAutoSize = True
          Properties.DropDownListStyle = lsEditList
          Properties.KeyFieldNames = 'Finish_Color'
          Properties.ListColumns = <
            item
              FieldName = 'Finish_Color'
            end>
          Properties.ListSource = dmMfgQuantities.dsFinishColorSearch
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvPartsType: TcxGridDBColumn
          DataBinding.FieldName = 'Type'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items.Strings = (
            'Customer Service'
            'Delivery Punch List'
            'Install Punch List')
          HeaderAlignmentHorz = taCenter
          MinWidth = 105
          Options.HorzSizing = False
          Width = 105
        end
        object gvPartsCommitDate: TcxGridDBColumn
          Caption = 'Mfg Committed Date'
          DataBinding.FieldName = 'mfg_commitdate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvPartsMfgNotes: TcxGridDBColumn
          Caption = 'Mfg Notes'
          DataBinding.FieldName = 'MfgNotes'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvPartsFinishNotes: TcxGridDBColumn
          Caption = 'Finish Notes'
          DataBinding.FieldName = 'FinishNotes'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxMemoProperties'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvPartsLoggedInBy: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object gvPartsLoggedInDate: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'LoggedInDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object gvPartsMfgDate: TcxGridDBColumn
          Caption = 'Mfg Complete'
          DataBinding.FieldName = 'MfgDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvPartsFinishDate: TcxGridDBColumn
          Caption = 'Finish Complete'
          DataBinding.FieldName = 'FinishDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvPartsQADate: TcxGridDBColumn
          Caption = 'QA Complete'
          DataBinding.FieldName = 'QADate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
      end
      object Level1: TcxGridLevel
        GridView = gvParts
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 748
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 780
  end
  inherited tmrCheckUpdate: TTimer
    Left = 716
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 812
    Top = 2
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxCustomContainerReportLink
      Active = True
      Component = Owner
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45352.309334456020000000
      ShrinkToPageWidth = True
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {
        546F6F6C426172310D0A546F6F6C427574746F6E320D0A62746E506F73740D0A
        62746E43616E63656C0D0A546F6F6C427574746F6E310D0A62746E476F6C6465
        6E4B65790D0A546F6F6C427574746F6E340D0A546F6F6C427574746F6E330D0A}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
  end
end
