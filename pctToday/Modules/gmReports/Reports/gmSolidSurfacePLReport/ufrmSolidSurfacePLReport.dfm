inherited frmSolidSurfacePLReport: TfrmSolidSurfacePLReport
  Left = 1980
  Top = 25
  Caption = 'Solid Surface P&L Report'
  ClientHeight = 686
  ClientWidth = 1211
  Position = poMainFormCenter
  WindowState = wsMaximized
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1229
  ExplicitHeight = 727
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 667
    Width = 1211
    ExplicitTop = 667
    ExplicitWidth = 1211
  end
  object cxTabControl1: TcxTabControl [1]
    Left = 0
    Top = 41
    Width = 1211
    Height = 24
    Align = alTop
    TabOrder = 1
    Properties.CustomButtons.Buttons = <>
    Properties.TabIndex = 0
    Properties.Tabs.Strings = (
      'Date Range - By Month'
      'Date Range - By Quarter'
      'Date Range - By Year')
    OnChange = cxTabControl1Change
    ClientRectBottom = 24
    ClientRectLeft = 4
    ClientRectRight = 1207
    ClientRectTop = 24
  end
  object grdSSPL: TcxGrid [2]
    Left = 0
    Top = 65
    Width = 1211
    Height = 602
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
    object tvSSPL: TcxGridDBTableView
      OnMouseDown = tvSSPLMouseDown
      FilterBox.Visible = fvAlways
      OnCellDblClick = tvSSPLCellDblClick
      OnEditing = tvSSPLEditing
      DataController.DataSource = dsSSPL
      DataController.KeyFieldNames = 'JobFolderLink'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvSSPLJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvSSPLFinalizedAmount
        end
        item
          Format = ',0.00%;(,0.00%)'
          Kind = skAverage
          Position = spFooter
          Column = tvSSPLMargin
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvSSPLProductAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvSSPLFinalizedAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvSSPLInstallAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvSSPLTotalCost
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = tvSSPLProductPOCount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvSSPLProductPOCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvSSPLSalesCommissionAmount
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = tvSSPLInstallPOCount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvSSPLInstallPOCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvSSPLGrossProfit
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvSSPLJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvSSPLFinalizedAmount
        end
        item
          Format = ',0.00%;(,0.00%)'
          Kind = skAverage
          Column = tvSSPLMargin
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvSSPLProductAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvSSPLFinalizedAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvSSPLInstallAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvSSPLTotalCost
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = tvSSPLProductPOCount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvSSPLProductPOCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvSSPLSalesCommissionAmount
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = tvSSPLInstallPOCount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvSSPLInstallPOCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvSSPLGrossProfit
        end>
      DataController.Summary.OnAfterSummary = tvSSPLDataControllerSummaryAfterSummary
      DataController.OnCompare = tvSSPLDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsData.Deleting = False
      OptionsData.Inserting = False
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      OptionsView.Indicator = True
      Styles.ContentOdd = dmSolidSurfacePLReport.styOddRow
      OnCustomDrawColumnHeader = tvSSPLCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvSSPLCustomDrawGroupCell
      object tvSSPLCounterTopID: TcxGridDBColumn
        Caption = 'Counter Top ID'
        DataBinding.FieldName = 'CounterTopID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSSPLJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvSSPLJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvSSPLPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 30
      end
      object tvSSPLContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvSSPLJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvSSPLJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvSSPLSSJobDescription: TcxGridDBColumn
        Caption = 'Solid Surface Job Description'
        DataBinding.FieldName = 'ProductJobDescription'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvSSPLPCTJobRep: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'PCTJobRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvSSPLSSSalesRep: TcxGridDBColumn
        Caption = 'SS. Sales Rep'
        DataBinding.FieldName = 'ProductSalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvSSPLAccruedDate: TcxGridDBColumn
        Caption = 'Installed Month'
        DataBinding.FieldName = 'AccruedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/yyyy'
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvSSPLFinalizedAmount: TcxGridDBColumn
        Caption = 'Finalized Amount'
        DataBinding.FieldName = 'FinalizedAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvSSPLProductAmount: TcxGridDBColumn
        Caption = 'Product Amount'
        DataBinding.FieldName = 'ProductAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvSSPLInstallAmount: TcxGridDBColumn
        Caption = 'Install Amount'
        DataBinding.FieldName = 'InstallAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvSSPLTotalCost: TcxGridDBColumn
        Caption = 'Total Cost'
        DataBinding.FieldName = 'TotalCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvSSPLProductPOCount: TcxGridDBColumn
        Caption = 'Material PO Count'
        DataBinding.FieldName = 'POProductCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvSSPLProductPOCost: TcxGridDBColumn
        Caption = 'Product PO Cost'
        DataBinding.FieldName = 'POProductCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvSSPLSalesCommissionAmount: TcxGridDBColumn
        Caption = 'Sales Commission Amount'
        DataBinding.FieldName = 'SalesCommissionAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvSSPLInstallPOCount: TcxGridDBColumn
        Caption = 'Labor PO Count'
        DataBinding.FieldName = 'POInstallCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvSSPLInstallPOCost: TcxGridDBColumn
        Caption = 'Install PO Cost'
        DataBinding.FieldName = 'POInstallCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvSSPLGrossProfit: TcxGridDBColumn
        Caption = 'Gross Profit'
        DataBinding.FieldName = 'GrossProfit'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvSSPLMargin: TcxGridDBColumn
        DataBinding.FieldName = 'Margin'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = ',0.00%;(,0.00%)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvSSPLMarginStylesGetContentStyle
        Width = 55
      end
      object tvSSPLComments: TcxGridDBColumn
        Caption = 'Margin Comments'
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvSSPLJobFolderLink: TcxGridDBColumn
        Caption = 'Job Folder Link'
        DataBinding.FieldName = 'JobFolderLink'
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvSSPLFinalized_Sales: TcxGridDBColumn
        Caption = 'Cabinet Finalized Sales'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
    end
    object lvSSPL: TcxGridLevel
      GridView = tvSSPL
    end
  end
  object pnlToolBar: TPanel [3]
    Left = 0
    Top = 0
    Width = 1211
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 3
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 516
      Height = 38
      Align = alNone
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = dmSolidSurfacePLReport.imgList
      ParentColor = False
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnRefresh: TToolButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'btnRefresh'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        OnClick = btnRefreshClick
      end
      object btnResetFilters: TToolButton
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default Settings'
        Caption = 'btnResetFilters'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        OnClick = btnResetFiltersClick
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
        OnClick = PCTPrintPreview1Click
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
      object PCTCollapseAll1: TPCTCollapseAll
        Left = 219
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'PCTCollapseAll1'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSSPL
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdSSPL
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
        ImageIndex = 15
        OnClick = btnExportClick
      end
      object btnDateRange: TToolButton
        Left = 344
        Top = 0
        Hint = 'Select a specified date range'
        ImageIndex = 10
        ParentShowHint = False
        ShowHint = True
        OnClick = btnDateRangeClick
      end
      object ToolButton3: TToolButton
        Left = 383
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object lblDateRange: TcxLabel
        Left = 391
        Top = 0
        AutoSize = False
        Caption = 'Start Date: 1/1/2007 '
        ParentColor = False
        Style.Color = clBtnFace
        Style.LookAndFeel.Kind = lfUltraFlat
        StyleDisabled.LookAndFeel.Kind = lfUltraFlat
        StyleFocused.LookAndFeel.Kind = lfUltraFlat
        StyleHot.LookAndFeel.Kind = lfUltraFlat
        Properties.Alignment.Horz = taCenter
        Properties.Alignment.Vert = taVCenter
        TabOrder = 0
        Height = 38
        Width = 117
        AnchorX = 450
        AnchorY = 19
      end
      object ToolButton7: TToolButton
        Left = 508
        Top = 0
        Width = 8
        Caption = 'ToolButton7'
        ImageIndex = 11
        Style = tbsSeparator
      end
    end
    object Panel1: TPanel
      Left = 993
      Top = 1
      Width = 217
      Height = 39
      Align = alRight
      Caption = 'Solid Surface'
      Color = clYellow
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -27
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 1
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 682
    Top = 6
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 770
    Top = 6
  end
  inherited tmrCheckUpdate: TTimer
    Left = 594
    Top = 6
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdSSPL
    PopupMenus = <>
    Left = 220
    Top = 172
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 220
    Top = 227
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdSSPL
      PageNumberFormat = pnfNumeral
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
      ReportDocument.CreationDate = 45008.624759166670000000
      ShrinkToPageWidth = True
      TimeFormat = 0
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 856
    Top = 4
  end
  object popSolidSurfaceShipped: TPopupMenu
    Images = imgLstSortGlyphs
    Left = 226
    Top = 294
    object GroupByDayMeet: TMenuItem
      Caption = 'Group By Day'
      Checked = True
      ImageIndex = 0
      OnClick = GroupByDayMeetClick
    end
    object GroupByWeekMeet: TMenuItem
      Caption = 'Group By Week'
      ImageIndex = 1
      OnClick = GroupByWeekMeetClick
    end
    object GroupByMonthMeet: TMenuItem
      Caption = 'Group By Month'
      ImageIndex = 2
      OnClick = GroupByMonthMeetClick
    end
    object GroupByQuarterMeet: TMenuItem
      Caption = 'Group By Quarter'
      ImageIndex = 4
      OnClick = GroupByQuarterMeetClick
    end
    object GroupYearMeet: TMenuItem
      Caption = 'Group By Year'
      ImageIndex = 3
      OnClick = GroupYearMeetClick
    end
  end
  object imgLstSortGlyphs: TcxImageList
    SourceDPI = 96
    FormatVersion = 1
    DesignInfo = 22544608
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
  object qrySSPL: TADODataSet
    Connection = dmSolidSurfacePLReport.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @REVCOST TABLE (JobID INT'#13#10#9',ID INT'#13#10'    ,FinalizedAmoun' +
      't MONEY'#13#10#9',ProductAmount MONEY'#13#10#9',SalesTax MONEY'#13#10'    ,InstallAm' +
      'ount MONEY'#13#10#9',DiscountAmount MONEY'#13#10#9',POCost MONEY '#13#10#9',POProduct' +
      'Cost MONEY'#13#10#9',POInstallCost MONEY'#13#10#9',POInstallCostIn MONEY'#13#10#9',PO' +
      'Product INT'#13#10#9',POInstall INT'#13#10#9',POInstallIn INT'#13#10#9',CostDate DATE' +
      'TIME'#13#10#9',DateIssued DATETIME'#13#10#9',OrderCompleteDate DATETIME'#13#10#9',Shi' +
      'ppedDate DATETIME'#13#10#9',InstalledDate DATETIME'#13#10#9',Description VARCH' +
      'AR(200)'#13#10#9',SalesRep VARCHAR(30)'#13#10#9',ProductLine VARCHAR(50)'#13#10#9',Pr' +
      'oductLineID INT'#13#10#9',AccruedDate DATETIME)'#13#10#13#10'/* -----------------' +
      '----------------------------------- */'#13#10'/* -----Sales-----------' +
      '------------------------------- */'#13#10'/* -------------------------' +
      '--------------------------- */'#13#10'INSERT INTO @REVCOST (JobID,ID,F' +
      'inalizedAmount,ProductAmount,SalesTax,InstallAmount,DiscountAmou' +
      'nt,OrderCompleteDate,ShippedDate,InstalledDate,Description,Sales' +
      'Rep,ProductLine,ProductLineID,AccruedDate)'#13#10'SELECT '#13#10#9' JobID'#13#10#9',' +
      'ID AS CounterTopID'#13#10'    ,Finalized_Amount'#13#10#9',ProductAmount'#13#10#9',0'#13 +
      #10'    ,InstallAmount'#13#10#9',DiscountAmount'#13#10#9',OrderComplete_Date AS O' +
      'rderCompleteDate'#13#10#9',DeliveryInstall_Complete AS ShippedDate'#13#10#9',I' +
      'nstallInspected_Complete AS InstalledDate'#13#10#9',CAST(Description AS' +
      ' VARCHAR(200)) AS Description'#13#10#9',SalesRep'#13#10#9','#39'2 - Solid Surface'#39 +
      ' AS ProductLine'#13#10#9',3 AS ProductLineID'#13#10#9',InstallInspected_Comple' +
      'te AS AccruedDate'#13#10'FROM CounterTop_Jobs'#13#10'WHERE InstallInspected_' +
      'Complete IS NOT NULL'#13#10#13#10'/* -------------------------------------' +
      '-------------- */'#13#10'/* -----Cost---------------------------------' +
      '--------- */'#13#10'/* -----------------------------------------------' +
      '---- */'#13#10'INSERT INTO @REVCOST (JobID,ID,POCost,POProductCost,POI' +
      'nstallCost,POInstallCostIn,POProduct,POInstall,POInstallIn,CostD' +
      'ate,DateIssued,OrderCompleteDate,ShippedDate,InstalledDate,Descr' +
      'iption,SalesRep,ProductLine,ProductLineID,AccruedDate)'#13#10'SELECT '#13 +
      #10#9'PO.JobID'#13#10#9',AJ.ID AS CounterTopID'#13#10#9',PO.Amount AS POCost '#13#10#9',C' +
      'ASE WHEN ISNULL(InstallPO,0) = 0 THEN PO.Amount END AS POProduct' +
      'Cost'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0)' +
      ' <> 148 THEN PO.Amount END AS POInstallCost'#13#10#9',CASE WHEN ISNULL(' +
      'InstallPO,0) = 1 AND ISNULL(VendorID,0) = 148 THEN PO.Amount END' +
      ' AS POInstallCostIn'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 ' +
      'ELSE 0  END AS POProduct'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 AN' +
      'D ISNULL(VendorID,0) <> 148 THEN 1 ELSE 0 END AS POInstall'#13#10#9',CA' +
      'SE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) = 148 THE' +
      'N 1 ELSE 0 END AS POInstallIn'#13#10#9',CostDate'#13#10#9',Date_Issued'#13#10#9',Orde' +
      'rComplete_Date AS OrderCompleteDate'#13#10#9',DeliveryInstall_Complete ' +
      'AS ShippedDate'#13#10#9',InstallInspected_Complete AS InstalledDate'#13#10#9',' +
      'CAST(AJ.Description AS VARCHAR(200))'#13#10#9',SalesRep'#13#10#9','#39'2 - Solid S' +
      'urface'#39' AS ProductLine'#13#10#9',3 AS ProductLineID'#13#10#9',CostDate AS Accr' +
      'uedDate'#13#10'FROM _MTO_PurchaseOrders PO'#13#10#9'INNER JOIN CounterTop_Job' +
      's AJ ON AJ.JobID = PO.JobID AND AJ.InstallInspected_Complete IS ' +
      'NOT NULL'#13#10#9'LEFT OUTER JOIN ProductWorkOrders WO ON WO.ID = PO.WO' +
      'ID AND WO.ProductLineID = PO.ProductLineID AND WO.ProductID = AJ' +
      '.ID'#13#10'WHERE PO.ProductLineID = 3 AND PO.CancelledDate IS NULL AND' +
      ' ISNULL(WO.TypeID,0) <> 3'#13#10#13#10'SELECT *'#13#10'FROM'#13#10#9'(SELECT'#13#10#9#9'CAST(JD' +
      '.ID AS VARCHAR(10)) + CAST(RC.ID AS VARCHAR(10)) AS KeyField'#13#10#9#9 +
      ',JD.ID AS JobID'#13#10#9#9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobN' +
      'um AS VARCHAR(10)) ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Pa' +
      'rt END AS JobNumPart'#13#10#9#9',JD.JobNum'#13#10#9#9',JD.Part'#13#10#9#9',JD.Contractor' +
      #13#10#9#9',JD.Job_Name'#13#10#9#9',JD.Job_Location'#13#10#9#9',JD.Sales_Initial AS PCT' +
      'JobRep'#13#10#9#9',JD.PDSSalesRep AS PDSJobRep'#13#10#9#9',JD.JobFolderLink'#13#10#9#9',' +
      'RC.ID'#13#10#9#9',RC.Description AS ProductJobDescription'#13#10#9#9',RC.SalesRe' +
      'p AS ProductSalesRep'#13#10#9#9',RC.ProductLine'#13#10#9#9',RC.ProductLineID'#13#10#9#9 +
      ',CASE '#13#10#9#9#9'WHEN RC.ProductLineID = 3 THEN '#39'1 - '#39' + RC.ProductLin' +
      'e '#13#10#9#9#9'WHEN RC.ProductLineID = 5 THEN '#39'2 - '#39' + RC.ProductLine '#13#10 +
      #9#9#9'WHEN RC.ProductLineID = 6 THEN '#39'3 - '#39' + RC.ProductLine '#13#10#9#9#9'W' +
      'HEN RC.ProductLineID = 7 THEN '#39'4 - '#39' + RC.ProductLine '#13#10#9#9#9'WHEN ' +
      'RC.ProductLineID = 8 THEN '#39'5 - '#39' + RC.ProductLine '#13#10#9#9#9'WHEN RC.P' +
      'roductLineID = 9 THEN '#39'6 - '#39' + RC.ProductLine '#13#10#9#9' END AS Prodic' +
      'tLineSort'#13#10#9#9',CASE '#13#10#9#9#9'WHEN RC.ProductLineID = 3 THEN CAST(SSMC' +
      '.Comments AS VARCHAR(200)) '#13#10#9#9#9'WHEN RC.ProductLineID = 5 THEN C' +
      'AST(TMC.Comments AS VARCHAR(200)) '#13#10#9#9#9'WHEN RC.ProductLineID = 6' +
      ' THEN CAST(WMC.Comments AS VARCHAR(200)) '#13#10#9#9#9'WHEN RC.ProductLin' +
      'eID = 7 THEN CAST(CMC.Comments AS VARCHAR(200)) '#13#10#9#9#9'WHEN RC.Pro' +
      'ductLineID = 8 THEN CAST(WCMC.Comments AS VARCHAR(200)) '#13#10#9#9#9'WHE' +
      'N RC.ProductLineID = 9 THEN CAST(DMC.Comments AS VARCHAR(200)) '#13 +
      #10#9#9'END AS Comments'#13#10#9#9',SUM(RC.FinalizedAmount) AS FinalizedAmoun' +
      't'#13#10#9#9',SUM(RC.ProductAmount) AS ProductAmount'#13#10#9#9',SUM(RC.InstallA' +
      'mount) AS InstallAmout'#13#10#9#9',SUM(RC.SalesTax) AS SalesTaxAmount'#13#10#9 +
      #9',SUM(RC.DiscountAmount) AS DiscountAmount'#13#10#9#9',SUM(ISNULL(RC.Fin' +
      'alizedAmount,0) - ISNULL(RC.DiscountAmount,0)) AS LessDiscount'#13#10 +
      #9#9',SUM(RC.POCost) AS POTotalCost'#13#10#9#9',SUM(RC.POProductCost) AS PO' +
      'ProductCost'#13#10#9#9',SUM(RC.POInstallCost) AS POInstallCost'#13#10#9#9',SUM(R' +
      'C.POInstallCostIn) AS POInstallCostIn'#13#10#9#9',SUM((ISNULL(RC.POProdu' +
      'ctCost,0) + ISNULL(RC.POInstallCost,0) + ISNULL(RC.DiscountAmoun' +
      't,0))) AS TotalCost'#13#10'   '#9#9',SUM(RC.POProduct) AS POProductCount'#13#10 +
      #9#9',SUM(RC.POInstall) AS POInstallCount'#13#10#9#9',SUM(RC.POInstallIn) A' +
      'S POInstallCountIn'#13#10#9#9',SUM(RC.POProduct+RC.POInstall) AS TotalPO' +
      'Count'#13#10#9#9',SUM(ISNULL(RC.FinalizedAmount,0)-(ISNULL(RC.POProductC' +
      'ost,0)+ISNULL(RC.DiscountAmount,0)+ISNULL(RC.POInstallCost,0)+IS' +
      'NULL(RC.SalesTax,0))) AS GrossProfit'#13#10#9#9',(CASE WHEN SUM(RC.Final' +
      'izedAmount) <> 0 THEN ((ISNULL(SUM(RC.FinalizedAmount),0) - (ISN' +
      'ULL(SUM(RC.POProductCost),0) + ISNULL(SUM(RC.DiscountAmount),0) ' +
      ' + ISNULL(SUM(RC.POInstallCost),0)+ISNULL(SUM(SalesTax),0)))) / ' +
      'SUM(RC.FinalizedAmount) ELSE 0 END) * 100 AS Margin'#13#10#9#9',CAST(RIG' +
      'HT('#39'00'#39'+CAST(MONTH('#13#10#9#9#9'CASE'#13#10#9#9#9#9'WHEN CostDate IS NOT NULL THEN' +
      ' CostDate'#13#10#9#9#9#9'WHEN CostDate IS NULL AND ISNULL(DateIssued,0) <=' +
      ' ISNULL(InstalledDate,0) THEN InstalledDate'#13#10#9#9#9'END) AS VARCHAR(' +
      '2)),2) +'#39'/01/'#39'+ RIGHT('#39'0000'#39'+CAST(YEAR('#13#10#9#9#9'CASE'#13#10#9#9#9#9'WHEN CostD' +
      'ate IS NOT NULL THEN CostDate'#13#10#9#9#9#9'WHEN CostDate IS NULL AND ISN' +
      'ULL(DateIssued,0) <= ISNULL(InstalledDate,0) THEN InstalledDate'#13 +
      #10#9#9#9'END) AS VARCHAR(4)),4) AS DATETIME) AS AccruedDate'#13#10#13#10#9'FROM ' +
      '@REVCOST RC'#13#10#9#9'INNER JOIN PCJobData JD On JD.ID = RC.JobID'#13#10#9#9'LE' +
      'FT OUTER JOIN CounterTopMarginComments SSMC ON SSMC.CounterTopID' +
      ' = RC.ID AND RC.ProductLineID = 3'#13#10#9#9'LEFT OUTER JOIN TileMarginC' +
      'omments TMC ON TMC.TileID = RC.ID AND RC.ProductLineID = 5'#13#10#9#9'LE' +
      'FT OUTER JOIN WoodMarginComments WMC ON WMC.WoodID = RC.ID AND R' +
      'C.ProductLineID = 6'#13#10#9#9'LEFT OUTER JOIN CarpetMarginComments CMC ' +
      'ON CMC.CarpetID = RC.ID AND RC.ProductLineID = 7'#13#10#9#9'LEFT OUTER J' +
      'OIN WindowMarginComments WCMC ON WCMC.WindowID = RC.ID AND RC.Pr' +
      'oductLineID = 8'#13#10#9#9'LEFT OUTER JOIN DesignMarginComments DMC ON D' +
      'MC.DesignID = RC.ID AND RC.ProductLineID = 9'#13#10#9'WHERE CAST(RIGHT(' +
      #39'00'#39'+CAST(MONTH('#13#10#9#9#9'CASE'#13#10#9#9#9#9'WHEN CostDate IS NOT NULL THEN Co' +
      'stDate'#13#10#9#9#9#9'WHEN CostDate IS NULL AND ISNULL(DateIssued,0) <= IS' +
      'NULL(InstalledDate,0) THEN InstalledDate'#13#10#9#9#9'END) AS VARCHAR(2))' +
      ',2) +'#39'/01/'#39'+ RIGHT('#39'0000'#39'+CAST(YEAR('#13#10#9#9#9'CASE'#13#10#9#9#9#9'WHEN CostDate' +
      ' IS NOT NULL THEN CostDate'#13#10#9#9#9#9'WHEN CostDate IS NULL AND ISNULL' +
      '(DateIssued,0) <= ISNULL(InstalledDate,0) THEN InstalledDate'#13#10#9#9 +
      #9'END) AS VARCHAR(4)),4) AS DATETIME) IS NOT NULL'#13#10#9'GROUP BY'#13#10#9#9'C' +
      'AST(JD.ID AS VARCHAR(10)) + CAST(RC.ID AS VARCHAR(10))'#13#10#9#9',JD.ID' +
      #13#10#9#9',JD.JobNum'#13#10#9#9',JD.Part'#13#10#9#9',JD.Contractor'#13#10#9#9',JD.Job_Name'#13#10#9#9 +
      ',JD.Job_Location'#13#10#9#9',JD.Sales_Initial'#13#10#9#9',JD.PDSSalesRep'#13#10#9#9',JD.' +
      'JobFolderLink'#13#10#9#9',RC.ID'#13#10#9#9',RC.Description'#13#10#9#9',RC.SalesRep'#13#10#9#9',R' +
      'C.ProductLine'#13#10#9#9',RC.ProductLineID'#13#10#9#9',CASE '#13#10#9#9#9'WHEN RC.Product' +
      'LineID = 3 THEN CAST(SSMC.Comments AS VARCHAR(200)) '#13#10#9#9#9'WHEN RC' +
      '.ProductLineID = 5 THEN CAST(TMC.Comments AS VARCHAR(200)) '#13#10#9#9#9 +
      'WHEN RC.ProductLineID = 6 THEN CAST(WMC.Comments AS VARCHAR(200)' +
      ') '#13#10#9#9#9'WHEN RC.ProductLineID = 7 THEN CAST(CMC.Comments AS VARCH' +
      'AR(200)) '#13#10#9#9#9'WHEN RC.ProductLineID = 8 THEN CAST(WCMC.Comments ' +
      'AS VARCHAR(200)) '#13#10#9#9#9'WHEN RC.ProductLineID = 9 THEN CAST(DMC.Co' +
      'mments AS VARCHAR(200)) '#13#10#9#9'END'#13#10#9#9',RIGHT('#39'00'#39'+CAST(MONTH('#13#10#9#9#9'C' +
      'ASE'#13#10#9#9#9#9'WHEN CostDate IS NOT NULL THEN CostDate'#13#10#9#9#9#9'WHEN CostD' +
      'ate IS NULL AND ISNULL(DateIssued,0) <= ISNULL(InstalledDate,0) ' +
      'THEN InstalledDate'#13#10#9#9#9'END) AS VARCHAR(2)),2) + '#39'/01/'#39'+RIGHT('#39'00' +
      '00'#39'+CAST(YEAR('#13#10#9#9#9'CASE'#13#10#9#9#9#9'WHEN CostDate IS NOT NULL THEN Cost' +
      'Date'#13#10#9#9#9#9'WHEN CostDate IS NULL AND ISNULL(DateIssued,0) <= ISNU' +
      'LL(InstalledDate,0) THEN InstalledDate'#13#10#9#9#9'END ) AS VARCHAR(4)),' +
      '4)'#13#10#9') AS PRT'#13#10
    Parameters = <>
    Left = 392
    Top = 240
  end
  object dsSSPL: TDataSource
    DataSet = qrySSPL
    Left = 392
    Top = 288
  end
end
