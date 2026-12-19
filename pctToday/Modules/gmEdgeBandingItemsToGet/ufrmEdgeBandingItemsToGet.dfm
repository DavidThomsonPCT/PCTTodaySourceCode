inherited frmEdgeBandingItemsToGet: TfrmEdgeBandingItemsToGet
  Left = 2104
  Top = 53
  Caption = 'Edge Banding Items'
  ClientHeight = 659
  ClientWidth = 1285
  Menu = MainMenu1
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1303
  ExplicitHeight = 720
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 640
    Width = 1285
    ExplicitTop = 640
    ExplicitWidth = 1285
  end
  object grdItems: TcxGrid [1]
    Left = 0
    Top = 41
    Width = 1285
    Height = 599
    Align = alClient
    TabOrder = 1
    object tvItems: TcxGridDBTableView
      PopupMenu = PopupMenu1
      FindPanel.Behavior = fcbFilter
      FindPanel.DisplayMode = fpdmAlways
      FindPanel.Location = fplGroupByBox
      OnEditing = tvItemsEditing
      DataController.DataSource = dsItems
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvItemsID
        end
        item
          Format = ',0.00;-0.00'
          Kind = skSum
          Position = spFooter
          Column = tvItemsAllocatedQty
        end
        item
          Format = ',0.00;-0.00'
          Kind = skSum
          Position = spFooter
          Column = tvItemsGetQty
        end
        item
          Format = ',0.00;-0.00'
          Kind = skSum
          Position = spFooter
          Column = tvItemsReceivedQty
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvItemsID
        end
        item
          Format = ',0.00;-0.00'
          Kind = skSum
          Column = tvItemsAllocatedQty
        end
        item
          Format = ',0.00;-0.00'
          Kind = skSum
          Column = tvItemsGetQty
        end
        item
          Format = ',0.00;-0.00'
          Kind = skSum
          Column = tvItemsReceivedQty
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmEdgeBandingItemsToGet.styOdd
      OnCustomDrawColumnHeader = tvItemsCustomDrawColumnHeader
      object tvItemsID: TcxGridDBColumn
        Caption = 'BarCode'
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvItemsJobID: TcxGridDBColumn
        Caption = 'MTO JobID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvItemsJobNumPart: TcxGridDBColumn
        Caption = 'MTO Job #'
        DataBinding.FieldName = 'JobNumPart'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvItemsPartNum: TcxGridDBColumn
        Caption = 'MTO Part #'
        DataBinding.FieldName = 'PartNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvItemsAllocated: TcxGridDBColumn
        DataBinding.FieldName = 'Allocated'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 62
      end
      object tvItemsAllocationType: TcxGridDBColumn
        Caption = 'Allocation Type'
        DataBinding.FieldName = 'AllocationType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvItemsPartDescription: TcxGridDBColumn
        Caption = 'Part Description'
        DataBinding.FieldName = 'PartDescription'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
      object tvItemsLocationSKU: TcxGridDBColumn
        Caption = 'Location Part #'
        DataBinding.FieldName = 'LocationSKU'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvItemsAllocatedJobNum: TcxGridDBColumn
        Caption = 'Allocated Job #'
        DataBinding.FieldName = 'AllocatedJobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvItemsAllocatedSKU: TcxGridDBColumn
        Caption = 'Allocated SKU'
        DataBinding.FieldName = 'AllocatedSKU'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvItemsAllocatedQty: TcxGridDBColumn
        Caption = 'Allocated Qty'
        DataBinding.FieldName = 'AllocatedQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvItemsNetQty: TcxGridDBColumn
        Caption = 'Net Qty'
        DataBinding.ValueType = 'Float'
        DataBinding.Expression = #1'[Scan In Qty]+[Scan Out Qty]'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = ',0.00;-,0.00'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvItemsReceivedLocationCode: TcxGridDBColumn
        Caption = 'Scan In Location'
        DataBinding.FieldName = 'ReceivedLocationCode'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvItemsReceivedDateTime: TcxGridDBColumn
        Caption = 'Scan In Date'
        DataBinding.FieldName = 'ReceivedDateTime'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvItemsReceivedQty: TcxGridDBColumn
        Caption = 'Scan In Qty'
        DataBinding.FieldName = 'ReceivedQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvItemsGetLocationCode: TcxGridDBColumn
        Caption = 'Scan Out Location'
        DataBinding.FieldName = 'GetLocationCode'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 70
      end
      object tvItemsGetQty: TcxGridDBColumn
        Caption = 'Scan Out Qty'
        DataBinding.FieldName = 'GetQty'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;-,0.00'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvItemsGetDateTime: TcxGridDBColumn
        Caption = 'Scan Out Date'
        DataBinding.FieldName = 'GetDateTime'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
    end
    object lvItems: TcxGridLevel
      Caption = 'EdgeBanding Inventory'
      GridView = tvItems
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 1285
    Height = 41
    Align = alTop
    TabOrder = 2
    DesignSize = (
      1285
      41)
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 336
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmEdgeBandingItemsToGet.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdItems
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdItems
      end
      object ToolButton1: TToolButton
        Left = 78
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 86
        Top = 0
        Hint = 'Print'
        Caption = 'Print'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPreview: TPCTPrintPreview
        Left = 125
        Top = 0
        Hint = 'Print Preview'
        Caption = 'Print Preview'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPageSetup: TPCTPageSetup
        Left = 164
        Top = 0
        Hint = 'Page Setup'
        Caption = 'Page Setup'
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton3: TToolButton
        Left = 203
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 211
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdItems
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdItems
      end
      object ToolButton2: TToolButton
        Left = 289
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 6
        Style = tbsSeparator
      end
      object btnExcel: TToolButton
        Left = 297
        Top = 0
        Caption = 'Export to Excel'
        ImageIndex = 11
        OnClick = btnExcelClick
      end
    end
    object btnMilling: TButton
      Left = 464
      Top = 9
      Width = 130
      Height = 25
      Caption = 'Print Daily List Milling'
      TabOrder = 1
      OnClick = btnMillingClick
    end
    object btnPrintBarcodeLabels: TButton
      Left = 1135
      Top = 9
      Width = 130
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Print Grid Barcodes'
      TabOrder = 2
      OnClick = btnPrintBarcodeLabelsClick
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 402
    Top = 28
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 431
    Top = 28
  end
  inherited tmrCheckUpdate: TTimer
    Left = 374
    Top = 28
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 459
    Top = 28
  end
  object dsItems: TDataSource
    DataSet = qryItems
    Left = 128
    Top = 296
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 80
    Top = 104
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 488
    Top = 28
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdItems
      PrinterPage.DMPaper = 1
      PrinterPage.Footer = 200
      PrinterPage.GrayShading = True
      PrinterPage.Header = 200
      PrinterPage.Margins.Bottom = 500
      PrinterPage.Margins.Left = 500
      PrinterPage.Margins.Right = 500
      PrinterPage.Margins.Top = 500
      PrinterPage.Orientation = poLandscape
      PrinterPage.PageFooter.CenterTitle.Strings = (
        '[Date & Time Printed]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Perint P F Ls')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45741.288612719910000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel File|*.xls|All Files|*.*'
    Left = 80
    Top = 160
  end
  object qryItems: TFDQuery
    Connection = dmEdgeBandingItemsToGet.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    SQL.Strings = (
      'SELECT MO.ID'
      #9',M.JobID'
      
        #9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10))' +
        ' ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumPa' +
        'rt'
      #9',MO.PartNum'
      #9',MO.PartDescription'
      #9',L.SKU AS LocationSKU'
      
        #9',CASE WHEN LEN(AJD.Part) = 0 THEN CAST(AJD.JobNum AS VARCHAR(10' +
        ')) ELSE CAST(AJD.JobNum AS VARCHAR(10))+'#39'-'#39'+AJD.Part END AS Allo' +
        'catedJobNum'
      #9',A.SKU AS AllocatedSKU'
      #9',A.Qty AS AllocatedQty'
      #9',PT.LocationCode AS ReceivedLocationCode'
      #9',PT.Qty AS ReceivedQty'
      #9',PT.LoggedDate AS ReceivedDateTime'
      #9',GT.LocationCode AS GetLocationCode'
      #9',GT.Qty AS GetQty'
      #9',GT.LoggedDate AS GetDateTime'
      #9',CASE '
      #9#9'WHEN A.JobID IS NULL THEN '#39'Stock'#39' ELSE '#39'Allocated '#39'+'
      
        #9#9' CASE WHEN LEN(AJD.Part) = 0 THEN CAST(AJD.JobNum AS VARCHAR(1' +
        '0)) ELSE CAST(AJD.JobNum AS VARCHAR(10))+'#39'-'#39'+AJD.Part END '
      #9' END AS AllocationType'
      #9',MO.PONum'
      #9',MO.Expected_Date'
      #9',MO.Qty'
      #9',MO.Room_Cabinets'
      
        #9',CASE WHEN LEN(M.woNum) = 0 THEN '#39#39' ELSE '#39'WO#:'#39'+M.wonum END AS ' +
        'prtWONum   '
      
        ' '#9',CASE WHEN JD.Shipped IS NOT NULL THEN '#39'No'#39' ELSE '#39'Yes'#39' END AS ' +
        'Allocated'
      'FROM MTO_Orders MO'
      #9'INNER JOIN MTO M ON M.ID = MO.MTO_ID'
      
        #9'INNER JOIN (SELECT ID, JobNum, Part, Shipped FROM PCJobData) JD' +
        ' ON JD.ID = M.JobID'
      #9'LEFT OUTER JOIN EdgeBandingLocation L ON L.ItemID = MO.ID'
      
        #9'LEFT OUTER JOIN EdgeBandingAllocation A ON A.ItemID = MO.ID AND' +
        ' A.JobID = M.JobID'
      
        #9'LEFT OUTER JOIN (SELECT ID, JobNum, Part FROM PCJobData) AJD ON' +
        ' AJD.ID = A.JobID'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT ItemID'
      #9#9#9',LocationCode'
      #9#9#9',SUM(Qty) AS Qty'
      #9#9#9',MAX(LoggedDate) AS LoggedDate'
      #9#9'FROM EdgeBandingLocationAudit'
      #9#9'WHERE PutGetMove IN ('#39'Put'#39','#39'Move In'#39')'
      #9#9'GROUP BY ItemID'
      
        #9#9#9',LocationCode) PT ON PT.ItemID = MO.ID AND PT.LocationCode = ' +
        'L.LocationCode'
      #9'LEFT OUTER JOIN'
      #9#9'(SELECT ItemID'
      #9#9#9',LocationCode'
      #9#9#9',SUM(Qty) AS Qty'
      #9#9#9',MAX(LoggedDate) AS LoggedDate'
      #9#9'FROM EdgeBandingLocationAudit'
      #9#9'WHERE PutGetMove IN  ('#39'Get'#39','#39'Move Out'#39')'
      #9#9'GROUP BY ItemID'
      
        #9#9#9',LocationCode) GT ON GT.ItemID = MO.ID AND GT.LocationCode = ' +
        'L.LocationCode'
      'WHERE MO.MaterialClassID = 1 '
      ''
      '')
    Left = 64
    Top = 296
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdItems
    PopupMenus = <>
    Left = 80
    Top = 225
  end
  object MainMenu1: TMainMenu
    Left = 248
    Top = 224
    object Modules1: TMenuItem
      Caption = 'Modules'
      object NewEdgebandingItem1: TMenuItem
        Caption = 'New Edgebanding Item'
        OnClick = NewEdgebandingItem1Click
      end
    end
  end
  object mLabels: TdxMemData
    Indexes = <>
    SortOptions = []
    Left = 80
    Top = 377
    object mLabelsID: TIntegerField
      FieldName = 'ID'
    end
    object mLabelsPONum: TStringField
      FieldName = 'PONum'
    end
    object mLabelsExpected_Date: TDateTimeField
      FieldName = 'Expected_Date'
    end
    object mLabelsQty: TIntegerField
      FieldName = 'Qty'
    end
    object mLabelsJobNumPart: TStringField
      FieldName = 'JobNumPart'
    end
    object mLabelsPartNum: TStringField
      FieldName = 'PartNum'
      Size = 150
    end
    object mLabelsPartDescription: TStringField
      FieldName = 'PartDescription'
      Size = 150
    end
    object mLabelsprtWONum: TStringField
      FieldName = 'prtWONum'
      Size = 30
    end
    object mLabelsRoom_Cabinets: TStringField
      FieldName = 'Room_Cabinets'
      Size = 30
    end
  end
  object frxBarCodeObject1: TfrxBarCodeObject
    Left = 456
    Top = 225
  end
  object frxEdgeBandingLabels: TfrxReport
    Version = '2024.1.2'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Default'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 43486.629033159700000000
    ReportOptions.LastChange = 46115.301147986110000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'begin'
      ''
      'end.')
    Left = 456
    Top = 281
    Datasets = <
      item
        DataSet = frxLabels
        DataSetName = 'frxLabels'
      end>
    Variables = <>
    Style = <>
    Watermarks = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      PaperWidth = 101.600000000000000000
      PaperHeight = 16.002000000000000000
      PaperSize = 256
      RightMargin = 2.540000000000000000
      TopMargin = 2.540000000000000000
      Frame.Typ = []
      MirrorMode = []
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        FillGap.Top = 0
        FillGap.Left = 0
        FillGap.Bottom = 0
        FillGap.Right = 0
        Frame.Typ = []
        Height = 139.162204720000000000
        Top = 19.200000000000000000
        Width = 374.400241800000000000
        DataSet = frxLabels
        DataSetName = 'frxLabels'
        RowCount = 0
        object BarCode1: TfrxBarCodeView
          AllowVectorExport = True
          Left = 269.400000000000000000
          Top = -5.600000000000000000
          Width = 92.000000000000000000
          Height = 28.800000000000000000
          BarType = bcCode39
          Expression = '<frxLabels."ID">'
          Frame.Typ = []
          Rotation = 0
          ShowText = False
          TestLine = False
          Text = '12345'
          WideBarRatio = 2.000000000000000000
          Zoom = 1.000000000000000000
          ColorBar = clBlack
          BarcodeText.TextSettings.BarTextPos = btpBottom
          BarcodeText.SupSettings.BarTextPos = btpTop
        end
        object MTOOrdersPONum: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 69.320000000000000000
          Top = -6.000000000000000000
          Width = 67.200000000000000000
          Height = 14.400000000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxLabels
          DataSetName = 'frxLabels'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            ' [frxLabels."PONum"]')
          ParentFont = False
          WordWrap = False
        end
        object MTOOrdersExpected_Date: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 137.200000000000000000
          Top = -6.000000000000000000
          Width = 57.600000000000000000
          Height = 14.400000000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxLabels
          DataSetName = 'frxLabels'
          DisplayFormat.FormatStr = 'mm/dd/yy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxLabels."Expected_Date"]')
          ParentFont = False
        end
        object Line2: TfrxLineView
          AllowVectorExport = True
          Left = 137.000000000000000000
          Top = -6.000000000000000000
          Height = 14.400000000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 187.800000000000000000
          Top = -6.000000000000000000
          Width = 25.920000000000000000
          Height = 14.400000000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Memo.UTF8W = (
            'Qty:')
          ParentFont = False
        end
        object MTOOrdersPartNum: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 39.120000000000000000
          Top = 5.200000000000000000
          Width = 201.600000000000000000
          Height = 33.600000000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxLabels
          DataSetName = 'frxLabels'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -15
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxLabels."PartNum"]')
          ParentFont = False
          WordWrap = False
        end
        object MTOOrdersJobNumPart: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 2.720000000000000000
          Top = -6.000000000000000000
          Width = 57.600000000000000000
          Height = 14.400000000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxLabels
          DataSetName = 'frxLabels'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxLabels."JobNumPart"]')
          ParentFont = False
          WordWrap = False
        end
        object MTOOrdersPartDescription: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 0.720000000000000000
          Top = 27.400000000000000000
          Width = 256.025170000000000000
          Height = 14.400000000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxLabels
          DataSetName = 'frxLabels'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxLabels."PartDescription"]')
          ParentFont = False
          WordWrap = False
        end
        object Line1: TfrxLineView
          AllowVectorExport = True
          Left = 187.600000000000000000
          Top = -6.000000000000000000
          Height = 14.400000000000000000
          Color = clBlack
          Frame.Typ = [ftLeft]
        end
        object MTOOrdersRoom_Cabinets: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Top = 10.200000000000000000
          Width = 38.400000000000000000
          Height = 14.400000000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxLabels
          DataSetName = 'frxLabels'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxLabels."Room_Cabinets"]')
          ParentFont = False
        end
        object MTOOrdersQty: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 213.200000000000000000
          Top = -6.000000000000000000
          Width = 38.400000000000000000
          Height = 14.400000000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataSet = frxLabels
          DataSetName = 'frxLabels'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxLabels."Qty"]')
          ParentFont = False
        end
        object MemofrxLabelsID: TfrxMemoView
          IndexTag = 1
          AllowVectorExport = True
          Left = 288.800000000000000000
          Top = 25.800000000000000000
          Width = 96.000000000000000000
          Height = 19.200000000000000000
          ContentScaleOptions.Constraints.MaxIterationValue = 0
          ContentScaleOptions.Constraints.MinIterationValue = 0
          DataField = 'ID'
          DataSet = frxLabels
          DataSetName = 'frxLabels'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            '[frxLabels."ID"]')
          ParentFont = False
        end
      end
    end
  end
  object frxLabels: TfrxDBDataset
    UserName = 'frxLabels'
    CloseDataSource = False
    DataSource = dsLabels
    BCDToCurrency = False
    DataSetOptions = []
    Left = 456
    Top = 337
    FieldDefs = <
      item
        FieldName = 'RecId'
      end
      item
        FieldName = 'ID'
      end
      item
        FieldName = 'PONum'
        FieldType = fftString
        Size = 20
      end
      item
        FieldName = 'Expected_Date'
        FieldType = fftDateTime
      end
      item
        FieldName = 'Qty'
      end
      item
        FieldName = 'JobNumPart'
        FieldType = fftString
        Size = 20
      end
      item
        FieldName = 'PartNum'
        FieldType = fftString
        Size = 150
      end
      item
        FieldName = 'PartDescription'
        FieldType = fftString
        Size = 150
      end
      item
        FieldName = 'prtWONum'
        FieldType = fftString
        Size = 30
      end
      item
        FieldName = 'Room_Cabinets'
        FieldType = fftString
        Size = 30
      end>
  end
  object dsLabels: TDataSource
    DataSet = mLabels
    Left = 80
    Top = 440
  end
  object PopupMenu1: TPopupMenu
    Left = 680
    Top = 208
    object ViewallScans1: TMenuItem
      Caption = 'View All Scans'
      OnClick = ViewallScans1Click
    end
  end
end
