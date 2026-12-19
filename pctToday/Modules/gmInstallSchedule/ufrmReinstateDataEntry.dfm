inherited frmReinstateDataEntry: TfrmReinstateDataEntry
  Left = 1131
  Top = 389
  Caption = 'Reinstate Data Entry Form'
  ClientHeight = 464
  ClientWidth = 508
  ExplicitWidth = 526
  ExplicitHeight = 504
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 445
    Width = 508
    ExplicitTop = 445
    ExplicitWidth = 508
  end
  object ToolBar1: TToolBar [1]
    Left = 0
    Top = 0
    Width = 508
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Images = dmInstallSchedule.Images
    TabOrder = 1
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
      ImageIndex = 11
      OnClick = btnPostClick
    end
    object btnCancel: TToolButton
      Left = 49
      Top = 0
      Caption = 'btnCancel'
      ImageIndex = 12
      OnClick = btnCancelClick
    end
    object ToolButton4: TToolButton
      Left = 90
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 1
      Style = tbsSeparator
    end
  end
  object pnlJobInfo: TJvCaptionPanel [2]
    Left = 0
    Top = 39
    Width = 508
    Height = 126
    Align = alTop
    Buttons = []
    Caption = 'Original Job Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 2
    object lblPlannedInstall: TLabel
      Left = 313
      Top = 95
      Width = 70
      Height = 13
      Caption = 'Planned Install'
    end
    object Label3: TLabel
      Left = 290
      Top = 72
      Width = 93
      Height = 13
      Caption = 'Committed Delivery'
    end
    object edContractor: TcxDBTextEdit
      Left = 84
      Top = 48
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
      TabOrder = 0
      Width = 200
    end
    object lblJobnum: TcxLabel
      Left = 46
      Top = 25
      Caption = 'Job #'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edJobnum: TcxDBTextEdit
      Left = 84
      Top = 24
      TabStop = False
      DataBinding.DataField = 'JobNum'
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
      TabOrder = 2
      Width = 75
    end
    object lblPart: TcxLabel
      Left = 199
      Top = 25
      Caption = 'Part'
    end
    object edPart: TcxDBTextEdit
      Left = 227
      Top = 24
      TabStop = False
      DataBinding.DataField = 'Part'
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
      Width = 57
    end
    object lblSalesRep: TcxLabel
      Left = 332
      Top = 28
      Caption = 'Sales Rep'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object lblContractor: TcxLabel
      Left = 22
      Top = 47
      Caption = 'Contractor'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object lblJobName: TcxLabel
      Left = 27
      Top = 69
      Caption = 'Job Name'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edJobName: TcxDBTextEdit
      Left = 84
      Top = 68
      TabStop = False
      DataBinding.DataField = 'Job_Name'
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
      TabOrder = 8
      Width = 200
    end
    object lblJobLocation: TcxLabel
      Left = 11
      Top = 91
      Caption = 'Job  Location'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edJobLocation: TcxDBTextEdit
      Left = 84
      Top = 90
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
      TabOrder = 10
      Width = 200
    end
    object edSalesRep: TcxDBTextEdit
      Left = 389
      Top = 24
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
      TabOrder = 11
      Width = 40
    end
    object edPlannedInstall: TcxDBDateEdit
      Left = 389
      Top = 92
      TabStop = False
      DataBinding.DataField = 'Planned_Install_Date'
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
      TabOrder = 12
      Width = 100
    end
    object lblLFSizeFinal: TcxLabel
      Left = 321
      Top = 47
      Caption = 'LF Size Final'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object edLFSizeFinal: TcxDBTextEdit
      Left = 389
      Top = 46
      TabStop = False
      DataBinding.DataField = 'LF_Size_Final'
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
      TabOrder = 14
      Width = 40
    end
    object edCommittedDelivery: TcxDBDateEdit
      Left = 389
      Top = 68
      DataBinding.DataField = 'Committed_Delivery_Date'
      DataBinding.DataSource = frmInstallSchedule.dsInstall
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edREPartPropertiesEditValueChanged
      TabOrder = 15
      Width = 100
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel [3]
    Left = 0
    Top = 165
    Width = 508
    Height = 280
    Align = alClient
    Buttons = []
    Caption = 'Reinstate Job Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    TabOrder = 3
    object lblREStreetAddress: TLabel
      Left = 18
      Top = 72
      Width = 60
      Height = 13
      Caption = 'Street Name'
    end
    object lblREJobLocation: TLabel
      Left = 18
      Top = 97
      Width = 60
      Height = 13
      Caption = 'Job Location'
    end
    object lblRELFSizeFinal: TLabel
      Left = 325
      Top = 27
      Width = 58
      Height = 13
      Caption = 'LF Size Final'
    end
    object lblREPlannedShip: TLabel
      Left = 290
      Top = 51
      Width = 93
      Height = 13
      Caption = 'Committed Delivery'
    end
    object lblREPlannedInstall: TLabel
      Left = 313
      Top = 72
      Width = 70
      Height = 13
      Caption = 'Planned Install'
    end
    object lblREInstallCrew: TLabel
      Left = 326
      Top = 94
      Width = 57
      Height = 13
      Caption = 'Install Crew'
    end
    object lblRERegion: TLabel
      Left = 350
      Top = 116
      Width = 33
      Height = 13
      Caption = 'Region'
    end
    object lblREProjectSuper: TLabel
      Left = 318
      Top = 139
      Width = 65
      Height = 13
      Caption = 'Project Super'
    end
    object lblREOfficePhone: TLabel
      Left = 321
      Top = 161
      Width = 62
      Height = 13
      Caption = 'Office Phone'
    end
    object lblRECellPhone: TLabel
      Left = 333
      Top = 183
      Width = 50
      Height = 13
      Caption = 'Cell Phone'
    end
    object lblShipped: TLabel
      Left = 345
      Top = 241
      Width = 38
      Height = 13
      Caption = 'Shipped'
    end
    object lblREComments_Del: TLabel
      Left = 28
      Top = 113
      Width = 50
      Height = 26
      Alignment = taRightJustify
      Caption = 'Delivery Comments'
      WordWrap = True
    end
    object lblREComments_Inst: TLabel
      Left = 28
      Top = 163
      Width = 50
      Height = 26
      Alignment = taRightJustify
      Caption = 'Install Comments'
      WordWrap = True
    end
    object Label1: TLabel
      Left = 37
      Top = 50
      Width = 41
      Height = 13
      Caption = 'Street #'
    end
    object Label2: TLabel
      Left = 324
      Top = 205
      Width = 59
      Height = 13
      Caption = 'Balance Due'
    end
    object edREStreetName: TcxDBTextEdit
      Left = 84
      Top = 69
      DataBinding.DataField = 'Street_Name'
      DataBinding.DataSource = frmInstallSchedule.dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edREPartPropertiesEditValueChanged
      TabOrder = 0
      Width = 200
    end
    object edREJobLocation: TcxDBTextEdit
      Left = 84
      Top = 94
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = frmInstallSchedule.dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edREPartPropertiesEditValueChanged
      TabOrder = 1
      Width = 200
    end
    object edRELFSizeFinal: TcxDBTextEdit
      Left = 389
      Top = 24
      DataBinding.DataField = 'LF_Size_Final'
      DataBinding.DataSource = frmInstallSchedule.dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edREPartPropertiesEditValueChanged
      TabOrder = 2
      Width = 40
    end
    object edRERegion: TcxDBTextEdit
      Left = 389
      Top = 113
      DataBinding.DataField = 'Region'
      DataBinding.DataSource = frmInstallSchedule.dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edREPartPropertiesEditValueChanged
      TabOrder = 5
      Width = 40
    end
    object edREProjectSuper: TcxDBTextEdit
      Left = 389
      Top = 136
      DataBinding.DataField = 'ProjectSuper'
      DataBinding.DataSource = frmInstallSchedule.dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edREPartPropertiesEditValueChanged
      TabOrder = 6
      Width = 100
    end
    object edREOfficePhone: TcxDBTextEdit
      Left = 389
      Top = 158
      DataBinding.DataField = 'OfficePhone'
      DataBinding.DataSource = frmInstallSchedule.dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edREPartPropertiesEditValueChanged
      TabOrder = 7
      Width = 100
    end
    object edRECellPhone: TcxDBTextEdit
      Left = 389
      Top = 180
      DataBinding.DataField = 'CellPhone'
      DataBinding.DataSource = frmInstallSchedule.dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edREPartPropertiesEditValueChanged
      TabOrder = 8
      Width = 100
    end
    object edREPlannedShip: TcxDBDateEdit
      Left = 389
      Top = 47
      DataBinding.DataField = 'Committed_Delivery_Date'
      DataBinding.DataSource = frmInstallSchedule.dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edREPartPropertiesEditValueChanged
      TabOrder = 3
      Width = 100
    end
    object edREPlannedInstall: TcxDBDateEdit
      Left = 389
      Top = 69
      DataBinding.DataField = 'Planned_Install_Date'
      DataBinding.DataSource = frmInstallSchedule.dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edREPartPropertiesEditValueChanged
      TabOrder = 4
      Width = 100
    end
    object cxLabel1: TcxLabel
      Left = 46
      Top = 25
      Caption = 'Job #'
      ParentColor = False
      Style.Color = clBtnFace
      Transparent = True
    end
    object cxLabel2: TcxLabel
      Left = 199
      Top = 25
      Caption = 'Part'
    end
    object edREJobNum: TcxTextEdit
      Left = 85
      Top = 25
      TabStop = False
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = False
      TabOrder = 11
      Text = 'edREJobNum'
      Width = 75
    end
    object edREPart: TcxTextEdit
      Left = 227
      Top = 25
      TabStop = False
      Enabled = False
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = False
      TabOrder = 12
      Text = 'edREPart'
      Width = 57
    end
    object edREShipped: TcxDBDateEdit
      Left = 389
      Top = 238
      DataBinding.DataField = 'Shipped'
      DataBinding.DataSource = frmInstallSchedule.dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edREPartPropertiesEditValueChanged
      TabOrder = 13
      Width = 100
    end
    object edREComments_Del: TcxDBMemo
      Left = 84
      Top = 116
      DataBinding.DataField = 'Delivery_Comments'
      DataBinding.DataSource = frmInstallSchedule.dsReinstate
      Properties.Alignment = taCenter
      Properties.OnEditValueChanged = edREPartPropertiesEditValueChanged
      TabOrder = 14
      Height = 45
      Width = 200
    end
    object edREComments_Inst: TcxDBMemo
      Left = 84
      Top = 163
      DataBinding.DataField = 'InstallComments'
      DataBinding.DataSource = frmInstallSchedule.dsReinstate
      Properties.Alignment = taCenter
      Properties.OnEditValueChanged = edREPartPropertiesEditValueChanged
      TabOrder = 15
      Height = 70
      Width = 200
    end
    object edREStreetNum: TcxDBTextEdit
      Left = 84
      Top = 47
      DataBinding.DataField = 'Street_Num'
      DataBinding.DataSource = frmInstallSchedule.dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edREPartPropertiesEditValueChanged
      TabOrder = 16
      Width = 200
    end
    object cxDBTextEdit1: TcxDBTextEdit
      Left = 389
      Top = 202
      DataBinding.DataField = 'Balance_Due'
      DataBinding.DataSource = frmInstallSchedule.dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edREPartPropertiesEditValueChanged
      TabOrder = 17
      Width = 100
    end
    object edREInstallCrew: TcxDBComboBox
      Left = 389
      Top = 91
      DataBinding.DataField = 'InstallCrew'
      DataBinding.DataSource = frmInstallSchedule.dsReinstate
      Properties.OnEditValueChanged = edREPartPropertiesEditValueChanged
      TabOrder = 18
      OnEnter = edREInstallCrewEnter
      Width = 100
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 414
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 446
  end
  inherited tmrCheckUpdate: TTimer
    Left = 382
  end
end
