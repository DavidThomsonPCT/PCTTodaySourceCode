inherited frmPDSRevenueForecastReport: TfrmPDSRevenueForecastReport
  Left = 1980
  Top = 25
  Caption = 'PDS Revenue Forecast Report'
  ClientHeight = 777
  ClientWidth = 1360
  Position = poMainFormCenter
  WindowState = wsMaximized
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1378
  ExplicitHeight = 818
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 758
    Width = 1360
    ExplicitTop = 758
    ExplicitWidth = 1360
  end
  object cxTabControl1: TcxTabControl [1]
    Left = 0
    Top = 41
    Width = 1360
    Height = 24
    Align = alTop
    TabOrder = 1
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
    ClientRectLeft = 4
    ClientRectRight = 1356
    ClientRectTop = 24
  end
  object grdInstall: TcxGrid [2]
    Left = 0
    Top = 65
    Width = 1360
    Height = 693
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
    object tvInstall: TcxGridDBTableView
      OnMouseDown = tvInstallMouseDown
      FilterBox.Visible = fvAlways
      OnEditing = tvInstallEditing
      DataController.DataSource = dsForecast
      DataController.KeyFieldNames = 'ID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skCount
          Position = spFooter
          Column = tvInstallJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvInstallFinalized_Amount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvInstallGrossProfit
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvInstallPOMaterialAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvInstallPOTotalAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvInstallPOLaborAmountSub
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvInstallInstallCompleteRevenue
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvInstallInstallScheduleRevenue
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvInstallPOLaborAmountIn
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skCount
          Column = tvInstallJobNum
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvInstallFinalized_Amount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvInstallGrossProfit
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvInstallPOMaterialAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvInstallPOTotalAmount
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvInstallPOLaborAmountSub
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvInstallInstallCompleteRevenue
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvInstallInstallScheduleRevenue
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvInstallPOLaborAmountIn
        end>
      DataController.OnCompare = tvInstallDataControllerCompare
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
      Styles.ContentOdd = dmPDSRevenueForecastReport.styOddRow
      OnCustomDrawColumnHeader = tvInstallCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvInstallCustomDrawGroupCell
      object tvInstallKeyField: TcxGridDBColumn
        Caption = 'Key Field'
        DataBinding.FieldName = 'KeyField'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvInstallID: TcxGridDBColumn
        Caption = 'JobID'
        DataBinding.FieldName = 'ID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvInstallJobNum: TcxGridDBColumn
        Caption = 'Job#'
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
      object tvInstallPart: TcxGridDBColumn
        DataBinding.FieldName = 'Part'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 45
      end
      object tvInstallProductLine: TcxGridDBColumn
        DataBinding.FieldName = 'ProductLine'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvInstallProductLineStylesGetContentStyle
        Width = 85
      end
      object tvInstallbidtype: TcxGridDBColumn
        Caption = 'Project Type'
        DataBinding.FieldName = 'ProjectType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvInstallBuilder: TcxGridDBColumn
        DataBinding.FieldName = 'Builder'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 200
      end
      object tvInstallProjectName: TcxGridDBColumn
        Caption = 'Project Name'
        DataBinding.FieldName = 'ProjectName'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvInstallJob_Name: TcxGridDBColumn
        Caption = 'Job Name'
        DataBinding.FieldName = 'Job_Name'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvInstallProductStage: TcxGridDBColumn
        Caption = 'Product Stage'
        DataBinding.FieldName = 'ProductStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 125
      end
      object tvInstallJob_Location: TcxGridDBColumn
        Caption = 'City'
        DataBinding.FieldName = 'Job_Location'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 150
      end
      object tvInstallContractorID: TcxGridDBColumn
        Caption = 'Contractor ID'
        DataBinding.FieldName = 'ContractorID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvInstallSales_Initial: TcxGridDBColumn
        Caption = 'Cab. Sales Rep'
        DataBinding.FieldName = 'Sales_Initial'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvInstallProjectID: TcxGridDBColumn
        Caption = 'Project ID'
        DataBinding.FieldName = 'ProjectID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvInstallCabinetStage: TcxGridDBColumn
        Caption = 'Cabinet Stage'
        DataBinding.FieldName = 'CabinetStage'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 125
      end
      object tvInstallCabinetStageDate: TcxGridDBColumn
        Caption = 'Cabinet Stage Date'
        DataBinding.FieldName = 'CabinetStageDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 68
      end
      object tvInstallFinalized_Date: TcxGridDBColumn
        Caption = 'Finalized Date'
        DataBinding.FieldName = 'Finalized_Date'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvInstallActualScheduleInstallDate: TcxGridDBColumn
        Caption = 'Actual / Schedule Install Date'
        DataBinding.FieldName = 'ActualScheduleInstallDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvInstallInstallCompleteRevenue: TcxGridDBColumn
        Caption = 'Install Complete Revenue'
        DataBinding.FieldName = 'InstallCompleteRevenue'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 82
      end
      object tvInstallInstallScheduleRevenue: TcxGridDBColumn
        Caption = 'Schedule Install Revenue'
        DataBinding.FieldName = 'InstallScheduleRevenue'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 82
      end
      object tvInstallFinalized_Amount: TcxGridDBColumn
        Caption = 'Total Amount'
        DataBinding.FieldName = 'Finalized_Amount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 82
      end
      object tvInstallPOMaterialCount: TcxGridDBColumn
        Caption = 'PO Material Count  '
        DataBinding.FieldName = 'POMaterialCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvInstallPOMaterialAmount: TcxGridDBColumn
        Caption = 'Material PO Cost'
        DataBinding.FieldName = 'POMaterialAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 82
      end
      object tvInstallPOLaborCountSub: TcxGridDBColumn
        Caption = 'Sub Labor PO Count'
        DataBinding.FieldName = 'POLaborCountSub'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvInstallPOLaborAmountSub: TcxGridDBColumn
        Caption = 'Sub Labor PO Cost'
        DataBinding.FieldName = 'POLaborAmountSub'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 82
      end
      object tvInstallPOLaborCountIn: TcxGridDBColumn
        Caption = 'In House Labor Count'
        DataBinding.FieldName = 'POLaborCountIn'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 65
      end
      object tvInstallPOLaborAmountIn: TcxGridDBColumn
        Caption = 'In House Labor Cost'
        DataBinding.FieldName = 'POLaborAmountIn'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 82
      end
      object tvInstallInHouseLabor: TcxGridDBColumn
        Caption = 'In House Labor'
        DataBinding.FieldName = 'InHouseLabor'
        PropertiesClassName = 'TcxImageComboBoxProperties'
        Properties.Alignment.Horz = taCenter
        Properties.Items = <
          item
            Description = 'Yes'
            ImageIndex = 0
            Value = True
          end
          item
            Description = 'No'
            Value = False
          end
          item
          end>
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvInstallPOTotalAmount: TcxGridDBColumn
        Caption = 'Total Cost'
        DataBinding.FieldName = 'POTotalAmount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 82
      end
      object tvInstallPOTotalCount: TcxGridDBColumn
        Caption = 'PO Total Count'
        DataBinding.FieldName = 'POTotalCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvInstallProductID: TcxGridDBColumn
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
      object tvInstallSalesRep: TcxGridDBColumn
        Caption = 'Product Sales Rep'
        DataBinding.FieldName = 'SalesRep'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvInstallDescription: TcxGridDBColumn
        DataBinding.FieldName = 'Description'
        PropertiesClassName = 'TcxMemoProperties'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 250
      end
      object tvInstallProductLineID: TcxGridDBColumn
        Caption = 'Product Line ID'
        DataBinding.FieldName = 'ProductLineID'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvInstallGrossProfit: TcxGridDBColumn
        Caption = 'Gross Profit'
        DataBinding.FieldName = 'GrossProfit'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 82
      end
      object tvInstallMargin: TcxGridDBColumn
        DataBinding.FieldName = 'Margin'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00%;(,0.00%)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 72
      end
      object tvInstallJobInstallComplete: TcxGridDBColumn
        Caption = 'Install Complete'
        DataBinding.FieldName = 'JobInstallComplete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvInstallSchedInstallComplete: TcxGridDBColumn
        Caption = 'Scheduled Install Complete'
        DataBinding.FieldName = 'SchedInstallComplete'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        HeaderAlignmentHorz = taCenter
        Width = 68
      end
      object tvInstallWOCount: TcxGridDBColumn
        Caption = '# Open WO'#39's'
        DataBinding.FieldName = 'WOCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        HeaderAlignmentHorz = taCenter
        Width = 55
      end
      object tvInstallInHouseBy: TcxGridDBColumn
        Caption = 'In House By'
        DataBinding.FieldName = 'InHouseBy'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
    end
    object lvInstall: TcxGridLevel
      GridView = tvInstall
    end
  end
  object pnlToolBar: TPanel [3]
    Left = 0
    Top = 0
    Width = 1360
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
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clYellow
      Images = dmPDSRevenueForecastReport.imgList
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
        GridLink = grdInstall
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdInstall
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
    Grid = grdInstall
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
      Component = grdInstall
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
    Left = 856
    Top = 4
  end
  object popFloorPO: TPopupMenu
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
  object qryForecast: TADODataSet
    Connection = dmPDSRevenueForecastReport.dbMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @STARTDATE DATETIME = :StartDate'#13#10'DECLARE @ENDDATE DATET' +
      'IME = :EndDate'#13#10#13#10'SELECT CAST(JD.ID AS VARCHAR(10)) + CAST(P.Pro' +
      'ductLineID AS VARCHAR(10)) AS KeyField'#13#10#9',JD.ID'#13#10#9',JD.JobNum'#13#10#9',' +
      'JD.Part'#13#10#9',JD.Job_Name'#13#10#9',JD.Job_Location'#13#10#9',JD.ContractorID'#13#10#9',' +
      'C.Name AS Builder'#13#10#9',JD.Sales_Initial'#13#10#9',JD.ProjectID'#13#10#9',CS.Cabi' +
      'netJobStage AS CabinetStage'#13#10#9',CS.CabinetJobStageDate AS Cabinet' +
      'StageDate'#13#10#9',PO.POMaterialCount'#13#10#9',PO.POMaterialAmount'#13#10#9',PO.POL' +
      'aborCountSub'#13#10#9',PO.POLaborAmountSub'#13#10#9',PO.POLaborCountIn'#13#10#9',PO.P' +
      'OLaborAmountIn'#13#10#9',PO.POTotalAmount'#13#10#9',PO.POTotalCount'#13#10#9',P.Produ' +
      'ctID'#13#10#9',P.Finalized_Date'#13#10#9',COALESCE(P.JobInstallComplete, PJS.I' +
      'nstallCompleteDate) AS ActualScheduleInstallDate'#13#10#9',P.JobInstall' +
      'Complete'#13#10#9',P.Finalized_Amount'#13#10#9',CASE WHEN P.JobInstallComplete' +
      ' IS NOT NULL THEN P.Finalized_Amount END AS InstallCompleteReven' +
      'ue'#13#10#9',CASE WHEN P.JobInstallComplete IS NULL THEN P.Finalized_Am' +
      'ount END AS InstallScheduleRevenue'#13#10#9',P.SalesRep'#13#10#9',P.Descriptio' +
      'n'#13#10#9',P.ProductStage'#13#10#9',P.ProductLineID'#13#10#9',P.ProductLine'#13#10#9',('#13#10#9#9 +
      'SELECT COUNT(ID) AS CountThis'#13#10#9#9'FROM dbo.ProductWorkOrders'#13#10#9#9'W' +
      'HERE (JobID = JD.ID)'#13#10#9#9#9'AND (ProductID = P.ProductID)'#13#10#9#9#9'AND (' +
      'ClosedDate IS NULL)'#13#10#9#9') AS WOCount'#13#10#13#10#9',ISNULL(P.Finalized_Amou' +
      'nt, 0) - (ISNULL(PO.POTotalAmount, 0) + ISNULL(P.DiscountAmount,' +
      ' 0) + ISNULL(P.SalesTaxAmount, 0)) AS GrossProfit'#13#10#9',CASE WHEN P' +
      '.ProductStage IN ('#39'03 - Sold'#39','#39'04 - Finalized'#39') THEN NULL '#13#10#9'ELS' +
      'E'#13#10#9'('#13#10#9#9'CASE '#13#10#9#9#9'WHEN P.Finalized_Amount <> 0'#13#10#9#9#9#9'THEN ((ISNU' +
      'LL(P.Finalized_Amount, 0) - (ISNULL(PO.POTotalAmount, 0) + ISNUL' +
      'L(P.DiscountAmount, 0) + ISNULL(P.SalesTaxAmount, 0)))) / P.Fina' +
      'lized_Amount'#13#10#9#9#9'ELSE 0'#13#10#9#9#9'END'#13#10#9#9') * 100 END AS Margin'#13#10#9',P.In' +
      'HouseLabor'#13#10#9',P.InHouseBy'#13#10#9',PP.ProjectType'#13#10#9',PP.ProjectName'#13#10#9 +
      ',PJS.InstallCompleteDate AS SchedInstallComplete'#13#10'FROM ('#13#10#9'SELEC' +
      'T AJ.ID AS ProductID'#13#10#9#9',AJ.JobID'#13#10#9#9',AJ.Finalized_Date'#13#10#9#9',AJ.F' +
      'inalized_Amount'#13#10#9#9',AJ.DiscountAmount'#13#10#9#9',AJ.SalesTaxAmount'#13#10#9#9',' +
      'AJ.SalesRep'#13#10#9#9',AJ.Description'#13#10#9#9',AJ.InHouseLabor'#13#10#9#9',AJ.InHous' +
      'eBy'#13#10#9#9',ST.ApplianceStage AS ProductStage'#13#10#9#9',2 AS ProductLineID' +
      #13#10#9#9','#39'Appliance'#39' AS ProductLine'#13#10#9#9',InstallInspected_Complete AS' +
      ' JobInstallComplete'#13#10#9'FROM dbo.Appliance_Jobs AS AJ'#13#10#9'INNER JOIN' +
      ' dbo.vApplianceStage AS ST ON ST.ID = AJ.ID'#13#10#9#13#10#9'UNION ALL'#13#10#9#13#10#9 +
      'SELECT AJ.ID AS ProductID'#13#10#9#9',AJ.JobID'#13#10#9#9',AJ.Finalized_Date'#13#10#9#9 +
      ',AJ.Finalized_Amount'#13#10#9#9',AJ.DiscountAmount'#13#10#9#9',0 AS SalesTaxAmou' +
      'nt'#13#10#9#9',AJ.SalesRep'#13#10#9#9',AJ.Description'#13#10#9#9',AJ.InHouseLabor'#13#10#9#9',AJ' +
      '.InHouseBy'#13#10#9#9',ST.CounterTopStage AS ProductStage'#13#10#9#9',3 AS Produ' +
      'ctLineID'#13#10#9#9','#39'Solid Surface'#39' AS ProductLine'#13#10#9#9',InstallInspected' +
      '_Complete AS JobInstallComplete'#13#10#9'FROM dbo.CounterTop_Jobs AS AJ' +
      #13#10#9'INNER JOIN dbo.vCounterTopStage AS ST ON ST.ID = AJ.ID'#13#10#9#13#10#9'U' +
      'NION ALL'#13#10#9#13#10#9'SELECT AJ.ID AS ProductID'#13#10#9#9',AJ.JobID'#13#10#9#9',AJ.Fina' +
      'lized_Date'#13#10#9#9',AJ.Finalized_Amount'#13#10#9#9',AJ.DiscountAmount'#13#10#9#9',0 A' +
      'S SalesTaxAmount'#13#10#9#9',AJ.SalesRep'#13#10#9#9',AJ.Description'#13#10#9#9',AJ.InHou' +
      'seLabor'#13#10#9#9',AJ.InHouseBy'#13#10#9#9',ST.TileStage AS ProductStage'#13#10#9#9',5 ' +
      'AS ProductLineID'#13#10#9#9','#39'Tile'#39' AS ProductLine'#13#10#9#9',InstallInspected_' +
      'Complete AS JobInstallComplete'#13#10#9'FROM dbo.Tile_Jobs AS AJ'#13#10#9'INNE' +
      'R JOIN dbo.vTileStage AS ST ON ST.ID = AJ.ID'#13#10#9#13#10#9'UNION ALL'#13#10#9#13#10 +
      #9'SELECT AJ.ID AS ProductID'#13#10#9#9',AJ.JobID'#13#10#9#9',AJ.Finalized_Date'#13#10#9 +
      #9',AJ.Finalized_Amount'#13#10#9#9',AJ.DiscountAmount'#13#10#9#9',0 AS SalesTaxAmo' +
      'unt'#13#10#9#9',AJ.SalesRep'#13#10#9#9',AJ.Description'#13#10#9#9',AJ.InHouseLabor'#13#10#9#9',A' +
      'J.InHouseBy'#13#10#9#9',ST.WoodStage AS ProductStage'#13#10#9#9',6 AS ProductLin' +
      'eID'#13#10#9#9','#39'Wood'#39' AS ProductLine'#13#10#9#9',InstallInspected_Complete AS J' +
      'obInstallComplete'#13#10#9'FROM dbo.Wood_Jobs AS AJ'#13#10#9'INNER JOIN dbo.vW' +
      'oodStage AS ST ON ST.ID = AJ.ID'#13#10#9#13#10#9'UNION ALL'#13#10#9#13#10#9'SELECT AJ.ID' +
      ' AS ProductID'#13#10#9#9',AJ.JobID'#13#10#9#9',AJ.Finalized_Date'#13#10#9#9',AJ.Finalize' +
      'd_Amount'#13#10#9#9',AJ.DiscountAmount'#13#10#9#9',0 AS SalesTaxAmount'#13#10#9#9',AJ.Sa' +
      'lesRep'#13#10#9#9',AJ.Description'#13#10#9#9',AJ.InHouseLabor'#13#10#9#9',AJ.InHouseBy'#13#10 +
      #9#9',ST.CarpetStage AS ProductStage'#13#10#9#9',7 AS ProductLineID'#13#10#9#9','#39'Ca' +
      'rpet'#39' AS ProductLine'#13#10#9#9',InstallInspected_Complete AS JobInstall' +
      'Complete'#13#10#9'FROM dbo.Carpet_Jobs AS AJ'#13#10#9'INNER JOIN dbo.vCarpetSt' +
      'age AS ST ON ST.ID = AJ.ID'#13#10#9#13#10#9'UNION ALL'#13#10#9#13#10#9'SELECT AJ.ID AS P' +
      'roductID'#13#10#9#9',AJ.JobID'#13#10#9#9',AJ.Finalized_Date'#13#10#9#9',(AJ.Finalized_Am' +
      'ount - AJ.DiscountAmount) AS Finalized_Amount'#13#10#9#9',AJ.DiscountAmo' +
      'unt'#13#10#9#9',AJ.SalesTaxAmount'#13#10#9#9',AJ.SalesRep'#13#10#9#9',AJ.Description'#13#10#9#9 +
      ',AJ.InHouseLabor'#13#10#9#9',AJ.InHouseBy'#13#10#9#9',ST.WindowStage AS ProductS' +
      'tage'#13#10#9#9',8 AS ProductLineID'#13#10#9#9','#39'Window Covering'#39' AS ProductLine' +
      #13#10#9#9',InstallInspected_Complete AS JobInstallComplete'#13#10#9'FROM dbo.' +
      'Window_Jobs AS AJ'#13#10#9'INNER JOIN dbo.vWindowStage AS ST ON ST.ID =' +
      ' AJ.ID'#13#10#9') AS P'#13#10'INNER JOIN dbo.PCJobData AS JD ON JD.ID = P.Job' +
      'ID'#13#10'LEFT OUTER JOIN ProductProjects PP ON PP.ID = JD.ProjectID'#13#10 +
      'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'#13#10'INNER JOIN d' +
      'bo.vCabinetStagewithIdx AS CS ON CS.ID = JD.ID'#13#10'INNER JOIN dbo.C' +
      'ontractor AS C ON C.ID = JD.ContractorID'#13#10'LEFT OUTER JOIN ('#13#10#9'SE' +
      'LECT JobID'#13#10#9#9',ProductLineID'#13#10#9#9',COUNT(PO_Num) AS POTotalCount'#13#10 +
      #9#9',SUM(Amount) AS POTotalAmount'#13#10#9#9',SUM(CASE WHEN ISNULL(Install' +
      'PO, 0) = 0 THEN Amount END) AS POMaterialAmount'#13#10#9#9',SUM(CASE WHE' +
      'N ISNULL(InstallPO, 0) = 0 THEN 1 ELSE 0 END) AS POMaterialCount' +
      #13#10#9#9',SUM(CASE WHEN ISNULL(InstallPO, 0) = 1 AND ISNULL(VendorID,' +
      '0) = 148 THEN Amount END) AS POLaborAmountIn'#13#10#9#9',SUM(CASE WHEN I' +
      'SNULL(InstallPO, 0) = 1 AND ISNULL(VendorID,0) = 148 THEN 1 ELSE' +
      ' 0 END) AS POLaborCountIn'#13#10#9#9',SUM(CASE WHEN ISNULL(InstallPO, 0)' +
      ' = 1 AND ISNULL(VendorID, 0) <> 148 THEN Amount END) AS POLaborA' +
      'mountSub'#13#10#9#9',SUM(CASE WHEN ISNULL(InstallPO, 0) = 1 AND ISNULL(V' +
      'endorID, 0) <> 148 THEN 1 ELSE 0 END) AS POLaborCountSub'#13#10#9'FROM ' +
      'dbo._MTO_PurchaseOrders'#13#10#9'WHERE (CancelledDate IS NULL)'#13#10#9'GROUP ' +
      'BY JobID'#13#10#9#9',ProductLineID'#13#10#9') AS PO ON PO.JobID = JD.ID'#13#10#9'AND P' +
      'O.ProductLineID = P.ProductLineID'#13#10'LEFT OUTER JOIN dbo.ProductJo' +
      'bSchedule AS PJS ON PJS.JobID = JD.ID'#13#10#9'AND PJS.ProjectID = JD.P' +
      'rojectID'#13#10#9'AND PJS.ProductLineID = P.ProductLineID'#13#10#13#10'WHERE (P.F' +
      'inalized_Date IS NOT NULL) AND COALESCE(P.JobInstallComplete, PJ' +
      'S.InstallCompleteDate) BETWEEN @STARTDATE AND @ENDDATE'#13#10
    Parameters = <
      item
        Name = 'StartDate'
        DataType = ftDateTime
        Size = -1
        Value = 44197d
      end
      item
        Name = 'EndDate'
        DataType = ftWideString
        Size = 10
        Value = '12/01/2023'
      end>
    Left = 456
    Top = 192
  end
  object dsForecast: TDataSource
    DataSet = qryForecast
    Left = 456
    Top = 248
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
end
