object frmPurchaseOrderDEF: TfrmPurchaseOrderDEF
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsDialog
  Caption = 'Purchase Order Form'
  ClientHeight = 697
  ClientWidth = 407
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
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 102
    Width = 407
    Height = 145
    Align = alTop
    Buttons = []
    Caption = 'Job Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    Resizable = False
    TabOrder = 2
    object Label3: TLabel
      Left = 43
      Top = 61
      Width = 52
      Height = 13
      Alignment = taRightJustify
      Caption = 'Contractor'
    end
    object Label4: TLabel
      Left = 48
      Top = 88
      Width = 47
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job Name'
    end
    object Label5: TLabel
      Left = 35
      Top = 115
      Width = 60
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job Location'
    end
    object Label1: TLabel
      Left = 67
      Top = 34
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job #'
    end
    object Label2: TLabel
      Left = 225
      Top = 34
      Width = 20
      Height = 13
      Alignment = taRightJustify
      Caption = 'Part'
    end
    object edtContractor: TcxDBTextEdit
      Left = 101
      Top = 58
      DataBinding.DataField = 'Contractor'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 200
    end
    object edtJobName: TcxDBTextEdit
      Left = 101
      Top = 85
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 200
    end
    object edtJobLocation: TcxDBTextEdit
      Left = 101
      Top = 112
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 200
    end
    object edtJobNum: TcxTextEdit
      Left = 101
      Top = 31
      Properties.Alignment.Horz = taCenter
      TabOrder = 3
      OnEnter = edtJobNumEnter
      OnExit = edtJobNumExit
      OnKeyDown = edtJobNumKeyDown
      Width = 70
    end
    object cbPart: TcxComboBox
      Left = 251
      Top = 31
      Properties.OnCloseUp = cbPartPropertiesCloseUp
      TabOrder = 4
      OnExit = cbPartPropertiesCloseUp
      Width = 50
    end
  end
  object pnlPOInfo: TJvCaptionPanel
    Left = 0
    Top = 247
    Width = 407
    Height = 283
    Align = alClient
    Buttons = []
    Caption = 'PO Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = False
    Resizable = False
    TabOrder = 3
    object Label7: TLabel
      Left = 61
      Top = 118
      Width = 34
      Height = 13
      Alignment = taRightJustify
      Caption = 'Vendor'
    end
    object Label10: TLabel
      Left = 70
      Top = 37
      Width = 25
      Height = 13
      Alignment = taRightJustify
      Caption = 'PO #'
    end
    object Label6: TLabel
      Left = 36
      Top = 64
      Width = 57
      Height = 13
      Alignment = taRightJustify
      Caption = 'Department'
    end
    object Label9: TLabel
      Left = 42
      Top = 145
      Width = 53
      Height = 13
      Alignment = taRightJustify
      Caption = 'Description'
    end
    object Label16: TLabel
      Left = 36
      Top = 91
      Width = 59
      Height = 13
      Alignment = taRightJustify
      Caption = 'Product Line'
    end
    object edtPONumber: TcxDBTextEdit
      Left = 101
      Top = 34
      TabStop = False
      DataBinding.DataField = 'PO_Num'
      DataBinding.DataSource = dsPurchaseOrder
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.ReadOnly = True
      Style.TextStyle = [fsBold]
      StyleDisabled.TextColor = clWindowText
      StyleDisabled.TextStyle = [fsBold]
      TabOrder = 0
      Width = 200
    end
    object edtVendor: TcxDBLookupComboBox
      Left = 101
      Top = 115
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
      Properties.ListSource = dmPurchaseOrders.dsSageMTOVendors
      TabOrder = 4
      Width = 200
    end
    object edtDescription: TcxDBMemo
      Left = 101
      Top = 142
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsPurchaseOrder
      Properties.ScrollBars = ssVertical
      TabOrder = 5
      Height = 128
      Width = 200
    end
    object edDepartment: TcxDBTextEdit
      Left = 101
      Top = 61
      DataBinding.DataField = 'Department'
      DataBinding.DataSource = dsPurchaseOrder
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 200
    end
    object edtProductLine: TcxTextEdit
      Left = 101
      Top = 88
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Text = 'Cabinets'
      Width = 200
    end
    object cbProductLineID: TcxDBLookupComboBox
      Left = 101
      Top = 88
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
      Properties.ListSource = dsProductLines
      Properties.OnChange = cbProductLineIDPropertiesChange
      TabOrder = 3
      Width = 200
    end
  end
  object pnlToolbar: TPanel
    Left = 0
    Top = 0
    Width = 407
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 166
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
        Visible = False
      end
    end
    object pnlProductLine: TPanel
      Left = 221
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
  object pnlProductInfo: TJvCaptionPanel
    Left = 0
    Top = 530
    Width = 407
    Height = 167
    Align = alBottom
    Buttons = []
    Caption = 'Product Information'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 4
    Visible = False
    object Label11: TLabel
      Left = 44
      Top = 28
      Width = 52
      Height = 13
      Alignment = taRightJustify
      Caption = 'Order Ref.'
    end
    object Label12: TLabel
      Left = 58
      Top = 55
      Width = 37
      Height = 13
      Alignment = taRightJustify
      Caption = 'Amount'
    end
    object Label14: TLabel
      Left = 54
      Top = 83
      Width = 41
      Height = 13
      Alignment = taRightJustify
      Caption = 'PO Type'
    end
    object Label8: TLabel
      Left = 49
      Top = 109
      Width = 46
      Height = 13
      Alignment = taRightJustify
      Caption = 'Ship Date'
    end
    object Label13: TLabel
      Left = 40
      Top = 136
      Width = 55
      Height = 13
      Alignment = taRightJustify
      Caption = 'Install Date'
    end
    object edtOrderRef: TcxDBTextEdit
      Left = 101
      Top = 25
      DataBinding.DataField = 'OrderReference'
      DataBinding.DataSource = dsPurchaseOrder
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      Width = 200
    end
    object edtAmount: TcxDBCurrencyEdit
      Left = 101
      Top = 52
      DataBinding.DataField = 'Amount'
      DataBinding.DataSource = dsPurchaseOrder
      Properties.Alignment.Horz = taCenter
      TabOrder = 1
      Width = 200
    end
    object edtInstall: TcxDBImageComboBox
      Left = 101
      Top = 79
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
      TabOrder = 2
      Width = 200
    end
    object edtShipDate: TcxDBDateEdit
      Left = 101
      Top = 106
      DataBinding.DataField = 'DeliveryInstall_Complete'
      DataBinding.DataSource = dsProductInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 90
    end
    object cxDBDateEdit1: TcxDBDateEdit
      Left = 101
      Top = 133
      DataBinding.DataField = 'InstallInspected_Complete '
      DataBinding.DataSource = dsProductInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 90
    end
  end
  object pnlPOType: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 407
    Height = 61
    Align = alTop
    Buttons = []
    Caption = 'PO Type'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label15: TLabel
      Left = 33
      Top = 29
      Width = 62
      Height = 13
      Alignment = taRightJustify
      Caption = 'PO Category'
    end
    object edtPOType: TcxDBComboBox
      Left = 101
      Top = 26
      DataBinding.DataField = 'POType'
      DataBinding.DataSource = dsPurchaseOrder
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Inventory'
        'MTO'
        'Misc'
        'PDS')
      TabOrder = 0
      Width = 200
    end
  end
  object qryJobInfo: TADODataSet
    Connection = dmPurchaseOrders.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' JD.ID'#13#10#9',JD.JobNum'#13#10#9',JD.Part'#13#10#9',JD.Job_Name'#13#10#9',JD.Jo' +
      'b_Location'#13#10#9',C.Name AS Contractor'#13#10'FROM PCJobData JD'#13#10#9'LEFT OUT' +
      'ER JOIN Contractor C ON C.ID = JD.ContractorID'#13#10'WHERE JD.ID = :J' +
      'obID'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 120
    Top = 201
  end
  object dsJobInfo: TDataSource
    DataSet = qryJobInfo
    Left = 152
    Top = 201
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
    Left = 120
    Top = 159
  end
  object qryPart: TADODataSet
    Connection = dmPurchaseOrders.conMPCS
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
    Left = 264
    Top = 167
  end
  object alDB: TActionList
    Images = dmPurchaseOrders.imgList
    OnUpdate = alDBUpdate
    Left = 184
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
  object datPurchaseOrder: TADODataSet
    Connection = dmPurchaseOrders.conMPCS
    CursorType = ctStatic
    BeforePost = datPurchaseOrderBeforePost
    OnNewRecord = datPurchaseOrderNewRecord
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
    Left = 152
    Top = 384
  end
  object dsPurchaseOrder: TDataSource
    DataSet = datPurchaseOrder
    Left = 248
    Top = 384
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
    Left = 192
    Top = 160
  end
  object qryProductLines: TADODataSet
    Connection = dmPurchaseOrders.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID, ProductLine '#13#10'FROM ProductLine'#13#10'WHERE ID <> 4'#13#10'ORDER ' +
      'BY PRoductLine'
    Parameters = <>
    Left = 200
    Top = 442
  end
  object dsProductLines: TDataSource
    DataSet = qryProductLines
    Left = 240
    Top = 442
  end
  object qryProductInfo: TADODataSet
    Connection = dmPurchaseOrders.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @PRODUCTLINE VARCHAR(20) = :ProductLine'#13#10'DECLARE @JOBID ' +
      'INT = :JobID'#13#10'DECLARE @SQL VARCHAR(MAX)'#13#10'DECLARE @TABLENAME VARC' +
      'HAR(50)'#13#10'SELECT @TABLENAME = '#13#10#9'CASE '#13#10#9#9'WHEN @PRODUCTLINE = '#39'Ap' +
      'pliance'#39' THEN '#39'Appliance_Jobs'#39#13#10#9#9'WHEN @PRODUCTLINE = '#39'Solid Sur' +
      'face'#39' THEN '#39'CounterTop_Jobs'#39#13#10#9#9'WHEN @PRODUCTLINE = '#39'Flooring'#39' T' +
      'HEN '#39'Floor_Jobs'#39#13#10#9#9'WHEN @PRODUCTLINE = '#39'Design Service'#39' THEN '#39'D' +
      'esign_Jobs'#39#13#10#9#9'WHEN @PRODUCTLINE = '#39'Window Covering'#39' THEN '#39'Windo' +
      'w_Jobs'#39#13#10#9#9'WHEN @PRODUCTLINE = '#39'Cabinet'#39' THEN '#39'PCJobData'#39#13#10#9'ELSE' +
      ' '#39'No Table'#39#13#10#9'END '#13#10#13#10'IF @TABLENAME = '#39'No Table'#39#13#10'BEGIN'#13#10#9'SELECT' +
      ' @JOBID AS JobID, NULL AS DeliveryInstall_Scheduled, NULL AS Del' +
      'iveryInstall_Complete'#13#10'END'#13#10'ELSE'#13#10'BEGIN'#13#10#9'IF @PRODUCTLINE = '#39'Cab' +
      'inet'#39#13#10#9'BEGIN'#13#10#9#9'SET @SQL = '#13#10#9#9#9#39'SELECT '#39'+ '#13#10#9#9#9#39#9'ID '#39'+'#13#10#9#9#9#39#9',' +
      'Committed_Delivery_Date AS DeliveryInstall_Scheduled '#39'+'#13#10#9#9#9#39#9',S' +
      'hipped AS DeliveryInstall_Complete '#39'+'#13#10#9#9#9#39#9',Closed_by_CabInstal' +
      'l AS InstallInspected_Complete '#39'+'#13#10#9#9#9#39'FROM PCJobData '#39'+'#13#10#9#9#9#39'WH' +
      'ERE ID = <JobID> '#39#13#10#9'END'#13#10#9'ELSE'#13#10#9'BEGIN'#13#10#9#9'SET @SQL = '#13#10#9#9#9#39'SELE' +
      'CT '#39'+'#13#10#9#9#9#39#9'JobID '#39'+'#13#10#9#9#9#39#9',DeliveryInstall_Scheduled '#39'+'#13#10#9#9#9#39#9',' +
      'DeliveryInstall_Complete '#39'+'#13#10#9#9#9#39#9',InstallInspected_Complete '#39'+'#13 +
      #10#9#9#9#39'FROM <TableName> '#39'+'#13#10#9#9#9#39'WHERE JobID = <JobID> '#39#13#10#9#9'SET @SQ' +
      'L = REPLACE(@SQL, '#39'<TableName>'#39',@TABLENAME)'#13#10#9'END'#13#10#9'SET @SQL = R' +
      'EPLACE(@SQL, '#39'<JobID>'#39',@JOBID)'#13#10#9'EXEC (@SQL)'#13#10'END'#13#10#13#10#13#10#13#10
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
    Left = 136
    Top = 588
  end
  object dsProductInfo: TDataSource
    DataSet = qryProductInfo
    Left = 166
    Top = 588
  end
  object qryFlooring: TADODataSet
    Connection = dmPurchaseOrders.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT ID, ProductLine '#13#10'FROM ProductLine'#13#10'WHERE ID IN (5,6,7)'#13#10 +
      'ORDER BY PRoductLine'
    Parameters = <>
    Left = 56
    Top = 442
  end
end
