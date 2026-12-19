object TimeLogForm: TTimeLogForm
  Left = 0
  Top = 0
  Caption = 'Time'
  ClientHeight = 747
  ClientWidth = 904
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  OnClose = FormClose
  OnCreate = FormCreate
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 289
    Top = 0
    Height = 706
    ExplicitLeft = 1008
    ExplicitTop = 320
    ExplicitHeight = 100
  end
  object Splitter2: TSplitter
    Left = 619
    Top = 0
    Height = 706
    Align = alRight
    ExplicitLeft = 752
    ExplicitTop = 448
    ExplicitHeight = 100
  end
  object plTasks: TPanel
    Left = 0
    Top = 0
    Width = 289
    Height = 706
    Align = alLeft
    TabOrder = 0
    object plTasksList: TPanel
      Left = 1
      Top = 1
      Width = 287
      Height = 701
      Align = alTop
      TabOrder = 0
      object plTaskDetail: TPanel
        Left = 1
        Top = 618
        Width = 285
        Height = 82
        Align = alBottom
        TabOrder = 0
        object Label1: TLabel
          Left = 24
          Top = 8
          Width = 54
          Height = 13
          Caption = 'Requestor:'
        end
        object Label2: TLabel
          Left = 8
          Top = 29
          Width = 70
          Height = 13
          Caption = 'Request Date:'
        end
        object Label3: TLabel
          Left = 29
          Top = 51
          Width = 49
          Height = 13
          Caption = 'Due Date:'
        end
        object lbRequestDate: TLabel
          Left = 88
          Top = 29
          Width = 62
          Height = 13
          Caption = 'mm/dd/yy'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbDueDate: TLabel
          Left = 88
          Top = 51
          Width = 62
          Height = 13
          Caption = 'mm/dd/yy'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
        object lbRequestor: TLabel
          Left = 88
          Top = 8
          Width = 32
          Height = 13
          Caption = 'Name'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = [fsBold]
          ParentFont = False
        end
      end
      object tvTasks: THTMLTreeview
        Left = 1
        Top = 19
        Width = 285
        Height = 599
        ItemHeight = 16
        SelectionNFColor = clSilver
        SelectionNFFontColor = clBlack
        Align = alClient
        Indent = 19
        MultiSelect = True
        PopupMenu = pmTree
        RightClickSelect = True
        TabOrder = 1
        OnChange = tvTasksChange
        OnMouseDown = tvTasksMouseDown
        Version = '1.6.0.3'
      end
      object AdvPanel1: TAdvPanel
        Left = 1
        Top = 1
        Width = 285
        Height = 18
        Align = alTop
        TabOrder = 2
        UseDockManager = True
        Version = '2.7.0.2'
        BorderColor = clBlack
        Caption.Color = clHighlight
        Caption.ColorTo = clNone
        Caption.Font.Charset = DEFAULT_CHARSET
        Caption.Font.Color = clHighlightText
        Caption.Font.Height = -11
        Caption.Font.Name = 'Tahoma'
        Caption.Font.Style = []
        Caption.Indent = 0
        Caption.MinMaxButton = True
        Caption.ShadeType = stRMetal
        Caption.Shape = csSemiRounded
        Caption.Text = 
          '<B><P align="center"><FONT size="10">Select Status</FONT></P></B' +
          '>'
        Caption.Visible = True
        Collaps = True
        DoubleBuffered = True
        StatusBar.Font.Charset = DEFAULT_CHARSET
        StatusBar.Font.Color = clWindowText
        StatusBar.Font.Height = -11
        StatusBar.Font.Name = 'Tahoma'
        StatusBar.Font.Style = []
        Text = ''
        FullHeight = 127
        object rgStatus: TRadioGroup
          Left = 6
          Top = 24
          Width = 273
          Height = 99
          Columns = 2
          ItemIndex = 1
          Items.Strings = (
            'Not Started'
            'WIP'
            'Completed'
            'Cancelled'
            'Pending'
            'All'
            'Touched Only'
            'Reoccurring')
          TabOrder = 0
          Visible = False
        end
      end
    end
  end
  object plPlanner: TPanel
    Left = 292
    Top = 0
    Width = 327
    Height = 706
    Align = alClient
    TabOrder = 1
    object pcDayWeek: TPageControl
      Left = 1
      Top = 1
      Width = 325
      Height = 704
      ActivePage = tsDay
      Align = alClient
      TabOrder = 0
      OnChange = pcDayWeekChange
      object tsDay: TTabSheet
        Caption = 'Day'
        object pnTasks: TDBPlanner
          Left = 0
          Top = 0
          Width = 317
          Height = 676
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
          Caption.Title = '<b>      Month, Year</b>'
          Caption.Font.Charset = DEFAULT_CHARSET
          Caption.Font.Color = clWhite
          Caption.Font.Height = -21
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
          Display.ActiveStart = 30
          Display.ActiveEnd = 66
          Display.CurrentPosFrom = 39751
          Display.CurrentPosTo = 39751
          Display.DisplayStart = 2
          Display.DisplayEnd = 95
          Display.DisplayUnit = 15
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
          GridTopRow = 26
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
          Mode.PeriodEndDay = 15
          Mode.PeriodEndMonth = 12
          Mode.PeriodEndYear = 2008
          Mode.TimeLineStart = 39749.000000000000000000
          Mode.TimeLineNVUBegin = 0
          Mode.TimeLineNVUEnd = 0
          Mode.Year = 2008
          Mode.Day = 3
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
          Version = '3.4.6.0'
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
  object plBottom: TPanel
    Left = 0
    Top = 706
    Width = 904
    Height = 41
    Align = alBottom
    TabOrder = 2
    DesignSize = (
      904
      41)
    object btnClose: TButton
      Left = 814
      Top = 8
      Width = 75
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = '&Close'
      TabOrder = 0
      OnClick = btnCloseClick
    end
    object btnSave: TButton
      Left = 16
      Top = 8
      Width = 75
      Height = 25
      Caption = '&Save'
      TabOrder = 1
      OnClick = btnSaveClick
    end
  end
  object plCalendar: TPanel
    Left = 622
    Top = 0
    Width = 282
    Height = 706
    Align = alRight
    TabOrder = 3
    DesignSize = (
      282
      706)
    object DBChart1: TDBChart
      Left = 4
      Top = 248
      Width = 274
      Height = 453
      Title.Text.Strings = (
        'Monthly Summary'
        '')
      Chart3DPercent = 10
      Legend.Alignment = laTop
      Legend.CheckBoxesStyle = cbsRadio
      Legend.LegendStyle = lsValues
      Legend.TextStyle = ltsLeftPercent
      View3DOptions.Elevation = 315
      View3DOptions.HorizOffset = -1
      View3DOptions.Orthogonal = False
      View3DOptions.Perspective = 0
      View3DOptions.Rotation = 360
      View3DOptions.Zoom = 88
      TabOrder = 0
      Anchors = [akRight, akBottom]
      DefaultCanvas = 'TGDIPlusCanvas'
      PrintMargins = (
        15
        23
        15
        23)
      ColorPaletteIndex = 13
      object Series2: TPieSeries
        HoverElement = []
        Marks.Visible = False
        Marks.Style = smsLabelPercent
        Marks.Tail.Margin = 2
        DataSource = tblTimeSummary
        PercentFormat = '##0%'
        Title = 'MonthlySummary'
        XLabelsSource = 'Description'
        XValues.Order = loAscending
        YValues.Name = 'Pie'
        YValues.Order = loNone
        YValues.ValueSource = 'Hours'
        Frame.InnerBrush.BackColor = clRed
        Frame.InnerBrush.Gradient.EndColor = clGray
        Frame.InnerBrush.Gradient.MidColor = clWhite
        Frame.InnerBrush.Gradient.StartColor = 4210752
        Frame.InnerBrush.Gradient.Visible = True
        Frame.MiddleBrush.BackColor = clYellow
        Frame.MiddleBrush.Gradient.EndColor = 8553090
        Frame.MiddleBrush.Gradient.MidColor = clWhite
        Frame.MiddleBrush.Gradient.StartColor = clGray
        Frame.MiddleBrush.Gradient.Visible = True
        Frame.OuterBrush.BackColor = clGreen
        Frame.OuterBrush.Gradient.EndColor = 4210752
        Frame.OuterBrush.Gradient.MidColor = clWhite
        Frame.OuterBrush.Gradient.StartColor = clSilver
        Frame.OuterBrush.Gradient.Visible = True
        Frame.Width = 4
        OtherSlice.Legend.Visible = False
      end
    end
    object MonthCalendar: TAdvSmoothCalendar
      Left = 16
      Top = 25
      Width = 257
      Height = 210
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
      DateAppearance.DateBeforeFill.ColorMirror = clNone
      DateAppearance.DateBeforeFill.ColorMirrorTo = clNone
      DateAppearance.DateBeforeFill.GradientType = gtVertical
      DateAppearance.DateBeforeFill.GradientMirrorType = gtSolid
      DateAppearance.DateBeforeFill.BorderColor = clNone
      DateAppearance.DateBeforeFill.Rounding = 0
      DateAppearance.DateBeforeFill.ShadowOffset = 0
      DateAppearance.DateBeforeFill.Glow = gmNone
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
      StatusAppearance.Fill.ShadowOffset = 0
      StatusAppearance.Fill.Glow = gmNone
      StatusAppearance.Font.Charset = DEFAULT_CHARSET
      StatusAppearance.Font.Color = clWhite
      StatusAppearance.Font.Height = -11
      StatusAppearance.Font.Name = 'Tahoma'
      StatusAppearance.Font.Style = []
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
      Version = '2.5.2.4'
      OnDateFill = MonthCalendarDateFill
      TabOrder = 1
      OnClick = MonthCalendarClick
      TMSStyle = 0
    end
  end
  object dsTasks: TDataSource
    DataSet = cdsTasks
    Left = 136
    Top = 276
  end
  object tblTasks: TADODataSet
    Connection = dmTM.conTaskManager
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#9'dbo.Task.TaskID, dbo.Task.TaskSequence, '#13#10#9#9'dbo.Task.Desc' +
      'ription, dbo.Task.Notes, '#13#10#9#9'dbo.Task.RequestDate, dbo.Task.Esti' +
      'matedStartDate, '#13#10#9#9'dbo.Task.EstimatedEndDate, '#13#10#9#9'dbo.Task.Actu' +
      'alStartDate, dbo.Task.ActualEndDate, '#13#10#9#9'dbo.Task.Private, dbo.T' +
      'ask.RecentActivityDate, '#13#10#9#9'dbo.Task.PercentComplete, dbo.Task.E' +
      'stimatedHours, '#13#10#9#9'dbo.Task.ActualMinutes, dbo.Task.DueDate, '#13#10#9 +
      #9'dbo.Task.Reoccurring, dbo.Task.FKStatusID, '#13#10#9#9'dbo.Task.FKPrior' +
      'ityID, dbo.Task.FKOwnerID, '#13#10#9#9'dbo.Task.FKRequestorID, dbo.Task.' +
      'FKProjectID, '#13#10#9#9'dbo.Task.FKCategoryID, dbo.Occupier.FirstName +' +
      ' '#39' '#39'+dbo.Occupier.LastName AS Requestor, '#13#10#9#9'dbo.Category.Descri' +
      'ption AS Type, '#13#10#9#9'dbo.Status.Description AS Status,'#13#10'          ' +
      '                      CASE WHEN dbo.Task.Touch IS NULL THEN 0 EL' +
      'SE 1 END AS Touched'#13#10'FROM'#9'dbo.Task '#13#10#9'LEFT OUTER JOIN dbo.Status' +
      ' '#13#10#9#9'ON dbo.Task.FKStatusID = dbo.Status.StatusID '#13#10#9'LEFT OUTER ' +
      'JOIN dbo.Occupier '#13#10#9#9'ON dbo.Task.FKRequestorID = dbo.Occupier.O' +
      'ccupierID '#13#10#9'LEFT OUTER JOIN dbo.Category '#13#10#9#9'ON dbo.Task.FKCate' +
      'goryID = dbo.Category.CategoryID'#13#10'WHERE     (NOT (dbo.Task.FKPro' +
      'jectID IS NULL)) AND FKOwnerID = :OwnerID AND FKProjectID = :Pro' +
      'jectID'#13#10'ORDER BY dbo.Task.ActualEndDate DESC'
    Parameters = <
      item
        Name = 'OwnerID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'ProjectID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 136
    Top = 108
  end
  object ds: TADODataSet
    Connection = dmTM.conTaskManager
    LockType = ltReadOnly
    Parameters = <>
    Left = 136
    Top = 380
  end
  object dsTaskTime: TDataSource
    DataSet = dmTM.cdsTaskTimeLog
    Left = 392
    Top = 208
  end
  object DaySource: TDBDaySource
    AutoIncKey = False
    DataSource = dsTaskTime
    ResourceMap = <>
    StartTimeField = 'StartTime'
    EndTimeField = 'EndTime'
    KeyField = 'TaskTimeID'
    ReadOnly = False
    NotesField = 'Description'
    UpdateByQuery = False
    DateFormat = 'mm/dd/yyyy'
    Mode = dmMultiDay
    NumberOfDays = 1
    Left = 472
    Top = 208
  end
  object BoldDate: TADODataSet
    Connection = dmTM.conTaskManager
    LockType = ltReadOnly
    CommandText = 
      'SELECT DISTINCT '#13#10#9'Cast(Month(StartTime) AS Char(2)) +'#39'/'#39'+'#13#10#9'Cas' +
      't(Day(StartTime) AS Char(2)) +'#39'/'#39'+'#13#10#9'Cast(Year(StartTime) AS Cha' +
      'r(4)) AS BoldDate FROM TaskTime'
    Parameters = <>
    Left = 672
    Top = 252
  end
  object dspBoldDate: TDataSetProvider
    DataSet = BoldDate
    Left = 672
    Top = 304
  end
  object cdsBoldDate: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspBoldDate'
    ReadOnly = True
    Left = 672
    Top = 356
  end
  object tblProjects: TADODataSet
    Connection = dmTM.conTaskManager
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT DISTINCT dbo.Task.TaskID, '#13#10#9#9'dbo.Task.TaskSequence, dbo.' +
      'Task.Description, '#13#10#9#9'dbo.Task.RequestDate, '#13#10#9#9'dbo.Task.Estimat' +
      'edStartDate, dbo.Task.EstimatedEndDate, '#13#10#9#9'dbo.Task.ActualStart' +
      'Date, dbo.Task.ActualEndDate, '#13#10#9#9'dbo.Task.Private, dbo.Task.Rec' +
      'entActivityDate, '#13#10#9#9'dbo.Task.PercentComplete, dbo.Task.Estimate' +
      'dHours, '#13#10#9#9'dbo.Task.ActualMinutes, dbo.Task.DueDate, '#13#10#9#9'dbo.Ta' +
      'sk.Reoccurring, dbo.Task.FKStatusID, '#13#10#9#9'dbo.Task.FKPriorityID, ' +
      'dbo.Task.FKOwnerID, '#13#10#9#9'dbo.Task.FKRequestorID, dbo.Task.FKProje' +
      'ctID, '#13#10#9#9'dbo.Task.FKCategoryID, dbo.Occupier.FirstName +'#39' '#39'+ db' +
      'o.Occupier.LastName AS Requestor, '#13#10#9#9'dbo.Category.Description A' +
      'S Type,'#13#10#9#9'dbo.Status.Description AS Status'#13#10'FROM'#9'dbo.Task '#13#10#9'IN' +
      'NER JOIN dbo.Occupier '#13#10#9#9'ON dbo.Task.FKRequestorID = dbo.Occupi' +
      'er.OccupierID '#13#10#9'INNER JOIN dbo.Category '#13#10#9#9'ON dbo.Task.FKCateg' +
      'oryID = dbo.Category.CategoryID'#13#10#9'INNER JOIN dbo.Status'#13#10#9#9'ON db' +
      'o.Task.FKStatusID = dbo.Status.StatusID'#13#10#9'INNER JOIN dbo.Task Ta' +
      'skOwner'#13#10#9#9'ON dbo.Task.TaskID = TaskOwner.FKProjectID'#13#10'WHERE'#9'dbo' +
      '.Task.FKProjectID IS NULL '#13#10#9'AND dbo.Task.FKStatusID NOT IN (2,3' +
      ') '#13#10#9'AND TaskOwner.FKOwnerID = :OwnerID'#13#10'ORDER BY dbo.Task.Actua' +
      'lEndDate DESC'
    Parameters = <
      item
        Name = 'OwnerID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end>
    Left = 72
    Top = 108
  end
  object dsProjects: TDataSource
    DataSet = cdsProjects
    Left = 68
    Top = 276
  end
  object cmd: TADOCommand
    Connection = dmTM.conTaskManager
    Parameters = <>
    Left = 68
    Top = 380
  end
  object tblTimeSummary: TADODataSet
    Connection = dmTM.conTaskManager
    CursorType = ctStatic
    LockType = ltReadOnly
    CommandText = 
      'SELECT'#13#10#9'dbo.TaskTime.FKProjectID, '#13#10#9'LEFT(Project.Description, ' +
      '25) AS Description, '#13#10#9'SUM(DATEDIFF(mi, dbo.TaskTime.StartTime, ' +
      'dbo.TaskTime.EndTime)) AS Minutes, '#13#10#9'SUM(DATEDIFF(hh, dbo.TaskT' +
      'ime.StartTime, dbo.TaskTime.EndTime)) AS Hours, '#13#10#9'dbo.TaskTime.' +
      'FKOwnerID, '#13#10#9'dbo.Occupier.FirstName + '#39' '#39' +dbo.Occupier.LastNam' +
      'e AS FullName, '#13#10#9'Project.ActualMinutes'#13#10'FROM'#13#10#9'dbo.Occupier INN' +
      'ER JOIN dbo.TaskTime '#13#10#9#9'ON dbo.Occupier.OccupierID = dbo.TaskTi' +
      'me.FKOwnerID INNER JOIN dbo.Task AS Project '#13#10#9#9'ON dbo.TaskTime.' +
      'FKProjectID = Project.TaskID'#13#10'WHERE'#13#10#9'(MONTH(dbo.TaskTime.StartT' +
      'ime) = :StartMonth) '#13#10#9'AND (MONTH(dbo.TaskTime.EndTime) = :EndMo' +
      'nth) '#13#10#9'AND (dbo.TaskTime.FKOwnerID = :OwnerID)'#13#10'GROUP BY '#13#10#9'dbo' +
      '.TaskTime.FKProjectID,'#13#10#9'LEFT(Project.Description, 25), '#13#10#9'Proje' +
      'ct.Description, '#13#10#9'dbo.TaskTime.FKOwnerID, '#13#10#9'dbo.Occupier.First' +
      'Name + '#39' '#39' +dbo.Occupier.LastName, '#13#10#9'Project.ActualMinutes'#13#10'ORD' +
      'ER BY Minutes DESC'
    Parameters = <
      item
        Name = 'StartMonth'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'EndMonth'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = Null
      end
      item
        Name = 'OwnerID'
        Attributes = [paSigned, paNullable]
        DataType = ftInteger
        Precision = 10
        Size = 4
        Value = 57
      end>
    Left = 824
    Top = 256
  end
  object dspProjects: TDataSetProvider
    DataSet = tblProjects
    Left = 68
    Top = 164
  end
  object dspTasks: TDataSetProvider
    DataSet = tblTasks
    Left = 136
    Top = 164
  end
  object cdsProjects: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspProjects'
    ReadOnly = True
    Left = 68
    Top = 224
  end
  object cdsTasks: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspTasks'
    ReadOnly = True
    Left = 136
    Top = 224
  end
  object pmTree: TPopupMenu
    Left = 84
    Top = 480
    object ExpandAll1: TMenuItem
      Caption = '&Expand All'
      OnClick = ExpandAll1Click
    end
    object CollapseAll1: TMenuItem
      Caption = '&Collapse All'
      OnClick = CollapseAll1Click
    end
  end
end
