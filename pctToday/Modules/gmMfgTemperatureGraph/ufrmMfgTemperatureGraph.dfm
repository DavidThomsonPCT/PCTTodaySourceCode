inherited frmMfgTemperatureGraph: TfrmMfgTemperatureGraph
  Left = 2104
  Top = 53
  Caption = 'Mfg Temperature Graph'
  ClientHeight = 752
  ClientWidth = 1104
  Position = poOwnerFormCenter
  WindowState = wsMaximized
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1122
  ExplicitHeight = 793
  TextHeight = 13
  inherited pctSecureStatusBar: TStatusBar
    Top = 733
    Width = 1104
    ExplicitTop = 733
    ExplicitWidth = 1104
  end
  object Panel1: TPanel [1]
    Left = 0
    Top = 0
    Width = 1104
    Height = 41
    Align = alTop
    TabOrder = 1
    DesignSize = (
      1104
      41)
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 38
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmMfgTemperatureGraph.ButtonImageList
      TabOrder = 0
      object btnDateRange: TToolButton
        Left = 0
        Top = 0
        Caption = 'btnDateRange'
        ImageIndex = 10
        OnClick = btnDateRangeClick
      end
    end
    object lblDateRange: TcxLabel
      Left = 65
      Top = 8
      Caption = 'Start Date: 1/1/2007 '
      Style.LookAndFeel.Kind = lfUltraFlat
      StyleDisabled.LookAndFeel.Kind = lfUltraFlat
      StyleFocused.LookAndFeel.Kind = lfUltraFlat
      StyleHot.LookAndFeel.Kind = lfUltraFlat
      TabOrder = 1
    end
    object CalendarPicker1: TCalendarPicker
      Left = 944
      Top = 3
      Height = 32
      Anchors = [akTop, akRight]
      CalendarHeaderInfo.DaysOfWeekFont.Charset = DEFAULT_CHARSET
      CalendarHeaderInfo.DaysOfWeekFont.Color = clWindowText
      CalendarHeaderInfo.DaysOfWeekFont.Height = -13
      CalendarHeaderInfo.DaysOfWeekFont.Name = 'Segoe UI'
      CalendarHeaderInfo.DaysOfWeekFont.Style = []
      CalendarHeaderInfo.Font.Charset = DEFAULT_CHARSET
      CalendarHeaderInfo.Font.Color = clWindowText
      CalendarHeaderInfo.Font.Height = -20
      CalendarHeaderInfo.Font.Name = 'Segoe UI'
      CalendarHeaderInfo.Font.Style = []
      Color = clWindow
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGray
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = []
      OnCalendarDrawDayItem = CalendarPicker1CalendarDrawDayItem
      OnCloseUp = CalendarPicker1CloseUp
      TabOrder = 2
      TextHint = 'select a date'
      Visible = False
    end
  end
  object JvCaptionPanel3: TJvCaptionPanel [2]
    Left = 0
    Top = 41
    Width = 1104
    Height = 692
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Mfg Temperature'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
  end
  object DBChart1: TDBChart [3]
    Left = 0
    Top = 41
    Width = 1104
    Height = 692
    Title.Font.Height = -16
    Title.Font.Style = [fsBold]
    Title.Text.Strings = (
      'Shop Temperature')
    BottomAxis.LabelsAngle = 90
    BottomAxis.LabelsMultiLine = True
    BottomAxis.Title.Caption = 'Time'
    BottomAxis.Title.Position = tpStart
    LeftAxis.Title.Caption = 'Temperature'
    View3D = False
    Zoom.Allow = False
    Align = alClient
    TabOrder = 3
    DefaultCanvas = 'TGDIPlusCanvas'
    PrintMargins = (
      15
      27
      15
      27)
    ColorPaletteIndex = 13
    object Series1: TLineSeries
      Legend.Text = 'Molding'
      LegendTitle = 'Molding'
      Marks.AutoPosition = False
      Marks.DrawEvery = 2
      DataSource = qryMolding
      SeriesColor = clLime
      Title = 'Molding'
      XLabelsSource = 'Frequency'
      Brush.BackColor = clDefault
      ClickableLine = False
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.DateTime = True
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
      YValues.ValueSource = 'Temperature'
    end
    object Series2: TLineSeries
      Legend.Text = 'Warehouse'
      LegendTitle = 'Warehouse'
      Marks.AutoPosition = False
      Marks.DrawEvery = 2
      DataSource = qryWarehouse
      SeriesColor = 8388863
      Title = 'Warehouse'
      XLabelsSource = 'Frequency'
      Brush.BackColor = clDefault
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.DateTime = True
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
      YValues.ValueSource = 'Temperature'
    end
    object Series3: TLineSeries
      Legend.Text = 'Outside'
      LegendTitle = 'Outside'
      Marks.AutoPosition = False
      Marks.DrawEvery = 2
      DataSource = qryOutside
      SeriesColor = 4194432
      Title = 'Outside'
      XLabelsSource = 'Frequency'
      Brush.BackColor = clDefault
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.DateTime = True
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
      YValues.ValueSource = 'Temperature'
    end
    object Series4: TLineSeries
      Legend.Text = 'Main Shop'
      LegendTitle = 'Main Shop'
      Marks.AutoPosition = False
      Marks.DrawEvery = 2
      DataSource = qryMainShop
      Title = 'Main Shop'
      XLabelsSource = 'Frequency'
      Brush.BackColor = clDefault
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.DateTime = True
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
      YValues.ValueSource = 'Temperature'
    end
    object Series5: TLineSeries
      Legend.Text = 'Finishing-1'
      LegendTitle = 'Finishing-1'
      Marks.AutoPosition = False
      Marks.DrawEvery = 2
      DataSource = qryFinishing1
      SeriesColor = 16744448
      Title = 'Finishing-1'
      XLabelsSource = 'Frequency'
      Brush.BackColor = clDefault
      ClickableLine = False
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.DateTime = True
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
      YValues.ValueSource = 'Temperature'
    end
    object Series6: TLineSeries
      Legend.Text = 'Finishing-2'
      LegendTitle = 'Finishing-2'
      Marks.AutoPosition = False
      Marks.DrawEvery = 2
      DataSource = qryFinishing2
      SeriesColor = 16744703
      Title = 'Finishing-2'
      XLabelsSource = 'Frequency'
      Brush.BackColor = clDefault
      ClickableLine = False
      Pointer.InflateMargins = True
      Pointer.Style = psRectangle
      XValues.DateTime = True
      XValues.Name = 'X'
      XValues.Order = loAscending
      YValues.Name = 'Y'
      YValues.Order = loNone
      YValues.ValueSource = 'Temperature'
    end
  end
  inherited mnuSystem: TJvSystemPopup
    Left = 226
    Top = 4
  end
  inherited popmnuSystem: TJvPopupMenu
    Left = 263
    Top = 4
  end
  inherited tmrCheckUpdate: TTimer
    Left = 294
    Top = 4
  end
  inherited ApplicationEvents: TApplicationEvents
    Left = 323
    Top = 4
  end
  object qryMolding: TFDQuery
    Connection = dmMfgTemperatureGraph.conMPCS
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'SELECT'
      #9'[Area]'
      
        #9',REPLACE(CONVERT(varchar(20),dateadd(minute, datediff(minute,0,' +
        '[Frequency]) / 15 * 15, 0),22) ,'#39':00 '#39','#39' '#39') AS [Frequency]'
      #9',[Temperature]'
      #9',[Frequency] As dtFrequency'
      'FROM MfgTemperature'
      'WHERE Area = '#39'Molding'#39
      
        #9'AND CONVERT(VARCHAR(10), Frequency, 120) BETWEEN @STARTDATE AND' +
        ' @ENDDATE'
      ' ORDER BY MfgTemperature.Frequency')
    Left = 104
    Top = 104
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45476d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45476d
      end>
  end
  object qryWarehouse: TFDQuery
    Connection = dmMfgTemperatureGraph.conMPCS
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'SELECT'
      #9'[Area]'
      
        #9',REPLACE(CONVERT(varchar(20),dateadd(minute, datediff(minute,0,' +
        '[Frequency]) / 15 * 15, 0),22) ,'#39':00 '#39','#39' '#39') AS [Frequency]'
      #9',[Temperature]'
      #9',[Frequency] As dtFrequency'
      'FROM MfgTemperature'
      'WHERE Area = '#39'Warehouse'#39
      
        #9'AND CONVERT(VARCHAR(10), Frequency, 120) BETWEEN @STARTDATE AND' +
        ' @ENDDATE'
      ' ORDER BY MfgTemperature.Frequency')
    Left = 144
    Top = 104
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45475d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45475d
      end>
  end
  object qryOutside: TFDQuery
    Connection = dmMfgTemperatureGraph.conMPCS
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'SELECT'
      #9'[Area]'
      
        #9',REPLACE(CONVERT(varchar(20),dateadd(minute, datediff(minute,0,' +
        '[Frequency]) / 15 * 15, 0),22) ,'#39':00 '#39','#39' '#39') AS [Frequency]'
      #9',[Temperature]'
      #9',[Frequency] As dtFrequency'
      'FROM MfgTemperature'
      'WHERE Area = '#39'Outside'#39
      
        #9'AND CONVERT(VARCHAR(10), Frequency, 120) BETWEEN @STARTDATE AND' +
        ' @ENDDATE'
      ' ORDER BY MfgTemperature.Frequency ')
    Left = 184
    Top = 104
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45475d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45475d
      end>
  end
  object qryMainShop: TFDQuery
    Connection = dmMfgTemperatureGraph.conMPCS
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'SELECT'
      #9'[Area]'
      
        #9',REPLACE(CONVERT(varchar(20),dateadd(minute, datediff(minute,0,' +
        '[Frequency]) / 15 * 15, 0),22) ,'#39':00 '#39','#39' '#39') AS [Frequency]'
      #9',[Temperature]'
      #9',[Frequency] As dtFrequency'
      'FROM MfgTemperature'
      'WHERE Area = '#39'Main Shop'#39
      
        #9'AND CONVERT(VARCHAR(10), Frequency, 120) BETWEEN @STARTDATE AND' +
        ' @ENDDATE'
      ' ORDER BY MfgTemperature.Frequency  ')
    Left = 224
    Top = 104
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45475d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45475d
      end>
  end
  object dsMainShop: TDataSource
    DataSet = qryMainShop
    Left = 224
    Top = 160
  end
  object dsOutside: TDataSource
    DataSet = qryOutside
    Left = 184
    Top = 160
  end
  object dsWarehouse: TDataSource
    DataSet = qryWarehouse
    Left = 144
    Top = 160
  end
  object dsMolding: TDataSource
    DataSet = qryMolding
    Left = 104
    Top = 160
  end
  object qryAvailableDates: TFDQuery
    Connection = dmMfgTemperatureGraph.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      
        'SELECT DISTINCT CAST(CONVERT(VARCHAR(10), Frequency, 120) AS DAT' +
        'ETIME) AS Frequency'
      'FROM MfgTemperature'
      'ORDER BY [Frequency]')
    Left = 312
    Top = 289
  end
  object dsAvailableDates: TDataSource
    DataSet = qryAvailableDates
    Left = 312
    Top = 345
  end
  object qryFinishing1: TFDQuery
    Connection = dmMfgTemperatureGraph.conMPCS
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'SELECT'
      #9'[Area]'
      
        #9',REPLACE(CONVERT(varchar(20),dateadd(minute, datediff(minute,0,' +
        '[Frequency]) / 15 * 15, 0),22) ,'#39':00 '#39','#39' '#39') AS [Frequency]'
      #9',[Temperature]'
      #9',[Frequency] As dtFrequency'
      'FROM MfgTemperature'
      'WHERE Area = '#39'Finishing-1'#39
      
        #9'AND CONVERT(VARCHAR(10), Frequency, 120) BETWEEN @STARTDATE AND' +
        ' @ENDDATE'
      ' ORDER BY MfgTemperature.Frequency')
    Left = 104
    Top = 216
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45476d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45476d
      end>
  end
  object dsFinishing1: TDataSource
    DataSet = qryFinishing1
    Left = 104
    Top = 272
  end
  object qryFinishing2: TFDQuery
    Connection = dmMfgTemperatureGraph.conMPCS
    SQL.Strings = (
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'SELECT'
      #9'[Area]'
      
        #9',REPLACE(CONVERT(varchar(20),dateadd(minute, datediff(minute,0,' +
        '[Frequency]) / 15 * 15, 0),22) ,'#39':00 '#39','#39' '#39') AS [Frequency]'
      #9',[Temperature]'
      #9',[Frequency] As dtFrequency'
      'FROM MfgTemperature'
      'WHERE Area = '#39'Finishing-2'#39
      
        #9'AND CONVERT(VARCHAR(10), Frequency, 120) BETWEEN @STARTDATE AND' +
        ' @ENDDATE'
      ' ORDER BY MfgTemperature.Frequency')
    Left = 104
    Top = 328
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45839d
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45839d
      end>
  end
  object dsFinishing2: TDataSource
    DataSet = qryFinishing2
    Left = 104
    Top = 384
  end
end
