object TimeSheetForm: TTimeSheetForm
  Left = 434
  Top = 343
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'What I did Today'
  ClientHeight = 834
  ClientWidth = 859
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Position = poScreenCenter
  OnActivate = FormActivate
  OnClose = FormClose
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 281
    Height = 815
    Align = alLeft
    BevelOuter = bvLowered
    TabOrder = 0
    object Splitter1: TSplitter
      Left = 1
      Top = 353
      Width = 279
      Height = 3
      Cursor = crVSplit
      Align = alTop
    end
    object Panel3: TPanel
      Left = 1
      Top = 1
      Width = 279
      Height = 352
      Align = alTop
      BevelInner = bvLowered
      TabOrder = 0
      object Label1: TLabel
        Left = 2
        Top = 2
        Width = 275
        Height = 18
        Align = alTop
        Alignment = taCenter
        AutoSize = False
        Caption = 'Project Tasks'
        Color = clAqua
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
      end
      object dbProjectTree: TJvDBTreeView
        Left = 2
        Top = 20
        Width = 275
        Height = 330
        DataSource = dsTask
        MasterField = 'UNI'
        DetailField = 'Parent'
        ItemField = 'Description'
        StartMasterValue = '0'
        UseFilter = False
        PersistentNode = True
        ReadOnly = True
        Indent = 19
        Align = alClient
        TabOrder = 0
        OnMouseDown = dbProjectTreeMouseDown
        PopupMenu = pmProject
        Mirror = False
      end
    end
    object Panel4: TPanel
      Left = 1
      Top = 356
      Width = 279
      Height = 458
      Align = alClient
      BevelInner = bvLowered
      TabOrder = 1
      object lbHelpdesk: TLabel
        Left = 2
        Top = 2
        Width = 275
        Height = 18
        Align = alTop
        Alignment = taCenter
        AutoSize = False
        Caption = 'Re-Occuring Tasks'
        Color = clAqua
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
      end
      object dbReOccurrTree: TJvDBTreeView
        Left = 2
        Top = 20
        Width = 275
        Height = 436
        DataSource = dsReoccurr
        MasterField = 'UNI'
        DetailField = 'Parent'
        ItemField = 'Description'
        StartMasterValue = '0'
        UseFilter = False
        PersistentNode = False
        ReadOnly = True
        Indent = 19
        Align = alClient
        TabOrder = 0
        OnMouseDown = dbReOccurrTreeMouseDown
        Mirror = False
      end
    end
  end
  object Panel2: TPanel
    Left = 281
    Top = 0
    Width = 578
    Height = 815
    Align = alClient
    BevelOuter = bvLowered
    TabOrder = 1
    ExplicitLeft = 284
    ExplicitTop = -6
    DesignSize = (
      578
      815)
    object DBPlanner1: TDBPlanner
      Left = 5
      Top = 2
      Width = 340
      Height = 807
      ActiveDisplay = True
      AttachementGlyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        0400000000008000000000000000000000001000000000000000000000000000
        8000008000000080800080000000800080008080000080808000C0C0C0000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
        8888888888700078888888888708880788888888808808808888888880808080
        8888888880808080888888888080808088888888808080808888888880808080
        8888888880808080888888888080808088888888808080808888888888808080
        8888888888808880888888888888000888888888888888888888}
      Caption.Title = 'Drag and Drop Tasks'
      Caption.Font.Charset = DEFAULT_CHARSET
      Caption.Font.Color = clDefault
      Caption.Font.Height = -13
      Caption.Font.Name = 'MS Sans Serif'
      Caption.Font.Style = [fsBold]
      Caption.Alignment = taCenter
      Caption.Background = 16575452
      Caption.BackgroundTo = 16571329
      Caption.Height = 25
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
      DefaultItem.CaptionFont.Name = 'MS Sans Serif'
      DefaultItem.CaptionFont.Style = []
      DefaultItem.Cursor = -1
      DefaultItem.Font.Charset = DEFAULT_CHARSET
      DefaultItem.Font.Color = clWindowText
      DefaultItem.Font.Height = -11
      DefaultItem.Font.Name = 'MS Sans Serif'
      DefaultItem.Font.Style = []
      DefaultItem.ItemBegin = 16
      DefaultItem.ItemEnd = 17
      DefaultItem.ItemPos = 0
      DefaultItem.Name = 'PlannerItem0'
      DefaultItem.ReadOnly = True
      DefaultItem.Shadow = False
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
      Display.ActiveStart = 26
      Display.ActiveEnd = 76
      Display.CurrentPosFrom = 38737
      Display.CurrentPosTo = 38737
      Display.DisplayStart = 2
      Display.DisplayEnd = 95
      Display.DisplayScale = 22
      Display.DisplayUnit = 15
      Display.ColorActive = 16575452
      Display.ColorNonActive = clWhite
      Display.HourLineColor = 13542013
      Display.ShowCurrent = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      Footer.Captions.Strings = (
        ''
        '')
      Footer.CompletionFormat = '%d%%'
      Footer.Completion.Font.Charset = DEFAULT_CHARSET
      Footer.Completion.Font.Color = clWindowText
      Footer.Completion.Font.Height = -11
      Footer.Completion.Font.Name = 'Arial'
      Footer.Completion.Font.Style = []
      Footer.Font.Charset = DEFAULT_CHARSET
      Footer.Font.Color = clWindowText
      Footer.Font.Height = -11
      Footer.Font.Name = 'Tahoma'
      Footer.Font.Style = []
      GridLeftCol = 1
      GridLineColor = clSilver
      GridTopRow = 19
      Header.ActiveColor = 16575452
      Header.ActiveColorTo = 16571329
      Header.Captions.Strings = (
        ''
        ''
        ''
        ''
        ''
        ''
        ''
        '')
      Header.Color = 16645114
      Header.ColorTo = 16643051
      Header.CustomGroups = <>
      Header.Height = 18
      Header.Font.Charset = DEFAULT_CHARSET
      Header.Font.Color = clWindowText
      Header.Font.Height = -11
      Header.Font.Name = 'MS Sans Serif'
      Header.Font.Style = [fsBold]
      Header.GroupHeight = 0
      Header.GroupFont.Charset = DEFAULT_CHARSET
      Header.GroupFont.Color = clWindowText
      Header.GroupFont.Height = -11
      Header.GroupFont.Name = 'Tahoma'
      Header.GroupFont.Style = []
      Header.ItemHeight = 16
      Header.TextHeight = 16
      HintPause = 2500
      HTMLOptions.CellFontStyle = []
      HTMLOptions.HeaderFontStyle = []
      HTMLOptions.SidebarFontStyle = []
      Items = <>
      Mode.Month = 11
      Mode.PeriodStartDay = 22
      Mode.PeriodStartMonth = 11
      Mode.PeriodStartYear = 2004
      Mode.PeriodEndDay = 9
      Mode.PeriodEndMonth = 1
      Mode.PeriodEndYear = 2005
      Mode.TimeLineStart = 38560.000000000000000000
      Mode.TimeLineNVUBegin = 0
      Mode.TimeLineNVUEnd = 0
      Mode.Year = 2004
      Mode.Day = 2
      ShadowColor = clSilver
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
      PrintOptions.FooterFont.Name = 'MS Sans Serif'
      PrintOptions.FooterFont.Style = []
      PrintOptions.HeaderFont.Charset = DEFAULT_CHARSET
      PrintOptions.HeaderFont.Color = clWindowText
      PrintOptions.HeaderFont.Height = -11
      PrintOptions.HeaderFont.Name = 'MS Sans Serif'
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
      OnItemDelete = DBPlanner1ItemDelete
      OnItemSelect = DBPlanner1ItemSelect
      OnPlannerNext = DBPlanner1PlannerNext
      OnPlannerPrev = DBPlanner1PlannerPrev
      OnDragOver = DBPlanner1DragOver
      OnDragDropCell = DBPlanner1DragDropCell
      ItemSource = DBDaySource1
      TMSStyle = 0
    end
    object btnSave: TButton
      Left = 419
      Top = 710
      Width = 97
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = '&Save && Exit'
      ImageIndex = 1
      TabOrder = 1
      OnClick = btnSaveClick
    end
    object btnExit: TButton
      Left = 419
      Top = 758
      Width = 97
      Height = 25
      Anchors = [akRight, akBottom]
      Caption = 'E&xit'
      TabOrder = 2
      OnClick = btnExitClick
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 815
    Width = 859
    Height = 19
    Panels = <
      item
        Text = 'Time previously spent on this Task - '
        Width = 175
      end
      item
        Width = 55
      end
      item
        Width = 55
      end
      item
        Width = 55
      end
      item
        Width = 10
      end
      item
        Width = 400
      end>
  end
  object dsTask: TDataSource
    DataSet = adoTask
    Left = 176
    Top = 128
  end
  object dsReoccurr: TDataSource
    DataSet = adoReOccurr
    Left = 72
    Top = 496
  end
  object DBDaySource1: TDBDaySource
    AutoIncKey = False
    DataSource = dsDayTime
    ResourceMap = <>
    StartTimeField = 'StartTime'
    EndTimeField = 'EndTime'
    KeyField = 'ID'
    ReadOnly = False
    NotesField = 'AlterDescription'
    UpdateByQuery = False
    DateFormat = 'mm/dd/yyyy'
    Mode = dmMultiDay
    NumberOfDays = 1
    Left = 664
    Top = 377
  end
  object dsDayTime: TDataSource
    DataSet = adoDayTime
    Left = 664
    Top = 304
  end
  object pmProject: TPopupMenu
    Left = 73
    Top = 193
    object ExpandAll1: TMenuItem
      Caption = 'Expand All'
      OnClick = ExpandAll1Click
    end
    object CollapseAll1: TMenuItem
      Caption = 'Collapse All'
      OnClick = CollapseAll1Click
    end
  end
  object adoDayTime: TFDQuery
    OnNewRecord = adoDayTimeNewRecord
    CachedUpdates = True
    Connection = dmtagTimeTracking.conITAssetsV2
    SQL.Strings = (
      'SELECT ID'
      #9',StartTime'
      #9',EndTime'
      #9',tagMainID'
      #9',UserID'
      'FROM dbo.tagTime'
      'WHERE UserID = :UserID')
    Left = 665
    Top = 248
    ParamData = <
      item
        Name = 'USERID'
        DataType = ftString
        ParamType = ptInput
        Value = Null
      end>
  end
  object adoTask: TFDQuery
    Connection = dmtagTimeTracking.conITAssetsV2
    SQL.Strings = (
      'SELECT DISTINCT CONVERT(varchar(9),dbo.tagApp.ID) AS UNI'
      #9',0 AS Parent'
      #9',dbo.tagApp.ID AS Child'
      #9',dbo.tagApp.AppName AS Description '
      'FROM dbo.tagApp '
      #9'INNER JOIN dbo.tagMain ON dbo.tagApp.ID = dbo.tagMain.AppID'
      'WHERE dbo.tagMain.StatusID = 3'
      ''
      'UNION'
      ''
      'SELECT CONVERT(varchar(9), dbo.tagApp.ID) AS UNI'
      #9',0 AS Parent'
      #9',dbo.tagApp.ID AS Child'
      #9',dbo.tagApp.AppName AS Description '
      'FROM dbo.tagApp '
      #9'INNER JOIN dbo.tagMain ON dbo.tagApp.ID = dbo.tagMain.AppID '
      'WHERE dbo.tagMain.StatusID = 3'
      ''
      'UNION'
      ''
      
        'SELECT CONVERT(varchar(9),dbo.tagApp.ID) + '#39'P'#39' + CONVERT(varchar' +
        '(9),dbo.tagMain.AppID) + '#39'T'#39' AS UNI'
      #9',dbo.tagApp.ID AS Parent'
      #9',dbo.tagMain.AppID AS Child'
      #9',dbo.tagApp.AppName AS Description  '
      'FROM dbo.tagApp'
      #9'INNER JOIN dbo.tagMain ON dbo.tagApp.ID = dbo.tagMain.AppID'
      'WHERE dbo.tagMain.StatusID = 3'
      ''
      'UNION'
      
        'SELECT CONVERT(varchar(9),dbo.tagMain.AppID) + '#39'P'#39' + CONVERT(var' +
        'char(9)'
      #9',dbo.tagMain.ID) + '#39'T'#39' AS UNI'
      #9',dbo.tagMain.AppID AS Parent'
      #9',dbo.tagMain.ID AS Child'
      #9',dbo.tagApp.AppName AS Description '
      'FROM dbo.tagMain '
      #9'INNER JOIN dbo.tagApp ON dbo.tagApp.ID = dbo.tagMain.AppID '
      'WHERE dbo.tagMain.StatusID = 3 '
      ''
      '')
    Left = 177
    Top = 49
  end
  object adoReOccurr: TFDQuery
    AfterOpen = adoReOccurrAfterOpen
    Connection = dmtagTimeTracking.conITAssetsV2
    SQL.Strings = (
      'SELECT CONVERT(VARCHAR(9), dbo.tagApp.ID) AS UNI'
      #9',0 AS Parent'
      #9',dbo.tagApp.ID AS Child'
      #9',dbo.tagApp.AppName AS Description'
      'FROM dbo.tagApp '
      #9'INNER JOIN dbo.tagMain ON dbo.tagApp.ID = dbo.tagMain.AppID '
      'WHERE dbo.tagMain.StatusID = 9'
      ''
      'UNION'
      ''
      'SELECT CONVERT(VARCHAR(9), dbo.tagApp.ID) AS UNI'
      #9',0 AS Parent'
      #9',dbo.tagApp.ID AS Child'
      #9',dbo.tagApp.AppName AS Description'
      'FROM dbo.tagApp '
      #9'INNER JOIN dbo.tagMain ON dbo.tagApp.ID = dbo.tagMain.AppID '
      'WHERE dbo.tagMain.StatusID = 9'
      ''
      'UNION'
      ''
      
        'SELECT CONVERT(VARCHAR(9), dbo.tagMain.AppID) + '#39'P'#39' + CONVERT(VA' +
        'RCHAR(9), dbo.tagMain.ID) + '#39'T'#39' AS UNI'
      #9',dbo.tagMain.AppID AS Parent'
      #9',dbo.tagMain.ID AS Child'
      #9',dbo.tagApp.AppName AS Description'
      'FROM dbo.tagApp '
      #9'INNER JOIN dbo.tagMain ON dbo.tagApp.ID = dbo.tagMain.AppID '
      'WHERE dbo.tagMain.StatusID = 9'
      ''
      'UNION'
      ''
      
        'SELECT CONVERT(VARCHAR(9), dbo.tagMain.AppID) + '#39'P'#39' + CONVERT(VA' +
        'RCHAR(9), dbo.tagMain.ID) + '#39'T'#39' AS UNI'
      #9',dbo.tagMain.AppID AS Parent'
      #9',dbo.tagMain.ID AS Child'
      #9',dbo.tagApp.AppName AS Description'
      'FROM dbo.tagApp '
      #9'INNER JOIN dbo.tagMain ON dbo.tagApp.ID = dbo.tagMain.AppID '
      'WHERE dbo.tagMain.StatusID = 9'
      '')
    Left = 73
    Top = 452
  end
  object ds: TFDQuery
    Left = 761
    Top = 128
  end
end
