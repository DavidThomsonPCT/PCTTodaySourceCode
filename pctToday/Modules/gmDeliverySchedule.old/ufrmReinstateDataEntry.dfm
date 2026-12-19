inherited frmReinstateDataEntry: TfrmReinstateDataEntry
  Left = 2459
  Top = 35
  Caption = 'Reinstate Data Entry Form'
  ClientHeight = 932
  ClientWidth = 508
  StyleElements = [seFont, seClient, seBorder]
  ExplicitTop = -97
  ExplicitWidth = 526
  ExplicitHeight = 973
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 913
    Width = 508
    ExplicitTop = 913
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
    Images = frmDeliverySchedule.Images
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
    Caption = 'Job Information:'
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
    object Label5: TLabel
      Left = 290
      Top = 71
      Width = 93
      Height = 13
      Caption = 'Committed Delivery'
    end
    object edContractor: TcxDBTextEdit
      Left = 84
      Top = 48
      TabStop = False
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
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
      TabOrder = 1
      Transparent = True
    end
    object edJobnum: TcxDBTextEdit
      Left = 84
      Top = 24
      TabStop = False
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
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
      TabOrder = 3
    end
    object edPart: TcxDBTextEdit
      Left = 227
      Top = 24
      TabStop = False
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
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
      TabOrder = 5
      Transparent = True
    end
    object lblContractor: TcxLabel
      Left = 22
      Top = 47
      Caption = 'Contractor'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 6
      Transparent = True
    end
    object lblJobName: TcxLabel
      Left = 27
      Top = 69
      Caption = 'Job Name'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 7
      Transparent = True
    end
    object edJobName: TcxDBTextEdit
      Left = 84
      Top = 68
      TabStop = False
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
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
      TabOrder = 9
      Transparent = True
    end
    object edJobLocation: TcxDBTextEdit
      Left = 84
      Top = 90
      TabStop = False
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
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
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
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
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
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
      TabOrder = 13
      Transparent = True
    end
    object edLFSizeFinal: TcxDBTextEdit
      Left = 389
      Top = 46
      TabStop = False
      DataBinding.DataField = 'LF_Size_Final'
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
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
      DataBinding.DataSource = frmDeliverySchedule.dsDelivery
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edREPlannedShipPropertiesEditValueChanged
      TabOrder = 15
      Width = 100
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel [3]
    Left = 0
    Top = 165
    Width = 508
    Height = 604
    Align = alTop
    Buttons = []
    Caption = 'Reinstate Information:'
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
      Top = 94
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
      Top = 50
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
      Left = 427
      Top = 27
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
    object lblREComments_Del: TLabel
      Left = 28
      Top = 113
      Width = 50
      Height = 26
      Alignment = taRightJustify
      Caption = 'Delivery Comments'
      WordWrap = True
    end
    object lblShipped: TLabel
      Left = 296
      Top = 571
      Width = 87
      Height = 13
      Caption = 'Delivery Complete'
    end
    object lblREComments_Inst: TLabel
      Left = 28
      Top = 166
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
    object Label6: TLabel
      Left = 324
      Top = 205
      Width = 59
      Height = 13
      Caption = 'Balance Due'
    end
    object Label9: TLabel
      Left = 12
      Top = 252
      Width = 99
      Height = 13
      Caption = 'Services Requested:'
    end
    object Label7: TLabel
      Left = 51
      Top = 308
      Width = 60
      Height = 13
      Caption = 'Delivery via:'
    end
    object Label4: TLabel
      Left = 33
      Top = 363
      Width = 78
      Height = 13
      Caption = 'Requested Date'
    end
    object Label12: TLabel
      Left = 7
      Top = 390
      Width = 104
      Height = 13
      Caption = 'Requested Start Time'
    end
    object Label13: TLabel
      Left = 55
      Top = 417
      Width = 56
      Height = 13
      Caption = 'Work Order'
    end
    object Label10: TLabel
      Left = 256
      Top = 417
      Width = 104
      Height = 13
      Caption = 'Other Work Order(s):'
    end
    object Label14: TLabel
      Left = 17
      Top = 453
      Width = 94
      Height = 13
      Caption = 'To Be Delivered By:'
    end
    object Label16: TLabel
      Left = 15
      Top = 508
      Width = 97
      Height = 13
      Caption = 'Special Instructions:'
    end
    object Label2: TLabel
      Left = 293
      Top = 228
      Width = 90
      Height = 13
      Caption = 'Request Approved'
    end
    object Label3: TLabel
      Left = 354
      Top = 116
      Width = 29
      Height = 13
      Caption = 'Driver'
    end
    object edREStreetName: TcxDBTextEdit
      Left = 84
      Top = 69
      DataBinding.DataField = 'Street_Name'
      DataBinding.DataSource = frmDeliverySchedule.dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edREPartPropertiesEditValueChanged
      TabOrder = 0
      Width = 200
    end
    object edREJobLocation: TcxDBTextEdit
      Left = 84
      Top = 91
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = frmDeliverySchedule.dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edREPartPropertiesEditValueChanged
      TabOrder = 1
      Width = 200
    end
    object edRELFSizeFinal: TcxDBTextEdit
      Left = 389
      Top = 24
      DataBinding.DataField = 'LF_Size_Final'
      DataBinding.DataSource = frmDeliverySchedule.dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edREPartPropertiesEditValueChanged
      TabOrder = 3
      Width = 36
    end
    object edREInstallCrew: TcxDBTextEdit
      Left = 389
      Top = 91
      DataBinding.DataField = 'InstallCrew'
      DataBinding.DataSource = frmDeliverySchedule.dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edREPartPropertiesEditValueChanged
      TabOrder = 6
      Width = 100
    end
    object edRERegion: TcxDBTextEdit
      Left = 460
      Top = 24
      DataBinding.DataField = 'Region'
      DataBinding.DataSource = frmDeliverySchedule.dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edREPartPropertiesEditValueChanged
      TabOrder = 7
      Width = 29
    end
    object edREProjectSuper: TcxDBTextEdit
      Left = 389
      Top = 136
      DataBinding.DataField = 'ProjectSuper'
      DataBinding.DataSource = frmDeliverySchedule.dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edREPartPropertiesEditValueChanged
      TabOrder = 8
      Width = 100
    end
    object edREOfficePhone: TcxDBTextEdit
      Left = 389
      Top = 158
      DataBinding.DataField = 'OfficePhone'
      DataBinding.DataSource = frmDeliverySchedule.dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edREPartPropertiesEditValueChanged
      TabOrder = 9
      Width = 100
    end
    object edRECellPhone: TcxDBTextEdit
      Left = 389
      Top = 180
      DataBinding.DataField = 'CellPhone'
      DataBinding.DataSource = frmDeliverySchedule.dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edREPartPropertiesEditValueChanged
      TabOrder = 10
      Width = 100
    end
    object edREComments_Del: TcxDBMemo
      Left = 84
      Top = 113
      DataBinding.DataField = 'Delivery_Comments'
      DataBinding.DataSource = frmDeliverySchedule.dsReinstate
      Properties.Alignment = taCenter
      Properties.OnEditValueChanged = edREPartPropertiesEditValueChanged
      TabOrder = 2
      Height = 52
      Width = 200
    end
    object edREPlannedShip: TcxDBDateEdit
      Left = 389
      Top = 47
      DataBinding.DataField = 'Committed_Delivery_Date'
      DataBinding.DataSource = frmDeliverySchedule.dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edREPlannedShipPropertiesEditValueChanged
      TabOrder = 4
      Width = 100
    end
    object edREPlannedInstall: TcxDBDateEdit
      Left = 389
      Top = 69
      DataBinding.DataField = 'Planned_Install_Date'
      DataBinding.DataSource = frmDeliverySchedule.dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edREPartPropertiesEditValueChanged
      TabOrder = 5
      Width = 100
    end
    object cxLabel1: TcxLabel
      Left = 46
      Top = 25
      Caption = 'Job #'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 11
      Transparent = True
    end
    object cxLabel2: TcxLabel
      Left = 199
      Top = 25
      Caption = 'Part'
      TabOrder = 12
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
      TabOrder = 13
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
      TabOrder = 14
      Text = 'edREPart'
      Width = 57
    end
    object edREShipped: TcxDBDateEdit
      Left = 389
      Top = 568
      DataBinding.DataField = 'Closed_by_Delivery'
      DataBinding.DataSource = frmDeliverySchedule.dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edREPartPropertiesEditValueChanged
      TabOrder = 15
      Width = 100
    end
    object edREComments_Inst: TcxDBMemo
      Left = 84
      Top = 166
      DataBinding.DataField = 'InstallComments'
      DataBinding.DataSource = frmDeliverySchedule.dsReinstate
      Properties.Alignment = taCenter
      Properties.OnEditValueChanged = edREPartPropertiesEditValueChanged
      TabOrder = 16
      Height = 57
      Width = 200
    end
    object edREStreetNum: TcxDBTextEdit
      Left = 84
      Top = 47
      DataBinding.DataField = 'Street_Num'
      DataBinding.DataSource = frmDeliverySchedule.dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edREPartPropertiesEditValueChanged
      TabOrder = 17
      Width = 200
    end
    object edBalanceDue: TcxDBTextEdit
      Left = 389
      Top = 202
      DataBinding.DataField = 'Balance_Due'
      DataBinding.DataSource = frmDeliverySchedule.dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edREPartPropertiesEditValueChanged
      TabOrder = 18
      Width = 100
    end
    object cxDBCheckBox3: TcxDBCheckBox
      Left = 339
      Top = 332
      Caption = 'Reinstate'
      DataBinding.DataField = 'DeliverReinstate'
      DataBinding.DataSource = frmDeliverySchedule.dsReinstate
      Enabled = False
      Properties.DisplayGrayed = 'False'
      Properties.NullStyle = nssUnchecked
      TabOrder = 19
    end
    object cxDBCheckBox4: TcxDBCheckBox
      Left = 339
      Top = 305
      Caption = 'With Add-On'
      DataBinding.DataField = 'DeliverWithAddOn'
      DataBinding.DataSource = frmDeliverySchedule.dsReinstate
      Enabled = False
      Properties.DisplayGrayed = 'False'
      Properties.NullStyle = nssUnchecked
      TabOrder = 20
    end
    object cxDBCheckBox5: TcxDBCheckBox
      Left = 114
      Top = 332
      Caption = 'En Route To/From Another Job'
      DataBinding.DataField = 'DeliverEnRoute'
      DataBinding.DataSource = frmDeliverySchedule.dsReinstate
      Enabled = False
      Properties.DisplayGrayed = 'False'
      Properties.NullStyle = nssUnchecked
      TabOrder = 21
    end
    object cxDBCheckBox6: TcxDBCheckBox
      Left = 114
      Top = 305
      Caption = 'With Main Job'
      DataBinding.DataField = 'DeliverWithMainJob'
      DataBinding.DataSource = frmDeliverySchedule.dsReinstate
      Enabled = False
      Properties.DisplayGrayed = 'False'
      Properties.NullStyle = nssUnchecked
      TabOrder = 22
    end
    object cxDBCheckBox7: TcxDBCheckBox
      Left = 114
      Top = 450
      Caption = 'Delivery'
      DataBinding.DataField = 'DeliveredByDelivery'
      DataBinding.DataSource = frmDeliverySchedule.dsReinstate
      Enabled = False
      Properties.DisplayGrayed = 'False'
      Properties.NullStyle = nssUnchecked
      TabOrder = 23
    end
    object cxDBCheckBox8: TcxDBCheckBox
      Left = 114
      Top = 477
      Caption = 'Supervisor'
      DataBinding.DataField = 'DeliveredBySupervisor'
      DataBinding.DataSource = frmDeliverySchedule.dsReinstate
      Enabled = False
      Properties.DisplayGrayed = 'False'
      Properties.NullStyle = nssUnchecked
      TabOrder = 24
    end
    object cbRequestedDate: TcxDBDateEdit
      Left = 117
      Top = 359
      DataBinding.DataField = 'Requested_Date'
      DataBinding.DataSource = frmDeliverySchedule.dsReinstate
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edREPartPropertiesEditValueChanged
      TabOrder = 25
      Width = 121
    end
    object edRequestedTime: TcxDBTextEdit
      Left = 117
      Top = 386
      DataBinding.DataField = 'Requested_Time'
      DataBinding.DataSource = frmDeliverySchedule.dsReinstate
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edREPartPropertiesEditValueChanged
      TabOrder = 26
      Width = 121
    end
    object edWorkOrder: TcxDBTextEdit
      Left = 117
      Top = 413
      TabStop = False
      DataBinding.DataField = 'MainWorkOrder'
      DataBinding.DataSource = frmDeliverySchedule.dsReinstate
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      TabOrder = 27
      Width = 121
    end
    object memOtherWorkOrders: TcxDBMemo
      Left = 360
      Top = 413
      DataBinding.DataField = 'ApplicableWorkOrders'
      DataBinding.DataSource = frmDeliverySchedule.dsReinstate
      Enabled = False
      Properties.Alignment = taCenter
      Properties.OnEditValueChanged = edREPartPropertiesEditValueChanged
      TabOrder = 28
      Height = 80
      Width = 129
    end
    object memSpecialInstructions: TcxDBMemo
      Left = 117
      Top = 509
      DataBinding.DataField = 'Special_Instructions'
      DataBinding.DataSource = frmDeliverySchedule.dsReinstate
      Enabled = False
      Properties.Alignment = taCenter
      Properties.OnEditValueChanged = edREPartPropertiesEditValueChanged
      TabOrder = 29
      Height = 53
      Width = 372
    end
    object cbRequestApproved: TcxDBDateEdit
      Left = 389
      Top = 225
      DataBinding.DataField = 'ScheduleRequestApproved'
      DataBinding.DataSource = frmDeliverySchedule.dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edREPartPropertiesEditValueChanged
      TabOrder = 30
      Width = 100
    end
    object edREDriver: TcxDBTextEdit
      Left = 389
      Top = 113
      DataBinding.DataField = 'Driver'
      DataBinding.DataSource = frmDeliverySchedule.dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.OnEditValueChanged = edREPartPropertiesEditValueChanged
      TabOrder = 31
      Width = 100
    end
    object cbServices: TcxDBComboBox
      Left = 117
      Top = 249
      DataBinding.DataField = 'Services'
      DataBinding.DataSource = frmDeliverySchedule.dsReinstate
      Properties.Items.Strings = (
        'Delivery/Install'
        'Delivery Only'
        'Install Only')
      Properties.OnEditValueChanged = edREPartPropertiesEditValueChanged
      TabOrder = 32
      Width = 135
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel [4]
    Left = 0
    Top = 769
    Width = 508
    Height = 144
    Align = alClient
    Buttons = []
    Caption = 'Truck Schedule'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    TabOrder = 4
    object lblShift: TLabel
      Left = 19
      Top = 31
      Width = 22
      Height = 13
      Caption = 'Shift'
    end
    object lblRoute: TLabel
      Left = 12
      Top = 58
      Width = 29
      Height = 13
      Caption = 'Route'
    end
    object lblStop: TLabel
      Left = 19
      Top = 85
      Width = 22
      Height = 13
      Caption = 'Stop'
    end
    object lblVehicle: TLabel
      Left = 8
      Top = 112
      Width = 33
      Height = 13
      Caption = 'Vehicle'
    end
    object lblDriver: TLabel
      Left = 176
      Top = 31
      Width = 29
      Height = 13
      Caption = 'Driver'
    end
    object lblHelper1: TLabel
      Left = 165
      Top = 58
      Width = 40
      Height = 13
      Caption = 'Helper 1'
    end
    object lblHelper2: TLabel
      Left = 165
      Top = 85
      Width = 40
      Height = 13
      Caption = 'Helper 2'
    end
    object lblDepartTime: TLabel
      Left = 325
      Top = 31
      Width = 58
      Height = 13
      Caption = 'Depart Time'
    end
    object lblOnsiteTime: TLabel
      Left = 327
      Top = 58
      Width = 56
      Height = 13
      Caption = 'Onsite Time'
    end
    object Label11: TLabel
      Left = 171
      Top = 112
      Width = 34
      Height = 13
      Caption = 'C.O.D.'
    end
    object Label8: TLabel
      Left = 355
      Top = 85
      Width = 28
      Height = 13
      Caption = 'Lunch'
    end
    object Label15: TLabel
      Left = 334
      Top = 112
      Width = 49
      Height = 13
      Caption = 'Departure'
    end
    object edShift: TcxDBComboBox
      Left = 47
      Top = 28
      DataBinding.DataField = 'tr_Shift'
      DataBinding.DataSource = frmDeliverySchedule.dsReinstate
      Properties.Items.Strings = (
        'AM'
        'PM')
      TabOrder = 0
      Width = 100
    end
    object edRoute: TcxDBComboBox
      Left = 47
      Top = 55
      DataBinding.DataField = 'tr_Route'
      DataBinding.DataSource = frmDeliverySchedule.dsReinstate
      Properties.Items.Strings = (
        '1'
        '2'
        '3'
        '4'
        '5')
      TabOrder = 1
      Width = 100
    end
    object edStop: TcxDBComboBox
      Left = 47
      Top = 82
      DataBinding.DataField = 'tr_Stop'
      DataBinding.DataSource = frmDeliverySchedule.dsReinstate
      Properties.Items.Strings = (
        '1'
        '2'
        '3'
        '4'
        '5')
      TabOrder = 2
      Width = 100
    end
    object edVehicle: TcxDBComboBox
      Left = 47
      Top = 109
      DataBinding.DataField = 'tr_Truck'
      DataBinding.DataSource = frmDeliverySchedule.dsReinstate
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
      TabOrder = 3
      Width = 100
    end
    object edDriver: TcxDBComboBox
      Left = 211
      Top = 28
      DataBinding.DataField = 'tr_Driver'
      DataBinding.DataSource = frmDeliverySchedule.dsReinstate
      TabOrder = 4
      OnEnter = edDriverEnter
      Width = 100
    end
    object edHelper1: TcxDBComboBox
      Left = 211
      Top = 55
      DataBinding.DataField = 'tr_Helper1'
      DataBinding.DataSource = frmDeliverySchedule.dsReinstate
      Properties.OnEditValueChanged = edHelper1PropertiesEditValueChanged
      TabOrder = 5
      OnEnter = edHelper1Enter
      Width = 100
    end
    object edHelper2: TcxDBComboBox
      Left = 211
      Top = 82
      DataBinding.DataField = 'tr_Helper2'
      DataBinding.DataSource = frmDeliverySchedule.dsReinstate
      Properties.OnEditValueChanged = edHelper2PropertiesEditValueChanged
      TabOrder = 6
      OnEnter = edHelper2Enter
      Width = 100
    end
    object edDepartTime: TcxDBTimeEdit
      Left = 389
      Top = 28
      DataBinding.DataField = 'tr_DepartureTime'
      DataBinding.DataSource = frmDeliverySchedule.dsReinstate
      Properties.Use24HourFormat = False
      TabOrder = 8
      Width = 100
    end
    object edOnsiteTime: TcxDBTimeEdit
      Left = 389
      Top = 55
      DataBinding.DataField = 'tr_OnsiteTime'
      DataBinding.DataSource = frmDeliverySchedule.dsReinstate
      Properties.Use24HourFormat = False
      TabOrder = 9
      Width = 100
    end
    object edCOD: TcxDBCurrencyEdit
      Left = 211
      Top = 109
      DataBinding.DataField = 'tr_CKatDel'
      DataBinding.DataSource = frmDeliverySchedule.dsReinstate
      TabOrder = 7
      Width = 100
    end
    object edLunchTime: TcxDBTimeEdit
      Left = 389
      Top = 82
      DataBinding.DataField = 'LunchTime'
      DataBinding.DataSource = frmDeliverySchedule.dsReinstate
      Properties.Use24HourFormat = False
      TabOrder = 10
      Width = 100
    end
    object edLeaveJobTime: TcxDBTimeEdit
      Left = 389
      Top = 109
      DataBinding.DataField = 'LeaveJobTime'
      DataBinding.DataSource = frmDeliverySchedule.dsReinstate
      Properties.Use24HourFormat = False
      TabOrder = 11
      Width = 100
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 414
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 294
    Top = 426
  end
  inherited tmrCheckUpdate: TTimer
    Left = 390
    Top = 426
  end
  object spUpdateDaysBetweenStart: TADOStoredProc
    Connection = dmDeliverySchedule.dbMPCS
    ProcedureName = 'spUpdateDaysBetweenStart;1'
    Parameters = <>
    Prepared = True
    Left = 296
  end
  object spUpdateWODeliveryStages: TADOStoredProc
    Connection = dmDeliverySchedule.dbMPCS
    ProcedureName = 'spUpdateWODeliveryStages;1'
    Parameters = <>
    Prepared = True
    Left = 196
  end
end
