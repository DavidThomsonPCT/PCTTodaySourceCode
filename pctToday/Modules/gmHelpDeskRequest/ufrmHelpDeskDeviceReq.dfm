object frmHelpDeskDeviceReq: TfrmHelpDeskDeviceReq
  Left = 913
  Top = 21
  Caption = 'Mobile Device Request Form'
  ClientHeight = 919
  ClientWidth = 776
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
    Width = 776
    Height = 39
    ButtonHeight = 38
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmHelpDeskRequest.imgList
    TabOrder = 0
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
      Left = 47
      Top = 0
      Action = acCancel
    end
    object ToolButton3: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
      ImageIndex = 1
      Style = tbsSeparator
    end
    object PCTPrint1: TPCTPrint
      Left = 94
      Top = 0
      Hint = 'Print'
      ImageIndex = 3
      ParentShowHint = False
      ShowHint = True
    end
    object PCTPrintPreview1: TPCTPrintPreview
      Left = 133
      Top = 0
      Hint = 'Print Preview'
      Caption = 'PCTPrintPreview1'
      ImageIndex = 4
      ParentShowHint = False
      ShowHint = True
    end
    object ToolButton2: TToolButton
      Left = 172
      Top = 0
      Width = 8
      Caption = 'ToolButton2'
      ImageIndex = 0
      Style = tbsSeparator
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 39
    Width = 776
    Height = 191
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'User/Device Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object lblReqDate: TLabel
      Left = 28
      Top = 42
      Width = 59
      Height = 15
      Caption = 'Target Date'
    end
    object lblUserName: TLabel
      Left = 290
      Top = 42
      Width = 58
      Height = 15
      Caption = 'User Name'
    end
    object lblDepartment: TLabel
      Left = 551
      Top = 42
      Width = 63
      Height = 15
      Caption = 'Department'
    end
    object lblPhoneNum: TLabel
      Left = 304
      Top = 69
      Width = 44
      Height = 15
      Caption = 'Phone #'
    end
    object lblIMEI: TLabel
      Left = 581
      Top = 69
      Width = 33
      Height = 15
      Caption = 'IMEI #'
    end
    object lblCheck2: TLabel
      Left = 81
      Top = 104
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
    object lblServices: TLabel
      Left = 18
      Top = 103
      Width = 53
      Height = 14
      Caption = 'Services:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label1: TLabel
      Left = 504
      Top = 127
      Width = 30
      Height = 15
      Caption = 'Other'
    end
    object Label21: TLabel
      Left = 23
      Top = 69
      Width = 64
      Height = 15
      Caption = 'Service Type'
    end
    object lblNote: TLabel
      Left = 16
      Top = 156
      Width = 366
      Height = 15
      Caption = 
        '*NOTE: Please Allow Up To 5 Business Days To Complete Your Reque' +
        'st'
    end
    object edRequestDT: TcxDBDateEdit
      Left = 93
      Top = 39
      DataBinding.DataField = 'ReqDT'
      DataBinding.DataSource = dsDevice
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      TabOrder = 0
      Width = 121
    end
    object edDepartment: TcxDBTextEdit
      Left = 620
      Top = 39
      DataBinding.DataField = 'Dept'
      DataBinding.DataSource = dsDevice
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
      Width = 121
    end
    object edPhoneNum: TcxDBTextEdit
      Left = 354
      Top = 66
      DataBinding.DataField = 'Phone_Num'
      DataBinding.DataSource = dsDevice
      Properties.Alignment.Horz = taCenter
      TabOrder = 3
      Width = 121
    end
    object edIMEINum: TcxDBTextEdit
      Left = 620
      Top = 66
      DataBinding.DataField = 'IMEI_Num'
      DataBinding.DataSource = dsDevice
      Properties.Alignment.Horz = taCenter
      TabOrder = 4
      Width = 121
    end
    object memAddDevice: TcxDBMemo
      Left = 538
      Top = 124
      DataBinding.DataField = 'Add_Device'
      DataBinding.DataSource = dsDevice
      Properties.ScrollBars = ssVertical
      TabOrder = 8
      Height = 45
      Width = 203
    end
    object cbEmail: TcxDBCheckBox
      Left = 16
      Top = 124
      Caption = 'Email'
      DataBinding.DataField = 'Email'
      DataBinding.DataSource = dsDevice
      Properties.NullStyle = nssUnchecked
      TabOrder = 5
    end
    object cbDropBox: TcxDBCheckBox
      Left = 180
      Top = 124
      Caption = 'Drop Box'
      DataBinding.DataField = 'DropBox'
      DataBinding.DataSource = dsDevice
      Properties.NullStyle = nssUnchecked
      TabOrder = 6
    end
    object cbCometTracker: TcxDBCheckBox
      Left = 350
      Top = 124
      Caption = 'Comet Tracker'
      DataBinding.DataField = 'Comet_Tracker'
      DataBinding.DataSource = dsDevice
      Properties.NullStyle = nssUnchecked
      TabOrder = 7
    end
    object cbRequest: TcxDBComboBox
      Left = 93
      Top = 66
      DataBinding.DataField = 'Request'
      DataBinding.DataSource = dsDevice
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Activation'
        'Disconnect'
        'Repair'
        'Other')
      TabOrder = 2
      Width = 121
    end
    object cbRequestedBy: TcxDBLookupComboBox
      Left = 354
      Top = 39
      DataBinding.DataField = 'RequestedBy'
      DataBinding.DataSource = dsDevice
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'FullName'
      Properties.ListColumns = <
        item
          FieldName = 'FullName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsRequestedBy
      TabOrder = 9
      Width = 121
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 230
    Width = 776
    Height = 393
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Please Read'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object sbUserSig: TShape
      Left = 9
      Top = 323
      Width = 751
      Height = 28
      Shape = stRoundRect
    end
    object Label2: TLabel
      Left = 9
      Top = 31
      Width = 513
      Height = 11
      Caption = 
        'The above named person is responsible for the items listed above' +
        '. If lost, stolen or damaged, I am responsible for its return.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 9
      Top = 45
      Width = 463
      Height = 11
      Caption = 
        'I am responsible for the item to be in good working condition up' +
        'on return, and for cost of repairs or replacement.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label4: TLabel
      Left = 9
      Top = 60
      Width = 521
      Height = 11
      Caption = 
        'I am also responsible for paying for non-work related minute ove' +
        'rages and other non-work related costs that may be incurred.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label5: TLabel
      Left = 534
      Top = 59
      Width = 175
      Height = 11
      Caption = '(i.e. 411 calls, text messages, data, etc...).'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label6: TLabel
      Left = 9
      Top = 80
      Width = 293
      Height = 13
      Caption = 'Prohibited Use of Company Cell Phone While Driving:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label7: TLabel
      Left = 9
      Top = 100
      Width = 583
      Height = 11
      Caption = 
        'CVC-23123 - California law prohibits the use of cell phones not ' +
        'equipped with total hands-free accessories while operating any m' +
        'otor vehicle.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -9
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label8: TLabel
      Left = 9
      Top = 115
      Width = 466
      Height = 11
      Caption = 
        'CVC-23123.5 - This also applies to all forms of text-based commu' +
        'nications including email and instant messaging.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -9
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label9: TLabel
      Left = 9
      Top = 130
      Width = 414
      Height = 11
      Caption = 
        'This also applies to any form of navigation tools on a cell phon' +
        'e unless using a stationary dash dock.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -9
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label10: TLabel
      Left = 9
      Top = 149
      Width = 698
      Height = 11
      Caption = 
        'Use of a cell phone or dedicated portable GPS unit mounted to an' +
        ' appropriate location (CVC-26708) on the windshield or on the da' +
        'sh is permitted so long as its use is not'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label11: TLabel
      Left = 9
      Top = 163
      Width = 127
      Height = 11
      Caption = 'construed as distracted driving.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label12: TLabel
      Left = 9
      Top = 178
      Width = 757
      Height = 11
      Caption = 
        'Also as a Precision Cabinets policy, employees on a company busi' +
        'ness and/or company time will be held liable for any infractions' +
        ' or fines incurred should a violation citation be issued. '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label13: TLabel
      Left = 9
      Top = 192
      Width = 751
      Height = 11
      Caption = 
        'If your job requires you to keep your cell phone turned on while' +
        ' you are driving, you must use a hands free device/accessory and' +
        ' safely pull off the road before conducting company'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label14: TLabel
      Left = 9
      Top = 206
      Width = 37
      Height = 11
      Caption = 'business.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label15: TLabel
      Left = 50
      Top = 206
      Width = 625
      Height = 11
      Caption = 
        'Under NO circumstances should employees place phone calls while ' +
        'operating a motor vehicle while driving on company business and/' +
        'or company time.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label16: TLabel
      Left = 9
      Top = 220
      Width = 407
      Height = 11
      Caption = 
        'Violating this policy is a violation of California Motor Vehicle' +
        ' law and a violation of company rules.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label17: TLabel
      Left = 9
      Top = 244
      Width = 271
      Height = 13
      Caption = 'Prohibiting Personal Use of Company Cell Phone:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label18: TLabel
      Left = 9
      Top = 266
      Width = 698
      Height = 11
      Caption = 
        'Employees who are provided a company cell phone may use the phon' +
        'e for both business and personal uses if they wish, but personal' +
        ' use MUST be kept to a minimum.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label19: TLabel
      Left = 9
      Top = 281
      Width = 441
      Height = 11
      Caption = 
        'Phone logs will be audited regularly to ensure no unauthorized o' +
        'r over usage of personal calls has occurred.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object Label20: TLabel
      Left = 9
      Top = 295
      Width = 494
      Height = 11
      Caption = 
        'Please see Cell Phone Policy in the Employee Handbook for more d' +
        'etail. By signing below I agree to the above terms.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -9
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblUserSig: TLabel
      Left = 9
      Top = 359
      Width = 84
      Height = 13
      Caption = 'User Signature'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblUserSigDT: TLabel
      Left = 202
      Top = 359
      Width = 27
      Height = 13
      Caption = 'Date'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblMgrSig: TLabel
      Left = 344
      Top = 359
      Width = 168
      Height = 13
      Caption = 'Managers Approval Signature'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblMgrSigDT: TLabel
      Left = 662
      Top = 359
      Width = 27
      Height = 13
      Caption = 'Date'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
  end
  object JvCaptionPanel3: TJvCaptionPanel
    Left = 0
    Top = 623
    Width = 776
    Height = 296
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'IT & Accounting Use Below'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -11
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    OutlookLook = True
    ParentFont = False
    Resizable = False
    TabOrder = 2
    object sbApprovalSig: TShape
      Left = 9
      Top = 224
      Width = 751
      Height = 28
      Shape = stRoundRect
    end
    object lblPlan: TLabel
      Left = 78
      Top = 39
      Width = 20
      Height = 13
      Caption = 'Plan'
    end
    object lblEmpPay: TLabel
      Left = 496
      Top = 39
      Width = 118
      Height = 13
      Caption = 'Employee Payroll Deduct'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
    object lblPhoneModel: TLabel
      Left = 26
      Top = 66
      Width = 72
      Height = 13
      Caption = 'Phone Model #'
    end
    object lblPhoneCost: TLabel
      Left = 312
      Top = 66
      Width = 55
      Height = 13
      Caption = 'Phone Cost'
    end
    object lblCostPerMonth: TLabel
      Left = 540
      Top = 66
      Width = 74
      Height = 13
      Caption = 'Cost Per Month'
    end
    object lblActivationTech: TLabel
      Left = 24
      Top = 108
      Width = 74
      Height = 13
      Caption = 'Activation Tech'
    end
    object lblActivationDT: TLabel
      Left = 293
      Top = 108
      Width = 74
      Height = 13
      Caption = 'Activation Date'
    end
    object lblEmailTech: TLabel
      Left = 48
      Top = 135
      Width = 50
      Height = 13
      Caption = 'Email Tech'
    end
    object lblEmailDT: TLabel
      Left = 317
      Top = 135
      Width = 50
      Height = 13
      Caption = 'Email Date'
    end
    object lblDropBoxTech: TLabel
      Left = 28
      Top = 162
      Width = 70
      Height = 13
      Caption = 'Drop Box Tech'
    end
    object lblDropBoxDT: TLabel
      Left = 297
      Top = 162
      Width = 70
      Height = 13
      Caption = 'Drop Box Date'
    end
    object lblCometTech: TLabel
      Left = 2
      Top = 189
      Width = 96
      Height = 13
      Caption = 'Comet Tracker Tech'
    end
    object lblCometDT: TLabel
      Left = 271
      Top = 189
      Width = 96
      Height = 13
      Caption = 'Comet Tracker Date'
    end
    object lblConApprovalSig: TLabel
      Left = 9
      Top = 260
      Width = 168
      Height = 13
      Caption = 'Controller Approval Signature'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblConSigDT: TLabel
      Left = 467
      Top = 260
      Width = 27
      Height = 13
      Caption = 'Date'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label22: TLabel
      Left = 556
      Top = 189
      Width = 58
      Height = 13
      Caption = 'Closed Date'
    end
    object edMobilePlan: TcxDBTextEdit
      Left = 104
      Top = 36
      DataBinding.DataField = 'Mobile_Plan'
      DataBinding.DataSource = dsDevice
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      Width = 156
    end
    object cbEmpPayDeduct: TcxDBCurrencyEdit
      Left = 620
      Top = 36
      DataBinding.DataField = 'EmpPayDeduct'
      ParentFont = False
      Properties.DecimalPlaces = 2
      Properties.DisplayFormat = '$,0.00;($,0.00)'
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clRed
      Style.Font.Height = -11
      Style.Font.Name = 'Tahoma'
      Style.Font.Style = []
      Style.IsFontAssigned = True
      TabOrder = 1
      Width = 121
    end
    object edPhoneModelNum: TcxDBTextEdit
      Left = 104
      Top = 63
      DataBinding.DataField = 'PhoneModelNum'
      DataBinding.DataSource = dsDevice
      Properties.Alignment.Horz = taCenter
      TabOrder = 2
      Width = 121
    end
    object cbCostPerMonth: TcxDBCurrencyEdit
      Left = 620
      Top = 63
      DataBinding.DataField = 'CostPerMonth'
      DataBinding.DataSource = dsDevice
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 2
      Properties.DisplayFormat = '$,0.00;($,0.00)'
      TabOrder = 4
      Width = 53
    end
    object cbPhoneCost: TcxDBCurrencyEdit
      Left = 373
      Top = 63
      DataBinding.DataField = 'PhoneCost'
      DataBinding.DataSource = dsDevice
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 2
      Properties.DisplayFormat = '$,0.00;($,0.00)'
      TabOrder = 3
      Width = 121
    end
    object edActivationTech: TcxDBTextEdit
      Left = 104
      Top = 105
      DataBinding.DataField = 'Activation_Tech'
      DataBinding.DataSource = dsDevice
      Properties.Alignment.Horz = taCenter
      TabOrder = 5
      Width = 121
    end
    object edActivationDT: TcxDBDateEdit
      Left = 373
      Top = 105
      DataBinding.DataField = 'Activation_DT'
      DataBinding.DataSource = dsDevice
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      TabOrder = 6
      Width = 121
    end
    object edEmailTech: TcxDBTextEdit
      Left = 104
      Top = 132
      DataBinding.DataField = 'Email_Tech'
      DataBinding.DataSource = dsDevice
      Properties.Alignment.Horz = taCenter
      TabOrder = 7
      Width = 121
    end
    object edEmailDT: TcxDBDateEdit
      Left = 373
      Top = 132
      DataBinding.DataField = 'Email_DT'
      DataBinding.DataSource = dsDevice
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      TabOrder = 8
      Width = 121
    end
    object edDropBoxTech: TcxDBTextEdit
      Left = 104
      Top = 159
      DataBinding.DataField = 'DropBox_Tech'
      DataBinding.DataSource = dsDevice
      Properties.Alignment.Horz = taCenter
      TabOrder = 9
      Width = 121
    end
    object edDropBoxDT: TcxDBDateEdit
      Left = 373
      Top = 159
      DataBinding.DataField = 'DropBox_DT'
      DataBinding.DataSource = dsDevice
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      TabOrder = 10
      Width = 121
    end
    object edCometTech: TcxDBTextEdit
      Left = 104
      Top = 186
      DataBinding.DataField = 'Comet_Tech'
      DataBinding.DataSource = dsDevice
      Properties.Alignment.Horz = taCenter
      TabOrder = 11
      Width = 121
    end
    object edCometDT: TcxDBDateEdit
      Left = 373
      Top = 186
      DataBinding.DataField = 'Comet_DT'
      DataBinding.DataSource = dsDevice
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      TabOrder = 12
      Width = 121
    end
    object cbClosedDate: TcxDBDateEdit
      Left = 620
      Top = 186
      DataBinding.DataField = 'ClosedDT'
      DataBinding.DataSource = dsDevice
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      TabOrder = 13
      Width = 121
    end
  end
  object dsDevice: TDataSource
    DataSet = datDevice
    Left = 656
    Top = 401
  end
  object ActionList1: TActionList
    Images = dmHelpDeskRequest.imgList
    OnUpdate = ActionList1Update
    Left = 240
    Top = 9
    object acSave: TAction
      Caption = 'Save Changed'
      Hint = 'Save Changes'
      ImageIndex = 11
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel Changes'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      OnExecute = acCancelExecute
    end
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 336
    Top = 24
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
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Mobile Device Request Form')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45631.515258865740000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
  end
  object dsRequestedBy: TDataSource
    DataSet = qryRequestedBy
    Left = 400
    Top = 135
  end
  object datDevice: TFDQuery
    BeforePost = datDeviceBeforePost
    AfterPost = datDeviceAfterPost
    Connection = dmHelpDeskRequest.conMPCS
    SQL.Strings = (
      'SELECT *'
      'FROM DeviceRequest'
      'WHERE ID = :DeviceRequestID'
      '')
    Left = 656
    Top = 353
    ParamData = <
      item
        Name = 'DEVICEREQUESTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryRequestedBy: TFDQuery
    Connection = dmHelpDeskRequest.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT FullName '
      'FROM gasBinder.dbo.Users '
      'WHERE Status = '#39'Enabled'#39' '
      'ORDER BY FullName'
      '')
    Left = 368
    Top = 135
  end
  object spSendSQLEmail: TFDStoredProc
    Connection = dmHelpDeskRequest.conMPCS
    StoredProcName = 'mpcs.dbo.spSendSQLEmail'
    Left = 516
    Top = 105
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
        Value = 'Help Desk'
      end>
  end
end
