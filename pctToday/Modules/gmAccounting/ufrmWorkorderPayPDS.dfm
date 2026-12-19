object frmWorkorderPayPDS: TfrmWorkorderPayPDS
  Left = 803
  Top = 457
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Workorder Payment Processing'
  ClientHeight = 585
  ClientWidth = 774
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
    Width = 774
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
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 97
    Width = 774
    Height = 143
    Align = alTop
    Buttons = []
    Caption = 'Payment Info'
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
      Alignment = taRightJustify
      Caption = 'Payment Received'
    end
    object Label1: TLabel
      Left = 55
      Top = 30
      Width = 61
      Height = 13
      Alignment = taRightJustify
      Caption = 'Invoice Date'
    end
    object Label7: TLabel
      Left = 56
      Top = 84
      Width = 60
      Height = 13
      Alignment = taRightJustify
      Caption = 'Builder PO #'
    end
    object Label6: TLabel
      Left = 48
      Top = 111
      Width = 68
      Height = 13
      Alignment = taRightJustify
      Caption = 'PCT Invoice #'
    end
    object Label2: TLabel
      Left = 350
      Top = 30
      Width = 73
      Height = 13
      Alignment = taRightJustify
      Caption = 'Payment Notes'
    end
    object edtPaidDate: TcxDBDateEdit
      Left = 122
      Top = 54
      DataBinding.DataField = 'PaidDate'
      DataBinding.DataSource = dsWorkorder
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnCloseUp = edtPaidDatePropertiesCloseUp
      TabOrder = 0
      OnExit = edtPaidDatePropertiesCloseUp
      Width = 100
    end
    object edtMiscChargeSent: TcxDBDateEdit
      Left = 122
      Top = 27
      DataBinding.DataField = 'MiscChargeSent'
      DataBinding.DataSource = dsWorkorder
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.OnCloseUp = edtMiscChargeSentPropertiesCloseUp
      TabOrder = 1
      OnExit = edtMiscChargeSentPropertiesCloseUp
      Width = 100
    end
    object edtBuilderPO: TcxDBTextEdit
      Left = 122
      Top = 81
      DataBinding.DataField = 'BuilderPO'
      DataBinding.DataSource = dsWorkorder
      Properties.Alignment.Horz = taCenter
      TabOrder = 2
      Width = 101
    end
    object edtInvoiceNumber: TcxDBTextEdit
      Left = 122
      Top = 108
      DataBinding.DataField = 'InvoiceNumber'
      DataBinding.DataSource = dsWorkorder
      Properties.Alignment.Horz = taCenter
      TabOrder = 3
      Width = 101
    end
    object cxLabel5: TcxLabel
      Left = 236
      Top = 28
      Caption = 'By'
      TabOrder = 4
    end
    object edtMiscChargeSentBy: TcxDBTextEdit
      Left = 258
      Top = 27
      DataBinding.DataField = 'MiscChargeSentBy'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 70
    end
    object cxLabel6: TcxLabel
      Left = 236
      Top = 55
      Caption = 'By'
      TabOrder = 6
    end
    object edtPaidBy: TcxDBTextEdit
      Left = 258
      Top = 54
      DataBinding.DataField = 'PaidBy'
      DataBinding.DataSource = dsWorkorder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 70
    end
    object mPaymentNotes: TcxDBMemo
      Left = 429
      Top = 27
      DataBinding.DataField = 'PaymentNotes'
      DataBinding.DataSource = dsWorkorder
      Properties.ScrollBars = ssVertical
      TabOrder = 8
      Height = 102
      Width = 305
    end
  end
  object pnlWOInfo: TJvCaptionPanel
    Left = 0
    Top = 39
    Width = 774
    Height = 58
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
      Left = 16
      Top = 25
      Caption = 'WO #'
      TabOrder = 0
    end
    object edtWONum: TcxDBTextEdit
      Left = 55
      Top = 24
      DataBinding.DataField = 'ID'
      DataBinding.DataSource = dsWOInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 66
    end
    object edtJobNum: TcxDBTextEdit
      Left = 186
      Top = 24
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsWOInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 61
    end
    object edtPart: TcxDBTextEdit
      Left = 298
      Top = 24
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsWOInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 47
    end
    object edtJobName: TcxDBTextEdit
      Left = 429
      Top = 24
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsWOInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 200
    end
    object cxLabel2: TcxLabel
      Left = 148
      Top = 25
      Caption = 'Job #'
      TabOrder = 5
    end
    object cxLabel3: TcxLabel
      Left = 268
      Top = 25
      Caption = 'Part'
      TabOrder = 6
    end
    object cxLabel4: TcxLabel
      Left = 372
      Top = 25
      Caption = 'Job Name'
      TabOrder = 7
    end
  end
  object pnlPurchaseOrders: TJvCaptionPanel
    Left = 0
    Top = 240
    Width = 774
    Height = 345
    Align = alClient
    Buttons = []
    Caption = 'Purchase Orders'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object grdPODetails: TcxGrid
      Left = 1
      Top = 24
      Width = 766
      Height = 314
      Align = alClient
      TabOrder = 0
      object tvPODetails: TcxGridDBTableView
        DataController.DataSource = dsPODetails
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvPODetailsPO_NUM
          end
          item
            Format = '$,0.00;($,0.00)'
            Kind = skSum
            Position = spFooter
            Column = tvPODetailsAmount
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvPODetailsPO_NUM
          end
          item
            Format = '$,0.00;($,0.00)'
            Kind = skSum
            Column = tvPODetailsAmount
          end>
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.GroupFooters = gfAlwaysVisible
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmAccounting.styOddRow
        object tvPODetailsJobID: TcxGridDBColumn
          Caption = 'Job ID'
          DataBinding.FieldName = 'JobID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPODetailsPO_NUM: TcxGridDBColumn
          Caption = 'PO#'
          DataBinding.FieldName = 'PO_NUM'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPODetailsJobNumPart: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNumPart'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPODetailsDate_Issued: TcxGridDBColumn
          Caption = 'Date Issued'
          DataBinding.FieldName = 'Date_Issued'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvPODetailsShippedDate: TcxGridDBColumn
          Caption = 'Shipped Date'
          DataBinding.FieldName = 'ShippedDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvPODetailsInstallCompleted: TcxGridDBColumn
          Caption = 'Installed Date'
          DataBinding.FieldName = 'InstallCompleted'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvPODetailsCostDate: TcxGridDBColumn
          Caption = 'Accrued Date'
          DataBinding.FieldName = 'CostDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvPODetailsAccruedPeriodShipped: TcxGridDBColumn
          Caption = 'Accrued Period (Shipped)'
          DataBinding.FieldName = 'AccruedPeriodShipped'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/yyyy'
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvPODetailsAccruedPeriodInstalled: TcxGridDBColumn
          Caption = 'Accrued Period (Installed)'
          DataBinding.FieldName = 'AccruedPeriodInstalled'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/yyyy'
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvPODetailsPOType: TcxGridDBColumn
          Caption = 'PO Type'
          DataBinding.FieldName = 'POType'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvPODetailsAmount: TcxGridDBColumn
          DataBinding.FieldName = 'Amount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 72
        end
        object tvPODetailsWOID: TcxGridDBColumn
          Caption = 'WO#'
          DataBinding.FieldName = 'WOID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '#'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvPODetailsWOPO: TcxGridDBColumn
          Caption = 'Work Order PO'
          DataBinding.FieldName = 'WOPO'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 55
        end
      end
      object lvPODetails: TcxGridLevel
        GridView = tvPODetails
      end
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
    CommandText = 'SELECT *'#13#10'FROM ProductWorkOrders'#13#10'WHERE ID = :WOID'
    Parameters = <
      item
        Name = 'WOID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 480
    Top = 127
  end
  object dsWorkorder: TDataSource
    DataSet = datWorkorder
    Left = 480
    Top = 183
  end
  object ActionList1: TActionList
    Images = dmAccounting.imgList
    OnUpdate = ActionList1Update
    Left = 232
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
      'SELECT '#13#10#9'WO.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Job_Name'#13#10#9',JD.Sal' +
      'es_Initial'#13#10'FROM ProductWorkOrders WO'#13#10#9'INNER JOIN PCJobData JD ' +
      'ON JD.ID = WO.JobID'#13#10'WHERE WO.ID = :WONum'
    Parameters = <
      item
        Name = 'WONum'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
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
  object qryPODetails: TADODataSet
    Connection = dmAccounting.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'JobID'#13#10#9',PO_NUM'#13#10#9',JobNumPart'#13#10#9',Date_Issued'#13#10#9',Shippe' +
      'dDate'#13#10#9',InstallCompleted'#13#10#9',CostDate'#13#10#9',RIGHT('#39'0000'#39'+CAST(YEAR(' +
      'CostDate) AS VARCHAR(4)),4) +'#39'/'#39'+ RIGHT('#39'00'#39'+CAST(MONTH(CostDate' +
      ') AS VARCHAR(2)),2) AS CostPeriod'#13#10#9',RIGHT('#39'0000'#39'+CAST(YEAR(Ship' +
      'pedDate) AS VARCHAR(4)),4) +'#39'/'#39'+  RIGHT('#39'00'#39'+CAST(MONTH(ShippedD' +
      'ate) AS VARCHAR(2)),2) AS ShippedPeriod'#13#10#9',RIGHT('#39'0000'#39'+CAST(YEA' +
      'R(InstallCompleted) AS VARCHAR(4)),4) +'#39'/'#39'+  RIGHT('#39'00'#39'+CAST(MON' +
      'TH(InstallCompleted) AS VARCHAR(2)),2) AS InstallPeriod'#13#10#9',CAST(' +
      'RIGHT('#39'00'#39'+CAST(MONTH('#13#10#9#9'CASE'#13#10#9#9#9'WHEN CostDate IS NOT NULL THE' +
      'N CostDate'#13#10#9#9#9'WHEN CostDate IS NULL AND ISNULL(Date_Issued,0) >' +
      ' ISNULL(ShippedDate,0) THEN Date_Issued'#13#10#9#9#9'WHEN CostDate IS NUL' +
      'L AND ISNULL(Date_Issued,0) <= ISNULL(ShippedDate,0) THEN Shippe' +
      'dDate'#13#10#9#9'END) AS VARCHAR(2)),2) +'#39'/01/'#39'+ RIGHT('#39'0000'#39'+CAST(YEAR(' +
      #13#10#9#9'CASE'#13#10#9#9#9'WHEN CostDate IS NOT NULL THEN CostDate'#13#10#9#9#9'WHEN Co' +
      'stDate IS NULL AND ISNULL(Date_Issued,0) > ISNULL(ShippedDate,0)' +
      ' THEN Date_Issued'#13#10#9#9#9'WHEN CostDate IS NULL AND ISNULL(Date_Issu' +
      'ed,0) <= ISNULL(ShippedDate,0) THEN ShippedDate'#13#10#9#9'END) AS VARCH' +
      'AR(4)),4) AS DATETIME) AS AccruedPeriodShipped'#13#10#13#10#9',CAST(RIGHT('#39 +
      '00'#39'+CAST(MONTH('#13#10#9#9'CASE'#13#10#9#9#9'WHEN CostDate IS NOT NULL THEN CostD' +
      'ate'#13#10#9#9#9'WHEN CostDate IS NULL AND ISNULL(Date_Issued,0) > ISNULL' +
      '(InstallCompleted,0) THEN Date_Issued'#13#10#9#9#9'WHEN CostDate IS NULL ' +
      'AND ISNULL(Date_Issued,0) <= ISNULL(InstallCompleted,0) THEN Ins' +
      'tallCompleted'#13#10#9#9'END) AS VARCHAR(2)),2) +'#39'/01/'#39'+ RIGHT('#39'0000'#39'+CA' +
      'ST(YEAR('#13#10#9#9'CASE'#13#10#9#9#9'WHEN CostDate IS NOT NULL THEN CostDate'#13#10#9#9 +
      #9'WHEN CostDate IS NULL AND ISNULL(Date_Issued,0) > ISNULL(Instal' +
      'lCompleted,0) THEN Date_Issued'#13#10#9#9#9'WHEN CostDate IS NULL AND ISN' +
      'ULL(Date_Issued,0) <= ISNULL(InstallCompleted,0) THEN InstallCom' +
      'pleted'#13#10#9#9'END) AS VARCHAR(4)),4) AS DATETIME) AS AccruedPeriodIn' +
      'stalled'#13#10#9',Amount'#13#10#9',CASE WHEN InstallPO = 1 THEN '#39'Labor'#39' ELSE '#39 +
      'Material'#39' END AS POType'#13#10#9',ISNULL(WOID,0) AS WOID'#13#10#9',CASE WHEN I' +
      'SNULL(WOID,0) = 0 THEN '#39'No'#39' ELSE '#39'Yes'#39' END AS WOPO'#13#10'FROM _vMTO_P' +
      'urchaseOrders '#13#10'WHERE JOBID = :JobID AND ProductLineID = :Produc' +
      'tLineID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = '397448'
      end
      item
        Name = 'ProductLineID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 2
      end>
    Left = 568
    Top = 128
  end
  object dsPODetails: TDataSource
    DataSet = qryPODetails
    Left = 568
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
    Left = 632
    Top = 163
  end
end
