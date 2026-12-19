object frmPurchaseOrderEDIT: TfrmPurchaseOrderEDIT
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Purchase Order'
  ClientHeight = 727
  ClientWidth = 691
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
  object pnlPOInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 691
    Height = 193
    Align = alTop
    Buttons = []
    Caption = 'PO Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object Label7: TLabel
      Left = 93
      Top = 135
      Width = 34
      Height = 13
      Caption = 'Vendor'
    end
    object Label10: TLabel
      Left = 102
      Top = 55
      Width = 25
      Height = 13
      Caption = 'PO #'
    end
    object Label6: TLabel
      Left = 68
      Top = 108
      Width = 59
      Height = 13
      Caption = 'Product Line'
    end
    object Label15: TLabel
      Left = 86
      Top = 82
      Width = 41
      Height = 13
      Alignment = taRightJustify
      Caption = 'PO Type'
      WordWrap = True
    end
    object Label21: TLabel
      Left = 69
      Top = 28
      Width = 58
      Height = 13
      Caption = 'Issued Date'
    end
    object Label22: TLabel
      Left = 226
      Top = 28
      Width = 12
      Height = 13
      Caption = 'By'
    end
    object Label8: TLabel
      Left = 362
      Top = 55
      Width = 53
      Height = 13
      Caption = 'Description'
    end
    object Label24: TLabel
      Left = 247
      Top = 55
      Width = 31
      Height = 13
      Caption = 'Split #'
    end
    object Label25: TLabel
      Left = 68
      Top = 162
      Width = 57
      Height = 13
      Alignment = taRightJustify
      Caption = 'Department'
    end
    object edtPONumber: TcxDBTextEdit
      Left = 133
      Top = 52
      TabStop = False
      DataBinding.DataField = 'PO_Num'
      DataBinding.DataSource = dsPurchaseOrder
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.TextStyle = [fsBold]
      StyleDisabled.TextColor = clWindowText
      StyleDisabled.TextStyle = [fsBold]
      TabOrder = 2
      Width = 200
    end
    object edtVendor: TcxDBLookupComboBox
      Left = 133
      Top = 132
      DataBinding.DataField = 'VendorID'
      DataBinding.DataSource = dsPurchaseOrder
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'VendorID'
      Properties.ListColumns = <
        item
          FieldName = 'CompanyName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dmPurchaseOrders.dsVendors
      Properties.OnNewLookupDisplayText = cxDBLookupComboBox1PropertiesNewLookupDisplayText
      TabOrder = 7
      Width = 200
    end
    object edtPOType: TcxDBComboBox
      Left = 133
      Top = 79
      DataBinding.DataField = 'POType'
      DataBinding.DataSource = dsPurchaseOrder
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Inventory'
        'MTO'
        'Misc'
        'PDS')
      TabOrder = 5
      Width = 200
    end
    object edtDateIssued: TcxDBDateEdit
      Left = 133
      Top = 25
      DataBinding.DataField = 'Date_Issued'
      DataBinding.DataSource = dsPurchaseOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 76
    end
    object edtIssuedBy: TcxDBTextEdit
      Left = 244
      Top = 25
      DataBinding.DataField = 'Issued_By'
      DataBinding.DataSource = dsPurchaseOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 89
    end
    object edtDescription: TcxDBMemo
      Left = 421
      Top = 52
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsPurchaseOrder
      Properties.ScrollBars = ssVertical
      TabOrder = 9
      Height = 101
      Width = 200
    end
    object cbProductLineID: TcxDBLookupComboBox
      Left = 133
      Top = 105
      DataBinding.DataField = 'ProductLineID'
      DataBinding.DataSource = dsPurchaseOrder
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'ProductLine'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsProductLine
      Properties.OnChange = edtProductLineIDPropertiesChange
      TabOrder = 6
      Width = 200
    end
    object edtSplitNumber: TcxDBCurrencyEdit
      Left = 284
      Top = 52
      DataBinding.DataField = 'SplitNumber'
      DataBinding.DataSource = dsPurchaseOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      StyleDisabled.TextColor = clWindowText
      StyleDisabled.TextStyle = [fsBold]
      TabOrder = 4
      Width = 49
    end
    object edtPONumMain: TcxDBTextEdit
      Left = 133
      Top = 52
      TabStop = False
      DataBinding.DataField = 'PONumMain'
      DataBinding.DataSource = dsPurchaseOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.TextStyle = [fsBold]
      StyleDisabled.TextColor = clWindowText
      StyleDisabled.TextStyle = [fsBold]
      TabOrder = 3
      Width = 92
    end
    object edDepartment: TcxDBTextEdit
      Left = 133
      Top = 159
      DataBinding.DataField = 'Department'
      DataBinding.DataSource = dsPurchaseOrder
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 200
    end
  end
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 234
    Width = 691
    Height = 115
    Align = alTop
    Buttons = []
    Caption = 'Job Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label1: TLabel
      Left = 99
      Top = 30
      Width = 28
      Height = 13
      Caption = 'Job #'
    end
    object Label2: TLabel
      Left = 257
      Top = 29
      Width = 20
      Height = 13
      Caption = 'Part'
    end
    object Label3: TLabel
      Left = 75
      Top = 56
      Width = 52
      Height = 13
      Caption = 'Contractor'
    end
    object Label4: TLabel
      Left = 80
      Top = 85
      Width = 47
      Height = 13
      Caption = 'Job Name'
    end
    object Label5: TLabel
      Left = 355
      Top = 85
      Width = 60
      Height = 13
      Caption = 'Job Location'
    end
    object edtJobNum: TcxTextEdit
      Left = 133
      Top = 26
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      OnExit = edtJobNumExit
      OnKeyDown = edtJobNumKeyDown
      Width = 70
    end
    object cbPart: TcxComboBox
      Left = 283
      Top = 26
      Enabled = False
      Properties.OnCloseUp = cbPartPropertiesCloseUp
      TabOrder = 1
      OnExit = cbPartPropertiesCloseUp
      Width = 50
    end
    object edtContractor: TcxDBTextEdit
      Left = 133
      Top = 53
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 200
    end
    object edtJobName: TcxDBTextEdit
      Left = 133
      Top = 82
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 200
    end
    object edtJobLocation: TcxDBTextEdit
      Left = 421
      Top = 82
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 200
    end
    object btnJobFolderLink: TButton
      Left = 421
      Top = 25
      Width = 200
      Height = 25
      Caption = 'Job Folder Link'
      TabOrder = 5
      OnClick = btnJobFolderLinkClick
    end
  end
  object pnlToolbar: TPanel
    Left = 0
    Top = 0
    Width = 691
    Height = 41
    Align = alTop
    TabOrder = 2
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 147
      Height = 39
      Align = alLeft
      ButtonHeight = 41
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Images = dmPurchaseOrders.imgList
      TabOrder = 0
      object btnSave: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object ToolButton2: TToolButton
        Left = 41
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnCancel: TToolButton
        Left = 49
        Top = 0
        Action = acCancel
      end
      object ToolButton1: TToolButton
        Left = 90
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 13
        Style = tbsSeparator
      end
      object btnAdmin: TToolButton
        Left = 98
        Top = 0
        Hint = 'Enter Admin Mode'
        Caption = 'Admin'
        ImageIndex = 19
        ParentShowHint = False
        ShowHint = True
        Style = tbsCheck
        OnClick = btnAdminClick
      end
    end
    object pnlProductLine: TPanel
      Left = 505
      Top = 1
      Width = 185
      Height = 39
      Align = alRight
      Caption = 'Window Covering'
      Color = clBlue
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -19
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 1
    end
  end
  object pnlPaid: TJvCaptionPanel
    Left = 0
    Top = 526
    Width = 691
    Height = 64
    Align = alTop
    Buttons = []
    Caption = 'Paid'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object Label16: TLabel
      Left = 236
      Top = 31
      Width = 46
      Height = 13
      Alignment = taRightJustify
      Caption = 'Paid Date'
    end
    object Label23: TLabel
      Left = 490
      Top = 31
      Width = 35
      Height = 13
      Alignment = taRightJustify
      Caption = 'Paid By'
    end
    object btnAdjustment: TButton
      Left = 16
      Top = 26
      Width = 144
      Height = 25
      Caption = 'Create an Adjustment'
      TabOrder = 0
      Visible = False
      OnClick = btnAdjustmentClick
    end
    object edtPaidDate: TcxDBDateEdit
      Left = 288
      Top = 28
      DataBinding.DataField = 'PaidDate'
      DataBinding.DataSource = dsPurchaseOrder
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.ShowTime = False
      Properties.OnCloseUp = edtPaidDatePropertiesCloseUp
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      OnExit = edtPaidDatePropertiesCloseUp
      Width = 90
    end
    object edtPaidBy: TcxDBTextEdit
      Left = 531
      Top = 28
      DataBinding.DataField = 'PaidBy'
      DataBinding.DataSource = dsPurchaseOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 90
    end
  end
  object pnlProductInfo: TJvCaptionPanel
    Left = 0
    Top = 349
    Width = 691
    Height = 113
    Align = alTop
    Buttons = []
    Caption = 'Product Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 4
    object lbCommitted: TLabel
      Left = 20
      Top = 26
      Width = 145
      Height = 13
      Alignment = taRightJustify
      Caption = 'Product Committed Delv. Date'
      WordWrap = True
    end
    object lbShipped: TLabel
      Left = 60
      Top = 53
      Width = 105
      Height = 13
      Alignment = taRightJustify
      Caption = 'Product Delivery Date'
    end
    object Label11: TLabel
      Left = 363
      Top = 26
      Width = 52
      Height = 13
      Caption = 'Order Ref.'
    end
    object Label12: TLabel
      Left = 378
      Top = 53
      Width = 37
      Height = 13
      Caption = 'Amount'
    end
    object Label14: TLabel
      Left = 374
      Top = 81
      Width = 41
      Height = 13
      Alignment = taRightJustify
      Caption = 'PO Type'
    end
    object Label20: TLabel
      Left = 67
      Top = 81
      Width = 98
      Height = 13
      Alignment = taRightJustify
      Caption = 'Product Install  Date'
    end
    object edtCommittedDeliveryDate: TcxDBDateEdit
      Left = 171
      Top = 23
      DataBinding.DataField = 'DeliveryInstall_Scheduled'
      DataBinding.DataSource = dsProductInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 95
    end
    object edtShipped: TcxDBDateEdit
      Left = 171
      Top = 50
      DataBinding.DataField = 'DeliveryInstall_Complete'
      DataBinding.DataSource = dsProductInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 95
    end
    object edtOrderRef: TcxDBTextEdit
      Left = 421
      Top = 23
      DataBinding.DataField = 'OrderReference'
      DataBinding.DataSource = dsPurchaseOrder
      Properties.Alignment.Horz = taCenter
      TabOrder = 2
      Width = 200
    end
    object edtAmount: TcxDBCurrencyEdit
      Left = 421
      Top = 50
      DataBinding.DataField = 'Amount'
      DataBinding.DataSource = dsPurchaseOrder
      Properties.Alignment.Horz = taCenter
      TabOrder = 3
      Width = 200
    end
    object edtInstall: TcxDBImageComboBox
      Left = 421
      Top = 77
      DataBinding.DataField = 'InstallPO'
      DataBinding.DataSource = dsPurchaseOrder
      Properties.Alignment.Horz = taCenter
      Properties.Items = <
        item
          Description = 'Labor'
          ImageIndex = 0
          Value = True
        end
        item
          Description = 'Material'
          Value = False
        end>
      TabOrder = 4
      Width = 200
    end
    object edtInstallInspectedComplete: TcxDBDateEdit
      Left = 171
      Top = 77
      DataBinding.DataField = 'InstallInspected_Complete'
      DataBinding.DataSource = dsProductInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 95
    end
  end
  object pnlAccrualApproval: TJvCaptionPanel
    Left = 0
    Top = 462
    Width = 691
    Height = 64
    Align = alTop
    Buttons = []
    Caption = 'Accrual Approval'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 5
    object Label9: TLabel
      Left = 221
      Top = 30
      Width = 61
      Height = 13
      Caption = 'Accrual Date'
    end
    object Label13: TLabel
      Left = 471
      Top = 30
      Width = 54
      Height = 13
      Alignment = taRightJustify
      Caption = 'Accrued By'
      WordWrap = True
    end
    object edtAccrualDate: TcxDBDateEdit
      Left = 288
      Top = 27
      DataBinding.DataField = 'CostDate'
      DataBinding.DataSource = dsPurchaseOrder
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnCloseUp = edtAccrualDatePropertiesCloseUp
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      OnExit = edtAccrualDatePropertiesCloseUp
      Width = 90
    end
    object edtCostBy: TcxDBTextEdit
      Left = 531
      Top = 27
      DataBinding.DataField = 'CostBy'
      DataBinding.DataSource = dsPurchaseOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 90
    end
    object btnUseShippedDate: TButton
      Left = 16
      Top = 21
      Width = 144
      Height = 25
      Caption = 'Use Shipped Date'
      TabOrder = 2
      OnClick = btnUseShippedDateClick
    end
    object btnUseInstallDate: TButton
      Left = 16
      Top = 30
      Width = 144
      Height = 25
      Caption = 'Use Install Complete Date'
      TabOrder = 3
      OnClick = btnUseInstallDateClick
    end
    object btnUsePaidDate: TButton
      Left = 16
      Top = 46
      Width = 144
      Height = 25
      Caption = 'Use Paid Date'
      TabOrder = 4
      OnClick = btnUsePaidDateClick
    end
  end
  object pnlCancelled: TJvCaptionPanel
    Left = 0
    Top = 590
    Width = 691
    Height = 137
    Align = alClient
    Buttons = []
    Caption = 'Cancelled'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 6
    object Label17: TLabel
      Left = 127
      Top = 29
      Width = 72
      Height = 13
      Caption = 'Cancelled Date'
    end
    object Label18: TLabel
      Left = 309
      Top = 29
      Width = 61
      Height = 13
      Caption = 'Cancelled By'
    end
    object Label19: TLabel
      Left = 114
      Top = 53
      Width = 85
      Height = 13
      Caption = 'Cancelled Reason'
    end
    object edtCancelledBy: TcxDBTextEdit
      Left = 376
      Top = 26
      DataBinding.DataField = 'CancelledBy'
      DataBinding.DataSource = dsPurchaseOrder
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      Width = 90
    end
    object edtCancelledDate: TcxDBDateEdit
      Left = 205
      Top = 26
      DataBinding.DataField = 'CancelledDate'
      DataBinding.DataSource = dsPurchaseOrder
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnCloseUp = edtCancelledDatePropertiesCloseUp
      TabOrder = 1
      OnExit = edtCancelledDatePropertiesCloseUp
      Width = 90
    end
    object edtCancelledReason: TcxDBMemo
      Left = 205
      Top = 53
      DataBinding.DataField = 'CancelledReason'
      DataBinding.DataSource = dsPurchaseOrder
      Properties.ScrollBars = ssVertical
      TabOrder = 2
      Height = 70
      Width = 261
    end
  end
  object alDB: TActionList
    Images = dmPurchaseOrders.imgList
    OnUpdate = alDBUpdate
    Left = 208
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
  object qryJobInfo: TADODataSet
    Connection = dmPurchaseOrders.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Job_Name'#13#10#9',JD.Jo' +
      'b_Location'#13#10#9',C.Name AS Contractor'#13#10#9',JD.Committed_Delivery_Date' +
      #13#10#9',JD.Shipped'#13#10#9',JD.JobFolderLink'#13#10'FROM PCJobData JD'#13#10#9'LEFT OUT' +
      'ER JOIN Contractor C ON C.ID = JD.ContractorID'#13#10'WHERE JD.ID = :J' +
      'obID'#13#10
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = 3981130000c
      end>
    Left = 24
    Top = 233
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 24
    Top = 265
  end
  object datPurchaseOrder: TADODataSet
    Connection = dmPurchaseOrders.conMPCS
    CursorType = ctStatic
    AfterOpen = datPurchaseOrderAfterOpen
    BeforePost = datPurchaseOrderBeforePost
    CommandText = 'SELECT *'#13#10'FROM _MTO_PurchaseOrders'#13#10'WHERE PO_Num = :PONum'
    Parameters = <
      item
        Name = 'PONum'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 456
    Top = 144
  end
  object dsPurchaseOrder: TDataSource
    DataSet = datPurchaseOrder
    Left = 560
    Top = 136
  end
  object qryJobNum: TADODataSet
    Connection = dmPurchaseOrders.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10'FROM PCJobData JD'#13#10'WHE' +
      'RE JD.JobNum = :JobNum'#13#10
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
    Left = 363
    Top = 111
  end
  object qryPart: TADODataSet
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10'FROM PCJobData JD'#13#10'WHE' +
      'RE JD.JobNum = :JobNum'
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
    Left = 363
    Top = 159
  end
  object qryJobID: TADODataSet
    Connection = dmPurchaseOrders.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10'FROM PCJobData JD'#13#10'WHE' +
      'RE JD.JobNum = :JobNum AND JD.Part = :Part'
    Parameters = <
      item
        Name = 'JobNum'
        Attributes = [paSigned]
        DataType = ftFloat
        NumericScale = 255
        Precision = 15
        Size = 8
        Value = Null
      end
      item
        Name = 'Part'
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 10
        Value = Null
      end>
    Left = 544
    Top = 72
  end
  object dsProductInfo: TDataSource
    DataSet = qryProductInfo
    Left = 296
    Top = 388
  end
  object qryProductInfo: TADODataSet
    Connection = dmPurchaseOrders.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    AfterOpen = qryProductInfoAfterOpen
    CommandText = 
      'DECLARE @PRODUCTLINE VARCHAR(20) = :ProductLine'#13#10'DECLARE @JOBID ' +
      'INT = :JobID'#13#10'DECLARE @SQL VARCHAR(MAX)'#13#10'DECLARE @TABLENAME VARC' +
      'HAR(50)'#13#10'SELECT @TABLENAME = '#13#10#9'CASE '#13#10#9#9'WHEN @PRODUCTLINE = '#39'Ap' +
      'pliance'#39' THEN '#39'Appliance_Jobs'#39#13#10#9#9'WHEN @PRODUCTLINE = '#39'Solid Sur' +
      'face'#39' THEN '#39'CounterTop_Jobs'#39#13#10#9#9'WHEN @PRODUCTLINE = '#39'Flooring'#39' T' +
      'HEN '#39'Floor_Jobs'#39#13#10#9#9'WHEN @PRODUCTLINE = '#39'Tile'#39' THEN '#39'Tile_Jobs'#39#13 +
      #10#9#9'WHEN @PRODUCTLINE = '#39'Wood'#39' THEN '#39'Wood_Jobs'#39#13#10#9#9'WHEN @PRODUCTL' +
      'INE = '#39'Carpet'#39' THEN '#39'Carpet_Jobs'#39#13#10#9#9'WHEN @PRODUCTLINE = '#39'Design' +
      ' Service'#39' THEN '#39'Design_Jobs'#39#13#10#9#9'WHEN @PRODUCTLINE = '#39'Window Cove' +
      'ring'#39' THEN '#39'Window_Jobs'#39#13#10#9#9'WHEN @PRODUCTLINE = '#39'Cabinet'#39' THEN '#39 +
      'PCJobData'#39#13#10#9'ELSE '#39'No Table'#39#13#10#9'END '#13#10#13#10'IF @TABLENAME = '#39'No Table' +
      #39#13#10'BEGIN'#13#10#9'SELECT @JOBID AS JobID, NULL AS DeliveryInstall_Sched' +
      'uled, NULL AS DeliveryInstall_Complete, NULL AS InstallInspected' +
      '_Complete'#13#10'END'#13#10'ELSE'#13#10'BEGIN'#13#10#9'IF @PRODUCTLINE = '#39'Cabinet'#39#13#10#9'BEGI' +
      'N'#13#10#9#9'SET @SQL = '#13#10#9#9#9#39'SELECT '#39'+ '#13#10#9#9#9#39#9'ID '#39'+'#13#10#9#9#9#39#9',Committed_De' +
      'livery_Date AS DeliveryInstall_Scheduled '#39'+'#13#10#9#9#9#39#9',Shipped AS De' +
      'liveryInstall_Complete '#39'+'#13#10#9#9#9#39#9',InstallScorecardDate AS Install' +
      'Inspected_Complete '#39'+'#13#10#9#9#9#39'FROM PCJobData '#39'+'#13#10#9#9#9#39'WHERE ID = <Jo' +
      'bID> '#39#13#10#9'END'#13#10#9'ELSE'#13#10#9'BEGIN'#13#10#9#9'SET @SQL = '#13#10#9#9#9#39'SELECT '#39'+'#13#10#9#9#9#39#9 +
      'JobID '#39'+'#13#10#9#9#9#39#9',DeliveryInstall_Scheduled '#39'+'#13#10#9#9#9#39#9',DeliveryInst' +
      'all_Complete '#39'+'#13#10#9#9#9#39#9',InstallInspected_Complete '#39'+'#13#10#9#9#9#39'FROM <T' +
      'ableName> '#39'+'#13#10#9#9#9#39'WHERE JobID = <JobID> '#39#13#10#9#9'SET @SQL = REPLACE(' +
      '@SQL, '#39'<TableName>'#39',@TABLENAME)'#13#10#9'END'#13#10#9'SET @SQL = REPLACE(@SQL,' +
      ' '#39'<JobID>'#39',@JOBID)'#13#10#9'EXEC (@SQL)'#13#10'END'
    Parameters = <
      item
        Name = 'ProductLine'
        DataType = ftString
        Size = 50
        Value = 'Tile'
      end
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = 391263
      end>
    Left = 288
    Top = 340
  end
  object qryProductLine: TADODataSet
    Connection = dmPurchaseOrders.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 'SELECT '#13#10#9'ID'#13#10#9',ProductLine'#13#10'FROM ProductLine'#13#10'ORDER BY ID'
    Parameters = <>
    Left = 520
    Top = 602
  end
  object dsProductLine: TDataSource
    DataSet = qryProductLine
    Left = 568
    Top = 602
  end
  object qryPaidDate: TADODataSet
    Connection = dmPurchaseOrders.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID'#13#10#9',JobID'#13#10#9',ProductID'#13#10#9',ProductLineID'#13#10#9',PaidDate '#13#10'F' +
      'ROM ProductWorkOrders'#13#10'WHERE JobID = :JobID'#13#10#9'AND ProductLineID ' +
      '= :ProductLineID'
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
        Name = 'ProductLineID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 400
    Top = 474
  end
end
