object frmEmployeeMultiPTO: TfrmEmployeeMultiPTO
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'PTO Multi Day Selection'
  ClientHeight = 437
  ClientWidth = 1150
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1150
    Height = 41
    Align = alTop
    ParentBackground = False
    TabOrder = 1
    object Label2: TLabel
      Left = 118
      Top = 14
      Width = 61
      Height = 13
      Caption = 'Department:'
    end
    object Label3: TLabel
      Left = 392
      Top = 14
      Width = 83
      Height = 13
      Caption = 'Employee Name: '
    end
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 96
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmEmployeePTO.ButtonImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      object btnSave: TToolButton
        Left = 0
        Top = 0
        Action = acSave
      end
      object Separator1: TToolButton
        Left = 39
        Top = 0
        Width = 8
        Caption = 'Separator1'
        Style = tbsSeparator
      end
      object btnCancel: TToolButton
        Left = 47
        Top = 0
        Action = acCancel
      end
    end
    object cbDepartment: TcxComboBox
      Left = 185
      Top = 11
      Properties.OnChange = cbDepartmentPropertiesChange
      TabOrder = 1
      Text = 'cbDepartment'
      Width = 121
    end
    object lkEmployees: TcxImageComboBox
      Left = 481
      Top = 11
      Properties.Alignment.Horz = taCenter
      Properties.Items = <>
      Properties.OnChange = lkEmployeesPropertiesChange
      TabOrder = 2
      Width = 121
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 41
    Width = 1150
    Height = 396
    Align = alClient
    ParentBackground = False
    TabOrder = 0
    object pCal: TPlannerCalendar
      Left = 6
      Top = 5
      Width = 500
      Height = 365
      EventDayColor = clBlack
      EventFont.Charset = DEFAULT_CHARSET
      EventFont.Color = clWindowText
      EventFont.Height = -11
      EventFont.Name = 'Tahoma'
      EventFont.Style = [fsBold]
      EventMarkerColor = clYellow
      EventMarkerShape = evsRectangle
      BackgroundPosition = bpTiled
      BorderWidth = 1
      CaptionColor = clNone
      CaptionTextColor = clWindowText
      DateDownColor = 557032
      DateHoverColor = 12775167
      DateSelectColor = 7454719
      DateSelectBorderColor = 7454719
      DayFont.Charset = DEFAULT_CHARSET
      DayFont.Color = clWindowText
      DayFont.Height = -11
      DayFont.Name = 'Tahoma'
      DayFont.Style = []
      EventHints = True
      FocusColor = clHighlight
      HeaderColor = clNone
      InActiveColor = clWhite
      InversColor = clTeal
      LineColor = clGray
      Line3D = False
      Look = lookFlat
      MultiSelect = True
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
      WeekFont.Charset = DEFAULT_CHARSET
      WeekFont.Color = clWindowText
      WeekFont.Height = -11
      WeekFont.Name = 'Tahoma'
      WeekFont.Style = []
      WeekName = 'Wk'
      SelectColor = clTeal
      SelectFontColor = clWhite
      StartDay = 7
      TextColor = clBlack
      TodayFormat = '"Today" DDD/mm, YYYY'
      WeekendColor = clRed
      Day = 19
      Month = 11
      Year = 2018
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnMonthChange = pCalMonthChange
      OnYearChange = pCalMonthChange
      GradientStartColor = 16572875
      GradientEndColor = 14722429
      GradientDirection = gdVertical
      MonthGradientStartColor = 16572875
      MonthGradientEndColor = 14722429
      MonthGradientDirection = gdHorizontal
      HintPrevYear = 'Previous Year'
      HintPrevMonth = 'Previous Month'
      HintNextMonth = 'Next Month'
      HintNextYear = 'Next Year'
      Version = '2.4.5.0'
      UIStyle = tsOffice2003Blue
      TMSStyle = 0
    end
    object grd: TcxGrid
      Left = 646
      Top = 6
      Width = 563
      Height = 365
      TabOrder = 1
      LookAndFeel.ScrollbarMode = sbmClassic
      object tv: TcxGridDBTableView
        DataController.DataSource = dsEmployeePTO
        DataController.Options = [dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            FieldName = 'PTODate'
            Column = tvPTODate
          end>
        OptionsBehavior.CellHints = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmEmployeePTO.styOdd
        Styles.Header = dmEmployeePTO.cxBold
        object tvID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
          Width = 48
        end
        object tvEmployeeID: TcxGridDBColumn
          Caption = 'Employee ID'
          DataBinding.FieldName = 'EmployeeID'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvPTODate: TcxGridDBColumn
          Caption = 'PTO Date'
          DataBinding.FieldName = 'PTODate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.SaveTime = False
          Properties.ShowTime = False
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 92
        end
        object tvCallIn: TcxGridDBColumn
          Caption = 'Call In'
          DataBinding.FieldName = 'CallIn'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvPartial: TcxGridDBColumn
          DataBinding.FieldName = 'Partial'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvLOA: TcxGridDBColumn
          DataBinding.FieldName = 'LOA'
          HeaderAlignmentHorz = taCenter
          Width = 70
        end
        object tvComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          Width = 222
        end
      end
      object lv: TcxGridLevel
        GridView = tv
      end
    end
    object btnAssign: TButton
      Left = 512
      Top = 87
      Width = 128
      Height = 42
      Caption = 'Assign PTO Dates >>'
      TabOrder = 2
      OnClick = btnAssignClick
    end
  end
  object qryValidDates: TADODataSet
    Connection = dmEmployeePTO.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT CalendarDays '#13#10'FROM Calendar '#13#10'WHERE WorkorderDays = '#39'wor' +
      'kday'#39' AND CalendarDays BETWEEN :StartDate AND :EndDate'
    Parameters = <
      item
        Name = 'StartDate'
        DataType = ftDateTime
        NumericScale = 3
        Precision = 23
        Size = 16
        Value = Null
      end
      item
        Name = 'EndDate'
        DataType = ftDateTime
        NumericScale = 3
        Precision = 23
        Size = 16
        Value = Null
      end>
    Left = 288
    Top = 88
  end
  object datEmployeePTO: TADODataSet
    Connection = dmEmployeePTO.conMPCS
    CursorType = ctStatic
    CommandText = 
      'SELECT *'#13#10'FROM Employee_PTO E'#13#10'WHERE E.EmployeeID = :EmployeeID ' +
      'AND E.PTODate BETWEEN :StartDate AND :EndDate'
    Parameters = <
      item
        Name = 'EmployeeID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 372
      end
      item
        Name = 'StartDate'
        Attributes = [paNullable]
        DataType = ftDateTime
        NumericScale = 3
        Precision = 23
        Size = 16
        Value = Null
      end
      item
        Name = 'EndDate'
        Attributes = [paNullable]
        DataType = ftDateTime
        NumericScale = 3
        Precision = 23
        Size = 16
        Value = Null
      end>
    Left = 792
    Top = 128
  end
  object cdsEmployeePTO: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspEmployeePTO'
    Left = 792
    Top = 234
  end
  object dspEmployeePTO: TDataSetProvider
    DataSet = datEmployeePTO
    Left = 792
    Top = 181
  end
  object dsEmployeePTO: TDataSource
    DataSet = cdsEmployeePTO
    Left = 792
    Top = 288
  end
  object qryInvalidDates: TADODataSet
    Connection = dmEmployeePTO.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT CalendarDays, WorkOrderDays '#13#10'FROM Calendar '#13#10'WHERE Worko' +
      'rderDays <> '#39'workday'#39' AND CalendarDays BETWEEN :StartDate AND :E' +
      'ndDate'
    Parameters = <
      item
        Name = 'StartDate'
        DataType = ftDateTime
        NumericScale = 3
        Precision = 23
        Size = 16
        Value = Null
      end
      item
        Name = 'EndDate'
        DataType = ftDateTime
        NumericScale = 3
        Precision = 23
        Size = 16
        Value = Null
      end>
    Left = 336
    Top = 88
  end
  object alDB: TActionList
    Images = dmEmployeePTO.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 568
    Top = 72
    object acSave: TAction
      Category = 'DBAction'
      Caption = '&Save'
      Hint = 'Save all changes made'
      ImageIndex = 0
      ShortCut = 16467
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Category = 'DBAction'
      Caption = '&Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      ShortCut = 16474
      OnExecute = acCancelExecute
    end
  end
  object qryDepartment: TADODataSet
    Connection = dmEmployeePTO.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @DEPARTMENT VARCHAR(150) = :Department'#13#10#13#10'IF LEN(@DEPART' +
      'MENT) > 0'#13#10'BEGIN'#13#10#9'SET @DEPARTMENT = '#39'%'#39'+@DEPARTMENT+'#39'%'#39#13#10'END'#13#10'E' +
      'LSE'#13#10'BEGIN'#13#10#9'SET @DEPARTMENT = '#39'%'#39#13#10'END'#13#10#13#10'SELECT DISTINCT MainD' +
      'ept '#13#10'FROM Training_Employees '#13#10'WHERE MainDept IS NOT NULL AND T' +
      'ermDate IS NULL'#13#10#9'AND MainDept LIKE @DEPARTMENT'#13#10'ORDER BY MainDe' +
      'pt'
    Parameters = <
      item
        Name = 'Department'
        Size = -1
        Value = Null
      end>
    Left = 208
    Top = 88
  end
  object qryEmployees: TADODataSet
    Connection = dmEmployeePTO.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @DEPARTMENT VARCHAR(150) = :Department'#13#10#13#10'IF LEN(@DEPART' +
      'MENT) > 0'#13#10'BEGIN'#13#10#9'SET @DEPARTMENT = '#39'%'#39'+@DEPARTMENT+'#39'%'#39#13#10'END'#13#10'E' +
      'LSE'#13#10'BEGIN'#13#10#9'SET @DEPARTMENT = '#39'%'#39#13#10'END'#13#10#13#10'SELECT ID, MainDept, ' +
      'SubDept, FullName '#13#10'FROM Training_Employees '#13#10'WHERE TermDate IS ' +
      'NULL '#13#10#9'AND MainDept LIKE @DEPARTMENT'#13#10'ORDER BY FullName'
    Parameters = <
      item
        Name = 'Department'
        Size = -1
        Value = Null
      end>
    Left = 240
    Top = 88
  end
  object dsDepartment: TDataSource
    DataSet = qryDepartment
    Left = 208
    Top = 120
  end
  object dsEmployees: TDataSource
    DataSet = qryEmployees
    Left = 240
    Top = 120
  end
end
