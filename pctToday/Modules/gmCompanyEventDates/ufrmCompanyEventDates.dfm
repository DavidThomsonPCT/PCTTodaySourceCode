object frmCompanyEventDates: TfrmCompanyEventDates
  Left = 0
  Top = 0
  Caption = 'Company Event Dates'
  ClientHeight = 837
  ClientWidth = 1538
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poMainFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 15
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 0
    Width = 1538
    Height = 837
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Events Calendar'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    DesignSize = (
      1532
      831)
    object pcYear: TPlannerCalendarGroup
      Left = 4
      Top = 20
      Width = 804
      Height = 804
      EventDayColor = clBlack
      EventFont.Charset = DEFAULT_CHARSET
      EventFont.Color = clWindowText
      EventFont.Height = -12
      EventFont.Name = 'Segoe UI'
      EventFont.Style = [fsBold]
      EventMarkerColor = clYellow
      EventMarkerShape = evsCircle
      BackgroundPosition = bpTiled
      Color = clWhite
      ColCount = 4
      RowCount = 4
      CalendarWidth = 200
      CalendarHeight = 200
      StartDay = 1
      StartMonth = 10
      StartYear = 2025
      SpliterV = 2
      SpliterH = 2
      SplitterColor = clBtnFace
      SplitterBevel = True
      LineColor = clSilver
      Line3D = False
      GradientDirection = gdVertical
      GradientStartColor = clWhite
      GradientEndColor = clWhite
      MonthGradientDirection = gdVertical
      MonthGradientStartColor = 16444643
      MonthGradientEndColor = 16444643
      Browsers.PrevMonth = False
      Browsers.NextMonth = False
      HintPrevYear = 'Previous Year'
      HintPrevMonth = 'Previous Month'
      HintNextYear = 'Next Year'
      HintNextMonth = 'Next Month'
      AutoThemeAdapt = False
      BevelOuter = bvNone
      BevelWidth = 1
      BorderWidth = 0
      CalendarBevelInner = bvNone
      CalendarBevelOuter = bvRaised
      CalendarBevelWidth = 0
      CalendarBorderWidth = 1
      CalendarBorderStyle = bsNone
      DateDownColor = 14925219
      DateHoverColor = 15917525
      DateSelectColor = 15917525
      DateSelectBorderColor = 15917525
      ShowHint = True
      ParentShowHint = False
      Day = 20
      Month = 10
      Year = 2025
      Look = lookFlat
      MultiSelect = False
      DayFont.Charset = DEFAULT_CHARSET
      DayFont.Color = clWindowText
      DayFont.Height = -12
      DayFont.Name = 'Segoe UI'
      DayFont.Style = []
      WeekFont.Charset = DEFAULT_CHARSET
      WeekFont.Color = clWindowText
      WeekFont.Height = -12
      WeekFont.Name = 'Segoe UI'
      WeekFont.Style = []
      NameOfDays.Monday = 'Mon'
      NameOfDays.Tuesday = 'Tue'
      NameOfDays.Wednesday = 'Wed'
      NameOfDays.Thursday = 'Thu'
      NameOfDays.Friday = 'Fri'
      NameOfDays.Saturday = 'Sat'
      NameOfDays.Sunday = 'Sun'
      NameOfMonths.January = 'Jan'
      NameOfMonths.February = 'Feb'
      NameOfMonths.March = 'Mar'
      NameOfMonths.April = 'Apr'
      NameOfMonths.May = 'May'
      NameOfMonths.June = 'Jun'
      NameOfMonths.July = 'Jul'
      NameOfMonths.August = 'Aug'
      NameOfMonths.September = 'Sep'
      NameOfMonths.October = 'Oct'
      NameOfMonths.November = 'Nov'
      NameOfMonths.December = 'Dec'
      NameOfMonths.UseIntlNames = True
      TabOrder = 0
      TextColor = clBlack
      SelectColor = clNone
      SelectFontColor = clNone
      InActiveColor = 13948116
      HeaderColor = clBtnFace
      FocusColor = clHighlight
      InversColor = clWhite
      WeekendColor = clRed
      ShowSelection = False
      ShowToday = True
      ShowWeeks = False
      EventHints = True
      CaptionTextColor = clBlack
      OnYearChange = pcYearYearChange
      Version = '2.4.5.0'
      TMSStyle = 8
    end
    object GroupBox1: TGroupBox
      Left = 813
      Top = 43
      Width = 167
      Height = 199
      Caption = 'Legend'
      TabOrder = 1
      object shHolidays: TShape
        Left = 10
        Top = 21
        Width = 16
        Height = 16
        Brush.Color = clRed
        Shape = stCircle
      end
      object shPayDay: TShape
        Left = 10
        Top = 57
        Width = 16
        Height = 16
        Brush.Color = clGreen
        Shape = stCircle
      end
      object shCompanyShutdown: TShape
        Left = 10
        Top = 90
        Width = 16
        Height = 16
        Brush.Color = 4435960
        Shape = stCircle
      end
      object shMFGShutdown: TShape
        Left = 10
        Top = 127
        Width = 16
        Height = 16
        Brush.Color = 5877419
        Shape = stCircle
      end
      object shCompanyMeetings: TShape
        Left = 10
        Top = 161
        Width = 16
        Height = 16
        Brush.Color = clPurple
        Shape = stRoundRect
      end
      object cxLabel6: TcxLabel
        Left = 26
        Top = 19
        Caption = '- Holidays'
        TabOrder = 0
      end
      object cxLabel7: TcxLabel
        Left = 26
        Top = 54
        Caption = '- Pay Days'
        TabOrder = 1
      end
      object cxLabel8: TcxLabel
        Left = 26
        Top = 89
        Caption = '- Company Shutdown'
        TabOrder = 2
      end
      object cxLabel9: TcxLabel
        Left = 26
        Top = 124
        Caption = '- MFG Shutdown'
        TabOrder = 3
      end
      object cxLabel1: TcxLabel
        Left = 26
        Top = 160
        Caption = '- Company Meetings'
        TabOrder = 4
      end
    end
    object btnEventDates: TcxButton
      Left = 813
      Top = 384
      Width = 167
      Height = 25
      Caption = 'Add Events Dates'
      TabOrder = 2
      OnClick = btnEventDatesClick
    end
    object btnClosures: TcxButton
      Left = 813
      Top = 415
      Width = 167
      Height = 25
      Caption = 'Import Closures from MFG'
      TabOrder = 3
      OnClick = btnClosuresClick
    end
    object btnHolidays: TcxButton
      Left = 813
      Top = 446
      Width = 167
      Height = 25
      Caption = 'Import Holidays from MFG'
      TabOrder = 4
      OnClick = btnHolidaysClick
    end
    object cxLabel2: TcxLabel
      Left = 1000
      Top = 71
      Caption = 'Company Announcements'
      TabOrder = 5
    end
    object btnSave: TcxButton
      Left = 1175
      Top = 65
      Width = 75
      Height = 25
      Caption = 'Save'
      TabOrder = 6
      OnClick = btnSaveClick
    end
    object btnCancel: TcxButton
      Left = 1256
      Top = 65
      Width = 75
      Height = 25
      Caption = 'Cancel'
      TabOrder = 7
      OnClick = btnCancelClick
    end
    object edtCompanyAnnouncements: TcxDBRichEdit
      Left = 1000
      Top = 109
      Anchors = [akLeft, akTop, akRight, akBottom]
      DataBinding.DataField = 'Description'
      DataBinding.DataSource = dsAnnouncements
      Properties.Alignment = taLeftJustify
      Properties.AllowObjects = True
      Style.BorderStyle = ebsNone
      TabOrder = 8
      Height = 715
      Width = 524
    end
  end
  object qryEvents: TFDQuery
    Connection = dmCompanyEvents.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM EventsCalendar'
      'WHERE YEAR(CalendarDays) >= :Year')
    Left = 832
    Top = 240
    ParamData = <
      item
        Name = 'YEAR'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object cxStyleRepository1: TcxStyleRepository
    Left = 832
    Top = 296
    PixelsPerInch = 96
    object styEventColor: TcxStyle
      AssignedValues = [svColor]
      Color = clGreen
    end
  end
  object cmdClosures: TFDCommand
    Connection = dmCompanyEvents.conHR
    CommandText.Strings = (
      'DECLARE @YEAR INT = :Year'
      'DECLARE @STARTYEAR DATETIME'
      'DECLARE @ENDYEAR DATETIME'
      ''
      'SET @STARTYEAR = '#39'01/01/'#39'+CAST(@YEAR AS CHAR(4))'
      'SET @ENDYEAR = '#39'12/31/'#39'+CAST(@YEAR AS CHAR(4))'
      ''
      'INSERT INTO HR.dbo.EventsCalendar'
      
        'SELECT C.CalendarDays, '#39'MFG Shutdown'#39' AS Description, '#39'$59AEAB'#39' ' +
        'AS ColorHex, '#39'Circle'#39' AS Shape'
      'FROM mpcs.dbo.Calendar C'
      
        #9'LEFT OUTER JOIN HR.dbo.EventsCalendar EC ON EC.CalendarDays = C' +
        '.CalendarDays'
      'WHERE C.CalendarDays BETWEEN @STARTYEAR AND @ENDYEAR'
      #9'AND C.OfficeWorkdays IN ('#39'Closure'#39')'
      #9'AND EC.CalendarDays IS NULL')
    ParamData = <
      item
        Name = 'YEAR'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 1016
    Top = 416
  end
  object cmdHolidays: TFDCommand
    Connection = dmCompanyEvents.conHR
    CommandText.Strings = (
      'DECLARE @YEAR INT = :Year'
      'DECLARE @STARTYEAR DATETIME'
      'DECLARE @ENDYEAR DATETIME'
      ''
      'INSERT INTO HR.dbo.EventsCalendar'
      
        'SELECT C.CalendarDays, C.OfficeWorkdays AS Description, '#39'$0000FF' +
        #39' AS ColorHex, '#39'Circle'#39' AS Shape'
      'FROM mpcs.dbo.Calendar C'
      
        #9'LEFT OUTER JOIN HR.dbo.EventsCalendar EC ON EC.CalendarDays = C' +
        '.CalendarDays'
      'WHERE C.CalendarDays BETWEEN @STARTYEAR AND @ENDYEAR'
      #9'AND C.OfficeWorkdays IN ('#39'Holiday'#39')'
      #9'AND EC.CalendarDays IS NULL')
    ParamData = <
      item
        Name = 'YEAR'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 1016
    Top = 456
  end
  object datAnnouncements: TFDQuery
    Connection = dmCompanyEvents.conHR
    SQL.Strings = (
      'SELECT ID'
      #9',Description'
      'FROM HR.dbo.CompanyAnnouncements'
      'WHERE ID = 1')
    Left = 1184
    Top = 288
  end
  object dsAnnouncements: TDataSource
    DataSet = datAnnouncements
    Left = 1216
    Top = 288
  end
  object ActionList1: TActionList
    Images = dmCompanyEvents.ImageList1
    OnUpdate = ActionList1Update
    Left = 1184
    Top = 176
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
    end
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 0
    end
  end
  object qryLegendColors: TFDQuery
    Connection = dmCompanyEvents.conHR
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      
        'SELECT REPLACE(CASE WHEN Description NOT IN ('#39'Company Shutdown'#39',' +
        #39'Pay Day'#39','#39'MFG Shutdown'#39','#39'Company Shutdown'#39') THEN '#39'Holidays'#39' ELS' +
        'E Description END, '#39' '#39','#39#39') AS Description'
      #9',MAX(ColorHex) AS ColorHex '
      'FROM EventsCalendar '
      'WHERE Description IS NOT NULL'
      
        'GROUP BY CASE WHEN Description NOT IN ('#39'Company Shutdown'#39','#39'Pay D' +
        'ay'#39','#39'MFG Shutdown'#39','#39'Company Shutdown'#39') THEN '#39'Holidays'#39' ELSE Desc' +
        'ription END'
      '')
    Left = 933
    Top = 75
  end
end
