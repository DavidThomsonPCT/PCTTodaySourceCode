object frmReinstateDataEntry: TfrmReinstateDataEntry
  Left = 2459
  Top = 35
  BorderIcons = [biSystemMenu]
  Caption = 'Reinstate Data Entry Form'
  ClientHeight = 888
  ClientWidth = 632
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 15
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 632
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 41
    Caption = 'ToolBar1'
    Images = dmDeliverySchedule.imgButtons
    TabOrder = 0
    ExplicitWidth = 508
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
      Action = acSave
    end
    object btnCancel: TToolButton
      Left = 49
      Top = 0
      Action = acCancel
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
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 39
    Width = 632
    Height = 126
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Job Information:'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitWidth = 508
    object lblPlannedInstall: TLabel
      Left = 354
      Top = 98
      Width = 77
      Height = 15
      Caption = 'Planned Install'
    end
    object Label5: TLabel
      Left = 325
      Top = 74
      Width = 106
      Height = 15
      Caption = 'Committed Delivery'
    end
    object edtContractor: TcxDBTextEdit
      Left = 108
      Top = 46
      TabStop = False
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 200
    end
    object lblJobnum: TcxLabel
      Left = 70
      Top = 24
      Caption = 'Job #'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 1
      Transparent = True
    end
    object edtJobnum: TcxDBTextEdit
      Left = 108
      Top = 23
      TabStop = False
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 75
    end
    object lblPart: TcxLabel
      Left = 199
      Top = 24
      Caption = 'Part'
      TabOrder = 3
    end
    object edtPart: TcxDBTextEdit
      Left = 227
      Top = 23
      TabStop = False
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 57
    end
    object lblSalesRep: TcxLabel
      Left = 378
      Top = 24
      Caption = 'Sales Rep'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 5
      Transparent = True
    end
    object lblContractor: TcxLabel
      Left = 41
      Top = 47
      Caption = 'Contractor'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 6
      Transparent = True
    end
    object lblJobName: TcxLabel
      Left = 45
      Top = 71
      Caption = 'Job Name'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 7
      Transparent = True
    end
    object edtJobName: TcxDBTextEdit
      Left = 108
      Top = 70
      TabStop = False
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 200
    end
    object lblJobLocation: TcxLabel
      Left = 28
      Top = 95
      Caption = 'Job  Location'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 9
      Transparent = True
    end
    object edtJobLocation: TcxDBTextEdit
      Left = 108
      Top = 94
      TabStop = False
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 200
    end
    object edtSalesRep: TcxDBTextEdit
      Left = 437
      Top = 23
      TabStop = False
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 40
    end
    object edtPlannedInstall: TcxDBDateEdit
      Left = 437
      Top = 94
      TabStop = False
      DataBinding.DataField = 'Planned_Install_Date'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 100
    end
    object lblLFSizeFinal: TcxLabel
      Left = 364
      Top = 47
      Caption = 'LF Size Final'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 13
      Transparent = True
    end
    object edtLFSizeFinal: TcxDBTextEdit
      Left = 437
      Top = 46
      TabStop = False
      DataBinding.DataField = 'LF_Size_Final'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 14
      Width = 40
    end
    object edtCommittedDelivery: TcxDBDateEdit
      Left = 437
      Top = 70
      DataBinding.DataField = 'Committed_Delivery_Date'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      Width = 100
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 165
    Width = 632
    Height = 578
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Reinstate Information:'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    ExplicitTop = 162
    object lblREStreetAddress: TLabel
      Left = 20
      Top = 83
      Width = 65
      Height = 15
      Caption = 'Street Name'
    end
    object lblREJobLocation: TLabel
      Left = 18
      Top = 110
      Width = 67
      Height = 15
      Caption = 'Job Location'
    end
    object lblRELFSizeFinal: TLabel
      Left = 346
      Top = 26
      Width = 63
      Height = 15
      Caption = 'LF Size Final'
    end
    object lblREPlannedShip: TLabel
      Left = 361
      Top = 54
      Width = 106
      Height = 15
      Caption = 'Committed Delivery'
    end
    object lblREPlannedInstall: TLabel
      Left = 390
      Top = 80
      Width = 77
      Height = 15
      Caption = 'Planned Install'
    end
    object lblREInstallCrew: TLabel
      Left = 406
      Top = 106
      Width = 61
      Height = 15
      Caption = 'Install Crew'
    end
    object lblRERegion: TLabel
      Left = 501
      Top = 26
      Width = 37
      Height = 15
      Caption = 'Region'
    end
    object lblREProjectSuper: TLabel
      Left = 397
      Top = 158
      Width = 70
      Height = 15
      Caption = 'Project Super'
    end
    object lblREOfficePhone: TLabel
      Left = 398
      Top = 184
      Width = 69
      Height = 15
      Caption = 'Office Phone'
    end
    object lblRECellPhone: TLabel
      Left = 410
      Top = 210
      Width = 57
      Height = 15
      Caption = 'Cell Phone'
    end
    object lblREComments_Del: TLabel
      Left = 26
      Top = 136
      Width = 59
      Height = 30
      Alignment = taRightJustify
      Caption = 'Delivery Comments'
      WordWrap = True
    end
    object lblShipped: TLabel
      Left = 370
      Top = 551
      Width = 97
      Height = 15
      Caption = 'Delivery Complete'
    end
    object lblREComments_Inst: TLabel
      Left = 26
      Top = 195
      Width = 59
      Height = 30
      Alignment = taRightJustify
      Caption = 'Install Comments'
      WordWrap = True
    end
    object Label1: TLabel
      Left = 45
      Top = 54
      Width = 40
      Height = 15
      Caption = 'Street #'
    end
    object Label6: TLabel
      Left = 402
      Top = 236
      Width = 65
      Height = 15
      Caption = 'Balance Due'
    end
    object Label9: TLabel
      Left = 24
      Top = 262
      Width = 103
      Height = 15
      Caption = 'Services Requested:'
    end
    object Label7: TLabel
      Left = 45
      Top = 298
      Width = 63
      Height = 15
      Caption = 'Delivery via:'
    end
    object Label4: TLabel
      Left = 43
      Top = 348
      Width = 82
      Height = 15
      Caption = 'Requested Date'
    end
    object Label12: TLabel
      Left = 13
      Top = 376
      Width = 112
      Height = 15
      Caption = 'Requested Start Time'
    end
    object Label13: TLabel
      Left = 64
      Top = 402
      Width = 61
      Height = 15
      Caption = 'Work Order'
    end
    object Label10: TLabel
      Left = 264
      Top = 396
      Width = 110
      Height = 15
      Caption = 'Other Work Order(s):'
    end
    object Label14: TLabel
      Left = 13
      Top = 435
      Width = 100
      Height = 15
      Caption = 'To Be Delivered By:'
    end
    object Label16: TLabel
      Left = 22
      Top = 492
      Width = 105
      Height = 15
      Caption = 'Special Instructions:'
    end
    object Label2: TLabel
      Left = 370
      Top = 262
      Width = 97
      Height = 15
      Caption = 'Request Approved'
    end
    object Label3: TLabel
      Left = 436
      Top = 132
      Width = 31
      Height = 15
      Caption = 'Driver'
    end
    object cxLabel1: TcxLabel
      Left = 53
      Top = 25
      Caption = 'Job #'
      ParentColor = False
      Style.Color = clBtnFace
      TabOrder = 0
      Transparent = True
    end
    object cxLabel2: TcxLabel
      Left = 199
      Top = 25
      Caption = 'Part'
      TabOrder = 1
    end
    object edtReJobNum: TcxDBTextEdit
      Left = 91
      Top = 22
      TabStop = False
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 75
    end
    object edtRePart: TcxDBTextEdit
      Left = 244
      Top = 23
      TabStop = False
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 57
    end
    object edtREStreetNum: TcxDBTextEdit
      Left = 91
      Top = 50
      DataBinding.DataField = 'Street_Num'
      DataBinding.DataSource = dsReinstate
      Properties.Alignment.Horz = taCenter
      TabOrder = 4
      Width = 210
    end
    object edtREStreetName: TcxDBTextEdit
      Left = 91
      Top = 79
      DataBinding.DataField = 'Street_Name'
      DataBinding.DataSource = dsReinstate
      Properties.Alignment.Horz = taCenter
      TabOrder = 5
      Width = 210
    end
    object edtREJobLocation: TcxDBTextEdit
      Left = 91
      Top = 108
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsReinstate
      Properties.Alignment.Horz = taCenter
      TabOrder = 6
      Width = 210
    end
    object mREComments_Del: TcxDBMemo
      Left = 91
      Top = 137
      DataBinding.DataField = 'Delivery_Comments'
      DataBinding.DataSource = dsReinstate
      Properties.Alignment = taLeftJustify
      TabOrder = 7
      Height = 52
      Width = 210
    end
    object mREComments_Inst: TcxDBMemo
      Left = 91
      Top = 195
      DataBinding.DataField = 'InstallComments'
      DataBinding.DataSource = dsReinstate
      Properties.Alignment = taLeftJustify
      TabOrder = 8
      Height = 57
      Width = 210
    end
    object edtRELFSizeFinal: TcxDBTextEdit
      Left = 415
      Top = 22
      DataBinding.DataField = 'LF_Size_Final'
      DataBinding.DataSource = dsReinstate
      Properties.Alignment.Horz = taCenter
      TabOrder = 9
      Width = 36
    end
    object edtRERegion: TcxDBTextEdit
      Left = 544
      Top = 24
      DataBinding.DataField = 'Region'
      DataBinding.DataSource = dsReinstate
      Properties.Alignment.Horz = taCenter
      TabOrder = 10
      Width = 29
    end
    object edtREPlannedShip: TcxDBDateEdit
      Left = 473
      Top = 50
      DataBinding.DataField = 'Committed_Delivery_Date'
      DataBinding.DataSource = dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.ShowTime = False
      TabOrder = 11
      Width = 100
    end
    object edtREPlannedInstall: TcxDBDateEdit
      Left = 473
      Top = 76
      DataBinding.DataField = 'Planned_Install_Date'
      DataBinding.DataSource = dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.ShowTime = False
      TabOrder = 12
      Width = 100
    end
    object edtREInstallCrew: TcxDBTextEdit
      Left = 473
      Top = 102
      DataBinding.DataField = 'InstallCrew'
      DataBinding.DataSource = dsReinstate
      Properties.Alignment.Horz = taCenter
      TabOrder = 13
      Width = 100
    end
    object edtREDriver: TcxDBTextEdit
      Left = 473
      Top = 128
      DataBinding.DataField = 'Driver'
      DataBinding.DataSource = dsReinstate
      Properties.Alignment.Horz = taCenter
      TabOrder = 14
      Width = 100
    end
    object edtREProjectSuper: TcxDBTextEdit
      Left = 473
      Top = 154
      DataBinding.DataField = 'ProjectSuper'
      DataBinding.DataSource = dsReinstate
      Properties.Alignment.Horz = taCenter
      TabOrder = 15
      Width = 100
    end
    object edtREOfficePhone: TcxDBTextEdit
      Left = 473
      Top = 180
      DataBinding.DataField = 'OfficePhone'
      DataBinding.DataSource = dsReinstate
      Properties.Alignment.Horz = taCenter
      TabOrder = 16
      Width = 100
    end
    object edtRECellPhone: TcxDBTextEdit
      Left = 473
      Top = 206
      DataBinding.DataField = 'CellPhone'
      DataBinding.DataSource = dsReinstate
      Properties.Alignment.Horz = taCenter
      TabOrder = 17
      Width = 100
    end
    object edtBalanceDue: TcxDBTextEdit
      Left = 473
      Top = 232
      DataBinding.DataField = 'Balance_Due'
      DataBinding.DataSource = dsReinstate
      Properties.Alignment.Horz = taCenter
      TabOrder = 18
      Width = 100
    end
    object edtRequestApproved: TcxDBDateEdit
      Left = 473
      Top = 258
      DataBinding.DataField = 'ScheduleRequestApproved'
      DataBinding.DataSource = dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.ShowTime = False
      TabOrder = 19
      Width = 100
    end
    object cbServices: TcxDBComboBox
      Left = 133
      Top = 258
      DataBinding.DataField = 'Services'
      DataBinding.DataSource = dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.Items.Strings = (
        'Delivery/Install'
        'Delivery Only'
        'Install Only')
      TabOrder = 20
      Width = 135
    end
    object cxWithMainJob: TcxDBCheckBox
      Left = 114
      Top = 297
      Caption = 'With Main Job'
      DataBinding.DataField = 'DeliverWithMainJob'
      DataBinding.DataSource = dsReinstate
      Enabled = False
      Properties.DisplayGrayed = 'False'
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 21
    end
    object cxAnotherJob: TcxDBCheckBox
      Left = 114
      Top = 319
      Caption = 'En Route To/From Another Job'
      DataBinding.DataField = 'DeliverEnRoute'
      DataBinding.DataSource = dsReinstate
      Enabled = False
      Properties.DisplayGrayed = 'False'
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 22
    end
    object cxAddOn: TcxDBCheckBox
      Left = 312
      Top = 297
      Caption = 'With Add-On'
      DataBinding.DataField = 'DeliverWithAddOn'
      DataBinding.DataSource = dsReinstate
      Enabled = False
      Properties.DisplayGrayed = 'False'
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 23
    end
    object cxReinstate: TcxDBCheckBox
      Left = 312
      Top = 319
      Caption = 'Reinstate'
      DataBinding.DataField = 'DeliverReinstate'
      DataBinding.DataSource = dsReinstate
      Enabled = False
      Properties.DisplayGrayed = 'False'
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 24
    end
    object edtRequestedDate: TcxDBDateEdit
      Left = 131
      Top = 344
      DataBinding.DataField = 'Requested_Date'
      DataBinding.DataSource = dsReinstate
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 25
      Width = 121
    end
    object edtRequestedTime: TcxDBTextEdit
      Left = 131
      Top = 372
      DataBinding.DataField = 'Requested_Time'
      DataBinding.DataSource = dsReinstate
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 26
      Width = 121
    end
    object edtWorkOrder: TcxDBTextEdit
      Left = 131
      Top = 400
      TabStop = False
      DataBinding.DataField = 'MainWorkOrder'
      DataBinding.DataSource = dsReinstate
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.BorderColor = clBtnShadow
      Style.BorderStyle = ebsUltraFlat
      Style.Color = clBtnFace
      Style.Edges = [bLeft, bTop, bRight, bBottom]
      Style.TextColor = clBtnShadow
      Style.TransparentBorder = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 27
      Width = 121
    end
    object mOtherWorkOrders: TcxDBMemo
      Left = 380
      Top = 392
      DataBinding.DataField = 'ApplicableWorkOrders'
      DataBinding.DataSource = dsReinstate
      Enabled = False
      Properties.Alignment = taLeftJustify
      StyleDisabled.TextColor = clWindowText
      TabOrder = 28
      Height = 80
      Width = 193
    end
    object cxDelivery: TcxDBCheckBox
      Left = 119
      Top = 434
      Caption = 'Delivery'
      DataBinding.DataField = 'DeliveredByDelivery'
      DataBinding.DataSource = dsReinstate
      Enabled = False
      Properties.DisplayGrayed = 'False'
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 29
    end
    object cxSupervisor: TcxDBCheckBox
      Left = 119
      Top = 457
      Caption = 'Supervisor'
      DataBinding.DataField = 'DeliveredBySupervisor'
      DataBinding.DataSource = dsReinstate
      Enabled = False
      Properties.DisplayGrayed = 'False'
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      StyleDisabled.TextColor = clWindowText
      TabOrder = 30
    end
    object mSpecialInstructions: TcxDBMemo
      Left = 133
      Top = 488
      DataBinding.DataField = 'Special_Instructions'
      DataBinding.DataSource = dsReinstate
      Enabled = False
      Properties.Alignment = taLeftJustify
      StyleDisabled.TextColor = clWindowText
      TabOrder = 31
      Height = 53
      Width = 438
    end
    object edtREShipped: TcxDBDateEdit
      Left = 473
      Top = 547
      DataBinding.DataField = 'Closed_by_Delivery'
      DataBinding.DataSource = dsReinstate
      Properties.Alignment.Horz = taCenter
      TabOrder = 32
      Width = 100
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 743
    Width = 632
    Height = 145
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Truck Schedule'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    ExplicitWidth = 508
    ExplicitHeight = 161
    object lblShift: TLabel
      Left = 25
      Top = 30
      Width = 24
      Height = 15
      Caption = 'Shift'
    end
    object lblRoute: TLabel
      Left = 18
      Top = 57
      Width = 31
      Height = 15
      Caption = 'Route'
    end
    object lblStop: TLabel
      Left = 25
      Top = 85
      Width = 24
      Height = 15
      Caption = 'Stop'
    end
    object lblVehicle: TLabel
      Left = 12
      Top = 112
      Width = 37
      Height = 15
      Caption = 'Vehicle'
    end
    object lblDriver: TLabel
      Left = 227
      Top = 30
      Width = 31
      Height = 15
      Caption = 'Driver'
    end
    object lblHelper1: TLabel
      Left = 214
      Top = 57
      Width = 44
      Height = 15
      Caption = 'Helper 1'
    end
    object lblHelper2: TLabel
      Left = 214
      Top = 85
      Width = 44
      Height = 15
      Caption = 'Helper 2'
    end
    object lblDepartTime: TLabel
      Left = 402
      Top = 30
      Width = 65
      Height = 15
      Caption = 'Depart Time'
    end
    object lblOnsiteTime: TLabel
      Left = 403
      Top = 58
      Width = 64
      Height = 15
      Caption = 'Onsite Time'
    end
    object Label11: TLabel
      Left = 224
      Top = 112
      Width = 34
      Height = 15
      Caption = 'C.O.D.'
    end
    object Label8: TLabel
      Left = 434
      Top = 85
      Width = 33
      Height = 15
      Caption = 'Lunch'
    end
    object Label15: TLabel
      Left = 415
      Top = 112
      Width = 52
      Height = 15
      Caption = 'Departure'
    end
    object edtShift: TcxDBComboBox
      Left = 55
      Top = 26
      DataBinding.DataField = 'tr_Shift'
      DataBinding.DataSource = dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'AM'
        'PM')
      TabOrder = 0
      Width = 100
    end
    object edtRoute: TcxDBComboBox
      Left = 55
      Top = 53
      DataBinding.DataField = 'tr_Route'
      DataBinding.DataSource = dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        '1'
        '2'
        '3'
        '4'
        '5')
      TabOrder = 1
      Width = 100
    end
    object edtStop: TcxDBComboBox
      Left = 55
      Top = 81
      DataBinding.DataField = 'tr_Stop'
      DataBinding.DataSource = dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        '1'
        '2'
        '3'
        '4'
        '5')
      TabOrder = 2
      Width = 100
    end
    object edtVehicle: TcxDBComboBox
      Left = 55
      Top = 109
      DataBinding.DataField = 'tr_Truck'
      DataBinding.DataSource = dsReinstate
      Properties.Alignment.Horz = taCenter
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
    object edtDepartTime: TcxDBTimeEdit
      Left = 473
      Top = 26
      DataBinding.DataField = 'tr_DepartureTime'
      DataBinding.DataSource = dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.Use24HourFormat = False
      TabOrder = 8
      Width = 100
    end
    object edtOnsiteTime: TcxDBTimeEdit
      Left = 473
      Top = 53
      DataBinding.DataField = 'tr_OnsiteTime'
      DataBinding.DataSource = dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.Use24HourFormat = False
      TabOrder = 9
      Width = 100
    end
    object edtCOD: TcxDBCurrencyEdit
      Left = 264
      Top = 109
      DataBinding.DataField = 'tr_CKatDel'
      DataBinding.DataSource = dsReinstate
      Properties.Alignment.Horz = taCenter
      TabOrder = 7
      Width = 105
    end
    object edtLunchTime: TcxDBTimeEdit
      Left = 473
      Top = 81
      DataBinding.DataField = 'LunchTime'
      DataBinding.DataSource = dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.Use24HourFormat = False
      TabOrder = 10
      Width = 100
    end
    object edtLeaveJobTime: TcxDBTimeEdit
      Left = 473
      Top = 109
      DataBinding.DataField = 'LeaveJobTime'
      DataBinding.DataSource = dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.Use24HourFormat = False
      TabOrder = 11
      Width = 100
    end
    object cbtrDriver: TcxDBLookupComboBox
      Left = 264
      Top = 26
      DataBinding.DataField = 'tr_Driver'
      DataBinding.DataSource = dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'EmployeeName'
      Properties.ListColumns = <
        item
          FieldName = 'EmployeeName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsDrivers
      TabOrder = 4
      Width = 105
    end
    object cbtrHelper1: TcxDBLookupComboBox
      Left = 264
      Top = 53
      DataBinding.DataField = 'tr_Helper1'
      DataBinding.DataSource = dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'EmployeeName'
      Properties.ListColumns = <
        item
          FieldName = 'EmployeeName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsHelpers
      TabOrder = 5
      Width = 105
    end
    object cbtrHelper2: TcxDBLookupComboBox
      Left = 264
      Top = 81
      DataBinding.DataField = 'tr_Helper2'
      DataBinding.DataSource = dsReinstate
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'EmployeeName'
      Properties.ListColumns = <
        item
          FieldName = 'EmployeeName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsHelpers
      TabOrder = 6
      Width = 105
    end
  end
  object spUpdateDaysBetweenStart: TADOStoredProc
    Connection = dmDeliverySchedule.dbMPCS
    ProcedureName = 'spUpdateDaysBetweenStart;1'
    Parameters = <>
    Prepared = True
    Left = 496
    Top = 472
  end
  object spUpdateWODeliveryStages: TADOStoredProc
    Connection = dmDeliverySchedule.dbMPCS
    ProcedureName = 'spUpdateWODeliveryStages;1'
    Parameters = <>
    Prepared = True
    Left = 468
    Top = 472
  end
  object qryJobInfo: TADODataSet
    Connection = dmDeliverySchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',C.Name'#13#10#9',JD.Job_Name'#13#10#9 +
      ',JD.Job_Location'#13#10#9',JD.Sales_Initial'#13#10#9',JD.LF_Size_Final'#13#10#9',JD.C' +
      'ommitted_Delivery_Date'#13#10#9',JD.Planned_Install_Date'#13#10'FROM PCJobDat' +
      'a JD'#13#10#9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'#13#10'W' +
      'HERE JD.ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 296
    Top = 85
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 328
    Top = 85
  end
  object datReinstate: TADODataSet
    Connection = dmDeliverySchedule.dbMPCS
    CursorType = ctStatic
    BeforePost = datReinstateBeforePost
    CommandText = 'SELECT *'#13#10'FROM Reinstates'#13#10'WHERE ID = :ReinstateID'
    Parameters = <
      item
        Name = 'ReinstateID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 1000000c
      end>
    Left = 160
    Top = 309
  end
  object dsReinstate: TDataSource
    DataSet = datReinstate
    Left = 184
    Top = 309
  end
  object ActionList1: TActionList
    Images = dmDeliverySchedule.imgButtons
    OnUpdate = ActionList1Update
    Left = 392
    Top = 3
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      OnExecute = acCancelExecute
    end
  end
  object qryDrivers: TADODataSet
    Connection = dmDeliverySchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT EmployeeName '#13#10'FROM Install_Employees '#13#10'WHERE Title = '#39'Dr' +
      'iver'#39#13#10'ORDER BY EmployeeName'
    Parameters = <>
    Left = 336
    Top = 597
  end
  object dsDrivers: TDataSource
    DataSet = qryDrivers
    Left = 336
    Top = 645
  end
  object qryHelpers: TADODataSet
    Connection = dmDeliverySchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT EmployeeName '#13#10'FROM Install_Employees '#13#10'WHERE Title = '#39'He' +
      'lper'#39' '#13#10'ORDER BY EmployeeName'
    Parameters = <>
    Left = 272
    Top = 597
  end
  object dsHelpers: TDataSource
    DataSet = qryHelpers
    Left = 304
    Top = 597
  end
end
