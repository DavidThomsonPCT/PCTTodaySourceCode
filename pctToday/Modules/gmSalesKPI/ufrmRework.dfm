object frmRework: TfrmRework
  Left = 0
  Top = 0
  BorderStyle = bsSingle
  Caption = 'Rework'
  ClientHeight = 402
  ClientWidth = 1830
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnShow = FormShow
  TextHeight = 15
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 8
    Width = 601
    Height = 385
    AutoDrag = False
    Buttons = []
    Caption = 
      'Monthly Rework                                            <month' +
      '>      mm/dd/yy'
    CaptionColor = clBtnFace
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -19
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    CaptionHeight = 35
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object grdRepMonthly: TcxGrid
      Left = 1
      Top = 36
      Width = 593
      Height = 342
      Align = alClient
      TabOrder = 0
      object tvRepMonthly: TcxGridDBTableView
        OnEditing = tvRepMonthlyEditing
        DataController.DataSource = dsRepMonthly
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'Sales_Initial'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvRepMonthlyFinalizedAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvRepMonthlyReworkCost
          end
          item
            Format = ',0.00%;(,0.00%)'
            Kind = skAverage
            Column = tvRepMonthlyGoal
          end
          item
            Format = ',0.00%;(,0.00%)'
            Kind = skAverage
            Column = tvRepMonthlyActual
          end
          item
            Format = ',0.00%;(,0.00%)'
            Kind = skAverage
            Column = tvRepMonthlyGoalPerc
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvRepMonthlyTheDifference
          end>
        DataController.Summary.OnAfterSummary = tvRepMonthlyDataControllerSummaryAfterSummary
        OptionsBehavior.CellHints = True
        OptionsSelection.HideSelection = True
        OptionsSelection.InvertSelect = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        object tvRepMonthlySales_Initial: TcxGridDBColumn
          Caption = 'Sales Int'
          DataBinding.FieldName = 'Sales_Initial'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvRepMonthlyFinalizedAmount: TcxGridDBColumn
          Caption = 'Shipped'
          DataBinding.FieldName = 'FinalizedAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvRepMonthlyReworkCost: TcxGridDBColumn
          Caption = 'Rework Cost'
          DataBinding.FieldName = 'ReworkCost'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvRepMonthlyGoal: TcxGridDBColumn
          DataBinding.FieldName = 'Goal'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00%;(,0.00%)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvRepMonthlyActual: TcxGridDBColumn
          DataBinding.FieldName = 'Actual'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00%;(,0.00%)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvRepMonthlyActualStylesGetContentStyle
          Width = 75
        end
        object tvRepMonthlyGoalPerc: TcxGridDBColumn
          Caption = '% of Goal'
          DataBinding.FieldName = 'GoalPerc'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00%;(,0.00%)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvRepMonthlyActualStylesGetContentStyle
          Width = 75
        end
        object tvRepMonthlyTheDifference: TcxGridDBColumn
          Caption = 'Difference'
          DataBinding.FieldName = 'TheDifference'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvRepMonthlyTheDifferenceStylesGetContentStyle
          Width = 95
        end
      end
      object lvRepMonthly: TcxGridLevel
        GridView = tvRepMonthly
      end
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 603
    Top = 8
    Width = 601
    Height = 385
    AutoDrag = False
    Buttons = []
    Caption = 
      'Year to Date Rework                                     <month> ' +
      '     mm/dd/yy'
    CaptionColor = clBtnFace
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -19
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    CaptionHeight = 35
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object grdRepYearly: TcxGrid
      Left = 1
      Top = 36
      Width = 593
      Height = 342
      Align = alClient
      TabOrder = 0
      object tvRepYearly: TcxGridDBTableView
        OnEditing = tvRepMonthlyEditing
        DataController.DataSource = dsRepYearly
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'Sales_Initial'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvRepYearlyFinalizedAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvRepYearlyReworkCost
          end
          item
            Format = ',0.00%;(,0.00%)'
            Kind = skAverage
            Column = cxGridDBColumn4
          end
          item
            Format = ',0.00%;(,0.00%)'
            Kind = skAverage
            Column = tvRepYearlyActual
          end
          item
            Format = ',0.00%;(,0.00%)'
            Kind = skAverage
            Column = cxGridDBColumn6
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = cxGridDBColumn7
          end>
        DataController.Summary.OnAfterSummary = tvRepYearlyDataControllerSummaryAfterSummary
        OptionsBehavior.CellHints = True
        OptionsSelection.HideSelection = True
        OptionsSelection.InvertSelect = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        object cxGridDBColumn1: TcxGridDBColumn
          Caption = 'Sales Int'
          DataBinding.FieldName = 'Sales_Initial'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 60
        end
        object tvRepYearlyFinalizedAmount: TcxGridDBColumn
          Caption = 'Shipped'
          DataBinding.FieldName = 'FinalizedAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvRepYearlyReworkCost: TcxGridDBColumn
          Caption = 'Rework Cost'
          DataBinding.FieldName = 'ReworkCost'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object cxGridDBColumn4: TcxGridDBColumn
          DataBinding.FieldName = 'Goal'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00%;(,0.00%)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvRepYearlyActual: TcxGridDBColumn
          DataBinding.FieldName = 'Actual'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00%;(,0.00%)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvRepMonthlyActualStylesGetContentStyle
          Width = 75
        end
        object cxGridDBColumn6: TcxGridDBColumn
          Caption = '% of Goal'
          DataBinding.FieldName = 'GoalPerc'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00%;(,0.00%)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvRepMonthlyActualStylesGetContentStyle
          Width = 75
        end
        object cxGridDBColumn7: TcxGridDBColumn
          Caption = 'Difference'
          DataBinding.FieldName = 'TheDifference'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = cxGridDBColumn7StylesGetContentStyle
          Width = 95
        end
      end
      object lvRepYearly: TcxGridLevel
        GridView = tvRepYearly
      end
    end
  end
  object JvCaptionPanel3: TJvCaptionPanel
    Left = 1207
    Top = 8
    Width = 615
    Height = 177
    AutoDrag = False
    Buttons = []
    Caption = 
      'Monthly Rework                                            <month' +
      '>      mm/dd/yy'
    CaptionColor = clBtnFace
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -19
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    CaptionHeight = 35
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object grdDeptMonthly: TcxGrid
      Left = 1
      Top = 36
      Width = 607
      Height = 134
      Align = alClient
      TabOrder = 0
      object tvDeptMonthly: TcxGridDBTableView
        OnEditing = tvRepMonthlyEditing
        DataController.DataSource = dsDeptMonthly
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'Dept'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvDeptMonthlyFinalizedAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvDeptMonthlyReworkCost
          end
          item
            Format = ',0.00%;(,0.00%)'
            Kind = skAverage
            Column = cxGridDBColumn11
          end
          item
            Format = ',0.00%;(,0.00%)'
            Kind = skAverage
            Column = tvDeptMonthlyActual
          end
          item
            Format = ',0.00%;(,0.00%)'
            Kind = skAverage
            Column = cxGridDBColumn13
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = cxGridDBColumn14
          end>
        DataController.Summary.OnAfterSummary = tvDeptMonthlyDataControllerSummaryAfterSummary
        OptionsBehavior.CellHints = True
        OptionsSelection.HideSelection = True
        OptionsSelection.InvertSelect = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        object cxGridDBColumn8: TcxGridDBColumn
          DataBinding.FieldName = 'Dept'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvDeptMonthlyFinalizedAmount: TcxGridDBColumn
          Caption = 'Shipped'
          DataBinding.FieldName = 'FinalizedAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvDeptMonthlyReworkCost: TcxGridDBColumn
          Caption = 'Rework Cost'
          DataBinding.FieldName = 'ErrorCost'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object cxGridDBColumn11: TcxGridDBColumn
          Caption = 'Goal'
          DataBinding.FieldName = 'KPIGoals'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00%;(,0.00%)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvDeptMonthlyActual: TcxGridDBColumn
          DataBinding.FieldName = 'Actual'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00%;(,0.00%)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvDeptMonthlyActualStylesGetContentStyle
          Width = 75
        end
        object cxGridDBColumn13: TcxGridDBColumn
          Caption = '% of Goal'
          DataBinding.FieldName = 'PercOfGoal'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00%;(,0.00%)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn14: TcxGridDBColumn
          Caption = 'Difference'
          DataBinding.FieldName = 'TheDifference'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
      end
      object lvDeptMonthly: TcxGridLevel
        GridView = tvDeptMonthly
      end
    end
  end
  object JvCaptionPanel4: TJvCaptionPanel
    Left = 1207
    Top = 191
    Width = 615
    Height = 202
    AutoDrag = False
    Buttons = []
    Caption = 
      'Year to Date Rework                                     <month> ' +
      '     mm/dd/yy'
    CaptionColor = clBtnFace
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -19
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    CaptionHeight = 35
    OutlookLook = True
    Resizable = False
    TabOrder = 3
    object grdDeptYearly: TcxGrid
      Left = 1
      Top = 36
      Width = 607
      Height = 159
      Align = alClient
      TabOrder = 0
      object tvDeptYearly: TcxGridDBTableView
        OnEditing = tvRepMonthlyEditing
        DataController.DataSource = dsDeptYearly
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.KeyFieldNames = 'Dept'
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvDeptYearlyFinalizedAmount
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = tvDeptYearlyReworkCost
          end
          item
            Format = ',0.00%;(,0.00%)'
            Kind = skAverage
            Column = cxGridDBColumn18
          end
          item
            Format = ',0.00%;(,0.00%)'
            Kind = skAverage
            Column = tvDeptYearlyActual
          end
          item
            Format = ',0.00%;(,0.00%)'
            Kind = skAverage
            Column = cxGridDBColumn20
          end
          item
            Format = '$,0;($,0)'
            Kind = skSum
            Column = cxGridDBColumn21
          end>
        DataController.Summary.OnAfterSummary = tvDeptYearlyDataControllerSummaryAfterSummary
        OptionsBehavior.CellHints = True
        OptionsSelection.HideSelection = True
        OptionsSelection.InvertSelect = False
        OptionsView.CellAutoHeight = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        object cxGridDBColumn15: TcxGridDBColumn
          DataBinding.FieldName = 'Dept'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvDeptYearlyFinalizedAmount: TcxGridDBColumn
          Caption = 'Shipped'
          DataBinding.FieldName = 'FinalizedAmount'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvDeptYearlyReworkCost: TcxGridDBColumn
          Caption = 'Rework Cost'
          DataBinding.FieldName = 'ErrorCost'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object cxGridDBColumn18: TcxGridDBColumn
          Caption = 'Goal'
          DataBinding.FieldName = 'KPIGoals'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00%;(,0.00%)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object tvDeptYearlyActual: TcxGridDBColumn
          DataBinding.FieldName = 'Actual'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00%;(,0.00%)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Styles.OnGetContentStyle = tvDeptMonthlyActualStylesGetContentStyle
          Width = 75
        end
        object cxGridDBColumn20: TcxGridDBColumn
          Caption = '% of Goal'
          DataBinding.FieldName = 'PercOfGoal'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = ',0.00%;(,0.00%)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 75
        end
        object cxGridDBColumn21: TcxGridDBColumn
          Caption = 'Difference'
          DataBinding.FieldName = 'TheDifference'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DisplayFormat = '$,0;($,0)'
          FooterAlignmentHorz = taCenter
          GroupSummaryAlignment = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
      end
      object lvDeptYearly: TcxGridLevel
        GridView = tvDeptYearly
      end
    end
  end
  object qryRepMonthly: TFDQuery
    Connection = dmSalesKPI.conMPCS
    SQL.Strings = (
      '--Monthly Rework'
      'DECLARE @REPORTDATE DATETIME = :ReportDate'
      ''
      'DECLARE @STARTDATE DATETIME'
      'DECLARE @ENDDATE DATETIME'
      
        'DECLARE @GOAL FLOAT = (SELECT SalesRework FROM ProductLinesMonth' +
        'lyKPI WHERE ProductlineID = 1 AND [Year] = YEAR(@REPORTDATE))'
      ''
      
        'SET @STARTDATE = CAST(MONTH(@REPORTDATE) AS VARCHAR(2))+'#39'/01/'#39'+C' +
        'AST(YEAR(@REPORTDATE) AS CHAR(4))'
      'SET @ENDDATE = @REPORTDATE'
      ''
      'SELECT JD.Sales_Initial'
      #9',SUM(Finalized_Sales_Amount) AS FinalizedAmount'
      #9',ISNULL(E.ErrorCost,0) AS ReworkCost'
      #9',@GOAL AS Goal'
      
        #9',ISNULL(CASE WHEN SUM(Finalized_Sales_Amount) = 0 THEN NULL ELS' +
        'E E.ErrorCost / SUM(Finalized_Sales_Amount) END * 100,0) AS Actu' +
        'al'
      #9',ISNULL(SUM(Finalized_Sales_Amount) * (@GOAL/100),0) AS Goal'
      
        #9',ISNULL(CASE WHEN (SUM(Finalized_Sales_Amount) * (@GOAL/100)) =' +
        ' 0 THEN NULL ELSE (E.ErrorCost / (SUM(Finalized_Sales_Amount) * ' +
        '(@GOAL/100))) * 100 END,0) AS GoalPerc'
      
        #9',ISNULL(E.ErrorCost - (SUM(Finalized_Sales_Amount) * (@GOAL/100' +
        ')),0) AS TheDifference'
      'FROM PCJobData JD'
      #9'LEFT OUTER JOIN '
      #9'(SELECT JD.Sales_Initial, SUM(CE.ErrorCost) AS ErrorCost'
      #9' FROM CompanyErrors CE'
      #9#9'INNER JOIN PCJobData JD ON JD.ID = CE.pcJobDataID'
      
        #9' WHERE CE.ErrorEntryCompleteDate BETWEEN @STARTDATE AND @ENDDAT' +
        'E'
      #9#9'AND CE.MainDept = 1'
      #9#9'AND CE.SubDept = 1'
      #9' GROUP BY JD.Sales_Initial'
      #9') E ON E.Sales_Initial = JD.Sales_Initial'
      'WHERE JD.Shipped BETWEEN @STARTDATE AND @ENDDATE'
      #9'AND JD.Sales_Initial IN '
      #9#9'(SELECT SalesRep '
      #9#9' FROM SalesReps '
      #9#9' WHERE Active = 1 '
      #9#9#9'AND IsSalesPerson = 1 '
      #9#9#9'AND LastJob > 0)'
      'GROUP BY JD.Sales_Initial, E.ErrorCost '
      'ORDER BY JD.Sales_Initial'
      ''
      ''
      '')
    Left = 80
    Top = 56
    ParamData = <
      item
        Name = 'REPORTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 46131d
      end>
  end
  object qryRepYearly: TFDQuery
    Connection = dmSalesKPI.conMPCS
    SQL.Strings = (
      '--Yearly Rework'
      ''
      'DECLARE @REPORTDATE DATETIME = :ReportDate'
      ''
      'DECLARE @STARTDATE DATETIME'
      'DECLARE @STARTYEAR DATETIME'
      'DECLARE @ENDDATE DATETIME'
      ''
      
        'SET @STARTDATE = CAST(MONTH(@REPORTDATE) AS VARCHAR(2))+'#39'/01/'#39'+C' +
        'AST(YEAR(@REPORTDATE) AS CHAR(4))'
      'SET @ENDDATE = @REPORTDATE'
      'SET @STARTYEAR = '#39'01/01/'#39'+CAST(YEAR(@REPORTDATE) AS CHAR(4))'
      ''
      
        'DECLARE @GOAL FLOAT = (SELECT SalesRework FROM ProductLinesMonth' +
        'lyKPI WHERE ProductlineID = 1 AND [Year] = YEAR(@REPORTDATE))'
      ''
      
        'SET @STARTDATE = CAST(MONTH(@REPORTDATE) AS VARCHAR(2))+'#39'/01/'#39'+C' +
        'AST(YEAR(@REPORTDATE) AS CHAR(4))'
      'SET @ENDDATE = @REPORTDATE'
      ''
      'SELECT JD.Sales_Initial'
      #9',ISNULL(SUM(Finalized_Sales_Amount),0) AS FinalizedAmount'
      #9',ISNULL(E.ErrorCost,0) AS ReworkCost'
      #9',ISNULL(@GOAL,0) AS Goal'
      
        #9',ISNULL(CASE WHEN SUM(Finalized_Sales_Amount) = 0 THEN NULL ELS' +
        'E E.ErrorCost / SUM(Finalized_Sales_Amount) END * 100,0) AS Actu' +
        'al'
      #9',ISNULL(SUM(Finalized_Sales_Amount) * (@GOAL/100),0) AS Goal'
      
        #9',ISNULL(CASE WHEN (SUM(Finalized_Sales_Amount) * (@GOAL/100)) =' +
        ' 0 THEN NULL ELSE (E.ErrorCost / (SUM(Finalized_Sales_Amount) * ' +
        '(@GOAL/100))) * 100 END,0) AS GoalPerc'
      
        #9',ISNULL(E.ErrorCost - (SUM(Finalized_Sales_Amount) * (@GOAL/100' +
        ')),0) AS TheDifference'
      'FROM PCJobData JD'
      #9'LEFT OUTER JOIN '
      #9'(SELECT JD.Sales_Initial, SUM(CE.ErrorCost) AS ErrorCost'
      #9' FROM CompanyErrors CE'
      #9#9'INNER JOIN PCJobData JD ON JD.ID = CE.pcJobDataID'
      
        #9' WHERE CE.ErrorEntryCompleteDate BETWEEN @STARTYEAR AND @ENDDAT' +
        'E'
      #9#9'AND CE.MainDept = 1'
      #9#9'AND CE.SubDept = 1'
      #9' GROUP BY JD.Sales_Initial'
      #9') E ON E.Sales_Initial = JD.Sales_Initial'
      'WHERE JD.Shipped BETWEEN @STARTYEAR AND @ENDDATE'
      #9'AND JD.Sales_Initial IN '
      #9#9'(SELECT SalesRep '
      #9#9' FROM SalesReps '
      #9#9' WHERE Active = 1 '
      #9#9#9'AND IsSalesPerson = 1 '
      #9#9#9'AND LastJob > 0)'
      'GROUP BY JD.Sales_Initial, E.ErrorCost'
      'ORDER BY JD.Sales_Initial')
    Left = 656
    Top = 296
    ParamData = <
      item
        Name = 'REPORTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 46131d
      end>
  end
  object qryDeptMonthly: TFDQuery
    Connection = dmSalesKPI.conMPCS
    SQL.Strings = (
      '--Monthly Dept Rework'
      'DECLARE @REPORTDATE DATETIME = :ReportDate'
      ''
      'DECLARE @STARTDATE DATETIME'
      'DECLARE @ENDDATE DATETIME'
      ''
      
        'SET @STARTDATE = CAST(MONTH(@REPORTDATE) AS VARCHAR(2))+'#39'/01/'#39'+C' +
        'AST(YEAR(@REPORTDATE) AS CHAR(4))'
      'SET @ENDDATE = @REPORTDATE'
      ''
      ''
      'SELECT E.Dept'
      #9',ISNULL(E.FinalizedAmount,0) AS FinalizedAmount'
      #9',ISNULL(E.ErrorCost,0) AS ErrorCost'
      #9',E.KPIGoals'
      #9',(E.ErrorCost / E.FinalizedAmount) * 100 AS Actual'
      
        #9',((E.ErrorCost / E.FinalizedAmount) / E.KPIGoals) * 10000 AS Pe' +
        'rcOfGoal'
      
        #9',E.ErrorCost - ((E.KPIGoals / 100) * E.FinalizedAmount) AS TheD' +
        'ifference'
      'FROM '
      #9'(SELECT '
      #9#9' CASE '
      #9#9#9'WHEN SD.Description = '#39'Custom Sales'#39' THEN '#39'Sales'#39
      
        #9#9#9'WHEN SD.Description = '#39'Custom Sales Engineering'#39' THEN '#39'Sales ' +
        'Eng'#39
      
        #9#9#9'WHEN SD.Description = '#39'Custom Design Engineering'#39' THEN '#39'Desig' +
        'n Eng'#39
      #9#9#9'ELSE SD.Description'
      #9#9#9'END AS Dept'
      #9#9',(CASE '
      
        #9#9#9'WHEN SD.Description = '#39'Custom Sales'#39' THEN (SELECT SalesRework' +
        ' FROM ProductLinesMonthlyKPI WHERE ProductlineID = 1 AND [Year] ' +
        '= YEAR(@REPORTDATE))'
      
        #9#9#9'WHEN SD.Description = '#39'Custom Sales Engineering'#39' THEN (SELECT' +
        ' SalesEngineeringRework FROM ProductLinesMonthlyKPI WHERE Produc' +
        'tlineID = 1 AND [Year] = YEAR(@REPORTDATE))'
      
        #9#9#9'WHEN SD.Description = '#39'Custom Design Engineering'#39' THEN (SELEC' +
        'T DesignEngineeringRework FROM ProductLinesMonthlyKPI WHERE Prod' +
        'uctlineID = 1 AND [Year] = YEAR(@REPORTDATE))'
      #9#9#9'END) AS KPIGoals'
      #9#9',S.*'
      #9'FROM ErrorDepartments D'
      #9#9'INNER JOIN ErrorSubDepartments SD ON SD.DeptID = D.DeptID'
      #9#9'LEFT OUTER JOIN '
      #9#9#9'(SELECT CE.MainDept, CE.SubDept'
      #9#9#9#9#9',SUM(CE.ErrorCost) AS ErrorCost'
      
        #9#9#9#9#9',(SELECT SUM(JD.Finalized_Sales_Amount) FROM PCJobData JD W' +
        'HERE Sales_Initial <> '#39'PD'#39' AND Shipped BETWEEN @STARTDATE AND @E' +
        'NDDATE) AS FinalizedAmount'
      #9#9#9'FROM CompanyErrors CE'
      #9#9#9#9'INNER JOIN PCJobData JD ON JD.ID = CE.pcJobDataID'
      
        #9#9#9'WHERE CAST(CE.ErrorEntryCompleteDate AS DATE) BETWEEN CAST(@S' +
        'TARTDATE AS DATE) AND CAST(@ENDDATE AS DATE)'
      #9#9#9#9'AND CE.MainDept = 1 AND CE.SubDept IN (1,3, 48)'
      
        #9#9#9'GROUP BY CE.MainDept, CE.SubDept) S ON S.MainDept = D.DeptID ' +
        'AND S.SubDept = SD.SubDeptID'
      #9'WHERE SubDeptID IN (1,3, 48)) E')
    Left = 1272
    Top = 72
    ParamData = <
      item
        Name = 'REPORTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 46131d
      end>
  end
  object qryDeptYearly: TFDQuery
    Connection = dmSalesKPI.conMPCS
    SQL.Strings = (
      '--Monthly Dept Rework'
      'DECLARE @REPORTDATE DATETIME = :ReportDate'
      ''
      'DECLARE @STARTDATE DATETIME'
      'DECLARE @STARTYEAR DATETIME'
      'DECLARE @ENDDATE DATETIME'
      ''
      
        'SET @STARTDATE = CAST(MONTH(@REPORTDATE) AS VARCHAR(2))+'#39'/01/'#39'+C' +
        'AST(YEAR(@REPORTDATE) AS CHAR(4))'
      'SET @ENDDATE = @REPORTDATE'
      'SET @STARTYEAR = '#39'01/01/'#39'+CAST(YEAR(@REPORTDATE) AS CHAR(4))'
      ''
      'SELECT D.Dept'
      #9',D.FinalizedAmount'
      #9',D.ErrorCost'
      #9',D.KPIGoals'
      #9',(D.ErrorCost / D.FinalizedAmount) * 100 AS Actual'
      
        #9',((D.ErrorCost / D.FinalizedAmount) / D.KPIGoals) * 10000 AS Pe' +
        'rcOfGoal'
      
        #9',D.ErrorCost - ((D.KPIGoals / 100) * D.FinalizedAmount) AS TheD' +
        'ifference'
      'FROM'
      #9'(SELECT CASE '
      #9#9#9'WHEN SD.Description = '#39'Custom Sales'#39' THEN '#39'Sales'#39
      
        #9#9#9'WHEN SD.Description = '#39'Custom Sales Engineering'#39' THEN '#39'Sales ' +
        'Eng'#39
      
        #9#9#9'WHEN SD.Description = '#39'Custom Design Engineering'#39' THEN '#39'Desig' +
        'n Eng'#39
      #9#9#9'ELSE SD.Description'
      #9#9#9'END AS Dept'
      #9#9',SUM(CE.ErrorCost) AS ErrorCost'
      
        #9#9',(SELECT SUM(JD.Finalized_Sales_Amount) FROM PCJobData JD WHER' +
        'E Sales_Initial <> '#39'PD'#39' AND Shipped BETWEEN @STARTYEAR AND @ENDD' +
        'ATE) AS FinalizedAmount'
      #9#9',(CASE '
      
        #9#9#9'WHEN SD.Description = '#39'Custom Sales'#39' THEN (SELECT SalesRework' +
        ' FROM ProductLinesMonthlyKPI WHERE ProductlineID = 1 AND [Year] ' +
        '= YEAR(@REPORTDATE))'
      
        #9#9#9'WHEN SD.Description = '#39'Custom Sales Engineering'#39' THEN (SELECT' +
        ' SalesEngineeringRework FROM ProductLinesMonthlyKPI WHERE Produc' +
        'tlineID = 1 AND [Year] = YEAR(@REPORTDATE))'
      
        #9#9#9'WHEN SD.Description = '#39'Custom Design Engineering'#39' THEN (SELEC' +
        'T DesignEngineeringRework FROM ProductLinesMonthlyKPI WHERE Prod' +
        'uctlineID = 1 AND [Year] = YEAR(@REPORTDATE))'
      #9#9' END) AS KPIGoals'
      #9'FROM CompanyErrors CE'
      #9#9'INNER JOIN PCJobData JD ON JD.ID = CE.pcJobDataID'
      #9#9'INNER JOIN ErrorDepartments D ON D.DeptID = CE.MainDept'
      
        #9#9'INNER JOIN ErrorSubDepartments SD ON SD.DeptID = CE.MainDept A' +
        'ND SD.SubDeptID = CE.SubDept AND SD.SubDeptID = CE.SubDept AND S' +
        'ubDeptID IN (1,3, 48)'
      #9'WHERE CE.ErrorEntryCompleteDate BETWEEN @STARTYEAR AND @ENDDATE'
      #9#9'AND CE.MainDept = 1'
      
        #9'GROUP BY CE.MainDept, CE.SubDept, D.Description, SD.Description' +
        ') D'
      '')
    Left = 1320
    Top = 264
    ParamData = <
      item
        Name = 'REPORTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 46131d
      end>
  end
  object dsRepMonthly: TDataSource
    DataSet = qryRepMonthly
    Left = 136
    Top = 56
  end
  object dsRepYearly: TDataSource
    DataSet = qryRepYearly
    Left = 696
    Top = 296
  end
  object dsDeptMonthly: TDataSource
    DataSet = qryDeptMonthly
    Left = 1304
    Top = 72
  end
  object dsDeptYearly: TDataSource
    DataSet = qryDeptYearly
    Left = 1352
    Top = 264
  end
end
