inherited frmProcessWOScanned: TfrmProcessWOScanned
  Left = 2104
  Top = 53
  Caption = 'Import Export WO Scanned'
  ClientHeight = 235
  ClientWidth = 438
  Position = poOwnerFormCenter
  ExplicitWidth = 456
  ExplicitHeight = 276
  PixelsPerInch = 96
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 216
    Width = 438
    ExplicitTop = 272
    ExplicitWidth = 438
  end
  object JvCaptionPanel1: TJvCaptionPanel [1]
    Left = 0
    Top = 0
    Width = 438
    Height = 175
    Align = alClient
    Buttons = []
    Caption = 'Import / Export WO'#39's'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clWhite
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitTop = 41
    ExplicitHeight = 190
    object Label1: TLabel
      Left = 25
      Top = 30
      Width = 32
      Height = 13
      Caption = 'Import'
    end
    object Label2: TLabel
      Left = 95
      Top = 76
      Width = 38
      Height = 13
      Alignment = taRightJustify
      Caption = 'Shipped'
    end
    object lbNoShipped: TLabel
      Left = 283
      Top = 76
      Width = 102
      Height = 13
      Caption = 'No Shipped to Import'
    end
    object Label3: TLabel
      Left = 88
      Top = 49
      Width = 45
      Height = 13
      Alignment = taRightJustify
      Caption = 'Complete'
    end
    object lbNoComplete: TLabel
      Left = 283
      Top = 49
      Width = 109
      Height = 13
      Caption = 'No Complete to Import'
    end
    object Label4: TLabel
      Left = 25
      Top = 114
      Width = 32
      Height = 13
      Caption = 'Export'
    end
    object Label5: TLabel
      Left = 47
      Top = 133
      Width = 86
      Height = 13
      Alignment = taRightJustify
      Caption = 'Exported Records'
    end
    object Bevel1: TBevel
      Left = 17
      Top = 100
      Width = 392
      Height = 4
    end
    object edtShipped: TcxCurrencyEdit
      Left = 139
      Top = 73
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 121
    end
    object edtComplete: TcxCurrencyEdit
      Left = 139
      Top = 46
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 121
    end
    object edtExported: TcxCurrencyEdit
      Left = 139
      Top = 130
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 121
    end
  end
  object Panel1: TPanel [2]
    Left = 0
    Top = 175
    Width = 438
    Height = 41
    Align = alBottom
    TabOrder = 2
    ExplicitTop = 231
    object btnClose: TButton
      Left = 176
      Top = 8
      Width = 75
      Height = 25
      Caption = 'Close'
      TabOrder = 0
      OnClick = btnCloseClick
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 142
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 222
    Top = 4
  end
  inherited tmrCheckUpdate: TTimer
    Left = 78
    Top = 4
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 292
    Top = 4
  end
  object mCompletedImport: TdxMemData
    Indexes = <>
    SortOptions = []
    Left = 312
    Top = 167
    object StringField7: TStringField
      FieldName = 'Barcode'
    end
    object DateTimeField2: TDateTimeField
      FieldName = 'ScannedDateTime'
    end
    object mCompletedImportCompletedQty: TIntegerField
      FieldName = 'CompletedQty'
    end
    object StringField10: TStringField
      FieldName = 'CompletedBy'
    end
    object StringField11: TStringField
      FieldName = 'InsDel'
      Size = 1
    end
    object mCompletedImportLocationCode: TStringField
      DisplayWidth = 50
      FieldName = 'LocationCode'
      Size = 50
    end
    object mCompletedImportComments: TStringField
      FieldName = 'Comments'
      Size = 500
    end
  end
  object mShippedImport: TdxMemData
    Indexes = <>
    SortOptions = []
    Left = 368
    Top = 167
    object StringField6: TStringField
      FieldName = 'Barcode'
    end
    object DateTimeField3: TDateTimeField
      FieldName = 'ScannedDateTime'
    end
    object IntegerField2: TIntegerField
      FieldName = 'ShippedQty'
    end
    object StringField8: TStringField
      FieldName = 'ShippedBy'
    end
    object mShippedImportCompletedQty: TIntegerField
      FieldName = 'CompletedQty'
    end
    object mShippedImportCompletedBy: TStringField
      FieldName = 'CompletedBy'
    end
    object StringField9: TStringField
      FieldName = 'InsDel'
      Size = 1
    end
    object StringField12: TStringField
      DisplayWidth = 50
      FieldName = 'LocationCode'
      Size = 50
    end
    object StringField13: TStringField
      FieldName = 'Comments'
      Size = 500
    end
  end
  object qryWOComments: TADODataSet
    Connection = dmProcessWOScanned.conMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT WOID '#13#10'FROM WorkOrder_Scanned_Comment'#13#10'WHERE WOID = :WOID'
    Parameters = <
      item
        Name = 'WOID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 112
    Top = 76
  end
  object mScanCompleted: TdxMemData
    Indexes = <>
    SortOptions = []
    SortedFields = 'ScannedDateTime'
    Left = 264
    Top = 167
    object mScanCompletedBarcode: TStringField
      FieldName = 'Barcode'
    end
    object mScanCompletedScannedDateTime: TDateTimeField
      FieldName = 'ScannedDateTime'
    end
    object mScanCompletedCompletedQty: TIntegerField
      FieldName = 'CompletedQty'
    end
    object mScanCompletedCompletedBy: TStringField
      FieldName = 'CompletedBy'
    end
    object mScanCompletedInsDel: TStringField
      FieldName = 'InsDel'
      Size = 1
    end
    object mScanCompletedLocationCode: TStringField
      FieldName = 'LocationCode'
      Size = 50
    end
    object mScanCompletedComments: TStringField
      FieldName = 'Comments'
      Size = 500
    end
  end
  object mScanShipped: TdxMemData
    Indexes = <>
    SortOptions = []
    SortedFields = 'ScannedDateTime'
    Left = 208
    Top = 167
    object StringField1: TStringField
      FieldName = 'Barcode'
    end
    object DateTimeField1: TDateTimeField
      FieldName = 'ScannedDateTime'
    end
    object mScanShippedShippedQty: TIntegerField
      FieldName = 'ShippedQty'
    end
    object mScanShippedShippedBy: TStringField
      DisplayWidth = 20
      FieldName = 'ShippedBy'
    end
    object IntegerField1: TIntegerField
      FieldName = 'CompletedQty'
    end
    object StringField2: TStringField
      FieldName = 'CompletedBy'
    end
    object StringField3: TStringField
      FieldName = 'InsDel'
      Size = 1
    end
    object StringField4: TStringField
      FieldName = 'LocationCode'
      Size = 50
    end
    object StringField5: TStringField
      FieldName = 'Comments'
      Size = 500
    end
  end
  object qryWOCompleted: TADODataSet
    Connection = dmProcessWOScanned.conMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT WOID '#13#10'FROM WorkOrder_Completed '#13#10'WHERE WOID = :WOID'
    Parameters = <
      item
        Name = 'WOID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 176
    Top = 76
  end
  object cmdImport: TADOCommand
    Connection = dmProcessWOScanned.conMPCS
    Parameters = <>
    Left = 320
    Top = 108
  end
  object qryWOShipped: TADODataSet
    Connection = dmProcessWOScanned.conMPCS
    LockType = ltReadOnly
    CommandText = 'SELECT WOID '#13#10'FROM WorkOrder_Ship'#13#10'WHERE WOID = :WOID'
    Parameters = <
      item
        Name = 'WOID'
        Attributes = [paSigned]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 248
    Top = 76
  end
  object qryCompleted: TADODataSet
    Connection = dmProcessWOScanned.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT '#13#10#9' AllWO.ID'#13#10#9',AllWO.wonum'#13#10#9',JD.JobNum, JD.Part'#13#10#9',CASE' +
      ' WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10)) ELSE ' +
      'CAST(JD.JobNum AS VARCHAR(10)) + '#39'-'#39' + CAST(JD.Part AS VARCHAR(1' +
      '0)) END AS JobNumPart'#13#10#9',AllWO.Parts'#13#10#9',AllWO.Quantity'#13#10#9',WC.Com' +
      'pletedDate'#13#10#9',WC.CompletedBy'#13#10#9',WC.CompletedQty'#13#10#9',WC.LocationCo' +
      'de'#13#10#9',JD.ID AS JobID'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',SC.WOS' +
      'cannedComment'#13#10#9',WD.ShippedDate'#13#10#9',WD.ShippedBy'#13#10#9',WD.ShippedQty' +
      #13#10#9',AllWO.woclass'#13#10#9',GETDATE() AS CreatedDate'#13#10'FROM ('#13#10#9'SELECT '#13 +
      #10#9#9' WI.ID '#13#10#9#9',WO.wonum'#13#10#9#9',WO.woclass'#13#10#9#9',WO.woJobID'#13#10#9#9',WI.Par' +
      'ts'#13#10#9#9',WI.Quantity'#13#10#9#9',CASE WHEN WO.Stage IN ('#39'1 - Customer Requ' +
      'ests'#39','#39'2 - Processing'#39','#39'3 - Manufacturing'#39','#39'4 - Scheduling'#39') THE' +
      'N 1 ELSE 0 END AS OpenItem'#13#10#9'FROM dbo.workorder WO'#13#10#9#9'INNER JOIN' +
      ' workorder_instructions WI ON WO.wonum = WI.wonum AND WI.Quantit' +
      'y IS NOT NULL'#13#10#9'UNION ALL'#13#10#9'SELECT '#13#10#9#9' WI.ID'#13#10#9#9',WS.ID AS WONum' +
      #13#10#9#9',WS.Type'#13#10#9#9',WS.JobID'#13#10#9#9',WI.Parts'#13#10#9#9',WI.Quantity'#13#10#9#9',CASE ' +
      'WHEN WS.WO_Delivery_Complete IS NULL THEN 1 ELSE 0 END AS OpemIt' +
      'em'#13#10#9'FROM dbo.Workorders WS'#13#10#9#9'INNER JOIN workorder_instructions' +
      ' WI ON WS.JobID = WI.JobID AND WI.Quantity IS NOT NULL'#13#10#9') AS Al' +
      'lWO'#13#10#9'INNER JOIN dbo.PCJobData JD ON AllWO.woJobID = JD.ID'#13#10#9'LEF' +
      'T OUTER JOIN Workorder_Completed WC ON WC.WOID = AllWO.ID'#13#10#9'LEFT' +
      ' OUTER JOIN Workorder_Ship  WD ON WD.WOID = AllWO.ID'#13#10#9'LEFT OUTE' +
      'R JOIN Workorder_Scanned_Comment SC ON SC.WOID = AllWO.ID'#13#10'WHERE' +
      ' OpenItem = 1 '#13#10#9'AND ISNULL(WD.ShippedQty,0) < AllWO.Quantity'#13#10#13 +
      #10
    Parameters = <>
    Left = 24
    Top = 65
  end
  object dspCompleted: TDataSetProvider
    DataSet = qryCompleted
    Left = 24
    Top = 113
  end
  object cdsCompleted: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCompleted'
    Left = 64
    Top = 153
  end
  object dsCompleted: TDataSource
    DataSet = cdsCompleted
    Left = 112
    Top = 153
  end
end
