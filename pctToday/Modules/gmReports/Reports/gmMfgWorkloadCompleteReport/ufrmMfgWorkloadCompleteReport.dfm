inherited frmMfgWorkloadCompleteReport: TfrmMfgWorkloadCompleteReport
  Left = 1980
  Top = 25
  Caption = 'Mfg Workload Complete Report'
  ClientHeight = 755
  ClientWidth = 1456
  Position = poMainFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1474
  ExplicitHeight = 796
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 736
    Width = 1456
    ExplicitTop = 736
    ExplicitWidth = 1456
  end
  object cxTabControl1: TcxTabControl [1]
    Left = 0
    Top = 41
    Width = 1456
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
    ClientRectBottom = 24
    ClientRectRight = 1456
    ClientRectTop = 24
  end
  object grdWorkload: TcxGrid [2]
    Left = 0
    Top = 65
    Width = 1456
    Height = 671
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
    object tvWorkload: TcxGridDBTableView
      OnDblClick = tvWorkloadDblClick
      OnMouseDown = tvWorkloadMouseDown
      OnMouseMove = tvWorkloadMouseMove
      FilterBox.Visible = fvAlways
      OnEditing = tvWorkloadEditing
      DataController.DataSource = dsReport
      DataController.KeyFieldNames = 'Department'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skCount
          Position = spFooter
          Column = tvWorkloadDepartment
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          Position = spFooter
          OnGetText = tvWorkloadTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems1GetText
          Column = tvWorkloadToday
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          Position = spFooter
          OnGetText = tvWorkloadTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems1GetText
          Column = tvWorkloadNotToday
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          Position = spFooter
          OnGetText = tvWorkloadTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems1GetText
          Column = tvWorkloadLate
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          Position = spFooter
          OnGetText = tvWorkloadTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems1GetText
          Column = tvWorkloadDailyTotal
        end
        item
          Format = ',0.0%;(,0.0%)'
          Kind = skAverage
          Position = spFooter
          OnGetText = tvWorkloadTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems5GetText
          Column = tvWorkloadTodayPercentage
        end
        item
          Format = ',0.0%;(,0.0%)'
          Kind = skAverage
          Position = spFooter
          OnGetText = tvWorkloadTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems5GetText
          Column = tvWorkloadLatePercentage
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          Position = spFooter
          OnGetText = tvWorkloadTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems1GetText
          Column = tvWorkloadDailyCompletedTotal
        end
        item
          Format = ',0.0%;(,0.0%)'
          Kind = skAverage
          Position = spFooter
          OnGetText = tvWorkloadTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems5GetText
          Column = tvWorkloadFuturePercentage
        end
        item
          Format = ',0.0%;(,0.0%)'
          Kind = skAverage
          Position = spFooter
          OnGetText = tvWorkloadTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems5GetText
          Column = tvWorkloadProductivityPercentage
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          Position = spFooter
          Column = tvWorkloadEmpTaskHours
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          Position = spFooter
          Column = tvWorkloadActualBodies
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          Position = spFooter
          Column = tvWorkloadScheduledBodies
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0;(,0)'
          Kind = skCount
          Column = tvWorkloadDepartment
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          OnGetText = tvWorkloadTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems1GetText
          Column = tvWorkloadToday
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          OnGetText = tvWorkloadTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems1GetText
          Column = tvWorkloadNotToday
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          OnGetText = tvWorkloadTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems1GetText
          Column = tvWorkloadLate
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          OnGetText = tvWorkloadTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems1GetText
          Column = tvWorkloadDailyTotal
        end
        item
          Format = ',0.0%;(,0.0%)'
          Kind = skAverage
          OnGetText = tvWorkloadTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems5GetText
          Column = tvWorkloadTodayPercentage
        end
        item
          Format = ',0.0%;(,0.0%)'
          Kind = skAverage
          OnGetText = tvWorkloadTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems5GetText
          Column = tvWorkloadLatePercentage
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          OnGetText = tvWorkloadTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems1GetText
          Column = tvWorkloadDailyCompletedTotal
        end
        item
          Format = ',0.0%;(,0.0%)'
          Kind = skAverage
          OnGetText = tvWorkloadTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems5GetText
          Column = tvWorkloadFuturePercentage
        end
        item
          Format = ',0.0%;(,0.0%)'
          Kind = skAverage
          OnGetText = tvWorkloadTcxGridDBDataControllerTcxDataSummaryFooterSummaryItems5GetText
          Column = tvWorkloadProductivityPercentage
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          Column = tvWorkloadEmpTaskHours
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          Column = tvWorkloadActualBodies
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          Column = tvWorkloadScheduledBodies
        end>
      DataController.Summary.OnAfterSummary = tvWorkloadDataControllerSummaryAfterSummary
      DataController.OnCompare = tvWorkloadDataControllerCompare
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.IncSearch = True
      OptionsBehavior.ColumnHeaderHints = False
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
      Styles.ContentOdd = dmMfgWorkloadCompleteReport.styOddRow
      OnCustomDrawColumnHeader = tvWorkloadCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvWorkloadCustomDrawGroupCell
      object tvWorkloadDepartment: TcxGridDBColumn
        DataBinding.FieldName = 'Department'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 110
      end
      object tvWorkloadWorkStation: TcxGridDBColumn
        Caption = 'Work Station'
        DataBinding.FieldName = 'WorkStation'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvWorkloadTask: TcxGridDBColumn
        DataBinding.FieldName = 'Task'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvWorkloadReportDate: TcxGridDBColumn
        Caption = 'Date'
        DataBinding.FieldName = 'ReportDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupIndex = 0
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvWorkloadWeekday: TcxGridDBColumn
        DataBinding.FieldName = 'WeekDay'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Styles.OnGetContentStyle = tvWorkloadWeekdayStylesGetContentStyle
        Width = 65
      end
      object tvWorkloadToday: TcxGridDBColumn
        DataBinding.FieldName = 'Today'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = tvWorkloadTodayGetDisplayText
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvWorkloadNotToday: TcxGridDBColumn
        Caption = 'Future'
        DataBinding.FieldName = 'NotToday'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = tvWorkloadTodayGetDisplayText
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvWorkloadLate: TcxGridDBColumn
        DataBinding.FieldName = 'Late'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = tvWorkloadTodayGetDisplayText
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvWorkloadDailyTotal: TcxGridDBColumn
        Caption = 'Daily Scheduled'
        DataBinding.FieldName = 'DailyTotal'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = tvWorkloadTodayGetDisplayText
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvWorkloadTodayPercentage: TcxGridDBColumn
        Caption = 'Today %'
        DataBinding.FieldName = 'TodayPercentage'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0%;(,0.0%)'
        OnGetDisplayText = tvWorkloadTodayPercentageGetDisplayText
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWorkloadLatePercentage: TcxGridDBColumn
        Caption = 'Late %'
        DataBinding.FieldName = 'LatePercentage'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0%;(,0.0%)'
        OnGetDisplayText = tvWorkloadTodayPercentageGetDisplayText
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWorkloadDailyCompletedTotal: TcxGridDBColumn
        Caption = 'Daily Completed'
        DataBinding.FieldName = 'DailyCompletedTotal'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        OnGetDisplayText = tvWorkloadTodayGetDisplayText
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvWorkloadFuturePercentage: TcxGridDBColumn
        Caption = 'Future %'
        DataBinding.FieldName = 'FuturePercentage'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0%;(,0.0%)'
        OnGetDisplayText = tvWorkloadTodayPercentageGetDisplayText
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWorkloadProductivityPercentage: TcxGridDBColumn
        Caption = 'Productivity %'
        DataBinding.FieldName = 'ProductivityPercentage'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0%;(,0.0%)'
        OnGetDisplayText = tvWorkloadTodayPercentageGetDisplayText
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvWorkloadEmpTaskHours: TcxGridDBColumn
        Caption = 'Employee Task Hours'
        DataBinding.FieldName = 'EmpTaskHours'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvWorkloadActualBodies: TcxGridDBColumn
        Caption = 'Actual Bodies'
        DataBinding.FieldName = 'ActualBodies'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvWorkloadScheduledBodies: TcxGridDBColumn
        Caption = 'Scheduled Bodies'
        DataBinding.FieldName = 'ScheduledBodies'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvWorkloadDifference: TcxGridDBColumn
        Caption = 'Bodies % Difference'
        DataBinding.ValueType = 'Float'
        DataBinding.Expression = #1'([Actual Bodies]/[Scheduled Bodies]*100)-100'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00%;(,0.00%)'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
    end
    object lvWorkload: TcxGridLevel
      GridView = tvWorkload
    end
  end
  object pnlToolBar: TPanel [3]
    Left = 0
    Top = 0
    Width = 1456
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 3
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 430
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = dmMfgWorkloadCompleteReport.imgList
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
        GridLink = grdWorkload
      end
      object PCTExpandAll1: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'PCTExpandAll1'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdWorkload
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
      object btnShowDetail: TToolButton
        Left = 391
        Top = 0
        Hint = 'Show Work Station and Tasks'
        Caption = 'Show Detail'
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        Style = tbsCheck
        OnClick = btnShowDetailClick
      end
    end
    object lblDateRange: TcxLabel
      Left = 493
      Top = 10
      AutoSize = False
      Caption = 'Start Date: 1/1/2007 '
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      TabOrder = 1
      Height = 25
      Width = 117
      AnchorX = 552
      AnchorY = 23
    end
    object btnSamples: TcxButton
      Left = 752
      Top = 10
      Width = 169
      Height = 25
      Caption = 'Include Samples && Remakes'
      TabOrder = 2
      OnClick = btnSamplesClick
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 386
    Top = 150
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 426
    Top = 150
  end
  inherited tmrCheckUpdate: TTimer
    Left = 346
    Top = 150
  end
  inherited ApplicationEvents: TApplicationEvents
    Top = 208
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdWorkload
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
      Component = grdWorkload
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
    Left = 464
    Top = 148
  end
  object popAppliancePO: TPopupMenu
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
  object qryReportSummary: TFDQuery
    Connection = dmMfgWorkloadCompleteReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @INCLUDESAMPLES BIT = :IncludeSamples'
      ''
      
        'DECLARE @TABLE TABLE (Department VARCHAR(50), [Date] VARCHAR(10)' +
        ', Today FLOAT, NotToday FLOAT, Late FLOAT)'
      
        'DECLARE @LATE TABLE (Department VARCHAR(50), [Date] VARCHAR(10),' +
        ' Late FLOAT)'
      
        'DECLARE @TRAININGTABLE TABLE (CalendarDays DATETIME, WeekDays VA' +
        'RCHAR(10), Department VARCHAR(50), Bodies FLOAT, EmpTaskHours FL' +
        'OAT)'
      ''
      'IF @INCLUDESAMPLES = 0'
      'BEGIN'
      #9'INSERT INTO @TABLE'
      #9'SELECT Department'
      #9#9',CONVERT(VARCHAR(10),TaskCompleteDate,120) AS [Date]'
      
        #9#9',SUM(CASE WHEN Schedule = '#39'(00) Today'#39' THEN ProdBaselineHrs EN' +
        'D) AS Today'
      
        #9#9',SUM(CASE WHEN Schedule <> '#39'(00) Today'#39' THEN ProdBaselineHrs E' +
        'ND) AS NotToday'
      #9#9',0'
      #9'FROM ChangeLog_MfgQuantities CL'
      
        #9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.I' +
        'D = CL.JobID'
      
        #9'WHERE CONVERT(VARCHAR(10),TaskCompleteDate,120) BETWEEN @STARTD' +
        'ATE AND @ENDDATE'
      #9#9'AND JD.Part NOT LIKE ('#39'%R%'#39') AND JD.JobNum <> 999 '
      #9'GROUP BY Department, CONVERT(VARCHAR(10),TaskCompleteDate,120)'
      ''
      #9'INSERT INTO @LATE'
      #9'SELECT MRL.Sort_Dept AS Department'
      #9#9',CONVERT(VARCHAR(10),MLT.TodayWas,120) AS [Date]'
      #9#9',SUM(MLT.RemainingQty/MLT.Baseline_UnitsPerHour) AS Late '
      #9'FROM Manuf_Late_Tasks MLT'
      
        #9#9'INNER JOIN Manuf_Reference_Labor MRL ON MRL.LaborID = MLT.Task' +
        '_ID'
      
        #9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.I' +
        'D = MLT.JobID'
      
        #9'WHERE CONVERT(VARCHAR(10),MLT.TodayWas,120) BETWEEN @STARTDATE ' +
        'AND @ENDDATE'
      #9#9'AND JD.Part NOT LIKE ('#39'%R%'#39') AND JD.JobNum <> 999 '
      #9'GROUP BY MRL.Sort_Dept,CONVERT(VARCHAR(10),MLT.TodayWas,120)'
      'END'
      'ELSE'
      'BEGIN'
      #9'INSERT INTO @TABLE'
      #9'SELECT Department'
      #9#9',CONVERT(VARCHAR(10),TaskCompleteDate,120) AS [Date]'
      
        #9#9',SUM(CASE WHEN Schedule = '#39'(00) Today'#39' THEN ProdBaselineHrs EN' +
        'D) AS Today'
      
        #9#9',SUM(CASE WHEN Schedule <> '#39'(00) Today'#39' THEN ProdBaselineHrs E' +
        'ND) AS NotToday'
      #9#9',0'
      #9'FROM ChangeLog_MfgQuantities CL'
      
        #9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.I' +
        'D = CL.JobID'
      
        #9'WHERE CONVERT(VARCHAR(10),TaskCompleteDate,120) BETWEEN @STARTD' +
        'ATE AND @ENDDATE'
      #9'GROUP BY Department, CONVERT(VARCHAR(10),TaskCompleteDate,120)'
      ''
      #9'INSERT INTO @LATE'
      #9'SELECT MRL.Sort_Dept AS Department'
      #9#9',CONVERT(VARCHAR(10),MLT.TodayWas,120) AS [Date]'
      #9#9',SUM(MLT.RemainingQty/MLT.Baseline_UnitsPerHour) AS Late '
      #9'FROM Manuf_Late_Tasks MLT'
      
        #9#9'INNER JOIN Manuf_Reference_Labor MRL ON MRL.LaborID = MLT.Task' +
        '_ID'
      
        #9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.I' +
        'D = MLT.JobID'
      
        #9'WHERE CONVERT(VARCHAR(10),MLT.TodayWas,120) BETWEEN @STARTDATE ' +
        'AND @ENDDATE'
      #9'GROUP BY MRL.Sort_Dept,CONVERT(VARCHAR(10),MLT.TodayWas,120)'
      'END'
      ''
      'UPDATE @TABLE SET Late = L.Late'
      'FROM @TABLE T'
      
        #9'INNER JOIN @LATE L ON L.Department = T.Department AND L.Date = ' +
        'T.Date'
      ''
      'INSERT INTO @TABLE (Department, Date, Late)'
      'SELECT L.Department, L.Date , L.Late'
      'FROM @LATE L'
      
        #9'LEFT OUTER JOIN @TABLE T ON T.Department = L.Department AND L.D' +
        'ate = T.Date'
      'WHERE T.Department IS NULL'
      ''
      'INSERT INTO @TRAININGTABLE'
      'SELECT'
      #9'c.CalendarDays,'
      #9'c.WeekDays,'
      #9'dept.Department,'
      #9'ROUND(SUM(dept.TotalWorked) / c.EmpTaskHours, 2) AS Bodies,'
      #9'c.EmpTaskHours'
      'FROM'
      #9'Calendar c'
      #9'INNER JOIN ('
      
        #9#9'SELECT TrainingDate, '#39'06 - Custom'#39' AS Department, TotalWorked ' +
        'FROM Training_CDR WHERE CONVERT(VARCHAR(10),TrainingDate,120) BE' +
        'TWEEN CONVERT(VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10' +
        '),@ENDDATE,120)'
      #9#9'UNION ALL'
      
        #9#9'SELECT TrainingDate, '#39'05 - Door'#39', TotalWorked FROM Training_Do' +
        'or WHERE CONVERT(VARCHAR(10),TrainingDate,120) BETWEEN CONVERT(V' +
        'ARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      #9#9'UNION ALL'
      
        #9#9'SELECT TrainingDate, '#39'03 - Face Frame'#39', TotalWorked FROM Train' +
        'ing_FaceFrame WHERE CONVERT(VARCHAR(10),TrainingDate,120) BETWEE' +
        'N CONVERT(VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@E' +
        'NDDATE,120)'
      #9#9'UNION ALL'
      
        #9#9'SELECT TrainingDate, '#39'08 - Final Assembly'#39', TotalWorked FROM T' +
        'raining_FinalAssembly WHERE CONVERT(VARCHAR(10),TrainingDate,120' +
        ') BETWEEN CONVERT(VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHA' +
        'R(10),@ENDDATE,120)'
      #9#9'UNION ALL'
      
        #9#9'SELECT TrainingDate, '#39'07 - Finishing'#39', TotalWorked FROM Traini' +
        'ng_Finishing WHERE CONVERT(VARCHAR(10),TrainingDate,120) BETWEEN' +
        ' CONVERT(VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@EN' +
        'DDATE,120)'
      #9#9'UNION ALL'
      
        #9#9'SELECT TrainingDate, '#39'04.1 - Sanding'#39', TotalWorked FROM Traini' +
        'ng_LineSanding WHERE CONVERT(VARCHAR(10),TrainingDate,120) BETWE' +
        'EN CONVERT(VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@' +
        'ENDDATE,120)'
      #9#9'UNION ALL'
      
        #9#9'SELECT TrainingDate, '#39'02 - Milling'#39', TotalWorked FROM Training' +
        '_Milling WHERE CONVERT(VARCHAR(10),TrainingDate,120) BETWEEN CON' +
        'VERT(VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDAT' +
        'E,120)'
      #9#9'UNION ALL'
      
        #9#9'SELECT TrainingDate, '#39'04 - Nailing'#39', TotalWorked FROM Training' +
        '_Nailing WHERE CONVERT(VARCHAR(10),TrainingDate,120) BETWEEN CON' +
        'VERT(VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDAT' +
        'E,120)'
      #9#9'UNION ALL'
      
        #9#9'SELECT TrainingDate, '#39'10 - Storage'#39', TotalWorked FROM Training' +
        '_Storage WHERE CONVERT(VARCHAR(10),TrainingDate,120) BETWEEN CON' +
        'VERT(VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDAT' +
        'E,120)'
      #9#9'UNION ALL'
      
        #9#9'SELECT TrainingDate, '#39'09 - Molding'#39', TotalWorked FROM Training' +
        '_Molding WHERE CONVERT(VARCHAR(10),TrainingDate,120) BETWEEN CON' +
        'VERT(VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDAT' +
        'E,120)'
      #9#9'UNION ALL'
      
        #9#9'SELECT TrainingDate, '#39'01 - Engineering'#39', TotalWorked FROM Trai' +
        'ning_Eng WHERE CONVERT(VARCHAR(10),TrainingDate,120) BETWEEN CON' +
        'VERT(VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDAT' +
        'E,120)'
      ''
      #9') dept'
      #9#9'ON c.CalendarDays = dept.TrainingDate'
      'WHERE'
      #9'c.EmpTaskHours > 0'
      'GROUP BY'
      #9'c.CalendarDays,'
      #9'c.WeekDays,'
      #9'dept.Department,'
      #9'c.EmpTaskHours'
      ''
      'SELECT'
      #9'T.Department'
      #9',CAST(T.Date AS DATETIME) AS ReportDate'
      #9',CASE WHEN T.Today = 0 THEN NULL ELSE T.Today END AS Today'
      
        #9',CASE WHEN T.NotToday = 0 THEN NULL ELSE T.NotToday END AS NotT' +
        'oday'
      #9',CASE WHEN T.Late = 0 THEN NULL ELSE T.Late END AS Late'
      
        #9',CASE WHEN (ISNULL(T.Today,0)+ISNULL(T.Late,0)) = 0 THEN NULL E' +
        'LSE (ISNULL(T.Today,0)+ISNULL(T.Late,0)) END AS DailyTotal'
      
        #9',CASE WHEN (ISNULL(T.Today,0)+ISNULL(T.NotToday,0)) = 0 THEN NU' +
        'LL ELSE (ISNULL(T.Today,0)+ISNULL(T.NotToday,0)) END AS DailyCom' +
        'pletedTotal'
      
        #9',CASE WHEN ISNULL(T.Today,0)+ISNULL(T.Late,0) = 0 THEN NULL ELS' +
        'E (T.Today /(ISNULL(T.Today,0)+ISNULL(T.Late,0))) * 100 END AS T' +
        'odayPercentage'
      
        #9',CASE WHEN ISNULL(T.Today,0)+ISNULL(T.Late,0) = 0 THEN NULL ELS' +
        'E (T.Late /(ISNULL(T.Today,0)+ISNULL(T.Late,0))) * 100 END AS La' +
        'tePercentage'
      
        #9',CASE WHEN ISNULL(T.Today,0)+ISNULL(T.NotToday,0) = 0 THEN NULL' +
        ' ELSE (T.NotToday /( ISNULL(T.Today,0)+ISNULL(T.NotToday,0) )) *' +
        ' 100 END AS FuturePercentage'
      
        #9',CASE WHEN ISNULL(T.Today,0)+ISNULL(T.Late,0) = 0 THEN NULL ELS' +
        'E ((ISNULL(T.Today,0)+ISNULL(T.NotToday,0)) / (ISNULL(T.Today,0)' +
        '+ISNULL(T.Late,0))) * 100 END AS ProductivityPercentage'
      ' '#9',DATENAME(WEEKDAY,CAST(T.Date AS DATETIME)) AS WeekDay'
      #9',M.EmpTaskHours'
      #9',M.Bodies AS ActualBodies'
      
        #9',CASE WHEN (ISNULL(T.Today,0)+ISNULL(T.Late,0)) = 0 THEN NULL E' +
        'LSE (ISNULL(T.Today,0)+ISNULL(T.Late,0)) END / M.EmpTaskHours AS' +
        ' ScheduledBodies'
      'FROM @TABLE T'
      
        #9'LEFT OUTER JOIN @TRAININGTABLE M ON M.Department = T.Department' +
        ' AND CONVERT(VARCHAR(10),M.CalendarDays,120) = CONVERT(VARCHAR(1' +
        '0),CAST(T.Date AS DATETIME),120)'
      ' ORDER BY T.[Date], T.Department'
      '')
    Left = 48
    Top = 280
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45852d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45853d
      end
      item
        Name = 'INCLUDESAMPLES'
        DataType = ftBoolean
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsReport: TDataSource
    DataSet = qryReportSummary
    Left = 48
    Top = 336
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 304
    Top = 432
  end
  object cxHintStyleController1: TcxHintStyleController
    HintStyleClassName = 'TcxHintStyle'
    HintStyle.CaptionFont.Charset = DEFAULT_CHARSET
    HintStyle.CaptionFont.Color = clWindowText
    HintStyle.CaptionFont.Height = -12
    HintStyle.CaptionFont.Name = 'Segoe UI'
    HintStyle.CaptionFont.Style = []
    HintStyle.Font.Charset = DEFAULT_CHARSET
    HintStyle.Font.Color = clWindowText
    HintStyle.Font.Height = -12
    HintStyle.Font.Name = 'Segoe UI'
    HintStyle.Font.Style = []
    Left = 616
    Top = 344
  end
  object qryReportDetail: TFDQuery
    Connection = dmMfgWorkloadCompleteReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @INCLUDESAMPLES BIT = :IncludeSamples'
      ''
      
        'DECLARE @TABLE TABLE (Department VARCHAR(50), WorkStation VARCHA' +
        'R(150), Task VARCHAR(150), [Date] VARCHAR(10), Today FLOAT, NotT' +
        'oday FLOAT, Late FLOAT)'
      
        'DECLARE @LATE  TABLE (Department VARCHAR(50), WorkStation VARCHA' +
        'R(150), Task VARCHAR(150), [Date] VARCHAR(10), Late FLOAT)'
      ''
      'IF @INCLUDESAMPLES  = 0'
      'BEGIN'
      #9'INSERT INTO @TABLE'
      #9'SELECT CL.Department, MRL.Task_Group, MRL.Task_Type'
      #9#9',CONVERT(VARCHAR(10),CL.TaskCompleteDate,120) AS [Date]'
      
        #9#9',SUM(CASE WHEN CL.Schedule = '#39'(00) Today'#39' THEN CL.ProdBaseline' +
        'Hrs END) AS Today'
      
        #9#9',SUM(CASE WHEN CL.Schedule <> '#39'(00) Today'#39' THEN CL.ProdBaselin' +
        'eHrs END) AS NotToday'
      #9#9',0'
      #9'FROM ChangeLog_MfgQuantities CL'
      
        #9#9'INNER JOIN Manuf_Reference_Labor MRL ON MRL.LaborID = CL.Labor' +
        'ID'
      
        #9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.I' +
        'D = CL.JobID'
      
        #9'WHERE CONVERT(VARCHAR(10),CL.TaskCompleteDate,120) BETWEEN @STA' +
        'RTDATE AND @ENDDATE'
      #9#9'AND JD.Part NOT LIKE ('#39'%R%'#39') AND JD.JobNum <> 999 '
      
        #9'GROUP BY CL.Department, MRL.Task_Group, MRL.Task_Type, CONVERT(' +
        'VARCHAR(10),CL.TaskCompleteDate,120)'
      ''
      #9'INSERT INTO @LATE'
      
        #9'SELECT MRL.Sort_Dept AS Department, MRL.Task_Group, MRL.Task_Ty' +
        'pe'
      #9#9',CONVERT(VARCHAR(10),MLT.TodayWas,120) AS [Date]'
      #9#9',SUM(MLT.RemainingQty/MLT.Baseline_UnitsPerHour) AS Late '
      #9'FROM Manuf_Late_Tasks MLT'
      
        #9#9'INNER JOIN Manuf_Reference_Labor MRL ON MRL.LaborID = MLT.Task' +
        '_ID'
      
        #9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.I' +
        'D = MLT.JobID'
      
        #9'WHERE CONVERT(VARCHAR(10),MLT.TodayWas,120) BETWEEN @STARTDATE ' +
        'AND @ENDDATE'
      #9#9'AND JD.Part NOT LIKE ('#39'%R%'#39') AND JD.JobNum <> 999 '
      
        #9'GROUP BY MRL.Sort_Dept, MRL.Task_Group, MRL.Task_Type,CONVERT(V' +
        'ARCHAR(10),MLT.TodayWas,120)'
      'END'
      'ELSE'
      'BEGIN'
      #9'INSERT INTO @TABLE'
      #9'SELECT CL.Department, MRL.Task_Group, MRL.Task_Type'
      #9#9',CONVERT(VARCHAR(10),CL.TaskCompleteDate,120) AS [Date]'
      
        #9#9',SUM(CASE WHEN CL.Schedule = '#39'(00) Today'#39' THEN CL.ProdBaseline' +
        'Hrs END) AS Today'
      
        #9#9',SUM(CASE WHEN CL.Schedule <> '#39'(00) Today'#39' THEN CL.ProdBaselin' +
        'eHrs END) AS NotToday'
      #9#9',0'
      #9'FROM ChangeLog_MfgQuantities CL'
      
        #9#9'INNER JOIN Manuf_Reference_Labor MRL ON MRL.LaborID = CL.Labor' +
        'ID'
      
        #9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.I' +
        'D = CL.JobID'
      
        #9'WHERE CONVERT(VARCHAR(10),CL.TaskCompleteDate,120) BETWEEN @STA' +
        'RTDATE AND @ENDDATE'
      
        #9'GROUP BY CL.Department, MRL.Task_Group, MRL.Task_Type, CONVERT(' +
        'VARCHAR(10),CL.TaskCompleteDate,120)'
      ''
      #9'INSERT INTO @LATE'
      
        #9'SELECT MRL.Sort_Dept AS Department, MRL.Task_Group, MRL.Task_Ty' +
        'pe'
      #9#9',CONVERT(VARCHAR(10),MLT.TodayWas,120) AS [Date]'
      #9#9',SUM(MLT.RemainingQty/MLT.Baseline_UnitsPerHour) AS Late '
      #9'FROM Manuf_Late_Tasks MLT'
      
        #9#9'INNER JOIN Manuf_Reference_Labor MRL ON MRL.LaborID = MLT.Task' +
        '_ID'
      
        #9#9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.I' +
        'D = MLT.JobID'
      
        #9'WHERE CONVERT(VARCHAR(10),MLT.TodayWas,120) BETWEEN @STARTDATE ' +
        'AND @ENDDATE'
      
        #9'GROUP BY MRL.Sort_Dept, MRL.Task_Group, MRL.Task_Type,CONVERT(V' +
        'ARCHAR(10),MLT.TodayWas,120)'
      'END'
      ''
      'UPDATE @TABLE SET Late = L.Late'
      'FROM @TABLE T'
      
        #9'INNER JOIN @LATE L ON L.Department = T.Department AND L.WorkSta' +
        'tion = T.WorkStation AND L.Task = T.Task AND L.Date = T.Date'
      ''
      'INSERT INTO @TABLE (Department, WorkStation, Task, Date, Late)'
      'SELECT L.Department, L.WorkStation, L.Task, L.Date , L.Late'
      'FROM @LATE L'
      
        #9'LEFT OUTER JOIN @TABLE T ON T.Department = L.Department AND L.D' +
        'ate = T.Date'
      'WHERE T.Department IS NULL'
      ''
      'SELECT'
      #9'Department'
      #9',WorkStation'
      #9',Task'
      #9',CAST(Date AS DATETIME) AS ReportDate'
      #9',CASE WHEN Today = 0 THEN NULL ELSE Today END AS Today'
      #9',CASE WHEN NotToday = 0 THEN NULL ELSE NotToday END AS NotToday'
      #9',CASE WHEN Late = 0 THEN NULL ELSE Late END AS Late'
      
        #9',CASE WHEN (ISNULL(Today,0)+ISNULL(Late,0)) = 0 THEN NULL ELSE ' +
        '(ISNULL(Today,0)+ISNULL(Late,0)) END AS DailyTotal'
      
        #9',CASE WHEN (ISNULL(Today,0)+ISNULL(NotToday,0)) = 0 THEN NULL E' +
        'LSE (ISNULL(Today,0)+ISNULL(NotToday,0)) END AS DailyCompletedTo' +
        'tal'
      
        #9',CASE WHEN ISNULL(Today,0)+ISNULL(Late,0) = 0 THEN NULL ELSE (T' +
        'oday /(ISNULL(Today,0)+ISNULL(Late,0))) * 100 END AS TodayPercen' +
        'tage'
      
        #9',CASE WHEN ISNULL(Today,0)+ISNULL(Late,0) = 0 THEN NULL ELSE (L' +
        'ate /(ISNULL(Today,0)+ISNULL(Late,0))) * 100 END AS LatePercenta' +
        'ge'
      
        #9',CASE WHEN ISNULL(Today,0)+ISNULL(NotToday,0) = 0 THEN NULL ELS' +
        'E (NotToday /( ISNULL(Today,0)+ISNULL(NotToday,0) )) * 100 END A' +
        'S FuturePercentage'
      
        #9',CASE WHEN ISNULL(Today,0)+ISNULL(Late,0) = 0 THEN NULL ELSE ((' +
        'ISNULL(Today,0)+ISNULL(NotToday,0)) / (ISNULL(Today,0)+ISNULL(La' +
        'te,0))) * 100 END AS ProductivityPercentage'
      ' '#9',DATENAME(WEEKDAY,CAST(Date AS DATETIME)) AS WeekDay'
      'FROM @TABLE ORDER BY [Date], Department'
      '')
    Left = 152
    Top = 280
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
        Value = 45138d
      end
      item
        Name = 'INCLUDESAMPLES'
        DataType = ftBoolean
        ParamType = ptInput
        Value = Null
      end>
  end
end
