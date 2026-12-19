object frmWorkorderDEF: TfrmWorkorderDEF
  Left = 0
  Top = 0
  Caption = 'Workorder Data Entry'
  ClientHeight = 881
  ClientWidth = 1319
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1319
    Height = 57
    Align = alTop
    TabOrder = 0
    object tbButtons: TToolBar
      Left = 1
      Top = 1
      Width = 626
      Height = 55
      Align = alLeft
      AutoSize = True
      ButtonHeight = 52
      ButtonWidth = 39
      Caption = 'tbButtons'
      Images = dmWorkorder.imgList
      ShowCaptions = True
      TabOrder = 0
      object btnSave: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 39
        Top = 0
        Action = acCancel
      end
      object ToolButton2: TToolButton
        Left = 78
        Top = 0
        Width = 8
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnPrint: TToolButton
        Left = 86
        Top = 0
        Hint = 'Print'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        OnClick = btnPrintClick
      end
      object btnPrintWO: TToolButton
        Left = 125
        Top = 0
        Hint = 'Print Work Order Form'
        ImageIndex = 29
        ParentShowHint = False
        ShowHint = True
        OnClick = btnPrintWOClick
      end
      object btnShowWOForm: TToolButton
        Left = 164
        Top = 0
        Hint = 'Show Workorder Form'
        ImageIndex = 16
        ParentShowHint = False
        ShowHint = True
        OnClick = btnShowWOFormClick
      end
      object ToolButton4: TToolButton
        Left = 203
        Top = 0
        Width = 8
        ImageIndex = 17
        Style = tbsSeparator
      end
      object btnWOErrors: TToolButton
        Left = 211
        Top = 0
        Hint = 'WO Errors'
        Margins.Left = 1
        Margins.Top = 1
        Margins.Right = 1
        Margins.Bottom = 1
        Caption = '(0)'
        ImageIndex = 19
        ParentShowHint = False
        ShowHint = True
        Style = tbsTextButton
        OnClick = btnWOErrorsClick
      end
      object ToolButton5: TToolButton
        Left = 250
        Top = 0
        Width = 8
        ImageIndex = 20
        Style = tbsSeparator
      end
      object btnUpLoad: TToolButton
        Left = 258
        Top = 0
        Hint = 'Upload Pictures'
        ImageIndex = 17
        ParentShowHint = False
        ShowHint = True
        OnClick = btnUpLoadClick
      end
      object btnViewPictures: TToolButton
        Left = 297
        Top = 0
        Hint = 'View Pictures'
        ImageIndex = 23
        ParentShowHint = False
        ShowHint = True
        OnClick = btnViewPicturesClick
      end
      object ToolButton6: TToolButton
        Left = 336
        Top = 0
        Width = 8
        ImageIndex = 24
        Style = tbsSeparator
      end
      object btnContacts: TToolButton
        Left = 344
        Top = 0
        Hint = 'View Job Contacts'
        ImageIndex = 26
        ParentShowHint = False
        ShowHint = True
        OnClick = btnContactsClick
      end
      object ToolButton7: TToolButton
        Left = 383
        Top = 0
        Width = 8
        ImageIndex = 27
        Style = tbsSeparator
      end
      object btnRequestSchedule: TToolButton
        Left = 391
        Top = 0
        Hint = 'Request to Schedule'
        ImageIndex = 27
        ParentShowHint = False
        ShowHint = True
        OnClick = btnRequestScheduleClick
      end
      object ToolButton8: TToolButton
        Left = 430
        Top = 0
        Width = 8
        ImageIndex = 28
        Style = tbsSeparator
      end
      object btnUpdateFollowUps: TToolButton
        Left = 438
        Top = 0
        Hint = 'Update Follow-Ups'
        ImageIndex = 11
        ParentShowHint = False
        ShowHint = True
        OnClick = btnUpdateFollowUpsClick
      end
      object ToolButton12: TToolButton
        Left = 477
        Top = 0
        Width = 8
        ImageIndex = 33
        Style = tbsSeparator
      end
      object btnAddMTO: TToolButton
        Left = 485
        Top = 0
        Hint = 'Add MTO'
        ImageIndex = 36
        ParentShowHint = False
        ShowHint = True
        OnClick = btnAddMTOClick
      end
      object ToolButton9: TToolButton
        Left = 524
        Top = 0
        Width = 8
        ImageIndex = 37
        Style = tbsSeparator
      end
      object btnCommitedShipDate: TToolButton
        Left = 532
        Top = 0
        Hint = 'Commited Ship Date'
        ImageIndex = 33
        ParentShowHint = False
        ShowHint = True
        OnClick = btnCommitedShipDateClick
      end
      object ToolButton10: TToolButton
        Left = 571
        Top = 0
        Width = 8
        ImageIndex = 34
        Style = tbsSeparator
      end
      object btnAdmin: TToolButton
        Left = 579
        Top = 0
        Hint = 'Enable Stages Complete and Finalized'
        ImageIndex = 31
        Style = tbsCheck
        OnClick = btnAdminClick
      end
      object ToolButton11: TToolButton
        Left = 618
        Top = 0
        Width = 8
        ImageIndex = 32
        Style = tbsSeparator
      end
    end
    object btnBillInfo: TButton
      Left = 846
      Top = 16
      Width = 129
      Height = 25
      Caption = 'Billable Information'
      Enabled = False
      TabOrder = 1
      OnClick = btnBillInfoClick
    end
    object btnFieldCalendar: TButton
      Left = 1181
      Top = 17
      Width = 115
      Height = 25
      Caption = 'Field Tech. Calendar'
      TabOrder = 2
      OnClick = btnFieldCalendarClick
    end
    object btnCancelWO: TButton
      Left = 672
      Top = 16
      Width = 113
      Height = 25
      Caption = 'Cancel Workorder'
      TabOrder = 3
      OnClick = btnCancelWOClick
    end
  end
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 57
    Width = 1319
    Height = 105
    Align = alTop
    Buttons = []
    Caption = 'Job Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -12
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object lblWoNumber: TcxLabel
      Left = 6
      Top = 24
      Caption = 'Workorder #'
      TabOrder = 0
    end
    object lblContractor: TcxLabel
      Left = 16
      Top = 48
      Caption = 'Contractor'
      TabOrder = 1
    end
    object edWoNumber: TcxDBTextEdit
      Left = 74
      Top = 23
      DataBinding.DataField = 'wonum'
      DataBinding.DataSource = dsWorkOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 50
    end
    object edContractor: TcxDBTextEdit
      Left = 74
      Top = 47
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 230
    end
    object lblJobNumber: TcxLabel
      Left = 130
      Top = 24
      Caption = 'Job #'
      TabOrder = 4
    end
    object edJobNumber: TcxDBTextEdit
      Left = 167
      Top = 23
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 50
    end
    object lblPart: TcxLabel
      Left = 223
      Top = 24
      Caption = 'Part'
      TabOrder = 9
    end
    object lblBuyer: TcxLabel
      Left = 344
      Top = 24
      Caption = 'Buyer'
      TabOrder = 10
    end
    object edBuyer: TcxDBTextEdit
      Left = 382
      Top = 23
      DataBinding.DataField = 'Buyer'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 230
    end
    object lblOwner: TcxLabel
      Left = 340
      Top = 49
      Caption = 'Owner'
      TabOrder = 12
    end
    object edOwner: TcxDBTextEdit
      Left = 382
      Top = 48
      DataBinding.DataField = 'Owner'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 13
      Width = 230
    end
    object lblJobName: TcxLabel
      Left = 17
      Top = 73
      Caption = 'Job Name'
      TabOrder = 14
    end
    object edJobName: TcxDBTextEdit
      Left = 74
      Top = 72
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      Width = 230
    end
    object lblJobLocation: TcxLabel
      Left = 316
      Top = 75
      Caption = 'Job Location'
      TabOrder = 16
    end
    object lblStreetNum: TcxLabel
      Left = 669
      Top = 24
      Caption = 'Street #'
      TabOrder = 17
    end
    object edStreetNum: TcxDBTextEdit
      Left = 716
      Top = 23
      DataBinding.DataField = 'Street_Num'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 18
      Width = 50
    end
    object edSuitePOBox: TcxDBTextEdit
      Left = 783
      Top = 23
      DataBinding.DataField = 'SuitePOBox'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 19
      Width = 40
    end
    object cxLabel1: TcxLabel
      Left = 831
      Top = 24
      Caption = 'Lot #'
      TabOrder = 20
    end
    object edLotNum: TcxDBTextEdit
      Left = 862
      Top = 23
      DataBinding.DataField = 'Lot_Num'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 21
      Width = 40
    end
    object lblStreetAddress: TcxLabel
      Left = 650
      Top = 49
      Caption = 'Street Name'
      TabOrder = 22
    end
    object edStreetName: TcxDBTextEdit
      Left = 716
      Top = 48
      DataBinding.DataField = 'Street_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 23
      Width = 186
    end
    object cxLabel2: TcxLabel
      Left = 1117
      Top = 24
      Caption = 'Delivery Complete'
      TabOrder = 24
    end
    object edClosedByDel: TcxDBDateEdit
      Left = 1214
      Top = 23
      DataBinding.DataField = 'Closed_by_Delivery'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 25
      Width = 75
    end
    object cxLabel3: TcxLabel
      Left = 1124
      Top = 48
      Caption = 'Install Scorecard'
      TabOrder = 26
    end
    object edInstallScorecardDate: TcxDBDateEdit
      Left = 1214
      Top = 47
      DataBinding.DataField = 'InstallScorecardDate'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 27
      Width = 75
    end
    object cxLabel4: TcxLabel
      Left = 1148
      Top = 73
      Caption = 'PL Complete'
      TabOrder = 28
    end
    object edPLComp: TcxDBDateEdit
      Left = 1214
      Top = 72
      DataBinding.DataField = 'Punch_Mfg_CompleteDate'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 29
      Width = 75
    end
    object lblLotNumber: TcxLabel
      Left = 771
      Top = 24
      Caption = '#'
      TabOrder = 30
    end
    object edtJobLocation: TcxDBTextEdit
      Left = 382
      Top = 72
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 31
      Width = 230
    end
    object edtPart: TcxDBTextEdit
      Left = 251
      Top = 23
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 51
    end
    object edtJobNum: TcxTextEdit
      Left = 163
      Top = 23
      TabOrder = 7
      OnEnter = edtJobNumEnter
      OnExit = edtJobNumExit
      OnKeyDown = edtJobNumKeyDown
      Width = 54
    end
    object cbPart: TcxComboBox
      Left = 249
      Top = 23
      Properties.OnChange = cbPartPropertiesCloseUp
      Properties.OnCloseUp = cbPartPropertiesCloseUp
      TabOrder = 8
      OnExit = cbPartPropertiesCloseUp
      Width = 54
    end
    object edtDoorOrderDate: TcxDBDateEdit
      Left = 1028
      Top = 23
      DataBinding.DataField = 'Doors_Needed'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 32
      Width = 75
    end
    object edtMfgStart: TcxDBDateEdit
      Left = 1028
      Top = 47
      DataBinding.DataField = 'Mfg_Start'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 33
      Width = 75
    end
    object edtCommittedDelv: TcxDBDateEdit
      Left = 1028
      Top = 72
      DataBinding.DataField = 'Committed_Delivery_Date'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 34
      Width = 75
    end
    object cxLabel21: TcxLabel
      Left = 938
      Top = 24
      Caption = 'Door Order Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 35
      AnchorX = 1022
    end
    object cxLabel22: TcxLabel
      Left = 973
      Top = 48
      Caption = 'Mfg Start'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 36
      AnchorX = 1022
    end
    object cxLabel23: TcxLabel
      Left = 902
      Top = 73
      Caption = 'Committed Delivery Date'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 37
      AnchorX = 1025
    end
    object cxLabel24: TcxLabel
      Left = 641
      Top = 75
      Caption = 'Appliance Sched Install'
      TabOrder = 38
    end
    object edtInstallCompleteDate: TcxDBDateEdit
      Left = 761
      Top = 72
      DataBinding.DataField = 'InstallCompleteDate'
      DataBinding.DataSource = dsApplianceInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yyyy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 39
      Width = 121
    end
  end
  object pnlRequest: TJvCaptionPanel
    Left = 0
    Top = 162
    Width = 1319
    Height = 165
    Align = alTop
    Buttons = []
    Caption = 'Stage 1 - Customer Requests'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -12
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object lblJobDelay: TLabel
      Left = 298
      Top = 25
      Width = 80
      Height = 13
      Caption = 'Cause Job Delay'
    end
    object Label2: TLabel
      Left = 446
      Top = 25
      Width = 32
      Height = 13
      Caption = 'Billable'
    end
    object lblRequestCause: TLabel
      Left = 305
      Top = 52
      Width = 73
      Height = 13
      Caption = 'Request Cause'
    end
    object lblDiscussed: TLabel
      Left = 290
      Top = 79
      Width = 88
      Height = 13
      Caption = 'Solution Discussed'
    end
    object lblCustApproved: TLabel
      Left = 282
      Top = 106
      Width = 96
      Height = 13
      Caption = 'Customer Approved'
    end
    object Label3: TLabel
      Left = 283
      Top = 133
      Width = 95
      Height = 13
      Caption = 'Requested Logistics'
    end
    object lblOneComplete: TLabel
      Left = 1127
      Top = 133
      Width = 85
      Height = 13
      Caption = 'Stage 1 Complete'
    end
    object grdRequests: TcxGrid
      Left = 549
      Top = 29
      Width = 564
      Height = 127
      TabOrder = 0
      OnEnter = grdRequestsEnter
      object tvRequests: TcxGridDBTableView
        OnKeyDown = tvRequestsKeyDown
        OnEditing = tvRequestsEditing
        OnEditKeyDown = tvRequestsEditKeyDown
        DataController.DataSource = dsWORequests
        DataController.KeyFieldNames = 'ID'
        NewItemRow.InfoText = 'Click here to add new Request'
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsData.Deleting = False
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmWorkorder.styOdd
        OnColumnHeaderClick = tvRequestsColumnHeaderClick
        OnCustomDrawColumnHeader = tvRequestsCustomDrawColumnHeader
        object tvRequestsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvRequestsJobID: TcxGridDBColumn
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvRequestswonum: TcxGridDBColumn
          DataBinding.FieldName = 'wonum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvRequestsType: TcxGridDBColumn
          Caption = 'Request Type'
          DataBinding.FieldName = 'Type'
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Items.Strings = (
            'Detail Package'
            'Extra Material'
            'Measure'
            'P/U Material'
            'Remake'
            'Repair'
            'Sales Request'
            'Pricing')
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvRequestsComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 330
        end
        object tvRequestsRoom_Num: TcxGridDBColumn
          Caption = 'Room #'
          DataBinding.FieldName = 'Room_Num'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvRequestsCab_Num: TcxGridDBColumn
          Caption = 'Cab #'
          DataBinding.FieldName = 'Cab_Num'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
      end
      object lvRequests: TcxGridLevel
        GridView = tvRequests
      end
    end
    object lblRegion: TcxLabel
      Left = 69
      Top = 24
      Caption = 'Region'
      TabOrder = 1
    end
    object cbRegion: TcxDBComboBox
      Left = 109
      Top = 22
      DataBinding.DataField = 'woRegion'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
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
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 50
    end
    object lblWorkorderClass: TcxLabel
      Left = 172
      Top = 24
      Caption = 'Class'
      TabOrder = 3
    end
    object cbWorkorderClass: TcxDBComboBox
      Left = 207
      Top = 22
      DataBinding.DataField = 'woclass'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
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
      Properties.OnCloseUp = cbWorkorderClassPropertiesCloseUp
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 76
    end
    object lblWhoRequested: TcxLabel
      Left = 34
      Top = 50
      Caption = 'Contact Name'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 5
      Width = 72
      AnchorX = 106
    end
    object edWhoRequested: TcxDBTextEdit
      Left = 109
      Top = 49
      DataBinding.DataField = 'Who_Requested'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 100
    end
    object cxLabel5: TcxLabel
      Left = 31
      Top = 77
      Caption = 'Contact Phone'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 7
      Width = 75
      AnchorX = 106
    end
    object edWhoRequestedPhone: TcxDBTextEdit
      Left = 109
      Top = 76
      DataBinding.DataField = 'Who_Requested_Phone'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 100
    end
    object lblProblemArises: TcxLabel
      Left = 7
      Top = 104
      Caption = 'Initial Request Date'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 9
      Width = 99
      AnchorX = 106
    end
    object edProblemArises: TcxDBDateEdit
      Left = 109
      Top = 103
      DataBinding.DataField = 'Problem_Arrises'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 100
    end
    object lblRequestTurnedIn: TcxLabel
      Left = 12
      Top = 131
      Caption = 'Request Turned In'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 11
      Width = 94
      AnchorX = 106
    end
    object edRequestTurnedIn: TcxDBDateEdit
      Left = 109
      Top = 130
      DataBinding.DataField = 'Request_Turned_In'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 100
    end
    object cbCauseJobDelay: TcxDBComboBox
      Left = 383
      Top = 22
      DataBinding.DataField = 'Cause_Job_Delay'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Yes'
        'No')
      StyleDisabled.TextColor = clWindowText
      TabOrder = 13
      Width = 50
    end
    object cbBillable: TcxDBComboBox
      Left = 483
      Top = 22
      DataBinding.DataField = 'Cust_Request_Billable'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Yes'
        'No')
      StyleDisabled.TextColor = clWindowText
      TabOrder = 14
      Width = 50
    end
    object cbRequestCause: TcxDBComboBox
      Left = 383
      Top = 49
      DataBinding.DataField = 'Request_Cause'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Company Error'
        'Customer Error'
        'Customer Change'
        'Disagreement'
        'Add-on')
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      Width = 100
    end
    object dbSolutionDiscussed: TcxDBDateEdit
      Left = 383
      Top = 76
      DataBinding.DataField = 'Solution_Discussed'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 16
      Width = 100
    end
    object dbCustomerApproved: TcxDBDateEdit
      Left = 383
      Top = 103
      DataBinding.DataField = 'Customer_Approved'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 17
      Width = 100
    end
    object cbLogistics: TcxDBComboBox
      Left = 383
      Top = 130
      DataBinding.DataField = 'Cust_Request_Logistics'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Delivery Only'
        'Install Only'
        'Delivery/Install'
        'To Salesperson'
        'To Supervisor'
        'Customer Service'
        'Ship via Mail'
        'Will Call')
      StyleDisabled.TextColor = clWindowText
      TabOrder = 18
      Width = 100
    end
    object cxLabel6: TcxLabel
      Left = 1141
      Top = 23
      Caption = 'Finalized Date'
      TabOrder = 19
    end
    object dbFinalized: TcxDBDateEdit
      Left = 1218
      Top = 22
      DataBinding.DataField = 'woFinalizedDate'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 20
      Width = 75
    end
    object cxLabel8: TcxLabel
      Left = 1127
      Top = 50
      Caption = 'Finalized Amount'
      TabOrder = 21
    end
    object edFinalized: TcxDBCurrencyEdit
      Left = 1218
      Top = 49
      DataBinding.DataField = 'woFinalizedAmount'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = '$,0;($,0)'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 22
      Width = 75
    end
    object cxLabel9: TcxLabel
      Left = 1119
      Top = 77
      Caption = 'Payment Received'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 23
      Width = 93
      AnchorX = 1212
    end
    object dbPayReceived: TcxDBDateEdit
      Left = 1218
      Top = 76
      DataBinding.DataField = 'woPaymentReceived'
      DataBinding.DataSource = dsWorkOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 24
      Width = 75
    end
    object cxLabel7: TcxLabel
      Left = 1150
      Top = 104
      Caption = 'Cancel Date'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 25
      Visible = False
      Width = 62
      AnchorX = 1212
    end
    object edworkorderCancelDate: TcxDBDateEdit
      Left = 1218
      Top = 103
      DataBinding.DataField = 'woCancel'
      DataBinding.DataSource = dsWorkOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 26
      Visible = False
      Width = 75
    end
    object dbStage1Complete: TcxDBDateEdit
      Left = 1218
      Top = 130
      DataBinding.DataField = 'Stage_1_Complete_DT'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 27
      OnEnter = dbStage1CompleteEnter
      Width = 75
    end
  end
  object pnlProcessing: TJvCaptionPanel
    Left = 0
    Top = 327
    Width = 1319
    Height = 266
    Align = alTop
    Buttons = []
    Caption = 'Stage 2 - Processing'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -12
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object Label4: TLabel
      Left = 1102
      Top = 48
      Width = 85
      Height = 13
      Alignment = taRightJustify
      Caption = 'Stage 2 Complete'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblComments: TcxLabel
      Left = 52
      Top = 23
      Caption = 'Comments'
      TabOrder = 0
    end
    object memComments: TcxDBMemo
      Left = 109
      Top = 22
      DataBinding.DataField = 'wocomments'
      DataBinding.DataSource = dsWorkOrder
      Properties.ScrollBars = ssVertical
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Height = 48
      Width = 192
    end
    object cxLabel11: TcxLabel
      Left = 339
      Top = 24
      Caption = 'Reason'
      TabOrder = 2
    end
    object memReason: TcxDBMemo
      Left = 382
      Top = 23
      DataBinding.DataField = 'woreasons'
      DataBinding.DataSource = dsWorkOrder
      Properties.ScrollBars = ssVertical
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Height = 47
      Width = 210
    end
    object lblWorkorderWritten: TcxLabel
      Left = 814
      Top = 23
      Caption = 'WO Written'
      TabOrder = 4
    end
    object edWorkorderWritten: TcxDBDateEdit
      Left = 881
      Top = 22
      DataBinding.DataField = 'WorkOrder_Written'
      DataBinding.DataSource = dsWorkOrder
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.Kind = ckDateTime
      Properties.OnChange = edWorkorderWrittenPropertiesChange
      Style.Color = 11777023
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 159
    end
    object edPartsNeededHeader: TcxDBTextEdit
      Left = 630
      Top = 45
      DataBinding.DataField = 'woPartsNeededHeader'
      DataBinding.DataSource = dsWorkOrder
      ParentFont = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 410
    end
    object cxLabel10: TcxLabel
      Left = 1076
      Top = 25
      Caption = 'Target Shop Complete'
      Properties.Alignment.Horz = taRightJustify
      Properties.WordWrap = True
      TabOrder = 7
      Width = 111
      AnchorX = 1187
    end
    object edTargetedShopComplete: TcxDBDateEdit
      Left = 1193
      Top = 22
      DataBinding.DataField = 'woTargetedShopComplete'
      DataBinding.DataSource = dsWorkOrder
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Style.Color = clWindow
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 100
    end
    object dbStage2Complete: TcxDBDateEdit
      Left = 1193
      Top = 45
      DataBinding.DataField = 'Stage_2_Complete_DT'
      DataBinding.DataSource = dsWorkOrder
      Properties.DateButtons = [btnClear, btnToday]
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 100
    end
    object grdInstructions: TcxGrid
      Left = 1
      Top = 77
      Width = 1311
      Height = 182
      Align = alBottom
      TabOrder = 10
      OnEnter = grdInstructionsEnter
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvInstructions: TcxGridDBTableView
        OnKeyDown = tvRequestsKeyDown
        OnCanFocusRecord = tvInstructionsCanFocusRecord
        OnEditing = tvRequestsEditing
        OnEditKeyDown = tvRequestsEditKeyDown
        DataController.DataSource = dsWOInstructions
        DataController.KeyFieldNames = 'ID'
        NewItemRow.InfoText = 'Click here to add new Parts or Instructions'
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Appending = True
        OptionsData.Deleting = False
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmWorkorder.styOdd
        OnColumnHeaderClick = tvRequestsColumnHeaderClick
        OnCustomDrawColumnHeader = tvRequestsCustomDrawColumnHeader
        object tvInstructionsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvInstructionsJobNum: TcxGridDBColumn
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvInstructionsPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvInstructionswonum: TcxGridDBColumn
          DataBinding.FieldName = 'wonum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvInstructionsType: TcxGridDBColumn
          DataBinding.FieldName = 'Type'
          SortIndex = 0
          SortOrder = soAscending
          Width = 57
        end
        object tvInstructionsQuantity: TcxGridDBColumn
          Caption = 'Qty'
          DataBinding.FieldName = 'Quantity'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 40
        end
        object tvInstructionsCategory: TcxGridDBColumn
          DataBinding.FieldName = 'Category'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsEditList
          Properties.KeyFieldNames = 'Part'
          Properties.ListColumns = <
            item
              FieldName = 'Part'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsCategory
          HeaderAlignmentHorz = taCenter
          Width = 71
        end
        object tvInstructionsParts: TcxGridDBColumn
          DataBinding.FieldName = 'Parts'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          HeaderAlignmentHorz = taCenter
          Width = 270
        end
        object tvInstructionsInstructions: TcxGridDBColumn
          DataBinding.FieldName = 'Instructions'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taLeftJustify
          HeaderAlignmentHorz = taCenter
          Width = 368
        end
        object tvInstructionsWood_Type: TcxGridDBColumn
          Caption = 'Wood Type'
          DataBinding.FieldName = 'Wood_Type'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsEditList
          Properties.KeyFieldNames = 'Wood'
          Properties.ListColumns = <
            item
              FieldName = 'Wood'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsWoodSearch
          HeaderAlignmentHorz = taCenter
          Width = 76
        end
        object tvInstructionsFinish_Type: TcxGridDBColumn
          Caption = 'Finish Type'
          DataBinding.FieldName = 'Finish_Type'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsEditList
          Properties.DropDownRows = 9
          Properties.KeyFieldNames = 'FinishType'
          Properties.ListColumns = <
            item
              FieldName = 'FinishType'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsFinishType
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvInstructionsFinish_Color: TcxGridDBColumn
          Caption = 'Finish Color'
          DataBinding.FieldName = 'Finish_Color'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsEditList
          Properties.KeyFieldNames = 'Finish_Color'
          Properties.ListColumns = <
            item
              FieldName = 'Finish_Color'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsFinishColorSearch
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvInstructionsMfgDate: TcxGridDBColumn
          Caption = 'Mfg Complete'
          DataBinding.FieldName = 'MfgDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvInstructionsFinishDate: TcxGridDBColumn
          Caption = 'Finish Complete'
          DataBinding.FieldName = 'FinishDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvInstructionsLoggedInBy: TcxGridDBColumn
          DataBinding.FieldName = 'LoggedInBy'
          Visible = False
          Width = 75
        end
        object tvInstructionsLoggedInDate: TcxGridDBColumn
          DataBinding.FieldName = 'LoggedInDate'
          Visible = False
          Width = 75
        end
        object tvInstructionsCommitDate: TcxGridDBColumn
          Caption = 'Mfg Commit Date'
          DataBinding.FieldName = 'CommitDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvInstructionsCompletedQty: TcxGridDBColumn
          Caption = 'Completed Qty'
          DataBinding.FieldName = 'CompletedQty'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 69
        end
        object tvInstructionsCompletedDate: TcxGridDBColumn
          Caption = 'Completed Date'
          DataBinding.FieldName = 'CompletedDate'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 67
        end
        object tvInstructionsCompletedBy: TcxGridDBColumn
          Caption = 'Completed By'
          DataBinding.FieldName = 'CompletedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 71
        end
        object tvInstructionsLocationCode: TcxGridDBColumn
          Caption = 'Location Code'
          DataBinding.FieldName = 'LocationCode'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvInstructionsShippedQty: TcxGridDBColumn
          Caption = 'Shipped Qty'
          DataBinding.FieldName = 'ShippedQty'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvInstructionsShippedDate: TcxGridDBColumn
          Caption = 'Shipped Date'
          DataBinding.FieldName = 'ShippedDate'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 67
        end
        object tvInstructionsShippedBy: TcxGridDBColumn
          Caption = 'Shipped By'
          DataBinding.FieldName = 'ShippedBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvInstructionsWOScannedComment: TcxGridDBColumn
          Caption = 'Scanned Comment'
          DataBinding.FieldName = 'WOScannedComment'
          PropertiesClassName = 'TcxBlobEditProperties'
          Properties.BlobEditKind = bekMemo
          Properties.BlobPaintStyle = bpsText
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
      end
      object lvInstructions: TcxGridLevel
        GridView = tvInstructions
      end
    end
    object cxLabel20: TcxLabel
      Left = 630
      Top = 23
      Caption = 'WO Written'
      TabOrder = 11
    end
    object edtWorkOrderWrittenBy: TcxDBTextEdit
      Left = 697
      Top = 22
      TabStop = False
      DataBinding.DataField = 'WorkOrder_Written_By'
      DataBinding.DataSource = dsWorkOrder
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
  end
  object pnlStage345: TPanel
    Left = 0
    Top = 593
    Width = 1319
    Height = 76
    Align = alTop
    TabOrder = 4
    object pnlScoring: TJvCaptionPanel
      Left = 817
      Top = 1
      Width = 501
      Height = 74
      Align = alClient
      Buttons = []
      Caption = 'Stage 5  - Scoring'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -12
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object Label5: TLabel
        Left = 294
        Top = 23
        Width = 74
        Height = 13
        Caption = 'Logged In Date'
      end
      object Label6: TLabel
        Left = 305
        Top = 47
        Width = 63
        Height = 13
        Caption = 'Logged In By'
      end
      object cxLabel16: TcxLabel
        Left = -56
        Top = 21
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
        TabOrder = 0
        Height = 19
        Width = 140
        AnchorX = 84
        AnchorY = 31
      end
      object edApptComplete: TcxDBComboBox
        Left = 88
        Top = 21
        DataBinding.DataField = 'woappt_complete'
        DataBinding.DataSource = dsWorkOrder
        Properties.Items.Strings = (
          'Yes'
          'No')
        Properties.OnCloseUp = edApptCompletePropertiesCloseUp
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        OnEnter = edApptCompleteEnter
        OnExit = edApptCompleteExit
        Width = 50
      end
      object cxLabel18: TcxLabel
        Left = 164
        Top = 22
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
        TabOrder = 2
        Height = 19
        Width = 44
        AnchorX = 208
        AnchorY = 32
      end
      object edOnTime: TcxDBComboBox
        Left = 211
        Top = 20
        DataBinding.DataField = 'woapptontime'
        DataBinding.DataSource = dsWorkOrder
        Properties.Items.Strings = (
          'Yes'
          'No')
        Properties.OnCloseUp = edOnTimePropertiesCloseUp
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        OnExit = edOnTimeExit
        Width = 50
      end
      object cxLabel17: TcxLabel
        Left = 50
        Top = 45
        Caption = 'Appt. Complete Date'
        TabOrder = 4
      end
      object edApptCompDate: TcxDBDateEdit
        Left = 161
        Top = 44
        DataBinding.DataField = 'woappt_completedate'
        DataBinding.DataSource = dsWorkOrder
        Enabled = False
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 100
      end
      object edApptLoggedDate: TcxDBDateEdit
        Left = 374
        Top = 20
        TabStop = False
        DataBinding.DataField = 'woappt_loggedindate'
        DataBinding.DataSource = dsWorkOrder
        Enabled = False
        Properties.Alignment.Horz = taLeftJustify
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Properties.ReadOnly = True
        Style.BorderColor = clBtnShadow
        Style.BorderStyle = ebsUltraFlat
        Style.Color = clBtnFace
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clBtnShadow
        Style.TransparentBorder = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 6
        Width = 100
      end
      object edApptLoggedBy: TcxDBTextEdit
        Left = 374
        Top = 44
        TabStop = False
        DataBinding.DataField = 'woappt_loggedinby'
        DataBinding.DataSource = dsWorkOrder
        Enabled = False
        Properties.Alignment.Horz = taLeftJustify
        Properties.ReadOnly = True
        Style.BorderColor = clBtnShadow
        Style.BorderStyle = ebsUltraFlat
        Style.Color = clBtnFace
        Style.Edges = [bLeft, bTop, bRight, bBottom]
        Style.TextColor = clBtnShadow
        Style.TransparentBorder = True
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Width = 100
      end
    end
    object pnlManu: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 185
      Height = 74
      Align = alLeft
      Buttons = []
      Caption = 'Stage 3 - Manufacturing'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -12
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      object lbStatus: TLabel
        Left = 46
        Top = 47
        Width = 25
        Height = 13
        Alignment = taRightJustify
        Caption = 'Bin #'
      end
      object lblWoReceived: TcxLabel
        Left = 2
        Top = 21
        Caption = 'WO Received'
        TabOrder = 0
      end
      object edWoReceived: TcxDBDateEdit
        Left = 77
        Top = 20
        DataBinding.DataField = 'woReceived'
        DataBinding.DataSource = dsWorkOrder
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        Style.Color = clWindow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 100
      end
      object edBinNum: TcxDBTextEdit
        Left = 77
        Top = 44
        DataBinding.DataField = 'wobinnum'
        DataBinding.DataSource = dsWorkOrder
        Properties.Alignment.Horz = taCenter
        Style.Color = clWindow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 100
      end
    end
    object pnlAppointment: TJvCaptionPanel
      Left = 186
      Top = 1
      Width = 631
      Height = 74
      Align = alLeft
      Buttons = []
      Caption = 'Stage 4 - Appointment'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clWhite
      CaptionFont.Height = -12
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 2
      object lblTechnician: TcxLabel
        Left = -2
        Top = 21
        Caption = 'CS Technician'
        TabOrder = 0
      end
      object edTechnician: TcxDBTextEdit
        Left = 68
        Top = 20
        DataBinding.DataField = 'woby'
        DataBinding.DataSource = dsWorkOrder
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 80
      end
      object lblStopNum: TcxLabel
        Left = 30
        Top = 45
        Caption = 'Stop #'
        TabOrder = 2
      end
      object edStopNum: TcxDBTextEdit
        Left = 68
        Top = 44
        DataBinding.DataField = 'Stop_Num'
        DataBinding.DataSource = dsWorkOrder
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 36
      end
      object cxLabel12: TcxLabel
        Left = 155
        Top = 21
        Caption = 'Appt. Date'
        TabOrder = 4
      end
      object edApptDate: TcxDBDateEdit
        Left = 213
        Top = 20
        DataBinding.DataField = 'woapptdate'
        DataBinding.DataSource = dsWorkOrder
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        OnExit = edApptDateExit
        Width = 100
      end
      object cxLabel13: TcxLabel
        Left = 155
        Top = 45
        Caption = 'Appt. Time'
        TabOrder = 6
        Visible = False
      end
      object edApptTime: TcxDBTimeEdit
        Left = 212
        Top = 44
        DataBinding.DataField = 'woApptTime'
        DataBinding.DataSource = dsWorkOrder
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 7
        Visible = False
        Width = 100
      end
      object lblAppointmentTime: TcxLabel
        Left = 324
        Top = 21
        Caption = 'Length'
        TabOrder = 8
      end
      object edAppointmentTime: TcxDBTextEdit
        Left = 419
        Top = 20
        DataBinding.DataField = 'Length_Appt'
        DataBinding.DataSource = dsWorkOrder
        Properties.Alignment.Horz = taCenter
        Style.Color = clWindow
        StyleDisabled.TextColor = clWindowText
        TabOrder = 9
        Visible = False
        Width = 49
      end
      object lblArrivalTime: TcxLabel
        Left = 330
        Top = 45
        Caption = 'Time'
        TabOrder = 11
      end
      object edArrivalTime: TcxDBTextEdit
        Left = 362
        Top = 44
        DataBinding.DataField = 'Arrival_Time'
        DataBinding.DataSource = dsWorkOrder
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 12
        Width = 52
      end
      object cxLabel14: TcxLabel
        Left = 474
        Top = 21
        Caption = 'Scheduled By'
        TabOrder = 14
      end
      object edScheduledBy: TcxDBTextEdit
        Left = 542
        Top = 20
        DataBinding.DataField = 'woshippedby'
        DataBinding.DataSource = dsWorkOrder
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 13
        Width = 80
      end
      object cxLabel15: TcxLabel
        Left = 458
        Top = 45
        Caption = 'Scheduled Date'
        TabOrder = 15
      end
      object edScheduledDate: TcxDBDateEdit
        Left = 542
        Top = 44
        DataBinding.DataField = 'WO_Scheduled'
        DataBinding.DataSource = dsWorkOrder
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DateButtons = [btnClear, btnToday]
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 16
        Width = 80
      end
      object edtAppointmentLength: TcxDBCurrencyEdit
        Left = 362
        Top = 20
        DataBinding.DataField = 'AppointmentLength'
        DataBinding.DataSource = dsWorkOrder
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00'
        TabOrder = 10
        Width = 51
      end
    end
  end
  object pnlFollowUp: TJvCaptionPanel
    Left = 0
    Top = 669
    Width = 1319
    Height = 212
    Align = alClient
    Buttons = []
    Caption = 'Follow-Up Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -12
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 5
    object pnlCustomerService: TPanel
      Left = 1
      Top = 24
      Width = 1311
      Height = 41
      Align = alTop
      TabOrder = 0
      object Label7: TLabel
        Left = 1141
        Top = 14
        Width = 66
        Height = 13
        Alignment = taRightJustify
        Caption = 'Job Ship Date'
      end
      object lblName: TLabel
        Left = 150
        Top = 2
        Width = 27
        Height = 13
        Caption = 'Name'
      end
      object lblTitle: TLabel
        Left = 357
        Top = 2
        Width = 20
        Height = 13
        Caption = 'Title'
      end
      object lblOffice: TLabel
        Left = 510
        Top = 2
        Width = 40
        Height = 13
        Caption = 'Office #'
      end
      object lblCell: TLabel
        Left = 641
        Top = 2
        Width = 28
        Height = 13
        Caption = 'Cell #'
      end
      object Label9: TLabel
        Left = 767
        Top = 2
        Width = 38
        Height = 13
        Caption = 'Home #'
      end
      object lblEmail: TLabel
        Left = 897
        Top = 2
        Width = 24
        Height = 13
        Caption = 'Email'
      end
      object dbShippedDate: TcxDBDateEdit
        Left = 1213
        Top = 11
        DataBinding.DataField = 'Shipped'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        Width = 77
      end
      object cxLabel19: TcxLabel
        Left = 10
        Top = 15
        Caption = 'Customer Service Contact'
        Properties.Alignment.Horz = taRightJustify
        Properties.WordWrap = True
        TabOrder = 1
        Width = 129
        AnchorX = 139
      end
      object edtName: TcxDBTextEdit
        Left = 150
        Top = 15
        DataBinding.DataField = 'Name'
        DataBinding.DataSource = dsCustomerService
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 177
      end
      object edtTitle: TcxDBTextEdit
        Left = 357
        Top = 15
        DataBinding.DataField = 'Title'
        DataBinding.DataSource = dsCustomerService
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 121
      end
      object edtPhone: TcxDBTextEdit
        Left = 510
        Top = 15
        DataBinding.DataField = 'Phone'
        DataBinding.DataSource = dsCustomerService
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 4
        Width = 100
      end
      object edtCell: TcxDBTextEdit
        Left = 641
        Top = 15
        DataBinding.DataField = 'Cell'
        DataBinding.DataSource = dsCustomerService
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 100
      end
      object edtHomePhone: TcxDBTextEdit
        Left = 767
        Top = 15
        DataBinding.DataField = 'HomePhone'
        DataBinding.DataSource = dsCustomerService
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 6
        Width = 100
      end
      object edtEmail: TcxDBHyperLinkEdit
        Left = 897
        Top = 14
        DataBinding.DataField = 'Email'
        DataBinding.DataSource = dsCustomerService
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = True
        Properties.Prefix = 'mailto:'
        TabOrder = 7
        OnEnter = edtEmailEnter
        OnExit = edtEmailExit
        Width = 238
      end
    end
    object grdFollowUps: TcxGrid
      Left = 1
      Top = 65
      Width = 1311
      Height = 140
      Align = alClient
      TabOrder = 1
      LookAndFeel.ScrollbarMode = sbmClassic
      object tvFollowUps: TcxGridDBTableView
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
        OnCanFocusRecord = tvFollowUpsCanFocusRecord
        OnEditing = tvFollowUpsEditing
        OnEditKeyDown = tvFollowUpsEditKeyDown
        DataController.DataSource = dsWOFollowUps
        DataController.DetailKeyFieldNames = 'ID'
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvFollowUpsLogInDate
          end>
        Filtering.ColumnFilteredItemsList = True
        NewItemRow.Visible = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsBehavior.IncSearch = True
        OptionsCustomize.ColumnHidingOnGrouping = False
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsData.Deleting = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        OptionsView.Indicator = True
        Styles.ContentOdd = dmWorkorder.styOdd
        OnColumnHeaderClick = tvFollowUpsColumnHeaderClick
        OnCustomDrawColumnHeader = tvFollowUpsCustomDrawColumnHeader
        object tvFollowUpsID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Visible = False
        end
        object tvFollowUpsLogInDate: TcxGridDBColumn
          Caption = 'Logged In Date'
          DataBinding.FieldName = 'LogInDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.ReadOnly = True
          Properties.ShowTime = False
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 124
        end
        object tvFollowUpsLoggedInBy: TcxGridDBColumn
          Caption = 'Logged In By'
          DataBinding.FieldName = 'LoggedInBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          Width = 129
        end
        object tvFollowUpscontact: TcxGridDBColumn
          DataBinding.FieldName = 'Contact'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 113
        end
        object tvFollowUpsComment: TcxGridDBColumn
          DataBinding.FieldName = 'Comment'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 687
        end
        object tvFollowUpsactiontaken: TcxGridDBColumn
          Caption = 'Action Taken'
          DataBinding.FieldName = 'ActionTaken'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownAutoSize = True
          Properties.KeyFieldNames = 'ActionTaken'
          Properties.ListColumns = <
            item
              SortOrder = soAscending
              FieldName = 'ActionTaken'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsActionTaken
          HeaderAlignmentHorz = taCenter
          Width = 137
        end
        object tvFollowUpsNewWorkOrderDate: TcxGridDBColumn
          Caption = 'Follow-Up Date'
          DataBinding.FieldName = 'NewWorkOrderDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DateButtons = [btnClear, btnToday]
          Properties.DisplayFormat = 'mm/dd/yy'
          Properties.ImmediatePost = True
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvFollowUpsProductType: TcxGridDBColumn
          Caption = 'Product Type'
          DataBinding.FieldName = 'ProductType'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
      end
      object lvFollowUps: TcxGridLevel
        GridView = tvFollowUps
      end
    end
  end
  object qryJobInfo: TADODataSet
    Connection = dmWorkorder.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9'JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',CASE WHEN LEN(JD.Part)' +
      ' = 0 THEN CAST(JD.JobNum AS VARCHAR(10)) ELSE CAST(JD.JobNum AS ' +
      'VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumPart'#13#10#9',JD.Sales_Initial'#13#10 +
      #9',JD.Contractor'#13#10#9',JD.Buyer'#13#10#9',JD.Owner'#13#10#9',JD.Job_Name'#13#10#9',JD.Job' +
      '_Location'#13#10#9',JD.Lot_Num'#13#10#9',JD.Closed_by_Delivery'#13#10#9',JD.Closed_by' +
      '_CabInstall'#13#10#9',JD.Punch_Mfg_CompleteDate'#13#10#9',JD.Role_CustomerServ' +
      'ice'#13#10#9',JD.Shipped'#13#10#9',JD.Doors_Needed'#13#10#9',JD.Mfg_Start'#13#10#9',JD.Commi' +
      'tted_Delivery_Date'#13#10#9',CTL.Street_Num'#13#10#9',CTL.Street_Name'#13#10#9',CTL.S' +
      'uitePOBox'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN customteamlog CTL ON C' +
      'TL.jobnum = JD.ID'#13#10'WHERE JD.ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 576
    Top = 257
  end
  object datWorkOrder: TADODataSet
    Connection = dmWorkorder.dbMPCS
    CursorType = ctStatic
    AfterOpen = datWorkOrderAfterOpen
    BeforePost = datWorkOrderBeforePost
    AfterPost = datWorkOrderAfterPost
    OnNewRecord = datWorkOrderNewRecord
    CommandText = 'SELECT *'#13#10'FROM WorkOrder'#13#10'WHERE ID = :WOID'
    Parameters = <
      item
        Name = 'WOID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 232
    Top = 226
  end
  object datWORequests: TADODataSet
    Connection = dmWorkorder.dbMPCS
    OnNewRecord = datWORequestsNewRecord
    CommandText = 'SELECT *'#13#10'FROM Workorder_Requests'#13#10'WHERE woID = :WOID'
    Parameters = <
      item
        Name = 'WOID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 680
    Top = 194
  end
  object datWOInstructions: TADODataSet
    Connection = dmWorkorder.dbMPCS
    BeforePost = datWOInstructionsBeforePost
    OnNewRecord = datWOInstructionsNewRecord
    CommandText = 
      'SELECT '#13#10#9' WI.* '#13#10#9',WC.CompletedBy, WC.CompletedDate, WC.Complet' +
      'edQty'#13#10#9',WS.ShippedBy, WS.ShippedDate, WS.ShippedQty'#13#10#9',WC.Locat' +
      'ionCode'#13#10#9',SC.WOScannedComment'#13#10'FROM workorder_instructions WI'#13#10 +
      #9'LEFT OUTER JOIN Workorder_Completed WC ON WC.WOID = WI.ID'#13#10#9'LEF' +
      'T OUTER JOIN Workorder_Ship WS ON WS.WOID = WI.ID'#13#10#9'LEFT OUTER J' +
      'OIN Workorder_Scanned_Comment SC ON SC.WOID = WI.ID'#13#10'WHERE WI.wo' +
      'num = :WONum'
    Parameters = <
      item
        Name = 'WONum'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 472
    Top = 434
  end
  object datWOFollowUps: TADODataSet
    Connection = dmWorkorder.dbMPCS
    CursorType = ctStatic
    BeforePost = datWOFollowUpsBeforePost
    OnNewRecord = datWOFollowUpsNewRecord
    CommandText = 
      'SELECT'#13#10#9'ID'#13#10#9',JobID'#13#10#9',LogInDate'#13#10#9',LoggedInBy'#13#10#9',Contact'#13#10#9',Co' +
      'mment'#13#10#9',OldWorkOrderDate'#13#10#9',NewWorkOrderDate'#13#10#9',wonum'#13#10#9',woID'#13#10 +
      #9',ActionTaken'#13#10'FROM ChangeLog_WorkOrder'#13#10'WHERE WONum = :WONum'#13#10'O' +
      'RDER BY ID DESC'
    Parameters = <
      item
        Name = 'WONum'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = '74932'
      end>
    Left = 408
    Top = 744
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 632
    Top = 257
  end
  object dsWorkOrder: TDataSource
    DataSet = datWorkOrder
    Left = 224
    Top = 266
  end
  object dsWORequests: TDataSource
    DataSet = datWORequests
    Left = 800
    Top = 194
  end
  object dsWOInstructions: TDataSource
    DataSet = datWOInstructions
    Left = 472
    Top = 482
  end
  object dsWOFollowUps: TDataSource
    DataSet = datWOFollowUps
    Left = 408
    Top = 800
  end
  object alDB: TActionList
    Images = dmWorkorder.imgList
    OnUpdate = alDBUpdate
    Left = 504
    Top = 208
    object acSave: TAction
      Category = 'DBAction'
      Hint = 'Save all changes made'
      ImageIndex = 15
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Hint = 'Cancel Changes'
      ImageIndex = 14
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      Enabled = False
      ImageIndex = 9
    end
  end
  object qryCECount: TADODataSet
    Connection = dmWorkorder.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT COUNT(ErrorID) AS TotalCount '#13#10'FROM CompanyErrors '#13#10'WHERE' +
      ' wonum= :WONum'
    Parameters = <
      item
        Name = 'WONum'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 10
        Value = '74918'
      end>
    Left = 392
    Top = 424
  end
  object qryCategory: TADODataSet
    Connection = dmWorkorder.dbMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT Part'#13#10'FROM Parts_Category'#13#10'ORDER BY Part'
    Parameters = <>
    Left = 128
    Top = 435
  end
  object dsCategory: TDataSource
    DataSet = qryCategory
    Left = 184
    Top = 435
  end
  object qryFinishType: TADODataSet
    Connection = dmWorkorder.dbMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT FinishType'#13#10'FROM Parts_Finish'#13#10'ORDER BY FinishType'
    Parameters = <>
    Left = 912
    Top = 427
  end
  object dsFinishType: TDataSource
    DataSet = qryFinishType
    Left = 912
    Top = 483
  end
  object qryCustomerService: TADODataSet
    Connection = dmWorkorder.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT LC.* '#13#10'FROM Leads_Contacts LC'#13#10#9'INNER JOIN PCJobData JD O' +
      'N JD.Role_CustomerService = LC.ID'#13#10'WHERE JD.ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 617
    Top = 749
  end
  object dsCustomerService: TDataSource
    DataSet = qryCustomerService
    Left = 737
    Top = 749
  end
  object qryGetSalesRepRegion: TADODataSet
    Connection = dmWorkorder.dbMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT Region'#13#10'FROM SalesReps'#13#10'WHERE SalesRep = :SalesRep'
    Parameters = <
      item
        Name = 'SalesRep'
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 10
        Value = Null
      end>
    Left = 736
    Top = 443
  end
  object updWOStage: TADOCommand
    CommandText = 
      'UPDATE WorkOrder SET Stage ='#13#10#9'CASE'#13#10#9#9'WHEN (WO.woCancel IS NOT ' +
      'NULL) THEN '#39'7 - Cancelled'#39#13#10#9#9'WHEN (WO.woappt_completedate IS NO' +
      'T NULL) THEN '#39'6 - Completed'#39#13#10#9#9'WHEN (WO.woclass IN ('#39'API'#39','#39'APM'#39 +
      ','#39'RT'#39','#39'DP'#39','#39'PrepDP'#39')) AND (JD.Shipped IS NULL) THEN '#39'8 - Job Ser' +
      'vice Waiting to Ship'#39#13#10#9#9'WHEN (WO.Stage_1_Complete_DT IS NULL) T' +
      'HEN '#39'1 - Customer Requests'#39#13#10#9#9'WHEN (WO.Stage_2_Complete_DT IS N' +
      'ULL) THEN '#39'2 - Processing'#39#13#10#9#9'WHEN (WO.wobinnum IS NOT NULL) THE' +
      'N '#39'4 - Scheduling'#39#13#10#9#9'WHEN (WO.woapptdate < GETDATE()) THEN '#39'5 -' +
      ' Scoring'#39#13#10#9#9'WHEN (WO.wobinnum IS NULL) THEN '#39'3 - Manufacturing'#39 +
      #13#10#9' END '#13#10'FROM workorder WO'#13#10#9'INNER JOIN PCJobData JD ON JD.ID =' +
      ' WO.woJobID'#13#10'WHERE WO.WONum = :WONum'
    Connection = dmWorkorder.dbMPCS
    Parameters = <
      item
        Name = 'WONum'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 150
        Value = Null
      end>
    Left = 312
    Top = 451
  end
  object updShippedDate: TADOCommand
    CommandText = 'UPDATE PCJobData '#13#10#9'SET Shipped =  GETDATE() '#13#10'WHERE ID = :JobID'
    Connection = dmWorkorder.dbMPCS
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 376
    Top = 483
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 586
    Top = 206
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxCustomContainerReportLink
      Active = True
      Component = Owner
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Workorder')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45736.550879039350000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
  end
  object qryJobNum: TADODataSet
    Connection = dmWorkorder.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBNUMPART VARCHAR(20) = :JobNum '#13#10'DECLARE @JOBNUM VARC' +
      'HAR(10)'#13#10'DECLARE @PART VARCHAR(10) '#13#10#13#10'IF CHARINDEX('#39'-'#39',@JOBNUMP' +
      'ART) = 0 '#13#10'BEGIN'#13#10#9'SET @JOBNUM = @JOBNUMPART'#13#10'END'#13#10'ELSE'#13#10'BEGIN'#13#10 +
      #9'SET @JOBNUM = LEFT(@JOBNUMPART, CHARINDEX('#39'-'#39',@JOBNUMPART)-1)'#13#10 +
      #9'SET @PART = REVERSE(LEFT(REVERSE(@JOBNUMPART), CHARINDEX('#39'-'#39',RE' +
      'VERSE(@JOBNUMPART))-1))'#13#10'END'#13#10#13#10'IF CHARINDEX('#39'-'#39',@JOBNUMPART) > ' +
      '0 '#13#10'BEGIN'#13#10#9'SELECT '#39'A'#39','#13#10#9#9'ID'#13#10#9#9',JobNum'#13#10#9#9',Part'#13#10#9#9',CASE WHEN ' +
      'LEN(Part) = 0 THEN CAST(JobNum AS VARCHAR(10)) ELSE CAST(JobNum ' +
      'AS VARCHAR(10))+'#39'-'#39'+Part END AS JobNumPart'#13#10#9#9',Job_name'#13#10#9'FROM P' +
      'CJobData'#13#10#9'WHERE JobNum = @JOBNUM AND Part = @PART'#13#10#9'ORDER BY Pa' +
      'rt'#13#10'END'#13#10'ELSE'#13#10'BEGIN'#13#10#9'SELECT '#39'B'#39','#13#10#9#9'ID'#13#10#9#9',JobNum'#13#10#9#9',Part'#13#10#9#9 +
      ',CASE WHEN LEN(Part) = 0 THEN CAST(JobNum AS VARCHAR(10)) ELSE C' +
      'AST(JobNum AS VARCHAR(10))+'#39'-'#39'+Part END AS JobNumPart'#13#10#9#9',Job_na' +
      'me'#13#10#9'FROM PCJobData'#13#10#9'WHERE JobNum = @JOBNUM'#13#10#9'ORDER BY Part'#13#10'EN' +
      'D'#13#10
    Parameters = <
      item
        Name = 'JobNum'
        DataType = ftString
        Size = 20
        Value = Null
      end>
    Left = 952
  end
  object qryCity: TADODataSet
    Connection = dmWorkorder.dbMPCS
    LockType = ltReadOnly
    CommandText = '  SELECT ID'#13#10'  FROM Cities'#13#10'  WHERE City = :City'#13#10
    Parameters = <
      item
        Name = 'City'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 584
    Top = 427
  end
  object qryActionTaken: TADOQuery
    Connection = dmWorkorder.dbMPCS
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'Select *'
      'From FollowupActions')
    Left = 184
    Top = 770
  end
  object dsActionTaken: TDataSource
    DataSet = qryActionTaken
    Left = 272
    Top = 778
  end
  object qryWoodSearch: TADOQuery
    Connection = dmWorkorder.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <
      item
        Name = 'JobNum'
        Attributes = [paSigned]
        DataType = ftFloat
        NumericScale = 255
        Precision = 15
        Size = 8
        Value = Null
      end>
    SQL.Strings = (
      'SELECT DISTINCT(Wood) '
      'FROM Mfg_Finishing_QuantitiesView '
      'WHERE Jobnum = :JobNum')
    Left = 827
    Top = 425
  end
  object dsWoodSearch: TDataSource
    DataSet = qryWoodSearch
    Left = 822
    Top = 481
  end
  object qryFinishColorSearch: TADOQuery
    Connection = dmWorkorder.dbMPCS
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'JobNum'
        Attributes = [paSigned]
        DataType = ftFloat
        NumericScale = 255
        Precision = 15
        Size = 8
        Value = Null
      end>
    SQL.Strings = (
      'SELECT DISTINCT(Finish_Color) '
      'FROM Mfg_Finishing_QuantitiesView '
      'WHERE Jobnum = :JobNum')
    Left = 995
    Top = 419
  end
  object dsFinishColorSearch: TDataSource
    DataSet = qryFinishColorSearch
    Left = 1006
    Top = 483
  end
  object updWONext: TADOCommand
    CommandText = 
      'UPDATE WorkOrder '#13#10#9'SET woNextFollowUpDate = :NextFollowUpDate,'#13 +
      #10#9#9'woLastFollowDate = :LastFollowDate,'#13#10#9#9'woLastFollowBy = :Last' +
      'FollowBy'#13#10'WHERE ID = :ID'
    Connection = dmWorkorder.dbMPCS
    Parameters = <
      item
        Name = 'NextFollowUpDate'
        Attributes = [paNullable]
        DataType = ftDateTime
        NumericScale = 3
        Precision = 23
        Size = 16
        Value = Null
      end
      item
        Name = 'LastFollowDate'
        Attributes = [paNullable]
        DataType = ftDateTime
        NumericScale = 3
        Precision = 23
        Size = 16
        Value = Null
      end
      item
        Name = 'LastFollowBy'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 18
        Size = 19
        Value = Null
      end>
    Left = 1192
    Top = 419
  end
  object qryJobNumPart: TADODataSet
    Connection = dmWorkorder.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @JOBNUM VARCHAR(10) = :JobNum '#13#10'DECLARE @PART VARCHAR(10' +
      ')  = :Part'#13#10#13#10'SELECT ID'#13#10#9',JobNum'#13#10#9',Part'#13#10#9',CASE WHEN LEN(Part)' +
      ' = 0 THEN CAST(JobNum AS VARCHAR(10)) ELSE CAST(JobNum AS VARCHA' +
      'R(10))+'#39'-'#39'+Part END AS JobNumPart'#13#10#9',Job_name'#13#10'FROM PCJobData'#13#10'W' +
      'HERE JobNum = @JOBNUM AND Part = @PART'
    Parameters = <
      item
        Name = 'JobNum'
        DataType = ftString
        Size = 20
        Value = Null
      end
      item
        Name = 'Part'
        Size = -1
        Value = Null
      end>
    Left = 984
  end
  object updwobinnum: TADOCommand
    CommandText = 
      'DECLARE @WOID INT = :WOID'#13#10'DECLARE @STATUS VARCHAR(20)'#13#10#13#10'SELECT' +
      ' @STATUS = '#13#10#9'CASE '#13#10#9#9'WHEN COUNT(WI.ID) = SUM(CASE WHEN WC.Comp' +
      'letedDate IS NOT NULL THEN 1 ELSE 0 END) THEN '#39'Completed'#39' '#13#10#9#9'WH' +
      'EN SUM(CASE WHEN WC.CompletedDate IS NOT NULL THEN 1 ELSE 0 END)' +
      ' > 0 THEN '#39'Partial'#39' '#13#10#9'END'#13#10'FROM workorder W'#13#10#9'LEFT OUTER JOIN w' +
      'orkorder_instructions WI ON WI.wonum = W.wonum and ISNULL(wi.Qua' +
      'ntity,0) > 0'#13#10#9'LEFT OUTER JOIN Workorder_Completed WC ON WC.WOID' +
      ' = WI.ID'#13#10'WHERE W.ID = @WOID AND LEN(ISNULL(W.wobinnum,'#39#39')) = 0'#13 +
      #10'GROUP BY W.wonum'#13#10'HAVING COUNT(WI.ID) > 0'#13#10#13#10'IF LEN(@STATUS) > ' +
      '0'#13#10'BEGIN'#13#10#9'UPDATE WorkOrder SET wobinnum = @STATUS WHERE ID = @W' +
      'OID'#13#10'END'
    Connection = dmWorkorder.dbMPCS
    Parameters = <
      item
        Name = 'WOID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 136
    Top = 604
  end
  object qryAllComplete: TADODataSet
    Connection = dmWorkorder.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT WI.wonum'#13#10#9',CASE WHEN SUM(ISNULL(WI.Quantity,0)) = SUM(IS' +
      'NULL(WC.CompletedQty,0)) THEN 1 ELSE 0 END AS AllComplete'#13#10'FROM ' +
      'workorder_instructions WI'#13#10#9'LEFT OUTER JOIN Workorder_Completed ' +
      'WC ON WC.WOID = WI.ID'#13#10#9'LEFT OUTER JOIN Workorder_Ship WS ON WS.' +
      'WOID = WI.ID'#13#10#9'LEFT OUTER JOIN Workorder_Scanned_Comment SC ON S' +
      'C.WOID = WI.ID'#13#10'WHERE WI.wonum = :WONum'#13#10'GROUP BY WI.wonum'#13#10
    Parameters = <
      item
        Name = 'WONum'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 912
    Top = 760
  end
  object qryJobErrorCount: TADODataSet
    Connection = dmWorkorder.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT COUNT(*) AS JobErrorCount'#13#10'FROM CompanyErrorsViewNEW '#13#10'WH' +
      'ERE pcJobDataID= :JobID AND WONum = :WONum'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'WONum'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 48
    Top = 427
  end
  object JvCreateProcess: TJvCreateProcess
    Left = 736
    Top = 246
  end
  object cmdMiscFollowUp: TADOCommand
    CommandText = 
      'DECLARE @JOBNUMPART VARCHAR(20) = :JobNumPart'#13#10'DECLARE @WONUM IN' +
      'T = :WONum'#13#10'DECLARE @WOID INT = :WOID'#13#10#13#10'INSERT INTO ChangeLog_W' +
      'orkOrder (JobID, LogInDate, LoggedInBy, Comment, NewWorkOrderDat' +
      'e, wonum, woID)'#13#10#9'VALUES (@JOBNUMPART, GETDATE(), '#39'System'#39', '#39'Mis' +
      'c Charge Approved By Sales For Processing - Customer Service to ' +
      'Process'#39',GETDATE(), @WONUM, @WOID)'
    Connection = dmWorkorder.dbMPCS
    Parameters = <
      item
        Name = 'JobNumPart'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'WONum'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'WOID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 56
    Top = 781
  end
  object qryApplianceInfo: TADODataSet
    Connection = dmWorkorder.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT JobID, InstallCompleteDate'#13#10'FROM ProductJobSchedule'#13#10'WHER' +
      'E JobID = :JobID AND'#13#10#9'ProductLineID = 2'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 104
    Top = 511
  end
  object dsApplianceInfo: TDataSource
    DataSet = qryApplianceInfo
    Left = 152
    Top = 511
  end
end
