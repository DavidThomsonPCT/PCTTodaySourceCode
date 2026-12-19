inherited frmAccountManagerFollowupSummaryReport: TfrmAccountManagerFollowupSummaryReport
  Left = 2104
  Top = 53
  Caption = 'Account Manager Follow Up Summary Report'
  ClientHeight = 779
  ClientWidth = 812
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 830
  ExplicitHeight = 820
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 760
    Width = 812
    ExplicitTop = 760
    ExplicitWidth = 812
  end
  object grdReport: TcxGrid [1]
    Left = 0
    Top = 41
    Width = 812
    Height = 719
    Align = alClient
    TabOrder = 1
    object tvReport: TcxGridDBTableView
      OnEditing = tvReportEditing
      DataController.DataSource = dsReport
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'AccountManager;ReportDate'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Position = spFooter
          Column = tvReportReportDate
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvReportNoOfFollowUpsMade
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvReportNoOfFollowUpsScheduled
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvReportDiff
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skCount
          Column = tvReportReportDate
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvReportNoOfFollowUpsMade
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvReportNoOfFollowUpsScheduled
        end
        item
          Format = ',0'
          Kind = skSum
          Column = tvReportDiff
        end>
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmAccountManagerFollowupSummaryReport.styOddRow
      OnCustomDrawColumnHeader = tvReportCustomDrawColumnHeader
      object tvReportReportDate: TcxGridDBColumn
        Caption = 'Report Date'
        DataBinding.FieldName = 'ReportDate'
        PropertiesClassName = 'TcxDateEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.AssignedValues.DisplayFormat = True
        Visible = False
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        VisibleForCustomization = False
        Width = 75
      end
      object tvReportAnotherMonth: TcxGridDBColumn
        DataBinding.FieldName = 'Month'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportAnotherYear: TcxGridDBColumn
        DataBinding.FieldName = 'Year'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = '0'
        HeaderAlignmentHorz = taCenter
        Width = 75
      end
      object tvReportAccountManager: TcxGridDBColumn
        Caption = 'Account Manager'
        DataBinding.FieldName = 'AccountManager'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 110
      end
      object tvReportNoOfFollowUpsMade: TcxGridDBColumn
        Caption = '# Follow Ups Made'
        DataBinding.FieldName = 'NoOfFollowUpsMade'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 165
      end
      object tvReportNoOfFollowUpsScheduled: TcxGridDBColumn
        Caption = '# Follow Ups Scheduled'
        DataBinding.FieldName = 'NoOfFollowUpsScheduled'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 165
      end
      object tvReportDiff: TcxGridDBColumn
        Caption = 'Scheduled - Made Follow Ups'
        DataBinding.ValueType = 'Integer'
        DataBinding.Expression = #1'[# Follow Ups Made]-[# Follow Ups Scheduled]'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 165
      end
    end
    object lvReport: TcxGridLevel
      GridView = tvReport
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 812
    Height = 41
    Align = alTop
    TabOrder = 2
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 416
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmAccountManagerFollowupSummaryReport.ButtonImageList
      TabOrder = 0
      object btnRefreshGrid: TPCTRefreshButton
        Left = 0
        Top = 0
        Hint = 'Refresh Grid'
        Caption = 'Refresh Grid'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        GridLink = grdReport
      end
      object btnResetGrid: TPCTResetGrid
        Left = 39
        Top = 0
        Hint = 'Reset Grid to Default View'
        Caption = 'Reset Grid'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        GridLink = grdReport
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
        GridLink = grdReport
      end
      object btnExpandAll: TPCTExpandAll
        Left = 250
        Top = 0
        Hint = 'Expand All Groups'
        Caption = 'Expand All'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        GridLink = grdReport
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
      object btnDateRange: TToolButton
        Left = 336
        Top = 0
        Caption = 'btnDateRange'
        ImageIndex = 10
        OnClick = btnDateRangeClick
      end
      object ToolButton4: TToolButton
        Left = 375
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        ImageIndex = 12
        Style = tbsSeparator
      end
    end
    object lblDateRange: TcxLabel
      Left = 441
      Top = 12
      Caption = 'Start Date: 1/1/2007 '
      ParentColor = False
      Style.Color = clBtnFace
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      Properties.Alignment.Vert = taVCenter
      TabOrder = 1
      AnchorY = 21
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 202
    Top = 516
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 239
    Top = 516
  end
  inherited tmrCheckUpdate: TTimer
    Left = 166
    Top = 516
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 275
    Top = 516
  end
  object dsReport: TDataSource
    DataSet = qryReport
    Left = 376
    Top = 304
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 344
    Top = 516
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 312
    Top = 516
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
      Active = True
      Component = grdReport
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
    Left = 312
    Top = 208
  end
  object qryReport: TFDQuery
    Connection = dmAccountManagerFollowupSummaryReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      ''
      'IF CAST(@ENDDATE AS DATE) > CAST(GETDATE() AS DATE)'
      'BEGIN'
      #9'SET @ENDDATE = CAST(GETDATE() AS DATE)'
      'END'
      ''
      
        'DECLARE @TABLE TABLE (AccountManager VARCHAR(50), ReportDate DAT' +
        'ETIME, NoOfFollowUpsMade INT, NoOfFollowUpsScheduled INT)'
      'INSERT INTO @TABLE'
      'SELECT '
      #9'F.UserName AS AccountManager'
      
        #9',CAST(MONTH(F.EntryDate) AS VARCHAR(2))+'#39'/01/'#39'+CAST(YEAR(F.Entr' +
        'yDate) AS VARCHAR(4)) AS ReportDate'
      #9',COUNT(F.ID) AS NoOfFollowUpsMade'
      #9',0  AS NoOfFollowUpsScheduled '
      'FROM dbo.Leads_FollowUP AS F'
      #9'INNER JOIN AccountManagers AM ON AM.UserID = F.UserName'
      'WHERE F.EntryDate BETWEEN @STARTDATE AND @ENDDATE'
      #9'AND F.FollowUpSource = '#39'AM'#39
      'GROUP BY '
      #9'F.UserName'
      
        #9',CAST(MONTH(F.EntryDate) AS VARCHAR(2))+'#39'/01/'#39'+CAST(YEAR(F.Entr' +
        'yDate) AS VARCHAR(4)) '
      ''
      ''
      ';WITH periodsales AS ('
      #9'SELECT '
      #9#9'F.UserName AS AccountManager'
      
        #9#9',CAST(MONTH(F.NextFollowUp) AS VARCHAR(2))+'#39'/01/'#39'+CAST(YEAR(F.' +
        'NextFollowUp) AS VARCHAR(4)) AS ReportDate'
      #9#9',0 AS NoOfFollowUpsMade'
      #9#9',COUNT(F.ID) AS NoOfFollowUpsScheduled'
      #9'FROM dbo.Leads_FollowUP AS F'
      #9'INNER JOIN AccountManagers AM ON AM.UserID = F.UserName'
      #9'WHERE F.NextFollowUp BETWEEN @STARTDATE AND @ENDDATE'
      #9#9'AND F.FollowUpSource = '#39'AM'#39
      #9'GROUP BY '
      #9#9'F.UserName'
      
        #9#9',CAST(MONTH(F.NextFollowUp) AS VARCHAR(2))+'#39'/01/'#39'+CAST(YEAR(F.' +
        'NextFollowUp) AS VARCHAR(4))'
      #9')'
      'MERGE @TABLE su'
      'USING periodsales sa'
      
        #9'ON su.AccountManager = sa.AccountManager AND su.ReportDate = sa' +
        '.ReportDate'
      'WHEN MATCHED THEN'
      
        #9'UPDATE SET su.NoOfFollowUpsScheduled = sa.NoOfFollowUpsSchedule' +
        'd'
      ''
      'WHEN NOT MATCHED BY TARGET THEN'
      
        #9'INSERT (AccountManager, ReportDate, NoOfFollowUpsMade,NoOfFollo' +
        'wUpsScheduled)'
      
        #9'VALUES (sa.AccountManager, sa.ReportDate,0 ,sa.NoOfFollowUpsSch' +
        'eduled);'
      ''
      
        'SELECT *, YEAR(ReportDate) AS [Year], FORMAT(ReportDate, '#39'MMMM'#39')' +
        ' AS [Month] '
      'FROM @TABLE'
      '')
    Left = 344
    Top = 304
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45658d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 46022d
      end>
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdReport
    PopupMenus = <>
    Left = 360
    Top = 377
  end
end
