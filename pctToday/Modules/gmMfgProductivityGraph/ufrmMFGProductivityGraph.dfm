inherited frmMFGProductivityGraph: TfrmMFGProductivityGraph
  Left = 2104
  Top = 53
  Caption = 'Mfg Productivity Graph'
  ClientHeight = 716
  ClientWidth = 1110
  Position = poOwnerFormCenter
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1128
  ExplicitHeight = 757
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 697
    Width = 1110
    ExplicitTop = 697
    ExplicitWidth = 1110
  end
  object pnlToolBar: TPanel [1]
    Left = 0
    Top = 0
    Width = 1110
    Height = 49
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 176
      Height = 47
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmMFGProductivityGraph.ButtonImageList
      TabOrder = 0
      object btnDateRange: TToolButton
        Left = 0
        Top = 0
        Caption = 'Export to Excel'
        ImageIndex = 10
        ParentShowHint = False
        ShowHint = True
        Style = tbsTextButton
        OnClick = btnDateRangeClick
      end
      object ToolButton1: TToolButton
        Left = 39
        Top = 0
        Width = 8
        Caption = 'ToolButton1'
        ImageIndex = 11
        Style = tbsSeparator
      end
      object lblDateRange: TcxLabel
        Left = 47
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
        AnchorX = 106
        AnchorY = 19
      end
    end
    object cxRadioGroup1: TcxRadioGroup
      Left = 248
      Top = 1
      Alignment = alCenterCenter
      BiDiMode = bdRightToLeft
      ParentBiDiMode = False
      Properties.Columns = 4
      Properties.Items = <
        item
          Caption = 'Late'
        end
        item
          Caption = 'Future'
        end
        item
          Caption = 'Today'
        end
        item
          Caption = 'Productivity'
        end>
      ItemIndex = 3
      TabOrder = 1
      OnClick = cxRadioGroup1Click
      Height = 37
      Width = 425
    end
  end
  object ccProductivity: TdxChartControl [2]
    Left = 0
    Top = 49
    Width = 1110
    Height = 648
    Align = alClient
    Titles = <
      item
        Visible = False
      end>
    ToolTips.DefaultMode = Crosshair
    object dxChartXYDiagram1: TdxChartXYDiagram
      Legend.Title.Visible = False
      Axes.AxisX.Appearance.Thickness = 3.000000000000000000
      Axes.AxisX.Title.Appearance.FontOptions.Bold = False
      Axes.AxisX.Title.Visible = False
      Axes.AxisX.Title.Text = 'Week'
      Axes.AxisX.ValueLabels.Angle = 90.000000000000000000
      Axes.AxisY.Title.Visible = False
      object dxChartXYSeries1: TdxChartXYSeries
        Caption = 'Engineering'
        DataBindingType = 'DB'
        DataBinding.DataSource = dsEng
        DataBinding.ArgumentField.FieldName = 'ReportDate'
        DataBinding.ValueField.FieldName = 'ProductivityPercentage'
        EmptyPointsDisplayMode = Zero
        ViewType = 'Line'
        View.Appearance.StrokeOptions.Width = 5.000000000000000000
        View.Markers.Visible = True
        ColorSchemeIndex = 0
      end
      object dxChartXYSeries2: TdxChartXYSeries
        Caption = 'Milling'
        DataBindingType = 'DB'
        DataBinding.DataSource = dsMill
        DataBinding.ArgumentField.FieldName = 'ReportDate'
        DataBinding.ValueField.FieldName = 'ProductivityPercentage'
        EmptyPointsDisplayMode = Zero
        ViewType = 'Line'
        View.Appearance.StrokeOptions.Width = 5.000000000000000000
        View.Markers.Visible = True
        ColorSchemeIndex = 8
      end
      object dxChartXYSeries3: TdxChartXYSeries
        Caption = 'Face Frame'
        DataBindingType = 'DB'
        DataBinding.DataSource = dsFace
        DataBinding.ArgumentField.FieldName = 'ReportDate'
        DataBinding.ValueField.FieldName = 'ProductivityPercentage'
        EmptyPointsDisplayMode = Zero
        ViewType = 'Line'
        View.Appearance.StrokeOptions.Width = 5.000000000000000000
        View.Markers.Visible = True
        ColorSchemeIndex = 1
      end
      object dxChartXYSeries4: TdxChartXYSeries
        Caption = 'Nailing'
        DataBindingType = 'DB'
        DataBinding.DataSource = dsNail
        DataBinding.ArgumentField.FieldName = 'ReportDate'
        DataBinding.ValueField.FieldName = 'ProductivityPercentage'
        EmptyPointsDisplayMode = Zero
        ViewType = 'Line'
        View.Appearance.StrokeOptions.Width = 5.000000000000000000
        View.Markers.Visible = True
        ColorSchemeIndex = 2
      end
      object dxChartXYSeries5: TdxChartXYSeries
        Caption = 'Sanding'
        DataBindingType = 'DB'
        DataBinding.DataSource = dsSand
        DataBinding.ArgumentField.FieldName = 'ReportDate'
        DataBinding.ValueField.FieldName = 'ProductivityPercentage'
        EmptyPointsDisplayMode = Zero
        ViewType = 'Line'
        View.Appearance.StrokeOptions.Width = 5.000000000000000000
        View.Markers.Visible = True
        ColorSchemeIndex = 3
      end
      object dxChartXYSeries6: TdxChartXYSeries
        Caption = 'Doors'
        DataBindingType = 'DB'
        DataBinding.DataSource = dsDoors
        DataBinding.ArgumentField.FieldName = 'ReportDate'
        DataBinding.ValueField.FieldName = 'ProductivityPercentage'
        EmptyPointsDisplayMode = Zero
        ViewType = 'Line'
        View.Appearance.StrokeOptions.Width = 5.000000000000000000
        View.Markers.Visible = True
        ColorSchemeIndex = 4
      end
      object dxChartXYSeries7: TdxChartXYSeries
        Caption = 'Custom'
        DataBindingType = 'DB'
        DataBinding.DataSource = dsCustom
        DataBinding.ArgumentField.FieldName = 'ReportDate'
        DataBinding.ValueField.FieldName = 'ProductivityPercentage'
        EmptyPointsDisplayMode = Zero
        ViewType = 'Line'
        View.Appearance.StrokeOptions.Width = 5.000000000000000000
        View.Markers.Visible = True
        ColorSchemeIndex = 5
      end
      object dxChartXYSeries8: TdxChartXYSeries
        Caption = 'Finishing'
        DataBindingType = 'DB'
        DataBinding.DataSource = dsFinish
        DataBinding.ArgumentField.FieldName = 'ReportDate'
        DataBinding.ValueField.FieldName = 'ProductivityPercentage'
        EmptyPointsDisplayMode = Zero
        ViewType = 'Line'
        View.Appearance.StrokeOptions.Width = 5.000000000000000000
        View.Markers.Visible = True
        ColorSchemeIndex = 6
      end
      object dxChartXYSeries9: TdxChartXYSeries
        Caption = 'Final Assembly'
        DataBindingType = 'DB'
        DataBinding.DataSource = dsFinal
        DataBinding.ArgumentField.FieldName = 'ReportDate'
        DataBinding.ValueField.FieldName = 'ProductivityPercentage'
        EmptyPointsDisplayMode = Zero
        ViewType = 'Line'
        View.Appearance.StrokeOptions.Color = -8388353
        View.Appearance.StrokeOptions.Width = 5.000000000000000000
        View.Markers.Visible = True
        ColorSchemeIndex = 7
      end
      object dxChartXYSeries10: TdxChartXYSeries
        Caption = 'Storage'
        DataBindingType = 'DB'
        DataBinding.DataSource = dsStor
        DataBinding.ArgumentField.FieldName = 'ReportDate'
        DataBinding.ValueField.FieldName = 'ProductivityPercentage'
        EmptyPointsDisplayMode = Zero
        ViewType = 'Line'
        View.Appearance.StrokeOptions.Width = 5.000000000000000000
        View.Markers.Visible = True
        ColorSchemeIndex = 9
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
  object dsEng: TDataSource
    DataSet = qryEng
    Left = 80
    Top = 272
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 80
    Top = 104
  end
  object qryEng: TFDQuery
    Connection = dmMFGProductivityGraph.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @DEPARTMENT VARCHAR(100) = '#39'01 - Engineering'#39
      ''
      
        'DECLARE @TABLE TABLE (Department VARCHAR(50), [Date] VARCHAR(10)' +
        ', Today FLOAT, NotToday FLOAT, Late FLOAT)'
      
        'DECLARE @LATE TABLE (Department VARCHAR(50), [Date] VARCHAR(10),' +
        ' Late FLOAT)'
      ''
      'INSERT INTO @TABLE'
      'SELECT Department'
      #9',CONVERT(VARCHAR(10),TaskCompleteDate,120) AS [Date]'
      
        #9',SUM(CASE WHEN Schedule = '#39'(00) Today'#39' THEN ProdBaselineHrs END' +
        ') AS Today'
      
        #9',SUM(CASE WHEN Schedule <> '#39'(00) Today'#39' THEN ProdBaselineHrs EN' +
        'D) AS NotToday'
      #9',0'
      'FROM ChangeLog_MfgQuantities CL'
      
        #9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.ID' +
        ' = CL.JobID'
      
        'WHERE CONVERT(VARCHAR(10),TaskCompleteDate,120) BETWEEN CONVERT(' +
        'VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120' +
        ')'
      #9'AND JD.Part NOT LIKE ('#39'%R%'#39') AND JD.JobNum <> 999'
      #9'AND Department = @DEPARTMENT '
      'GROUP BY Department, CONVERT(VARCHAR(10),TaskCompleteDate,120)'
      ''
      'INSERT INTO @LATE'
      'SELECT MRL.Sort_Dept AS Department'
      #9',CONVERT(VARCHAR(10),MLT.TodayWas,120) AS [Date]'
      #9',SUM(MLT.RemainingQty/MLT.Baseline_UnitsPerHour) AS Late '
      'FROM Manuf_Late_Tasks MLT'
      
        #9'INNER JOIN Manuf_Reference_Labor MRL ON MRL.LaborID = MLT.Task_' +
        'ID'
      
        #9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.ID' +
        ' = MLT.JobID'
      
        'WHERE CONVERT(VARCHAR(10),MLT.TodayWas,120) BETWEEN CONVERT(VARC' +
        'HAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      #9'AND JD.Part NOT LIKE ('#39'%R%'#39') AND JD.JobNum <> 999 '
      #9'AND MRL.Sort_Dept = @DEPARTMENT'
      'GROUP BY MRL.Sort_Dept,CONVERT(VARCHAR(10),MLT.TodayWas,120)'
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
      'SELECT'
      #9' Department'
      
        #9',CONVERT(VARCHAR(11), CAST([Date] AS DATETIME), 106) AS ReportD' +
        'ate'
      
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
      'FROM @TABLE'
      
        #9'INNER JOIN Calendar C ON CONVERT(VARCHAR(10),C.CalendarDays,120' +
        ') = CONVERT(VARCHAR(10),CAST([Date] AS DATETIME),120) AND C.Offi' +
        'ceWorkdays = '#39'WorkDay'#39
      'ORDER BY [Date], Department'
      '')
    Left = 80
    Top = 216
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
  object qryFace: TFDQuery
    Connection = dmMFGProductivityGraph.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @DEPARTMENT VARCHAR(100) = '#39'03 - Face Frame'#39
      ''
      
        'DECLARE @TABLE TABLE (Department VARCHAR(50), [Date] VARCHAR(10)' +
        ', Today FLOAT, NotToday FLOAT, Late FLOAT)'
      
        'DECLARE @LATE TABLE (Department VARCHAR(50), [Date] VARCHAR(10),' +
        ' Late FLOAT)'
      ''
      'INSERT INTO @TABLE'
      'SELECT Department'
      #9',CONVERT(VARCHAR(10),TaskCompleteDate,120) AS [Date]'
      
        #9',SUM(CASE WHEN Schedule = '#39'(00) Today'#39' THEN ProdBaselineHrs END' +
        ') AS Today'
      
        #9',SUM(CASE WHEN Schedule <> '#39'(00) Today'#39' THEN ProdBaselineHrs EN' +
        'D) AS NotToday'
      #9',0'
      'FROM ChangeLog_MfgQuantities CL'
      
        #9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.ID' +
        ' = CL.JobID'
      
        'WHERE CONVERT(VARCHAR(10),TaskCompleteDate,120) BETWEEN CONVERT(' +
        'VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120' +
        ')'
      #9'AND JD.Part NOT LIKE ('#39'%R%'#39') AND JD.JobNum <> 999'
      #9'AND Department = @DEPARTMENT '
      'GROUP BY Department, CONVERT(VARCHAR(10),TaskCompleteDate,120)'
      ''
      'INSERT INTO @LATE'
      'SELECT MRL.Sort_Dept AS Department'
      #9',CONVERT(VARCHAR(10),MLT.TodayWas,120) AS [Date]'
      #9',SUM(MLT.RemainingQty/MLT.Baseline_UnitsPerHour) AS Late '
      'FROM Manuf_Late_Tasks MLT'
      
        #9'INNER JOIN Manuf_Reference_Labor MRL ON MRL.LaborID = MLT.Task_' +
        'ID'
      
        #9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.ID' +
        ' = MLT.JobID'
      
        'WHERE CONVERT(VARCHAR(10),MLT.TodayWas,120) BETWEEN CONVERT(VARC' +
        'HAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      #9'AND JD.Part NOT LIKE ('#39'%R%'#39') AND JD.JobNum <> 999 '
      #9'AND MRL.Sort_Dept = @DEPARTMENT'
      'GROUP BY MRL.Sort_Dept,CONVERT(VARCHAR(10),MLT.TodayWas,120)'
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
      'SELECT'
      #9' Department'
      
        #9',CONVERT(VARCHAR(11), CAST([Date] AS DATETIME), 106) AS ReportD' +
        'ate'
      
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
      'FROM @TABLE'
      
        #9'INNER JOIN Calendar C ON CONVERT(VARCHAR(10),C.CalendarDays,120' +
        ') = CONVERT(VARCHAR(10),CAST([Date] AS DATETIME),120) AND C.Offi' +
        'ceWorkdays = '#39'WorkDay'#39
      'ORDER BY [Date], Department'
      '')
    Left = 120
    Top = 216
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
  object dsFace: TDataSource
    DataSet = qryFace
    Left = 120
    Top = 272
  end
  object qryNail: TFDQuery
    Connection = dmMFGProductivityGraph.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @DEPARTMENT VARCHAR(100) = '#39'04 - Nailing'#39
      ''
      
        'DECLARE @TABLE TABLE (Department VARCHAR(50), [Date] VARCHAR(10)' +
        ', Today FLOAT, NotToday FLOAT, Late FLOAT)'
      
        'DECLARE @LATE TABLE (Department VARCHAR(50), [Date] VARCHAR(10),' +
        ' Late FLOAT)'
      ''
      'INSERT INTO @TABLE'
      'SELECT Department'
      #9',CONVERT(VARCHAR(10),TaskCompleteDate,120) AS [Date]'
      
        #9',SUM(CASE WHEN Schedule = '#39'(00) Today'#39' THEN ProdBaselineHrs END' +
        ') AS Today'
      
        #9',SUM(CASE WHEN Schedule <> '#39'(00) Today'#39' THEN ProdBaselineHrs EN' +
        'D) AS NotToday'
      #9',0'
      'FROM ChangeLog_MfgQuantities CL'
      
        #9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.ID' +
        ' = CL.JobID'
      
        'WHERE CONVERT(VARCHAR(10),TaskCompleteDate,120) BETWEEN CONVERT(' +
        'VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120' +
        ')'
      #9'AND JD.Part NOT LIKE ('#39'%R%'#39') AND JD.JobNum <> 999'
      #9'AND Department = @DEPARTMENT '
      'GROUP BY Department, CONVERT(VARCHAR(10),TaskCompleteDate,120)'
      ''
      'INSERT INTO @LATE'
      'SELECT MRL.Sort_Dept AS Department'
      #9',CONVERT(VARCHAR(10),MLT.TodayWas,120) AS [Date]'
      #9',SUM(MLT.RemainingQty/MLT.Baseline_UnitsPerHour) AS Late '
      'FROM Manuf_Late_Tasks MLT'
      
        #9'INNER JOIN Manuf_Reference_Labor MRL ON MRL.LaborID = MLT.Task_' +
        'ID'
      
        #9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.ID' +
        ' = MLT.JobID'
      
        'WHERE CONVERT(VARCHAR(10),MLT.TodayWas,120) BETWEEN CONVERT(VARC' +
        'HAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      #9'AND JD.Part NOT LIKE ('#39'%R%'#39') AND JD.JobNum <> 999 '
      #9'AND MRL.Sort_Dept = @DEPARTMENT'
      'GROUP BY MRL.Sort_Dept,CONVERT(VARCHAR(10),MLT.TodayWas,120)'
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
      'SELECT'
      #9' Department'
      
        #9',CONVERT(VARCHAR(11), CAST([Date] AS DATETIME), 106) AS ReportD' +
        'ate'
      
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
      'FROM @TABLE'
      
        #9'INNER JOIN Calendar C ON CONVERT(VARCHAR(10),C.CalendarDays,120' +
        ') = CONVERT(VARCHAR(10),CAST([Date] AS DATETIME),120) AND C.Offi' +
        'ceWorkdays = '#39'WorkDay'#39
      'ORDER BY [Date], Department'
      '')
    Left = 160
    Top = 216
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
  object dsNail: TDataSource
    DataSet = qryNail
    Left = 160
    Top = 272
  end
  object qrySand: TFDQuery
    Connection = dmMFGProductivityGraph.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @DEPARTMENT VARCHAR(100) = '#39'04.1 - Sanding'#39
      ''
      
        'DECLARE @TABLE TABLE (Department VARCHAR(50), [Date] VARCHAR(10)' +
        ', Today FLOAT, NotToday FLOAT, Late FLOAT)'
      
        'DECLARE @LATE TABLE (Department VARCHAR(50), [Date] VARCHAR(10),' +
        ' Late FLOAT)'
      ''
      'INSERT INTO @TABLE'
      'SELECT Department'
      #9',CONVERT(VARCHAR(10),TaskCompleteDate,120) AS [Date]'
      
        #9',SUM(CASE WHEN Schedule = '#39'(00) Today'#39' THEN ProdBaselineHrs END' +
        ') AS Today'
      
        #9',SUM(CASE WHEN Schedule <> '#39'(00) Today'#39' THEN ProdBaselineHrs EN' +
        'D) AS NotToday'
      #9',0'
      'FROM ChangeLog_MfgQuantities CL'
      
        #9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.ID' +
        ' = CL.JobID'
      
        'WHERE CONVERT(VARCHAR(10),TaskCompleteDate,120) BETWEEN CONVERT(' +
        'VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120' +
        ')'
      #9'AND JD.Part NOT LIKE ('#39'%R%'#39') AND JD.JobNum <> 999'
      #9'AND Department = @DEPARTMENT '
      'GROUP BY Department, CONVERT(VARCHAR(10),TaskCompleteDate,120)'
      ''
      'INSERT INTO @LATE'
      'SELECT MRL.Sort_Dept AS Department'
      #9',CONVERT(VARCHAR(10),MLT.TodayWas,120) AS [Date]'
      #9',SUM(MLT.RemainingQty/MLT.Baseline_UnitsPerHour) AS Late '
      'FROM Manuf_Late_Tasks MLT'
      
        #9'INNER JOIN Manuf_Reference_Labor MRL ON MRL.LaborID = MLT.Task_' +
        'ID'
      
        #9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.ID' +
        ' = MLT.JobID'
      
        'WHERE CONVERT(VARCHAR(10),MLT.TodayWas,120) BETWEEN CONVERT(VARC' +
        'HAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      #9'AND JD.Part NOT LIKE ('#39'%R%'#39') AND JD.JobNum <> 999 '
      #9'AND MRL.Sort_Dept = @DEPARTMENT'
      'GROUP BY MRL.Sort_Dept,CONVERT(VARCHAR(10),MLT.TodayWas,120)'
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
      'SELECT'
      #9' Department'
      
        #9',CONVERT(VARCHAR(11), CAST([Date] AS DATETIME), 106) AS ReportD' +
        'ate'
      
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
      'FROM @TABLE'
      
        #9'INNER JOIN Calendar C ON CONVERT(VARCHAR(10),C.CalendarDays,120' +
        ') = CONVERT(VARCHAR(10),CAST([Date] AS DATETIME),120) AND C.Offi' +
        'ceWorkdays = '#39'WorkDay'#39
      'ORDER BY [Date], Department'
      '')
    Left = 200
    Top = 216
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
  object dsSand: TDataSource
    DataSet = qrySand
    Left = 200
    Top = 272
  end
  object qryDoors: TFDQuery
    Connection = dmMFGProductivityGraph.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @DEPARTMENT VARCHAR(100) = '#39'05 - Door'#39
      ''
      
        'DECLARE @TABLE TABLE (Department VARCHAR(50), [Date] VARCHAR(10)' +
        ', Today FLOAT, NotToday FLOAT, Late FLOAT)'
      
        'DECLARE @LATE TABLE (Department VARCHAR(50), [Date] VARCHAR(10),' +
        ' Late FLOAT)'
      ''
      'INSERT INTO @TABLE'
      'SELECT Department'
      #9',CONVERT(VARCHAR(10),TaskCompleteDate,120) AS [Date]'
      
        #9',SUM(CASE WHEN Schedule = '#39'(00) Today'#39' THEN ProdBaselineHrs END' +
        ') AS Today'
      
        #9',SUM(CASE WHEN Schedule <> '#39'(00) Today'#39' THEN ProdBaselineHrs EN' +
        'D) AS NotToday'
      #9',0'
      'FROM ChangeLog_MfgQuantities CL'
      
        #9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.ID' +
        ' = CL.JobID'
      
        'WHERE CONVERT(VARCHAR(10),TaskCompleteDate,120) BETWEEN CONVERT(' +
        'VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120' +
        ')'
      #9'AND JD.Part NOT LIKE ('#39'%R%'#39') AND JD.JobNum <> 999'
      #9'AND Department = @DEPARTMENT '
      'GROUP BY Department, CONVERT(VARCHAR(10),TaskCompleteDate,120)'
      ''
      'INSERT INTO @LATE'
      'SELECT MRL.Sort_Dept AS Department'
      #9',CONVERT(VARCHAR(10),MLT.TodayWas,120) AS [Date]'
      #9',SUM(MLT.RemainingQty/MLT.Baseline_UnitsPerHour) AS Late '
      'FROM Manuf_Late_Tasks MLT'
      
        #9'INNER JOIN Manuf_Reference_Labor MRL ON MRL.LaborID = MLT.Task_' +
        'ID'
      
        #9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.ID' +
        ' = MLT.JobID'
      
        'WHERE CONVERT(VARCHAR(10),MLT.TodayWas,120) BETWEEN CONVERT(VARC' +
        'HAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      #9'AND JD.Part NOT LIKE ('#39'%R%'#39') AND JD.JobNum <> 999 '
      #9'AND MRL.Sort_Dept = @DEPARTMENT'
      'GROUP BY MRL.Sort_Dept,CONVERT(VARCHAR(10),MLT.TodayWas,120)'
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
      'SELECT'
      #9' Department'
      
        #9',CONVERT(VARCHAR(11), CAST([Date] AS DATETIME), 106) AS ReportD' +
        'ate'
      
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
      'FROM @TABLE'
      
        #9'INNER JOIN Calendar C ON CONVERT(VARCHAR(10),C.CalendarDays,120' +
        ') = CONVERT(VARCHAR(10),CAST([Date] AS DATETIME),120) AND C.Offi' +
        'ceWorkdays = '#39'WorkDay'#39
      'ORDER BY [Date], Department'
      '')
    Left = 240
    Top = 216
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
  object dsDoors: TDataSource
    DataSet = qryDoors
    Left = 240
    Top = 272
  end
  object qryCustom: TFDQuery
    Connection = dmMFGProductivityGraph.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @DEPARTMENT VARCHAR(100) = '#39'06 - Custom'#39
      ''
      
        'DECLARE @TABLE TABLE (Department VARCHAR(50), [Date] VARCHAR(10)' +
        ', Today FLOAT, NotToday FLOAT, Late FLOAT)'
      
        'DECLARE @LATE TABLE (Department VARCHAR(50), [Date] VARCHAR(10),' +
        ' Late FLOAT)'
      ''
      'INSERT INTO @TABLE'
      'SELECT Department'
      #9',CONVERT(VARCHAR(10),TaskCompleteDate,120) AS [Date]'
      
        #9',SUM(CASE WHEN Schedule = '#39'(00) Today'#39' THEN ProdBaselineHrs END' +
        ') AS Today'
      
        #9',SUM(CASE WHEN Schedule <> '#39'(00) Today'#39' THEN ProdBaselineHrs EN' +
        'D) AS NotToday'
      #9',0'
      'FROM ChangeLog_MfgQuantities CL'
      
        #9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.ID' +
        ' = CL.JobID'
      
        'WHERE CONVERT(VARCHAR(10),TaskCompleteDate,120) BETWEEN CONVERT(' +
        'VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120' +
        ')'
      #9'AND JD.Part NOT LIKE ('#39'%R%'#39') AND JD.JobNum <> 999'
      #9'AND Department = @DEPARTMENT '
      'GROUP BY Department, CONVERT(VARCHAR(10),TaskCompleteDate,120)'
      ''
      'INSERT INTO @LATE'
      'SELECT MRL.Sort_Dept AS Department'
      #9',CONVERT(VARCHAR(10),MLT.TodayWas,120) AS [Date]'
      #9',SUM(MLT.RemainingQty/MLT.Baseline_UnitsPerHour) AS Late '
      'FROM Manuf_Late_Tasks MLT'
      
        #9'INNER JOIN Manuf_Reference_Labor MRL ON MRL.LaborID = MLT.Task_' +
        'ID'
      
        #9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.ID' +
        ' = MLT.JobID'
      
        'WHERE CONVERT(VARCHAR(10),MLT.TodayWas,120) BETWEEN CONVERT(VARC' +
        'HAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      #9'AND JD.Part NOT LIKE ('#39'%R%'#39') AND JD.JobNum <> 999 '
      #9'AND MRL.Sort_Dept = @DEPARTMENT'
      'GROUP BY MRL.Sort_Dept,CONVERT(VARCHAR(10),MLT.TodayWas,120)'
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
      'SELECT'
      #9' Department'
      
        #9',CONVERT(VARCHAR(11), CAST([Date] AS DATETIME), 106) AS ReportD' +
        'ate'
      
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
      'FROM @TABLE'
      
        #9'INNER JOIN Calendar C ON CONVERT(VARCHAR(10),C.CalendarDays,120' +
        ') = CONVERT(VARCHAR(10),CAST([Date] AS DATETIME),120) AND C.Offi' +
        'ceWorkdays = '#39'WorkDay'#39
      'ORDER BY [Date], Department'
      '')
    Left = 280
    Top = 216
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
  object dsCustom: TDataSource
    DataSet = qryCustom
    Left = 280
    Top = 272
  end
  object qryFinish: TFDQuery
    Connection = dmMFGProductivityGraph.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @DEPARTMENT VARCHAR(100) = '#39'07 - Finishing'#39
      ''
      
        'DECLARE @TABLE TABLE (Department VARCHAR(50), [Date] VARCHAR(10)' +
        ', Today FLOAT, NotToday FLOAT, Late FLOAT)'
      
        'DECLARE @LATE TABLE (Department VARCHAR(50), [Date] VARCHAR(10),' +
        ' Late FLOAT)'
      ''
      'INSERT INTO @TABLE'
      'SELECT Department'
      #9',CONVERT(VARCHAR(10),TaskCompleteDate,120) AS [Date]'
      
        #9',SUM(CASE WHEN Schedule = '#39'(00) Today'#39' THEN ProdBaselineHrs END' +
        ') AS Today'
      
        #9',SUM(CASE WHEN Schedule <> '#39'(00) Today'#39' THEN ProdBaselineHrs EN' +
        'D) AS NotToday'
      #9',0'
      'FROM ChangeLog_MfgQuantities CL'
      
        #9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.ID' +
        ' = CL.JobID'
      
        'WHERE CONVERT(VARCHAR(10),TaskCompleteDate,120) BETWEEN CONVERT(' +
        'VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120' +
        ')'
      #9'AND JD.Part NOT LIKE ('#39'%R%'#39') AND JD.JobNum <> 999'
      #9'AND Department = @DEPARTMENT '
      'GROUP BY Department, CONVERT(VARCHAR(10),TaskCompleteDate,120)'
      ''
      'INSERT INTO @LATE'
      'SELECT MRL.Sort_Dept AS Department'
      #9',CONVERT(VARCHAR(10),MLT.TodayWas,120) AS [Date]'
      #9',SUM(MLT.RemainingQty/MLT.Baseline_UnitsPerHour) AS Late '
      'FROM Manuf_Late_Tasks MLT'
      
        #9'INNER JOIN Manuf_Reference_Labor MRL ON MRL.LaborID = MLT.Task_' +
        'ID'
      
        #9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.ID' +
        ' = MLT.JobID'
      
        'WHERE CONVERT(VARCHAR(10),MLT.TodayWas,120) BETWEEN CONVERT(VARC' +
        'HAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      #9'AND JD.Part NOT LIKE ('#39'%R%'#39') AND JD.JobNum <> 999 '
      #9'AND MRL.Sort_Dept = @DEPARTMENT'
      'GROUP BY MRL.Sort_Dept,CONVERT(VARCHAR(10),MLT.TodayWas,120)'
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
      'SELECT'
      #9' Department'
      
        #9',CONVERT(VARCHAR(11), CAST([Date] AS DATETIME), 106) AS ReportD' +
        'ate'
      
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
      'FROM @TABLE'
      
        #9'INNER JOIN Calendar C ON CONVERT(VARCHAR(10),C.CalendarDays,120' +
        ') = CONVERT(VARCHAR(10),CAST([Date] AS DATETIME),120) AND C.Offi' +
        'ceWorkdays = '#39'WorkDay'#39
      'ORDER BY [Date], Department'
      '')
    Left = 320
    Top = 216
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
  object dsFinish: TDataSource
    DataSet = qryFinish
    Left = 320
    Top = 272
  end
  object qryFinal: TFDQuery
    Connection = dmMFGProductivityGraph.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @DEPARTMENT VARCHAR(100) = '#39'08 - Final Assembly'#39
      ''
      
        'DECLARE @TABLE TABLE (Department VARCHAR(50), [Date] VARCHAR(10)' +
        ', Today FLOAT, NotToday FLOAT, Late FLOAT)'
      
        'DECLARE @LATE TABLE (Department VARCHAR(50), [Date] VARCHAR(10),' +
        ' Late FLOAT)'
      ''
      'INSERT INTO @TABLE'
      'SELECT Department'
      #9',CONVERT(VARCHAR(10),TaskCompleteDate,120) AS [Date]'
      
        #9',SUM(CASE WHEN Schedule = '#39'(00) Today'#39' THEN ProdBaselineHrs END' +
        ') AS Today'
      
        #9',SUM(CASE WHEN Schedule <> '#39'(00) Today'#39' THEN ProdBaselineHrs EN' +
        'D) AS NotToday'
      #9',0'
      'FROM ChangeLog_MfgQuantities CL'
      
        #9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.ID' +
        ' = CL.JobID'
      
        'WHERE CONVERT(VARCHAR(10),TaskCompleteDate,120) BETWEEN CONVERT(' +
        'VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120' +
        ')'
      #9'AND JD.Part NOT LIKE ('#39'%R%'#39') AND JD.JobNum <> 999'
      #9'AND Department = @DEPARTMENT '
      'GROUP BY Department, CONVERT(VARCHAR(10),TaskCompleteDate,120)'
      ''
      'INSERT INTO @LATE'
      'SELECT MRL.Sort_Dept AS Department'
      #9',CONVERT(VARCHAR(10),MLT.TodayWas,120) AS [Date]'
      #9',SUM(MLT.RemainingQty/MLT.Baseline_UnitsPerHour) AS Late '
      'FROM Manuf_Late_Tasks MLT'
      
        #9'INNER JOIN Manuf_Reference_Labor MRL ON MRL.LaborID = MLT.Task_' +
        'ID'
      
        #9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.ID' +
        ' = MLT.JobID'
      
        'WHERE CONVERT(VARCHAR(10),MLT.TodayWas,120) BETWEEN CONVERT(VARC' +
        'HAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      #9'AND JD.Part NOT LIKE ('#39'%R%'#39') AND JD.JobNum <> 999 '
      #9'AND MRL.Sort_Dept = @DEPARTMENT'
      'GROUP BY MRL.Sort_Dept,CONVERT(VARCHAR(10),MLT.TodayWas,120)'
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
      'SELECT'
      #9' Department'
      
        #9',CONVERT(VARCHAR(11), CAST([Date] AS DATETIME), 106) AS ReportD' +
        'ate'
      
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
      'FROM @TABLE'
      
        #9'INNER JOIN Calendar C ON CONVERT(VARCHAR(10),C.CalendarDays,120' +
        ') = CONVERT(VARCHAR(10),CAST([Date] AS DATETIME),120) AND C.Offi' +
        'ceWorkdays = '#39'WorkDay'#39
      'ORDER BY [Date], Department')
    Left = 360
    Top = 216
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
  object dsFinal: TDataSource
    DataSet = qryFinal
    Left = 360
    Top = 272
  end
  object qryMill: TFDQuery
    Connection = dmMFGProductivityGraph.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @DEPARTMENT VARCHAR(100) = '#39'02 - Milling'#39
      ''
      
        'DECLARE @TABLE TABLE (Department VARCHAR(50), [Date] VARCHAR(10)' +
        ', Today FLOAT, NotToday FLOAT, Late FLOAT)'
      
        'DECLARE @LATE TABLE (Department VARCHAR(50), [Date] VARCHAR(10),' +
        ' Late FLOAT)'
      ''
      'INSERT INTO @TABLE'
      'SELECT Department'
      #9',CONVERT(VARCHAR(10),TaskCompleteDate,120) AS [Date]'
      
        #9',SUM(CASE WHEN Schedule = '#39'(00) Today'#39' THEN ProdBaselineHrs END' +
        ') AS Today'
      
        #9',SUM(CASE WHEN Schedule <> '#39'(00) Today'#39' THEN ProdBaselineHrs EN' +
        'D) AS NotToday'
      #9',0'
      'FROM ChangeLog_MfgQuantities CL'
      
        #9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.ID' +
        ' = CL.JobID'
      
        'WHERE CONVERT(VARCHAR(10),TaskCompleteDate,120) BETWEEN CONVERT(' +
        'VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120' +
        ')'
      #9'AND JD.Part NOT LIKE ('#39'%R%'#39') AND JD.JobNum <> 999'
      #9'AND Department = @DEPARTMENT '
      'GROUP BY Department, CONVERT(VARCHAR(10),TaskCompleteDate,120)'
      ''
      'INSERT INTO @LATE'
      'SELECT MRL.Sort_Dept AS Department'
      #9',CONVERT(VARCHAR(10),MLT.TodayWas,120) AS [Date]'
      #9',SUM(MLT.RemainingQty/MLT.Baseline_UnitsPerHour) AS Late '
      'FROM Manuf_Late_Tasks MLT'
      
        #9'INNER JOIN Manuf_Reference_Labor MRL ON MRL.LaborID = MLT.Task_' +
        'ID'
      
        #9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.ID' +
        ' = MLT.JobID'
      
        'WHERE CONVERT(VARCHAR(10),MLT.TodayWas,120) BETWEEN CONVERT(VARC' +
        'HAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      #9'AND JD.Part NOT LIKE ('#39'%R%'#39') AND JD.JobNum <> 999 '
      #9'AND MRL.Sort_Dept = @DEPARTMENT'
      'GROUP BY MRL.Sort_Dept,CONVERT(VARCHAR(10),MLT.TodayWas,120)'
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
      'SELECT'
      #9' Department'
      
        #9',CONVERT(VARCHAR(11), CAST([Date] AS DATETIME), 106) AS ReportD' +
        'ate'
      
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
      'FROM @TABLE'
      
        #9'INNER JOIN Calendar C ON CONVERT(VARCHAR(10),C.CalendarDays,120' +
        ') = CONVERT(VARCHAR(10),CAST([Date] AS DATETIME),120) AND C.Offi' +
        'ceWorkdays = '#39'WorkDay'#39
      'ORDER BY [Date], Department'
      '')
    Left = 408
    Top = 216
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
  object dsMill: TDataSource
    DataSet = qryMill
    Left = 408
    Top = 272
  end
  object qryStor: TFDQuery
    Connection = dmMFGProductivityGraph.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'DECLARE @DEPARTMENT VARCHAR(100) = '#39'10 - Storage'#39
      ''
      
        'DECLARE @TABLE TABLE (Department VARCHAR(50), [Date] VARCHAR(10)' +
        ', Today FLOAT, NotToday FLOAT, Late FLOAT)'
      
        'DECLARE @LATE TABLE (Department VARCHAR(50), [Date] VARCHAR(10),' +
        ' Late FLOAT)'
      ''
      'INSERT INTO @TABLE'
      'SELECT Department'
      #9',CONVERT(VARCHAR(10),TaskCompleteDate,120) AS [Date]'
      
        #9',SUM(CASE WHEN Schedule = '#39'(00) Today'#39' THEN ProdBaselineHrs END' +
        ') AS Today'
      
        #9',SUM(CASE WHEN Schedule <> '#39'(00) Today'#39' THEN ProdBaselineHrs EN' +
        'D) AS NotToday'
      #9',0'
      'FROM ChangeLog_MfgQuantities CL'
      
        #9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.ID' +
        ' = CL.JobID'
      
        'WHERE CONVERT(VARCHAR(10),TaskCompleteDate,120) BETWEEN CONVERT(' +
        'VARCHAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120' +
        ')'
      #9'AND JD.Part NOT LIKE ('#39'%R%'#39') AND JD.JobNum <> 999'
      #9'AND Department = @DEPARTMENT '
      'GROUP BY Department, CONVERT(VARCHAR(10),TaskCompleteDate,120)'
      ''
      'INSERT INTO @LATE'
      'SELECT MRL.Sort_Dept AS Department'
      #9',CONVERT(VARCHAR(10),MLT.TodayWas,120) AS [Date]'
      #9',SUM(MLT.RemainingQty/MLT.Baseline_UnitsPerHour) AS Late '
      'FROM Manuf_Late_Tasks MLT'
      
        #9'INNER JOIN Manuf_Reference_Labor MRL ON MRL.LaborID = MLT.Task_' +
        'ID'
      
        #9'INNER JOIN (SELECT ID, JobNum, Part FROM PCJobData) JD ON JD.ID' +
        ' = MLT.JobID'
      
        'WHERE CONVERT(VARCHAR(10),MLT.TodayWas,120) BETWEEN CONVERT(VARC' +
        'HAR(10),@STARTDATE,120) AND CONVERT(VARCHAR(10),@ENDDATE,120)'
      #9'AND JD.Part NOT LIKE ('#39'%R%'#39') AND JD.JobNum <> 999 '
      #9'AND MRL.Sort_Dept = @DEPARTMENT'
      'GROUP BY MRL.Sort_Dept,CONVERT(VARCHAR(10),MLT.TodayWas,120)'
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
      'SELECT'
      #9' Department'
      
        #9',CONVERT(VARCHAR(11), CAST([Date] AS DATETIME), 106) AS ReportD' +
        'ate'
      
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
      'FROM @TABLE'
      
        #9'INNER JOIN Calendar C ON CONVERT(VARCHAR(10),C.CalendarDays,120' +
        ') = CONVERT(VARCHAR(10),CAST([Date] AS DATETIME),120) AND C.Offi' +
        'ceWorkdays = '#39'WorkDay'#39
      'ORDER BY [Date], Department'
      '')
    Left = 456
    Top = 216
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
  object dsStor: TDataSource
    DataSet = qryStor
    Left = 456
    Top = 272
  end
end
