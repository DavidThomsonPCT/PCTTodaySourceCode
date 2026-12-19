object frmTimeTracker: TfrmTimeTracker
  Left = 0
  Top = 0
  Caption = 'Time Tracker'
  ClientHeight = 832
  ClientWidth = 1048
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 15
  object Splitter1: TSplitter
    Left = 369
    Top = 42
    Height = 790
    ExplicitLeft = 592
    ExplicitTop = 768
    ExplicitHeight = 100
  end
  object Splitter2: TSplitter
    Left = 697
    Top = 42
    Height = 790
    ExplicitLeft = 640
    ExplicitTop = 416
    ExplicitHeight = 100
  end
  object JvCaptionPanel1: TJvCaptionPanel
    Left = 0
    Top = 42
    Width = 369
    Height = 790
    Align = alLeft
    AutoDrag = False
    Buttons = []
    Caption = 'Projects/Tasks'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    object tvTasks: THTMLTreeview
      Left = 1
      Top = 24
      Width = 361
      Height = 759
      ItemHeight = 16
      SelectionNFColor = clSilver
      SelectionNFFontColor = clBlack
      Align = alClient
      Indent = 19
      MultiSelect = True
      PopupMenu = pmTree
      RightClickSelect = True
      TabOrder = 0
      OnChange = tvTasksChange
      OnMouseDown = tvTasksMouseDown
      Version = '1.6.0.3'
    end
  end
  object JvCaptionPanel2: TJvCaptionPanel
    Left = 372
    Top = 42
    Width = 325
    Height = 790
    Align = alLeft
    AutoDrag = False
    Buttons = []
    Caption = 'Time'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 1
    object pcDayWeek: TPageControl
      Left = 1
      Top = 24
      Width = 317
      Height = 759
      ActivePage = tsDay
      Align = alClient
      TabOrder = 0
      OnChange = pcDayWeekChange
      object tsDay: TTabSheet
        Caption = 'Day'
        object pnTasks: TDBPlanner
          Left = 0
          Top = 0
          Width = 309
          Height = 729
          ActiveDisplay = True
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
          Caption.Title = '<b>Month, Year</b>'
          Caption.Font.Charset = DEFAULT_CHARSET
          Caption.Font.Color = clWhite
          Caption.Font.Height = -19
          Caption.Font.Name = 'Verdana'
          Caption.Font.Style = [fsBold]
          Caption.Alignment = taCenter
          Caption.Background = 16575452
          Caption.BackgroundTo = 16571329
          DayNames.Strings = (
            'Sun'
            'Mon'
            'Tue'
            'Wed'
            'Thu'
            'Fri'
            'Sat')
          DefaultItem.CaptionFont.Charset = DEFAULT_CHARSET
          DefaultItem.CaptionFont.Color = clWindowText
          DefaultItem.CaptionFont.Height = -11
          DefaultItem.CaptionFont.Name = 'Tahoma'
          DefaultItem.CaptionFont.Style = []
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
          DefaultItem.Shadow = True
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
          Display.ActiveStart = 40
          Display.ActiveEnd = 70
          Display.CurrentPosFrom = 39751
          Display.CurrentPosTo = 39751
          Display.DisplayStart = 30
          Display.DisplayEnd = 110
          Display.DisplayUnit = 10
          Display.ColorActive = 16575452
          Display.ColorNonActive = clWhite
          Display.HourLineColor = 13542013
          Display.ShowCurrent = True
          Display.ShowCurrentItem = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          Footer.Captions.Strings = (
            ''
            '0'
            '0'
            '0')
          Footer.CompletionFormat = '%d%%'
          Footer.CompletionType = ctActiveTime
          Footer.Completion.Font.Charset = DEFAULT_CHARSET
          Footer.Completion.Font.Color = clWindowText
          Footer.Completion.Font.Height = -11
          Footer.Completion.Font.Name = 'Arial'
          Footer.Completion.Font.Style = []
          Footer.Height = 25
          Footer.Font.Charset = DEFAULT_CHARSET
          Footer.Font.Color = clWindowText
          Footer.Font.Height = -11
          Footer.Font.Name = 'Tahoma'
          Footer.Font.Style = []
          Footer.ShowCompletion = True
          Footer.Visible = True
          GridLeftCol = 1
          GridLineColor = clSilver
          GridTopRow = 24
          Header.ActiveColor = 16575452
          Header.ActiveColorTo = 16571329
          Header.Alignment = taCenter
          Header.Captions.Strings = (
            ''
            '')
          Header.Color = 16645114
          Header.ColorTo = 16643051
          Header.CustomGroups = <>
          Header.Font.Charset = DEFAULT_CHARSET
          Header.Font.Color = clWindowText
          Header.Font.Height = -11
          Header.Font.Name = 'Tahoma'
          Header.Font.Style = []
          Header.GroupHeight = 0
          Header.GroupFont.Charset = DEFAULT_CHARSET
          Header.GroupFont.Color = clWindowText
          Header.GroupFont.Height = -11
          Header.GroupFont.Name = 'Tahoma'
          Header.GroupFont.Style = []
          HintPause = 2500
          HTMLOptions.CellFontStyle = []
          HTMLOptions.HeaderFontStyle = []
          HTMLOptions.SidebarFontStyle = []
          Items = <>
          Mode.Month = 10
          Mode.PeriodStartDay = 28
          Mode.PeriodStartMonth = 10
          Mode.PeriodStartYear = 2008
          Mode.PeriodEndDay = 10
          Mode.PeriodEndMonth = 12
          Mode.PeriodEndYear = 2008
          Mode.TimeLineStart = 39749.000000000000000000
          Mode.TimeLineNVUBegin = 0
          Mode.TimeLineNVUEnd = 0
          Mode.Year = 2008
          Mode.Day = 7
          Sidebar.ActiveColor = 16575452
          Sidebar.ActiveColorTo = 16571329
          Sidebar.Background = 16645114
          Sidebar.BackgroundTo = 16643051
          Sidebar.Font.Charset = DEFAULT_CHARSET
          Sidebar.Font.Color = clWindowText
          Sidebar.Font.Height = -11
          Sidebar.Font.Name = 'Arial'
          Sidebar.Font.Style = []
          Sidebar.HourFontRatio = 1.800000000000000000
          Overlap = False
          Positions = 1
          PositionProps = <>
          PrintOptions.LineWidth = 0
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
          URLGlyph.Data = {
            F6000000424DF600000000000000760000002800000010000000100000000100
            0400000000008000000000000000000000001000000000000000000000000000
            8000008000000080800080000000800080008080000080808000C0C0C0000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888880000800
            0088888808F8F0F8F80888808000000000808880F070888070F0888080000000
            0080880408F8F0F8F80880CCC0000400008874CCC2222C4788887CCCC22226C0
            88887CC822222CC088887C822224642088887C888422C220888877CF8CCCC227
            888887F8F8222208888888776888208888888887777778888888}
          Version = '3.4.6.1'
          OnItemDelete = pnTasksItemDelete
          OnPlannerNext = pnTasksPlannerNext
          OnPlannerPrev = pnTasksPlannerPrev
          OnDragOver = pnTasksDragOver
          OnDragDropCell = pnTasksDragDropCell
          ItemSource = DaySource
          TMSStyle = 0
        end
      end
      object tsWeek: TTabSheet
        Caption = 'Week'
        ImageIndex = 1
      end
    end
  end
  object JvCaptionPanel3: TJvCaptionPanel
    Left = 700
    Top = 42
    Width = 348
    Height = 790
    Align = alClient
    AutoDrag = False
    Buttons = []
    Caption = 'Calendar'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Segoe UI'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 2
    object cMonthCalendar: TAdvSmoothCalendar
      Left = 16
      Top = 33
      Width = 305
      Height = 240
      Year = 2009
      Month = 2
      Fill.Color = 15984090
      Fill.ColorTo = 15785680
      Fill.ColorMirror = clNone
      Fill.ColorMirrorTo = clNone
      Fill.GradientType = gtVertical
      Fill.GradientMirrorType = gtSolid
      Fill.BorderColor = clNone
      Fill.Rounding = 0
      Fill.ShadowOffset = 0
      Fill.Glow = gmNone
      DateAppearance.DateFont.Charset = DEFAULT_CHARSET
      DateAppearance.DateFont.Color = clWindowText
      DateAppearance.DateFont.Height = -11
      DateAppearance.DateFont.Name = 'Tahoma'
      DateAppearance.DateFont.Style = []
      DateAppearance.DateFill.Color = 16773091
      DateAppearance.DateFill.ColorTo = 16768452
      DateAppearance.DateFill.ColorMirror = 16765357
      DateAppearance.DateFill.ColorMirrorTo = 16767936
      DateAppearance.DateFill.GradientType = gtVertical
      DateAppearance.DateFill.GradientMirrorType = gtVertical
      DateAppearance.DateFill.BorderColor = clNone
      DateAppearance.DateFill.Rounding = 0
      DateAppearance.DateFill.ShadowOffset = 0
      DateAppearance.DateFill.Glow = gmNone
      DateAppearance.DayOfWeekFont.Charset = DEFAULT_CHARSET
      DateAppearance.DayOfWeekFont.Color = clWindowText
      DateAppearance.DayOfWeekFont.Height = -11
      DateAppearance.DayOfWeekFont.Name = 'Tahoma'
      DateAppearance.DayOfWeekFont.Style = []
      DateAppearance.DayOfWeekFill.Color = 15984090
      DateAppearance.DayOfWeekFill.ColorTo = 15785680
      DateAppearance.DayOfWeekFill.ColorMirror = clNone
      DateAppearance.DayOfWeekFill.ColorMirrorTo = clNone
      DateAppearance.DayOfWeekFill.GradientType = gtVertical
      DateAppearance.DayOfWeekFill.GradientMirrorType = gtSolid
      DateAppearance.DayOfWeekFill.BorderColor = clNone
      DateAppearance.DayOfWeekFill.Rounding = 0
      DateAppearance.DayOfWeekFill.ShadowOffset = 0
      DateAppearance.DayOfWeekFill.Glow = gmNone
      DateAppearance.SelectedDateFont.Charset = DEFAULT_CHARSET
      DateAppearance.SelectedDateFont.Color = clWindowText
      DateAppearance.SelectedDateFont.Height = -11
      DateAppearance.SelectedDateFont.Name = 'Tahoma'
      DateAppearance.SelectedDateFont.Style = []
      DateAppearance.SelectedDateFill.Color = 11196927
      DateAppearance.SelectedDateFill.ColorTo = 7257087
      DateAppearance.SelectedDateFill.ColorMirror = 4370174
      DateAppearance.SelectedDateFill.ColorMirrorTo = 8053246
      DateAppearance.SelectedDateFill.GradientType = gtVertical
      DateAppearance.SelectedDateFill.GradientMirrorType = gtVertical
      DateAppearance.SelectedDateFill.BorderColor = 4370174
      DateAppearance.SelectedDateFill.Rounding = 0
      DateAppearance.SelectedDateFill.ShadowOffset = 0
      DateAppearance.SelectedDateFill.Glow = gmNone
      DateAppearance.CurrentDateFont.Charset = DEFAULT_CHARSET
      DateAppearance.CurrentDateFont.Color = clWindowText
      DateAppearance.CurrentDateFont.Height = -11
      DateAppearance.CurrentDateFont.Name = 'Tahoma'
      DateAppearance.CurrentDateFont.Style = []
      DateAppearance.CurrentDateFill.Color = 7778289
      DateAppearance.CurrentDateFill.ColorTo = 4296947
      DateAppearance.CurrentDateFill.ColorMirror = 946929
      DateAppearance.CurrentDateFill.ColorMirrorTo = 5021693
      DateAppearance.CurrentDateFill.GradientType = gtVertical
      DateAppearance.CurrentDateFill.GradientMirrorType = gtVertical
      DateAppearance.CurrentDateFill.BorderColor = 4548219
      DateAppearance.CurrentDateFill.Rounding = 0
      DateAppearance.CurrentDateFill.ShadowOffset = 0
      DateAppearance.CurrentDateFill.Glow = gmNone
      DateAppearance.WeekendFill.Color = 16773091
      DateAppearance.WeekendFill.ColorTo = 16768452
      DateAppearance.WeekendFill.ColorMirror = 16765357
      DateAppearance.WeekendFill.ColorMirrorTo = 16767936
      DateAppearance.WeekendFill.GradientType = gtVertical
      DateAppearance.WeekendFill.GradientMirrorType = gtVertical
      DateAppearance.WeekendFill.BorderColor = clNone
      DateAppearance.WeekendFill.Rounding = 0
      DateAppearance.WeekendFill.ShadowOffset = 0
      DateAppearance.WeekendFill.Glow = gmNone
      DateAppearance.WeekendFont.Charset = DEFAULT_CHARSET
      DateAppearance.WeekendFont.Color = clWindowText
      DateAppearance.WeekendFont.Height = -11
      DateAppearance.WeekendFont.Name = 'Tahoma'
      DateAppearance.WeekendFont.Style = []
      DateAppearance.HoverDateFont.Charset = DEFAULT_CHARSET
      DateAppearance.HoverDateFont.Color = clWindowText
      DateAppearance.HoverDateFont.Height = -11
      DateAppearance.HoverDateFont.Name = 'Tahoma'
      DateAppearance.HoverDateFont.Style = []
      DateAppearance.HoverDateFill.Color = 15465983
      DateAppearance.HoverDateFill.ColorTo = 11332863
      DateAppearance.HoverDateFill.ColorMirror = 5888767
      DateAppearance.HoverDateFill.ColorMirrorTo = 10807807
      DateAppearance.HoverDateFill.GradientType = gtVertical
      DateAppearance.HoverDateFill.GradientMirrorType = gtVertical
      DateAppearance.HoverDateFill.BorderColor = 10079963
      DateAppearance.HoverDateFill.Rounding = 0
      DateAppearance.HoverDateFill.ShadowOffset = 0
      DateAppearance.HoverDateFill.Glow = gmNone
      DateAppearance.MonthDateFont.Charset = DEFAULT_CHARSET
      DateAppearance.MonthDateFont.Color = clWindowText
      DateAppearance.MonthDateFont.Height = -11
      DateAppearance.MonthDateFont.Name = 'Tahoma'
      DateAppearance.MonthDateFont.Style = []
      DateAppearance.YearDateFont.Charset = DEFAULT_CHARSET
      DateAppearance.YearDateFont.Color = clWindowText
      DateAppearance.YearDateFont.Height = -11
      DateAppearance.YearDateFont.Name = 'Tahoma'
      DateAppearance.YearDateFont.Style = []
      DateAppearance.WeekNumbers.Font.Charset = DEFAULT_CHARSET
      DateAppearance.WeekNumbers.Font.Color = clWindowText
      DateAppearance.WeekNumbers.Font.Height = -11
      DateAppearance.WeekNumbers.Font.Name = 'Tahoma'
      DateAppearance.WeekNumbers.Font.Style = []
      DateAppearance.WeekNumbers.Fill.Color = 15984090
      DateAppearance.WeekNumbers.Fill.ColorTo = 15785680
      DateAppearance.WeekNumbers.Fill.ColorMirror = clNone
      DateAppearance.WeekNumbers.Fill.ColorMirrorTo = clNone
      DateAppearance.WeekNumbers.Fill.GradientType = gtVertical
      DateAppearance.WeekNumbers.Fill.GradientMirrorType = gtSolid
      DateAppearance.WeekNumbers.Fill.BorderColor = clNone
      DateAppearance.WeekNumbers.Fill.Rounding = 0
      DateAppearance.WeekNumbers.Fill.ShadowOffset = 0
      DateAppearance.WeekNumbers.Fill.Glow = gmNone
      DateAppearance.DisabledDateFont.Charset = DEFAULT_CHARSET
      DateAppearance.DisabledDateFont.Color = clGray
      DateAppearance.DisabledDateFont.Height = -11
      DateAppearance.DisabledDateFont.Name = 'Tahoma'
      DateAppearance.DisabledDateFont.Style = []
      DateAppearance.DisabledDateFill.Color = 15921906
      DateAppearance.DisabledDateFill.ColorTo = 11974326
      DateAppearance.DisabledDateFill.ColorMirror = 11974326
      DateAppearance.DisabledDateFill.ColorMirrorTo = 15921906
      DateAppearance.DisabledDateFill.GradientType = gtVertical
      DateAppearance.DisabledDateFill.GradientMirrorType = gtVertical
      DateAppearance.DisabledDateFill.BorderColor = clNone
      DateAppearance.DisabledDateFill.Rounding = 0
      DateAppearance.DisabledDateFill.ShadowOffset = 0
      DateAppearance.DisabledDateFill.Glow = gmNone
      DateAppearance.DateBeforeFill.Color = clNone
      DateAppearance.DateBeforeFill.ColorMirror = clNone
      DateAppearance.DateBeforeFill.ColorMirrorTo = clNone
      DateAppearance.DateBeforeFill.GradientType = gtVertical
      DateAppearance.DateBeforeFill.GradientMirrorType = gtSolid
      DateAppearance.DateBeforeFill.BorderColor = clNone
      DateAppearance.DateBeforeFill.Rounding = 0
      DateAppearance.DateBeforeFill.ShadowOffset = 0
      DateAppearance.DateBeforeFill.Glow = gmNone
      DateAppearance.DateAfterFill.Color = clNone
      DateAppearance.DateAfterFill.ColorMirror = clNone
      DateAppearance.DateAfterFill.ColorMirrorTo = clNone
      DateAppearance.DateAfterFill.GradientType = gtVertical
      DateAppearance.DateAfterFill.GradientMirrorType = gtSolid
      DateAppearance.DateAfterFill.BorderColor = clNone
      DateAppearance.DateAfterFill.Rounding = 0
      DateAppearance.DateAfterFill.ShadowOffset = 0
      DateAppearance.DateAfterFill.Glow = gmNone
      DateAppearance.DateBeforeFont.Charset = DEFAULT_CHARSET
      DateAppearance.DateBeforeFont.Color = clWindowText
      DateAppearance.DateBeforeFont.Height = -11
      DateAppearance.DateBeforeFont.Name = 'Tahoma'
      DateAppearance.DateBeforeFont.Style = []
      DateAppearance.DateAfterFont.Charset = DEFAULT_CHARSET
      DateAppearance.DateAfterFont.Color = clWindowText
      DateAppearance.DateAfterFont.Height = -11
      DateAppearance.DateAfterFont.Name = 'Tahoma'
      DateAppearance.DateAfterFont.Style = []
      StatusAppearance.Fill.Color = clRed
      StatusAppearance.Fill.ColorMirror = clNone
      StatusAppearance.Fill.ColorMirrorTo = clNone
      StatusAppearance.Fill.GradientType = gtSolid
      StatusAppearance.Fill.GradientMirrorType = gtSolid
      StatusAppearance.Fill.BorderColor = clGray
      StatusAppearance.Fill.Rounding = 0
      StatusAppearance.Fill.RoundingType = rtNone
      StatusAppearance.Fill.ShadowOffset = 0
      StatusAppearance.Fill.Glow = gmNone
      StatusAppearance.Font.Charset = DEFAULT_CHARSET
      StatusAppearance.Font.Color = clWhite
      StatusAppearance.Font.Height = -11
      StatusAppearance.Font.Name = 'Tahoma'
      StatusAppearance.Font.Style = []
      StatusAppearance.Glow = False
      Header.Fill.Color = 16773091
      Header.Fill.ColorTo = 16765615
      Header.Fill.ColorMirror = clNone
      Header.Fill.ColorMirrorTo = clNone
      Header.Fill.GradientType = gtVertical
      Header.Fill.GradientMirrorType = gtSolid
      Header.Fill.BorderColor = 16765615
      Header.Fill.Rounding = 0
      Header.Fill.ShadowOffset = 0
      Header.Fill.Glow = gmNone
      Header.ArrowColor = 7485192
      Header.Font.Charset = DEFAULT_CHARSET
      Header.Font.Color = 7485192
      Header.Font.Height = -11
      Header.Font.Name = 'Tahoma'
      Header.Font.Style = []
      Footer.Fill.Color = 16773091
      Footer.Fill.ColorTo = 16765615
      Footer.Fill.ColorMirror = clNone
      Footer.Fill.ColorMirrorTo = clNone
      Footer.Fill.GradientType = gtVertical
      Footer.Fill.GradientMirrorType = gtSolid
      Footer.Fill.BorderColor = 16765615
      Footer.Fill.Rounding = 0
      Footer.Fill.ShadowOffset = 0
      Footer.Fill.Glow = gmNone
      Footer.Font.Charset = DEFAULT_CHARSET
      Footer.Font.Color = 7485192
      Footer.Font.Height = -11
      Footer.Font.Name = 'Tahoma'
      Footer.Font.Style = []
      Version = '2.5.2.5'
      TabOrder = 0
      OnClick = cMonthCalendarClick
      TMSStyle = 0
    end
  end
  object ActionToolBar1: TActionToolBar
    Left = 0
    Top = 0
    Width = 1048
    Height = 42
    ActionManager = ActionManager1
    Caption = 'ActionToolBar1'
    Color = clMenuBar
    ColorMap.DisabledFontColor = 10461087
    ColorMap.HighlightColor = clWhite
    ColorMap.BtnSelectedFont = clBlack
    ColorMap.UnusedColor = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    Spacing = 0
  end
  object btnMaintenance: TcxButton
    Left = 928
    Top = 8
    Width = 99
    Height = 25
    Caption = 'Maintenance'
    TabOrder = 4
    OnClick = btnMaintenanceClick
  end
  object cxLabel1: TcxLabel
    Left = 768
    Top = 10
    TabOrder = 5
  end
  object datProjects: TFDQuery
    CachedUpdates = True
    Connection = dmtagTimeTracking.conITAssetsV2
    SQL.Strings = (
      'SELECT 1 AS ProjectID'
      #9',1 AS TaskID'
      #9','#39'Project'#39' AS Description'
      #9','#39'JakeS'#39' AS Requestor'
      #9',GETDATE() AS RequestDate'
      #9',GETDATE() AS DueDate'
      #9','#39'Project'#39' AS [Type]'
      #9','#39'Active'#39' AS [Status]'
      'UNION ALL'
      'SELECT 2 AS ProjectID'
      #9',2 AS TaskID'
      #9','#39'Helpdesk'#39' AS Description'
      #9','#39'Mitchell'#39' AS Requestor'
      #9',GETDATE() AS RequestDate'
      #9',GETDATE() AS DueDate'
      #9','#39'Helpdesk'#39' AS [Type]'
      #9','#39'Active'#39' AS [Status]')
    Left = 56
    Top = 80
  end
  object datTasks: TFDQuery
    CachedUpdates = True
    Connection = dmtagTimeTracking.conITAssetsV2
    SQL.Strings = (
      'DECLARE @USERID VARCHAR(50) = :UserID'
      'DECLARE @PROJECTID INT = :ProjectID '
      ''
      'SELECT *'
      'FROM '
      #9'('
      #9'SELECT M.ID AS TaskID'
      #9#9',M.AppID'
      #9#9',A.AppName AS Description'
      #9#9',M.IT'
      #9#9',M.TagIn AS RequestDate'
      #9#9',M.StatusID, S.Description AS [Status]'
      #9#9',M.Notes'
      #9#9',M.PriorityID, P.Description AS [Priority]'
      #9#9',M.DocumentLink'
      #9#9',M.DepartmentID, D.Department AS Requestor'
      #9#9',GETDATE() AS DueDate'
      #9#9',1 AS FKProjectID'
      #9#9','#39'Project'#39' AS [Type]'
      #9'FROM tagMain M'
      #9#9'INNER JOIN tagApp A ON A.ID = M.AppID'
      #9#9'INNER JOIN tagStatus S ON S.ID = M.StatusID'
      #9#9'INNER JOIN tagPriority P ON P.ID = M.PriorityID'
      #9#9'LEFT OUTER JOIN tagDepartment D ON D.ID = M.DepartmentID'
      #9'WHERE (M.StatusID IN (4) '
      #9#9#9'OR M.TagIn BETWEEN DATEADD(dd,-5,GETDATE()) AND GETDATE())'
      ''
      #9'UNION ALL '
      ''
      #9'SELECT M.ID AS TaskID'
      #9#9',M.AppID'
      #9#9',A.AppName AS Description'
      #9#9',M.IT'
      #9#9',M.TagIn AS RequestDate'
      #9#9',M.StatusID, S.Description AS [Status]'
      #9#9',M.Notes'
      #9#9',M.PriorityID, P.Description AS [Priority]'
      #9#9',M.DocumentLink'
      #9#9',M.DepartmentID, D.Department AS Requestor'
      #9#9',GETDATE() AS DueDate'
      #9#9',2 AS FKProjectID'
      #9#9','#39'Misc'#39' AS [Type]'
      #9'FROM tagMain M'
      #9#9'INNER JOIN tagApp A ON A.ID = M.AppID'
      #9#9'INNER JOIN tagStatus S ON S.ID = M.StatusID'
      #9#9'INNER JOIN tagPriority P ON P.ID = M.PriorityID'
      #9#9'LEFT OUTER JOIN tagDepartment D ON D.ID = M.DepartmentID'
      #9'WHERE (M.StatusID = 9)'
      #9') T'
      'WHERE T.FKProjectID = @PROJECTID')
    Left = 176
    Top = 80
    ParamData = <
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsTaskTime: TDataSource
    DataSet = datTaskTime
    Left = 480
    Top = 296
  end
  object DaySource: TDBDaySource
    AutoIncKey = True
    DataSource = dsTaskTime
    ResourceMap = <>
    StartTimeField = 'StartTime'
    EndTimeField = 'EndTime'
    KeyField = 'ID'
    ReadOnly = False
    NotesField = 'Description'
    UpdateByQuery = False
    DateFormat = 'mm/dd/yyyy'
    Mode = dmMultiDay
    NumberOfDays = 1
    Left = 560
    Top = 296
  end
  object pmTree: TPopupMenu
    Left = 116
    Top = 144
    object ExpandAll1: TMenuItem
      Caption = '&Expand All'
      OnClick = ExpandAll1Click
    end
    object CollapseAll1: TMenuItem
      Caption = '&Collapse All'
      OnClick = CollapseAll1Click
    end
  end
  object datTaskTime: TFDQuery
    BeforePost = datTaskTimeBeforePost
    OnNewRecord = datTaskTimeNewRecord
    CachedUpdates = True
    Connection = dmtagTimeTracking.conITAssetsV2
    SQL.Strings = (
      'SELECT TT.*'
      #9',A.AppName AS Description'
      'FROM tagTime TT'
      #9'INNER JOIN tagMain M ON M.ID = TT.tagMainID'
      #9'INNER JOIN tagApp A ON A.ID = M.AppID'
      'WHERE UserID = :UserID '
      #9'AND (StartTime BETWEEN :StartWeek AND :EndWeek)')
    Left = 481
    Top = 234
    ParamData = <
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'STARTWEEK'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'ENDWEEK'
        DataType = ftDateTime
        ParamType = ptInput
        Value = Null
      end>
    object datTaskTimeID: TFDAutoIncField
      FieldName = 'ID'
      Origin = 'ID'
      ProviderFlags = [pfInWhere, pfInKey]
    end
    object datTaskTimetagMainID: TIntegerField
      FieldName = 'tagMainID'
      Origin = 'tagMainID'
    end
    object datTaskTimeTaskDate: TSQLTimeStampField
      FieldName = 'TaskDate'
      Origin = 'TaskDate'
    end
    object datTaskTimeUserID: TStringField
      FieldName = 'UserID'
      Origin = 'UserID'
      Size = 50
    end
    object datTaskTimeStartTime: TSQLTimeStampField
      FieldName = 'StartTime'
      Origin = 'StartTime'
    end
    object datTaskTimeEndTime: TSQLTimeStampField
      FieldName = 'EndTime'
      Origin = 'EndTime'
    end
    object datTaskTimeStatusID: TIntegerField
      FieldName = 'StatusID'
      Origin = 'StatusID'
    end
    object datTaskTimeCalcMinutesWorked: TIntegerField
      FieldName = 'CalcMinutesWorked'
      Origin = 'CalcMinutesWorked'
      ProviderFlags = []
      ReadOnly = True
    end
    object datTaskTimeCalcHoursWorked: TFMTBCDField
      FieldName = 'CalcHoursWorked'
      Origin = 'CalcHoursWorked'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 6
    end
    object datTaskTimeMinutesWorked: TIntegerField
      FieldName = 'MinutesWorked'
      Origin = 'MinutesWorked'
    end
    object datTaskTimeHoursWorked: TFMTBCDField
      FieldName = 'HoursWorked'
      Origin = 'HoursWorked'
      ReadOnly = True
      Precision = 18
      Size = 6
    end
    object datTaskTimeDescription: TStringField
      FieldName = 'Description'
      Origin = 'Description'
      ProviderFlags = []
      Size = 150
    end
  end
  object ActionManager1: TActionManager
    ActionBars = <
      item
        Items = <
          item
            Action = acSave
            Caption = '&Save'
            ImageIndex = 0
          end
          item
            Action = acCancel
            Caption = '&Cancel'
            ImageIndex = 1
          end
          item
            Caption = '-'
          end
          item
            Action = acRefresh
            Caption = '&Refresh'
            ImageIndex = 3
          end>
        ActionBar = ActionToolBar1
      end>
    Images = dmtagTimeTracking.ButtonImageList
    OnUpdate = ActionManager1Update
    Left = 164
    Top = 232
    StyleName = 'Platform Default'
    object acSave: TAction
      Caption = 'Save'
      Hint = 'Save Changes'
      ImageIndex = 0
      OnExecute = acSaveExecute
    end
    object acCancel: TAction
      Caption = 'Cancel'
      Hint = 'Cancel Changes'
      ImageIndex = 1
      OnExecute = acCancelExecute
    end
    object acRefresh: TAction
      Caption = 'Refresh'
      Hint = 'Refresh'
      ImageIndex = 3
      OnExecute = acRefreshExecute
    end
  end
  object qryGetUser: TFDQuery
    Connection = dmtagTimeTracking.conITAssetsV2
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT UserID'
      'FROM gasBinder.dbo.Users'
      'WHERE WindowsAuth = :WindowsAuth')
    Left = 128
    Top = 466
    ParamData = <
      item
        Name = 'WINDOWSAUTH'
        DataType = ftString
        ParamType = ptInput
        Value = 'PCTINTERNAL\David-Thomson'
      end>
  end
  object ApplicationEvents1: TApplicationEvents
    OnMinimize = ApplicationEvents1Minimize
    Left = 82
    Top = 344
  end
  object TrayIcon1: TTrayIcon
    OnClick = TrayIcon1Click
    Left = 180
    Top = 344
  end
end
