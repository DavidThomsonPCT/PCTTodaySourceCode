object Form1: TForm1
  Left = 490
  Top = 312
  Caption = 'Location Move / Empty'
  ClientHeight = 530
  ClientWidth = 1049
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poMainFormCenter
  TextHeight = 15
  object pnlLocationScan: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 1049
    Height = 60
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
    TabOrder = 0
    ExplicitLeft = -488
    ExplicitTop = 138
    ExplicitWidth = 1116
    object Label20: TLabel
      Left = 15
      Top = 27
      Width = 46
      Height = 15
      Caption = 'Location'
    end
    object edtLocationCode: TcxTextEdit
      Left = 67
      Top = 24
      TabOrder = 0
      Width = 92
    end
    object lblItemFound: TcxLabel
      Left = 166
      Top = 20
      Caption = 'Location Found/Not Found'
      ParentFont = False
      Style.Font.Charset = DEFAULT_CHARSET
      Style.Font.Color = clRed
      Style.Font.Height = -16
      Style.Font.Name = 'Segoe UI'
      Style.Font.Style = [fsBold]
      Style.IsFontAssigned = True
    end
    object cbHistory: TcxCheckBox
      Left = 730
      Top = 23
      Caption = 'View Scan History'
      Properties.NullStyle = nssUnchecked
      Style.TransparentBorder = False
      TabOrder = 2
    end
  end
  object pnlHistory: TJvCaptionPanel
    Left = 0
    Top = 368
    Width = 1049
    Height = 162
    Align = alBottom
    Buttons = []
    Caption = 'Put / Get History'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    ExplicitLeft = -67
    ExplicitTop = 280
    ExplicitWidth = 1116
    object grdHistory: TcxGrid
      Left = 1
      Top = 24
      Width = 1041
      Height = 131
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 1108
      object tvHistory: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsScanHistory
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvHistoryLocationCode
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvHistoryPutScanQty
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvHistoryGetScanQty
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmMTOItemScan.styOdd
        object tvHistoryID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvHistoryMTOOrderID: TcxGridDBColumn
          Caption = 'Barcode'
          DataBinding.FieldName = 'MTOOrderID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvHistoryLocationCode: TcxGridDBColumn
          Caption = 'Location'
          DataBinding.FieldName = 'LocationCode'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 79
        end
        object tvHistoryPutScanDate: TcxGridDBColumn
          Caption = 'Put Scan Date'
          DataBinding.FieldName = 'PutScanDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 140
        end
        object tvHistoryPutScanBy: TcxGridDBColumn
          Caption = 'Put Scan By'
          DataBinding.FieldName = 'PutScanBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvHistoryPutScanQty: TcxGridDBColumn
          Caption = 'Put Scan Qty'
          DataBinding.FieldName = 'PutScanQty'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvHistoryGetScanDate: TcxGridDBColumn
          Caption = 'Get Scan Date'
          DataBinding.FieldName = 'GetScanDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 140
        end
        object tvHistoryGetScanBy: TcxGridDBColumn
          Caption = 'Get Scan By'
          DataBinding.FieldName = 'GetScanBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvHistoryGetScanQty: TcxGridDBColumn
          Caption = 'Get Scan Qty'
          DataBinding.FieldName = 'GetScanQty'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvHistoryComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 235
        end
      end
      object lvHistory: TcxGridLevel
        Caption = 'Putaway'
        GridView = tvHistory
      end
    end
  end
  object pnltemInfo: TJvCaptionPanel
    Left = 0
    Top = 290
    Width = 1049
    Height = 78
    Align = alBottom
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
    TabOrder = 2
    ExplicitLeft = -67
    ExplicitTop = 60
    ExplicitWidth = 1116
    object Label6: TLabel
      Left = 37
      Top = 21
      Width = 86
      Height = 15
      Alignment = taRightJustify
      Caption = 'Part/SKU/Model'
      FocusControl = edtPartNum
    end
    object Label7: TLabel
      Left = 251
      Top = 21
      Width = 84
      Height = 15
      Alignment = taRightJustify
      Caption = 'Part Description'
      FocusControl = edtPartDescription
    end
    object Label8: TLabel
      Left = 446
      Top = 21
      Width = 52
      Height = 15
      Alignment = taRightJustify
      Caption = 'Order Qty'
    end
    object Label9: TLabel
      Left = 529
      Top = 21
      Width = 28
      Height = 15
      Alignment = taRightJustify
      Caption = 'UOM'
      FocusControl = edtUOM
    end
    object Label10: TLabel
      Left = 630
      Top = 21
      Width = 35
      Height = 15
      Alignment = taRightJustify
      Caption = 'Manuf'
      FocusControl = edtManuf
    end
    object Label11: TLabel
      Left = 737
      Top = 21
      Width = 27
      Height = 15
      Alignment = taRightJustify
      Caption = 'WO#'
      FocusControl = edtWONum
    end
    object Label12: TLabel
      Left = 819
      Top = 21
      Width = 65
      Height = 15
      Alignment = taRightJustify
      Caption = 'Room/Cab#'
      FocusControl = edtRoomCabNo
    end
    object Label13: TLabel
      Left = 916
      Top = 21
      Width = 44
      Height = 15
      Alignment = taRightJustify
      Caption = 'Qty Rec.'
    end
    object edtPartNum: TcxDBTextEdit
      Left = 6
      Top = 39
      DataBinding.DataField = 'PartNum'
      DataBinding.DataSource = dsItemInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 146
    end
    object edtPartDescription: TcxDBTextEdit
      Left = 158
      Top = 39
      DataBinding.DataField = 'PartDescription'
      DataBinding.DataSource = dsItemInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 279
    end
    object edtQty: TcxDBTextEdit
      Left = 443
      Top = 39
      DataBinding.DataField = 'Qty'
      DataBinding.DataSource = dsItemInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 57
    end
    object edtUOM: TcxDBTextEdit
      Left = 506
      Top = 39
      DataBinding.DataField = 'UOM'
      DataBinding.DataSource = dsItemInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 75
    end
    object edtManuf: TcxDBTextEdit
      Left = 587
      Top = 39
      DataBinding.DataField = 'Manuf'
      DataBinding.DataSource = dsItemInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 121
    end
    object edtWONum: TcxDBTextEdit
      Left = 714
      Top = 39
      DataBinding.DataField = 'WONum'
      DataBinding.DataSource = dsItemInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 70
    end
    object edtRoomCabNo: TcxDBTextEdit
      Left = 790
      Top = 39
      DataBinding.DataField = 'RoomCabNo'
      DataBinding.DataSource = dsItemInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 121
    end
    object edtQuantityReceiced: TcxDBTextEdit
      Left = 917
      Top = 39
      DataBinding.DataField = 'QuantityReceived'
      DataBinding.DataSource = dsItemInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.Color = clBtnFace
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 41
    end
  end
  object pnlMultiLocation: TJvCaptionPanel
    Left = 0
    Top = 60
    Width = 1049
    Height = 164
    Align = alTop
    Buttons = []
    Caption = 'Location Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    ExplicitLeft = -67
    ExplicitTop = 260
    ExplicitWidth = 1116
    object grdLocation: TcxGrid
      Left = 1
      Top = 24
      Width = 1041
      Height = 133
      Align = alClient
      TabOrder = 0
      ExplicitWidth = 1108
      object tvLocation: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = dsItemLocationInfo
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvLocationLocationCode
          end
          item
            Format = ',0'
            Kind = skSum
            Column = tvLocationLocationQty
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmMTOItemScan.styOdd
        object tvLocationID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvLocationOrderID: TcxGridDBColumn
          Caption = 'Barcode'
          DataBinding.FieldName = 'OrderID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvLocationLocationCode: TcxGridDBColumn
          Caption = 'Location'
          DataBinding.FieldName = 'LocationCode'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 81
        end
        object tvLocationPutScanDate: TcxGridDBColumn
          Caption = 'Put Scan Date'
          DataBinding.FieldName = 'PutScanDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.AssignedValues.DisplayFormat = True
          HeaderAlignmentHorz = taCenter
          Width = 139
        end
        object tvLocationPutScanBy: TcxGridDBColumn
          Caption = 'Put Scan By'
          DataBinding.FieldName = 'PutScanBy'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvLocationPutScanQty: TcxGridDBColumn
          Caption = 'Put Scan Qty'
          DataBinding.FieldName = 'PutScanQty'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 79
        end
        object tvLocationLocationQty: TcxGridDBColumn
          Caption = 'Location Qty'
          DataBinding.FieldName = 'LocationQty'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvLocationComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          PropertiesClassName = 'TcxTextEditProperties'
          HeaderAlignmentHorz = taCenter
          Width = 523
        end
      end
      object lvLocation: TcxGridLevel
        GridView = tvLocation
      end
    end
  end
  object qryScanHistory: TFDQuery
    Connection = dmMTOItemScan.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM MTO_Location '
      'WHERE LocationCode = :Locationcode')
    Left = 536
    Top = 440
    ParamData = <
      item
        Name = 'LOCATIONCODE'
        DataType = ftString
        ParamType = ptInput
        Value = 'A123'
      end>
  end
  object dsScanHistory: TDataSource
    DataSet = qryScanHistory
    Left = 568
    Top = 440
  end
  object qryItemInfo: TFDQuery
    Active = True
    MasterSource = dsItemLocationInfo
    MasterFields = 'OrderID'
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
      'FROM dbo.MTO AS M'
      #9'INNER JOIN dbo.MTO_Orders AS MO ON MO.MTO_ID = M.ID'
      #9'LEFT OUTER JOIN PCJobData JD ON JD.ID = M.JobID'
      #9'LEFT OUTER JOIN MTO_Arrived MA ON MA.MTOOrderID = MO.ID'
      'WHERE (MO.Parts_CancelledDate IS NULL)'
      #9'AND MO.ID = :BarCode')
    Left = 472
    Top = 248
    ParamData = <
      item
        Name = 'BARCODE'
        DataType = ftInteger
        ParamType = ptInput
        Value = 67903
      end>
  end
  object dsItemInfo: TDataSource
    DataSet = qryItemInfo
    Left = 472
    Top = 310
  end
  object qryItemLocationInfo: TFDQuery
    Connection = dmMTOItemScan.conMPCS
    SQL.Strings = (
      'DECLARE @BARCODE INT = :Barcode'
      ''
      'SELECT '
      #9'L.ID'
      #9',L.MTOOrderID AS OrderID'
      #9',L.LocationCode'
      #9',L.PutScanDate'
      #9',L.PutScanBy'
      #9',L.PutScanQty'
      #9',L.GetScanDate'
      #9',L.GetScanBy'
      #9',L.GetScanQty'
      
        #9',(ISNULL(L.PutScanQty,0) - ISNULL(L.GetScanQty,0)) AS LocationQ' +
        'ty'
      #9',L.Comments'
      'FROM dbo.MTO_Location L'
      #9'INNER JOIN dbo.MTO_Orders AS MO ON MO.ID = L.MTOOrderID'
      'WHERE (MO.Parts_CancelledDate IS NULL)'
      #9'AND L.MTOOrderID = @BARCODE'
      #9'AND (ISNULL(L.PutScanQty,0) - ISNULL(L.GetScanQty,0)) <> 0'
      'ORDER BY L.ID'
      '')
    Left = 648
    Top = 264
    ParamData = <
      item
        Name = 'BARCODE'
        DataType = ftInteger
        ParamType = ptInput
        Value = 68711
      end>
  end
  object dsItemLocationInfo: TDataSource
    DataSet = qryItemLocationInfo
    Left = 650
    Top = 312
  end
end
