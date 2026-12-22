inherited frmPDSRevenueReport: TfrmPDSRevenueReport
  Left = 2104
  Top = 53
  Caption = 'PDS Revenue Report'
  ClientHeight = 779
  ClientWidth = 1502
  Position = poOwnerFormCenter
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 760
    Width = 1502
  end
  object grdReport: TcxGrid [1]
    Left = 0
    Top = 65
    Width = 1502
    Height = 695
    Align = alClient
    TabOrder = 1
    object tvReport: TcxGridDBTableView
      OnMouseDown = tvReportMouseDown
      OnEditing = tvReportEditing
      DataController.DataSource = dsReport
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'JobID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvReportJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportFinalizedAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportGrossProfit
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportTotalCost
        end
        item
          Format = ',0%;(,0%)'
          Kind = skAverage
          Position = spFooter
          Column = tvReportMargin
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvReportJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvReportFinalizedAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvReportGrossProfit
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvReportTotalCost
        end
        item
          Format = ',0%;(,0%)'
          Kind = skAverage
          Column = tvReportMargin
        end>
      DataController.Summary.OnAfterSummary = tvReportDataControllerSummaryAfterSummary
      DataController.OnCompare = tvReportDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmPDSRevenueReport.styOddRow
      OnCustomDrawColumnHeader = tvReportCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvReportCustomDrawGroupCell
      object tvReportJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReportJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReportPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvReportProductline: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'Productline'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvReportProductlineStylesGetContentStyle
        Width = 90
      end
      object tvReportContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvReportProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvReportJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvReportSales_Initial: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvReportDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportLotNumber: TcxGridDBColumn
        Caption = 'Lot #'
        DataBinding.FieldName = 'LotNumber'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportPlan: TcxGridDBColumn
        DataBinding.FieldName = 'Plan'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportFinalizedAmount: TcxGridDBColumn
        Caption = 'Finalized Amount'
        DataBinding.FieldName = 'FinalizedAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvReportTotalCost: TcxGridDBColumn
        Caption = 'Total Cost'
        DataBinding.FieldName = 'TotalCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvReportGrossProfit: TcxGridDBColumn
        Caption = 'Gross Profit'
        DataBinding.FieldName = 'GrossProfit'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvReportMargin: TcxGridDBColumn
        DataBinding.FieldName = 'Margin'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0%;(,0%)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportInstalledDate: TcxGridDBColumn
        Caption = 'Installed Date'
        DataBinding.FieldName = 'InstalledDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
    end
    object lvReport: TcxGridLevel
      GridView = tvReport
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 1502
    Height = 41
    Align = alTop
    TabOrder = 2
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 416
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmPDSRevenueReport.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdReport
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdReport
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
        GridLink = grdReport
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdReport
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
      object ToolButton4: TToolButton
        Left = 336
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 12
        Style = tbsSeparator
      end
      object btnDateRange: TToolButton
        Left = 344
        Top = 0
        Caption = 'btnDateRange'
        Enabled = False
        ImageIndex = 10
        OnClick = btnDateRangeClick
      end
    end
    object lblDateRange: TcxLabel
      Left = 441
      Top = 12
      Caption = 'Start Date: 1/1/2007 '
      ParentColor = False
      Style.Color = clBtnFace
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      Properties.Alignment.Vert = taVCenter
      TabOrder = 1
      AnchorY = 21
    end
  end
  object cxTabControl1: TcxTabControl [3]
    Left = 0
    Top = 41
    Width = 1502
    Height = 24
    Align = alTop
    TabOrder = 3
    Properties.CustomButtons.Buttons = <>
    Properties.TabIndex = 0
    Properties.Tabs.Strings = (
      'Current Week'
      'Last Week'
      'Date Range - By Week'
      'Date Range - By Month'
      'Date Range - By Quarter'
      'Date Range - By Year')
    OnChange = cxTabControl1Change
    ClientRectBottom = 24
    ClientRectRight = 1502
    ClientRectTop = 24
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 514
    Top = 596
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 551
    Top = 596
  end
  inherited tmrCheckUpdate: TTimer
    Left = 478
    Top = 596
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 587
    Top = 596
  end
  object dsReport: TDataSource
    DataSet = qryReport
    Left = 376
    Top = 304
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 656
    Top = 596
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 624
    Top = 596
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdReport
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
      ReportDocument.CreationDate = 45590.559822488420000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel File|*.xls|All Files|*.*'
    Left = 560
    Top = 264
  end
  object qryReport: TFDQuery
    Connection = dmPDSRevenueReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      ''
      'DECLARE @REVCOST TABLE (JobID INT'
      #9',ID INT'
      #9',FinalizedAmount MONEY'
      #9',ProductAmount MONEY'
      #9',SalesTax MONEY'
      #9',CalcSalesTax MONEY'
      #9',TaxRate FLOAT'
      #9',InstallAmount MONEY'
      #9',DiscountAmount MONEY'
      #9',POCost MONEY '
      #9',POProductCost MONEY'
      #9',POInstallCost MONEY'
      #9',POInstallCostIn MONEY'
      #9',POProduct INT'
      #9',POInstall INT'
      #9',POInstallIn INT'
      #9',CostDate DATETIME'
      #9',DateIssued DATETIME'
      #9',OrderCompleteDate DATETIME'
      #9',InstallCompleteDate DATETIME'
      #9',InstalledDate DATETIME'
      #9',Description VARCHAR(200)'
      #9',SalesRep VARCHAR(30)'
      #9',ProductLine VARCHAR(50)'
      #9',ProductLineID INT'
      #9',AccruedDate DATETIME)'
      ''
      '/* ---------------------------------------------------- */'
      '/* -----Sales------------------------------------------ */'
      '/* ---------------------------------------------------- */'
      
        'INSERT INTO @REVCOST (JobID,ID,FinalizedAmount,ProductAmount,Sal' +
        'esTax,CalcSalesTax,TaxRate,InstallAmount,DiscountAmount,OrderCom' +
        'pleteDate,InstallCompleteDate,InstalledDate,Description,SalesRep' +
        ',ProductLine,ProductLineID,AccruedDate)'
      'SELECT '
      #9' AJ.JobID'
      #9',AJ.ID AS CounterTopID'
      #9'--,AJ.Finalized_Amount'
      
        #9',ISNULL(AJ.Finalized_Amount,0) - ISNULL(AJ.DiscountAmount,0) AS' +
        ' Finalized_Amount'
      #9',AJ.ProductAmount'
      #9',AJ.SalesTaxAmount'
      
        #9',CASE WHEN TR.EstimatedCombinedRate IS NOT NULL THEN TR.Estimat' +
        'edCombinedRate * AJ.ProductAmount END AS CalcSalesTax'
      #9',TR.EstimatedCombinedRate'
      #9',AJ.InstallAmount'
      #9',AJ.DiscountAmount'
      #9',AJ.OrderComplete_Date AS OrderCompleteDate'
      #9',AJ.DeliveryInstall_Complete AS InstallCompleteDate'
      #9',AJ.InstallInspected_Complete AS InstalledDate'
      #9',CAST(AJ.Description AS VARCHAR(200)) AS Description'
      #9',AJ.SalesRep'
      #9','#39'1 - Appliance'#39' AS ProductLine'
      #9',2 AS ProductLineID'
      #9',AJ.InstallInspected_Complete AS AccruedDate'
      'FROM Appliance_Jobs AJ'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = AJ.JobID'
      #9'OUTER APPLY ('
      #9#9'SELECT TOP 1 EstimatedCombinedRate'
      #9#9'FROM TaxRates t'
      #9#9'WHERE t.ZipCode = LEFT(CTL.Zip,5)'
      
        #9#9'  AND CAST(t.ImportedDate AS DATE) <= CAST(AJ.DeliveryInstall_' +
        'Complete AS DATE)'
      #9#9'ORDER BY t.ImportedDate DESC'
      #9') TR'#9
      
        'WHERE CAST(AJ.InstallInspected_Complete AS DATE) BETWEEN CAST(@S' +
        'TARTDATE AS DATE) AND CAST(@ENDDATE AS DATE)'
      ''
      
        'INSERT INTO @REVCOST (JobID,ID,FinalizedAmount,ProductAmount,Sal' +
        'esTax,CalcSalesTax,TaxRate,InstallAmount,DiscountAmount,OrderCom' +
        'pleteDate,InstallCompleteDate,InstalledDate,Description,SalesRep' +
        ',ProductLine,ProductLineID,AccruedDate)'
      'SELECT '
      #9' JobID'
      #9',ID AS CounterTopID'
      '    ,Finalized_Amount'
      #9',ProductAmount'
      #9',0'
      #9',0'
      #9',0'
      '    ,InstallAmount'
      #9',DiscountAmount'
      #9',OrderComplete_Date AS OrderCompleteDate'
      #9',DeliveryInstall_Complete AS InstallCompleteDate'
      #9',InstallInspected_Complete AS InstalledDate'
      #9',CAST(Description AS VARCHAR(200)) AS Description'
      #9',SalesRep'
      #9','#39'2 - Solid Surface'#39' AS ProductLine'
      #9',3 AS ProductLineID'
      #9',InstallInspected_Complete AS AccruedDate'
      'FROM CounterTop_Jobs'
      
        'WHERE CAST(InstallInspected_Complete AS DATE) BETWEEN CAST(@STAR' +
        'TDATE AS DATE) AND CAST(@ENDDATE AS DATE)'
      ''
      
        'INSERT INTO @REVCOST (JobID,ID,FinalizedAmount,ProductAmount,Sal' +
        'esTax,CalcSalesTax,TaxRate,InstallAmount,DiscountAmount,OrderCom' +
        'pleteDate,InstallCompleteDate,InstalledDate,Description,SalesRep' +
        ',ProductLine,ProductLineID,AccruedDate)'
      'SELECT '
      #9' JobID'
      #9',ID AS TileID'
      '    ,Finalized_Amount'
      #9',ProductAmount'
      #9',0'
      #9',0'
      #9',0'
      '    ,InstallAmount'
      #9',DiscountAmount'
      #9',OrderComplete_Date AS OrderCompleteDate'
      #9',DeliveryInstall_Complete AS InstallCompleteDate'
      #9',InstallInspected_Complete AS InstalledDate'
      #9',CAST(Description AS VARCHAR(200)) AS Description'
      #9',SalesRep'
      #9','#39'3 - Tile'#39' AS ProductLine'
      #9',5 AS ProductLineID'
      #9',InstallInspected_Complete AS AccruedDate'
      'FROM Tile_Jobs'
      
        'WHERE CAST(InstallInspected_Complete AS DATE) BETWEEN CAST(@STAR' +
        'TDATE AS DATE) AND CAST(@ENDDATE AS DATE)'
      ''
      
        'INSERT INTO @REVCOST (JobID,ID,FinalizedAmount,ProductAmount,Sal' +
        'esTax,CalcSalesTax,TaxRate,InstallAmount,DiscountAmount,OrderCom' +
        'pleteDate,InstallCompleteDate,InstalledDate,Description,SalesRep' +
        ',ProductLine,ProductLineID,AccruedDate)'
      'SELECT '
      #9' JobID'
      #9',ID AS WoodID'
      '    ,Finalized_Amount'
      #9',ProductAmount'
      #9',0'
      #9',0'
      #9',0'
      '    ,InstallAmount'
      #9',DiscountAmount'
      #9',OrderComplete_Date AS OrderCompleteDate'
      #9',DeliveryInstall_Complete AS InstallCompleteDate'
      #9',InstallInspected_Complete AS InstalledDate'
      #9',CAST(Description AS VARCHAR(200)) AS Description'
      #9',SalesRep'
      #9','#39'4 - Wood'#39' AS ProductLine'
      #9',6 AS ProductLineID'
      #9',InstallInspected_Complete AS AccruedDate'
      'FROM Wood_Jobs'
      
        'WHERE CAST(InstallInspected_Complete AS DATE) BETWEEN CAST(@STAR' +
        'TDATE AS DATE) AND CAST(@ENDDATE AS DATE)'
      ''
      
        'INSERT INTO @REVCOST (JobID,ID,FinalizedAmount,ProductAmount,Sal' +
        'esTax,CalcSalesTax,TaxRate,InstallAmount,DiscountAmount,OrderCom' +
        'pleteDate,InstallCompleteDate,InstalledDate,Description,SalesRep' +
        ',ProductLine,ProductLineID,AccruedDate)'
      'SELECT '
      #9' JobID'
      #9',ID AS CarpetID'
      '    ,Finalized_Amount'
      #9',ProductAmount'
      #9',0'
      #9',0'
      #9',0'
      '    ,InstallAmount'
      #9',DiscountAmount'
      #9',OrderComplete_Date AS OrderCompleteDate'
      #9',DeliveryInstall_Complete AS InstallCompleteDate'
      #9',InstallInspected_Complete AS InstalledDate'
      #9',CAST(Description AS VARCHAR(200)) AS Description'
      #9',SalesRep'
      #9','#39'5 - Carpet'#39' AS ProductLine'
      #9',7 AS ProductLineID'
      #9',InstallInspected_Complete AS AccruedDate'
      'FROM Carpet_Jobs'
      
        'WHERE CAST(InstallInspected_Complete AS DATE) BETWEEN CAST(@STAR' +
        'TDATE AS DATE) AND CAST(@ENDDATE AS DATE)'
      ''
      
        'INSERT INTO @REVCOST (JobID,ID,FinalizedAmount,ProductAmount,Sal' +
        'esTax,CalcSalesTax,InstallAmount,TaxRate,DiscountAmount,OrderCom' +
        'pleteDate,InstallCompleteDate,InstalledDate,Description,SalesRep' +
        ',ProductLine,ProductLineID,AccruedDate)'
      'SELECT '
      #9' WJ.JobID'
      #9',WJ.ID AS WindowID'
      '    --,WJ.Finalized_Amount'
      
        #9',ISNULL(WJ.Finalized_Amount,0) - ISNULL(WJ.DiscountAmount,0) AS' +
        ' Finalized_Amount'
      #9',WJ.ProductAmount'
      #9',WJ.SalesTaxAmount'
      
        #9',CASE WHEN TR.EstimatedCombinedRate IS NOT NULL THEN TR.Estimat' +
        'edCombinedRate * WJ.ProductAmount END AS CalcSalesTax'
      #9',TR.EstimatedCombinedRate'
      '    ,WJ.InstallAmount'
      #9',WJ.DiscountAmount'
      #9',WJ.OrderComplete_Date AS OrderCompleteDate'
      #9',WJ.DeliveryInstall_Complete AS InstallCompleteDate'
      #9',WJ.InstallInspected_Complete AS InstalledDate'
      #9',CAST(WJ.Description AS VARCHAR(200)) AS Description'
      #9',WJ.SalesRep'
      #9','#39'7 - Window Covering'#39' AS ProductLine'
      #9',8 AS ProductLineID'
      #9',WJ.InstallInspected_Complete AS AccruedDate'
      'FROM Window_Jobs WJ'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = WJ.JobID'
      #9'OUTER APPLY ('
      #9#9'SELECT TOP 1 EstimatedCombinedRate'
      #9#9'FROM TaxRates t'
      #9#9'WHERE t.ZipCode = LEFT(CTL.Zip,5)'
      
        #9#9'  AND CAST(t.ImportedDate AS DATE) <= CAST(WJ.DeliveryInstall_' +
        'Complete AS DATE)'
      #9#9'ORDER BY t.ImportedDate DESC'
      #9') TR'
      
        'WHERE CAST(WJ.InstallInspected_Complete AS DATE) BETWEEN CAST(@S' +
        'TARTDATE AS DATE) AND CAST(@ENDDATE AS DATE)'
      ''
      
        'INSERT INTO @REVCOST (JobID,ID,FinalizedAmount,ProductAmount,Sal' +
        'esTax,CalcSalesTax,TaxRate,InstallAmount,DiscountAmount,OrderCom' +
        'pleteDate,InstallCompleteDate,InstalledDate,Description,SalesRep' +
        ',ProductLine,ProductLineID,AccruedDate)'
      'SELECT '
      #9' JobID'
      #9',ID AS DesignID'
      '    ,Finalized_Amount'
      #9',ProductAmount'
      #9',0'
      #9',0'
      #9',0'
      '    ,InstallAmount'
      #9',DiscountAmount'
      #9',OrderComplete_Date AS OrderCompleteDate'
      #9',DeliveryInstall_Complete AS InstallCompleteDate'
      #9',InstallInspected_Complete AS InstalledDate'
      #9',CAST(Description AS VARCHAR(200)) AS Description'
      #9',SalesRep'
      #9','#39'6 - Design Services'#39' AS ProductLine'
      #9',9 AS ProductLineID'
      #9',InstallInspected_Complete AS AccruedDate'
      'FROM Design_Jobs'
      
        'WHERE CAST(InstallInspected_Complete AS DATE) BETWEEN CAST(@STAR' +
        'TDATE AS DATE) AND CAST(@ENDDATE AS DATE)'
      ''
      '/* --------------------------------------------------- */'
      '/* -----Cost------------------------------------------ */'
      '/* --------------------------------------------------- */'
      
        'INSERT INTO @REVCOST (JobID,ID,POCost,POProductCost,POInstallCos' +
        't,POInstallCostIn,POProduct,POInstall,POInstallIn,CostDate,DateI' +
        'ssued,OrderCompleteDate,InstallCompleteDate,InstalledDate,Descri' +
        'ption,SalesRep,ProductLine,ProductLineID,AccruedDate,SalesTax,Ca' +
        'lcSalesTax,TaxRate)'
      'SELECT '
      #9'PO.JobID'
      #9',AJ.ID AS CounterTopID'
      #9',PO.Amount AS POCost '
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN PO.Amount END AS POProd' +
        'uctCost'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) <> 14' +
        '8 THEN PO.Amount END AS POInstallCost'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) = 148' +
        ' THEN PO.Amount END AS POInstallCostIn'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0  END AS POProd' +
        'uct'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) <> 14' +
        '8 THEN 1 ELSE 0 END AS POInstall'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) = 148' +
        ' THEN 1 ELSE 0 END AS POInstallIn'
      #9',CostDate'
      #9',Date_Issued'
      #9',OrderComplete_Date AS OrderCompleteDate'
      #9',DeliveryInstall_Complete AS InstallCompleteDate'
      #9',InstallInspected_Complete AS InstalledDate'
      #9',CAST(AJ.Description AS VARCHAR(200))'
      #9',SalesRep'
      #9','#39'1 - Appliance'#39' AS ProductLine'
      #9',2 AS ProductLineID'
      #9',CostDate AS AccruedDate'
      #9',0,0'
      #9',TR.EstimatedCombinedRate AS TaxRate'
      'FROM _MTO_PurchaseOrders PO'
      
        #9'INNER JOIN Appliance_Jobs AJ ON AJ.JobID = PO.JobID AND AJ.Inst' +
        'allInspected_Complete IS NOT NULL'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = AJ.JobID'
      #9'LEFT OUTER JOIN dbo.ProductWorkOrders WO ON WO.ID = PO.WOID'
      #9'OUTER APPLY ('
      #9#9'SELECT TOP 1 EstimatedCombinedRate'
      #9#9'FROM TaxRates t'
      #9#9'WHERE t.ZipCode = LEFT(CTL.Zip,5)'
      
        #9#9'  AND CAST(t.ImportedDate AS DATE) <= CAST(AJ.DeliveryInstall_' +
        'Complete AS DATE)'
      #9#9'ORDER BY t.ImportedDate DESC'
      #9') TR'
      
        'WHERE PO.ProductLineID = 2 AND PO.CancelledDate IS NULL AND ISNU' +
        'LL(WO.TypeID,0) <> 3'
      
        #9'AND CAST(InstallInspected_Complete AS DATE) BETWEEN CAST(@START' +
        'DATE AS DATE) AND CAST(@ENDDATE AS DATE)'
      ''
      
        'INSERT INTO @REVCOST (JobID,ID,POCost,POProductCost,POInstallCos' +
        't,POInstallCostIn,POProduct,POInstall,POInstallIn,CostDate,DateI' +
        'ssued,OrderCompleteDate,InstallCompleteDate,InstalledDate,Descri' +
        'ption,SalesRep,ProductLine,ProductLineID,AccruedDate,SalesTax,Ca' +
        'lcSalesTax,TaxRate)'
      'SELECT '
      #9'PO.JobID'
      #9',AJ.ID AS CounterTopID'
      #9',PO.Amount AS POCost '
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN PO.Amount END AS POProd' +
        'uctCost'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND VendorID <> 148  THEN PO' +
        '.Amount END AS POInstallCost'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND VendorID = 148  THEN PO.' +
        'Amount END AS POInstallCostIn'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0  END AS POProd' +
        'uct'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND VendorID <> 148 THEN 1 E' +
        'LSE 0 END AS POInstall'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND VendorID = 148 THEN 1 EL' +
        'SE 0 END AS POInstallIn'
      #9',CostDate'
      #9',Date_Issued'
      #9',OrderComplete_Date AS OrderCompleteDate'
      #9',DeliveryInstall_Complete AS InstallCompleteDate'
      #9',InstallInspected_Complete AS InstalledDate'
      #9',CAST(AJ.Description AS VARCHAR(200))'
      #9',SalesRep'
      #9','#39'2 - Solid Surface'#39' AS ProductLine'
      #9',3 AS ProductLineID'
      #9',CostDate AS AccruedDate'
      #9',0,0,0'
      'FROM _MTO_PurchaseOrders PO'
      
        #9'INNER JOIN CounterTop_Jobs AJ ON AJ.JobID = PO.JobID AND AJ.Ins' +
        'tallInspected_Complete IS NOT NULL'
      #9'LEFT OUTER JOIN dbo.ProductWorkOrders WO ON WO.ID = PO.WOID'
      
        'WHERE PO.ProductLineID = 3 AND PO.CancelledDate IS NULL AND ISNU' +
        'LL(WO.TypeID,0) <> 3'
      
        #9'AND CAST(InstallInspected_Complete AS DATE) BETWEEN CAST(@START' +
        'DATE AS DATE) AND CAST(@ENDDATE AS DATE)'
      ''
      
        'INSERT INTO @REVCOST (JobID,ID,POCost,POProductCost,POInstallCos' +
        't,POInstallCostIn,POProduct,POInstall,POInstallIn,CostDate,DateI' +
        'ssued,OrderCompleteDate,InstallCompleteDate,InstalledDate,Descri' +
        'ption,SalesRep,ProductLine,ProductLineID,AccruedDate,SalesTax,Ca' +
        'lcSalesTax,TaxRate)'
      'SELECT '
      #9'PO.JobID'
      #9',AJ.ID AS TileID'
      #9',PO.Amount AS POCost '
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN PO.Amount END AS POProd' +
        'uctCost'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) <> 14' +
        '8 THEN PO.Amount END AS POInstallCost'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) = 148' +
        ' THEN PO.Amount END AS POInstallCostIn'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0  END AS POProd' +
        'uct'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) <> 14' +
        '8 THEN 1 ELSE 0 END AS POInstall'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) = 148' +
        ' THEN 1 ELSE 0 END AS POInstallIn'
      #9',CostDate'
      #9',Date_Issued'
      #9',OrderComplete_Date AS OrderCompleteDate'
      #9',DeliveryInstall_Complete AS InstallCompleteDate'
      #9',InstallInspected_Complete AS InstalledDate'
      #9',CAST(AJ.Description AS VARCHAR(200))'
      #9',SalesRep'
      #9','#39'3 - Tile'#39' AS ProductLine'
      #9',5 AS ProductLineID'
      #9',CostDate AS AccruedDate'
      #9',0,0,0'
      'FROM _MTO_PurchaseOrders PO'
      
        #9'INNER JOIN Tile_Jobs AJ ON AJ.JobID = PO.JobID AND InstallInspe' +
        'cted_Complete IS NOT NULL'
      #9'LEFT OUTER JOIN dbo.ProductWorkOrders WO ON WO.ID = PO.WOID'
      
        'WHERE PO.ProductLineID = 5 AND PO.CancelledDate IS NULL AND ISNU' +
        'LL(WO.TypeID,0) <> 3'
      
        #9'AND CAST(InstallInspected_Complete AS DATE) BETWEEN CAST(@START' +
        'DATE AS DATE) AND CAST(@ENDDATE AS DATE)'
      ''
      
        'INSERT INTO @REVCOST (JobID,ID,POCost,POProductCost,POInstallCos' +
        't,POInstallCostIn,POProduct,POInstall,POInstallIn,CostDate,DateI' +
        'ssued,OrderCompleteDate,InstallCompleteDate,InstalledDate,Descri' +
        'ption,SalesRep,ProductLine,ProductLineID,AccruedDate,SalesTax,Ca' +
        'lcSalesTax,TaxRate)'
      'SELECT '
      #9'PO.JobID'
      #9',AJ.ID AS TileID'
      #9',PO.Amount AS POCost '
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN PO.Amount END AS POProd' +
        'uctCost'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) <> 14' +
        '8 THEN PO.Amount END AS POInstallCost'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) = 148' +
        ' THEN PO.Amount END AS POInstallCostIn'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0  END AS POProd' +
        'uct'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) <> 14' +
        '8 THEN 1 ELSE 0 END AS POInstall'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) = 148' +
        ' THEN 1 ELSE 0 END AS POInstallIn'
      #9',CostDate'
      #9',Date_Issued'
      #9',OrderComplete_Date AS OrderCompleteDate'
      #9',DeliveryInstall_Complete AS InstallCompleteDate'
      #9',InstallInspected_Complete AS InstalledDate'
      #9',CAST(AJ.Description AS VARCHAR(200))'
      #9',SalesRep'
      #9','#39'4 - Wood'#39' AS ProductLine'
      #9',6 AS ProductLineID'
      #9',CostDate AS AccruedDate'
      #9',0,0,0'
      'FROM _MTO_PurchaseOrders PO'
      
        #9'INNER JOIN Wood_Jobs AJ ON AJ.JobID = PO.JobID AND InstallInspe' +
        'cted_Complete IS NOT NULL'
      #9'LEFT OUTER JOIN dbo.ProductWorkOrders WO ON WO.ID = PO.WOID'
      
        'WHERE PO.ProductLineID = 6 AND PO.CancelledDate IS NULL AND ISNU' +
        'LL(WO.TypeID,0) <> 3'
      
        #9'AND CAST(InstallInspected_Complete AS DATE) BETWEEN CAST(@START' +
        'DATE AS DATE) AND CAST(@ENDDATE AS DATE)'
      ''
      
        'INSERT INTO @REVCOST (JobID,ID,POCost,POProductCost,POInstallCos' +
        't,POInstallCostIn,POProduct,POInstall,POInstallIn,CostDate,DateI' +
        'ssued,OrderCompleteDate,InstallCompleteDate,InstalledDate,Descri' +
        'ption,SalesRep,ProductLine,ProductLineID,AccruedDate,SalesTax,Ca' +
        'lcSalesTax,TaxRate)'
      'SELECT '
      #9'PO.JobID'
      #9',AJ.ID AS TileID'
      #9',PO.Amount AS POCost '
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN PO.Amount END AS POProd' +
        'uctCost'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) <> 14' +
        '8 THEN PO.Amount END AS POInstallCost'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) = 148' +
        ' THEN PO.Amount END AS POInstallCostIn'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0  END AS POProd' +
        'uct'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) <> 14' +
        '8 THEN 1 ELSE 0 END AS POInstall'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) = 148' +
        ' THEN 1 ELSE 0 END AS POInstallIn'
      #9',CostDate'
      #9',Date_Issued'
      #9',OrderComplete_Date AS OrderCompleteDate'
      #9',DeliveryInstall_Complete AS InstallCompleteDate'
      #9',InstallInspected_Complete AS InstalledDate'
      #9',CAST(AJ.Description AS VARCHAR(200))'
      #9',SalesRep'
      #9','#39'5 - Carpet'#39' AS ProductLine'
      #9',7 AS ProductLineID'
      #9',CostDate AS AccruedDate'
      #9',0,0,0'
      'FROM _MTO_PurchaseOrders PO'
      
        #9'INNER JOIN Carpet_Jobs AJ ON AJ.JobID = PO.JobID AND InstallIns' +
        'pected_Complete IS NOT NULL'
      #9'LEFT OUTER JOIN dbo.ProductWorkOrders WO ON WO.ID = PO.WOID'
      
        'WHERE PO.ProductLineID = 7 AND PO.CancelledDate IS NULL AND ISNU' +
        'LL(WO.TypeID,0) <> 3'
      
        #9'AND CAST(InstallInspected_Complete AS DATE) BETWEEN CAST(@START' +
        'DATE AS DATE) AND CAST(@ENDDATE AS DATE)'
      ''
      
        'INSERT INTO @REVCOST (JobID,ID,POCost,POProductCost,POInstallCos' +
        't,POInstallCostIn,POProduct,POInstall,POInstallIn,CostDate,DateI' +
        'ssued,OrderCompleteDate,InstallCompleteDate,InstalledDate,Descri' +
        'ption,SalesRep,ProductLine,ProductLineID,AccruedDate,SalesTax,Ca' +
        'lcSalesTax,TaxRate)'
      'SELECT '
      #9'PO.JobID'
      #9',AJ.ID AS ProductID'
      #9',PO.Amount AS POCost '
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN PO.Amount END AS POProd' +
        'uctCost'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) <> 14' +
        '8 THEN PO.Amount END AS POInstallCost'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) = 148' +
        ' THEN PO.Amount END AS POInstallCostIn'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0  END AS POProd' +
        'uct'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) <> 14' +
        '8 THEN 1 ELSE 0 END AS POInstall'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) = 148' +
        ' THEN 1 ELSE 0 END AS POInstallIn'
      #9',CostDate'
      #9',Date_Issued'
      #9',OrderComplete_Date AS OrderCompleteDate'
      #9',DeliveryInstall_Complete AS InstallCompleteDate'
      #9',InstallInspected_Complete AS InstalledDate'
      #9',CAST(AJ.Description AS VARCHAR(200))'
      #9',SalesRep'
      #9','#39'7 - Window Covering'#39' AS ProductLine'
      #9',8 AS ProductLineID'
      #9',CostDate AS AccruedDate'
      #9',0,0,0'
      'FROM _MTO_PurchaseOrders PO'
      
        #9'INNER JOIN Window_Jobs AJ ON AJ.JobID = PO.JobID AND InstallIns' +
        'pected_Complete IS NOT NULL'
      #9'LEFT OUTER JOIN dbo.ProductWorkOrders WO ON WO.ID = PO.WOID'
      
        'WHERE PO.ProductLineID = 8 AND PO.CancelledDate IS NULL AND ISNU' +
        'LL(WO.TypeID,0) <> 3'
      
        #9'AND CAST(InstallInspected_Complete AS DATE) BETWEEN CAST(@START' +
        'DATE AS DATE) AND CAST(@ENDDATE AS DATE)'
      ''
      
        'INSERT INTO @REVCOST (JobID,ID,POCost,POProductCost,POInstallCos' +
        't,POInstallCostIn,POProduct,POInstall,POInstallIn,CostDate,DateI' +
        'ssued,OrderCompleteDate,InstallCompleteDate,InstalledDate,Descri' +
        'ption,SalesRep,ProductLine,ProductLineID,AccruedDate,SalesTax,Ca' +
        'lcSalesTax,TaxRate)'
      'SELECT '
      #9'PO.JobID'
      #9',AJ.ID AS ProductID'
      #9',PO.Amount AS POCost '
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN PO.Amount END AS POProd' +
        'uctCost'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) <> 14' +
        '8 THEN PO.Amount END AS POInstallCost'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) = 148' +
        ' THEN PO.Amount END AS POInstallCostIn'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0  END AS POProd' +
        'uct'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) <> 14' +
        '8 THEN 1 ELSE 0 END AS POInstall'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) = 148' +
        ' THEN 1 ELSE 0 END AS POInstallIn'
      #9',CostDate'
      #9',Date_Issued'
      #9',OrderComplete_Date AS OrderCompleteDate'
      #9',DeliveryInstall_Complete AS InstallCompleteDate'
      #9',InstallInspected_Complete AS InstalledDate'
      #9',CAST(AJ.Description AS VARCHAR(200))'
      #9',SalesRep'
      #9','#39'6 - Design Services'#39' AS ProductLine'
      #9',9 AS ProductLineID'
      #9',CostDate AS AccruedDate'
      #9',0,0,0'
      'FROM _MTO_PurchaseOrders PO'
      
        #9'INNER JOIN Design_Jobs AJ ON AJ.JobID = PO.JobID AND InstallIns' +
        'pected_Complete IS NOT NULL'
      #9'LEFT OUTER JOIN dbo.ProductWorkOrders WO ON WO.ID = PO.WOID'
      
        'WHERE PO.ProductLineID = 9 AND PO.CancelledDate IS NULL AND ISNU' +
        'LL(WO.TypeID,0) <> 3'
      
        #9'AND CAST(InstallInspected_Complete AS DATE) BETWEEN CAST(@START' +
        'DATE AS DATE) AND CAST(@ENDDATE AS DATE)'
      ''
      'SELECT'
      #9' JD.ID AS JobID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Contractor'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',JD.CustomProduction AS Department'
      #9',JD.Lot_Num AS LotNumber'
      #9',PP.[Plan]'
      #9',JD.Sales_Initial AS CabSalesRep'
      #9',RC.ID'
      #9',RC.ProductLine'
      #9',P.ProjectName'
      #9',RC.InstalledDate'
      #9',SUM(RC.FinalizedAmount) AS FinalizedAmount'
      
        #9',SUM((ISNULL(RC.POProductCost,0) + ISNULL(RC.POInstallCost,0) +' +
        ' ISNULL(RC.DiscountAmount,0))) AS TotalCost'
      ''
      #9',SUM(RC.FinalizedAmount) '
      
        #9' - SUM((ISNULL(RC.POProductCost,0) + ISNULL(RC.POInstallCost,0)' +
        ' + ISNULL(RC.DiscountAmount,0))) AS GrossProfit'
      #9
      #9'--,CASE '
      #9'--'#9'WHEN SUM(RC.FinalizedAmount) '
      
        #9'--'#9#9#9'- SUM((ISNULL(RC.POProductCost,0) + ISNULL(RC.POInstallCos' +
        't,0) + ISNULL(RC.DiscountAmount,0))) = 0 THEN NULL '
      #9'--'#9'ELSE'
      
        #9'--'#9'(SUM((ISNULL(RC.POProductCost,0) + ISNULL(RC.POInstallCost,0' +
        ') + ISNULL(RC.DiscountAmount,0)))'
      #9'--'#9#9'/ (SUM(RC.FinalizedAmount) '
      
        #9'--'#9#9#9'- SUM((ISNULL(RC.POProductCost,0) + ISNULL(RC.POInstallCos' +
        't,0) + ISNULL(RC.DiscountAmount,0))))) * 100'
      #9'-- END AS Margin'
      ''
      #9',CASE WHEN SUM(RC.FinalizedAmount) = 0 THEN NULL'
      
        #9'ELSE (SUM(RC.FinalizedAmount) - SUM((ISNULL(RC.POProductCost,0)' +
        ' + ISNULL(RC.POInstallCost,0) + ISNULL(RC.DiscountAmount,0))))/ ' +
        '(SUM(RC.FinalizedAmount)) * 100 END AS Margin'
      ''
      'FROM @REVCOST RC'
      #9'INNER JOIN PCJobData JD On JD.ID = RC.JobID'
      #9'LEFT OUTER JOIN PCProductionData PD ON PD.JobID = JD.ID'
      
        #9'LEFT OUTER JOIN (SELECT ID, Name FROM Contractor) C ON C.ID = J' +
        'D.ContractorID'
      #9'LEFT OUTER JOIN ProjectPlans PP ON PP.ID = PD.PlanID'
      #9'LEFT OUTER JOIN ProductProjects P ON P.ID = JD.ProjectID'
      'GROUP BY'
      #9' JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Contractor'
      #9',JD.Job_Name'
      #9',JD.Job_Location'
      #9',JD.CustomProduction'
      #9',JD.Lot_Num'
      #9',PP.[Plan]'
      #9',JD.Sales_Initial'
      #9',RC.ID'
      #9',RC.ProductLine'
      #9',P.ProjectName'
      #9',RC.InstalledDate'
      '')
    Left = 344
    Top = 304
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45839d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45869d
      end>
  end
  object pmPeriod: TPopupMenu
    Left = 360
    Top = 242
    object GroupByDayMeet: TMenuItem
      Caption = 'Group By Day'
      Checked = True
      OnClick = GroupByDayMeetClick
    end
    object GroupByWeekMeet: TMenuItem
      Caption = 'Group By Week'
      ImageIndex = 9
      OnClick = GroupByWeekMeetClick
    end
    object GroupByMonthMeet: TMenuItem
      Caption = 'Group By Month'
      ImageIndex = 10
      OnClick = GroupByMonthMeetClick
    end
    object GroupByQuarterMeet: TMenuItem
      Caption = 'Group By Quarter'
      ImageIndex = 11
      OnClick = GroupByQuarterMeetClick
    end
    object GroupYearMeet: TMenuItem
      Caption = 'Group By Year'
      ImageIndex = 11
      OnClick = GroupYearMeetClick
    end
    object MenuItem1: TMenuItem
      Caption = '-'
    end
    object Clear1: TMenuItem
      Caption = 'Clear'
      OnClick = Clear1Click
    end
  end
  object imgSortGlyphs: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 12583272
    ImageInfo = <
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000000000000000000000000000000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          00000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF000000
          0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF00000000000000
          000000000000FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF0000000000FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00000000000000000000000000FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF000000000000000000FF00FF00000000000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF0000000000FF00FF00FF00FF00FF00FF000000
          0000FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF0000000000000000000000000000000000FF00FF00FF00FF00FF00FF000000
          0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF0000000000000000000000000000000000FF00FF00FF00FF00FF00FF000000
          0000000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF000000000000000000000000000000
          0000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF000000
          000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00
          FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00
          FF00000000000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF000000000000000000FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end
      item
        ImageClass = 'TBitmap'
        Image.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          2000000000000004000000000000000000000000000000000000FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00BDBDBD00A5A5A500A5A5A500A5A5A500A5A5
          A50042424200FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF009C9C9C00DEDEDE00CECECE00DEDEDE00EFEFEF00DEDEDE00DEDE
          DE00C6C6C6006363630063636300FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF009C9C9C00CECECE00C6C6C6009C9C9C00ADADAD00ADADAD00ADADAD009494
          9400CECECE00C6C6C6009494940063636300FF00FF00FF00FF00FF00FF009C9C
          9C00CECECE00C6C6C600C6C6C600CECECE00B5B5B500C6C6C600C6C6C600C6C6
          C600B5B5B500A5A5A500C6C6C6009494940063636300FF00FF00FF00FF00CECE
          CE00C6C6C600C6C6C600C6C6C600CECECE00ADADAD00C6C6C600C6C6C600C6C6
          C600CECECE00CECECE00A5A5A500C6C6C60052525200FF00FF00FF00FF00DEDE
          DE00CECECE00CECECE00C6C6C600C6C6C600DEDEDE00A5A5A500C6C6C600C6C6
          C600CECECE00CECECE00DEDEDE00CECECE0063636300FF00FF00BDBDBD00C6C6
          C600CECECE00CECECE00CECECE00B5B5B500FF00FF0094949400C6C6C600C6C6
          C600CECECE00A5A5A500C6C6C600C6C6C600C6C6C60042424200BDBDBD00C6C6
          C600C6C6C600C6C6C600C6C6C600DEDEDE00B5B5B500ADADAD00A5A5A500ADAD
          AD00ADADAD00C6C6C600C6C6C600C6C6C600C6C6C60042424200BDBDBD00C6C6
          C600C6C6C600C6C6C600CECECE00DEDEDE00C6C6C600CECECE00CECECE00C6C6
          C600BDBDBD00BDBDBD00C6C6C600C6C6C600C6C6C600424242009C9C9C00CECE
          CE00C6C6C600C6C6C600C6C6C600BDBDBD00A5A5A500C6C6C600B5B5B500A5A5
          A500BDBDBD00CECECE00C6C6C600C6C6C6009494940063636300FF00FF00DEDE
          DE00C6C6C600C6C6C600C6C6C600DEDEDE00BDBDBD00B5B5B500C6C6C600C6C6
          C600BDBDBD00C6C6C600C6C6C600C6C6C60063636300FF00FF00FF00FF00BDBD
          BD00C6C6C600C6C6C600CECECE00C6C6C600EFEFEF00CECECE00B5B5B500ADAD
          AD00CECECE00C6C6C600C6C6C600C6C6C60042424200FF00FF00FF00FF00FF00
          FF00CECECE00CECECE00CECECE00CECECE00CECECE00DEDEDE00CECECE00C6C6
          C600C6C6C600DEDEDE00CECECE0052525200FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00CECECE00CECECE00DEDEDE00DEDEDE00CECECE00DEDEDE00DEDE
          DE00EFEFEF00CECECE0052525200FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00BDBDBD00DEDEDE00CECECE00CECECE00DEDEDE00C6C6
          C600FF00FF0063636300FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00
          FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00FF00}
        MaskColor = clFuchsia
      end>
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdReport
    PopupMenus = <>
    Left = 360
    Top = 377
  end
end
