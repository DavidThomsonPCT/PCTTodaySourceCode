inherited frmWindowPLReport: TfrmWindowPLReport
  Left = 1980
  Top = 25
  Caption = 'Window P&L Report'
  ClientHeight = 676
  ClientWidth = 1201
  Position = poMainFormCenter
  WindowState = wsMaximized
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1219
  ExplicitHeight = 717
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 657
    Width = 1201
    ExplicitTop = 657
    ExplicitWidth = 1201
  end
  object cxTabControl1: TcxTabControl [1]
    Left = 0
    Top = 41
    Width = 1201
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
    ClientRectRight = 1197
    ClientRectTop = 24
  end
  object grdWCPL: TcxGrid [2]
    Left = 0
    Top = 65
    Width = 1201
    Height = 592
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
    object tvWCPL: TcxGridDBTableView
      OnMouseDown = tvWCPLMouseDown
      FilterBox.Visible = fvAlways
      OnCellDblClick = tvWCPLCellDblClick
      OnEditing = tvWCPLEditing
      DataController.DataSource = dsWCPL
      DataController.KeyFieldNames = 'JobFolderLink'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvWCPLJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvWCPLFinalizedAmount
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
          Column = tvWCPLMargin
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvWCPLProductAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvWCPLFinalizedAmount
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
          Column = tvWCPLInstallAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvWCPLTotalCost
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = tvWCPLProductPOCount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvWCPLProductPOCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvWCPLWindowDiscount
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
          Column = tvWCPLInstallPOCount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvWCPLInstallPOCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvWCPLGrossProfit
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvWCPLFreightAmout
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvWCPLSalesTaxAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvWCPLSalesTaxCost
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvWCPLJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvWCPLFinalizedAmount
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
          Column = tvWCPLMargin
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvWCPLProductAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvWCPLFinalizedAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvWCPLInstallAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvWCPLTotalCost
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = tvWCPLProductPOCount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvWCPLProductPOCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvWCPLWindowDiscount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = tvWCPLInstallPOCount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvWCPLInstallPOCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvWCPLGrossProfit
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvWCPLFreightAmout
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvWCPLSalesTaxAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvWCPLSalesTaxCost
        end>
      DataController.Summary.OnAfterSummary = tvWCPLDataControllerSummaryAfterSummary
      DataController.OnCompare = tvWCPLDataControllerCompare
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
      Styles.ContentOdd = dmWindowPLReport.styOddRow
      OnCustomDrawColumnHeader = tvWCPLCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvWCPLCustomDrawGroupCell
      object tvWCPLWindowID: TcxGridDBColumn
        Caption = 'Counter Top ID'
        DataBinding.FieldName = 'WindowID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvWCPLJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvWCPLJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvWCPLPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 30
      end
      object tvWCPLContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvWCPLJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvWCPLJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvWCPLSSJobDescription: TcxGridDBColumn
        Caption = 'Window Job Description'
        DataBinding.FieldName = 'ProductJobDescription'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvWCPLPCTJobRep: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'PCTJobRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvWCPLSSSalesRep: TcxGridDBColumn
        Caption = 'FL. Sales Rep'
        DataBinding.FieldName = 'ProductSalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvWCPLAccruedDate: TcxGridDBColumn
        Caption = 'Installed Month'
        DataBinding.FieldName = 'AccruedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/yyyy'
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object tvWCPLFinalizedAmount: TcxGridDBColumn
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
      object tvWCPLProductAmount: TcxGridDBColumn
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
      object tvWCPLFreightAmout: TcxGridDBColumn
        Caption = 'Freight Amout'
        DataBinding.FieldName = 'FreightAmout'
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
      object tvWCPLSalesTaxAmount: TcxGridDBColumn
        Caption = 'Sales Tax Amount'
        DataBinding.FieldName = 'SalesTaxAmount'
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
      object tvWCPLInstallAmount: TcxGridDBColumn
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
      object tvWCPLTotalCost: TcxGridDBColumn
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
      object tvWCPLProductPOCount: TcxGridDBColumn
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
      object tvWCPLProductPOCost: TcxGridDBColumn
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
      object tvWCPLWindowDiscount: TcxGridDBColumn
        Caption = 'Window Discount'
        DataBinding.FieldName = 'WindowDiscount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWCPLSalesTaxCost: TcxGridDBColumn
        Caption = 'Sales Tax Amount'
        DataBinding.FieldName = 'SalesTaxAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvWCPLInstallPOCount: TcxGridDBColumn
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
      object tvWCPLInstallPOCost: TcxGridDBColumn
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
      object tvWCPLGrossProfit: TcxGridDBColumn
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
      object tvWCPLMargin: TcxGridDBColumn
        DataBinding.FieldName = 'Margin'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = ',0.00%;(,0.00%)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvWCPLMarginStylesGetContentStyle
        Width = 60
      end
      object tvWCPLComments: TcxGridDBColumn
        Caption = 'Margin Comments'
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvWCPLJobFolderLink: TcxGridDBColumn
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
    end
    object lvWCPL: TcxGridLevel
      GridView = tvWCPL
    end
  end
  object pnlToolBar: TPanel [3]
    Left = 0
    Top = 0
    Width = 1201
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
      Images = dmWindowPLReport.imgList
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
        GridLink = grdWCPL
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdWCPL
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
      Left = 983
      Top = 1
      Width = 217
      Height = 39
      Align = alRight
      Caption = 'Window Covering'
      Color = 546815685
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
    Grid = grdWCPL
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
      Component = grdWCPL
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
      ReportDocument.CreationDate = 45008.625697800930000000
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
  object popWindowShipped: TPopupMenu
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
  object qryWCPL: TADODataSet
    Connection = dmWindowPLReport.dbMPCS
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
      'ID AS WindowID'#13#10'    ,Finalized_Amount'#13#10#9',ProductAmount'#13#10#9',SalesT' +
      'axAmount'#13#10'    ,InstallAmount'#13#10#9',DiscountAmount'#13#10#9',OrderComplete_' +
      'Date AS OrderCompleteDate'#13#10#9',DeliveryInstall_Complete AS Shipped' +
      'Date'#13#10#9',InstallInspected_Complete AS InstalledDate'#13#10#9',CAST(Descr' +
      'iption AS VARCHAR(200)) AS Description'#13#10#9',SalesRep'#13#10#9','#39'7 - Windo' +
      'w Covering'#39' AS ProductLine'#13#10#9',8 AS ProductLineID'#13#10#9',InstallInspe' +
      'cted_Complete AS AccruedDate'#13#10'FROM Window_Jobs'#13#10'WHERE InstallIns' +
      'pected_Complete IS NOT NULL'#13#10#13#10'/* ------------------------------' +
      '--------------------- */'#13#10'/* -----Cost--------------------------' +
      '---------------- */'#13#10'/* ----------------------------------------' +
      '----------- */'#13#10'INSERT INTO @REVCOST (JobID,ID,POCost,POProductC' +
      'ost,POInstallCost,POInstallCostIn,POProduct,POInstall,POInstallI' +
      'n,CostDate,DateIssued,OrderCompleteDate,ShippedDate,InstalledDat' +
      'e,Description,SalesRep,ProductLine,ProductLineID,AccruedDate)'#13#10'S' +
      'ELECT '#13#10#9'PO.JobID'#13#10#9',AJ.ID AS ProductID'#13#10#9',PO.Amount AS POCost '#13 +
      #10#9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN PO.Amount END AS POPro' +
      'ductCost'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorI' +
      'D,0) <> 148 THEN PO.Amount END AS POInstallCost'#13#10#9',CASE WHEN ISN' +
      'ULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) = 148 THEN PO.Amount' +
      ' END AS POInstallCostIn'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 0 THE' +
      'N 1 ELSE 0  END AS POProduct'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = ' +
      '1 AND ISNULL(VendorID,0) <> 148 THEN 1 ELSE 0 END AS POInstall'#13#10 +
      #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) = 148' +
      ' THEN 1 ELSE 0 END AS POInstallIn'#13#10#9',CostDate'#13#10#9',Date_Issued'#13#10#9',' +
      'OrderComplete_Date AS OrderCompleteDate'#13#10#9',DeliveryInstall_Compl' +
      'ete AS ShippedDate'#13#10#9',InstallInspected_Complete AS InstalledDate' +
      #13#10#9',CAST(AJ.Description AS VARCHAR(200))'#13#10#9',SalesRep'#13#10#9','#39'7 - Win' +
      'dow Covering'#39' AS ProductLine'#13#10#9',8 AS ProductLineID'#13#10#9',CostDate A' +
      'S AccruedDate'#13#10'FROM _MTO_PurchaseOrders PO'#13#10#9'INNER JOIN Window_J' +
      'obs AJ ON AJ.JobID = PO.JobID AND InstallInspected_Complete IS N' +
      'OT NULL'#13#10#9'LEFT OUTER JOIN ProductWorkOrders WO ON WO.ID = PO.WOI' +
      'D AND WO.ProductLineID = PO.ProductLineID AND WO.ProductID = AJ.' +
      'ID'#13#10'WHERE PO.ProductLineID = 8 AND PO.CancelledDate IS NULL AND ' +
      'ISNULL(WO.TypeID,0) <> 3'#13#10#13#10'SELECT *'#13#10'FROM'#13#10#9'(SELECT'#13#10#9#9'CAST(JD.' +
      'ID AS VARCHAR(10)) + CAST(RC.ID AS VARCHAR(10)) AS KeyField'#13#10#9#9',' +
      'JD.ID AS JobID'#13#10#9#9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNu' +
      'm AS VARCHAR(10)) ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Par' +
      't END AS JobNumPart'#13#10#9#9',JD.JobNum'#13#10#9#9',JD.Part'#13#10#9#9',JD.Contractor'#13 +
      #10#9#9',JD.Job_Name'#13#10#9#9',JD.Job_Location'#13#10#9#9',JD.Sales_Initial AS PCTJ' +
      'obRep'#13#10#9#9',JD.PDSSalesRep AS PDSJobRep'#13#10#9#9',JD.JobFolderLink'#13#10#9#9',R' +
      'C.ID'#13#10#9#9',RC.Description AS ProductJobDescription'#13#10#9#9',RC.SalesRep' +
      ' AS ProductSalesRep'#13#10#9#9',RC.ProductLine'#13#10#9#9',RC.ProductLineID'#13#10#9#9',' +
      'CASE '#13#10#9#9#9'WHEN RC.ProductLineID = 3 THEN '#39'1 - '#39' + RC.ProductLine' +
      ' '#13#10#9#9#9'WHEN RC.ProductLineID = 5 THEN '#39'2 - '#39' + RC.ProductLine '#13#10#9 +
      #9#9'WHEN RC.ProductLineID = 6 THEN '#39'3 - '#39' + RC.ProductLine '#13#10#9#9#9'WH' +
      'EN RC.ProductLineID = 7 THEN '#39'4 - '#39' + RC.ProductLine '#13#10#9#9#9'WHEN R' +
      'C.ProductLineID = 8 THEN '#39'5 - '#39' + RC.ProductLine '#13#10#9#9#9'WHEN RC.Pr' +
      'oductLineID = 9 THEN '#39'6 - '#39' + RC.ProductLine '#13#10#9#9' END AS Prodict' +
      'LineSort'#13#10#9#9',CASE '#13#10#9#9#9'WHEN RC.ProductLineID = 3 THEN CAST(SSMC.' +
      'Comments AS VARCHAR(200)) '#13#10#9#9#9'WHEN RC.ProductLineID = 5 THEN CA' +
      'ST(TMC.Comments AS VARCHAR(200)) '#13#10#9#9#9'WHEN RC.ProductLineID = 6 ' +
      'THEN CAST(WMC.Comments AS VARCHAR(200)) '#13#10#9#9#9'WHEN RC.ProductLine' +
      'ID = 7 THEN CAST(CMC.Comments AS VARCHAR(200)) '#13#10#9#9#9'WHEN RC.Prod' +
      'uctLineID = 8 THEN CAST(WCMC.Comments AS VARCHAR(200)) '#13#10#9#9#9'WHEN' +
      ' RC.ProductLineID = 9 THEN CAST(DMC.Comments AS VARCHAR(200)) '#13#10 +
      #9#9'END AS Comments'#13#10#9#9',SUM(RC.FinalizedAmount) AS FinalizedAmount' +
      #13#10#9#9',SUM(RC.ProductAmount) AS ProductAmount'#13#10#9#9',SUM(RC.InstallAm' +
      'ount) AS InstallAmout'#13#10#9#9',SUM(RC.SalesTax) AS SalesTaxAmount'#13#10#9#9 +
      ',SUM(RC.DiscountAmount) AS DiscountAmount'#13#10#9#9',SUM(ISNULL(RC.Fina' +
      'lizedAmount,0) - ISNULL(RC.DiscountAmount,0)) AS LessDiscount'#13#10#9 +
      #9',SUM(RC.POCost) AS POTotalCost'#13#10#9#9',SUM(RC.POProductCost) AS POP' +
      'roductCost'#13#10#9#9',SUM(RC.POInstallCost) AS POInstallCost'#13#10#9#9',SUM(RC' +
      '.POInstallCostIn) AS POInstallCostIn'#13#10#9#9',SUM((ISNULL(RC.POProduc' +
      'tCost,0) + ISNULL(RC.POInstallCost,0) + ISNULL(RC.DiscountAmount' +
      ',0))) AS TotalCost'#13#10'   '#9#9',SUM(RC.POProduct) AS POProductCount'#13#10#9 +
      #9',SUM(RC.POInstall) AS POInstallCount'#13#10#9#9',SUM(RC.POInstallIn) AS' +
      ' POInstallCountIn'#13#10#9#9',SUM(RC.POProduct+RC.POInstall) AS TotalPOC' +
      'ount'#13#10#9#9',SUM(ISNULL(RC.FinalizedAmount,0)-(ISNULL(RC.POProductCo' +
      'st,0)+ISNULL(RC.DiscountAmount,0)+ISNULL(RC.POInstallCost,0)+ISN' +
      'ULL(RC.SalesTax,0))) AS GrossProfit'#13#10#9#9',(CASE WHEN SUM(RC.Finali' +
      'zedAmount) <> 0 THEN ((ISNULL(SUM(RC.FinalizedAmount),0) - (ISNU' +
      'LL(SUM(RC.POProductCost),0) + ISNULL(SUM(RC.DiscountAmount),0)  ' +
      '+ ISNULL(SUM(RC.POInstallCost),0)+ISNULL(SUM(SalesTax),0)))) / S' +
      'UM(RC.FinalizedAmount) ELSE 0 END) * 100 AS Margin'#13#10#9#9',CAST(RIGH' +
      'T('#39'00'#39'+CAST(MONTH('#13#10#9#9#9'CASE'#13#10#9#9#9#9'WHEN CostDate IS NOT NULL THEN ' +
      'CostDate'#13#10#9#9#9#9'WHEN CostDate IS NULL AND ISNULL(DateIssued,0) <= ' +
      'ISNULL(InstalledDate,0) THEN InstalledDate'#13#10#9#9#9'END) AS VARCHAR(2' +
      ')),2) +'#39'/01/'#39'+ RIGHT('#39'0000'#39'+CAST(YEAR('#13#10#9#9#9'CASE'#13#10#9#9#9#9'WHEN CostDa' +
      'te IS NOT NULL THEN CostDate'#13#10#9#9#9#9'WHEN CostDate IS NULL AND ISNU' +
      'LL(DateIssued,0) <= ISNULL(InstalledDate,0) THEN InstalledDate'#13#10 +
      #9#9#9'END) AS VARCHAR(4)),4) AS DATETIME) AS AccruedDate'#13#10#13#10#9'FROM @' +
      'REVCOST RC'#13#10#9#9'INNER JOIN PCJobData JD On JD.ID = RC.JobID'#13#10#9#9'LEF' +
      'T OUTER JOIN CounterTopMarginComments SSMC ON SSMC.CounterTopID ' +
      '= RC.ID AND RC.ProductLineID = 3'#13#10#9#9'LEFT OUTER JOIN TileMarginCo' +
      'mments TMC ON TMC.TileID = RC.ID AND RC.ProductLineID = 5'#13#10#9#9'LEF' +
      'T OUTER JOIN WoodMarginComments WMC ON WMC.WoodID = RC.ID AND RC' +
      '.ProductLineID = 6'#13#10#9#9'LEFT OUTER JOIN CarpetMarginComments CMC O' +
      'N CMC.CarpetID = RC.ID AND RC.ProductLineID = 7'#13#10#9#9'LEFT OUTER JO' +
      'IN WindowMarginComments WCMC ON WCMC.WindowID = RC.ID AND RC.Pro' +
      'ductLineID = 8'#13#10#9#9'LEFT OUTER JOIN DesignMarginComments DMC ON DM' +
      'C.DesignID = RC.ID AND RC.ProductLineID = 9'#13#10#9'WHERE CAST(RIGHT('#39 +
      '00'#39'+CAST(MONTH('#13#10#9#9#9'CASE'#13#10#9#9#9#9'WHEN CostDate IS NOT NULL THEN Cos' +
      'tDate'#13#10#9#9#9#9'WHEN CostDate IS NULL AND ISNULL(DateIssued,0) <= ISN' +
      'ULL(InstalledDate,0) THEN InstalledDate'#13#10#9#9#9'END) AS VARCHAR(2)),' +
      '2) +'#39'/01/'#39'+ RIGHT('#39'0000'#39'+CAST(YEAR('#13#10#9#9#9'CASE'#13#10#9#9#9#9'WHEN CostDate ' +
      'IS NOT NULL THEN CostDate'#13#10#9#9#9#9'WHEN CostDate IS NULL AND ISNULL(' +
      'DateIssued,0) <= ISNULL(InstalledDate,0) THEN InstalledDate'#13#10#9#9#9 +
      'END) AS VARCHAR(4)),4) AS DATETIME) IS NOT NULL'#13#10#9'GROUP BY'#13#10#9#9'CA' +
      'ST(JD.ID AS VARCHAR(10)) + CAST(RC.ID AS VARCHAR(10))'#13#10#9#9',JD.ID'#13 +
      #10#9#9',JD.JobNum'#13#10#9#9',JD.Part'#13#10#9#9',JD.Contractor'#13#10#9#9',JD.Job_Name'#13#10#9#9',' +
      'JD.Job_Location'#13#10#9#9',JD.Sales_Initial'#13#10#9#9',JD.PDSSalesRep'#13#10#9#9',JD.J' +
      'obFolderLink'#13#10#9#9',RC.ID'#13#10#9#9',RC.Description'#13#10#9#9',RC.SalesRep'#13#10#9#9',RC' +
      '.ProductLine'#13#10#9#9',RC.ProductLineID'#13#10#9#9',CASE '#13#10#9#9#9'WHEN RC.ProductL' +
      'ineID = 3 THEN CAST(SSMC.Comments AS VARCHAR(200)) '#13#10#9#9#9'WHEN RC.' +
      'ProductLineID = 5 THEN CAST(TMC.Comments AS VARCHAR(200)) '#13#10#9#9#9'W' +
      'HEN RC.ProductLineID = 6 THEN CAST(WMC.Comments AS VARCHAR(200))' +
      ' '#13#10#9#9#9'WHEN RC.ProductLineID = 7 THEN CAST(CMC.Comments AS VARCHA' +
      'R(200)) '#13#10#9#9#9'WHEN RC.ProductLineID = 8 THEN CAST(WCMC.Comments A' +
      'S VARCHAR(200)) '#13#10#9#9#9'WHEN RC.ProductLineID = 9 THEN CAST(DMC.Com' +
      'ments AS VARCHAR(200)) '#13#10#9#9'END'#13#10#9#9',RIGHT('#39'00'#39'+CAST(MONTH('#13#10#9#9#9'CA' +
      'SE'#13#10#9#9#9#9'WHEN CostDate IS NOT NULL THEN CostDate'#13#10#9#9#9#9'WHEN CostDa' +
      'te IS NULL AND ISNULL(DateIssued,0) <= ISNULL(InstalledDate,0) T' +
      'HEN InstalledDate'#13#10#9#9#9'END) AS VARCHAR(2)),2) + '#39'/01/'#39'+RIGHT('#39'000' +
      '0'#39'+CAST(YEAR('#13#10#9#9#9'CASE'#13#10#9#9#9#9'WHEN CostDate IS NOT NULL THEN CostD' +
      'ate'#13#10#9#9#9#9'WHEN CostDate IS NULL AND ISNULL(DateIssued,0) <= ISNUL' +
      'L(InstalledDate,0) THEN InstalledDate'#13#10#9#9#9'END ) AS VARCHAR(4)),4' +
      ')'#13#10#9') AS PRT'#13#10
    Parameters = <>
    Left = 384
    Top = 200
  end
  object dsWCPL: TDataSource
    DataSet = qryWCPL
    Left = 384
    Top = 248
  end
end
