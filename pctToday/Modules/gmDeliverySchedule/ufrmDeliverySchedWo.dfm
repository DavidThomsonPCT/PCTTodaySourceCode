inherited frmDeliverySchedWo: TfrmDeliverySchedWo
  Left = 822
  Top = 82
  Caption = 'Workorder Data Entry'
  ClientHeight = 787
  ClientWidth = 918
  Color = clWindow
  Font.Name = 'Verdana'
  ExplicitWidth = 932
  ExplicitHeight = 827
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 768
    Width = 918
    Color = clSkyBlue
    ParentFont = True
    ExplicitTop = 767
    ExplicitWidth = 914
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 918
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 40
    Caption = 'ToolBar1'
    Color = clSkyBlue
    DrawingStyle = dsGradient
    Flat = False
    GradientEndColor = clWhite
    GradientStartColor = clSkyBlue
    Images = frmDeliverySchedule.Images
    ParentColor = False
    TabOrder = 1
    ExplicitWidth = 914
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
      ImageIndex = 13
      Style = tbsSeparator
    end
    object btnPost: TToolButton
      Left = 8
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
      OnClick = btnCancelClick
    end
    object ToolButton2: TToolButton
      Left = 88
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 13
      Style = tbsSeparator
    end
    object PCTPrint1: TPCTPrint
      Left = 96
      Top = 0
      Hint = 'Print'
      Caption = 'PCTPrint1'
      ImageIndex = 3
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPrintPreview1: TPCTPrintPreview
      Left = 136
      Top = 0
      Hint = 'Print Preview'
      Caption = 'PCTPrintPreview1'
      ImageIndex = 4
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPageSetup1: TPCTPageSetup
      Left = 176
      Top = 0
      Hint = 'Page Setup'
      Caption = 'PCTPageSetup1'
      ImageIndex = 5
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object ToolButton3: TToolButton
      Left = 216
      Top = 0
      Width = 11
      Caption = 'ToolButton3'
      ImageIndex = 6
      Style = tbsSeparator
    end
    object lblWoNum: TcxLabel
      Left = 227
      Top = 5
      Caption = 'WO #'
      ParentColor = False
      ParentFont = False
      Style.BorderStyle = ebs3D
      Style.Color = clSkyBlue
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -19
      Style.Font.Name = 'Verdana'
      Style.Font.Style = [fsBold]
      Style.TextStyle = [fsBold]
      Style.IsFontAssigned = True
    end
  end
  object pnlJobInfo: TJvCaptionPanel [2]
    Left = 0
    Top = 39
    Width = 918
    Height = 80
    Align = alTop
    Buttons = []
    Caption = 'Job Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Verdana'
    CaptionFont.Style = [fsBold]
    Color = clSkyBlue
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 914
    object lblJobnum: TcxLabel
      Left = 85
      Top = 23
      Caption = 'Job #'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      Transparent = True
    end
    object edJobnum: TcxDBTextEdit
      Left = 127
      Top = 22
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      Style.IsFontAssigned = True
      TabOrder = 0
      Width = 70
    end
    object lblPart: TcxLabel
      Left = 204
      Top = 23
      Caption = 'Part'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.TransparentBorder = True
      Style.IsFontAssigned = True
      Transparent = True
    end
    object lblSalesRep: TcxLabel
      Left = 276
      Top = 23
      Caption = 'Sales Rep'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      Transparent = True
    end
    object edSalesRep: TcxDBTextEdit
      Left = 340
      Top = 22
      TabStop = False
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      Style.IsFontAssigned = True
      TabOrder = 4
      Width = 37
    end
    object lblContractor: TcxLabel
      Left = 56
      Top = 45
      Caption = 'Contractor'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      Transparent = True
    end
    object edContractor: TcxDBTextEdit
      Left = 127
      Top = 44
      TabStop = False
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      Style.IsFontAssigned = True
      TabOrder = 6
      Width = 250
    end
    object lblJobName: TcxLabel
      Left = 540
      Top = 22
      Caption = 'Job Name'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      Transparent = True
    end
    object edJobName: TcxDBTextEdit
      Left = 606
      Top = 22
      TabStop = False
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      Style.IsFontAssigned = True
      TabOrder = 8
      Width = 210
    end
    object lblJobLocation: TcxLabel
      Left = 522
      Top = 45
      Caption = 'Job  Location'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      Transparent = True
    end
    object edJobLocation: TcxDBTextEdit
      Left = 606
      Top = 44
      TabStop = False
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      Style.IsFontAssigned = True
      TabOrder = 10
      Width = 210
    end
    object edPart: TcxDBTextEdit
      Left = 235
      Top = 22
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      Style.IsFontAssigned = True
      TabOrder = 11
      Width = 40
    end
  end
  object pnlWorkorderInfo: TJvCaptionPanel [3]
    Left = 0
    Top = 119
    Width = 918
    Height = 278
    Align = alTop
    Buttons = []
    Caption = 'Workorder Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Verdana'
    CaptionFont.Style = [fsBold]
    Color = clSkyBlue
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    ExplicitWidth = 914
    object lblLoggedInDate: TLabel
      Left = 512
      Top = 237
      Width = 88
      Height = 13
      Caption = 'Logged In Date'
    end
    object lblLoggedInBy: TLabel
      Left = 714
      Top = 237
      Width = 76
      Height = 13
      Caption = 'Logged In By'
    end
    object edCommittedDelivery: TcxDBDateEdit
      Left = 127
      Top = 24
      DataBinding.DataField = 'Committed_Delivery_Date'
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clBtnShadow
      TabOrder = 0
      Width = 89
    end
    object lblCDD: TcxLabel
      Left = 38
      Top = 20
      Caption = 'Committed Delivery Date'
      ParentColor = False
      Style.Color = clBtnFace
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      Transparent = True
      Width = 83
      AnchorX = 121
    end
    object edTargetShop: TcxDBDateEdit
      Left = 127
      Top = 78
      DataBinding.DataField = 'Target_Shop_Complete'
      DataBinding.DataSource = frmDeliverySchedule.dsWorkorders2
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      StyleDisabled.TextColor = clBtnShadow
      TabOrder = 2
      Width = 89
    end
    object lblCCD: TcxLabel
      Left = 47
      Top = 74
      Caption = 'Target Shop Complete'
      ParentColor = False
      Style.Color = clBtnFace
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      Transparent = True
      Width = 73
      AnchorX = 120
    end
    object edDelCommit: TcxDBDateEdit
      Left = 127
      Top = 105
      DataBinding.DataField = 'WO_Commit_Delivery'
      DataBinding.DataSource = frmDeliverySchedule.dsWorkorders2
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      StyleDisabled.TextColor = clBtnShadow
      TabOrder = 4
      Width = 89
    end
    object lblComDelivery: TcxLabel
      Left = 4
      Top = 106
      Caption = 'Target WO Delivery'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edInstCommit: TcxDBDateEdit
      Left = 127
      Top = 132
      DataBinding.DataField = 'WO_Commit_Install'
      DataBinding.DataSource = frmDeliverySchedule.dsWorkorders2
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      StyleDisabled.TextColor = clBtnShadow
      TabOrder = 6
      Width = 89
    end
    object lblComInstall: TcxLabel
      Left = 17
      Top = 133
      Caption = 'Target WO Install'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edDriver: TcxDBTextEdit
      Left = 127
      Top = 159
      DataBinding.DataField = 'Crew_Delivery'
      DataBinding.DataSource = frmDeliverySchedule.dsWorkorders2
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      TabOrder = 8
      Width = 89
    end
    object lblDelDriver: TcxLabel
      Left = 29
      Top = 160
      Caption = 'Delivery Driver'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object memComments: TcxDBMemo
      Left = 127
      Top = 186
      DataBinding.DataField = 'WO_Comments'
      DataBinding.DataSource = frmDeliverySchedule.dsWorkorders2
      Properties.ScrollBars = ssVertical
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      StyleDisabled.TextColor = clBtnText
      TabOrder = 10
      Height = 69
      Width = 302
    end
    object lblWoComments: TcxLabel
      Left = 52
      Top = 194
      Caption = 'Workorder Comments'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.Shadow = False
      Style.TransparentBorder = True
      Style.IsFontAssigned = True
      Properties.Alignment.Horz = taRightJustify
      Properties.Alignment.Vert = taVCenter
      Properties.WordWrap = True
      Transparent = True
      Width = 68
      AnchorX = 120
      AnchorY = 209
    end
    object edWoReceivedMFG: TcxDBDateEdit
      Left = 340
      Top = 24
      DataBinding.DataField = 'Received'
      DataBinding.DataSource = frmDeliverySchedule.dsWorkorders2
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      StyleDisabled.TextColor = clBtnText
      TabOrder = 12
      Width = 89
    end
    object lblReceived: TcxLabel
      Left = 278
      Top = 25
      Caption = 'Received'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edwoEngineered: TcxDBDateEdit
      Left = 340
      Top = 51
      DataBinding.DataField = 'Engineered'
      DataBinding.DataSource = frmDeliverySchedule.dsWorkorders2
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      StyleDisabled.TextColor = clBtnText
      TabOrder = 14
      Width = 89
    end
    object lblEngineered: TcxLabel
      Left = 266
      Top = 52
      Caption = 'Engineered'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edwoManufactured: TcxDBDateEdit
      Left = 340
      Top = 78
      DataBinding.DataField = 'Manufactured'
      DataBinding.DataSource = frmDeliverySchedule.dsWorkorders2
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      StyleDisabled.TextColor = clBtnText
      TabOrder = 16
      Width = 89
    end
    object lblManufactured: TcxLabel
      Left = 253
      Top = 79
      Caption = 'Manufactured'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edWOFinished: TcxDBDateEdit
      Left = 340
      Top = 105
      DataBinding.DataField = 'Finished'
      DataBinding.DataSource = frmDeliverySchedule.dsWorkorders2
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      StyleDisabled.TextColor = clBtnText
      TabOrder = 18
      Width = 89
    end
    object lblFinished: TcxLabel
      Left = 284
      Top = 106
      Caption = 'Finished'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edWoCompleted: TcxDBDateEdit
      Left = 340
      Top = 132
      DataBinding.DataField = 'Completed'
      DataBinding.DataSource = frmDeliverySchedule.dsWorkorders2
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      Properties.OnValidate = edWoCompletedPropertiesValidate
      StyleDisabled.TextColor = clBtnText
      TabOrder = 20
      Width = 89
    end
    object lblCompleted: TcxLabel
      Left = 268
      Top = 133
      Caption = 'Completed'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edWODelivered: TcxDBDateEdit
      Left = 340
      Top = 159
      DataBinding.DataField = 'WO_Delivery_Complete'
      DataBinding.DataSource = frmDeliverySchedule.dsWorkorders2
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      StyleDisabled.TextColor = clBtnText
      TabOrder = 22
      Width = 89
    end
    object lblDelivered: TcxLabel
      Left = 275
      Top = 160
      Caption = 'Delivered'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object cbType: TcxDBComboBox
      Left = 606
      Top = 24
      DataBinding.DataField = 'Type'
      DataBinding.DataSource = frmDeliverySchedule.dsWorkorders2
      Properties.Items.Strings = (
        'Shop'
        'Delivery'
        'Install'
        'Punchlist')
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      TabOrder = 24
      Width = 100
    end
    object lblWoType: TcxLabel
      Left = 503
      Top = 25
      Caption = 'Workorder Type'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edMfgMissingItems: TcxDBTextEdit
      Left = 606
      Top = 51
      DataBinding.DataField = 'Missing_Items'
      DataBinding.DataSource = frmDeliverySchedule.dsWorkorders2
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clBtnShadow
      TabOrder = 26
      Width = 46
    end
    object lblNumMissing: TcxLabel
      Left = 490
      Top = 52
      Caption = '# of Missing Items'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object lblMissingDescription: TcxLabel
      Left = 489
      Top = 78
      Caption = 'Missing Comments'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object memMfgMissingComments: TcxDBMemo
      Left = 606
      Top = 78
      DataBinding.DataField = 'Missing_Comments'
      DataBinding.DataSource = frmDeliverySchedule.dsWorkorders2
      Enabled = False
      Properties.ScrollBars = ssVertical
      Style.LookAndFeel.Kind = lfUltraFlat
      Style.LookAndFeel.NativeStyle = False
      Style.LookAndFeel.SkinName = ''
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.SkinName = ''
      StyleDisabled.TextColor = clBtnShadow
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleFocused.LookAndFeel.SkinName = ''
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.SkinName = ''
      TabOrder = 29
      Height = 81
      Width = 280
    end
    object lblReasonForMissing: TcxLabel
      Left = 504
      Top = 166
      Caption = 'Missing Reasons'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object memMfgMissingReasons: TcxDBMemo
      Left = 607
      Top = 165
      DataBinding.DataField = 'Missing_Reasons'
      DataBinding.DataSource = frmDeliverySchedule.dsWorkorders2
      Properties.ScrollBars = ssVertical
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      StyleDisabled.TextColor = clBtnShadow
      TabOrder = 31
      Height = 63
      Width = 279
    end
    object edLoggedInDateWO: TcxDBDateEdit
      Left = 606
      Top = 234
      TabStop = False
      DataBinding.DataField = 'WO_LoggedInDate'
      DataBinding.DataSource = frmDeliverySchedule.dsWorkorders2
      Enabled = False
      Properties.Alignment.Horz = taLeftJustify
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clBtnShadow
      TabOrder = 32
      Width = 100
    end
    object edLoggedInByWO: TcxDBTextEdit
      Left = 796
      Top = 234
      TabStop = False
      DataBinding.DataField = 'WO_LoggedInBy'
      DataBinding.DataSource = frmDeliverySchedule.dsWorkorders2
      Enabled = False
      Properties.Alignment.Horz = taLeftJustify
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clBtnShadow
      TabOrder = 33
      Width = 90
    end
  end
  object pnlPartsInfo: TJvCaptionPanel [4]
    Left = 0
    Top = 505
    Width = 918
    Height = 263
    Align = alClient
    Buttons = []
    Caption = 'Parts Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Verdana'
    CaptionFont.Style = [fsBold]
    Color = clSkyBlue
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Verdana'
    Font.Style = []
    OutlookLook = True
    ParentFont = False
    Resizable = False
    TabOrder = 4
    ExplicitWidth = 914
    ExplicitHeight = 262
    object cxGrid1: TcxGrid
      Left = 1
      Top = 24
      Width = 910
      Height = 232
      Align = alClient
      TabOrder = 0
      LookAndFeel.SkinName = 'Blue'
      ExplicitWidth = 906
      ExplicitHeight = 231
      object gvPartsInfo: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        Navigator.Buttons.First.Visible = True
        Navigator.Buttons.PriorPage.Visible = True
        Navigator.Buttons.Prior.Visible = True
        Navigator.Buttons.Next.Visible = True
        Navigator.Buttons.NextPage.Visible = True
        Navigator.Buttons.Last.Visible = True
        Navigator.Buttons.Insert.Visible = True
        Navigator.Buttons.Append.Visible = False
        Navigator.Buttons.Delete.Visible = True
        Navigator.Buttons.Edit.Visible = True
        Navigator.Buttons.Post.Visible = True
        Navigator.Buttons.Cancel.Visible = True
        Navigator.Buttons.Refresh.Visible = True
        Navigator.Buttons.SaveBookmark.Visible = True
        Navigator.Buttons.GotoBookmark.Visible = True
        Navigator.Buttons.Filter.Visible = True
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = frmDeliverySchedule.dsPartsList
        DataController.KeyFieldNames = 'ID'
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skSum
            Column = gvPartsInfoQuantity
          end
          item
            Format = ',0'
            Kind = skCount
            Column = gvPartsInfoParts
          end>
        DataController.Summary.SummaryGroups = <>
        Filtering.ColumnFilteredItemsList = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Editing = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        object gvPartsInfoID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 35
        end
        object gvPartsInfoJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvPartsInfoJobNum: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'JobNum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvPartsInfoPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 35
        end
        object gvPartsInfoQuantity: TcxGridDBColumn
          Caption = 'Qty'
          DataBinding.FieldName = 'Quantity'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 28
        end
        object gvPartsInfoCategory: TcxGridDBColumn
          DataBinding.FieldName = 'Category'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvPartsInfoParts: TcxGridDBColumn
          DataBinding.FieldName = 'Parts'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 194
        end
        object gvPartsInfoInstructions: TcxGridDBColumn
          DataBinding.FieldName = 'Instructions'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 500
        end
        object gvPartsInfoWood_Type: TcxGridDBColumn
          Caption = 'Wood Type'
          DataBinding.FieldName = 'Wood_Type'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object gvPartsInfoFinish_Type: TcxGridDBColumn
          Caption = 'Finish Type'
          DataBinding.FieldName = 'Finish_Type'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object gvPartsInfoFinish_Color: TcxGridDBColumn
          Caption = 'Finish Color'
          DataBinding.FieldName = 'Finish_Color'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvPartsInfoDeliveryCheck: TcxGridDBColumn
          Caption = 'Delivered'
          DataBinding.FieldName = 'DeliveryCheck'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.NullStyle = nssUnchecked
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object gvPartsInfoInstallCheck: TcxGridDBColumn
          Caption = 'Installed'
          DataBinding.FieldName = 'InstallCheck'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taCenter
          Properties.NullStyle = nssUnchecked
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object gvPartsInfoType: TcxGridDBColumn
          DataBinding.FieldName = 'Type'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 53
        end
        object gvPartsInfoMfgNotes: TcxGridDBColumn
          Caption = 'Mfg Notes'
          DataBinding.FieldName = 'MfgNotes'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvPartsInfoFinishNotes: TcxGridDBColumn
          Caption = 'Finish Notes'
          DataBinding.FieldName = 'FinishNotes'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object gvPartsInfoMfgDate: TcxGridDBColumn
          Caption = 'Mfg Complete'
          DataBinding.FieldName = 'MfgDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          OnGetDisplayText = gvPartsInfoMfgDateGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvPartsInfoFinishDate: TcxGridDBColumn
          Caption = 'Finish Complete'
          DataBinding.FieldName = 'FinishDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvPartsInfoMfgPLCom: TcxGridDBColumn
          Caption = 'Mfg PL Commit DT'
          DataBinding.FieldName = 'MfgPLCom'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvPartsInfoDelPLCom: TcxGridDBColumn
          Caption = 'Delivery PL Commit DT'
          DataBinding.FieldName = 'DelPLCom'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvPartsInfoInstallPLCom: TcxGridDBColumn
          Caption = 'Install PL Commit DT'
          DataBinding.FieldName = 'InstallPLCom'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvPartsInfoLoggedInBy: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object gvPartsInfoLoggedInDate: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'LoggedInDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = gvPartsInfo
      end
    end
  end
  object pnlTruckSched: TJvCaptionPanel [5]
    Left = 0
    Top = 397
    Width = 918
    Height = 108
    Align = alTop
    Buttons = []
    Caption = 'Truck Schedule'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Color = clSkyBlue
    OutlookLook = True
    Resizable = False
    TabOrder = 5
    ExplicitWidth = 914
    object Label5: TLabel
      Left = 40
      Top = 26
      Width = 26
      Height = 13
      Caption = 'Shift'
    end
    object lblRoute: TLabel
      Left = 33
      Top = 53
      Width = 33
      Height = 13
      Caption = 'Route'
    end
    object lblVehicle: TLabel
      Left = 564
      Top = 80
      Width = 40
      Height = 13
      Caption = 'Vehicle'
    end
    object lblDrivers: TLabel
      Left = 305
      Top = 26
      Width = 36
      Height = 13
      Caption = 'Driver'
    end
    object lblHelper1: TLabel
      Left = 294
      Top = 53
      Width = 48
      Height = 13
      Caption = 'Helper 1'
    end
    object lblHelper2: TLabel
      Left = 294
      Top = 80
      Width = 48
      Height = 13
      Caption = 'Helper 2'
    end
    object lblStop: TLabel
      Left = 40
      Top = 80
      Width = 26
      Height = 13
      Caption = 'Stop'
    end
    object lblDepartTime: TLabel
      Left = 529
      Top = 26
      Width = 71
      Height = 13
      Caption = 'Depart Time'
    end
    object lblOnsiteTime: TLabel
      Left = 531
      Top = 53
      Width = 68
      Height = 13
      Caption = 'Onsite Time'
    end
    object lblCOD: TLabel
      Left = 756
      Top = 81
      Width = 39
      Height = 13
      Caption = 'C.O.D.'
    end
    object edShift: TcxDBComboBox
      Left = 72
      Top = 23
      DataBinding.DataField = 'tr_Shift'
      DataBinding.DataSource = frmDeliverySchedule.dsWorkorders2
      Properties.Items.Strings = (
        'AM'
        'PM')
      TabOrder = 0
      Width = 100
    end
    object edRoute: TcxDBComboBox
      Left = 72
      Top = 50
      DataBinding.DataField = 'tr_Route'
      DataBinding.DataSource = frmDeliverySchedule.dsWorkorders2
      Properties.Items.Strings = (
        '1'
        '2'
        '3'
        '4'
        '5')
      TabOrder = 1
      Width = 100
    end
    object edVehicle: TcxDBComboBox
      Left = 607
      Top = 77
      DataBinding.DataField = 'tr_Truck'
      DataBinding.DataSource = frmDeliverySchedule.dsWorkorders2
      Properties.Items.Strings = (
        'Truck 1'
        'Truck 2'
        'Truck 3'
        'Truck 4'
        'Truck 5'
        'Truck 6'
        'Truck 7'
        'Van 1'
        'Van 2')
      TabOrder = 2
      Width = 100
    end
    object edDrivers: TcxDBComboBox
      Left = 347
      Top = 23
      DataBinding.DataField = 'tr_Driver'
      DataBinding.DataSource = frmDeliverySchedule.dsWorkorders2
      TabOrder = 3
      Width = 100
    end
    object edHelper1: TcxDBComboBox
      Left = 347
      Top = 50
      DataBinding.DataField = 'tr_Helper1'
      DataBinding.DataSource = frmDeliverySchedule.dsWorkorders2
      Properties.Items.Strings = (
        '')
      TabOrder = 4
      Width = 100
    end
    object edHelper2: TcxDBComboBox
      Left = 347
      Top = 77
      DataBinding.DataField = 'tr_Helper2'
      DataBinding.DataSource = frmDeliverySchedule.dsWorkorders2
      TabOrder = 5
      Width = 100
    end
    object edStop: TcxDBComboBox
      Left = 72
      Top = 77
      DataBinding.DataField = 'tr_Stop'
      DataBinding.DataSource = frmDeliverySchedule.dsWorkorders2
      Properties.Items.Strings = (
        '1'
        '2'
        '3'
        '4'
        '5'
        '')
      TabOrder = 6
      Width = 100
    end
    object edDepartTime: TcxDBTimeEdit
      Left = 606
      Top = 23
      DataBinding.DataField = 'tr_DepartureTime'
      DataBinding.DataSource = frmDeliverySchedule.dsWorkorders2
      Properties.Use24HourFormat = False
      TabOrder = 7
      Width = 100
    end
    object edOnsiteTime: TcxDBTimeEdit
      Left = 606
      Top = 50
      DataBinding.DataField = 'tr_OnsiteTime'
      DataBinding.DataSource = frmDeliverySchedule.dsWorkorders2
      Properties.Use24HourFormat = False
      TabOrder = 8
      Width = 100
    end
    object edCOD: TcxDBCurrencyEdit
      Left = 801
      Top = 77
      DataBinding.DataField = 'tr_CKatDel'
      DataBinding.DataSource = frmDeliverySchedule.dsWorkorders2
      TabOrder = 9
      Width = 100
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 498
    Top = 6
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 530
    Top = 6
  end
  inherited tmrCheckUpdate: TTimer
    Left = 466
    Top = 6
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    PreviewOptions.ThumbnailsOptions.Font.Charset = DEFAULT_CHARSET
    PreviewOptions.ThumbnailsOptions.Font.Color = clBlue
    PreviewOptions.ThumbnailsOptions.Font.Height = -64
    PreviewOptions.ThumbnailsOptions.Font.Name = 'Verdana'
    PreviewOptions.ThumbnailsOptions.Font.Style = []
    Version = 0
    Left = 600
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
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageFooter.Font.Charset = ANSI_CHARSET
      PrinterPage.PageFooter.Font.Color = clBlack
      PrinterPage.PageFooter.Font.Height = -11
      PrinterPage.PageFooter.Font.Name = 'Verdana'
      PrinterPage.PageFooter.Font.Style = []
      PrinterPage.PageHeader.Background.Brush.Color = clSkyBlue
      PrinterPage.PageHeader.Background.Mode = bmBrushBitmap
      PrinterPage.PageHeader.Background.Picture.Data = {
        36010000424D3601000000000000360000002800000008000000080000000100
        2000000000000001000000000000000000000000000000000000FFFFFF00FFFF
        FF00F0CAA600FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00F0CAA600F0CAA600FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F0CA
        A600FFFFFF00FFFFFF00F0CAA600FFFFFF00FFFFFF00FFFFFF00F0CAA600FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00F0CAA600FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F0CAA600F0CAA600FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F0CAA600F0CAA600FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F0CA
        A600FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Delivery Schedule Data Entry')
      PrinterPage.PageHeader.Font.Charset = ANSI_CHARSET
      PrinterPage.PageHeader.Font.Color = clBlack
      PrinterPage.PageHeader.Font.Height = -16
      PrinterPage.PageHeader.Font.Name = 'Verdana'
      PrinterPage.PageHeader.Font.Style = [fsBold]
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45022.542477280090000000
      ReportTitle.Font.Charset = DEFAULT_CHARSET
      ReportTitle.Font.Color = clBlack
      ReportTitle.Font.Height = -13
      ReportTitle.Font.Name = 'Verdana'
      ReportTitle.Font.Style = [fsBold]
      ShrinkToPageWidth = True
      OptionsPagination.ControlDetails = False
      OptionsPagination.Controls = False
      OptionsTransparent.Graphics = True
      OptionsTransparent.Root = False
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {
        546F6F6C426172310D0A546F6F6C427574746F6E310D0A62746E506F73740D0A
        62746E43616E63656C0D0A546F6F6C427574746F6E320D0A5043545072696E74
        310D0A5043545072696E7450726576696577310D0A5043545061676553657475
        70310D0A546F6F6C427574746F6E330D0A6C626C576F4E756D0D0A7063745365
        637572655374617475734261720D0A}
      AggregatedReportLinks = {}
    end
  end
end
