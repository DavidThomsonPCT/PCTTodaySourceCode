inherited frmProductsOrderedPLReport: TfrmProductsOrderedPLReport
  Left = 1980
  Top = 25
  Caption = 'PDS P&L (Ordered) Report'
  ClientHeight = 788
  ClientWidth = 1187
  Position = poMainFormCenter
  WindowState = wsMaximized
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1205
  ExplicitHeight = 829
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 769
    Width = 1187
    ExplicitTop = 769
    ExplicitWidth = 1187
  end
  object cxTabControl1: TcxTabControl [1]
    Left = 0
    Top = 41
    Width = 1187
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
    ClientRectRight = 1183
    ClientRectTop = 24
  end
  object grdPDSPL: TcxGrid [2]
    Left = 0
    Top = 65
    Width = 1187
    Height = 704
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
    object tvPDSPL: TcxGridDBTableView
      OnMouseDown = tvPDSPLMouseDown
      FilterBox.Visible = fvAlways
      OnCellDblClick = tvPDSPLCellDblClick
      OnEditing = tvPDSPLEditing
      DataController.DataSource = dsPDSPL
      DataController.KeyFieldNames = 'KeyField'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvPDSPLJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLFinalizedAmount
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
          Column = tvPDSPLMargin
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLProductAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLFinalizedAmount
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
          Column = tvPDSPLInstallAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLTotalCost
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLProductPOCount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLProductPOCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLWindowDiscount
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
          Column = tvPDSPLInstallPOCount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLInstallPOCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLGrossProfit
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLFreightAmout
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLSalesTaxAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPLSalesTaxCost
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvPDSPLJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSPLFinalizedAmount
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
          Column = tvPDSPLMargin
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSPLProductAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSPLFinalizedAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSPLInstallAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSPLTotalCost
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = tvPDSPLProductPOCount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSPLProductPOCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSPLWindowDiscount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = tvPDSPLInstallPOCount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSPLInstallPOCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSPLGrossProfit
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSPLFreightAmout
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSPLSalesTaxAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSPLSalesTaxCost
        end>
      DataController.Summary.OnAfterSummary = tvPDSPLDataControllerSummaryAfterSummary
      DataController.OnCompare = tvPDSPLDataControllerCompare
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
      Styles.ContentOdd = dmProductsOrderedPLReport.styOddRow
      OnCustomDrawColumnHeader = tvPDSPLCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvPDSPLCustomDrawGroupCell
      object tvPDSPLKeyField: TcxGridDBColumn
        Caption = 'Key Field'
        DataBinding.FieldName = 'KeyField'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 45
      end
      object tvPDSPLProductID: TcxGridDBColumn
        Caption = 'Product ID'
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPDSPLJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvPDSPLProductLineID: TcxGridDBColumn
        Caption = 'Product LineID'
        DataBinding.FieldName = 'ProductLineID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvPDSPLProductLineOrder: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'ProductLineOrder'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 85
      end
      object tvPDSPLProductLine: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'ProductLine'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvPDSPLProductLineStylesGetContentStyle
        Width = 85
      end
      object tvPDSPLJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvPDSPLPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 30
      end
      object tvPDSPLContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvPDSPLJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvPDSPLJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvPDSPLSSJobDescription: TcxGridDBColumn
        Caption = 'Product Job Description'
        DataBinding.FieldName = 'ProductJobDescription'
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvPDSPLPCTJobRep: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'PCTJobRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvPDSPLSSSalesRep: TcxGridDBColumn
        Caption = 'Product Sales Rep'
        DataBinding.FieldName = 'ProductSalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPDSPLAccruedDate: TcxGridDBColumn
        Caption = 'Ordered Month'
        DataBinding.FieldName = 'AccruedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/yyyy'
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object tvPDSPLFinalizedAmount: TcxGridDBColumn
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
      object tvPDSPLProductAmount: TcxGridDBColumn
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
      object tvPDSPLFreightAmout: TcxGridDBColumn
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
      object tvPDSPLSalesTaxAmount: TcxGridDBColumn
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
      object tvPDSPLInstallAmount: TcxGridDBColumn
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
      object tvPDSPLTotalCost: TcxGridDBColumn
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
      object tvPDSPLProductPOCount: TcxGridDBColumn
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
      object tvPDSPLProductPOCost: TcxGridDBColumn
        Caption = 'Material PO Cost'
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
      object tvPDSPLWindowDiscount: TcxGridDBColumn
        Caption = 'Product Discount'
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
      object tvPDSPLSalesTaxCost: TcxGridDBColumn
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
      object tvPDSPLInstallPOCount: TcxGridDBColumn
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
      object tvPDSPLInstallPOCost: TcxGridDBColumn
        Caption = 'Labor PO Cost'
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
      object tvPDSPLGrossProfit: TcxGridDBColumn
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
      object tvPDSPLMargin: TcxGridDBColumn
        DataBinding.FieldName = 'Margin'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = ',0.00%;(,0.00%)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvPDSPLMarginStylesGetContentStyle
        Width = 60
      end
      object tvPDSPLComments: TcxGridDBColumn
        Caption = 'Margin Comments'
        DataBinding.FieldName = 'Comments'
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvPDSPLJobFolderLink: TcxGridDBColumn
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
    object lvPDSPL: TcxGridLevel
      GridView = tvPDSPL
    end
  end
  object pnlToolBar: TPanel [3]
    Left = 0
    Top = 0
    Width = 1187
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
      Images = dmProductsOrderedPLReport.imgList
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
        GridLink = grdPDSPL
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPDSPL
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
      Left = 870
      Top = 1
      Width = 316
      Height = 39
      Align = alRight
      Caption = 'Products (Ordered) P&&L'
      Color = clActiveCaption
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
    Grid = grdPDSPL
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
      Component = grdPDSPL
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
      ReportDocument.CreationDate = 44916.292283402780000000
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
  object qryPDSPL: TADODataSet
    Connection = dmProductsOrderedPLReport.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @REVCOST TABLE (JobID INT'#13#10#9',ID INT'#13#10'    ,FinalizedAmoun' +
      't MONEY'#13#10#9',ProductAmount MONEY'#13#10#9',SalesTax MONEY'#13#10'    ,InstallAm' +
      'ount MONEY'#13#10#9',DiscountAmount MONEY'#13#10#9',POCost MONEY '#13#10#9',POProduct' +
      'Cost MONEY'#13#10#9',POInstallCost MONEY'#13#10#9',POProduct INT'#13#10#9',POInstall ' +
      'INT'#13#10#9',CostDate DATETIME'#13#10#9',DateIssued DATETIME'#13#10#9',OrderComplete' +
      'Date DATETIME'#13#10#9',ShippedDate DATETIME'#13#10#9',InstalledDate DATETIME'#13 +
      #10#9',Description VARCHAR(200)'#13#10#9',SalesRep VARCHAR(30)'#13#10#9',ProductLi' +
      'ne VARCHAR(50)'#13#10#9',ProductLineID INT'#13#10#9',AccruedDate DATETIME)'#13#10#13#10 +
      '/* ---------------------------------------------------- */'#13#10'/* -' +
      '----Sales------------------------------------------ */'#13#10'/* -----' +
      '----------------------------------------------- */'#13#10'INSERT INTO ' +
      '@REVCOST (JobID,ID,FinalizedAmount,ProductAmount,SalesTax,Instal' +
      'lAmount,DiscountAmount,OrderCompleteDate,ShippedDate,InstalledDa' +
      'te,Description,SalesRep,ProductLine,ProductLineID,AccruedDate)'#13#10 +
      'SELECT '#13#10#9' JobID'#13#10#9',ID AS CounterTopID'#13#10'    ,Finalized_Amount'#13#10#9 +
      ',ProductAmount'#13#10#9',SalesTaxAmount'#13#10'    ,InstallAmount'#13#10#9',Discount' +
      'Amount'#13#10#9',OrderComplete_Date AS OrderCompleteDate'#13#10#9',DeliveryIns' +
      'tall_Complete AS ShippedDate'#13#10#9',InstallInspected_Complete AS Ins' +
      'talledDate'#13#10#9',CAST(Description AS VARCHAR(200)) AS Description'#13#10 +
      #9',SalesRep'#13#10#9','#39'1 - Appliance'#39' AS ProductLine'#13#10#9',2 AS ProductLine' +
      'ID'#13#10#9',OrderComplete_Date AS AccruedDate'#13#10'FROM Appliance_Jobs'#13#10'WH' +
      'ERE OrderComplete_Date IS NOT NULL'#13#10#13#10'INSERT INTO @REVCOST (JobI' +
      'D,ID,FinalizedAmount,ProductAmount,SalesTax,InstallAmount,Discou' +
      'ntAmount,OrderCompleteDate,ShippedDate,InstalledDate,Description' +
      ',SalesRep,ProductLine,ProductLineID,AccruedDate)'#13#10'SELECT '#13#10#9' Job' +
      'ID'#13#10#9',ID AS CounterTopID'#13#10'    ,Finalized_Amount'#13#10#9',ProductAmount' +
      #13#10#9',0'#13#10'    ,InstallAmount'#13#10#9',DiscountAmount'#13#10#9',OrderComplete_Dat' +
      'e AS OrderCompleteDate'#13#10#9',DeliveryInstall_Complete AS ShippedDat' +
      'e'#13#10#9',InstallInspected_Complete AS InstalledDate'#13#10#9',CAST(Descript' +
      'ion AS VARCHAR(200)) AS Description'#13#10#9',SalesRep'#13#10#9','#39'2 - Solid Su' +
      'rface'#39' AS ProductLine'#13#10#9',3 AS ProductLineID'#13#10#9',OrderComplete_Dat' +
      'e AS AccruedDate'#13#10'FROM CounterTop_Jobs'#13#10'WHERE OrderComplete_Date' +
      ' IS NOT NULL'#13#10#13#10'INSERT INTO @REVCOST (JobID,ID,FinalizedAmount,P' +
      'roductAmount,SalesTax,InstallAmount,DiscountAmount,OrderComplete' +
      'Date,ShippedDate,InstalledDate,Description,SalesRep,ProductLine,' +
      'ProductLineID,AccruedDate)'#13#10'SELECT '#13#10#9' JobID'#13#10#9',ID AS TileID'#13#10'  ' +
      '  ,Finalized_Amount'#13#10#9',ProductAmount'#13#10#9',0'#13#10'    ,InstallAmount'#13#10#9 +
      ',DiscountAmount'#13#10#9',OrderComplete_Date AS OrderCompleteDate'#13#10#9',De' +
      'liveryInstall_Complete AS ShippedDate'#13#10#9',InstallInspected_Comple' +
      'te AS InstalledDate'#13#10#9',CAST(Description AS VARCHAR(200)) AS Desc' +
      'ription'#13#10#9',SalesRep'#13#10#9','#39'3 - Tile'#39' AS ProductLine'#13#10#9',5 AS Product' +
      'LineID'#13#10#9',OrderComplete_Date AS AccruedDate'#13#10'FROM Tile_Jobs'#13#10'WHE' +
      'RE OrderComplete_Date IS NOT NULL'#13#10#13#10'INSERT INTO @REVCOST (JobID' +
      ',ID,FinalizedAmount,ProductAmount,SalesTax,InstallAmount,Discoun' +
      'tAmount,OrderCompleteDate,ShippedDate,InstalledDate,Description,' +
      'SalesRep,ProductLine,ProductLineID,AccruedDate)'#13#10'SELECT '#13#10#9' JobI' +
      'D'#13#10#9',ID AS WoodID'#13#10'    ,Finalized_Amount'#13#10#9',ProductAmount'#13#10#9',0'#13#10 +
      '    ,InstallAmount'#13#10#9',DiscountAmount'#13#10#9',OrderComplete_Date AS Or' +
      'derCompleteDate'#13#10#9',DeliveryInstall_Complete AS ShippedDate'#13#10#9',In' +
      'stallInspected_Complete AS InstalledDate'#13#10#9',CAST(Description AS ' +
      'VARCHAR(200)) AS Description'#13#10#9',SalesRep'#13#10#9','#39'4 - Wood'#39' AS Produc' +
      'tLine'#13#10#9',6 AS ProductLineID'#13#10#9',OrderComplete_Date AS AccruedDate' +
      #13#10'FROM Wood_Jobs'#13#10'WHERE OrderComplete_Date IS NOT NULL'#13#10#13#10'INSERT' +
      ' INTO @REVCOST (JobID,ID,FinalizedAmount,ProductAmount,SalesTax,' +
      'InstallAmount,DiscountAmount,OrderCompleteDate,ShippedDate,Insta' +
      'lledDate,Description,SalesRep,ProductLine,ProductLineID,AccruedD' +
      'ate)'#13#10'SELECT '#13#10#9' JobID'#13#10#9',ID AS CarpetID'#13#10'    ,Finalized_Amount'#13 +
      #10#9',ProductAmount'#13#10#9',0'#13#10'    ,InstallAmount'#13#10#9',DiscountAmount'#13#10#9',O' +
      'rderComplete_Date AS OrderCompleteDate'#13#10#9',DeliveryInstall_Comple' +
      'te AS ShippedDate'#13#10#9',InstallInspected_Complete AS InstalledDate'#13 +
      #10#9',CAST(Description AS VARCHAR(200)) AS Description'#13#10#9',SalesRep'#13 +
      #10#9','#39'5 - Carpet'#39' AS ProductLine'#13#10#9',7 AS ProductLineID'#13#10#9',OrderCom' +
      'plete_Date AS AccruedDate'#13#10'FROM Carpet_Jobs'#13#10'WHERE OrderComplete' +
      '_Date IS NOT NULL'#13#10#13#10'INSERT INTO @REVCOST (JobID,ID,FinalizedAmo' +
      'unt,ProductAmount,SalesTax,InstallAmount,DiscountAmount,OrderCom' +
      'pleteDate,ShippedDate,InstalledDate,Description,SalesRep,Product' +
      'Line,ProductLineID,AccruedDate)'#13#10'SELECT '#13#10#9' JobID'#13#10#9',ID AS Windo' +
      'wID'#13#10'    ,Finalized_Amount'#13#10#9',ProductAmount'#13#10#9',SalesTaxAmount'#13#10' ' +
      '   ,InstallAmount'#13#10#9',DiscountAmount'#13#10#9',OrderComplete_Date AS Ord' +
      'erCompleteDate'#13#10#9',DeliveryInstall_Complete AS ShippedDate'#13#10#9',Ins' +
      'tallInspected_Complete AS InstalledDate'#13#10#9',CAST(Description AS V' +
      'ARCHAR(200)) AS Description'#13#10#9',SalesRep'#13#10#9','#39'7 - Window Covering'#39 +
      ' AS ProductLine'#13#10#9',8 AS ProductLineID'#13#10#9',OrderComplete_Date AS A' +
      'ccruedDate'#13#10'FROM Window_Jobs'#13#10'WHERE OrderComplete_Date IS NOT NU' +
      'LL'#13#10#13#10'INSERT INTO @REVCOST (JobID,ID,FinalizedAmount,ProductAmou' +
      'nt,SalesTax,InstallAmount,DiscountAmount,OrderCompleteDate,Shipp' +
      'edDate,InstalledDate,Description,SalesRep,ProductLine,ProductLin' +
      'eID,AccruedDate)'#13#10'SELECT '#13#10#9' JobID'#13#10#9',ID AS DesignID'#13#10'    ,Final' +
      'ized_Amount'#13#10#9',ProductAmount'#13#10#9',0'#13#10'    ,InstallAmount'#13#10#9',Discoun' +
      'tAmount'#13#10#9',OrderComplete_Date AS OrderCompleteDate'#13#10#9',DeliveryIn' +
      'stall_Complete AS ShippedDate'#13#10#9',InstallInspected_Complete AS In' +
      'stalledDate'#13#10#9',CAST(Description AS VARCHAR(200)) AS Description'#13 +
      #10#9',SalesRep'#13#10#9','#39'6 - Design Services'#39' AS ProductLine'#13#10#9',9 AS Prod' +
      'uctLineID'#13#10#9',OrderComplete_Date AS AccruedDate'#13#10'FROM Design_Jobs' +
      #13#10'WHERE OrderComplete_Date IS NOT NULL'#13#10#13#10'/* -------------------' +
      '-------------------------------- */'#13#10'/* -----Cost---------------' +
      '--------------------------- */'#13#10'/* -----------------------------' +
      '---------------------- */'#13#10'INSERT INTO @REVCOST (JobID, ID, POCo' +
      'st,POProductCost, POInstallCost, POProduct, POInstall,CostDate,D' +
      'ateIssued,OrderCompleteDate,ShippedDate,InstalledDate,Descriptio' +
      'n,SalesRep,ProductLine,ProductLineID,AccruedDate)'#13#10'SELECT '#13#10#9'PO.' +
      'JobID'#13#10#9',AJ.ID AS CounterTopID'#13#10#9',Amount AS POCost '#13#10#9',CASE WHEN' +
      ' ISNULL(InstallPO,0) = 0 THEN Amount END AS POProductCost'#13#10#9',CAS' +
      'E WHEN ISNULL(InstallPO,0) = 1 THEN Amount END AS POInstallCost'#13 +
      #10#9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0  END AS POPro' +
      'duct'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 THEN 1 ELSE 0 END AS P' +
      'OInstall'#13#10#9',CostDate'#13#10#9',Date_Issued'#13#10#9',OrderComplete_Date AS Ord' +
      'erCompleteDate'#13#10#9',DeliveryInstall_Complete AS ShippedDate'#13#10#9',Ins' +
      'tallInspected_Complete AS InstalledDate'#13#10#9',CAST(AJ.Description A' +
      'S VARCHAR(200))'#13#10#9',SalesRep'#13#10#9','#39'1 - Appliance'#39' AS ProductLine'#13#10#9 +
      ',2 AS ProductLineID'#13#10#9',CostDate AS AccruedDate'#13#10'FROM _MTO_Purcha' +
      'seOrders PO'#13#10#9'INNER JOIN Appliance_Jobs AJ ON AJ.JobID = PO.JobI' +
      'D AND AJ.OrderComplete_Date IS NOT NULL'#13#10'WHERE ProductLineID = 2' +
      ' AND PO.CancelledDate IS NULL'#13#10#13#10'INSERT INTO @REVCOST (JobID, ID' +
      ', POCost,POProductCost, POInstallCost, POProduct, POInstall,Cost' +
      'Date,DateIssued,OrderCompleteDate,ShippedDate,InstalledDate,Desc' +
      'ription,SalesRep,ProductLine,ProductLineID,AccruedDate)'#13#10'SELECT ' +
      #13#10#9'PO.JobID'#13#10#9',AJ.ID AS CounterTopID'#13#10#9',Amount AS POCost '#13#10#9',CAS' +
      'E WHEN ISNULL(InstallPO,0) = 0 THEN Amount END AS POProductCost'#13 +
      #10#9',CASE WHEN ISNULL(InstallPO,0) = 1 THEN Amount END AS POInstal' +
      'lCost'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0  END AS' +
      ' POProduct'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 THEN 1 ELSE 0 EN' +
      'D AS POInstall'#13#10#9',CostDate'#13#10#9',Date_Issued'#13#10#9',OrderComplete_Date ' +
      'AS OrderCompleteDate'#13#10#9',DeliveryInstall_Complete AS ShippedDate'#13 +
      #10#9',InstallInspected_Complete AS InstalledDate'#13#10#9',CAST(AJ.Descrip' +
      'tion AS VARCHAR(200))'#13#10#9',SalesRep'#13#10#9','#39'2 - Solid Surface'#39' AS Prod' +
      'uctLine'#13#10#9',3 AS ProductLineID'#13#10#9',CostDate AS AccruedDate'#13#10'FROM _' +
      'MTO_PurchaseOrders PO'#13#10#9'INNER JOIN CounterTop_Jobs AJ ON AJ.JobI' +
      'D = PO.JobID AND AJ.OrderComplete_Date IS NOT NULL'#13#10'WHERE Produc' +
      'tLineID = 3 AND PO.CancelledDate IS NULL'#13#10#13#10'INSERT INTO @REVCOST' +
      ' (JobID, ID, POCost,POProductCost, POInstallCost, POProduct, POI' +
      'nstall,CostDate,DateIssued,OrderCompleteDate,ShippedDate,Install' +
      'edDate,Description,SalesRep,ProductLine,ProductLineID,AccruedDat' +
      'e)'#13#10'SELECT '#13#10#9'PO.JobID'#13#10#9',AJ.ID AS TileID'#13#10#9',Amount AS POCost '#13#10 +
      #9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN Amount END AS POProduct' +
      'Cost'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 THEN Amount END AS POI' +
      'nstallCost'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0  E' +
      'ND AS POProduct'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 THEN 1 ELSE' +
      ' 0 END AS POInstall'#13#10#9',CostDate'#13#10#9',Date_Issued'#13#10#9',OrderComplete_' +
      'Date AS OrderCompleteDate'#13#10#9',DeliveryInstall_Complete AS Shipped' +
      'Date'#13#10#9',InstallInspected_Complete AS InstalledDate'#13#10#9',CAST(AJ.De' +
      'scription AS VARCHAR(200))'#13#10#9',SalesRep'#13#10#9','#39'3 - Tile'#39' AS ProductL' +
      'ine'#13#10#9',5 AS ProductLineID'#13#10#9',CostDate AS AccruedDate'#13#10'FROM _MTO_' +
      'PurchaseOrders PO'#13#10#9'INNER JOIN Tile_Jobs AJ ON AJ.JobID = PO.Job' +
      'ID AND OrderComplete_Date IS NOT NULL'#13#10'WHERE ProductLineID = 5 A' +
      'ND PO.CancelledDate IS NULL'#13#10#13#10#13#10'INSERT INTO @REVCOST (JobID, ID' +
      ', POCost,POProductCost, POInstallCost, POProduct, POInstall,Cost' +
      'Date,DateIssued,OrderCompleteDate,ShippedDate,InstalledDate,Desc' +
      'ription,SalesRep,ProductLine,ProductLineID,AccruedDate)'#13#10'SELECT ' +
      #13#10#9'PO.JobID'#13#10#9',AJ.ID AS TileID'#13#10#9',Amount AS POCost '#13#10#9',CASE WHEN' +
      ' ISNULL(InstallPO,0) = 0 THEN Amount END AS POProductCost'#13#10#9',CAS' +
      'E WHEN ISNULL(InstallPO,0) = 1 THEN Amount END AS POInstallCost'#13 +
      #10#9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0  END AS POPro' +
      'duct'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 THEN 1 ELSE 0 END AS P' +
      'OInstall'#13#10#9',CostDate'#13#10#9',Date_Issued'#13#10#9',OrderComplete_Date AS Ord' +
      'erCompleteDate'#13#10#9',DeliveryInstall_Complete AS ShippedDate'#13#10#9',Ins' +
      'tallInspected_Complete AS InstalledDate'#13#10#9',CAST(AJ.Description A' +
      'S VARCHAR(200))'#13#10#9',SalesRep'#13#10#9','#39'4 - Wood'#39' AS ProductLine'#13#10#9',6 AS' +
      ' ProductLineID'#13#10#9',CostDate AS AccruedDate'#13#10'FROM _MTO_PurchaseOrd' +
      'ers PO'#13#10#9'INNER JOIN Wood_Jobs AJ ON AJ.JobID = PO.JobID AND Orde' +
      'rComplete_Date IS NOT NULL'#13#10'WHERE ProductLineID = 6 AND PO.Cance' +
      'lledDate IS NULL'#13#10#13#10'INSERT INTO @REVCOST (JobID, ID, POCost,POPr' +
      'oductCost, POInstallCost, POProduct, POInstall,CostDate,DateIssu' +
      'ed,OrderCompleteDate,ShippedDate,InstalledDate,Description,Sales' +
      'Rep,ProductLine,ProductLineID,AccruedDate)'#13#10'SELECT '#13#10#9'PO.JobID'#13#10 +
      #9',AJ.ID AS TileID'#13#10#9',Amount AS POCost '#13#10#9',CASE WHEN ISNULL(Insta' +
      'llPO,0) = 0 THEN Amount END AS POProductCost'#13#10#9',CASE WHEN ISNULL' +
      '(InstallPO,0) = 1 THEN Amount END AS POInstallCost'#13#10#9',CASE WHEN ' +
      'ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0  END AS POProduct'#13#10#9',CASE ' +
      'WHEN ISNULL(InstallPO,0) = 1 THEN 1 ELSE 0 END AS POInstall'#13#10#9',C' +
      'ostDate'#13#10#9',Date_Issued'#13#10#9',OrderComplete_Date AS OrderCompleteDat' +
      'e'#13#10#9',DeliveryInstall_Complete AS ShippedDate'#13#10#9',InstallInspected' +
      '_Complete AS InstalledDate'#13#10#9',CAST(AJ.Description AS VARCHAR(200' +
      '))'#13#10#9',SalesRep'#13#10#9','#39'5 - Carpet'#39' AS ProductLine'#13#10#9',7 AS ProductLin' +
      'eID'#13#10#9',CostDate AS AccruedDate'#13#10'FROM _MTO_PurchaseOrders PO'#13#10#9'IN' +
      'NER JOIN Carpet_Jobs AJ ON AJ.JobID = PO.JobID AND OrderComplete' +
      '_Date IS NOT NULL'#13#10'WHERE ProductLineID = 7 AND PO.CancelledDate ' +
      'IS NULL'#13#10#13#10'INSERT INTO @REVCOST (JobID, ID, POCost,POProductCost' +
      ', POInstallCost, POProduct, POInstall,CostDate,DateIssued,OrderC' +
      'ompleteDate,ShippedDate,InstalledDate,Description,SalesRep,Produ' +
      'ctLine,ProductLineID,AccruedDate)'#13#10'SELECT '#13#10#9'PO.JobID'#13#10#9',AJ.ID A' +
      'S ProductID'#13#10#9',Amount AS POCost '#13#10#9',CASE WHEN ISNULL(InstallPO,0' +
      ') = 0 THEN Amount END AS POProductCost'#13#10#9',CASE WHEN ISNULL(Insta' +
      'llPO,0) = 1 THEN Amount END AS POInstallCost'#13#10#9',CASE WHEN ISNULL' +
      '(InstallPO,0) = 0 THEN 1 ELSE 0  END AS POProduct'#13#10#9',CASE WHEN I' +
      'SNULL(InstallPO,0) = 1 THEN 1 ELSE 0 END AS POInstall'#13#10#9',CostDat' +
      'e'#13#10#9',Date_Issued'#13#10#9',OrderComplete_Date AS OrderCompleteDate'#13#10#9',D' +
      'eliveryInstall_Complete AS ShippedDate'#13#10#9',InstallInspected_Compl' +
      'ete AS InstalledDate'#13#10#9',CAST(AJ.Description AS VARCHAR(200))'#13#10#9',' +
      'SalesRep'#13#10#9','#39'7 - Window Covering'#39' AS ProductLine'#13#10#9',8 AS Product' +
      'LineID'#13#10#9',CostDate AS AccruedDate'#13#10'FROM _MTO_PurchaseOrders PO'#13#10 +
      #9'INNER JOIN Window_Jobs AJ ON AJ.JobID = PO.JobID AND OrderCompl' +
      'ete_Date IS NOT NULL'#13#10'WHERE ProductLineID = 8 AND PO.CancelledDa' +
      'te IS NULL'#13#10#13#10'INSERT INTO @REVCOST (JobID, ID, POCost,POProductC' +
      'ost, POInstallCost, POProduct, POInstall,CostDate,DateIssued,Ord' +
      'erCompleteDate,ShippedDate,InstalledDate,Description,SalesRep,Pr' +
      'oductLine,ProductLineID,AccruedDate)'#13#10'SELECT '#13#10#9'PO.JobID'#13#10#9',AJ.I' +
      'D AS ProductID'#13#10#9',Amount AS POCost '#13#10#9',CASE WHEN ISNULL(InstallP' +
      'O,0) = 0 THEN Amount END AS POProductCost'#13#10#9',CASE WHEN ISNULL(In' +
      'stallPO,0) = 1 THEN Amount END AS POInstallCost'#13#10#9',CASE WHEN ISN' +
      'ULL(InstallPO,0) = 0 THEN 1 ELSE 0  END AS POProduct'#13#10#9',CASE WHE' +
      'N ISNULL(InstallPO,0) = 1 THEN 1 ELSE 0 END AS POInstall'#13#10#9',Cost' +
      'Date'#13#10#9',Date_Issued'#13#10#9',OrderComplete_Date AS OrderCompleteDate'#13#10 +
      #9',DeliveryInstall_Complete AS ShippedDate'#13#10#9',InstallInspected_Co' +
      'mplete AS InstalledDate'#13#10#9',CAST(AJ.Description AS VARCHAR(200))'#13 +
      #10#9',SalesRep'#13#10#9','#39'6 - Design Services'#39' AS ProductLine'#13#10#9',9 AS Prod' +
      'uctLineID'#13#10#9',CostDate AS AccruedDate'#13#10'FROM _MTO_PurchaseOrders P' +
      'O'#13#10#9'INNER JOIN Design_Jobs AJ ON AJ.JobID = PO.JobID AND OrderCo' +
      'mplete_Date IS NOT NULL'#13#10'WHERE ProductLineID = 9 AND PO.Cancelle' +
      'dDate IS NULL'#13#10#13#10'SELECT *'#13#10'FROM'#13#10#9'(SELECT'#13#10#9#9'CAST(JD.ID AS VARCH' +
      'AR(10)) + CAST(RC.ID AS VARCHAR(10)) AS KeyField'#13#10#9#9',JD.ID AS Jo' +
      'bID'#13#10#9#9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHA' +
      'R(10)) ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS Jo' +
      'bNumPart'#13#10#9#9',JD.JobNum'#13#10#9#9',JD.Part'#13#10#9#9',JD.Contractor'#13#10#9#9',JD.Job_' +
      'Name'#13#10#9#9',JD.Job_Location'#13#10#9#9',JD.Sales_Initial AS PCTJobRep'#13#10#9#9',J' +
      'D.PDSSalesRep AS PDSJobRep'#13#10#9#9',JD.JobFolderLink'#13#10#9#9',RC.ID'#13#10#9#9',RC' +
      '.Description AS ProductJobDescription'#13#10#9#9',RC.SalesRep AS Product' +
      'SalesRep'#13#10#9#9',RC.ProductLine'#13#10#9#9',RC.ProductLineID'#13#10#9#9',CASE '#13#10#9#9#9'W' +
      'HEN RC.ProductLineID = 3 THEN '#39'1 - '#39' + RC.ProductLine '#13#10#9#9#9'WHEN ' +
      'RC.ProductLineID = 5 THEN '#39'2 - '#39' + RC.ProductLine '#13#10#9#9#9'WHEN RC.P' +
      'roductLineID = 6 THEN '#39'3 - '#39' + RC.ProductLine '#13#10#9#9#9'WHEN RC.Produ' +
      'ctLineID = 7 THEN '#39'4 - '#39' + RC.ProductLine '#13#10#9#9#9'WHEN RC.ProductLi' +
      'neID = 8 THEN '#39'5 - '#39' + RC.ProductLine '#13#10#9#9#9'WHEN RC.ProductLineID' +
      ' = 9 THEN '#39'6 - '#39' + RC.ProductLine '#13#10#9#9' END AS ProdictLineSort'#13#10#9 +
      #9',CASE '#13#10#9#9#9'WHEN RC.ProductLineID = 3 THEN CAST(SSMC.Comments AS' +
      ' VARCHAR(200)) '#13#10#9#9#9'WHEN RC.ProductLineID = 5 THEN CAST(TMC.Comm' +
      'ents AS VARCHAR(200)) '#13#10#9#9#9'WHEN RC.ProductLineID = 6 THEN CAST(W' +
      'MC.Comments AS VARCHAR(200)) '#13#10#9#9#9'WHEN RC.ProductLineID = 7 THEN' +
      ' CAST(CMC.Comments AS VARCHAR(200)) '#13#10#9#9#9'WHEN RC.ProductLineID =' +
      ' 8 THEN CAST(WCMC.Comments AS VARCHAR(200)) '#13#10#9#9#9'WHEN RC.Product' +
      'LineID = 9 THEN CAST(DMC.Comments AS VARCHAR(200)) '#13#10#9#9'END AS Co' +
      'mments'#13#10#9#9',SUM(RC.FinalizedAmount) AS FinalizedAmount'#13#10#9#9',SUM(RC' +
      '.ProductAmount) AS ProductAmount'#13#10#9#9',SUM(RC.InstallAmount) AS In' +
      'stallAmout'#13#10#9#9',SUM(RC.SalesTax) AS SalesTaxAmount'#13#10#9#9',SUM(RC.Dis' +
      'countAmount) AS DiscountAmount'#13#10#9#9',SUM(ISNULL(RC.FinalizedAmount' +
      ',0) - ISNULL(RC.DiscountAmount,0)) AS LessDiscount'#13#10#9#9',SUM(RC.PO' +
      'Cost) AS POTotalCost'#13#10#9#9',SUM(RC.POProductCost) AS POProductCost'#13 +
      #10#9#9',SUM(RC.POInstallCost) AS POInstallCost'#13#10#9#9',SUM((ISNULL(RC.PO' +
      'ProductCost,0) + ISNULL(RC.POInstallCost,0) + ISNULL(RC.Discount' +
      'Amount,0))) AS TotalCost'#13#10'   '#9#9',SUM(RC.POProduct) AS POProductCo' +
      'unt'#13#10#9#9',SUM(RC.POInstall) AS POInstallCount'#13#10#9#9',SUM(RC.POProduct' +
      '+RC.POInstall) AS TotalPOCount'#13#10#9#9',SUM(ISNULL(RC.FinalizedAmount' +
      ',0) - (ISNULL(RC.POProductCost,0) + ISNULL(RC.DiscountAmount,0) ' +
      '+ ISNULL(RC.POInstallCost,0))) AS GrossProfit'#13#10#9#9',(CASE WHEN SUM' +
      '(RC.FinalizedAmount) <> 0 THEN ((ISNULL(SUM(RC.FinalizedAmount),' +
      '0) - (ISNULL(SUM(RC.POProductCost),0) + ISNULL(SUM(RC.DiscountAm' +
      'ount),0)  + ISNULL(SUM(RC.POInstallCost),0)))) / SUM(RC.Finalize' +
      'dAmount) ELSE 0 END) * 100 AS Margin'#13#10#9#9',CAST(RIGHT('#39'00'#39'+CAST(MO' +
      'NTH('#13#10#9#9#9'CASE'#13#10#9#9#9#9'WHEN CostDate IS NOT NULL THEN CostDate'#13#10#9#9#9#9 +
      'WHEN CostDate IS NULL AND ISNULL(DateIssued,0) <= ISNULL(OrderCo' +
      'mpleteDate,0) THEN OrderCompleteDate'#13#10#9#9#9'END) AS VARCHAR(2)),2) ' +
      '+'#39'/01/'#39'+ RIGHT('#39'0000'#39'+CAST(YEAR('#13#10#9#9#9'CASE'#13#10#9#9#9#9'WHEN CostDate IS ' +
      'NOT NULL THEN CostDate'#13#10#9#9#9#9'WHEN CostDate IS NULL AND ISNULL(Dat' +
      'eIssued,0) <= ISNULL(OrderCompleteDate,0) THEN OrderCompleteDate' +
      #13#10#9#9#9'END) AS VARCHAR(4)),4) AS DATETIME) AS AccruedDate'#13#10#13#10#9'FROM' +
      ' @REVCOST RC'#13#10#9#9'INNER JOIN PCJobData JD On JD.ID = RC.JobID'#13#10#9#9'L' +
      'EFT OUTER JOIN CounterTopMarginComments SSMC ON SSMC.CounterTopI' +
      'D = RC.ID AND RC.ProductLineID = 3'#13#10#9#9'LEFT OUTER JOIN TileMargin' +
      'Comments TMC ON TMC.TileID = RC.ID AND RC.ProductLineID = 5'#13#10#9#9'L' +
      'EFT OUTER JOIN WoodMarginComments WMC ON WMC.WoodID = RC.ID AND ' +
      'RC.ProductLineID = 6'#13#10#9#9'LEFT OUTER JOIN CarpetMarginComments CMC' +
      ' ON CMC.CarpetID = RC.ID AND RC.ProductLineID = 7'#13#10#9#9'LEFT OUTER ' +
      'JOIN WindowMarginComments WCMC ON WCMC.WindowID = RC.ID AND RC.P' +
      'roductLineID = 8'#13#10#9#9'LEFT OUTER JOIN DesignMarginComments DMC ON ' +
      'DMC.DesignID = RC.ID AND RC.ProductLineID = 9'#13#10#9'WHERE CAST(RIGHT' +
      '('#39'00'#39'+CAST(MONTH('#13#10#9#9#9'CASE'#13#10#9#9#9#9'WHEN CostDate IS NOT NULL THEN C' +
      'ostDate'#13#10#9#9#9#9'WHEN CostDate IS NULL AND ISNULL(DateIssued,0) <= I' +
      'SNULL(OrderCompleteDate,0) THEN OrderCompleteDate'#13#10#9#9#9'END) AS VA' +
      'RCHAR(2)),2) +'#39'/01/'#39'+ RIGHT('#39'0000'#39'+CAST(YEAR('#13#10#9#9#9'CASE'#13#10#9#9#9#9'WHEN' +
      ' CostDate IS NOT NULL THEN CostDate'#13#10#9#9#9#9'WHEN CostDate IS NULL A' +
      'ND ISNULL(DateIssued,0) <= ISNULL(OrderCompleteDate,0) THEN Orde' +
      'rCompleteDate'#13#10#9#9#9'END) AS VARCHAR(4)),4) AS DATETIME) IS NOT NUL' +
      'L'#13#10#9'GROUP BY'#13#10#9#9'CAST(JD.ID AS VARCHAR(10)) + CAST(RC.ID AS VARCH' +
      'AR(10))'#13#10#9#9',JD.ID'#13#10#9#9',JD.JobNum'#13#10#9#9',JD.Part'#13#10#9#9',JD.Contractor'#13#10#9 +
      #9',JD.Job_Name'#13#10#9#9',JD.Job_Location'#13#10#9#9',JD.Sales_Initial'#13#10#9#9',JD.PD' +
      'SSalesRep'#13#10#9#9',JD.JobFolderLink'#13#10#9#9',RC.ID'#13#10#9#9',RC.Description'#13#10#9#9',' +
      'RC.SalesRep'#13#10#9#9',RC.ProductLine'#13#10#9#9',RC.ProductLineID'#13#10#9#9',CASE '#13#10#9 +
      #9#9'WHEN RC.ProductLineID = 3 THEN CAST(SSMC.Comments AS VARCHAR(2' +
      '00)) '#13#10#9#9#9'WHEN RC.ProductLineID = 5 THEN CAST(TMC.Comments AS VA' +
      'RCHAR(200)) '#13#10#9#9#9'WHEN RC.ProductLineID = 6 THEN CAST(WMC.Comment' +
      's AS VARCHAR(200)) '#13#10#9#9#9'WHEN RC.ProductLineID = 7 THEN CAST(CMC.' +
      'Comments AS VARCHAR(200)) '#13#10#9#9#9'WHEN RC.ProductLineID = 8 THEN CA' +
      'ST(WCMC.Comments AS VARCHAR(200)) '#13#10#9#9#9'WHEN RC.ProductLineID = 9' +
      ' THEN CAST(DMC.Comments AS VARCHAR(200)) '#13#10#9#9'END'#13#10#9#9',RIGHT('#39'00'#39'+' +
      'CAST(MONTH('#13#10#9#9#9'CASE'#13#10#9#9#9#9'WHEN CostDate IS NOT NULL THEN CostDat' +
      'e'#13#10#9#9#9#9'WHEN CostDate IS NULL AND ISNULL(DateIssued,0) <= ISNULL(' +
      'OrderCompleteDate,0) THEN OrderCompleteDate'#13#10#9#9#9'END) AS VARCHAR(' +
      '2)),2) + '#39'/01/'#39'+RIGHT('#39'0000'#39'+CAST(YEAR('#13#10#9#9#9'CASE'#13#10#9#9#9#9'WHEN CostD' +
      'ate IS NOT NULL THEN CostDate'#13#10#9#9#9#9'WHEN CostDate IS NULL AND ISN' +
      'ULL(DateIssued,0) <= ISNULL(OrderCompleteDate,0) THEN OrderCompl' +
      'eteDate'#13#10#9#9#9'END ) AS VARCHAR(4)),4)'#13#10#9') AS PRT'#13#10
    Parameters = <>
    Left = 536
    Top = 264
  end
  object dsPDSPL: TDataSource
    DataSet = qryPDSPL
    Left = 536
    Top = 328
  end
end
