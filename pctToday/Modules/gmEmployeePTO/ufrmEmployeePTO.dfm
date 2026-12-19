object frmEmployeePTO: TfrmEmployeePTO
  Left = 0
  Top = 0
  Caption = 'Employee PTO / Call Ins'
  ClientHeight = 813
  ClientWidth = 1686
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Menu = mmPTO
  Position = poMainFormCenter
  OnShow = FormShow
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 866
    Top = 25
    Height = 788
    Align = alRight
    ExplicitLeft = 688
    ExplicitTop = 240
    ExplicitHeight = 100
  end
  object tcMainDept: TcxTabControl
    Left = 0
    Top = 0
    Width = 1686
    Height = 25
    Align = alTop
    TabOrder = 0
    Properties.CustomButtons.Buttons = <>
    OnClick = tcMainDeptClick
    ClientRectBottom = 25
    ClientRectRight = 1686
    ClientRectTop = 0
  end
  object pnlCalendar: TPanel
    Left = 0
    Top = 25
    Width = 866
    Height = 788
    Align = alClient
    Caption = 'pnlCalendar'
    TabOrder = 1
    object pnlSubDept: TPanel
      Left = 1
      Top = 1
      Width = 864
      Height = 41
      Align = alTop
      TabOrder = 0
      DesignSize = (
        864
        41)
      object lbDate: TLabel
        Left = 692
        Top = 9
        Width = 104
        Height = 19
        Alignment = taRightJustify
        Anchors = [akTop, akRight]
        Caption = 'mm/dd/yyyy'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        ExplicitLeft = 814
      end
      object btnHideShow: TSpeedButton
        Left = 840
        Top = 1
        Width = 23
        Height = 39
        Hint = 'Show / Hide Data Entry'
        Align = alRight
        Caption = '>'
        ParentShowHint = False
        ShowHint = True
        OnClick = btnHideShowClick
        ExplicitLeft = 568
        ExplicitTop = 8
        ExplicitHeight = 22
      end
      object cbSubDept: TcxComboBox
        Left = 10
        Top = 9
        Properties.OnCloseUp = cbSubDeptPropertiesCloseUp
        TabOrder = 0
        Text = 'All Departments'
        Width = 177
      end
    end
    object plMonth: TDBPlannerMonthView
      Left = 1
      Top = 42
      Width = 864
      Height = 745
      Cursor = crDefault
      Align = alClient
      AttachementGlyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000000000000000000000000
        8000008000000080800080000000800080008080000080808000C0C0C0000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
        8888888888700078888888888708880788888888808808808888888880808080
        8888888880808080888888888080808088888888808080808888888880808080
        8888888880808080888888888080808088888888808080808888888888808080
        8888888888808880888888888888000888888888888888888888}
      Balloon.Enable = False
      BevelOuter = bvNone
      BorderWidth = 1
      CaptionColor = 16575452
      CaptionColorTo = 16571329
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clBlack
      CaptionFont.Height = -11
      CaptionFont.Name = 'Tahoma'
      CaptionFont.Style = []
      Color = clWhite
      Completion.Font.Charset = DEFAULT_CHARSET
      Completion.Font.Color = clWindowText
      Completion.Font.Height = -11
      Completion.Font.Name = 'Arial'
      Completion.Font.Style = []
      DateFormat = 'dd/mm/yyyy'
      DayFont.Charset = DEFAULT_CHARSET
      DayFont.Color = clBlack
      DayFont.Height = -11
      DayFont.Name = 'Tahoma'
      DayFont.Style = []
      DefaultItem.CaptionBkg = 16109705
      DefaultItem.CaptionBkgTo = 16109705
      DefaultItem.CaptionFont.Charset = DEFAULT_CHARSET
      DefaultItem.CaptionFont.Color = clWindowText
      DefaultItem.CaptionFont.Height = -11
      DefaultItem.CaptionFont.Name = 'Tahoma'
      DefaultItem.CaptionFont.Style = []
      DefaultItem.ColorTo = clWhite
      DefaultItem.Cursor = -1
      DefaultItem.Font.Charset = DEFAULT_CHARSET
      DefaultItem.Font.Color = clWindowText
      DefaultItem.Font.Height = -11
      DefaultItem.Font.Name = 'Tahoma'
      DefaultItem.Font.Style = []
      DefaultItem.ItemBegin = 16
      DefaultItem.ItemEnd = 17
      DefaultItem.ItemPos = 0
      DefaultItem.Name = 'PlannerItem0'
      DefaultItem.ReadOnly = True
      DefaultItem.SelectColor = 16571329
      DefaultItem.SelectColorTo = 16575452
      DefaultItem.Shadow = True
      DefaultItem.TrackColor = 16571329
      DefaultItem.TrackSelectColor = 11369558
      DeleteGlyph.Data = {
        36050000424D3605000000000000360400002800000010000000100000000100
        0800000000000001000000000000000000000001000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000C0DCC000F0CA
        A6000020400000206000002080000020A0000020C0000020E000004000000040
        20000040400000406000004080000040A0000040C0000040E000006000000060
        20000060400000606000006080000060A0000060C0000060E000008000000080
        20000080400000806000008080000080A0000080C0000080E00000A0000000A0
        200000A0400000A0600000A0800000A0A00000A0C00000A0E00000C0000000C0
        200000C0400000C0600000C0800000C0A00000C0C00000C0E00000E0000000E0
        200000E0400000E0600000E0800000E0A00000E0C00000E0E000400000004000
        20004000400040006000400080004000A0004000C0004000E000402000004020
        20004020400040206000402080004020A0004020C0004020E000404000004040
        20004040400040406000404080004040A0004040C0004040E000406000004060
        20004060400040606000406080004060A0004060C0004060E000408000004080
        20004080400040806000408080004080A0004080C0004080E00040A0000040A0
        200040A0400040A0600040A0800040A0A00040A0C00040A0E00040C0000040C0
        200040C0400040C0600040C0800040C0A00040C0C00040C0E00040E0000040E0
        200040E0400040E0600040E0800040E0A00040E0C00040E0E000800000008000
        20008000400080006000800080008000A0008000C0008000E000802000008020
        20008020400080206000802080008020A0008020C0008020E000804000008040
        20008040400080406000804080008040A0008040C0008040E000806000008060
        20008060400080606000806080008060A0008060C0008060E000808000008080
        20008080400080806000808080008080A0008080C0008080E00080A0000080A0
        200080A0400080A0600080A0800080A0A00080A0C00080A0E00080C0000080C0
        200080C0400080C0600080C0800080C0A00080C0C00080C0E00080E0000080E0
        200080E0400080E0600080E0800080E0A00080E0C00080E0E000C0000000C000
        2000C0004000C0006000C0008000C000A000C000C000C000E000C0200000C020
        2000C0204000C0206000C0208000C020A000C020C000C020E000C0400000C040
        2000C0404000C0406000C0408000C040A000C040C000C040E000C0600000C060
        2000C0604000C0606000C0608000C060A000C060C000C060E000C0800000C080
        2000C0804000C0806000C0808000C080A000C080C000C080E000C0A00000C0A0
        2000C0A04000C0A06000C0A08000C0A0A000C0A0C000C0A0E000C0C00000C0C0
        2000C0C04000C0C06000C0C08000C0C0A000F0FBFF00A4A0A000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00D9ED07070707
        0707070707070707ECD9EC5E5E5E5E5E5E5E5E5E5E5E5E5E5DED070D0E161616
        161616160E0E0E0E5E07070D161656561616161616160E0E5E07070D16AF075E
        56561657B7EF0E0E5E07070D56AFF6075F565FAFF6AF160E5E07070D565EAFF6
        075FEFF6AF17160E5E07070D5E5E5EAFF607F6AF161616165E07070D5E5E5E5E
        EFF60756161616165E07070D5E5E5FEFF6EFF6075E1616165E07070D5F5F07F6
        EF5EAFF6075616165E07070D6707F6075E5656AFF60716165E07070DA7AF075F
        5E5E5E5EAFAF56165E07070DA7A7675F5F5E5E5E5E5E56165E07EDAF0D0D0D0D
        0D0D0D0D0D0D0D0D5EECD9ED070707070707070707070707EDD1}
      FocusColor = 16109705
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      GradientStartColor = clNone
      HintPrevYear = 'Previous Year'
      HintPrevMonth = 'Previous Month'
      HintNextMonth = 'Next Month'
      HintNextYear = 'Next Year'
      InActiveColor = clWhite
      InversColor = clGray
      InversBkColor = 16575452
      Items = <>
      LineColor = 13542013
      Line3D = False
      MonthGradientStartColor = clWhite
      MonthGradientEndColor = clWhite
      NameOfDays.Monday = 'Mon'
      NameOfDays.Tuesday = 'Tue'
      NameOfDays.Wednesday = 'Wed'
      NameOfDays.Thursday = 'Thu'
      NameOfDays.Friday = 'Fri'
      NameOfDays.Saturday = 'Sat'
      NameOfDays.Sunday = 'Sun'
      NameOfDays.UseIntlNames = True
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
      PrintOptions.FooterFont.Charset = DEFAULT_CHARSET
      PrintOptions.FooterFont.Color = clWindowText
      PrintOptions.FooterFont.Height = -11
      PrintOptions.FooterFont.Name = 'Tahoma'
      PrintOptions.FooterFont.Style = []
      PrintOptions.HeaderFont.Charset = DEFAULT_CHARSET
      PrintOptions.HeaderFont.Color = clWindowText
      PrintOptions.HeaderFont.Height = -11
      PrintOptions.HeaderFont.Name = 'Tahoma'
      PrintOptions.HeaderFont.Style = []
      SelectColor = 16109705
      SelectFontColor = clBlack
      TabOrder = 1
      TodayColor = 16575452
      TodayColorTo = 16571329
      URLGlyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000000000000000000000000
        8000008000000080800080000000800080008080000080808000C0C0C0000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888880000800
        0088888808F8F0F8F80888808000000000808880F070888070F0888080000000
        0080880408F8F0F8F80880CCC0000400008874CCC2222C4788887CCCC22226C0
        88887CC822222CC088887C822224642088887C888422C220888877CF8CCCC227
        888887F8F8222208888888776888208888888887777778888888}
      WeekFont.Charset = DEFAULT_CHARSET
      WeekFont.Color = clWindowText
      WeekFont.Height = -11
      WeekFont.Name = 'Tahoma'
      WeekFont.Style = []
      WeekName = 'Wk'
      WeekendTextColor = 13542013
      Day = 16
      Month = 10
      Year = 2018
      Version = '3.2.3.3'
      OnItemSelect = plMonthItemSelect
      OnDayDraw = plMonthDayDraw
      OnMonthChange = plMonthMonthChange
      DataBinding.StartTimeField = 'CalendarDays'
      DataBinding.EndTimeField = 'CalendarDays'
      DataBinding.KeyField = 'CalendarDays'
      DataBinding.NotesField = 'FullName'
      DataBinding.SubjectField = 'PeopleOff'
      DataSource = dsCalendarPTO
      TMSStyle = 8
    end
  end
  object pnlGrid: TPanel
    Left = 869
    Top = 25
    Width = 817
    Height = 788
    Align = alRight
    TabOrder = 2
    object pnlToolBar: TPanel
      Left = 1
      Top = 1
      Width = 815
      Height = 41
      Align = alTop
      TabOrder = 0
      object tbPCT: TToolBar
        Left = 1
        Top = 1
        Width = 112
        Height = 39
        Align = alLeft
        ButtonHeight = 38
        ButtonWidth = 39
        DrawingStyle = dsGradient
        Images = dmEmployeePTO.ButtonImageList
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        object Separator1: TToolButton
          Left = 0
          Top = 0
          Width = 8
          Caption = 'Separator1'
          Style = tbsSeparator
        end
        object btnSave: TToolButton
          Left = 8
          Top = 0
          Action = acSave
        end
        object btnCancel: TToolButton
          Left = 47
          Top = 0
          Action = acCancel
        end
        object ToolButton1: TToolButton
          Left = 86
          Top = 0
          Width = 8
          Caption = 'ToolButton1'
          ImageIndex = 2
          Style = tbsSeparator
        end
      end
    end
    object grd: TcxGrid
      Left = 1
      Top = 42
      Width = 815
      Height = 745
      Align = alClient
      TabOrder = 1
      LookAndFeel.ScrollbarMode = sbmClassic
      object tv: TcxGridDBTableView
        DataController.DataSource = dsEmployeePTO
        DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Position = spFooter
            Column = tvEmployeeID
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Format = ',0'
            Kind = skCount
            Column = tvEmployeeID
          end>
        NewItemRow.InfoText = 'Click here to add an Employee PTO or Call in'
        NewItemRow.Visible = True
        OptionsBehavior.CellHints = True
        OptionsBehavior.FocusCellOnTab = True
        OptionsBehavior.FocusFirstCellOnNewRecord = True
        OptionsBehavior.GoToNextCellOnEnter = True
        OptionsCustomize.ColumnsQuickCustomization = True
        OptionsView.Footer = True
        OptionsView.GroupByBox = False
        OptionsView.HeaderAutoHeight = True
        Styles.ContentOdd = dmEmployeePTO.styOdd
        Styles.Header = dmEmployeePTO.cxBold
        object tvID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Visible = False
          HeaderAlignmentHorz = taCenter
        end
        object tvEmployeeID: TcxGridDBColumn
          Caption = 'Full Name'
          DataBinding.FieldName = 'EmployeeID'
          PropertiesClassName = 'TcxLookupComboBoxProperties'
          Properties.Alignment.Horz = taCenter
          Properties.KeyFieldNames = 'ID'
          Properties.ListColumns = <
            item
              FieldName = 'FullName'
            end>
          Properties.ListSource = dsEmployees
          FooterAlignmentHorz = taCenter
          HeaderAlignmentHorz = taCenter
          Width = 157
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
        object tvCallIn: TcxGridDBColumn
          Caption = 'Is it a Call In?'
          DataBinding.FieldName = 'CallIn'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 58
        end
        object tvPTODateTime: TcxGridDBColumn
          Caption = 'Call in Time'
          DataBinding.FieldName = 'PTODate'
          PropertiesClassName = 'TcxTimeEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.TimeFormat = tfHourMin
          Properties.Use24HourFormat = False
          OnGetDisplayText = tvPTODateTimeGetDisplayText
          HeaderAlignmentHorz = taCenter
          Width = 65
        end
        object tvPartial: TcxGridDBColumn
          DataBinding.FieldName = 'Partial'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 51
        end
        object tvLOA: TcxGridDBColumn
          DataBinding.FieldName = 'LOA'
          PropertiesClassName = 'TcxCheckBoxProperties'
          Properties.Alignment = taLeftJustify
          Properties.NullStyle = nssUnchecked
          HeaderAlignmentHorz = taCenter
          Width = 51
        end
        object tvSubDept: TcxGridDBColumn
          Caption = 'Department'
          DataBinding.FieldName = 'SubDept'
          PropertiesClassName = 'TcxTextEditProperties'
          Properties.Alignment.Horz = taCenter
          Properties.ReadOnly = True
          HeaderAlignmentHorz = taCenter
          SortIndex = 0
          SortOrder = soAscending
          Width = 122
        end
        object tvComments: TcxGridDBColumn
          DataBinding.FieldName = 'Comments'
          PropertiesClassName = 'TcxMemoProperties'
          HeaderAlignmentHorz = taCenter
          Width = 182
        end
      end
      object lv: TcxGridLevel
        GridView = tv
      end
    end
  end
  object qryMainDept: TADODataSet
    Connection = dmEmployeePTO.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT DISTINCT MainDept '#13#10'FROM Training_Employees '#13#10'ORDER BY Ma' +
      'inDept'#13#10
    Parameters = <>
    Left = 160
    Top = 208
  end
  object qrySubDept: TADODataSet
    Connection = dmEmployeePTO.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT DISTINCT  MainDept, SubDept '#13#10'FROM Training_Employees'#13#10'WH' +
      'ERE MainDept = :MainDept'#13#10#9'AND SubDept IS NOT NULL'#13#10'ORDER BY Sub' +
      'Dept '
    Parameters = <
      item
        Name = 'MainDept'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 50
        Value = 'Outside Services'
      end>
    Left = 232
    Top = 208
  end
  object dsMainDept: TDataSource
    DataSet = qryMainDept
    Left = 160
    Top = 280
  end
  object dsSubDept: TDataSource
    DataSet = qrySubDept
    Left = 232
    Top = 280
  end
  object alDB: TActionList
    Images = dmEmployeePTO.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 1104
    Top = 288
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
  object datEmployeePTO: TADODataSet
    Connection = dmEmployeePTO.conMPCS
    CursorType = ctStatic
    BeforePost = datEmployeePTOBeforePost
    OnNewRecord = datEmployeePTONewRecord
    CommandText = 
      'SELECT    '#13#10#9'E.ID   '#13#10#9',E.EmployeeID   '#13#10#9',E.PTODate   '#13#10#9',E.Cal' +
      'lIn   '#13#10#9',E.Partial   '#13#10#9',E.LOA   '#13#10#9',E.Comments'#13#10#9',(SELECT SubD' +
      'ept FROM Training_Employees TE WHERE TE.ID = E.EmployeeID) AS Su' +
      'bDept'#13#10#9',(SELECT FullName FROM Training_Employees TE WHERE TE.ID' +
      ' = E.EmployeeID) AS FullName '#13#10'FROM Employee_PTO E '#13#10'WHERE (SELE' +
      'CT TermDate '#13#10#9#9'FROM Training_Employees TE '#13#10#9#9'WHERE TE.ID = E.E' +
      'mployeeID) IS NULL '#13#10#9#9'AND CAST(PTODate AS DATE) = CAST(:Date AS' +
      ' DATE)'#13#10#9#9'AND (SELECT MainDept '#13#10#9#9#9'FROM Training_Employees TE '#13 +
      #10#9#9#9'WHERE TE.ID = E.EmployeeID) = :MainDept'#13#10#9#9'AND (SELECT SubDe' +
      'pt '#13#10#9#9#9'FROM Training_Employees TE '#13#10#9#9#9'WHERE TE.ID = E.Employee' +
      'ID) LIKE :SubDept'
    Parameters = <
      item
        Name = 'Date'
        DataType = ftDateTime
        Size = -1
        Value = Null
      end
      item
        Name = 'MainDept'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'SubDept'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 1160
    Top = 144
    object datEmployeePTOID: TAutoIncField
      AutoGenerateValue = arAutoInc
      FieldName = 'ID'
      ReadOnly = True
    end
    object datEmployeePTOEmployeeID: TIntegerField
      FieldName = 'EmployeeID'
    end
    object datEmployeePTOPTODate: TDateTimeField
      FieldName = 'PTODate'
    end
    object datEmployeePTOCallIn: TBooleanField
      FieldName = 'CallIn'
    end
    object datEmployeePTOSubDept: TWideStringField
      FieldName = 'SubDept'
      ProviderFlags = []
      Size = 50
    end
    object datEmployeePTOFullName: TWideStringField
      FieldName = 'FullName'
      ProviderFlags = []
      ReadOnly = True
      Size = 101
    end
    object datEmployeePTOPartial: TBooleanField
      FieldName = 'Partial'
    end
    object datEmployeePTOComments: TStringField
      FieldName = 'Comments'
      Size = 1000
    end
    object datEmployeePTOLOA: TBooleanField
      FieldName = 'LOA'
    end
  end
  object qryEmployees: TADODataSet
    Connection = dmEmployeePTO.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @MAINDEPT VARCHAR(150) =:MainDept'#13#10'DECLARE @SUBDEPT VARC' +
      'HAR(150) = :SubDept'#13#10#13#10'SELECT ID, FullName '#13#10'FROM Training_Emplo' +
      'yees '#13#10'WHERE MainDept = @MAINDEPT '#13#10#9'AND SubDept LIKE @SUBDEPT A' +
      'ND LEN(FullName) <> 0 AND TermDate IS NULL '#13#10'ORDER BY FullName'
    Parameters = <
      item
        Name = 'MainDept'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'SubDept'
        DataType = ftString
        Size = -1
        Value = Null
      end>
    Left = 1048
    Top = 144
  end
  object dsEmployeePTO: TDataSource
    DataSet = datEmployeePTO
    Left = 1160
    Top = 200
  end
  object dsEmployees: TDataSource
    DataSet = qryEmployees
    Left = 1048
    Top = 200
  end
  object qryNonWorkDays: TADODataSet
    Connection = dmEmployeePTO.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT CalendarDays, WorkorderDays FROM Calendar WHERE Workorder' +
      'Days <> '#39'Workday'#39
    Parameters = <>
    Left = 400
    Top = 240
  end
  object dspNonWorkDays: TDataSetProvider
    DataSet = qryNonWorkDays
    Left = 400
    Top = 288
  end
  object cdsNonWorkDays: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspNonWorkDays'
    Left = 400
    Top = 344
  end
  object qryCalendarPTO: TADODataSet
    Connection = dmEmployeePTO.conMPCS
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'DECLARE @MAINDEPT VARCHAR(150) = :MainDept'#13#10'DECLARE @SUBDEPT VAR' +
      'CHAR(150) = :SubDept'#13#10'DECLARE @MONTHSTART DATETIME = :MonthStart' +
      #13#10'DECLARE @MONTHEND DATETIME = :MonthEnd'#13#10#13#10'SELECT DISTINCT   '#13#10 +
      #9' C.CalendarDays   '#13#10#9',(SELECT RTRIM(ISNULL(FullName+'#39' '#39'+ISNULL(' +
      'LEFT(Comments,10),'#39#39'),'#39#39'))+CHAR(10)     '#13#10#9'  FROM Training_Emplo' +
      'yees TE     '#13#10#9#9'LEFT OUTER JOIN Employee_PTO E ON CONVERT(VARCHA' +
      'R(10),E.PTODate,120) = CONVERT(VARCHAR(10),C.CalendarDays,120)  ' +
      '   '#13#10#9'  WHERE TE.ID = E.EmployeeID AND TE.MainDept = @MAINDEPT A' +
      'ND TE.SubDept LIKE @SUBDEPT   '#13#10#9'  GROUP BY ISNULL(FullName+'#39' '#39'+' +
      'ISNULL(LEFT(Comments,10),'#39#39'),'#39#39') FOR XML PATH('#39#39')) AS FullName  ' +
      ' '#13#10#9',(SELECT COUNT(*) AS PeopleOff     '#13#10#9'  FROM Training_Employ' +
      'ees TE'#13#10#9#9'LEFT OUTER JOIN Employee_PTO E ON CONVERT(VARCHAR(10),' +
      'E.PTODate,120) = CONVERT(VARCHAR(10),C.CalendarDays,120)     '#13#10#9 +
      '  WHERE TE.ID = E.EmployeeID '#13#10#9#9'AND TE.MainDept = @MAINDEPT '#13#10#9 +
      #9'AND TE.SubDept LIKE @SUBDEPT) AS PeopleOff '#13#10'FROM Calendar C '#13#10 +
      'WHERE C.CalendarDays BETWEEN @MONTHSTART AND @MONTHEND'
    Parameters = <
      item
        Name = 'MainDept'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'SubDept'
        DataType = ftString
        Size = -1
        Value = Null
      end
      item
        Name = 'MonthStart'
        DataType = ftDateTime
        Size = -1
        Value = Null
      end
      item
        Name = 'MonthEnd'
        DataType = ftDateTime
        Size = -1
        Value = Null
      end>
    Left = 56
    Top = 112
  end
  object dsCalendarPTO: TDataSource
    DataSet = qryCalendarPTO
    Left = 56
    Top = 168
  end
  object mmPTO: TMainMenu
    Left = 192
    Top = 128
    object Reports1: TMenuItem
      Caption = 'Reports'
      object PCTCalendar1: TMenuItem
        Caption = 'PCT Calendar'
        OnClick = PCTCalendar1Click
      end
      object MultiMonth1: TMenuItem
        Caption = 'Employee Total PTO'
        OnClick = MultiMonth1Click
      end
      object EmployeePTOReport1: TMenuItem
        Caption = 'Employee PTO Report'
        OnClick = EmployeePTOReport1Click
      end
    end
    object MultipleDates1: TMenuItem
      Caption = 'Multiple Dates'
      object AssignMultiplePTODates1: TMenuItem
        Caption = 'Assign Multiple PTO Dates'
        OnClick = AssignMultiplePTODates1Click
      end
    end
  end
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 584
    Top = 345
  end
  object qryPTOValidate: TADODataSet
    Connection = dmEmployeePTO.conMPCS
    LockType = ltReadOnly
    CommandText = 
      'SELECT COUNT(*) AS Found'#13#10'FROM Employee_PTO '#13#10'WHERE EmployeeID =' +
      ' :EmployeeID AND PTODate = :Date'
    Parameters = <
      item
        Name = 'EmployeeID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'Date'
        Attributes = [paNullable]
        DataType = ftDateTime
        NumericScale = 3
        Precision = 23
        Size = 16
        Value = Null
      end>
    Left = 1104
    Top = 376
  end
end
