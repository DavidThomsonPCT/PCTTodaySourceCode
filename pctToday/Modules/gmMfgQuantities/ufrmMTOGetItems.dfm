object frmMTOGetItems: TfrmMTOGetItems
  Left = 0
  Top = 0
  Caption = 'MTO'
  ClientHeight = 745
  ClientWidth = 1450
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 13
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1450
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 136
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmManufQuantities.imgList
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object btnPrint: TToolButton
        Left = 8
        Top = 0
        Hint = 'Print Get MTO Items'
        Caption = 'Print'
        ImageIndex = 3
        OnClick = btnPrintClick
      end
      object ToolButton2: TToolButton
        Left = 47
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 4
        Style = tbsSeparator
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 55
        Top = 0
        Hint = 'Print Preview'
        Caption = 'PCTPrintPreview1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
    end
  end
  object pnlPrintThis: TPanel
    Left = 0
    Top = 41
    Width = 1450
    Height = 704
    Align = alClient
    TabOrder = 1
    ExplicitHeight = 624
    object pnlHeader: TPanel
      Left = 1
      Top = 1
      Width = 1448
      Height = 32
      Align = alTop
      TabOrder = 0
      object Label1: TLabel
        Left = 107
        Top = 4
        Width = 46
        Height = 23
        Caption = '-MTO'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -19
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label2: TLabel
        Left = 333
        Top = 4
        Width = 31
        Height = 23
        Caption = 'CD:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -19
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label3: TLabel
        Left = 917
        Top = 6
        Width = 344
        Height = 19
        Caption = 'Send Remaining Items to Supervisor [Y/N] ---->'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object cxDBLabel1: TcxDBLabel
        Left = 16
        Top = 2
        DataBinding.DataField = 'JobNumPart'
        DataBinding.DataSource = dsMTOReport
        ParentFont = False
        Properties.Alignment.Horz = taRightJustify
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -19
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 0
        Height = 27
        Width = 89
        AnchorX = 105
      end
      object cxDBLabel2: TcxDBLabel
        Left = 372
        Top = 2
        AutoSize = True
        DataBinding.DataField = 'Committed_Delivery_Date'
        DataBinding.DataSource = dsMTOReport
        ParentFont = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -19
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 1
      end
      object cxLabel1: TcxLabel
        Left = 1280
        Top = 1
        Align = alRight
        AutoSize = False
        Caption = 'Y'
        ParentColor = False
        ParentFont = False
        Style.Color = clHighlight
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -19
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = [fsBold]
        Style.IsFontAssigned = True
        Properties.Alignment.Horz = taCenter
        TabOrder = 2
        Height = 30
        Width = 167
        AnchorX = 1364
      end
    end
    object grdMTO: TcxGrid
      Left = 1
      Top = 33
      Width = 1448
      Height = 670
      Align = alClient
      TabOrder = 1
      ExplicitHeight = 590
      object tvMTO: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvMTOEditing
        DataController.DataSource = dsMTOReport
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsSelection.InvertSelect = False
        OptionsView.CellAutoHeight = True
        OptionsView.ColumnAutoWidth = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmManufQuantities.styOddRow
        Styles.Header = dmManufQuantities.styBold
        OnCustomDrawColumnHeader = tvMTOCustomDrawColumnHeader
        object tvMTOID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 58
        end
        object tvMTOBarCode: TcxGridDBColumn
          Caption = 'Bar Code'
          DataBinding.FieldName = 'BarCode'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          HeaderAlignmentHorz = taCenter
          Width = 53
        end
        object tvMTOJobNumPart: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNumPart'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvMTOJobNumPartStylesGetContentStyle
          Width = 55
        end
        object tvMTOCommitted_Delivery_Date: TcxGridDBColumn
          Caption = 'Committed Delivery Date'
          DataBinding.FieldName = 'Committed_Delivery_Date'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvMTOPartNum: TcxGridDBColumn
          Caption = 'Part/SKU/Model'
          DataBinding.FieldName = 'PartNum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 136
        end
        object tvMTOPartDescription: TcxGridDBColumn
          Caption = 'Part Description'
          DataBinding.FieldName = 'PartDescription'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 288
        end
        object tvMTOQty: TcxGridDBColumn
          DataBinding.FieldName = 'Qty'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 48
        end
        object tvMTOUOM: TcxGridDBColumn
          DataBinding.FieldName = 'UOM'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 54
        end
        object tvMTOManuf: TcxGridDBColumn
          DataBinding.FieldName = 'Manuf'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 90
        end
        object tvMTOWONum: TcxGridDBColumn
          Caption = 'WO#'
          DataBinding.FieldName = 'WONum'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Width = 57
        end
        object tvMTOPONum: TcxGridDBColumn
          Caption = 'PO #'
          DataBinding.FieldName = 'PONum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvMTORoomCabNo: TcxGridDBColumn
          Caption = 'Room/Cab#'
          DataBinding.FieldName = 'RoomCabNo'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 81
        end
        object tvMTOQuantityReceiced: TcxGridDBColumn
          Caption = 'Qty Rec.'
          DataBinding.FieldName = 'QuantityReceiced'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvMTOWhatEverThisIs: TcxGridDBColumn
          Caption = '0'
          DataBinding.FieldName = 'WhatEverThisIs'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmManufQuantities.styGreen
          Width = 63
        end
        object tvMTOPercComplete: TcxGridDBColumn
          Caption = '100%'
          DataBinding.FieldName = 'PercComplete'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 53
        end
        object tvMTOLocationCode: TcxGridDBColumn
          Caption = 'Location'
          DataBinding.FieldName = 'LocationCode'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 64
        end
        object tvMTOPutScanDate: TcxGridDBColumn
          Caption = 'In Time to Location'
          DataBinding.FieldName = 'PutScanDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 76
        end
        object tvMTOPutScanBy: TcxGridDBColumn
          Caption = 'Put Scan By'
          DataBinding.FieldName = 'PutScanBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 64
        end
        object tvMTOPutScanQty: TcxGridDBColumn
          Caption = 'Put Scan Qty'
          DataBinding.FieldName = 'PutScanQty'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvMTOGetScanDate: TcxGridDBColumn
          Caption = 'Out Time Sent to Install'
          DataBinding.FieldName = 'GetScanDate'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmManufQuantities.styGreen
          Width = 76
        end
        object tvMTOGetScanBy: TcxGridDBColumn
          Caption = 'Get Scan By'
          DataBinding.FieldName = 'GetScanBy'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvMTOGetScanQty: TcxGridDBColumn
          Caption = 'Get Scan Qty'
          DataBinding.FieldName = 'GetScanQty'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvMTOComments: TcxGridDBColumn
          Caption = 'Comment'
          DataBinding.FieldName = 'Comments'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Width = 162
        end
      end
      object lvMTO: TcxGridLevel
        GridView = tvMTO
      end
    end
  end
  object qryMTOReport: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT JD.ID'#13#10#9#9',MTO.BarCode'#13#10#9#9',CASE WHEN LEN(JD.Part) = 0 THEN' +
      ' CAST(JD.JobNum AS VARCHAR(10)) ELSE CAST(JD.JobNum AS VARCHAR(1' +
      '0))+'#39'-'#39'+JD.Part END AS JobNumPart'#13#10#9#9',JD.Committed_Delivery_Date' +
      #13#10#9#9',MTO.PartNum'#13#10#9#9',MTO.PartDescription'#13#10#9#9',MTO.Qty'#13#10#9#9',MTO.UOM' +
      #13#10#9#9',MTO.Manuf'#13#10#9#9',MTO.WONum'#13#10#9#9',MTO.Room_Cabinets AS RoomCabNo'#13 +
      #10#9#9',MTO.ArrivedQty AS QuantityReceiced'#13#10#9#9','#39' '#39' AS WhatEverThisIs' +
      #13#10#9#9',CASE WHEN ISNULL(MTO.ArrivedQty,0) = 0 THEN 0 ELSE (MTO.Arr' +
      'ivedQty / MTO.Qty) * 100 END AS PercComplete'#13#10#9#9',MTO.LocationCod' +
      'e'#13#10#9#9',MTO.LocationQty'#13#10#9#9',MTO.PutScanDate'#13#10#9#9',MTO.GetScanDate'#13#10#9 +
      #9',MTO.Comments'#13#10#9#9',(CASE '#13#10#9#9#9'WHEN FAS_Job_TotalQty = 0'#13#10#9#9#9#9'OR ' +
      'FAS_Job_TotalQty IS NULL'#13#10#9#9#9#9'OR FAS_Job_CompletedQty / FAS_Job_' +
      'TotalQty = 1'#13#10#9#9#9#9'THEN NULL'#13#10#9#9#9'ELSE CASE '#13#10#9#9#9#9#9'WHEN JobSchedul' +
      'e BETWEEN MS.FAS_Start AND MS.FAS_END THEN '#39'Green'#39#13#10#9#9#9#9#9'WHEN Jo' +
      'bSchedule >= MS.FAS_Late AND JobSchedule <= MS.FAS_Start THEN '#39'Y' +
      'ellow'#39#13#10#9#9#9#9#9'WHEN JobSchedule < MS.FAS_Late THEN '#39'Red'#39#13#10#9#9#9#9#9'END' +
      #13#10#9#9#9'END) AS FASHighlight'#13#10#9#9',MTO.PONum'#13#10'FROM dbo.PCJobData AS J' +
      'D'#13#10'INNER JOIN dbo.Manuf_Job_Quantities AS MJQ ON MJQ.JobID = JD.' +
      'ID'#13#10'INNER JOIN ('#13#10#9'SELECT MTQ.JobID'#13#10#9#9',SUM(CASE WHEN MRL.Master' +
      '_Schedule_ID = 12 THEN MTQ.CompletedQty END) AS FAS_Job_Complete' +
      'dQty'#13#10#9#9',SUM(CASE WHEN MRL.Master_Schedule_ID = 12 THEN MTQ.Tota' +
      'lQty END) AS FAS_Job_TotalQty'#13#10#9#9',MAX(CASE WHEN MRL.Master_Sched' +
      'ule_ID = 12 THEN MSC.Adj_Schedule_Start_Range END) AS FAS_Start'#13 +
      #10#9#9',MAX(CASE WHEN MRL.Master_Schedule_ID = 12 THEN MSC.Adj_Sched' +
      'ule_End_Range END) AS FAS_End'#13#10#9#9',MAX(CASE WHEN MRL.Master_Sched' +
      'ule_ID = 12 THEN MSC.Running_Late END) AS FAS_Late'#13#10#9'FROM dbo.Ma' +
      'nuf_Task_Quantities AS MTQ'#13#10#9'LEFT OUTER JOIN dbo.Manuf_Reference' +
      '_Labor AS MRL ON MRL.LaborID = MTQ.Task_ID'#13#10#9'INNER JOIN dbo.Manu' +
      'f_Master_Schedule_Columns_View AS MSC ON MSC.Master_Schedule_ID ' +
      '= MRL.Master_Schedule_ID'#13#10#9'WHERE (MRL.Master_Schedule_ID IS NOT ' +
      'NULL)'#13#10#9'GROUP BY MTQ.JobID'#13#10#9') AS MS ON MS.JobID = MJQ.JobID'#13#10'IN' +
      'NER JOIN ('#13#10#9'SELECT '#13#10#9#9'M.JobID'#13#10#9#9',M.wonum'#13#10#9#9',MO.PONum'#13#10#9#9',MO.' +
      'ID AS BarCode'#13#10#9#9',MO.PartNum'#13#10#9#9',MO.PartDescription'#13#10#9#9',MO.Qty'#13#10 +
      #9#9',MO.UOM'#13#10#9#9',MO.Manuf'#13#10#9#9',MO.Room_Cabinets'#13#10#9#9',MA.ArrivedQty'#13#10#9 +
      #9',L.LocationCode'#13#10#9#9',L.Qty AS LocationQty'#13#10#9#9',L.Comments'#13#10#9#9',(SE' +
      'LECT MIN(LoggedDate) AS PutItemDate'#13#10#9#9'  FROM MTO_Location_Audit' +
      ' '#13#10#9#9'  WHERE ItemID = MO.ID AND LocationCode = L.LocationCode AN' +
      'D PutGetMove = '#39'Put'#39') AS PutScanDate'#13#10#9#9',(SELECT MAX(LoggedDate)' +
      ' AS GetItemDate'#13#10#9#9'  FROM MTO_Location_Audit '#13#10#9' '#9'  WHERE ItemID' +
      ' = MO.ID AND LocationCode = L.LocationCode AND PutGetMove = '#39'Get' +
      #39') AS GetScanDate'#9'FROM dbo.MTO AS M'#13#10#9#9'INNER JOIN dbo.MTO_Orders' +
      ' AS MO ON MO.MTO_ID = M.ID'#13#10#9#9'LEFT OUTER JOIN MTO_Arrived MA ON ' +
      'MA.MTOOrderID = MO.ID'#13#10#9#9'LEFT OUTER JOIN MTO_Location L ON L.Ite' +
      'mID = MO.ID'#13#10#9'WHERE (MO.Parts_CancelledDate IS NULL) AND (M.wonu' +
      'm IS NULL)'#13#10#9') AS MTO ON MTO.JobID = JD.ID'#13#10'WHERE (JD.Mfg_Start ' +
      'IS NOT NULL)'#13#10#9'AND (JD.Mfg_Start >= '#39'1/1/2017'#39')'#13#10#9'AND (JD.JobSch' +
      'edule IS NOT NULL)'#13#10#9'AND (CASE '#13#10#9#9'WHEN FAS_Job_TotalQty = 0'#13#10#9#9 +
      #9'OR FAS_Job_TotalQty IS NULL'#13#10#9#9#9'OR FAS_Job_CompletedQty / FAS_J' +
      'ob_TotalQty = 1'#13#10#9#9#9'THEN NULL'#13#10#9#9'ELSE CASE '#13#10#9#9#9#9'WHEN JobSchedul' +
      'e BETWEEN MS.FAS_Start AND MS.FAS_END THEN '#39'Green'#39#13#10#9#9#9#9'WHEN Job' +
      'Schedule >= MS.FAS_Late AND JobSchedule <= MS.FAS_Start THEN '#39'Ye' +
      'llow'#39#13#10#9#9#9#9'WHEN JobSchedule < MS.FAS_Late THEN '#39'Red'#39#13#10#9#9#9#9'END'#13#10#9 +
      #9'END) IN ('#39'Green'#39','#39'Red'#39')'#13#10'ORDER BY CASE WHEN LEN(JD.Part) = 0 TH' +
      'EN CAST(JD.JobNum AS VARCHAR(10)) ELSE CAST(JD.JobNum AS VARCHAR' +
      '(10))+'#39'-'#39'+JD.Part END, MTO.BarCode'
    Parameters = <>
    Left = 288
    Top = 196
  end
  object dsMTOReport: TDataSource
    DataSet = qryMTOReport
    Left = 288
    Top = 244
  end
  object qryByJobID: TADODataSet
    Connection = dmManufQuantities.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT JD.ID'#13#10'FROM dbo.PCJobData AS JD'#13#10'INNER JOIN dbo.Manuf_Job' +
      '_Quantities AS MJQ ON MJQ.JobID = JD.ID'#13#10'INNER JOIN ('#13#10#9'SELECT M' +
      'TQ.JobID'#13#10#9#9',SUM(CASE WHEN MRL.Master_Schedule_ID = 12 THEN MTQ.' +
      'CompletedQty END) AS FAS_Job_CompletedQty'#13#10#9#9',SUM(CASE WHEN MRL.' +
      'Master_Schedule_ID = 12 THEN MTQ.TotalQty END) AS FAS_Job_TotalQ' +
      'ty'#13#10#9#9',MAX(CASE WHEN MRL.Master_Schedule_ID = 12 THEN MSC.Adj_Sc' +
      'hedule_Start_Range END) AS FAS_Start'#13#10#9#9',MAX(CASE WHEN MRL.Maste' +
      'r_Schedule_ID = 12 THEN MSC.Adj_Schedule_End_Range END) AS FAS_E' +
      'nd'#13#10#9#9',MAX(CASE WHEN MRL.Master_Schedule_ID = 12 THEN MSC.Runnin' +
      'g_Late END) AS FAS_Late'#13#10#9'FROM dbo.Manuf_Task_Quantities AS MTQ'#13 +
      #10#9'LEFT OUTER JOIN dbo.Manuf_Reference_Labor AS MRL ON MRL.LaborI' +
      'D = MTQ.Task_ID'#13#10#9'INNER JOIN dbo.Manuf_Master_Schedule_Columns_V' +
      'iew AS MSC ON MSC.Master_Schedule_ID = MRL.Master_Schedule_ID'#13#10#9 +
      'WHERE (MRL.Master_Schedule_ID IS NOT NULL)'#13#10#9'GROUP BY MTQ.JobID'#13 +
      #10#9') AS MS ON MS.JobID = MJQ.JobID'#13#10'WHERE (JD.Mfg_Start IS NOT NU' +
      'LL)'#13#10#9'AND (JD.Mfg_Start >= '#39'1/1/2017'#39')'#13#10#9'AND (JD.JobSchedule IS ' +
      'NOT NULL)'#13#10#9'AND (CASE '#13#10#9#9'WHEN FAS_Job_TotalQty = 0'#13#10#9#9#9'OR FAS_J' +
      'ob_TotalQty IS NULL'#13#10#9#9#9'OR FAS_Job_CompletedQty / FAS_Job_TotalQ' +
      'ty = 1'#13#10#9#9#9'THEN NULL'#13#10#9#9'ELSE CASE '#13#10#9#9#9#9'WHEN JobSchedule BETWEEN' +
      ' MS.FAS_Start AND MS.FAS_END THEN '#39'Green'#39#13#10#9#9#9#9'WHEN JobSchedule ' +
      '>= MS.FAS_Late AND JobSchedule <= MS.FAS_Start THEN '#39'Yellow'#39#13#10#9#9 +
      #9#9'WHEN JobSchedule < MS.FAS_Late THEN '#39'Red'#39#13#10#9#9#9#9'END'#13#10#9#9'END) = '#39 +
      'Green'#39
    Parameters = <>
    Left = 536
    Top = 200
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 161
    Top = 185
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxCustomContainerReportLink
      Active = True
      Component = pnlPrintThis
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageHeader.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45674.568535567130000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 400
    Top = 376
  end
  object qryMTOList: TADODataSet
    Connection = dmManufQuantities.dbMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT JD.ID'#13#10'FROM dbo.PCJobData AS JD'#13#10'INNER JOIN dbo.Manuf_Job' +
      '_Quantities AS MJQ ON MJQ.JobID = JD.ID'#13#10'INNER JOIN ('#13#10#9'SELECT M' +
      'TQ.JobID'#13#10#9#9',SUM(CASE WHEN MRL.Master_Schedule_ID = 12 THEN MTQ.' +
      'CompletedQty END) AS FAS_Job_CompletedQty'#13#10#9#9',SUM(CASE WHEN MRL.' +
      'Master_Schedule_ID = 12 THEN MTQ.TotalQty END) AS FAS_Job_TotalQ' +
      'ty'#13#10#9#9',MAX(CASE WHEN MRL.Master_Schedule_ID = 12 THEN MSC.Adj_Sc' +
      'hedule_Start_Range END) AS FAS_Start'#13#10#9#9',MAX(CASE WHEN MRL.Maste' +
      'r_Schedule_ID = 12 THEN MSC.Adj_Schedule_End_Range END) AS FAS_E' +
      'nd'#13#10#9#9',MAX(CASE WHEN MRL.Master_Schedule_ID = 12 THEN MSC.Runnin' +
      'g_Late END) AS FAS_Late'#13#10#9'FROM dbo.Manuf_Task_Quantities AS MTQ'#13 +
      #10#9'LEFT OUTER JOIN dbo.Manuf_Reference_Labor AS MRL ON MRL.LaborI' +
      'D = MTQ.Task_ID'#13#10#9'INNER JOIN dbo.Manuf_Master_Schedule_Columns_V' +
      'iew AS MSC ON MSC.Master_Schedule_ID = MRL.Master_Schedule_ID'#13#10#9 +
      'WHERE (MRL.Master_Schedule_ID IS NOT NULL)'#13#10#9'GROUP BY MTQ.JobID'#13 +
      #10#9') AS MS ON MS.JobID = MJQ.JobID'#13#10'WHERE (JD.Mfg_Start IS NOT NU' +
      'LL)'#13#10#9'AND (JD.Mfg_Start >= '#39'1/1/2017'#39')'#13#10#9'AND (JD.JobSchedule IS ' +
      'NOT NULL)'#13#10#9'AND (CASE '#13#10#9#9'WHEN FAS_Job_TotalQty = 0'#13#10#9#9#9'OR FAS_J' +
      'ob_TotalQty IS NULL'#13#10#9#9#9'OR FAS_Job_CompletedQty / FAS_Job_TotalQ' +
      'ty = 1'#13#10#9#9#9'THEN NULL'#13#10#9#9'ELSE CASE '#13#10#9#9#9#9'WHEN JobSchedule BETWEEN' +
      ' MS.FAS_Start AND MS.FAS_END THEN '#39'Green'#39#13#10#9#9#9#9'WHEN JobSchedule ' +
      '>= MS.FAS_Late AND JobSchedule <= MS.FAS_Start THEN '#39'Yellow'#39#13#10#9#9 +
      #9#9'WHEN JobSchedule < MS.FAS_Late THEN '#39'Red'#39#13#10#9#9#9#9'END'#13#10#9#9'END) = '#39 +
      'Green'#39#13#10'ORDER BY JD.JobNum, JD.Part'
    Parameters = <>
    Left = 536
    Top = 256
  end
  object qryMTOReportJob: TADODataSet
    Connection = dmMfgQuantities.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT JD.ID'#13#10#9#9',MTO.BarCode'#13#10#9#9',CASE WHEN LEN(JD.Part) = 0 THEN' +
      ' CAST(JD.JobNum AS VARCHAR(10)) ELSE CAST(JD.JobNum AS VARCHAR(1' +
      '0))+'#39'-'#39'+JD.Part END AS JobNumPart'#13#10#9#9',JD.Committed_Delivery_Date' +
      #13#10#9#9',MTO.PartNum'#13#10#9#9',MTO.PartDescription'#13#10#9#9',MTO.Qty'#13#10#9#9',MTO.UOM' +
      #13#10#9#9',MTO.Manuf'#13#10#9#9',MTO.WONum'#13#10#9#9',MTO.Room_Cabinets AS RoomCabNo'#13 +
      #10#9#9',MTO.ArrivedQty AS QuantityReceiced'#13#10#9#9','#39' '#39' AS WhatEverThisIs' +
      #13#10#9#9',CASE WHEN ISNULL(MTO.ArrivedQty,0) = 0 THEN 0 ELSE (MTO.Arr' +
      'ivedQty / MTO.Qty) * 100 END AS PercComplete'#13#10#9#9',MTO.LocationCod' +
      'e'#13#10#9#9',MTO.LocationQty'#13#10#9#9',MTO.PutScanDate'#13#10#9#9',MTO.GetScanDate'#13#10#9 +
      #9',MTO.Comments'#13#10#9#9',(CASE '#13#10#9#9#9'WHEN FAS_Job_TotalQty = 0'#13#10#9#9#9#9'OR ' +
      'FAS_Job_TotalQty IS NULL'#13#10#9#9#9#9'OR FAS_Job_CompletedQty / FAS_Job_' +
      'TotalQty = 1'#13#10#9#9#9#9'THEN NULL'#13#10#9#9#9'ELSE CASE '#13#10#9#9#9#9#9'WHEN JobSchedul' +
      'e BETWEEN MS.FAS_Start AND MS.FAS_END THEN '#39'Green'#39#13#10#9#9#9#9#9'WHEN Jo' +
      'bSchedule >= MS.FAS_Late AND JobSchedule <= MS.FAS_Start THEN '#39'Y' +
      'ellow'#39#13#10#9#9#9#9#9'WHEN JobSchedule < MS.FAS_Late THEN '#39'Red'#39#13#10#9#9#9#9#9'END' +
      #13#10#9#9#9'END) AS FASHighlight'#13#10#9#9',MTO.PONum'#13#10'FROM dbo.PCJobData AS J' +
      'D'#13#10'INNER JOIN dbo.Manuf_Job_Quantities AS MJQ ON MJQ.JobID = JD.' +
      'ID'#13#10'INNER JOIN ('#13#10#9'SELECT MTQ.JobID'#13#10#9#9',SUM(CASE WHEN MRL.Master' +
      '_Schedule_ID = 12 THEN MTQ.CompletedQty END) AS FAS_Job_Complete' +
      'dQty'#13#10#9#9',SUM(CASE WHEN MRL.Master_Schedule_ID = 12 THEN MTQ.Tota' +
      'lQty END) AS FAS_Job_TotalQty'#13#10#9#9',MAX(CASE WHEN MRL.Master_Sched' +
      'ule_ID = 12 THEN MSC.Adj_Schedule_Start_Range END) AS FAS_Start'#13 +
      #10#9#9',MAX(CASE WHEN MRL.Master_Schedule_ID = 12 THEN MSC.Adj_Sched' +
      'ule_End_Range END) AS FAS_End'#13#10#9#9',MAX(CASE WHEN MRL.Master_Sched' +
      'ule_ID = 12 THEN MSC.Running_Late END) AS FAS_Late'#13#10#9'FROM dbo.Ma' +
      'nuf_Task_Quantities AS MTQ'#13#10#9'LEFT OUTER JOIN dbo.Manuf_Reference' +
      '_Labor AS MRL ON MRL.LaborID = MTQ.Task_ID'#13#10#9'INNER JOIN dbo.Manu' +
      'f_Master_Schedule_Columns_View AS MSC ON MSC.Master_Schedule_ID ' +
      '= MRL.Master_Schedule_ID'#13#10#9'WHERE (MRL.Master_Schedule_ID IS NOT ' +
      'NULL)'#13#10#9'GROUP BY MTQ.JobID'#13#10#9') AS MS ON MS.JobID = MJQ.JobID'#13#10'IN' +
      'NER JOIN ('#13#10#9'SELECT '#13#10#9#9'M.JobID'#13#10#9#9',M.wonum'#13#10#9#9',MO.PONum'#13#10#9#9',MO.' +
      'ID AS BarCode'#13#10#9#9',MO.PartNum'#13#10#9#9',MO.PartDescription'#13#10#9#9',MO.Qty'#13#10 +
      #9#9',MO.UOM'#13#10#9#9',MO.Manuf'#13#10#9#9',MO.Room_Cabinets'#13#10#9#9',MA.ArrivedQty'#13#10#9 +
      #9',L.LocationCode'#13#10#9#9',L.Qty AS LocationQty'#13#10#9#9',L.Comments'#13#10#9#9',(SE' +
      'LECT MIN(LoggedDate) AS PutItemDate'#13#10#9#9'  FROM MTO_Location_Audit' +
      ' '#13#10#9#9'  WHERE ItemID = MO.ID AND LocationCode = L.LocationCode AN' +
      'D PutGetMove = '#39'Put'#39') AS PutScanDate'#13#10#9#9',(SELECT MAX(LoggedDate)' +
      ' AS GetItemDate'#13#10#9#9'  FROM MTO_Location_Audit '#13#10#9' '#9'  WHERE ItemID' +
      ' = MO.ID AND LocationCode = L.LocationCode AND PutGetMove = '#39'Get' +
      #39') AS GetScanDate'#13#10#9'FROM dbo.MTO AS M'#13#10#9#9'INNER JOIN dbo.MTO_Orde' +
      'rs AS MO ON MO.MTO_ID = M.ID'#13#10#9#9'LEFT OUTER JOIN MTO_Arrived MA O' +
      'N MA.MTOOrderID = MO.ID'#13#10#9#9'LEFT OUTER JOIN MTO_Location L ON L.I' +
      'temID = MO.ID WHERE (MO.Parts_CancelledDate IS NULL) AND (M.wonu' +
      'm IS NULL)'#13#10#9') AS MTO ON MTO.JobID = JD.ID'#13#10#13#10'WHERE JD.ID = :Job' +
      'ID'#13#10'ORDER BY '#13#10#9'CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum A' +
      'S VARCHAR(10)) ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part E' +
      'ND'#13#10#9',MTO.BarCode'
    Parameters = <
      item
        Name = 'JobID'
        Attributes = [paSigned]
        DataType = ftBCD
        Precision = 19
        Size = 19
        Value = Null
      end>
    Left = 288
    Top = 300
  end
end
