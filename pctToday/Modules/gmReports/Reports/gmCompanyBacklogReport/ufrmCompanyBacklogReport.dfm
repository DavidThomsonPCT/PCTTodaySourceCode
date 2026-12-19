inherited frmCompanyBacklogReport: TfrmCompanyBacklogReport
  Left = 2104
  Top = 53
  Caption = 'Company Backlog Report'
  ClientHeight = 707
  ClientWidth = 1036
  Position = poOwnerFormCenter
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 688
    Width = 1036
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 1036
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 658
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 383
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmCompanyBacklogReport.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdBackLog
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        OnClick = btnResetGridClick
        GridLink = grdBackLog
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
        GridLink = grdBackLog
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdBackLog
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
        Hint = 'Date Range'
        Caption = 'btnDateRange'
        ImageIndex = 10
        OnClick = btnDateRangeClick
      end
    end
    object cbShowWeekends: TCheckBox
      Left = 648
      Top = 18
      Width = 137
      Height = 17
      Caption = 'Show Workdays Only'
      Checked = True
      State = cbChecked
      TabOrder = 1
      OnClick = cbShowWeekendsClick
    end
    object lblDateRange: TcxLabel
      Left = 410
      Top = 6
      Caption = 'Start Date: 1/1/2007 '
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      TabOrder = 2
    end
  end
  object cxPageControl1: TcxPageControl [2]
    Left = 0
    Top = 41
    Width = 1036
    Height = 647
    Align = alClient
    TabOrder = 2
    Properties.ActivePage = tsChart
    Properties.CustomButtons.Buttons = <>
    ExplicitWidth = 658
    ExplicitHeight = 298
    ClientRectBottom = 647
    ClientRectRight = 1036
    ClientRectTop = 24
    object tsGrid: TcxTabSheet
      Caption = 'Grid'
      ImageIndex = 0
      ExplicitWidth = 658
      ExplicitHeight = 274
      object grdBackLog: TcxGrid
        Left = 0
        Top = 0
        Width = 1036
        Height = 623
        Align = alClient
        TabOrder = 0
        ExplicitWidth = 658
        ExplicitHeight = 274
        object btvBacklog: TcxGridDBBandedTableView
          OnMouseDown = btvBacklogMouseDown
          OnEditing = btvBacklogEditing
          DataController.DataSource = dsBackLog
          DataController.DetailKeyFieldNames = 'CalendarDays'
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.DefaultGroupSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Position = spFooter
              Column = btvBacklogCalendarDays
            end
            item
              Format = '$,0;($,0)'
              Kind = skAverage
              Position = spFooter
              Column = btvBacklogGFCAmount
            end
            item
              Format = '$,0;($,0)'
              Kind = skAverage
              Position = spFooter
              Column = btvBacklogSalesBacklogAmount
            end
            item
              Format = '$,0;($,0)'
              Kind = skAverage
              Position = spFooter
              Column = btvBacklogstorageAmount
            end
            item
              Format = '$,0;($,0)'
              Kind = skAverage
              Position = spFooter
              Column = btvBacklogGFCLFPrice
            end
            item
              Format = '$,0;($,0)'
              Kind = skAverage
              Position = spFooter
              Column = btvBacklogSalesBacklogLFPrice
            end
            item
              Format = '$,0;($,0)'
              Kind = skAverage
              Position = spFooter
              Column = btvBacklogstorageLFPrice
            end
            item
              Format = ',0'
              Kind = skAverage
              Position = spFooter
              Column = btvBacklogGFCLF
            end
            item
              Format = ',0'
              Kind = skAverage
              Position = spFooter
              Column = btvBacklogsalesbacklogLF
            end
            item
              Format = ',0'
              Kind = skAverage
              Position = spFooter
              Column = btvBacklogstorageLF
            end>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = btvBacklogCalendarDays
            end
            item
              Format = '$,0;($,0)'
              Kind = skAverage
              Column = btvBacklogGFCAmount
            end
            item
              Format = '$,0;($,0)'
              Kind = skAverage
              Column = btvBacklogSalesBacklogAmount
            end
            item
              Format = '$,0;($,0)'
              Kind = skAverage
              Column = btvBacklogstorageAmount
            end
            item
              Format = '$,0;($,0)'
              Kind = skAverage
              Column = btvBacklogGFCLFPrice
            end
            item
              Format = '$,0;($,0)'
              Kind = skAverage
              Column = btvBacklogSalesBacklogLFPrice
            end
            item
              Format = '$,0;($,0)'
              Kind = skAverage
              Column = btvBacklogstorageLFPrice
            end
            item
              Format = ',0'
              Kind = skAverage
              Column = btvBacklogGFCLF
            end
            item
              Format = ',0'
              Kind = skAverage
              Column = btvBacklogsalesbacklogLF
            end
            item
              Format = ',0'
              Kind = skAverage
              Column = btvBacklogstorageLF
            end>
          DataController.OnCompare = btvBacklogDataControllerCompare
          OptionsBehavior.CellHints = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsCustomize.BandsQuickCustomization = True
          OptionsView.CellAutoHeight = True
          OptionsView.Footer = True
          OptionsView.GroupFooters = gfAlwaysVisible
          OptionsView.HeaderAutoHeight = True
          Styles.ContentOdd = dmCompanyBacklogReport.styOddRow
          Styles.OnGetContentStyle = btvBacklogStylesGetContentStyle
          OnCustomDrawGroupCell = btvBacklogCustomDrawGroupCell
          Bands = <
            item
            end
            item
              Caption = 'Sales Backlog'
            end
            item
              Caption = 'Storage'
            end
            item
              Caption = 'GFC'
            end>
          object btvBacklogCalendarDays: TcxGridDBBandedColumn
            Caption = 'Calendar Days'
            DataBinding.FieldName = 'CalendarDays'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            FooterAlignmentHorz = taCenter
            GroupIndex = 0
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 80
            Position.BandIndex = 0
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object btvBacklogOfficeWorkdays: TcxGridDBBandedColumn
            Caption = 'Workdays'
            DataBinding.FieldName = 'OfficeWorkdays'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 75
            Position.BandIndex = 0
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object btvBacklogSalesBacklogAmount: TcxGridDBBandedColumn
            Caption = 'Sales Amount'
            DataBinding.FieldName = 'SalesBacklogAmount'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = '$,0;($,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 110
            Position.BandIndex = 1
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object btvBacklogsalesbacklogLF: TcxGridDBBandedColumn
            Caption = 'Sales LF'
            DataBinding.FieldName = 'salesbacklogLF'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0;(,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 75
            Position.BandIndex = 1
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object btvBacklogSalesBacklogLFPrice: TcxGridDBBandedColumn
            Caption = 'Sales LF/Price'
            DataBinding.FieldName = 'SalesBacklogLFPrice'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = '$,0;($,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 95
            Position.BandIndex = 1
            Position.ColIndex = 2
            Position.RowIndex = 0
          end
          object btvBacklogstorageAmount: TcxGridDBBandedColumn
            Caption = 'Storage Amount'
            DataBinding.FieldName = 'storageAmount'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = '$,0;($,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 110
            Position.BandIndex = 2
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object btvBacklogstorageLF: TcxGridDBBandedColumn
            Caption = 'Storage LF'
            DataBinding.FieldName = 'storageLF'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0;(,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 75
            Position.BandIndex = 2
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object btvBacklogstorageLFPrice: TcxGridDBBandedColumn
            Caption = 'Storage LF/Price'
            DataBinding.FieldName = 'storageLFPrice'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = '$,0;($,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 95
            Position.BandIndex = 2
            Position.ColIndex = 2
            Position.RowIndex = 0
          end
          object btvBacklogGFCAmount: TcxGridDBBandedColumn
            Caption = 'GFC Amount'
            DataBinding.FieldName = 'GFCAmount'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = '$,0;($,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 110
            Position.BandIndex = 3
            Position.ColIndex = 0
            Position.RowIndex = 0
          end
          object btvBacklogGFCLF: TcxGridDBBandedColumn
            Caption = 'GFC LF'
            DataBinding.FieldName = 'GFCLF'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0;(,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 75
            Position.BandIndex = 3
            Position.ColIndex = 1
            Position.RowIndex = 0
          end
          object btvBacklogGFCLFPrice: TcxGridDBBandedColumn
            Caption = 'GFC LF/Price'
            DataBinding.FieldName = 'GFCLFPrice'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = '$,0;($,0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 95
            Position.BandIndex = 3
            Position.ColIndex = 2
            Position.RowIndex = 0
          end
        end
        object lvBackLog: TcxGridLevel
          GridView = btvBacklog
        end
      end
    end
    object tsChart: TcxTabSheet
      Caption = 'Chart'
      ImageIndex = 1
      object ccRank1: TdxChartControl
        Left = 0
        Top = 0
        Width = 1036
        Height = 623
        Align = alClient
        Legend.AlignmentHorz = Center
        Titles = <
          item
            Text = 'Backlog'
          end>
        ToolTips.DefaultMode = Crosshair
        object dxChartXYDiagram1: TdxChartXYDiagram
          Legend.Title.Visible = False
          Axes.AxisX.Title.Appearance.FontOptions.Bold = False
          Axes.AxisX.Title.Visible = False
          Axes.AxisX.Title.Text = 'Week'
          Axes.AxisY.Title.Visible = False
          Axes.AxisY.Title.Text = 'Rank 1'
          object dxChartXYSeries1: TdxChartXYSeries
            Caption = 'Sales'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsSales
            DataBinding.ArgumentField.FieldName = 'CalendarDays'
            DataBinding.ValueField.FieldName = 'SalesBacklogAmount'
            EmptyPointsDisplayMode = Gap
            ViewType = 'Line'
            SortOrder = soAscending
            ColorSchemeIndex = 0
          end
          object dxChartXYSeries2: TdxChartXYSeries
            Caption = 'Storage'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsStorage
            DataBinding.ArgumentField.FieldName = 'CalendarDays'
            DataBinding.ValueField.FieldName = 'storageAmount'
            ViewType = 'Line'
            SortOrder = soAscending
            ColorSchemeIndex = 1
          end
          object dxChartXYSeries3: TdxChartXYSeries
            Caption = 'GFC'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsGFC
            DataBinding.ArgumentField.FieldName = 'CalendarDays'
            DataBinding.ValueField.FieldName = 'GFCAmount'
            ViewType = 'Line'
            SortOrder = soAscending
            ColorSchemeIndex = 2
          end
        end
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 346
    Top = 108
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 383
    Top = 108
  end
  inherited tmrCheckUpdate: TTimer
    Left = 310
    Top = 108
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 419
    Top = 108
  end
  object dsBackLog: TDataSource
    DataSet = qryBackLog
    Left = 88
    Top = 272
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 112
    Top = 224
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 456
    Top = 108
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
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
    Left = 224
    Top = 200
  end
  object qryBackLog: TFDQuery
    Filtered = True
    Filter = 'OfficeWorkdays = '#39'Workday'#39
    Connection = dmCompanyBacklogReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      ''
      'SELECT '
      '    C.CalendarDays,'
      '    -- Sales Backlog'
      '    SB.SalesBacklogAmount,'
      '    SB.salesbacklogLF,'
      '    SB.SalesBacklogLFPrice,'
      '    -- Storage Backlog'
      '    ST.storageAmount,'
      '    ST.storageLF,'
      '    ST.storageLFPrice,'
      '    -- GFC Backlog'
      '    GFC.GFCAmount,'
      '    GFC.GFCLF,'
      '    GFC.GFCLFPrice,'
      '    C.MfgWorkHours,'
      '    C.WeekDays,'
      '    C.OfficeWorkdays'
      'FROM Calendar C'
      ''
      '-- SALES BACKLOG'
      'LEFT JOIN ('
      '    SELECT '
      '        Calendar.CalendarDays,'
      
        '        SUM(PCJobData.Finalized_Sales_Amount) AS SalesBacklogAmo' +
        'unt,'
      '        SUM(LF_size_final) AS salesbacklogLF,'
      
        '        SUM(PCJobData.Finalized_Sales_Amount) / NULLIF(SUM(LF_si' +
        'ze_final), 0) AS SalesBacklogLFPrice'
      '    FROM PCJobData'
      '    CROSS JOIN Calendar'
      '    WHERE PCJobData.Mfg_Start > '#39'2020-01-01'#39
      
        '      AND Calendar.CalendarDays BETWEEN PCJobData.Finalized_Sale' +
        's AND DATEADD(day, -1, PCJobData.Mfg_Start)'
      '    GROUP BY Calendar.CalendarDays'
      ') SB ON SB.CalendarDays = C.CalendarDays'
      ''
      '-- STORAGE BACKLOG'
      'LEFT JOIN ('
      '    SELECT'
      '        Calendar.CalendarDays,'
      '        SUM(PCJobData.Finalized_Sales_Amount) AS storageAmount,'
      '        SUM(LF_SIZE_FINAL) AS storageLF,'
      
        '        SUM(PCJobData.Finalized_Sales_Amount) / NULLIF(SUM(LF_si' +
        'ze_final), 0) AS storageLFPrice'
      '    FROM PCJobData'
      '    CROSS JOIN Calendar'
      '    WHERE Calendar.CalendarDays BETWEEN PCJobData.Mfg_Start '
      
        '          AND DATEADD(day, -1, COALESCE(PCJobData.Shipped, PCJob' +
        'Data.Committed_Delivery_Date))'
      '      AND PCJobData.Mfg_Start > '#39'2020-01-01'#39
      '    GROUP BY Calendar.CalendarDays'
      ') ST ON ST.CalendarDays = C.CalendarDays'
      ''
      '-- GFC BACKLOG'
      'LEFT JOIN ('
      '    SELECT '
      '        Calendar.CalendarDays,'
      '        SUM(PCJobData.Finalized_Sales_Amount) AS GFCAmount,'
      '        SUM(LF_size_final) AS GFCLF,'
      
        '        SUM(PCJobData.Finalized_Sales_Amount) / NULLIF(SUM(LF_si' +
        'ze_final), 0) AS GFCLFPrice'
      '    FROM PCJobData'
      '    CROSS JOIN Calendar'
      '    WHERE PCJobData.Green_Folder_Completed > '#39'2020-01-01'#39
      
        '      AND Calendar.CalendarDays BETWEEN PCJobData.Green_Folder_C' +
        'ompleted '
      
        '          AND DATEADD(day, -1, COALESCE(PCJobData.Finalized_sale' +
        's, '#39'2030-01-01'#39'))'
      '    GROUP BY Calendar.CalendarDays'
      ') GFC ON GFC.CalendarDays = C.CalendarDays'
      ''
      'WHERE C.CalendarDays BETWEEN @STARTDATE AND @ENDDATE '
      'ORDER BY C.CalendarDays;')
    Left = 88
    Top = 184
    ParamData = <
      item
        Name = 'STARTDATE'
        ParamType = ptInput
      end
      item
        Name = 'ENDDATE'
        ParamType = ptInput
      end>
  end
  object pmPeriod: TPopupMenu
    Left = 152
    Top = 314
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
    DesignInfo = 5243552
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
    PopupMenus = <>
    Left = 640
    Top = 145
  end
  object qrySales: TFDQuery
    Filtered = True
    Filter = 'OfficeWorkdays = '#39'Workday'#39
    Connection = dmCompanyBacklogReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      ''
      'SELECT '
      #9'CONVERT(VARCHAR(10),C.CalendarDays,101) AS CalendarDays,'
      #9'-- Sales Backlog'
      #9'SB.SalesBacklogAmount,'
      #9'C.WeekDays,'
      #9'C.OfficeWorkdays'
      'FROM Calendar C'
      ''
      '-- SALES BACKLOG'
      'LEFT JOIN ('
      '    SELECT '
      '        Calendar.CalendarDays,'
      
        '        FORMAT(SUM(PCJobData.Finalized_Sales_Amount), '#39'C'#39', '#39'en-U' +
        'S'#39') AS SalesBacklogAmount,'
      '        SUM(LF_size_final) AS salesbacklogLF,'
      
        '        SUM(PCJobData.Finalized_Sales_Amount) / SUM(LF_size_fina' +
        'l) AS SalesBacklogLFPrice'
      '    FROM PCJobData'
      '    CROSS JOIN Calendar'
      '    WHERE PCJobData.Mfg_Start > '#39'1/1/20'#39
      
        '      AND Calendar.CalendarDays BETWEEN PCJobData.Finalized_Sale' +
        's AND PCJobData.Mfg_Start - 1'
      '    GROUP BY Calendar.CalendarDays'
      ') SB ON SB.CalendarDays = C.CalendarDays'
      'WHERE C.CalendarDays BETWEEN @STARTDATE AND @ENDDATE '
      'ORDER BY C.CalendarDays;'
      '')
    Left = 408
    Top = 361
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsSales: TDataSource
    DataSet = qrySales
    Left = 408
    Top = 417
  end
  object qryStorage: TFDQuery
    Filtered = True
    Filter = 'OfficeWorkdays = '#39'Workday'#39
    Connection = dmCompanyBacklogReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      ''
      'SELECT '
      #9'CONVERT(VARCHAR(10),C.CalendarDays,101) AS CalendarDays,'
      #9'-- Storage Backlog'
      #9'ST.storageAmount,'
      #9'C.WeekDays,'
      #9'C.OfficeWorkdays'
      'FROM Calendar C'
      '-- STORAGE BACKLOG'
      'LEFT JOIN ('
      '    SELECT'
      '        Calendar.CalendarDays,'
      
        '        Format(SUM(PCJobData.Finalized_Sales_Amount), '#39'C'#39', '#39'en-U' +
        'S'#39') AS storageAmount,'
      '        SUM(LF_SIZE_FINAL) AS storageLF,'
      
        '        SUM(PCJobData.Finalized_Sales_Amount) / SUM(LF_size_fina' +
        'l) AS storageLFPrice'
      '    FROM PCJobData'
      '    CROSS JOIN Calendar'
      '    WHERE Calendar.CalendarDays BETWEEN PCJobData.Mfg_Start '
      
        '          AND COALESCE(PCJobData.Shipped - 1, PCJobData.Committe' +
        'd_Delivery_Date - 1)'
      '      AND PCJobData.Mfg_Start > '#39'1/1/20'#39
      '    GROUP BY Calendar.CalendarDays'
      ') ST ON ST.CalendarDays = C.CalendarDays'
      ''
      'WHERE C.CalendarDays BETWEEN @STARTDATE AND @ENDDATE  '
      'ORDER BY C.CalendarDays;'
      '')
    Left = 480
    Top = 361
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsStorage: TDataSource
    DataSet = qryStorage
    Left = 480
    Top = 417
  end
  object qryGFC: TFDQuery
    Filtered = True
    Filter = 'OfficeWorkdays = '#39'Workday'#39
    Connection = dmCompanyBacklogReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      ''
      'SELECT '
      #9'CONVERT(VARCHAR(10),C.CalendarDays,101) AS CalendarDays,'
      #9'-- GFC Backlog'
      #9'GFC.GFCAmount,'
      #9'C.WeekDays,'
      #9'C.OfficeWorkdays'
      'FROM Calendar C'
      ''
      '-- GFC BACKLOG'
      'LEFT JOIN ('
      '    SELECT '
      '        Calendar.CalendarDays,'
      
        '        Format(SUM(PCJobData.Finalized_Sales_Amount), '#39'C'#39', '#39'en-U' +
        'S'#39') AS GFCAmount,'
      '        SUM(LF_size_final) AS GFCLF,'
      
        '        SUM(PCJobData.Finalized_Sales_Amount) / SUM(LF_size_fina' +
        'l) AS GFCLFPrice'
      '    FROM PCJobData'
      '    CROSS JOIN Calendar'
      '    WHERE PCJobData.Green_Folder_Completed > '#39'1/1/20'#39
      
        '      AND Calendar.CalendarDays BETWEEN PCJobData.Green_Folder_C' +
        'ompleted '
      '          AND COALESCE(PCJobData.Finalized_sales -1, '#39'1/1/30'#39')'
      '    GROUP BY Calendar.CalendarDays'
      ') GFC ON GFC.CalendarDays = C.CalendarDays'
      ''
      'WHERE C.CalendarDays BETWEEN @STARTDATE AND @ENDDATE  '
      'ORDER BY C.CalendarDays;'
      '')
    Left = 544
    Top = 361
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsGFC: TDataSource
    DataSet = qryGFC
    Left = 544
    Top = 417
  end
end
