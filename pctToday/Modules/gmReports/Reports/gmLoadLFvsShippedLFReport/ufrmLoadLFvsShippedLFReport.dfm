inherited frmLoadLFvsShippedLFReport: TfrmLoadLFvsShippedLFReport
  Left = 2225
  Top = 60
  Caption = 'Loaded FL vs Shipped LF Report'
  Position = poMainFormCenter
  TextHeight = 13
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 658
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 626
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 391
      Height = 39
      Align = alLeft
      ButtonHeight = 39
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmLoadLFvsShippedLFReport.imgList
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
  object cxTabControl1: TcxTabControl [2]
    Left = 0
    Top = 41
    Width = 658
    Height = 24
    Align = alTop
    TabOrder = 2
    Properties.CustomButtons.Buttons = <>
    Properties.TabIndex = 0
    Properties.Tabs.Strings = (
      'Date Range - By Week'
      'Date Range - By Month'
      'Date Range - By Quarter'
      'Date Range - By Year')
    OnChange = cxTabControl1Change
    ExplicitWidth = 626
    ClientRectBottom = 24
    ClientRectLeft = 4
    ClientRectRight = 654
    ClientRectTop = 24
  end
  object grdReport: TcxGrid [3]
    Left = 0
    Top = 65
    Width = 658
    Height = 274
    Align = alClient
    TabOrder = 3
    LookAndFeel.Kind = lfUltraFlat
    LookAndFeel.NativeStyle = False
    LookAndFeel.ScrollbarMode = sbmClassic
    LookAndFeel.SkinName = ''
    ExplicitWidth = 626
    ExplicitHeight = 717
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
          Column = tvReportCalendarDays
        end
        item
          Format = ',0.0;(,0.0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportMfgWorkHours
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportLoadedLF
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportShippedLF
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportLoadedShippedDiff
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvReportCalendarDays
        end
        item
          Format = ',0.0;(,0.0)'
          Kind = skSum
          Column = tvReportMfgWorkHours
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvReportLoadedLF
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvReportShippedLF
        end
        item
          Format = ',0;(,0)'
          Kind = skSum
          Column = tvReportLoadedShippedDiff
        end>
      DataController.Summary.Options = [soNullIgnore]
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
      Styles.ContentOdd = dmLoadLFvsShippedLFReport.styOddRow
      Styles.OnGetContentStyle = tvReportStylesGetContentStyle
      OnCustomDrawColumnHeader = grdSalesByQuarterCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvReportCustomDrawGroupCell
      object tvReportCalendarDays: TcxGridDBColumn
        Caption = 'Date'
        DataBinding.FieldName = 'CalendarDays'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        FooterAlignmentHorz = taCenter
        GroupIndex = 0
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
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
      object tvReportLoadedLF: TcxGridDBColumn
        Caption = 'MFG Loaded LF'
        DataBinding.FieldName = 'LoadedLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvReportShippedLF: TcxGridDBColumn
        Caption = 'Shipped LF'
        DataBinding.FieldName = 'ShippedLF'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvReportLoadedShippedDiff: TcxGridDBColumn
        Caption = 'Loaded LF - Shipped LF'
        DataBinding.ValueType = 'Float'
        DataBinding.Expression = #1'[MFG Loaded LF]-[Shipped LF]'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0;(,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvReportCumulativeAmount2: TcxGridDBColumn
        Caption = 'Cumulative Total'
        DataBinding.FieldName = 'CumulativeTotal'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.0;-,0.0'
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvReportWeekOffSet: TcxGridDBColumn
        DataBinding.FieldName = 'WeekOffset'
        Visible = False
        VisibleForCustomization = False
      end
    end
    object lvReport: TcxGridLevel
      GridView = tvReport
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 322
    Top = 144
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 352
    Top = 144
  end
  inherited tmrCheckUpdate: TTimer
    Left = 292
    Top = 144
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 204
    Top = 144
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 263
    Top = 144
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
    Left = 232
    Top = 214
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 233
    Top = 144
  end
  object dsReport: TDataSource
    DataSet = qryReport
    Left = 360
    Top = 288
  end
  object qryReport: TFDQuery
    AfterOpen = qryReportAfterOpen
    Connection = dmLoadLFvsShippedLFReport.conMPCS
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      ''
      'SELECT '
      #9'C.WeekDays'
      #9',C.CalendarDays'
      #9',C.MfgWorkHours'
      
        #9',CASE WHEN C.CalendarDays <= GETDATE() THEN JDS.ShippedLF ELSE ' +
        'JDF.FutureLF END AS ShippedLF'
      #9',JDL.LoadedLF'
      
        #9',JDL.LoadedLF - (CASE WHEN C.CalendarDays <= GETDATE() THEN JDS' +
        '.ShippedLF ELSE JDF.FutureLF END) AS LoadedShippedDiff'
      #9',JDF.FutureLF'
      #9',SUM(CASE '
      
        #9#9'WHEN CAST(C.CalendarDays AS DATE) > CAST(GETDATE() AS DATE) TH' +
        'EN (JDL.LoadedLF - (CASE WHEN C.CalendarDays <= GETDATE() THEN J' +
        'DS.ShippedLF ELSE JDF.FutureLF END)) ELSE 0 END) '
      
        #9#9'OVER (ORDER BY C.CalendarDays ROWS BETWEEN UNBOUNDED PRECEDING' +
        ' AND CURRENT ROW) AS CumulativeTotal'
      'FROM Calendar C'
      #9'LEFT OUTER JOIN '
      
        #9#9'(SELECT Shipped, SUM(LF_Size_Final) AS ShippedLF FROM PCJobDat' +
        'a GROUP BY Shipped) JDS ON CAST(JDS.Shipped AS DATE) = CAST(C.Ca' +
        'lendarDays AS DATE)  '
      #9'LEFT OUTER JOIN '
      
        #9#9'(SELECT Mfg_Start, SUM(LF_Size_Final) AS LoadedLF FROM PCJobDa' +
        'ta GROUP BY Mfg_Start) JDL ON CAST(JDL.Mfg_Start AS DATE) = CAST' +
        '(C.CalendarDays AS DATE)  '
      #9'LEFT OUTER JOIN '
      
        #9#9'(SELECT Committed_Delivery_Date, SUM(LF_Size_Final) AS FutureL' +
        'F FROM PCJobData GROUP BY Committed_Delivery_Date) JDF ON CAST(J' +
        'DF.Committed_Delivery_Date AS DATE) = CAST(C.CalendarDays AS DAT' +
        'E)  '
      ''
      
        'WHERE C.CalendarDays BETWEEN @STARTDATE AND @ENDDATE AND C.Offic' +
        'eWorkdays = '#39'Workday'#39
      'ORDER BY C.CalendarDays')
    Left = 360
    Top = 216
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 46055d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 46082d
      end>
  end
  object qryStartEndDates: TFDQuery
    Connection = dmLoadLFvsShippedLFReport.conMPCS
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
    Left = 132
    Top = 209
  end
  object qryMemory: TdxMemData
    Indexes = <>
    SortOptions = []
    Left = 196
    Top = 337
  end
end
