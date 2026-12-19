object frmGreenFolderComplete: TfrmGreenFolderComplete
  Left = 0
  Top = 0
  BorderStyle = bsSingle
  Caption = 'Green Folder Complete'
  ClientHeight = 735
  ClientWidth = 1701
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  WindowState = wsMaximized
  OnShow = FormShow
  TextHeight = 15
  object Splitter1: TSplitter
    Left = 601
    Top = 0
    Height = 735
    ExplicitLeft = 632
    ExplicitTop = 232
    ExplicitHeight = 100
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 601
    Height = 735
    Align = alLeft
    TabOrder = 0
    object grdGFC: TcxGrid
      Left = 1
      Top = 1
      Width = 599
      Height = 733
      Align = alClient
      TabOrder = 0
      object tvGFC: TcxGridDBTableView
        OnEditing = tvGFCEditing
        DataController.DataSource = dsGFC
        OptionsSelection.InvertSelect = False
        OptionsView.CellAutoHeight = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.Header = dmSalesKPI.styBold
        object tvGFCWeekEndDate: TcxGridDBColumn
          Caption = 'WK Ending'
          DataBinding.FieldName = 'WeekEndDate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taRightJustify
          Properties.DisplayFormat = 'mm/dd/yy'
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 66
        end
        object tvGFCCSGFC: TcxGridDBColumn
          Caption = 'Custom GFC'
          DataBinding.FieldName = 'CSGFC'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DisplayFormat = '$,0;($,0)'
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvGFCCSBacklog: TcxGridDBColumn
          Caption = 'Custom Back Log'
          DataBinding.FieldName = 'CSBacklog'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DisplayFormat = '$,0;($,0)'
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvGFCPDGFC: TcxGridDBColumn
          Caption = 'PD GFC'
          DataBinding.FieldName = 'PDGFC'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DisplayFormat = '$,0;($,0)'
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvGFCPDBacklog: TcxGridDBColumn
          Caption = 'PD Back Log'
          DataBinding.FieldName = 'PDBacklog'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.DisplayFormat = '$,0;($,0)'
          HeaderAlignmentHorz = taCenter
          Width = 85
        end
        object tvGFCCSPD: TcxGridDBColumn
          Caption = 'Total GFC Custom & Production'
          DataBinding.ValueType = 'Currency'
          DataBinding.Expression = #1'[Custom GFC]+[PD GFC]'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taRightJustify
          Properties.DisplayFormat = '$,0;($,0)'
          HeaderAlignmentHorz = taCenter
          Width = 95
        end
        object tvGFCCSPDBacklog: TcxGridDBColumn
          Caption = 'Total Back Log Custom & Production'
          DataBinding.ValueType = 'Currency'
          DataBinding.Expression = #1'[Custom Back Log]+[PD Back Log]'
          PropertiesClassName = 'TcxCurrencyEditProperties'
          Properties.Alignment.Horz = taRightJustify
          Properties.DisplayFormat = '$,0;($,0)'
          HeaderAlignmentHorz = taCenter
          Width = 94
        end
      end
      object lvGFC: TcxGridLevel
        GridView = tvGFC
      end
    end
  end
  object Panel2: TPanel
    Left = 604
    Top = 0
    Width = 1097
    Height = 735
    Align = alClient
    TabOrder = 1
    ExplicitLeft = 760
    ExplicitWidth = 941
    object dxChartControl3: TdxChartControl
      Left = 1
      Top = 1
      Width = 1095
      Height = 472
      Align = alTop
      Legend.Title.Appearance.FontOptions.Bold = True
      Legend.Title.Alignment = Center
      Legend.Title.Position = Top
      Titles = <>
      ExplicitWidth = 1098
      object dxChartXYDiagram2: TdxChartXYDiagram
        Title.Appearance.FontOptions.Bold = True
        Title.Appearance.TextColor = -16777216
        Title.Visible = False
        Axes.AxisX.ValueLabels.Appearance.Border = bFalse
        Axes.AxisX.ValueLabels.Appearance.FontOptions.Bold = False
        Axes.AxisX.ValueLabels.Angle = 270.000000000000000000
        Axes.AxisX.ValueLabels.TextFormat = '{A:mm/dd/yy}'
        Axes.AxisY.ValueLabels.TextFormat = '{A:$###,###,###}'
        object dxChartXYSeries2: TdxChartXYSeries
          Caption = 'Custom GFC'
          DataBindingType = 'DB'
          DataBinding.DataSource = dsGFC
          DataBinding.ArgumentField.FieldName = 'WeekEndDate'
          DataBinding.ValueField.FieldName = 'CSGFC'
          ViewType = 'Bar'
          View.Appearance.StrokeOptions.Color = -13924638
          ShowInLegend = Diagram
          ColorSchemeIndex = 0
        end
        object dxChartControl3XYSeries1: TdxChartXYSeries
          Caption = 'PD GFC'
          DataBindingType = 'DB'
          DataBinding.DataSource = dsGFC
          DataBinding.ArgumentField.FieldName = 'WeekEndDate'
          DataBinding.ValueField.FieldName = 'PDGFC'
          ViewType = 'Bar'
          ShowInLegend = Diagram
          ColorSchemeIndex = 1
        end
      end
    end
    object dxChartControl4: TdxChartControl
      Left = 1
      Top = 473
      Width = 1095
      Height = 261
      Align = alClient
      Legend.Title.Appearance.FontOptions.Bold = True
      Legend.Title.Alignment = Center
      Legend.Title.Position = Top
      Titles = <>
      ExplicitWidth = 1098
      object dxChartXYDiagram3: TdxChartXYDiagram
        Title.Appearance.FontOptions.Bold = True
        Title.Appearance.TextColor = -16777216
        Title.Visible = False
        Axes.AxisX.ValueLabels.Appearance.Border = bFalse
        Axes.AxisX.ValueLabels.Appearance.FontOptions.Bold = False
        Axes.AxisX.ValueLabels.Angle = 270.000000000000000000
        Axes.AxisX.ValueLabels.TextFormat = '{A:mm/dd/yy}'
        Axes.AxisY.ValueLabels.TextFormat = '{A:$###,###,###}'
        object dxChartXYSeries3: TdxChartXYSeries
          Caption = 'Custom Back Log'
          DataBindingType = 'DB'
          DataBinding.DataSource = dsGFC
          DataBinding.ArgumentField.FieldName = 'WeekEndDate'
          DataBinding.ValueField.FieldName = 'CSBacklog'
          ViewType = 'Bar'
          View.Appearance.StrokeOptions.Color = -13924638
          ShowInLegend = Diagram
          ColorSchemeIndex = 0
        end
        object dxChartXYSeries4: TdxChartXYSeries
          Caption = 'PD Back Log'
          DataBindingType = 'DB'
          DataBinding.DataSource = dsGFC
          DataBinding.ArgumentField.FieldName = 'WeekEndDate'
          DataBinding.ValueField.FieldName = 'PDBacklog'
          ViewType = 'Bar'
          ShowInLegend = Diagram
          ColorSchemeIndex = 1
        end
      end
    end
  end
  object qryGFC: TFDQuery
    Connection = dmSalesKPI.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @REPORTDATE DATETIME = :ReportDate'
      
        'DECLARE @TABLE TABLE (WeekEndDate DATETIME, CSGFC MONEY, CSBackl' +
        'og MONEY, PDGFC MONEY, PDBacklog MONEY) '
      ''
      'DECLARE @STARTYEAR DATETIME'
      'SET @STARTYEAR = '#39'01/01/'#39'+CAST(YEAR(GETDATE()) AS CHAR(4))'
      'SET DATEFIRST 1; -- 7 = Sunday, 1 = Monday'
      ''
      '-- Custom GFC'
      ';WITH CGFC AS ('
      
        #9'SELECT CAST(G.WeekEndDate AS DATE) AS WeekEndDate, SUM(Finalize' +
        'dAmount) AS FinalizedAmount'
      #9'FROM '
      #9#9'(SELECT '
      
        #9#9#9'DATEADD(DAY, 7 - DATEPART(WEEKDAY, Green_Folder_Completed), G' +
        'reen_Folder_Completed) AS WeekEndDate'
      #9#9#9',(Finalized_Sales_Amount) AS FinalizedAmount'
      #9#9'FROM SalesReports_View'
      
        #9#9'WHERE (CAST(Green_Folder_Completed AS DATE) BETWEEN CAST(@STAR' +
        'TYEAR AS DATE) AND CAST(@REPORTDATE AS DATE))'
      #9#9#9'AND (Qualifying_Close_Date IS NULL)'
      #9#9#9'AND Sales_Initial <> '#39'PD'#39
      ''
      #9#9'UNION ALL'
      ''
      
        #9#9'SELECT DATEADD(DAY, 7 - DATEPART(WEEKDAY, Green_Folder_Complet' +
        'ed), Green_Folder_Completed) AS WeekEndDate '
      #9#9#9',(Finalized_Sales_Amount) * -1 AS FinalizedAmount '
      #9#9'FROM SalesReports_View'
      
        #9#9'WHERE (CAST(Green_Folder_Completed AS DATE) BETWEEN CAST(@STAR' +
        'TYEAR AS DATE) AND CAST(@REPORTDATE AS DATE))'
      #9#9#9'AND (Lost_Sales_Date IS NOT NULL)'
      #9#9#9'AND Sales_Initial <> '#39'PD'#39
      #9#9') G'
      #9'GROUP BY CAST(G.WeekEndDate AS DATE))'
      ''
      'MERGE @TABLE C'
      
        'USING CGFC CG ON CAST(CG.WeekEndDate AS DATE) = CAST(C.WeekEndDa' +
        'te AS DATE)'
      
        'WHEN MATCHED THEN UPDATE SET C.CSGFC = ISNULL(C.CSGFC,0) + ISNUL' +
        'L(CG.FinalizedAmount,0)'
      ''
      ' WHEN NOT MATCHED BY TARGET THEN'
      
        #9'INSERT (WeekEndDate, CSGFC) VALUES (CG.WeekEndDate, CG.Finalize' +
        'dAmount);'
      ''
      '-- Production GFC'
      ';WITH PGFC AS ('
      
        #9'SELECT CAST(G.WeekEndDate AS DATE) AS WeekEndDate, SUM(Finalize' +
        'dAmount) AS FinalizedAmount'
      #9'FROM '
      #9#9'(SELECT '
      
        #9#9#9'DATEADD(DAY, 7 - DATEPART(WEEKDAY, Green_Folder_Completed), G' +
        'reen_Folder_Completed) AS WeekEndDate'
      #9#9#9',(Finalized_Sales_Amount) AS FinalizedAmount'
      #9#9'FROM SalesReports_View'
      
        #9#9'WHERE (CAST(Green_Folder_Completed AS DATE) BETWEEN CAST(@STAR' +
        'TYEAR AS DATE) AND CAST(@REPORTDATE AS DATE))'
      #9#9#9'AND (Qualifying_Close_Date IS NULL)'
      #9#9#9'AND Sales_Initial = '#39'PD'#39
      ''
      #9#9'UNION ALL'
      ''
      
        #9#9'SELECT DATEADD(DAY, 7 - DATEPART(WEEKDAY, Green_Folder_Complet' +
        'ed), Green_Folder_Completed) AS WeekEndDate '
      #9#9#9',(Finalized_Sales_Amount) * -1 AS FinalizedAmount '
      #9#9'FROM SalesReports_View'
      
        #9#9'WHERE (CAST(Green_Folder_Completed AS DATE) BETWEEN CAST(@STAR' +
        'TYEAR AS DATE) AND CAST(@REPORTDATE AS DATE))'
      #9#9#9'AND (Lost_Sales_Date IS NOT NULL)'
      #9#9#9'AND Sales_Initial = '#39'PD'#39
      #9#9') G'
      #9'GROUP BY CAST(G.WeekEndDate AS DATE))'
      ''
      ' MERGE @TABLE P'
      
        ' USING PGFC PG ON CAST(PG.WeekEndDate AS DATE) = CAST(P.WeekEndD' +
        'ate AS DATE)'
      
        ' WHEN MATCHED THEN UPDATE SET P.PDGFC = ISNULL(P.PDGFC,0) + ISNU' +
        'LL(PG.FinalizedAmount,0)'
      ''
      ' WHEN NOT MATCHED BY TARGET THEN'
      
        #9'INSERT (WeekEndDate, PDGFC) VALUES (PG.WeekEndDate, PG.Finalize' +
        'dAmount);'
      ''
      '-- Custom GFC Backlog'
      ';WITH CBL AS ('
      #9'SELECT G.WeekEndDate'
      #9#9',SUM(FinalizedAmount) AS FinalizedAmount'
      #9'FROM '
      #9#9'('
      #9#9'SELECT '
      #9#9#9'CAST(C.WeekEndDate AS DATE) AS WeekEndDate'
      #9#9#9',SUM(Finalized_Sales_Amount) AS FinalizedAmount'
      #9#9'FROM PCJobData JD'
      #9#9#9'INNER JOIN '
      
        #9#9#9#9'(SELECT DISTINCT DATEADD(DAY,7 - DATEPART(WEEKDAY, CalendarD' +
        'ays), CalendarDays) AS WeekEndDate'
      #9#9#9#9' FROM Calendar'
      
        #9#9#9#9' WHERE (CalendarDays BETWEEN @STARTYEAR AND GETDATE())) C ON' +
        ' JD.Green_Folder_Completed <= C.WeekEndDate AND (JD.Finalized_Sa' +
        'les >= C.WeekEndDate OR JD.Finalized_Sales IS NULL)'
      
        #9#9'WHERE (CAST(Green_Folder_Completed AS DATE) BETWEEN CAST(@STAR' +
        'TYEAR AS DATE) AND CAST(@REPORTDATE AS DATE))'
      #9#9#9'AND (Qualifying_Close_Date IS NULL)'
      #9#9#9'AND Sales_Initial <> '#39'PD'#39
      #9#9'GROUP BY CAST(C.WeekEndDate AS DATE)'
      ''
      ' '#9#9'UNION ALL'
      ''
      #9#9'SELECT '
      #9#9#9'CAST(C.WeekEndDate AS DATE) AS WeekEndDate'
      #9#9#9',SUM(Finalized_Sales_Amount) * -1 AS FinalizedAmount '
      #9#9'FROM PCJobData JD'
      #9#9#9'INNER JOIN '
      
        #9#9#9#9'(SELECT DISTINCT DATEADD(DAY,7 - DATEPART(WEEKDAY, CalendarD' +
        'ays), CalendarDays) AS WeekEndDate'
      #9#9#9#9' FROM Calendar'
      
        #9#9#9#9' WHERE (CalendarDays BETWEEN @STARTYEAR AND GETDATE())) C ON' +
        ' JD.Green_Folder_Completed <= C.WeekEndDate AND (JD.Finalized_Sa' +
        'les >= C.WeekEndDate OR JD.Finalized_Sales IS NULL) '
      #9#9#9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      
        #9#9'WHERE (CAST(Green_Folder_Completed AS DATE) BETWEEN CAST(@STAR' +
        'TYEAR AS DATE) AND CAST(@REPORTDATE AS DATE))'
      
        #9#9#9'AND Green_Folder_Completed <= DATEADD(DAY,7 - DATEPART(WEEKDA' +
        'Y, Green_Folder_Completed), Green_Folder_Completed)  '
      
        #9#9#9'AND Finalized_Sales >= DATEADD(DAY,7 - DATEPART(WEEKDAY, Gree' +
        'n_Folder_Completed), Green_Folder_Completed)'
      #9#9#9'AND (Lost_Sales_Date IS NOT NULL)'
      #9#9#9'AND Sales_Initial <> '#39'PD'#39
      #9#9'GROUP BY CAST(C.WeekEndDate AS DATE) '
      #9#9') G'
      #9'GROUP BY G.WeekEndDate)'
      ''
      ' MERGE @TABLE su'
      
        ' USING CBL sa ON CAST(su.WeekEndDate AS DATE) = CAST(sa.WeekEndD' +
        'ate AS DATE)'
      ''
      
        ' WHEN MATCHED THEN UPDATE SET su.CSBacklog = ISNULL(su.CSBacklog' +
        ',0) + ISNULL(sa.FinalizedAmount,0)'
      ''
      ' WHEN NOT MATCHED BY TARGET THEN'
      #9'INSERT (WeekEndDate, CSBacklog)'
      #9'VALUES (sa.WeekEndDate, sa.FinalizedAmount);'
      ''
      ''
      '-- Production GFC Backlog'
      'WITH PBL AS ('
      #9'SELECT G.WeekEndDate'
      #9#9',SUM(FinalizedAmount) AS FinalizedAmount'
      #9'FROM '
      #9#9'(SELECT '
      #9#9#9'C.WeekEndDate'
      #9#9#9',SUM(Finalized_Sales_Amount) AS FinalizedAmount'
      #9#9'FROM PCJoBData JD'
      #9#9#9'INNER JOIN '
      
        #9#9#9#9'(SELECT DISTINCT DATEADD(DAY,7 - DATEPART(WEEKDAY, CalendarD' +
        'ays), CalendarDays) AS WeekEndDate'
      #9#9#9#9' FROM Calendar'
      
        #9#9#9#9' WHERE (CalendarDays BETWEEN @STARTYEAR AND GETDATE())) C ON' +
        ' JD.Green_Folder_Completed <= C.WeekEndDate AND (JD.Finalized_Sa' +
        'les >= C.WeekEndDate OR JD.Finalized_Sales IS NULL)'
      
        #9#9'WHERE (CAST(Green_Folder_Completed AS DATE) BETWEEN CAST(@STAR' +
        'TYEAR AS DATE) AND CAST(@REPORTDATE AS DATE)) '
      #9#9#9'AND (Qualifying_Close_Date IS NULL)'
      #9#9#9'AND Sales_Initial = '#39'PD'#39
      #9#9'GROUP BY C.WeekEndDate'
      #9#9'UNION ALL'
      #9#9'SELECT '
      #9#9#9'C.WeekEndDate'
      #9#9#9',SUM(Finalized_Sales_Amount) * -1 AS FinalizedAmount '
      #9#9'FROM PCJoBData JD'
      #9#9#9'INNER JOIN '
      
        #9#9#9#9'(SELECT DISTINCT DATEADD(DAY,7 - DATEPART(WEEKDAY, CalendarD' +
        'ays), CalendarDays) AS WeekEndDate'
      #9#9#9#9' FROM Calendar'
      
        #9#9#9#9' WHERE (CalendarDays BETWEEN @STARTYEAR AND GETDATE())) C ON' +
        ' JD.Green_Folder_Completed <= C.WeekEndDate AND (JD.Finalized_Sa' +
        'les >= C.WeekEndDate OR JD.Finalized_Sales IS NULL)'
      #9#9#9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      
        #9#9'WHERE (CAST(Green_Folder_Completed AS DATE) BETWEEN CAST(@STAR' +
        'TYEAR AS DATE) AND CAST(@REPORTDATE AS DATE))'
      
        #9#9#9'AND Green_Folder_Completed <= DATEADD(DAY,7 - DATEPART(WEEKDA' +
        'Y, Green_Folder_Completed), Green_Folder_Completed)  '
      
        #9#9#9'AND Finalized_Sales >= DATEADD(DAY,7 - DATEPART(WEEKDAY, Gree' +
        'n_Folder_Completed), Green_Folder_Completed)'
      #9#9#9'AND (Lost_Sales_Date IS NOT NULL)'
      #9#9#9'AND Sales_Initial = '#39'PD'#39
      #9#9'GROUP BY C.WeekEndDate'
      #9#9') G'
      #9'GROUP BY G.WeekEndDate)'
      ''
      ' MERGE @TABLE su'
      
        ' USING PBL sa ON CAST(su.WeekEndDate AS DATE) = CAST(sa.WeekEndD' +
        'ate AS DATE)'
      ''
      
        ' WHEN MATCHED THEN UPDATE SET su.PDBacklog = ISNULL(su.PDBacklog' +
        ',0) + ISNULL(sa.FinalizedAmount,0)'
      ''
      ' WHEN NOT MATCHED BY TARGET THEN'
      #9'INSERT (WeekEndDate, PDBacklog)'
      #9'VALUES (sa.WeekEndDate, sa.FinalizedAmount);'
      ''
      'SELECT * '
      'FROM @TABLE '
      
        'WHERE (CAST(WeekEndDate AS DATE) BETWEEN CAST(@STARTYEAR AS DATE' +
        ') AND CAST(@REPORTDATE AS DATE))'
      'ORDER BY WeekEndDate')
    Left = 280
    Top = 200
    ParamData = <
      item
        Name = 'REPORTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 46257d
      end>
  end
  object dsGFC: TDataSource
    DataSet = qryGFC
    Left = 280
    Top = 256
  end
end
