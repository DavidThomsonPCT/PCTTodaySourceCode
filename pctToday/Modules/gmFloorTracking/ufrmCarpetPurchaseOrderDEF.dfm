object frmCarpetPurchaseOrderDEF: TfrmCarpetPurchaseOrderDEF
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'Carpet Purchase Order'
  ClientHeight = 657
  ClientWidth = 465
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pnlToolbar: TPanel
    Left = 0
    Top = 0
    Width = 465
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 144
      Height = 39
      Align = alLeft
      ButtonHeight = 41
      ButtonWidth = 41
      Caption = 'ToolBar1'
      Images = dmFloorTracking.imgList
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
        ImageIndex = 14
        Style = tbsSeparator
      end
      object btnCancelPO: TToolButton
        Left = 98
        Top = 0
        Hint = 'Cancel PO'
        Caption = 'Cancel PO'
        ImageIndex = 35
        ParentShowHint = False
        ShowHint = True
        OnClick = btnCancelPOClick
      end
    end
  end
  object pnlPOInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 465
    Height = 290
    Align = alTop
    Buttons = []
    Caption = 'Carpet - PO Information'
    CaptionColor = 542411668
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label7: TLabel
      Left = 47
      Top = 54
      Width = 34
      Height = 13
      Caption = 'Vendor'
    end
    object Label9: TLabel
      Left = 19
      Top = 162
      Width = 62
      Height = 13
      Caption = 'PO Comment'
    end
    object Label10: TLabel
      Left = 56
      Top = 27
      Width = 25
      Height = 13
      Caption = 'PO #'
    end
    object Label1: TLabel
      Left = 12
      Top = 81
      Width = 69
      Height = 13
      Caption = 'Vendor Ref. #'
    end
    object Label2: TLabel
      Left = 44
      Top = 135
      Width = 37
      Height = 13
      Caption = 'Amount'
    end
    object Label4: TLabel
      Left = 40
      Top = 109
      Width = 41
      Height = 13
      Caption = 'PO Type'
    end
    object edtPONum: TcxDBTextEdit
      Left = 87
      Top = 24
      DataBinding.DataField = 'PONum'
      DataBinding.DataSource = dsPO
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 145
    end
    object edtVendor: TcxDBLookupComboBox
      Left = 87
      Top = 51
      DataBinding.DataField = 'Vendor'
      DataBinding.DataSource = dsPO
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsEditList
      Properties.KeyFieldNames = 'VendorName'
      Properties.ListColumns = <
        item
          FieldName = 'VendorName'
        end>
      Properties.ListSource = dsVendors
      Properties.OnNewLookupDisplayText = edtVendorPropertiesNewLookupDisplayText
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 145
    end
    object edtOrderRef: TcxDBTextEdit
      Left = 87
      Top = 78
      DataBinding.DataField = 'OrderReference'
      DataBinding.DataSource = dsPO
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 145
    end
    object edtAmount: TcxDBCurrencyEdit
      Left = 87
      Top = 132
      DataBinding.DataField = 'Amount'
      DataBinding.DataSource = dsPO
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 145
    end
    object mDescription: TcxDBMemo
      Left = 87
      Top = 159
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsPO
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Height = 121
      Width = 354
    end
    object edtInstallPO: TcxDBImageComboBox
      Left = 87
      Top = 105
      DataBinding.DataField = 'InstallPO'
      DataBinding.DataSource = dsPO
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
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 145
    end
    object GroupBox1: TGroupBox
      Left = 256
      Top = 24
      Width = 185
      Height = 96
      Caption = 'PO Order'
      TabOrder = 6
      object Label20: TLabel
        Left = 36
        Top = 17
        Width = 45
        Height = 13
        Alignment = taRightJustify
        Caption = 'Complete'
        WordWrap = True
      end
      object Label24: TLabel
        Left = 15
        Top = 41
        Width = 66
        Height = 13
        Caption = 'Completed By'
      end
      object Label25: TLabel
        Left = 10
        Top = 68
        Width = 71
        Height = 13
        Caption = 'Complete Date'
      end
      object edtCompleteBy: TcxDBTextEdit
        Left = 87
        Top = 38
        DataBinding.DataField = 'CompleteBy'
        DataBinding.DataSource = dsPO
        Enabled = False
        Properties.Alignment.Horz = taCenter
        StyleDisabled.TextColor = clWindowText
        TabOrder = 1
        Width = 86
      end
      object edtCompleteDate: TcxDBDateEdit
        Left = 87
        Top = 65
        DataBinding.DataField = 'CompleteDate'
        DataBinding.DataSource = dsPO
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 2
        Width = 86
      end
      object edtComplete: TcxCheckBox
        Left = 87
        Top = 15
        Properties.NullStyle = nssUnchecked
        Style.TransparentBorder = False
        TabOrder = 0
        OnClick = edtCompleteClick
      end
    end
  end
  object pnlCancelPO: TJvCaptionPanel
    Left = 0
    Top = 331
    Width = 465
    Height = 190
    Align = alTop
    Buttons = []
    Caption = 'Cancel PO'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    Visible = False
    object Label3: TLabel
      Left = 11
      Top = 58
      Width = 71
      Height = 13
      Caption = 'Cancel Reason'
    end
    object Label5: TLabel
      Left = 24
      Top = 27
      Width = 58
      Height = 13
      Caption = 'Cancel Date'
    end
    object Label6: TLabel
      Left = 255
      Top = 27
      Width = 47
      Height = 13
      Caption = 'Cancel By'
    end
    object edtCancelReason: TcxDBMemo
      Left = 88
      Top = 55
      DataBinding.DataField = 'CancelledReason'
      DataBinding.DataSource = dsCancelPO
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Height = 121
      Width = 353
    end
    object edtCancelledDate: TcxDBDateEdit
      Left = 88
      Top = 24
      DataBinding.DataField = 'CancelledDate'
      DataBinding.DataSource = dsCancelPO
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 80
    end
    object edtCancelledBy: TcxDBTextEdit
      Left = 308
      Top = 24
      DataBinding.DataField = 'CancelledBy'
      DataBinding.DataSource = dsCancelPO
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 121
    end
  end
  object pnlCostApproval: TJvCaptionPanel
    Left = 0
    Top = 521
    Width = 465
    Height = 53
    Align = alTop
    Buttons = []
    Caption = 'Cost Approval'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object Label16: TLabel
      Left = 14
      Top = 25
      Width = 73
      Height = 13
      Alignment = taRightJustify
      Caption = 'Approved Date'
      WordWrap = True
    end
    object Label23: TLabel
      Left = 240
      Top = 25
      Width = 62
      Height = 13
      Alignment = taRightJustify
      Caption = 'Approved By'
      WordWrap = True
    end
    object edtApprovedDate: TcxDBDateEdit
      Left = 93
      Top = 22
      DataBinding.DataField = 'ApprovedDate'
      DataBinding.DataSource = dsPOInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      Properties.ShowTime = False
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 90
    end
    object edtApprovedBy: TcxDBTextEdit
      Left = 308
      Top = 22
      DataBinding.DataField = 'ApprovedBy'
      DataBinding.DataSource = dsPOInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 121
    end
  end
  object pnlAccrualApproval: TJvCaptionPanel
    Left = 0
    Top = 574
    Width = 465
    Height = 83
    Align = alClient
    Buttons = []
    Caption = 'Accrual Approval'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 4
    object Label8: TLabel
      Left = 41
      Top = 26
      Width = 46
      Height = 13
      Caption = 'Ship Date'
    end
    object Label11: TLabel
      Left = 26
      Top = 53
      Width = 61
      Height = 13
      Caption = 'Accrual Date'
    end
    object Label13: TLabel
      Left = 248
      Top = 53
      Width = 54
      Height = 13
      Alignment = taRightJustify
      Caption = 'Accrued By'
      WordWrap = True
    end
    object edtShipDate: TcxDBDateEdit
      Left = 93
      Top = 23
      DataBinding.DataField = 'ShippedDate'
      DataBinding.DataSource = dsPOInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 90
    end
    object edtAccrualDate: TcxDBDateEdit
      Left = 93
      Top = 50
      DataBinding.DataField = 'CostDate'
      DataBinding.DataSource = dsPOInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DateButtons = [btnClear, btnToday]
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 90
    end
    object edtCostBy: TcxDBTextEdit
      Left = 308
      Top = 50
      DataBinding.DataField = 'CostBy'
      DataBinding.DataSource = dsPOInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 121
    end
  end
  object alDB: TActionList
    Images = dmFloorTracking.imgList
    OnUpdate = alDBUpdate
    Left = 248
    Top = 88
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 12
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 13
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object qryVendors: TADODataSet
    Connection = dmFloorTracking.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9'V.VendorID, CompanyName AS VendorName, PL.ProductLine'#13 +
      #10'FROM Vendor V'#13#10#9'INNER JOIN '#13#10#9#9'(SELECT VendorID, ProductLine'#13#10#9 +
      #9' FROM VendorProductLines VP '#13#10#9#9#9'INNER JOIN ProductLine PT ON P' +
      'T.ID = VP.ProductLineID) PL ON PL.VendorID = V.VendorID'#13#10'WHERE P' +
      'L.ProductLine = '#39'Carpet'#39#13#10'ORDER BY CompanyName'#13#10
    Parameters = <>
    Left = 224
    Top = 232
  end
  object dsVendors: TDataSource
    DataSet = qryVendors
    Left = 224
    Top = 280
  end
  object memPO: TdxMemData
    Indexes = <>
    SortOptions = []
    OnNewRecord = memPONewRecord
    Left = 144
    Top = 233
    object memPOPONum: TIntegerField
      FieldName = 'PONum'
    end
    object memPOVendor: TStringField
      FieldName = 'Vendor'
      Size = 50
    end
    object memPOOrderReference: TStringField
      FieldName = 'OrderReference'
      Size = 50
    end
    object memPOAmount: TCurrencyField
      FieldName = 'Amount'
    end
    object memPOCostDate: TDateTimeField
      FieldName = 'CostDate'
    end
    object memPODescription: TStringField
      FieldName = 'Description'
      Size = 500
    end
    object memPOProductLine: TStringField
      FieldName = 'ProductLine'
      Size = 50
    end
    object memPOJobID: TIntegerField
      FieldName = 'JobID'
    end
    object memPOInstallPO: TBooleanField
      FieldName = 'InstallPO'
    end
    object memPOCompleteBy: TStringField
      FieldName = 'CompleteBy'
      Size = 50
    end
    object memPOCompleteDate: TDateTimeField
      FieldName = 'CompleteDate'
    end
  end
  object qryNextPONum: TADODataSet
    Connection = dmFloorTracking.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT TOP 1 PO_Num+1 AS NextPO FROM _MTO_PurchaseOrders ORDER B' +
      'Y PO_Num DESC'
    Parameters = <>
    Left = 304
    Top = 153
  end
  object dsPO: TDataSource
    DataSet = memPO
    Left = 144
    Top = 281
  end
  object cmdInsert: TADOCommand
    CommandText = 
      'DECLARE @USERID VARCHAR(50) = :UserID'#13#10'DECLARE @JOBID INT = :Job' +
      'ID'#13#10'DECLARE @VENDOR VARCHAR(100) = :Vendor'#13#10'DECLARE @DESCRIPTION' +
      ' VARCHAR(200) = :Description'#13#10'DECLARE @JOBNUM INT'#13#10'DECLARE @PART' +
      ' VARCHAR(10)'#13#10'DECLARE @PRODUCTLINE VARCHAR(50) = :ProductLine'#13#10'D' +
      'ECLARE @AMOUNT MONEY = :Amount'#13#10'DECLARE @ORDERREF VARCHAR(50) = ' +
      ':OrderRef'#13#10'DECLARE @COSTDATE DATETIME = :CostDate'#13#10'DECLARE @INST' +
      'ALLPO BIT = :InstallPO'#13#10'DECLARE @COMPLETEDATE DATETIME = :Comple' +
      'teDate '#13#10'DECLARE @COMPLETEBY VARCHAR(50) = :CompleteBy'#13#10#13#10'DECLAR' +
      'E @VENDORID INT'#13#10#13#10'SET @VENDORID = '#13#10#9'(SELECT TOP 1 V.VendorID'#13#10 +
      #9' FROM Vendor V'#13#10#9#9'INNER JOIN VendorProductLines VP ON VP.Vendor' +
      'ID = V.VendorID AND VP.ProductLineID = 4'#13#10#9' WHERE CompanyName = ' +
      '@VENDOR)'#13#10#13#10'SELECT '#13#10#9' @JOBNUM = JobNum'#13#10#9',@PART = Part'#13#10'FROM PC' +
      'JobData'#13#10'WHERE ID = @JOBID'#13#10#13#10'INSERT INTO _MTO_PurchaseOrders'#13#10#9 +
      '(Date_Issued,Issued_By,JobID,VendorID,Vendor,Description,JobNum,' +
      'Part,ProductLine,Amount,OrderReference,CostDate,InstallPO,POType' +
      ', CompleteBy, CompleteDate)'#13#10'VALUES'#13#10#9'(GETDATE(),@USERID,@JOBID,' +
      '@VENDORID,@VENDOR,@DESCRIPTION,@JOBNUM,@PART,@PRODUCTLINE,@AMOUN' +
      'T,@ORDERREF,@COSTDATE,@INSTALLPO,'#39'CP'#39',@COMPLETEBY,@COMPLETEDATE)' +
      #13#10
    Connection = dmFloorTracking.conMPCS
    Parameters = <
      item
        Name = 'UserID'
        DataType = ftString
        Size = 50
        Value = Null
      end
      item
        Name = 'JobID'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'Vendor'
        DataType = ftString
        Size = 50
        Value = Null
      end
      item
        Name = 'Description'
        DataType = ftString
        Size = 200
        Value = Null
      end
      item
        Name = 'ProductLine'
        DataType = ftString
        Size = 50
        Value = Null
      end
      item
        Name = 'Amount'
        DataType = ftFloat
        Size = -1
        Value = Null
      end
      item
        Name = 'OrderRef'
        DataType = ftString
        Size = 50
        Value = Null
      end
      item
        Name = 'CostDate'
        DataType = ftDateTime
        Size = -1
        Value = Null
      end
      item
        Name = 'InstallPO'
        DataType = ftBoolean
        Size = -1
        Value = Null
      end
      item
        Name = 'CompleteDate'
        DataType = ftDateTime
        Size = -1
        Value = Null
      end
      item
        Name = 'CompleteBy'
        DataType = ftString
        Size = 50
        Value = Null
      end>
    Left = 312
    Top = 209
  end
  object qryPO: TADODataSet
    Connection = dmFloorTracking.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    AfterOpen = qryPOAfterOpen
    CommandText = 
      'SELECT '#13#10#9' PO.PO_Num'#13#10#9',PO.Date_Issued'#13#10#9',PO.Issued_By'#13#10#9',PO.Job' +
      'ID'#13#10#9',PO.Department'#13#10#9',PO.Vendor'#13#10#9',PO.Description'#13#10#9',PO.Product' +
      'Line'#13#10#9',PO.Amount'#13#10#9',PO.OrderReference'#13#10#9',PO.ShippedDate'#13#10#9',PO.C' +
      'ostDate'#13#10#9',PO.CostBy'#13#10#9',PO.InstallPO'#13#10#9',PO.ApprovedDate'#13#10#9',PO.Ap' +
      'provedBy'#13#10#9',PO.CancelledDate'#13#10#9',PO.CancelledBy'#13#10#9',PO.CompleteDat' +
      'e'#13#10#9',PO.CompleteBy'#13#10'FROM _vMTO_PurchaseOrders PO'#13#10'WHERE PO.PO_Nu' +
      'm = :PONum'
    Parameters = <
      item
        Name = 'PONum'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 368
    Top = 225
  end
  object cmdUpdate: TADOCommand
    CommandText = 
      'DECLARE @PONUM INT = :PONum'#13#10'DECLARE @VENDOR VARCHAR(50) = :Vend' +
      'or'#13#10'DECLARE @ORDERREF VARCHAR(50) = :OrderRef'#13#10'DECLARE @AMOUNT M' +
      'ONEY = :Amount'#13#10'DECLARE @INSTALLPO BIT = :InstallPO'#13#10'DECLARE @CO' +
      'STDATE DATETIME = :CostDate'#13#10'DECLARE @DESCRIPTION VARCHAR(200) =' +
      ' :Description'#13#10'DECLARE @USERID VARCHAR(50) = :UserID'#13#10'DECLARE @C' +
      'OMPLETEDATE DATETIME = :CompleteDate'#13#10'DECLARE @COMPLETEBY VARCHA' +
      'R(50) = :CompleteBy'#13#10#13#10'DECLARE @VENDORID INT'#13#10#13#10'SET @VENDORID = ' +
      #13#10#9'(SELECT TOP 1 V.VendorID'#13#10#9' FROM Vendor V'#13#10#9#9'INNER JOIN Vendo' +
      'rProductLines VP ON VP.VendorID = V.VendorID AND VP.ProductLineI' +
      'D = 4'#13#10#9' WHERE CompanyName = @VENDOR)'#13#10#13#10'UPDATE _MTO_PurchaseOrd' +
      'ers'#13#10#9'SET VendorID = @VENDORID'#13#10#9#9',Vendor = @VENDOR'#13#10#9#9',OrderRef' +
      'erence = @ORDERREF'#13#10#9#9',Amount = @AMOUNT'#13#10#9#9',InstallPO = @INSTALL' +
      'PO'#13#10#9#9',CostDate = @COSTDATE'#13#10#9#9',Description = @DESCRIPTION'#13#10#9#9',C' +
      'ompleteBy = @COMPLETEBY'#13#10#9#9',CompleteDate = @COMPLETEDATE'#13#10'WHERE ' +
      'PO_Num = @PONUM'
    Connection = dmFloorTracking.conMPCS
    Parameters = <
      item
        Name = 'PONum'
        DataType = ftInteger
        Size = -1
        Value = Null
      end
      item
        Name = 'Vendor'
        DataType = ftString
        Size = 50
        Value = Null
      end
      item
        Name = 'OrderRef'
        DataType = ftString
        Size = 50
        Value = Null
      end
      item
        Name = 'Amount'
        DataType = ftFloat
        Size = -1
        Value = Null
      end
      item
        Name = 'InstallPO'
        DataType = ftBoolean
        Size = -1
        Value = Null
      end
      item
        Name = 'CostDate'
        DataType = ftDateTime
        Size = -1
        Value = Null
      end
      item
        Name = 'Description'
        DataType = ftString
        Size = 200
        Value = Null
      end
      item
        Name = 'UserID'
        DataType = ftString
        Size = 50
        Value = Null
      end
      item
        Name = 'CompleteDate'
        DataType = ftDateTime
        Size = -1
        Value = Null
      end
      item
        Name = 'CompleteBy'
        DataType = ftString
        Size = 50
        Value = Null
      end>
    Left = 304
    Top = 257
  end
  object datCancelPO: TADODataSet
    Connection = dmFloorTracking.conMPCS
    CursorType = ctStatic
    BeforePost = datCancelPOBeforePost
    CommandText = 
      'SELECT '#13#10#9' PO.PO_Num'#13#10#9',PO.JobID'#13#10#9',PO.CancelledDate'#13#10#9',PO.Cance' +
      'lledBy'#13#10#9',PO.CancelledReason'#13#10'FROM _MTO_PurchaseOrders PO'#13#10'WHERE' +
      ' PO.PO_Num = :PONum'
    Parameters = <
      item
        Name = 'PONum'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 191
    Top = 454
  end
  object dsCancelPO: TDataSource
    DataSet = datCancelPO
    Left = 271
    Top = 454
  end
  object dsPOInfo: TDataSource
    DataSet = qryPO
    Left = 368
    Top = 281
  end
end
