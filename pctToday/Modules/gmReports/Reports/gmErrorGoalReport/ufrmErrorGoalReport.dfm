inherited frmErrorGoalReport: TfrmErrorGoalReport
  Left = 2104
  Top = 53
  Caption = 'Error Goal Report'
  ClientHeight = 792
  ClientWidth = 1260
  Menu = MainMenu1
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1278
  ExplicitHeight = 853
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 773
    Width = 1260
    ExplicitTop = 773
    ExplicitWidth = 1260
  end
  object grdReport: TcxGrid [1]
    Left = 0
    Top = 41
    Width = 1260
    Height = 732
    Align = alClient
    TabOrder = 1
    object tvReport: TcxGridDBTableView
      OnEditing = tvReportEditing
      DataController.DataSource = dsReport
      DataController.Filter.Options = [fcoCaseInsensitive]
      DataController.KeyFieldNames = 'ReportDate'
      DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
      DataController.Summary.DefaultGroupSummaryItems = <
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
        end>
      DataController.Summary.FooterSummaryItems = <
        item
          Format = '$,0;($,0)'
          Kind = skMax
          Column = tvReportRevenue
        end
        item
          Format = ',0'
          Kind = skMax
          Column = tvReportShippedCount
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
      Styles.ContentOdd = dmErrorGoalReport.styOddRow
      Styles.OnGetContentStyle = tvReportStylesGetContentStyle
      OnCustomDrawColumnHeader = tvReportCustomDrawColumnHeader
      OnCustomDrawGroupCell = tvReportCustomDrawGroupCell
      object tvReportDateFormatted: TcxGridDBColumn
        Caption = 'Date'
        DataBinding.FieldName = 'ReportDate'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        GroupIndex = 0
        HeaderAlignmentHorz = taCenter
        SortIndex = 1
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
      object tvReportErrorGoalType: TcxGridDBColumn
        Caption = 'Error Goal Type'
        DataBinding.FieldName = 'ErrorGoalType'
        PropertiesClassName = 'TcxTextEditProperties'
        Properties.Alignment.Horz = taCenter
        HeaderAlignmentHorz = taCenter
        SortIndex = 2
        SortOrder = soDescending
        Width = 75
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
        DataBinding.FieldName = 'ErrorCount'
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
    Width = 1260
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
      Images = dmErrorGoalReport.ButtonImageList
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
    Left = 120
    Top = 288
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
  object qryReportOld: TFDQuery
    Connection = dmErrorGoalReport.conMPCS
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
      #9',G.Goal'
      #9','#39'Sub Dept'#39' AS ErrorGoalType'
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
      
        #9#9'INNER JOIN ErrorSubDepartmentGoals G ON G.DepartmentID = CE.Ma' +
        'inDept AND G.SubDepartmentID = CE.SubDept  AND G.[Year] = YEAR(C' +
        'E.ErrorEntryCompleteDate)'
      #9#9'INNER JOIN ErrorDepartments D ON D.DeptID = CE.MainDept'
      #9#9'INNER JOIN ErrorSubDepartments SD ON SD.SubDeptID = CE.SubDept'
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
      
        #9'INNER JOIN ErrorSubDepartmentGoals G ON G.DepartmentID = E.Main' +
        'Dept AND G.SubDepartmentID = E.SubDept  AND G.[Year] = YEAR(E.Th' +
        'eDate)'
      'UNION ALL'
      'SELECT @GROUPBY AS TimePeriod'
      #9',E.TheDate'
      #9',E.MainDepartment'
      #9',NULL AS SubDepartment '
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
      #9',G.Goal'
      #9','#39'Main Dept'#39' AS ErrorGoalType'
      'FROM'
      ''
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
      #9#9',COUNT(CE.ErrorID) AS ErrorsCount'
      #9#9',SUM(ErrorCost) AS ErrorCost'
      #9'FROM CompanyErrors CE'
      
        #9#9'INNER JOIN ErrorDepartmentGoals G ON G.DepartmentID = CE.MainD' +
        'ept AND G.[Year] = YEAR(CE.ErrorEntryCompleteDate)'
      #9#9'INNER JOIN  ErrorDepartments D ON D.DeptID = CE.MainDept'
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
      #9#9',D.Description) E'
      ''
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
      
        #9'INNER JOIN ErrorDepartmentGoals G ON G.DepartmentID = E.MainDep' +
        't AND G.[Year] = YEAR(E.TheDate)'
      
        'ORDER BY TheDate, ErrorGoalType DESC, MainDepartment, SubDepartm' +
        'ent'
      '')
    Left = 72
    Top = 224
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 46023d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 46387d
      end
      item
        Name = 'GROUPBY'
        DataType = ftString
        ParamType = ptInput
        Value = 'MONTH'
      end>
  end
  object cxGridPopupMenu1: TcxGridPopupMenu
    Grid = grdReport
    PopupMenus = <>
    Left = 80
    Top = 161
  end
  object MainMenu1: TMainMenu
    Left = 216
    Top = 216
    object Modules1: TMenuItem
      Caption = 'Modules'
      object SubDepartmentErrorGoals1: TMenuItem
        Caption = 'Sub Department Error Goals'
        OnClick = SubDepartmentErrorGoals1Click
      end
      object DepartmentErrorGoals1: TMenuItem
        Caption = 'Department Error Goals'
        OnClick = DepartmentErrorGoals1Click
      end
    end
  end
  object JvCreateProcess1: TJvCreateProcess
    Left = 216
    Top = 152
  end
  object qryReport: TFDQuery
    Connection = dmErrorGoalReport.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @GROUPBY VARCHAR(10) = :GroupBy'
      '      '
      
        'DECLARE @ERRORSSUB TABLE (TimePeriod VARCHAR(20), ReportDate DAT' +
        'ETIME, DepartmentID INT , SubDepartmentID INT, ErrorCount INT, E' +
        'rrorCost MONEY)'
      ''
      'INSERT INTO @ERRORSSUB'
      'SELECT @GROUPBY AS TimePeriod'
      #9',E.TheDate'
      #9',E.MainDept AS DepartmentID'
      #9',E.SubDept AS SubDepartmentID'
      #9',E.ErrorsCount'
      #9',E.ErrorCost'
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
      #9#9',CE.SubDept'
      #9#9',COUNT(CE.ErrorID) AS ErrorsCount'
      #9#9',SUM(ErrorCost) AS ErrorCost'
      #9'FROM ErrorSubDepartmentGoals G'
      
        #9#9'INNER JOIN CompanyErrors CE ON G.DepartmentID = CE.MainDept AN' +
        'D G.SubDepartmentID = CE.SubDept  AND G.[Year] = YEAR(CE.ErrorEn' +
        'tryCompleteDate)'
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
      #9#9',CE.SubDept) E'
      #9
      ''
      
        'DECLARE @GOALSSUB TABLE (TimePeriod VARCHAR(20), ReportDate DATE' +
        'TIME, DepartmentID INT , SubDepartmentID INT, Goal FLOAT)'
      ''
      'IF @GROUPBY = '#39'MONTH'#39
      'BEGIN'
      #9';WITH Dates AS ('
      
        #9#9'SELECT DATEFROMPARTS(YEAR(@STARTDATE), MONTH(@STARTDATE), 1) A' +
        'S MonthStart'
      #9#9'UNION ALL'
      #9#9'SELECT DATEADD(MONTH, 1, MonthStart)'
      #9#9'FROM Dates'
      #9#9'WHERE DATEADD(MONTH, 1, MonthStart) <= @ENDDATE'
      #9')'
      ''
      #9'INSERT INTO @GOALSSUB'
      #9'SELECT @GROUPBY'
      #9#9',EOMONTH(MonthStart) AS MonthEnd'
      #9#9',G.DepartmentID'
      #9#9',G.SubDepartmentID'
      #9#9',G.Goal'
      #9'FROM Dates'
      
        #9#9'CROSS JOIN (SELECT * FROM ErrorSubDepartmentGoals WHERE [Year]' +
        ' BETWEEN YEAR(@STARTDATE) AND YEAR(@ENDDATE))G '
      #9'OPTION (MAXRECURSION 0);'
      'END'
      ''
      ''
      'IF @GROUPBY = '#39'YEAR'#39
      'BEGIN'
      #9';WITH Dates AS ('
      #9#9'SELECT YEAR(@STARTDATE) AS Yr'
      #9#9'UNION ALL'
      #9#9'SELECT Yr + 1 FROM Dates WHERE Yr + 1 <= YEAR(@ENDDATE)'
      #9')'
      ''
      #9'INSERT INTO @GOALSSUB'
      #9'SELECT @GROUPBY'
      #9#9',EOMONTH(DATEFROMPARTS(Yr, 12, 1)) AS EndOfYearDate'
      #9#9',G.DepartmentID'
      #9#9',G.SubDepartmentID'
      #9#9',G.Goal'
      #9'FROM Dates'
      
        #9#9'CROSS JOIN (SELECT * FROM ErrorSubDepartmentGoals WHERE [Year]' +
        ' BETWEEN YEAR(@STARTDATE) AND YEAR(@ENDDATE))G '
      #9'OPTION (MAXRECURSION 0);'
      'END'
      ''
      'IF @GROUPBY = '#39'QUARTER'#39
      'BEGIN'
      #9';WITH QuarterEnds AS'
      #9'('
      
        #9#9'-- Generate a sequence of dates starting from the first quarte' +
        'r end after @StartDate'
      #9#9'SELECT '
      
        #9#9#9'EOMONTH(DATEADD(QUARTER, DATEDIFF(QUARTER, 0, @StartDate), 0)' +
        ', 2) AS QuarterEnd'
      #9#9'UNION ALL'
      #9#9'SELECT '
      #9#9#9'EOMONTH(DATEADD(QUARTER, 1, QuarterEnd), 2)'
      #9#9'FROM QuarterEnds'
      #9#9'WHERE EOMONTH(DATEADD(QUARTER, 1, QuarterEnd), 2) <= @EndDate'
      #9')'
      ''
      #9'INSERT INTO @GOALSSUB'
      #9'SELECT @GROUPBY'
      #9#9',QuarterEnd'
      #9#9',G.DepartmentID'
      #9#9',G.SubDepartmentID'
      #9#9',G.Goal'
      #9'FROM QuarterEnds'
      
        #9#9'CROSS JOIN (SELECT * FROM ErrorSubDepartmentGoals WHERE [Year]' +
        ' BETWEEN YEAR(@STARTDATE) AND YEAR(@ENDDATE))G '
      #9'OPTION (MAXRECURSION 0);'
      'END'
      ''
      
        'DECLARE @ERRORSMAIN TABLE (TimePeriod VARCHAR(20), ReportDate DA' +
        'TETIME, DepartmentID INT, ErrorCount INT, ErrorCost MONEY)'
      ''
      'INSERT INTO @ERRORSMAIN'
      'SELECT @GROUPBY AS TimePeriod'
      #9',E.TheDate'
      #9',E.MainDept AS DepartmentID'
      #9',E.ErrorsCount'
      #9',E.ErrorCost'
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
      #9#9',COUNT(CE.ErrorID) AS ErrorsCount'
      #9#9',SUM(ErrorCost) AS ErrorCost'
      #9'FROM ErrorDepartmentGoals G'
      
        #9#9'INNER JOIN CompanyErrors CE ON G.DepartmentID = CE.MainDept AN' +
        'D G.[Year] = YEAR(CE.ErrorEntryCompleteDate)'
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
      #9#9',CE.MainDept) E'
      ''
      
        'DECLARE @GOALSMAIN TABLE (TimePeriod VARCHAR(20), ReportDate DAT' +
        'ETIME, DepartmentID INT, Goal FLOAT)'
      ''
      'IF @GROUPBY = '#39'MONTH'#39
      'BEGIN'
      #9';WITH Dates AS ('
      
        #9#9'SELECT DATEFROMPARTS(YEAR(@STARTDATE), MONTH(@STARTDATE), 1) A' +
        'S MonthStart'
      #9#9'UNION ALL'
      #9#9'SELECT DATEADD(MONTH, 1, MonthStart)'
      #9#9'FROM Dates'
      #9#9'WHERE DATEADD(MONTH, 1, MonthStart) <= @ENDDATE'
      #9')'
      ''
      #9'INSERT INTO @GOALSMAIN'
      #9'SELECT @GROUPBY'
      #9#9',EOMONTH(MonthStart) AS MonthEnd'
      #9#9',G.DepartmentID'
      #9#9',G.Goal'
      #9'FROM Dates'
      
        #9#9'CROSS JOIN (SELECT * FROM ErrorDepartmentGoals WHERE [Year] BE' +
        'TWEEN YEAR(@STARTDATE) AND YEAR(@ENDDATE))G '
      #9'OPTION (MAXRECURSION 0);'
      'END'
      ''
      ''
      'IF @GROUPBY = '#39'YEAR'#39
      'BEGIN'
      #9';WITH Dates AS ('
      #9#9'SELECT YEAR(@STARTDATE) AS Yr'
      #9#9'UNION ALL'
      #9#9'SELECT Yr + 1 FROM Dates WHERE Yr + 1 <= YEAR(@ENDDATE)'
      #9')'
      ''
      #9'INSERT INTO @GOALSMAIN'
      #9'SELECT @GROUPBY'
      #9#9',EOMONTH(DATEFROMPARTS(Yr, 12, 1)) AS EndOfYearDate'
      #9#9',G.DepartmentID'
      #9#9',G.Goal'
      #9'FROM Dates'
      
        #9#9'CROSS JOIN (SELECT * FROM ErrorDepartmentGoals WHERE [Year] BE' +
        'TWEEN YEAR(@STARTDATE) AND YEAR(@ENDDATE))G '
      #9'OPTION (MAXRECURSION 0);'
      'END'
      ''
      'IF @GROUPBY = '#39'QUARTER'#39
      'BEGIN'
      #9';WITH QuarterEnds AS'
      #9'('
      
        #9#9'-- Generate a sequence of dates starting from the first quarte' +
        'r end after @StartDate'
      #9#9'SELECT '
      
        #9#9#9'EOMONTH(DATEADD(QUARTER, DATEDIFF(QUARTER, 0, @StartDate), 0)' +
        ', 2) AS QuarterEnd'
      #9#9'UNION ALL'
      #9#9'SELECT '
      #9#9#9'EOMONTH(DATEADD(QUARTER, 1, QuarterEnd), 2)'
      #9#9'FROM QuarterEnds'
      #9#9'WHERE EOMONTH(DATEADD(QUARTER, 1, QuarterEnd), 2) <= @EndDate'
      #9')'
      ''
      #9'INSERT INTO @GOALSMAIN'
      #9'SELECT @GROUPBY'
      #9#9',QuarterEnd'
      #9#9',G.DepartmentID'
      #9#9',G.Goal'
      #9'FROM QuarterEnds'
      
        #9#9'CROSS JOIN (SELECT * FROM ErrorDepartmentGoals WHERE [Year] BE' +
        'TWEEN YEAR(@STARTDATE) AND YEAR(@ENDDATE))G '
      #9'OPTION (MAXRECURSION 0);'
      'END'
      ''
      'SELECT '
      #9'A.TimePeriod'
      #9',A.ReportDate'
      #9',A.DepartmentID'
      #9',A.SubDepartmentID'
      #9',A.Goal'
      #9',ISNULL(A.ErrorCount, 0) AS ErrorCount'
      #9',ISNULL(A.ErrorCost , 0) AS ErrorCost'
      #9',D.Description AS MainDepartment'
      #9',S.Description AS SubDepartment'
      #9',(CASE '
      #9#9'WHEN A.DepartmentID = 15 THEN R.ProductionRevenue'
      #9#9'WHEN A.DepartmentID = 1 THEN R.CustomRevenue'
      #9'ELSE R.CompanyRevenue '
      #9'END) AS Revenue'
      #9',(CASE '
      #9#9'WHEN A.DepartmentID = 15 THEN R.ProductionShipped'
      #9#9'WHEN A.DepartmentID = 1 THEN R.CustomShipped'
      #9'ELSE R.CompanyShipped '
      #9'END) AS ShippedCount'
      
        #9',CASE WHEN A.SubDepartmentID IS NULL THEN '#39'Main Dept'#39' ELSE '#39'Sub' +
        ' Dept'#39' END AS ErrorGoalType'
      'FROM'
      #9'(SELECT DISTINCT G.TimePeriod'
      #9#9',G.ReportDate'
      #9#9',G.DepartmentID'
      #9#9',NULL AS SubDepartmentID'
      #9#9',G.Goal'
      #9#9',E.ErrorCount'
      #9#9',E.ErrorCost'
      #9'FROM @GOALSMAIN G'
      
        #9#9'LEFT OUTER JOIN @ERRORSMAIN E ON E.ReportDate = G.ReportDate A' +
        'ND E.DepartmentID = G.DepartmentID'
      #9'UNION ALL'
      #9'SELECT G.TimePeriod'
      #9#9',G.ReportDate'
      #9#9',G.DepartmentID'
      #9#9',G.SubDepartmentID'
      #9#9',G.Goal'
      #9#9',E.ErrorCount'
      #9#9',E.ErrorCost'
      #9'FROM @GOALSSUB G'
      
        #9#9'LEFT OUTER JOIN @ERRORSSUB E ON E.ReportDate = G.ReportDate AN' +
        'D E.DepartmentID = G.DepartmentID AND E.SubDepartmentID = G.SubD' +
        'epartmentID) A'
      #9'LEFT OUTER JOIN ErrorDepartments D ON D.DeptID = A.DepartmentID'
      
        #9'LEFT OUTER JOIN ErrorSubDepartments S ON S.DeptID = A.Departmen' +
        'tID AND S.SubDeptID = A.SubDepartmentID'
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
      
        #9#9'END) R ON R.TheDate = CONVERT(VARCHAR(10),DATEADD(DD,-(DAY(DAT' +
        'EADD(MM,1,A.ReportDate))),DATEADD(MM,1,A.ReportDate)),120)'
      ''
      'ORDER BY ReportDate')
    Left = 72
    Top = 288
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 46023d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 46387d
      end
      item
        Name = 'GROUPBY'
        DataType = ftString
        ParamType = ptInput
        Value = 'MONTH'
      end>
  end
end
