inherited frmDoorOrderingDEF: TfrmDoorOrderingDEF
  Left = 2395
  Top = 44
  Caption = 'Door Ordering Data Entry Form'
  TextHeight = 13
  object pnlJobInfo: TJvCaptionPanel [1]
    Left = 1
    Top = 39
    Width = 359
    Height = 534
    Align = alCustom
    Buttons = []
    Caption = 'Job Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = False
    Resizable = False
    TabOrder = 1
    object edJobnum: TcxDBTextEdit
      Left = 136
      Top = 168
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dmDoorOrderReport.dsDoorJobInfo
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      Style.IsFontAssigned = True
      StyleDisabled.BorderColor = clBtnFace
      StyleDisabled.TextColor = clBtnText
      TabOrder = 3
      Width = 65
    end
    object lblJobnum: TcxLabel
      Left = 89
      Top = 169
      Caption = 'Job #'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 2
      Transparent = True
    end
    object lblJobName: TcxLabel
      Left = 63
      Top = 199
      Caption = 'Job Name'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 11
      Transparent = True
    end
    object edJobName: TcxDBTextEdit
      Left = 136
      Top = 198
      TabStop = False
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dmDoorOrderReport.dsDoorOrdering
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
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      Style.IsFontAssigned = True
      StyleDisabled.BorderColor = clBtnShadow
      StyleDisabled.TextColor = clBtnText
      TabOrder = 4
      Width = 160
    end
    object lblPONum: TcxLabel
      Left = 93
      Top = 229
      Caption = 'PO #'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 12
      Transparent = True
    end
    object edPONum: TcxDBTextEdit
      Left = 136
      Top = 228
      DataBinding.DataField = 'Door_PONum'
      DataBinding.DataSource = dmDoorOrderReport.dsDoorOrders
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clBtnText
      TabOrder = 5
      Width = 65
    end
    object edDoorOrderDate: TcxDBDateEdit
      Left = 136
      Top = 258
      DataBinding.DataField = 'Door_Ordered_Date'
      DataBinding.DataSource = dmDoorOrderReport.dsDoorOrders
      Enabled = False
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clBtnText
      TabOrder = 6
      Width = 121
    end
    object lblOrderDate: TcxLabel
      Left = 54
      Top = 259
      Caption = 'Order Date'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 13
      Transparent = True
    end
    object edShipDate: TcxDBDateEdit
      Left = 136
      Top = 288
      DataBinding.DataField = 'Door_Scheduled_Date'
      DataBinding.DataSource = dmDoorOrderReport.dsDoorOrders
      Enabled = False
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clBtnText
      TabOrder = 7
      Width = 121
    end
    object lblShipDate: TcxLabel
      Left = 62
      Top = 289
      Caption = 'Ship Date'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 14
      Transparent = True
    end
    object lblShipTo: TcxLabel
      Left = 76
      Top = 319
      Caption = 'Ship To'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 15
      Transparent = True
    end
    object lblShipVia: TcxLabel
      Left = 73
      Top = 349
      Caption = 'Ship Via'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 16
      Transparent = True
    end
    object lblSpecialInstructions: TcxLabel
      Left = 23
      Top = 391
      Caption = 'Special Instructions'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 17
      Transparent = True
    end
    object lblRush: TcxLabel
      Left = 164
      Top = 375
      Caption = 'RUSH!!!'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clRed
      Style.Font.Height = -29
      Style.Font.Name = 'Verdana'
      Style.Font.Style = [fsBold, fsItalic]
      Style.IsFontAssigned = True
      TabOrder = 18
      Transparent = True
    end
    object lblShop: TcxLabel
      Left = 21
      Top = 30
      Caption = 'Shop:'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 19
      Transparent = True
    end
    object lblPCT: TcxLabel
      Left = 70
      Top = 30
      Caption = 'Precision Cabinets and Trim #3500'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      TabOrder = 20
      Transparent = True
    end
    object lblContact: TcxLabel
      Left = 1
      Top = 50
      Caption = 'Contact:'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 21
      Transparent = True
    end
    object lblAddress: TcxLabel
      Left = 2
      Top = 74
      Caption = 'Address:'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 22
      Transparent = True
    end
    object lblStreet: TcxLabel
      Left = 70
      Top = 72
      Caption = '145 Middlefield Ct.'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      TabOrder = 23
      Transparent = True
    end
    object lblOfficePhone: TcxLabel
      Left = 0
      Top = 107
      Caption = 'Office #:'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 24
      Transparent = True
    end
    object lblOfficeNum: TcxLabel
      Left = 70
      Top = 107
      Caption = '925-634-5552'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      TabOrder = 25
      Transparent = True
    end
    object lblEmail: TcxLabel
      Left = 21
      Top = 128
      Caption = 'Email:'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 26
      Transparent = True
    end
    object edContact: TcxTextEdit
      Left = 70
      Top = 49
      ParentFont = False
      Properties.OnEditValueChanged = memSpecialInstructionsPropertiesEditValueChanged
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 0
      Text = 'edContact'
      Width = 121
    end
    object edShipTo: TcxTextEdit
      Left = 136
      Top = 318
      Enabled = False
      ParentFont = False
      Properties.OnEditValueChanged = memSpecialInstructionsPropertiesEditValueChanged
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clBtnText
      TabOrder = 8
      Text = 'edShipTo'
      Width = 121
    end
    object edShipVia: TcxTextEdit
      Left = 136
      Top = 348
      Enabled = False
      ParentFont = False
      Properties.OnEditValueChanged = memSpecialInstructionsPropertiesEditValueChanged
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clBtnText
      TabOrder = 9
      Text = 'edShipVia'
      Width = 121
    end
    object cxLabel3: TcxLabel
      Left = 14
      Top = 507
      Caption = '*Please See Attached Pages.'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 27
      Transparent = True
    end
    object edEmail: TcxTextEdit
      Left = 70
      Top = 127
      ParentFont = False
      Properties.OnEditValueChanged = memSpecialInstructionsPropertiesEditValueChanged
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 1
      Text = 'edEmail'
      Width = 236
    end
    object lblBwood: TcxLabel
      Left = 70
      Top = 88
      Caption = 'Brentwood, CA 94513'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      TabOrder = 28
      Transparent = True
    end
    object memSpecialInstructions: TcxDBMemo
      Left = 21
      Top = 417
      DataBinding.DataField = 'Special_Instructions'
      DataBinding.DataSource = dmDoorOrderReport.dsDoorOrders
      ParentFont = False
      Properties.ScrollBars = ssVertical
      Properties.OnEditValueChanged = memSpecialInstructionsPropertiesEditValueChanged
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 10
      Height = 84
      Width = 305
    end
  end
  object ToolBar1: TToolBar [2]
    Left = 0
    Top = 0
    Width = 658
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmDoorOrderReport.imgList
    TabOrder = 2
    ExplicitWidth = 718
    object ToolButton1: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton1'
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
      Left = 47
      Top = 0
      Caption = 'btnCancel'
      Enabled = False
      ImageIndex = 12
      OnClick = btnCancelClick
    end
    object ToolButton2: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 1
      Style = tbsSeparator
    end
    object PCTPrint1: TPCTPrint
      Left = 94
      Top = 0
      Hint = 'Print'
      Caption = 'PCTPrint1'
      ImageIndex = 3
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPrintPreview1: TPCTPrintPreview
      Left = 133
      Top = 0
      Hint = 'Print Preview'
      Caption = 'PCTPrintPreview1'
      ImageIndex = 4
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
    object PCTPageSetup1: TPCTPageSetup
      Left = 172
      Top = 0
      Hint = 'Page Setup'
      Caption = 'PCTPageSetup1'
      ImageIndex = 5
      ParentShowHint = False
      ShowHint = True
      dxPrinter = dxComponentPrinter1
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel [3]
    Left = 360
    Top = 39
    Width = 359
    Height = 534
    Align = alCustom
    Buttons = []
    Caption = 'Door Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Locked = True
    OutlookLook = False
    Resizable = False
    TabOrder = 3
    object memRemakeNotes: TcxDBMemo
      Left = 128
      Top = 57
      DataBinding.DataField = 'Remake_Reason'
      DataBinding.DataSource = dmDoorOrderReport.dsDoorOrders
      ParentFont = False
      Properties.ScrollBars = ssVertical
      Properties.OnEditValueChanged = memSpecialInstructionsPropertiesEditValueChanged
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 1
      Height = 64
      Width = 189
    end
    object lblRemakeNotes: TcxLabel
      Left = 25
      Top = 58
      Caption = 'Remake Notes'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 0
      Transparent = True
    end
    object edOriginalPONum: TcxDBTextEdit
      Left = 149
      Top = 127
      DataBinding.DataField = 'Remake_OriginalPO'
      DataBinding.DataSource = dmDoorOrderReport.dsDoorOrders
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Style.BorderColor = clWindowFrame
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clWindow
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.TextColor = clWindowText
      Style.TransparentBorder = True
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clBtnText
      TabOrder = 3
      Width = 65
    end
    object lblOriginalPO: TcxLabel
      Left = 58
      Top = 128
      Caption = 'Original PO#'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 2
      Transparent = True
    end
    object edDoorMaterial: TcxDBTextEdit
      Left = 147
      Top = 169
      DataBinding.DataField = 'Wood'
      DataBinding.DataSource = dmDoorOrderReport.dsDoorOrders
      Enabled = False
      ParentFont = False
      Properties.OnEditValueChanged = memSpecialInstructionsPropertiesEditValueChanged
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clBtnText
      TabOrder = 6
      Width = 170
    end
    object lblMaterial: TcxLabel
      Left = 85
      Top = 169
      Caption = 'Material'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 4
      Transparent = True
    end
    object lblConstruction: TcxLabel
      Left = 53
      Top = 229
      Caption = 'Construction'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 5
      Transparent = True
    end
    object edDoorStileRailSize: TcxDBTextEdit
      Left = 147
      Top = 258
      DataBinding.DataField = 'DoorStileRailSize'
      DataBinding.DataSource = dmDoorOrderReport.dsDoorOrders
      ParentFont = False
      Properties.OnEditValueChanged = memSpecialInstructionsPropertiesEditValueChanged
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 10
      Width = 121
    end
    object lblStileRailSize: TcxLabel
      Left = 48
      Top = 259
      Caption = 'Stile/Rail Size'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 9
      Transparent = True
    end
    object edDoorConstruction: TcxDBComboBox
      Left = 147
      Top = 228
      DataBinding.DataField = 'DoorConstruction'
      DataBinding.DataSource = dmDoorOrderReport.dsDoorOrders
      Enabled = False
      ParentFont = False
      Properties.Items.Strings = (
        'Cope '#39'N Stick'
        'Mitered')
      Properties.OnEditValueChanged = memSpecialInstructionsPropertiesEditValueChanged
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clBtnText
      TabOrder = 8
      Width = 121
    end
    object edDoorOutsideEdge: TcxDBTextEdit
      Left = 147
      Top = 288
      DataBinding.DataField = 'DoorOutsideEdge'
      DataBinding.DataSource = dmDoorOrderReport.dsDoorOrders
      ParentFont = False
      Properties.OnEditValueChanged = memSpecialInstructionsPropertiesEditValueChanged
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 12
      Width = 121
    end
    object lblOutsideEdge: TcxLabel
      Left = 50
      Top = 289
      Caption = 'Outside Edge'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 11
      Transparent = True
    end
    object edDoorInsideEdge: TcxDBTextEdit
      Left = 147
      Top = 348
      DataBinding.DataField = 'DoorInsideEdge'
      DataBinding.DataSource = dmDoorOrderReport.dsDoorOrders
      ParentFont = False
      Properties.OnEditValueChanged = memSpecialInstructionsPropertiesEditValueChanged
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 15
      Width = 121
    end
    object lblInsideEdge: TcxLabel
      Left = 61
      Top = 349
      Caption = 'Inside Edge'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 14
      Transparent = True
    end
    object edDoorPanelType: TcxDBTextEdit
      Left = 147
      Top = 378
      DataBinding.DataField = 'DoorPanelType'
      DataBinding.DataSource = dmDoorOrderReport.dsDoorOrders
      ParentFont = False
      Properties.OnEditValueChanged = memSpecialInstructionsPropertiesEditValueChanged
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 17
      Width = 121
    end
    object lblPanelType: TcxLabel
      Left = 64
      Top = 379
      Caption = 'Panel Type'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 16
      Transparent = True
    end
    object cbDrawerType: TcxDBComboBox
      Left = 147
      Top = 408
      DataBinding.DataField = 'DrawerType'
      DataBinding.DataSource = dmDoorOrderReport.dsDoorOrders
      Enabled = False
      ParentFont = False
      Properties.Items.Strings = (
        '5 Piece'
        'DB1'
        'DB-3'
        'Plain'
        'Routed')
      Properties.OnEditValueChanged = memSpecialInstructionsPropertiesEditValueChanged
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clBtnText
      TabOrder = 19
      Width = 121
    end
    object lblDrawerType: TcxLabel
      Left = 53
      Top = 409
      Caption = 'Drawer Type'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 18
      Transparent = True
    end
    object edDoorTotalQty: TcxDBTextEdit
      Left = 230
      Top = 438
      DataBinding.DataField = 'Doors_TotalQty'
      DataBinding.DataSource = dmDoorOrderReport.dsDoorOrders
      Enabled = False
      ParentFont = False
      Properties.OnEditValueChanged = memSpecialInstructionsPropertiesEditValueChanged
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clBtnText
      TabOrder = 22
      Width = 38
    end
    object lblTotalQty: TcxLabel
      Left = 161
      Top = 439
      Caption = 'Door Qty'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 20
      Transparent = True
    end
    object lblType: TcxLabel
      Left = 69
      Top = 319
      Caption = 'Arch Type'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 21
      Transparent = True
    end
    object edType: TcxDBTextEdit
      Left = 147
      Top = 318
      DataBinding.DataField = 'DoorOrderType'
      DataBinding.DataSource = dmDoorOrderReport.dsDoorOrders
      ParentFont = False
      Properties.OnEditValueChanged = memSpecialInstructionsPropertiesEditValueChanged
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 13
      Width = 121
    end
    object cxLabel1: TcxLabel
      Left = 145
      Top = 469
      Caption = 'Drawer Qty'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 25
      Transparent = True
    end
    object edDrawerTotalQty: TcxDBTextEdit
      Left = 230
      Top = 468
      DataBinding.DataField = 'DrawerFaces_TotalQty'
      DataBinding.DataSource = dmDoorOrderReport.dsDoorOrders
      Enabled = False
      ParentFont = False
      Properties.OnEditValueChanged = memSpecialInstructionsPropertiesEditValueChanged
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clBtnText
      TabOrder = 23
      Width = 38
    end
    object edDoorDeptTotal: TcxDBTextEdit
      Left = 230
      Top = 498
      DataBinding.DataField = 'DoorDept_TotalQty'
      DataBinding.DataSource = dmDoorOrderReport.dsDoorOrders
      Enabled = False
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clBtnText
      TabOrder = 24
      Width = 38
    end
    object cxLabel2: TcxLabel
      Left = 102
      Top = 499
      Caption = 'Total Piece Count'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 26
      Transparent = True
    end
    object edStainShade: TcxDBTextEdit
      Left = 147
      Top = 199
      DataBinding.DataField = 'DoorStain_Shade'
      DataBinding.DataSource = dmDoorOrderReport.dsDoorInfo
      Enabled = False
      ParentFont = False
      Properties.OnEditValueChanged = memSpecialInstructionsPropertiesEditValueChanged
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      StyleDisabled.TextColor = clBtnText
      TabOrder = 7
      Width = 121
    end
    object lblStainShade: TcxLabel
      Left = 57
      Top = 199
      Caption = 'Stain Shade'
      ParentColor = False
      ParentFont = False
      Style.Color = clBtnFace
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -13
      Style.Font.Name = 'Verdana'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 27
      Transparent = True
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel [4]
    Left = 0
    Top = 572
    Width = 718
    Height = 341
    Align = alCustom
    Buttons = []
    Caption = 'Door Reorder Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    TabOrder = 4
    object cxGrid1: TcxGrid
      Left = 0
      Top = 30
      Width = 710
      Height = 303
      Align = alCustom
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Verdana'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      LookAndFeel.ScrollbarMode = sbmClassic
      object gvDoorReorder: TcxGridDBTableView
        OnKeyDown = gvDoorReorderKeyDown
        OnMouseDown = gvDoorReorderMouseDown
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
        OnCanFocusRecord = gvDoorReorderCanFocusRecord
        OnEditing = gvDoorReorderEditing
        OnEditKeyDown = gvDoorReorderEditKeyDown
        DataController.DataSource = dmDoorOrderReport.dsDoorReorder
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoSortByDisplayText, dcoFocusTopRowAfterSorting]
        Filtering.ColumnFilteredItemsList = True
        NewItemRow.Visible = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        OnColumnHeaderClick = gvDoorReorderColumnHeaderClick
        object gvDoorReorderID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvDoorReorderDoorOrdersID: TcxGridDBColumn
          Caption = 'Door Order ID'
          DataBinding.FieldName = 'DoorOrdersID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object gvDoorReorderLoggedInDT: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'LoggedInDT'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ShowTime = False
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object gvDoorReorderLoggedInBy: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object gvDoorReorderReOrderQty: TcxGridDBColumn
          Caption = 'Qty'
          DataBinding.FieldName = 'ReOrderQty'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 40
        end
        object gvDoorReorderReOrderType: TcxGridDBColumn
          Caption = 'Type'
          DataBinding.FieldName = 'ReOrderType'
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.Items.Strings = (
            'Single'
            'Pair'
            'Lazy Susan'
            'Glass Door'
            'French Lite'
            'Drawer Front'
            'Moulding')
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object gvDoorReorderReOrderWidth: TcxGridDBColumn
          Caption = 'Width'
          DataBinding.FieldName = 'ReOrderWidth'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvDoorReorderReOrderHeight: TcxGridDBColumn
          Caption = 'Height'
          DataBinding.FieldName = 'ReOrderHeight'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object gvDoorReorderReOrderNotes: TcxGridDBColumn
          Caption = 'Notes'
          DataBinding.FieldName = 'ReOrderNotes'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 300
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = gvDoorReorder
      end
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 534
    Top = 6
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxCustomContainerReportLink
      Active = True
      Component = Owner
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 170
      PrinterPage.GrayShading = True
      PrinterPage.Header = 170
      PrinterPage.Margins.Bottom = 170
      PrinterPage.Margins.Left = 170
      PrinterPage.Margins.Right = 480
      PrinterPage.Margins.Top = 280
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 43515.580565787040000000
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
