inherited frmProductionTimeAuditReport: TfrmProductionTimeAuditReport
  Left = 1980
  Top = 25
  Caption = 'Production Time Audit Report'
  ClientHeight = 814
  ClientWidth = 817
  Position = poMainFormCenter
  ExplicitWidth = 831
  ExplicitHeight = 854
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 795
    Width = 817
    ExplicitTop = 794
    ExplicitWidth = 813
  end
  object cxTabControl1: TcxTabControl [1]
    Left = 0
    Top = 41
    Width = 817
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
    ExplicitWidth = 813
    ClientRectBottom = 24
    ClientRectLeft = 4
    ClientRectRight = 813
    ClientRectTop = 24
  end
  object grdOverview: TcxGrid [2]
    Left = 0
    Top = 65
    Width = 817
    Height = 730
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
    ExplicitWidth = 813
    ExplicitHeight = 729
    object tvOverview: TcxGridDBTableView
      Navigator.Buttons.CustomButtons = <>
      FilterBox.Visible = fvAlways
      ScrollbarAnnotations.CustomAnnotations = <>
      DataController.DataSource = dsOverview
      DataController.KeyFieldNames = 'ID'
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvOverviewDateOfTask
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          Position = spFooter
          Column = tvOverviewBaseDailyHours
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          Position = spFooter
          Column = tvOverviewDifferanceInTime
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          Position = spFooter
          Column = tvOverviewTotalTimeOnTask
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvOverviewDateOfTask
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          Column = tvOverviewBaseDailyHours
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          Column = tvOverviewDifferanceInTime
        end
        item
          Format = ',0.00;(,0.00)'
          Kind = skSum
          Column = tvOverviewTotalTimeOnTask
        end>
      DataController.Summary.SummaryGroups = <>
      DataController.OnCompare = tvOverviewDataControllerCompare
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
      Styles.ContentOdd = dmProductionTimeAuditReport.styOddRow
      OnCustomDrawColumnHeader = tvOverviewCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvOverviewCustomDrawGroupCell
      object tvOverviewUserID: TcxGridDBColumn
        Caption = 'User'
        DataBinding.FieldName = 'UserID'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvOverviewDateOfTask: TcxGridDBColumn
        Caption = 'Date  of Task'
        DataBinding.FieldName = 'DateOfTask'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        FooterAlignmentHorz = taCenter
        GroupIndex = 0
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
      object tvOverviewBaseDailyHours: TcxGridDBColumn
        Caption = 'Base Daily Hours'
        DataBinding.FieldName = 'ScheduledHours'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvOverviewTotalTimeOnTask: TcxGridDBColumn
        Caption = 'Total Task Time'
        DataBinding.FieldName = 'TotalTimeOnTask'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvOverviewDifferanceInTime: TcxGridDBColumn
        Caption = 'Difference In Time'
        DataBinding.FieldName = 'DifferenceInTime'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00;(,0.00)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 80
      end
      object tvOverviewApprovalBy: TcxGridDBColumn
        Caption = 'Approval By'
        DataBinding.FieldName = 'ExceptionResolvedBy'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvOverviewApprovalDate: TcxGridDBColumn
        Caption = 'Approval Date'
        DataBinding.FieldName = 'ExceptionResolvedDate'
        DataBinding.IsNullValueType = True
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        HeaderAlignmentHorz = taCenter
        Width = 70
      end
    end
    object lvOverview: TcxGridLevel
      GridView = tvOverview
    end
  end
  object pnlToolBar: TPanel [3]
    Left = 0
    Top = 0
    Width = 817
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 3
    ExplicitWidth = 813
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 395
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Color = clBtnFace
      Images = dmProductionTimeAuditReport.imgList
      ParentColor = False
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
        Caption = 'Refresh Grid'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        GridLink = grdOverview
      end
      object btnResetGrid: TPCTResetGrid
        Left = 47
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        GridLink = grdOverview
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
      object btnCollapseAll: TPCTCollapseAll
        Left = 219
        Top = 0
        Hint = 'Collapse All Groups'
        Caption = 'Collapse All'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        GridLink = grdOverview
      end
      object btnExpandAll: TPCTExpandAll
        Left = 258
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'btnExpandAll'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        GridLink = grdOverview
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
        ImageIndex = 19
        OnClick = btnExportClick
      end
      object ToolButton3: TToolButton
        Left = 344
        Top = 0
        Width = 8
        Caption = 'ToolButton3'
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
      object ToolButton7: TToolButton
        Left = 391
        Top = 0
        Width = 4
        Caption = 'ToolButton7'
        ImageIndex = 11
        Style = tbsSeparator
      end
    end
    object lblDateRange: TcxLabel
      Left = 485
      Top = 9
      Caption = 'Start Date: 1/1/2007 '
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      Properties.Alignment.Horz = taCenter
      Properties.Alignment.Vert = taVCenter
      AnchorX = 539
      AnchorY = 18
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 386
    Top = 310
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 386
    Top = 366
  end
  inherited tmrCheckUpdate: TTimer
    Left = 386
    Top = 262
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 68
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdOverview
    PopupMenus = <>
    Left = 276
    Top = 164
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 276
    Top = 219
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdOverview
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
        ''
        'Production Time Audit Report')
      PrinterPage.PageSize.X = 8500
      PrinterPage.PageSize.Y = 11000
      PrinterPage.ScaleMode = smFit
      PrinterPage._dxMeasurementUnits_ = 0
      PrinterPage._dxLastMU_ = 1
      ReportDocument.CreationDate = 45191.565384525460000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object SaveDialog1: TSaveDialog
    FilterIndex = 0
    Left = 272
    Top = 388
  end
  object JvCreateProcess: TJvCreateProcess
    WaitForTerminate = False
    Left = 418
    Top = 460
  end
  object dsOverview: TDataSource
    DataSet = qryOverview
    Left = 66
    Top = 272
  end
  object qryOverview: TFDQuery
    Connection = dmProductionTimeAuditReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      ''
      'DECLARE @TABLE TABLE ('
      #9'ID INT IDENTITY(1,1)'
      #9',UserID VARCHAR(50)'
      #9',DateOfTask DATETIME'
      #9',TotalTimeOnTask FLOAT'
      #9',ScheduledHours FLOAT'
      #9',ExceptionResolvedDate DATETIME'
      #9',ExceptionResolvedBy VARCHAR(50)'
      #9')'
      ''
      'IF CURSOR_STATUS('#39'global'#39','#39'cursorTable'#39')>=-1'
      'BEGIN'
      #9'DEALLOCATE cursorTable'
      'END'
      ''
      'DECLARE @DATE DATETIME'
      ''
      
        'IF CONVERT(VARCHAR(10),@STARTDATE,120) < CONVERT(VARCHAR(10),(SE' +
        'LECT MIN(DateOfTask) FROM TimeTracking),120) '
      'BEGIN'
      
        #9'SET @STARTDATE =  CONVERT(VARCHAR(10),(SELECT MIN(DateOfTask) F' +
        'ROM TimeTracking),120) '
      'END'
      ''
      
        'IF CONVERT(VARCHAR(10),@ENDDATE,120) > CONVERT(VARCHAR(10),GETDA' +
        'TE(),120)'
      'BEGIN'
      #9'SET @ENDDATE = GETDATE()'
      'END'
      ''
      'DECLARE cursorTable CURSOR FOR'
      'SELECT CalendarDays'
      'FROM Calendar '
      
        'WHERE CalendarDays BETWEEN CONVERT(VARCHAR(10),@STARTDATE,120) A' +
        'ND CONVERT(VARCHAR(10),@ENDDATE,120)'
      #9'AND WeekDays NOT IN ('#39'Saturday'#39','#39'Sunday'#39')'
      ''
      'OPEN cursorTable'
      ''
      '-- Perform the first fetch.'
      'FETCH NEXT FROM cursorTable INTO @DATE'
      ''
      
        '-- Check @@FETCH_STATUS to see if there are any more rows to fet' +
        'ch.'
      'WHILE @@FETCH_STATUS = 0'
      'BEGIN'
      '   -- This is executed as long as the previous fetch succeeds.'
      '   -- Do stuff'
      ''
      #9'INSERT INTO @TABLE (UserID, DateOfTask, ScheduledHours)'
      #9'SELECT E.PCTUserID AS UserID'
      #9#9',@DATE AS DateOfTask'
      
        #9#9',CASE WHEN E.FLSA = '#39'N'#39' THEN 7.5 ELSE 8.5 END AS ScheduledHour' +
        's'
      #9'FROM HR.dbo.vEmployeeList E'
      
        #9'WHERE E.PCTUserID IN (SELECT DISTINCT UserID FROM TimeTracking)' +
        ' AND CONVERT(VARCHAR(10),@DATE,120) < CONVERT(VARCHAR(10),ISNULL' +
        '(E.TerminationDate, GETDATE()),120) '
      ''
      #9'FETCH NEXT FROM cursorTable INTO @DATE '
      'END'
      ''
      'CLOSE cursorTable;'
      'DEALLOCATE cursorTable;'
      ''
      'UPDATE @TABLE'
      #9'SET TotalTimeOnTask = TSK.TotalTimeOnTask'
      #9',ExceptionResolvedDate = TSK.ExceptionResolvedDate'
      #9',ExceptionResolvedBy = TSK.ExceptionResolvedBy'
      'FROM @TABLE T'
      #9'INNER JOIN '
      #9#9'('
      #9#9#9'SELECT '
      #9#9#9#9' E.UserID'
      #9#9#9#9',T.TotalTimeOnTask'
      #9#9#9#9',T.DateOfTask'
      #9#9#9#9',EX.ExceptionResolvedDate'
      #9#9#9#9',EX.ExceptionResolvedBy'
      #9#9#9'FROM @TABLE E'
      #9#9#9#9'INNER JOIN'
      #9#9#9#9#9'(SELECT '
      #9#9#9#9#9#9'TT.UserID'
      #9#9#9#9#9#9',CONVERT(VARCHAR(10),TT.DateOfTask,120) AS DateOfTask'
      #9#9#9#9#9#9',SUM(TimeOnTask) AS TotalTimeOnTask'
      #9#9#9#9#9'FROM TimeTracking TT'
      
        #9#9#9#9#9'WHERE CONVERT(VARCHAR(10),TT.DateOfTask,120) BETWEEN CONVER' +
        'T(VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,1' +
        '20)'
      #9#9#9#9#9'GROUP BY '
      #9#9#9#9#9#9'TT.UserID'
      #9#9#9#9#9#9',CONVERT(VARCHAR(10),TT.DateOfTask,120)'
      #9#9#9#9#9#9') T ON T.UserID = E.UserID'
      
        #9#9#9#9'LEFT OUTER JOIN TimeExceptions EX ON EX.UserID = T.UserID AN' +
        'D CONVERT(VARCHAR(10),EX.DateOfException,120) = CONVERT(VARCHAR(' +
        '10),T.DateOfTask,120)'
      
        #9#9') TSK ON TSK.UserID = T.UserID AND CONVERT(VARCHAR(10),TSK.Dat' +
        'eOfTask,120) = CONVERT(VARCHAR(10),T.DateOfTask,120)'
      ''
      
        'SELECT * ,ISNULL(TotalTimeOnTask,0) - ISNULL(ScheduledHours,0) A' +
        'S DifferenceInTime'
      'FROM @TABLE'
      '')
    Left = 64
    Top = 216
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
        Value = 45200d
      end>
  end
end
