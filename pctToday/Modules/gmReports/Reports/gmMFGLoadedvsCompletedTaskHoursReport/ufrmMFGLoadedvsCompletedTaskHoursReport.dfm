inherited frmMFGLoadedvsCompletedTaskHoursReport: TfrmMFGLoadedvsCompletedTaskHoursReport
  Left = 2225
  Top = 60
  Caption = 'MFG Loaded vs Completed Task Hours Report'
  ClientHeight = 801
  ClientWidth = 942
  Position = poMainFormCenter
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 782
    Width = 942
  end
  object cxPageControl1: TcxPageControl [1]
    Left = 0
    Top = 41
    Width = 942
    Height = 741
    Align = alClient
    TabOrder = 1
    Properties.ActivePage = cxTabSheet1
    Properties.CustomButtons.Buttons = <>
    OnChange = cxPageControl1Change
    ClientRectBottom = 737
    ClientRectLeft = 4
    ClientRectRight = 938
    ClientRectTop = 24
    object cxTabSheet1: TcxTabSheet
      Caption = 'Report'
      ImageIndex = 0
      object cxTabControl1: TcxTabControl
        Left = 0
        Top = 0
        Width = 934
        Height = 24
        Align = alTop
        TabOrder = 0
        Properties.CustomButtons.Buttons = <>
        Properties.TabIndex = 0
        Properties.Tabs.Strings = (
          'Date Range - By Week'
          'Date Range - By Month'
          'Date Range - By Quarter'
          'Date Range - By Year')
        OnChange = cxTabControl1Change
        ClientRectBottom = 24
        ClientRectLeft = 4
        ClientRectRight = 930
        ClientRectTop = 24
      end
      object grdReport: TcxGrid
        Left = 0
        Top = 24
        Width = 934
        Height = 689
        Align = alClient
        TabOrder = 1
        LookAndFeel.Kind = lfUltraFlat
        LookAndFeel.NativeStyle = False
        LookAndFeel.ScrollbarMode = sbmClassic
        LookAndFeel.SkinName = ''
        object tvReport: TcxGridDBTableView
          FilterBox.Visible = fvAlways
          OnEditing = tvReportEditing
          DataController.DataSource = dsReport
          DataController.KeyFieldNames = 'CalendarDays'
          DataController.Summary.DefaultGroupSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Position = spFooter
              Column = tvReportWeekDays
            end
            item
              Format = ',0.0;-,0.0'
              Kind = skSum
              Position = spFooter
              Column = tvReportMfgWorkHours
            end
            item
              Format = ',0.0;-,0.0'
              Kind = skSum
              Position = spFooter
              Column = tvReportLoadTaskHoursAct
            end
            item
              Format = ',0.0;-,0.0'
              Kind = skAverage
              Position = spFooter
              Column = tvReportLoadedShopHour
            end
            item
              Format = ',0.0;-,0.0'
              Kind = skSum
              Position = spFooter
              Column = tvReportCompletedLoad
            end
            item
              Format = ',0.0;-,0.0'
              Kind = skAverage
              Position = spFooter
              Column = tvReportCompletedShopHour
            end
            item
              Format = ',0.0;-,0.0'
              Kind = skSum
              Position = spFooter
              Column = tvReportCompletedLoadAdjusted
            end
            item
              Format = ',0.0;-,0.0'
              Kind = skAverage
              Position = spFooter
              Column = tvReportLoadedCompleteHours
            end
            item
              Format = ',0.0;-,0.0'
              Kind = skSum
              Position = spFooter
              Column = tvReportLoadedCompleteAdjustedHours
            end
            item
              Format = ',0'
              Kind = skAverage
              Position = spFooter
              Column = tvReportTotalTeamMembers
            end
            item
              Format = ',0.0;-,0.0'
              Kind = skAverage
              Position = spFooter
              Column = tvReportAdjCompPerShopHours
            end
            item
              Format = '$,0;-$,0'
              Kind = skSum
              Position = spFooter
              Column = tvReportFinalized
            end
            item
              Format = ',0.0;(,0.0)'
              Kind = skSum
              Position = spFooter
              Column = tvReportLoadTaskHoursEst
            end
            item
              Format = ',0.0;(,0.0)'
              Kind = skSum
              Position = spFooter
              Column = tvReportLoadTaskHours
            end
            item
              Format = ',0.0;(,0.0)'
              Kind = skSum
              Position = spFooter
              Column = tvReportCalcLoadTaskHours
            end
            item
              Format = '0'
              Kind = skMax
              Position = spFooter
              Column = tvReportWeekOffset
            end
            item
              Format = ',0.0;-,0.0'
              Kind = skAverage
              Position = spFooter
              Column = tvReportHoursBehind
            end
            item
              Format = ',0.0;-,0.0'
              Kind = skAverage
              Position = spFooter
              Column = tvReportLoadCompletedDiff
            end
            item
              Kind = skMax
              Position = spFooter
              OnGetText = tvReportTcxGridDBDataControllerTcxDataSummaryDefaultGroupSummaryItems18GetText
              Column = tvReportCalendarDays
              VisibleForCustomization = False
            end>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvReportWeekDays
            end
            item
              Format = ',0.0;-,0.0'
              Kind = skSum
              Column = tvReportMfgWorkHours
            end
            item
              Format = ',0.0;-,0.0'
              Kind = skSum
              Column = tvReportLoadTaskHoursAct
            end
            item
              Format = ',0.0;-,0.0'
              Kind = skAverage
              Column = tvReportLoadedShopHour
            end
            item
              Format = ',0.0;-,0.0'
              Kind = skSum
              Column = tvReportCompletedLoad
            end
            item
              Format = ',0.0;-,0.0'
              Kind = skAverage
              Column = tvReportCompletedShopHour
            end
            item
              Format = ',0.0;-,0.0'
              Kind = skSum
              Column = tvReportCompletedLoadAdjusted
            end
            item
              Format = ',0.0;-,0.0'
              Kind = skAverage
              Column = tvReportLoadedCompleteHours
            end
            item
              Format = ',0.0;-,0.0'
              Kind = skSum
              Column = tvReportLoadedCompleteAdjustedHours
            end
            item
              Format = ',0'
              Kind = skAverage
              Column = tvReportTotalTeamMembers
            end
            item
              Format = ',0.0;-,0.0'
              Kind = skAverage
              Column = tvReportAdjCompPerShopHours
            end
            item
              Format = '$,0;-$,0'
              Kind = skSum
              Column = tvReportFinalized
            end
            item
              Format = ',0.0;(,0.0)'
              Kind = skSum
              Column = tvReportLoadTaskHoursEst
            end
            item
              Format = ',0.0;(,0.0)'
              Kind = skSum
              Column = tvReportLoadTaskHours
            end
            item
              Format = ',0.0;(,0.0)'
              Kind = skSum
              Column = tvReportCalcLoadTaskHours
            end
            item
              Format = '0'
              Kind = skMax
              Column = tvReportWeekOffset
            end
            item
              Format = ',0.0;-,0.0'
              Kind = skAverage
              Column = tvReportHoursBehind
            end
            item
              Format = ',0.0;-,0.0'
              Kind = skAverage
              Column = tvReportLoadCompletedDiff
            end
            item
              Format = '#'
              Kind = skMax
              Column = tvReportCalendarDays
            end>
          DataController.Summary.Options = [soNullIgnore]
          DataController.Summary.OnAfterSummary = tvReportDataControllerSummaryAfterSummary
          DataController.OnCompare = tvReportDataControllerCompare
          Filtering.ColumnFilteredItemsList = True
          OptionsBehavior.IncSearch = True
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
          Styles.ContentOdd = dmMFGLoadedvsCompletedTaskHoursReport.styOddRow
          Styles.OnGetContentStyle = tvReportStylesGetContentStyle
          OnCustomDrawColumnHeader = grdSalesByQuarterCustomDrawColumnHeader
          OnCustomDrawGroupCell = tvReportCustomDrawGroupCell
          object tvReportWeekDays: TcxGridDBColumn
            Caption = 'Day of The Week'
            DataBinding.FieldName = 'WeekDays'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvReportWeekDaysStylesGetContentStyle
            Width = 70
          end
          object tvReportCalendarDays: TcxGridDBColumn
            Caption = 'Date'
            DataBinding.FieldName = 'CalendarDays'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            GroupIndex = 0
            HeaderAlignmentHorz = taCenter
            Width = 70
          end
          object tvReportOfficeWorkdays: TcxGridDBColumn
            Caption = 'Workdays'
            DataBinding.FieldName = 'OfficeWorkdays'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            VisibleForCustomization = False
            Width = 65
          end
          object tvReportTotalTeamMembers: TcxGridDBColumn
            Caption = 'Shop Staff Level'
            DataBinding.FieldName = 'TotalTeamMembers'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = ',0'
            Visible = False
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
          object tvReportMfgWorkHours: TcxGridDBColumn
            Caption = 'Shop Hours'
            DataBinding.FieldName = 'MfgWorkHours'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 1
            Properties.DisplayFormat = ',0.0'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvReportLoadTaskHours: TcxGridDBColumn
            Caption = 'Adj Loaded Task Hours'
            DataBinding.FieldName = 'LoadTaskHours'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0.0;(,0.0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvReportLoadTaskHoursStylesGetContentStyle
            Width = 100
          end
          object tvReportLoadTaskHoursAct: TcxGridDBColumn
            Caption = 'Adj Loaded Task Hours (Act.)'
            DataBinding.FieldName = 'LoadTaskHoursAct'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0.0;(,0.0)'
            Visible = False
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 110
          end
          object tvReportLoadTaskHoursEst: TcxGridDBColumn
            Caption = 'Adj Loaded Task Hours (Est.)'
            DataBinding.FieldName = 'LoadTaskHoursEst'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0.0;(,0.0)'
            Visible = False
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 110
          end
          object tvReportCalcLoadTaskHours: TcxGridDBColumn
            Caption = 'Adj Loaded Task Hours (Calc)'
            DataBinding.FieldName = 'CalcLoadTaskHours'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0.0;(,0.0)'
            Visible = False
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 100
          end
          object tvReportLoadedShopHour: TcxGridDBColumn
            AlternateCaption = 'Loaded / Shop Hour'
            Caption = 'Adj Loaded per Shop Hour'
            DataBinding.ValueType = 'Float'
            DataBinding.Expression = #1'[Adj Loaded Task Hours]/[Shop Hours]'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0.0;(,0.0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 100
          end
          object tvReportCompletedLoad: TcxGridDBColumn
            Caption = 'Completed Load'
            DataBinding.FieldName = 'CompletedLoad'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0.0;(,0.0)'
            Visible = False
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 110
          end
          object tvReportCompletedShopHour: TcxGridDBColumn
            Caption = 'Completed / Shop Hour'
            DataBinding.ValueType = 'Float'
            DataBinding.Expression = #1'[Completed Load]/[Shop Hours]'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0.0;(,0.0)'
            Visible = False
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 110
          end
          object tvReportCompletedLoadAdjusted: TcxGridDBColumn
            AlternateCaption = 'Completed Load (Adjusted)'
            Caption = 'Adj Comp Task Hours'
            DataBinding.FieldName = 'CompletedLoadAdjusted'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0.0;(,0.0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvReportCompletedLoadAdjustedStylesGetContentStyle
            Width = 100
          end
          object tvReportLoadedCompleteHours: TcxGridDBColumn
            Caption = 'Loaded - Complete Hours'
            DataBinding.ValueType = 'Float'
            DataBinding.Expression = #1'([Adj Loaded Task Hours]-[Completed Load])*-1'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0.0;-,0.0'
            Visible = False
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 110
          end
          object tvReportAdjCompPerShopHours: TcxGridDBColumn
            Caption = 'Adj Comp Per Shop Hours'
            DataBinding.FieldName = 'AdjCompPerShopHours'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0.0;(,0.0)'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvReportCompletedLoadAdjustedStylesGetContentStyle
            Width = 100
          end
          object tvReportLoadedCompleteAdjustedHours: TcxGridDBColumn
            Caption = 'Adj Comp VS Adj Load Variance Task Hours'
            DataBinding.FieldName = 'LoadedCompleteAdjustedHours'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0.0;-,0.0'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 110
          end
          object tvReportLoadCompletedDiff: TcxGridDBColumn
            AlternateCaption = 'Cumulative Loaded - Completed (Adjusted) Hours'
            Caption = 'Cumulative Adj Comp VS Adj Load Variance Shop Hours'
            DataBinding.FieldName = 'CumulativeAmount'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0.0;-,0.0'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvReportCompletedLoadAdjustedStylesGetContentStyle
            Width = 110
          end
          object tvReportHoursBehind: TcxGridDBColumn
            Caption = 'Hours Behind'
            DataBinding.FieldName = 'HoursBehind'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0.0;-,0.0'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Styles.OnGetContentStyle = tvReportCompletedLoadAdjustedStylesGetContentStyle
            Width = 65
          end
          object tvReportLoadTaskHoursSWO: TcxGridDBColumn
            Caption = 'Load Task Hours (S&WO)'
            DataBinding.FieldName = 'LoadTaskHoursSWO'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0.0;-,0.0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object tvReportCompletedLoadSWO: TcxGridDBColumn
            Caption = 'Completed Load (S&WO)'
            DataBinding.FieldName = 'CompletedLoadSWO'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0.0;-,0.0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object tvReportFinalized: TcxGridDBColumn
            DataBinding.FieldName = 'Finalized'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taRightJustify
            Properties.DisplayFormat = '$,0;-$,0'
            Visible = False
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object tvReportCompletedLoadAdjustedEstAct: TcxGridDBColumn
            Caption = 'Completed Load Adjusted Est / Act'
            DataBinding.FieldName = 'CompletedLoadAdjustedEstAct'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvReportWeekOffset: TcxGridDBColumn
            Caption = 'Week Offset'
            DataBinding.FieldName = 'WeekOffset'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            VisibleForCustomization = False
            Width = 55
          end
          object tvReportCumulativeAmount2: TcxGridDBColumn
            Caption = 'Cumulative Amount'
            DataBinding.FieldName = 'CumulativeAmount2'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0.0;-,0.0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
        end
        object lvReport: TcxGridLevel
          GridView = tvReport
        end
      end
    end
    object cxTabSheet2: TcxTabSheet
      Caption = 'Graph'
      ImageIndex = 1
      ExplicitLeft = 0
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object dxChartControl1: TdxChartControl
        Left = 0
        Top = 0
        Width = 934
        Height = 713
        Align = alClient
        Legend.AlignmentHorz = Center
        Legend.Title.Alignment = Near
        Legend.Title.Visible = False
        Legend.Title.Position = Top
        Titles.Visible = False
        Titles = <>
        ToolTips.DefaultMode = Crosshair
        object dxChartControl1XYDiagram1: TdxChartXYDiagram
          Legend.Title.Alignment = Near
          Legend.Title.Visible = False
          Legend.Title.Position = Top
          object dxChartControl1XYSeries1: TdxChartXYSeries
            Caption = 'Adj Loaded per Shop Hour'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsGraph
            DataBinding.ArgumentField.FieldName = 'CalendarDaysGraph'
            DataBinding.ValueField.FieldName = 'LoadTaskHours'
            ViewType = 'Line'
            View.Markers.Kind = InvertedTriangle
            ColorSchemeIndex = 0
          end
          object dxChartControl1XYSeries2: TdxChartXYSeries
            Caption = 'Adj Comp per Shop Hour'
            DataBindingType = 'DB'
            DataBinding.DataSource = dsGraph
            DataBinding.ArgumentField.FieldName = 'CalendarDaysGraph'
            DataBinding.ValueField.FieldName = 'CompletedLoadAdjusted'
            ViewType = 'Line'
            View.Markers.Kind = InvertedTriangle
            ColorSchemeIndex = 1
          end
        end
      end
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 942
    Height = 41
    Align = alTop
    TabOrder = 2
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 391
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmMFGLoadedvsCompletedTaskHoursReport.imgList
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        Style = tbsSeparator
      end
      object btnRefreshGrid: TPCTRefreshButton
        Left = 8
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'btnRefreshGrid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdReport
      end
      object btnResetGrid: TToolButton
        Left = 47
        Top = 0
        Caption = 'btnResetGrid'
        ImageIndex = 0
        OnClick = btnResetGridClick
      end
      object ToolButton3: TToolButton
        Left = 86
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
        ImageIndex = 1
        Style = tbsSeparator
      end
      object btnPrint: TPCTPrint
        Left = 94
        Top = 0
        Hint = 'Print'
        Caption = 'btnPrint'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnPreview: TPCTPrintPreview
        Left = 133
        Top = 0
        Hint = 'Print Preview'
        Caption = 'btnPreview'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object btnSetUp: TPCTPageSetup
        Left = 172
        Top = 0
        Hint = 'Page Setup'
        Caption = 'btnSetUp'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        dxPrinter = dxComponentPrinter1
      end
      object ToolButton4: TToolButton
        Left = 211
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object btnCollapseAll: TPCTCollapseAll
        Left = 219
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'btnCollapseAll'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdReport
      end
      object btnExpandAll: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'btnExpandAll'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdReport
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
      object ToolButton5: TToolButton
        Left = 344
        Top = 0
        Width = 8
        Caption = 'ToolButton5'
        ImageIndex = 10
        Style = tbsSeparator
      end
      object btnDateRange: TToolButton
        Left = 352
        Top = 0
        Hint = 'Select a specified date range'
        ImageIndex = 10
        ParentShowHint = False
        ShowHint = True
        OnClick = btnDateRangeClick
      end
    end
    object lblDateRange: TcxLabel
      Left = 410
      Top = 4
      Caption = 'Start Date: 1/1/2007 '
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      TabOrder = 1
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 714
    Top = 0
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 744
    Top = 0
  end
  inherited tmrCheckUpdate: TTimer
    Left = 684
    Top = 0
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 596
    Top = 0
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 655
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
        '[Date & Time Printed]  [Page # of Pages #]')
      PrinterPage.PageHeader.CenterTitle.Strings = (
        'Sales Report')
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
  object cxGridPopupMenu1: TcxGridPopupMenu
    PopupMenus = <>
    Left = 200
    Top = 278
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 625
  end
  object dsReport: TDataSource
    DataSet = qryReport
    Left = 360
    Top = 288
  end
  object qryReport: TFDQuery
    AfterOpen = qryReportAfterOpen
    Connection = dmMFGLoadedvsCompletedTaskHoursReport.conMPCS
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      ''
      'DECLARE @TENDAYAVERAGESHOPHOURS FLOAT'
      'DECLARE @TENDAYSTART1 DATETIME = DATEADD(dd,-20,GETDATE())'
      'DECLARE @TENDAYEND1 DATETIME = DATEADD(dd,0,GETDATE())'
      ''
      'SELECT @TENDAYSTART1 = CalendarDays'
      'FROM Calendar'
      'WHERE CalendarDays <= @TENDAYEND1'
      #9'AND OfficeWorkdays = '#39'Workday'#39
      'ORDER BY CalendarDays DESC'
      'OFFSET 9 ROWS FETCH NEXT 1 ROWS ONLY;'
      ''
      
        'SELECT @TENDAYAVERAGESHOPHOURS = AVG(C.MfgWorkHours * 1.0) -- Av' +
        'erage Shop Hours'
      'FROM Calendar C'
      'WHERE C.CalendarDays BETWEEN @TENDAYSTART1 AND @TENDAYEND1'
      #9'AND C.OfficeWorkdays = '#39'Workday'#39
      ''
      'DECLARE @TENDAYAVERAGECLA FLOAT'
      'DECLARE @TENDAYSTART2 DATETIME = DATEADD(dd,-20,GETDATE())'
      'DECLARE @TENDAYEND2 DATETIME = DATEADD(dd,-1,GETDATE())'
      ''
      'SELECT @TENDAYSTART2 = CalendarDays'
      'FROM Calendar'
      'WHERE CalendarDays <= @TENDAYEND2'
      #9'AND OfficeWorkdays = '#39'Workday'#39
      'ORDER BY CalendarDays DESC'
      'OFFSET 9 ROWS FETCH NEXT 1 ROWS ONLY;'
      ''
      
        'SELECT @TENDAYAVERAGECLA = AVG(CP.CompletedLoadAdjusted) -- Aver' +
        'age CompletedLoadAdjusted'
      'FROM Calendar C'
      #9'LEFT OUTER JOIN '
      
        #9#9'(SELECT CONVERT(VARCHAR(10),CM.TaskCompleteDate,120) AS TaskCo' +
        'mpleteDate'
      
        #9#9#9',SUM(CASE WHEN JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN CM.ProdBas' +
        'elineHrs END) AS CompletedLoad'
      
        #9#9#9',SUM(CASE WHEN JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN CM.Differe' +
        'nce / MRL.Baseline_UnitsPerHour / MTD.ProductivityPercent END) A' +
        'S CompletedLoadAdjusted'
      #9#9'FROM dbo.ChangeLog_MfgQuantities AS CM'
      
        #9#9#9'INNER JOIN dbo.Manuf_Reference_Labor AS MRL ON MRL.LaborID = ' +
        'CM.LaborID AND MRL.Sort_Dept <> '#39'01 - Engineering'#39
      
        #9#9#9'INNER JOIN (SELECT ID, JobNum, Mfg_Start FROM PCJobData) AS J' +
        'D ON JD.ID = CM.JobID'
      
        #9#9#9'INNER JOIN dbo.Manuf_Task_Department AS MTD ON MTD.TaskDepart' +
        'mentID = MRL.TaskDepartmentID'
      
        #9#9'WHERE CONVERT(VARCHAR(10),CM.TaskCompleteDate,120) BETWEEN CON' +
        'VERT(VARCHAR(10),@TENDAYSTART2,120) AND CONVERT(VARCHAR(10),@TEN' +
        'DAYEND2,120) '
      
        #9#9'GROUP BY CONVERT(VARCHAR(10),CM.TaskCompleteDate,120)) CP ON C' +
        'ONVERT(VARCHAR(10),CP.TaskCompleteDate,120) = CONVERT(VARCHAR(10' +
        '),C.CalendarDays,120)'
      'WHERE C.CalendarDays BETWEEN @TENDAYSTART2 AND @TENDAYEND2'
      #9'AND C.OfficeWorkdays = '#39'Workday'#39
      ''
      'DECLARE @REMAINING FLOAT'
      
        'SET @REMAINING = (SELECT RemainingBaselineHours FROM Calendar WH' +
        'ERE CONVERT(VARCHAR(10),CalendarDays,120) = CONVERT(VARCHAR(10),' +
        ' GETDATE(),120))'
      ''
      '--SELECT @TENDAYAVERAGECLA, @TENDAYAVERAGESHOPHOURS'
      ''
      'SELECT'
      #9'R.WeekDays'
      #9',R.CalendarDays'
      #9',R.CalendarDaysGraph'
      #9',R.OfficeWorkdays'
      #9',R.MfgWorkHours'
      '--'#9',R.HoursBehind'
      
        #9',CASE WHEN R.HoursBehind IS NULL THEN (R.CompletedLoadAdjusted ' +
        '- R.LoadTaskHours) / R.MfgWorkHours ELSE R.HoursBehind END AS Ho' +
        'ursBehind'
      #9',R.TotalTeamMembers'
      #9',R.LoadTaskHoursAct'
      #9',R.LoadTaskHoursEst'
      #9',R.CompletedLoad'
      #9',R.LoadCompletedDiff'
      
        '--'#9',CASE WHEN CAST(R.CalendarDays AS DATE) = CAST(GETDATE() AS D' +
        'ATE) THEN LAG(R.CompletedLoadAdjusted) OVER (ORDER BY R.Calendar' +
        'Days) ELSE R.CompletedLoadAdjusted END AS CompletedLoadAdjusted'
      #9',R.CompletedLoadAdjusted'
      #9',R.CompletedLoadAdjustedEstAct'
      #9',R.LoadTaskHoursSWO'
      #9',R.CompletedLoadSWO'
      #9',R.CompletedLoadAdjustedSWO'
      #9',R.LoadTaskHours'
      #9',R.CalcLoadTaskHours'
      #9',R.Finalized'
      #9',R.AdjCompPerShopHours'
      #9',R.WeekOffset'
      #9',R.LoadedCompleteAdjustedHours'
      #9',R.LoadedCompleteAdjustedHoursPast'
      #9',R.LoadedCompleteAdjustedHoursFuture'
      
        #9',CASE WHEN CONVERT(VARCHAR(10),CalendarDays,120) < CONVERT(VARC' +
        'HAR(10), GETDATE(),120) THEN'
      
        #9#9'(SUM(ISNULL(R.LoadedCompleteAdjustedHours,R.CompletedLoadAdjus' +
        'ted)) OVER (ORDER BY R.CalendarDays ROWS BETWEEN UNBOUNDED PRECE' +
        'DING AND CURRENT ROW)) '
      
        #9'ELSE --CASE WHEN CONVERT(VARCHAR(10),CalendarDays,120) >= CONVE' +
        'RT(VARCHAR(10), GETDATE(),120) THEN'
      
        #9#9'(SUM(R.LoadedCompleteAdjustedHoursFuture) OVER (ORDER BY R.Cal' +
        'endarDays ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)) END' +
        ' AS CumulativeAmount'
      
        #9',SUM( CASE WHEN CAST(R.CalendarDays AS DATE) >  CAST(GETDATE() ' +
        'AS DATE) THEN R.LoadedCompleteAdjustedHours ELSE 0 END) OVER (OR' +
        'DER BY R.CalendarDays ROWS BETWEEN UNBOUNDED PRECEDING AND CURRE' +
        'NT ROW) AS CumulativeAmount2'
      'FROM '
      #9'(SELECT '
      #9#9'C.WeekDays'
      #9#9',C.CalendarDays'
      #9#9',CONVERT(VARCHAR(10),C.CalendarDays,101) AS CalendarDaysGraph'
      #9#9',C.OfficeWorkdays'
      #9#9',C.MfgWorkHours'
      #9#9',C.HoursBehind'
      #9#9',C.TotalTeamMembers'
      #9#9',LD.LoadTaskHoursAct'
      #9#9',LD.LoadTaskHoursEst'
      #9#9',CP.CompletedLoad'
      ''
      #9#9',LD.LoadTaskHoursAct - CP.CompletedLoad AS LoadCompletedDiff'
      ''
      
        #9#9',CASE WHEN ISNULL(CP.CompletedLoadAdjusted,0) < 1 THEN (C.MfgW' +
        'orkHours * (@TENDAYAVERAGECLA/@TENDAYAVERAGESHOPHOURS)) ELSE CP.' +
        'CompletedLoadAdjusted END AS CompletedLoadAdjusted'
      
        #9#9',CASE WHEN CAST(C.CalendarDays AS DATE) >= CAST(GETDATE() AS D' +
        'ATE) THEN '#39'Est'#39' ELSE '#39'Act'#39' END AS CompletedLoadAdjustedEstAct'
      ''
      #9#9',LD.LoadTaskHoursSWO'
      #9#9',CP.CompletedLoadSWO'
      #9#9',CP.CompletedLoadAdjustedSWO'
      #9#9',H.LoadTaskHours'
      #9#9',H.CalcLoadTaskHours'
      #9#9',H.Finalized'
      ''
      
        #9#9',(CASE WHEN ISNULL(CP.CompletedLoad,0) < 1 THEN (@TENDAYAVERAG' +
        'ECLA/@TENDAYAVERAGESHOPHOURS) ELSE CP.CompletedLoadAdjusted / C.' +
        'MfgWorkHours END) AS AdjCompPerShopHours'
      
        #9#9',(SELECT DATEDIFF(WEEK, DATEADD(WEEK, DATEDIFF(WEEK, 0, GETDAT' +
        'E()), 0), DATEADD(WEEK, DATEDIFF(WEEK, 0, C.CalendarDays), 0))) ' +
        'AS WeekOffset'
      ''
      
        #9#9',ISNULL((CASE WHEN ISNULL(CP.CompletedLoadAdjusted,0) < 1 THEN' +
        ' (C.MfgWorkHours * (@TENDAYAVERAGECLA/@TENDAYAVERAGESHOPHOURS)) ' +
        'ELSE CP.CompletedLoadAdjusted END - H.LoadTaskHours),CASE WHEN I' +
        'SNULL(CP.CompletedLoadAdjusted,0) < 1 THEN (C.MfgWorkHours * (@T' +
        'ENDAYAVERAGECLA/@TENDAYAVERAGESHOPHOURS)) ELSE CP.CompletedLoadA' +
        'djusted END) AS LoadedCompleteAdjustedHours'
      #9#9
      
        #9#9',CASE WHEN CONVERT(VARCHAR(10),C.CalendarDays,120) < CONVERT(V' +
        'ARCHAR(10), GETDATE(),120) THEN (CASE WHEN ISNULL(CP.CompletedLo' +
        'adAdjusted,0) < 1 THEN (C.MfgWorkHours * (@TENDAYAVERAGECLA/@TEN' +
        'DAYAVERAGESHOPHOURS)) ELSE CP.CompletedLoadAdjusted END - H.Load' +
        'TaskHours) END AS LoadedCompleteAdjustedHoursPast'
      
        #9#9',ISNULL(CASE WHEN CONVERT(VARCHAR(10),C.CalendarDays,120) >= C' +
        'ONVERT(VARCHAR(10), GETDATE(),120) THEN'
      
        #9#9#9'CASE WHEN CONVERT(VARCHAR(10),C.CalendarDays,120) = CONVERT(V' +
        'ARCHAR(10), GETDATE(),120) THEN @REMAINING ELSE (CASE WHEN ISNUL' +
        'L(CP.CompletedLoadAdjusted,0) < 1 THEN (C.MfgWorkHours * (@TENDA' +
        'YAVERAGECLA/@TENDAYAVERAGESHOPHOURS)) ELSE CP.CompletedLoadAdjus' +
        'ted END - H.LoadTaskHours) END END,ISNULL((CASE WHEN ISNULL(CP.C' +
        'ompletedLoadAdjusted,0) < 1 THEN (C.MfgWorkHours * (@TENDAYAVERA' +
        'GECLA/@TENDAYAVERAGESHOPHOURS)) ELSE CP.CompletedLoadAdjusted EN' +
        'D - H.LoadTaskHours),CASE WHEN ISNULL(CP.CompletedLoadAdjusted,0' +
        ') < 1 THEN (C.MfgWorkHours * (@TENDAYAVERAGECLA/@TENDAYAVERAGESH' +
        'OPHOURS)) ELSE CP.CompletedLoadAdjusted END)) AS LoadedCompleteA' +
        'djustedHoursFuture'
      ''
      #9'FROM Calendar C'
      #9#9'LEFT OUTER JOIN '
      #9#9'(SELECT '
      #9#9#9'MBL.Mfg_Start'
      #9#9#9',CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 1)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Custom_Hours_TotalSWO, 0) / (SELECT' +
        ' ProductivityPercent FROM dbo.Manuf_Task_Department WHERE (TaskD' +
        'epartmentID = 1)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 2)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Door_Hours_TotalSWO, 0) / (SELECT P' +
        'roductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_Task_' +
        'Department_10 WHERE (TaskDepartmentID = 2)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 4)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_FF_Hours_TotalSWO, 0) / (SELECT Pro' +
        'ductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_Task_De' +
        'partment_8 WHERE (TaskDepartmentID = 4)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 5)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Final_Hours_TotalSWO, 0) / (SELECT ' +
        'ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_Task' +
        '_Department_7 WHERE (TaskDepartmentID = 5))END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 6)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Finishing_Hours_TotalSWO, 0) / (SEL' +
        'ECT ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_' +
        'Task_Department_6 WHERE (TaskDepartmentID = 6)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 8)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Milling_Hours_TotalSWO, 0) / (SELEC' +
        'T ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_Ta' +
        'sk_Department_5 WHERE (TaskDepartmentID = 8)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 9)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Molding_Hours_TotalSWO, 0) / (SELEC' +
        'T ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_Ta' +
        'sk_Department_4 WHERE (TaskDepartmentID = 9)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 10)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Nailing_Hours_TotalSWO, 0) / (SELEC' +
        'T ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_Ta' +
        'sk_Department_3 WHERE (TaskDepartmentID = 10)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 11)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Storage_Hours_TotalSWO, 0) / (SELEC' +
        'T ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_Ta' +
        'sk_Department_2 WHERE (TaskDepartmentID = 11)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 13)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Sanding_Hours_TotalSWO, 0) / (SELEC' +
        'T ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_Ta' +
        'sk_Department_1 WHERE (TaskDepartmentID = 13)) END '
      #9#9#9'AS LoadTaskHoursSWO'
      ''
      #9#9#9',CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 1)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Custom_Hours_Total_Act, 0) / (SELEC' +
        'T ProductivityPercent FROM dbo.Manuf_Task_Department WHERE (Task' +
        'DepartmentID = 1)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 2)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Door_Hours_Total_Act, 0) / (SELECT ' +
        'ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_Task' +
        '_Department_10 WHERE (TaskDepartmentID = 2)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 4)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_FF_Hours_Total_Act, 0) / (SELECT Pr' +
        'oductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_Task_D' +
        'epartment_8 WHERE (TaskDepartmentID = 4)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 5)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Final_Hours_Total_Act, 0) / (SELECT' +
        ' ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_Tas' +
        'k_Department_7 WHERE (TaskDepartmentID = 5))END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 6)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Finishing_Hours_Total_Act, 0) / (SE' +
        'LECT ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf' +
        '_Task_Department_6 WHERE (TaskDepartmentID = 6)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 8)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Milling_Hours_Total_Act, 0) / (SELE' +
        'CT ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_T' +
        'ask_Department_5 WHERE (TaskDepartmentID = 8)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 9)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Molding_Hours_Total_Act, 0) / (SELE' +
        'CT ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_T' +
        'ask_Department_4 WHERE (TaskDepartmentID = 9)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 10)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Nailing_Hours_Total_Act, 0) / (SELE' +
        'CT ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_T' +
        'ask_Department_3 WHERE (TaskDepartmentID = 10)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 11)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Storage_Hours_Total_Act, 0) / (SELE' +
        'CT ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_T' +
        'ask_Department_2 WHERE (TaskDepartmentID = 11)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 13)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Sanding_Hours_Total_Act, 0) / (SELE' +
        'CT ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_T' +
        'ask_Department_1 WHERE (TaskDepartmentID = 13)) END '
      #9#9#9'AS LoadTaskHoursAct'
      ''
      #9#9#9',CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 1)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Custom_Hours_Total_Est, 0) / (SELEC' +
        'T ProductivityPercent FROM dbo.Manuf_Task_Department WHERE (Task' +
        'DepartmentID = 1)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 2)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Door_Hours_Total_Est, 0) / (SELECT ' +
        'ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_Task' +
        '_Department_10 WHERE (TaskDepartmentID = 2)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 4)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_FF_Hours_Total_Est, 0) / (SELECT Pr' +
        'oductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_Task_D' +
        'epartment_8 WHERE (TaskDepartmentID = 4)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 5)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Final_Hours_Total_Est, 0) / (SELECT' +
        ' ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_Tas' +
        'k_Department_7 WHERE (TaskDepartmentID = 5))END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 6)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Finishing_Hours_Total_Est, 0) / (SE' +
        'LECT ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf' +
        '_Task_Department_6 WHERE (TaskDepartmentID = 6)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 8)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Milling_Hours_Total_Est, 0) / (SELE' +
        'CT ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_T' +
        'ask_Department_5 WHERE (TaskDepartmentID = 8)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 9)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Molding_Hours_Total_Est, 0) / (SELE' +
        'CT ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_T' +
        'ask_Department_4 WHERE (TaskDepartmentID = 9)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 10)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Nailing_Hours_Total_Est, 0) / (SELE' +
        'CT ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_T' +
        'ask_Department_3 WHERE (TaskDepartmentID = 10)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 11)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Storage_Hours_Total_Est, 0) / (SELE' +
        'CT ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_T' +
        'ask_Department_2 WHERE (TaskDepartmentID = 11)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 13)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Sanding_Hours_Total_Est, 0) / (SELE' +
        'CT ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_T' +
        'ask_Department_1 WHERE (TaskDepartmentID = 13)) END '
      #9#9#9'AS LoadTaskHoursEst'
      #9#9'FROM '
      #9#9#9'(SELECT JD.Mfg_Start'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'1'#39' AND I.FinalTaskPo' +
        'stDate IS NOT NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ.' +
        'TotalQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseli' +
        'ne_Custom_Hours_Total_Act'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'1'#39' AND I.FinalTaskPo' +
        'stDate IS NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ.Tota' +
        'lQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_C' +
        'ustom_Hours_Total_Est'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'2'#39' AND I.FinalTaskPo' +
        'stDate IS NOT NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ.' +
        'TotalQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseli' +
        'ne_Door_Hours_Total_Act'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'2'#39' AND I.FinalTaskPo' +
        'stDate IS NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ.Tota' +
        'lQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_D' +
        'oor_Hours_Total_Est'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'3'#39' AND I.FinalTaskPo' +
        'stDate IS NOT NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ.' +
        'TotalQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseli' +
        'ne_Eng_Hours_Total_Act'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'3'#39' AND I.FinalTaskPo' +
        'stDate IS NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ.Tota' +
        'lQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_E' +
        'ng_Hours_Total_Est'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'4'#39' AND I.FinalTaskPo' +
        'stDate IS NOT NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ.' +
        'TotalQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseli' +
        'ne_FF_Hours_Total_Act'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'4'#39' AND I.FinalTaskPo' +
        'stDate IS NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ.Tota' +
        'lQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_F' +
        'F_Hours_Total_Est'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'5'#39' AND I.FinalTaskPo' +
        'stDate IS NOT NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ.' +
        'TotalQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseli' +
        'ne_Final_Hours_Total_Act'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'5'#39' AND I.FinalTaskPo' +
        'stDate IS NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ.Tota' +
        'lQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_F' +
        'inal_Hours_Total_Est'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'6'#39' AND I.FinalTaskPo' +
        'stDate IS NOT NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ.' +
        'TotalQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseli' +
        'ne_Finishing_Hours_Total_Act'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'6'#39' AND I.FinalTaskPo' +
        'stDate IS NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ.Tota' +
        'lQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_F' +
        'inishing_Hours_Total_Est'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'8'#39' AND I.FinalTaskPo' +
        'stDate IS NOT NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ.' +
        'TotalQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseli' +
        'ne_Milling_Hours_Total_Act'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'8'#39' AND I.FinalTaskPo' +
        'stDate IS NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ.Tota' +
        'lQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_M' +
        'illing_Hours_Total_Est'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'9'#39' AND I.FinalTaskPo' +
        'stDate IS NOT NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ.' +
        'TotalQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseli' +
        'ne_Molding_Hours_Total_Act'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'9'#39' AND I.FinalTaskPo' +
        'stDate IS NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ.Tota' +
        'lQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_M' +
        'olding_Hours_Total_Est'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'10'#39' AND I.FinalTaskP' +
        'ostDate IS NOT NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ' +
        '.TotalQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Basel' +
        'ine_Nailing_Hours_Total_Act'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'10'#39' AND I.FinalTaskP' +
        'ostDate IS NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ.Tot' +
        'alQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_' +
        'Nailing_Hours_Total_Est'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'11'#39' AND I.FinalTaskP' +
        'ostDate IS NOT NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ' +
        '.TotalQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Basel' +
        'ine_Storage_Hours_Total_Act'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'11'#39' AND I.FinalTaskP' +
        'ostDate IS NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ.Tot' +
        'alQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_' +
        'Storage_Hours_Total_Est'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'13'#39' AND I.FinalTaskP' +
        'ostDate IS NOT NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ' +
        '.TotalQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Basel' +
        'ine_Sanding_Hours_Total_Act'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'13'#39' AND I.FinalTaskP' +
        'ostDate IS NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ.Tot' +
        'alQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_' +
        'Sanding_Hours_Total_Est'
      #9#9#9
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'1'#39'  AND JD.JobNum IN' +
        ' ('#39'888'#39','#39'999'#39') THEN (MTQ.TotalQty / NULLIF(MRL.Baseline_UnitsPer' +
        'Hour, 0)) END)) AS Baseline_Custom_Hours_TotalSWO'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'2'#39'  AND JD.JobNum IN' +
        ' ('#39'888'#39','#39'999'#39') THEN (MTQ.TotalQty / NULLIF(MRL.Baseline_UnitsPer' +
        'Hour, 0)) END)) AS Baseline_Door_Hours_TotalSWO'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'3'#39'  AND JD.JobNum IN' +
        ' ('#39'888'#39','#39'999'#39') THEN (MTQ.TotalQty / NULLIF(MRL.Baseline_UnitsPer' +
        'Hour, 0)) END)) AS Baseline_Eng_Hours_TotalSWO'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'4'#39'  AND JD.JobNum IN' +
        ' ('#39'888'#39','#39'999'#39') THEN (MTQ.TotalQty / NULLIF(MRL.Baseline_UnitsPer' +
        'Hour, 0)) END)) AS Baseline_FF_Hours_TotalSWO'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'5'#39'  AND JD.JobNum IN' +
        ' ('#39'888'#39','#39'999'#39') THEN (MTQ.TotalQty / NULLIF(MRL.Baseline_UnitsPer' +
        'Hour, 0)) END)) AS Baseline_Final_Hours_TotalSWO'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'6'#39'  AND JD.JobNum IN' +
        ' ('#39'888'#39','#39'999'#39') THEN (MTQ.TotalQty / NULLIF(MRL.Baseline_UnitsPer' +
        'Hour, 0)) END)) AS Baseline_Finishing_Hours_TotalSWO'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'8'#39'  AND JD.JobNum IN' +
        ' ('#39'888'#39','#39'999'#39') THEN (MTQ.TotalQty / NULLIF(MRL.Baseline_UnitsPer' +
        'Hour, 0)) END)) AS Baseline_Milling_Hours_TotalSWO'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'9'#39'  AND JD.JobNum IN' +
        ' ('#39'888'#39','#39'999'#39') THEN (MTQ.TotalQty / NULLIF(MRL.Baseline_UnitsPer' +
        'Hour, 0)) END)) AS Baseline_Molding_Hours_TotalSWO'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'10'#39' AND JD.JobNum IN' +
        ' ('#39'888'#39','#39'999'#39') THEN (MTQ.TotalQty / NULLIF(MRL.Baseline_UnitsPer' +
        'Hour, 0)) END)) AS Baseline_Nailing_Hours_TotalSWO'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'11'#39' AND JD.JobNum IN' +
        ' ('#39'888'#39','#39'999'#39') THEN (MTQ.TotalQty / NULLIF(MRL.Baseline_UnitsPer' +
        'Hour, 0)) END)) AS Baseline_Storage_Hours_TotalSWO'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'13'#39' AND JD.JobNum IN' +
        ' ('#39'888'#39','#39'999'#39') THEN (MTQ.TotalQty / NULLIF(MRL.Baseline_UnitsPer' +
        'Hour, 0)) END)) AS Baseline_Sanding_Hours_TotalSWO'
      #9#9#9'FROM dbo.Manuf_Task_Department AS MTD'
      
        #9#9#9#9'INNER JOIN dbo.Manuf_Reference_Labor AS MRL ON MTD.TaskDepar' +
        'tmentID = MRL.TaskDepartmentID'
      
        #9#9#9#9'INNER JOIN dbo.Manuf_Task_Quantities AS MTQ ON MRL.LaborID =' +
        ' MTQ.Task_ID'
      
        #9#9#9#9'INNER JOIN (SELECT ID, JobNum, Mfg_Start FROM PCJobData WHER' +
        'E JobNum NOT IN ('#39'888'#39','#39'999'#39')) JD ON JD.ID = MTQ.JobID '
      #9#9#9#9'INNER JOIN _MfgJobInfo I ON I.JobID = MTQ.JobID'
      
        #9#9#9#9'LEFT OUTER JOIN dbo._MfgTasksQty_Estimate AS EST ON EST.Manu' +
        'fID = MTQ.ManufID'
      
        #9#9#9'GROUP BY JD.Mfg_Start) MBL) LD ON CONVERT(VARCHAR(10),LD.Mfg_' +
        'Start,120) = CONVERT(VARCHAR(10),C.CalendarDays,120)'
      ''
      #9#9'LEFT OUTER JOIN '
      
        #9#9#9'(SELECT CONVERT(VARCHAR(10),CM.TaskCompleteDate,120) AS TaskC' +
        'ompleteDate'
      
        #9#9#9#9',SUM(CASE WHEN JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN CM.ProdBa' +
        'selineHrs END) AS CompletedLoad'
      
        #9#9#9#9',SUM(CASE WHEN JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN CM.Differ' +
        'ence / MRL.Baseline_UnitsPerHour / MTD.ProductivityPercent END) ' +
        'AS CompletedLoadAdjusted'
      
        #9#9#9#9',SUM(CASE WHEN JD.JobNum IN ('#39'888'#39','#39'999'#39') THEN CM.ProdBaseli' +
        'neHrs END)  AS CompletedLoadSWO'
      
        #9#9#9#9',SUM(CASE WHEN JD.JobNum IN ('#39'888'#39','#39'999'#39') THEN CM.Difference' +
        ' / MRL.Baseline_UnitsPerHour / MTD.ProductivityPercent END)  AS ' +
        'CompletedLoadAdjustedSWO '
      #9#9#9'FROM dbo.ChangeLog_MfgQuantities AS CM'
      
        #9#9#9#9'INNER JOIN dbo.Manuf_Reference_Labor AS MRL ON MRL.LaborID =' +
        ' CM.LaborID AND MRL.Sort_Dept <> '#39'01 - Engineering'#39
      
        #9#9#9#9'INNER JOIN (SELECT ID, JobNum, Mfg_Start FROM PCJobData) AS ' +
        'JD ON JD.ID = CM.JobID'
      
        #9#9#9#9'INNER JOIN dbo.Manuf_Task_Department AS MTD ON MTD.TaskDepar' +
        'tmentID = MRL.TaskDepartmentID'
      
        #9#9#9'WHERE CONVERT(VARCHAR(10),CM.TaskCompleteDate,120) BETWEEN CO' +
        'NVERT(VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDA' +
        'TE,120) '
      
        #9#9#9'GROUP BY CONVERT(VARCHAR(10),CM.TaskCompleteDate,120)) CP ON ' +
        'CONVERT(VARCHAR(10),CP.TaskCompleteDate,120) = CONVERT(VARCHAR(1' +
        '0),C.CalendarDays,120)'
      ''
      #9#9'LEFT OUTER JOIN '
      #9#9#9'(SELECT E.Mfg_Start'
      #9#9#9#9',SUM(E.Finalized) AS Finalized'
      #9#9#9#9',SUM(E.LoadTaskHours) AS LoadTaskHours'
      #9#9#9#9',SUM(E.CalcLoadTaskHours) AS CalcLoadTaskHours'
      #9#9#9' FROM '
      #9#9#9#9'(SELECT JD.Mfg_Start'
      #9#9#9#9#9',CASE '
      
        #9#9#9#9#9#9'WHEN JD.Finalized_Sales IS NOT NULL THEN Finalized_Sales_A' +
        'mount'
      #9#9#9#9#9#9'WHEN JD.pd_POApproval IS NOT NULL THEN pd_POAmount'
      #9#9#9#9#9#9'ELSE JD.Target_Finalized_Amount'
      #9#9#9#9#9' END AS Finalized'
      ''
      #9#9#9#9#9',CASE WHEN JD.Part LIKE '#39'%CC%'#39' THEN 0 ELSE '
      #9#9#9#9#9' CASE '
      #9#9#9#9#9#9'WHEN '
      
        #9#9#9#9#9#9'  CASE WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Tas' +
        'k_Department WHERE (TaskDepartmentID = 1)) = 0 THEN 0 ELSE ISNUL' +
        'L(MBL.Baseline_Custom_Hours_Total, 0) / (SELECT ProductivityPerc' +
        'ent FROM dbo.Manuf_Task_Department WHERE (TaskDepartmentID = 1))' +
        ' END '
      
        #9#9#9#9#9#9'+ CASE WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Tas' +
        'k_Department WHERE (TaskDepartmentID = 2)) = 0 THEN 0 ELSE ISNUL' +
        'L(MBL.Baseline_Door_Hours_Total, 0) / (SELECT ProductivityPercen' +
        't FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_10  WH' +
        'ERE (TaskDepartmentID = 2)) END '
      
        #9#9#9#9#9#9'+ CASE WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Tas' +
        'k_Department WHERE (TaskDepartmentID = 4)) = 0 THEN 0 ELSE ISNUL' +
        'L(MBL.Baseline_FF_Hours_Total, 0) / (SELECT ProductivityPercent ' +
        'FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_8 WHERE ' +
        '(TaskDepartmentID = 4)) END '
      
        #9#9#9#9#9#9'+ CASE WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Tas' +
        'k_Department WHERE (TaskDepartmentID = 5)) = 0 THEN 0 ELSE ISNUL' +
        'L(MBL.Baseline_Final_Hours_Total, 0) / (SELECT ProductivityPerce' +
        'nt FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_7 WHE' +
        'RE (TaskDepartmentID = 5)) END '
      
        #9#9#9#9#9#9'+ CASE WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Tas' +
        'k_Department WHERE (TaskDepartmentID = 6)) = 0 THEN 0 ELSE ISNUL' +
        'L(MBL.Baseline_Finishing_Hours_Total, 0) / (SELECT ProductivityP' +
        'ercent FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_6' +
        ' WHERE (TaskDepartmentID = 6)) END '
      
        #9#9#9#9#9#9'+ CASE WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Tas' +
        'k_Department WHERE (TaskDepartmentID = 8)) = 0 THEN 0 ELSE ISNUL' +
        'L(MBL.Baseline_Milling_Hours_Total, 0) / (SELECT ProductivityPer' +
        'cent FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_5 W' +
        'HERE (TaskDepartmentID = 8)) END '
      
        #9#9#9#9#9#9'+ CASE WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Tas' +
        'k_Department WHERE (TaskDepartmentID = 9)) = 0 THEN 0 ELSE ISNUL' +
        'L(MBL.Baseline_Molding_Hours_Total, 0) / (SELECT ProductivityPer' +
        'cent FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_4 W' +
        'HERE (TaskDepartmentID = 9)) END '
      
        #9#9#9#9#9#9'+ CASE WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Tas' +
        'k_Department WHERE (TaskDepartmentID = 10)) = 0 THEN 0 ELSE ISNU' +
        'LL(MBL.Baseline_Nailing_Hours_Total, 0) / (SELECT ProductivityPe' +
        'rcent FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_3 ' +
        'WHERE (TaskDepartmentID = 10)) END '
      
        #9#9#9#9#9#9'+ CASE WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Tas' +
        'k_Department WHERE (TaskDepartmentID = 11)) = 0 THEN 0 ELSE ISNU' +
        'LL(MBL.Baseline_Storage_Hours_Total, 0) / (SELECT ProductivityPe' +
        'rcent FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_2 ' +
        'WHERE (TaskDepartmentID = 11)) END '
      
        #9#9#9#9#9#9'+ CASE WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Tas' +
        'k_Department WHERE (TaskDepartmentID = 13)) = 0 THEN 0 ELSE ISNU' +
        'LL(MBL.Baseline_Sanding_Hours_Total, 0) / (SELECT ProductivityPe' +
        'rcent FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_1 ' +
        'WHERE (TaskDepartmentID = 13)) END '
      #9#9#9#9#9#9#9'<> 0 THEN '
      
        #9#9#9#9#9#9'CASE WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_' +
        'Department WHERE (TaskDepartmentID = 1)) = 0 THEN 0 ELSE ISNULL(' +
        'MBL.Baseline_Custom_Hours_Total, 0) / (SELECT ProductivityPercen' +
        't FROM dbo.Manuf_Task_Department WHERE (TaskDepartmentID = 1)) E' +
        'ND '
      
        #9#9#9#9#9#9'+ CASE WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Tas' +
        'k_Department WHERE (TaskDepartmentID = 2)) = 0 THEN 0 ELSE ISNUL' +
        'L(MBL.Baseline_Door_Hours_Total, 0) / (SELECT ProductivityPercen' +
        't FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_10 WHE' +
        'RE (TaskDepartmentID = 2)) END '
      
        #9#9#9#9#9#9'+ CASE WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Tas' +
        'k_Department WHERE (TaskDepartmentID = 4) ) = 0 THEN 0 ELSE ISNU' +
        'LL(MBL.Baseline_FF_Hours_Total, 0) / (SELECT ProductivityPercent' +
        ' FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_8 WHERE' +
        ' (TaskDepartmentID = 4)) END '
      
        #9#9#9#9#9#9'+ CASE WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Tas' +
        'k_Department WHERE (TaskDepartmentID = 5) ) = 0 THEN 0 ELSE ISNU' +
        'LL(MBL.Baseline_Final_Hours_Total, 0) / (SELECT ProductivityPerc' +
        'ent FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_7 WH' +
        'ERE (TaskDepartmentID = 5)) END '
      
        #9#9#9#9#9#9'+ CASE WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Tas' +
        'k_Department WHERE (TaskDepartmentID = 6) ) = 0 THEN 0 ELSE ISNU' +
        'LL(MBL.Baseline_Finishing_Hours_Total, 0) / (SELECT Productivity' +
        'Percent FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_' +
        '6 WHERE (TaskDepartmentID = 6)) END '
      
        #9#9#9#9#9#9'+ CASE WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Tas' +
        'k_Department WHERE (TaskDepartmentID = 8)) = 0 THEN 0 ELSE ISNUL' +
        'L(MBL.Baseline_Milling_Hours_Total, 0) / (SELECT ProductivityPer' +
        'cent FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_5 W' +
        'HERE (TaskDepartmentID = 8)) END '
      
        #9#9#9#9#9#9'+ CASE WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Tas' +
        'k_Department WHERE (TaskDepartmentID = 9)) = 0 THEN 0 ELSE ISNUL' +
        'L(MBL.Baseline_Molding_Hours_Total, 0) / (SELECT ProductivityPer' +
        'cent FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_4 W' +
        'HERE (TaskDepartmentID = 9)) END '
      
        #9#9#9#9#9#9'+ CASE WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Tas' +
        'k_Department WHERE (TaskDepartmentID = 10)) = 0 THEN 0 ELSE ISNU' +
        'LL(MBL.Baseline_Nailing_Hours_Total, 0) / (SELECT ProductivityPe' +
        'rcent FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_3 ' +
        'WHERE (TaskDepartmentID = 10)) END '
      
        #9#9#9#9#9#9'+ CASE WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Tas' +
        'k_Department WHERE (TaskDepartmentID = 11)) = 0 THEN 0 ELSE ISNU' +
        'LL(MBL.Baseline_Storage_Hours_Total, 0) / (SELECT ProductivityPe' +
        'rcent FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_2 ' +
        'WHERE (TaskDepartmentID = 11)) END '
      
        #9#9#9#9#9#9'+ CASE WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Tas' +
        'k_Department WHERE (TaskDepartmentID = 13)) = 0 THEN 0 ELSE ISNU' +
        'LL(MBL.Baseline_Sanding_Hours_Total, 0) / (SELECT ProductivityPe' +
        'rcent FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_1 ' +
        'WHERE (TaskDepartmentID = 13))'
      #9#9#9#9#9#9'END'
      ''
      
        #9#9#9#9#9#9'WHEN CASE WHEN JD.Finalized_Sales IS NOT NULL THEN Finaliz' +
        'ed_Sales_Amount'
      
        #9#9#9#9#9#9#9#9' WHEN JD.pd_POApproval IS NOT NULL THEN pd_POAmount ELSE' +
        ' JD.Target_Finalized_Amount END IS NOT NULL AND ISNULL(JD.LF_Siz' +
        'e_Final,0) <> 0 '
      
        #9#9#9#9#9#9#9'THEN EH.RLFIntercept +(EH.RLFLFCoefficient * JD.LF_Size_F' +
        'inal) + (EH.RLFRevenueCoefficient * CASE '
      
        #9#9#9#9#9#9#9#9' WHEN JD.Finalized_Sales IS NOT NULL THEN Finalized_Sale' +
        's_Amount'
      #9#9#9#9#9#9#9#9' WHEN JD.pd_POApproval IS NOT NULL THEN pd_POAmount'
      #9#9#9#9#9#9#9'ELSE JD.Target_Finalized_Amount END)'
      #9#9#9#9#9#9'WHEN '
      
        #9#9#9#9#9#9#9'CASE WHEN JD.Finalized_Sales IS NOT NULL THEN Finalized_S' +
        'ales_Amount'
      #9#9#9#9#9#9#9#9'WHEN JD.pd_POApproval IS NOT NULL THEN pd_POAmount'
      
        #9#9#9#9#9#9#9#9'ELSE JD.Target_Finalized_Amount END IS NOT NULL AND ISNU' +
        'LL(JD.LF_Size_Final,0) = 0 THEN EH.Intercept + (EH.RevenueCoeffi' +
        'cient * CASE '
      
        #9#9#9#9#9#9'WHEN JD.Finalized_Sales IS NOT NULL THEN Finalized_Sales_A' +
        'mount'
      #9#9#9#9#9#9'WHEN JD.pd_POApproval IS NOT NULL THEN pd_POAmount'
      #9#9#9#9#9#9'ELSE JD.Target_Finalized_Amount'
      #9#9#9#9#9' END) '
      #9#9#9#9#9' ELSE NULL'
      #9#9#9#9#9' END END AS LoadTaskHours'
      ''
      #9#9#9#9',CASE'
      
        #9#9#9#9#9#9'WHEN CASE WHEN JD.Finalized_Sales IS NOT NULL THEN Finaliz' +
        'ed_Sales_Amount'
      
        #9#9#9#9#9#9#9#9' WHEN JD.pd_POApproval IS NOT NULL THEN pd_POAmount ELSE' +
        ' JD.Target_Finalized_Amount END IS NOT NULL AND ISNULL(JD.LF_Siz' +
        'e_Final,0) <> 0 '
      
        #9#9#9#9#9#9#9'THEN EH.RLFIntercept +(EH.RLFLFCoefficient * JD.LF_Size_F' +
        'inal) + (EH.RLFRevenueCoefficient * CASE '
      
        #9#9#9#9#9#9#9#9' WHEN JD.Finalized_Sales IS NOT NULL THEN Finalized_Sale' +
        's_Amount'
      #9#9#9#9#9#9#9#9' WHEN JD.pd_POApproval IS NOT NULL THEN pd_POAmount'
      #9#9#9#9#9#9#9'ELSE JD.Target_Finalized_Amount END)'
      #9#9#9#9#9#9'WHEN '
      
        #9#9#9#9#9#9#9'CASE WHEN JD.Finalized_Sales IS NOT NULL THEN Finalized_S' +
        'ales_Amount'
      #9#9#9#9#9#9#9#9'WHEN JD.pd_POApproval IS NOT NULL THEN pd_POAmount'
      
        #9#9#9#9#9#9#9#9'ELSE JD.Target_Finalized_Amount END IS NOT NULL AND ISNU' +
        'LL(JD.LF_Size_Final,0) = 0 THEN EH.Intercept + (EH.RevenueCoeffi' +
        'cient * CASE '
      
        #9#9#9#9#9#9'WHEN JD.Finalized_Sales IS NOT NULL THEN Finalized_Sales_A' +
        'mount'
      #9#9#9#9#9#9'WHEN JD.pd_POApproval IS NOT NULL THEN pd_POAmount'
      #9#9#9#9#9#9'ELSE JD.Target_Finalized_Amount'
      #9#9#9#9#9' END) '
      #9#9#9#9#9' ELSE NULL'
      #9#9#9#9#9' END AS CalcLoadTaskHours'
      ''
      #9#9#9#9'FROM dbo.PCJobData AS JD'
      #9#9#9#9#9'LEFT OUTER JOIN ('
      #9#9#9#9#9#9'SELECT TOP (100) PERCENT MTQ.JobID'
      
        #9#9#9#9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID =  '#39'1'#39' THEN (MTQ.Tot' +
        'alQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_' +
        'Custom_Hours_Total'
      
        #9#9#9#9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID =  '#39'2'#39' THEN (MTQ.Tot' +
        'alQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_' +
        'Door_Hours_Total'
      
        #9#9#9#9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID =  '#39'3'#39' THEN (MTQ.Tot' +
        'alQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_' +
        'Eng_Hours_Total'
      
        #9#9#9#9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID =  '#39'4'#39' THEN (MTQ.Tot' +
        'alQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_' +
        'FF_Hours_Total'
      
        #9#9#9#9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID =  '#39'5'#39' THEN (MTQ.Tot' +
        'alQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_' +
        'Final_Hours_Total'
      
        #9#9#9#9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID =  '#39'6'#39' THEN (MTQ.Tot' +
        'alQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_' +
        'Finishing_Hours_Total'
      
        #9#9#9#9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID =  '#39'8'#39' THEN (MTQ.Tot' +
        'alQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_' +
        'Milling_Hours_Total'
      
        #9#9#9#9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID =  '#39'9'#39' THEN (MTQ.Tot' +
        'alQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_' +
        'Molding_Hours_Total'
      
        #9#9#9#9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'10'#39' THEN (MTQ.Tot' +
        'alQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_' +
        'Nailing_Hours_Total'
      
        #9#9#9#9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'11'#39' THEN (MTQ.Tot' +
        'alQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_' +
        'Storage_Hours_Total'
      
        #9#9#9#9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'13'#39' THEN (MTQ.Tot' +
        'alQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_' +
        'Sanding_Hours_Total'
      
        #9#9#9#9#9#9#9',SUM(MTQ.TotalQty / NULLIF(MRL.Baseline_UnitsPerHour, 0))' +
        ' AS Baseline_Mfg_Hours_Total'
      
        #9#9#9#9#9#9#9',SUM(EST.TotalQty / NULLIF(MRL.Baseline_UnitsPerHour, 0))' +
        ' AS Estimated_Mfg_Hours_Total'
      
        #9#9#9#9#9#9#9',SUM(MTQ.RemainingQty / NULLIF(MRL.Baseline_UnitsPerHour,' +
        ' 0)) AS Baseline_Mfg_Hours_Remaining'
      #9#9#9#9#9#9'FROM dbo.Manuf_Task_Department AS MTD'
      
        #9#9#9#9#9#9'INNER JOIN dbo.Manuf_Reference_Labor AS MRL ON MTD.TaskDep' +
        'artmentID = MRL.TaskDepartmentID'
      
        #9#9#9#9#9#9'INNER JOIN dbo.Manuf_Task_Quantities AS MTQ ON MRL.LaborID' +
        ' = MTQ.Task_ID'
      
        #9#9#9#9#9#9'LEFT OUTER JOIN dbo._MfgTasksQty_Estimate AS EST ON EST.Ma' +
        'nufID = MTQ.ManufID'
      #9#9#9#9#9#9'GROUP BY MTQ.JobID'
      #9#9#9#9#9#9') AS MBL ON JD.ID = MBL.JobID'
      
        #9#9#9#9'LEFT OUTER JOIN dbo.EstimateHelper AS EH ON EH.[Year] = YEAR' +
        '(JD.Mfg_Start) AND EH.JobType = CASE WHEN JD.Sales_Initial = '#39'PD' +
        #39' THEN '#39'Production'#39' ELSE '#39'Custom'#39' END'
      
        #9#9#9#9'WHERE JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') AND JD.Mfg_Start BETWEE' +
        'N @STARTDATE AND @ENDDATE'
      #9#9#9#9') E'
      #9#9#9'GROUP BY E.Mfg_Start'#9#9
      #9
      
        #9#9#9') H ON CONVERT(VARCHAR(10),H.Mfg_Start,120) = CONVERT(VARCHAR' +
        '(10),C.CalendarDays,120)'
      #9'WHERE C.CalendarDays BETWEEN @STARTDATE AND @ENDDATE'
      #9#9'AND C.OfficeWorkdays = '#39'Workday'#39') R')
    Left = 360
    Top = 216
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45985d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 46022d
      end>
  end
  object qryGraph: TFDQuery
    Connection = dmMFGLoadedvsCompletedTaskHoursReport.conMPCS
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      ''
      'DECLARE @TENDAYAVERAGESHOPHOURS FLOAT'
      'DECLARE @TENDAYSTART1 DATETIME = DATEADD(dd,-20,GETDATE())'
      'DECLARE @TENDAYEND1 DATETIME = DATEADD(dd,0,GETDATE())'
      ''
      'SELECT @TENDAYSTART1 = CalendarDays'
      'FROM Calendar'
      'WHERE CalendarDays <= @TENDAYEND1'
      #9'AND OfficeWorkdays = '#39'Workday'#39
      'ORDER BY CalendarDays DESC'
      'OFFSET 9 ROWS FETCH NEXT 1 ROWS ONLY;'
      ''
      
        'SELECT @TENDAYAVERAGESHOPHOURS = AVG(C.MfgWorkHours * 1.0) -- Av' +
        'erage Shop Hours'
      'FROM Calendar C'
      'WHERE C.CalendarDays BETWEEN @TENDAYSTART1 AND @TENDAYEND1'
      #9'AND C.OfficeWorkdays = '#39'Workday'#39
      ''
      'DECLARE @TENDAYAVERAGECLA FLOAT'
      'DECLARE @TENDAYSTART2 DATETIME = DATEADD(dd,-20,GETDATE())'
      'DECLARE @TENDAYEND2 DATETIME = DATEADD(dd,-1,GETDATE())'
      ''
      'SELECT @TENDAYSTART2 = CalendarDays'
      'FROM Calendar'
      'WHERE CalendarDays <= @TENDAYEND2'
      #9'AND OfficeWorkdays = '#39'Workday'#39
      'ORDER BY CalendarDays DESC'
      'OFFSET 9 ROWS FETCH NEXT 1 ROWS ONLY;'
      ''
      
        'SELECT @TENDAYAVERAGECLA = AVG(CP.CompletedLoadAdjusted) -- Aver' +
        'age CompletedLoadAdjusted'
      'FROM Calendar C'
      #9'LEFT OUTER JOIN '
      
        #9#9'(SELECT CONVERT(VARCHAR(10),CM.TaskCompleteDate,120) AS TaskCo' +
        'mpleteDate'
      
        #9#9#9',SUM(CASE WHEN JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN CM.ProdBas' +
        'elineHrs END) AS CompletedLoad'
      
        #9#9#9',SUM(CASE WHEN JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN CM.Differe' +
        'nce / MRL.Baseline_UnitsPerHour / MTD.ProductivityPercent END) A' +
        'S CompletedLoadAdjusted'
      #9#9'FROM dbo.ChangeLog_MfgQuantities AS CM'
      
        #9#9#9'INNER JOIN dbo.Manuf_Reference_Labor AS MRL ON MRL.LaborID = ' +
        'CM.LaborID AND MRL.Sort_Dept <> '#39'01 - Engineering'#39
      
        #9#9#9'INNER JOIN (SELECT ID, JobNum, Mfg_Start FROM PCJobData) AS J' +
        'D ON JD.ID = CM.JobID'
      
        #9#9#9'INNER JOIN dbo.Manuf_Task_Department AS MTD ON MTD.TaskDepart' +
        'mentID = MRL.TaskDepartmentID'
      
        #9#9'WHERE CONVERT(VARCHAR(10),CM.TaskCompleteDate,120) BETWEEN CON' +
        'VERT(VARCHAR(10),@TENDAYSTART2,120) AND CONVERT(VARCHAR(10),@TEN' +
        'DAYEND2,120) '
      
        #9#9'GROUP BY CONVERT(VARCHAR(10),CM.TaskCompleteDate,120)) CP ON C' +
        'ONVERT(VARCHAR(10),CP.TaskCompleteDate,120) = CONVERT(VARCHAR(10' +
        '),C.CalendarDays,120)'
      'WHERE C.CalendarDays BETWEEN @TENDAYSTART2 AND @TENDAYEND2'
      #9'AND C.OfficeWorkdays = '#39'Workday'#39
      ''
      'DECLARE @REMAINING FLOAT'
      
        'SET @REMAINING = (SELECT RemainingBaselineHours FROM Calendar WH' +
        'ERE CONVERT(VARCHAR(10),CalendarDays,120) = CONVERT(VARCHAR(10),' +
        ' GETDATE(),120))'
      ''
      '--SELECT @TENDAYAVERAGECLA, @TENDAYAVERAGESHOPHOURS'
      ''
      'SELECT'
      #9'R.WeekDays'
      #9',R.CalendarDays'
      #9',R.CalendarDaysGraph'
      #9',R.OfficeWorkdays'
      #9',R.MfgWorkHours'
      '--'#9',R.HoursBehind'
      
        #9',CASE WHEN R.HoursBehind IS NULL THEN (R.CompletedLoadAdjusted ' +
        '- R.LoadTaskHours) / R.MfgWorkHours ELSE R.HoursBehind END AS Ho' +
        'ursBehind'
      #9',R.TotalTeamMembers'
      #9',R.LoadTaskHoursAct'
      #9',R.LoadTaskHoursEst'
      #9',R.CompletedLoad'
      #9',R.LoadCompletedDiff'
      
        '--'#9',CASE WHEN CAST(R.CalendarDays AS DATE) = CAST(GETDATE() AS D' +
        'ATE) THEN LAG(R.CompletedLoadAdjusted) OVER (ORDER BY R.Calendar' +
        'Days) ELSE R.CompletedLoadAdjusted END AS CompletedLoadAdjusted'
      #9',R.CompletedLoadAdjusted'
      #9',R.CompletedLoadAdjustedEstAct'
      #9',R.LoadTaskHoursSWO'
      #9',R.CompletedLoadSWO'
      #9',R.CompletedLoadAdjustedSWO'
      #9',R.LoadTaskHours'
      #9',R.CalcLoadTaskHours'
      #9',R.Finalized'
      #9',R.AdjCompPerShopHours'
      #9',R.WeekOffset'
      #9',R.LoadedCompleteAdjustedHours'
      #9',R.LoadedCompleteAdjustedHoursPast'
      #9',R.LoadedCompleteAdjustedHoursFuture'
      
        #9',CASE WHEN CONVERT(VARCHAR(10),CalendarDays,120) < CONVERT(VARC' +
        'HAR(10), GETDATE(),120) THEN'
      
        #9#9'(SUM(ISNULL(R.LoadedCompleteAdjustedHours,R.CompletedLoadAdjus' +
        'ted)) OVER (ORDER BY R.CalendarDays ROWS BETWEEN UNBOUNDED PRECE' +
        'DING AND CURRENT ROW)) '
      
        #9'ELSE --CASE WHEN CONVERT(VARCHAR(10),CalendarDays,120) >= CONVE' +
        'RT(VARCHAR(10), GETDATE(),120) THEN'
      
        #9#9'(SUM(R.LoadedCompleteAdjustedHoursFuture) OVER (ORDER BY R.Cal' +
        'endarDays ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)) END' +
        ' AS CumulativeAmount'
      
        #9',SUM( CASE WHEN CAST(R.CalendarDays AS DATE) >  CAST(GETDATE() ' +
        'AS DATE) THEN R.LoadedCompleteAdjustedHours ELSE 0 END) OVER (OR' +
        'DER BY R.CalendarDays ROWS BETWEEN UNBOUNDED PRECEDING AND CURRE' +
        'NT ROW) AS CumulativeAmount2'
      'FROM '
      #9'(SELECT '
      #9#9'C.WeekDays'
      #9#9',C.CalendarDays'
      #9#9',CONVERT(VARCHAR(10),C.CalendarDays,101) AS CalendarDaysGraph'
      #9#9',C.OfficeWorkdays'
      #9#9',C.MfgWorkHours'
      #9#9',C.HoursBehind'
      #9#9',C.TotalTeamMembers'
      #9#9',LD.LoadTaskHoursAct'
      #9#9',LD.LoadTaskHoursEst'
      #9#9',CP.CompletedLoad'
      ''
      #9#9',LD.LoadTaskHoursAct - CP.CompletedLoad AS LoadCompletedDiff'
      ''
      
        #9#9',CASE WHEN ISNULL(CP.CompletedLoadAdjusted,0) < 1 THEN (C.MfgW' +
        'orkHours * (@TENDAYAVERAGECLA/@TENDAYAVERAGESHOPHOURS)) ELSE CP.' +
        'CompletedLoadAdjusted END AS CompletedLoadAdjusted'
      
        #9#9',CASE WHEN CAST(C.CalendarDays AS DATE) >= CAST(GETDATE() AS D' +
        'ATE) THEN '#39'Est'#39' ELSE '#39'Act'#39' END AS CompletedLoadAdjustedEstAct'
      ''
      #9#9',LD.LoadTaskHoursSWO'
      #9#9',CP.CompletedLoadSWO'
      #9#9',CP.CompletedLoadAdjustedSWO'
      #9#9',H.LoadTaskHours'
      #9#9',H.CalcLoadTaskHours'
      #9#9',H.Finalized'
      ''
      
        #9#9',(CASE WHEN ISNULL(CP.CompletedLoad,0) < 1 THEN (@TENDAYAVERAG' +
        'ECLA/@TENDAYAVERAGESHOPHOURS) ELSE CP.CompletedLoadAdjusted / C.' +
        'MfgWorkHours END) AS AdjCompPerShopHours'
      
        #9#9',(SELECT DATEDIFF(WEEK, DATEADD(WEEK, DATEDIFF(WEEK, 0, GETDAT' +
        'E()), 0), DATEADD(WEEK, DATEDIFF(WEEK, 0, C.CalendarDays), 0))) ' +
        'AS WeekOffset'
      ''
      
        #9#9',ISNULL((CASE WHEN ISNULL(CP.CompletedLoadAdjusted,0) < 1 THEN' +
        ' (C.MfgWorkHours * (@TENDAYAVERAGECLA/@TENDAYAVERAGESHOPHOURS)) ' +
        'ELSE CP.CompletedLoadAdjusted END - H.LoadTaskHours),CASE WHEN I' +
        'SNULL(CP.CompletedLoadAdjusted,0) < 1 THEN (C.MfgWorkHours * (@T' +
        'ENDAYAVERAGECLA/@TENDAYAVERAGESHOPHOURS)) ELSE CP.CompletedLoadA' +
        'djusted END) AS LoadedCompleteAdjustedHours'
      #9#9
      
        #9#9',CASE WHEN CONVERT(VARCHAR(10),C.CalendarDays,120) < CONVERT(V' +
        'ARCHAR(10), GETDATE(),120) THEN (CASE WHEN ISNULL(CP.CompletedLo' +
        'adAdjusted,0) < 1 THEN (C.MfgWorkHours * (@TENDAYAVERAGECLA/@TEN' +
        'DAYAVERAGESHOPHOURS)) ELSE CP.CompletedLoadAdjusted END - H.Load' +
        'TaskHours) END AS LoadedCompleteAdjustedHoursPast'
      
        #9#9',ISNULL(CASE WHEN CONVERT(VARCHAR(10),C.CalendarDays,120) >= C' +
        'ONVERT(VARCHAR(10), GETDATE(),120) THEN'
      
        #9#9#9'CASE WHEN CONVERT(VARCHAR(10),C.CalendarDays,120) = CONVERT(V' +
        'ARCHAR(10), GETDATE(),120) THEN @REMAINING ELSE (CASE WHEN ISNUL' +
        'L(CP.CompletedLoadAdjusted,0) < 1 THEN (C.MfgWorkHours * (@TENDA' +
        'YAVERAGECLA/@TENDAYAVERAGESHOPHOURS)) ELSE CP.CompletedLoadAdjus' +
        'ted END - H.LoadTaskHours) END END,ISNULL((CASE WHEN ISNULL(CP.C' +
        'ompletedLoadAdjusted,0) < 1 THEN (C.MfgWorkHours * (@TENDAYAVERA' +
        'GECLA/@TENDAYAVERAGESHOPHOURS)) ELSE CP.CompletedLoadAdjusted EN' +
        'D - H.LoadTaskHours),CASE WHEN ISNULL(CP.CompletedLoadAdjusted,0' +
        ') < 1 THEN (C.MfgWorkHours * (@TENDAYAVERAGECLA/@TENDAYAVERAGESH' +
        'OPHOURS)) ELSE CP.CompletedLoadAdjusted END)) AS LoadedCompleteA' +
        'djustedHoursFuture'
      ''
      #9'FROM Calendar C'
      #9#9'LEFT OUTER JOIN '
      #9#9'(SELECT '
      #9#9#9'MBL.Mfg_Start'
      #9#9#9',CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 1)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Custom_Hours_TotalSWO, 0) / (SELECT' +
        ' ProductivityPercent FROM dbo.Manuf_Task_Department WHERE (TaskD' +
        'epartmentID = 1)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 2)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Door_Hours_TotalSWO, 0) / (SELECT P' +
        'roductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_Task_' +
        'Department_10 WHERE (TaskDepartmentID = 2)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 4)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_FF_Hours_TotalSWO, 0) / (SELECT Pro' +
        'ductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_Task_De' +
        'partment_8 WHERE (TaskDepartmentID = 4)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 5)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Final_Hours_TotalSWO, 0) / (SELECT ' +
        'ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_Task' +
        '_Department_7 WHERE (TaskDepartmentID = 5))END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 6)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Finishing_Hours_TotalSWO, 0) / (SEL' +
        'ECT ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_' +
        'Task_Department_6 WHERE (TaskDepartmentID = 6)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 8)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Milling_Hours_TotalSWO, 0) / (SELEC' +
        'T ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_Ta' +
        'sk_Department_5 WHERE (TaskDepartmentID = 8)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 9)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Molding_Hours_TotalSWO, 0) / (SELEC' +
        'T ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_Ta' +
        'sk_Department_4 WHERE (TaskDepartmentID = 9)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 10)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Nailing_Hours_TotalSWO, 0) / (SELEC' +
        'T ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_Ta' +
        'sk_Department_3 WHERE (TaskDepartmentID = 10)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 11)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Storage_Hours_TotalSWO, 0) / (SELEC' +
        'T ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_Ta' +
        'sk_Department_2 WHERE (TaskDepartmentID = 11)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 13)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Sanding_Hours_TotalSWO, 0) / (SELEC' +
        'T ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_Ta' +
        'sk_Department_1 WHERE (TaskDepartmentID = 13)) END '
      #9#9#9'AS LoadTaskHoursSWO'
      ''
      #9#9#9',CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 1)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Custom_Hours_Total_Act, 0) / (SELEC' +
        'T ProductivityPercent FROM dbo.Manuf_Task_Department WHERE (Task' +
        'DepartmentID = 1)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 2)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Door_Hours_Total_Act, 0) / (SELECT ' +
        'ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_Task' +
        '_Department_10 WHERE (TaskDepartmentID = 2)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 4)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_FF_Hours_Total_Act, 0) / (SELECT Pr' +
        'oductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_Task_D' +
        'epartment_8 WHERE (TaskDepartmentID = 4)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 5)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Final_Hours_Total_Act, 0) / (SELECT' +
        ' ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_Tas' +
        'k_Department_7 WHERE (TaskDepartmentID = 5))END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 6)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Finishing_Hours_Total_Act, 0) / (SE' +
        'LECT ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf' +
        '_Task_Department_6 WHERE (TaskDepartmentID = 6)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 8)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Milling_Hours_Total_Act, 0) / (SELE' +
        'CT ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_T' +
        'ask_Department_5 WHERE (TaskDepartmentID = 8)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 9)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Molding_Hours_Total_Act, 0) / (SELE' +
        'CT ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_T' +
        'ask_Department_4 WHERE (TaskDepartmentID = 9)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 10)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Nailing_Hours_Total_Act, 0) / (SELE' +
        'CT ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_T' +
        'ask_Department_3 WHERE (TaskDepartmentID = 10)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 11)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Storage_Hours_Total_Act, 0) / (SELE' +
        'CT ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_T' +
        'ask_Department_2 WHERE (TaskDepartmentID = 11)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 13)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Sanding_Hours_Total_Act, 0) / (SELE' +
        'CT ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_T' +
        'ask_Department_1 WHERE (TaskDepartmentID = 13)) END '
      #9#9#9'AS LoadTaskHoursAct'
      ''
      #9#9#9',CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 1)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Custom_Hours_Total_Est, 0) / (SELEC' +
        'T ProductivityPercent FROM dbo.Manuf_Task_Department WHERE (Task' +
        'DepartmentID = 1)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 2)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Door_Hours_Total_Est, 0) / (SELECT ' +
        'ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_Task' +
        '_Department_10 WHERE (TaskDepartmentID = 2)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 4)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_FF_Hours_Total_Est, 0) / (SELECT Pr' +
        'oductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_Task_D' +
        'epartment_8 WHERE (TaskDepartmentID = 4)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 5)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Final_Hours_Total_Est, 0) / (SELECT' +
        ' ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_Tas' +
        'k_Department_7 WHERE (TaskDepartmentID = 5))END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 6)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Finishing_Hours_Total_Est, 0) / (SE' +
        'LECT ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf' +
        '_Task_Department_6 WHERE (TaskDepartmentID = 6)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 8)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Milling_Hours_Total_Est, 0) / (SELE' +
        'CT ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_T' +
        'ask_Department_5 WHERE (TaskDepartmentID = 8)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 9)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Molding_Hours_Total_Est, 0) / (SELE' +
        'CT ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_T' +
        'ask_Department_4 WHERE (TaskDepartmentID = 9)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 10)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Nailing_Hours_Total_Est, 0) / (SELE' +
        'CT ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_T' +
        'ask_Department_3 WHERE (TaskDepartmentID = 10)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 11)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Storage_Hours_Total_Est, 0) / (SELE' +
        'CT ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_T' +
        'ask_Department_2 WHERE (TaskDepartmentID = 11)) END '
      #9#9#9'+ CASE '
      
        #9#9#9#9'WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_Departm' +
        'ent WHERE (TaskDepartmentID = 13)) = 0 THEN 0'
      
        #9#9#9#9'ELSE ISNULL(MBL.Baseline_Sanding_Hours_Total_Est, 0) / (SELE' +
        'CT ProductivityPercent FROM dbo.Manuf_Task_Department AS Manuf_T' +
        'ask_Department_1 WHERE (TaskDepartmentID = 13)) END '
      #9#9#9'AS LoadTaskHoursEst'
      #9#9'FROM '
      #9#9#9'(SELECT JD.Mfg_Start'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'1'#39' AND I.FinalTaskPo' +
        'stDate IS NOT NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ.' +
        'TotalQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseli' +
        'ne_Custom_Hours_Total_Act'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'1'#39' AND I.FinalTaskPo' +
        'stDate IS NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ.Tota' +
        'lQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_C' +
        'ustom_Hours_Total_Est'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'2'#39' AND I.FinalTaskPo' +
        'stDate IS NOT NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ.' +
        'TotalQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseli' +
        'ne_Door_Hours_Total_Act'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'2'#39' AND I.FinalTaskPo' +
        'stDate IS NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ.Tota' +
        'lQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_D' +
        'oor_Hours_Total_Est'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'3'#39' AND I.FinalTaskPo' +
        'stDate IS NOT NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ.' +
        'TotalQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseli' +
        'ne_Eng_Hours_Total_Act'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'3'#39' AND I.FinalTaskPo' +
        'stDate IS NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ.Tota' +
        'lQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_E' +
        'ng_Hours_Total_Est'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'4'#39' AND I.FinalTaskPo' +
        'stDate IS NOT NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ.' +
        'TotalQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseli' +
        'ne_FF_Hours_Total_Act'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'4'#39' AND I.FinalTaskPo' +
        'stDate IS NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ.Tota' +
        'lQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_F' +
        'F_Hours_Total_Est'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'5'#39' AND I.FinalTaskPo' +
        'stDate IS NOT NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ.' +
        'TotalQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseli' +
        'ne_Final_Hours_Total_Act'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'5'#39' AND I.FinalTaskPo' +
        'stDate IS NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ.Tota' +
        'lQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_F' +
        'inal_Hours_Total_Est'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'6'#39' AND I.FinalTaskPo' +
        'stDate IS NOT NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ.' +
        'TotalQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseli' +
        'ne_Finishing_Hours_Total_Act'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'6'#39' AND I.FinalTaskPo' +
        'stDate IS NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ.Tota' +
        'lQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_F' +
        'inishing_Hours_Total_Est'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'8'#39' AND I.FinalTaskPo' +
        'stDate IS NOT NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ.' +
        'TotalQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseli' +
        'ne_Milling_Hours_Total_Act'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'8'#39' AND I.FinalTaskPo' +
        'stDate IS NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ.Tota' +
        'lQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_M' +
        'illing_Hours_Total_Est'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'9'#39' AND I.FinalTaskPo' +
        'stDate IS NOT NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ.' +
        'TotalQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseli' +
        'ne_Molding_Hours_Total_Act'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'9'#39' AND I.FinalTaskPo' +
        'stDate IS NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ.Tota' +
        'lQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_M' +
        'olding_Hours_Total_Est'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'10'#39' AND I.FinalTaskP' +
        'ostDate IS NOT NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ' +
        '.TotalQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Basel' +
        'ine_Nailing_Hours_Total_Act'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'10'#39' AND I.FinalTaskP' +
        'ostDate IS NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ.Tot' +
        'alQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_' +
        'Nailing_Hours_Total_Est'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'11'#39' AND I.FinalTaskP' +
        'ostDate IS NOT NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ' +
        '.TotalQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Basel' +
        'ine_Storage_Hours_Total_Act'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'11'#39' AND I.FinalTaskP' +
        'ostDate IS NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ.Tot' +
        'alQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_' +
        'Storage_Hours_Total_Est'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'13'#39' AND I.FinalTaskP' +
        'ostDate IS NOT NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ' +
        '.TotalQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Basel' +
        'ine_Sanding_Hours_Total_Act'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'13'#39' AND I.FinalTaskP' +
        'ostDate IS NULL AND JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN (MTQ.Tot' +
        'alQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_' +
        'Sanding_Hours_Total_Est'
      #9#9#9
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'1'#39'  AND JD.JobNum IN' +
        ' ('#39'888'#39','#39'999'#39') THEN (MTQ.TotalQty / NULLIF(MRL.Baseline_UnitsPer' +
        'Hour, 0)) END)) AS Baseline_Custom_Hours_TotalSWO'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'2'#39'  AND JD.JobNum IN' +
        ' ('#39'888'#39','#39'999'#39') THEN (MTQ.TotalQty / NULLIF(MRL.Baseline_UnitsPer' +
        'Hour, 0)) END)) AS Baseline_Door_Hours_TotalSWO'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'3'#39'  AND JD.JobNum IN' +
        ' ('#39'888'#39','#39'999'#39') THEN (MTQ.TotalQty / NULLIF(MRL.Baseline_UnitsPer' +
        'Hour, 0)) END)) AS Baseline_Eng_Hours_TotalSWO'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'4'#39'  AND JD.JobNum IN' +
        ' ('#39'888'#39','#39'999'#39') THEN (MTQ.TotalQty / NULLIF(MRL.Baseline_UnitsPer' +
        'Hour, 0)) END)) AS Baseline_FF_Hours_TotalSWO'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'5'#39'  AND JD.JobNum IN' +
        ' ('#39'888'#39','#39'999'#39') THEN (MTQ.TotalQty / NULLIF(MRL.Baseline_UnitsPer' +
        'Hour, 0)) END)) AS Baseline_Final_Hours_TotalSWO'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'6'#39'  AND JD.JobNum IN' +
        ' ('#39'888'#39','#39'999'#39') THEN (MTQ.TotalQty / NULLIF(MRL.Baseline_UnitsPer' +
        'Hour, 0)) END)) AS Baseline_Finishing_Hours_TotalSWO'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'8'#39'  AND JD.JobNum IN' +
        ' ('#39'888'#39','#39'999'#39') THEN (MTQ.TotalQty / NULLIF(MRL.Baseline_UnitsPer' +
        'Hour, 0)) END)) AS Baseline_Milling_Hours_TotalSWO'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'9'#39'  AND JD.JobNum IN' +
        ' ('#39'888'#39','#39'999'#39') THEN (MTQ.TotalQty / NULLIF(MRL.Baseline_UnitsPer' +
        'Hour, 0)) END)) AS Baseline_Molding_Hours_TotalSWO'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'10'#39' AND JD.JobNum IN' +
        ' ('#39'888'#39','#39'999'#39') THEN (MTQ.TotalQty / NULLIF(MRL.Baseline_UnitsPer' +
        'Hour, 0)) END)) AS Baseline_Nailing_Hours_TotalSWO'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'11'#39' AND JD.JobNum IN' +
        ' ('#39'888'#39','#39'999'#39') THEN (MTQ.TotalQty / NULLIF(MRL.Baseline_UnitsPer' +
        'Hour, 0)) END)) AS Baseline_Storage_Hours_TotalSWO'
      
        #9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'13'#39' AND JD.JobNum IN' +
        ' ('#39'888'#39','#39'999'#39') THEN (MTQ.TotalQty / NULLIF(MRL.Baseline_UnitsPer' +
        'Hour, 0)) END)) AS Baseline_Sanding_Hours_TotalSWO'
      #9#9#9'FROM dbo.Manuf_Task_Department AS MTD'
      
        #9#9#9#9'INNER JOIN dbo.Manuf_Reference_Labor AS MRL ON MTD.TaskDepar' +
        'tmentID = MRL.TaskDepartmentID'
      
        #9#9#9#9'INNER JOIN dbo.Manuf_Task_Quantities AS MTQ ON MRL.LaborID =' +
        ' MTQ.Task_ID'
      
        #9#9#9#9'INNER JOIN (SELECT ID, JobNum, Mfg_Start FROM PCJobData WHER' +
        'E JobNum NOT IN ('#39'888'#39','#39'999'#39')) JD ON JD.ID = MTQ.JobID '
      #9#9#9#9'INNER JOIN _MfgJobInfo I ON I.JobID = MTQ.JobID'
      
        #9#9#9#9'LEFT OUTER JOIN dbo._MfgTasksQty_Estimate AS EST ON EST.Manu' +
        'fID = MTQ.ManufID'
      
        #9#9#9'GROUP BY JD.Mfg_Start) MBL) LD ON CONVERT(VARCHAR(10),LD.Mfg_' +
        'Start,120) = CONVERT(VARCHAR(10),C.CalendarDays,120)'
      ''
      #9#9'LEFT OUTER JOIN '
      
        #9#9#9'(SELECT CONVERT(VARCHAR(10),CM.TaskCompleteDate,120) AS TaskC' +
        'ompleteDate'
      
        #9#9#9#9',SUM(CASE WHEN JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN CM.ProdBa' +
        'selineHrs END) AS CompletedLoad'
      
        #9#9#9#9',SUM(CASE WHEN JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') THEN CM.Differ' +
        'ence / MRL.Baseline_UnitsPerHour / MTD.ProductivityPercent END) ' +
        'AS CompletedLoadAdjusted'
      
        #9#9#9#9',SUM(CASE WHEN JD.JobNum IN ('#39'888'#39','#39'999'#39') THEN CM.ProdBaseli' +
        'neHrs END)  AS CompletedLoadSWO'
      
        #9#9#9#9',SUM(CASE WHEN JD.JobNum IN ('#39'888'#39','#39'999'#39') THEN CM.Difference' +
        ' / MRL.Baseline_UnitsPerHour / MTD.ProductivityPercent END)  AS ' +
        'CompletedLoadAdjustedSWO '
      #9#9#9'FROM dbo.ChangeLog_MfgQuantities AS CM'
      
        #9#9#9#9'INNER JOIN dbo.Manuf_Reference_Labor AS MRL ON MRL.LaborID =' +
        ' CM.LaborID AND MRL.Sort_Dept <> '#39'01 - Engineering'#39
      
        #9#9#9#9'INNER JOIN (SELECT ID, JobNum, Mfg_Start FROM PCJobData) AS ' +
        'JD ON JD.ID = CM.JobID'
      
        #9#9#9#9'INNER JOIN dbo.Manuf_Task_Department AS MTD ON MTD.TaskDepar' +
        'tmentID = MRL.TaskDepartmentID'
      
        #9#9#9'WHERE CONVERT(VARCHAR(10),CM.TaskCompleteDate,120) BETWEEN CO' +
        'NVERT(VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDA' +
        'TE,120) '
      
        #9#9#9'GROUP BY CONVERT(VARCHAR(10),CM.TaskCompleteDate,120)) CP ON ' +
        'CONVERT(VARCHAR(10),CP.TaskCompleteDate,120) = CONVERT(VARCHAR(1' +
        '0),C.CalendarDays,120)'
      ''
      #9#9'LEFT OUTER JOIN '
      #9#9#9'(SELECT E.Mfg_Start'
      #9#9#9#9',SUM(E.Finalized) AS Finalized'
      #9#9#9#9',SUM(E.LoadTaskHours) AS LoadTaskHours'
      #9#9#9#9',SUM(E.CalcLoadTaskHours) AS CalcLoadTaskHours'
      #9#9#9' FROM '
      #9#9#9#9'(SELECT JD.Mfg_Start'
      #9#9#9#9#9',CASE '
      
        #9#9#9#9#9#9'WHEN JD.Finalized_Sales IS NOT NULL THEN Finalized_Sales_A' +
        'mount'
      #9#9#9#9#9#9'WHEN JD.pd_POApproval IS NOT NULL THEN pd_POAmount'
      #9#9#9#9#9#9'ELSE JD.Target_Finalized_Amount'
      #9#9#9#9#9' END AS Finalized'
      ''
      #9#9#9#9#9',CASE WHEN JD.Part LIKE '#39'%CC%'#39' THEN 0 ELSE '
      #9#9#9#9#9' CASE '
      #9#9#9#9#9#9'WHEN '
      
        #9#9#9#9#9#9'  CASE WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Tas' +
        'k_Department WHERE (TaskDepartmentID = 1)) = 0 THEN 0 ELSE ISNUL' +
        'L(MBL.Baseline_Custom_Hours_Total, 0) / (SELECT ProductivityPerc' +
        'ent FROM dbo.Manuf_Task_Department WHERE (TaskDepartmentID = 1))' +
        ' END '
      
        #9#9#9#9#9#9'+ CASE WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Tas' +
        'k_Department WHERE (TaskDepartmentID = 2)) = 0 THEN 0 ELSE ISNUL' +
        'L(MBL.Baseline_Door_Hours_Total, 0) / (SELECT ProductivityPercen' +
        't FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_10  WH' +
        'ERE (TaskDepartmentID = 2)) END '
      
        #9#9#9#9#9#9'+ CASE WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Tas' +
        'k_Department WHERE (TaskDepartmentID = 4)) = 0 THEN 0 ELSE ISNUL' +
        'L(MBL.Baseline_FF_Hours_Total, 0) / (SELECT ProductivityPercent ' +
        'FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_8 WHERE ' +
        '(TaskDepartmentID = 4)) END '
      
        #9#9#9#9#9#9'+ CASE WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Tas' +
        'k_Department WHERE (TaskDepartmentID = 5)) = 0 THEN 0 ELSE ISNUL' +
        'L(MBL.Baseline_Final_Hours_Total, 0) / (SELECT ProductivityPerce' +
        'nt FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_7 WHE' +
        'RE (TaskDepartmentID = 5)) END '
      
        #9#9#9#9#9#9'+ CASE WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Tas' +
        'k_Department WHERE (TaskDepartmentID = 6)) = 0 THEN 0 ELSE ISNUL' +
        'L(MBL.Baseline_Finishing_Hours_Total, 0) / (SELECT ProductivityP' +
        'ercent FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_6' +
        ' WHERE (TaskDepartmentID = 6)) END '
      
        #9#9#9#9#9#9'+ CASE WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Tas' +
        'k_Department WHERE (TaskDepartmentID = 8)) = 0 THEN 0 ELSE ISNUL' +
        'L(MBL.Baseline_Milling_Hours_Total, 0) / (SELECT ProductivityPer' +
        'cent FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_5 W' +
        'HERE (TaskDepartmentID = 8)) END '
      
        #9#9#9#9#9#9'+ CASE WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Tas' +
        'k_Department WHERE (TaskDepartmentID = 9)) = 0 THEN 0 ELSE ISNUL' +
        'L(MBL.Baseline_Molding_Hours_Total, 0) / (SELECT ProductivityPer' +
        'cent FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_4 W' +
        'HERE (TaskDepartmentID = 9)) END '
      
        #9#9#9#9#9#9'+ CASE WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Tas' +
        'k_Department WHERE (TaskDepartmentID = 10)) = 0 THEN 0 ELSE ISNU' +
        'LL(MBL.Baseline_Nailing_Hours_Total, 0) / (SELECT ProductivityPe' +
        'rcent FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_3 ' +
        'WHERE (TaskDepartmentID = 10)) END '
      
        #9#9#9#9#9#9'+ CASE WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Tas' +
        'k_Department WHERE (TaskDepartmentID = 11)) = 0 THEN 0 ELSE ISNU' +
        'LL(MBL.Baseline_Storage_Hours_Total, 0) / (SELECT ProductivityPe' +
        'rcent FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_2 ' +
        'WHERE (TaskDepartmentID = 11)) END '
      
        #9#9#9#9#9#9'+ CASE WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Tas' +
        'k_Department WHERE (TaskDepartmentID = 13)) = 0 THEN 0 ELSE ISNU' +
        'LL(MBL.Baseline_Sanding_Hours_Total, 0) / (SELECT ProductivityPe' +
        'rcent FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_1 ' +
        'WHERE (TaskDepartmentID = 13)) END '
      #9#9#9#9#9#9#9'<> 0 THEN '
      
        #9#9#9#9#9#9'CASE WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Task_' +
        'Department WHERE (TaskDepartmentID = 1)) = 0 THEN 0 ELSE ISNULL(' +
        'MBL.Baseline_Custom_Hours_Total, 0) / (SELECT ProductivityPercen' +
        't FROM dbo.Manuf_Task_Department WHERE (TaskDepartmentID = 1)) E' +
        'ND '
      
        #9#9#9#9#9#9'+ CASE WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Tas' +
        'k_Department WHERE (TaskDepartmentID = 2)) = 0 THEN 0 ELSE ISNUL' +
        'L(MBL.Baseline_Door_Hours_Total, 0) / (SELECT ProductivityPercen' +
        't FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_10 WHE' +
        'RE (TaskDepartmentID = 2)) END '
      
        #9#9#9#9#9#9'+ CASE WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Tas' +
        'k_Department WHERE (TaskDepartmentID = 4) ) = 0 THEN 0 ELSE ISNU' +
        'LL(MBL.Baseline_FF_Hours_Total, 0) / (SELECT ProductivityPercent' +
        ' FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_8 WHERE' +
        ' (TaskDepartmentID = 4)) END '
      
        #9#9#9#9#9#9'+ CASE WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Tas' +
        'k_Department WHERE (TaskDepartmentID = 5) ) = 0 THEN 0 ELSE ISNU' +
        'LL(MBL.Baseline_Final_Hours_Total, 0) / (SELECT ProductivityPerc' +
        'ent FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_7 WH' +
        'ERE (TaskDepartmentID = 5)) END '
      
        #9#9#9#9#9#9'+ CASE WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Tas' +
        'k_Department WHERE (TaskDepartmentID = 6) ) = 0 THEN 0 ELSE ISNU' +
        'LL(MBL.Baseline_Finishing_Hours_Total, 0) / (SELECT Productivity' +
        'Percent FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_' +
        '6 WHERE (TaskDepartmentID = 6)) END '
      
        #9#9#9#9#9#9'+ CASE WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Tas' +
        'k_Department WHERE (TaskDepartmentID = 8)) = 0 THEN 0 ELSE ISNUL' +
        'L(MBL.Baseline_Milling_Hours_Total, 0) / (SELECT ProductivityPer' +
        'cent FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_5 W' +
        'HERE (TaskDepartmentID = 8)) END '
      
        #9#9#9#9#9#9'+ CASE WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Tas' +
        'k_Department WHERE (TaskDepartmentID = 9)) = 0 THEN 0 ELSE ISNUL' +
        'L(MBL.Baseline_Molding_Hours_Total, 0) / (SELECT ProductivityPer' +
        'cent FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_4 W' +
        'HERE (TaskDepartmentID = 9)) END '
      
        #9#9#9#9#9#9'+ CASE WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Tas' +
        'k_Department WHERE (TaskDepartmentID = 10)) = 0 THEN 0 ELSE ISNU' +
        'LL(MBL.Baseline_Nailing_Hours_Total, 0) / (SELECT ProductivityPe' +
        'rcent FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_3 ' +
        'WHERE (TaskDepartmentID = 10)) END '
      
        #9#9#9#9#9#9'+ CASE WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Tas' +
        'k_Department WHERE (TaskDepartmentID = 11)) = 0 THEN 0 ELSE ISNU' +
        'LL(MBL.Baseline_Storage_Hours_Total, 0) / (SELECT ProductivityPe' +
        'rcent FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_2 ' +
        'WHERE (TaskDepartmentID = 11)) END '
      
        #9#9#9#9#9#9'+ CASE WHEN (SELECT ProductivityPercent FROM dbo.Manuf_Tas' +
        'k_Department WHERE (TaskDepartmentID = 13)) = 0 THEN 0 ELSE ISNU' +
        'LL(MBL.Baseline_Sanding_Hours_Total, 0) / (SELECT ProductivityPe' +
        'rcent FROM dbo.Manuf_Task_Department AS Manuf_Task_Department_1 ' +
        'WHERE (TaskDepartmentID = 13))'
      #9#9#9#9#9#9'END'
      ''
      
        #9#9#9#9#9#9'WHEN CASE WHEN JD.Finalized_Sales IS NOT NULL THEN Finaliz' +
        'ed_Sales_Amount'
      
        #9#9#9#9#9#9#9#9' WHEN JD.pd_POApproval IS NOT NULL THEN pd_POAmount ELSE' +
        ' JD.Target_Finalized_Amount END IS NOT NULL AND ISNULL(JD.LF_Siz' +
        'e_Final,0) <> 0 '
      
        #9#9#9#9#9#9#9'THEN EH.RLFIntercept +(EH.RLFLFCoefficient * JD.LF_Size_F' +
        'inal) + (EH.RLFRevenueCoefficient * CASE '
      
        #9#9#9#9#9#9#9#9' WHEN JD.Finalized_Sales IS NOT NULL THEN Finalized_Sale' +
        's_Amount'
      #9#9#9#9#9#9#9#9' WHEN JD.pd_POApproval IS NOT NULL THEN pd_POAmount'
      #9#9#9#9#9#9#9'ELSE JD.Target_Finalized_Amount END)'
      #9#9#9#9#9#9'WHEN '
      
        #9#9#9#9#9#9#9'CASE WHEN JD.Finalized_Sales IS NOT NULL THEN Finalized_S' +
        'ales_Amount'
      #9#9#9#9#9#9#9#9'WHEN JD.pd_POApproval IS NOT NULL THEN pd_POAmount'
      
        #9#9#9#9#9#9#9#9'ELSE JD.Target_Finalized_Amount END IS NOT NULL AND ISNU' +
        'LL(JD.LF_Size_Final,0) = 0 THEN EH.Intercept + (EH.RevenueCoeffi' +
        'cient * CASE '
      
        #9#9#9#9#9#9'WHEN JD.Finalized_Sales IS NOT NULL THEN Finalized_Sales_A' +
        'mount'
      #9#9#9#9#9#9'WHEN JD.pd_POApproval IS NOT NULL THEN pd_POAmount'
      #9#9#9#9#9#9'ELSE JD.Target_Finalized_Amount'
      #9#9#9#9#9' END) '
      #9#9#9#9#9' ELSE NULL'
      #9#9#9#9#9' END END AS LoadTaskHours'
      ''
      #9#9#9#9',CASE'
      
        #9#9#9#9#9#9'WHEN CASE WHEN JD.Finalized_Sales IS NOT NULL THEN Finaliz' +
        'ed_Sales_Amount'
      
        #9#9#9#9#9#9#9#9' WHEN JD.pd_POApproval IS NOT NULL THEN pd_POAmount ELSE' +
        ' JD.Target_Finalized_Amount END IS NOT NULL AND ISNULL(JD.LF_Siz' +
        'e_Final,0) <> 0 '
      
        #9#9#9#9#9#9#9'THEN EH.RLFIntercept +(EH.RLFLFCoefficient * JD.LF_Size_F' +
        'inal) + (EH.RLFRevenueCoefficient * CASE '
      
        #9#9#9#9#9#9#9#9' WHEN JD.Finalized_Sales IS NOT NULL THEN Finalized_Sale' +
        's_Amount'
      #9#9#9#9#9#9#9#9' WHEN JD.pd_POApproval IS NOT NULL THEN pd_POAmount'
      #9#9#9#9#9#9#9'ELSE JD.Target_Finalized_Amount END)'
      #9#9#9#9#9#9'WHEN '
      
        #9#9#9#9#9#9#9'CASE WHEN JD.Finalized_Sales IS NOT NULL THEN Finalized_S' +
        'ales_Amount'
      #9#9#9#9#9#9#9#9'WHEN JD.pd_POApproval IS NOT NULL THEN pd_POAmount'
      
        #9#9#9#9#9#9#9#9'ELSE JD.Target_Finalized_Amount END IS NOT NULL AND ISNU' +
        'LL(JD.LF_Size_Final,0) = 0 THEN EH.Intercept + (EH.RevenueCoeffi' +
        'cient * CASE '
      
        #9#9#9#9#9#9'WHEN JD.Finalized_Sales IS NOT NULL THEN Finalized_Sales_A' +
        'mount'
      #9#9#9#9#9#9'WHEN JD.pd_POApproval IS NOT NULL THEN pd_POAmount'
      #9#9#9#9#9#9'ELSE JD.Target_Finalized_Amount'
      #9#9#9#9#9' END) '
      #9#9#9#9#9' ELSE NULL'
      #9#9#9#9#9' END AS CalcLoadTaskHours'
      ''
      #9#9#9#9'FROM dbo.PCJobData AS JD'
      #9#9#9#9#9'LEFT OUTER JOIN ('
      #9#9#9#9#9#9'SELECT TOP (100) PERCENT MTQ.JobID'
      
        #9#9#9#9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID =  '#39'1'#39' THEN (MTQ.Tot' +
        'alQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_' +
        'Custom_Hours_Total'
      
        #9#9#9#9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID =  '#39'2'#39' THEN (MTQ.Tot' +
        'alQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_' +
        'Door_Hours_Total'
      
        #9#9#9#9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID =  '#39'3'#39' THEN (MTQ.Tot' +
        'alQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_' +
        'Eng_Hours_Total'
      
        #9#9#9#9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID =  '#39'4'#39' THEN (MTQ.Tot' +
        'alQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_' +
        'FF_Hours_Total'
      
        #9#9#9#9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID =  '#39'5'#39' THEN (MTQ.Tot' +
        'alQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_' +
        'Final_Hours_Total'
      
        #9#9#9#9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID =  '#39'6'#39' THEN (MTQ.Tot' +
        'alQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_' +
        'Finishing_Hours_Total'
      
        #9#9#9#9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID =  '#39'8'#39' THEN (MTQ.Tot' +
        'alQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_' +
        'Milling_Hours_Total'
      
        #9#9#9#9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID =  '#39'9'#39' THEN (MTQ.Tot' +
        'alQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_' +
        'Molding_Hours_Total'
      
        #9#9#9#9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'10'#39' THEN (MTQ.Tot' +
        'alQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_' +
        'Nailing_Hours_Total'
      
        #9#9#9#9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'11'#39' THEN (MTQ.Tot' +
        'alQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_' +
        'Storage_Hours_Total'
      
        #9#9#9#9#9#9#9',SUM((CASE WHEN MTD.TaskDepartmentID = '#39'13'#39' THEN (MTQ.Tot' +
        'alQty / NULLIF(MRL.Baseline_UnitsPerHour, 0)) END)) AS Baseline_' +
        'Sanding_Hours_Total'
      
        #9#9#9#9#9#9#9',SUM(MTQ.TotalQty / NULLIF(MRL.Baseline_UnitsPerHour, 0))' +
        ' AS Baseline_Mfg_Hours_Total'
      
        #9#9#9#9#9#9#9',SUM(EST.TotalQty / NULLIF(MRL.Baseline_UnitsPerHour, 0))' +
        ' AS Estimated_Mfg_Hours_Total'
      
        #9#9#9#9#9#9#9',SUM(MTQ.RemainingQty / NULLIF(MRL.Baseline_UnitsPerHour,' +
        ' 0)) AS Baseline_Mfg_Hours_Remaining'
      #9#9#9#9#9#9'FROM dbo.Manuf_Task_Department AS MTD'
      
        #9#9#9#9#9#9'INNER JOIN dbo.Manuf_Reference_Labor AS MRL ON MTD.TaskDep' +
        'artmentID = MRL.TaskDepartmentID'
      
        #9#9#9#9#9#9'INNER JOIN dbo.Manuf_Task_Quantities AS MTQ ON MRL.LaborID' +
        ' = MTQ.Task_ID'
      
        #9#9#9#9#9#9'LEFT OUTER JOIN dbo._MfgTasksQty_Estimate AS EST ON EST.Ma' +
        'nufID = MTQ.ManufID'
      #9#9#9#9#9#9'GROUP BY MTQ.JobID'
      #9#9#9#9#9#9') AS MBL ON JD.ID = MBL.JobID'
      
        #9#9#9#9'LEFT OUTER JOIN dbo.EstimateHelper AS EH ON EH.[Year] = YEAR' +
        '(JD.Mfg_Start) AND EH.JobType = CASE WHEN JD.Sales_Initial = '#39'PD' +
        #39' THEN '#39'Production'#39' ELSE '#39'Custom'#39' END'
      
        #9#9#9#9'WHERE JD.JobNum NOT IN ('#39'888'#39','#39'999'#39') AND JD.Mfg_Start BETWEE' +
        'N @STARTDATE AND @ENDDATE'
      #9#9#9#9') E'
      #9#9#9'GROUP BY E.Mfg_Start'#9#9
      #9
      
        #9#9#9') H ON CONVERT(VARCHAR(10),H.Mfg_Start,120) = CONVERT(VARCHAR' +
        '(10),C.CalendarDays,120)'
      #9'WHERE C.CalendarDays BETWEEN @STARTDATE AND @ENDDATE'
      #9#9'AND C.OfficeWorkdays = '#39'Workday'#39') R')
    Left = 456
    Top = 216
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45985d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 46022d
      end>
  end
  object dsGraph: TDataSource
    DataSet = qryReport
    Left = 456
    Top = 288
  end
  object qryStartEndDates: TFDQuery
    Connection = dmMFGLoadedvsCompletedTaskHoursReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @TENDAYPAST DATETIME = DATEADD(dd,-20,GETDATE())'
      'DECLARE @TODAY DATETIME = DATEADD(dd,0,GETDATE())'
      ''
      'SELECT @TENDAYPAST = CalendarDays'
      'FROM Calendar'
      'WHERE CalendarDays <= @TODAY'
      #9'AND OfficeWorkdays = '#39'Workday'#39
      'ORDER BY CalendarDays DESC'
      'OFFSET 10 ROWS FETCH NEXT 1 ROWS ONLY;'
      ''
      'DECLARE @TENDAYFUTURE DATETIME = DATEADD(wk,+10,GETDATE())'
      ''
      'SELECT @TENDAYPAST = CalendarDays'
      'FROM Calendar'
      'WHERE CalendarDays <= @TODAY'
      #9'AND OfficeWorkdays = '#39'Workday'#39
      'ORDER BY CalendarDays DESC'
      'OFFSET 10 ROWS FETCH NEXT 1 ROWS ONLY;'
      ''
      
        'SELECT CONVERT(VARCHAR(10),DATEADD(DAY,-(DATEPART(WEEKDAY,@TENDA' +
        'YPAST)-1),@TENDAYPAST),101) AS StartDate'
      
        #9',CONVERT(VARCHAR(10),DATEADD(DAY,7-DATEPART(WEEKDAY,GETDATE()),' +
        '@TENDAYFUTURE),101) AS EndDate')
    Left = 204
    Top = 201
  end
  object qryMemory: TdxMemData
    Indexes = <>
    SortOptions = []
    Left = 196
    Top = 337
  end
end
