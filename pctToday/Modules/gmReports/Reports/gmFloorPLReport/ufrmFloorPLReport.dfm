inherited frmFloorPLReport: TfrmFloorPLReport
  Left = 1980
  Top = 25
  Caption = 'Floor P&L Report'
  ClientHeight = 775
  ClientWidth = 1353
  Position = poMainFormCenter
  ExplicitWidth = 1367
  ExplicitHeight = 815
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 756
    Width = 1353
    ExplicitTop = 755
    ExplicitWidth = 1349
  end
  object cxTabControl1: TcxTabControl [1]
    Left = 0
    Top = 41
    Width = 1353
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
    ExplicitWidth = 1349
    ClientRectBottom = 24
    ClientRectLeft = 4
    ClientRectRight = 1349
    ClientRectTop = 24
  end
  object grdFLPL: TcxGrid [2]
    Left = 0
    Top = 65
    Width = 1353
    Height = 691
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
    ExplicitWidth = 1349
    ExplicitHeight = 690
    object tvFLPL: TcxGridDBTableView
      OnMouseDown = tvFLPLMouseDown
      Navigator.Buttons.CustomButtons = <>
      FilterBox.Visible = fvAlways
      ScrollbarAnnotations.CustomAnnotations = <>
      OnCellDblClick = tvFLPLCellDblClick
      OnEditing = tvFLPLEditing
      DataController.DataSource = dsFLPL
      DataController.KeyFieldNames = 'JobFolderLink'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvFLPLJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvFLPLFinalizedAmount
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
          Column = tvFLPLMargin
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvFLPLProductAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvFLPLFinalizedAmount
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
          Column = tvFLPLInstallAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvFLPLTotalCost
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = tvFLPLProductPOCount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvFLPLProductPOCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvFLPLFloorDiscount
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
          Column = tvFLPLInstallPOCount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvFLPLInstallPOCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvFLPLGrossProfit
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvFLPLJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvFLPLFinalizedAmount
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
          Column = tvFLPLMargin
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvFLPLProductAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvFLPLFinalizedAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvFLPLInstallAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvFLPLTotalCost
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = tvFLPLProductPOCount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvFLPLProductPOCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvFLPLFloorDiscount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = tvFLPLInstallPOCount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvFLPLInstallPOCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvFLPLGrossProfit
        end>
      DataController.Summary.SummaryGroups = <>
      DataController.Summary.OnAfterSummary = tvFLPLDataControllerSummaryAfterSummary
      DataController.OnCompare = tvFLPLDataControllerCompare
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
      Styles.ContentOdd = dmFloorPLReport.styOddRow
      OnCustomDrawColumnHeader = tvFLPLCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvFLPLCustomDrawGroupCell
      object tvFLPLFloorID: TcxGridDBColumn
        Caption = 'FloorID'
        DataBinding.FieldName = 'ID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        VisibleForCustomization = False
        Width = 55
      end
      object tvFLPLJobID: TcxGridDBColumn
        Caption = 'Job ID'
        DataBinding.FieldName = 'JobID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
      end
      object tvFLPLProductLine: TcxGridDBColumn
        Caption = 'Product Line'
        DataBinding.FieldName = 'ProductLine'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvFLPLProductLineStylesGetContentStyle
        Width = 90
      end
      object tvFLPLJobNum: TcxGridDBColumn
        Caption = 'Job #'
        DataBinding.FieldName = 'JobNum'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvFLPLPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 30
      end
      object tvFLPLContractor: TcxGridDBColumn
        DataBinding.FieldName = 'Contractor'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvFLPLJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvFLPLJob_Location: TcxGridDBColumn
        Caption = 'Job Location'
        DataBinding.FieldName = 'Job_Location'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvFLPLSSJobDescription: TcxGridDBColumn
        Caption = 'Counter/Floor Job Description'
        DataBinding.FieldName = 'ProductJobDescription'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvFLPLPCTJobRep: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'PCTJobRep'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvFLPLSSSalesRep: TcxGridDBColumn
        Caption = 'CF. Sales Rep'
        DataBinding.FieldName = 'ProductSalesRep'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvFLPLAccruedDate: TcxGridDBColumn
        Caption = 'Install Month'
        DataBinding.FieldName = 'AccruedDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/yyyy'
        HeaderAlignmentHorz = taCenter
        Width = 64
      end
      object tvFLPLFinalizedAmount: TcxGridDBColumn
        Caption = 'Finalized Amount'
        DataBinding.FieldName = 'FinalizedAmount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvFLPLProductAmount: TcxGridDBColumn
        Caption = 'Product Amount'
        DataBinding.FieldName = 'ProductAmount'
        DataBinding.IsNullValueType = True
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
      object tvFLPLInstallAmount: TcxGridDBColumn
        Caption = 'Install Amount'
        DataBinding.FieldName = 'InstallAmount'
        DataBinding.IsNullValueType = True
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
      object tvFLPLTotalCost: TcxGridDBColumn
        Caption = 'Total Cost'
        DataBinding.FieldName = 'TotalCost'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 90
      end
      object tvFLPLProductPOCount: TcxGridDBColumn
        Caption = 'Material PO Count'
        DataBinding.FieldName = 'POProductCount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvFLPLProductPOCost: TcxGridDBColumn
        Caption = 'Product PO Cost'
        DataBinding.FieldName = 'POProductCost'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvFLPLFloorDiscount: TcxGridDBColumn
        Caption = 'Floor Discount'
        DataBinding.FieldName = 'FloorDiscount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvFLPLInstallPOCount: TcxGridDBColumn
        Caption = 'Labor PO Count'
        DataBinding.FieldName = 'POInstallCount'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 50
      end
      object tvFLPLInstallPOCost: TcxGridDBColumn
        Caption = 'Install PO Cost'
        DataBinding.FieldName = 'POInstallCost'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvFLPLGrossProfit: TcxGridDBColumn
        Caption = 'Gross Profit'
        DataBinding.FieldName = 'GrossProfit'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvFLPLMargin: TcxGridDBColumn
        DataBinding.FieldName = 'Margin'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = ',0.00%;(,0.00%)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvFLPLMarginStylesGetContentStyle
        Width = 60
      end
      object tvFLPLComments: TcxGridDBColumn
        Caption = 'Margin Comments'
        DataBinding.FieldName = 'Comments'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvFLPLJobFolderLink: TcxGridDBColumn
        Caption = 'Job Folder Link'
        DataBinding.FieldName = 'JobFolderLink'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxHyperLinkEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.ReadOnly = False
        Properties.SingleClick = True
        Properties.UsePrefix = upNever
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
    end
    object lvFLPL: TcxGridLevel
      GridView = tvFLPL
    end
  end
  object pnlToolBar: TPanel [3]
    Left = 0
    Top = 0
    Width = 1353
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 3
    ExplicitWidth = 1349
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
      Images = dmFloorPLReport.imgList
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
        GridLink = grdFLPL
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdFLPL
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
      Left = 1102
      Top = 1
      Width = 250
      Height = 39
      Align = alRight
      Caption = 'Countertop/Flooring'
      Color = 33603839
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -27
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 1
      ExplicitLeft = 1098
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
    Grid = grdFLPL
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
      Component = grdFLPL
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
      ReportDocument.CreationDate = 45008.625073611110000000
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
  object popFloorShipped: TPopupMenu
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
  object srProductLines: TcxStyleRepository
    Left = 72
    Top = 312
    PixelsPerInch = 96
    object styDesignService: TcxStyle
      AssignedValues = [svColor]
      Color = 12106214
    end
    object styCabinets: TcxStyle
      AssignedValues = [svColor]
      Color = clSkyBlue
    end
    object stySolidSurface: TcxStyle
      AssignedValues = [svColor]
      Color = clYellow
    end
    object styFloor: TcxStyle
      AssignedValues = [svColor]
      Color = 536920319
    end
    object styAppliances: TcxStyle
      AssignedValues = [svColor]
      Color = clMoneyGreen
    end
    object styWindow: TcxStyle
      AssignedValues = [svColor]
      Color = 546815685
    end
    object styAccountManager: TcxStyle
      AssignedValues = [svColor]
      Color = 4774911
    end
    object styAdmin: TcxStyle
      AssignedValues = [svColor]
      Color = clInfoBk
    end
    object styWood: TcxStyle
      AssignedValues = [svColor]
      Color = 551207116
    end
    object styCarpet: TcxStyle
      AssignedValues = [svColor]
      Color = 542411668
    end
    object styTile: TcxStyle
      AssignedValues = [svColor]
      Color = 33603839
    end
  end
  object qryFLPL: TADODataSet
    Connection = dmFloorPLReport.dbMPCS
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
      #9',ID AS CounterTopID'#13#10'    ,Finalized_Amount'#13#10#9',ProductAmount'#13#10#9',' +
      '0'#13#10'    ,InstallAmount'#13#10#9',DiscountAmount'#13#10#9',OrderComplete_Date AS' +
      ' OrderCompleteDate'#13#10#9',DeliveryInstall_Complete AS ShippedDate'#13#10#9 +
      ',InstallInspected_Complete AS InstalledDate'#13#10#9',CAST(Description ' +
      'AS VARCHAR(200)) AS Description'#13#10#9',SalesRep'#13#10#9','#39'2 - Solid Surfac' +
      'e'#39' AS ProductLine'#13#10#9',3 AS ProductLineID'#13#10#9',InstallInspected_Comp' +
      'lete AS AccruedDate'#13#10'FROM CounterTop_Jobs'#13#10'WHERE InstallInspecte' +
      'd_Complete IS NOT NULL'#13#10#13#10'INSERT INTO @REVCOST (JobID,ID,Finaliz' +
      'edAmount,ProductAmount,SalesTax,InstallAmount,DiscountAmount,Ord' +
      'erCompleteDate,ShippedDate,InstalledDate,Description,SalesRep,Pr' +
      'oductLine,ProductLineID,AccruedDate)'#13#10'SELECT '#13#10#9' JobID'#13#10#9',ID AS ' +
      'TileID'#13#10'    ,Finalized_Amount'#13#10#9',ProductAmount'#13#10#9',0'#13#10'    ,Instal' +
      'lAmount'#13#10#9',DiscountAmount'#13#10#9',OrderComplete_Date AS OrderComplete' +
      'Date'#13#10#9',DeliveryInstall_Complete AS ShippedDate'#13#10#9',InstallInspec' +
      'ted_Complete AS InstalledDate'#13#10#9',CAST(Description AS VARCHAR(200' +
      ')) AS Description'#13#10#9',SalesRep'#13#10#9','#39'3 - Tile'#39' AS ProductLine'#13#10#9',5 ' +
      'AS ProductLineID'#13#10#9',InstallInspected_Complete AS AccruedDate'#13#10'FR' +
      'OM Tile_Jobs'#13#10'WHERE InstallInspected_Complete IS NOT NULL'#13#10#13#10'INS' +
      'ERT INTO @REVCOST (JobID,ID,FinalizedAmount,ProductAmount,SalesT' +
      'ax,InstallAmount,DiscountAmount,OrderCompleteDate,ShippedDate,In' +
      'stalledDate,Description,SalesRep,ProductLine,ProductLineID,Accru' +
      'edDate)'#13#10'SELECT '#13#10#9' JobID'#13#10#9',ID AS WoodID'#13#10'    ,Finalized_Amount' +
      #13#10#9',ProductAmount'#13#10#9',0'#13#10'    ,InstallAmount'#13#10#9',DiscountAmount'#13#10#9',' +
      'OrderComplete_Date AS OrderCompleteDate'#13#10#9',DeliveryInstall_Compl' +
      'ete AS ShippedDate'#13#10#9',InstallInspected_Complete AS InstalledDate' +
      #13#10#9',CAST(Description AS VARCHAR(200)) AS Description'#13#10#9',SalesRep' +
      #13#10#9','#39'4 - Wood'#39' AS ProductLine'#13#10#9',6 AS ProductLineID'#13#10#9',InstallIn' +
      'spected_Complete AS AccruedDate'#13#10'FROM Wood_Jobs'#13#10'WHERE InstallIn' +
      'spected_Complete IS NOT NULL'#13#10#13#10'INSERT INTO @REVCOST (JobID,ID,F' +
      'inalizedAmount,ProductAmount,SalesTax,InstallAmount,DiscountAmou' +
      'nt,OrderCompleteDate,ShippedDate,InstalledDate,Description,Sales' +
      'Rep,ProductLine,ProductLineID,AccruedDate)'#13#10'SELECT '#13#10#9' JobID'#13#10#9',' +
      'ID AS CarpetID'#13#10'    ,Finalized_Amount'#13#10#9',ProductAmount'#13#10#9',0'#13#10'   ' +
      ' ,InstallAmount'#13#10#9',DiscountAmount'#13#10#9',OrderComplete_Date AS Order' +
      'CompleteDate'#13#10#9',DeliveryInstall_Complete AS ShippedDate'#13#10#9',Insta' +
      'llInspected_Complete AS InstalledDate'#13#10#9',CAST(Description AS VAR' +
      'CHAR(200)) AS Description'#13#10#9',SalesRep'#13#10#9','#39'5 - Carpet'#39' AS Product' +
      'Line'#13#10#9',7 AS ProductLineID'#13#10#9',InstallInspected_Complete AS Accru' +
      'edDate'#13#10'FROM Carpet_Jobs'#13#10'WHERE InstallInspected_Complete IS NOT' +
      ' NULL'#13#10#13#10'/* --------------------------------------------------- ' +
      '*/'#13#10'/* -----Cost------------------------------------------ */'#13#10'/' +
      '* --------------------------------------------------- */'#13#10'INSERT' +
      ' INTO @REVCOST (JobID,ID,POCost,POProductCost,POInstallCost,POIn' +
      'stallCostIn,POProduct,POInstall,POInstallIn,CostDate,DateIssued,' +
      'OrderCompleteDate,ShippedDate,InstalledDate,Description,SalesRep' +
      ',ProductLine,ProductLineID,AccruedDate)'#13#10'SELECT '#13#10#9'PO.JobID'#13#10#9',A' +
      'J.ID AS CounterTopID'#13#10#9',PO.Amount AS POCost '#13#10#9',CASE WHEN ISNULL' +
      '(InstallPO,0) = 0 THEN PO.Amount END AS POProductCost'#13#10#9',CASE WH' +
      'EN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) <> 148 THEN PO' +
      '.Amount END AS POInstallCost'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = ' +
      '1 AND ISNULL(VendorID,0) = 148 THEN PO.Amount END AS POInstallCo' +
      'stIn'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0  END AS ' +
      'POProduct'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(Vendor' +
      'ID,0) <> 148 THEN 1 ELSE 0 END AS POInstall'#13#10#9',CASE WHEN ISNULL(' +
      'InstallPO,0) = 1 AND ISNULL(VendorID,0) = 148 THEN 1 ELSE 0 END ' +
      'AS POInstallIn'#13#10#9',CostDate'#13#10#9',Date_Issued'#13#10#9',OrderComplete_Date ' +
      'AS OrderCompleteDate'#13#10#9',DeliveryInstall_Complete AS ShippedDate'#13 +
      #10#9',InstallInspected_Complete AS InstalledDate'#13#10#9',CAST(AJ.Descrip' +
      'tion AS VARCHAR(200))'#13#10#9',SalesRep'#13#10#9','#39'2 - Solid Surface'#39' AS Prod' +
      'uctLine'#13#10#9',3 AS ProductLineID'#13#10#9',CostDate AS AccruedDate'#13#10'FROM _' +
      'MTO_PurchaseOrders PO'#13#10#9'INNER JOIN CounterTop_Jobs AJ ON AJ.JobI' +
      'D = PO.JobID AND AJ.InstallInspected_Complete IS NOT NULL'#13#10#9'LEFT' +
      ' OUTER JOIN ProductWorkOrders WO ON WO.ID = PO.WOID AND WO.Produ' +
      'ctLineID = PO.ProductLineID AND WO.ProductID = AJ.ID'#13#10'WHERE PO.P' +
      'roductLineID = 3 AND PO.CancelledDate IS NULL AND ISNULL(WO.Type' +
      'ID,0) <> 3'#13#10#13#10'INSERT INTO @REVCOST (JobID,ID,POCost,POProductCos' +
      't,POInstallCost,POInstallCostIn,POProduct,POInstall,POInstallIn,' +
      'CostDate,DateIssued,OrderCompleteDate,ShippedDate,InstalledDate,' +
      'Description,SalesRep,ProductLine,ProductLineID,AccruedDate)'#13#10'SEL' +
      'ECT '#13#10#9'PO.JobID'#13#10#9',AJ.ID AS TileID'#13#10#9',PO.Amount AS POCost '#13#10#9',CA' +
      'SE WHEN ISNULL(InstallPO,0) = 0 THEN PO.Amount END AS POProductC' +
      'ost'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) ' +
      '<> 148 THEN PO.Amount END AS POInstallCost'#13#10#9',CASE WHEN ISNULL(I' +
      'nstallPO,0) = 1 AND ISNULL(VendorID,0) = 148 THEN PO.Amount END ' +
      'AS POInstallCostIn'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 E' +
      'LSE 0  END AS POProduct'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 AND' +
      ' ISNULL(VendorID,0) <> 148 THEN 1 ELSE 0 END AS POInstall'#13#10#9',CAS' +
      'E WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) = 148 THEN' +
      ' 1 ELSE 0 END AS POInstallIn'#13#10#9',CostDate'#13#10#9',Date_Issued'#13#10#9',Order' +
      'Complete_Date AS OrderCompleteDate'#13#10#9',DeliveryInstall_Complete A' +
      'S ShippedDate'#13#10#9',InstallInspected_Complete AS InstalledDate'#13#10#9',C' +
      'AST(AJ.Description AS VARCHAR(200))'#13#10#9',SalesRep'#13#10#9','#39'3 - Tile'#39' AS' +
      ' ProductLine'#13#10#9',5 AS ProductLineID'#13#10#9',CostDate AS AccruedDate'#13#10'F' +
      'ROM _MTO_PurchaseOrders PO'#13#10#9'INNER JOIN Tile_Jobs AJ ON AJ.JobID' +
      ' = PO.JobID AND InstallInspected_Complete IS NOT NULL'#13#10#9'LEFT OUT' +
      'ER JOIN ProductWorkOrders WO ON WO.ID = PO.WOID AND WO.ProductLi' +
      'neID = PO.ProductLineID AND WO.ProductID = AJ.ID'#13#10'WHERE PO.Produ' +
      'ctLineID = 5 AND PO.CancelledDate IS NULL AND ISNULL(WO.TypeID,0' +
      ') <> 3'#13#10#13#10#13#10'INSERT INTO @REVCOST (JobID,ID,POCost,POProductCost,' +
      'POInstallCost,POInstallCostIn,POProduct,POInstall,POInstallIn,Co' +
      'stDate,DateIssued,OrderCompleteDate,ShippedDate,InstalledDate,De' +
      'scription,SalesRep,ProductLine,ProductLineID,AccruedDate)'#13#10'SELEC' +
      'T '#13#10#9'PO.JobID'#13#10#9',AJ.ID AS TileID'#13#10#9',PO.Amount AS POCost '#13#10#9',CASE' +
      ' WHEN ISNULL(InstallPO,0) = 0 THEN PO.Amount END AS POProductCos' +
      't'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) <>' +
      ' 148 THEN PO.Amount END AS POInstallCost'#13#10#9',CASE WHEN ISNULL(Ins' +
      'tallPO,0) = 1 AND ISNULL(VendorID,0) = 148 THEN PO.Amount END AS' +
      ' POInstallCostIn'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 ELS' +
      'E 0  END AS POProduct'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 AND I' +
      'SNULL(VendorID,0) <> 148 THEN 1 ELSE 0 END AS POInstall'#13#10#9',CASE ' +
      'WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) = 148 THEN 1' +
      ' ELSE 0 END AS POInstallIn'#13#10#9',CostDate'#13#10#9',Date_Issued'#13#10#9',OrderCo' +
      'mplete_Date AS OrderCompleteDate'#13#10#9',DeliveryInstall_Complete AS ' +
      'ShippedDate'#13#10#9',InstallInspected_Complete AS InstalledDate'#13#10#9',CAS' +
      'T(AJ.Description AS VARCHAR(200))'#13#10#9',SalesRep'#13#10#9','#39'4 - Wood'#39' AS P' +
      'roductLine'#13#10#9',6 AS ProductLineID'#13#10#9',CostDate AS AccruedDate'#13#10'FRO' +
      'M _MTO_PurchaseOrders PO'#13#10#9'INNER JOIN Wood_Jobs AJ ON AJ.JobID =' +
      ' PO.JobID AND InstallInspected_Complete IS NOT NULL'#13#10#9'LEFT OUTER' +
      ' JOIN ProductWorkOrders WO ON WO.ID = PO.WOID AND WO.ProductLine' +
      'ID = PO.ProductLineID AND WO.ProductID = AJ.ID'#13#10'WHERE PO.Product' +
      'LineID = 6 AND PO.CancelledDate IS NULL AND ISNULL(WO.TypeID,0) ' +
      '<> 3'#13#10#13#10'INSERT INTO @REVCOST (JobID,ID,POCost,POProductCost,POIn' +
      'stallCost,POInstallCostIn,POProduct,POInstall,POInstallIn,CostDa' +
      'te,DateIssued,OrderCompleteDate,ShippedDate,InstalledDate,Descri' +
      'ption,SalesRep,ProductLine,ProductLineID,AccruedDate)'#13#10'SELECT '#13#10 +
      #9'PO.JobID'#13#10#9',AJ.ID AS TileID'#13#10#9',PO.Amount AS POCost '#13#10#9',CASE WHE' +
      'N ISNULL(InstallPO,0) = 0 THEN PO.Amount END AS POProductCost'#13#10#9 +
      ',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) <> 148' +
      ' THEN PO.Amount END AS POInstallCost'#13#10#9',CASE WHEN ISNULL(Install' +
      'PO,0) = 1 AND ISNULL(VendorID,0) = 148 THEN PO.Amount END AS POI' +
      'nstallCostIn'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0 ' +
      ' END AS POProduct'#13#10#9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNUL' +
      'L(VendorID,0) <> 148 THEN 1 ELSE 0 END AS POInstall'#13#10#9',CASE WHEN' +
      ' ISNULL(InstallPO,0) = 1 AND ISNULL(VendorID,0) = 148 THEN 1 ELS' +
      'E 0 END AS POInstallIn'#13#10#9',CostDate'#13#10#9',Date_Issued'#13#10#9',OrderComple' +
      'te_Date AS OrderCompleteDate'#13#10#9',DeliveryInstall_Complete AS Ship' +
      'pedDate'#13#10#9',InstallInspected_Complete AS InstalledDate'#13#10#9',CAST(AJ' +
      '.Description AS VARCHAR(200))'#13#10#9',SalesRep'#13#10#9','#39'5 - Carpet'#39' AS Pro' +
      'ductLine'#13#10#9',7 AS ProductLineID'#13#10#9',CostDate AS AccruedDate'#13#10'FROM ' +
      '_MTO_PurchaseOrders PO'#13#10#9'INNER JOIN Carpet_Jobs AJ ON AJ.JobID =' +
      ' PO.JobID AND InstallInspected_Complete IS NOT NULL'#13#10#9'LEFT OUTER' +
      ' JOIN ProductWorkOrders WO ON WO.ID = PO.WOID AND WO.ProductLine' +
      'ID = PO.ProductLineID AND WO.ProductID = AJ.ID'#13#10'WHERE PO.Product' +
      'LineID = 7 AND PO.CancelledDate IS NULL AND ISNULL(WO.TypeID,0) ' +
      '<> 3'#13#10#13#10'SELECT *'#13#10'FROM'#13#10#9'(SELECT'#13#10#9#9'CAST(JD.ID AS VARCHAR(10)) +' +
      ' CAST(RC.ID AS VARCHAR(10)) AS KeyField'#13#10#9#9',JD.ID AS JobID'#13#10#9#9',C' +
      'ASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10)) EL' +
      'SE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumPart'#13 +
      #10#9#9',JD.JobNum'#13#10#9#9',JD.Part'#13#10#9#9',JD.Contractor'#13#10#9#9',JD.Job_Name'#13#10#9#9',' +
      'JD.Job_Location'#13#10#9#9',JD.Sales_Initial AS PCTJobRep'#13#10#9#9',JD.PDSSale' +
      'sRep AS PDSJobRep'#13#10#9#9',JD.JobFolderLink'#13#10#9#9',RC.ID'#13#10#9#9',RC.Descript' +
      'ion AS ProductJobDescription'#13#10#9#9',RC.SalesRep AS ProductSalesRep'#13 +
      #10#9#9',RC.ProductLine'#13#10#9#9',RC.ProductLineID'#13#10#9#9',CASE '#13#10#9#9#9'WHEN RC.Pr' +
      'oductLineID = 3 THEN '#39'1 - '#39' + RC.ProductLine '#13#10#9#9#9'WHEN RC.Produc' +
      'tLineID = 5 THEN '#39'2 - '#39' + RC.ProductLine '#13#10#9#9#9'WHEN RC.ProductLin' +
      'eID = 6 THEN '#39'3 - '#39' + RC.ProductLine '#13#10#9#9#9'WHEN RC.ProductLineID ' +
      '= 7 THEN '#39'4 - '#39' + RC.ProductLine '#13#10#9#9#9'WHEN RC.ProductLineID = 8 ' +
      'THEN '#39'5 - '#39' + RC.ProductLine '#13#10#9#9#9'WHEN RC.ProductLineID = 9 THEN' +
      ' '#39'6 - '#39' + RC.ProductLine '#13#10#9#9' END AS ProdictLineSort'#13#10#9#9',CASE '#13#10 +
      #9#9#9'WHEN RC.ProductLineID = 3 THEN CAST(SSMC.Comments AS VARCHAR(' +
      '200)) '#13#10#9#9#9'WHEN RC.ProductLineID = 5 THEN CAST(TMC.Comments AS V' +
      'ARCHAR(200)) '#13#10#9#9#9'WHEN RC.ProductLineID = 6 THEN CAST(WMC.Commen' +
      'ts AS VARCHAR(200)) '#13#10#9#9#9'WHEN RC.ProductLineID = 7 THEN CAST(CMC' +
      '.Comments AS VARCHAR(200)) '#13#10#9#9#9'WHEN RC.ProductLineID = 8 THEN C' +
      'AST(WCMC.Comments AS VARCHAR(200)) '#13#10#9#9#9'WHEN RC.ProductLineID = ' +
      '9 THEN CAST(DMC.Comments AS VARCHAR(200)) '#13#10#9#9'END AS Comments'#13#10#9 +
      #9',SUM(RC.FinalizedAmount) AS FinalizedAmount'#13#10#9#9',SUM(RC.ProductA' +
      'mount) AS ProductAmount'#13#10#9#9',SUM(RC.InstallAmount) AS InstallAmou' +
      't'#13#10#9#9',SUM(RC.SalesTax) AS SalesTaxAmount'#13#10#9#9',SUM(RC.DiscountAmou' +
      'nt) AS DiscountAmount'#13#10#9#9',SUM(ISNULL(RC.FinalizedAmount,0) - ISN' +
      'ULL(RC.DiscountAmount,0)) AS LessDiscount'#13#10#9#9',SUM(RC.POCost) AS ' +
      'POTotalCost'#13#10#9#9',SUM(RC.POProductCost) AS POProductCost'#13#10#9#9',SUM(R' +
      'C.POInstallCost) AS POInstallCost'#13#10#9#9',SUM(RC.POInstallCostIn) AS' +
      ' POInstallCostIn'#13#10#9#9',SUM((ISNULL(RC.POProductCost,0) + ISNULL(RC' +
      '.POInstallCost,0) + ISNULL(RC.DiscountAmount,0))) AS TotalCost'#13#10 +
      '   '#9#9',SUM(RC.POProduct) AS POProductCount'#13#10#9#9',SUM(RC.POInstall) ' +
      'AS POInstallCount'#13#10#9#9',SUM(RC.POInstallIn) AS POInstallCountIn'#13#10#9 +
      #9',SUM(RC.POProduct+RC.POInstall) AS TotalPOCount'#13#10#9#9',SUM(ISNULL(' +
      'RC.FinalizedAmount,0)-(ISNULL(RC.POProductCost,0)+ISNULL(RC.Disc' +
      'ountAmount,0)+ISNULL(RC.POInstallCost,0)+ISNULL(RC.SalesTax,0)))' +
      ' AS GrossProfit'#13#10#9#9',(CASE WHEN SUM(RC.FinalizedAmount) <> 0 THEN' +
      ' ((ISNULL(SUM(RC.FinalizedAmount),0) - (ISNULL(SUM(RC.POProductC' +
      'ost),0) + ISNULL(SUM(RC.DiscountAmount),0)  + ISNULL(SUM(RC.POIn' +
      'stallCost),0)+ISNULL(SUM(SalesTax),0)))) / SUM(RC.FinalizedAmoun' +
      't) ELSE 0 END) * 100 AS Margin'#13#10#9#9',CAST(RIGHT('#39'00'#39'+CAST(MONTH('#13#10 +
      #9#9#9'CASE'#13#10#9#9#9#9'WHEN CostDate IS NOT NULL THEN CostDate'#13#10#9#9#9#9'WHEN C' +
      'ostDate IS NULL AND ISNULL(DateIssued,0) <= ISNULL(InstalledDate' +
      ',0) THEN InstalledDate'#13#10#9#9#9'END) AS VARCHAR(2)),2) +'#39'/01/'#39'+ RIGHT' +
      '('#39'0000'#39'+CAST(YEAR('#13#10#9#9#9'CASE'#13#10#9#9#9#9'WHEN CostDate IS NOT NULL THEN ' +
      'CostDate'#13#10#9#9#9#9'WHEN CostDate IS NULL AND ISNULL(DateIssued,0) <= ' +
      'ISNULL(InstalledDate,0) THEN InstalledDate'#13#10#9#9#9'END) AS VARCHAR(4' +
      ')),4) AS DATETIME) AS AccruedDate'#13#10#13#10#9'FROM @REVCOST RC'#13#10#9#9'INNER ' +
      'JOIN PCJobData JD On JD.ID = RC.JobID'#13#10#9#9'LEFT OUTER JOIN Counter' +
      'TopMarginComments SSMC ON SSMC.CounterTopID = RC.ID AND RC.Produ' +
      'ctLineID = 3'#13#10#9#9'LEFT OUTER JOIN TileMarginComments TMC ON TMC.Ti' +
      'leID = RC.ID AND RC.ProductLineID = 5'#13#10#9#9'LEFT OUTER JOIN WoodMar' +
      'ginComments WMC ON WMC.WoodID = RC.ID AND RC.ProductLineID = 6'#13#10 +
      #9#9'LEFT OUTER JOIN CarpetMarginComments CMC ON CMC.CarpetID = RC.' +
      'ID AND RC.ProductLineID = 7'#13#10#9#9'LEFT OUTER JOIN WindowMarginComme' +
      'nts WCMC ON WCMC.WindowID = RC.ID AND RC.ProductLineID = 8'#13#10#9#9'LE' +
      'FT OUTER JOIN DesignMarginComments DMC ON DMC.DesignID = RC.ID A' +
      'ND RC.ProductLineID = 9'#13#10#9'WHERE CAST(RIGHT('#39'00'#39'+CAST(MONTH('#13#10#9#9#9 +
      'CASE'#13#10#9#9#9#9'WHEN CostDate IS NOT NULL THEN CostDate'#13#10#9#9#9#9'WHEN Cost' +
      'Date IS NULL AND ISNULL(DateIssued,0) <= ISNULL(InstalledDate,0)' +
      ' THEN InstalledDate'#13#10#9#9#9'END) AS VARCHAR(2)),2) +'#39'/01/'#39'+ RIGHT('#39'0' +
      '000'#39'+CAST(YEAR('#13#10#9#9#9'CASE'#13#10#9#9#9#9'WHEN CostDate IS NOT NULL THEN Cos' +
      'tDate'#13#10#9#9#9#9'WHEN CostDate IS NULL AND ISNULL(DateIssued,0) <= ISN' +
      'ULL(InstalledDate,0) THEN InstalledDate'#13#10#9#9#9'END) AS VARCHAR(4)),' +
      '4) AS DATETIME) IS NOT NULL'#13#10#9'GROUP BY'#13#10#9#9'CAST(JD.ID AS VARCHAR(' +
      '10)) + CAST(RC.ID AS VARCHAR(10))'#13#10#9#9',JD.ID'#13#10#9#9',JD.JobNum'#13#10#9#9',JD' +
      '.Part'#13#10#9#9',JD.Contractor'#13#10#9#9',JD.Job_Name'#13#10#9#9',JD.Job_Location'#13#10#9#9',' +
      'JD.Sales_Initial'#13#10#9#9',JD.PDSSalesRep'#13#10#9#9',JD.JobFolderLink'#13#10#9#9',RC.' +
      'ID'#13#10#9#9',RC.Description'#13#10#9#9',RC.SalesRep'#13#10#9#9',RC.ProductLine'#13#10#9#9',RC.' +
      'ProductLineID'#13#10#9#9',CASE '#13#10#9#9#9'WHEN RC.ProductLineID = 3 THEN CAST(' +
      'SSMC.Comments AS VARCHAR(200)) '#13#10#9#9#9'WHEN RC.ProductLineID = 5 TH' +
      'EN CAST(TMC.Comments AS VARCHAR(200)) '#13#10#9#9#9'WHEN RC.ProductLineID' +
      ' = 6 THEN CAST(WMC.Comments AS VARCHAR(200)) '#13#10#9#9#9'WHEN RC.Produc' +
      'tLineID = 7 THEN CAST(CMC.Comments AS VARCHAR(200)) '#13#10#9#9#9'WHEN RC' +
      '.ProductLineID = 8 THEN CAST(WCMC.Comments AS VARCHAR(200)) '#13#10#9#9 +
      #9'WHEN RC.ProductLineID = 9 THEN CAST(DMC.Comments AS VARCHAR(200' +
      ')) '#13#10#9#9'END'#13#10#9#9',RIGHT('#39'00'#39'+CAST(MONTH('#13#10#9#9#9'CASE'#13#10#9#9#9#9'WHEN CostDat' +
      'e IS NOT NULL THEN CostDate'#13#10#9#9#9#9'WHEN CostDate IS NULL AND ISNUL' +
      'L(DateIssued,0) <= ISNULL(InstalledDate,0) THEN InstalledDate'#13#10#9 +
      #9#9'END) AS VARCHAR(2)),2) + '#39'/01/'#39'+RIGHT('#39'0000'#39'+CAST(YEAR('#13#10#9#9#9'CA' +
      'SE'#13#10#9#9#9#9'WHEN CostDate IS NOT NULL THEN CostDate'#13#10#9#9#9#9'WHEN CostDa' +
      'te IS NULL AND ISNULL(DateIssued,0) <= ISNULL(InstalledDate,0) T' +
      'HEN InstalledDate'#13#10#9#9#9'END ) AS VARCHAR(4)),4)'#13#10#9') AS PRT'#13#10
    Parameters = <>
    Left = 440
    Top = 200
  end
  object dsFLPL: TDataSource
    DataSet = qryFLPL
    Left = 448
    Top = 256
  end
end
