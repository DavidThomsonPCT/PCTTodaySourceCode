object frmMTOItemMove: TfrmMTOItemMove
  Left = 0
  Top = 0
  Caption = 'MTO Item Move'
  ClientHeight = 169
  ClientWidth = 1082
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object pnlItemMove: TJvCaptionPanel
    Left = 0
    Top = 105
    Width = 1082
    Height = 64
    Align = alClient
    Buttons = []
    Caption = 'Move Item to Location'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object Label33: TLabel
      Left = 15
      Top = 27
      Width = 77
      Height = 15
      Caption = 'From Location'
    end
    object Label34: TLabel
      Left = 393
      Top = 27
      Width = 52
      Height = 15
      Alignment = taRightJustify
      Caption = 'Move Qty'
    end
    object Label35: TLabel
      Left = 534
      Top = 27
      Width = 59
      Height = 15
      Caption = 'Comments'
    end
    object Label37: TLabel
      Left = 222
      Top = 27
      Width = 61
      Height = 15
      Alignment = taRightJustify
      Caption = 'To Location'
    end
    object edtFromLocationCode: TcxDBTextEdit
      Left = 98
      Top = 24
      DataBinding.DataField = 'LocationCode'
      DataBinding.DataSource = dsItemInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 92
    end
    object edtMoveQty: TcxCurrencyEdit
      Left = 451
      Top = 24
      Properties.Alignment.Horz = taCenter
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = ',0'
      TabOrder = 2
      OnKeyDown = edtMoveQtyKeyDown
      Width = 42
    end
    object edtLocationTo: TcxTextEdit
      Left = 289
      Top = 24
      TabOrder = 1
      OnKeyDown = edtLocationToKeyDown
      Width = 82
    end
    object edtMoveComment: TcxTextEdit
      Left = 599
      Top = 24
      TabOrder = 3
      Width = 451
    end
  end
  object pnltemInfo: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 1082
    Height = 105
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
      #9',MA.ArrivedQty AS QuantityReceived'
      
        #9',CASE WHEN ISNULL(MA.ArrivedQty,0) = 0 THEN 0 ELSE (MA.ArrivedQ' +
        'ty / MO.Qty) * 100 END AS PercComplete'
      #9',JD.Mfg_Start'
      #9',JD.Shipped'
      #9',JD.Job_Name'
      #9',JD.Committed_Delivery_Date'
      #9',L.LocationCode'
      #9',L.Qty AS LocationQty'
      'FROM dbo.MTO AS M'
      #9'INNER JOIN dbo.MTO_Orders AS MO ON MO.MTO_ID = M.ID'
      #9'INNER JOIN PCJobData JD ON JD.ID = M.JobID'
      #9'LEFT OUTER JOIN MTO_Arrived MA ON MA.MTOOrderID = MO.ID'
      
        #9'LEFT OUTER JOIN MTO_Location L ON L.ItemID = MO.ID AND ISNULL(L' +
        '.Qty,0) > 0'
      'WHERE (MO.Parts_CancelledDate IS NULL)'
      #9'AND MO.ID = :BarCode')
    Left = 688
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
    Left = 776
    Top = 76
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
    Left = 560
    Top = 72
    ParamData = <
      item
        Name = 'LOCATIONCODE'
        DataType = ftString
        ParamType = ptInput
        Value = 'D1'
      end>
  end
  object cmdMoveItem: TFDCommand
    Connection = dmMTOItemScan.conMPCS
    CommandText.Strings = (
      'DECLARE @LOCATIONFROM VARCHAR(50) = :LocationFrom'
      'DECLARE @LOCATIONTO VARCHAR(50) = :LocationTo'
      'DECLARE @ITEMID INT = :ItemID'
      'DECLARE @QTY INT = :Qty'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      'DECLARE @COMMENTS VARCHAR(50) = :Comments'
      ''
      'BEGIN TRANSACTION;'
      ''
      #9'-- Move Out'
      
        #9'INSERT INTO MTO_Location_Audit VALUES (@LOCATIONFROM, @ITEMID, ' +
        '@QTY * -1, GETDATE(), @USERID, @COMMENTS, '#39'Move Out'#39')'
      
        #9'UPDATE MTO_Location SET Qty = Qty - @QTY WHERE LocationCode = @' +
        'LOCATIONFROM AND ItemID = @ITEMID '
      #9'DECLARE @EMPTY INT '
      ''
      
        #9'SET @EMPTY = (SELECT SUM(Qty) FROM MTO_Location WHERE LocationC' +
        'ode = @LOCATIONFROM AND ItemID = @ITEMID)'
      #9'IF @EMPTY = 0'
      #9'BEGIN'
      
        #9#9'DELETE FROM MTO_Location WHERE LocationCode = @LOCATIONFROM AN' +
        'D ItemID = @ITEMID'
      #9'END'
      ''
      #9'-- Move in'
      
        #9'INSERT INTO MTO_Location_Audit VALUES (@LOCATIONTO, @ITEMID, @Q' +
        'TY, GETDATE(), @USERID, @COMMENTS, '#39'Move In'#39')'
      #9
      #9'DECLARE @FOUND INT'
      
        #9'SET @FOUND = (SELECT COUNT(*) FROM MTO_Location WHERE LocationC' +
        'ode = @LOCATIONTO AND ItemID = @ITEMID)'
      #9'IF @FOUND = 0'
      #9'BEGIN'
      
        #9#9'INSERT INTO MTO_Location VALUES (@LOCATIONTO,@ITEMID,@QTY,@COM' +
        'MENTS)'
      #9'END'
      #9'ELSE'
      #9'BEGIN'
      
        #9#9'UPDATE MTO_Location SET Qty = Qty + @QTY WHERE LocationCode = ' +
        '@LOCATIONTO AND ItemID = @ITEMID'
      #9'END'
      ''
      'IF @@ERROR <> 0'
      'BEGIN'
      '    ROLLBACK TRANSACTION;'
      'END'
      'ELSE'
      'BEGIN'
      '    COMMIT TRANSACTION;'
      'END'
      '')
    ParamData = <
      item
        Name = 'LOCATIONFROM'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'LOCATIONTO'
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
    Left = 376
    Top = 72
  end
end
