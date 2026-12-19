object frmHelpDeskMove: TfrmHelpDeskMove
  Left = 878
  Top = 28
  Caption = 'Move Request'
  ClientHeight = 855
  ClientWidth = 716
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
  object pnlEmployee: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 716
    Height = 160
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Employee Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object lblTitle: TLabel
      Left = 279
      Top = 85
      Width = 20
      Height = 13
      Caption = 'Title'
    end
    object lblTargetDT: TLabel
      Left = 472
      Top = 57
      Width = 87
      Height = 13
      Caption = 'Target Move Date'
    end
    object lblSupervisor: TLabel
      Left = 248
      Top = 57
      Width = 51
      Height = 13
      Caption = 'Supervisor'
    end
    object lblRequestedBy: TLabel
      Left = 232
      Top = 111
      Width = 67
      Height = 13
      Caption = 'Requested By'
    end
    object lblDepartment: TLabel
      Left = 18
      Top = 57
      Width = 57
      Height = 13
      Caption = 'Department'
    end
    object lblFirstName: TLabel
      Left = 24
      Top = 84
      Width = 51
      Height = 13
      Caption = 'First Name'
    end
    object lblLastName: TLabel
      Left = 25
      Top = 111
      Width = 50
      Height = 13
      Caption = 'Last Name'
    end
    object lblNote: TLabel
      Left = 18
      Top = 136
      Width = 341
      Height = 13
      Caption = 
        '*NOTE: Please Allow Up To 5 Business Days To Complete Your Reque' +
        'st'
    end
    object Label3: TLabel
      Left = 23
      Top = 26
      Width = 141
      Height = 13
      Caption = 'Select Employee to be Moved'
    end
    object edtSupervisor: TcxDBTextEdit
      Left = 305
      Top = 54
      DataBinding.DataField = 'Supervisor'
      DataBinding.DataSource = dsMove
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 145
    end
    object edtTargetDate: TcxDBDateEdit
      Left = 565
      Top = 54
      DataBinding.DataField = 'Target_DT'
      DataBinding.DataSource = dsMove
      Properties.Alignment.Horz = taCenter
      TabOrder = 7
      Width = 121
    end
    object edtFirstName: TcxDBTextEdit
      Left = 81
      Top = 81
      DataBinding.DataField = 'FirstName'
      DataBinding.DataSource = dsMove
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 121
    end
    object edtLastName: TcxDBTextEdit
      Left = 81
      Top = 108
      DataBinding.DataField = 'LastName'
      DataBinding.DataSource = dsMove
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 121
    end
    object edtDepartment: TcxDBTextEdit
      Left = 81
      Top = 54
      DataBinding.DataField = 'Department'
      DataBinding.DataSource = dsMove
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 121
    end
    object edtTitle: TcxDBTextEdit
      Left = 305
      Top = 81
      DataBinding.DataField = 'Title'
      DataBinding.DataSource = dsMove
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 145
    end
    object cbEmployee: TcxLookupComboBox
      Left = 170
      Top = 23
      Properties.Alignment.Horz = taCenter
      Properties.GridMode = True
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'FullName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsEmployees
      Properties.OnCloseUp = cbEmployeePropertiesCloseUp
      TabOrder = 0
      Width = 173
    end
    object cbRequestedBy: TcxDBLookupComboBox
      Left = 305
      Top = 108
      DataBinding.DataField = 'RequestedBy'
      DataBinding.DataSource = dsMove
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.GridMode = True
      Properties.KeyFieldNames = 'FullName'
      Properties.ListColumns = <
        item
          FieldName = 'FullName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsRequestBy
      TabOrder = 6
      Width = 145
    end
  end
  object pnlWorkStation: TJvCaptionPanel
    Left = 0
    Top = 201
    Width = 716
    Height = 273
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Workstation Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object lblLocation: TLabel
      Left = 35
      Top = 26
      Width = 40
      Height = 13
      Caption = 'Location'
    end
    object lblCheck1: TLabel
      Left = 154
      Top = 50
      Width = 96
      Height = 11
      Caption = '(Check All That Apply)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblCheck2: TLabel
      Left = 181
      Top = 94
      Width = 96
      Height = 11
      Caption = '(Check All That Apply)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblCheck3: TLabel
      Left = 171
      Top = 138
      Width = 96
      Height = 11
      Caption = '(Check All That Apply)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblTelco: TLabel
      Left = 23
      Top = 47
      Width = 127
      Height = 14
      Caption = 'Telecommunications:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label5: TLabel
      Left = 23
      Top = 90
      Width = 154
      Height = 14
      Caption = 'Computer Requirements:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label6: TLabel
      Left = 23
      Top = 135
      Width = 144
      Height = 14
      Caption = 'Computer Applications:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblSoftware: TLabel
      Left = 20
      Top = 173
      Width = 48
      Height = 13
      Caption = 'Software:'
    end
    object lblNotes: TLabel
      Left = 361
      Top = 175
      Width = 32
      Height = 13
      Caption = 'Notes:'
    end
    object edLocation: TcxDBTextEdit
      Left = 81
      Top = 23
      DataBinding.DataField = 'MoveTo'
      DataBinding.DataSource = dsMove
      TabOrder = 0
      Width = 369
    end
    object cbDeskPhone: TcxDBCheckBox
      Left = 49
      Top = 63
      Caption = 'Desk Phone'
      DataBinding.DataField = 'DeskPhone'
      DataBinding.DataSource = dsMove
      Properties.NullStyle = nssUnchecked
      Style.BorderColor = clWhite
      StyleDisabled.BorderColor = clWindowFrame
      StyleDisabled.TextColor = clWindowFrame
      StyleFocused.BorderColor = clWindowFrame
      StyleFocused.TextColor = clWindowFrame
      StyleHot.BorderColor = clWindowFrame
      StyleHot.TextColor = clWindowFrame
      TabOrder = 1
    end
    object cbMobilePhone: TcxDBCheckBox
      Left = 215
      Top = 63
      Caption = 'Mobile Phone'
      DataBinding.DataField = 'MobilePhone'
      DataBinding.DataSource = dsMove
      Properties.NullStyle = nssUnchecked
      TabOrder = 2
    end
    object cbiPad: TcxDBCheckBox
      Left = 370
      Top = 63
      Caption = 'Tablet'
      DataBinding.DataField = 'iPad'
      DataBinding.DataSource = dsMove
      Properties.NullStyle = nssUnchecked
      TabOrder = 3
    end
    object cbCompReqStandard: TcxDBCheckBox
      Left = 49
      Top = 107
      Caption = 'Standard Desktop'
      DataBinding.DataField = 'CompReq_Standard'
      DataBinding.DataSource = dsMove
      Properties.NullStyle = nssUnchecked
      TabOrder = 4
    end
    object cbCompReqEng: TcxDBCheckBox
      Left = 215
      Top = 107
      Caption = 'Engineering Desktop'
      DataBinding.DataField = 'CompReq_Eng'
      DataBinding.DataSource = dsMove
      Properties.NullStyle = nssUnchecked
      TabOrder = 5
    end
    object cbCompAppStandard: TcxDBCheckBox
      Left = 49
      Top = 151
      Caption = 'Standard Applications'
      DataBinding.DataField = 'CompApp_Standard'
      DataBinding.DataSource = dsMove
      Properties.NullStyle = nssUnchecked
      StyleDisabled.BorderColor = clNone
      TabOrder = 6
    end
    object cbCompAppAdobe: TcxDBCheckBox
      Left = 215
      Top = 151
      Caption = 'Adobe PDF Creator'
      DataBinding.DataField = 'CompApp_Adobe'
      DataBinding.DataSource = dsMove
      Properties.NullStyle = nssUnchecked
      TabOrder = 7
    end
    object cbCompAppCabware: TcxDBCheckBox
      Left = 370
      Top = 151
      Caption = 'Cabnetware'
      DataBinding.DataField = 'CompApp_Cabware'
      DataBinding.DataSource = dsMove
      Properties.NullStyle = nssUnchecked
      TabOrder = 8
    end
    object cbCompAppAcc: TcxDBCheckBox
      Left = 492
      Top = 150
      Caption = 'Accelicad'
      DataBinding.DataField = 'CompApp_Acc'
      DataBinding.DataSource = dsMove
      Properties.NullStyle = nssUnchecked
      TabOrder = 9
    end
    object memSoftware: TcxDBMemo
      Left = 17
      Top = 192
      DataBinding.DataField = 'SoftwareNotes'
      DataBinding.DataSource = dsMove
      Properties.ScrollBars = ssVertical
      TabOrder = 10
      Height = 68
      Width = 325
    end
    object memNotes: TcxDBMemo
      Left = 361
      Top = 192
      DataBinding.DataField = 'CompApp_Notes'
      DataBinding.DataSource = dsMove
      Properties.ScrollBars = ssVertical
      TabOrder = 11
      Height = 68
      Width = 325
    end
  end
  object pnlITUse: TJvCaptionPanel
    Left = 0
    Top = 474
    Width = 716
    Height = 381
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'For IT Use'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object lblAssignedTo: TLabel
      Left = 17
      Top = 26
      Width = 58
      Height = 13
      Caption = 'Assigned To'
    end
    object lblTech: TLabel
      Left = 531
      Top = 26
      Width = 27
      Height = 13
      Caption = 'Tech:'
    end
    object lblDate: TLabel
      Left = 617
      Top = 26
      Width = 27
      Height = 13
      Caption = 'Date:'
    end
    object lblADUID: TLabel
      Left = 65
      Top = 55
      Width = 61
      Height = 13
      Caption = 'A.D. User ID'
    end
    object lblPCTID: TLabel
      Left = 34
      Top = 82
      Width = 92
      Height = 13
      Caption = 'PCT-Today User ID'
    end
    object lblAccount: TLabel
      Left = 87
      Top = 109
      Width = 39
      Height = 13
      Caption = 'Account'
    end
    object lblTelNum: TLabel
      Left = 36
      Top = 136
      Width = 90
      Height = 13
      Caption = 'Telephone Number'
    end
    object lblEmail: TLabel
      Left = 102
      Top = 163
      Width = 24
      Height = 13
      Caption = 'Email'
    end
    object lblMobileNum: TLabel
      Left = 56
      Top = 190
      Width = 70
      Height = 13
      Caption = 'Mobile Number'
    end
    object lblFaxNum: TLabel
      Left = 68
      Top = 217
      Width = 58
      Height = 13
      Caption = 'Fax Number'
    end
    object lblSysID: TLabel
      Left = 17
      Top = 244
      Width = 109
      Height = 13
      Caption = 'System ID-Service Tag'
    end
    object lblMonitor: TLabel
      Left = 267
      Top = 244
      Width = 82
      Height = 13
      Caption = 'Monitor Asset No'
    end
    object Label18: TLabel
      Left = 279
      Top = 136
      Width = 20
      Height = 13
      Caption = 'Ext.'
    end
    object lblADPass: TLabel
      Left = 278
      Top = 55
      Width = 71
      Height = 13
      Caption = 'A.D. Password'
    end
    object lblCompDT: TLabel
      Left = 454
      Top = 337
      Width = 71
      Height = 13
      Caption = 'Complete Date'
    end
    object Label2: TLabel
      Left = 454
      Top = 310
      Width = 66
      Height = 13
      Caption = 'Completed By'
    end
    object Label38: TLabel
      Left = 383
      Top = 269
      Width = 110
      Height = 13
      Alignment = taRightJustify
      Caption = 'Seating Chart Updated'
    end
    object edPCTUID: TcxDBTextEdit
      Left = 132
      Top = 79
      DataBinding.DataField = 'PCTUID'
      DataBinding.DataSource = dsMove
      TabOrder = 4
      Width = 121
    end
    object dePCTUID_DT: TcxDBDateEdit
      Left = 594
      Top = 79
      DataBinding.DataField = 'PCTUID_DT'
      DataBinding.DataSource = dsMove
      Properties.Alignment.Horz = taCenter
      TabOrder = 5
      Width = 80
    end
    object edAccount: TcxDBTextEdit
      Left = 132
      Top = 106
      DataBinding.DataField = 'Account'
      DataBinding.DataSource = dsMove
      TabOrder = 6
      Width = 121
    end
    object edUID: TcxDBTextEdit
      Left = 132
      Top = 52
      DataBinding.DataField = 'UID'
      DataBinding.DataSource = dsMove
      TabOrder = 1
      Width = 121
    end
    object edUID_Pas: TcxDBTextEdit
      Left = 355
      Top = 52
      DataBinding.DataField = 'UID_Pas'
      DataBinding.DataSource = dsMove
      TabOrder = 2
      Width = 121
    end
    object deUID_DT: TcxDBDateEdit
      Left = 594
      Top = 52
      DataBinding.DataField = 'UID_DT'
      DataBinding.DataSource = dsMove
      Properties.Alignment.Horz = taCenter
      TabOrder = 3
      Width = 80
    end
    object edTeleNum: TcxDBTextEdit
      Left = 132
      Top = 133
      DataBinding.DataField = 'TeleNum'
      DataBinding.DataSource = dsMove
      TabOrder = 8
      Width = 121
    end
    object deTeleNum_DT: TcxDBDateEdit
      Left = 594
      Top = 133
      DataBinding.DataField = 'TeleNum_DT'
      DataBinding.DataSource = dsMove
      Properties.Alignment.Horz = taCenter
      TabOrder = 10
      Width = 80
    end
    object edEmail: TcxDBTextEdit
      Left = 132
      Top = 160
      DataBinding.DataField = 'Email'
      DataBinding.DataSource = dsMove
      TabOrder = 11
      Width = 121
    end
    object deEmail_DT: TcxDBDateEdit
      Left = 594
      Top = 160
      DataBinding.DataField = 'Email_DT'
      DataBinding.DataSource = dsMove
      Properties.Alignment.Horz = taCenter
      TabOrder = 12
      Width = 80
    end
    object edMobileNum: TcxDBTextEdit
      Left = 132
      Top = 187
      DataBinding.DataField = 'MobileNum'
      DataBinding.DataSource = dsMove
      TabOrder = 13
      Width = 121
    end
    object deMobileNum_DT: TcxDBDateEdit
      Left = 594
      Top = 187
      DataBinding.DataField = 'MobileNum_DT'
      DataBinding.DataSource = dsMove
      Properties.Alignment.Horz = taCenter
      TabOrder = 14
      Width = 80
    end
    object edFaxNum: TcxDBTextEdit
      Left = 132
      Top = 214
      DataBinding.DataField = 'FaxNum'
      DataBinding.DataSource = dsMove
      TabOrder = 15
      Width = 121
    end
    object deFaxNum_DT: TcxDBDateEdit
      Left = 594
      Top = 214
      DataBinding.DataField = 'FaxNum_DT'
      DataBinding.DataSource = dsMove
      Properties.Alignment.Horz = taCenter
      TabOrder = 16
      Width = 80
    end
    object edSysIDTag: TcxDBTextEdit
      Left = 132
      Top = 241
      DataBinding.DataField = 'SysIDTag'
      DataBinding.DataSource = dsMove
      TabOrder = 17
      Width = 121
    end
    object edSysMonitorNum: TcxDBTextEdit
      Left = 355
      Top = 241
      DataBinding.DataField = 'SysMonitorNum'
      DataBinding.DataSource = dsMove
      TabOrder = 18
      Width = 121
    end
    object deSys_DT: TcxDBDateEdit
      Left = 594
      Top = 241
      DataBinding.DataField = 'Sys_DT'
      DataBinding.DataSource = dsMove
      Properties.Alignment.Horz = taCenter
      TabOrder = 19
      Width = 80
    end
    object deCompleteDT: TcxDBDateEdit
      Left = 531
      Top = 334
      DataBinding.DataField = 'Complete_DT'
      DataBinding.DataSource = dsMove
      Properties.Alignment.Horz = taCenter
      TabOrder = 20
      Width = 121
    end
    object edEXT: TcxDBTextEdit
      Left = 305
      Top = 133
      DataBinding.DataField = 'EXT'
      DataBinding.DataSource = dsMove
      TabOrder = 9
      Width = 38
    end
    object edAccountDT: TcxDBDateEdit
      Left = 594
      Top = 106
      DataBinding.DataField = 'Account_DT'
      DataBinding.DataSource = dsMove
      Properties.Alignment.Horz = taCenter
      TabOrder = 7
      Width = 80
    end
    object cbEmailNotifyAssigned: TcxCheckBox
      Left = 232
      Top = 23
      Caption = 'Notify Assigned To?'
      Properties.NullStyle = nssUnchecked
      TabOrder = 0
    end
    object cbUIDTech: TcxDBLookupComboBox
      Left = 499
      Top = 52
      DataBinding.DataField = 'UID_Tech'
      DataBinding.DataSource = dsMove
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'UserID'
      Properties.ListColumns = <
        item
          FieldName = 'FullName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsTech
      Properties.OnChange = cbUIDTechPropertiesChange
      TabOrder = 21
      Width = 89
    end
    object cbPCTUIDTech: TcxDBLookupComboBox
      Left = 499
      Top = 79
      DataBinding.DataField = 'PCTUID_Tech'
      DataBinding.DataSource = dsMove
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'UserID'
      Properties.ListColumns = <
        item
          FieldName = 'FullName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsTech
      Properties.OnChange = cbPCTUIDTechPropertiesChange
      TabOrder = 22
      Width = 89
    end
    object cbAccountTech: TcxDBLookupComboBox
      Left = 499
      Top = 106
      DataBinding.DataField = 'Account_Tech'
      DataBinding.DataSource = dsMove
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'UserID'
      Properties.ListColumns = <
        item
          FieldName = 'FullName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsTech
      Properties.OnChange = cbAccountTechPropertiesChange
      TabOrder = 23
      Width = 89
    end
    object cbTeleNumTech: TcxDBLookupComboBox
      Left = 499
      Top = 133
      DataBinding.DataField = 'TeleNum_Tech'
      DataBinding.DataSource = dsMove
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'UserID'
      Properties.ListColumns = <
        item
          FieldName = 'FullName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsTech
      Properties.OnChange = cbTeleNumTechPropertiesChange
      TabOrder = 24
      Width = 89
    end
    object cbEmailTech: TcxDBLookupComboBox
      Left = 499
      Top = 160
      DataBinding.DataField = 'Email_Tech'
      DataBinding.DataSource = dsMove
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'UserID'
      Properties.ListColumns = <
        item
          FieldName = 'FullName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsTech
      Properties.OnChange = cbEmailTechPropertiesChange
      TabOrder = 25
      Width = 89
    end
    object cbMobileNumTech: TcxDBLookupComboBox
      Left = 499
      Top = 189
      DataBinding.DataField = 'MobileNum_Tech'
      DataBinding.DataSource = dsMove
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'UserID'
      Properties.ListColumns = <
        item
          FieldName = 'FullName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsTech
      Properties.OnChange = cbMobileNumTechPropertiesChange
      TabOrder = 26
      Width = 89
    end
    object cbFaxNumTech: TcxDBLookupComboBox
      Left = 499
      Top = 216
      DataBinding.DataField = 'FaxNum_Tech'
      DataBinding.DataSource = dsMove
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'UserID'
      Properties.ListColumns = <
        item
          FieldName = 'FullName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsTech
      Properties.OnChange = cbFaxNumTechPropertiesChange
      TabOrder = 27
      Width = 89
    end
    object cbSysTech: TcxDBLookupComboBox
      Left = 499
      Top = 241
      DataBinding.DataField = 'Sys_Tech'
      DataBinding.DataSource = dsMove
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'UserID'
      Properties.ListColumns = <
        item
          FieldName = 'FullName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsTech
      Properties.OnChange = cbSysTechPropertiesChange
      TabOrder = 28
      Width = 89
    end
    object cbCompletedBy: TcxDBLookupComboBox
      Left = 531
      Top = 307
      DataBinding.DataField = 'CompletedBy'
      DataBinding.DataSource = dsMove
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'UserID'
      Properties.ListColumns = <
        item
          FieldName = 'FullName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsTech
      Properties.OnChange = cbCompletedByPropertiesChange
      TabOrder = 31
      Width = 121
    end
    object cbAssign: TcxDBLookupComboBox
      Left = 81
      Top = 23
      DataBinding.DataField = 'CompletedBy'
      DataBinding.DataSource = dsMove
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'UserID'
      Properties.ListColumns = <
        item
          FieldName = 'FullName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsTech
      Properties.OnChange = cbCompletedByPropertiesChange
      TabOrder = 32
      Width = 121
    end
    object cbSeatingChartUpdatedBy: TcxDBLookupComboBox
      Left = 499
      Top = 266
      DataBinding.DataField = 'SeatingChartUpdatedBy'
      DataBinding.DataSource = dsMove
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'UserID'
      Properties.ListColumns = <
        item
          FieldName = 'FullName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsTech
      Properties.OnChange = cbSeatingChartUpdatedByPropertiesChange
      TabOrder = 29
      Width = 89
    end
    object edtSeatingChartUpdatedDate: TcxDBDateEdit
      Left = 594
      Top = 266
      DataBinding.DataField = 'SeatingChartUpdatedDate'
      DataBinding.DataSource = dsMove
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      TabOrder = 30
      Width = 80
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 716
    Height = 41
    Align = alTop
    TabOrder = 2
    object Label1: TLabel
      Left = 462
      Top = 1
      Width = 253
      Height = 39
      Align = alRight
      Caption = 'Move Request Form  '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -27
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ExplicitHeight = 33
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 219
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = dmHelpDeskRequest.imgList
      ParentColor = False
      TabOrder = 0
      object ToolButton3: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnPost: TToolButton
        Left = 8
        Top = 0
        Action = acSave
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 0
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
      object ToolButton2: TToolButton
        Left = 211
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 0
        Style = tbsSeparator
      end
    end
    object btnSeatingChart: TButton
      Left = 264
      Top = 9
      Width = 124
      Height = 25
      Caption = 'Seating Chart'
      TabOrder = 1
      OnClick = btnSeatingChartClick
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link2
    Version = 0
    Left = 445
    Top = 52
    PixelsPerInch = 96
    object dxComponentPrinter1Link2: TdxCustomContainerReportLink
      Active = True
      Component = Owner
      PageNumberFormat = pnfNumeral
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45663.536436458340000000
      ShrinkToPageWidth = True
      TimeFormat = 0
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
  end
  object dsMove: TDataSource
    DataSet = datMove
    Left = 616
    Top = 301
  end
  object ActionList1: TActionList
    Images = dmHelpDeskRequest.imgList
    OnUpdate = ActionList1Update
    Left = 412
    Top = 52
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Change'
      ImageIndex = 11
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      OnExecute = acCancelExecute
    end
  end
  object dsEmployees: TDataSource
    DataSet = qryEmployees
    Left = 568
    Top = 431
  end
  object dsRequestBy: TDataSource
    DataSet = qryRequestBy
    Left = 500
    Top = 152
  end
  object dsTech: TDataSource
    DataSet = qryTech
    Left = 416
    Top = 451
  end
  object qryEmployees: TFDQuery
    Connection = dmHelpDeskRequest.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'E.ID'
      #9',E.FullName'
      #9',E.FirstName'
      #9',E.LastName'
      #9',E.ManagerID'
      #9',M.FullName AS Manager'
      #9',E.JobTitleID'
      #9',JT.FriendlyName AS Title'
      #9',E.MainDepartmentID'
      #9',E.DepartmentID'
      #9',D.FriendlyName AS Department'
      'FROM HR.dbo.Employees E'
      #9'LEFT OUTER JOIN HR.dbo.Employees M ON M.ID = E.ManagerID'
      #9'LEFT OUTER JOIN HR.dbo.JobTitles JT ON JT.ID = E.JobTitleID '
      #9'LEFT OUTER JOIN HR.dbo.Departments D ON D.ID = E.DepartmentID'
      'WHERE E.StatusID = 1'
      'ORDER BY E.FullName')
    Left = 536
    Top = 432
  end
  object qryRequestBy: TFDQuery
    Connection = dmHelpDeskRequest.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'E.ID'
      #9',E.FullName'
      #9',E.FirstName'
      #9',E.LastName'
      #9',E.DepartmentID'
      #9',E.MainDepartmentID'
      'FROM HR.dbo.Employees E'
      'WHERE E.StatusID = 1 AND E.MainDepartmentID = :MainDepartmentID'
      'ORDER BY E.FullName')
    Left = 464
    Top = 153
    ParamData = <
      item
        Name = 'MAINDEPARTMENTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object datMove: TFDQuery
    BeforePost = datMoveBeforePost
    OnNewRecord = datMoveNewRecord
    Connection = dmHelpDeskRequest.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM NewUserMove'
      'WHERE ID = :ID')
    Left = 584
    Top = 302
    ParamData = <
      item
        Name = 'ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryAllowHelpdesk: TFDQuery
    Connection = dmHelpDeskRequest.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT'
      #9' UserID'
      #9',ISNULL(AllowHelpDesk,0) = 1'
      'FROM [gasBinder].[dbo].[Users]'
      'WHERE UserID = :UserID')
    Left = 600
    Top = 243
    ParamData = <
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryTech: TFDQuery
    Connection = dmHelpDeskRequest.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT FullName, UserID'
      'FROM gasBinder.dbo.Users '
      'WHERE AllowHelpDesk = '#39'True'#39
      'ORDER BY FullName')
    Left = 384
    Top = 451
  end
  object spSendSQLEmail: TFDStoredProc
    Connection = dmHelpDeskRequest.conMPCS
    StoredProcName = 'mpcs.dbo.spSendSQLEmail'
    Left = 592
    Top = 137
    ParamData = <
      item
        Position = 1
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        ParamType = ptResult
      end
      item
        Position = 2
        Name = '@USER'
        DataType = ftMemo
        ParamType = ptInput
        Size = 2147483647
      end
      item
        Position = 3
        Name = '@RECIPIENTS'
        DataType = ftMemo
        ParamType = ptInput
        Size = 2147483647
      end
      item
        Position = 4
        Name = '@SUBJECT'
        DataType = ftMemo
        ParamType = ptInput
        Size = 2147483647
      end
      item
        Position = 5
        Name = '@HTMLBODY'
        DataType = ftMemo
        ParamType = ptInput
        Size = 2147483647
      end
      item
        Position = 6
        Name = '@ATTACHMENT'
        DataType = ftMemo
        ParamType = ptInput
        Size = 2147483647
      end>
  end
  object qryRecipients: TFDQuery
    Connection = dmHelpDeskRequest.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM gasBinder.dbo.Users '
      'WHERE FullName = :FullName')
    Left = 392
    Top = 640
    ParamData = <
      item
        Name = 'FULLNAME'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
end
