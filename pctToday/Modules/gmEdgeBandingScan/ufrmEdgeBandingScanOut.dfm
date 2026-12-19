object frmEdgeBandingScanOut: TfrmEdgeBandingScanOut
  Left = 0
  Top = 0
  Caption = 'Edge Banding Scan Out'
  ClientHeight = 252
  ClientWidth = 1076
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poMainFormCenter
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 15
  object pnlScanItem: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 1076
    Height = 65
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Scan Item'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object cxLabel1: TcxLabel
      Left = 15
      Top = 26
      Caption = 'Item Barcode'
      Properties.Alignment.Horz = taRightJustify
      TabOrder = 0
      AnchorX = 89
    end
    object edtItem: TcxCurrencyEdit
      Left = 95
      Top = 25
      Properties.DecimalPlaces = 0
      Properties.DisplayFormat = '0'
      TabOrder = 1
      TextHint = 'Scan Item Barcode'
      OnEnter = edtItemEnter
      OnKeyDown = edtItemKeyDown
      Width = 121
    end
    object lblItemFound: TcxLabel
      Left = 232
      Top = 21
      Caption = 'Found/Not Found'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clRed
      Style.Font.Height = -16
      Style.Font.Name = 'Segoe UI'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
      TabOrder = 2
    end
  end
  object pnlItemInfo: TJvCaptionPanel
    Left = 0
    Top = 65
    Width = 1076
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
    object Label10: TLabel
      Left = 360
      Top = 21
      Width = 35
      Height = 15
      Alignment = taRightJustify
      Caption = 'Manuf'
      FocusControl = edtManuf
    end
    object Label2: TLabel
      Left = 815
      Top = 71
      Width = 46
      Height = 15
      Alignment = taRightJustify
      Caption = 'Location'
    end
    object Label1: TLabel
      Left = 478
      Top = 21
      Width = 42
      Height = 15
      Alignment = taRightJustify
      Caption = 'In Stock'
      FocusControl = edtInStockQty
    end
    object Label4: TLabel
      Left = 833
      Top = 42
      Width = 28
      Height = 15
      Alignment = taRightJustify
      Caption = 'Job #'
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
    object edtManuf: TcxDBTextEdit
      Left = 304
      Top = 39
      DataBinding.DataField = 'Manuf'
      DataBinding.DataSource = dsItemInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 145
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
      TabOrder = 2
      Width = 755
    end
    object edtInStockQty: TcxDBCurrencyEdit
      Left = 472
      Top = 39
      DataBinding.DataField = 'InStockQty'
      DataBinding.DataSource = dsItemInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = ',0.00;-,0.00'
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 57
    end
    object cbLocations: TcxLookupComboBox
      Left = 867
      Top = 68
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'ItemID'
      Properties.ListColumns = <
        item
          FieldName = 'Qty'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsLocations
      Properties.ReadOnly = True
      TabOrder = 4
      Width = 145
    end
    object cbJobs: TcxLookupComboBox
      Left = 867
      Top = 39
      Properties.Alignment.Horz = taCenter
      Properties.DropDownListStyle = lsFixedList
      Properties.KeyFieldNames = 'SKU'
      Properties.ListColumns = <
        item
          FieldName = 'JobNumPart'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsJobs
      Properties.ReadOnly = True
      TabOrder = 5
      Width = 145
    end
  end
  object pnlLocationScan: TJvCaptionPanel
    Left = 0
    Top = 170
    Width = 1076
    Height = 63
    Align = alTop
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
    TabOrder = 2
    Visible = False
    object Label20: TLabel
      Left = 293
      Top = 29
      Width = 46
      Height = 15
      Caption = 'Location'
    end
    object Label21: TLabel
      Left = 6
      Top = 29
      Width = 19
      Height = 15
      Alignment = taRightJustify
      Caption = 'Qty'
    end
    object Label11: TLabel
      Left = 121
      Top = 29
      Width = 28
      Height = 15
      Caption = 'Job #'
      Visible = False
    end
    object edtGetQty: TcxCurrencyEdit
      Left = 31
      Top = 26
      Properties.Alignment.Horz = taCenter
      Properties.DisplayFormat = ',0.00;-,0.00'
      TabOrder = 1
      OnEnter = edtGetQtyEnter
      OnKeyDown = edtGetQtyKeyDown
      Width = 42
    end
    object cbJobNumPart: TcxLookupComboBox
      Left = 155
      Top = 26
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'JobNumPart'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsSelectJobs
      Properties.OnCloseUp = cbJobNumPartPropertiesCloseUp
      TabOrder = 0
      Visible = False
      OnKeyDown = cbJobNumPartKeyDown
      Width = 126
    end
    object edtLocationCode: TcxTextEdit
      Left = 345
      Top = 26
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      OnKeyDown = edtLocationCodeKeyDown
      Width = 92
    end
  end
  object qryItemFound: TFDQuery
    Connection = dmEdgeBandingScan.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @BARCODE INT = :BarCode'
      'DECLARE @ITEMFOUND INT'
      ''
      
        'SET @ITEMFOUND =  (SELECT COUNT(*) FROM MTO_Orders WHERE ID = @B' +
        'ARCODE)'
      ''
      'SELECT @ITEMFOUND AS ItemFound')
    Left = 424
    Top = 24
    ParamData = <
      item
        Name = 'BARCODE'
        DataType = ftInteger
        ParamType = ptInput
        Value = 68711
      end>
  end
  object qryItemInfo: TFDQuery
    Connection = dmEdgeBandingScan.conMPCS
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
      #9',JD.Mfg_Start'
      #9',JD.Job_Name'
      #9',EL.InStockQty'
      #9',EA.AllocatedQty'
      #9',MO.MaterialID'
      #9',EL.LocationCode'
      
        ' '#9',CASE WHEN JD.Shipped IS NOT NULL THEN '#39'No'#39' ELSE '#39'Yes'#39' END AS ' +
        'Allocated'
      'FROM dbo.MTO AS M'
      #9'INNER JOIN dbo.MTO_Orders AS MO ON MO.MTO_ID = M.ID'
      #9'INNER JOIN PCJobData JD ON JD.ID = M.JobID'
      
        #9'LEFT OUTER JOIN (SELECT ItemID, SKU, LocationCode, SUM(Qty) AS ' +
        'InStockQty FROM EdgeBandingLocation GROUP BY ItemID, SKU, Locati' +
        'onCode) EL ON EL.ItemID = MO.ID'
      
        #9'LEFT OUTER JOIN (SELECT SKU, SUM(Qty) AS AllocatedQty FROM Edge' +
        'BandingAllocation GROUP BY SKU) EA ON EA.SKU = EL.SKU'
      'WHERE (MO.Parts_CancelledDate IS NULL)'
      #9'AND MO.ID = :BarCode')
    Left = 672
    Top = 88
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
    Left = 704
    Top = 88
  end
  object qryLocations: TFDQuery
    Connection = dmEdgeBandingScan.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'ItemID'
      #9',ISNULL(LocationCode,'#39#39') +'#39': '#39'+ FORMAT(Qty, '#39'#0.0#'#39') AS Qty'
      ' '#9',Qty AS iQty'
      'FROM EdgeBandingLocation'
      'WHERE ItemID = :ItemID')
    Left = 768
    Top = 112
    ParamData = <
      item
        Name = 'ITEMID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsLocations: TDataSource
    DataSet = qryLocations
    Left = 792
    Top = 112
  end
  object qryJobs: TFDQuery
    Connection = dmEdgeBandingScan.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT EA.*'
      #9',JD.JobNumPart '
      'FROM EdgeBandingAllocation EA'
      
        #9'INNER JOIN (SELECT ID, CASE WHEN LEN(Part) = 0 THEN CAST(JobNum' +
        ' AS VARCHAR(10)) ELSE CAST(JobNum AS VARCHAR(10))+'#39'-'#39'+Part END A' +
        'S JobNumPart FROM PCJobData) JD ON JD.ID = EA.JobID'
      'WHERE EA.SKU = :SKU')
    Left = 768
    Top = 80
    ParamData = <
      item
        Name = 'SKU'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsJobs: TDataSource
    DataSet = qryJobs
    Left = 792
    Top = 80
  end
  object qryLocation: TFDQuery
    OnNewRecord = qryLocationNewRecord
    Connection = dmEdgeBandingScan.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM EdgeBandingLocation'
      'WHERE ItemID = :Barcode AND LocationCode = :LocationCode')
    Left = 584
    Top = 26
    ParamData = <
      item
        Name = 'BARCODE'
        DataType = ftInteger
        ParamType = ptInput
        Value = 58099
      end
      item
        Name = 'LOCATIONCODE'
        DataType = ftString
        ParamType = ptInput
        Value = 'A1'
      end>
  end
  object dsLocation: TDataSource
    DataSet = qryLocation
    Left = 616
    Top = 26
  end
  object qryLocationExists: TFDQuery
    Connection = dmEdgeBandingScan.conMPCS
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
      'FROM EdgeBandingLocation '
      'WHERE LocationCode = @LOCATIONCODE'
      '')
    Left = 240
    Top = 96
    ParamData = <
      item
        Name = 'LOCATIONCODE'
        DataType = ftString
        ParamType = ptInput
        Value = 'D1'
      end>
  end
  object qrySelectJobs: TFDQuery
    AfterOpen = qrySelectJobsAfterOpen
    Connection = dmEdgeBandingScan.conMPCS
    SQL.Strings = (
      
        'SELECT JD.ID, CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS ' +
        'VARCHAR(10)) ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END' +
        ' AS JobNumPart'
      'FROM PCJobData JD'
      
        '--WHERE JD.mfg_start >= (DATEADD(dd, -30, GETDATE())) AND JD.Par' +
        't NOT LIKE '#39'%CC%'#39
      'UNION ALL'
      'SELECT NULL, NULL'
      'ORDER BY ID '
      ' ')
    Left = 672
    Top = 142
  end
  object dsSelectJobs: TDataSource
    DataSet = qrySelectJobs
    Left = 704
    Top = 142
  end
  object cmdStockandAllocation: TFDCommand
    Connection = dmEdgeBandingScan.conMPCS
    CommandText.Strings = (
      'DECLARE @JOBNUMPART VARCHAR(20) = :JobNumPart'
      'DECLARE @SKU VARCHAR(50) = :SKU'
      'DECLARE @QTY DECIMAL(7,2) = :Qty'
      'DECLARE @LOCATIONCODE VARCHAR(50) = :LocationCode '
      'DECLARE @ITEMID INT = :ItemID'
      'DECLARE @MATERIALID INT = :MaterialID'
      ''
      'DECLARE @JOBID INT '
      
        'SET @JOBID = (SELECT TOP 1 JD.ID FROM PCJobData JD WHERE CASE WH' +
        'EN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10)) ELSE CAS' +
        'T(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END = @JOBNUMPART)'
      ''
      
        'UPDATE EdgeBandingAllocation SET Qty = Qty - @QTY WHERE JobID = ' +
        '@JOBID AND ItemID = @ITEMID'
      
        'UPDATE EdgeBandingLocation SET Qty = Qty - @QTY WHERE LocationCo' +
        'de = @LOCATIONCODE AND ItemID = @ITEMID'
      ''
      'DECLARE @ALLOCATEDQTY DECIMAL(7,2)'
      
        'SET @ALLOCATEDQTY = (SELECT Qty FROM EdgeBandingAllocation WHERE' +
        ' JobID = @JOBID AND ItemID = @ITEMID)'
      'IF ISNULL(@ALLOCATEDQTY,-1) = 0'
      'BEGIN'
      
        #9'DELETE FROM EdgeBandingAllocation WHERE JobID = @JOBID AND Item' +
        'ID = @ITEMID'
      'END'
      ''
      'DECLARE @LOCATIONQTY DECIMAL(7,2)'
      
        'SET @LOCATIONQTY = (SELECT Qty FROM EdgeBandingLocation WHERE Lo' +
        'cationCode = @LOCATIONCODE AND ItemID = @ITEMID)'
      'IF ISNULL(@LOCATIONQTY,-1) = 0'
      'BEGIN'
      
        '--'#9'UPDATE EdgeBandingLocation SET SKU = NULL WHERE LocationCode ' +
        '= @LOCATIONCODE AND ItemID = @ITEMID'
      
        #9'DELETE FROM EdgeBandingLocation WHERE LocationCode = @LOCATIONC' +
        'ODE AND ItemID = @ITEMID'
      'END')
    ParamData = <
      item
        Name = 'JOBNUMPART'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SKU'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'QTY'
        DataType = ftFloat
        ParamType = ptInput
        Value = Null
      end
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
        Name = 'MATERIALID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 496
    Top = 162
  end
  object cmdUpdateLocations: TFDCommand
    Connection = dmEdgeBandingScan.conMPCS
    CommandText.Strings = (
      'DECLARE @LOCATIONCODE VARCHAR(50) = :LocationCode'
      'DECLARE @ITEMID INT = :ItemID'
      'DECLARE @QTY DECIMAL(7,2) = :Qty'
      'DECLARE @USERID VARCHAR(50) = :UserID'
      'DECLARE @COMMENTS VARCHAR(50) = :Comments'
      'DECLARE @MATERIALID INT = :MaterialID'
      ''
      'BEGIN TRANSACTION;'
      
        #9'INSERT INTO EdgeBandingLocationAudit VALUES (@LOCATIONCODE, @IT' +
        'EMID, @QTY, GETDATE(), @USERID, @COMMENTS, '#39'Get'#39', @MATERIALID)'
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
      end
      item
        Name = 'MATERIALID'
        ParamType = ptInput
      end>
    Left = 560
    Top = 136
  end
end
