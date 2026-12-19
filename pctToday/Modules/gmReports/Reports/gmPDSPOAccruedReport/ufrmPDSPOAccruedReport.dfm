inherited frmPDSPOAccruedReport: TfrmPDSPOAccruedReport
  Left = 1980
  Top = 25
  Caption = 'PDS Accrued PO'#39's Report'
  Position = poMainFormCenter
  WindowState = wsMaximized
  TextHeight = 13
  object cxTabControl1: TcxTabControl [1]
    Left = 0
    Top = 41
    Width = 658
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
    ExplicitWidth = 1165
    ClientRectBottom = 24
    ClientRectLeft = 4
    ClientRectRight = 654
    ClientRectTop = 24
  end
  object grdPDSPO: TcxGrid [2]
    Left = 0
    Top = 65
    Width = 658
    Height = 274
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
    ExplicitWidth = 1165
    ExplicitHeight = 682
    object tvPDSPO: TcxGridDBTableView
      OnMouseDown = tvPDSPOMouseDown
      FilterBox.Visible = fvAlways
      OnEditing = tvPDSPOEditing
      DataController.DataSource = dsPDSPO
      DataController.KeyFieldNames = 'PO_Num'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvPDSPOJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPOPOCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvPDSPOPOInstallCostIn
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvPDSPOJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSPOPOCost
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvPDSPOPOInstallCostIn
        end>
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
      Styles.ContentOdd = dmPDSPOAccruedReport.styOddRow
      OnCustomDrawColumnHeader = tvPDSPOCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvPDSPOCustomDrawGroupCell
      object tvPDSPOJobID: TcxGridDBColumn
        DataBinding.FieldName = 'JobID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 59
      end
      object tvPDSPOJobNum: TcxGridDBColumn
        Caption = 'Job#'
        DataBinding.FieldName = 'JobNum'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 48
      end
      object tvPDSPOPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 42
      end
      object tvPDSPOProductLineID: TcxGridDBColumn
        Caption = 'ProductLine ID'
        DataBinding.FieldName = 'ProductLineID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
      end
      object tvPDSPOProductLine: TcxGridDBColumn
        DataBinding.FieldName = 'ProductLine'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvPDSPOProductLineStylesGetContentStyle
        Width = 94
      end
      object tvPDSPOJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvPDSPOProductStage: TcxGridDBColumn
        Caption = 'Product Stage'
        DataBinding.FieldName = 'ProductStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvPDSPOProductStageDate: TcxGridDBColumn
        Caption = 'Product Stage Date'
        DataBinding.FieldName = 'ProductStageDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPDSPOPO_Num: TcxGridDBColumn
        Caption = 'POID'
        DataBinding.FieldName = 'PO_Num'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPDSPOPONumMain: TcxGridDBColumn
        Caption = 'PO#'
        DataBinding.FieldName = 'PONumMain'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPDSPOSplitNumber: TcxGridDBColumn
        Caption = 'Split#'
        DataBinding.FieldName = 'SplitNumber'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvPDSPOSplitCount: TcxGridDBColumn
        Caption = 'Part Count'
        DataBinding.FieldName = 'SplitCount'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPDSPOStage: TcxGridDBColumn
        Caption = 'PO Stage'
        DataBinding.FieldName = 'Stage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvPDSPOPOType: TcxGridDBColumn
        Caption = 'PO Type'
        DataBinding.FieldName = 'POType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvPDSPOOperationsLateRegular: TcxGridDBColumn
        Caption = 'Operations Late/Regular'
        DataBinding.FieldName = 'OperationsLateRegular'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvPDSPOPOCategory: TcxGridDBColumn
        Caption = 'PO Category'
        DataBinding.FieldName = 'POCategory'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvPDSPODescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 350
      end
      object tvPDSPOPOCost: TcxGridDBColumn
        Caption = 'PO Amount'
        DataBinding.FieldName = 'POCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvPDSPOPOProductCost: TcxGridDBColumn
        Caption = 'PO Product Amount'
        DataBinding.FieldName = 'POProductCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 72
      end
      object tvPDSPOPOInstallCost: TcxGridDBColumn
        Caption = 'PO Install Amount'
        DataBinding.FieldName = 'POInstallCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 72
      end
      object tvPDSPOPOInstallCostIn: TcxGridDBColumn
        Caption = 'PO In House Labor Amount'
        DataBinding.FieldName = 'POInstallCostIn'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvPDSPOVendorID: TcxGridDBColumn
        Caption = 'Vendor ID'
        DataBinding.FieldName = 'VendorID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPDSPOVendor: TcxGridDBColumn
        DataBinding.FieldName = 'Vendor'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPDSPODate_Issued: TcxGridDBColumn
        Caption = 'Date Issued'
        DataBinding.FieldName = 'Date_Issued'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPDSPOCancelledDate: TcxGridDBColumn
        Caption = 'Cancelled Date'
        DataBinding.FieldName = 'CancelledDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPDSPOCancelledBy: TcxGridDBColumn
        Caption = 'Cancelled By'
        DataBinding.FieldName = 'CancelledBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPDSPOCancelledReason: TcxGridDBColumn
        Caption = 'Cancelled Reason'
        DataBinding.FieldName = 'CancelledReason'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvPDSPOInstalledDate: TcxGridDBColumn
        Caption = 'Job Install Complete'
        DataBinding.FieldName = 'InstalledDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPDSPOInvoiceReceivedDate: TcxGridDBColumn
        Caption = 'Invoice Received Date'
        DataBinding.FieldName = 'InvoiceReceivedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPDSPOAutoAccruedDate: TcxGridDBColumn
        Caption = 'Auto Accrued Date'
        DataBinding.FieldName = 'AutoAccruedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPDSPOAccruedDate: TcxGridDBColumn
        Caption = 'Accrued Date'
        DataBinding.FieldName = 'AccruedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPDSPOPaidDate: TcxGridDBColumn
        Caption = 'Paid Date'
        DataBinding.FieldName = 'PaidDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvPDSPOWOID: TcxGridDBColumn
        Caption = 'WO#'
        DataBinding.FieldName = 'WOID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvPDSPOWOType: TcxGridDBColumn
        Caption = 'WO Type'
        DataBinding.FieldName = 'WOType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 85
      end
      object tvPDSPOSales_Initial: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
      end
      object tvPDSPOProductSalesRep: TcxGridDBColumn
        Caption = 'Product Sales Rep'
        DataBinding.FieldName = 'ProductSalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvPDSPOProductID: TcxGridDBColumn
        Caption = 'Product ID'
        DataBinding.FieldName = 'ProductID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvPDSPOOrderCompleteDate: TcxGridDBColumn
        Caption = 'Order Complete Date'
        DataBinding.FieldName = 'OrderCompleteDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 68
      end
      object tvPDSPOShippedDate: TcxGridDBColumn
        Caption = 'Shipped Date'
        DataBinding.FieldName = 'ShippedDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 68
      end
    end
    object lvPDSPO: TcxGridLevel
      GridView = tvPDSPO
    end
  end
  object pnlToolBar: TPanel [3]
    Left = 0
    Top = 0
    Width = 658
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 3
    ExplicitWidth = 1165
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
      Images = dmPDSPOAccruedReport.imgList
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
        GridLink = grdPDSPO
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdPDSPO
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
      Left = 440
      Top = 1
      Width = 217
      Height = 39
      Align = alRight
      Caption = 'Accrued PO'#39's'
      Color = clActiveCaption
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -27
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentBackground = False
      ParentFont = False
      TabOrder = 1
      ExplicitLeft = 947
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
    Grid = grdPDSPO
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
      Component = grdPDSPO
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
      ReportDocument.CreationDate = 45015.532834699070000000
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
  object dsPDSPO: TDataSource
    DataSet = qryPDSPO
    Left = 536
    Top = 328
  end
  object qryPDSPO: TFDQuery
    Connection = dmPDSPOAccruedReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @TABLE TABLE (PONum INT, MaxSplit INT)'
      ''
      'INSERT INTO @TABLE'
      
        'SELECT ISNULL(PONumMain, PO_Num), MAX(SplitNumber) FROM _MTO_Pur' +
        'chaseOrders WHERE SplitNumber > 1 GROUP BY ISNULL(PONumMain, PO_' +
        'Num)'
      ''
      'SELECT '
      #9'PO.JobID'
      #9',PO.Amount AS POCost '
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN PO.Amount END AS POProd' +
        'uctCost'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(PO.VendorID,0) <>' +
        ' 148 THEN PO.Amount END AS POInstallCost'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(PO.VendorID,0) = ' +
        '148 THEN PO.Amount END AS POInstallCostIn'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 0 THEN 1 ELSE 0  END AS POProd' +
        'uct'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(PO.VendorID,0) <>' +
        ' 148 THEN 1 ELSE 0 END AS POInstall'
      
        #9',CASE WHEN ISNULL(InstallPO,0) = 1 AND ISNULL(PO.VendorID,0) = ' +
        '148 THEN 1 ELSE 0 END AS POInstallIn'
      #9',PO.Date_Issued'
      #9',PO.InvoiceReceivedDate'
      #9',PO.CostDate AS AccruedDate'
      #9',PO.PaidDate'
      #9',PO.CancelledDate'
      #9',PO.CancelledBy'
      #9',PO.CancelledReason'
      #9',PO.PO_Num'
      #9',ISNULL(PO.PONumMain,PO.PO_Num) AS PONumMain'
      #9',PO.SplitNumber'
      
        #9',CASE WHEN T.MaxSplit IS NULL THEN '#39'1 of 1'#39' ELSE  CAST(PO.Split' +
        'Number AS VARCHAR(10))+'#39' of '#39'+CAST(T.MaxSplit AS VARCHAR(10)) EN' +
        'D AS SplitCount'
      #9',CASE WHEN PO.WOID = 0 THEN NULL ELSE PO.WOID END AS WOID'
      
        #9',CASE WHEN PO.Date_Issued > PO.CompleteDate THEN '#39'Late'#39'ELSE '#39'Re' +
        'gular'#39' END AS OperationsLateRegular'
      #9',PO.Stage'
      
        #9',CASE WHEN ISNULL(PO.InstallPO,0) = 1 THEN '#39'Labor'#39' ELSE '#39'Materi' +
        'al'#39' END AS POType'
      #9',PO.VendorID'
      #9',PO.ProductLineID'
      #9',PL.ProductLine'
      #9',V.CompanyName AS Vendor'
      #9',POC.POCategory'
      #9',W.WorkOrderType AS WOType'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Job_Name'
      #9',JD.Sales_Initial'
      #9',PS.ProductID'
      #9',PS.OrderCompleteDate'
      #9',PS.ShippedDate'
      #9',PS.InstalledDate'
      #9',CAST(PS.Description AS VARCHAR(200)) AS Description'
      #9',PS.ProductSalesRep'
      #9',PS.ProductStage'
      #9',PS.ProductStageDate'
      #9',CAST(RIGHT('#39'00'#39'+CAST(MONTH('
      #9#9'CASE'
      #9#9#9'WHEN PO.CostDate IS NOT NULL THEN PO.CostDate'
      
        #9#9#9'WHEN PO.CostDate IS NULL AND ISNULL(PO.Date_Issued,0) <= ISNU' +
        'LL(PS.InstalledDate,0) THEN PS.InstalledDate'
      #9#9'END) AS VARCHAR(2)),2) + '#39'/01/'#39'+RIGHT('#39'0000'#39'+CAST(YEAR('
      #9#9'CASE'
      #9#9#9'WHEN PO.CostDate IS NOT NULL THEN PO.CostDate'
      
        #9#9#9'WHEN PO.CostDate IS NULL AND ISNULL(PO.Date_Issued,0) <= ISNU' +
        'LL(PS.InstalledDate,0) THEN PS.InstalledDate'
      #9#9'END) AS VARCHAR(4)),4) AS DateTime)AS AutoAccruedDate'
      'FROM _MTO_PurchaseOrders PO'
      #9'INNER JOIN PCJobData JD On JD.ID = PO.JobID'
      #9'LEFT OUTER JOIN ProductLine PL ON PL.ID = PO.ProductLineID'
      
        #9'LEFT OUTER JOIN @TABLE T ON T.PONum = ISNULL(PO.PONumMain, PO.P' +
        'O_Num)'
      #9'LEFT OUTER JOIN _vMTO_POCategory POC ON POC.PO_Num = PO.PO_Num'
      #9'LEFT OUTER JOIN ProductWorkOrders WO ON WO.ID = PO.WOID'
      #9'LEFT OUTER JOIN Vendor V ON V.VendorID = PO.VendorID'
      #9'LEFT OUTER JOIN ('
      #9#9'SELECT PWO.ID'
      #9#9#9',PWO.TypeID'
      #9#9#9',WT.Description AS WorkOrderType'
      #9#9'FROM dbo.ProductWorkOrders AS PWO'
      #9#9'INNER JOIN dbo.ProductWOType AS WT ON PWO.TypeID = WT.ID'
      #9#9') AS W ON W.ID = PO.WOID'
      #9'LEFT OUTER JOIN'
      #9#9'('
      #9#9' SELECT'
      #9#9#9' P.ID AS ProductID'
      #9#9#9',P.JobID'
      #9#9#9',2 AS ProductLineID'
      #9#9#9',P.OrderComplete_Date AS OrderCompleteDate'
      #9#9#9',P.DeliveryInstall_Complete AS ShippedDate'
      #9#9#9',P.InstallInspected_Complete AS InstalledDate'
      #9#9#9',CAST(P.Description AS VARCHAR(200)) AS Description'
      #9#9#9',P.SalesRep AS ProductSalesRep'
      #9#9#9',S.ApplianceStage AS ProductStage'
      #9#9#9',S.ApplianceStageDate AS ProductStageDate'#9
      #9#9'FROM Appliance_Jobs P '
      #9#9#9'INNER JOIN vApplianceStage S ON S.ID = P.ID'
      #9#9'UNION ALL'
      #9#9'SELECT'
      #9#9#9' P.ID AS ProductID'
      #9#9#9',P.JobID'
      #9#9#9',3 AS ProductLineID'
      #9#9#9',P.OrderComplete_Date AS OrderCompleteDate'
      #9#9#9',P.DeliveryInstall_Complete AS ShippedDate'
      #9#9#9',P.InstallInspected_Complete AS InstalledDate'
      #9#9#9',CAST(P.Description AS VARCHAR(200)) AS Description'
      #9#9#9',P.SalesRep AS ProductSalesRep'
      #9#9#9',S.CounterTopStage AS ProductStage'
      #9#9#9',S.CounterTopStageDate AS ProductStageDate'#9
      #9#9'FROM CounterTop_Jobs P '
      #9#9#9'INNER JOIN vCounterTopStage S ON S.ID = P.ID'
      #9#9'UNION ALL'
      #9#9'SELECT'
      #9#9#9' P.ID AS ProductID'
      #9#9#9',P.JobID'
      #9#9#9',5 AS ProductLineID'
      #9#9#9',P.OrderComplete_Date AS OrderCompleteDate'
      #9#9#9',P.DeliveryInstall_Complete AS ShippedDate'
      #9#9#9',P.InstallInspected_Complete AS InstalledDate'
      #9#9#9',CAST(P.Description AS VARCHAR(200)) AS Description'
      #9#9#9',P.SalesRep AS ProductSalesRep'
      #9#9#9',S.TileStage AS ProductStage'
      #9#9#9',S.TileStageDate AS ProductStageDate'#9
      #9#9'FROM Tile_Jobs P '
      #9#9#9'INNER JOIN vTileStage S ON S.ID = P.ID'
      #9#9'UNION ALL'
      #9#9'SELECT'
      #9#9#9' P.ID AS ProductID'
      #9#9#9',P.JobID'
      #9#9#9',6 AS ProductLineID'
      #9#9#9',P.OrderComplete_Date AS OrderCompleteDate'
      #9#9#9',P.DeliveryInstall_Complete AS ShippedDate'
      #9#9#9',P.InstallInspected_Complete AS InstalledDate'
      #9#9#9',CAST(P.Description AS VARCHAR(200)) AS Description'
      #9#9#9',P.SalesRep AS ProductSalesRep'
      #9#9#9',S.WoodStage AS ProductStage'
      #9#9#9',S.WoodStageDate AS ProductStageDate'#9
      #9#9'FROM Wood_Jobs P '
      #9#9#9'INNER JOIN vWoodStage S ON S.ID = P.ID'
      #9#9'UNION ALL'
      #9#9'SELECT'
      #9#9#9' P.ID AS ProductID'
      #9#9#9',P.JobID'
      #9#9#9',7 AS ProductLineID'
      #9#9#9',P.OrderComplete_Date AS OrderCompleteDate'
      #9#9#9',P.DeliveryInstall_Complete AS ShippedDate'
      #9#9#9',P.InstallInspected_Complete AS InstalledDate'
      #9#9#9',CAST(P.Description AS VARCHAR(200)) AS Description'
      #9#9#9',P.SalesRep AS ProductSalesRep'
      #9#9#9',S.CarpetStage AS ProductStage'
      #9#9#9',S.CarpetStageDate AS ProductStageDate'#9
      #9#9'FROM Carpet_Jobs P '
      #9#9#9'INNER JOIN vCarpetStage S ON S.ID = P.ID'
      #9#9'UNION ALL'
      #9#9'SELECT'
      #9#9#9' P.ID AS ProductID'
      #9#9#9',P.JobID'
      #9#9#9',8 AS ProductLineID'
      #9#9#9',P.OrderComplete_Date AS OrderCompleteDate'
      #9#9#9',P.DeliveryInstall_Complete AS ShippedDate'
      #9#9#9',P.InstallInspected_Complete AS InstalledDate'
      #9#9#9',CAST(P.Description AS VARCHAR(200)) AS Description'
      #9#9#9',P.SalesRep AS ProductSalesRep'
      #9#9#9',S.WindowStage AS ProductStage'
      #9#9#9',S.WindowStageDate AS ProductStageDate'#9
      #9#9'FROM Window_Jobs P '
      #9#9#9'INNER JOIN vWindowStage S ON S.ID = P.ID'
      #9#9'UNION ALL'
      #9#9'SELECT'
      #9#9#9' P.ID AS ProductID'
      #9#9#9',P.JobID'
      #9#9#9',9 AS ProductLineID'
      #9#9#9',P.OrderComplete_Date AS OrderCompleteDate'
      #9#9#9',P.DeliveryInstall_Complete AS ShippedDate'
      #9#9#9',P.InstallInspected_Complete AS InstalledDate'
      #9#9#9',CAST(P.Description AS VARCHAR(200)) AS Description'
      #9#9#9',P.SalesRep AS ProductSalesRep'
      #9#9#9',S.DesignStage AS ProductStage'
      #9#9#9',S.DesignStageDate AS ProductStageDate'#9
      #9#9'FROM Design_Jobs P '
      #9#9#9'INNER JOIN vDesignStage S ON S.ID = P.ID'
      
        #9#9') PS ON PS.JobID = PO.JobID AND PS.ProductLineID = PO.ProductL' +
        'ineID'
      
        '--WHERE ISNULL(WO.TypeID,0) <> 3 AND CONVERT(VARCHAR(10),PO.Cost' +
        'Date, 120) BETWEEN CONVERT(VARCHAR(10),@STARTDATE, 120) AND CONV' +
        'ERT(VARCHAR(10),@ENDDATE, 120)'
      
        'WHERE ISNULL(WO.TypeID,0) <> 3 AND CONVERT(VARCHAR(10),CAST(RIGH' +
        'T('#39'00'#39'+CAST(MONTH('
      #9#9'CASE'
      #9#9#9'WHEN PO.CostDate IS NOT NULL THEN PO.CostDate'
      
        #9#9#9'WHEN PO.CostDate IS NULL AND ISNULL(PO.Date_Issued,0) <= ISNU' +
        'LL(PS.InstalledDate,0) THEN PS.InstalledDate'
      #9#9'END) AS VARCHAR(2)),2) + '#39'/01/'#39'+RIGHT('#39'0000'#39'+CAST(YEAR('
      #9#9'CASE'
      #9#9#9'WHEN PO.CostDate IS NOT NULL THEN PO.CostDate'
      
        #9#9#9'WHEN PO.CostDate IS NULL AND ISNULL(PO.Date_Issued,0) <= ISNU' +
        'LL(PS.InstalledDate,0) THEN PS.InstalledDate'
      
        #9#9'END) AS VARCHAR(4)),4) AS DateTime), 120) BETWEEN CONVERT(VARC' +
        'HAR(10),@STARTDATE, 120) AND CONVERT(VARCHAR(10),@ENDDATE, 120)'
      '')
    Left = 536
    Top = 264
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 44927d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45291d
      end>
  end
end
