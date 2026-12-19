object frmInstallersMultiPTO: TfrmInstallersMultiPTO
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
    object Label3: TLabel
      Left = 112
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
      Images = dmInstallersPTO.ButtonImageList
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
    object lkEmployees: TcxImageComboBox
      Left = 201
      Top = 11
      Properties.Alignment.Horz = taCenter
      Properties.Items = <>
      Properties.OnChange = lkEmployeesPropertiesChange
      TabOrder = 1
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
    ExplicitLeft = 1
    ExplicitTop = 38
    object pCal: TPlannerCalendar
      Left = 1
      Top = 1
      Width = 500
      Height = 394
      EventDayColor = clBlack
      EventFont.Charset = DEFAULT_CHARSET
      EventFont.Color = clWindowText
      EventFont.Height = -11
      EventFont.Name = 'Tahoma'
      EventFont.Style = [fsBold]
      EventMarkerColor = clYellow
      EventMarkerShape = evsRectangle
      Align = alLeft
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
      Enable = False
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
      ExplicitLeft = 6
      ExplicitTop = -3
      ExplicitHeight = 365
      TMSStyle = 0
    end
    object btnAssign: TButton
      Left = 512
      Top = 87
      Width = 128
      Height = 59
      Caption = 'Assign PTO Dates >>'
      TabOrder = 1
      OnClick = btnAssignClick
    end
    object grd: TcxGrid
      Left = 646
      Top = 1
      Width = 503
      Height = 394
      Align = alRight
      TabOrder = 2
      LookAndFeel.ScrollbarMode = sbmClassic
      object tv: TcxGridDBTableView
        DataController.DataSource = dsInstallersPTO
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
          end>
        NewItemRow.InfoText = 'Click here to add an Installers PTO'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmInstallersPTO.styOdd
        Styles.Header = dmInstallersPTO.cxBold
        object tvID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvFullName: TcxGridDBColumn
          Caption = 'Employee Name'
          DataBinding.FieldName = 'BadgeNumber'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.DropDownListStyle = lsFixedList
          Properties.KeyFieldNames = 'InstallerBadgeNumber'
          Properties.ListColumns = <
            item
              FieldName = 'FullName'
            end>
          Properties.ListOptions.GridLines = glNone
          Properties.ListOptions.ShowHeader = False
          Properties.ListSource = dsEmployees
          HeaderAlignmentHorz = taCenter
          Width = 150
        end
        object tvBadgeNumber: TcxGridDBColumn
          Caption = 'Badge #'
          DataBinding.FieldName = 'BadgeNumber'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 77
        end
        object tvPTODate: TcxGridDBColumn
          Caption = 'PTO Date'
          DataBinding.FieldName = 'PTODate'
          PropertiesClassName = 'TcxDateEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.SaveTime = False
          Properties.ShowTime = False
          HeaderAlignmentHorz = taCenter
          Width = 86
        end
        object tvComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 240
        end
      end
      object lv: TcxGridLevel
        GridView = tv
      end
    end
  end
  object dsInstallersPTO: TDataSource
    DataSet = datInstallersPTO
    Left = 736
    Top = 240
  end
  object alDB: TActionList
    Images = dmInstallersPTO.ButtonImageList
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
  object dsEmployees: TDataSource
    DataSet = qryEmployees
    Left = 136
    Top = 168
  end
  object qryEmployees: TFDQuery
    Connection = dmInstallersPTO.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT E.InstallerBadgeNumber, EL.FullName'
      'FROM InstallCrewEmployees E'
      
        #9'LEFT OUTER JOIN HR.dbo.vEmployeeList EL ON EL.BadgeNumber = E.I' +
        'nstallerBadgeNumber'
      'ORDER BY EL.FullName')
    Left = 136
    Top = 121
  end
  object qryValidDates: TFDQuery
    Connection = dmInstallersPTO.conMPCS
    SQL.Strings = (
      'SELECT CalendarDays '
      'FROM Calendar '
      
        'WHERE WorkorderDays = '#39'workday'#39' AND CalendarDays BETWEEN :StartD' +
        'ate AND :EndDate')
    Left = 240
    Top = 161
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryInvalidDates: TFDQuery
    Connection = dmInstallersPTO.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT CalendarDays, WorkOrderDays '
      'FROM Calendar '
      
        'WHERE WorkorderDays <> '#39'workday'#39' AND CalendarDays BETWEEN :Start' +
        'Date AND :EndDate')
    Left = 304
    Top = 161
    ParamData = <
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
  object datInstallersPTO: TFDQuery
    AfterPost = datInstallersPTOAfterPost
    AfterDelete = datInstallersPTOAfterDelete
    Connection = dmInstallersPTO.conMPCS
    UpdateOptions.UpdateTableName = 'InstallersPTO'
    SQL.Strings = (
      'DECLARE @BADGENUMBER INT = :BadgeNumber'
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @ENDDATE DATETIME = :EndDate'
      'SELECT    '
      #9'E.ID   '
      #9',E.BadgeNumber   '
      #9',E.PTODate   '
      #9',E.Comments'
      'FROM InstallersPTO E '
      
        'WHERE E.BadgeNumber = @BADGENUMBER AND CAST(E.PTODate AS DATE) B' +
        'ETWEEN CAST(@STARTDATE AS DATE) AND CAST(@ENDDATE AS DATE) ')
    Left = 733
    Top = 177
    ParamData = <
      item
        Name = 'BADGENUMBER'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'STARTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ENDDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
  object updCrew11: TFDCommand
    Connection = dmInstallersPTO.conMPCS
    CommandText.Strings = (
      'DECLARE @BADGENUMBER INT = :BadgeNumber'
      'DECLARE @PTODATE DATETIME = :PTODate'
      'DECLARE @DELETE BIT = :Delete'
      ''
      'DECLARE @FOUND INT'
      ''
      'IF @DELETE = 1'
      'BEGIN'
      
        #9'DELETE FROM InstallersPTO WHERE BadgeNumber = @BADGENUMBER AND ' +
        'CAST(PTODate AS DATE) = CAST(@PTODATE AS DATE)'
      'END'
      'ELSE'
      'BEGIN'
      #9'SET @FOUND = '
      #9#9'(SELECT COUNT(*) '
      #9#9' FROM InstallersSchedule '
      
        #9#9' WHERE InstallersBadgeNumber = @BADGENUMBER AND CAST(RowID AS ' +
        'INT) = CAST(@PTODATE AS INT))'
      ''
      #9'IF @FOUND = 0'
      #9'BEGIN'#9
      
        #9#9'INSERT INTO InstallersSchedule (RowID, CrewID, JobID, Installe' +
        'rsBadgeNumber, Hours)'
      #9#9'VALUES (CAST(@PTODATE AS INT), 11, 0, @BADGENUMBER, 8)'
      #9'END'
      'END'
      '')
    ParamData = <
      item
        Name = 'BADGENUMBER'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PTODATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DELETE'
        DataType = ftBoolean
        ParamType = ptInput
        Value = Null
      end>
    Left = 816
    Top = 216
  end
end
