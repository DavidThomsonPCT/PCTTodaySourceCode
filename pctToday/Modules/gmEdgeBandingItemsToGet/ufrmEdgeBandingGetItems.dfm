object frmEdgeBandingGetItems: TfrmEdgeBandingGetItems
  Left = 0
  Top = 0
  Caption = 'Edge Banding Milling'
  ClientHeight = 804
  ClientWidth = 1774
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
    Width = 1774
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
      Images = dmEdgeBandingItemsToGet.ButtonImageList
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
    Width = 1774
    Height = 763
    Align = alClient
    TabOrder = 1
    object pnlHeader: TPanel
      Left = 1
      Top = 1
      Width = 1772
      Height = 32
      Align = alTop
      TabOrder = 0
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
      object cxLabel1: TcxLabel
        Left = 1604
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
        TabOrder = 1
        Height = 30
        Width = 167
        AnchorX = 1688
      end
      object lblDate: TcxLabel
        Left = 27
        Top = 1
        Caption = 'lblDate'
        ParentFont = False
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -20
        Style.Font.Name = 'Tahoma'
        Style.Font.Style = []
        Style.IsFontAssigned = True
        TabOrder = 0
      end
    end
    object grdEdgeBanding: TcxGrid
      Left = 1
      Top = 33
      Width = 1772
      Height = 729
      Align = alClient
      TabOrder = 1
      object tvEdgeBanding: TcxGridDBTableView
        OnEditing = tvEdgeBandingEditing
        DataController.DataSource = dsEdgeBandingReport
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'ID'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvEdgeBandingBarCode
          end>
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsSelection.InvertSelect = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.HeaderAutoHeight = True
        Styles.Content = dmEdgeBandingItemsToGet.styContentBig
        Styles.ContentOdd = dmEdgeBandingItemsToGet.styOddRowBig
        Styles.Header = dmEdgeBandingItemsToGet.styBold
        OnCustomDrawColumnHeader = tvEdgeBandingCustomDrawColumnHeader
        object tvEdgeBandingID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 58
        end
        object tvEdgeBandingBarCode: TcxGridDBColumn
          Caption = 'Bar Code'
          DataBinding.FieldName = 'BarCode'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = '0'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvEdgeBandingJobNumPart: TcxGridDBColumn
          Caption = 'Job#'
          DataBinding.FieldName = 'JobNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 1
          SortOrder = soAscending
          Width = 55
        end
        object tvEdgeBandingPart: TcxGridDBColumn
          DataBinding.FieldName = 'Part'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 45
        end
        object tvEdgeBandingEdgeBandingNum: TcxGridDBColumn
          Caption = 'EdgeBanding #'
          DataBinding.FieldName = 'EdgeBandingNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 2
          SortOrder = soAscending
          Width = 55
        end
        object tvEdgeBandingPartNum: TcxGridDBColumn
          Caption = 'Part #'
          DataBinding.FieldName = 'PartNum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 110
        end
        object tvEdgeBandingPartDescription: TcxGridDBColumn
          Caption = 'Part Description'
          DataBinding.FieldName = 'PartDescription'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 210
        end
        object tvEdgeBandingMaterialClass: TcxGridDBColumn
          Caption = 'Mat. Class'
          DataBinding.FieldName = 'MaterialClass'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvEdgeBandingQty: TcxGridDBColumn
          Caption = 'Order Qty'
          DataBinding.FieldName = 'Qty'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvEdgeBandingUOM: TcxGridDBColumn
          DataBinding.FieldName = 'UOM'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 58
        end
        object tvEdgeBandingManuf: TcxGridDBColumn
          DataBinding.FieldName = 'Manuf'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvEdgeBandingPONum: TcxGridDBColumn
          Caption = 'PO #'
          DataBinding.FieldName = 'PONum'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvEdgeBandingFASTotalPercentComplete: TcxGridDBColumn
          Caption = 'Final Assembly'
          DataBinding.FieldName = 'FAS_Total_PercentComplete'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0%;(,0%)'
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvEdgeBandingFASTotalPercentCompleteStylesGetContentStyle
          Width = 95
        end
        object tvEdgeBandingCommittedDeliveryDate: TcxGridDBColumn
          Caption = 'Committed Delivery'
          DataBinding.FieldName = 'Committed_Delivery_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Styles.OnGetContentStyle = tvEdgeBandingCommitted_Delivery_DateStylesGetContentStyle
          Width = 95
        end
        object tvEdgeBandingReceivedDate: TcxGridDBColumn
          Caption = 'EdgeBanding Received Date'
          DataBinding.FieldName = 'Received_Date'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = 'mm/dd/yy'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvEdgeBandingComments: TcxGridDBColumn
          Caption = 'Comment'
          DataBinding.FieldName = 'Comments'
          HeaderAlignmentHorz = taCenter
          Width = 200
        end
        object tvEdgeBandingRoomCabNo: TcxGridDBColumn
          Caption = 'Room/Cab#'
          DataBinding.FieldName = 'RoomCabNo'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 81
        end
        object tvEdgeBandingQuantityReceiced: TcxGridDBColumn
          Caption = 'Qty Rec.'
          DataBinding.FieldName = 'QuantityReceiced'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0'
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 50
        end
        object tvEdgeBandingWhatEverThisIs: TcxGridDBColumn
          Caption = '0'
          DataBinding.FieldName = 'WhatEverThisIs'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Styles.Header = dmEdgeBandingItemsToGet.styGreen
          Width = 63
        end
        object tvEdgeBandingPercComplete: TcxGridDBColumn
          Caption = '100%'
          DataBinding.FieldName = 'PercComplete'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 53
        end
        object tvEdgeBandingLocationCode: TcxGridDBColumn
          Caption = 'Location'
          DataBinding.FieldName = 'LocationCode'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 64
        end
        object tvEdgeBandingReceivedLocationCode: TcxGridDBColumn
          Caption = 'Scan In Location'
          DataBinding.FieldName = 'ReceivedLocationCode'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvEdgeBandingReceivedDateTime: TcxGridDBColumn
          Caption = 'Scan In Date/Time'
          DataBinding.FieldName = 'ReceivedDateTime'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 88
        end
        object tvEdgeBandingReceivedQty: TcxGridDBColumn
          Caption = 'Scan In Qty'
          DataBinding.FieldName = 'ReceivedQty'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;-,0'
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvEdgeBandingGetLocationCode: TcxGridDBColumn
          Caption = 'Scan Out Location'
          DataBinding.FieldName = 'GetLocationCode'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvEdgeBandingGetDateTime: TcxGridDBColumn
          Caption = 'Scan Out Date/Time'
          DataBinding.FieldName = 'GetDateTime'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 88
        end
        object tvEdgeBandingGetQty: TcxGridDBColumn
          Caption = 'Scan Out Qty'
          DataBinding.FieldName = 'GetQty'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DecimalPlaces = 0
          Properties.DisplayFormat = ',0;-,0'
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvEdgeBandingWONum: TcxGridDBColumn
          Caption = 'WO#'
          DataBinding.FieldName = 'WONum'
          HeaderAlignmentHorz = taCenter
          Width = 55
        end
        object tvEdgeBandingSchedule: TcxGridDBColumn
          DataBinding.FieldName = 'Schedule'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          GroupIndex = 0
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
      end
      object lvEdgeBanding: TcxGridLevel
        GridView = tvEdgeBanding
      end
    end
  end
  object dsEdgeBandingReport: TDataSource
    DataSet = qryEdgeBandingFinal
    Left = 80
    Top = 268
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link3
    Version = 0
    Left = 81
    Top = 153
    PixelsPerInch = 96
    object dxComponentPrinter1Link3: TdxCompositionReportLink
      Active = True
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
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
      ReportDocument.CreationDate = 45741.439664201390000000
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
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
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
      ReportDocument.CreationDate = 45741.439664155090000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
      HiddenComponents = {}
      ExcludedComponents = {}
      AggregatedReportLinks = {}
    end
    object dxCPGrid: TdxGridReportLink
      Active = True
      Component = grdEdgeBanding
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45741.439664201390000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 232
    Top = 224
  end
  object qryEdgeBandingFinal: TFDQuery
    Connection = dmEdgeBandingItemsToGet.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT DISTINCT MTQ.JobID'
      #9',MTQ.Schedule'
      #9',MRL.Sort_Dept'
      #9',JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      
        #9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10))' +
        ' ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumPa' +
        'rt'
      #9',JD.Mfg_Start'
      #9',JD.Committed_Delivery_Date'
      #9',M.ID AS EdgeBandingNum'
      #9',M.wonum AS WONum'
      #9',MI.ID AS BarCode'
      #9',MI.PartNum'
      #9',MI.PartDescription'
      #9',MI.Qty'
      #9',MI.UOM'
      #9',MI.Received_Date'
      #9',MT.Description AS MaterialClass'
      #9',MI.Department'
      #9',MI.MaterialClassID'
      #9',L.LocationCode'
      #9',PT.LocationCode AS ReceivedLocationCode'
      #9',PT.Qty AS ReceivedQty'
      #9',PT.LoggedDate AS ReceivedDateTime'
      #9',GT.LocationCode AS GetLocationCode'
      #9',GT.Qty AS GetQty'
      #9',GT.LoggedDate AS GetDateTime'
      'FROM Manuf_Task_Quantities MTQ '
      
        #9'INNER JOIN Manuf_Reference_Labor MRL ON MTQ.Task_ID = MRL.Labor' +
        'ID AND MRL.Task_Group IN ('#39'02B - Edgeteq S-500 #2'#39')'
      #9'INNER JOIN PCJobData JD ON JD.ID = MTQ.JobID'
      #9'INNER JOIN MTO M ON M.JobID = MTQ.JobID'
      
        #9'INNER JOIN MTO_Orders MI ON MI.MTO_ID = M.ID AND MI.Parts_Cance' +
        'lledDate IS NULL'
      #9'LEFT OUTER JOIN EdgeBandingLocation L ON L.ItemID = MI.ID'
      
        #9'LEFT OUTER JOIN MTO_Material_Class MT ON MT.ID = MI.MaterialCla' +
        'ssID'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT ItemID'
      #9#9#9',LocationCode'
      #9#9#9',SUM(Qty) AS Qty'
      #9#9#9',MAX(LoggedDate) AS LoggedDate'
      #9#9'FROM EdgeBandingLocationAudit'
      #9#9'WHERE PutGetMove IN ('#39'Put'#39','#39'Move In'#39')'
      #9#9'GROUP BY ItemID'
      
        #9#9#9',LocationCode) PT ON PT.ItemID = MI.ID AND PT.LocationCode = ' +
        'L.LocationCode'
      #9'LEFT OUTER JOIN'
      #9#9'(SELECT ItemID'
      #9#9#9',LocationCode'
      #9#9#9',SUM(Qty) AS Qty'
      #9#9#9',MAX(LoggedDate) AS LoggedDate'
      #9#9'FROM EdgeBandingLocationAudit'
      #9#9'WHERE PutGetMove IN  ('#39'Get'#39','#39'Move Out'#39')'
      #9#9'GROUP BY ItemID'
      
        #9#9#9',LocationCode) GT ON GT.ItemID = MI.ID AND GT.LocationCode = ' +
        'L.LocationCode'
      
        'WHERE MTQ.Schedule IN ('#39'(00) Today'#39','#39'(01) Tomorrow'#39') AND MRL.Sor' +
        't_Dept = '#39'02 - Milling'#39
      #9'AND MI.MaterialClassID = 1'
      '')
    Left = 80
    Top = 209
  end
  object qryEdgeBandingStorage: TFDQuery
    Connection = dmEdgeBandingItemsToGet.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @REDDATE DATETIME'
      'SET @REDDATE = (SELECT TOP(1) CalendarDays '
      #9#9' FROM CALENDAR '
      
        #9#9' WHERE CONVERT(VARCHAR(10),CalendarDays,120) >= CONVERT(VARCHA' +
        'R(10),DATEADD(dd,1,GETDATE()),120) AND OfficeWorkdays = '#39'Workday' +
        #39')'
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
      #9',M.ID AS EdgeBandingNum'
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
      'FROM PCJobData JD'
      #9'INNER JOIN EdgeBanding M ON M.JobID = JD.ID'
      
        #9'INNER JOIN EdgeBanding_Orders MI ON MI.EdgeBanding_ID = M.ID AN' +
        'D MI.Parts_CancelledDate IS NULL'
      #9'LEFT OUTER JOIN EdgeBanding_Location L ON L.ItemID = MI.ID'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT ItemID'
      #9#9#9',LocationCode'
      #9#9#9',SUM(Qty) AS Qty'
      #9#9#9',MAX(LoggedDate) AS LoggedDate'
      #9#9'FROM EdgeBanding_Location_Audit'
      #9#9'WHERE PutGetMove IN ('#39'Put'#39','#39'Move In'#39')'
      #9#9'GROUP BY ItemID'
      
        #9#9#9',LocationCode) PT ON PT.ItemID = MI.ID AND PT.LocationCode = ' +
        'L.LocationCode'
      #9'LEFT OUTER JOIN'
      #9#9'(SELECT ItemID'
      #9#9#9',LocationCode'
      #9#9#9',SUM(Qty) AS Qty'
      #9#9#9',MAX(LoggedDate) AS LoggedDate'
      #9#9'FROM EdgeBanding_Location_Audit'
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
      
        #9'AND CONVERT(VARCHAR(10),JD.Committed_Delivery_Date,120) =  @RED' +
        'DATE'
      #9'AND GT.LoggedDate IS NULL')
    Left = 232
    Top = 169
  end
end
