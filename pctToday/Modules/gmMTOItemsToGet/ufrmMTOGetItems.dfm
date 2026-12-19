object frmMTOGetItems: TfrmMTOGetItems
  Left = 0
  Top = 0
  Caption = 'MTO'
  ClientHeight = 804
  ClientWidth = 1695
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
    Width = 1695
    Height = 41
    Align = alTop
    TabOrder = 0
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 296
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmMTOItemsToGet.ButtonImageList
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 8
        Top = 0
        Hint = 'Print'
        Caption = 'btnPrint'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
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
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
    end
  end
  object pnlPrintThis: TPanel
    Left = 0
    Top = 41
    Width = 1695
    Height = 763
    Align = alClient
    TabOrder = 1
    object pnlHeader: TPanel
      Left = 1
      Top = 1
      Width = 1693
      Height = 32
      Align = alTop
      TabOrder = 0
      object Label1: TLabel
        Left = 107
        Top = 4
        Width = 48
        Height = 24
        Caption = '-MTO'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -20
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label2: TLabel
        Left = 333
        Top = 4
        Width = 33
        Height = 24
        Caption = 'CD:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -20
        Font.Name = 'Tahoma'
        Font.Style = []
        ParentFont = False
      end
      object Label3: TLabel
        Left = 917
        Top = 3
        Width = 406
        Height = 23
        Caption = 'Send Remaining Items to Supervisor [Y/N] ---->'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -19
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
        Style.Font.Height = -20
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
        Style.Font.Height = -20
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 1
      end
      object cxLabel1: TcxLabel
        Left = 1525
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
        AnchorX = 1609
      end
    end
    object grdMTO: TcxGrid
      Left = 1
      Top = 33
      Width = 1693
      Height = 729
      Align = alClient
      TabOrder = 1
      object tvMTO: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        ScrollbarAnnotations.CustomAnnotations = <>
        OnEditing = tvMTOEditing
        DataController.DataSource = dsMTOReport
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvMTOBarCode
          end>
        DataController.Summary.SummaryGroups = <>
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsSelection.InvertSelect = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.Content = dmMTOItemsToGet.styContentBig
        Styles.ContentOdd = dmMTOItemsToGet.styOddRowBig
        Styles.Header = dmMTOItemsToGet.styBold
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
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvMTOJobNumPart: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 1
          SortOrder = soAscending
          Width = 55
        end
        object tvMTOPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvMTOMTONum: TcxGridDBColumn
          Caption = 'MTO #'
          DataBinding.FieldName = 'MTONum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 2
          SortOrder = soAscending
          Width = 55
        end
        object tvMTOPartNum: TcxGridDBColumn
          Caption = 'Part #'
          DataBinding.FieldName = 'PartNum'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvMTOPartDescription: TcxGridDBColumn
          Caption = 'Part Description'
          DataBinding.FieldName = 'PartDescription'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 210
        end
        object tvMTOMaterialClass: TcxGridDBColumn
          Caption = 'Mat. Class'
          DataBinding.FieldName = 'MaterialClass'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvMTOQty: TcxGridDBColumn
          Caption = 'Order Qty'
          DataBinding.FieldName = 'Qty'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvMTOUOM: TcxGridDBColumn
          DataBinding.FieldName = 'UOM'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 40
        end
        object tvMTOManuf: TcxGridDBColumn
          DataBinding.FieldName = 'Manuf'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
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
        object tvMTOFASTotalPercentComplete: TcxGridDBColumn
          Caption = 'Final Assembly'
          DataBinding.FieldName = 'FAS_Total_PercentComplete'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0%;(,0%)'
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvMTOFASTotalPercentCompleteStylesGetContentStyle
          Width = 95
        end
        object tvMTOCommittedDeliveryDate: TcxGridDBColumn
          Caption = 'Committed Delivery'
          DataBinding.FieldName = 'Committed_Delivery_Date'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Styles.OnGetContentStyle = tvMTOCommitted_Delivery_DateStylesGetContentStyle
          Width = 95
        end
        object tvMTOReceivedDate: TcxGridDBColumn
          Caption = 'MTO Received Date'
          DataBinding.FieldName = 'Received_Date'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvMTOComments: TcxGridDBColumn
          Caption = 'Comment'
          DataBinding.FieldName = 'Comments'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvMTORoomCabNo: TcxGridDBColumn
          Caption = 'Room/Cab#'
          DataBinding.FieldName = 'RoomCabNo'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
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
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvMTOWhatEverThisIs: TcxGridDBColumn
          Caption = '0'
          DataBinding.FieldName = 'WhatEverThisIs'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmMTOItemsToGet.styGreen
          Width = 63
        end
        object tvMTOPercComplete: TcxGridDBColumn
          Caption = '100%'
          DataBinding.FieldName = 'PercComplete'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 53
        end
        object tvMTOLocationCode: TcxGridDBColumn
          Caption = 'Location'
          DataBinding.FieldName = 'LocationCode'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 64
        end
        object tvMTOReceivedLocationCode: TcxGridDBColumn
          Caption = 'Scan In Location'
          DataBinding.FieldName = 'ReceivedLocationCode'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvMTOReceivedDateTime: TcxGridDBColumn
          Caption = 'Scan In Date/Time'
          DataBinding.FieldName = 'ReceivedDateTime'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 88
        end
        object tvMTOReceivedQty: TcxGridDBColumn
          Caption = 'Scan In Qty'
          DataBinding.FieldName = 'ReceivedQty'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;-,0'
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvMTOGetLocationCode: TcxGridDBColumn
          Caption = 'Scan Out Location'
          DataBinding.FieldName = 'GetLocationCode'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvMTOGetDateTime: TcxGridDBColumn
          Caption = 'Scan Out Date/Time'
          DataBinding.FieldName = 'GetDateTime'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 88
        end
        object tvMTOGetQty: TcxGridDBColumn
          Caption = 'Scan Out Qty'
          DataBinding.FieldName = 'GetQty'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;-,0'
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvMTOWONum: TcxGridDBColumn
          Caption = 'WO#'
          DataBinding.FieldName = 'WONum'
          DataBinding.IsNullValueType = True
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvMTOFASHighlight: TcxGridDBColumn
          Caption = 'FAS Highlight'
          DataBinding.FieldName = 'FAS_HighLight'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 100
        end
        object tvMTOOnHandQty: TcxGridDBColumn
          Caption = 'Avail. Qty'
          DataBinding.FieldName = 'OnHandQty'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 1
          Properties.DisplayFormat = ',0.0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
      end
      object lvMTO: TcxGridLevel
        GridView = tvMTO
      end
    end
  end
  object dsMTOReport: TDataSource
    DataSet = qryMTOFinal
    Left = 288
    Top = 244
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link3
    Version = 0
    Left = 161
    Top = 185
    PixelsPerInch = 96
    object dxComponentPrinter1Link3: TdxCompositionReportLink
      Active = True
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 300
      PrinterPage.Margins.Left = 200
      PrinterPage.Margins.Right = 200
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Final Assembly')
      PrinterPage.PageHeader.Font.Charset = DEFAULT_CHARSET
      PrinterPage.PageHeader.Font.Color = clBlack
      PrinterPage.PageHeader.Font.Height = -19
      PrinterPage.PageHeader.Font.Name = 'Tahoma'
      PrinterPage.PageHeader.Font.Style = [fsBold]
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45757.420739259260000000
      ReportDocument.IsCaptionAssigned = True
      ShrinkToPageWidth = True
      Items = <
        item
          ReportLink = dxCPHeader
          BuiltInCompositionItem = True
        end
        item
          ReportLink = dxCPGrid
          BuiltInCompositionItem = True
        end>
      StartEachItemFromNewPage = False
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
    object dxCPHeader: TdxCustomContainerReportLink
      Active = True
      Component = pnlHeader
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Final Assembly')
      PrinterPage.PageHeader.Font.Charset = DEFAULT_CHARSET
      PrinterPage.PageHeader.Font.Color = clBlack
      PrinterPage.PageHeader.Font.Height = -16
      PrinterPage.PageHeader.Font.Name = 'Tahoma'
      PrinterPage.PageHeader.Font.Style = [fsBold]
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45757.420739259260000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
    object dxCPGrid: TdxGridReportLink
      Active = True
      Component = grdMTO
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45757.420739259260000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 400
    Top = 264
  end
  object qryMTOFinal: TFDQuery
    Connection = dmMTOItemsToGet.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      
        #9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10))' +
        ' ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumPa' +
        'rt'
      #9',JD.Mfg_Start'
      #9',JD.Committed_Delivery_Date'
      #9',M.ID AS MTONum'
      #9',M.wonum AS WONum'
      #9',MI.ID AS BarCode'
      #9',MI.PartNum'
      #9',MI.PartDescription'
      #9',MI.Qty'
      #9',MI.UOM'
      #9',MI.Received_Date'
      #9',MT.Description AS MaterialClass'
      #9',L.LocationCode'
      #9',PT.LocationCode AS ReceivedLocationCode'
      #9',PT.Qty AS ReceivedQty'
      #9',PT.LoggedDate AS ReceivedDateTime'
      #9',GT.LocationCode AS GetLocationCode'
      #9',GT.Qty AS GetQty'
      #9',GT.LoggedDate AS GetDateTime'
      #9',L.Comments'
      
        #9',MS.FAS_Total_PercentComplete * 100.00 As FAS_Total_PercentComp' +
        'lete'
      ' '#9',CASE '
      #9#9'WHEN MS.FAS_Job_TotalQty = 0'
      #9#9#9'OR FAS_Job_TotalQty IS NULL'
      #9#9#9'OR FAS_Job_CompletedQty / FAS_Job_TotalQty = 1'
      #9#9#9'THEN NULL'
      #9#9'ELSE CASE '
      #9#9#9#9'WHEN JobSchedule BETWEEN MS.FAS_Start'
      #9#9#9#9#9#9'AND MS.FAS_END'
      #9#9#9#9#9'THEN '#39'Green'#39
      #9#9#9#9'WHEN JobSchedule >= MS.FAS_Late'
      #9#9#9#9#9'AND JobSchedule <= MS.FAS_Start'
      #9#9#9#9#9'THEN '#39'Yellow'#39
      #9#9#9#9'WHEN JobSchedule < MS.FAS_Late'
      #9#9#9#9#9'THEN '#39'Red'#39
      #9#9#9#9'END'
      #9#9'END AS FAS_HighLight'
      
        #9',(SELECT SUM(Qty) FROM MTO_Location_Audit WHERE ItemID = MI.ID)' +
        ' OnHandQty'
      'FROM PCJobData JD'
      #9'INNER JOIN MTO M ON M.JobID = JD.ID'
      
        #9'INNER JOIN MTO_Orders MI ON MI.MTO_ID = M.ID AND MI.Parts_Cance' +
        'lledDate IS NULL'
      #9'LEFT OUTER JOIN MTO_Location L ON L.ItemID = MI.ID'
      
        #9'LEFT OUTER JOIN MTO_Material_Class MT ON MT.ID = MI.MaterialCla' +
        'ssID'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT ItemID'
      #9#9#9',LocationCode'
      #9#9#9',SUM(Qty) AS Qty'
      #9#9#9',MAX(LoggedDate) AS LoggedDate'
      #9#9'FROM MTO_Location_Audit'
      #9#9'WHERE PutGetMove IN ('#39'Put'#39','#39'Move In'#39')'
      #9#9'GROUP BY ItemID'
      
        #9#9#9',LocationCode) PT ON PT.ItemID = MI.ID AND PT.LocationCode = ' +
        'L.LocationCode'
      #9'LEFT OUTER JOIN'
      #9#9'(SELECT ItemID'
      #9#9#9',LocationCode'
      #9#9#9',SUM(Qty) AS Qty'
      #9#9#9',MAX(LoggedDate) AS LoggedDate'
      #9#9'FROM MTO_Location_Audit'
      #9#9'WHERE PutGetMove IN  ('#39'Get'#39','#39'Move Out'#39')'
      #9#9'GROUP BY ItemID'
      
        #9#9#9',LocationCode) GT ON GT.ItemID = MI.ID AND GT.LocationCode = ' +
        'L.LocationCode'
      #9'LEFT OUTER JOIN'
      ''
      #9#9'(SELECT MTQ.JobID'
      #9#9#9',SUM(MTQ.TotalQty) AS FAS_Job_TotalQty'
      #9#9#9',SUM(MTQ.CompletedQty) AS FAS_Job_CompletedQty'
      #9#9#9',MAX(MSC.Adj_Schedule_Start_Range) AS FAS_Start'
      #9#9#9',MAX(MSC.Adj_Schedule_End_Range) AS FAS_End'
      #9#9#9',MAX(MSC.Running_Late) AS FAS_Late'
      #9#9#9',CASE '
      
        #9#9#9#9'WHEN SUM(CASE WHEN MRL.Master_Schedule_ID = 12 THEN MTQ.Tota' +
        'lQty / MRL.Baseline_UnitsPerHour END) = 0'
      #9#9#9#9#9'THEN 0'
      #9#9#9#9'ELSE CASE '
      
        #9#9#9#9#9#9'WHEN SUM(CASE WHEN MRL.Master_Schedule_ID = 12 THEN MTQ.To' +
        'talQty END) = 0'
      
        #9#9#9#9#9#9#9'OR SUM(CASE WHEN MRL.Master_Schedule_ID = 12 THEN MTQ.Tot' +
        'alQty END) IS NULL'
      #9#9#9#9#9#9#9'THEN NULL'
      
        #9#9#9#9#9#9'WHEN SUM(CASE WHEN MRL.Master_Schedule_ID = 12 THEN MTQ.To' +
        'talQty END) <> 0'
      
        #9#9#9#9#9#9#9'AND SUM(CASE WHEN MRL.Master_Schedule_ID = 12 THEN MTQ.Co' +
        'mpletedQty END) IS NULL'
      #9#9#9#9#9#9#9'THEN 0'
      
        #9#9#9#9#9#9'ELSE ROUND((SUM(CASE WHEN MRL.Master_Schedule_ID = 12 THEN' +
        ' MTQ.CompletedQty / MRL.Baseline_UnitsPerHour END) / SUM(CASE WH' +
        'EN MRL.Master_Schedule_ID = 12 THEN MTQ.TotalQty / MRL.Baseline_' +
        'UnitsPerHour END)), 2, 2)'
      #9#9#9#9#9#9'END'
      #9#9#9#9'END AS FAS_Total_PercentComplete'
      #9#9'FROM dbo.Manuf_Task_Quantities AS MTQ'
      
        #9#9#9'INNER JOIN dbo.Manuf_Reference_Labor AS MRL ON MRL.LaborID = ' +
        'MTQ.Task_ID'
      
        #9#9#9'INNER JOIN dbo.Manuf_Master_Schedule_Columns_View AS MSC ON M' +
        'SC.Master_Schedule_ID = MRL.Master_Schedule_ID'
      
        #9#9'WHERE MRL.Master_Schedule_ID IS NOT NULL AND MRL.Master_Schedu' +
        'le_ID = 12'
      #9#9'GROUP BY MTQ.JobID'
      #9#9#9') AS MS ON MS.JobID = JD.ID'
      'WHERE (JD.Mfg_Start IS NOT NULL)'
      #9'AND (JD.Mfg_Start >= '#39'1/1/2017'#39')'
      #9'AND (JD.JobSchedule IS NOT NULL)'
      #9'AND (CASE '
      #9#9'WHEN FAS_Job_TotalQty = 0'
      #9#9#9'OR FAS_Job_TotalQty IS NULL'
      #9#9#9'OR FAS_Job_CompletedQty / FAS_Job_TotalQty = 1'
      #9#9#9'THEN NULL'
      #9#9'ELSE CASE '
      
        #9#9#9#9'WHEN JobSchedule BETWEEN MS.FAS_Start AND MS.FAS_END THEN '#39'G' +
        'reen'#39
      
        #9#9#9#9'WHEN JobSchedule >= MS.FAS_Late AND JobSchedule <= MS.FAS_St' +
        'art THEN '#39'Yellow'#39
      #9#9#9#9'WHEN JobSchedule < MS.FAS_Late THEN '#39'Red'#39
      #9#9#9#9'END'
      #9#9'END) IN ('#39'Green'#39')'
      '')
    Left = 288
    Top = 193
  end
  object qryMTOStorage: TFDQuery
    Connection = dmMTOItemsToGet.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @REDDATE DATETIME'
      'DECLARE @TODAY DATETIME '
      'DECLARE @TOMORROW DATETIME '
      'DECLARE @STARTDATE DATETIME'
      'DECLARE @ENDDATE DATETIME'
      ''
      'SET @TODAY = GETDATE()'
      'SET @TOMORROW = DATEADD(dd,1,@TODAY)'
      ''
      
        'IF (SELECT OfficeWorkdays FROM Calendar WHERE CONVERT(VARCHAR(10' +
        '),CalendarDays,120) = CONVERT(VARCHAR(10),@TOMORROW,120)) = '#39'Clo' +
        'sure'#39' '
      'BEGIN'
      #9'SET @REDDATE = '
      #9#9'(SELECT TOP(1) CalendarDays '
      #9#9' FROM CALENDAR '
      
        #9#9' WHERE CONVERT(VARCHAR(10),CalendarDays,120) >= CONVERT(VARCHA' +
        'R(10),DATEADD(dd,1,GETDATE()),120) AND OfficeWorkdays = '#39'Workday' +
        #39')'
      ''
      #9'SET @STARTDATE = @TOMORROW'
      #9'SET @ENDDATE = @REDDATE'
      'END'
      'ELSE'
      'BEGIN'
      #9'SET @REDDATE = '
      #9#9'(SELECT TOP(1) CalendarDays '
      #9#9' FROM CALENDAR '
      
        #9#9' WHERE CONVERT(VARCHAR(10),CalendarDays,120) >= CONVERT(VARCHA' +
        'R(10),DATEADD(dd,1,GETDATE()),120) AND OfficeWorkdays = '#39'Workday' +
        #39')'
      #9'SET @STARTDATE = @REDDATE'
      #9'SET @ENDDATE = @REDDATE'
      'END'
      ''
      'SELECT JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      
        #9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10))' +
        ' ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumPa' +
        'rt'
      #9',JD.Mfg_Start'
      #9',JD.Committed_Delivery_Date'
      
        #9',CASE WHEN CONVERT(VARCHAR(10),JD.Committed_Delivery_Date,120) ' +
        '>=  @REDDATE THEN '#39'Red'#39' ELSE NULL END AS CDD_HighLight'#9
      #9',M.ID AS MTONum'
      #9',M.wonum AS WONum'
      #9',MI.ID AS BarCode'
      #9',MI.PartNum'
      #9',MI.PartDescription'
      #9',MI.Qty'
      #9',MI.UOM'
      #9',MI.Received_Date'
      #9',L.LocationCode'
      #9',PT.LocationCode AS ReceivedLocationCode'
      #9',PT.Qty AS ReceivedQty'
      #9',PT.LoggedDate AS ReceivedDateTime'
      #9',GT.LocationCode AS GetLocationCode'
      #9',GT.Qty AS GetQty'
      #9',GT.LoggedDate AS GetDateTime'
      #9',L.Comments'
      
        #9',MS.FAS_Total_PercentComplete * 100.00 As FAS_Total_PercentComp' +
        'lete'
      ' '#9',CASE '
      #9#9'WHEN MS.FAS_Job_TotalQty = 0'
      #9#9#9'OR FAS_Job_TotalQty IS NULL'
      #9#9#9'OR FAS_Job_CompletedQty / FAS_Job_TotalQty = 1'
      #9#9#9'THEN NULL'
      #9#9'ELSE CASE '
      #9#9#9#9'WHEN JobSchedule BETWEEN MS.FAS_Start'
      #9#9#9#9#9#9'AND MS.FAS_END'
      #9#9#9#9#9'THEN '#39'Green'#39
      #9#9#9#9'WHEN JobSchedule >= MS.FAS_Late'
      #9#9#9#9#9'AND JobSchedule <= MS.FAS_Start'
      #9#9#9#9#9'THEN '#39'Yellow'#39
      #9#9#9#9'WHEN JobSchedule < MS.FAS_Late'
      #9#9#9#9#9'THEN '#39'Red'#39
      #9#9#9#9'END'
      #9#9'END AS FAS_HighLight'
      
        #9',(SELECT SUM(Qty) FROM MTO_Location_Audit WHERE ItemID = MI.ID)' +
        ' OnHandQty'
      'FROM PCJobData JD'
      #9'INNER JOIN MTO M ON M.JobID = JD.ID'
      
        #9'INNER JOIN MTO_Orders MI ON MI.MTO_ID = M.ID AND MI.Parts_Cance' +
        'lledDate IS NULL'
      #9'LEFT OUTER JOIN MTO_Location L ON L.ItemID = MI.ID'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT ItemID'
      #9#9#9',LocationCode'
      #9#9#9',SUM(Qty) AS Qty'
      #9#9#9',MAX(LoggedDate) AS LoggedDate'
      #9#9'FROM MTO_Location_Audit'
      #9#9'WHERE PutGetMove IN ('#39'Put'#39','#39'Move In'#39')'
      #9#9'GROUP BY ItemID'
      
        #9#9#9',LocationCode) PT ON PT.ItemID = MI.ID AND PT.LocationCode = ' +
        'L.LocationCode'
      #9'LEFT OUTER JOIN'
      #9#9'(SELECT ItemID'
      #9#9#9',LocationCode'
      #9#9#9',SUM(Qty) AS Qty'
      #9#9#9',MAX(LoggedDate) AS LoggedDate'
      #9#9'FROM MTO_Location_Audit'
      #9#9'WHERE PutGetMove IN  ('#39'Get'#39','#39'Move Out'#39')'
      #9#9'GROUP BY ItemID'
      
        #9#9#9',LocationCode) GT ON GT.ItemID = MI.ID AND GT.LocationCode = ' +
        'L.LocationCode'
      #9'LEFT OUTER JOIN'
      ''
      #9#9'(SELECT MTQ.JobID'
      #9#9#9',SUM(MTQ.TotalQty) AS FAS_Job_TotalQty'
      #9#9#9',SUM(MTQ.CompletedQty) AS FAS_Job_CompletedQty'
      #9#9#9',MAX(MSC.Adj_Schedule_Start_Range) AS FAS_Start'
      #9#9#9',MAX(MSC.Adj_Schedule_End_Range) AS FAS_End'
      #9#9#9',MAX(MSC.Running_Late) AS FAS_Late'
      #9#9#9',CASE '
      
        #9#9#9#9'WHEN SUM(CASE WHEN MRL.Master_Schedule_ID = 12 THEN MTQ.Tota' +
        'lQty / MRL.Baseline_UnitsPerHour END) = 0'
      #9#9#9#9#9'THEN 0'
      #9#9#9#9'ELSE CASE '
      
        #9#9#9#9#9#9'WHEN SUM(CASE WHEN MRL.Master_Schedule_ID = 12 THEN MTQ.To' +
        'talQty END) = 0'
      
        #9#9#9#9#9#9#9'OR SUM(CASE WHEN MRL.Master_Schedule_ID = 12 THEN MTQ.Tot' +
        'alQty END) IS NULL'
      #9#9#9#9#9#9#9'THEN NULL'
      
        #9#9#9#9#9#9'WHEN SUM(CASE WHEN MRL.Master_Schedule_ID = 12 THEN MTQ.To' +
        'talQty END) <> 0'
      
        #9#9#9#9#9#9#9'AND SUM(CASE WHEN MRL.Master_Schedule_ID = 12 THEN MTQ.Co' +
        'mpletedQty END) IS NULL'
      #9#9#9#9#9#9#9'THEN 0'
      
        #9#9#9#9#9#9'ELSE ROUND((SUM(CASE WHEN MRL.Master_Schedule_ID = 12 THEN' +
        ' MTQ.CompletedQty / MRL.Baseline_UnitsPerHour END) / SUM(CASE WH' +
        'EN MRL.Master_Schedule_ID = 12 THEN MTQ.TotalQty / MRL.Baseline_' +
        'UnitsPerHour END)), 2, 2)'
      #9#9#9#9#9#9'END'
      #9#9#9#9'END AS FAS_Total_PercentComplete'
      #9#9'FROM dbo.Manuf_Task_Quantities AS MTQ'
      
        #9#9#9'INNER JOIN dbo.Manuf_Reference_Labor AS MRL ON MRL.LaborID = ' +
        'MTQ.Task_ID'
      
        #9#9#9'INNER JOIN dbo.Manuf_Master_Schedule_Columns_View AS MSC ON M' +
        'SC.Master_Schedule_ID = MRL.Master_Schedule_ID'
      
        #9#9'WHERE MRL.Master_Schedule_ID IS NOT NULL AND MRL.Master_Schedu' +
        'le_ID = 12'
      #9#9'GROUP BY MTQ.JobID'
      #9#9#9') AS MS ON MS.JobID = JD.ID'
      'WHERE (JD.Mfg_Start IS NOT NULL)'
      #9'AND (JD.Mfg_Start >= '#39'1/1/2024'#39')'
      #9'AND (JD.JobSchedule IS NOT NULL)'
      
        #9'AND CONVERT(VARCHAR(10),JD.Committed_Delivery_Date,120) BETWEEN' +
        ' CONVERT(VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@EN' +
        'DDATE,120)'
      '--'#9'AND GT.LoggedDate IS NULL'
      
        #9'AND ISNULL((SELECT SUM(Qty) FROM MTO_Location_Audit WHERE ItemI' +
        'D = MI.ID),1) > 0'
      ' ')
    Left = 400
    Top = 193
  end
end
