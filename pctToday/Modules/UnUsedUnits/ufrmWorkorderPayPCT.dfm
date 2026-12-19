object frmWorkorderPayPCT: TfrmWorkorderPayPCT
  Left = 803
  Top = 457
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Workorder Payment Processing'
  ClientHeight = 480
  ClientWidth = 625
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
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 625
    Height = 39
    ButtonHeight = 39
    ButtonWidth = 39
    Caption = 'ToolBar1'
    Images = dmAccounting.imgList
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
      Action = acSave
    end
    object btnCancel: TToolButton
      Left = 47
      Top = 0
      Action = acCancel
    end
    object ToolButton4: TToolButton
      Left = 86
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 1
      Style = tbsSeparator
    end
  end
  object pnlPayment: TJvCaptionPanel
    Left = 0
    Top = 96
    Width = 625
    Height = 384
    Align = alClient
    Buttons = []
    Caption = 'Paymeny Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object lblInCollections: TLabel
      Left = 27
      Top = 57
      Width = 89
      Height = 13
      Caption = 'Payment Received'
    end
    object Label1: TLabel
      Left = 55
      Top = 30
      Width = 61
      Height = 13
      Caption = 'Invoice Date'
    end
    object Label7: TLabel
      Left = 55
      Top = 111
      Width = 60
      Height = 13
      Alignment = taCenter
      Caption = 'Builder PO #'
    end
    object Label6: TLabel
      Left = 48
      Top = 165
      Width = 68
      Height = 13
      Alignment = taCenter
      Caption = 'PCT Invoice #'
    end
    object Label5: TLabel
      Left = 59
      Top = 138
      Width = 57
      Height = 13
      Alignment = taCenter
      Caption = 'Builder Cost'
    end
    object Label2: TLabel
      Left = 39
      Top = 192
      Width = 77
      Height = 13
      Alignment = taCenter
      Caption = 'Misc. Comments'
    end
    object edPaymentReceived: TcxDBDateEdit
      Left = 122
      Top = 54
      DataBinding.DataField = 'woPaymentReceived'
      DataBinding.DataSource = dsWorkorder
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnCloseUp = edPaymentReceivedPropertiesCloseUp
      TabOrder = 0
      Width = 100
    end
    object cbOverride: TcxDBCheckBox
      Left = 24
      Top = 81
      Caption = 'Payment Override'
      DataBinding.DataField = 'woPaymentOverride'
      DataBinding.DataSource = dsWorkorder
      Properties.Alignment = taRightJustify
      Properties.NullStyle = nssUnchecked
      Properties.OnChange = cxDBCheckBox1PropertiesChange
      TabOrder = 1
    end
    object edInvoiceDate: TcxDBDateEdit
      Left = 122
      Top = 27
      DataBinding.DataField = 'woInvoiceDate'
      DataBinding.DataSource = dsWorkorder
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnCloseUp = edInvoiceDatePropertiesCloseUp
      TabOrder = 2
      OnExit = edInvoiceDatePropertiesCloseUp
      Width = 100
    end
    object edBuilderPO: TcxDBTextEdit
      Left = 121
      Top = 108
      DataBinding.DataField = 'PONumber'
      DataBinding.DataSource = dsWorkorder
      Properties.Alignment.Horz = taCenter
      TabOrder = 3
      Width = 101
    end
    object edPCTInvoice: TcxDBTextEdit
      Left = 122
      Top = 162
      DataBinding.DataField = 'InvNumber'
      DataBinding.DataSource = dsWorkorder
      Properties.Alignment.Horz = taCenter
      TabOrder = 4
      Width = 101
    end
    object edBuilderCost: TcxDBCurrencyEdit
      Left = 122
      Top = 135
      DataBinding.DataField = 'BuilderCost'
      DataBinding.DataSource = dsWorkorder
      Properties.Alignment.Horz = taCenter
      TabOrder = 5
      Width = 100
    end
    object cxLabel5: TcxLabel
      Left = 236
      Top = 28
      Caption = 'By'
      TabOrder = 6
    end
    object edtwoInvoiceBy: TcxDBTextEdit
      Left = 258
      Top = 27
      DataBinding.DataField = 'woInvoiceBy'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 70
    end
    object cxLabel6: TcxLabel
      Left = 236
      Top = 55
      Caption = 'By'
      TabOrder = 8
    end
    object edtwoPaymentReceivedBy: TcxDBTextEdit
      Left = 258
      Top = 54
      DataBinding.DataField = 'woPaymentReceivedBy'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 70
    end
    object mpdMISCComments: TcxDBMemo
      Left = 122
      Top = 189
      DataBinding.DataField = 'pd_MISC_Comments'
      DataBinding.DataSource = dsWorkorder
      TabOrder = 10
      Height = 177
      Width = 478
    end
  end
  object pnlWOInfo: TJvCaptionPanel
    Left = 0
    Top = 39
    Width = 625
    Height = 57
    Align = alTop
    Buttons = []
    Caption = 'WO Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object cxLabel1: TcxLabel
      Left = 8
      Top = 25
      Caption = 'WO #'
      TabOrder = 0
    end
    object edtWONum: TcxDBTextEdit
      Left = 47
      Top = 24
      DataBinding.DataField = 'WONum'
      DataBinding.DataSource = dsWOInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 66
    end
    object cxLabel2: TcxLabel
      Left = 128
      Top = 25
      Caption = 'Job #'
      TabOrder = 2
    end
    object edtJobNum: TcxDBTextEdit
      Left = 166
      Top = 24
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsWOInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 61
    end
    object cxLabel3: TcxLabel
      Left = 245
      Top = 25
      Caption = 'Part'
      TabOrder = 4
    end
    object edtPart: TcxDBTextEdit
      Left = 275
      Top = 24
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsWOInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 47
    end
    object cxLabel4: TcxLabel
      Left = 343
      Top = 25
      Caption = 'Job Name'
      TabOrder = 6
    end
    object edtJobName: TcxDBTextEdit
      Left = 400
      Top = 24
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsWOInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 200
    end
  end
  object spSendSQLEmail: TADOStoredProc
    Connection = dmAccounting.dbMPCS
    ProcedureName = 'spSendSQLEmail;1'
    Parameters = <
      item
        Name = '@RETURN_VALUE'
        DataType = ftInteger
        Direction = pdReturnValue
        Precision = 10
        Value = Null
      end
      item
        Name = '@USER'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@RECIPIENTS'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@SUBJECT'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@HTMLBODY'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end
      item
        Name = '@ATTACHMENT'
        Attributes = [paNullable]
        DataType = ftString
        Size = 2147483647
        Value = Null
      end>
    Prepared = True
    Left = 110
    Top = 3
  end
  object datWorkorder: TADODataSet
    Connection = dmAccounting.dbMPCS
    CursorType = ctStatic
    CommandText = 'SELECT *'#13#10'FROM workorder'#13#10'WHERE wonum = :WONum'
    Parameters = <
      item
        Name = 'WONum'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 288
    Top = 135
  end
  object dsWorkorder: TDataSource
    DataSet = datWorkorder
    Left = 288
    Top = 183
  end
  object ActionList1: TActionList
    Images = dmAccounting.imgList
    OnUpdate = ActionList1Update
    Left = 144
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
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
  object qryWOInfo: TADODataSet
    Connection = dmAccounting.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'WO.ID'#13#10#9',WO.WONum'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Job_Na' +
      'me'#13#10#9',JD.Sales_Initial'#13#10'FROM WorkOrder WO'#13#10#9'INNER JOIN PCJobData' +
      ' JD ON JD.ID = WO.woJobID'#13#10'WHERE WO.WONum = :WONum'
    Parameters = <
      item
        Name = 'WONum'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = Null
      end>
    Left = 400
    Top = 128
  end
  object dsWOInfo: TDataSource
    DataSet = qryWOInfo
    Left = 400
    Top = 184
  end
  object qryRecipients: TADODataSet
    Connection = dmAccounting.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'U.eMail'#13#10'FROM RFAEmailRecipients R'#13#10#9'INNER JOIN gasBin' +
      'der.dbo.Users U ON U.UserID = R.UserID'#13#10'WHERE R.SalesRep = :Sale' +
      'sRep '#13#10#9'AND LEN(U.eMail) <> 0'#13#10#9'AND ISNULL(R.IsCustomerService,0' +
      ') = 1'
    Parameters = <
      item
        Name = 'SalesRep'
        Attributes = [paNullable]
        DataType = ftString
        NumericScale = 255
        Precision = 255
        Size = 10
        Value = Null
      end>
    Left = 472
    Top = 163
  end
end
