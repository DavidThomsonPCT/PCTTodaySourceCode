inherited frmInstallSchedWo: TfrmInstallSchedWo
  Left = 877
  Top = 41
  Caption = 'Workorder Data Entry Form'
  ClientHeight = 829
  ClientWidth = 947
  Color = clSkyBlue
  ExplicitWidth = 965
  ExplicitHeight = 870
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 810
    Width = 947
    Color = clSkyBlue
    Font.Name = 'Verdana'
    ExplicitTop = 810
    ExplicitWidth = 947
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 947
    Height = 41
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Color = clSkyBlue
    GradientEndColor = clSkyBlue
    GradientStartColor = clWhite
    Images = dmInstallSchedule.Images
    ParentColor = False
    TabOrder = 1
    Transparent = True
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
      ParentShowHint = False
      ShowHint = True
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
    object PCTPrint1: TPCTPrint
      Left = 95
      Top = 0
      Hint = 'Print'
      Caption = 'PCTPrint1'
      ImageIndex = 3
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPrintPreview1: TPCTPrintPreview
      Left = 134
      Top = 0
      Hint = 'Print Preview'
      Caption = 'PCTPrintPreview1'
      ImageIndex = 4
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPageSetup1: TPCTPageSetup
      Left = 173
      Top = 0
      Hint = 'Page Setup'
      Caption = 'PCTPageSetup1'
      ImageIndex = 5
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object ToolButton5: TToolButton
      Left = 212
      Top = 0
      Width = 11
      Caption = 'ToolButton5'
      ImageIndex = 6
      Style = tbsSeparator
    end
    object lblWoNum: TcxLabel
      Left = 223
      Top = 5
      Caption = 'WO #'
      ParentFont = False
      Style.BorderColor = clBlack
      Style.BorderStyle = ebsSingle
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -19
      Style.Font.Name = 'Verdana'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
    end
  end
  object pnlInstall: TJvCaptionPanel [2]
    Left = 0
    Top = 135
    Width = 947
    Height = 268
    Align = alTop
    Buttons = []
    Caption = 'Workorder'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Verdana'
    CaptionFont.Style = [fsBold]
    Color = clSkyBlue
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
    object lblLoggedInBy: TLabel
      Left = 731
      Top = 226
      Width = 76
      Height = 13
      Caption = 'Logged In By'
    end
    object lblLoggedInDate: TLabel
      Left = 513
      Top = 226
      Width = 88
      Height = 13
      Caption = 'Logged In Date'
    end
    object lblNumMissing: TcxLabel
      Left = 490
      Top = 52
      Caption = '# of Missing Items'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edMfgMissingItems: TcxDBTextEdit
      Left = 606
      Top = 51
      DataBinding.DataField = 'Missing_Items'
      DataBinding.DataSource = frmInstallSchedule.dsWorkorders1
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clBtnShadow
      TabOrder = 1
      Width = 46
    end
    object lblMissingDescription: TcxLabel
      Left = 489
      Top = 79
      Caption = 'Missing Comments'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object memMfgMissingComments: TcxDBMemo
      Left = 606
      Top = 78
      DataBinding.DataField = 'Missing_Comments'
      DataBinding.DataSource = frmInstallSchedule.dsWorkorders1
      Enabled = False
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
      TabOrder = 3
      Height = 77
      Width = 287
    end
    object edLoggedInByWO: TcxDBTextEdit
      Left = 813
      Top = 223
      TabStop = False
      DataBinding.DataField = 'WO_LoggedInBy'
      DataBinding.DataSource = frmInstallSchedule.dsWorkorders1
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
      TabOrder = 4
      Width = 90
    end
    object edLoggedInDateWO: TcxDBDateEdit
      Left = 607
      Top = 223
      TabStop = False
      DataBinding.DataField = 'WO_LoggedInDate'
      DataBinding.DataSource = frmInstallSchedule.dsWorkorders1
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
      TabOrder = 5
      Width = 100
    end
    object edDelCommit: TcxDBDateEdit
      Left = 150
      Top = 105
      DataBinding.DataField = 'WO_Commit_Delivery'
      DataBinding.DataSource = frmInstallSchedule.dsWorkorders1
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      StyleDisabled.TextColor = clBtnShadow
      TabOrder = 6
      Width = 89
    end
    object lblReasonForMissing: TcxLabel
      Left = 504
      Top = 162
      Caption = 'Missing Reasons'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object memMfgMissingReasons: TcxDBMemo
      Left = 606
      Top = 161
      DataBinding.DataField = 'Missing_Reasons'
      DataBinding.DataSource = frmInstallSchedule.dsWorkorders1
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      StyleDisabled.TextColor = clBtnShadow
      TabOrder = 8
      Height = 56
      Width = 287
    end
    object lblComDelivery: TcxLabel
      Left = 27
      Top = 106
      Caption = 'Target WO Delivery'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object lblComInstall: TcxLabel
      Left = 40
      Top = 133
      Caption = 'Target WO Install'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edInstCommit: TcxDBDateEdit
      Left = 150
      Top = 132
      DataBinding.DataField = 'WO_Commit_Install'
      DataBinding.DataSource = frmInstallSchedule.dsWorkorders1
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      StyleDisabled.TextColor = clBtnShadow
      TabOrder = 11
      Width = 89
    end
    object lblDelDriver: TcxLabel
      Left = 52
      Top = 160
      Caption = 'Delivery Driver'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edDriver: TcxDBTextEdit
      Left = 150
      Top = 159
      DataBinding.DataField = 'Crew_Delivery'
      DataBinding.DataSource = frmInstallSchedule.dsWorkorders1
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      TabOrder = 13
      Width = 89
    end
    object lblInstallCrew: TcxLabel
      Left = 71
      Top = 187
      Caption = 'Install Crew'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edInstallCrew: TcxDBTextEdit
      Left = 150
      Top = 186
      DataBinding.DataField = 'Crew_Install'
      DataBinding.DataSource = frmInstallSchedule.dsWorkorders1
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      TabOrder = 15
      Width = 89
    end
    object edTargetShop: TcxDBDateEdit
      Left = 150
      Top = 78
      DataBinding.DataField = 'Target_Shop_Complete'
      DataBinding.DataSource = frmInstallSchedule.dsWorkorders1
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      StyleDisabled.TextColor = clBtnShadow
      TabOrder = 16
      Width = 89
    end
    object lblCCD: TcxLabel
      Left = 11
      Top = 79
      Caption = 'Target Shop Complete'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object lblCDD: TcxLabel
      Left = 61
      Top = 20
      Caption = 'Committed Delivery Date'
      ParentColor = False
      Style.Color = clBtnFace
      Properties.Alignment.Horz = taCenter
      Properties.WordWrap = True
      Transparent = True
      Width = 83
      AnchorX = 103
    end
    object edCommittedDelivery: TcxDBDateEdit
      Left = 150
      Top = 24
      DataBinding.DataField = 'Committed_Delivery_Date'
      DataBinding.DataSource = frmInstallSchedule.dsInstall
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clBtnShadow
      TabOrder = 19
      Width = 89
    end
    object lblWoComments: TcxLabel
      Left = 13
      Top = 210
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
      AnchorX = 81
      AnchorY = 225
    end
    object memComments: TcxDBMemo
      Left = 150
      Top = 213
      DataBinding.DataField = 'WO_Comments'
      DataBinding.DataSource = frmInstallSchedule.dsWorkorders1
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      StyleDisabled.TextColor = clBtnText
      TabOrder = 21
      Height = 40
      Width = 303
    end
    object lblWoType: TcxLabel
      Left = 503
      Top = 25
      Caption = 'Workorder Type'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object cbType: TcxDBComboBox
      Left = 606
      Top = 24
      DataBinding.DataField = 'Type'
      DataBinding.DataSource = frmInstallSchedule.dsWorkorders1
      Enabled = False
      Properties.Items.Strings = (
        'Shop'
        'Delivery'
        'Install'
        'Punchlist')
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      TabOrder = 23
      Width = 100
    end
    object edWoReceivedMFG: TcxDBDateEdit
      Left = 364
      Top = 24
      DataBinding.DataField = 'Received'
      DataBinding.DataSource = frmInstallSchedule.dsWorkorders1
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      StyleDisabled.TextColor = clBtnText
      TabOrder = 24
      Width = 89
    end
    object lblReceived: TcxLabel
      Left = 302
      Top = 25
      Caption = 'Received'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edwoEngineered: TcxDBDateEdit
      Left = 364
      Top = 51
      DataBinding.DataField = 'Engineered'
      DataBinding.DataSource = frmInstallSchedule.dsWorkorders1
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      StyleDisabled.TextColor = clBtnText
      TabOrder = 26
      Width = 89
    end
    object lblEngineered: TcxLabel
      Left = 290
      Top = 52
      Caption = 'Engineered'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edwoManufactured: TcxDBDateEdit
      Left = 364
      Top = 78
      DataBinding.DataField = 'Manufactured'
      DataBinding.DataSource = frmInstallSchedule.dsWorkorders1
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      StyleDisabled.TextColor = clBtnText
      TabOrder = 28
      Width = 89
    end
    object lblManufactured: TcxLabel
      Left = 277
      Top = 79
      Caption = 'Manufactured'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edWOFinished: TcxDBDateEdit
      Left = 364
      Top = 105
      DataBinding.DataField = 'Finished'
      DataBinding.DataSource = frmInstallSchedule.dsWorkorders1
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      StyleDisabled.TextColor = clBtnText
      TabOrder = 30
      Width = 89
    end
    object lblFinished: TcxLabel
      Left = 308
      Top = 106
      Caption = 'Finished'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edWoCompleted: TcxDBDateEdit
      Left = 364
      Top = 132
      DataBinding.DataField = 'Completed'
      DataBinding.DataSource = frmInstallSchedule.dsWorkorders1
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      Properties.OnValidate = edWoCompletedPropertiesValidate
      StyleDisabled.TextColor = clBtnText
      TabOrder = 32
      Width = 89
    end
    object lblCompleted: TcxLabel
      Left = 292
      Top = 133
      Caption = 'Completed'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edWODelivered: TcxDBDateEdit
      Left = 364
      Top = 159
      DataBinding.DataField = 'WO_Delivery_Complete'
      DataBinding.DataSource = frmInstallSchedule.dsWorkorders1
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      StyleDisabled.TextColor = clBtnText
      TabOrder = 34
      Width = 89
    end
    object lblDelivered: TcxLabel
      Left = 299
      Top = 160
      Caption = 'Delivered'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edWoInstalled: TcxDBDateEdit
      Left = 364
      Top = 186
      DataBinding.DataField = 'WO_Install_Complete'
      DataBinding.DataSource = frmInstallSchedule.dsWorkorders1
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edWoReceivedMFGPropertiesEditValueChanged
      StyleDisabled.TextColor = clBtnText
      TabOrder = 36
      Width = 89
    end
    object lblInstalled: TcxLabel
      Left = 305
      Top = 187
      Caption = 'Installed'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel [3]
    Left = 0
    Top = 41
    Width = 947
    Height = 94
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
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Verdana'
    Font.Style = []
    OutlookLook = True
    ParentFont = False
    TabOrder = 3
    object lblJobName: TLabel
      Left = 545
      Top = 32
      Width = 56
      Height = 13
      Caption = 'Job Name'
      Transparent = True
    end
    object lblJobLocation: TLabel
      Left = 532
      Top = 59
      Width = 70
      Height = 13
      Caption = 'Job Location'
      Transparent = True
    end
    object edJobName: TcxDBTextEdit
      Left = 607
      Top = 29
      TabStop = False
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = frmInstallSchedule.dsInstall
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnText
      Style.BorderStyle = ebsSingle
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.BorderStyle = ebsUltraFlat
      StyleDisabled.TextColor = clBtnShadow
      TabOrder = 0
      Width = 250
    end
    object edJobLocation: TcxDBTextEdit
      Left = 607
      Top = 56
      TabStop = False
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = frmInstallSchedule.dsInstall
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
      StyleDisabled.BorderStyle = ebsUltraFlat
      StyleDisabled.TextColor = clBtnShadow
      TabOrder = 1
      Width = 250
    end
    object edJobnum: TcxDBTextEdit
      Left = 150
      Top = 29
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = frmInstallSchedule.dsInstall
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      TabOrder = 2
      Width = 70
    end
    object lblJobnum: TcxLabel
      Left = 108
      Top = 30
      Caption = 'Job #'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edContractor: TcxDBTextEdit
      Left = 150
      Top = 56
      TabStop = False
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = frmInstallSchedule.dsInstall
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
      Width = 255
    end
    object lblContractor: TcxLabel
      Left = 79
      Top = 57
      Caption = 'Contractor'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object lblPart: TcxLabel
      Left = 225
      Top = 30
      Caption = 'Part'
      ParentColor = False
      Transparent = True
    end
    object edPart: TcxDBTextEdit
      Left = 258
      Top = 29
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = frmInstallSchedule.dsInstall
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      TabOrder = 7
      Width = 42
    end
    object lblSalesRep: TcxLabel
      Left = 300
      Top = 30
      Caption = 'Sales Rep'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edSalesRep: TcxDBTextEdit
      Left = 367
      Top = 29
      TabStop = False
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = frmInstallSchedule.dsInstall
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 9
      Width = 38
    end
  end
  object pnlPartsInfo: TJvCaptionPanel [4]
    Left = 0
    Top = 403
    Width = 947
    Height = 407
    Align = alBottom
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
    TabOrder = 4
    object cxGrid1: TcxGrid
      Left = 1
      Top = 24
      Width = 931
      Height = 368
      Align = alClient
      TabOrder = 0
      LookAndFeel.SkinName = 'Blue'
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
        DataController.DataSource = frmInstallSchedule.dsPartsList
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
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 35
        end
        object gvPartsInfoJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvPartsInfoJobNum: TcxGridDBColumn
          Caption = 'Job #'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvPartsInfoPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 35
        end
        object gvPartsInfoQuantity: TcxGridDBColumn
          Caption = 'Qty'
          DataBinding.FieldName = 'Quantity'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 28
        end
        object gvPartsInfoCategory: TcxGridDBColumn
          DataBinding.FieldName = 'Category'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvPartsInfoParts: TcxGridDBColumn
          DataBinding.FieldName = 'Parts'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 194
        end
        object gvPartsInfoInstructions: TcxGridDBColumn
          DataBinding.FieldName = 'Instructions'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 500
        end
        object gvPartsInfoWood_Type: TcxGridDBColumn
          Caption = 'Wood Type'
          DataBinding.FieldName = 'Wood_Type'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvPartsInfoFinish_Type: TcxGridDBColumn
          Caption = 'Finish Type'
          DataBinding.FieldName = 'Finish_Type'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvPartsInfoFinish_Color: TcxGridDBColumn
          Caption = 'Finish Color'
          DataBinding.FieldName = 'Finish_Color'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvPartsInfoType: TcxGridDBColumn
          DataBinding.FieldName = 'Type'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 53
        end
        object gvPartsInfoMfgNotes: TcxGridDBColumn
          Caption = 'Mfg Notes'
          DataBinding.FieldName = 'MfgNotes'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object gvPartsInfoFinishNotes: TcxGridDBColumn
          Caption = 'Finish Notes'
          DataBinding.FieldName = 'FinishNotes'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 120
        end
        object gvPartsInfoMfgDate: TcxGridDBColumn
          Caption = 'Mfg Complete'
          DataBinding.FieldName = 'MfgDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          OnGetDisplayText = gvPartsInfoMfgDateGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvPartsInfoFinishDate: TcxGridDBColumn
          Caption = 'Finish Complete'
          DataBinding.FieldName = 'FinishDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          OnGetDisplayText = gvPartsInfoMfgDateGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvPartsInfoMfgPLCom: TcxGridDBColumn
          Caption = 'Mfg PL Commit DT'
          DataBinding.FieldName = 'MfgPLCom'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          OnGetDisplayText = gvPartsInfoMfgDateGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvPartsInfoDelPLCom: TcxGridDBColumn
          Caption = 'Delivery PL Commit DT'
          DataBinding.FieldName = 'DelPLCom'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          OnGetDisplayText = gvPartsInfoMfgDateGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvPartsInfoInstallPLCom: TcxGridDBColumn
          Caption = 'Install PL Commit DT'
          DataBinding.FieldName = 'InstallPLCom'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          OnGetDisplayText = gvPartsInfoMfgDateGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvPartsInfoLoggedInBy: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object gvPartsInfoLoggedInDate: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'LoggedInDate'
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
    Version = 0
    Left = 772
    Top = 20
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxCustomContainerReportLink
      Active = True
      Component = Owner
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 230
      PrinterPage.Header = 170
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 280
      PrinterPage.Margins.Right = 170
      PrinterPage.Margins.Top = 440
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.Background.BkColor = clBlack
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageFooter.Font.Charset = ANSI_CHARSET
      PrinterPage.PageFooter.Font.Color = clBlack
      PrinterPage.PageFooter.Font.Height = -11
      PrinterPage.PageFooter.Font.Name = 'Verdana'
      PrinterPage.PageFooter.Font.Style = []
      PrinterPage.PageHeader.Background.BkColor = clSkyBlue
      PrinterPage.PageHeader.Background.Mode = bmBrushBitmap
      PrinterPage.PageHeader.Background.Picture.Data = {
        36010000424D3601000000000000360000002800000008000000080000000100
        2000000000000001000000000000000000000000000000000000F0CAA600F0CA
        A600F0CAA600FFFFFF00F0CAA600F0CAA600F0CAA600F0CAA600F0CAA600F0CA
        A600F0CAA600FFFFFF00F0CAA600F0CAA600F0CAA600F0CAA600FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F0CAA600F0CA
        A600F0CAA600F0CAA600F0CAA600F0CAA600F0CAA600FFFFFF00F0CAA600F0CA
        A600F0CAA600F0CAA600F0CAA600F0CAA600F0CAA600FFFFFF00F0CAA600F0CA
        A600F0CAA600F0CAA600F0CAA600F0CAA600F0CAA600FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F0CAA600F0CA
        A600F0CAA600FFFFFF00F0CAA600F0CAA600F0CAA600F0CAA600}
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Install Schedule Data Entry Form')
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
      ReportDocument.CreationDate = 44502.412345428240000000
      ReportTitle.Font.Charset = DEFAULT_CHARSET
      ReportTitle.Font.Color = clBlack
      ReportTitle.Font.Height = -13
      ReportTitle.Font.Name = 'Verdana'
      ReportTitle.Font.Style = [fsBold]
      ShrinkToPageWidth = True
      OptionsPagination.ControlDetails = False
      OptionsPagination.Controls = False
      OptionsTransparent.Graphics = True
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {
        546F6F6C426172310D0A546F6F6C427574746F6E310D0A62746E506F73740D0A
        62746E43616E63656C0D0A546F6F6C427574746F6E320D0A7063745365637572
        655374617475734261720D0A}
      AggregatedReportLinks = {}
    end
  end
end
