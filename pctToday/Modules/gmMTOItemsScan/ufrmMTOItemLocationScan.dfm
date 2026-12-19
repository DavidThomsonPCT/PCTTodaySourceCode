object frmMTOItemLocationScan: TfrmMTOItemLocationScan
  Left = 0
  Top = 0
  Caption = 'Location Scan'
  ClientHeight = 169
  ClientWidth = 1073
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlLocationScan: TJvCaptionPanel
    Left = 0
    Top = 106
    Width = 1073
    Height = 63
    Align = alClient
    Buttons = []
    Caption = 'Location Scan'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object Label20: TLabel
      Left = 15
      Top = 29
      Width = 46
      Height = 15
      Caption = 'Location'
    end
    object Label21: TLabel
      Left = 182
      Top = 29
      Width = 19
      Height = 15
      Alignment = taRightJustify
      Caption = 'Qty'
    end
    object Label28: TLabel
      Left = 268
      Top = 29
      Width = 59
      Height = 15
      Caption = 'Comments'
    end
    object edtLocationCode: TcxTextEdit
      Left = 67
      Top = 26
      Properties.Alignment.Horz = taCenter
      TabOrder = 0
      OnKeyDown = edtLocationCodeKeyDown
      Width = 92
    end
    object edtPutQty: TcxDBCurrencyEdit
      Left = 207
      Top = 26
      DataBinding.DataField = 'Qty'
      DataBinding.DataSource = dsLocation
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      TabOrder = 1
      OnKeyDown = edtPutQtyKeyDown
      Width = 42
    end
    object edtPutComments: TcxDBTextEdit
      Left = 333
      Top = 26
      DataBinding.DataField = 'Comments'
      DataBinding.DataSource = dsLocation
      TabOrder = 2
      OnKeyDown = edtPutCommentsKeyDown
      Width = 717
    end
  end
  object pnltemInfo: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 1073
    Height = 106
    Align = alTop
    Buttons = []
    Caption = 'Item Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object Label6: TLabel
      Left = 95
      Top = 21
      Width = 86
      Height = 15
      Alignment = taRightJustify
      Caption = 'Part/SKU/Model'
      FocusControl = edtPartNum
    end
    object Label8: TLabel
      Left = 300
      Top = 21
      Width = 52
      Height = 15
      Alignment = taRightJustify
      Caption = 'Order Qty'
    end
    object Label9: TLabel
      Left = 395
      Top = 21
      Width = 28
      Height = 15
      Alignment = taRightJustify
      Caption = 'UOM'
      FocusControl = edtUOM
    end
    object Label10: TLabel
      Left = 507
      Top = 21
      Width = 35
      Height = 15
      Alignment = taRightJustify
      Caption = 'Manuf'
      FocusControl = edtManuf
    end
    object Label11: TLabel
      Left = 707
      Top = 21
      Width = 27
      Height = 15
      Alignment = taRightJustify
      Caption = 'WO#'
      FocusControl = edtWONum
    end
    object Label12: TLabel
      Left = 800
      Top = 21
      Width = 65
      Height = 15
      Alignment = taRightJustify
      Caption = 'Room/Cab#'
      FocusControl = edtRoomCabNo
    end
    object Label13: TLabel
      Left = 914
      Top = 21
      Width = 44
      Height = 15
      Alignment = taRightJustify
      Caption = 'Qty Rec.'
    end
    object Label1: TLabel
      Left = 970
      Top = 21
      Width = 89
      Height = 15
      Alignment = taRightJustify
      Caption = 'Comt. Delv. Date'
    end
    object Label3: TLabel
      Left = 618
      Top = 21
      Width = 32
      Height = 15
      Alignment = taRightJustify
      Caption = 'MTO#'
      FocusControl = edtMTOID
    end
    object Label2: TLabel
      Left = 885
      Top = 71
      Width = 46
      Height = 15
      Alignment = taRightJustify
      Caption = 'Location'
    end
    object edtPartNum: TcxDBTextEdit
      Left = 6
      Top = 39
      AutoSize = False
      DataBinding.DataField = 'PartNum'
      DataBinding.DataSource = dsItemInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Height = 23
      Width = 275
    end
    object edtQty: TcxDBTextEdit
      Left = 297
      Top = 39
      DataBinding.DataField = 'Qty'
      DataBinding.DataSource = dsItemInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 57
    end
    object edtUOM: TcxDBTextEdit
      Left = 371
      Top = 39
      DataBinding.DataField = 'UOM'
      DataBinding.DataSource = dsItemInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 75
    end
    object edtManuf: TcxDBTextEdit
      Left = 464
      Top = 39
      DataBinding.DataField = 'Manuf'
      DataBinding.DataSource = dsItemInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 121
    end
    object edtWONum: TcxDBTextEdit
      Left = 683
      Top = 39
      DataBinding.DataField = 'WONum'
      DataBinding.DataSource = dsItemInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 70
    end
    object edtRoomCabNo: TcxDBTextEdit
      Left = 772
      Top = 39
      DataBinding.DataField = 'RoomCabNo'
      DataBinding.DataSource = dsItemInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 121
    end
    object edtQuantityReceiced: TcxDBTextEdit
      Left = 916
      Top = 39
      DataBinding.DataField = 'QuantityReceived'
      DataBinding.DataSource = dsItemInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 41
    end
    object edtCommittedDeliveryDate: TcxDBDateEdit
      Left = 980
      Top = 39
      DataBinding.DataField = 'Committed_Delivery_Date'
      DataBinding.DataSource = dsItemInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = 'mm/dd/yy'
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 75
    end
    object edtPartDescription: TcxDBTextEdit
      Left = 6
      Top = 68
      DataBinding.DataField = 'PartDescription'
      DataBinding.DataSource = dsItemInfo
      Enabled = False
      Properties.Alignment.Horz = taLeftJustify
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 8
      Width = 864
    end
    object edtMTOID: TcxDBTextEdit
      Left = 599
      Top = 39
      DataBinding.DataField = 'MTOID'
      DataBinding.DataSource = dsItemInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 70
    end
    object edtItemLocationCode: TcxDBTextEdit
      Left = 937
      Top = 68
      DataBinding.DataField = 'LocationCode'
      DataBinding.DataSource = dsItemInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 55
    end
    object edtLocationQty: TcxDBTextEdit
      Left = 998
      Top = 68
      DataBinding.DataField = 'LocationQty'
      DataBinding.DataSource = dsItemInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 57
    end
  end
  object qryItemInfo: TFDQuery
    Connection = dmMTOItemScan.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'M.ID AS MTOID'
      #9',MO.ID AS BarCode'
      
        #9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10))' +
        ' ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumPa' +
        'rt'
      #9',MO.PartNum'
      #9',MO.PartDescription'
      #9',MO.Qty'
      #9',MO.UOM'
      #9',MO.Manuf'
      #9',M.WONum'
      #9',MO.Room_Cabinets AS RoomCabNo'
      
        #9',CASE WHEN ISNULL((SELECT SUM(Qty) FROM MTO_Location WHERE Item' +
        'ID = MO.ID),0) = 0 THEN 0 ELSE ((SELECT SUM(Qty) FROM MTO_Locati' +
        'on WHERE ItemID = MO.ID) / MO.Qty) * 100 END AS PercComplete'
      #9',JD.Mfg_Start'
      #9',JD.Shipped'
      #9',JD.Job_Name'
      #9',JD.Committed_Delivery_Date'
      #9',L.LocationCode'
      ' '#9',L.Qty AS LocationQty'
      
        #9',(SELECT SUM(Qty) FROM MTO_Location WHERE ItemID = MO.ID) AS To' +
        'talReceivedQty'
      'FROM dbo.MTO AS M'
      #9'INNER JOIN dbo.MTO_Orders AS MO ON MO.MTO_ID = M.ID'
      #9'INNER JOIN PCJobData JD ON JD.ID = M.JobID'
      
        #9'LEFT OUTER JOIN MTO_Location L ON L.ItemID = MO.ID AND ISNULL(L' +
        '.Qty,0) > 0'
      'WHERE (MO.Parts_CancelledDate IS NULL)'
      #9'AND MO.ID = :BarCode')
    Left = 736
    Top = 72
    ParamData = <
      item
        Name = 'BARCODE'
        DataType = ftInteger
        ParamType = ptInput
        Value = 82185
      end>
  end
  object dsItemInfo: TDataSource
    DataSet = qryItemInfo
    Left = 760
    Top = 68
  end
  object datLocation: TFDQuery
    AfterPost = datLocationAfterPost
    OnNewRecord = datLocationNewRecord
    CachedUpdates = True
    Connection = dmMTOItemScan.conMPCS
    SQL.Strings = (
      'SELECT * '
      'FROM MTO_Location'
      'WHERE ItemID = :Barcode AND LocationCode = :LocationCode')
    Left = 384
    Top = 82
    ParamData = <
      item
        Name = 'BARCODE'
        DataType = ftInteger
        ParamType = ptInput
        Value = 67768
      end
      item
        Name = 'LOCATIONCODE'
        DataType = ftString
        ParamType = ptInput
        Value = 'A100'
      end>
  end
  object dsLocation: TDataSource
    DataSet = datLocation
    Left = 424
    Top = 82
  end
  object qryLocationExists: TFDQuery
    Connection = dmMTOItemScan.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @LOCATIONCODE VARCHAR(50) = :Locationcode'
      ''
      'DECLARE @EMPTY INT'
      'DECLARE @LOCATIONCOUNT INT'
      ''
      
        'SELECT CASE WHEN COUNT(*) = 0 THEN 0 ELSE 1 END AS LocationExist' +
        's'
      'FROM MTO_Location '
      'WHERE LocationCode = @LOCATIONCODE'
      '')
    Left = 480
    Top = 80
    ParamData = <
      item
        Name = 'LOCATIONCODE'
        DataType = ftString
        ParamType = ptInput
        Value = 'D1'
      end>
  end
  object qryItemInLocation: TFDQuery
    Connection = dmMTOItemScan.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @BARCODE INT = :Barcode'
      'DECLARE @LOCATIONCODE VARCHAR(50) = :Locationcode'
      ''
      'SELECT COUNT(*) AS ItemInLocation'
      'FROM MTO_Location '
      'WHERE ItemID = @BARCODE'
      #9'AND LocationCode = @LOCATIONCODE'
      ' '#9'AND ISNULL(Qty,0) > 0')
    Left = 512
    Top = 80
    ParamData = <
      item
        Name = 'BARCODE'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'LOCATIONCODE'
        DataType = ftString
        ParamType = ptInput
        Value = 'A125'
      end>
  end
  object cmdUpdateLocations: TFDCommand
    Connection = dmMTOItemScan.conMPCS
    CommandText.Strings = (
      'DECLARE @LOCATIONCODE VARCHAR(50) = :LocationCode'
      'DECLARE @ITEMID INT = :ItemID'
      'DECLARE @QTY INT = :Qty'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      'DECLARE @COMMENTS VARCHAR(50) = :Comments'
      ''
      'BEGIN TRANSACTION;'
      #9';WITH ScannedInfo AS '
      
        #9#9'(SELECT @LOCATIONCODE AS LocationCode, @ITEMID AS ItemID, @QTY' +
        ' AS Qty, @USERID AS UserID, @COMMENTS AS Comments)'
      ''
      #9#9'MERGE MTO_Location Loc'
      
        #9#9'USING ScannedInfo sa ON Loc.LocationCode = sa.LocationCode AND' +
        ' Loc.ItemID = sa.ItemID'
      ''
      #9#9'WHEN MATCHED  THEN'
      
        #9#9#9'UPDATE SET Loc.Qty = Loc.Qty + sa.Qty ,Loc.Comments   = sa.Co' +
        'mments'
      ''
      #9#9'WHEN NOT MATCHED BY TARGET THEN'
      
        #9#9#9'INSERT (LocationCode, ItemID, Qty, Comments) VALUES (sa.Locat' +
        'ionCode, sa.ItemID, sa.Qty, sa.Comments)'
      #9';'
      ''
      
        #9'INSERT INTO MTO_Location_Audit VALUES (@LOCATIONCODE, @ITEMID, ' +
        '@QTY, GETDATE(), @USERID, @COMMENTS, '#39'Put'#39')'
      ''
      'IF @@ERROR <> 0'
      'BEGIN'
      '    ROLLBACK TRANSACTION;'
      'END'
      'ELSE'
      'BEGIN'
      '    COMMIT TRANSACTION;'
      'END')
    ParamData = <
      item
        Name = 'LOCATIONCODE'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ITEMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'QTY'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'COMMENTS'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 608
    Top = 80
  end
end
