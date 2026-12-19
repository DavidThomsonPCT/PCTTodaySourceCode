object frmAccountingWOBillingDEF: TfrmAccountingWOBillingDEF
  Left = 0
  Top = 0
  Caption = 'Work Order Billable Information'
  ClientHeight = 766
  ClientWidth = 849
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 15
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 849
    Height = 152
    Align = alTop
    Buttons = []
    Caption = 'WO Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -12
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object lblWoNumber: TcxLabel
      Left = 56
      Top = 24
      Caption = 'WO #'
      TabOrder = 0
    end
    object lblContractor: TcxLabel
      Left = 400
      Top = 53
      Caption = 'Contractor'
      TabOrder = 1
    end
    object edtWONum: TcxDBTextEdit
      Left = 96
      Top = 23
      DataBinding.DataField = 'WONum'
      DataBinding.DataSource = dsBillInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 50
    end
    object edtContractor: TcxDBTextEdit
      Left = 467
      Top = 52
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsWOInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 265
    end
    object lblJobNumber: TcxLabel
      Left = 179
      Top = 24
      Caption = 'Job #'
      TabOrder = 4
    end
    object edtJobNum: TcxDBTextEdit
      Left = 217
      Top = 23
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsWOInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 50
    end
    object lblPart: TcxLabel
      Left = 279
      Top = 24
      Caption = 'Part'
      TabOrder = 7
    end
    object lblBuyer: TcxLabel
      Left = 427
      Top = 111
      Caption = 'Buyer'
      TabOrder = 8
    end
    object edtBuyer: TcxDBTextEdit
      Left = 467
      Top = 110
      DataBinding.DataField = 'Buyer'
      DataBinding.DataSource = dsWOInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 265
    end
    object lblOwner: TcxLabel
      Left = 422
      Top = 82
      Caption = 'Owner'
      TabOrder = 10
    end
    object edtOwner: TcxDBTextEdit
      Left = 467
      Top = 81
      DataBinding.DataField = 'Owner'
      DataBinding.DataSource = dsWOInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 265
    end
    object lblJobName: TcxLabel
      Left = 33
      Top = 53
      Caption = 'Job Name'
      TabOrder = 12
    end
    object edtJobName: TcxDBTextEdit
      Left = 96
      Top = 52
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsWOInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 13
      Width = 265
    end
    object lblJobLocation: TcxLabel
      Left = 19
      Top = 82
      Caption = 'Job Location'
      TabOrder = 14
    end
    object lblStreetAddress: TcxLabel
      Left = 44
      Top = 111
      Caption = 'Address'
      TabOrder = 15
    end
    object edtAddress: TcxDBTextEdit
      Left = 96
      Top = 110
      DataBinding.DataField = 'Address'
      DataBinding.DataSource = dsWOInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 16
      Width = 265
    end
    object cxLabel4: TcxLabel
      Left = 1148
      Top = 24
      Caption = 'PL Complete'
      TabOrder = 17
    end
    object edPLComp: TcxDBDateEdit
      Left = 1216
      Top = 23
      DataBinding.DataField = 'Punch_Mfg_CompleteDate'
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 18
      Width = 75
    end
    object edtJobLocation: TcxDBTextEdit
      Left = 96
      Top = 81
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsWOInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 19
      Width = 265
    end
    object edtPart: TcxDBTextEdit
      Left = 310
      Top = 23
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsWOInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 51
    end
    object cxLabel1: TcxLabel
      Left = 381
      Top = 24
      Caption = 'Cab. Sales Rep'
      TabOrder = 20
    end
    object edtSalesInitial: TcxDBTextEdit
      Left = 467
      Top = 23
      DataBinding.DataField = 'Sales_Initial'
      DataBinding.DataSource = dsWOInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 21
      Width = 51
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 849
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 94
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmAccounting.imgList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object Separator1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object btnSave: TToolButton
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
        ImageIndex = 2
        Style = tbsSeparator
      end
    end
    object btnWO: TcxButton
      Left = 288
      Top = 9
      Width = 137
      Height = 25
      Caption = 'Workorder Data Entry'
      TabOrder = 1
      OnClick = btnWOClick
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 193
    Width = 849
    Height = 359
    Align = alClient
    Buttons = []
    Caption = 'Misc. Charge Billing Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object cxLabel2: TcxLabel
      Left = 8
      Top = 24
      Caption = 'Billing Contact'
      TabOrder = 3
    end
    object btnContacts: TButton
      Left = 744
      Top = 38
      Width = 89
      Height = 25
      Caption = 'View Contacts'
      TabOrder = 0
      OnClick = btnContactsClick
    end
    object edtContactName: TcxDBTextEdit
      Left = 96
      Top = 23
      DataBinding.DataField = 'Name'
      DataBinding.DataSource = dsContact
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 265
    end
    object edtContactEmail: TcxDBTextEdit
      Left = 96
      Top = 52
      DataBinding.DataField = 'Email'
      DataBinding.DataSource = dsContact
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 265
    end
    object cxLabel3: TcxLabel
      Left = 57
      Top = 53
      Caption = 'Email'
      TabOrder = 6
    end
    object cxLabel5: TcxLabel
      Left = 423
      Top = 24
      Caption = 'Phone'
      TabOrder = 7
    end
    object edtContactPhone: TcxDBTextEdit
      Left = 467
      Top = 23
      DataBinding.DataField = 'Phone'
      DataBinding.DataSource = dsContact
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 265
    end
    object cxLabel6: TcxLabel
      Left = 437
      Top = 53
      Caption = 'Cell'
      TabOrder = 9
    end
    object edtContactCell: TcxDBTextEdit
      Left = 467
      Top = 52
      DataBinding.DataField = 'Cell'
      DataBinding.DataSource = dsContact
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 265
    end
    object cxLabel7: TcxLabel
      Left = 113
      Top = 96
      Caption = 'Billing Amount'
      TabOrder = 11
    end
    object edtwoFinalizedAmount: TcxDBCurrencyEdit
      Left = 203
      Top = 95
      DataBinding.DataField = 'woFinalizedAmount'
      DataBinding.DataSource = dsBillInfo
      TabOrder = 1
      Width = 121
    end
    object edtMiscChargeBillMethod: TcxDBComboBox
      Left = 496
      Top = 96
      DataBinding.DataField = 'MiscChargeBillMethod'
      DataBinding.DataSource = dsBillInfo
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Pre-Paid'
        'Terms')
      TabOrder = 2
      Width = 121
    end
    object cxLabel8: TcxLabel
      Left = 406
      Top = 96
      Caption = 'Billing Method'
      TabOrder = 12
    end
    object pnlApproval: TPanel
      Left = 6
      Top = 200
      Width = 793
      Height = 60
      TabOrder = 14
      object cxLabel9: TcxLabel
        Left = 29
        Top = 20
        Caption = 'Approval Doc.'
        TabOrder = 0
      end
      object edtwoLinkToApproval: TcxDBHyperLinkEdit
        Left = 114
        Top = 19
        DataBinding.DataField = 'woLinkToApproval'
        DataBinding.DataSource = dsBillInfo
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        TabOrder = 1
        Width = 372
      end
      object cxLabel10: TcxLabel
        Left = 505
        Top = 20
        Caption = 'Date'
        TabOrder = 2
      end
      object edtwoLinkToApprovalDate: TcxDBDateEdit
        Left = 539
        Top = 19
        DataBinding.DataField = 'woLinkToApprovalDate'
        DataBinding.DataSource = dsBillInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 85
      end
      object cxLabel11: TcxLabel
        Left = 636
        Top = 20
        Caption = 'By'
        TabOrder = 4
      end
      object edtwoLinkToApprovalBy: TcxDBTextEdit
        Left = 659
        Top = 19
        DataBinding.DataField = 'woLinkToApprovalBy'
        DataBinding.DataSource = dsBillInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 81
      end
      object btnClearApproval: TButton
        Left = 746
        Top = 19
        Width = 37
        Height = 23
        Hint = 'Clear Doc'
        ImageIndex = 17
        Images = dmAccounting.imgList
        TabOrder = 6
        OnClick = btnClearApprovalClick
      end
    end
    object pnlMiscCharge: TPanel
      Left = 6
      Top = 121
      Width = 793
      Height = 60
      TabOrder = 13
      object cxLabel12: TcxLabel
        Left = 8
        Top = 20
        Caption = 'Misc. Charge Doc.'
        TabOrder = 0
      end
      object edtwoLinktoMiscCharges: TcxDBHyperLinkEdit
        Left = 114
        Top = 19
        DataBinding.DataField = 'woLinktoMiscCharges'
        DataBinding.DataSource = dsBillInfo
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        TabOrder = 1
        Width = 372
      end
      object cxLabel13: TcxLabel
        Left = 505
        Top = 20
        Caption = 'Date'
        TabOrder = 2
      end
      object woLinktoMiscChargesDate: TcxDBDateEdit
        Left = 539
        Top = 19
        DataBinding.DataField = 'woLinktoMiscChargesDate'
        DataBinding.DataSource = dsBillInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 85
      end
      object cxLabel14: TcxLabel
        Left = 636
        Top = 20
        Caption = 'By'
        TabOrder = 4
      end
      object edtwoLinktoMiscChargesBy: TcxDBTextEdit
        Left = 659
        Top = 19
        DataBinding.DataField = 'woLinktoMiscChargesBy'
        DataBinding.DataSource = dsBillInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 81
      end
      object btnClearMiscCharge: TButton
        Left = 746
        Top = 19
        Width = 37
        Height = 23
        Hint = 'Clear Doc'
        ImageIndex = 17
        Images = dmAccounting.imgList
        TabOrder = 6
        OnClick = btnClearMiscChargeClick
      end
    end
    object pnlBuilderPO: TPanel
      Left = 6
      Top = 275
      Width = 793
      Height = 60
      TabOrder = 15
      object cxLabel15: TcxLabel
        Left = 21
        Top = 20
        Caption = 'Builder PO Doc.'
        TabOrder = 0
      end
      object edtpd_LinkToBuilderPO: TcxDBHyperLinkEdit
        Left = 114
        Top = 19
        DataBinding.DataField = 'pd_LinkToBuilderPO'
        DataBinding.DataSource = dsBillInfo
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        TabOrder = 1
        Width = 372
      end
      object cxLabel16: TcxLabel
        Left = 505
        Top = 20
        Caption = 'Date'
        TabOrder = 2
      end
      object edtpd_LinkToBuilderPODate: TcxDBDateEdit
        Left = 539
        Top = 19
        DataBinding.DataField = 'pd_LinkToBuilderPODate'
        DataBinding.DataSource = dsBillInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 3
        Width = 85
      end
      object cxLabel17: TcxLabel
        Left = 636
        Top = 20
        Caption = 'By'
        TabOrder = 4
      end
      object edtpd_LinkToBuilderPOBy: TcxDBTextEdit
        Left = 659
        Top = 19
        DataBinding.DataField = 'pd_LinkToBuilderPOBy'
        DataBinding.DataSource = dsBillInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 5
        Width = 81
      end
      object Button1: TButton
        Left = 746
        Top = 19
        Width = 37
        Height = 23
        Hint = 'Clear Doc'
        ImageIndex = 17
        Images = dmAccounting.imgList
        TabOrder = 6
        OnClick = btnClearMiscChargeClick
      end
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 0
    Top = 552
    Width = 849
    Height = 214
    Align = alBottom
    Buttons = []
    Caption = 'Payment Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object cxLabel18: TcxLabel
      Left = 109
      Top = 24
      Caption = 'Invoice Date'
      TabOrder = 0
    end
    object edtwoInvoiceDate: TcxDBDateEdit
      Left = 184
      Top = 23
      DataBinding.DataField = 'woInvoiceDate'
      DataBinding.DataSource = dsBillInfo
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.OnCloseUp = edtwoInvoiceDatePropertiesCloseUp
      TabOrder = 1
      OnExit = edtwoInvoiceDatePropertiesCloseUp
      Width = 85
    end
    object cxLabel19: TcxLabel
      Left = 77
      Top = 52
      Caption = 'Payment Received'
      TabOrder = 2
    end
    object edtwoPaymentReceived: TcxDBDateEdit
      Left = 184
      Top = 52
      DataBinding.DataField = 'woPaymentReceived'
      DataBinding.DataSource = dsBillInfo
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.OnChange = edtwoPaymentReceivedPropertiesChange
      TabOrder = 3
      OnExit = edtwoInvoiceDatePropertiesCloseUp
      Width = 85
    end
    object cxLabel20: TcxLabel
      Left = 287
      Top = 25
      Caption = 'By'
      TabOrder = 4
    end
    object edtwoInvoiceBy: TcxDBTextEdit
      Left = 310
      Top = 23
      DataBinding.DataField = 'woInvoiceBy'
      DataBinding.DataSource = dsBillInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 81
    end
    object cxLabel21: TcxLabel
      Left = 287
      Top = 54
      Caption = 'By'
      TabOrder = 6
    end
    object edtwoPaymentReceivedBy: TcxDBTextEdit
      Left = 310
      Top = 52
      DataBinding.DataField = 'woPaymentReceivedBy'
      DataBinding.DataSource = dsBillInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 81
    end
    object cxLabel22: TcxLabel
      Left = 459
      Top = 24
      Caption = 'PCT Invoice #'
      TabOrder = 8
    end
    object edtInvNumber: TcxDBTextEdit
      Left = 541
      Top = 24
      DataBinding.DataField = 'InvNumber'
      DataBinding.DataSource = dsBillInfo
      Properties.Alignment.Horz = taCenter
      TabOrder = 9
      Width = 121
    end
    object mpd_MISC_Comments: TcxDBMemo
      Left = 184
      Top = 81
      DataBinding.DataField = 'pd_MISC_Comments'
      DataBinding.DataSource = dsBillInfo
      TabOrder = 10
      Height = 113
      Width = 478
    end
    object cxLabel23: TcxLabel
      Left = 84
      Top = 82
      Caption = 'Misc. Comments'
      TabOrder = 11
    end
  end
  object qryWOInfo: TADODataSet
    Connection = dmAccounting.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Lo' +
      'cation'#13#10#9',JD.Sales_Initial'#13#10#9',JD.ContractorID'#13#10#9',C.Name AS Contr' +
      'actor'#13#10#9',JD.Owner'#13#10#9',JD.Buyer'#13#10#9',ISNULL(CTL.Street_Num,'#39#39') +'#39', '#39 +
      '+'#13#10#9#9'ISNULL(CTL.Street_Name,'#39#39') +'#39', '#39'+'#13#10#9#9#9'ISNULL(CTL.State,'#39#39') ' +
      'AS Address'#13#10'FROM PCJobData JD'#13#10#9'INNER JOIN customteamlog CTL ON ' +
      'CTL.jobnum = JD.ID'#13#10#9'LEFT OUTER JOIN Contractor C ON C.ID = JD.C' +
      'ontractorID'#13#10'WHERE JD.ID = :JobID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 3984790000c
      end>
    Left = 624
    Top = 112
  end
  object dsWOInfo: TDataSource
    DataSet = qryWOInfo
    Left = 656
    Top = 112
  end
  object alDB: TActionList
    Images = dmAccounting.imgList
    OnUpdate = alDBUpdate
    Left = 136
    Top = 8
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 11
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 12
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object datBillInfo: TADODataSet
    Connection = dmAccounting.dbMPCS
    CursorType = ctStatic
    AfterOpen = datBillInfoAfterOpen
    CommandText = 
      'SELECT ID'#13#10#9',WONum'#13#10#9',woJobID'#13#10#9',MiscChargeBillContactID'#13#10#9',woFi' +
      'nalizedAmount'#13#10#9',MiscChargeBillMethod'#13#10#9',woLinkToApproval'#13#10#9',woL' +
      'inkToApprovalDate'#13#10#9',woLinkToApprovalBy'#13#10#9',woLinktoMiscCharges'#13#10 +
      #9',woLinktoMiscChargesDate'#13#10#9',woLinktoMiscChargesBy'#13#10#9',pd_LinkToB' +
      'uilderPO'#13#10#9',pd_LinkToBuilderPODate'#13#10#9',pd_LinkToBuilderPOBy'#13#10#9',wo' +
      'InvoiceDate'#13#10#9',woInvoiceBy'#13#10#9',InvNumber'#13#10#9',woPaymentReceived'#13#10#9',' +
      'woPaymentReceivedBy'#13#10#9',pd_MISC_Comments'#13#10'FROM workorder'#13#10'WHERE W' +
      'ONum = :WONum'
    Parameters = <
      item
        Name = 'WONum'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = '86880'
      end>
    Left = 256
    Top = 240
  end
  object dsBillInfo: TDataSource
    DataSet = datBillInfo
    Left = 288
    Top = 240
  end
  object qryContact: TADODataSet
    Connection = dmAccounting.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID, Name, Email, Phone, Cell'#13#10'FROM Leads_Contacts'#13#10'WHERE ' +
      'ID = :ContactID'
    Parameters = <
      item
        Name = 'ContactID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 3
      end>
    Left = 448
    Top = 233
  end
  object dsContact: TDataSource
    DataSet = qryContact
    Left = 480
    Top = 233
  end
end
