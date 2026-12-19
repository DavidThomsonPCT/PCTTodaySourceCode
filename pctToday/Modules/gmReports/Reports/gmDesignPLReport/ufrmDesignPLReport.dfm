inherited frmDesignPLReport: TfrmDesignPLReport
  Left = 1980
  Top = 25
  Caption = 'Design P&L Report'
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
  object grdDSPL: TcxGrid [2]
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
    object tvDSPL: TcxGridDBTableView
      OnMouseDown = tvDSPLMouseDown
      FilterBox.Visible = fvAlways
      OnCellDblClick = tvDSPLCellDblClick
      OnEditing = tvDSPLEditing
      DataController.DataSource = dsDSPL
      DataController.KeyFieldNames = 'JobFolderLink'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvDSPLJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvDSPLFinalizedAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
        end
        item
          Format = ',0.00%;(,0.00%)'
          Kind = skAverage
          Position = spFooter
          Column = tvDSPLMargin
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvDSPLProductAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvDSPLFinalizedAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvDSPLInstallAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvDSPLTotalCost
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = tvDSPLProductPOCount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvDSPLProductPOCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvDSPLDesignDiscount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = tvDSPLInstallPOCount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvDSPLInstallPOCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvDSPLGrossProfit
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvDSPLJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvDSPLFinalizedAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
        end
        item
          Format = ',0.00%;(,0.00%)'
          Kind = skAverage
          Column = tvDSPLMargin
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvDSPLProductAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvDSPLFinalizedAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvDSPLInstallAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvDSPLTotalCost
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = tvDSPLProductPOCount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvDSPLProductPOCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvDSPLDesignDiscount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = tvDSPLInstallPOCount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvDSPLInstallPOCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvDSPLGrossProfit
        end>
      DataController.Summary.OnAfterSummary = tvDSPLDataControllerSummaryAfterSummary
      DataController.OnCompare = tvDSPLDataControllerCompare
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
      Styles.ContentOdd = dmDesignPLReport.styOddRow
      OnCustomDrawColumnHeader = tvDSPLCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvDSPLCustomDrawGroupCell
      object tvDSPLDesignID: TcxGridDBColumn
        Caption = 'Counter Top ID'
        DataBinding.FieldName = 'DesignID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvDSPLJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvDSPLJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvDSPLPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 30
      end
      object tvDSPLContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvDSPLJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvDSPLJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvDSPLSSJobDescription: TcxGridDBColumn
        Caption = 'Design Job Description'
        DataBinding.FieldName = 'ProductJobDescription'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvDSPLPCTJobRep: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'PCTJobRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvDSPLSSSalesRep: TcxGridDBColumn
        Caption = 'DS. Sales Rep'
        DataBinding.FieldName = 'ProductSalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvDSPLAccruedDate: TcxGridDBColumn
        Caption = 'Installed Month'
        DataBinding.FieldName = 'AccruedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/yyyy'
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object tvDSPLFinalizedAmount: TcxGridDBColumn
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
      object tvDSPLProductAmount: TcxGridDBColumn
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
      object tvDSPLInstallAmount: TcxGridDBColumn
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
      object tvDSPLTotalCost: TcxGridDBColumn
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
      object tvDSPLProductPOCount: TcxGridDBColumn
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
      object tvDSPLProductPOCost: TcxGridDBColumn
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
      object tvDSPLDesignDiscount: TcxGridDBColumn
        Caption = 'Design Discount'
        DataBinding.FieldName = 'DesignDiscount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvDSPLInstallPOCount: TcxGridDBColumn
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
      object tvDSPLInstallPOCost: TcxGridDBColumn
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
      object tvDSPLGrossProfit: TcxGridDBColumn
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
      object tvDSPLMargin: TcxGridDBColumn
        DataBinding.FieldName = 'Margin'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = ',0.00%;(,0.00%)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvDSPLMarginStylesGetContentStyle
        Width = 55
      end
      object tvDSPLComments: TcxGridDBColumn
        Caption = 'Margin Comments'
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvDSPLJobFolderLink: TcxGridDBColumn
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
      object tvDSPLFinalized_Sales: TcxGridDBColumn
        Caption = 'Cabinet Finalized Sales'
        DataBinding.FieldName = 'Finalized_Sales'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
    end
    object lvDSPL: TcxGridLevel
      GridView = tvDSPL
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
      Images = dmDesignPLReport.imgList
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
        GridLink = grdDSPL
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdDSPL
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
      Caption = 'Design Service'
      Color = 33603839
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
    Grid = grdDSPL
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
      Component = grdDSPL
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
      ReportDocument.CreationDate = 45008.626082777780000000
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
  object popDesignShipped: TPopupMenu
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
  object qryDSPL: TADODataSet
    Connection = dmDesignPLReport.dbMPCS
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
      '--------------------------- */'#13#10#13#10'INSERT INTO @REVCOST (JobID,ID' +
      ',FinalizedAmount,ProductAmount,SalesTax,InstallAmount,DiscountAm' +
      'ount,OrderCompleteDate,ShippedDate,InstalledDate,Description,Sal' +
      'esRep,ProductLine,ProductLineID,AccruedDate)'#13#10'SELECT '#13#10#9' JobID'#13#10 +
      #9',ID AS DesignID'#13#10'    ,Finalized_Amount'#13#10#9',ProductAmount'#13#10#9',0'#13#10' ' +
      '   ,InstallAmount'#13#10#9',DiscountAmount'#13#10#9',OrderComplete_Date AS Ord' +
      'erCompleteDate'#13#10#9',DeliveryInstall_Complete AS ShippedDate'#13#10#9',Ins' +
      'tallInspected_Complete AS InstalledDate'#13#10#9',CAST(Description AS V' +
      'ARCHAR(200)) AS Description'#13#10#9',SalesRep'#13#10#9','#39'6 - Design Services'#39 +
      ' AS ProductLine'#13#10#9',9 AS ProductLineID'#13#10#9',InstallInspected_Comple' +
      'te AS AccruedDate'#13#10'FROM Design_Jobs'#13#10'WHERE InstallInspected_Comp' +
      'lete IS NOT NULL'#13#10#13#10'/* -----------------------------------------' +
      '---------- */'#13#10'/* -----Cost-------------------------------------' +
      '----- */'#13#10'/* ---------------------------------------------------' +
      ' */'#13#10#13#10'INSERT INTO @REVCOST (JobID,ID,POCost,POProductCost,POIns' +
      'tallCost,POInstallCostIn,POProduct,POInstall,POInstallIn,CostDat' +
      'e,DateIssued,OrderCompleteDate,ShippedDate,InstalledDate,Descrip' +
      'tion,SalesRep,ProductLine,ProductLineID,AccruedDate)'#13#10'SELECT '#13#10#9 +
      'PO.JobID'#13#10#9',AJ.ID AS ProductID'#13#10#9',PO.Amount AS POCost '#13#10#9',CASE W' +
      'HEN ISNULL(InstallPO,0) = 0 THEN PO.Amount END AS POProductCost'#13 +
      #10#9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) <> 1' +
      '48 THEN PO.Amount END AS POInstallCost'#13#10#9',CASE WHEN ISNULL(Insta' +
      'llPO,0) = 1 AND ISNULL(VendorID,0) = 148 THEN PO.Amount END AS P' +
      'OInstallCostIn'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 ELSE ' +
      '0  END AS POProduct'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISN' +
      'ULL(VendorID,0) <> 148 THEN 1 ELSE 0 END AS POInstall'#13#10#9',CASE WH' +
      'EN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) = 148 THEN 1 E' +
      'LSE 0 END AS POInstallIn'#13#10#9',CostDate'#13#10#9',Date_Issued'#13#10#9',OrderComp' +
      'lete_Date AS OrderCompleteDate'#13#10#9',DeliveryInstall_Complete AS Sh' +
      'ippedDate'#13#10#9',InstallInspected_Complete AS InstalledDate'#13#10#9',CAST(' +
      'AJ.Description AS VARCHAR(200))'#13#10#9',SalesRep'#13#10#9','#39'6 - Design Servi' +
      'ces'#39' AS ProductLine'#13#10#9',9 AS ProductLineID'#13#10#9',CostDate AS Accrued' +
      'Date'#13#10'FROM _MTO_PurchaseOrders PO'#13#10#9'INNER JOIN Design_Jobs AJ ON' +
      ' AJ.JobID = PO.JobID AND InstallInspected_Complete IS NOT NULL'#13#10 +
      #9'LEFT OUTER JOIN ProductWorkOrders WO ON WO.ID = PO.WOID AND WO.' +
      'ProductLineID = PO.ProductLineID AND WO.ProductID = AJ.ID'#13#10'WHERE' +
      ' PO.ProductLineID = 9 AND PO.CancelledDate IS NULL AND ISNULL(WO' +
      '.TypeID,0) <> 3'#13#10#13#10'SELECT *'#13#10'FROM'#13#10#9'(SELECT'#13#10#9#9'CAST(JD.ID AS VAR' +
      'CHAR(10)) + CAST(RC.ID AS VARCHAR(10)) AS KeyField'#13#10#9#9',JD.ID AS ' +
      'JobID'#13#10#9#9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARC' +
      'HAR(10)) ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS ' +
      'JobNumPart'#13#10#9#9',JD.JobNum'#13#10#9#9',JD.Part'#13#10#9#9',JD.Contractor'#13#10#9#9',JD.Jo' +
      'b_Name'#13#10#9#9',JD.Job_Location'#13#10#9#9',JD.Sales_Initial AS PCTJobRep'#13#10#9#9 +
      ',JD.PDSSalesRep AS PDSJobRep'#13#10#9#9',JD.JobFolderLink'#13#10#9#9',RC.ID'#13#10#9#9',' +
      'RC.Description AS ProductJobDescription'#13#10#9#9',RC.SalesRep AS Produ' +
      'ctSalesRep'#13#10#9#9',RC.ProductLine'#13#10#9#9',RC.ProductLineID'#13#10#9#9',CASE '#13#10#9#9 +
      #9'WHEN RC.ProductLineID = 3 THEN '#39'1 - '#39' + RC.ProductLine '#13#10#9#9#9'WHE' +
      'N RC.ProductLineID = 5 THEN '#39'2 - '#39' + RC.ProductLine '#13#10#9#9#9'WHEN RC' +
      '.ProductLineID = 6 THEN '#39'3 - '#39' + RC.ProductLine '#13#10#9#9#9'WHEN RC.Pro' +
      'ductLineID = 7 THEN '#39'4 - '#39' + RC.ProductLine '#13#10#9#9#9'WHEN RC.Product' +
      'LineID = 8 THEN '#39'5 - '#39' + RC.ProductLine '#13#10#9#9#9'WHEN RC.ProductLine' +
      'ID = 9 THEN '#39'6 - '#39' + RC.ProductLine '#13#10#9#9' END AS ProdictLineSort'#13 +
      #10#9#9',CASE '#13#10#9#9#9'WHEN RC.ProductLineID = 3 THEN CAST(SSMC.Comments ' +
      'AS VARCHAR(200)) '#13#10#9#9#9'WHEN RC.ProductLineID = 5 THEN CAST(TMC.Co' +
      'mments AS VARCHAR(200)) '#13#10#9#9#9'WHEN RC.ProductLineID = 6 THEN CAST' +
      '(WMC.Comments AS VARCHAR(200)) '#13#10#9#9#9'WHEN RC.ProductLineID = 7 TH' +
      'EN CAST(CMC.Comments AS VARCHAR(200)) '#13#10#9#9#9'WHEN RC.ProductLineID' +
      ' = 8 THEN CAST(WCMC.Comments AS VARCHAR(200)) '#13#10#9#9#9'WHEN RC.Produ' +
      'ctLineID = 9 THEN CAST(DMC.Comments AS VARCHAR(200)) '#13#10#9#9'END AS ' +
      'Comments'#13#10#9#9',SUM(RC.FinalizedAmount) AS FinalizedAmount'#13#10#9#9',SUM(' +
      'RC.ProductAmount) AS ProductAmount'#13#10#9#9',SUM(RC.InstallAmount) AS ' +
      'InstallAmout'#13#10#9#9',SUM(RC.SalesTax) AS SalesTaxAmount'#13#10#9#9',SUM(RC.D' +
      'iscountAmount) AS DiscountAmount'#13#10#9#9',SUM(ISNULL(RC.FinalizedAmou' +
      'nt,0) - ISNULL(RC.DiscountAmount,0)) AS LessDiscount'#13#10#9#9',SUM(RC.' +
      'POCost) AS POTotalCost'#13#10#9#9',SUM(RC.POProductCost) AS POProductCos' +
      't'#13#10#9#9',SUM(RC.POInstallCost) AS POInstallCost'#13#10#9#9',SUM(RC.POInstal' +
      'lCostIn) AS POInstallCostIn'#13#10#9#9',SUM((ISNULL(RC.POProductCost,0) ' +
      '+ ISNULL(RC.POInstallCost,0) + ISNULL(RC.DiscountAmount,0))) AS ' +
      'TotalCost'#13#10'   '#9#9',SUM(RC.POProduct) AS POProductCount'#13#10#9#9',SUM(RC.' +
      'POInstall) AS POInstallCount'#13#10#9#9',SUM(RC.POInstallIn) AS POInstal' +
      'lCountIn'#13#10#9#9',SUM(RC.POProduct+RC.POInstall) AS TotalPOCount'#13#10#9#9',' +
      'SUM(ISNULL(RC.FinalizedAmount,0)-(ISNULL(RC.POProductCost,0)+ISN' +
      'ULL(RC.DiscountAmount,0)+ISNULL(RC.POInstallCost,0)+ISNULL(RC.Sa' +
      'lesTax,0))) AS GrossProfit'#13#10#9#9',(CASE WHEN SUM(RC.FinalizedAmount' +
      ') <> 0 THEN ((ISNULL(SUM(RC.FinalizedAmount),0) - (ISNULL(SUM(RC' +
      '.POProductCost),0) + ISNULL(SUM(RC.DiscountAmount),0)  + ISNULL(' +
      'SUM(RC.POInstallCost),0)+ISNULL(SUM(SalesTax),0)))) / SUM(RC.Fin' +
      'alizedAmount) ELSE 0 END) * 100 AS Margin'#13#10#9#9',CAST(RIGHT('#39'00'#39'+CA' +
      'ST(MONTH('#13#10#9#9#9'CASE'#13#10#9#9#9#9'WHEN CostDate IS NOT NULL THEN CostDate'#13 +
      #10#9#9#9#9'WHEN CostDate IS NULL AND ISNULL(DateIssued,0) <= ISNULL(In' +
      'stalledDate,0) THEN InstalledDate'#13#10#9#9#9'END) AS VARCHAR(2)),2) +'#39'/' +
      '01/'#39'+ RIGHT('#39'0000'#39'+CAST(YEAR('#13#10#9#9#9'CASE'#13#10#9#9#9#9'WHEN CostDate IS NOT' +
      ' NULL THEN CostDate'#13#10#9#9#9#9'WHEN CostDate IS NULL AND ISNULL(DateIs' +
      'sued,0) <= ISNULL(InstalledDate,0) THEN InstalledDate'#13#10#9#9#9'END) A' +
      'S VARCHAR(4)),4) AS DATETIME) AS AccruedDate'#13#10#13#10#9'FROM @REVCOST R' +
      'C'#13#10#9#9'INNER JOIN PCJobData JD On JD.ID = RC.JobID'#13#10#9#9'LEFT OUTER J' +
      'OIN CounterTopMarginComments SSMC ON SSMC.CounterTopID = RC.ID A' +
      'ND RC.ProductLineID = 3'#13#10#9#9'LEFT OUTER JOIN TileMarginComments TM' +
      'C ON TMC.TileID = RC.ID AND RC.ProductLineID = 5'#13#10#9#9'LEFT OUTER J' +
      'OIN WoodMarginComments WMC ON WMC.WoodID = RC.ID AND RC.ProductL' +
      'ineID = 6'#13#10#9#9'LEFT OUTER JOIN CarpetMarginComments CMC ON CMC.Car' +
      'petID = RC.ID AND RC.ProductLineID = 7'#13#10#9#9'LEFT OUTER JOIN Window' +
      'MarginComments WCMC ON WCMC.WindowID = RC.ID AND RC.ProductLineI' +
      'D = 8'#13#10#9#9'LEFT OUTER JOIN DesignMarginComments DMC ON DMC.DesignI' +
      'D = RC.ID AND RC.ProductLineID = 9'#13#10#9'WHERE CAST(RIGHT('#39'00'#39'+CAST(' +
      'MONTH('#13#10#9#9#9'CASE'#13#10#9#9#9#9'WHEN CostDate IS NOT NULL THEN CostDate'#13#10#9#9 +
      #9#9'WHEN CostDate IS NULL AND ISNULL(DateIssued,0) <= ISNULL(Insta' +
      'lledDate,0) THEN InstalledDate'#13#10#9#9#9'END) AS VARCHAR(2)),2) +'#39'/01/' +
      #39'+ RIGHT('#39'0000'#39'+CAST(YEAR('#13#10#9#9#9'CASE'#13#10#9#9#9#9'WHEN CostDate IS NOT NU' +
      'LL THEN CostDate'#13#10#9#9#9#9'WHEN CostDate IS NULL AND ISNULL(DateIssue' +
      'd,0) <= ISNULL(InstalledDate,0) THEN InstalledDate'#13#10#9#9#9'END) AS V' +
      'ARCHAR(4)),4) AS DATETIME) IS NOT NULL'#13#10#9'GROUP BY'#13#10#9#9'CAST(JD.ID ' +
      'AS VARCHAR(10)) + CAST(RC.ID AS VARCHAR(10))'#13#10#9#9',JD.ID'#13#10#9#9',JD.Jo' +
      'bNum'#13#10#9#9',JD.Part'#13#10#9#9',JD.Contractor'#13#10#9#9',JD.Job_Name'#13#10#9#9',JD.Job_Lo' +
      'cation'#13#10#9#9',JD.Sales_Initial'#13#10#9#9',JD.PDSSalesRep'#13#10#9#9',JD.JobFolderL' +
      'ink'#13#10#9#9',RC.ID'#13#10#9#9',RC.Description'#13#10#9#9',RC.SalesRep'#13#10#9#9',RC.ProductL' +
      'ine'#13#10#9#9',RC.ProductLineID'#13#10#9#9',CASE '#13#10#9#9#9'WHEN RC.ProductLineID = 3' +
      ' THEN CAST(SSMC.Comments AS VARCHAR(200)) '#13#10#9#9#9'WHEN RC.ProductLi' +
      'neID = 5 THEN CAST(TMC.Comments AS VARCHAR(200)) '#13#10#9#9#9'WHEN RC.Pr' +
      'oductLineID = 6 THEN CAST(WMC.Comments AS VARCHAR(200)) '#13#10#9#9#9'WHE' +
      'N RC.ProductLineID = 7 THEN CAST(CMC.Comments AS VARCHAR(200)) '#13 +
      #10#9#9#9'WHEN RC.ProductLineID = 8 THEN CAST(WCMC.Comments AS VARCHAR' +
      '(200)) '#13#10#9#9#9'WHEN RC.ProductLineID = 9 THEN CAST(DMC.Comments AS ' +
      'VARCHAR(200)) '#13#10#9#9'END'#13#10#9#9',RIGHT('#39'00'#39'+CAST(MONTH('#13#10#9#9#9'CASE'#13#10#9#9#9#9'W' +
      'HEN CostDate IS NOT NULL THEN CostDate'#13#10#9#9#9#9'WHEN CostDate IS NUL' +
      'L AND ISNULL(DateIssued,0) <= ISNULL(InstalledDate,0) THEN Insta' +
      'lledDate'#13#10#9#9#9'END) AS VARCHAR(2)),2) + '#39'/01/'#39'+RIGHT('#39'0000'#39'+CAST(Y' +
      'EAR('#13#10#9#9#9'CASE'#13#10#9#9#9#9'WHEN CostDate IS NOT NULL THEN CostDate'#13#10#9#9#9#9 +
      'WHEN CostDate IS NULL AND ISNULL(DateIssued,0) <= ISNULL(Install' +
      'edDate,0) THEN InstalledDate'#13#10#9#9#9'END ) AS VARCHAR(4)),4)'#13#10#9') AS ' +
      'PRT'#13#10
    Parameters = <>
    Left = 376
    Top = 224
  end
  object dsDSPL: TDataSource
    DataSet = qryDSPL
    Left = 376
    Top = 272
  end
end
