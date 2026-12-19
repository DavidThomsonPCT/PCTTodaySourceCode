inherited frmCSTechnicianCalendar: TfrmCSTechnicianCalendar
  Left = 2104
  Top = 53
  Caption = 'CS Tech Calendar'
  ClientHeight = 831
  ClientWidth = 1820
  Position = poOwnerFormCenter
  WindowState = wsMaximized
  StyleElements = [seFont, seClient, seBorder]
  ExplicitWidth = 1838
  ExplicitHeight = 872
  TextHeight = 13
  object Splitter2: TSplitter [0]
    Left = 1198
    Top = 41
    Height = 771
    Align = alRight
    ExplicitLeft = 568
    ExplicitTop = 512
    ExplicitHeight = 100
  end
  inherited pctSecureStatusBar: TStatusBar
    Top = 812
    Width = 1820
    ExplicitTop = 812
    ExplicitWidth = 1820
  end
  object pnlToolBar: TPanel [2]
    Left = 0
    Top = 0
    Width = 1820
    Height = 41
    Align = alTop
    TabOrder = 1
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 336
      Height = 39
      Align = alLeft
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      Images = dmCSTechnicianCalendar.ButtonImageList
      TabOrder = 0
      object btnRefresh: TToolButton
        Left = 0
        Top = 0
        Hint = 'Refresh Data'
        Caption = 'btnRefresh'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        OnClick = btnRefreshClick
      end
    end
  end
  object pnlCalendar: TPanel [3]
    Left = 0
    Top = 41
    Width = 1198
    Height = 771
    Align = alClient
    TabOrder = 2
    object pnlCalendarTitle: TPanel
      Left = 1
      Top = 1
      Width = 1196
      Height = 41
      Align = alTop
      TabOrder = 0
      DesignSize = (
        1196
        41)
      object lbDate: TLabel
        Left = 1077
        Top = 7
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
        ExplicitLeft = 1092
      end
    end
    object plMonth: TDBPlannerMonthView
      Left = 1
      Top = 42
      Width = 1196
      Height = 728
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
      CaptionColor = 14925219
      CaptionColorTo = 14925219
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = 4474440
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
      DayFont.Color = 4474440
      DayFont.Height = -11
      DayFont.Name = 'Tahoma'
      DayFont.Style = []
      DefaultItem.BorderColor = 11250603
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
      ShadowColor = clNone
      TextColor = 4474440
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
      Month = 4
      Year = 2024
      Version = '3.2.3.3'
      OnItemSelect = plMonthItemSelect
      OnDayDraw = plMonthDayDraw
      OnMonthChanged = plMonthMonthChanged
      DataBinding.StartTimeField = 'CalendarDate'
      DataBinding.EndTimeField = 'CalendarDate'
      DataBinding.KeyField = 'CalendarDate'
      DataBinding.NotesField = 'Notes'
      DataBinding.SubjectField = 'CalendarDate'
      DataSource = dsCalendar
      TMSStyle = 8
    end
  end
  object pnlGrids: TPanel [4]
    Left = 1201
    Top = 41
    Width = 619
    Height = 771
    Align = alRight
    TabOrder = 3
    object Splitter1: TSplitter
      Left = 1
      Top = 489
      Width = 617
      Height = 3
      Cursor = crVSplit
      Align = alTop
      ExplicitTop = 186
      ExplicitWidth = 390
    end
    object pnlScheduledWork: TJvCaptionPanel
      Left = 1
      Top = 1
      Width = 617
      Height = 488
      Align = alTop
      Buttons = []
      Caption = 'Scheduled Work'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 0
      object grdWork: TcxGrid
        Left = 1
        Top = 24
        Width = 609
        Height = 457
        Align = alClient
        TabOrder = 0
        object tvWork: TcxGridDBTableView
          OnEditing = tvWorkEditing
          DataController.DataSource = dsWork
          DataController.Filter.Options = [fcoCaseInsensitive]
          DataController.Options = [dcoCaseInsensitive, dcoAssignGroupingValues, dcoAssignMasterDetailKeys, dcoSaveExpanding, dcoFocusTopRowAfterSorting]
          DataController.Summary.DefaultGroupSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Position = spFooter
              Column = tvWorkwoapptdate
            end
            item
              Format = '0.00'
              Kind = skSum
              Position = spFooter
              Column = tvWorkAppointmentLength
            end>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvWorkwoapptdate
            end
            item
              Format = '0.00'
              Kind = skSum
              Column = tvWorkAppointmentLength
            end>
          OptionsBehavior.CellHints = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsView.CellAutoHeight = True
          OptionsView.GroupFooters = gfAlwaysVisible
          OptionsView.HeaderAutoHeight = True
          OnCustomDrawColumnHeader = tvWorkCustomDrawColumnHeader
          object tvWorkID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvWorkJobID: TcxGridDBColumn
            DataBinding.FieldName = 'JobID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvWorkJobNum: TcxGridDBColumn
            Caption = 'Job #'
            DataBinding.FieldName = 'JobNum'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvWorkPart: TcxGridDBColumn
            DataBinding.FieldName = 'Part'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 45
          end
          object tvWorkwonum: TcxGridDBColumn
            Caption = 'WO #'
            DataBinding.FieldName = 'wonum'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvWorkJob_Location: TcxGridDBColumn
            Caption = 'Location'
            DataBinding.FieldName = 'Job_Location'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object tvWorkStop_Num: TcxGridDBColumn
            Caption = 'Stop #'
            DataBinding.FieldName = 'Stop_Num'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvWorkCSTechnician: TcxGridDBColumn
            Caption = 'CS Technician'
            DataBinding.FieldName = 'CSTechnician'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            GroupIndex = 0
            HeaderAlignmentHorz = taCenter
            Width = 83
          end
          object tvWorkwoapptdate: TcxGridDBColumn
            Caption = 'Date'
            DataBinding.FieldName = 'woapptdate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 70
          end
          object tvWorkwoApptTime: TcxGridDBColumn
            Caption = 'Time'
            DataBinding.FieldName = 'Arrival_Time'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvWorkAppointmentLength: TcxGridDBColumn
            Caption = 'Length (Hours)'
            DataBinding.FieldName = 'AppointmentLength'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 2
            Properties.DisplayFormat = '0.00'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
        end
        object lvWork: TcxGridLevel
          GridView = tvWork
        end
      end
    end
    object pnlTimeOff: TJvCaptionPanel
      Left = 1
      Top = 492
      Width = 617
      Height = 278
      Align = alClient
      Buttons = []
      Caption = 'Time Off'
      CaptionPosition = dpTop
      CaptionFont.Charset = DEFAULT_CHARSET
      CaptionFont.Color = clDefault
      CaptionFont.Height = -13
      CaptionFont.Name = 'Segoe UI'
      CaptionFont.Style = [fsBold]
      OutlookLook = True
      Resizable = False
      TabOrder = 1
      object grdOff: TcxGrid
        Left = 1
        Top = 65
        Width = 609
        Height = 206
        Align = alClient
        TabOrder = 0
        object tvOff: TcxGridDBTableView
          OnDblClick = tvOffDblClick
          OnEditing = tvWorkEditing
          DataController.DataSource = dsTimeOff
          DataController.Summary.DefaultGroupSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Position = spFooter
              Column = tvOffTimeOffDate
            end>
          DataController.Summary.FooterSummaryItems = <
            item
              Format = ',0'
              Kind = skCount
              Column = tvOffTimeOffDate
            end>
          OptionsBehavior.CellHints = True
          OptionsCustomize.ColumnsQuickCustomization = True
          OptionsView.CellAutoHeight = True
          OptionsView.Footer = True
          OptionsView.GroupFooters = gfAlwaysVisible
          OptionsView.HeaderAutoHeight = True
          OnCustomDrawColumnHeader = tvWorkCustomDrawColumnHeader
          object tvOffID: TcxGridDBColumn
            DataBinding.FieldName = 'ID'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DecimalPlaces = 0
            Properties.DisplayFormat = '0'
            Visible = False
            HeaderAlignmentHorz = taCenter
            Width = 45
          end
          object tvOffCSTechnician: TcxGridDBColumn
            Caption = 'CS Technician'
            DataBinding.FieldName = 'CSTechnician'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            GroupIndex = 0
            HeaderAlignmentHorz = taCenter
            Width = 86
          end
          object tvOffTimeOffDate: TcxGridDBColumn
            Caption = 'Date'
            DataBinding.FieldName = 'TimeOffDate'
            PropertiesClassName = 'TcxDateEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = 'mm/dd/yy'
            FooterAlignmentHorz = taCenter
            GroupSummaryAlignment = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object tvOffTimeOffType: TcxGridDBColumn
            Caption = 'Off Type'
            DataBinding.FieldName = 'TimeOffType'
            PropertiesClassName = 'TcxTextEditProperties'
            Properties.Alignment.Horz = taCenter
            HeaderAlignmentHorz = taCenter
            Width = 75
          end
          object tvOffTimeOffTime: TcxGridDBColumn
            Caption = 'Start Time'
            DataBinding.FieldName = 'TimeOffDate'
            PropertiesClassName = 'TcxTimeEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.TimeFormat = tfHourMin
            HeaderAlignmentHorz = taCenter
            Width = 55
          end
          object tvOffHoursOff: TcxGridDBColumn
            Caption = 'Length (Hours)'
            DataBinding.FieldName = 'HoursOff'
            PropertiesClassName = 'TcxCurrencyEditProperties'
            Properties.Alignment.Horz = taCenter
            Properties.DisplayFormat = ',0.00'
            HeaderAlignmentHorz = taCenter
            Width = 65
          end
        end
        object lvOff: TcxGridLevel
          GridView = tvOff
        end
      end
      object Panel1: TPanel
        Left = 1
        Top = 24
        Width = 609
        Height = 41
        Align = alTop
        TabOrder = 1
        object ToolBar2: TToolBar
          Left = 1
          Top = 1
          Width = 47
          Height = 39
          Align = alLeft
          ButtonHeight = 39
          ButtonWidth = 39
          Caption = 'ToolBar1'
          Color = clBtnFace
          DrawingStyle = dsGradient
          Images = dmCSTechnicianCalendar.ButtonImageList
          ParentColor = False
          TabOrder = 0
          object ToolButton2: TToolButton
            Left = 0
            Top = 0
            Width = 8
            Caption = 'ToolButton1'
            Style = tbsSeparator
          end
          object btnNew: TToolButton
            Left = 8
            Top = 0
            Action = acNew
          end
        end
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
  object cxLookAndFeelController1: TcxLookAndFeelController
    NativeStyle = False
    ScrollbarMode = sbmClassic
    ScrollMode = scmClassic
    Left = 80
    Top = 104
  end
  object dxComponentPrinter1: TdxComponentPrinter
    CurrentLink = dxComponentPrinter1Link1
    Version = 0
    Left = 456
    Top = 108
    PixelsPerInch = 96
    object dxComponentPrinter1Link1: TdxGridReportLink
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
      ReportDocument.CreationDate = 45393.410989247680000000
      ShrinkToPageWidth = True
      PixelsPerInch = 96
      BuiltInReportLink = True
    end
  end
  object dsCalendar: TDataSource
    DataSet = qryCalendar
    Left = 272
    Top = 249
  end
  object cdsNonWorkDays: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspNonWorkDays'
    Left = 392
    Top = 312
  end
  object dspNonWorkDays: TDataSetProvider
    DataSet = qryNonWorkDays
    Left = 392
    Top = 256
  end
  object qryCalendar: TFDQuery
    Connection = dmCSTechnicianCalendar.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @MONTHSTART DATETIME = :MonthStart'
      'DECLARE @MONTHEND DATETIME = :MonthEnd'
      
        'DECLARE @TABLE TABLE (CalendarDate DATETIME, Tech VARCHAR(50), A' +
        'ppointmentComment VARCHAR(50), TimeOffComment VARCHAR(50))'
      ''
      'INSERT INTO @TABLE (CalendarDate)'
      'SELECT '
      #9' C.CalendarDays'
      'FROM Calendar C '
      'WHERE C.CalendarDays BETWEEN @MONTHSTART AND @MONTHEND'
      ''
      ';WITH periodsales AS ('
      #9'SELECT '
      #9#9'CONVERT(VARCHAR(10),W.woapptdate,120) AS AppointmentDate'
      #9#9',W.woby AS Tech'
      
        #9#9',CASE WHEN SUM(ISNULL(W.AppointmentLength,0)) > 0 THEN CAST(SU' +
        'M(W.AppointmentLength) AS VARCHAR(10)) + '#39'Hrs'#39' ELSE NULL END AS ' +
        'AppointmentComment'
      #9'FROM workorder W'
      
        #9'WHERE CONVERT(VARCHAR(10),W.woapptdate,120) BETWEEN CONVERT(VAR' +
        'CHAR(10),@MONTHSTART,120) AND CONVERT(VARCHAR(10),@MONTHEND,120)'
      #9#9'AND W.woCancel IS NULL'
      #9'GROUP BY '
      #9#9'CONVERT(VARCHAR(10),W.woapptdate,120)'
      #9#9',W.woby'
      #9')'
      ''
      ' MERGE @TABLE su'
      
        ' USING periodsales sa ON CONVERT(VARCHAR(10),su.CalendarDate,120' +
        ') = CONVERT(VARCHAR(10),sa.AppointmentDate,120) AND su.Tech = sa' +
        '.Tech'
      
        ' WHEN MATCHED  THEN UPDATE SET su.AppointmentComment = sa.Appoin' +
        'tmentComment'
      ''
      ' WHEN NOT MATCHED BY TARGET THEN'
      #9'INSERT (CalendarDate, Tech, AppointmentComment)'
      #9'VALUES (sa.AppointmentDate, sa.Tech, sa.AppointmentComment);'
      '-------------------------------------'
      ''
      ';WITH periodsales AS ('
      #9'SELECT '
      #9#9'CONVERT(VARCHAR(10),T.TimeOffDate,120) AS TimeOffDate'
      #9#9',T.CSTechnician AS Tech'
      
        #9#9',CASE WHEN ISNULL(SUM(T.HoursOff),0) > 0 THEN CAST(SUM(T.Hours' +
        'Off) AS VARCHAR(10)) + '#39'Hrs (Off)'#39' ELSE NULL END AS TimeOffComme' +
        'nt'
      #9'FROM CSTechiciansTimeOff T'
      
        #9'WHERE CONVERT(VARCHAR(10),T.TimeOffDate,120) BETWEEN CONVERT(VA' +
        'RCHAR(10),@MONTHSTART,120) AND CONVERT(VARCHAR(10),@MONTHEND,120' +
        ')'
      #9'GROUP BY'
      #9#9'CONVERT(VARCHAR(10),T.TimeOffDate,120)'
      #9#9',T.CSTechnician'
      #9')'
      ''
      ' MERGE @TABLE su'
      ' USING periodsales sa'
      
        #9'ON CONVERT(VARCHAR(10),su.CalendarDate,120) = CONVERT(VARCHAR(1' +
        '0),sa.TimeOffDate,120) AND su.Tech = sa.Tech'
      
        ' WHEN MATCHED THEN UPDATE SET su.TimeOffComment = sa.TimeOffComm' +
        'ent'
      ' WHEN NOT MATCHED BY TARGET THEN'
      #9'INSERT (CalendarDate, Tech, TimeOffComment)'
      #9'VALUES (sa.TimeOffDate, sa.Tech, sa.TimeOffComment);'
      ''
      'SELECT DISTINCT'
      
        #9'CAST(CONVERT(VARCHAR(10),CalendarDate,120) AS datetime) AS Cale' +
        'ndarDate'
      #9',REPLACE((SELECT Tech + ISNULL(CASE '
      
        #9#9'WHEN AppointmentComment IS NULL AND TimeOffComment IS NULL THE' +
        'N NULL'
      
        #9#9'WHEN AppointmentComment IS NOT NULL AND TimeOffComment IS NULL' +
        ' THEN '#39' - '#39'+AppointmentComment'
      
        #9#9'WHEN AppointmentComment IS NULL AND TimeOffComment IS NOT NULL' +
        ' THEN '#39' - '#39'+TimeOffComment'
      #9' ELSE '#39' - '#39'+AppointmentComment + '#39' - '#39'+TimeOffComment'
      #9' END,'#39#39')+'#39';'#39' '
      #9'  FROM @TABLE TC '
      
        #9'  WHERE CONVERT(VARCHAR(10),TC.CalendarDate,120) = CONVERT(VARC' +
        'HAR(10),T.CalendarDate,120) '
      #9'  GROUP BY Tech + ISNULL(CASE '
      
        #9#9'WHEN AppointmentComment IS NULL AND TimeOffComment IS NULL THE' +
        'N NULL'
      
        #9#9'WHEN AppointmentComment IS NOT NULL AND TimeOffComment IS NULL' +
        ' THEN '#39' - '#39'+AppointmentComment'
      
        #9#9'WHEN AppointmentComment IS NULL AND TimeOffComment IS NOT NULL' +
        ' THEN '#39' - '#39'+TimeOffComment'
      #9' ELSE '#39' - '#39'+AppointmentComment + '#39' - '#39'+TimeOffComment'
      #9' END,'#39#39') FOR XML PATH('#39#39')),'#39';'#39',CHAR(10)) AS Notes'
      'FROM @TABLE T'
      'WHERE Tech IS NOT NULL'
      'ORDER BY CalendarDate'
      '')
    Left = 272
    Top = 200
    ParamData = <
      item
        Name = 'MONTHSTART'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'MONTHEND'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryNonWorkDays: TFDQuery
    Connection = dmCSTechnicianCalendar.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT CalendarDays, WorkorderDays '
      'FROM Calendar '
      'WHERE WorkorderDays <> '#39'Workday'#39)
    Left = 392
    Top = 200
  end
  object dsWork: TDataSource
    DataSet = qryWork
    Left = 740
    Top = 240
  end
  object dsTimeOff: TDataSource
    DataSet = qryTimeOff
    Left = 748
    Top = 453
  end
  object qryWork: TFDQuery
    Connection = dmCSTechnicianCalendar.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @APPOINTMENTDATE DATETIME = :AppointmentDate'
      ''
      'SELECT '
      #9'W.ID'
      #9',W.woJobID AS JobID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',W.wonum'
      #9',JD.Job_Location'
      #9',W.Stop_Num'
      #9',W.woby AS CSTechnician'
      #9',W.woapptdate'
      #9',W.Arrival_Time'
      #9',W.AppointmentLength'
      'FROM workorder W'
      #9'INNER JOIN PCJobData JD ON JD.ID = W.woJobID'#9
      
        'WHERE CONVERT(VARCHAR(10),W.woapptdate,120) = CONVERT(VARCHAR(10' +
        '),@APPOINTMENTDATE,120)'
      #9'AND W.woCancel IS NULL'
      ''
      '')
    Left = 736
    Top = 184
    ParamData = <
      item
        Name = 'APPOINTMENTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
  object qryTimeOff: TFDQuery
    Connection = dmCSTechnicianCalendar.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @APPOINTMENTDATE DATETIME = :AppointmentDate'
      ''
      'SELECT *'
      'FROM CSTechiciansTimeOff '
      
        'WHERE CONVERT(VARCHAR(10),TimeOffDate,120) = CONVERT(VARCHAR(10)' +
        ',@APPOINTMENTDATE,120)')
    Left = 744
    Top = 408
    ParamData = <
      item
        Name = 'APPOINTMENTDATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
  end
  object ActionList1: TActionList
    Images = dmCSTechnicianCalendar.ButtonImageList
    Left = 1380
    Top = 568
    object acNew: TAction
      Caption = 'New Time Off'
      Hint = 'New Time Off'
      ImageIndex = 2
      OnExecute = acNewExecute
    end
  end
end
