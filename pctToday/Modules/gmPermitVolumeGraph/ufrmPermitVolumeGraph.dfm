inherited frmPermitVolumeGraph: TfrmPermitVolumeGraph
  Left = 2104
  Top = 53
  Caption = 'Permit Volume Graph'
  ClientHeight = 752
  ClientWidth = 1349
  Position = poOwnerFormCenter
  WindowState = wsMaximized
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1367
  ExplicitHeight = 793
  TextHeight = 13
  object Splitter1: TSplitter [0]
    Left = 0
    Top = 457
    Width = 1349
    Height = 3
    Cursor = crVSplit
    Align = alTop
    ExplicitTop = 500
    ExplicitWidth = 233
  end
  inherited pctSecureStatusBar: TStatusBar
    Top = 733
    Width = 1349
    ExplicitTop = 733
    ExplicitWidth = 1349
  end
  object JvCaptionPanel3: TJvCaptionPanel [2]
    Left = 0
    Top = 0
    Width = 1349
    Height = 457
    Align = alTop
    AutoDrag = False
    Buttons = []
    Caption = 'Rank 1'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object ccRank1: TdxChartControl
      Left = 1
      Top = 24
      Width = 1341
      Height = 426
      Align = alClient
      Titles = <
        item
          Text = 'Permits / Week'
        end>
      ToolTips.DefaultMode = Crosshair
      object dxChartXYDiagram1: TdxChartXYDiagram
        Legend.Title.Visible = False
        Axes.AxisX.Title.Appearance.FontOptions.Bold = False
        Axes.AxisX.Title.Text = 'Week'
        Axes.AxisY.Title.Text = 'Rank 1'
        object dxChartXYSeries1: TdxChartXYSeries
          Caption = '2025'
          DataBindingType = 'DB'
          DataBinding.DataSource = dsYear10
          DataBinding.ArgumentField.FieldName = 'ReportDate'
          DataBinding.ValueField.FieldName = 'PermitCount'
          EmptyPointsDisplayMode = Gap
          ViewType = 'Line'
          View.Markers.Visible = True
          SortOrder = soAscending
          ColorSchemeIndex = 0
        end
        object dxChartXYSeries2: TdxChartXYSeries
          Caption = '2024'
          DataBindingType = 'DB'
          DataBinding.DataSource = dsYear11
          DataBinding.ArgumentField.FieldName = 'ReportDate'
          DataBinding.ValueField.FieldName = 'PermitCount'
          ViewType = 'Line'
          View.Markers.Visible = True
          SortOrder = soAscending
          ColorSchemeIndex = 1
        end
        object dxChartXYSeries3: TdxChartXYSeries
          Caption = '2023'
          DataBindingType = 'DB'
          DataBinding.DataSource = dsYear12
          DataBinding.ArgumentField.FieldName = 'ReportDate'
          DataBinding.ValueField.FieldName = 'PermitCount'
          ViewType = 'Line'
          View.Markers.Visible = True
          SortOrder = soAscending
          ColorSchemeIndex = 2
        end
        object dxChartXYSeries4: TdxChartXYSeries
          Caption = '2022'
          DataBindingType = 'DB'
          DataBinding.DataSource = dsYear13
          DataBinding.ArgumentField.FieldName = 'ReportDate'
          DataBinding.ValueField.FieldName = 'PermitCount'
          ViewType = 'Line'
          View.Markers.Visible = True
          SortOrder = soAscending
          ColorSchemeIndex = 3
        end
        object dxChartXYSeries5: TdxChartXYSeries
          Caption = '2021'
          DataBindingType = 'DB'
          DataBinding.DataSource = dsYear14
          DataBinding.ArgumentField.FieldName = 'ReportDate'
          DataBinding.ValueField.FieldName = 'PermitCount'
          ViewType = 'Line'
          View.Markers.Visible = True
          SortOrder = soAscending
          ColorSchemeIndex = 4
        end
        object dxChartXYSeries6: TdxChartXYSeries
          Caption = '2020'
          DataBindingType = 'DB'
          DataBinding.DataSource = dsYear15
          DataBinding.ArgumentField.FieldName = 'ReportDate'
          DataBinding.ValueField.FieldName = 'PermitCount'
          ViewType = 'Line'
          View.Markers.Visible = True
          SortOrder = soAscending
          ColorSchemeIndex = 5
        end
      end
    end
  end
  object JvCaptionPanel1: TJvCaptionPanel [3]
    Left = 0
    Top = 460
    Width = 1349
    Height = 273
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Rank 2'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object ccRank2: TdxChartControl
      Left = 1
      Top = 24
      Width = 1341
      Height = 242
      Align = alClient
      Titles = <
        item
          Text = 'Permits / Week'
        end>
      ToolTips.DefaultMode = Crosshair
      object dxChartControl1XYDiagram1: TdxChartXYDiagram
        Legend.Title.Visible = False
        Axes.AxisX.Title.Appearance.FontOptions.Bold = False
        Axes.AxisX.Title.Text = 'Week'
        Axes.AxisY.Title.Text = 'Rank 2'
        object dxChartControl1XYSeries1: TdxChartXYSeries
          Caption = '2025'
          DataBindingType = 'DB'
          DataBinding.DataSource = dsYear20
          DataBinding.ArgumentField.FieldName = 'ReportDate'
          DataBinding.ValueField.FieldName = 'PermitCount'
          ViewType = 'Line'
          View.Markers.Visible = True
          ColorSchemeIndex = 0
        end
        object dxChartControl1XYSeries2: TdxChartXYSeries
          Caption = '2024'
          DataBindingType = 'DB'
          DataBinding.DataSource = dsYear21
          DataBinding.ArgumentField.FieldName = 'ReportDate'
          DataBinding.ValueField.FieldName = 'PermitCount'
          ViewType = 'Line'
          View.Markers.Visible = True
          ColorSchemeIndex = 1
        end
        object dxChartControl1XYSeries3: TdxChartXYSeries
          Caption = '2023'
          DataBindingType = 'DB'
          DataBinding.DataSource = dsYear22
          DataBinding.ArgumentField.FieldName = 'ReportDate'
          DataBinding.ValueField.FieldName = 'PermitCount'
          ViewType = 'Line'
          View.Markers.Visible = True
          ColorSchemeIndex = 2
        end
        object dxChartControl1XYSeries4: TdxChartXYSeries
          Caption = '2022'
          DataBindingType = 'DB'
          DataBinding.DataSource = dsYear23
          DataBinding.ArgumentField.FieldName = 'ReportDate'
          DataBinding.ValueField.FieldName = 'PermitCount'
          ViewType = 'Line'
          View.Markers.Visible = True
          ColorSchemeIndex = 3
        end
        object dxChartControl1XYSeries5: TdxChartXYSeries
          Caption = '2021'
          DataBindingType = 'DB'
          DataBinding.DataSource = dsYear24
          DataBinding.ArgumentField.FieldName = 'ReportDate'
          DataBinding.ValueField.FieldName = 'PermitCount'
          ViewType = 'Line'
          View.Markers.Visible = True
          ColorSchemeIndex = 4
        end
        object dxChartControl1XYSeries6: TdxChartXYSeries
          Caption = '2020'
          DataBindingType = 'DB'
          DataBinding.DataSource = dsyear25
          DataBinding.ArgumentField.FieldName = 'ReportDate'
          DataBinding.ValueField.FieldName = 'PermitCount'
          ViewType = 'Line'
          View.Markers.Visible = True
          ColorSchemeIndex = 5
        end
      end
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 194
    Top = 116
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 223
    Top = 116
  end
  inherited tmrCheckUpdate: TTimer
    Left = 166
    Top = 116
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 251
    Top = 116
  end
  object qryYear20: TFDQuery
    Connection = dmPermitVolumeGraph.conMPCS
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME'
      'DECLARE @ENDDATE DATETIME'
      'DECLARE @YEAROFFSET INT = 0'
      '      '
      'DECLARE @TABLE TABLE (WeekNumber INT, PermitCount INT)'
      'DECLARE @PERMITS TABLE (ReportDate INT, PermitCount INT)'
      ''
      
        'SET @STARTDATE = (SELECT '#39'01/01/'#39'+ FORMAT(YEAR(GETDATE())-@YEARO' +
        'FFSET,'#39'0000'#39'))'
      
        'SET @ENDDATE = (SELECT '#39'12/31/'#39'+ FORMAT(YEAR(GETDATE())-@YEAROFF' +
        'SET,'#39'0000'#39'))'
      ''
      'DECLARE @LOOP INT = 1'
      'WHILE @LOOP < 54'
      'BEGIN'
      #9'INSERT INTO @TABLE VALUES (@LOOP, 0)'
      #9'SET @LOOP = @LOOP + 1'
      'END'
      ''
      'INSERT INTO @PERMITS'
      'SELECT '
      #9'DATEPART(wk,ReportDate) AS ReportDate'
      '    ,COUNT(ID) AS PermitCount'
      'FROM JobLeads.Dbo.Permits'
      
        'WHERE ReportDate BETWEEN @STARTDATE AND @ENDDATE AND Rank_Test =' +
        ' 2'
      'GROUP BY'
      #9'YEAR(ReportDate)'
      #9',DATEPART(wk,ReportDate)'
      ''
      'UPDATE @TABLE SET PermitCount = P.PermitCount'
      'FROM @TABLE T '
      #9'INNER JOIN @PERMITS P ON P.ReportDate = T.WeekNumber'
      ''
      'SELECT'
      #9' FORMAT(WeekNumber,'#39'00'#39') AS ReportDate'
      #9',PermitCount'
      'FROM @TABLE'
      'ORDER BY'
      #9'FORMAT(WeekNumber,'#39'00'#39')'
      '')
    Left = 648
    Top = 40
  end
  object qryYear21: TFDQuery
    Connection = dmPermitVolumeGraph.conMPCS
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME'
      'DECLARE @ENDDATE DATETIME'
      'DECLARE @YEAROFFSET INT = 1'
      '      '
      'DECLARE @TABLE TABLE (WeekNumber INT, PermitCount INT)'
      'DECLARE @PERMITS TABLE (ReportDate INT, PermitCount INT)'
      ''
      
        'SET @STARTDATE = (SELECT '#39'01/01/'#39'+ FORMAT(YEAR(GETDATE())-@YEARO' +
        'FFSET,'#39'0000'#39'))'
      
        'SET @ENDDATE = (SELECT '#39'12/31/'#39'+ FORMAT(YEAR(GETDATE())-@YEAROFF' +
        'SET,'#39'0000'#39'))'
      ''
      'DECLARE @LOOP INT = 1'
      'WHILE @LOOP < 54'
      'BEGIN'
      #9'INSERT INTO @TABLE VALUES (@LOOP, 0)'
      #9'SET @LOOP = @LOOP + 1'
      'END'
      ''
      'INSERT INTO @PERMITS'
      'SELECT '
      #9'DATEPART(wk,ReportDate) AS ReportDate'
      '    ,COUNT(ID) AS PermitCount'
      'FROM JobLeads.Dbo.Permits'
      
        'WHERE ReportDate BETWEEN @STARTDATE AND @ENDDATE AND Rank_Test =' +
        ' 2'
      'GROUP BY'
      #9'YEAR(ReportDate)'
      #9',DATEPART(wk,ReportDate)'
      ''
      'UPDATE @TABLE SET PermitCount = P.PermitCount'
      'FROM @TABLE T '
      #9'INNER JOIN @PERMITS P ON P.ReportDate = T.WeekNumber'
      ''
      'SELECT'
      #9' FORMAT(WeekNumber,'#39'00'#39') AS ReportDate'
      #9',PermitCount'
      'FROM @TABLE'
      'ORDER BY'
      #9'FORMAT(WeekNumber,'#39'00'#39')'
      '')
    Left = 688
    Top = 40
  end
  object qryYear22: TFDQuery
    Connection = dmPermitVolumeGraph.conMPCS
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME'
      'DECLARE @ENDDATE DATETIME'
      'DECLARE @YEAROFFSET INT = 2'
      '      '
      'DECLARE @TABLE TABLE (WeekNumber INT, PermitCount INT)'
      'DECLARE @PERMITS TABLE (ReportDate INT, PermitCount INT)'
      ''
      
        'SET @STARTDATE = (SELECT '#39'01/01/'#39'+ FORMAT(YEAR(GETDATE())-@YEARO' +
        'FFSET,'#39'0000'#39'))'
      
        'SET @ENDDATE = (SELECT '#39'12/31/'#39'+ FORMAT(YEAR(GETDATE())-@YEAROFF' +
        'SET,'#39'0000'#39'))'
      ''
      'DECLARE @LOOP INT = 1'
      'WHILE @LOOP < 54'
      'BEGIN'
      #9'INSERT INTO @TABLE VALUES (@LOOP, 0)'
      #9'SET @LOOP = @LOOP + 1'
      'END'
      ''
      'INSERT INTO @PERMITS'
      'SELECT '
      #9'DATEPART(wk,ReportDate) AS ReportDate'
      '    ,COUNT(ID) AS PermitCount'
      'FROM JobLeads.Dbo.Permits'
      
        'WHERE ReportDate BETWEEN @STARTDATE AND @ENDDATE AND Rank_Test =' +
        ' 2'
      'GROUP BY'
      #9'YEAR(ReportDate)'
      #9',DATEPART(wk,ReportDate)'
      ''
      'UPDATE @TABLE SET PermitCount = P.PermitCount'
      'FROM @TABLE T '
      #9'INNER JOIN @PERMITS P ON P.ReportDate = T.WeekNumber'
      ''
      'SELECT'
      #9' FORMAT(WeekNumber,'#39'00'#39') AS ReportDate'
      #9',PermitCount'
      'FROM @TABLE'
      'ORDER BY'
      #9'FORMAT(WeekNumber,'#39'00'#39')'
      '')
    Left = 728
    Top = 40
  end
  object qryYear23: TFDQuery
    Connection = dmPermitVolumeGraph.conMPCS
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME'
      'DECLARE @ENDDATE DATETIME'
      'DECLARE @YEAROFFSET INT = 3'
      '      '
      'DECLARE @TABLE TABLE (WeekNumber INT, PermitCount INT)'
      'DECLARE @PERMITS TABLE (ReportDate INT, PermitCount INT)'
      ''
      
        'SET @STARTDATE = (SELECT '#39'01/01/'#39'+ FORMAT(YEAR(GETDATE())-@YEARO' +
        'FFSET,'#39'0000'#39'))'
      
        'SET @ENDDATE = (SELECT '#39'12/31/'#39'+ FORMAT(YEAR(GETDATE())-@YEAROFF' +
        'SET,'#39'0000'#39'))'
      ''
      'DECLARE @LOOP INT = 1'
      'WHILE @LOOP < 54'
      'BEGIN'
      #9'INSERT INTO @TABLE VALUES (@LOOP, 0)'
      #9'SET @LOOP = @LOOP + 1'
      'END'
      ''
      'INSERT INTO @PERMITS'
      'SELECT '
      #9'DATEPART(wk,ReportDate) AS ReportDate'
      '    ,COUNT(ID) AS PermitCount'
      'FROM JobLeads.Dbo.Permits'
      
        'WHERE ReportDate BETWEEN @STARTDATE AND @ENDDATE AND Rank_Test =' +
        ' 2'
      'GROUP BY'
      #9'YEAR(ReportDate)'
      #9',DATEPART(wk,ReportDate)'
      ''
      'UPDATE @TABLE SET PermitCount = P.PermitCount'
      'FROM @TABLE T '
      #9'INNER JOIN @PERMITS P ON P.ReportDate = T.WeekNumber'
      ''
      'SELECT'
      #9' FORMAT(WeekNumber,'#39'00'#39') AS ReportDate'
      #9',PermitCount'
      'FROM @TABLE'
      'ORDER BY'
      #9'FORMAT(WeekNumber,'#39'00'#39')'
      '')
    Left = 768
    Top = 40
  end
  object qryYear24: TFDQuery
    Connection = dmPermitVolumeGraph.conMPCS
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME'
      'DECLARE @ENDDATE DATETIME'
      'DECLARE @YEAROFFSET INT = 4'
      '      '
      'DECLARE @TABLE TABLE (WeekNumber INT, PermitCount INT)'
      'DECLARE @PERMITS TABLE (ReportDate INT, PermitCount INT)'
      ''
      
        'SET @STARTDATE = (SELECT '#39'01/01/'#39'+ FORMAT(YEAR(GETDATE())-@YEARO' +
        'FFSET,'#39'0000'#39'))'
      
        'SET @ENDDATE = (SELECT '#39'12/31/'#39'+ FORMAT(YEAR(GETDATE())-@YEAROFF' +
        'SET,'#39'0000'#39'))'
      ''
      'DECLARE @LOOP INT = 1'
      'WHILE @LOOP < 54'
      'BEGIN'
      #9'INSERT INTO @TABLE VALUES (@LOOP, 0)'
      #9'SET @LOOP = @LOOP + 1'
      'END'
      ''
      'INSERT INTO @PERMITS'
      'SELECT '
      #9'DATEPART(wk,ReportDate) AS ReportDate'
      '    ,COUNT(ID) AS PermitCount'
      'FROM JobLeads.Dbo.Permits'
      
        'WHERE ReportDate BETWEEN @STARTDATE AND @ENDDATE AND Rank_Test =' +
        ' 2'
      'GROUP BY'
      #9'YEAR(ReportDate)'
      #9',DATEPART(wk,ReportDate)'
      ''
      'UPDATE @TABLE SET PermitCount = P.PermitCount'
      'FROM @TABLE T '
      #9'INNER JOIN @PERMITS P ON P.ReportDate = T.WeekNumber'
      ''
      'SELECT'
      #9' FORMAT(WeekNumber,'#39'00'#39') AS ReportDate'
      #9',PermitCount'
      'FROM @TABLE'
      'ORDER BY'
      #9'FORMAT(WeekNumber,'#39'00'#39')'
      '')
    Left = 808
    Top = 40
  end
  object dsYear20: TDataSource
    DataSet = qryYear20
    Left = 648
    Top = 96
  end
  object dsYear21: TDataSource
    DataSet = qryYear21
    Left = 688
    Top = 96
  end
  object dsYear22: TDataSource
    DataSet = qryYear22
    Left = 728
    Top = 96
  end
  object dsYear23: TDataSource
    DataSet = qryYear23
    Left = 768
    Top = 96
  end
  object dsYear24: TDataSource
    DataSet = qryYear24
    Left = 808
    Top = 96
  end
  object qryYear10: TFDQuery
    Connection = dmPermitVolumeGraph.conMPCS
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME'
      'DECLARE @ENDDATE DATETIME'
      'DECLARE @YEAROFFSET INT = 0'
      '      '
      'DECLARE @TABLE TABLE (WeekNumber INT, PermitCount INT)'
      'DECLARE @PERMITS TABLE (ReportDate INT, PermitCount INT)'
      ''
      
        'SET @STARTDATE = (SELECT '#39'01/01/'#39'+ FORMAT(YEAR(GETDATE())-@YEARO' +
        'FFSET,'#39'0000'#39'))'
      
        'SET @ENDDATE = (SELECT '#39'12/31/'#39'+ FORMAT(YEAR(GETDATE())-@YEAROFF' +
        'SET,'#39'0000'#39'))'
      ''
      'DECLARE @LOOP INT = 1'
      'WHILE @LOOP < 54'
      'BEGIN'
      #9'INSERT INTO @TABLE VALUES (@LOOP, 0)'
      #9'SET @LOOP = @LOOP + 1'
      'END'
      ''
      'INSERT INTO @PERMITS'
      'SELECT '
      #9'DATEPART(wk,ReportDate) AS ReportDate'
      '    ,COUNT(ID) AS PermitCount'
      'FROM JobLeads.Dbo.Permits'
      
        'WHERE ReportDate BETWEEN @STARTDATE AND @ENDDATE AND Rank_Test =' +
        ' 1'
      'GROUP BY'
      #9'YEAR(ReportDate)'
      #9',DATEPART(wk,ReportDate)'
      ''
      'UPDATE @TABLE SET PermitCount = P.PermitCount'
      'FROM @TABLE T '
      #9'INNER JOIN @PERMITS P ON P.ReportDate = T.WeekNumber'
      ''
      'SELECT'
      #9' FORMAT(WeekNumber,'#39'00'#39') AS ReportDate'
      #9',PermitCount'
      'FROM @TABLE'
      'ORDER BY'
      #9'FORMAT(WeekNumber,'#39'00'#39')'
      '')
    Left = 104
    Top = 104
  end
  object qryYear11: TFDQuery
    Connection = dmPermitVolumeGraph.conMPCS
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME'
      'DECLARE @ENDDATE DATETIME'
      'DECLARE @YEAROFFSET INT = 1'
      '      '
      'DECLARE @TABLE TABLE (WeekNumber INT, PermitCount INT)'
      'DECLARE @PERMITS TABLE (ReportDate INT, PermitCount INT)'
      ''
      
        'SET @STARTDATE = (SELECT '#39'01/01/'#39'+ FORMAT(YEAR(GETDATE())-@YEARO' +
        'FFSET,'#39'0000'#39'))'
      
        'SET @ENDDATE = (SELECT '#39'12/31/'#39'+ FORMAT(YEAR(GETDATE())-@YEAROFF' +
        'SET,'#39'0000'#39'))'
      ''
      'DECLARE @LOOP INT = 1'
      'WHILE @LOOP < 54'
      'BEGIN'
      #9'INSERT INTO @TABLE VALUES (@LOOP, 0)'
      #9'SET @LOOP = @LOOP + 1'
      'END'
      ''
      'INSERT INTO @PERMITS'
      'SELECT '
      #9'DATEPART(wk,ReportDate) AS ReportDate'
      '    ,COUNT(ID) AS PermitCount'
      'FROM JobLeads.Dbo.Permits'
      
        'WHERE ReportDate BETWEEN @STARTDATE AND @ENDDATE AND Rank_Test =' +
        ' 1'
      'GROUP BY'
      #9'YEAR(ReportDate)'
      #9',DATEPART(wk,ReportDate)'
      ''
      'UPDATE @TABLE SET PermitCount = P.PermitCount'
      'FROM @TABLE T '
      #9'INNER JOIN @PERMITS P ON P.ReportDate = T.WeekNumber'
      ''
      'SELECT'
      #9' FORMAT(WeekNumber,'#39'00'#39') AS ReportDate'
      #9',PermitCount'
      'FROM @TABLE'
      'ORDER BY'
      #9'FORMAT(WeekNumber,'#39'00'#39')'
      '')
    Left = 144
    Top = 104
  end
  object qryYear12: TFDQuery
    Connection = dmPermitVolumeGraph.conMPCS
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME'
      'DECLARE @ENDDATE DATETIME'
      'DECLARE @YEAROFFSET INT = 2'
      '      '
      'DECLARE @TABLE TABLE (WeekNumber INT, PermitCount INT)'
      'DECLARE @PERMITS TABLE (ReportDate INT, PermitCount INT)'
      ''
      
        'SET @STARTDATE = (SELECT '#39'01/01/'#39'+ FORMAT(YEAR(GETDATE())-@YEARO' +
        'FFSET,'#39'0000'#39'))'
      
        'SET @ENDDATE = (SELECT '#39'12/31/'#39'+ FORMAT(YEAR(GETDATE())-@YEAROFF' +
        'SET,'#39'0000'#39'))'
      ''
      'DECLARE @LOOP INT = 1'
      'WHILE @LOOP < 54'
      'BEGIN'
      #9'INSERT INTO @TABLE VALUES (@LOOP, 0)'
      #9'SET @LOOP = @LOOP + 1'
      'END'
      ''
      'INSERT INTO @PERMITS'
      'SELECT '
      #9'DATEPART(wk,ReportDate) AS ReportDate'
      '    ,COUNT(ID) AS PermitCount'
      'FROM JobLeads.Dbo.Permits'
      
        'WHERE ReportDate BETWEEN @STARTDATE AND @ENDDATE AND Rank_Test =' +
        ' 1'
      'GROUP BY'
      #9'YEAR(ReportDate)'
      #9',DATEPART(wk,ReportDate)'
      ''
      'UPDATE @TABLE SET PermitCount = P.PermitCount'
      'FROM @TABLE T '
      #9'INNER JOIN @PERMITS P ON P.ReportDate = T.WeekNumber'
      ''
      'SELECT'
      #9' FORMAT(WeekNumber,'#39'00'#39') AS ReportDate'
      #9',PermitCount'
      'FROM @TABLE'
      'ORDER BY'
      #9'FORMAT(WeekNumber,'#39'00'#39')'
      '')
    Left = 184
    Top = 104
  end
  object qryYear13: TFDQuery
    Connection = dmPermitVolumeGraph.conMPCS
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME'
      'DECLARE @ENDDATE DATETIME'
      'DECLARE @YEAROFFSET INT = 3'
      '      '
      'DECLARE @TABLE TABLE (WeekNumber INT, PermitCount INT)'
      'DECLARE @PERMITS TABLE (ReportDate INT, PermitCount INT)'
      ''
      
        'SET @STARTDATE = (SELECT '#39'01/01/'#39'+ FORMAT(YEAR(GETDATE())-@YEARO' +
        'FFSET,'#39'0000'#39'))'
      
        'SET @ENDDATE = (SELECT '#39'12/31/'#39'+ FORMAT(YEAR(GETDATE())-@YEAROFF' +
        'SET,'#39'0000'#39'))'
      ''
      'DECLARE @LOOP INT = 1'
      'WHILE @LOOP < 54'
      'BEGIN'
      #9'INSERT INTO @TABLE VALUES (@LOOP, 0)'
      #9'SET @LOOP = @LOOP + 1'
      'END'
      ''
      'INSERT INTO @PERMITS'
      'SELECT '
      #9'DATEPART(wk,ReportDate) AS ReportDate'
      '    ,COUNT(ID) AS PermitCount'
      'FROM JobLeads.Dbo.Permits'
      
        'WHERE ReportDate BETWEEN @STARTDATE AND @ENDDATE AND Rank_Test =' +
        ' 1'
      'GROUP BY'
      #9'YEAR(ReportDate)'
      #9',DATEPART(wk,ReportDate)'
      ''
      'UPDATE @TABLE SET PermitCount = P.PermitCount'
      'FROM @TABLE T '
      #9'INNER JOIN @PERMITS P ON P.ReportDate = T.WeekNumber'
      ''
      'SELECT'
      #9' FORMAT(WeekNumber,'#39'00'#39') AS ReportDate'
      #9',PermitCount'
      'FROM @TABLE'
      'ORDER BY'
      #9'FORMAT(WeekNumber,'#39'00'#39')'
      '')
    Left = 224
    Top = 104
  end
  object qryYear14: TFDQuery
    Connection = dmPermitVolumeGraph.conMPCS
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME'
      'DECLARE @ENDDATE DATETIME'
      'DECLARE @YEAROFFSET INT = 4'
      '      '
      'DECLARE @TABLE TABLE (WeekNumber INT, PermitCount INT)'
      'DECLARE @PERMITS TABLE (ReportDate INT, PermitCount INT)'
      ''
      
        'SET @STARTDATE = (SELECT '#39'01/01/'#39'+ FORMAT(YEAR(GETDATE())-@YEARO' +
        'FFSET,'#39'0000'#39'))'
      
        'SET @ENDDATE = (SELECT '#39'12/31/'#39'+ FORMAT(YEAR(GETDATE())-@YEAROFF' +
        'SET,'#39'0000'#39'))'
      ''
      'DECLARE @LOOP INT = 1'
      'WHILE @LOOP < 54'
      'BEGIN'
      #9'INSERT INTO @TABLE VALUES (@LOOP, 0)'
      #9'SET @LOOP = @LOOP + 1'
      'END'
      ''
      'INSERT INTO @PERMITS'
      'SELECT '
      #9'DATEPART(wk,ReportDate) AS ReportDate'
      '    ,COUNT(ID) AS PermitCount'
      'FROM JobLeads.Dbo.Permits'
      
        'WHERE ReportDate BETWEEN @STARTDATE AND @ENDDATE AND Rank_Test =' +
        ' 1'
      'GROUP BY'
      #9'YEAR(ReportDate)'
      #9',DATEPART(wk,ReportDate)'
      ''
      'UPDATE @TABLE SET PermitCount = P.PermitCount'
      'FROM @TABLE T '
      #9'INNER JOIN @PERMITS P ON P.ReportDate = T.WeekNumber'
      ''
      'SELECT'
      #9' FORMAT(WeekNumber,'#39'00'#39') AS ReportDate'
      #9',PermitCount'
      'FROM @TABLE'
      'ORDER BY'
      #9'FORMAT(WeekNumber,'#39'00'#39')'
      '')
    Left = 264
    Top = 104
  end
  object dsYear14: TDataSource
    DataSet = qryYear14
    Left = 264
    Top = 160
  end
  object dsYear13: TDataSource
    DataSet = qryYear13
    Left = 224
    Top = 160
  end
  object dsYear12: TDataSource
    DataSet = qryYear12
    Left = 184
    Top = 160
  end
  object dsYear11: TDataSource
    DataSet = qryYear11
    Left = 144
    Top = 160
  end
  object dsYear10: TDataSource
    DataSet = qryYear10
    Left = 104
    Top = 160
  end
  object qryYear15: TFDQuery
    Connection = dmPermitVolumeGraph.conMPCS
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME'
      'DECLARE @ENDDATE DATETIME'
      'DECLARE @YEAROFFSET INT = 5'
      '      '
      'DECLARE @TABLE TABLE (WeekNumber INT, PermitCount INT)'
      'DECLARE @PERMITS TABLE (ReportDate INT, PermitCount INT)'
      ''
      
        'SET @STARTDATE = (SELECT '#39'01/01/'#39'+ FORMAT(YEAR(GETDATE())-@YEARO' +
        'FFSET,'#39'0000'#39'))'
      
        'SET @ENDDATE = (SELECT '#39'12/31/'#39'+ FORMAT(YEAR(GETDATE())-@YEAROFF' +
        'SET,'#39'0000'#39'))'
      ''
      'DECLARE @LOOP INT = 1'
      'WHILE @LOOP < 54'
      'BEGIN'
      #9'INSERT INTO @TABLE VALUES (@LOOP, 0)'
      #9'SET @LOOP = @LOOP + 1'
      'END'
      ''
      'INSERT INTO @PERMITS'
      'SELECT '
      #9'DATEPART(wk,ReportDate) AS ReportDate'
      '    ,COUNT(ID) AS PermitCount'
      'FROM JobLeads.Dbo.Permits'
      
        'WHERE ReportDate BETWEEN @STARTDATE AND @ENDDATE AND Rank_Test =' +
        ' 1'
      'GROUP BY'
      #9'YEAR(ReportDate)'
      #9',DATEPART(wk,ReportDate)'
      ''
      'UPDATE @TABLE SET PermitCount = P.PermitCount'
      'FROM @TABLE T '
      #9'INNER JOIN @PERMITS P ON P.ReportDate = T.WeekNumber'
      ''
      'SELECT'
      #9' FORMAT(WeekNumber,'#39'00'#39') AS ReportDate'
      #9',PermitCount'
      'FROM @TABLE'
      'ORDER BY'
      #9'FORMAT(WeekNumber,'#39'00'#39')'
      '')
    Left = 304
    Top = 104
  end
  object dsYear15: TDataSource
    DataSet = qryYear15
    Left = 304
    Top = 160
  end
  object qryYear25: TFDQuery
    Connection = dmPermitVolumeGraph.conMPCS
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME'
      'DECLARE @ENDDATE DATETIME'
      'DECLARE @YEAROFFSET INT = 5'
      '      '
      'DECLARE @TABLE TABLE (WeekNumber INT, PermitCount INT)'
      'DECLARE @PERMITS TABLE (ReportDate INT, PermitCount INT)'
      ''
      
        'SET @STARTDATE = (SELECT '#39'01/01/'#39'+ FORMAT(YEAR(GETDATE())-@YEARO' +
        'FFSET,'#39'0000'#39'))'
      
        'SET @ENDDATE = (SELECT '#39'12/31/'#39'+ FORMAT(YEAR(GETDATE())-@YEAROFF' +
        'SET,'#39'0000'#39'))'
      ''
      'DECLARE @LOOP INT = 1'
      'WHILE @LOOP < 54'
      'BEGIN'
      #9'INSERT INTO @TABLE VALUES (@LOOP, 0)'
      #9'SET @LOOP = @LOOP + 1'
      'END'
      ''
      'INSERT INTO @PERMITS'
      'SELECT '
      #9'DATEPART(wk,ReportDate) AS ReportDate'
      '    ,COUNT(ID) AS PermitCount'
      'FROM JobLeads.Dbo.Permits'
      
        'WHERE ReportDate BETWEEN @STARTDATE AND @ENDDATE AND Rank_Test =' +
        ' 2'
      'GROUP BY'
      #9'YEAR(ReportDate)'
      #9',DATEPART(wk,ReportDate)'
      ''
      'UPDATE @TABLE SET PermitCount = P.PermitCount'
      'FROM @TABLE T '
      #9'INNER JOIN @PERMITS P ON P.ReportDate = T.WeekNumber'
      ''
      'SELECT'
      #9' FORMAT(WeekNumber,'#39'00'#39') AS ReportDate'
      #9',PermitCount'
      'FROM @TABLE'
      'ORDER BY'
      #9'FORMAT(WeekNumber,'#39'00'#39')'
      '')
    Left = 848
    Top = 40
  end
  object dsyear25: TDataSource
    DataSet = qryYear25
    Left = 848
    Top = 96
  end
end
