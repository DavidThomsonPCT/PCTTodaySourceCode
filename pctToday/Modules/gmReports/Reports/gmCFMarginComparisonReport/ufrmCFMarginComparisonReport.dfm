inherited frmCFMarginComparisonReport: TfrmCFMarginComparisonReport
  Left = 1980
  Top = 25
  Caption = 'Counter / Floor Margin Comparison Report'
  ClientHeight = 814
  ClientWidth = 1358
  Position = poMainFormCenter
  ExplicitWidth = 1372
  ExplicitHeight = 854
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 795
    Width = 1358
    ExplicitTop = 794
    ExplicitWidth = 1354
  end
  object cxTabControl1: TcxTabControl [1]
    Left = 0
    Top = 41
    Width = 1358
    Height = 24
    Align = alTop
    TabOrder = 1
    Properties.CustomButtons.Buttons = <>
    Properties.TabIndex = 0
    Properties.Tabs.Strings = (
      'Current Week'
      'Last Week'
      'Date Range - By Day'
      'Date Range - By Week'
      'Date Range - By Month'
      'Date Range - By Quarter'
      'Date Range - By Year')
    OnChange = cxTabControl1Change
    ExplicitWidth = 1354
    ClientRectBottom = 24
    ClientRectLeft = 4
    ClientRectRight = 1354
    ClientRectTop = 24
  end
  object grdOverview: TcxGrid [2]
    Left = 0
    Top = 65
    Width = 1358
    Height = 730
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.NativeStyle = False
    LookAndFeel.ScrollbarMode = sbmClassic
    LookAndFeel.SkinName = ''
    ExplicitWidth = 1354
    ExplicitHeight = 729
    object tvOverview: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      FilterBox.Visible = fvAlways
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsOverview
      DataController.KeyFieldNames = 'KeyField'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvOverviewJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvOverviewFinalized_Amount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvOverviewInHouseLaborCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvOverviewMaterialPOCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvOverviewPOTotalCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvOverviewSubLaborCost
        end
        item
          Format = ',0.00%;(,0.00%)'
          Kind = skAverage
          Position = spFooter
          Column = tvOverviewActualMargin
        end
        item
          Format = ',0.00%;(,0.00%)'
          Kind = skAverage
          Position = spFooter
          Column = tvOverviewFinalized_Margin
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Position = spFooter
          Column = tvOverviewFinalMarginCost
        end
        item
          Format = ',0.00%;(,0.00%)'
          Kind = skSum
          Position = spFooter
          Column = tvOverviewPOOrderedCompleteMargin
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Position = spFooter
          Column = tvOverviewPOMarginCost
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvOverviewJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvOverviewFinalized_Amount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvOverviewInHouseLaborCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvOverviewMaterialPOCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvOverviewPOTotalCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvOverviewSubLaborCost
        end
        item
          Format = ',0.00%;(,0.00%)'
          Kind = skAverage
          Column = tvOverviewActualMargin
        end
        item
          Format = ',0.00%;(,0.00%)'
          Kind = skAverage
          Column = tvOverviewFinalized_Margin
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Column = tvOverviewFinalMarginCost
        end
        item
          Format = ',0.00%;(,0.00%)'
          Kind = skSum
          Column = tvOverviewPOOrderedCompleteMargin
        end
        item
          Format = '$,0.00;($,0.00)'
          Kind = skSum
          Column = tvOverviewPOMarginCost
        end>
      DataController.Summary.SummaryGroups = <>
      DataController.Summary.OnAfterSummary = tvOverviewDataControllerSummaryAfterSummary
      DataController.OnCompare = tvOverviewDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Editing = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmCFMarginComparisonReport.styOddRow
      OnCustomDrawColumnHeader = tvOverviewCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvOverviewCustomDrawGroupCell
      object tvOverviewJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewProductLineID: TcxGridDBColumn
        Caption = 'Product LineID'
        DataBinding.FieldName = 'ProductLineID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewProductLine: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'ProductLine'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvOverviewProductLineStylesGetContentStyle
        Width = 75
      end
      object tvOverviewJobNum: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvOverviewPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvOverviewContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvOverviewJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 120
      end
      object tvOverviewCabSalesRep: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'CabSalesRep'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvOverviewProductSalesRep: TcxGridDBColumn
        Caption = 'Product Sales Rep'
        DataBinding.FieldName = 'ProductSalesRep'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvOverviewFloorPriceSchedule: TcxGridDBColumn
        Caption = 'Floor Price Schedule'
        DataBinding.FieldName = 'FloorPriceSchedule'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvOverviewCounterTopPriceSchedule: TcxGridDBColumn
        Caption = 'Solid Surface Price Schedule'
        DataBinding.FieldName = 'CounterTopPriceSchedule'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 100
      end
      object tvOverviewFinalized_Amount: TcxGridDBColumn
        Caption = 'Finalized Amount'
        DataBinding.FieldName = 'Finalized_Amount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOverviewFinalizedDate: TcxGridDBColumn
        Caption = 'Finalized Date'
        DataBinding.FieldName = 'FinalizedDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvOverviewBidSent_Margin: TcxGridDBColumn
        Caption = 'Bid Margin'
        DataBinding.FieldName = 'BidSent_Margin'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00%;(,0.00%)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvOverviewSold_Margin: TcxGridDBColumn
        Caption = 'Sales Margin'
        DataBinding.FieldName = 'Sold_Margin'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00%;(,0.00%)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvOverviewFinalized_Margin: TcxGridDBColumn
        Caption = 'Final Margin'
        DataBinding.FieldName = 'Finalized_Margin'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00%;(,0.00%)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvOverviewFinalMarginCost: TcxGridDBColumn
        Caption = 'Final Margin Cost'
        DataBinding.FieldName = 'FinalMarginCost'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOverviewPOOrderedCompleteMargin: TcxGridDBColumn
        Caption = 'PO Ordered Complete Margin'
        DataBinding.FieldName = 'POOrderedCompleteMargin'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00%;(,0.00%)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvOverviewPOMarginCost: TcxGridDBColumn
        Caption = 'PO Margin Cost'
        DataBinding.FieldName = 'POMarginCost'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOverviewPOOrderedCompleteDate: TcxGridDBColumn
        Caption = 'PO Ordered Complete Date'
        DataBinding.FieldName = 'POOrderedCompleteDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvOverviewActualMargin: TcxGridDBColumn
        Caption = 'Actual Margin'
        DataBinding.FieldName = 'ActualMargin'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00%;(,0.00%)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvOverviewPOTotalCost: TcxGridDBColumn
        Caption = 'Total Cost'
        DataBinding.FieldName = 'POTotalCost'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOverviewMaterialPOCost: TcxGridDBColumn
        Caption = 'Material Cost'
        DataBinding.FieldName = 'MaterialPOCost'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOverviewSubLaborCost: TcxGridDBColumn
        Caption = 'Sub Labor Cost'
        DataBinding.FieldName = 'SubLaborCost'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOverviewInHouseLaborCost: TcxGridDBColumn
        Caption = 'In House Labor Cost'
        DataBinding.FieldName = 'InHouseLaborCost'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOverviewInstallCompleteDate: TcxGridDBColumn
        Caption = 'Install Complete Date'
        DataBinding.FieldName = 'InstallCompleteDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvOverviewKeyField: TcxGridDBColumn
        Caption = 'Key Field'
        DataBinding.FieldName = 'KeyField'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
    end
    object lvOverview: TcxGridLevel
      GridView = tvOverview
    end
  end
  object pnlToolBar: TPanel [3]
    Left = 0
    Top = 0
    Width = 1358
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 3
    ExplicitWidth = 1354
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 395
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = dmCFMarginComparisonReport.imgList
      ParentColor = False
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnRefreshGrid: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdOverview
      end
      object btnResetGrid: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdOverview
      end
      object ToolButton4: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object PCTPrint1: TPCTPrint
        Left = 94
        Top = 0
        Hint = 'Print'
        Caption = 'PCTPrint1'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPrintPreview1: TPCTPrintPreview
        Left = 133
        Top = 0
        Hint = 'Print Preview'
        Caption = 'PCTPrintPreview1'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object PCTPageSetup1: TPCTPageSetup
        Left = 172
        Top = 0
        Hint = 'Page Setup'
        Caption = 'PCTPageSetup1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton5: TToolButton
        Left = 211
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 219
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdOverview
      end
      object btnExpandAll: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'btnExpandAll'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdOverview
      end
      object ToolButton2: TToolButton
        Left = 297
        Top = 0
        Width = 8
        Caption = 'ToolButton2'
        ImageIndex = 9
        Style = tbsSeparator
      end
      object btnExport: TToolButton
        Left = 305
        Top = 0
        Caption = 'btnExport'
        ImageIndex = 19
        OnClick = btnExportClick
      end
      object ToolButton3: TToolButton
        Left = 344
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnDateRange: TToolButton
        Left = 352
        Top = 0
        Hint = 'Select a specified date range'
        ImageIndex = 10
        ParentShowHint = False
        ShowHint = True
        OnClick = btnDateRangeClick
      end
      object ToolButton7: TToolButton
        Left = 391
        Top = 0
        Width = 4
        Caption = 'ToolButton7'
        ImageIndex = 11
        Style = tbsSeparator
      end
    end
    object lblDateRange: TcxLabel
      Left = 421
      Top = 9
      Caption = 'Start Date: 1/1/2007 '
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      AnchorX = 475
      AnchorY = 18
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 578
    Top = 214
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 578
    Top = 270
  end
  inherited tmrCheckUpdate: TTimer
    Left = 578
    Top = 166
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 68
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdOverview
    PopupMenus = <>
    Left = 276
    Top = 164
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 276
    Top = 219
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Component = grdOverview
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
        '[Date & Time Printed]  [Page # of Pages #]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        '')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 760
    Top = 228
  end
  object JvCreateProcess: TJvCreateProcess
    WaitForTerminate = False
    Left = 762
    Top = 284
  end
  object dsOverview: TDataSource
    DataSet = qryOverview
    Left = 66
    Top = 272
  end
  object qryOverview: TFDQuery
    Connection = dmCFMarginComparisonReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      ''
      'SELECT '
      
        #9'CAST(JD.ID AS VARCHAR(10))+CAST(P.ProductLineID AS VARCHAR(10))' +
        ' AS KeyField'
      #9',JD.ID AS JobID'
      #9',P.ProductLineID'
      #9',PL.ProductLine'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',C.Name AS Contractor'
      #9',JD.Job_Name'
      #9',FPS.FloorPriceSchedule'
      #9',CPS.CounterTopPriceSchedule'
      #9',P.Finalized_Amount'
      
        #9',CAST(CONVERT(VARCHAR(10),P.Finalized_Date,120) AS DATETIME) AS' +
        ' FinalizedDate'
      #9',P.BidSent_Margin'
      #9',P.Sold_Margin'
      #9',P.Finalized_Margin'
      #9',PO.POTotalCost'
      #9',PO.POProductCost AS MaterialPOCost'
      #9',PO.POInstallCost AS SubLaborCost'
      #9',PO.POInstallCostIn AS InHouseLaborCost'
      #9',P.MarginPOComplete AS POOrderedCompleteMargin'
      
        #9',CAST(CONVERT(VARCHAR(10),P.OrderComplete_Date,120) AS DATETIME' +
        ') AS POOrderedCompleteDate'
      
        #9',(CASE WHEN P.Finalized_Amount <> 0 THEN ((ISNULL(P.Finalized_A' +
        'mount,0) - (ISNULL(PO.POTotalCost,0) + ISNULL(P.SalesTaxAmount,0' +
        ')))) / P.Finalized_Amount ELSE 0 END) * 100 AS ActualMargin'
      
        #9',(P.Finalized_Amount *(1-(P.Finalized_Margin/100))) AS FinalMar' +
        'ginCost'
      
        ' '#9',(P.Finalized_Amount *(1-(P.MarginPOComplete/100))) AS POMargi' +
        'nCost'
      
        #9',CAST(CONVERT(VARCHAR(10),P.InstallInspected_Complete,120) AS D' +
        'ATETIME) AS InstallCompleteDate'
      #9',JD.Sales_Initial AS CabSalesRep'
      #9',P.SalesRep AS ProductSalesRep'
      'FROM PCJobData JD'
      #9'INNER JOIN'
      #9#9'(SELECT '
      #9#9#9'J.ID AS ProductID'
      #9#9#9',3 AS ProductLineID'
      #9#9#9',J.JobID'
      #9#9#9',J.InstallInspected_Complete'
      #9#9#9',J.Finalized_Amount'
      #9#9#9',J.Finalized_Date'
      #9#9#9',J.BidSent_Margin'
      #9#9#9',J.Sold_Margin'
      #9#9#9',J.Finalized_Margin'
      #9#9#9',J.MarginPOComplete'
      #9#9#9',J.OrderComplete_Date'
      #9#9#9',J.SalesTaxAmount'
      #9#9#9',J.SalesRep'
      #9#9'FROM CounterTop_Jobs J'
      #9#9'WHERE J.OrderComplete_Date IS NOT NULL'
      #9#9'UNION ALL'
      #9#9'SELECT '
      #9#9#9'J.ID AS ProductID'
      #9#9#9',5 AS ProductLineID'
      #9#9#9',J.JobID'
      #9#9#9',J.InstallInspected_Complete'
      #9#9#9',J.Finalized_Amount'
      #9#9#9',J.Finalized_Date'
      #9#9#9',J.BidSent_Margin'
      #9#9#9',J.Sold_Margin'
      #9#9#9',J.Finalized_Margin'
      #9#9#9',J.MarginPOComplete'
      #9#9#9',J.OrderComplete_Date'
      #9#9#9',J.SalesTaxAmount'
      #9#9#9',J.SalesRep'
      #9#9'FROM Tile_Jobs J'
      #9#9'WHERE J.OrderComplete_Date IS NOT NULL'
      #9#9'UNION ALL'
      #9#9'SELECT '
      #9#9#9'J.ID AS ProductID'
      #9#9#9',6 AS ProductLineID'
      #9#9#9',J.JobID'
      #9#9#9',J.InstallInspected_Complete'
      #9#9#9',J.Finalized_Amount'
      #9#9#9',J.Finalized_Date'
      #9#9#9',J.BidSent_Margin'
      #9#9#9',J.Sold_Margin'
      #9#9#9',J.Finalized_Margin'
      #9#9#9',J.MarginPOComplete'
      #9#9#9',J.OrderComplete_Date'
      #9#9#9',J.SalesTaxAmount'
      #9#9#9',J.SalesRep'
      #9#9'FROM Wood_Jobs J'
      #9#9'WHERE J.OrderComplete_Date IS NOT NULL'
      #9#9'UNION ALL'
      #9#9'SELECT '
      #9#9#9'J.ID AS ProductID'
      #9#9#9',7 AS ProductLineID'
      #9#9#9',J.JobID'
      #9#9#9',J.InstallInspected_Complete'
      #9#9#9',J.Finalized_Amount'
      #9#9#9',J.Finalized_Date'
      #9#9#9',J.BidSent_Margin'
      #9#9#9',J.Sold_Margin'
      #9#9#9',J.Finalized_Margin'
      #9#9#9',J.MarginPOComplete'
      #9#9#9',J.OrderComplete_Date'
      #9#9#9',J.SalesTaxAmount'
      #9#9#9',J.SalesRep'
      #9#9'FROM Carpet_Jobs J'
      #9#9'WHERE J.OrderComplete_Date IS NOT NULL) P ON P.JobID = JD.ID '
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      
        #9'LEFT OUTER JOIN (SELECT FJ.JobID, PS.Name AS FloorPriceSchedule' +
        ' FROM Floor_Jobs FJ LEFT OUTER JOIN Floor_Price_Schedule PS ON P' +
        'S.ID = FJ.PriceScheduleID) FPS ON FPS.JobID = JD.ID'
      
        #9'LEFT OUTER JOIN (SELECT FJ.JobID, PS.Name AS CounterTopPriceSch' +
        'edule FROM CounterTop_Jobs FJ LEFT OUTER JOIN CounterTop_Price_S' +
        'chedule PS ON PS.ID = FJ.PriceScheduleID) CPS ON CPS.JobID = JD.' +
        'ID'
      #9'LEFT OUTER JOIN '
      #9#9'(SELECT '
      #9#9#9' PO.JobID'
      #9#9#9',PO.ProductLineID'
      #9#9#9',SUM(PO.Amount) AS POTotalCost '
      
        #9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0) = 0 THEN PO.Amount END) AS' +
        ' POProductCost'
      
        #9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0)' +
        ' <> 148 THEN PO.Amount END) AS POInstallCost'
      
        #9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0)' +
        ' = 148 THEN PO.Amount END) AS POInstallCostIn'
      
        #9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0)' +
        ' <> 148 THEN 1 ELSE 0 END) AS POInstall'
      
        #9#9#9',SUM(CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0)' +
        ' = 148 THEN 1 ELSE 0 END) AS POInstallIn'
      #9#9'FROM _MTO_PurchaseOrders PO'
      #9#9#9'LEFT OUTER JOIN dbo.ProductWorkOrders WO ON WO.ID = PO.WOID'
      #9#9'WHERE PO.CancelledDate IS NULL AND ISNULL(WO.TypeID,0) <> 3'
      #9#9'GROUP BY PO.JobID'
      #9#9#9',PO.ProductLineID'
      
        #9#9') PO ON PO.JobID = P.JobID AND PO.ProductLineID = P.ProductLin' +
        'eID'
      #9'LEFT OUTER JOIN ProductLine PL ON PL.ID = P.ProductLineID'
      
        'WHERE CONVERT(VARCHAR(10),P.OrderComplete_Date,120) BETWEEN CONV' +
        'ERT(VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE' +
        ',120)')
    Left = 64
    Top = 216
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45108d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45291d
      end>
  end
end
