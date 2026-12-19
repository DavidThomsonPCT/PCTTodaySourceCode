object frmPickUpScheduleDEF: TfrmPickUpScheduleDEF
  Left = 0
  Top = 0
  Caption = 'Pick-Up Schedule DEF'
  ClientHeight = 518
  ClientWidth = 1023
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 1023
    Height = 44
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 280
      Height = 42
      Align = alLeft
      ButtonHeight = 41
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = Images
      ParentColor = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object tbSeparator1: TToolButton
        Left = 0
        Top = 0
        Width = 10
        Caption = 'tbSeparator1'
        Style = tbsSeparator
      end
      object btnPost: TToolButton
        Left = 10
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 51
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 92
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 13
        Style = tbsSeparator
      end
    end
  end
  object pnlTruckScheduleInfo: TJvCaptionPanel
    Left = 0
    Top = 347
    Width = 1023
    Height = 171
    Align = alClient
    Buttons = []
    Caption = 'Truck Schedule'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitHeight = 144
    object Label4: TLabel
      Left = 12
      Top = 109
      Width = 61
      Height = 13
      Caption = 'Service Date'
      FocusControl = edtServiceDate
    end
    object Label6: TLabel
      Left = 235
      Top = 109
      Width = 64
      Height = 13
      Caption = 'Clock-In Time'
    end
    object Label7: TLabel
      Left = 474
      Top = 109
      Width = 56
      Height = 13
      Caption = 'Onsite Time'
    end
    object Label8: TLabel
      Left = 40
      Top = 55
      Width = 33
      Height = 13
      Caption = 'Vehicle'
      FocusControl = edtVehicle
    end
    object Label9: TLabel
      Left = 501
      Top = 28
      Width = 29
      Height = 13
      Caption = 'Driver'
    end
    object Label10: TLabel
      Left = 493
      Top = 55
      Width = 37
      Height = 13
      Caption = 'Helper1'
    end
    object Label11: TLabel
      Left = 493
      Top = 82
      Width = 37
      Height = 13
      Caption = 'Helper2'
    end
    object Label13: TLabel
      Left = 270
      Top = 28
      Width = 29
      Height = 13
      Caption = 'Route'
    end
    object Label14: TLabel
      Left = 51
      Top = 28
      Width = 22
      Height = 13
      Caption = 'Shift'
    end
    object Label15: TLabel
      Left = 277
      Top = 55
      Width = 22
      Height = 13
      Caption = 'Stop'
    end
    object Label16: TLabel
      Left = 752
      Top = 28
      Width = 50
      Height = 13
      Caption = 'Logged By'
      FocusControl = edtLoggedBy
    end
    object Label17: TLabel
      Left = 741
      Top = 55
      Width = 61
      Height = 13
      Caption = 'Logged Date'
      FocusControl = edtLoggedDate
    end
    object Label28: TLabel
      Left = 33
      Top = 82
      Width = 40
      Height = 13
      Caption = 'Services'
      FocusControl = edtServices
    end
    object Label30: TLabel
      Left = 148
      Top = 28
      Width = 33
      Height = 13
      Caption = 'Region'
    end
    object Label31: TLabel
      Left = 742
      Top = 82
      Width = 60
      Height = 13
      Caption = 'Complete By'
      FocusControl = edtLoggedBy
    end
    object Label32: TLabel
      Left = 731
      Top = 109
      Width = 71
      Height = 13
      Caption = 'Complete Date'
      FocusControl = edtLoggedDate
    end
    object Label33: TLabel
      Left = 277
      Top = 82
      Width = 11
      Height = 13
      Caption = 'LF'
    end
    object Label35: TLabel
      Left = 271
      Top = 136
      Width = 28
      Height = 13
      Caption = 'Lunch'
    end
    object Label36: TLabel
      Left = 481
      Top = 136
      Width = 49
      Height = 13
      Caption = 'Departure'
    end
    object edtServiceDate: TcxDBDateEdit
      Left = 79
      Top = 106
      DataBinding.DataField = 'ServiceDate'
      DataBinding.DataSource = dsTruckSchedule
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      TabOrder = 4
      Width = 121
    end
    object edtVehicle: TcxDBTextEdit
      Left = 79
      Top = 52
      DataBinding.DataField = 'Vehicle'
      DataBinding.DataSource = dsTruckSchedule
      Properties.Alignment.Horz = taCenter
      TabOrder = 2
      Width = 121
    end
    object edtLoggedBy: TcxDBTextEdit
      Left = 808
      Top = 25
      DataBinding.DataField = 'LoggedBy'
      DataBinding.DataSource = dsTruckSchedule
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 15
      Width = 95
    end
    object edtLoggedDate: TcxDBDateEdit
      Left = 808
      Top = 52
      DataBinding.DataField = 'LoggedDate'
      DataBinding.DataSource = dsTruckSchedule
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 16
      Width = 95
    end
    object edtDepartureTime: TcxDBTimeEdit
      Left = 305
      Top = 106
      DataBinding.DataField = 'DepartureTime'
      DataBinding.DataSource = dsTruckSchedule
      Properties.Alignment.Horz = taCenter
      Properties.TimeFormat = tfHourMin
      Properties.Use24HourFormat = False
      TabOrder = 8
      Width = 100
    end
    object edtOnsiteTime: TcxDBTimeEdit
      Left = 536
      Top = 106
      DataBinding.DataField = 'OnsiteTime'
      DataBinding.DataSource = dsTruckSchedule
      Properties.Alignment.Horz = taCenter
      Properties.TimeFormat = tfHourMin
      Properties.Use24HourFormat = False
      TabOrder = 13
      Width = 100
    end
    object cbDriver: TcxDBLookupComboBox
      Left = 536
      Top = 25
      DataBinding.DataField = 'Driver'
      DataBinding.DataSource = dsTruckSchedule
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'EmployeeName'
      Properties.ListColumns = <
        item
          FieldName = 'EmployeeName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsDrivers
      TabOrder = 10
      Width = 121
    end
    object cbHelper1: TcxDBLookupComboBox
      Left = 536
      Top = 52
      DataBinding.DataField = 'Helper1'
      DataBinding.DataSource = dsTruckSchedule
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'EmployeeName'
      Properties.ListColumns = <
        item
          FieldName = 'EmployeeName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsHelpers
      TabOrder = 11
      Width = 121
    end
    object cbHelper2: TcxDBLookupComboBox
      Left = 536
      Top = 79
      DataBinding.DataField = 'Helper2'
      DataBinding.DataSource = dsTruckSchedule
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'EmployeeName'
      Properties.ListColumns = <
        item
          FieldName = 'EmployeeName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsHelpers
      TabOrder = 12
      Width = 121
    end
    object edtServices: TcxDBComboBox
      Left = 79
      Top = 79
      DataBinding.DataField = 'Services'
      DataBinding.DataSource = dsTruckSchedule
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Delivery Only'
        'Delivery/Install'
        'Pickup')
      TabOrder = 3
      Width = 121
    end
    object cbShift: TcxDBComboBox
      Left = 79
      Top = 25
      DataBinding.DataField = 'Shift'
      DataBinding.DataSource = dsTruckSchedule
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.Items.Strings = (
        'AM'
        'PM')
      TabOrder = 0
      Width = 59
    end
    object cbStop: TcxDBComboBox
      Left = 305
      Top = 52
      DataBinding.DataField = 'Stop'
      DataBinding.DataSource = dsTruckSchedule
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.Items.Strings = (
        '1'
        '2'
        '3'
        '4'
        '5')
      TabOrder = 6
      Width = 121
    end
    object cbRoute: TcxDBComboBox
      Left = 305
      Top = 25
      DataBinding.DataField = 'Route'
      DataBinding.DataSource = dsTruckSchedule
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.Items.Strings = (
        '1'
        '2'
        '3'
        '4'
        '5')
      TabOrder = 5
      Width = 121
    end
    object cbRegion: TcxDBComboBox
      Left = 187
      Top = 25
      DataBinding.DataField = 'Region'
      DataBinding.DataSource = dsTruckSchedule
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.Items.Strings = (
        '1'
        '2'
        '3'
        '4'
        '5')
      TabOrder = 1
      Width = 48
    end
    object edtCompleteBy: TcxDBTextEdit
      Left = 808
      Top = 79
      DataBinding.DataField = 'CompleteBy'
      DataBinding.DataSource = dsTruckSchedule
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 17
      Width = 95
    end
    object edtCompleteDate: TcxDBDateEdit
      Left = 808
      Top = 106
      DataBinding.DataField = 'CompleteDate'
      DataBinding.DataSource = dsTruckSchedule
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnCloseUp = edtCompleteDatePropertiesCloseUp
      TabOrder = 18
      Width = 95
    end
    object edtLF: TcxDBCurrencyEdit
      Left = 305
      Top = 79
      DataBinding.DataField = 'LF'
      DataBinding.DataSource = dsTruckSchedule
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      TabOrder = 7
      Width = 100
    end
    object edtLunchTime: TcxDBTimeEdit
      Left = 305
      Top = 133
      DataBinding.DataField = 'LunchTime'
      DataBinding.DataSource = dsTruckSchedule
      Properties.Alignment.Horz = taCenter
      Properties.TimeFormat = tfHourMin
      Properties.Use24HourFormat = False
      TabOrder = 9
      Width = 100
    end
    object edtLeaveJobTime: TcxDBTimeEdit
      Left = 536
      Top = 133
      DataBinding.DataField = 'LeaveJobTime'
      DataBinding.DataSource = dsTruckSchedule
      Properties.Alignment.Horz = taCenter
      Properties.TimeFormat = tfHourMin
      Properties.Use24HourFormat = False
      TabOrder = 14
      Width = 100
    end
  end
  object pnlPOInfo: TJvCaptionPanel
    Left = 0
    Top = 209
    Width = 1023
    Height = 138
    Align = alTop
    Buttons = []
    Caption = 'PO Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    ParentShowHint = False
    Resizable = False
    ShowHint = False
    TabOrder = 2
    object Label24: TLabel
      Left = 35
      Top = 27
      Width = 25
      Height = 13
      Alignment = taRightJustify
      Caption = 'PO #'
    end
    object Label25: TLabel
      Left = 70
      Top = 108
      Width = 69
      Height = 13
      Alignment = taRightJustify
      Caption = 'Vendor Ref. #'
    end
    object Label27: TLabel
      Left = 249
      Top = 27
      Width = 59
      Height = 13
      Alignment = taRightJustify
      Caption = 'Product Line'
    end
    object Label29: TLabel
      Left = 86
      Top = 54
      Width = 53
      Height = 13
      Alignment = taRightJustify
      Caption = 'Description'
    end
    object Label1: TLabel
      Left = 497
      Top = 54
      Width = 41
      Height = 13
      Alignment = taRightJustify
      Caption = 'Street #'
    end
    object Label3: TLabel
      Left = 519
      Top = 108
      Width = 19
      Height = 13
      Alignment = taRightJustify
      Caption = 'City'
    end
    object Label2: TLabel
      Left = 105
      Top = 81
      Width = 34
      Height = 13
      Alignment = taRightJustify
      Caption = 'Vendor'
    end
    object Label5: TLabel
      Left = 468
      Top = 27
      Width = 70
      Height = 13
      Alignment = taRightJustify
      Caption = 'Location Name'
    end
    object Label18: TLabel
      Left = 657
      Top = 54
      Width = 63
      Height = 13
      Alignment = taRightJustify
      Caption = 'Suite/PO Box'
    end
    object Label26: TLabel
      Left = 478
      Top = 81
      Width = 60
      Height = 13
      Alignment = taRightJustify
      Caption = 'Street Name'
    end
    object Label34: TLabel
      Left = 160
      Top = 27
      Width = 20
      Height = 13
      Alignment = taRightJustify
      Caption = 'Part'
    end
    object edtOrderRef: TcxDBTextEdit
      Left = 145
      Top = 105
      DataBinding.DataField = 'OrderReference'
      DataBinding.DataSource = dsPOInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 145
    end
    object edtProductLine: TcxDBTextEdit
      Left = 314
      Top = 24
      DataBinding.DataField = 'ProductLine'
      DataBinding.DataSource = dsPOInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 115
    end
    object edtPONum: TcxDBTextEdit
      Left = 66
      Top = 24
      DataBinding.DataField = 'PO_Num'
      DataBinding.DataSource = dsPOInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 88
    end
    object edtDescription: TcxDBTextEdit
      Left = 145
      Top = 51
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsPOInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 284
    end
    object cxDBTextEdit1: TcxDBTextEdit
      Left = 544
      Top = 51
      DataBinding.DataField = 'StreetNumber'
      DataBinding.DataSource = dsAddresses
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 77
    end
    object edtPOStreetName: TcxDBTextEdit
      Left = 544
      Top = 78
      DataBinding.DataField = 'StreetName'
      DataBinding.DataSource = dsAddresses
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 257
    end
    object cxDBTextEdit3: TcxDBTextEdit
      Left = 544
      Top = 105
      DataBinding.DataField = 'City'
      DataBinding.DataSource = dsAddresses
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 160
    end
    object cxDBTextEdit4: TcxDBTextEdit
      Left = 710
      Top = 105
      DataBinding.DataField = 'State'
      DataBinding.DataSource = dsAddresses
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 35
    end
    object cxDBTextEdit5: TcxDBTextEdit
      Left = 751
      Top = 105
      DataBinding.DataField = 'ZipCode'
      DataBinding.DataSource = dsAddresses
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 50
    end
    object edtVendor: TcxDBTextEdit
      Left = 145
      Top = 78
      DataBinding.DataField = 'Vendor'
      DataBinding.DataSource = dsPOInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 284
    end
    object cxDBTextEdit6: TcxDBTextEdit
      Left = 726
      Top = 51
      DataBinding.DataField = 'SuitePOBox'
      DataBinding.DataSource = dsAddresses
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 75
    end
    object cbAddressID: TcxDBLookupComboBox
      Left = 544
      Top = 24
      DataBinding.DataField = 'AddressID'
      DataBinding.DataSource = dsTruckSchedule
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.GridMode = True
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'LocationName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsAddresses
      TabOrder = 11
      Width = 257
    end
    object edtSplitCount: TcxDBTextEdit
      Left = 190
      Top = 24
      DataBinding.DataField = 'SplitCount'
      DataBinding.DataSource = dsPOInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 49
    end
  end
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 44
    Width = 1023
    Height = 165
    Align = alTop
    Buttons = []
    Caption = 'Job Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object lbljobnum: TLabel
      Left = 74
      Top = 25
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job #'
    end
    object lblpart: TLabel
      Left = 218
      Top = 25
      Width = 20
      Height = 13
      Alignment = taRightJustify
      Caption = 'Part'
    end
    object lblcontractor: TLabel
      Left = 50
      Top = 79
      Width = 52
      Height = 13
      Alignment = taRightJustify
      Caption = 'Contractor'
    end
    object Label19: TLabel
      Left = 55
      Top = 52
      Width = 47
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job Name'
    end
    object Label20: TLabel
      Left = 352
      Top = 25
      Width = 41
      Height = 13
      Alignment = taRightJustify
      Caption = 'Street #'
    end
    object Label21: TLabel
      Left = 333
      Top = 79
      Width = 60
      Height = 13
      Alignment = taRightJustify
      Caption = 'Street Name'
    end
    object lblcity: TLabel
      Left = 374
      Top = 106
      Width = 19
      Height = 13
      Alignment = taRightJustify
      Caption = 'City'
    end
    object Label23: TLabel
      Left = 644
      Top = 25
      Width = 92
      Height = 13
      Alignment = taRightJustify
      Caption = 'Delivery Comments'
    end
    object Label22: TLabel
      Left = 9
      Top = 106
      Width = 93
      Height = 13
      Alignment = taCenter
      Caption = 'Committed Delivery'
      WordWrap = True
    end
    object Label68: TLabel
      Left = 15
      Top = 133
      Width = 87
      Height = 13
      Alignment = taCenter
      Caption = 'Expected Delivery'
      WordWrap = True
    end
    object Label12: TLabel
      Left = 330
      Top = 52
      Width = 63
      Height = 13
      Alignment = taRightJustify
      Caption = 'Suite/PO Box'
    end
    object edtJobNum: TcxDBTextEdit
      Left = 108
      Top = 22
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 69
    end
    object edtPart: TcxDBTextEdit
      Left = 244
      Top = 22
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 40
    end
    object edContractor: TcxDBTextEdit
      Left = 108
      Top = 76
      DataBinding.DataField = 'ContractorName'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 200
    end
    object edtJobName: TcxDBTextEdit
      Left = 108
      Top = 49
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 200
    end
    object edtStreetNum: TcxDBTextEdit
      Left = 399
      Top = 22
      DataBinding.DataField = 'Street_Num'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 61
    end
    object edtStreetName: TcxDBTextEdit
      Left = 399
      Top = 76
      DataBinding.DataField = 'Street_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 222
    end
    object edtJobLocation: TcxDBTextEdit
      Left = 399
      Top = 103
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 125
    end
    object edState: TcxDBTextEdit
      Left = 530
      Top = 103
      DataBinding.DataField = 'State'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 35
    end
    object edZip: TcxDBTextEdit
      Left = 571
      Top = 103
      DataBinding.DataField = 'Zip'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 50
    end
    object mDeliveryNotes: TcxDBMemo
      Left = 644
      Top = 40
      DataBinding.DataField = 'Delivery_Comments'
      DataBinding.DataSource = dsJobInfo
      Properties.ReadOnly = False
      Properties.ScrollBars = ssVertical
      Style.Color = clWindow
      TabOrder = 9
      Height = 111
      Width = 311
    end
    object edtCommitted_Delivery_Date: TcxDBDateEdit
      Left = 108
      Top = 103
      DataBinding.DataField = 'Committed_Delivery_Date'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 85
    end
    object edtCustomerExpectedDelivery: TcxDBDateEdit
      Left = 108
      Top = 130
      DataBinding.DataField = 'Customer_Expected_Delivery'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 85
    end
    object edtSuitePOBox: TcxDBTextEdit
      Left = 399
      Top = 49
      DataBinding.DataField = 'SuitePOBox'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 12
      Width = 61
    end
  end
  object alDB: TActionList
    Images = Images
    OnUpdate = alDBUpdate
    Left = 232
    Top = 8
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
    object acNew: TAction
      Category = 'DBAction'
      Caption = 'New'
      Enabled = False
      ImageIndex = 2
      OnExecute = acNewExecute
    end
  end
  object Images: TImageList
    Height = 32
    Width = 32
    Left = 264
    Top = 8
    Bitmap = {
      494C010103002800040020002000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000800000002000000001002000000000000040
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
      0000846352008463520084634A0084634A0084634A0084634A0084634A008463
      4A0084634A0084634A00845A4A00845A4A00845A4A00845A4A00845A4A00845A
      4A00845A4A00BDA59C000094000000940000009400000094000000940000B5A5
      9C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      0000007B00000073000000730000007300000073000000730000007300000073
      0000007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00007B7BCE001010AD001010AD005A5AC6000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000009494DE009494D600000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000084635200FFE7D600F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DE
      CE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DECE00F7DE
      C600F7DEC600F7EFDE000094000031CE5A0031CE5A0018B5310000940000B5A5
      9C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00004AD67B0031C65A0031C65A0031C65A0031C65A0031BD5A0031BD5A0029B5
      5200007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000008484
      DE000010BD001042EF001039D6000821BD000000AD005A5ACE00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008484DE000008AD000010AD001010A5008C8CD60000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000084635200FFFFF700FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7E700FFF7E700FFF7E700FFF7E700FFF7
      E700FFF7E700FFF7EF000094000052EF94004AEF8C0029C6520000940000B5A5
      9C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00006BE78C0039D66B0039CE6B0039CE6B0039CE630039CE630031CE630031C6
      5A00007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000808
      B500184AFF00184AFF001842F7001042EF001039D6000818B5001818B5000000
      0000000000000000000000000000000000000000000000000000000000007B7B
      D6000008B5000839F7000839E7000029C6000010AD000000A5004242B5000000
      0000000000000000000000000000000000000000000000000000000000000000
      000084635200FFFFF700FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7
      EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFFFF700FFFF
      F700FFFFF700FFFFF7000094000052EF8C004AE7840029C64A0000940000BDA5
      9C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00006BEF940042D6730039D66B0039D66B0039D66B0039D66B0039CE630031C6
      5A00007300000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000009494DE000821
      CE001852FF00184AFF00184AFF00184AFF001842F7001042E7000829BD000000
      AD009494E70000000000000000000000000000000000000000007373D6000008
      B5000842F7000839F7000839EF000839EF000831E7000831D6000010A5004A4A
      B500000000000000000000000000000000000000000000000000000000000000
      000084635200FFFFF700FFF7EF00FFF7EF00DEC6B500DEC6B500DEC6B500DEC6
      B500DEC6B500DEC6B500DEC6B500DEC6B500DEC6B500EFDED600009400000094
      000000940000009400000094000052EF8C004AE7840029C64200009400000094
      0000009400000094000000940000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      000073EF940042DE730039D66B0039D66B0039D66B0039D66B0039CE6B0031C6
      6300007300000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000003939BD00214A
      F700295AFF002152FF00184AFF00184AFF00184AFF00184AF7001842EF001039
      CE000008AD006B6BD6000000000000000000000000007373D6000008B5001042
      F7001042F7000842F7000839F7000839F7000839EF000831EF000831D6000008
      A5007373CE000000000000000000000000000000000000000000000000000000
      00008C635200FFFFF700FFF7EF00FFF7EF00DEC6B500DEC6B500DEC6B500DEC6
      B500DEC6B500DEBDB500DEBDB500DEBDAD00DEBDAD00EFDED6000094000042DE
      6B0039D65A0031D65A0039D6630052EF84004AE7840039DE6B0021C6420029C6
      4A0029C64A0018B5310000940000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      000073EF9C004ADE730039D66B0039D66B0039D66B0039D66B0039D66B0031C6
      6300007300000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000009494E7000808
      B5002142EF00295AFF002152FF002152FF001852FF001852FF00184AFF00184A
      F7001042D6000010AD005252C600000000006B6BD6000008BD001042FF001042
      F7001042F7001042F7000839F7000839F7000839F7000839EF000831EF000829
      CE0000009C000000000000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFF7EF00FFF7EF00DEC6BD00DEC6BD00DEC6BD00DEC6
      B500DEC6B500DEC6B500DEBDB500DEBDB500DEBDAD00EFDED6000094000063FF
      A5005AF7940052EF8C0052EF8C004AEF84004AE784004AE784004AE784004AE7
      84004AE78C0031CE5A0000940000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00007BEF9C004ADE7B0042D6730042D6730039D66B0039D66B0039D66B0031C6
      6300007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000009494
      DE001021CE002963FF00215AFF002152FF002152FF002152FF002152FF00184A
      FF00184AF7001042DE000810AD002121AD000010BD00184AFF001042FF001042
      FF001042FF001042F7001042F7000839F7000839F7000839F7000839EF000831
      E7000018B5008484CE0000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700DEC6BD00DEC6BD00DEC6BD00DEC6
      BD00DEC6BD00DEC6BD00DEC6B500DEBDB500DEBDB500EFDED600009400006BFF
      AD0063FF9C005AF79C0052F78C0052EF84004AEF840052EF840052EF8C0052EF
      8C0052EF940031CE5A0000940000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      000084F7A50052E77B0042DE730042DE730042D6730042D6730039D66B0031C6
      6300007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000006B6B
      D6001839E7002963FF00295AFF00295AFF00215AFF002152FF002152FF002152
      FF002152FF00184AF7001842E7000821CE00184AFF00184AFF00184AFF001042
      FF001042FF001042FF001042F7001042F7000839F7000839F7000839F7000839
      F7000018BD005A5AC60000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700DEC6BD00DEC6BD00DEC6BD00DEC6
      BD00DEC6BD00DEC6BD00DEC6B500DEC6B500DEBDB500EFDED600009400000094
      00000094000000940000009400005AF7940052EF8C0039D65A00009400000094
      0000009400000094000000940000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000007B
      00006BEF940052E7840042DE730042DE730042DE730042D6730039D66B0039CE
      6300007300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000004A4A
      D600315AF700396BFF003163FF00295AFF00295AFF00295AFF00295AFF00295A
      FF002152FF002152FF00184AF700184AF700184AFF00184AFF00184AFF00184A
      FF001042FF001042FF001042FF001042F7001042F7001042F7000839F7000008
      B5004A4AC6000000000000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700DEC6C600DEC6C600DEC6C600DEC6
      C600DEC6BD00DEC6BD00DEC6BD00DEC6B500DEBDB500EFDEDE00EFDED600EFDE
      D600EFDECE00EFDECE000094000063FF9C005AF78C0029CE4A0000940000BDA5
      9C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008C00000084
      000000840000008400000084000000840000008400000084000000840000007B
      00004AE77B004ADE7B0042DE730042DE730042DE730042DE730039D66B0039CE
      6300007300000073000000730000007300000073000000730000007300000073
      0000006B0000006B000000000000000000000000000000000000000000007373
      E7000810C6003963F7004273FF003163FF003163FF00295AFF00295AFF00295A
      FF00295AFF00215AFF002152FF002152FF001852FF00184AFF00184AFF00184A
      FF00184AFF001042FF001042FF001042F7001042FF000839EF000000AD008C8C
      DE00000000000000000000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700DECEC600DECEC600DECEC600DECE
      C600DEC6C600DEC6BD00DEC6BD00DEC6BD00DEC6B500DEBDB500DEBDAD00DEBD
      AD00DEBDAD00EFDECE000094000063FF9C005AF7940031CE520000940000BDA5
      9C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008C000094FF
      B5005AE7840042DE73004ADE730042DE730042DE730042DE730042DE730042DE
      730042DE7B0042DE7B0042DE730042DE730042DE730042DE730042D6730039D6
      6B0039CE6B0039CE630039CE630039CE630039CE630031C6630031C6630031C6
      630029B55200006B000000000000000000000000000000000000000000000000
      0000000000001818BD002139DE00427BFF00396BFF003163FF003163FF00295A
      FF00295AFF00295AFF00295AFF002152FF002152FF001852FF00184AFF00184A
      FF00184AFF00184AFF00104AFF00104AFF000831E7001010AD00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008C635200FFFFFF00FFFFF700FFFFF700DEC6C600DEC6C600DEC6C600DEC6
      C600DEC6C600DEC6BD00DEC6BD00DEC6BD00DEC6B500DEBDB500DEBDAD00DEBD
      AD00DEBDAD00EFDECE00009400006BFFAD0063FFA50039D65A0000940000BDA5
      9C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008C000094FF
      B5007BEF9C005AE7840052E7840052E7840052E7840052E7840052E77B004AE7
      7B0052E77B004AE77B004ADE7B0042DE730042DE730042DE730042DE730042DE
      730042D66B0039D66B0039D66B0039D66B0039D66B0039D66B0039CE6B0031CE
      630029BD5200006B000000000000000000000000000000000000000000000000
      000000000000000000006363D6000808BD00396BF7004273FF00396BFF003163
      FF002963FF00295AFF00295AFF00295AFF00215AFF002152FF002152FF00184A
      FF00184AFF00184AFF00184AFF000829D6002121B50000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00DEC6C600DEC6C600DEC6C600DEC6
      C600DEC6C600DEC6BD00DEC6BD00DEC6BD00DEC6B500DEBDB500DEBDB500DEBD
      AD00DEBDAD00EFDECE000094000000940000009400000094000000940000BDA5
      9C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008C000094FF
      B5007BF79C0063EF8C005AEF8C005AEF8C005AEF840052E7840052E7840052E7
      840052E7840052E77B004AE77B004ADE7B0042DE7B0042DE730042DE730042DE
      730042DE730042D6730042D6730042D6730039D66B0039D66B0039D66B0031CE
      630029BD52000073000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000001818BD002139DE004A7BFF00396B
      FF003163FF003163FF00295AFF00295AFF00295AFF002152FF002152FF001852
      FF00184AFF00184AFF000829D6002929B5000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00DEC6C600DEC6C600DEC6C600DEC6
      C600DEC6BD00DEC6BD00DEC6BD00DEC6B500DEC6B500DEBDB500DEBDAD00DEBD
      AD00DEBDAD00EFDED600EFDECE00EFDED600FFFFF700FFFFF700FFF7EF00BDA5
      9C00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008C00009CFF
      B50084F7A50063EF8C0063EF8C0063EF8C005AEF8C005AEF8C005AEF840052E7
      840052E7840052E7840052E77B0052E77B004ADE7B0042DE7B0042DE730042DE
      730042DE730042DE730042D6730039D66B0039D66B0039D66B0039D66B0039CE
      630031BD52000073000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000005252CE001018C6004273
      FF00396BFF003163FF003163FF00295AFF00295AFF00295AFF00215AFF002152
      FF00184AFF001029D6002121B500000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00DEC6C600DEC6C600DEC6C600DEC6
      BD00DEC6BD00DEC6BD00DEC6BD00DEC6B500DEC6B500DEBDB500DEBDAD00DEBD
      AD00DEBDAD00DEBDA500DEBDA500DEBDAD00FFF7EF00FFF7EF00F7E7D600845A
      4A00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008C00009CFF
      B50084F7A5006BEF940063EF8C0063EF8C0063EF8C0063EF8C005AEF8C005AEF
      8C0052E7840052E7840052E7840052E77B0052E77B004ADE7B0042DE730042DE
      730042DE730042DE730042DE730042D6730039D66B0039D66B0039D66B0039CE
      6B0031BD52000073000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000810BD004273
      FF00396BFF003163FF003163FF003163FF00295AFF00295AFF00295AFF002152
      FF00184AF7001039D6000000AD00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5200FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFFF700FFFF
      F700FFFFF700FFFFF700FFFFF700FFF7EF00FFF7EF00FFFFEF00F7E7D600845A
      4A00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008C00009CFF
      B5008CF7A50073F794006BF794006BEF94006BEF940063EF940063EF8C0063EF
      8C005AEF8C005AEF840052E7840052E7840052E77B004AE77B004ADE7B0042DE
      730042DE730042DE730042DE730042D6730042D6730039D66B0039D66B0039CE
      6B0031BD5A000073000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000004242CE003152EF004273
      FF00396BFF00396BFF003163FF003163FF003163FF00295AFF00295AFF00295A
      FF002152FF00184AEF001029BD001818B5000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFF
      F700FFFFF700FFFFF700FFFFF700FFF7F700FFF7EF00FFF7EF00F7E7DE008463
      4A00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008C00009CFF
      B5008CF7AD008CF7A5008CF7A50084F7A50084F7A50084F7A50084F7A50084F7
      A5007BF79C0063EF8C005AEF840052E7840052E7840052E77B004AE77B004ADE
      7B0052E77B005AE784005AE7840052DE7B004ADE7B004ADE7B0042DE730039D6
      6B0031BD5A000073000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000808C6004A7BFF004273
      FF00396BFF00396BFF00396BFF003163FF003163FF003163FF00295AFF00295A
      FF00215AFF001852FF00184AE7000818B5005252CE0000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5A00FFFFFF00FFFFFF00FFFFFF00E7CECE00E7D6CE00E7CECE00DECE
      CE00DECECE00DECECE00DECEC600DECEC600DEC6BD00DEC6BD00DEC6BD00DEC6
      B500DEC6B500DEBDAD00DEBDAD00E7C6B500FFF7EF00FFF7F700F7E7DE008463
      5200000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008C0000ADFF
      C6009CFFB5009CFFB5009CFFB5009CFFB5009CFFB5009CFFB5009CFFB5009CFF
      B50094F7AD007BF79C005AEF8C0052E7840052E7840052E784004AE77B0042DE
      7B004AE784007BF79C0084F7A50084EFA5007BEF9C0073EF9C0073EF94006BEF
      94004ADE7B000073000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000005A5ADE00314AE7004A7BFF004273
      FF004273FF003973FF00396BFF00396BFF00396BFF00396BFF003163FF00295A
      FF00295AFF002152FF00184AF7001842DE000008AD009C9CE700000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000946B5A00FFFFFF00FFFFFF00FFFFFF00DECECE00DECECE00DECECE00DECE
      C600DECEC600DEC6C600DEC6C600DEC6BD00DEC6BD00DEC6B500DEBDB500DEBD
      AD00DEBDAD00DEBDA500DEBDA500DEBDAD00FFF7EF00FFF7F700F7E7D6008463
      4A00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000008C0000008C
      0000008C0000008C0000008C0000008C0000008C0000008C0000008400000084
      00009CFFB5007BF79C0063EF8C005AEF8C0052E7840052E784004ADE7B0042DE
      7300007B0000007B0000007B0000007B0000007B0000007B0000007300000073
      0000007300000073000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000808BD005284FF004A7BFF004273
      FF004273FF004273FF00396BFF00396BFF00294AEF004273FF00396BFF003163
      FF00295AFF00295AFF002152FF00184AF7001031CE000808B500000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C6B5A00FFFFFF00FFFFFF00FFFFFF00DECECE00DECECE00DECECE00DECE
      C600DECEC600DEC6C600DEC6C600DEC6BD00DEC6BD00DEC6B500DEBDB500DEBD
      AD00DEBDAD00DEBDA500DEBDA500DEBDAD00FFFFF700FFFFF700F7E7DE008463
      5200000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000084
      00009CFFB50084F7A50063EF8C005AEF8C005AEF840052E784004AE77B0042D6
      6B00007B00000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000008C8CE7002139DE005284FF004A7BFF004A7B
      FF004273FF004273FF00396BFF002952F7000808B5000810C6004273FF00396B
      FF00295AFF00295AFF002152FF00184AFF00184AEF000821B5003939C6000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFF700FFFFF700FFFFF700FFF7EF00F7F7EF00EFD6CE008C63
      5200000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000084
      00009CFFB50084F7A50063EF8C0063EF8C005AEF8C0052E784004AE77B0042D6
      6B00007B00000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000002929CE00527BF7005284FF004A7BFF004A7B
      FF004A7BFF004273FF00396BFF000008BD00000000008484E7000810C6004273
      FF003163FF00295AFF002152FF002152FF00184AF7001842DE000008AD008C8C
      DE00000000000000000000000000000000000000000000000000000000000000
      00009C6B5A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00E7DE
      D600DECEC600E7D6CE00DECEC600D6C6BD00CEB5AD00BDA59C0094736300AD8C
      8400000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB50084F7A50063EF940063EF8C005AEF8C005AEF840052E77B0042D6
      7300007B00000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000810CE006394FF005284FF00527BFF004A7B
      FF004A7BFF004273FF001029D6007B7BDE0000000000000000008484E7000818
      C6004273FF003163FF00295AFF002152FF00184AFF00184AF7001039CE000808
      B500000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00BDA5
      9400A5847300A58C7B00A5846B00A57B6300B58C6300946B5200A5847B000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB50084F7A5006BEF940063EF8C0063EF8C005AEF8C004AE77B0042D6
      6B00008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000007B7BE700314AE7006394FF005284FF005284FF00527B
      FF004A7BFF00315AF7002929C600000000000000000000000000000000007373
      DE001021CE003973FF002963FF002152FF002152FF00184AFF001842EF000821
      BD003939C6000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CEB5
      AD00C6AD9C00FFF7E700FFE7BD00FFD69C00C69C6B00A58C7B00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB50084F7A5006BF7940063EF8C0063EF8C005AEF8C004AE77B0042D6
      6B00008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000002929D6006B94FF006394FF005A8CFF005284FF00527B
      FF004A7BFF000008C60000000000000000000000000000000000000000000000
      00005A5AD6001829D600396BFF00295AFF002152FF00184AFF00184AF7001042
      DE000008B5008C8CDE0000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CEBD
      B500BDA58C00F7DEBD00F7CE9400C69C6B009C7B730000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB5008CF7A50073F794006BEF940063EF940063EF8C0052E7840042D6
      7300008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000005252DE003952E7007BADFF006394FF005A8CFF005284
      FF002142E7005252DE0000000000000000000000000000000000000000000000
      0000000000003939CE001839DE00316BFF002152FF001852FF00184AFF00184A
      FF001039E7001010B50000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D6CE
      C600B58C7300F7D69C00CE9C6B00A58473000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      00009CFFB5008CF7AD008CF7A5008CF7A50084F7A50084F7A5007BEF9C0052DE
      7B00008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000004242D6002129D6005A7BF700739CFF005284
      FF000808C6000000000000000000000000000000000000000000000000000000
      000000000000000000002929C6002142EF002963FF002152FF00184AFF000821
      DE000808BD006B6BDE0000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00D6C6
      BD00B5946B00CEA56B00A5847300000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      0000ADFFC6009CFFB5009CFFB5009CFFB5009CFFB50094FFB50094FFB50094FF
      AD00008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000A5A5EF004A4ADE000810CE001821
      D6008484E7000000000000000000000000000000000000000000000000000000
      00000000000000000000000000001818C6001839E7000810CE002121BD008484
      DE00000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700FFFFFF00CEBD
      B500A57B5A00A584730000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000008C
      0000008C0000008C0000008C0000008C0000008C000000840000008400000084
      0000008400000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000007B7B
      DE00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000003131C600ADADE700000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00009C735A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
      FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00B594
      8C00A58473000000000000000000000000000000000000000000000000000000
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
      00009C735A009C735A009C735A009C735A009C735A009C735A009C735A009C73
      5A009C6B5A00946B5A00946B5A00946B5A00946B5A00946B5A00946B5A00AD94
      8400000000000000000000000000000000000000000000000000000000000000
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
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000080000000200000000100010000000000000200000000000000000000
      000000000000000000000000FFFFFF00FFFFFFFFFFFFFFFFFFFFFFFF00000000
      FFFFFFFFFFFFFFFFF000000F00000000FFE007FFF0FFF9FFF000000F00000000
      FFE007FFE03FF07FF000000F00000000FFE007FFE01FE01FF000000F00000000
      FFE007FFC007C00FF000000100000000FFE007FFC0038007F000000100000000
      FFE007FFC0010007F000000100000000FFE007FFE0000003F000000100000000
      FFE007FFE0000003F000000100000000FFE007FFE0000007F000000F00000000
      C0000003E000000FF000000F00000000C0000003F800003FF000000F00000000
      C0000003FC00007FF000000F00000000C0000003FF0000FFF000000F00000000
      C0000003FF8001FFF000000F00000000C0000003FFC001FFF000000F00000000
      C0000003FF8000FFF000000F00000000C0000003FF80007FF000000F00000000
      C0000003FF00003FF000000F00000000C0000003FF00003FF000000F00000000
      FFE007FFFE00001FF000000F00000000FFE007FFFE00800FF000000F00000000
      FFE007FFFE00C00FF000001F00000000FFE007FFFC01E007F000003F00000000
      FFE007FFFC03F003F000007F00000000FFE007FFFC03F803F00000FF00000000
      FFE007FFFE07FC03F00001FF00000000FFE007FFFF07FE0FF00003FF00000000
      FFE007FFFFEFFF3FF00007FF00000000FFFFFFFFFFFFFFFFF0000FFF00000000
      FFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000000000000000000
      000000000000}
  end
  object datTruckSchedule: TADODataSet
    Connection = dmDeliverySchedule.dbMPCS
    CursorType = ctStatic
    BeforePost = datTruckScheduleBeforePost
    AfterPost = datTruckScheduleAfterPost
    OnNewRecord = datTruckScheduleNewRecord
    CommandText = 'SELECT *'#13#10'FROM TruckSchedule'#13#10'WHERE ID = :ID'
    Parameters = <
      item
        Name = 'ID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 64
    Top = 248
  end
  object dsTruckSchedule: TDataSource
    DataSet = datTruckSchedule
    Left = 64
    Top = 280
  end
  object datJobInfo: TADODataSet
    Connection = dmDeliverySchedule.dbMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT '#13#10#9'JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Sales_Initial'#13#10#9',J' +
      'D.Job_Name'#13#10#9',JD.Buyer'#13#10#9',JD.Owner'#13#10#9',CTL.Street_Num'#13#10#9',CTL.Stre' +
      'et_Name'#13#10#9',CTL.SuitePOBox'#13#10#9',JD.Job_Location'#13#10#9',CTL.State'#13#10#9',CTL' +
      '.Zip'#13#10#9',JD.ContractorID'#13#10#9',C.Name AS Contractor'#13#10#9',JD.JobStatus'#13 +
      #10#9',JD.Committed_Delivery_Date'#13#10#9',JD.Customer_Expected_Delivery'#13#10 +
      #9',JD.Delivery_Comments'#13#10#9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(J' +
      'D.JobNum AS VARCHAR(10)) ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39 +
      '+JD.Part END AS JobNumPart'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN custo' +
      'mteamlog CTL ON CTL.jobnum = JD.ID'#13#10#9'LEFT OUTER JOIN Contractor ' +
      'C ON C.ID = JD.ContractorID'#13#10'WHERE JD.ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 268
    Top = 153
  end
  object qryPOInfo: TADODataSet
    Connection = dmDeliverySchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    AfterOpen = qryPOInfoAfterOpen
    CommandText = 
      'DECLARE @TABLE TABLE (PONum INT, MaxSplit INT)'#13#10'INSERT INTO @TAB' +
      'LE'#13#10'SELECT ISNULL(PONumMain, PO_Num), MAX(SplitNumber) FROM _MTO' +
      '_PurchaseOrders WHERE SplitNumber > 1 GROUP BY ISNULL(PONumMain,' +
      ' PO_Num)'#13#10#13#10'SELECT '#13#10#9' PO.PO_Num'#13#10#9',PO.Date_Issued'#13#10#9',PO.Issued_' +
      'By'#13#10#9',PO.JobID'#13#10#9',PO.Department'#13#10#9',PO.Vendor'#13#10#9',PO.VendorID'#13#10#9',P' +
      'O.Description'#13#10#9',PO.ProductLine'#13#10#9',PO.Amount'#13#10#9',PO.OrderReferenc' +
      'e'#13#10#9',PO.ShippedDate'#13#10#9',PO.CostDate'#13#10#9',PO.CostBy'#13#10#9',PO.InstallPO'#13 +
      #10#9',PO.ApprovedDate'#13#10#9',PO.ApprovedBy'#13#10#9',PO.CancelledDate'#13#10#9',PO.Ca' +
      'ncelledBy'#13#10#9',PO.JobFolderLink'#13#10#9',CASE WHEN T.MaxSplit IS NULL TH' +
      'EN '#39'1 of 1'#39' ELSE  CAST(PO.SplitNumber AS VARCHAR(10))+'#39' of '#39'+CAS' +
      'T(T.MaxSplit AS VARCHAR(10)) END AS SplitCount'#13#10'FROM _vMTO_Purch' +
      'aseOrders PO'#13#10'LEFT OUTER JOIN @TABLE T ON T.PONum = ISNULL(PO.PO' +
      'NumMain, PO.PO_Num)'#13#10'WHERE PO.PO_Num = :PONum'
    Parameters = <
      item
        Name = 'PONum'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 772
    Top = 113
  end
  object dsJobInfo: TDataSource
    DataSet = datJobInfo
    Left = 300
    Top = 153
  end
  object dsPOInfo: TDataSource
    DataSet = qryPOInfo
    Left = 828
    Top = 113
  end
  object qryDrivers: TADODataSet
    Connection = dmDeliverySchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT EmployeeName '#13#10'FROM Install_Employees '#13#10'WHERE Title = '#39'Dr' +
      'iver'#39' '#13#10'Order BY EmployeeName'
    Parameters = <>
    Left = 443
    Top = 255
  end
  object qryHelpers: TADODataSet
    Connection = dmDeliverySchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT EmployeeName '#13#10'FROM Install_Employees '#13#10'WHERE Title = '#39'He' +
      'lper'#39' '#13#10'Order BY EmployeeName'
    Parameters = <>
    Left = 635
    Top = 399
  end
  object dsDrivers: TDataSource
    DataSet = qryDrivers
    Left = 443
    Top = 287
  end
  object dsHelpers: TDataSource
    DataSet = qryHelpers
    Left = 667
    Top = 399
  end
  object qryAddresses: TADODataSet
    Connection = dmDeliverySchedule.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID'#13#10#9',LocationName'#13#10#9',VendorID'#13#10#9',ISNULL(LocationName,'#39#39')' +
      '+ISNULL(StreetNumber,'#39#39') +'#39','#39'+ISNULL(StreetName,'#39#39')+'#39','#39'+ISNULL(C' +
      'ity,'#39#39') AS FullAddress '#13#10#9',StreetNumber'#13#10#9',StreetName'#13#10#9',SuitePO' +
      'Box'#13#10#9',City'#13#10#9',State'#13#10#9',ZipCode'#13#10'FROM VendorAddresses'#13#10'WHERE Ven' +
      'dorID = :VendorID'#13#10'UNION ALL'#13#10'SELECT 0'#13#10#9','#39'Job Address'#39#13#10#9',NULL'#13 +
      #10#9',ISNULL(JD.Job_Name,'#39#39')+ISNULL(JD.Street_Num,'#39#39') +'#39','#39'+ISNULL(J' +
      'D.Street_Name,'#39#39')+'#39','#39'+ISNULL(JD.Job_Location,'#39#39') AS FullAddress ' +
      #13#10#9',Street_Num'#13#10#9',Street_Name'#13#10#9',SuitePOBox'#13#10#9',JD.Job_Location'#13#10 +
      #9',State'#13#10#9',Zip'#13#10'FROM (SELECT JD.ID, JD.Job_Name, JD.Job_Location' +
      ', CTL.Street_Num, CTl.Street_Name, CTL.SuitePOBox, CTL.State, CT' +
      'L.Zip FROM PCJobData JD INNER JOIN customteamlog CTL ON CTL.jobn' +
      'um = JD.ID) JD'#13#10'WHERE JD.ID = :JobID'
    Parameters = <
      item
        Name = 'VendorID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 34
      end
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end>
    Left = 904
    Top = 265
  end
  object dsAddresses: TDataSource
    DataSet = cdsAddresses
    Left = 936
    Top = 297
  end
  object cdsAddresses: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspAddresses'
    Left = 904
    Top = 297
  end
  object dspAddresses: TDataSetProvider
    DataSet = qryAddresses
    Left = 936
    Top = 265
  end
end
