inherited frmDeptErrorByRevenueReport: TfrmDeptErrorByRevenueReport
  Left = 2104
  Top = 53
  Caption = 'Dept Error By Revenue Report'
  ClientHeight = 744
  ClientWidth = 1206
  Menu = MainMenu1
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1224
  ExplicitHeight = 805
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 725
    Width = 1206
    ExplicitTop = 725
    ExplicitWidth = 1206
  end
  object grdReport: TcxGrid [1]
    Left = 0
    Top = 41
    Width = 1206
    Height = 684
    Align = alClient
    TabOrder = 1
    object tvReport: TcxGridDBTableView
      OnEditing = tvReportEditing
      DataController.DataSource = dsReport
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'TheDate'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Position = spFooter
          Column = tvReportErrorCost
        end
        item
          Format = ',0'
          Kind = skSum
          Position = spFooter
          Column = tvReportErrorsCount
        end
        item
          Format = '$,0;($,0)'
          Kind = skMax
          Position = spFooter
          Column = tvReportRevenue
        end
        item
          Format = ',0'
          Kind = skMax
          Position = spFooter
          Column = tvReportShippedCount
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
          Position = spFooter
          Column = tvReportAverageErrorCost
        end
        item
          Format = ',0.00%;(,0.00%)'
          Kind = skAverage
          Position = spFooter
          Column = tvReportRework
        end
        item
          Format = '0.00%;(,0.00%)'
          Kind = skAverage
          Position = spFooter
          Column = tvReportGoal
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = ',0'
          Kind = skSum
          Column = tvReportErrorsCount
        end
        item
          Format = '$,0;($,0)'
          Kind = skMax
          Column = tvReportRevenue
        end
        item
          Format = '$,0;($,0)'
          Kind = skSum
          Column = tvReportErrorCost
        end
        item
          Format = ',0'
          Kind = skMax
          Column = tvReportShippedCount
        end
        item
          Format = '$,0;($,0)'
          Kind = skAverage
          Column = tvReportAverageErrorCost
        end
        item
          Format = ',0.00%;(,0.00%)'
          Kind = skAverage
          Column = tvReportRework
        end
        item
          Format = '0.00%;(,0.00%)'
          Kind = skAverage
          Column = tvReportGoal
        end>
      DataController.Summary.OnAfterSummary = tvReportDataControllerSummaryAfterSummary
      DataController.OnGroupingChanged = tvReportDataControllerGroupingChanged
      Filtering.ColumnFilteredItemsList = True
      OptionsBehavior.CellHints = True
      OptionsCustomize.ColumnHidingOnGrouping = False
      OptionsCustomize.ColumnsQuickCustomization = True
      OptionsView.CellAutoHeight = True
      OptionsView.Footer = True
      OptionsView.GroupFooters = gfAlwaysVisible
      OptionsView.HeaderAutoHeight = True
      Styles.ContentOdd = dmDeptErrorByRevenueReport.styOddRow
      OnCustomDrawColumnHeader = tvReportCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvReportCustomDrawGroupCell
      object tvReportDateFormatted: TcxGridDBColumn
        Caption = 'Date'
        DataBinding.FieldName = 'TheDate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 2
        SortOrder = soAscending
        Width = 95
      end
      object tvReportMainDept: TcxGridDBColumn
        Caption = 'Main Dept ID'
        DataBinding.FieldName = 'MainDept'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvReportYearMonth: TcxGridDBColumn
        Caption = 'Date'
        DataBinding.FieldName = 'TheDate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        Visible = False
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
        SortOrder = soAscending
        VisibleForCustomization = False
        Width = 95
      end
      object tvReportShippedCount: TcxGridDBColumn
        Caption = '# of Shipped'
        DataBinding.FieldName = 'ShippedCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportRevenue: TcxGridDBColumn
        Caption = 'Shipped Revenue'
        DataBinding.FieldName = 'Revenue'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvReportMainDepartment: TcxGridDBColumn
        Caption = 'Main Department'
        DataBinding.FieldName = 'MainDepartment'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 1
        HeaderAlignmentHorz = taCenter
        SortIndex = 0
        SortOrder = soAscending
        Width = 150
      end
      object tvReportSubDept: TcxGridDBColumn
        Caption = 'Sub Dept ID'
        DataBinding.FieldName = 'SubDept'
        Visible = False
        HeaderAlignmentHorz = taCenter
        VisibleForCustomization = False
        Width = 55
      end
      object tvReportSubDepartment: TcxGridDBColumn
        Caption = 'Sub Department'
        DataBinding.FieldName = 'SubDepartment'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 150
      end
      object tvReportErrorsCount: TcxGridDBColumn
        Caption = '# of Errors'
        DataBinding.FieldName = 'ErrorsCount'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 0
        Properties.DisplayFormat = ',0'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportErrorCost: TcxGridDBColumn
        Caption = 'Error Cost'
        DataBinding.FieldName = 'ErrorCost'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportAverageErrorCost: TcxGridDBColumn
        Caption = 'Average Error Cost'
        DataBinding.ValueType = 'Float'
        DataBinding.Expression = #1'[Error Cost]/[# of Errors]'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvReportRework: TcxGridDBColumn
        Caption = '% Rework'
        DataBinding.ValueType = 'Float'
        DataBinding.Expression = #1'([Error Cost]/[Shipped Revenue])*100'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = ',0.00%;(,0.00%)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
      end
      object tvReportGoal: TcxGridDBColumn
        Caption = 'Goal %'
        DataBinding.FieldName = 'Goal'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '0.00%;(,0.00%)'
        FooterAlignmentHorz = taCenter
        GroupSummaryAlignment = taCenter
        HeaderAlignmentHorz = taCenter
        Width = 65
      end
      object tvReportGoalValue: TcxGridDBColumn
        Caption = 'Goal $'
        DataBinding.ValueType = 'Float'
        DataBinding.Expression = #1'([Goal %]/100)*[Shipped Revenue]'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvReportVariance: TcxGridDBColumn
        Caption = '$ Variance'
        DataBinding.ValueType = 'Float'
        DataBinding.Expression = #1'[Error Cost]-[Goal $]'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = '$,0;($,0)'
        HeaderAlignmentHorz = taCenter
        Width = 95
      end
      object tvReportPercVariance: TcxGridDBColumn
        Caption = '% Variance'
        DataBinding.ValueType = 'Float'
        DataBinding.Expression = #1'[% Rework]-[Goal %]'
        PropertiesClassName = 'TcxCurrencyEditProperties'
        Properties.Alignment.Horz = taCenter
        Properties.DecimalPlaces = 2
        Properties.DisplayFormat = ',0.00%;(,0.00%)'
        HeaderAlignmentHorz = taCenter
      end
    end
    object lvReport: TcxGridLevel
      GridView = tvReport
    end
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 1206
    Height = 41
    Align = alTop
    TabOrder = 2
    object Label1: TLabel
      Left = 744
      Top = 14
      Width = 44
      Height = 13
      Caption = 'Grid View'
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 383
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmDeptErrorByRevenueReport.ButtonImageList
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
        Caption = 'Date Range'
        ImageIndex = 10
        OnClick = btnDateRangeClick
      end
    end
    object cbDates: TcxComboBox
      Left = 794
      Top = 11
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'Month'
        'Quarter'
        'Year')
      Properties.OnChange = cbDatesPropertiesChange
      TabOrder = 1
      Text = 'Month'
      Width = 121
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
      TabOrder = 2
      Height = 38
      Width = 117
      AnchorX = 450
      AnchorY = 19
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 602
    Top = 0
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 568
    Top = 0
  end
  inherited tmrCheckUpdate: TTimer
    Left = 637
    Top = 0
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 533
    Top = 0
  end
  object dsReport: TDataSource
    DataSet = qryReport
    Left = 112
    Top = 224
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 672
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 498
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
    Left = 464
  end
  object qryReport: TFDQuery
    Connection = dmDeptErrorByRevenueReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @GROUPBY VARCHAR(10) = :GroupBy'
      '      '
      'SELECT @GROUPBY AS TimePeriod'
      #9',E.TheDate'
      #9',E.MainDepartment'
      #9',E.SubDepartment '
      #9',E.ErrorsCount'
      #9',E.ErrorCost'
      #9',(CASE '
      #9#9'WHEN E.MainDept = 15 THEN S.ProductionRevenue'
      #9#9'WHEN E.MainDept = 1 THEN S.CustomRevenue'
      #9'ELSE S.CompanyRevenue '
      #9'END) AS Revenue'
      #9',(CASE '
      #9#9'WHEN E.MainDept = 15 THEN S.ProductionShipped'
      #9#9'WHEN E.MainDept = 1 THEN S.CustomShipped'
      #9'ELSE S.CompanyShipped '
      #9'END) AS ShippedCount'
      #9',SD.Goal'
      'FROM'
      #9'(SELECT '
      #9#9'CASE '
      
        #9#9#9'WHEN @GROUPBY = '#39'Month'#39' THEN CONVERT(VARCHAR(10),DATEADD(DD,-' +
        ' (DAY(DATEADD(MM,1,CE.ErrorEntryCompleteDate))),DATEADD(MM,1,CE.' +
        'ErrorEntryCompleteDate)),120)'
      
        #9#9#9'WHEN @GROUPBY = '#39'Quarter'#39' THEN DATEADD(DAY, -1, DATEADD(QUART' +
        'ER, DATEDIFF(QUARTER, 0, CE.ErrorEntryCompleteDate) + 1, 0)) '
      
        #9#9#9'WHEN @GROUPBY = '#39'Year'#39' THEN CONVERT(VARCHAR(10),DATEADD(yy, D' +
        'ATEDIFF(yy, 0, CE.ErrorEntryCompleteDate) + 1, -1),120) '
      #9#9'END AS TheDate'
      #9#9',CE.MainDept'
      #9#9',D.Description AS MainDepartment'
      #9#9',CE.SubDept'
      #9#9',SD.Description AS SubDepartment '
      #9#9',COUNT(CE.ErrorID) AS ErrorsCount'
      #9#9',SUM(ErrorCost) AS ErrorCost'
      #9'FROM CompanyErrors CE'
      #9#9#9'LEFT OUTER JOIN ErrorDepartments D ON D.DeptID = CE.MainDept'
      
        #9#9#9'LEFT OUTER JOIN ErrorSubDepartments SD ON SD.SubDeptID = CE.S' +
        'ubDept'
      #9'WHERE '
      #9#9'CASE '
      
        #9#9#9'WHEN @GROUPBY = '#39'Month'#39' THEN CONVERT(VARCHAR(10),DATEADD(DD,-' +
        ' (DAY(DATEADD(MM,1,CE.ErrorEntryCompleteDate))),DATEADD(MM,1,CE.' +
        'ErrorEntryCompleteDate)),120)'
      
        #9#9#9'WHEN @GROUPBY = '#39'Quarter'#39' THEN DATEADD(DAY, -1, DATEADD(QUART' +
        'ER, DATEDIFF(QUARTER, 0, CE.ErrorEntryCompleteDate) + 1, 0)) '
      
        #9#9#9'WHEN @GROUPBY = '#39'Year'#39' THEN CONVERT(VARCHAR(10),DATEADD(yy, D' +
        'ATEDIFF(yy, 0, CE.ErrorEntryCompleteDate) + 1, -1),120) '
      #9#9'END BETWEEN @STARTDATE AND @ENDDATE'
      #9#9'AND (CE.CloseDate IS NULL) AND (CE.DeleteDate IS NULL)'
      #9'GROUP BY'
      #9#9'CASE '
      
        #9#9#9'WHEN @GROUPBY = '#39'Month'#39' THEN CONVERT(VARCHAR(10),DATEADD(DD,-' +
        ' (DAY(DATEADD(MM,1,CE.ErrorEntryCompleteDate))),DATEADD(MM,1,CE.' +
        'ErrorEntryCompleteDate)),120)'
      
        #9#9#9'WHEN @GROUPBY = '#39'Quarter'#39' THEN DATEADD(DAY, -1, DATEADD(QUART' +
        'ER, DATEDIFF(QUARTER, 0, CE.ErrorEntryCompleteDate) + 1, 0))'
      
        #9#9#9'WHEN @GROUPBY = '#39'Year'#39' THEN CONVERT(VARCHAR(10),DATEADD(yy, D' +
        'ATEDIFF(yy, 0, CE.ErrorEntryCompleteDate) + 1, -1),120) '
      #9#9'END '
      #9#9',CE.MainDept'
      #9#9',D.Description'
      #9#9',CE.SubDept'
      #9#9',SD.Description) E'
      #9'LEFT OUTER JOIN '
      #9'('
      #9'SELECT  '
      #9#9'CASE '
      
        #9#9#9'WHEN @GROUPBY = '#39'Month'#39' THEN CONVERT(VARCHAR(10),DATEADD(DD,-' +
        '(DAY(DATEADD(MM,1,Shipped))),DATEADD(MM,1,Shipped)),120)'
      
        #9#9#9'WHEN @GROUPBY = '#39'Quarter'#39' THEN DATEADD(DAY, -1, DATEADD(QUART' +
        'ER, DATEDIFF(QUARTER, 0, Shipped) + 1, 0)) '
      
        #9#9#9'WHEN @GROUPBY = '#39'Year'#39' THEN CONVERT(VARCHAR(10),DATEADD(yy, D' +
        'ATEDIFF(yy, 0, Shipped) + 1, -1),120) '
      #9#9'END AS TheDate'
      
        #9#9',SUM(CASE WHEN Sales_Initial = '#39'PD'#39' THEN Finalized_Sales_Amoun' +
        't END) AS ProductionRevenue'
      
        #9#9',SUM(CASE WHEN Sales_Initial <> '#39'PD'#39' THEN Finalized_Sales_Amou' +
        'nt END) AS CustomRevenue'
      #9#9',SUM(Finalized_Sales_Amount) AS CompanyRevenue'
      
        #9#9',SUM(CASE WHEN Sales_Initial = '#39'PD'#39' THEN 1 END) AS ProductionS' +
        'hipped'
      
        #9#9',SUM(CASE WHEN Sales_Initial <> '#39'PD'#39' THEN 1 END) AS CustomShip' +
        'ped'
      #9#9',COUNT(ID) AS CompanyShipped'
      #9'FROM PCJobData'
      #9'WHERE '
      #9#9'CASE '
      
        #9#9#9'WHEN @GROUPBY = '#39'Month'#39' THEN CONVERT(VARCHAR(10),DATEADD(DD,-' +
        '(DAY(DATEADD(MM,1,Shipped))),DATEADD(MM,1,Shipped)),120)'
      
        #9#9#9'WHEN @GROUPBY = '#39'Quarter'#39' THEN DATEADD(DAY, -1, DATEADD(QUART' +
        'ER, DATEDIFF(QUARTER, 0, Shipped) + 1, 0))  '
      
        #9#9#9'WHEN @GROUPBY = '#39'Year'#39' THEN CONVERT(VARCHAR(10),DATEADD(yy, D' +
        'ATEDIFF(yy, 0, Shipped) + 1, -1),120) '
      #9#9'END BETWEEN @STARTDATE AND @ENDDATE'
      #9'GROUP BY'
      #9#9'CASE '
      
        #9#9#9'WHEN @GROUPBY = '#39'Month'#39' THEN CONVERT(VARCHAR(10),DATEADD(DD,-' +
        '(DAY(DATEADD(MM,1,Shipped))),DATEADD(MM,1,Shipped)),120)'
      
        #9#9#9'WHEN @GROUPBY = '#39'Quarter'#39' THEN DATEADD(DAY, -1, DATEADD(QUART' +
        'ER, DATEDIFF(QUARTER, 0, Shipped) + 1, 0))  '
      
        #9#9#9'WHEN @GROUPBY = '#39'Year'#39' THEN CONVERT(VARCHAR(10),DATEADD(yy, D' +
        'ATEDIFF(yy, 0, Shipped) + 1, -1),120) '
      
        #9#9'END) S ON S.TheDate = CONVERT(VARCHAR(10),DATEADD(DD,-(DAY(DAT' +
        'EADD(MM,1,E.TheDate))),DATEADD(MM,1,E.TheDate)),120)'
      
        #9'LEFT OUTER JOIN ErrorSubDepartments SD ON SD.DeptID = E.MainDep' +
        't AND SD.SubDeptID = E.SubDept'
      '')
    Left = 80
    Top = 224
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
        Value = 45869d
      end
      item
        Name = 'GROUPBY'
        DataType = ftString
        ParamType = ptInput
        Value = 'Month'
      end>
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdReport
    PopupMenus = <>
    Left = 80
    Top = 161
  end
  object MainMenu1: TMainMenu
    Left = 232
    Top = 248
    object Modules1: TMenuItem
      Caption = 'Modules'
      object SubDepartmentErrorGoals1: TMenuItem
        Caption = 'Sub Department Error Goals'
        OnClick = SubDepartmentErrorGoals1Click
      end
    end
  end
  object JvCreateProcess1: TJvCreateProcess
    Left = 216
    Top = 152
  end
end
