inherited frmContractorReport: TfrmContractorReport
  Left = 2104
  Top = 53
  Caption = 'Contractor Report'
  ClientHeight = 805
  ClientWidth = 1611
  Position = poOwnerFormCenter
  WindowState = wsMaximized
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1629
  ExplicitHeight = 846
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 786
    Width = 1611
    ExplicitTop = 786
    ExplicitWidth = 1611
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 1611
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 289
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmContractorReport.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdContractorReport
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdContractorReport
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
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 211
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        GridLink = grdContractorReport
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdContractorReport
      end
    end
  end
  object grdContractorReport: TcxGrid [2]
    Left = 0
    Top = 41
    Width = 1611
    Height = 745
    Align = alClient
    TabOrder = 2
    object tvContractorReport: TcxGridDBTableView
      OnEditing = tvContractorReportEditing
      DataController.DataSource = ds
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ID'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvContractorReportName
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvContractorReportCurrent_Years_Volume
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvContractorReport2000_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvContractorReport2001_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvContractorReport2002_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvContractorReport2003_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvContractorReport2004_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvContractorReport2005_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvContractorReport2006_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvContractorReport2007_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvContractorReport2008_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvContractorReport2009_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvContractorReport2010_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvContractorReport2011_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvContractorReport2012_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvContractorReport2013_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvContractorReport2014_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvContractorReport2015_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvContractorReport2016_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvContractorReport2017_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvContractorReport2018_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvContractorReport2019_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvContractorReport2020_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvContractorReport2021_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvContractorReportLast_Years_Volume
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvContractorReportActiveBidAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvContractorReportActiveSalesAmount
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skAverage
          Position = spFooter
          Column = tvContractorReportPast3YrsMargin
        end
        item
          Format = ',0.00 %;(,0.00) %'
          Kind = skSum
          Position = spFooter
          Column = tvContractorReportPast3YrsSalesRatio
        end
        item
          Format = ',0.00 %;(,0.00) %'
          Kind = skSum
          Position = spFooter
          Column = tvContractorReportPast3YrsSalesRework
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvContractorReportPast3YrsRevPerDEhours
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvContractorReportTotalLostBidAmount3Yrs
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvContractorReportTotalReworkAmount3Yrs
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvContractorReportTotalShippedAmount3Yrs
        end
        item
          Format = 'AVG ,0'
          Kind = skAverage
          Position = spFooter
          Column = tvContractorReportSchDaysBetweenFollowUp
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvContractorReportPast3YrsFinalized
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvContractorReportPast3YrsCabinet
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvContractorReportPast3YrsComputer
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = tvContractorReportPast3YrsJobDEHours
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvContractorReport2022_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvContractorReport2023_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvContractorReport2024_Finalized_Sales
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvContractorReportName
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvContractorReportCurrent_Years_Volume
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvContractorReport2000_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvContractorReport2001_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvContractorReport2002_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvContractorReport2003_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvContractorReport2004_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvContractorReport2005_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvContractorReport2006_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvContractorReport2007_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvContractorReport2008_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvContractorReport2009_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvContractorReport2010_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvContractorReport2011_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvContractorReport2012_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvContractorReport2013_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvContractorReport2014_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvContractorReport2015_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvContractorReport2016_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvContractorReport2017_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvContractorReport2018_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvContractorReport2019_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvContractorReport2020_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvContractorReport2021_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvContractorReportLast_Years_Volume
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvContractorReportActiveBidAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvContractorReportActiveSalesAmount
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skAverage
          Column = tvContractorReportPast3YrsMargin
        end
        item
          Format = ',0.00 %;(,0.00) %'
          Kind = skSum
          Column = tvContractorReportPast3YrsSalesRatio
        end
        item
          Format = ',0.00 %;(,0.00) %'
          Kind = skSum
          Column = tvContractorReportPast3YrsSalesRework
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvContractorReportPast3YrsRevPerDEhours
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvContractorReportTotalLostBidAmount3Yrs
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvContractorReportTotalReworkAmount3Yrs
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvContractorReportTotalShippedAmount3Yrs
        end
        item
          Format = 'AVG ,0'
          Kind = skAverage
          Column = tvContractorReportSchDaysBetweenFollowUp
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvContractorReportPast3YrsFinalized
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvContractorReportPast3YrsCabinet
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvContractorReportPast3YrsComputer
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = tvContractorReportPast3YrsJobDEHours
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvContractorReport2022_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvContractorReport2023_Finalized_Sales
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvContractorReport2024_Finalized_Sales
        end>
      DataController.Summary.Options = [soNullIgnore]
      DataController.Summary.OnAfterSummary = tvContractorReportDataControllerSummaryAfterSummary
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmContractorReport.styOddRow
      OnCustomDrawColumnHeader = tvContractorReportCustomDrawColumnHeader
      object tvContractorReportID: TcxGridDBColumn
        DataBinding.FieldName = 'ID'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvContractorReportBusinessType: TcxGridDBColumn
        Caption = 'Business Type'
        DataBinding.FieldName = 'BusinessType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvContractorReportName: TcxGridDBColumn
        Caption = 'Company Name'
        DataBinding.FieldName = 'Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvContractorReportSales_Person: TcxGridDBColumn
        Caption = 'Cab. Rep'
        DataBinding.FieldName = 'Sales_Person'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvContractorReportSchDaysBetweenFollowUp: TcxGridDBColumn
        Caption = 'Sch Days Between Follow Up'
        DataBinding.FieldName = 'SchDaysBetweenFollowUp'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvContractorReportLeadTimeRank: TcxGridDBColumn
        Caption = 'Lead Time Rank'
        DataBinding.FieldName = 'LeadTimeRank'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvContractorReportCurrent_Years_Volume: TcxGridDBColumn
        Caption = '2026 Volume'
        DataBinding.FieldName = 'Current_Years_Volume'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvContractorReportLast_Years_Volume: TcxGridDBColumn
        Caption = '2025 Volume'
        DataBinding.FieldName = 'Last_Years_Volume'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvContractorReport2024_Finalized_Sales: TcxGridDBColumn
        Caption = '2024 Volume'
        DataBinding.FieldName = '2024_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvContractorReport2023_Finalized_Sales: TcxGridDBColumn
        Caption = '2023 Volume'
        DataBinding.FieldName = '2023_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvContractorReport2022_Finalized_Sales: TcxGridDBColumn
        Caption = '2022 Volume'
        DataBinding.FieldName = '2022_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvContractorReport2021_Finalized_Sales: TcxGridDBColumn
        Caption = '2021 Volume'
        DataBinding.FieldName = '2021_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvContractorReport2020_Finalized_Sales: TcxGridDBColumn
        Caption = '2020 Volume'
        DataBinding.FieldName = '2020_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvContractorReport2019_Finalized_Sales: TcxGridDBColumn
        Caption = '2019 Volume'
        DataBinding.FieldName = '2019_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvContractorReport2018_Finalized_Sales: TcxGridDBColumn
        Caption = '2018 Volume'
        DataBinding.FieldName = '2018_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvContractorReport2017_Finalized_Sales: TcxGridDBColumn
        Caption = '2017 Volume'
        DataBinding.FieldName = '2017_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvContractorReport2016_Finalized_Sales: TcxGridDBColumn
        Caption = '2016 Volume'
        DataBinding.FieldName = '2016_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvContractorReport2015_Finalized_Sales: TcxGridDBColumn
        Caption = '2015 Volume'
        DataBinding.FieldName = '2015_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvContractorReport2014_Finalized_Sales: TcxGridDBColumn
        Caption = '2014 Volume'
        DataBinding.FieldName = '2014_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvContractorReport2013_Finalized_Sales: TcxGridDBColumn
        Caption = '2013 Volume'
        DataBinding.FieldName = '2013_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvContractorReport2012_Finalized_Sales: TcxGridDBColumn
        Caption = '2012 Volume'
        DataBinding.FieldName = '2012_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvContractorReport2011_Finalized_Sales: TcxGridDBColumn
        Caption = '2011 Volume'
        DataBinding.FieldName = '2011_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvContractorReport2010_Finalized_Sales: TcxGridDBColumn
        Caption = '2010 Volume'
        DataBinding.FieldName = '2010_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvContractorReport2009_Finalized_Sales: TcxGridDBColumn
        Caption = '2009 Volume'
        DataBinding.FieldName = '2009_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvContractorReport2008_Finalized_Sales: TcxGridDBColumn
        Caption = '2008 Volume'
        DataBinding.FieldName = '2008_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvContractorReport2007_Finalized_Sales: TcxGridDBColumn
        Caption = '2007 Volume'
        DataBinding.FieldName = '2007_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvContractorReport2006_Finalized_Sales: TcxGridDBColumn
        Caption = '2006 Volume'
        DataBinding.FieldName = '2006_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvContractorReport2005_Finalized_Sales: TcxGridDBColumn
        Caption = '2005 Volume'
        DataBinding.FieldName = '2005_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvContractorReport2004_Finalized_Sales: TcxGridDBColumn
        Caption = '2004 Volume'
        DataBinding.FieldName = '2004_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvContractorReport2003_Finalized_Sales: TcxGridDBColumn
        Caption = '2003 Volume'
        DataBinding.FieldName = '2003_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvContractorReport2002_Finalized_Sales: TcxGridDBColumn
        Caption = '2002 Volume'
        DataBinding.FieldName = '2002_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvContractorReport2001_Finalized_Sales: TcxGridDBColumn
        Caption = '2001 Volume'
        DataBinding.FieldName = '2001_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvContractorReport2000_Finalized_Sales: TcxGridDBColumn
        Caption = '2000 Volume'
        DataBinding.FieldName = '2000_Finalized_Sales'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvContractorReportActiveBidAmount: TcxGridDBColumn
        Caption = 'Active Bid Amount'
        DataBinding.FieldName = 'ActiveBidAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvContractorReportActiveSalesAmount: TcxGridDBColumn
        Caption = 'Active Sales Amount'
        DataBinding.FieldName = 'ActiveSalesAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvContractorReportPast3YrsFinalized: TcxGridDBColumn
        Caption = 'Past 3 Yrs Finalized'
        DataBinding.FieldName = 'Past3YrsFinalized'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvContractorReportPast3YrsMargin: TcxGridDBColumn
        Caption = 'Past 3 Yrs Margin'
        DataBinding.FieldName = 'Past3YrsMargin'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvContractorReportPast3YrsSalesRatio: TcxGridDBColumn
        Caption = 'Past 3 Yrs Sales Ratio'
        DataBinding.FieldName = 'Past3YrsSalesRatio'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00 %;(,0.00) %'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvContractorReportPast3YrsSalesRework: TcxGridDBColumn
        Caption = 'Past 3 Yrs Sales Rework'
        DataBinding.FieldName = 'Past3YrsSalesRework'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0.00 %;(,0.00) %'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvContractorReportPast3YrsRevPerDEhours: TcxGridDBColumn
        Caption = 'Past 3 Yrs Rev Per DE Hrs'
        DataBinding.FieldName = 'Past3YrsRevPerDEhours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 60
      end
      object tvContractorReportDocsAvailable: TcxGridDBColumn
        Caption = 'Docs Available'
        DataBinding.FieldName = 'DocsAvailable'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvContractorReportBusinessFolderLink: TcxGridDBColumn
        Caption = 'Business Folder Link'
        DataBinding.FieldName = 'BusinessFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Nullstring = 'No Link'
        Properties.ReadOnly = True
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        HeaderAlignmentHorz = taCenter
        Width = 285
      end
      object tvContractorReportTotalLostBidAmount3Yrs: TcxGridDBColumn
        Caption = 'Past 3 Yrs Lost Bid Amount'
        DataBinding.FieldName = 'TotalLostBidAmount3Yrs'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvContractorReportTotalShippedAmount3Yrs: TcxGridDBColumn
        Caption = 'Past 3 Yrs Shipped Amount'
        DataBinding.FieldName = 'TotalShippedAmount3Yrs'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvContractorReportTotalReworkAmount3Yrs: TcxGridDBColumn
        Caption = 'Past 3 Yrs Rework Amount'
        DataBinding.FieldName = 'TotalReworkAmount3Yrs'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvContractorReportPast3YrsComputer: TcxGridDBColumn
        Caption = 'Past 3 Yrs Computer Cost'
        DataBinding.FieldName = 'Past3YrsComputer'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvContractorReportPast3YrsCabinet: TcxGridDBColumn
        Caption = 'Past 3 Yrs Cabinet Cost'
        DataBinding.FieldName = 'Past3YrsCabinet'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvContractorReportPast3YrsJobDEHours: TcxGridDBColumn
        AlternateCaption = 'cur'
        Caption = 'Past 3 Yrs Job DE Hrs'
        DataBinding.FieldName = 'Past3YrsJobDEHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0;(,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvContractorReportColumn1: TcxGridDBColumn
      end
    end
    object lvContractorReport: TcxGridLevel
      GridView = tvContractorReport
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 418
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 455
    Top = 4
  end
  inherited tmrCheckUpdate: TTimer
    Left = 382
    Top = 4
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 491
    Top = 4
  end
  object qry: TADODataSet
    Connection = dmContractorReport.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT C.ID'#13#10#9',B.Description AS BusinessType'#13#10#9',C.Name'#13#10#9',C.Sale' +
      's_Person'#13#10'    ,DATEDIFF(dd, FL.EntryDate, FL.NextFollowUp) AS Sc' +
      'hDaysBetweenFollowUp'#13#10#9',COALESCE(C.SpecialLeadTimeRank, C.LeadTi' +
      'meRank) AS LeadTimeRank'#13#10#9',C.Current_Years_Volume'#13#10#9',C.Last_Year' +
      's_Volume'#13#10#9',C.[2024_Finalized_Sales]'#13#10#9',C.[2023_Finalized_Sales]' +
      #13#10#9',C.[2022_Finalized_Sales]'#13#10#9',C.[2021_Finalized_Sales]'#13#10#9',C.[2' +
      '020_Finalized_Sales]'#13#10#9',C.[2019_Finalized_Sales]'#13#10#9',C.[2018_Fina' +
      'lized_Sales]'#13#10#9',C.[2017_Finalized_Sales]'#13#10#9',C.[2016_Finalized_Sa' +
      'les]'#13#10#9',C.[2015_Finalized_Sales]'#13#10#9',C.[2014_Finalized_Sales]'#13#10#9',' +
      'C.[2013_Finalized_Sales]'#13#10#9',C.[2012_Finalized_Sales]'#13#10#9',C.[2011_' +
      'Finalized_Sales]'#13#10#9',C.[2010_Finalized_Sales]'#13#10#9',C.[2009_Finalize' +
      'd_Sales]'#13#10#9',C.[2008_Finalized_Sales]'#13#10#9',C.[2007_Finalized_Sales]' +
      #13#10#9',C.[2006_Finalized_Sales]'#13#10#9',C.[2005_Finalized_Sales]'#13#10#9',C.[2' +
      '004_Finalized_Sales]'#13#10#9',C.[2003_Finalized_Sales]'#13#10#9',C.[2002_Fina' +
      'lized_Sales]'#13#10#9',C.[2001_Finalized_Sales]'#13#10#9',C.[2000_Finalized_Sa' +
      'les]'#13#10#9',C.[1999_Finalized_Sales]'#13#10#9',C.Active_Bid_Amount AS Activ' +
      'eBidAmount'#13#10#9',C.Active_Sales_Amount AS ActiveSalesAmount'#13#10#9',C.La' +
      'st_36_Mo_Finalized_Sales AS Past3YrsFinalized'#13#10#9',C.TotalReworkAm' +
      'ount3Yrs'#13#10#9',C.TotalShippedAmount3Yrs'#13#10#9',C.TotalLostBidAmount3Yrs' +
      '    '#13#10#9',ROUND(P.Past3YearsMargin, 2) AS Past3YrsMargin'#13#10#9',ROUND(' +
      'P.Past3YearsComputerCost, 2) AS Past3YrsComputer'#13#10#9',ROUND(P.Past' +
      '3YearsCabinetCost, 2) AS Past3YrsCabinet'#13#10#9',ROUND(P.Past3YearsJo' +
      'bDEHours, 2) AS Past3YrsJobDEHours'#13#10#9',CASE WHEN ROUND(CASE WHEN ' +
      '(ISNULL(Last_36_mo_Finalized_Sales, 0) + ISNULL(TotalLostBidAmou' +
      'nt3Yrs, 0)) = 0 THEN 0 '#13#10#9#9'ELSE (ISNULL(Last_36_mo_Finalized_Sal' +
      'es, 0) / (ISNULL(Last_36_mo_Finalized_Sales, 0) + ISNULL(TotalLo' +
      'stBidAmount3Yrs, 0))) * 100 END, 2) = 0 THEN NULL '#13#10#9#9'ELSE ROUND' +
      '(CASE WHEN (ISNULL(Last_36_mo_Finalized_Sales, 0) + ISNULL(Total' +
      'LostBidAmount3Yrs, 0)) = 0 THEN 0 '#13#10#9#9'ELSE (ISNULL(Last_36_mo_Fi' +
      'nalized_Sales, 0) / (ISNULL(Last_36_mo_Finalized_Sales, 0) + ISN' +
      'ULL(TotalLostBidAmount3Yrs, 0))) * 100 END, 2) END AS Past3YrsSa' +
      'lesRatio'#13#10#9',CASE WHEN ROUND((CASE WHEN TotalShippedAmount3Yrs = ' +
      '0 THEN 0 ELSE ((TotalReworkAmount3Yrs / TotalShippedAmount3Yrs) ' +
      '* 100.00) END), 2) = 0 THEN NULL '#13#10#9#9'ELSE ROUND((CASE WHEN Total' +
      'ShippedAmount3Yrs = 0 THEN 0 ELSE ((TotalReworkAmount3Yrs / Tota' +
      'lShippedAmount3Yrs) * 100.00) END), 2) END AS Past3YrsSalesRewor' +
      'k'#13#10'    ,ROUND(CASE WHEN P.Past3YearsJobDEHours = 0 THEN 0 ELSE C' +
      '.Last_36_mo_Finalized_Sales / P.Past3YearsJobDEHours END,2) AS P' +
      'ast3YrsRevPerDEhours'#13#10#9',BFL.DocsAvailable'#13#10#9',C.BusinessFolderLin' +
      'k'#13#10'FROM dbo.Contractor AS C'#13#10#9'LEFT OUTER JOIN ContractorPast3Yea' +
      'rs P ON P.ContractorID = C.ID'#13#10#9'LEFT OUTER JOIN dbo.BusinessType' +
      ' AS B ON B.ID = C.BusinessTypeID'#13#10'    LEFT OUTER JOIN ('#13#10'      S' +
      'ELECT BusinessName, COUNT(*) AS DocsAvailable'#13#10'      FROM Busine' +
      'ssFolderLink'#13#10'      GROUP BY BusinessName) BFL ON BFL.BusinessNa' +
      'me = C.Name'#13#10'LEFT OUTER JOIN ('#13#10#9'SELECT ID'#13#10#9#9',ContractorID'#13#10#9#9',' +
      'EntryDate'#13#10#9#9',NextFollowUp'#13#10#9'FROM dbo.Leads_FollowUP AS LF1'#13#10#9'WH' +
      'ERE ('#13#10#9#9#9'ID = ('#13#10#9#9#9#9'SELECT MAX(ID) AS MaxLogged'#13#10#9#9#9#9'FROM dbo.' +
      'Leads_FollowUP AS LF2'#13#10#9#9#9#9'WHERE (LF1.ContractorID = ContractorI' +
      'D)'#13#10#9#9#9#9#9'AND ('#13#10#9#9#9#9#9#9'FollowUpSource IN ('#13#10#9#9#9#9#9#9#9#39'Admin'#39#13#10#9#9#9#9#9 +
      #9#9','#39'Cab'#39#13#10#9#9#9#9#9#9#9')'#13#10#9#9#9#9#9#9')'#13#10#9#9#9#9#9'AND (NextFollowUp IS NOT NULL)' +
      #13#10#9#9#9#9'GROUP BY ContractorID'#13#10#9#9#9#9')'#13#10#9#9#9')'#13#10#9') AS FL ON C.ID = FL.' +
      'ContractorID'
    FieldDefs = <
      item
        Name = 'ID'
        Attributes = [faReadonly, faFixed]
        DataType = ftBCD
        Precision = 18
      end
      item
        Name = 'BusinessType'
        DataType = ftWideString
        Size = 200
      end
      item
        Name = 'Name'
        DataType = ftWideString
        Size = 50
      end
      item
        Name = 'Sales_Person'
        DataType = ftWideString
        Size = 30
      end
      item
        Name = 'SchDaysBetweenFollowUp'
        Attributes = [faReadonly, faFixed]
        DataType = ftInteger
      end
      item
        Name = 'LeadTimeRank'
        Attributes = [faReadonly, faFixed]
        DataType = ftInteger
      end
      item
        Name = 'Current_Years_Volume'
        Attributes = [faFixed]
        DataType = ftFloat
      end
      item
        Name = 'Last_Years_Volume'
        Attributes = [faFixed]
        DataType = ftFloat
      end
      item
        Name = '2024_Finalized_Sales'
        Attributes = [faFixed]
        DataType = ftBCD
        Precision = 19
        Size = 4
      end
      item
        Name = '2023_Finalized_Sales'
        Attributes = [faFixed]
        DataType = ftBCD
        Precision = 19
        Size = 4
      end
      item
        Name = '2022_Finalized_Sales'
        Attributes = [faFixed]
        DataType = ftBCD
        Precision = 19
        Size = 4
      end
      item
        Name = '2019_Finalized_Sales'
        Attributes = [faFixed]
        DataType = ftBCD
        Precision = 19
        Size = 4
      end
      item
        Name = '2018_Finalized_Sales'
        Attributes = [faFixed]
        DataType = ftBCD
        Precision = 19
        Size = 4
      end
      item
        Name = '2017_Finalized_Sales'
        Attributes = [faFixed]
        DataType = ftBCD
        Precision = 19
        Size = 4
      end
      item
        Name = '2016_Finalized_Sales'
        Attributes = [faFixed]
        DataType = ftBCD
        Precision = 19
        Size = 4
      end
      item
        Name = '2015_Finalized_Sales'
        Attributes = [faFixed]
        DataType = ftBCD
        Precision = 19
        Size = 4
      end
      item
        Name = '2014_Finalized_Sales'
        Attributes = [faFixed]
        DataType = ftBCD
        Precision = 19
        Size = 4
      end
      item
        Name = '2013_Finalized_Sales'
        Attributes = [faFixed]
        DataType = ftBCD
        Precision = 19
        Size = 4
      end
      item
        Name = '2012_Finalized_Sales'
        Attributes = [faFixed]
        DataType = ftBCD
        Precision = 19
        Size = 4
      end
      item
        Name = '2011_Finalized_Sales'
        Attributes = [faFixed]
        DataType = ftBCD
        Precision = 19
        Size = 4
      end
      item
        Name = '2010_Finalized_Sales'
        Attributes = [faFixed]
        DataType = ftBCD
        Precision = 19
        Size = 4
      end
      item
        Name = '2009_Finalized_Sales'
        Attributes = [faFixed]
        DataType = ftBCD
        Precision = 19
        Size = 4
      end
      item
        Name = '2008_Finalized_Sales'
        Attributes = [faFixed]
        DataType = ftBCD
        Precision = 19
        Size = 4
      end
      item
        Name = '2007_Finalized_Sales'
        Attributes = [faFixed]
        DataType = ftBCD
        Precision = 19
        Size = 4
      end
      item
        Name = '2006_Finalized_Sales'
        Attributes = [faFixed]
        DataType = ftBCD
        Precision = 19
        Size = 4
      end
      item
        Name = '2005_Finalized_Sales'
        Attributes = [faFixed]
        DataType = ftBCD
        Precision = 19
        Size = 4
      end
      item
        Name = '2004_Finalized_Sales'
        Attributes = [faFixed]
        DataType = ftBCD
        Precision = 19
        Size = 4
      end
      item
        Name = '2003_Finalized_Sales'
        Attributes = [faFixed]
        DataType = ftBCD
        Precision = 19
        Size = 4
      end
      item
        Name = '2002_Finalized_Sales'
        Attributes = [faFixed]
        DataType = ftBCD
        Precision = 19
        Size = 4
      end
      item
        Name = '2001_Finalized_Sales'
        Attributes = [faFixed]
        DataType = ftBCD
        Precision = 19
        Size = 4
      end
      item
        Name = '2000_Finalized_Sales'
        Attributes = [faFixed]
        DataType = ftBCD
        Precision = 19
        Size = 4
      end
      item
        Name = '1999_Finalized_Sales'
        Attributes = [faFixed]
        DataType = ftBCD
        Precision = 19
        Size = 4
      end
      item
        Name = 'ActiveBidAmount'
        Attributes = [faFixed]
        DataType = ftBCD
        Precision = 19
        Size = 4
      end
      item
        Name = 'ActiveSalesAmount'
        Attributes = [faFixed]
        DataType = ftBCD
        Precision = 19
        Size = 4
      end
      item
        Name = 'Past3YrsFinalized'
        Attributes = [faFixed]
        DataType = ftBCD
        Precision = 19
        Size = 4
      end
      item
        Name = 'TotalReworkAmount3Yrs'
        Attributes = [faFixed]
        DataType = ftBCD
        Precision = 19
        Size = 4
      end
      item
        Name = 'TotalShippedAmount3Yrs'
        Attributes = [faFixed]
        DataType = ftBCD
        Precision = 19
        Size = 4
      end
      item
        Name = 'TotalLostBidAmount3Yrs'
        Attributes = [faFixed]
        DataType = ftBCD
        Precision = 19
        Size = 4
      end
      item
        Name = 'Past3YrsMargin'
        Attributes = [faReadonly, faFixed]
        DataType = ftFloat
      end
      item
        Name = 'Past3YrsComputer'
        Attributes = [faReadonly, faFixed]
        DataType = ftFloat
      end
      item
        Name = 'Past3YrsCabinet'
        Attributes = [faReadonly, faFixed]
        DataType = ftFloat
      end
      item
        Name = 'Past3YrsJobDEHours'
        Attributes = [faReadonly, faFixed]
        DataType = ftFloat
      end
      item
        Name = 'Past3YrsSalesRatio'
        Attributes = [faReadonly, faFixed]
        DataType = ftBCD
        Precision = 19
        Size = 4
      end
      item
        Name = 'Past3YrsSalesRework'
        Attributes = [faReadonly, faFixed]
        DataType = ftFMTBcd
        Precision = 25
        Size = 6
      end
      item
        Name = 'Past3YrsRevPerDEhours'
        Attributes = [faReadonly, faFixed]
        DataType = ftFloat
      end
      item
        Name = 'DocsAvailable'
        Attributes = [faReadonly, faFixed]
        DataType = ftInteger
      end
      item
        Name = 'BusinessFolderLink'
        DataType = ftWideString
        Size = 250
      end>
    Parameters = <>
    StoreDefs = True
    Left = 128
    Top = 160
  end
  object ds: TDataSource
    DataSet = qry
    Left = 128
    Top = 208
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
    Left = 528
    Top = 4
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdContractorReport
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
        'Contractor Report')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45659.365237557870000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdContractorReport
    PopupMenus = <>
    Left = 1160
    Top = 504
  end
end
