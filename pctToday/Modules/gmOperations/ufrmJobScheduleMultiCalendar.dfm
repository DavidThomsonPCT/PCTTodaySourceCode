object frmJobScheduleMultiCalendar: TfrmJobScheduleMultiCalendar
  Left = 2104
  Top = 53
  Caption = 'Job Schedule'
  ClientHeight = 830
  ClientWidth = 1424
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poOwnerFormCenter
  WindowState = wsMaximized
  OnClose = FormClose
  OnShow = FormShow
  TextHeight = 13
  object pnlJobInfo: TJvCaptionPanel
    Left = 0
    Top = 41
    Width = 1424
    Height = 150
    Align = alTop
    Buttons = [capMin, capRestore]
    Caption = 'Job Info'
    CaptionPosition = dpTop
    CaptionFont.Charset = DEFAULT_CHARSET
    CaptionFont.Color = clDefault
    CaptionFont.Height = -13
    CaptionFont.Name = 'Tahoma'
    CaptionFont.Style = [fsBold]
    OutlookLook = True
    Resizable = False
    TabOrder = 0
    OnButtonClick = pnlJobInfoButtonClick
    ExplicitWidth = 1420
    object lbljobnum: TLabel
      Left = 50
      Top = 25
      Width = 28
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job #'
    end
    object lblpart: TLabel
      Left = 218
      Top = 25
      Width = 20
      Height = 13
      Alignment = taRightJustify
      Caption = 'Part'
    end
    object lblcity: TLabel
      Left = 355
      Top = 73
      Width = 19
      Height = 13
      Alignment = taRightJustify
      Caption = 'City'
    end
    object lblstate: TLabel
      Left = 348
      Top = 97
      Width = 26
      Height = 13
      Alignment = taRightJustify
      Caption = 'State'
    end
    object lblzip: TLabel
      Left = 510
      Top = 97
      Width = 14
      Height = 13
      Alignment = taRightJustify
      Caption = 'Zip'
    end
    object lblcontractor: TLabel
      Left = 26
      Top = 49
      Width = 52
      Height = 13
      Alignment = taRightJustify
      Caption = 'Contractor'
    end
    object Label2: TLabel
      Left = 14
      Top = 73
      Width = 64
      Height = 13
      Alignment = taRightJustify
      Caption = 'Project Name'
    end
    object Label1: TLabel
      Left = 333
      Top = 25
      Width = 41
      Height = 13
      Alignment = taRightJustify
      Caption = 'Street #'
    end
    object Label3: TLabel
      Left = 314
      Top = 49
      Width = 60
      Height = 13
      Alignment = taRightJustify
      Caption = 'Street Name'
    end
    object Label4: TLabel
      Left = 618
      Top = 25
      Width = 92
      Height = 13
      Alignment = taRightJustify
      Caption = 'Delivery Comments'
    end
    object Label5: TLabel
      Left = 31
      Top = 97
      Width = 47
      Height = 13
      Alignment = taRightJustify
      Caption = 'Job Name'
    end
    object Label6: TLabel
      Left = 47
      Top = 121
      Width = 31
      Height = 13
      Alignment = taRightJustify
      Caption = 'Plan #'
    end
    object Label8: TLabel
      Left = 1076
      Top = 108
      Width = 59
      Height = 13
      Alignment = taRightJustify
      Caption = 'Product Line'
    end
    object edtPart: TcxDBTextEdit
      Left = 244
      Top = 22
      DataBinding.DataField = 'Part'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 0
      Width = 40
    end
    object edtJobLocation: TcxDBTextEdit
      Left = 380
      Top = 70
      DataBinding.DataField = 'Job_Location'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 1
      Width = 200
    end
    object edState: TcxDBTextEdit
      Left = 380
      Top = 94
      DataBinding.DataField = 'State'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 2
      Width = 35
    end
    object edZip: TcxDBTextEdit
      Left = 530
      Top = 94
      DataBinding.DataField = 'Zip'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 3
      Width = 50
    end
    object edContractor: TcxDBTextEdit
      Left = 84
      Top = 46
      DataBinding.DataField = 'ContractorName'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 4
      Width = 200
    end
    object edtJobNum: TcxDBTextEdit
      Left = 84
      Top = 22
      DataBinding.DataField = 'JobNum'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 5
      Width = 69
    end
    object edtStreetNum: TcxDBTextEdit
      Left = 380
      Top = 22
      DataBinding.DataField = 'Street_Num'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 6
      Width = 61
    end
    object edtStreetName: TcxDBTextEdit
      Left = 380
      Top = 46
      DataBinding.DataField = 'Street_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 7
      Width = 200
    end
    object mDeliveryNotes: TcxDBMemo
      Left = 618
      Top = 39
      DataBinding.DataField = 'DeliveryNotes'
      DataBinding.DataSource = dsDelivery
      Properties.ScrollBars = ssVertical
      TabOrder = 8
      Height = 100
      Width = 425
    end
    object edtJobName: TcxDBTextEdit
      Left = 84
      Top = 94
      DataBinding.DataField = 'Job_Name'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 9
      Width = 200
    end
    object edtProjectID: TcxDBLookupComboBox
      Left = 84
      Top = 70
      DataBinding.DataField = 'ProjectID'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      Properties.KeyFieldNames = 'ID'
      Properties.ListColumns = <
        item
          FieldName = 'ProjectName'
        end>
      Properties.ListOptions.GridLines = glNone
      Properties.ListOptions.ShowHeader = False
      Properties.ListSource = dsProjects
      StyleDisabled.TextColor = clWindowText
      TabOrder = 10
      Width = 200
    end
    object edtpdPlan: TcxDBTextEdit
      Left = 84
      Top = 118
      DataBinding.DataField = 'pd_Plan'
      DataBinding.DataSource = dsJobInfo
      Enabled = False
      Properties.Alignment.Horz = taCenter
      StyleDisabled.TextColor = clWindowText
      TabOrder = 11
      Width = 200
    end
    object GroupBox1: TGroupBox
      Left = 1074
      Top = 39
      Width = 309
      Height = 45
      Caption = 'Cabinet Delivery Date'
      TabOrder = 12
      object Label7: TLabel
        Left = 10
        Top = 18
        Width = 51
        Height = 13
        Alignment = taCenter
        Caption = 'Committed'
        WordWrap = True
      end
      object Label68: TLabel
        Left = 168
        Top = 18
        Width = 45
        Height = 13
        Alignment = taCenter
        Caption = 'Expected'
        WordWrap = True
      end
      object edtCommitted_Delivery_Date: TcxDBDateEdit
        Left = 67
        Top = 15
        DataBinding.DataField = 'Committed_Delivery_Date'
        DataBinding.DataSource = dsJobInfo
        Enabled = False
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        StyleDisabled.TextColor = clWindowText
        TabOrder = 0
        OnEnter = edtCustomerExpectedDeliveryEnter
        Width = 85
      end
      object edtCustomerExpectedDelivery: TcxDBDateEdit
        Left = 219
        Top = 15
        DataBinding.DataField = 'Customer_Expected_Delivery'
        DataBinding.DataSource = dsJobInfo
        Properties.Alignment.Horz = taCenter
        Properties.DisplayFormat = 'mm/dd/yy'
        TabOrder = 1
        OnEnter = edtCustomerExpectedDeliveryEnter
        Width = 85
      end
    end
    object cbProductLine: TcxComboBox
      Left = 1141
      Top = 105
      Properties.Alignment.Horz = taCenter
      Properties.Items.Strings = (
        'All'
        'Appliance'
        'Solid Surface'
        'Tile'
        'Wood'
        'Carpet'
        'Window Covering')
      Properties.OnChange = cxComboBox1PropertiesChange
      TabOrder = 13
      Text = 'cbProductLine'
      Width = 146
    end
  end
  object pnlToolBar: TPanel
    Left = 0
    Top = 0
    Width = 1424
    Height = 41
    Align = alTop
    TabOrder = 1
    ExplicitWidth = 1420
    object ToolBar1: TToolBar
      Left = 1
      Top = 1
      Width = 133
      Height = 39
      Align = alLeft
      AutoSize = True
      ButtonHeight = 38
      ButtonWidth = 39
      Caption = 'ToolBar1'
      DrawingStyle = dsGradient
      Images = dmOperations.ButtonImageList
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
      object btnAdmin: TToolButton
        Left = 94
        Top = 0
        Caption = 'Admin'
        ImageIndex = 11
        Style = tbsCheck
        OnClick = btnAdminClick
      end
    end
  end
  object pnlCalendar: TPanel
    Left = 0
    Top = 191
    Width = 1424
    Height = 639
    Align = alClient
    TabOrder = 2
    object pnlMonth1: TPanel
      Left = 1
      Top = 40
      Width = 710
      Height = 353
      TabOrder = 0
      DesignSize = (
        710
        353)
      object pmvMonth1: TDBPlannerMonthView
        Left = 5
        Top = 5
        Width = 701
        Height = 343
        Cursor = crDefault
        Anchors = [akLeft, akTop, akRight, akBottom]
        AllowItemEdit = False
        AttachementGlyph.Data = {
          F6000000424DF600000000000000760000002800000010000000100000000100
          0400000000008000000000000000000000001000000000000000000000000000
          8000008000000080800080000000800080008080000080808000C0C0C0000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
          8888888888700078888888888708880788888888808808808888888880808080
          8888888880808080888888888080808088888888808080808888888880808080
          8888888880808080888888888080808088888888808080808888888888808080
          8888888888808880888888888888000888888888888888888888}
        AutoInsDel = True
        BevelOuter = bvNone
        BorderWidth = 1
        CaptionColor = 14925219
        CaptionColorTo = 14925219
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = 4474440
        CaptionFont.Height = -19
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = []
        CaptionHeight = 12
        Color = clWhite
        Completion.Font.Charset = DEFAULT_CHARSET
        Completion.Font.Color = clWindowText
        Completion.Font.Height = -18
        Completion.Font.Name = 'Arial'
        Completion.Font.Style = []
        DateFormat = 'dd/mm/yyyy'
        DayFont.Charset = DEFAULT_CHARSET
        DayFont.Color = 4474440
        DayFont.Height = -13
        DayFont.Name = 'Segoe UI'
        DayFont.Style = []
        DefaultItem.AllowOverlap = False
        DefaultItem.BorderColor = 11250603
        DefaultItem.CaptionAlign = taCenter
        DefaultItem.CaptionBkg = 15917525
        DefaultItem.CaptionBkgTo = 15917525
        DefaultItem.CaptionFont.Charset = DEFAULT_CHARSET
        DefaultItem.CaptionFont.Color = clWindowText
        DefaultItem.CaptionFont.Height = -11
        DefaultItem.CaptionFont.Name = 'Segoe UI'
        DefaultItem.CaptionFont.Style = []
        DefaultItem.CaptionType = ctText
        DefaultItem.ColorTo = clWhite
        DefaultItem.Cursor = -1
        DefaultItem.Font.Charset = DEFAULT_CHARSET
        DefaultItem.Font.Color = clWindowText
        DefaultItem.Font.Height = -13
        DefaultItem.Font.Name = 'Segoe UI'
        DefaultItem.Font.Style = []
        DefaultItem.ItemBegin = 16
        DefaultItem.ItemEnd = 17
        DefaultItem.ItemPos = 0
        DefaultItem.Name = 'PlannerItem0'
        DefaultItem.SelectColor = 15917525
        DefaultItem.SelectColorTo = 15917525
        DefaultItem.Shadow = False
        DefaultItem.TrackColor = 14925219
        DefaultItem.TrackSelectColor = 14925219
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
        FocusColor = 15917525
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        GradientStartColor = clNone
        HintPrevYear = 'Previous Year'
        HintPrevMonth = 'Previous Month'
        HintNextMonth = 'Next Month'
        HintNextYear = 'Next Year'
        InActiveColor = 15790320
        InversColor = 6710886
        InversBkColor = 15790320
        Items = <>
        LineColor = 14925219
        Line3D = False
        MaxItemsDisplayed = 10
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
        PrintOptions.FooterFont.Height = -18
        PrintOptions.FooterFont.Name = 'Segoe UI'
        PrintOptions.FooterFont.Style = []
        PrintOptions.HeaderFont.Charset = DEFAULT_CHARSET
        PrintOptions.HeaderFont.Color = clWindowText
        PrintOptions.HeaderFont.Height = -18
        PrintOptions.HeaderFont.Name = 'Segoe UI'
        PrintOptions.HeaderFont.Style = []
        SelectColor = 16444643
        SelectFontColor = 3881787
        ShadowColor = clNone
        ShowCurrentItem = True
        TextColor = 4474440
        TabOrder = 0
        TodayColor = 16444643
        TodayColorTo = 16444643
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
        WeekFont.Height = -18
        WeekFont.Name = 'Segoe UI'
        WeekFont.Style = []
        WeekName = 'Wk'
        Day = 26
        Month = 4
        Year = 2023
        Version = '3.2.3.0'
        OnDayDraw = pmvMonth1DayDraw
        DataBinding.StartTimeField = 'StartTime'
        DataBinding.EndTimeField = 'EndTime'
        DataBinding.KeyField = 'RecId'
        DataBinding.NotesField = 'Notes'
        DataBinding.SubjectField = 'Subject'
        DataSource = dsCalSchedule
        OnFieldsToItem = pmvMonth1FieldsToItem
        TMSStyle = 8
      end
    end
    object pnlMonth2: TPanel
      Left = 710
      Top = 40
      Width = 710
      Height = 353
      TabOrder = 1
      DesignSize = (
        710
        353)
      object pmvMonth2: TDBPlannerMonthView
        Left = 5
        Top = 5
        Width = 701
        Height = 344
        Cursor = crDefault
        Anchors = [akLeft, akTop, akRight, akBottom]
        AllowItemEdit = False
        AttachementGlyph.Data = {
          F6000000424DF600000000000000760000002800000010000000100000000100
          0400000000008000000000000000000000001000000000000000000000000000
          8000008000000080800080000000800080008080000080808000C0C0C0000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
          8888888888700078888888888708880788888888808808808888888880808080
          8888888880808080888888888080808088888888808080808888888880808080
          8888888880808080888888888080808088888888808080808888888888808080
          8888888888808880888888888888000888888888888888888888}
        AutoInsDel = True
        BevelOuter = bvNone
        BorderWidth = 1
        CaptionColor = 14925219
        CaptionColorTo = 14925219
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = 4474440
        CaptionFont.Height = -19
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = []
        CaptionHeight = 12
        Color = clWhite
        Completion.Font.Charset = DEFAULT_CHARSET
        Completion.Font.Color = clWindowText
        Completion.Font.Height = -18
        Completion.Font.Name = 'Arial'
        Completion.Font.Style = []
        DateFormat = 'dd/mm/yyyy'
        DayFont.Charset = DEFAULT_CHARSET
        DayFont.Color = 4474440
        DayFont.Height = -13
        DayFont.Name = 'Segoe UI'
        DayFont.Style = []
        DefaultItem.AllowOverlap = False
        DefaultItem.BorderColor = 11250603
        DefaultItem.CaptionAlign = taCenter
        DefaultItem.CaptionBkg = 15917525
        DefaultItem.CaptionBkgTo = 15917525
        DefaultItem.CaptionFont.Charset = DEFAULT_CHARSET
        DefaultItem.CaptionFont.Color = clWindowText
        DefaultItem.CaptionFont.Height = -11
        DefaultItem.CaptionFont.Name = 'Segoe UI'
        DefaultItem.CaptionFont.Style = []
        DefaultItem.CaptionType = ctText
        DefaultItem.ColorTo = clWhite
        DefaultItem.Cursor = -1
        DefaultItem.Font.Charset = DEFAULT_CHARSET
        DefaultItem.Font.Color = clWindowText
        DefaultItem.Font.Height = -13
        DefaultItem.Font.Name = 'Segoe UI'
        DefaultItem.Font.Style = []
        DefaultItem.ItemBegin = 16
        DefaultItem.ItemEnd = 17
        DefaultItem.ItemPos = 0
        DefaultItem.Name = 'PlannerItem0'
        DefaultItem.SelectColor = 15917525
        DefaultItem.SelectColorTo = 15917525
        DefaultItem.Shadow = False
        DefaultItem.TrackColor = 14925219
        DefaultItem.TrackSelectColor = 14925219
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
        FocusColor = 15917525
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        GradientStartColor = clNone
        HintPrevYear = 'Previous Year'
        HintPrevMonth = 'Previous Month'
        HintNextMonth = 'Next Month'
        HintNextYear = 'Next Year'
        InActiveColor = 15790320
        InversColor = 6710886
        InversBkColor = 15790320
        Items = <>
        LineColor = 14925219
        Line3D = False
        MaxItemsDisplayed = 10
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
        PrintOptions.FooterFont.Height = -18
        PrintOptions.FooterFont.Name = 'Segoe UI'
        PrintOptions.FooterFont.Style = []
        PrintOptions.HeaderFont.Charset = DEFAULT_CHARSET
        PrintOptions.HeaderFont.Color = clWindowText
        PrintOptions.HeaderFont.Height = -18
        PrintOptions.HeaderFont.Name = 'Segoe UI'
        PrintOptions.HeaderFont.Style = []
        SelectColor = 16444643
        SelectFontColor = 3881787
        ShadowColor = clNone
        ShowCurrentItem = True
        TextColor = 4474440
        TabOrder = 0
        TodayColor = 16444643
        TodayColorTo = 16444643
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
        WeekFont.Height = -18
        WeekFont.Name = 'Segoe UI'
        WeekFont.Style = []
        WeekName = 'Wk'
        Day = 26
        Month = 4
        Year = 2023
        Version = '3.2.3.0'
        OnDayDraw = pmvMonth1DayDraw
        DataBinding.StartTimeField = 'StartTime'
        DataBinding.EndTimeField = 'EndTime'
        DataBinding.KeyField = 'RecId'
        DataBinding.NotesField = 'Notes'
        DataBinding.SubjectField = 'Subject'
        DataSource = dsCalSchedule
        OnFieldsToItem = pmvMonth1FieldsToItem
        TMSStyle = 8
      end
    end
    object pnlMonth3: TPanel
      Left = 1
      Top = 394
      Width = 710
      Height = 392
      TabOrder = 2
      DesignSize = (
        710
        392)
      object pmvMonth3: TDBPlannerMonthView
        Left = 5
        Top = 5
        Width = 701
        Height = 382
        Cursor = crDefault
        Anchors = [akLeft, akTop, akRight, akBottom]
        AllowItemEdit = False
        AttachementGlyph.Data = {
          F6000000424DF600000000000000760000002800000010000000100000000100
          0400000000008000000000000000000000001000000000000000000000000000
          8000008000000080800080000000800080008080000080808000C0C0C0000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
          8888888888700078888888888708880788888888808808808888888880808080
          8888888880808080888888888080808088888888808080808888888880808080
          8888888880808080888888888080808088888888808080808888888888808080
          8888888888808880888888888888000888888888888888888888}
        AutoInsDel = True
        BevelOuter = bvNone
        BorderWidth = 1
        CaptionColor = 14925219
        CaptionColorTo = 14925219
        CaptionFont.Charset = DEFAULT_CHARSET
        CaptionFont.Color = 4474440
        CaptionFont.Height = -19
        CaptionFont.Name = 'Segoe UI'
        CaptionFont.Style = []
        CaptionHeight = 12
        Color = clWhite
        Completion.Font.Charset = DEFAULT_CHARSET
        Completion.Font.Color = clWindowText
        Completion.Font.Height = -18
        Completion.Font.Name = 'Arial'
        Completion.Font.Style = []
        DateFormat = 'dd/mm/yyyy'
        DayFont.Charset = DEFAULT_CHARSET
        DayFont.Color = 4474440
        DayFont.Height = -13
        DayFont.Name = 'Segoe UI'
        DayFont.Style = []
        DefaultItem.AllowOverlap = False
        DefaultItem.BorderColor = 11250603
        DefaultItem.CaptionAlign = taCenter
        DefaultItem.CaptionBkg = 15917525
        DefaultItem.CaptionBkgTo = 15917525
        DefaultItem.CaptionFont.Charset = DEFAULT_CHARSET
        DefaultItem.CaptionFont.Color = clWindowText
        DefaultItem.CaptionFont.Height = -11
        DefaultItem.CaptionFont.Name = 'Segoe UI'
        DefaultItem.CaptionFont.Style = []
        DefaultItem.CaptionType = ctText
        DefaultItem.ColorTo = clWhite
        DefaultItem.Cursor = -1
        DefaultItem.Font.Charset = DEFAULT_CHARSET
        DefaultItem.Font.Color = clWindowText
        DefaultItem.Font.Height = -13
        DefaultItem.Font.Name = 'Segoe UI'
        DefaultItem.Font.Style = []
        DefaultItem.ItemBegin = 16
        DefaultItem.ItemEnd = 17
        DefaultItem.ItemPos = 0
        DefaultItem.Name = 'PlannerItem0'
        DefaultItem.SelectColor = 15917525
        DefaultItem.SelectColorTo = 15917525
        DefaultItem.Shadow = False
        DefaultItem.TrackColor = 14925219
        DefaultItem.TrackSelectColor = 14925219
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
        FocusColor = 15917525
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        GradientStartColor = clNone
        HintPrevYear = 'Previous Year'
        HintPrevMonth = 'Previous Month'
        HintNextMonth = 'Next Month'
        HintNextYear = 'Next Year'
        InActiveColor = 15790320
        InversColor = 6710886
        InversBkColor = 15790320
        Items = <>
        LineColor = 14925219
        Line3D = False
        MaxItemsDisplayed = 10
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
        PrintOptions.FooterFont.Height = -18
        PrintOptions.FooterFont.Name = 'Segoe UI'
        PrintOptions.FooterFont.Style = []
        PrintOptions.HeaderFont.Charset = DEFAULT_CHARSET
        PrintOptions.HeaderFont.Color = clWindowText
        PrintOptions.HeaderFont.Height = -18
        PrintOptions.HeaderFont.Name = 'Segoe UI'
        PrintOptions.HeaderFont.Style = []
        SelectColor = 16444643
        SelectFontColor = 3881787
        ShadowColor = clNone
        ShowCurrentItem = True
        TextColor = 4474440
        TabOrder = 0
        TodayColor = 16444643
        TodayColorTo = 16444643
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
        WeekFont.Height = -18
        WeekFont.Name = 'Segoe UI'
        WeekFont.Style = []
        WeekName = 'Wk'
        Day = 26
        Month = 4
        Year = 2023
        Version = '3.2.3.0'
        OnDayDraw = pmvMonth1DayDraw
        DataBinding.StartTimeField = 'StartTime'
        DataBinding.EndTimeField = 'EndTime'
        DataBinding.KeyField = 'RecId'
        DataBinding.NotesField = 'Notes'
        DataBinding.SubjectField = 'Subject'
        DataSource = dsCalSchedule
        OnFieldsToItem = pmvMonth1FieldsToItem
        TMSStyle = 8
      end
    end
    object cxPageControl1: TcxPageControl
      Left = 1
      Top = 1
      Width = 1422
      Height = 33
      Align = alTop
      TabOrder = 3
      Properties.ActivePage = cxTabSheet1
      Properties.CustomButtons.Buttons = <>
      ExplicitWidth = 1418
      ClientRectBottom = 33
      ClientRectRight = 1422
      ClientRectTop = 24
      object cxTabSheet1: TcxTabSheet
        Caption = 'Appliance'
        ImageIndex = 0
        ExplicitTop = 0
        ExplicitWidth = 1418
        ExplicitHeight = 0
      end
      object cxTabSheet2: TcxTabSheet
        Caption = 'Solid Surface'
        ImageIndex = 1
        ExplicitTop = 0
        ExplicitWidth = 0
        ExplicitHeight = 0
      end
    end
  end
  object dsJobSchedule: TDataSource
    DataSet = datJobSchedule
    Left = 144
    Top = 368
  end
  object datJobSchedule: TFDQuery
    OnCalcFields = datJobScheduleCalcFields
    CachedUpdates = True
    Connection = dmOperations.conMPCS
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @PROJECTID INT = :ProjectID'
      'SELECT '
      #9' AJ.ID AS JobID'
      #9',PPL.ProjectID'
      #9',PPL.ProductLineID'
      
        #9',CAST(AJ.ID AS VARCHAR(10))+CAST(PPL.ProjectID AS VARCHAR(10))+' +
        'CAST(PPL.ProductLineID AS VARCHAR(10)) AS KeyField'
      #9
      #9',DATEADD(dd,7,AJ.Mfg_Start) AS MaterialReceivedDate'
      #9',NULL AS MaterialReceivedAdj'
      #9',NULL AS MaterialRecAdj'
      #9',Aj.Closed_by_Mfg AS MaterialReceivedActual'
      ''
      
        #9',ISNULL(AJ.Committed_Delivery_Date, AJ.Customer_Expected_Delive' +
        'ry) AS MaterialDeliveryDate'
      #9',NULL AS MaterialDeliveryAdj'
      #9',NULL AS MaterialAdj'
      #9',AJ.Shipped AS MaterialDeliveryActual'
      ''
      #9',AJ.Planned_Install_Date AS InstallStartDate'
      #9',NULL AS InstallStartAdj'
      #9',NULL AS StartAdj'
      #9',NULL AS InstallStartActual'
      ''
      #9',AJ.Committed_CabInstall AS InstallCompleteDate'
      #9',NULL AS InstallCompleteAdj'
      #9',NULL AS CompleteAdj'
      ''
      #9',AJ.InstallScorecardDate AS InstallCompleteActual '
      #9',PL.ProductLine'
      #9',AJ.CabinetJobStage AS Stage'
      #9',AJ.CabinetJobStageDate AS StageDate'
      #9',PPL.MaterialReceived'
      #9',PPL.MaterialDelivery'
      #9',PPL.InstallStart'
      #9',PPL.InstallComplete'
      #9',PL.SortOrder'
      'FROM ProductProjectProductLines PPL '
      #9'INNER JOIN ProductLine PL ON PL.ID = PPL.ProductLineID'
      #9'INNER JOIN '
      
        #9#9'(SELECT JD.ID, ST.CabinetJobStage, ST.CabinetJobStageDate, JD.' +
        'Mfg_Start, JD.Customer_Expected_Delivery, JD.Committed_Delivery_' +
        'Date, JD.Planned_Install_Date, JD.Shipped, JD.Committed_CabInsta' +
        'll, JD.InstallScorecardDate, JD.Closed_by_Mfg'
      #9' '#9' FROM PCJobData JD'
      #9#9#9'INNER JOIN vCabinetStagewithIdx ST ON ST.ID = JD.ID'
      #9#9' WHERE JD.ID = @JOBID'
      #9') AJ on AJ.ID = @JOBID'
      'WHERE PPL.ProductLineID = 1 AND PPL.ProjectID = @PROJECTID'
      'UNION ALL'
      'SELECT '
      #9'PJS.JobID'
      #9',PJS.ProjectID'
      #9',PJS.ProductLineID'
      
        #9',CAST(PJS.JobID AS VARCHAR(10))+CAST(PJS.ProjectID AS VARCHAR(1' +
        '0))+CAST(PJS.ProductLineID AS VARCHAR(10)) AS KeyField'
      ''
      #9',PJS.MaterialReceivedDate'
      #9',PJS.MaterialReceivedAdj'
      #9',PJS.MaterialReceivedAdj AS MaterialRecAdj'
      #9',AJ.Materials_Received_Date AS MaterialReceivedActual'
      ''
      #9',PJS.MaterialDeliveryDate'
      #9',PJS.MaterialDeliveryAdj'
      #9',PJS.MaterialDeliveryAdj AS MaterialAdj'
      #9',AJ.DeliveryInstall_Complete AS MaterialDeliveryActual'
      ''
      #9',PJS.InstallStartDate'
      #9',PJS.InstallStartAdj'
      #9',PJS.InstallStartAdj AS StartAdj'
      #9',AJ.InstallStart_Date AS InstallStartActual'
      ''
      #9',PJS.InstallCompleteDate'
      #9',PJS.InstallCompleteAdj'
      #9',PJS.InstallCompleteAdj AS CoompleteAdj'
      #9',AJ.InstallInspected_Complete AS InstallCompleteActual '
      #9',PL.ProductLine'
      #9',AJ.TileStage AS Stage'
      #9',AJ.TileStageDate AS StageDate'
      #9',PPL.MaterialReceived'
      #9',PPL.MaterialDelivery'
      #9',PPL.InstallStart'
      #9',PPL.InstallComplete'
      #9',PL.SortOrder'
      'FROM ProductJobSchedule PJS'
      #9'INNER JOIN ProductLine PL ON PL.ID = PJS.ProductLineID'
      
        #9'INNER JOIN ProductProjectProductLines PPL ON PPL.ProjectID = PJ' +
        'S.ProjectID AND PPL.ProductLineID = PJS.ProductLineID'
      #9'INNER JOIN '
      
        #9#9'(SELECT AJ.JobID, ST.TileStage, ST.TileStageDate, AJ.DeliveryI' +
        'nstall_Complete, AJ.InstallStart_Date, AJ.InstallInspected_Compl' +
        'ete, AJ.Materials_Received_Date'
      #9' '#9' FROM Tile_Jobs AJ'
      #9#9#9'INNER JOIN vTileStage ST ON ST.ID = AJ.ID'
      #9') AJ on AJ.JobID = PJS.JobID'
      
        'WHERE PJS.ProductLineID = 5 AND PJS.JobID =  @JOBID AND PJS.Proj' +
        'ectID = @PROJECTID'
      'UNION ALL'
      'SELECT '
      #9'PJS.JobID'
      #9',PJS.ProjectID'
      #9',PJS.ProductLineID'
      
        #9',CAST(PJS.JobID AS VARCHAR(10))+CAST(PJS.ProjectID AS VARCHAR(1' +
        '0))+CAST(PJS.ProductLineID AS VARCHAR(10)) AS KeyField'
      #9',PJS.MaterialReceivedDate'
      #9',PJS.MaterialReceivedAdj'
      #9',PJS.MaterialReceivedAdj AS MaterialRecAdj'
      #9',AJ.Materials_Received_Date AS MaterialReceivedActual'
      ''
      #9',PJS.MaterialDeliveryDate'
      #9',PJS.MaterialDeliveryAdj'
      #9',PJS.MaterialDeliveryAdj AS MaterialAdj'
      #9',AJ.DeliveryInstall_Complete AS MaterialDeliveryActual'
      #9',PJS.InstallStartDate'
      #9',PJS.InstallStartAdj'
      #9',PJS.InstallStartAdj AS StartAdj'
      #9',AJ.InstallStart_Date AS InstallStartActual'
      #9',PJS.InstallCompleteDate'
      #9',PJS.InstallCompleteAdj'
      #9',PJS.InstallCompleteAdj AS CompleteAdj'
      #9',AJ.InstallInspected_Complete AS InstallCompleteActual '
      #9',PL.ProductLine'
      #9',AJ.WoodStage AS Stage'
      #9',AJ.WoodStageDate AS StageDate'
      #9',PPL.MaterialReceived'
      #9',PPL.MaterialDelivery'
      #9',PPL.InstallStart'
      #9',PPL.InstallComplete'
      #9',PL.SortOrder'
      'FROM ProductJobSchedule PJS'
      #9'INNER JOIN ProductLine PL ON PL.ID = PJS.ProductLineID'
      
        #9'INNER JOIN ProductProjectProductLines PPL ON PPL.ProjectID = PJ' +
        'S.ProjectID AND PPL.ProductLineID = PJS.ProductLineID'
      #9'INNER JOIN '
      
        #9#9'(SELECT AJ.JobID, ST.WoodStage, ST.WoodStageDate, AJ.DeliveryI' +
        'nstall_Complete, AJ.InstallStart_Date, AJ.InstallInspected_Compl' +
        'ete, AJ.Materials_Received_Date'
      #9' '#9' FROM Wood_Jobs AJ'
      #9#9#9'INNER JOIN vWoodStage ST ON ST.ID = AJ.ID'
      #9') AJ on AJ.JobID = PJS.JobID'
      
        'WHERE PJS.ProductLineID = 6 AND PJS.JobID =  @JOBID AND PJS.Proj' +
        'ectID = @PROJECTID'
      'UNION ALL'
      'SELECT '
      #9'PJS.JobID'
      #9',PJS.ProjectID'
      #9',PJS.ProductLineID'
      
        #9',CAST(PJS.JobID AS VARCHAR(10))+CAST(PJS.ProjectID AS VARCHAR(1' +
        '0))+CAST(PJS.ProductLineID AS VARCHAR(10)) AS KeyField'
      #9',PJS.MaterialReceivedDate'
      #9',PJS.MaterialReceivedAdj'
      #9',PJS.MaterialReceivedAdj AS MaterialRecAdj'
      #9',AJ.Materials_Received_Date AS MaterialReceivedActual'
      ''
      #9',PJS.MaterialDeliveryDate'
      #9',PJS.MaterialDeliveryAdj'
      #9',PJS.MaterialDeliveryAdj AS MaterialAdj'
      #9',AJ.DeliveryInstall_Complete AS MaterialDeliveryActual'
      #9',PJS.InstallStartDate'
      #9',PJS.InstallStartAdj'
      #9',PJS.InstallStartAdj AS StartAdj'
      #9',AJ.InstallStart_Date AS InstallStartActual'
      #9',PJS.InstallCompleteDate'
      #9',PJS.InstallCompleteAdj'
      #9',PJS.InstallCompleteAdj AS CompleteAdj'
      #9',AJ.InstallInspected_Complete AS InstallCompleteActual '
      #9',PL.ProductLine'
      #9',AJ.CarpetStage AS Stage'
      #9',AJ.CarpetStageDate AS StageDate'
      #9',PPL.MaterialReceived'
      #9',PPL.MaterialDelivery'
      #9',PPL.InstallStart'
      #9',PPL.InstallComplete'
      #9',PL.SortOrder'
      'FROM ProductJobSchedule PJS'
      #9'INNER JOIN ProductLine PL ON PL.ID = PJS.ProductLineID'
      
        #9'INNER JOIN ProductProjectProductLines PPL ON PPL.ProjectID = PJ' +
        'S.ProjectID AND PPL.ProductLineID = PJS.ProductLineID'
      #9'INNER JOIN '
      
        #9#9'(SELECT AJ.JobID, ST.CarpetStage, ST.CarpetStageDate, AJ.Deliv' +
        'eryInstall_Complete, AJ.InstallStart_Date, AJ.InstallInspected_C' +
        'omplete, AJ.Materials_Received_Date'
      #9' '#9' FROM Carpet_Jobs AJ'
      #9#9#9'INNER JOIN vCarpetStage ST ON ST.ID = AJ.ID'
      #9') AJ on AJ.JobID = PJS.JobID'
      
        'WHERE PJS.ProductLineID = 7 AND PJS.JobID =  @JOBID AND PJS.Proj' +
        'ectID = @PROJECTID'
      'UNION ALL'
      'SELECT '
      #9'PJS.JobID'
      #9',PJS.ProjectID'
      #9',PJS.ProductLineID'
      
        #9',CAST(PJS.JobID AS VARCHAR(10))+CAST(PJS.ProjectID AS VARCHAR(1' +
        '0))+CAST(PJS.ProductLineID AS VARCHAR(10)) AS KeyField'
      #9',PJS.MaterialReceivedDate'
      #9',PJS.MaterialReceivedAdj'
      #9',PJS.MaterialReceivedAdj AS MaterialRecAdj'
      #9',AJ.Materials_Received_Date AS MaterialReceivedActual'
      ''
      #9',PJS.MaterialDeliveryDate'
      #9',PJS.MaterialDeliveryAdj'
      #9',PJS.MaterialDeliveryAdj AS MaterialAdj'
      #9',AJ.DeliveryInstall_Complete AS MaterialDeliveryActual'
      #9',PJS.InstallStartDate'
      #9',PJS.InstallStartAdj'
      #9',PJS.InstallStartAdj AS StartAdj'
      #9',AJ.InstallStart_Date AS InstallStartActual'
      #9',PJS.InstallCompleteDate'
      #9',PJS.InstallCompleteAdj'
      #9',PJS.InstallCompleteAdj AS CompleteAdj'
      #9',AJ.InstallInspected_Complete AS InstallCompleteActual '
      #9',PL.ProductLine'
      #9',AJ.CounterTopStage AS Stage'
      #9',AJ.CounterTopStageDate AS StageDate'
      #9',PPL.MaterialReceived'
      #9',PPL.MaterialDelivery'
      #9',PPL.InstallStart'
      #9',PPL.InstallComplete'
      #9',PL.SortOrder'
      'FROM ProductJobSchedule PJS'
      #9'INNER JOIN ProductLine PL ON PL.ID = PJS.ProductLineID'
      
        #9'INNER JOIN ProductProjectProductLines PPL ON PPL.ProjectID = PJ' +
        'S.ProjectID AND PPL.ProductLineID = PJS.ProductLineID'
      #9'INNER JOIN '
      
        #9#9'(SELECT AJ.JobID, ST.CounterTopStage, ST.CounterTopStageDate, ' +
        'AJ.DeliveryInstall_Complete, AJ.InstallStart_Date, AJ.InstallIns' +
        'pected_Complete, AJ.Materials_Received_Date'
      #9' '#9' FROM CounterTop_Jobs AJ'
      #9#9#9'INNER JOIN vCounterTopStage ST ON ST.ID = AJ.ID'
      #9') AJ on AJ.JobID = PJS.JobID'
      
        'WHERE PJS.ProductLineID = 3 AND PJS.JobID =  @JOBID AND PJS.Proj' +
        'ectID = @PROJECTID'
      'UNION ALL'
      'SELECT '
      #9'PJS.JobID'
      #9',PJS.ProjectID'
      #9',PJS.ProductLineID'
      
        #9',CAST(PJS.JobID AS VARCHAR(10))+CAST(PJS.ProjectID AS VARCHAR(1' +
        '0))+CAST(PJS.ProductLineID AS VARCHAR(10)) AS KeyField'
      #9',PJS.MaterialReceivedDate'
      #9',PJS.MaterialReceivedAdj'
      #9',PJS.MaterialReceivedAdj AS MaterialRecAdj'
      #9',AJ.Materials_Received_Date AS MaterialReceivedActual'
      ''
      #9',PJS.MaterialDeliveryDate'
      #9',PJS.MaterialDeliveryAdj'
      #9',PJS.MaterialDeliveryAdj AS MaterialAdj'
      #9',AJ.DeliveryInstall_Complete AS MaterialDeliveryActual'
      #9',PJS.InstallStartDate'
      #9',PJS.InstallStartAdj'
      #9',PJS.InstallStartAdj AS StartAdj'
      #9',AJ.InstallStart_Date AS InstallStartActual'
      #9',PJS.InstallCompleteDate'
      #9',PJS.InstallCompleteAdj'
      #9',PJS.InstallCompleteAdj AS CompleteAdj'
      #9',AJ.InstallInspected_Complete AS InstallCompleteActual '
      #9',PL.ProductLine'
      #9',AJ.ApplianceStage AS Stage'
      #9',AJ.ApplianceStageDate AS StageDate'
      #9',PPL.MaterialReceived'
      #9',PPL.MaterialDelivery'
      #9',PPL.InstallStart'
      #9',PPL.InstallComplete'
      #9',PL.SortOrder'
      'FROM ProductJobSchedule PJS'
      #9'INNER JOIN ProductLine PL ON PL.ID = PJS.ProductLineID'
      
        #9'INNER JOIN ProductProjectProductLines PPL ON PPL.ProjectID = PJ' +
        'S.ProjectID AND PPL.ProductLineID = PJS.ProductLineID'
      #9'INNER JOIN '
      
        #9#9'(SELECT AJ.JobID, ST.ApplianceStage, St.ApplianceStageDate, AJ' +
        '.DeliveryInstall_Complete, AJ.InstallStart_Date, AJ.InstallInspe' +
        'cted_Complete, AJ.Materials_Received_Date'
      #9' '#9' FROM Appliance_Jobs AJ'
      #9#9#9'INNER JOIN vApplianceStage ST ON ST.ID = AJ.ID'
      #9') AJ on AJ.JobID = PJS.JobID'
      
        'WHERE PJS.ProductLineID = 2 AND PJS.JobID =  @JOBID AND PJS.Proj' +
        'ectID = @PROJECTID'
      'UNION ALL'
      'SELECT '
      #9'PJS.JobID'
      #9',PJS.ProjectID'
      #9',PJS.ProductLineID'
      
        #9',CAST(PJS.JobID AS VARCHAR(10))+CAST(PJS.ProjectID AS VARCHAR(1' +
        '0))+CAST(PJS.ProductLineID AS VARCHAR(10)) AS KeyField'
      #9',PJS.MaterialReceivedDate'
      #9',PJS.MaterialReceivedAdj'
      #9',PJS.MaterialReceivedAdj AS MaterialRecAdj'
      #9',AJ.Materials_Received_Date AS MaterialReceivedActual'
      ''
      #9',PJS.MaterialDeliveryDate'
      #9',PJS.MaterialDeliveryAdj'
      #9',PJS.MaterialDeliveryAdj AS MaterialAdj'
      #9',AJ.DeliveryInstall_Complete AS MaterialDeliveryActual'
      #9',PJS.InstallStartDate'
      #9',PJS.InstallStartAdj'
      #9',PJS.InstallStartAdj AS StartAdj'
      #9',AJ.InstallStart_Date AS InstallStartActual'
      #9',PJS.InstallCompleteDate'
      #9',PJS.InstallCompleteAdj'
      #9',PJS.InstallCompleteAdj AS CompleteAdj'
      #9',AJ.InstallInspected_Complete AS InstallCompleteActual '
      #9',PL.ProductLine'
      #9',AJ.WindowStage AS Stage'
      #9',AJ.WindowStageDate AS StageDate'
      #9',PPL.MaterialReceived'
      #9',PPL.MaterialDelivery'
      #9',PPL.InstallStart'
      #9',PPL.InstallComplete'
      #9',PL.SortOrder'
      'FROM ProductJobSchedule PJS'
      #9'INNER JOIN ProductLine PL ON PL.ID = PJS.ProductLineID'
      
        #9'INNER JOIN ProductProjectProductLines PPL ON PPL.ProjectID = PJ' +
        'S.ProjectID AND PPL.ProductLineID = PJS.ProductLineID'
      #9'INNER JOIN '
      
        #9#9'(SELECT AJ.JobID, ST.WindowStage, St.WindowStageDate, AJ.Deliv' +
        'eryInstall_Complete, AJ.InstallStart_Date, AJ.InstallInspected_C' +
        'omplete, AJ.Materials_Received_Date'
      #9' '#9' FROM Window_Jobs AJ'
      #9#9#9'INNER JOIN vWindowStage ST ON ST.ID = AJ.ID'
      #9') AJ on AJ.JobID = PJS.JobID'
      
        'WHERE PJS.ProductLineID = 8 AND PJS.JobID =  @JOBID AND PJS.Proj' +
        'ectID = @PROJECTID'
      'ORDER BY SortOrder')
    Left = 144
    Top = 337
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 404315
      end
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 2
      end>
    object datJobScheduleJobID: TFMTBCDField
      FieldName = 'JobID'
      Origin = 'JobID'
      ReadOnly = True
      Required = True
      Precision = 19
      Size = 0
    end
    object datJobScheduleProjectID: TIntegerField
      FieldName = 'ProjectID'
      Origin = 'ProjectID'
      ReadOnly = True
    end
    object datJobScheduleProductLineID: TIntegerField
      FieldName = 'ProductLineID'
      Origin = 'ProductLineID'
      ReadOnly = True
    end
    object datJobScheduleKeyField: TStringField
      FieldName = 'KeyField'
      Origin = 'KeyField'
      ReadOnly = True
      Size = 30
    end
    object datJobScheduleMaterialReceivedDate: TSQLTimeStampField
      FieldName = 'MaterialReceivedDate'
      Origin = 'MaterialReceivedDate'
    end
    object datJobScheduleMaterialReceivedAdj: TIntegerField
      FieldName = 'MaterialReceivedAdj'
      Origin = 'MaterialReceivedAdj'
      ReadOnly = True
    end
    object datJobScheduleMaterialRecAdj: TIntegerField
      FieldName = 'MaterialRecAdj'
      Origin = 'MaterialRecAdj'
    end
    object datJobScheduleMaterialReceivedActual: TSQLTimeStampField
      FieldName = 'MaterialReceivedActual'
      Origin = 'MaterialReceivedActual'
      ReadOnly = True
    end
    object datJobScheduleMaterialDeliveryDate: TSQLTimeStampField
      FieldName = 'MaterialDeliveryDate'
      Origin = 'MaterialDeliveryDate'
    end
    object datJobScheduleMaterialDeliveryAdj: TIntegerField
      FieldName = 'MaterialDeliveryAdj'
      Origin = 'MaterialDeliveryAdj'
      ReadOnly = True
    end
    object datJobScheduleMaterialAdj: TIntegerField
      FieldName = 'MaterialAdj'
      Origin = 'MaterialAdj'
    end
    object datJobScheduleMaterialDeliveryActual: TSQLTimeStampField
      FieldName = 'MaterialDeliveryActual'
      Origin = 'MaterialDeliveryActual'
      ReadOnly = True
    end
    object datJobScheduleInstallStartDate: TSQLTimeStampField
      FieldName = 'InstallStartDate'
      Origin = 'InstallStartDate'
    end
    object datJobScheduleInstallStartAdj: TIntegerField
      FieldName = 'InstallStartAdj'
      Origin = 'InstallStartAdj'
      ReadOnly = True
    end
    object datJobScheduleStartAdj: TIntegerField
      FieldName = 'StartAdj'
      Origin = 'StartAdj'
    end
    object datJobScheduleInstallStartActual: TSQLTimeStampField
      FieldName = 'InstallStartActual'
      Origin = 'InstallStartActual'
      ReadOnly = True
    end
    object datJobScheduleInstallCompleteDate: TSQLTimeStampField
      FieldName = 'InstallCompleteDate'
      Origin = 'InstallCompleteDate'
    end
    object datJobScheduleInstallCompleteAdj: TIntegerField
      FieldName = 'InstallCompleteAdj'
      Origin = 'InstallCompleteAdj'
      ReadOnly = True
    end
    object datJobScheduleCompleteAdj: TIntegerField
      FieldName = 'CompleteAdj'
      Origin = 'CompleteAdj'
    end
    object datJobScheduleInstallCompleteActual: TSQLTimeStampField
      FieldName = 'InstallCompleteActual'
      Origin = 'InstallCompleteActual'
      ReadOnly = True
    end
    object datJobScheduleProductLine: TStringField
      FieldName = 'ProductLine'
      Origin = 'ProductLine'
      ReadOnly = True
      Size = 50
    end
    object datJobScheduleStage: TStringField
      FieldName = 'Stage'
      Origin = 'Stage'
      ReadOnly = True
      Size = 25
    end
    object datJobScheduleStageDate: TSQLTimeStampField
      FieldName = 'StageDate'
      Origin = 'StageDate'
      ReadOnly = True
    end
    object datJobScheduleMaterialDelivery: TIntegerField
      FieldName = 'MaterialDelivery'
      Origin = 'MaterialDelivery'
      ReadOnly = True
    end
    object datJobScheduleMaterialReceived: TIntegerField
      FieldName = 'MaterialReceived'
      Origin = 'MaterialReceived'
      ReadOnly = True
    end
    object datJobScheduleInstallStart: TIntegerField
      FieldName = 'InstallStart'
      Origin = 'InstallStart'
      ReadOnly = True
    end
    object datJobScheduleInstallComplete: TIntegerField
      FieldName = 'InstallComplete'
      Origin = 'InstallComplete'
      ReadOnly = True
    end
    object datJobScheduleReceivedDate: TDateTimeField
      FieldKind = fkCalculated
      FieldName = 'ReceivedDate'
      Calculated = True
    end
    object datJobScheduleMaterialDate: TDateTimeField
      FieldKind = fkCalculated
      FieldName = 'MaterialDate'
      Calculated = True
    end
    object datJobScheduleStartDate: TDateTimeField
      FieldKind = fkInternalCalc
      FieldName = 'StartDate'
    end
    object datJobScheduleCompleteDate: TDateTimeField
      FieldKind = fkInternalCalc
      FieldName = 'CompleteDate'
    end
    object datJobScheduleSortOrder: TIntegerField
      FieldName = 'SortOrder'
      Origin = 'SortOrder'
      ReadOnly = True
    end
  end
  object datJobInfo: TFDQuery
    AfterPost = datJobInfoAfterPost
    Connection = dmOperations.conMPCS
    SQL.Strings = (
      'SELECT '
      #9'JD.ID'
      #9',JD.JobNum'
      #9',JD.Part'
      #9',JD.Sales_Initial'
      #9',JD.Job_Name'
      #9',JD.Buyer'
      #9',JD.Owner'
      #9',JD.ProjectID'
      #9',CTL.Street_Num'
      #9',CTL.Street_Name'
      #9',CTL.SuitePOBox'
      #9',JD.Job_Location'
      #9',CTL.State'
      #9',CTL.Zip'
      #9',JD.ContractorID'
      #9',JD.pd_Plan'
      #9',C.Name AS ContractorName'
      #9',JD.JobStatus'
      #9',JD.Committed_Delivery_Date'
      #9',JD.Customer_Expected_Delivery'
      
        #9',CASE WHEN LEN(JD.Part) = 0 THEN CAST(JD.JobNum AS VARCHAR(10))' +
        ' ELSE CAST(JD.JobNum AS VARCHAR(10))+'#39'-'#39'+JD.Part END AS JobNumPa' +
        'rt'
      #9',PP.ProjectName'
      'FROM PCJobData JD'
      #9'INNER JOIN customteamlog CTL ON CTL.jobnum = JD.ID'
      #9'LEFT OUTER JOIN Contractor C ON C.ID = JD.ContractorID'
      #9'LEFT OUTER JOIN ProductProjects PP ON PP.ID = JD.ProjectID'
      'WHERE JD.ID = :JobID')
    Left = 654
    Top = 89
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 402563
      end>
  end
  object dsJobInfo: TDataSource
    DataSet = datJobInfo
    Left = 655
    Top = 121
  end
  object alDB: TActionList
    Images = dmOperations.ButtonImageList
    OnUpdate = alDBUpdate
    Left = 288
    Top = 8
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
  object qryGetDate: TFDQuery
    Connection = dmOperations.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @DAYS INT = :Days'
      ''
      'IF @DAYS >= 0'
      'BEGIN'
      #9'SELECT C.CalendarDays'
      #9'FROM ('
      #9#9'SELECT CalendarDays'
      #9#9#9',(ROW_NUMBER() OVER (ORDER BY CalendarDays))-1 AS RowNum'
      #9#9'FROM Calendar'
      #9#9'WHERE PDSWorkDays = '#39'WorkDay'#39
      #9#9#9'AND CalendarDays >= ('
      
        #9#9#9#9'SELECT ISNULL(Committed_Delivery_Date, Customer_Expected_Del' +
        'ivery)'
      #9#9#9#9'FROM PCJobData'
      #9#9#9#9'WHERE ID = @JOBID'
      #9#9#9#9') '
      #9#9') C'
      #9'WHERE C.RowNum = @DAYS'
      'END'
      'ELSE'
      'BEGIN'
      #9'SELECT C.CalendarDays'
      #9'FROM ('
      #9#9'SELECT CalendarDays'
      #9#9#9',(ROW_NUMBER() OVER (ORDER BY CalendarDays DESC))-1 AS RowNum'
      #9#9'FROM Calendar'
      #9#9'WHERE PDSWorkDays = '#39'WorkDay'#39
      #9#9#9'AND CalendarDays <= ('
      
        #9#9#9#9'SELECT ISNULL(Committed_Delivery_Date, Customer_Expected_Del' +
        'ivery)'
      #9#9#9#9'FROM PCJobData'
      #9#9#9#9'WHERE ID = @JOBID) '
      #9#9') C'
      #9'WHERE C.RowNum = ABS(@DAYS)'
      'END')
    Left = 874
    Top = 89
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'DAYS'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object updJobSchedule: TFDCommand
    Connection = dmOperations.conMPCS
    CommandText.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @PROJECTID INT = :ProjectID'
      'DECLARE @PRODUCTLINEID INT = :ProductLineID'
      'DECLARE @STARTDATE DATETIME = :StartDate'
      'DECLARE @SUBJECT VARCHAR(50) = :Subject'
      ''
      'DECLARE @OLDDATE DATETIME'
      'DECLARE @OLDADJ INT'
      'DECLARE @ADJ INT'
      ''
      'IF CHARINDEX('#39'Received'#39',@SUBJECT) > 0'
      'BEGIN'
      
        #9'SELECT @OLDDATE = MaterialReceivedDate, @OLDADJ = MaterialRecei' +
        'vedAdj FROM ProductJobSchedule WHERE JobID = @JOBID AND ProjectI' +
        'D = @PROJECTID AND ProductLineID = @PRODUCTLINEID'
      #9'IF @OLDDATE <=  @STARTDATE'
      #9'BEGIN'
      #9#9'SET @ADJ = ('
      #9#9#9'SELECT COUNT(ID) - 1 AS Adj'
      #9#9#9'FROM Calendar'
      
        #9#9#9'WHERE PDSWorkDays = '#39'WorkDay'#39' AND CalendarDays BETWEEN @OLDDA' +
        'TE AND @STARTDATE)'
      #9'END'
      #9'ELSE'
      #9'BEGIN'
      #9#9'SET @ADJ = '
      #9#9#9'(SELECT COUNT(ID) -1 AS Adj'
      #9#9#9' FROM Calendar'
      
        #9#9#9' WHERE PDSWorkDays = '#39'WorkDay'#39' AND CalendarDays BETWEEN @STAR' +
        'TDATE AND @OLDDATE) * -1'
      #9'END'
      ''
      #9'UPDATE ProductJobSchedule '
      
        #9#9'SET MaterialReceivedDate = @STARTDATE, MaterialReceivedAdj = @' +
        'ADJ+@OLDADJ'
      
        #9'WHERE JobID = @JOBID AND ProjectID = @PROJECTID AND ProductLine' +
        'ID = @PRODUCTLINEID'
      'END'
      ''
      'IF CHARINDEX('#39'Delivery'#39',@SUBJECT) > 0'
      'BEGIN'
      
        #9'SELECT @OLDDATE = MaterialDeliveryDate, @OLDADJ = MaterialDeliv' +
        'eryAdj FROM ProductJobSchedule WHERE JobID = @JOBID AND ProjectI' +
        'D = @PROJECTID AND ProductLineID = @PRODUCTLINEID'
      #9'IF @OLDDATE <=  @STARTDATE'
      #9'BEGIN'
      #9#9'SET @ADJ = ('
      #9#9#9'SELECT COUNT(ID) - 1 AS Adj'
      #9#9#9'FROM Calendar'
      
        #9#9#9'WHERE PDSWorkDays = '#39'WorkDay'#39' AND CalendarDays BETWEEN @OLDDA' +
        'TE AND @STARTDATE)'
      #9'END'
      #9'ELSE'
      #9'BEGIN'
      #9#9'SET @ADJ = '
      #9#9#9'(SELECT COUNT(ID) -1 AS Adj'
      #9#9#9' FROM Calendar'
      
        #9#9#9' WHERE PDSWorkDays = '#39'WorkDay'#39' AND CalendarDays BETWEEN @STAR' +
        'TDATE AND @OLDDATE) * -1'
      #9'END'
      #9'UPDATE ProductJobSchedule '
      
        #9#9'SET MaterialDeliveryDate = @STARTDATE, MaterialDeliveryAdj = @' +
        'ADJ+@OLDADJ'
      
        #9'WHERE JobID = @JOBID AND ProjectID = @PROJECTID AND ProductLine' +
        'ID = @PRODUCTLINEID'
      'END'
      ''
      'IF CHARINDEX('#39'Start'#39',@SUBJECT) > 0'
      'BEGIN'
      
        #9'SELECT @OLDDATE = InstallStartDate, @OLDADJ = InstallStartAdj F' +
        'ROM ProductJobSchedule WHERE JobID = @JOBID AND ProjectID = @PRO' +
        'JECTID AND ProductLineID = @PRODUCTLINEID'
      #9'IF @OLDDATE <=  @STARTDATE'
      #9'BEGIN'
      #9#9'SET @ADJ = ('
      #9#9#9'SELECT COUNT(ID) - 1 AS Adj'
      #9#9#9'FROM Calendar'
      
        #9#9#9'WHERE PDSWorkDays = '#39'WorkDay'#39' AND CalendarDays BETWEEN @OLDDA' +
        'TE AND @STARTDATE)'
      #9'END'
      #9'ELSE'
      #9'BEGIN'
      #9#9'SET @ADJ = '
      #9#9#9'(SELECT COUNT(ID) -1 AS Adj'
      #9#9#9' FROM Calendar'
      
        #9#9#9' WHERE PDSWorkDays = '#39'WorkDay'#39' AND CalendarDays BETWEEN @STAR' +
        'TDATE AND @OLDDATE) * -1'
      #9'END'
      #9'UPDATE ProductJobSchedule '
      
        #9#9'SET InstallStartDate = @STARTDATE, InstallStartAdj = @ADJ+@OLD' +
        'ADJ'
      
        #9'WHERE JobID = @JOBID AND ProjectID = @PROJECTID AND ProductLine' +
        'ID = @PRODUCTLINEID'
      'END'
      ''
      'IF CHARINDEX('#39'Complete'#39',@SUBJECT) > 0'
      'BEGIN'
      
        #9'SELECT @OLDDATE = InstallCompleteDate, @OLDADJ = InstallComplet' +
        'eAdj FROM ProductJobSchedule WHERE JobID = @JOBID AND ProjectID ' +
        '= @PROJECTID AND ProductLineID = @PRODUCTLINEID'
      #9'IF @OLDDATE <=  @STARTDATE'
      #9'BEGIN'
      #9#9'SET @ADJ = ('
      #9#9#9'SELECT COUNT(ID) - 1 AS Adj'
      #9#9#9'FROM Calendar'
      
        #9#9#9'WHERE PDSWorkDays = '#39'WorkDay'#39' AND CalendarDays BETWEEN @OLDDA' +
        'TE AND @STARTDATE)'
      #9'END'
      #9'ELSE'
      #9'BEGIN'
      #9#9'SET @ADJ = '
      #9#9#9'(SELECT COUNT(ID) -1 AS Adj'
      #9#9#9' FROM Calendar'
      
        #9#9#9' WHERE PDSWorkDays = '#39'WorkDay'#39' AND CalendarDays BETWEEN @STAR' +
        'TDATE AND @OLDDATE) * -1'
      #9'END'
      #9'UPDATE ProductJobSchedule '
      
        #9#9'SET InstallCompleteDate = @STARTDATE, InstallCompleteAdj = @AD' +
        'J+@OLDADJ'
      
        #9'WHERE JobID = @JOBID AND ProjectID = @PROJECTID AND ProductLine' +
        'ID = @PRODUCTLINEID'
      'END'
      '')
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PRODUCTLINEID'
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
        Name = 'SUBJECT'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
    Left = 764
    Top = 88
  end
  object datDelivery: TFDQuery
    OnNewRecord = datDeliveryNewRecord
    Connection = dmOperations.conMPCS
    SQL.Strings = (
      'SELECT JobID'
      #9',ProjectID'
      #9',DeliveryNotes'
      'FROM ProductJobDelivery'
      'WHERE JobID = :JobID'
      #9'AND ProjectID = :ProjectID')
    Left = 984
    Top = 89
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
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
  object dsDelivery: TDataSource
    DataSet = datDelivery
    Left = 984
    Top = 121
  end
  object cxHintStyleController1: TcxHintStyleController
    HintStyleClassName = 'TcxHintStyle'
    HintStyle.CaptionFont.Charset = DEFAULT_CHARSET
    HintStyle.CaptionFont.Color = clWindowText
    HintStyle.CaptionFont.Height = -11
    HintStyle.CaptionFont.Name = 'Tahoma'
    HintStyle.CaptionFont.Style = []
    HintStyle.Font.Charset = DEFAULT_CHARSET
    HintStyle.Font.Color = clWindowText
    HintStyle.Font.Height = -11
    HintStyle.Font.Name = 'Tahoma'
    HintStyle.Font.Style = []
    Left = 408
    Top = 353
  end
  object qryProjects: TFDQuery
    Connection = dmOperations.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT * '
      'FROM ProductProjects'
      'ORDER BY ProjectName')
    Left = 48
    Top = 337
  end
  object dsProjects: TDataSource
    DataSet = qryProjects
    Left = 48
    Top = 369
  end
  object cmdChangeProject: TFDCommand
    Connection = dmOperations.conMPCS
    CommandText.Strings = (
      'DECLARE @JOBID INT = :JobID'
      'DECLARE @PROJECTID INT = :ProjectID'
      ''
      
        'DELETE FROM ProductJobSchedule WHERE JobID = @JOBID AND ProjectI' +
        'D <> @PROJECTID'
      ''
      'EXEC spUpdateProductJobSchedulebyJobID @JOBID'
      '')
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PROJECTID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    Left = 408
    Top = 425
  end
  object qryCalSchedule: TFDQuery
    CachedUpdates = True
    Connection = dmOperations.conMPCS
    UpdateOptions.AssignedValues = [uvCheckReadOnly]
    UpdateOptions.CheckReadOnly = False
    UpdateOptions.KeyFields = 'JobID'
    SQL.Strings = (
      'DECLARE @JOBID INT = :JobID'
      ''
      'SELECT '
      #9'ROW_NUMBER() OVER(ORDER BY JobID) AS RecID'
      #9',CAL.*'
      'FROM '
      #9'(SELECT'
      #9#9'JobID'
      #9#9',ProjectID'
      #9#9',ProductLineID'
      #9#9',MaterialReceivedDate AS StartTime'
      #9#9',MaterialReceivedDate AS EndTime'
      #9'--'#9',PL.ProductLine AS Subject'
      #9#9',PL.ProductLine+'#39' - Material Received'#39' AS Subject'
      #9#9',PL.IntColor AS Color'
      #9'--'#9','#39'Material Received'#39' AS Notes'
      #9'--'#9',PL.ProductLine+'#39' - Material Received'#39' AS Notes'
      #9#9',NULL AS Notes'
      #9'FROM ProductJobSchedule PJS'
      #9#9'LEFT OUTER JOIN ProductLine PL ON PL.ID = PJS.ProductLineID'
      #9'WHERE JobID = @JOBID AND ProductLineID <> 1 '
      #9'UNION ALL'
      ''
      #9'SELECT'
      #9#9'JobID'
      #9#9',ProjectID'
      #9#9',ProductLineID'
      #9#9',MaterialDeliveryDate AS StartTime'
      #9#9',MaterialDeliveryDate AS EndTime'
      #9'--'#9',PL.ProductLine AS Subject'
      #9#9',PL.ProductLine+'#39' - Material Delivery'#39' AS Subject'
      #9#9',PL.IntColor AS Color'
      #9'--'#9','#39'Material Delivery'#39' AS Notes'
      #9'--'#9',PL.ProductLine+'#39' - Material Delivery'#39' AS Notes'
      #9#9',NULL AS Notes'
      #9'FROM ProductJobSchedule PJS'
      #9#9'LEFT OUTER JOIN ProductLine PL ON PL.ID = PJS.ProductLineID'
      #9'WHERE JobID = @JOBID AND ProductLineID <> 1'
      #9'UNION ALL'
      ''
      #9'SELECT'
      #9#9'JobID'
      #9#9',ProjectID'
      #9#9',ProductLineID'
      #9#9',InstallStartDate AS StartTime'
      #9#9',InstallStartDate AS EndTime'
      #9'--'#9',PL.ProductLine AS Subject'
      #9#9',PL.ProductLine+'#39' - Install Start'#39' AS Subject'
      #9#9',PL.IntColor AS Color'
      #9'--'#9','#39'Install Start'#39' AS Notes'
      #9'--'#9',PL.ProductLine+'#39' - Install Start'#39' AS Notes'
      #9#9',NULL AS Notes'
      #9'FROM ProductJobSchedule PJS'
      #9#9'LEFT OUTER JOIN ProductLine PL ON PL.ID = PJS.ProductLineID'
      #9'WHERE JobID = @JOBID AND ProductLineID <> 1'
      #9'UNION ALL'
      ''
      #9'SELECT'
      #9#9'JobID'
      #9#9',ProjectID'
      #9#9',ProductLineID'
      #9#9',InstallCompleteDate AS StartTime'
      #9#9',InstallCompleteDate AS EndTime'
      #9'--'#9',PL.ProductLine AS Subject'
      #9#9',PL.ProductLine+'#39' - Install Complete'#39' AS Subject'
      #9#9',PL.IntColor AS Color'
      #9'--'#9','#39'Install Complete'#39' AS Notes'
      #9'--'#9',PL.ProductLine+'#39' - Install Complete'#39' AS Notes'
      #9#9',NULL AS Notes'
      #9'FROM ProductJobSchedule PJS'
      #9#9'LEFT OUTER JOIN ProductLine PL ON PL.ID = PJS.ProductLineID'
      #9'WHERE JobID = @JOBID AND ProductLineID <> 1) CAL')
    Left = 408
    Top = 496
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
  end
  object dsCalSchedule: TDataSource
    DataSet = cdsCalSchedule
    Left = 408
    Top = 592
  end
  object cdsCalSchedule: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspCalSchedule'
    Left = 408
    Top = 559
  end
  object dspCalSchedule: TDataSetProvider
    DataSet = qryCalSchedule
    UpdateMode = upWhereKeyOnly
    Left = 408
    Top = 527
  end
  object qryValidDate: TFDQuery
    Connection = dmOperations.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT COUNT(ID) AS ValidDate'
      'FROM Calendar '
      'WHERE CalendarDays = :Date AND PDSWorkDays = '#39'WorkDay'#39)
    Left = 304
    Top = 567
    ParamData = <
      item
        Name = 'DATE'
        DataType = ftDateTime
        ParamType = ptInput
        Value = 45080d
      end>
  end
  object dspNonWorkDays: TDataSetProvider
    DataSet = qryNonWorkDays
    Left = 176
    Top = 512
  end
  object cdsNonWorkDays: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'dspNonWorkDays'
    Left = 176
    Top = 544
  end
  object qryNonWorkDays: TFDQuery
    Connection = dmOperations.conMPCS
    SQL.Strings = (
      'SELECT CalendarDays, PDSWorkDays'
      'FROM Calendar '
      'WHERE PDSWorkDays <> '#39'Workday'#39)
    Left = 176
    Top = 479
  end
  object qryJobProductLines: TFDQuery
    Connection = dmOperations.conMPCS
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate]
    UpdateOptions.EnableDelete = False
    UpdateOptions.EnableInsert = False
    UpdateOptions.EnableUpdate = False
    SQL.Strings = (
      'SELECT '
      #9'PL.ProductLine'
      'FROM ProductLine PL'
      #9'INNER JOIN ProductJobSchedule S ON S.ProductLineID = PL.ID '
      'WHERE JobID = :JobID AND PL.ID <> 1'
      'ORDER BY PL.SortOrder')
    Left = 424
    Top = 271
    ParamData = <
      item
        Name = 'JOBID'
        DataType = ftInteger
        ParamType = ptInput
        Value = 406299
      end>
  end
end
